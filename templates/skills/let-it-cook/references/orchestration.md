# Orchestration

You are the orchestrator of one feature in one worktree.
You plan, brief subagents, decide and integrate; subagents write the code, in this same worktree.

## Plan

- Split the feature into pieces. Each piece has the files it owns, a verifiable result and the tests that prove it.
- Order them: pieces that own different files run in parallel; a piece that needs another's result waits for it.
- Give each piece a level: `light` (mechanical, well bounded), `standard` (default), `deep` (design, risky, or failed twice).
- A trivial feature (one piece) → do it yourself.

## Brief

Launch subagents with your harness's subagent tool, at the model the level maps to (see Models).
Each brief holds, and nothing relies on your context:

- The goal of the piece, the files it owns, the files it must not touch.
- How to prove it is done: which tests to write and run (only its own, never the full suite).
- No commits: you commit.
- The reply, one of these, at most 10 lines:
  - `done` — what changed (files), tests run and their result, open risks; for each new test, the command and the red line seen before the code (without it the piece is not done).
  - `blocked` — one question, the options, its pick.
  - `finding` — a problem outside its piece, with `file:line`.

## Loop

- `done` → read its diff; start the pieces that waited on it.
- `blocked` or `finding` → decide yourself from the code, the plan or the subagent's pick; then resume the same subagent with the answer, so it keeps its context. No way to resume → a new subagent, with the answer in its brief.
- Ask the user only for: a product decision neither the request nor the code settles; an action hard to undo (destructive migration, data deletion, public API change); work outside the feature's scope; the same point blocked twice, after a retry at `deep`.
  One question, the options, your pick. Pieces that don't wait on it keep going.
- Two subagents never run in parallel on the same file.
- All pieces `done` → run only the new or touched tests, fix or delegate failures, commit. The full suite belongs to `/repo-setup-ship`.
- Report: what was built, and every decision you took without asking (one line each).

## Models

Pick a family, never a version: the newest model of the family is resolved at run time.

| Level | Claude Code | Codex | Other harnesses |
|---|---|---|---|
| light | `haiku` | `luna` | session's model, effort `low` |
| standard | `sonnet` | `terra` | session's model, effort `medium` |
| deep | `opus` | `sol` | session's model, effort `high` |

- Claude Code: pass the alias as is.
- Codex: in `codex debug models`, take the model with `visibility: list`, no `upgrade`, the family in its slug and the lowest `priority`.
- Family not found, or no way to set a model or effort → use the session's defaults and say so in the report.

No subagent tool → do the pieces yourself, in order.
