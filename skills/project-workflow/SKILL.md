---
name: project-workflow
description: Use when starting a software project, preparing an existing repository, or delivering a change across frontend, backend, infrastructure, native mobile, or a combination of these.
---

# Project workflow

1. **Resolve the target.** Identify the project named in the task, its Git root or approved new location, and the affected components. Resolve ambiguity before writing. Audit [project setup](references/setup.md) for every implementation task. Apply it inside the target, preserving existing conventions and unrelated changes. The skill installation and publisher repository are sources of instructions and samples. For review or planning, report baseline gaps and defer writes.
2. **Agree on the outcome.** Confirm scope and [expected test outcomes](references/verification.md) before implementation. Use [planning and development](references/planning.md) to size the plan and handle architectural decisions. Preserve the English spec and plan at task start using [task records](references/task-records.md). During planning-only work, defer writes until implementation is authorized.
3. **Choose skills and tools.** Follow [discovery and context management](references/discovery.md) before building. Route user-facing drafts, edits, and translations through the [companion skills](references/companions.md).
4. **Build and verify.** Fill target baseline gaps and bring relevant stale setup up to date using [quality gates](references/quality-gates.md) and [Graphify](references/graphify.md). Deliver in small increments and run focused checks after each. Add or update tests, run platform-specific checks, and run `make check-full` for final verification. Refresh the target graph when relevant inputs change. Report observed evidence for every agreed outcome. Treat failed or blocked outcomes as incomplete.
5. **Hand off.** Update the target’s [English task note, shared handoff, and changelog](references/task-records.md). Use Teach as You Code for the learning note and Honest Concise AI for the outcome report. Ask for commit and push authorization after reporting verification, unless the user already granted it for this delivery.
