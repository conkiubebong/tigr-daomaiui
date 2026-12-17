# Linux (x64)

Supported: the headless core, verified with `tests/test_dui_core.tg`, `tests/test_icon_font.tg` and `tests/test_font_family.tg`.

- There is no window back end for Linux. Render into a `UiFramebuffer` (see [styling and rendering](../styling-and-rendering.md)) or write your own back end that fills `UiInput` and presents the draw list.
- The snapshot of the [debug inspector](../debug-inspector.md) passes `tests/test_debug_state.tg`. The MCP stdio server is currently Windows-only; Linux router deployments should use the Tigr HTTP agent and keep MCP out of the production path.
