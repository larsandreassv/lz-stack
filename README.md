# lz-stack

Personal, portable agent skills.

## Skills

| Skill | Purpose |
| --- | --- |
| `lz-writing` | Preferred general writing style, with format-specific references (such as `references/repository-docs.md`). |
| `lz-skills` | Routing map and authoring rules for deciding where skills belong and keeping them lean and portable. |
| `lz-jira-attachments` | Upload files to Jira issues and embed before/after screenshots inline in comments or descriptions. |
| `lz-clean-build-outputs` | Remove recognized untracked build-output directories from isolated session worktrees. |

## Install

Tell your agent: *"Install the skills from `https://github.com/larsandreassv/lz-stack`."*

Or install as a Copilot plugin (`plugin.json`), or clone and run `./install.ps1` (Windows) / `./install.sh` (macOS/Linux) to link `skills/*` into `~/.copilot/skills/`. Use one method per machine so skills aren't duplicated.
