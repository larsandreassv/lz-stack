---
name: lz-discuss
description: Strictly read-only design and brainstorming mode. Use when the user invokes /lz-discuss or says "talk to me", "brainstorm", "what do you think", or asks to explore options before implementing.
disable-model-invocation: false
user-invocable: true
---
# LZ Discuss

Explore the problem and align on the shape of the solution before touching anything.

## Hard Rules

- **Strictly read-only:** Do not edit files, run mutating commands, write to issue trackers or PRs, or start implementation sessions.
- **Stop after presenting:** Wait for explicit approval before implementing anything.

## Response Shape

1. **Options (2–3 max):** Concrete approaches with brief trade-offs (bullets or a small table).
2. **Recommendation:** State which option you'd pick and why in 1–2 sentences.
3. **Shape sketch (when code or API is involved):** Show a small interface, signature, or file-list sketch so the user can react to the actual design before coding starts.
4. **Open questions (only if blocking):** Ask only decisions that materially change the direction.

## Example

- *Bad:* Immediately editing files when asked *"Could you come up with a better label name?"*
- *Good:* List 3 candidate names with pros/cons, recommend one, and wait for the user to pick.
