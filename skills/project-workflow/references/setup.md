# Project setup

## Location and templates

The local profile at `~/.config/project-workflow/profile.json` is optional. Resolve an existing project's root from the request and repository. For a new project, use the requested destination or configured `projects_root` and ask only when the location remains unclear. Use configured personal sources only when relevant. Treat empty or omitted profile values as unset.

Follow the repository's existing layout. For a new standalone repo, use `business-technology` under the projects root, for example `looply-laravel`. In a new multi-project product, directories such as `api`, `mainweb`, `infra`, and `mobile` are examples for the components in scope. Preserve each component's intended Git boundary. Confirm the destination is available before scaffolding.

For each new component, use the template explicitly selected by the user, then a configured local template for the technology, then the stack's official setup instructions if neither specifies a template. The optional `templates` map uses technology keys, such as `nextjs`, `laravel`, or `fastapi`, with local directory paths as values. Existing Nitro mappings continue to work. If a selected or configured path is unavailable, ask whether to supply a replacement or use the official setup before scaffolding that component. Start from tracked source and inspect it before copying or sharing it. Exclude template Git metadata, assignment-specific deployment configuration, environment secrets, installed dependencies, caches, and generated outputs. Check copied hooks and CI before activating them. For native mobile, identify the target platforms and available device or emulator. For infrastructure, identify the target environment and its validation command.

## Business Second Brain

At kickoff, check whether the user or the target's existing instructions already identify a Business Second Brain. If its location is unknown, ask once whether the project has one and request its path. It can be a Markdown file or directory outside the repository, such as a sibling of the backend and frontend. Reuse an answer already given for this project in the current conversation. If there is none, continue using the available project context. If a location was given but cannot be accessed, report the issue and ask for an accessible location only when the missing information affects the task.

Read only the relevant Markdown to understand business goals, terminology, constraints, and acceptance criteria. Confirm material conflicts with the user. Treat the source as read-only unless editing it was requested. Keep its path out of the global profile. Keep private paths and source text out of tracked project records unless the user approves including them.

## Project decisions

For new technical projects, ask whether to configure CI/CD, which provider to use (GitHub Actions or GitLab CI/CD), and whether Docker is needed. Use the same quality checks in CI and locally. Configure deployment only within the approved scope. The optional `deployment` map records preferences under `frontend`, `backend`, `mobile`, `infrastructure`, and `dns`. Use relevant preferences when proposing deployment. Require authorization for actual deployment. If a link center is configured, ask separately whether to add the new project.

## Repository baseline

Inspect the target's Git status, instructions, manifests, scripts, checks, docs, and Graphify configuration. In a monorepo, use the shared baseline and affected component commands. In a product containing independent repositories, audit each affected Git root separately. Keep established paths and casing. Add missing files and revise stale guidance relevant to the task.

- Set up or reconcile the target's [quality gates and Git hooks](quality-gates.md) and [Graphify](graphify.md).
- Add or update concise `AGENTS.md` and `CLAUDE.md` when needed. In the active client's always-on project instructions, add or maintain a rule to load and follow `project-workflow` before every development task and through verification and handoff. Keep reviews and planning read-only. If the skill cannot be loaded, report the issue and pause implementation until it is available. Reuse an existing equivalent rule. Make client-specific guidance refer to the shared instructions when the client supports that mechanism, and preserve client-specific rules. Document the real setup, usage, contribution, changelog, docs, and script entry points in a short README.
- Keep `CONTRIBUTING.md` aligned with setup, hooks, and verification. Maintain `.env.example` with example values for the target's environment variables. Initialize `CHANGELOG.md` if missing. Use [task records](task-records.md) for docs, handoff, and changelog updates.
- When the user requests project-wide reuse or repeated use shows a skill is needed for reproducible team work, propose recording the source and skill in the target. With approval, use the project-scope installer to update `skills-lock.json` and verify restoration with `npx skills install` in a clean checkout. Ignore restorable copies as appropriate and keep project-authored skills tracked. If the team requires `project-workflow`, combine project installation with its always-on instruction above. Add an MCP configuration only for a necessary and approved server at the active client's documented project path. Commit only shareable configuration after commit approval. Keep tokens and machine-specific settings local.
- On an authorized GitHub publication, check public-facing files for secrets and private material. Set the description, repository topics, and a relevant homepage or docs link if available. Verify the resulting visibility and remote.
