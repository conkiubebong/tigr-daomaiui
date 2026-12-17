# Branch handoff

- Branch: `codex/release-daomaiui-v0.3.23`
- Scope: release manifest and deterministic archive for the already merged Linux X11 slice.
- Preserved unrelated worktree changes: `daomaiui/debug/snapshot.tg`,
  `daomaiui/platform/win32.tg`, `.tmp/`, `modules/`, and existing release metadata.

Required gates before merge: deterministic ZIP tree/hash, module manifest validation,
Linux X11 no-display contract, and DaoMaiVM MCP/UI smoke using the pinned published
dependency. The archive upload is an external release step and is not performed by
this local branch.
