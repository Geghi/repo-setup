# ship

Takes the work in the tree to a reviewed, documented, pushed branch, plus a report of what needs the user.
This file only orchestrates: the reviewer reviews, the verify subagent verifies.
Repo config lives in `.agents/ship.md` and repo-specific agent prompts under `.agents/ship/agents/`.
Resolve `.agents/` and other project paths from the target repository root. Resolve `changelog/` and setup references from the repo-setup source checkout named below. Read each agent document in full when delegating.

## Where it runs

The main thread runs steps 0 and 1, then launches one `general-purpose` subagent with a fresh context (never a fork) for steps 2–9.
Its model is the `standard` level of `.agents/ship.md`; `deep`, when enabled, for a risky or broad diff.
The brief: the repo or worktree path, the intent verbatim, "read `.agents/ship/guide.md` and run steps 2–9", and nothing else about the implementation.
The subagent cannot ask the user. Where a step says to ask, it returns the question with the report; the main thread asks and resumes the same subagent.
The main thread shows the report as returned.
No open question left, this session created the worktree and runs outside it → remove it (`orca worktree rm --worktree path:<path>`, or `git worktree remove <path>`), never `--force`.
Already a subagent, or subagents cannot launch subagents here → run every step yourself.

## 0 — Version and config

**Version check, first.** The source is `~/virtual_desktop/projects/shared-agents/repo-setup/`.
Its version is the top `## vN` heading of its `CHANGELOG.md`; this repo's is the number in `.agents/repo-setup-version` (missing = none).

- This repo is behind → say "repo-setup vN, this repo has vM / none", list the `CHANGELOG.md` lines in between, and ask to update.
  Yes → before applying any missing version, follow the conflict-safe preflight in `changelog/v16.md` in the source checkout when crossing v16. Then read `changelog/vK.md` for each missing version, oldest first, and apply it: copy what it says to copy; for a changed template, propose the edit to this repo's filled copy only where it fits, show it, and apply what the user accepts. Only after every applicable missing change, including unrelated phases, and every migration completes without unresolved conflicts, write `N` to `.agents/repo-setup-version`, commit it alone (`chore: update repo-setup to vN`), continue.
  No → continue with what's there.
- Source folder missing (another machine) → skip silently.

Then read `.agents/ship.md` at the repo root.
Missing → the repo isn't set up: say so and stop. Setup is the source's `references/01-ship.md`.
It is authoritative for base branch, role scopes, runtime/model mappings, commands, never-fix, ignore patterns and delivery: never guess what it doesn't say.

Empty `$(git rev-parse --git-dir)/ship-check/` and `ship-evidence/`: each run keeps only its own logs and captures.

## 1 — Intent

What the user set out to accomplish, from this conversation — not what the diff does.
The reviewer uses it to tell a deliberate decision from a mistake.
Ask one question only if you genuinely can't tell.

## 2 — Branch and commit

`/repo-setup-ship` is the consent: no confirmations.

1. On the base branch → create `feature/<kebab-slug>` (or the repo's convention). On any other branch → stay.
2. `git add -A` and commit per the repo's convention. Untracked files that clearly don't belong → note them in the report so the user fixes `.gitignore`.
3. Clean tree → review this branch's commits; nothing to review → stop and say so.
4. `git fetch origin && git rebase origin/<base>`. Conflict → `git rebase --abort`, report it as blocking with the files.

Never `--no-verify`: a failing hook means fix the cause.

## 3 — Review

Launch one `general-purpose` subagent with `.agents/ship/references/review-general.md` (prompt = the whole file). It is the only reviewer.
It reads `.agents/ship/review/index.md` and the repo rule files that index matches to the diff.

The manifest also lists the verify subagent and the docs engineer for scope and model selection; they run in steps 6 and 7.

Choose `light` or `standard` for this run from the intent and the size/scope of the code diff. Use `deep` only when `.agents/ship.md` explicitly enables it, for a diff that touches an area it names as risky or is broad. Ignore docs, maps, generated files, and other non-code changes when judging diff size. Resolve the chosen level through the active runtime's mapping in `.agents/ship.md`; if missing or the active runtime cannot launch the mapped model/effort, ask rather than guess or silently substitute.

Give it its instructions, resolved model/effort, base branch, `git diff <base>...HEAD` to run itself (never paste the diff), intent verbatim, and changed-file list minus ignored paths.
Nothing else: never the implementer's reasons for a design or test-layer choice. The reviewer judges those choices itself.
The reviewer is read-only.

## 4 — Fix

Only you edit, one fix at a time, after the reviewer has returned.
Fix every `blocking` and `warning` finding, without asking, except those in `.agents/ship/references/fix-rules.md` and `ship.md`'s Never fix; those stay open.
`nit` findings are never fixed: they appear only in the final report (step 9), never in the PR.
Commit the round (`fix: address review findings`).

**One fix round.** Then one re-check, only when you fixed something: a fresh `review-general` told to review the fix commits (`git diff <sha before the fixes>..HEAD`), not the whole branch. Add a **settled** list: one line per earlier finding, `file:line — decision — why`.
It may flag a regression or a reason that doesn't hold in the code, not re-argue the decision; a row that only reverses one is dropped.
The re-check runs on a different model from yours (rule below). Its findings are not fixed: they stay open and go in the report.

**Another model checks every fix.** Whatever checks code you changed (this re-check, the review pass in step 5, the verify subagent in step 6) runs on a model other than the one that made the change. Yours is the model in "Where it runs". Take the level of the active runtime map in `.agents/ship.md` whose model differs from yours: `standard` ↔ `deep`. No other model configured → run it anyway and write "same model, no second model configured" in the report.

## 5 — Lint, typecheck, test

`ship.md`'s Commands, after the fixes; then the runtime script it names (`<script>` below), if any.
The full suite runs once, here. After any failure, a rerun runs only what failed: that command, test file and test name; for e2e, only the failing project or browser.

- Each command on its own, never chained with `&&` or `;`: one exit code per tool.
- All at once, as parallel Bash calls in one message; those marked `serial` run afterwards, one at a time.
- Full output to `$(git rev-parse --git-dir)/ship-check/<name>.log`; never filter it (`| tail`, `| grep`, `> /dev/null`). Long or truncated → read the log file in full.
- Exit code ≠ 0 means failed, whatever the output says.
- A command marked `covered by pre-commit hook` is skipped, and reported as such, when HEAD is a commit this run made through the hook (step 2 or 4), the step-2 rebase didn't rewrite it, and the tree is clean. Otherwise it runs.
- A command marked `only if the diff touches <paths>` runs only when a changed file matches; otherwise skip it and say so in the report.
- Toolchain missing (`node_modules`, `.venv`) → run the install once. "Module not found" is setup, never a finding.
- Lint/typecheck and extra gate failures: fix and re-run, max 3 rounds, then blocking. A gate fix that falls under `.agents/ship/references/fix-rules.md` stays open instead.
- Failing tests: never fix on your own. Blocking: the test may be right and the code wrong, and that call is the user's.
- A fix here changed behaviour, not just formatting or types (typically a gate fix) → one `review-general` pass on those changes only, on another model (step 4), its findings left open, no further round.
- Commit the fixes made here (`fix: address check findings`): Commands fixes before the runtime script, gate fixes before step 6.
- Stash only by name: `git stash push -u -m "<name>"` … `git stash pop "stash^{/<name>}"`.

**Runtime script.** After the Commands' fix rounds, passed or blocking, run it once, on its own: `<script> start`.
A gate marked `only if the diff touches <paths>` in the `Runtime script:` line and no changed file matching → leave it out: `<script> start "<the gates that apply>"` (`none` if none apply), and say so in the report.
It logs each gate to `ship-check/<gate>.log`, prints `port=<n>` and leaves the server up.
Exit ≠ 0 → read the failing gate's log; gate failures follow the rules above. Build or server failing to start (`build.log`, `server.log`) is a gate failure too.
Rerun only what failed: `<script> start <gate> [<filter>]` (filter: test file, test name, e2e project or browser).
Every `start` picks a new port: step 6 gets the last one printed.
Code changed after the last `start` built it (e.g. the `review-general` pass) → `<script> start none` before step 6.
Keep the server up for step 6; step 6 skipped → `<script> stop` now.

## 6 — Verify

Diff with a runtime effect → follow `.agents/ship/references/verify.md`: one subagent follows the repo's verify skill. Otherwise skip, one line in the report.
One subagent follows the repo's verify skill and checks the touched features of its map. It runs on another model than the one that made this run's fixes (step 4).
A feature that fails is a finding; `.agents/ship/references/verify.md` has the fix and re-run.
Afterwards `<script> stop`, if step 5 started one.

## 7 — Docs

Launch the `docs-engineer` agent at `light`, resolved through the active runtime mapping, with the same review inputs.
It is the only agent with write access, and runs after step 6's fixes so it documents the final code.
Commit its changes per the repo's convention.

## 8 — Deliver

Push (`git push -u origin HEAD`) and open the PR, with the tracker steps and blocking gate from `ship.md`'s Delivery; a gate that says "ask first" is honoured exactly.
The PR body uses `.agents/pr/guide.md`, also discoverable as the `pr` skill in both runtimes, never the ship report:

- **Body**: the `pr` skill owns format and length. Proof per `docs/agents/evidence.md` (missing → each test file + one line on what it covers), using the verify subagent's captures in `$(git rev-parse --git-dir)/ship-evidence/`: the verify subagent owns visual evidence, never take a second set. The diff changes anything a person sees (UI, or generated images, diagrams, PDFs, emails) → visual evidence is mandatory, attached with `gh pr edit <n> --attach <file>`; can't produce it → blocking, ask. Every open finding goes in Merge Danger. Nits stay out of the PR.
- **Title**: the intent, in the commit convention.

An open PR for this branch → update it, never open a second.
When the user decides an open finding (here or later, in any chat), edit the PR body: mark it decided with the outcome (fixed in this PR / moved to <ticket> / kept, why). A PR body never lists as open what is already decided. Blocking and the gate allows publishing → draft, title prefixed `[BLOCKED]`.

## 9 — Report

Terminal only, in plain language. Lead with the PR link and what the user must decide.

```markdown
## ship report — <branch>

**Intent:** <what the user set out to do>
**Levels:**
- Review: `review-general` — Standard
- Re-check: `review-general` — Deep (other model)
- Verify: verify skill — Deep (other model)
**Found:** <N blocking, N warnings, N nits> · **Fixed:** <N> · **Open:** <N>
**Verify:** <features checked · N found · N fixed — or "skipped: <why>">

### 🔴 Needs you

<every open finding — what, why, proposed fix, file:line>

### 📝 Nits (not fixed)

<file:line — what, one line each>

### ✅ Fixed

<file:line — what changed>

### 📚 Docs

<files updated; ADRs proposed>

### 🔧 Checks

<each command and runtime gate>: pass / fail / skipped (why)

PR: <PR link>
```
