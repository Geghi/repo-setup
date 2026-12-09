# templates/skills

| Skill | Phase | Source | Placeholders |
|---|---|---|---|
| `testing/` | 03-testing | ours | yes — fill from the stack scan |
| `to-tickets/` | 02-tracker | mattpocock/skills (glossary → `CONTEXT.md`) | none |
| `triage/` | 02-tracker | mattpocock/skills (glossary → `CONTEXT.md`) | none |

Ship and pr use the shared guides and entrypoints in phase 01.

The remaining skills are copied as-is (no placeholders), into `.claude/skills/<name>/`:

| Skill | Phase | Source |
|---|---|---|
| `tdd/` | 03-testing | mattpocock/skills (glossary → `CONTEXT.md`) |
| `codebase-design/` | 03-testing | mattpocock/skills, needed by `tdd` (glossary → `CONTEXT.md`) |
| `grill-with-docs/` | 04-docs | mattpocock/skills — wrapper, calls the two below |
| `grilling/` | 04-docs | mattpocock/skills |
| `domain-modeling/` | 04-docs | mattpocock/skills (glossary → `CONTEXT.md`) |
| `improve-codebase-architecture/` | 04-docs | mattpocock/skills, needs `codebase-design` + `grilling` + `domain-modeling` (glossary → `CONTEXT.md`) |
| `writing-for-agents/` | any | mattpocock/skills |
| `query-flow-review/` | any | ours — works both standalone and as ship specialist reviewer |
| `let-it-cook/` | 01-ship | ours — `/let-it-cook`: worktree, implement, commit; also into `.agents/skills/` |

Copied from `poteto/pstack` (MIT, license kept in each folder), with the skill path changed to `.agents/skills/verify-<app>/` and a `.claude/skills` symlink:

| Skill | Phase | Source |
|---|---|---|
| `create-verification-skill/` | 01-ship | pstack — generates the repo's `verify-<app>` skill and its feature map |
| `maintain-verification-skill/` | 01-ship | pstack — keeps that skill and its map honest |

Copied from `poteto/pstack` (MIT, license kept in each folder), copied as-is into `.agents/skills/<name>/` with a `.claude/skills` symlink. They work in any agent runtime:

| Skill | Phase | Source |
|---|---|---|
| `correct/` | any | pstack — turns a repeated mistake into architecture, types, lint or a test |
| `blast-radius/` | any | pstack — finds what a change reaches |
| `architect/` | any | pstack — sketches types and module shape before code |
| `bro/` | any | pstack — restates the last message in plain words |
| `be-delusional/` | any | DannyMac180/skills (MIT), after poteto's idea — rewrites a tame prompt into a 10–100x target with an invariant and a proof bar |
| `be-ambitious/` | any | DannyMac180/skills (MIT) — turns a shallow task into a deeper one, as an expert would do it |
| `be-superintelligent/` | any | DannyMac180/skills (MIT) — questions the project's constraints, splits real from removable, builds a strict check |
| `move-37/` | any | DannyMac180/skills (MIT) — questions the proposed solution and generates three very different approaches, then stops for your choice |
| `prompt-audit/` | any | DannyMac180/skills (MIT) — audits prompts and agent files (AGENTS.md, CLAUDE.md, skills) for dated patterns, stale facts and contradictions, with a proposed diff |
