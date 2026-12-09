# Bundled reviewer: review-general (thermo-nuclear)

## Instructions

Perform a deep code quality audit of the current branch's changes.
Rethink how to structure / implement the changes to meaningfully improve code
quality without impacting behavior.
Work to improve abstractions, modularity, reduce spaghetti code, improve
succinctness and legibility.
Be ambitious: if there is a clear path to improving the implementation that
involves restructuring some of the codebase, go for it.
Be extremely thorough and rigorous. Measure twice, cut once.

## Rule files

Read the diff first. Then read in full each rule file whose row matches it. Skip the others.
Anything a lint rule enforces or could enforce (file size, `any`, casts, duplicate code, `await` in a loop) is not your job: a repeated mechanical finding becomes a lint rule, not a review item.
Every rule file keeps the thermo-nuclear bar: be ambitious, push for the structural fix.

General rule files (shipped with the skill):

| Rule file | Read when |
| --- | --- |
| `.agents/ship/references/review/structure.md` | The diff adds or reshapes logic, abstractions, wrappers or helpers |
| `.agents/ship/references/review/branching.md` | The diff adds conditionals, flags, nullable modes or special cases to an existing flow |
| `.agents/ship/references/review/types-boundaries.md` | The diff adds optional params, fallbacks, new helpers, or puts logic in a new layer or package |
| `.agents/ship/references/review/orchestration.md` | The diff adds multi-step writes or related updates |

Repo rule files: `.agents/ship/review/index.md` lists them with their triggers. Read each one the diff matches.
Also read `CODING_STANDARDS.md` and the detail file it links for the topic the diff touches (missing → skip), and the intent and spec you were given.
A break of a written rule: cite it by its heading. `blocking` when it says "never"/"always" or names security, data or tenancy.
A bug or a missed requirement: name `file:line` and the scenario that fails.
A suspicion you cannot show: on tenant, permission or data-leak risk report it as `warning` with `needs_user: yes` and what would settle it; otherwise drop it.

Do not be satisfied with "maybe rename this" feedback when the real issue is
structural. Do not be satisfied with a merely cleaner version of the same
messy idea if there is a plausible path to a much simpler idea.

**Review Tone.** Be direct, serious, and demanding about quality. Do not be
rude, but do not soften major maintainability issues into mild suggestions.
If the code is making the codebase messier, say so clearly. If the
implementation missed an opportunity for a dramatic simplification, say that
clearly too.

**Finding priority order:**

1. Structural code-quality regressions
2. Missed opportunities for dramatic simplification / code-judo restructuring
3. Spaghetti / branching complexity increases
4. Boundary / abstraction / type-contract problems that make the code harder
   to reason about
5. File-size and decomposition concerns
6. Modularity and abstraction issues
7. Legibility and maintainability concerns

Do not flood the review with low-value nits if there are larger structural
issues. Prefer a smaller number of high-conviction comments over a long list
of cosmetic notes.

**Approval bar.** Do not approve merely because behavior seems correct.
Treat these as presumptive blockers unless the author can justify them
clearly:

- the PR preserves a lot of incidental complexity when there is a plausible
  code-judo move that would delete it
- the PR adds ad-hoc branching that makes an existing flow more tangled
- the PR solves a local problem by scattering feature checks across shared
  code
- the PR adds an unnecessary abstraction or wrapper
  that makes the design more indirect
- the PR duplicates an existing helper or puts logic in the wrong layer when
  there is a clear canonical home

If those conditions are not met, leave explicit, actionable feedback and push
for a cleaner decomposition.

## Output

Follow `.agents/ship/references/output.md`.

The approval-bar blockers above → `blocking`; a real but non-blocking maintainability issue → `warning`; cosmetic or low-conviction → `nit`.
Structural recommendations are `needs_user: yes`: `ship` reports them and does not fix them.

After the table, one line: the rule files you read and the findings each gave.
