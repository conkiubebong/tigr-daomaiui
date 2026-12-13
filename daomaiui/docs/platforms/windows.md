# Windows (x64)

Supported: the headless core, the software renderer, the Win32 window
(`daomaiui.platform.win32`) and the MCP server of the
[debug inspector](../debug-inspector.md).

- The window uses the Windows API: build with `daomai build`; `daomai run` has no FFI.
- One `UiWindow` per process.
- `UiWindow.poll(inp, wait_ms)` blocks while idle. Pass `ui.out.repaint_after_ms`, or a finite value when you have other work in the loop.
- Sizes passed to `open` are in points and follow the monitor's DPI scale.
- `UiWindow.apply(ui.out)` carries out cursor, clipboard and input method requests.

See the [quick start](../quick-start.md) and [platform API](../api/platform.md).
