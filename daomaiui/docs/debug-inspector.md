# Debug inspector (opt-in)

Lets an outside tool inspect and drive a running app through bounded semantic
actions. It is compiled into your program only when you import it, and needs
`tigr_net` (the MCP server also needs `tigr_json`).

```mermaid
flowchart LR
    A[Your app: UiDebugServer] -- "snapshot / pick / events / action" --> B[curl or a script]
    A -- "semantic MCP tools" --> C[daomaiui-mcp.exe]
    C -- "stdio (MCP)" --> D[MCP client]
```

## In the app

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.platform.win32 import UiWindow
from daomaiui.render.raster import UiFramebuffer
from daomaiui.debug.server import UiDebugServer

win = UiWindow()
win.open("Inspected", 320, 240)
ui = Ui()
inp = UiInput()
fb = UiFramebuffer()
dbg = UiDebugServer(8765, "my-token")   # the token is optional
wait = 0
while win.poll(inp, wait):
    ui.begin_frame(inp)
    ui.button("Save")
    ui.end_frame()
    inp.frame_done()
    win.apply(ui.out)
    win.render_and_present(fb, ui.draw)
    dbg.poll(ui)                        # never blocks
    wait = ui.out.repaint_after_ms
    if wait < 0 or wait > 50:           # keep serving while the UI is idle
        wait = 50
dbg.close()
win.close()
```

`dbg.ok` is `False` when the port could not be opened. With port `0` the system
picks one; read it from `dbg.port`.

## Over HTTP

```sh
curl -H "Authorization: Bearer my-token" http://127.0.0.1:8765/snapshot
```

| Path | Answer |
| --- | --- |
| `/snapshot` | the screen as JSON |
| `/events` | the current bounded input/event trace |
| `/pick?x=&y=` | the top-most hit node at a device-pixel coordinate |
| `/action` | authenticated `POST` that queues one bounded semantic action |
| `/health` | `{"ok":true}` |

The server listens on `127.0.0.1` only and rejects other `Host` headers (403).
Snapshot, event and pick reads use the optional token; `/action` always requires
one. The action queue is bounded and returns `429` when full. The application
must call `take_action()` and decide which actions are meaningful; the debug
server never injects arbitrary mouse or keyboard events.

## The snapshot

Top level: `frame`, `screen`, `pointer`, `id_clashes`, `widgets`, `texts`.
Each widget has `id`, `kind` (`button`, `checkbox`, `slider`, `text_field`,
...), `label`, `x`, `y`, `w`, `h`, `enabled`, `state` (such as `checked`,
`selected`, `value`, `min`, `max`), `layer`, `click`, `drag`, `focusable`,
`hovered`, `active`, `focused` and the `texts` painted inside it. Coordinates
are device pixels.

Details are recorded only while `ui.inspect` is on. `UiDebugServer.poll` turns
it on, so they appear from the next frame. Password fields report no value;
text that a password field shows on screen still appears as painted text.

### Composite widgets

| Widget | `state` |
| --- | --- |
| Menu title, item | `expanded`, `role`, `checked`, `highlighted`, `shortcut` |
| Breadcrumb level | `index`, `current`, `collapsed_from`, `collapsed_to` |
| Command palette row, search | `index`, `code`, `selected`, `shortcut`, `matches` |
| Colour picker | `hue`, `saturation`, `value`, `value_text`, `selected` |
| File dialog list (`label` `files`) | `path`, `count`, `first_visible`, `visible`, `selected`, `view`, `sort`, `descending`, `filter` |

### Your own widgets

A custom widget names its kind with
`ui.interact(wid, x, y, w, h, sense, "my_kind")` and reports state with
`ui.inspect_bool`, `ui.inspect_int`, `ui.inspect_str` or `ui.inspect_list`.
`ui.inspect_label` names a widget whose id has no readable label. Without a
kind a widget shows as `unknown`; `ui.area` shows as `custom`.

## MCP (Windows)

Install `tigr_net` and `tigr_json`, build the stdio server and register it:

```sh
daomai build modules/tigr_daomaiui/daomaiui/debug/mcp/main.tg --release -o daomaiui-mcp.exe
```

```json
{"mcpServers": {"daomaiui": {"command": "daomaiui-mcp.exe", "args": ["8765", "my-token"]}}}
```

The current stdio MCP server exposes the snapshot inspector tool. The HTTP
inspector additionally exposes pick, event trace and bounded semantic actions;
MCP action-tool parity is a follow-up once its JSON-RPC schema is finalized.
The arguments are the port and the token of the app.

API: [debug](api/debug.md).
