# Branch handoff

- Branch: `codex/linux-x11-runtime-gate`
- Scope: real X11 open/close regression gate that exercises native FFI.
- Preserved unrelated worktree changes: `daomaiui/debug/snapshot.tg`,
  `daomaiui/platform/win32.tg`, `.tmp/`, `modules/`, and existing release metadata.

Required gates before merge: compile and execute the open/close test under
Xvfb. The separate high-level tigr_net inspector path remains an explicit
module/compiler gate until its Linux runtime trap is fixed; it is not hidden by
this X11 change. The release archive remains a separate asset-upload step.
