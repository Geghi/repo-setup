# Changelog

The top `## vN` heading is the current repo-setup version.
One line per version; what changed and how a set-up repo catches up is in `changelog/vN.md`: copy for verbatim files, what changed and why for filled templates (adapted only where it fits the repo), fill for new ones.
`/repo-setup-ship` reads the files of the versions a repo is missing and applies them on request.

## v33 — 2026-12-28 — worktrees run in Orca: let-it-cook starts an Orca worker, new setup phase for .worktreeinclude and orca.yaml

## v32 — 2026-12-28 — test database per worktree or shared, unproven test suspicions follow the reviewer's rule, verify follows ship.md on the server, Claude and Codex read the same skills

## v31 — 2026-12-09 — ship has one reviewer with per-repo rule files, one fix round, a different model checks every fix, nits stay out of the PR, verify is pstack's verification skill, generated per repo

## v30 — 2026-12-09 — let-it-cook opens every worktree, other repositories included, with herdr-worktree-new inside Herdr

## v29 — 2026-12-08 — ship runs in a clean subagent; let-it-cook stops before ship; full suite only in ship; orchestration only in let-it-cook

## v28 — 2026-12-03 — Confirm and report the red-to-green test result

## v27 — 2026-12-01 — subagents report their red test line; rules: doc citations resolve, quiet checks, tenant nouns carry their article

## v26 — 2026-12-01 — let-it-cook orchestrates subagents in one worktree, models by level

## v25 — 2026-12-01 — runtime script only for a build step or a gate that doesn't start the app

## v24 — 2026-12-01 — verify runs without a runtime script when verifiers start the code

## v23 — 2026-12-01 — rename implement-feature to let-it-cook

## v22 — 2026-12-01 — user-invoked implement-feature skill: worktree, implement, ship

## v21 — 2026-11-30 — ship runs build/runtime gates through one per-repo script

## v20 — 2026-11-27 — rename the custom shipping skill to repo-setup-ship

## v19 — 2026-11-09 — CLAUDE.md template: orchestrator + lighter-model subagents rule

## v18 — 2026-11-08 — distribute query-flow-review and wire it into ship review rounds

## v17 — 2026-11-06 — document Multica issue lookup and mirror repository instructions for agents

## v16 — 2026-11-06 — safe update preflight, complete version stamps and explicit reviewer roles

## v15 — 2026-11-06 — portable ship and pr guides with shared runtime entrypoints and safe migration

## v14 — 2026-11-06 — per-repo reviewer model policy, selected by role, intent, and code diff size

## v13 — 2026-11-01 — setup asks whether PR CI runs only on the `run-ci` label (default)

## v12 — 2026-10-28 — compact PR body owned by the pr skill; evidence: setup asks what a person sees, captioned images covering every visible behaviour

## v11 — 2026-10-27 — setup asks what happens to the issue when the PR merges

## v10 — 2026-10-21 — catch-up: migrate map `path:line` citations to `path::symbol`

## v9 — 2026-10-20 — ship: visual evidence for any visible output, not only UI

## v8 — 2026-10-20 — ship: decided open findings are marked decided in the PR body

## v7 — 2026-10-19 — tracker doc: `--workspace-id` on every multica command

## v6 — 2026-10-18 — automated rules catalogue (`references/rules/`), first rule: raw error messages never reach the client

## v5 — 2026-10-18 — test layer chosen from the bug, mocks are assumptions, reviewers hunt for better tests, setup asks which layers gate

## v4 — 2026-10-17 — updating an existing test for a deliberate behaviour change is allowed; review-tests judges it

## v3 — 2026-10-16 — changelog split into an index plus `changelog/vN.md`

## v2 — 2026-10-16 — versioning, slim ship, gates catalogue, generic testing skill

## v1 — 2026-10-16 — baseline before versioning (commit `8925a01`)
