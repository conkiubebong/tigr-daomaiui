# Linux (x64)

Supported: the headless core, verified with `tests/test_dui_core.tg`.

- There is no window back end for Linux. Render into a `UiFramebuffer` (see [styling and rendering](../styling-and-rendering.md)) or write your own back end that fills `UiInput` and presents the draw list.
- The [debug inspector](../debug-inspector.md) has not been tested on Linux, and its MCP server is Windows only.
