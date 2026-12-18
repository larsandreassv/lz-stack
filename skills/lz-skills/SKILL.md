---
name: lz-skills
description: Routing and authoring rules for creating, moving, or updating agent skills. Use whenever the user asks to create, edit, organize, or sync a skill.
disable-model-invocation: false
user-invocable: true
---
# LZ Skills

Use this map to decide where a skill belongs and how to keep it clean and synced.

## Where Skills Belong

| Scope | Location | Naming | Sync |
| --- | --- | --- | --- |
| **Personal, shareable** | `lz-stack` repo (`skills/`) | `lz-<name>` | Linked into `~/.copilot/skills/` via `install.ps1` / `install.sh`; commit & push `lz-stack`. |
| **Company / org-specific** | Private `dotfiles` or internal repo | `<org>-*` or workflow name | Keep internal URLs, org/team names, and company workflows out of `lz-stack`. |
| **Repo-specific** | `<repo>/.github/skills/` | Short task name | Committed with the repository itself. |

Third-party skills installed from other authors stay in `~/.copilot/skills/` untouched — do not fold them into `lz-stack`.

## Authoring Rules

- **Don't duplicate repo docs as skills:** If a workflow already lives in `docs/` or `README.md`, link to it from `AGENTS.md` instead of copying it into `.github/skills/`. Reserve skills for reusable cross-repo habits or strict mode/tool guardrails.
- **Ask before editing:** Never modify an existing skill silently. Name the proposed rule or change and get confirmation first.
- **Keep skills portable:** Never hardcode user-specific or machine-specific paths, usernames, or internal URLs in shareable skills. Use relative paths, `~`, or resolve paths dynamically from the skill's own location.
- **Keep `SKILL.md` short (~50–80 lines):** Put universal principles in `SKILL.md` and push format- or domain-specific checklists into `references/*.md` so they load only when needed.
- **Anchor with examples:** Include 1–3 tiny *Bad → Good* examples rather than piling on abstract adjectives.
- **Prune when updating:** Remove or merge stale rules when adding new ones so skills don't bloat over time.
- **Write in `lz-writing` style:** Concise, scannable, direct, and tables/bullets for structured reference.

## Adding or Updating a Skill in `lz-stack`

1. Locate the `lz-stack` checkout by resolving the link target of `~/.copilot/skills/lz-skills` (the repo root is `../..`) or checking the user's configured repos.
2. Edit or create the skill under `<lz-stack>/skills/lz-<name>/`.
3. If it is a new skill folder, run `<lz-stack>/install.ps1` (Windows) or `install.sh` (macOS/Linux) to link it into `~/.copilot/skills/`.
4. Offer to commit and push `lz-stack`.
