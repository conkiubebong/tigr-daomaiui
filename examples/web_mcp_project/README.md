# DaoMaiUI Web MCP example

This example is a complete Tigr-native workflow. Node.js is not used by the
Web server, the MCP bridge, or the browser interaction gate.

From the repository root:

```powershell
$dist = "out/web-mcp-example"
New-Item -ItemType Directory -Force $dist | Out-Null
daomai run --web=enhanced --features ui-debug `
  --path modules/tigr_daomaiui `
  modules/tigr_daomaiui/examples/web_mcp_project/app.tg $dist
daomai web-dev $dist 4173 --no-reload
```

In another terminal, start the built-in Tigr bridge:

```powershell
daomai bridge-mcp-web 8765 dev-token http://127.0.0.1:4173
```

Open `http://127.0.0.1:4173/index.html`. An MCP client can then use
`ui.inspect_tree`, `ui.accessibility_tree`, `ui.click`, `ui.type`, `ui.key`,
`ui.touch`, `ui.stress`, `ui.highlight` and `ui.watch_events`.

For the strict zero-JS baseline, omit `--web=enhanced` and `--features
ui-debug`; the generated `index.html` contains no script asset. Debug/MCP code
is compile-time opt-in and is not present in that build.
