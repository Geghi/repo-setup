<!--
TEMPLATE — the review entry file. Copy to `.agents/ship/review/index.md`, fill
every {{PLACEHOLDER}}, delete the rows that don't apply, delete this comment.
-->

# Review rules — {{repo-name}}

`review-general` reads this file first.
It reads each rule file below whose trigger the diff matches, and no other.
A new rule file: add it next to this one and add one row here.

| Rule file | Read when the diff touches |
| --------- | -------------------------- |
| `.agents/ship/review/tests.md` | {{test paths, e.g. `tests/**`; delete the row if the repo has no tests}} |
| `.agents/ship/review/query-flow.md` | {{data access, e.g. `db.from(...)` or `src/server/queries/**`; delete if none}} |
| `{{.agents/ship/review/<name>.md}}` | {{the paths or kind of change that carries this risk}} |

## Never flag

{{Deliberate patterns that look wrong, each with WHY it is deliberate. Grows by hand. Delete if none.}}
