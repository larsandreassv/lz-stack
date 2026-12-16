---
name: lz-clean-build-outputs
description: Removes recognized, untracked build-output directories from isolated session worktrees to reclaim disk space. Use when asked to clean build artifacts in one or more sessions.
user-invocable: true
---

# Clean build outputs

Remove only recognized generated outputs from the explicitly requested repository's isolated session worktrees.

## Procedure

1. Define scope from the user's request. “All sessions” means the repository's isolated session worktrees visible to the current Project, not other repositories or the primary checkout. Deduplicate worktree paths.
2. Refresh session status immediately before cleanup. Clean only sessions authoritatively reported idle, with no pending input, plan, or error. An open PR does not block cleanup when its session is idle. Skip busy, blocked, or unknown sessions and report them.
3. Inventory candidate directories with Git's untracked/ignored directory listing, then filter to recognized output names:
   - .NET: `bin`, `obj`, `Debug`, `DebugPublic`, `Release`, `Releases`, `x64`, `x86`, `bld`, `TestResults`, `publish`, `AppPackages`, `BundleArtifacts`, `ClientBin`, `Generated_Code`, `FakesAssemblies`, `ipch`.
   - Frontend: `dist`, `dist-ssr`, `build`, `coverage`, `.next`, `.nuxt`, `.output`, `.docusaurus`, `.cache-loader`, `.turbo`, `.vite`, `.parcel-cache`, `storybook-static`, `playwright-report`, `test-results`.
   - Python: `target`, `__pycache__`, `.pytest_cache`, `.mypy_cache`, `.ruff_cache`.
4. Preflight every exact candidate path. Confirm it is inside an isolated worktree (never the primary checkout), its name is on the allowlist, Git reports no tracked descendants, and it is not a symlink or junction. Skip any ambiguous or overlapping target. Preserve dependency folders (`node_modules`, `packages`, `vendor`, `bower_components`), source, local settings, secrets, and every other untracked or ignored file.
5. Delete only the individually verified paths with literal-path removal. Never use `git clean`, wildcards, repository-wide cleanup, or a broad parent-directory target.
6. Verify every selected path is gone. Report the worktree and directory counts, estimated bytes reclaimed, preserved categories, skipped sessions/paths, and any deletion errors. Do not claim completion for failed or skipped targets.

If “build files” could mean all ignored or untracked content, explain that this may include dependencies, local configuration, secrets, or unfinished work, and ask whether to restrict cleanup to recognized generated outputs. Do not proceed with an ambiguous destructive scope.
