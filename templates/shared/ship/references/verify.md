# Verify

The repo's verify skill (`verify-<app>`, named in `.agents/ship.md` Verify) launches the app, drives it as a user does and captures evidence. Its feature map says what to check. This file is only the flow.

## Skill

`.agents/ship.md` names no verify skill, or the skill is missing → skip verify and report "no verify skill: run /create-verification-skill".
The skill says there is nothing to run → skip verify.
`.agents/ship.md` names no runtime script and the skill's Launch needs one → skip verify and report "no runtime script: run the ship setup".
The diff changed how the code starts or is reached (scripts, env vars, ports, routes, auth) → open finding: run `/maintain-verification-skill`, or update the runtime script.

## Launch

One `general-purpose` subagent. Choose `light` or `standard` for it from its scope, intent, and code-only diff size. Use `deep` only if the repo explicitly enabled it; resolve the level through the active runtime mapping.
This run made fixes (step 4 or 5) → it runs on a model other than yours: the level whose model differs, `standard` ↔ `deep`. Step 4 has the rule.
Prompt: the intent, the base branch, the changed-file list, and:

- Follow the verify skill `<path>`: read its `SKILL.md` and, in its feature map, the index and the feature files the diff touches. Never edit code.
- Drive each touched feature as a user does, with its Doctor first and its Cleanup last. A changed flow that no feature covers: check it from the diff and add one row "feature map lacks <flow>".
- `.agents/ship.md` Verify says the skill launches its own app, or names no runtime script → follow the skill's Launch. Otherwise use the runtime script's server from step 5 on the port given; never start or stop it.
- Save the captures in `$(git rev-parse --git-dir)/ship-evidence/` as well as the skill's own location. List the paths after the table, one caption line per capture; they are the PR's visual evidence.
- Report in `.agents/ship/references/output.md`; a feature that fails is a finding whose `why` has the exact steps to reproduce. A step of the skill that no longer matches the app: a row "verify skill drift".
- Never report a check you didn't run. Server unreachable or a dependency missing → one blocking row saying what is missing.

## Fix

As in step 4: commit (`fix: address verify findings`).
Rerun only the test files covering the files the fix touched, never the full suite.
A script gate covers the fixed flow (e.g. an e2e spec) → `<script> start <gate> <filter>`; otherwise `<script> start none`. Both rebuild the server on the fix and print its new port. No runtime script → skip this line.
Then run the subagent again on the fixed features only, on a model other than yours.
One fix round; anything unresolved stays open, with its reproduce steps.
