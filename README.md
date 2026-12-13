# Project Workflow

An agent skill for starting projects and delivering changes across frontend, backend, infrastructure, native mobile, and mixed repositories. It guides tool selection, planning, platform-specific verification, and handoff.

```sh
npx skills add mohamadreza-rezaei/project-workflow-skill --skill project-workflow --global
```

In a new Codex session, invoke `$project-workflow` with the project and task. To configure local paths and deployment preferences, copy [profile.example.json](profile.example.json) to `~/.config/project-workflow/profile.json` and edit it locally.

See the [skill](skills/project-workflow/SKILL.md), [task docs](Docs/), [check script](scripts/check-full.sh), [contribution guide](CONTRIBUTING.md), and [changelog](CHANGELOG.md).
