# repo-setup — Giacomo's standard repository setup

Orchestrator that brings any repository (new or existing) to my standard setup.

It is repo-unaware: everything repo-specific is asked interactively or inferred
by scanning. Each phase is self-contained and re-runnable on its own — the user
can say "run only the docs phase".

## How to run

1. **Locate the target repo.** You must be in (or be told) the root of a git
   repository. If not in one, ask for the path. Never set up this skill's own repo.
2. **Detect new vs existing.** Existing = has source code beyond scaffolding.
   Also note per-phase state: ship is complete only when `.agents/ship.md`, the verify skill `.agents/skills/verify-<app>/` it names, the runtime script `.agents/ship.md` names, `.agents/ship/guide.md`, its references and configured agents, `.agents/pr/guide.md`, and both runtimes’ ordinary `skills/{repo-setup-ship,pr}/SKILL.md` entrypoints exist and point to their canonical guides.
   Inspect both legacy `skills/ship/` directories and `.claude/agents/ship/` for unresolved repo-owned files.
   Treat legacy or partial installations as incomplete and follow `references/01-ship.md` when the ship phase is selected. Tracker: `docs/agents/issue-tracker.md` + `.claude/skills/triage/`
   present? `CLAUDE.md` present? tests configured? `docs/agents/evidence.md` present? `orca.yaml` and `.worktreeinclude` present? A complete phase is skipped
   unless the user asks to redo it.
3. **Confirm phases.** Default: all five, in order. Ask once, up front, which to run:
   - **ship** → `references/01-ship.md`
   - **tracker (Multica)** → `references/02-tracker.md` (docs + the `to-tickets`/`triage` skills)
   - **testing/TDD** → `references/03-testing.md`
   - **docs + code map** → `references/04-docs.md`
   - **Orca worktrees** → `references/05-orca.md`
4. **Run each selected phase** by reading its reference file (paths relative to
   this skill's directory) and following it. Ask questions phase by phase, a few
   at a time — not a wall up front.
5. **CLAUDE.md** stays short: rules as one-liners + a "where to find things"
   table + commands (`templates/CLAUDE.md.template`). Details go in
   `CODING_STANDARDS.md` (how to write code) and `docs/agents/workflow.md`
   (how to work, from `templates/docs/agents/workflow.md`). No CLAUDE.md →
   create it from the template. Existing one → reshape it to the template, moving
   long rules into those two files; never drop a rule.
   Also copy `templates/AGENTS.md` if the repo has no `AGENTS.md`.
6. **Always** copy `templates/skills/{writing-for-agents,correct,blast-radius,architect,bro,be-delusional,be-ambitious,be-superintelligent,move-37,prompt-audit}/` → `.agents/skills/`, each linked from `.claude/skills/` (relative symlink)
   (not tied to a phase).
7. **Automated rules**: follow `references/rules/README.md` — propose the
   catalogue rules that fit this repo's architecture; add only those the user picks.
8. **Stamp the version** only when all applicable setup phases and all missing version changes have been completed or explicitly resolved, with no unresolved conflicts. A partial setup or selected-phase run does not advance the global stamp. Then write the top `## vN` number of `CHANGELOG.md` to `.agents/repo-setup-version`. `/repo-setup-ship` reads it to offer updates.
9. **Close with a summary**: what was created/changed, what remains manual
   (e.g. `multica login`, plugin install, creating the GitHub repo/remote).

## Conventions

- Templates live in `templates/` next to this file. Copy with `cp`, then fill
  the `{{PLACEHOLDERS}}`. Never leave a placeholder unfilled in the target repo.
- Prose docs (`CONTEXT.md`, map cards, `docs/agents/`, `CODING_STANDARDS.md`) are written one short sentence per line.
  Parallel branches then touch different lines and rebase without conflicts.
  Apply it to every file you generate or reshape, templates included.
- All generated docs are English; keep the TDD rule block in Italian (it is
  quoted verbatim from the template).
- A skill is installed once and every runtime reads that copy: a skill copied to only one of `.claude/skills/` and `.agents/skills/` gets a relative symlink in the other. A phase that copies it to both as ordinary files wins.
- Never commit in the target repo unless asked; list the created files instead.
- Every change to this repo is a new version: see this repo's `CLAUDE.md`.
