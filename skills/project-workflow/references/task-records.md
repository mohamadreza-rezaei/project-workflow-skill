# Task records

Reuse the existing documentation directory, including its casing. In a new project use `Docs/`.

When both a user spec and a plan exist, create a pair at task start. Use the user's local date, a stable lowercase dash-separated task slug, and the same version for both files.

- `YYYY-MM-DD-<task>-v01.spec.md`
- `YYYY-MM-DD-<task>-v01.plan.md`

Translate to English while retaining the complete scope, requirements, constraints, examples, decisions, implementation steps, and acceptance criteria. Preserve details and open questions. On revision, find the highest recorded version for that task across dates and write the next paired version using the revision date. Preserve prior files. If either the spec or plan is missing, record available information in the task note and create the pair once both exist.

Before closing the task, update its short English note with the problem, implementation, and verification. Update the shared `HANDOFF.md` with status, completed work, exact check commands and outcomes, remaining work, and links to the task records. For each acceptance criterion, record the verification method, observed result, evidence, and pass, fail, or blocked status. For criteria awaiting human acceptance, record the specific confirmation needed and keep the criterion open. Preserve unrelated handoff entries. Update the existing changelog section for unreleased changes. Include or link the English Teach as You Code note in the task documentation, with what changed, why it works, and a concept the user can reuse.
