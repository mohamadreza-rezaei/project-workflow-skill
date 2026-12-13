# Planning and development

## Plan and resume

Read the task and inspect the target before asking questions. Capture the user's goal, current and desired behavior, constraints, affected surfaces, and observable acceptance outcomes. Ask only about unanswered decisions that can change the work or its acceptance.

For a small, clear change, proceed once the outcome is understood. For a new project or a multistage, cross-system, or high-risk change, present a plan even outside Plan Mode. Include scope, criteria, milestones, material side effects, and rollback when relevant. Obtain approval before the first write. Treat explicit authorization to implement the same plan as approval. If scope, a public contract, or material risk changes, explain the impact and get agreement before implementing that part.

For a new project or multi-stage task, use [Planning with Files](https://github.com/OthmanAdi/planning-with-files) for the active plan, findings, and progress. Prefer an installed copy. If unavailable, keep the same information in the project's existing task records.

Before implementation, capture the outcome, milestones, acceptance criteria, demo flows, v1 support boundaries, and out-of-scope work. Record why each deferred item was postponed and what would trigger reconsideration. Use [English task records](task-records.md) for the durable spec and plan.

Update progress and decisions after each milestone. On resumption, read the current plan, findings, and most recent progress, then continue with the first unfinished step. At handoff, record final decisions, verification, unfinished work, and the next step so another agent can resume.

## Service boundaries

Preserve the existing architecture by default. For greenfield work, start with a single deployable service when it meets requirements. Consider microservices when independent deployment, scaling, ownership, or isolation meets a concrete need. Present the proposed boundaries, expected benefit, operational and data costs, migration, and rollback. Obtain and record explicit human approval before adding a service boundary or splitting a deployable. Continue independent work while the decision is pending.

## Development

Reuse existing code and tooling. Implement a small slice against the agreed criteria, run focused checks, and use the results to guide the next slice. Record decisions as they change. Surface scope changes to the user before implementing them.
