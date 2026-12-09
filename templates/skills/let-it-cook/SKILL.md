---
name: let-it-cook
description: Implement code (a feature, a fix, any change) in an isolated worktree, leaving it committed and ready to ship.
disable-model-invocation: true
---

1. Open a worktree for the task, and one more for each other repository the task touches, the same way:
   - Herdr (`HC_TERMINAL_ID`, `HERDR_ENV=1`, or a session opened in Herdr App) → `herdr-worktree` skill: `herdr-worktree-new BRANCH "<task>; implement as .agents/skills/let-it-cook/references/orchestration.md says; commit, and never run /repo-setup-ship"`.
     Another repository: `herdr-worktree-new -w REPO_PATH BRANCH` (no task opens only its space; the worker in Herdr works in it by absolute path).
     Stay in the parent as the relay: don't work in the worktree, report `[worker done]` / `[worker waiting]`, forward the user's answers.
   - Otherwise → `treehouse get --lease --lease-holder <claude|codex>` (the path is on stdout); no `treehouse.toml` → `treehouse init` at the repo root.
2. Implement there as `references/orchestration.md` says: read and edit only inside the worktrees, with absolute paths.
3. Done → commit, report the worktree path with the orchestration report, then stop.
   Never run `/repo-setup-ship`: only the user starts it.
