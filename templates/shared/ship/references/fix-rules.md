# Fix rules

`ship` fixes every `blocking` and `warning` finding, except the ones below. `nit` findings are never fixed: they appear only in the final report.
Those stay untouched and are reported as open findings.

## Ask, never fix

1. **Product decisions** — the fix changes how an already-shipped flow behaves for the user, questions the intent, or reverses a deliberate choice noted in the intent or commits.
2. **Needs the user** — a secret, a credential, a choice between two valid approaches, missing information.
3. **A failing test** where it's unclear whether the test or the code is wrong.
4. **Losing coverage in an existing test**, as the `testing` skill's rule 1 defines it. Adding, extending and moving as that rule allows is fine.
5. **Anything under `.claude/` or `.agents/`** — a reviewer that can rewrite its own instructions can teach itself to stop reporting a class of bug.
6. Anything `.agents/ship.md` lists under **Never fix**.
7. Any row with `needs_user: yes`.

`ship` may treat a row as one of these even if the reviewer said `needs_user: no` — never the other way round.

## Missing tests are always fixed

A test is missing only where the `testing` skill's "Test behaviour, not edits" rule asks for one: extend the closest test first.

Write the test: red, then green when it pins a code fix.
A new test that passes on its first run → prove it can fail with a throwaway mutation of the code it guards, then restore.
"Needs a harness" is no excuse: reuse the helpers, mocks and fixtures of sibling tests; only if none exist, build the minimal one.
A coverage gap stays open only when no test can be written, naming what you searched.
