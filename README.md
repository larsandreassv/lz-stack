# lz-stack

Personal, portable agent skills.

## Highlights

- **Consistent voice everywhere:** `lz-writing` applies concise, scannable prose and structured reference tables across docs, tickets, handoffs, and summaries.
- **Zero-drift local sync:** Per-skill junctions/symlinks let edits made during a session land directly in git.
- **Drop-in sharing:** Packaged with `plugin.json` so others can install and update directly from GitHub.
- **Portable by default:** No hardcoded user paths, machine paths, or company-specific config.

## Skills

| Skill | Purpose |
| --- | --- |
| `lz-writing` | Preferred general writing style, with format-specific references (such as `references/repository-docs.md`). |
| `lz-skills` | Routing map and authoring rules for deciding where skills belong and keeping them lean and portable. |
| `lz-jira-attachments` | Upload files to Jira issues and embed before/after screenshots inline in comments or descriptions. |
| `lz-clean-build-outputs` | Remove recognized untracked build-output directories from isolated session worktrees. |
| `lz-discuss` | Strictly read-only design and brainstorming mode for exploring options before implementing. |
| `lz-draft` | Chat-only drafting mode for tickets, comments, PR descriptions, docs, and messages before posting or saving. |
| `lz-verify` | Pre-handoff verification checklist covering live end-to-end checks, before/after UI screenshots, and CI/deployment impact. |

## Install

Tell your agent: *"Install the skills from `https://github.com/larsandreassv/lz-stack`."*

Or install as a Copilot plugin (`plugin.json`), or clone and run `./install.ps1` (Windows) / `./install.sh` (macOS/Linux) to link `skills/*` into `~/.copilot/skills/`. Use one method per machine so skills aren't duplicated.
