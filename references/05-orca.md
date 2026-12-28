# Phase 5 — Orca worktrees

Goal: a new Orca worktree of the repo can run and test the app with no manual step.

Ask: "Will this repo's worktrees run in Orca?"
No → skip the phase.

1. `.worktreeinclude` at the repo root: one gitignored path per line, the files a fresh checkout needs to run and test (environment files).
   Orca copies them, secrets included, into every new worktree, agents' ones too: show the list and get a yes.
2. `orca.yaml` at the repo root, with the install command of `.agents/ship.md`:

   ```yaml
   scripts:
     setup: {{INSTALL_COMMAND}}
   ```

   Orca runs it in every new worktree, once the user approves it in the app.
3. The repo is in Orca's `repo list`; missing → `repo add` (the `orca-cli` skill resolves the CLI).
4. Verify: create a worktree, run the unit and integration tests there, remove it.
