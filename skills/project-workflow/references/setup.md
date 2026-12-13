# Project setup

## Location and templates

Read `~/.config/project-workflow/profile.json` if present. Its keys are `projects_root`, `templates.nextjs`, `templates.laravel`, `personal.brain`, `personal.github_profile_repo`, `personal.portfolio`, `personal.link_center`, `deployment.frontend`, and `deployment.dns`. Use personal sources only when relevant to the task. Ask for the projects root if it cannot be resolved from the profile or user request.

Follow the repository's existing layout. For a new standalone repo, use `business-technology` under the projects root, for example `looply-laravel`. In a new multi-project product, directories such as `api`, `mainweb`, `infra`, and `mobile` are examples for the components in scope. Preserve each component's intended Git boundary. Confirm the destination is available before scaffolding.

Use approved templates and the stack's native build and test tools. The configured Nitro templates are options for new Next.js and Laravel projects. If a requested template is unavailable, ask the user to select a replacement. Start from tracked source and inspect it before copying or sharing it. Exclude template Git metadata, assignment-specific deployment configuration, environment secrets, installed dependencies, caches, and generated outputs. Check copied hooks and CI before activating them. For native mobile, identify the target platforms and available device or emulator. For infrastructure, identify the target environment and its validation command.

## Project decisions

For new technical projects, ask whether to configure CI/CD, which provider to use (GitHub Actions or GitLab CI/CD), and whether Docker is needed. Use the same quality checks in CI and locally. Configure deployment only within the approved scope. The profile can supply preferences for the frontend host and DNS provider. Ask separately whether to add a new project to the configured link center.

Assess whether a code graph would help navigate the codebase or understand dependencies. If warranted, use the project's existing Graphify integration or consult the official Graphify setup instructions before adding it. Keep generated graphs out of version control unless the repo intentionally tracks them.

## Repository baseline

- Inspect the active hook manager and existing `core.hooksPath` before making changes. For a fresh Git setup, install executable [.githooks samples](hooks/) in `.githooks/` and run `git config --local core.hooksPath .githooks` from the repo. For an existing manager, integrate equivalent checks into its active hooks and preserve custom behavior.
- Put reusable project commands in `scripts/*.sh` and expose user-facing commands in Make. Reuse an existing `makefile` or `Makefile`. Provide `check-full` for the stack's lint, format check, type check, tests, and build where applicable. Make the checks read-only where practical and propagate every failure. Keep the pre-commit gate fast and pre-push comprehensive.
- Add or update concise `AGENTS.md` and short client-specific instructions such as `CLAUDE.md`. Provide `.env.example` with example values, `CONTRIBUTING.md`, `CHANGELOG.md`, and a short README covering purpose, install, contribution, changelog, docs, and scripts.
- When skills are relevant, use the skills installer to generate or update `skills-lock.json`. Install project dependencies locally, ignore restorable remote copies as needed, and keep project-authored skills tracked. Expose a Make entry point for restoring locked skills where supported. Add required MCP configuration at the active client's documented project path and include only shareable settings in the next approved commit.
- On an authorized GitHub publication, check public-facing files for secrets and private material. Set the description, repository topics, and a relevant homepage or docs link if available. Verify the resulting visibility and remote.
