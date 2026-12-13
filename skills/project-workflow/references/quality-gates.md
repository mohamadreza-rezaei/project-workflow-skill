# Target quality gates

## Make and checks

Inspect the target's existing Make rules, native commands, CI, and hook manager. Use the existing Make entry file, including its casing and naming. Create a Makefile only when absent.

- With neither rule present, add a phony `check-full` that runs `scripts/check-full.sh` and a phony `checkfull: check-full` alias.
- With only `check-full`, add `checkfull: check-full`. With only `checkfull`, add `check-full: checkfull`. If both exist, inspect their behavior before editing. Point the legacy entry point at the same full gate where compatible with its existing callers. Preserve unrelated recipes and keep wrappers acyclic.

Use shell scripts under the target's `scripts/` for reusable commands and expose user-facing commands in Make. Reuse existing scripts and run the applicable native tests, lint, formatting validation, type checks, builds, and infrastructure validation. For a shared monorepo gate, run component checks through their existing entry points with their required working directories. Fail on the first unsuccessful required check. If a formatter writes files, expose formatting separately and use its check mode in the gate. If a required tool or environment is missing, report the gate as blocked or failed and identify the prerequisite.

## Git hooks

Inspect effective `core.hooksPath` and the hook manager, including hooks in Git's default directory. Preserve that setup and custom hook logic. Use the existing manager's supported registration mechanism to add checks. In a fresh Git setup, copy the executable [pre-commit](hooks/pre-commit) and [pre-push](hooks/pre-push) samples into the target's `.githooks/` and set `git config --local core.hooksPath .githooks` at that Git root.

Keep pre-commit fast using a staged check such as `git diff --cached --check`. Make pre-push run `make check-full` from the target Git root exactly once and propagate its exit status. Reuse equivalent existing checks, moving duplicated individual checks behind the full gate where appropriate. Verify that a healthy push succeeds and a failed required check blocks it.
