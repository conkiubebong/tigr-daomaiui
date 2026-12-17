# Branch handoff

- Branch: `codex/linux-x11-key-input`
- Scope: bounded X11 key-symbol, modifier and printable-ASCII input translation.
- Preserved unrelated worktree changes: `daomaiui/debug/snapshot.tg`,
  `daomaiui/platform/win32.tg`, `.tmp/`, `modules/`, and existing release metadata.

Required gates before merge: C11 `-Werror` shim build, Tigr key/render contracts,
no-display contract and downstream DaoMaiVM Linux shell compile. The release
archive remains a separate asset-upload step.
