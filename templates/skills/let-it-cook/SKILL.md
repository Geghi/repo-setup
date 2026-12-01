---
name: let-it-cook
description: Implement code (a feature, a fix, any change) in an isolated worktree, then ship it with /repo-setup-ship.
disable-model-invocation: true
---

1. Open a worktree for the task:
   - Herdr (`HC_TERMINAL_ID`, `HERDR_ENV=1`, or a session opened in Herdr App) → `herdr-worktree` skill: `herdr-worktree-new BRANCH "<task>; when done, run /repo-setup-ship"`.
     Stay the orchestrator in the parent: don't work in the worktree, report `[worker done]` / `[worker waiting]`, forward the user's answers.
   - Otherwise → `treehouse get --lease --lease-holder <claude|codex>` (the path is on stdout); no `treehouse.toml` → `treehouse init` at the repo root.
2. Implement there: read and edit only inside the worktree, with absolute paths.
3. Done → run `/repo-setup-ship` in the worktree, then `treehouse return <path>`.
