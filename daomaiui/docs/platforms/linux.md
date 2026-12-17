# Linux (x64)

Supported: the headless core, verified with `tests/test_dui_core.tg`, `tests/test_icon_font.tg` and `tests/test_font_family.tg`.

- The first optional X11 window slice is available through
  `daomaiui.platform.linux_x11.UiWindow`. It uses the bundled scalar shim under
  `native/linux-x11` and must be built with the Linux shared library beside the
  application. It covers open/close, resize, pointer/button/wheel/focus events
  and framebuffer present.
- If `DISPLAY` or `libX11.so.6` is unavailable, `UiWindow.open` returns false;
  applications should keep using the headless `UiFramebuffer` path. Wayland,
  clipboard, IME, key-symbol translation and accessibility are still open
  follow-up capabilities.
- The snapshot of the [debug inspector](../debug-inspector.md) passes `tests/test_debug_state.tg`. The MCP stdio server is currently Windows-only; Linux router deployments should use the Tigr HTTP agent and keep MCP out of the production path.
