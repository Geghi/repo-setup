<!--
TEMPLATE — the repo-local config. Copy to `.agents/ship.md`, fill every {{PLACEHOLDER}}, delete the sections that don't apply, delete this comment.
Config only: how the pipeline behaves lives in the `repo-setup-ship` skill, an agent's behaviour lives in its own file.
-->

# ship config — {{repo-name}}

## Repo facts

- Base branch: `{{test}}` {{— why, if it isn't the git default}}
- Branch naming: `{{feature/<kebab-slug>}}`
- Commit convention: {{Conventional Commits / observed style from `git log`}}
- {{Commit-authorship rule, e.g. "never add AI attribution". Delete if none.}}

## Issue tracking

{{DELETE if runs aren't tied to a tracker.}}

Every run belongs to a {{tracker}} issue; commands and linking rules: `{{docs/agents/issue-tracker.md}}`.

- Before branching: find the issue matching the intent (named in the conversation, carried by the branch, or by searching) and set it `{{in-progress}}`. Already {{in-review/done}} → stop and ask. None → create it `{{in-progress}}`.
- The key goes in: {{branch name / PR title / PR body — verified against the tracker's docs}}.

## Roles

Runtime model map — list supported runtimes and their model/effort for each level. The `repo-setup-ship` skill selects the active runtime; this file stays the source of truth.

| Level | {{Runtime 1}} | {{Runtime 2}} |
| ----- | ------------- | ------------- |
| light | {{model, effort}} | {{model, effort}} |
| standard | {{model, effort}} | {{model, effort}} |
| deep (optional; enable only if explicitly chosen at setup) | {{model, effort or disabled}} | {{model, effort or disabled}} |

For each role, define its responsibility/scope, category (bundled, verify or docs) and prompt path. `/repo-setup-ship` chooses its level on every run from that scope, the intent, and the code diff size; there is no per-role base level.
Repo-specific review rules do not get a role: they are rule files listed in `.agents/ship/review/index.md`, read by `review-general`.

| Role | Category | Responsibility / scope | Prompt |
| ---- | -------- | ---------------------- | ------ |
| `review-general` | bundled | The one reviewer: bugs, written rules, intent, and the rule files of `.agents/ship/review/index.md` that the diff matches | `.agents/ship/references/review-general.md` |
| `verify` | verify | Drives the touched features of the repo's verify skill | `.agents/skills/verify-{{app}}/SKILL.md` |
| `docs-engineer` | docs | Update repo documentation | `.agents/ship/agents/docs-engineer/docs-engineer.md` |

Deep, when enabled, is for a diff that touches {{the risky areas, e.g. auth, migrations, tenant isolation}} or is broad.

## Commands

One line per tool; each must exit non-zero on failure. Mark `serial` what can't run alongside the others (shared DB, fixed port).
Mark `covered by pre-commit hook` what the hook runs with the same command and scope (not only staged files).
Anything that needs the build, or a server it does not start itself, goes in the runtime script, not here.

- Install: `{{pnpm install}}`
- Lint: `{{pnpm lint}}` (fix: `{{pnpm lint:fix}}`){{ — covered by pre-commit hook}}
- Typecheck: `{{pnpm typecheck}}`{{ — covered by pre-commit hook}}
- Test: `{{pnpm test:unit}}`
- {{One `Test:` line per other layer chosen as a gate at setup that needs no build (integration, contract, DB, …): command, `serial` if it shares a DB or port, what it needs, `only if the diff touches <paths>` when it applies, and what to report when its stack is down ("not run", never "passed"). E.g. `Test: pnpm test:integration — serial, needs the local Supabase stack; down → report "not run"`. Delete if unit is the only gating layer.}}
- {{Extra gates picked at setup that need no running app, e.g. `Gate: semgrep --config auto --error`, `Gate: supabase test db — serial`. Delete if none.}}
- Runtime script: `{{scripts/ship-runtime.sh}}` — gates in order: {{size e2e zap}}{{; `e2e` only if the diff touches <paths>}}. {{Delete if the repo has no runtime script.}}
- Never run automatically: {{golden, live endpoints, paid APIs — and why}}

## Verify

- Verify skill: `verify-{{app}}` (`.agents/skills/verify-{{app}}/`): launch, drive, evidence, and the feature map of what to check. The server comes from the runtime script{{, or: the skill's Launch starts the code itself, if there is no runtime script}}.

## Never fix

{{Repo additions to `fix-rules.md`, each with why — e.g. `supabase/migrations/`, auth, timezone logic. Delete if none.}}

## Ignore patterns

{{Lockfiles, generated code, vendored dirs, snapshots — kept out of the reviewer's diff. Delete if none.}}

## Delivery

- {{If tied to a tracker: the status `/repo-setup-ship` sets when the PR exists, what happens to the issue on merge as chosen at setup (nothing / in-review / done), what the PR must carry for that (e.g. a closing keyword + key in the body), and which status the tracker sets itself.}}
- **Gate:** anything still blocking, or checks failing → {{open a `[BLOCKED]` draft PR anyway / hold the push and ask first}}.
