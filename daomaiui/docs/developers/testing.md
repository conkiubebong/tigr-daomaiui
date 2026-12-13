# Building and testing

Run these from a checkout of the repository. `--path .` is required for
submodule imports.

## Core

```sh
daomai build tests/test_dui_core.tg --path . --release -o module-test
./module-test
```

On Windows use `module-test.exe`.

## Fonts and icons

```sh
daomai run --path . tests/test_icon_font.tg
daomai run --path . tests/test_font_family.tg
```

## PNG (needs `tigr-image` and its dependencies checked out beside this repo)

```sh
daomai run --path . --path ../tigr-image --path ../tigr-checksums \
  --path ../tigr-deflate --path ../tigr-bytesutil \
  --path ../tigr-bytesutil/bytes_utils/exports tests/test_png_image.tg
```

## Debug inspector (needs `tigr-net` beside this repo)

```sh
daomai build tests/test_debug_state.tg --path . --release -o debug-state.exe
daomai build tests/test_debug_server.tg --path . --path ../tigr-net --release -o debug-server.exe
```

## Demos

Gallery, kit preview and font fixtures are in `tests/demo/`.
