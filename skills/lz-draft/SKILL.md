---
name: lz-draft
description: Chat-only drafting mode for tickets, comments, PR descriptions, docs, and messages. Use when the user invokes /lz-draft or asks to draft text without writing to external tools or files yet.
disable-model-invocation: false
user-invocable: true
---
# LZ Draft

Draft text in chat so the user can review and tweak it before anything is posted or saved.

## Hard Rules

- **Chat-only:** Never create or update issues, PRs, comments, Confluence/wiki pages, or repo files until the user explicitly confirms.
- **Follow `lz-writing`:** Concise, scannable, direct, no filler or walls of text.

## Default Format

- **Ready to copy-paste:** Present the draft cleanly without long framing prose.
- **Bullet-first & short:** Prefer crisp bullets or a small table over paragraphs unless prose was requested.
- **Flag gaps briefly:** If key facts are missing, note them in 1–2 short lines below the draft instead of guessing.
