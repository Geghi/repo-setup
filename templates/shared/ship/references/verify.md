# Verify

Reviewers read the diff; verifiers run the code and use it.
How to run and drive this repo lives in its recipe, `.agents/verify.md`: this file is only the flow.

## Recipe

Written once at setup (repo-setup's ship phase).
Missing → skip verify and report "no verify recipe: run the ship setup".
The recipe says there is nothing to run → skip verify.
`.agents/ship.md` names no runtime script and the recipe's Run points at one → skip verify and report "no runtime script: run the ship setup".
The diff changed how the code starts or is reached (scripts, env vars, ports, routes, auth) → open finding: update `.agents/verify.md` or the runtime script.

## Launch

`verifiers` from `.agents/ship.md` (default 1); the user can override per run. Choose `light` or `standard` for the verifier from its scope, intent, and code-only diff size. Use `deep` only if the repo explicitly enabled it; resolve the level through the active runtime mapping.
Launch them in a single message as `general-purpose` subagents, prompt = the whole of `.agents/ship/references/verifier.md`, plus: the intent, the base branch, the changed-file list, its angle (the recipe's list, in order; with one verifier, the first two), its index and the port.
With a runtime script, the port is its server from step 5, shared by every verifier.
Without one, pass no port: each verifier starts the code itself, as the recipe's Run says.
More than one verifier and the recipe names no per-verifier data → launch them one at a time instead: they share the server's state.

## Fix

As in step 4: commit (`fix: address verify findings`).
Rerun only the test files covering the files the fix touched, never the full suite.
A script gate covers the fixed flow (e.g. an e2e spec) → `<script> start <gate> <filter>`; otherwise `<script> start none`. Both rebuild the server on the fix and print its new port. No runtime script → skip this line.
Then re-run only the verifiers whose angle found something.
Max 2 rounds; anything unresolved stays open, with its reproduce steps.
