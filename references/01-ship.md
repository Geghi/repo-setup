# Phase 1 — ship

Goal: the repo has a working `/repo-setup-ship` pipeline.

1. Inspect `.agents/ship.md`, `.agents/ship/`, `.agents/pr/`, both runtimes' `skills/{repo-setup-ship,ship,pr}/`, `.claude/agents/ship/` and `.agents/ship/agents/`, including symlinks and extra files.
2. Any existing or partial installation → bring it up to date from the repo-setup source checkout: apply `changelog/vK.md` for each version after `.agents/repo-setup-version`, oldest first (no stamp → start from `changelog/v20.md`); preserve all repo choices, stop on unresolved conflicts, and never overwrite existing files. If `.agents/ship.md` exists, preserve its choices, complete or stop the migration, then end this phase without running the new-repo questionnaire. If config is missing, resolve existing files first and fill only missing configuration using the questionnaire below.
3. For a new installation with no existing or partial files, copy `templates/shared/ship/` to `.agents/ship/` and `templates/shared/pr/` to `.agents/pr/`.
   Copy each `templates/entrypoints/{repo-setup-ship,pr}/SKILL.md` to both `.claude/skills/{repo-setup-ship,pr}/SKILL.md` and `.agents/skills/{repo-setup-ship,pr}/SKILL.md` as ordinary files; never use symlinks.
   Copy `templates/skills/let-it-cook/` to `.claude/skills/let-it-cook/` and `.agents/skills/let-it-cook/`.
   Confirm every destination is absent before copying; an occupied destination is a conflict, not permission to overwrite.
4. Run the guided setup below only when `.agents/ship.md` is absent.

Produce `.agents/ship.md`, the verify skill and the agents this repo needs, **with the user**.
Work out what you can first, so the conversation is about what you can't infer: which review rule files this repo deserves, and what each should obsess over.
My defaults (still confirm): always push and open a PR; blocking findings → `[BLOCKED]` draft PR.

## 1. Investigate first

- Git root, remote, default branch, branch naming (`git branch -r`)
- `CLAUDE.md` / `AGENTS.md` / `CODING_STANDARDS.md` / `CONTEXT.md` / `README` — the repo's own rules are the
  raw material for checklists and never-fix rules
- `package.json` scripts (or Makefile, `pyproject.toml`, `go.mod`) → lint,
  typecheck, test, and the install command
- The pre-commit hook: which of those commands it runs, on the same scope or only staged files
- How the app builds, starts a test server (its env, port, seed), runs e2e
  (the e2e config's own server block) and runtime scans: this fills the runtime script
- Where docs live: `docs/`, `CONTEXT.md`, `docs/adr/`, a `changelog/` convention
- What the codebase *is*: multi-tenant? auth model? DB access pattern? external
  contracts? public-facing? That shapes the reviewer set.
- **An issue tracker**: a doc describing one (`docs/**` mentioning tickets,
  issues, a board), a CLI on `PATH`, an MCP server, issue keys in `git log`
  or branch names, a `.github/ISSUE_TEMPLATE`, or just the remote's own issues.
  Note what you find; the next step decides what to do with it.

## 2. Then the conversation

Present findings compactly, propose a reviewer set with a reason each, then ask —
a few at a time, not a wall — and let the user redirect:

- **Base/working branch?** Always ask: many teams branch off and PR against `test`/`develop`, not the git default.
- **Which review rule files?** One reviewer, `templates/shared/ship/references/review-general.md`,
  runs on every `/repo-setup-ship` in every repo, no setup. It reads bugs, `CODING_STANDARDS.md` and the intent on its own.
  What the repo adds is rule files in `.agents/ship/review/`, listed in `index.md`, each read only when the diff matches its row.
  **`tests` is the one to propose first**, and in most repos the answer is
  yes: test truthfulness is not a domain concern, it is what decides whether every
  other check meant anything, and a repo whose code ships without a human reading
  it has nothing else guarding it. Use `templates/ship/review/tests.md`. Skip it only
  when the repo genuinely has no test suite.
  Code-writing rules go in `CODING_STANDARDS.md` — never a rule file just to enforce them.
  Beyond that: propose 0–3, and only for a real recurring risk this repo has actually hit
  (tenancy isolation, data security, query performance, API contract stability,
  accessibility, concurrency, this repo's own written architecture rules).
  **Don't add one because it sounds thorough** — a rule file with nothing to find
  is noise, and it duplicates ground `review-general` already covers.
- **What should each rule file obsess over?** Ask what has actually bitten them here. Worth
  more than any checklist you can infer, and belongs verbatim in the rule file.
- **For the tests rule file: which coverage gaps are blocking, not warnings?** The
  template's section 3 is deliberately empty — ask what a missing test has actually
  cost them (a silent isolation leak, a DST bug, an unasserted audit row, a
  rounding error). And ask **who reads the shipped code**: if a human reviews every
  PR, soften the template's paranoid calibration; if nobody does, keep it.
- **Which test layers gate a run?** Unit is almost always there and always gates.
  Ask which other layers the repo has (integration, e2e, contract, DB/pgTAP,
  visual, anything else step 1 found) and, for each, whether `/repo-setup-ship` must run it
  as a gate: what it needs to run (local stack, DB, browser), when it applies
  (always, or only if the diff touches certain paths), and what happens when its
  dependency isn't up (blocking, or "not run" in the report — never "passed").
  A layer left out is written under "Never run automatically" with why.
- **Extra gates?** Read `references/gate-tools.md`, match it against what step 1 found, and propose the 2–4 that fit best, one line each on what they'd catch here. The user picks; add nothing they didn't.
- **Runtime script?** Only when "ship-runtime.sh" below says the repo needs one. Show what step 1 found (build, test env, server start, e2e, scans) and ask what is unclear: which env the test server uses, how readiness is checked, which build or runtime gates run and in what order.
- **Reviewer levels and runtimes.** Configure `.agents/ship.md` with `light` and `standard` model/effort mappings for each runtime the repo uses. Ask before enabling `deep`: with it enabled, every fix is checked on the other model (`standard` ↔ `deep`); without it, one model checks its own fixes. The `repo-setup-ship` skill chooses a level on every run from reviewer responsibility, intent, and code-only diff size; do not assign per-role base levels.
- **For each role:** record its responsibility/scope in the manifest, including general, verify and docs engineer. The single role manifest is the source of truth; do not duplicate model choices in agent frontmatter.
- **Areas to leave alone?** Generated code, vendored files, legacy under rewrite.
- **Tie each run to an issue?** Only worth asking when step 1 found a tracker.
  Some teams want every `/repo-setup-ship` to belong to a ticket — find it or create it before
  branching, so the branch can carry its key — others find that pure friction on a
  solo repo. Ask, and if yes, also ask **what status a run should set** on start
  and on PR (commonly in-progress, then in-review), and **what happens to the issue
  when the PR merges**: nothing (it stays where `/repo-setup-ship` left it), in-review, or
  done (via the tracker's closing keyword in the PR, or a manual step). Don't pick
  for them — it differs per team.
  **If they want PRs linked to issues, do not guess how that tracker links them.**
  Conventions differ and are easy to get subtly wrong — a key in the branch may
  link without closing, a closing keyword may need to sit immediately before the
  key, some trackers ignore commit messages entirely. Read that tracker's own
  documentation and confirm: what establishes the link (branch, PR title, PR body),
  what closes the issue on merge, and which status transitions happen by themselves
  versus which `/repo-setup-ship` must perform. Record the answer, and where you verified it.
- **Delivery:** which base branch, and **what happens when something is still
  blocking** — a `[BLOCKED]` draft PR anyway, or hold the push and ask first?
  The PR body is always the `pr` skill; the full report is terminal only.
- **What must ship never fix on its own?** Beyond `templates/shared/ship/references/fix-rules.md`'s
  defaults — areas where only the user decides (auth, migrations, money…).
- **What must the reviewer NOT flag** — deliberate patterns that look wrong. Prevents
  the same false positive every single run.
- **Which doc paths may the docs agent write?** (its own table, not `ship.md`) Confirm what step 1 found: docs
  folder, glossary/context file, changelog convention, a `map/` code map if the
  repo has one. Getting this wrong means either stale docs or an agent editing
  something the user considers hand-written.

## 3. Write the files

**Everything you write starts from `templates/ship/`**. Copy,
fill every `{{PLACEHOLDER}}`, delete the sections that do not apply, and delete
the leading HTML comment. Never leave a placeholder in the target repo — the
pipeline reads these files as fact.

| Template | Copy to | One per |
|---|---|---|
| `templates/ship/ship.md` | `.agents/ship.md` | repo; includes reviewer runtime/model policy and role manifest |
| `templates/ship/docs-engineer.md` | `.agents/ship/agents/docs-engineer/docs-engineer.md` | repo |
| `templates/skills/create-verification-skill/`, `maintain-verification-skill/` | `.agents/skills/…` + `.claude/skills/…` symlink | repo |
| `templates/scripts/ship-runtime.sh` | `scripts/ship-runtime.sh` (executable) | repo with a build step, or a gate that needs the app up and doesn't start it |
| `templates/ship/review/index.md` | `.agents/ship/review/index.md` | repo |
| `templates/ship/review/tests.md` | `.agents/ship/review/tests.md` | repo (recommended) |
| `templates/ship/review/query-flow.md` | `.agents/ship/review/query-flow.md` | repo with a database |
| `templates/ship/review/rule.md` | `.agents/ship/review/<name>.md` | recurring risk |

The templates carry the structure and the reasoning behind each section; this file
only covers what they cannot know.

### ship.md

Run every command once and prove each can fail (a broken test, a planted finding), then restore: a tool that exits 0 on problems hides them from `/repo-setup-ship`.
Mark `serial` the ones that share a DB or a fixed port.
Mark `covered by pre-commit hook` only the commands the hook runs with the same command and scope; a hook on staged files only covers nothing.
Every test layer the user chose as a gate gets its own `Test:` line, or a runtime-script gate when it needs the script's build or server (e2e against the built app), with what it needs and its `only if the diff touches <paths>` condition when it has one (e.g. e2e only for UI code plus the API contracts it consumes). Layers needing a stack run only on a local one with its own DB.
Take most care over **Commands** (suites that must never run automatically) and **Delivery** (what happens when something is blocking).
If the repo already documents its tracker, `ship.md` links that doc and states only the `/repo-setup-ship` policy.

### ship-runtime.sh

Needed for a repo with a build step, or with a gate that needs the app up and doesn't start it (e.g. a ZAP scan).
Skip it otherwise (a worker under `wrangler dev`, a CLI): an e2e suite that starts its own server is a `Test:` line, and the verify skill's Launch starts the code itself.
Fill it from step 1: one build with the test env, one server from that build, one function per build or runtime gate.
The test server's env has one source, read by both the script and the e2e config.
Make e2e reuse the script's server when given its URL (e.g. skip the e2e config's own server block), so e2e never builds a second time.
Name it in `.agents/ship.md` Commands as `Runtime script:` with its gates in order and their `only if the diff touches <paths>` conditions.
Prove it: `start` passes and leaves a server up; a planted failure exits non-zero; `start <gate> <filter>` runs only that; `stop` leaves no process.

### Verify skill

Copy `templates/skills/{create-verification-skill,maintain-verification-skill}/` to `.agents/skills/` and link each from `.claude/skills/` (relative symlink).
Then run `/create-verification-skill`: it reads the repo, asks only what it can't observe (test credentials, what must never be hit), and writes `.agents/skills/verify-<app>/` with Launch, Doctor, Drive, Evidence, Cleanup and a feature map (top 3–5 features). It proves the skill by driving one feature.
Launch points at the runtime script's server when there is one. Evidence holds the capture recipe the PR's visual evidence follows.
Name the skill in `.agents/ship.md` Verify. Nothing runnable → write "Nothing to run: verify is skipped." there and skip the skill.
`/maintain-verification-skill` keeps it honest later.

### docs-engineer

Fill its writable-paths table from what
step 1 found about where docs live. The `map/` section is optional: keep it only if
the repo actually has a `map/` code map, delete the whole block otherwise.

### Review rule files

One file each, under `.agents/ship/review/`, one row each in `index.md`. Keep each one **narrow**: the checks its risk needs and
the specific files its domain concern lives in — not a whole-repo audit. `review-general` already reads broadly to judge the
diff on its own; a rule file's value is precision on one recurring risk, not repeating that breadth.

```
.agents/ship/review/
    index.md              the table: which rule file for which kind of change; Never flag
    <name>.md             one risk
    <name>/<topic>.md     optional deep detail, loaded on demand
```

**When to split a detail file**: the criterion is **the trigger, not the length**. Detail that is long, repo-specific and
relevant to only part of a diff goes in a detail file, and the rule file says *when* to read it ("read this whenever
the diff touches an API route"). If you cannot name the slice of a diff that triggers it, it belongs in the rule file.
**No frontmatter** — they are documents, not agents.

## 4. Close

Show the user everything you wrote. Tell them to edit the checklists freely: those
files are the system, and they're meant to be tuned by hand as the repo teaches them
what to look for. Review rules are never changed by a ship run — the reviewer
is read-only and the rule files are the user's to edit.

Then stop. Don't run the pipeline in the same turn.
