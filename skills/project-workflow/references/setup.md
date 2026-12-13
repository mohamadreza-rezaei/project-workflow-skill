# Project setup

## Location and templates

Read `~/.config/project-workflow/profile.json` if present. Its keys are `projects_root`, `templates.nextjs`, `templates.laravel`, `personal.brain`, `personal.github_profile_repo`, `personal.portfolio`, `personal.link_center`, `deployment.frontend`, and `deployment.dns`. Use personal sources only when relevant to the task. Ask for the projects root if it cannot be resolved from the profile or user request.

Follow the repository's existing layout. For a new standalone repo, use `business-technology` under the projects root, for example `looply-laravel`. In a new multi-project product, directories such as `api`, `mainweb`, `infra`, and `mobile` are examples for the components in scope. Preserve each component's intended Git boundary. Confirm the destination is available before scaffolding.

Use approved templates and the stack's native build and test tools. Use the configured Nitro template for new Next.js and Laravel projects. If the required template is unconfigured or unavailable, ask the user to select a replacement before scaffolding that component. Start from tracked source and inspect it before copying or sharing it. Exclude template Git metadata, assignment-specific deployment configuration, environment secrets, installed dependencies, caches, and generated outputs. Check copied hooks and CI before activating them. For native mobile, identify the target platforms and available device or emulator. For infrastructure, identify the target environment and its validation command.

## Project decisions

For new technical projects, ask whether to configure CI/CD, which provider to use (GitHub Actions or GitLab CI/CD), and whether Docker is needed. Use the same quality checks in CI and locally. Configure deployment only within the approved scope. The profile can supply preferences for the frontend host and DNS provider. Ask separately whether to add a new project to the configured link center.

## Repository baseline

Inspect the target's Git status, instructions, manifests, scripts, checks, docs, and Graphify configuration. In a monorepo, use the shared baseline and affected component commands. In a product containing independent repositories, audit each affected Git root separately. Keep established paths and casing. Add missing files and revise stale guidance relevant to the task.

- Set up or reconcile the target's [quality gates and Git hooks](quality-gates.md) and [Graphify](graphify.md).
- Add or update concise `AGENTS.md` and `CLAUDE.md` when needed. In the active client's always-on project instructions, add or maintain a rule to load and follow `project-workflow` before every development task and through verification and handoff. Keep reviews and planning read-only. If the skill cannot be loaded, report the issue and pause implementation until it is available. Reuse an existing equivalent rule. Make client-specific guidance refer to the shared instructions when the client supports that mechanism, and preserve client-specific rules. Document the real setup, usage, contribution, changelog, docs, and script entry points in a short README.
- Keep `CONTRIBUTING.md` aligned with setup, hooks, and verification. Maintain `.env.example` with example values for the target's environment variables. Initialize `CHANGELOG.md` if missing. Use [task records](task-records.md) for docs, handoff, and changelog updates.
- When skills are relevant, use the skills installer to generate or update `skills-lock.json`. Install project dependencies locally, ignore restorable remote copies as needed, and keep project-authored skills tracked. Expose a Make entry point for restoring locked skills where supported. Add required MCP configuration at the active client's documented project path and include only shareable settings in the next approved commit.
- On an authorized GitHub publication, check public-facing files for secrets and private material. Set the description, repository topics, and a relevant homepage or docs link if available. Verify the resulting visibility and remote.
