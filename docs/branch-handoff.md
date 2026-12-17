# Branch handoff

- Branch: `codex/linux-manager-shell`
- Scope: shared draw-list presentation helper for the merged Linux X11 slice.
- Preserved unrelated worktree changes: `daomaiui/debug/snapshot.tg`,
  `daomaiui/platform/win32.tg`, `.tmp/`, `modules/`, and existing release metadata.

Required gates before merge: Tigr compile, no-display contract and downstream
DaoMaiVM Linux shell compile. The release archive remains a separate asset-upload
step.
