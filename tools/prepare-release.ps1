[CmdletBinding()]
param(
    [string[]] $Tags = @(
        'v0.3.14',
        'v0.3.15',
        'v0.3.16',
        'v0.3.17',
        'v0.3.18',
        'v0.3.19',
        'v0.3.20'
    ),
    [string] $OutputDirectory = '',
    [string] $EntriesPath = '',
    [string] $UpdateJsonPath = '',
    [string] $RepositorySlug = 'conkiubebong/tigr_daomaiui',
    [switch] $Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Invoke-Git([string[]] $Arguments) {
    $result = & git @Arguments 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "git $($Arguments -join ' ') failed: $($result -join [Environment]::NewLine)"
    }
    return @($result)
}

function Get-GitText([string[]] $Arguments) {
    return ((Invoke-Git $Arguments) -join [Environment]::NewLine).Trim()
}

function Get-TagFiles([string] $Tag) {
    # Native module installation rejects hidden path components (for example
    # .gitignore) so they must not enter a distributable package.
    return @(Invoke-Git @('ls-tree', '-r', '--name-only', $Tag) | Where-Object {
        $parts = $_ -split '/'
        @($parts | Where-Object { $_.StartsWith('.') }).Count -eq 0
    })
}

function Assert-Zip([string] $ZipPath, [string[]] $ExpectedFiles) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [System.IO.Compression.ZipFile]::OpenRead($ZipPath)
    try {
        $fileEntries = @($archive.Entries | Where-Object { -not $_.FullName.EndsWith('/') })
        $names = @($fileEntries | ForEach-Object { $_.FullName.Replace('\', '/') })
        if (($names | Sort-Object -Unique).Count -ne $names.Count) {
            throw "ZIP contains duplicate file entries: $ZipPath"
        }
        foreach ($name in $names) {
            if ([System.IO.Path]::IsPathRooted($name) -or $name.StartsWith('/') -or $name.Contains('../') -or $name.Contains('..\')) {
                throw "ZIP contains an unsafe path '$name': $ZipPath"
            }
        }
        $missing = @($ExpectedFiles | Where-Object { $_ -notin $names })
        $unexpected = @($names | Where-Object { $_ -notin $ExpectedFiles })
        if ($missing.Count -gt 0 -or $unexpected.Count -gt 0) {
            throw "ZIP file tree differs from tag. missing=$($missing -join ','); unexpected=$($unexpected -join ',')"
        }
        foreach ($required in @('README.md', 'update.json', 'daomaiui/__init__.tg')) {
            if ($required -notin $names) {
                throw "ZIP is missing required file '$required': $ZipPath"
            }
        }
        foreach ($entry in $fileEntries) {
            if ($entry.CompressedLength -ne $entry.Length) {
                throw "ZIP entry is compressed; release archives must use stored files: $($entry.FullName)"
            }
        }
    }
    finally {
        $archive.Dispose()
    }
}

function Convert-ToStoredZip([string] $SourcePath, [string] $DestinationPath) {
    $python = Get-Command python -ErrorAction SilentlyContinue
    if ($null -eq $python) {
        throw 'Python 3 is required to create stored release ZIPs.'
    }
    $code = 'import sys,zipfile; src=zipfile.ZipFile(sys.argv[1]); dst=zipfile.ZipFile(sys.argv[2], chr(119), compression=zipfile.ZIP_STORED); [dst.writestr(zipfile.ZipInfo(i.filename, i.date_time), src.read(i), compress_type=zipfile.ZIP_STORED) for i in src.infolist() if not i.is_dir() and not any(p.startswith(chr(46)) for p in i.filename.replace(chr(92), chr(47)).split(chr(47)))]; dst.close(); src.close()'
    & $python.Source -c $code $SourcePath $DestinationPath
    if ($LASTEXITCODE -ne 0) {
        throw "Python failed to create stored ZIP: $DestinationPath"
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw 'git is required; Node.js is not used by this workflow.'
}

$repoRoot = Get-GitText @('rev-parse', '--show-toplevel')
if ($OutputDirectory -eq '') {
    $OutputDirectory = Join-Path $PSScriptRoot '..\releases'
}
if ($UpdateJsonPath -eq '') {
    $UpdateJsonPath = Join-Path $PSScriptRoot '..\update.json'
}
if ([System.IO.Path]::IsPathRooted($OutputDirectory)) {
    $OutputDirectory = [System.IO.Path]::GetFullPath($OutputDirectory)
}
else {
    $OutputDirectory = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $OutputDirectory))
}
if ([System.IO.Path]::IsPathRooted($UpdateJsonPath)) {
    $UpdateJsonPath = [System.IO.Path]::GetFullPath($UpdateJsonPath)
}
else {
    $UpdateJsonPath = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $UpdateJsonPath))
}
if ($EntriesPath -ne '') {
    if ([System.IO.Path]::IsPathRooted($EntriesPath)) {
        $EntriesPath = [System.IO.Path]::GetFullPath($EntriesPath)
    }
    else {
        $EntriesPath = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $EntriesPath))
    }
}
if (-not (Test-Path -LiteralPath $OutputDirectory -PathType Container)) {
    New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
}

if (-not (Test-Path -LiteralPath $UpdateJsonPath -PathType Leaf)) {
    throw "update.json was not found: $UpdateJsonPath"
}
$manifest = Get-Content -Raw -LiteralPath $UpdateJsonPath | ConvertFrom-Json
$dependencySource = $manifest.versions.'v0.3.13'.dependencies
if ($null -eq $dependencySource) {
    throw 'update.json must contain v0.3.13 dependencies as the release baseline.'
}

$entries = [ordered]@{}
$temporaryFiles = [System.Collections.Generic.List[string]]::new()
try {
    foreach ($tag in $Tags) {
        if ($tag -notmatch '^v\d+\.\d+\.\d+$') {
            throw "Tag must have the form vMAJOR.MINOR.PATCH: $tag"
        }
        $tagCommit = Get-GitText @('rev-list', '-n', '1', "$tag^{commit}")
        if ($tagCommit -eq '') {
            throw "Tag does not resolve to a commit: $tag"
        }
        $tagFiles = Get-TagFiles $tag
        if ($tagFiles.Count -eq 0) {
            throw "Tag has no files: $tag"
        }
        $archiveName = "tigr_daomaiui-$tag.zip"
        $archivePath = Join-Path $OutputDirectory $archiveName
        $tempPath = Join-Path ([System.IO.Path]::GetTempPath()) ("tigr_daomaiui-$tag-$([guid]::NewGuid().ToString('N')).zip")
        $temporaryFiles.Add($tempPath)

        $compressedPath = Join-Path ([System.IO.Path]::GetTempPath()) ("tigr_daomaiui-$tag-compressed-$([guid]::NewGuid().ToString('N')).zip")
        $temporaryFiles.Add($compressedPath)
        Invoke-Git @('archive', '--format=zip', "--output=$compressedPath", $tag) | Out-Null
        Convert-ToStoredZip $compressedPath $tempPath
        Assert-Zip $tempPath $tagFiles
        $generatedHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $tempPath).Hash.ToLowerInvariant()

        if (Test-Path -LiteralPath $archivePath -PathType Leaf) {
            $existingHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $archivePath).Hash.ToLowerInvariant()
            if ($existingHash -ne $generatedHash) {
                if (-not $Force) {
                    throw "Existing archive differs from deterministic tag archive: $archivePath (use -Force to replace it)"
                }
                Copy-Item -LiteralPath $tempPath -Destination $archivePath -Force
            }
        }
        else {
            Copy-Item -LiteralPath $tempPath -Destination $archivePath
        }

        $finalHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $archivePath).Hash.ToLowerInvariant()
        if ($finalHash -ne $generatedHash) {
            throw "Final archive hash changed while preparing $archivePath"
        }
        $date = Get-GitText @('show', '-s', '--format=%cs', "$tag^{commit}")
        $dependencies = [ordered]@{}
        foreach ($property in $dependencySource.psobject.Properties) {
            $dependencies[$property.Name] = [string]$property.Value
        }
        $entries[$tag] = [ordered]@{
            url = "https://github.com/$RepositorySlug/releases/download/$tag/$archiveName"
            sha256 = $finalHash
            date = $date
            dependencies = $dependencies
        }
        Write-Host "validated ${tag}: $archiveName sha256=$finalHash files=$($tagFiles.Count)"
    }

    $json = ([ordered]@{ versions = $entries } | ConvertTo-Json -Depth 10)
    if ($EntriesPath -ne '') {
        $parent = Split-Path -Parent $EntriesPath
        if (-not (Test-Path -LiteralPath $parent -PathType Container)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        [System.IO.File]::WriteAllText($EntriesPath, $json + [Environment]::NewLine, [System.Text.UTF8Encoding]::new($false))
        Write-Host "wrote update entries: $EntriesPath"
    }
    else {
        Write-Output $json
    }
}
finally {
    foreach ($temporaryFile in $temporaryFiles) {
        if (Test-Path -LiteralPath $temporaryFile) {
            Remove-Item -LiteralPath $temporaryFile -Force -ErrorAction SilentlyContinue
        }
    }
}
