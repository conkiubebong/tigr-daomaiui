# `daomaiui.debug` API

Opt-in read-only inspector. Guide: [debug inspector](../debug-inspector.md).
[All packages](README.md)

## `daomaiui.debug.server`

Needs `tigr_net`.

- `UiDebugServer(port: int = 8765, token: str = "")` — Listen on 127.0.0.1. Fields: `ok` (False when the port could not be opened), `port` (the bound port), `token`.
- `UiDebugServer.poll(ui: Ui)` — Accept and serve whatever is ready, without blocking. Call once per loop turn, after `end_frame`. Turns `ui.inspect` on.
- `UiDebugServer.poll_frame(ui: Ui, framebuffer: UiFramebuffer)` — Same as `poll`, while retaining the last rendered framebuffer for the bounded `/screenshot` endpoint.
- `UiDebugServer.close()` — Close the clients and the listener.

## `daomaiui.debug.snapshot`

- `dui_debug_snapshot(ui: Ui) -> str` — The widgets and visible text of the last finished frame as JSON. Call it between `end_frame` and the next `begin_frame`. Widget details need `ui.inspect = True` before that frame.
- `dui_debug_json_str(s: str) -> str` — `s` as a quoted JSON string.
