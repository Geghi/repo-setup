<!--
TEMPLATE — a repo review rule file. Copy to `.agents/ship/review/<name>.md`,
fill every {{PLACEHOLDER}}, delete this comment, and add one row to
`.agents/ship/review/index.md`.

One per recurring risk the repo has ACTUALLY hit. Not one per topic that sounds
thorough: `review-general` already covers bugs, written standards and intent.
The file is read by the one reviewer, only when the diff matches its trigger.
No frontmatter: it is a document, not an agent.
-->

# {{Topic}}

{{One or two sentences: the risk this file owns and why it matters in this repo.}}

## Checks

{{A closed list. Each item has: the trigger readable from the diff, the check, and
the incident or rule it comes from.

"Check for security issues" is useless.
"A query against a tenant-scoped table filters by `clinic_id` or goes through
`src/server/**` — source: the foreign-service incident" is a rule.}}

## Detail files

{{Repo-relative path of each deeper document, with the TRIGGER for reading it:
"read whenever the diff touches X". If you cannot name the slice of a diff that
triggers it, put it in this file. Delete the section if there are none.}}

## Known-good patterns — do not flag

{{Deliberate choices that look wrong, each with WHY. The reason stops the same
false positive coming back.}}
