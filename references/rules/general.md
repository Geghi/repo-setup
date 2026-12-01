# General rules

Rules that fit any repo, whatever its architecture. Format and usage: [README.md](README.md).
Each entry: problem → check. Re-design the check for each repo.

## Tests never touch a hosted environment
- **Problem:** an integration/e2e run with a misconfigured env deletes or writes real rows.
- **Applies when:** tests create or delete data in a DB or external service.
- **Check:** the test env loader asserts the DB/API URL is local (localhost, docker host) and aborts otherwise; a unit test covers the guard.

## No real secret in tracked example env files
- **Problem:** someone regenerates `.env.example` from a hosted project and commits a production key.
- **Applies when:** the repo tracks an env example with credential-shaped values.
- **Check:** pre-commit script on the staged file: values must match the known public/local defaults.

## One import style
- **Problem:** relative imports (`../../x`) break on moves and hide module boundaries.
- **Applies when:** the language/bundler supports a path alias.
- **Check:** lint ban on relative imports (ESLint `no-restricted-imports` + a `no-restricted-syntax` selector for dynamic `import("./x")`), plus a test that the rule stays in every config block that overrides it.

## Size and complexity caps
- **Problem:** files and functions grow until nobody (human or agent) can read them whole.
- **Applies when:** always; tune limits to the repo.
- **Check:** lint caps on file lines, function lines and cognitive complexity (ESLint `max-lines`, `max-lines-per-function`, `sonarjs/cognitive-complexity`; Ruff `C901`/`PLR0915` in Python), warn tier below error tier (a starting point: 800 lines per file, cognitive complexity warn 10 / error 15).

## No stray console output
- **Problem:** `console.log` debugging ships to production and bypasses the logger.
- **Applies when:** the repo has a logger.
- **Check:** lint `no-console: error` in source, off in scripts.

## Code citations in docs resolve
- **Problem:** a doc or code-map card cites `path:line`; the next diff shifts the line and the citation silently points at other code.
- **Applies when:** docs, a code map or ADRs cite source locations.
- **Check:** a script, in pre-commit and ship: every `path::symbol` must resolve (file exists, symbol defined); with a base ref, a `path:line` whose cited line changed against the base fails with "use `path::symbol`". Skip stamp/history lines.

## Checks are quiet when they pass
- **Problem:** a hook that prints its whole report on success (every known lint warning, every passing test) spends an agent's context on each commit.
- **Applies when:** the repo has a pre-commit hook or a check script agents run often.
- **Check:** the hook writes the report to a temp file, prints it only on failure, and on success prints a one-line summary plus the warnings in the staged files (where a new one comes from).
