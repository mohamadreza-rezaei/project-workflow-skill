# Graphify in the target

During implementation setup, inspect the target for an existing Graphify integration and confirm the installed CLI is available. If absent, install Graphify using the official instructions for the environment and active client. Prefer a local, code-only graph. Use the installed version's documented initial build and incremental update commands. The [Graphify command guide](https://github.com/Graphify-Labs/graphify#common-commands) describes `graphify update .` for incremental code refreshes and `/graphify --update` for agent-managed content refreshes.

Run commands at the target's intended graph root. Build the initial graph when missing. Preserve existing configuration and scope. Check exclusions for secrets, generated files, and dependencies. Keep generated output local unless the target already tracks it. Use local analysis by default and obtain approval before enabling external or paid processing.

| Trigger | Action |
| --- | --- |
| Source, dependency, schema, or configuration changes that affect graph relationships | Refresh incrementally after verifying the task, before handoff. |
| Pull or merge changed graph inputs since the last successful refresh | Refresh at the next implementation kickoff, before relying on the graph. |
| Documentation changes | Refresh the documentation graph only if those files are included and graph-relevant content changed. |
| Cosmetic edits or unchanged graph inputs | Skip refresh. |

Reuse an existing Graphify hook when it covers the same changes and confirm it refreshed successfully before relying on the output. If it runs only after a separately approved commit, refresh manually when needed before handoff. Keep Graphify out of pre-push and avoid installing a duplicate hook. Record failed or blocked setup and refresh steps in the handoff and continue independent verification.
