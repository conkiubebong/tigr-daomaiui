# Branch handoff

- Branch: `codex/daomaiui-native-screenshot`
- Scope: native inspector framebuffer bridge, bounded PPM screenshot crop,
  native MCP `ui.screenshot`, documentation and debug-server fixture.
- Preserved unrelated worktree changes: `daomaiui/debug/snapshot.tg`,
  `daomaiui/platform/win32.tg`, `.tmp/` and existing release metadata.

Required gates before merge: native accessibility, Web bridge/server, shared
view, debug-server loopback screenshot, native MCP build, and downstream
DaoMaiVM UI/MCP smoke.
