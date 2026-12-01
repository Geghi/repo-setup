<!--
TEMPLATE — the repo's verify recipe. Copy to `.agents/verify.md`, fill every {{PLACEHOLDER}}, delete what doesn't apply, delete this comment.
Nothing runnable here (a library, pure config)? Replace the whole file with: "Nothing to run: verify is skipped."
-->

# Verify recipe — {{repo-name}}

## Run

- Server: `{{scripts/ship-runtime.sh}} start` builds it with the test env and leaves it up on the port it prints; ship passes that port. Stop: `{{scripts/ship-runtime.sh}} stop`.
  {{No runtime script (no build step, e.g. a worker or a CLI): replace this line with how a verifier starts and stops the code itself, on a free port per index.}}
- Seed data: {{`pnpm db:seed`, or what the runtime script already seeds}}
- Test credentials: {{where they are — never real accounts}}
- Per-verifier data: {{how verifier N gets its own account, tenant or prefix, e.g. `verifier-<N>@test.local`. Delete if `verifiers` is 1.}}

## Drive

{{How a verifier exercises it, e.g. "`chrome-devtools-axi` on http://localhost:<port>", "`curl` against /api/*", "run `mycli <cmd>`", "enqueue a job with …"}}

## Angles

One per verifier, in this order:

1. The changed flow, happy path, end to end.
2. Edge inputs on it: {{empty, very long, wrong type, missing auth, repeated calls, …}}
3. Adjacent flows that share the changed code.
4. {{Repo-specific: phone width and slow network for a UI, concurrent calls for an API, …}}

## Evidence

{{What proves a check: a screenshot or short recording for a UI; the request and response, or the command output, for a backend or CLI.}}

Capture recipe — the verifier's captures are the PR's visual evidence:
{{tool and command, sizes or viewports, file naming, e.g. "`chrome-devtools-axi screenshot` at 390 and 1280 px wide, `<flow>-<state>-<width>.png`", "the generated PDF itself", "the command and its output as text". Delete if nothing a person sees.}}

## Never

{{Hit production, send real emails/SMS, charge cards, … Delete if none.}}
