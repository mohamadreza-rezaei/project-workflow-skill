---
name: project-workflow
description: Start a new software project, prepare an existing repository, or carry a development task through checks, documentation, and handoff. Use for project setup, feature or bug work, and delivery in coding-agent repositories.
---

# Project workflow

1. **Orient.** Read current repository instructions, status, manifests, scripts, checks, and docs. Read the local profile and follow [project setup](references/setup.md) for new projects or missing infrastructure. Preserve existing conventions and unrelated changes.
2. **Capture requirements.** If the user supplied a spec and a plan exists, save the full English versions at task start using [task records](references/task-records.md). During planning-only work, defer writes until implementation is authorized.
3. **Implement and verify.** Add or update tests that exercise the changed behavior or catch a real regression. Run the relevant tests and then run `make check-full` once for final verification. Record commands and observed results. Diagnose failures and distinguish blocked checks from passing checks. Route product copy through the [companion skills](references/companions.md).
4. **Close the task.** Update the English task note, shared handoff, and changelog for project changes. Use Teach as You Code for the learning note and Honest Concise AI for the outcome report. Ask for commit and push authorization after reporting verification, unless the user already granted it for this delivery.
