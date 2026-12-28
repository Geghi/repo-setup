---
name: let-it-cook
description: Implement code (a feature, a fix, any change) in an isolated worktree, leaving it committed and ready to ship.
disable-model-invocation: true
---

1. Open a worktree for the task, and one more for each other repository the task touches, the same way:
   - Orca running → `orchestration` skill: `worker-start --worktree new-child --name BRANCH --spec "<task>; implement as .agents/skills/let-it-cook/references/orchestration.md says; commit, and never run /repo-setup-ship"`.
     Another repository, before the worker: `worktree create --repo id:<repoId> --name BRANCH` (`repo list` gives the id), its path in the spec; the worker works in it by absolute path.
     Stay in the parent as the relay: don't work in the worktree, report when Orca wakes you, forward the user's answers.
   - No Orca → `git worktree add ../<repo>-<branch> -b <branch>`.
2. Implement there as `references/orchestration.md` says: read and edit only inside the worktrees, with absolute paths.
3. Done → commit, report the worktree path with the orchestration report, then stop.
   Never run `/repo-setup-ship`: only the user starts it.
