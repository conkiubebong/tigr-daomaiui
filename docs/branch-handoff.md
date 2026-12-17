# Branch handoff

- Branch: `codex/linux-debug-http-body`
- Scope: bounded HTTP body parsing for authenticated semantic UI actions on Linux.
- Preserved unrelated worktree changes: `daomaiui/debug/snapshot.tg`,
  `daomaiui/platform/win32.tg`, `.tmp/`, `modules/`, and existing release metadata.

Required gates before merge: Linux-path debug-server compile/runtime, DaoMaiVM
Xvfb health/action/snapshot smoke, and a scoped diff review. The release archive
remains a separate asset-upload step.
