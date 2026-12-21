---
name: lz-writing
description: Preferred writing style for all written text — documentation, Confluence pages, tickets, proposals, handoffs, summaries, and messages. Use whenever writing, rewriting, or reviewing text.
disable-model-invocation: false
user-invocable: true
---
# LZ Writing

This is the user's preferred style for writing in general. Apply these principles whenever drafting, rewriting, or reviewing text so it is clear, direct, and easy for a busy reader to scan and act on.

## Living convention

Whenever the user expresses an opinion on writing — tone, structure, verbosity, phrasing, or format — **show the exact rule you want to add, change, or remove and ask for confirmation before editing this skill**. Never edit the skill silently. Prune stale rules when adding new ones so this file stays short.

## Core Principles

### 1. Concise & scannable
- Get to the point quickly. Cut filler, throat-clearing, repetition, and anything the reader already knows or can look up faster elsewhere.
- Match length and structure to the size of the subject — don't force a full template or multi-option setup onto something small, and lead with the simplest path.
- Prefer short, plain titles and headings.
- Avoid bloated tables, exhaustive dumps, and prose that merely narrates what something already shows.

### 2. Purpose-driven & motivated
- Anchor on why the reader is opening this and what they need to decide or do.
- Explain *why* a choice, requirement, or step exists — not just the mechanics.
- Lead with what matters most to the reader before diving into lower-level details.

### 3. Direct & grounded
- Write plainly about how things work today — no hype, buzzwords, AI-slop phrasing, or hedging when something is straightforward.
- Skip temporal clutter (status banners, obsolete history, speculative roadmaps) unless the reader specifically asked for it.
- Stick to verified facts. Point to the single source of truth instead of repeating the same details in multiple places.

### 4. Right format for the content
- **Calm, plain language for concepts and flows:** Tell the story simply without unnecessary jargon.
- **Tables or bullet points for structured reference:** Never explain structured items (settings, options, parameters, checklists, comparisons) in conversational prose — use crisp tables or bullets.
- **Visuals only when they help:** Include a simple diagram or chart only when it makes a relationship or flow clearer than a few lines of text. For architecture diagrams, prefer a left-to-right flow, group internal components inside a boundary, and attach external connections to the boundary rather than wiring every external node directly to internals.

## Quick Examples

**Structured details — table or bullets, not prose:**
- *Bad:* "You can set the mode to `auto`, which is the default, or switch it to `manual` if you want to approve each step yourself."
- *Good:*
  - `auto` *(default)* — runs steps automatically.
  - `manual` — pauses for approval before each step.

**Direct & plain — what it does, not buzzwords:**
- *Bad:* "A modern, resilient, event-driven solution leveraging scalable pipelines for seamless cross-platform delivery."
- *Good:* "Sends in-app, push, and email notifications across web and mobile apps."

## Context-Specific References

Load a reference only when writing for that specific format:
- **[Repository documentation](references/repository-docs.md)** — `README.md`, `docs/development.md`, `docs/architecture.md`, and `docs/guides/*`.
