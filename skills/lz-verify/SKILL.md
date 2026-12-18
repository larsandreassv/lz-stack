---
name: lz-verify
description: Pre-handoff verification checklist covering live end-to-end checks, before/after UI screenshots, and CI/deployment impact. Use when the user invokes /lz-verify or asks to thoroughly verify work before declaring done or opening a PR.
disable-model-invocation: false
user-invocable: true
---
# LZ Verify

Verify that the change actually works end to end before calling it done.

## Checklist

Run every item that applies to the change:

1. **Build & tests:** Run the relevant build, linter, and automated tests covering the modified code.
2. **Live end-to-end check:** Start the affected app/service(s) and exercise the changed behavior against the real flow—not just unit tests—when feasible.
3. **UI evidence (UI changes only):** Capture clean **before and after** screenshots (or recordings) ready to attach to the PR or issue. Inspect the rendered images—and sample keyframes from any recorded video—yourself before handoff to catch blank/white frames, animation glitches, contrast issues, or alignment defects before presenting.
4. **CI & deployment impact:** Check whether config, migrations, environment variables, ports, or pipeline definitions need updates or could break deployment.

## Report Format

End with a compact **Verification** summary that separates:
- **Verified:** What was actually run and observed (with exact commands or evidence).
- **Not verified / skipped:** Anything you couldn't run and why—never imply an unrun check passed.
