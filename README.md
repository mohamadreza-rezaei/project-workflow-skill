# Project Workflow

An agent skill for starting projects and delivering changes across frontend, backend, infrastructure, native mobile, and mixed repositories. It guides project setup, planning, verification, and handoff.

## Install

Choose your client when prompted:

```sh
npx skills add mohamadreza-rezaei/project-workflow-skill --skill project-workflow --global
```

For a specific client, append `--agent <id>`. Use one `--agent` flag per client when installing for multiple clients. For a team project, run the command from the target repository root and omit `--global`. Keep the generated `skills-lock.json` in version control and use `npx skills install` from the project root to restore locked skills. [Supported agents](https://github.com/vercel-labs/skills/blob/main/docs/agents.md) · [Installer commands](https://github.com/vercel-labs/skills/blob/main/docs/commands.md)

| Client | Installer ID | Always-on project instructions |
| --- | --- | --- |
| Codex | `codex` | `AGENTS.md` |
| OpenCode | `opencode` | `AGENTS.md` |
| VS Code with GitHub Copilot | `github-copilot` | `.github/copilot-instructions.md` or `AGENTS.md` when supported by the active harness |
| Claude Code | `claude-code` | `CLAUDE.md` |
| Grok Build | `grok` | `AGENTS.md` in clients that load it, such as the CLI |

For another client, look up its installer ID in the supported-agent list. For manual installation, copy the entire [skill directory](skills/project-workflow/) into a skill directory documented by that client, keeping `SKILL.md` and `references/` together. Use the same client's persistent project instructions to activate it.

## Use it for every development task

1. Install the skill and open the **target project** in your agent. Add the following to the project's always-on instructions from the table. Preserve existing instructions and keep this rule in version control so it applies to the team.

   > For every development task in this repository, load and follow the `project-workflow` skill before proposing changes or editing files. Read its full instructions and relevant references, then carry the workflow through verification and handoff. Keep review and planning requests read-only. If the skill cannot be loaded, tell the user and pause implementation until it is available.

2. Start a fresh session and give the agent a normal task, such as “Fix checkout rounding and verify the total with a regression test.” The project instructions direct it to load the workflow each time. You can also explicitly invoke `$project-workflow` in Codex or `/project-workflow` in clients that expose skills as slash commands.
3. For the first task, ask the agent to identify the project instruction and skill it loaded before making changes. If either is missing, check the project root, selected client, and skill discovery settings. Installation makes the skill available. The project rule supplies the persistent instruction to use it.

The skill works without a profile. To set private template paths and deployment preferences, copy [profile.example.json](profile.example.json) to `~/.config/project-workflow/profile.json` and edit it locally. Add template paths by technology, such as `nextjs`, `laravel`, or `fastapi`. Unset template entries fall back to the stack’s official project setup. Deployment preferences can cover frontend, backend, mobile, infrastructure, and DNS. This user configuration lives outside projects. If a project has a Business Second Brain, give the agent its Markdown file or directory path at kickoff. The location can differ for each project. See the [skill entry point](skills/project-workflow/SKILL.md) and [target setup guide](skills/project-workflow/references/setup.md).
