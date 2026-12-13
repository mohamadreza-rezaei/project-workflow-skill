---
name: project-workflow
description: Use when starting a software project, preparing an existing repository, or delivering a change across frontend, backend, infrastructure, native mobile, or a combination of these.
---

# Project workflow

1. **Orient.** Read repository instructions, status, relevant manifests, checks, and docs. Preserve existing conventions and unrelated changes. Read the local profile and follow [project setup](references/setup.md) for new projects or missing infrastructure.
2. **Agree on the outcome.** Confirm scope and [expected test outcomes](references/verification.md) before implementation. Use [planning and development](references/planning.md) to size the plan and handle architectural decisions. Preserve the English spec and plan at task start using [task records](references/task-records.md). During planning-only work, defer writes until implementation is authorized.
3. **Choose skills and tools.** Follow [discovery and context management](references/discovery.md) before building. Route user-facing drafts, edits, and translations through the [companion skills](references/companions.md).
4. **Build and verify.** Deliver in small increments and run focused checks after each. Add or update tests, run platform-specific checks, and run `make check-full` for final verification. Report observed evidence for every agreed outcome. Treat failed or blocked outcomes as incomplete.
5. **Hand off.** Update the English task note, shared handoff, and changelog. Use Teach as You Code for the learning note and Honest Concise AI for the outcome report. Ask for commit and push authorization after reporting verification, unless the user already granted it for this delivery.
