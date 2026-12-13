# Linux (x64)

Supported: the headless core, verified with `tests/test_dui_core.tg`, `tests/test_icon_font.tg` and `tests/test_font_family.tg`.

- There is no window back end for Linux. Render into a `UiFramebuffer` (see [styling and rendering](../styling-and-rendering.md)) or write your own back end that fills `UiInput` and presents the draw list.
- The snapshot of the [debug inspector](../debug-inspector.md) passes `tests/test_debug_state.tg`. Its HTTP server has not been tested on Linux, and its MCP server is Windows only.
