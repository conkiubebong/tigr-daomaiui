# DaoMaiUI

Build native interfaces using Tigr widgets, layout and rendering. DaoMaiUI is
immediate mode: your program calls the widgets every frame, and each call lays
out, handles input and draws.

## Features

- Widgets and inputs: buttons, check boxes, sliders, line edits, spin boxes, text areas, dates and more.
- Layout containers: rows, columns, grids, splitters, tabs, docks, menus, tool bars.
- Dialogs and item views: message boxes, file and colour pickers, tables, trees, lists.
- Style sheets, effects and animation.
- Own text engine with multi-font fallback and the Lucide icon font.
- A software renderer (headless) and a Win32 window back end.
- A zero-JavaScript-by-default semantic Web renderer (`WebDocument`) for
  server HTML/CSS and shared native/Web view trees.
- An opt-in [debug inspector](daomaiui/docs/debug-inspector.md) that lets outside tools read the screen.

## Install

Run from your project's directory.

```sh
daomai install tigr_daomaiui
```

The import name is `daomaiui`. The core needs no other Tigr package; three
optional parts do:

| You import | Also needs |
| --- | --- |
| `daomaiui.render.images_png` | `tigr_image` |
| `daomaiui.debug.server` | `tigr_net` |
| the MCP server `daomaiui/debug/mcp/main.tg` | `tigr_net`, `tigr_json` |

The Web server renderer is imported from `daomaiui.web.server` (or the public
facade). It emits semantic HTML/CSS and keeps ordinary links/forms usable when
scripting is disabled. Realtime browser behavior still requires an explicitly
enabled enhancement or the WASM browser host.

See [the web boundary contract](daomaiui/docs/web-boundary.md): Tigr owns the
router's state and rendering, while a deliberately small browser host remains
necessary for DOM, events, fetch and WebSocket integration. The MCP inspector is
debug-only and is not a production browser transport.

## Quick start

```tigr
from daomaiui import Ui, UiInput, dcl_push_button

ui = Ui()
frame = UiInput()
frame.screen_w = 320
frame.screen_h = 240
ui.begin_frame(frame)
print(dcl_push_button(ui, "Save", 0, False))
ui.end_frame()
```

Save this as `app.tg` and run `daomai run app.tg`. It prints `0`: the button
was laid out and drawn, and nothing clicked it. To show it in a window, follow
the [quick start guide](daomaiui/docs/quick-start.md).

## Platforms

`windows-x64` (headless core, Win32 window) and `linux-x64` (headless core).
Details: [Windows](daomaiui/docs/platforms/windows.md),
[Linux](daomaiui/docs/platforms/linux.md).

## Documentation

- [Documentation index](daomaiui/docs/README.md)
- [API reference](daomaiui/docs/api/README.md)
- [Troubleshooting](daomaiui/docs/troubleshooting.md)
- [Module map](daomaiui/MODULE_MAP.md)

## License

[LICENSE](daomaiui/LICENSE). The bundled Lucide icon font is
[ISC licensed](daomaiui/resources/LICENSE-lucide).
[update.json](update.json) records the release ZIPs and their SHA-256.
