# lz-stack

Personal, portable agent skills for concise technical writing and skill organization.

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

## Installation & Setup

Choose **one** method per machine (don't use both on the same machine or skills will appear twice).

### Option A: Local link (recommended when authoring/editing skills)

Clone the repo and link each folder under `skills/` into `~/.copilot/skills/`:

```powershell
# Windows (PowerShell — creates directory junctions, no admin rights required)
git clone https://github.com/larsandreassv/lz-stack.git
.\lz-stack\install.ps1
```

```bash
# macOS / Linux (creates symlinks)
git clone https://github.com/larsandreassv/lz-stack.git
./lz-stack/install.sh
```

Pull updates anytime with `git pull`. Re-run the install script only when a new `skills/lz-*` folder is added.

### Option B: Copilot plugin (recommended when consuming only)

Install `larsandreassv/lz-stack` directly as a Copilot plugin using `plugin.json` and update via your Copilot plugin manager.
