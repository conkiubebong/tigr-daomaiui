# Branch handoff

- Branch: `codex/debug-action-queue`
- Scope: authenticated, bounded semantic action queue in `UiDebugServer`.
- Preserved unrelated worktree changes: `daomaiui/debug/snapshot.tg`,
  `daomaiui/platform/win32.tg`, `.tmp/`, `modules/`, and existing release metadata.

Required gates before merge: debug-server compile/fixture, bounded queue and
unauthenticated rejection, plus downstream DaoMaiVM Linux feature compile. The
release archive remains a separate asset-upload step.
