# Repository Documentation

Format-specific structures for repository docs. Always apply the general writing style in `../SKILL.md` first.

- **Length:** Aim for ~50–110 lines per doc; cut anything a developer gets faster from the code, compiler, or IDE.
- **Filenames & titles:** Keep them short and plain (`deployment.md` / `# Deployment`, not `deploying-an-environment.md`).
- **Strictly as-is:** Omit version numbers, phase/roadmap banners, and details that rot as soon as code changes. Verify every command, config key, secret name, and relative link against the repo.

---

## `README.md`

### Structure (in order; omit a subsection only when it truly does not apply)

1. **Title & one-line pitch**
   - `# <RepoName>` followed by one plain-language sentence stating what the service/app does.
   - No implementation jargon or buzzwords (avoid "async", broker names, framework names, or internal architecture terms).

2. **`## Highlights`**
   - 4–6 short bullets (`- **Feature:** concise benefit`).
   - Describe **what it does for us** (capabilities, scale/reliability, user-facing features), not underlying libraries or implementation.
   - One short line per bullet.

3. **`## Installation & Setup`**
   - **Prerequisites:** one line with required SDKs/tools.
   - **Run command:** the single command to start locally (e.g. `aspire run`), plus one short sentence explaining what starts and wires up automatically.
   - **`### Local secrets` (if needed):** what works out of the box vs. the exact `user-secrets` / env commands needed for auth or external integrations, plus a one-line list of useful flags.
   - **`### Companion repos` (if the repo works with other repos):**
     - Explain clearly that this repo works closely with those repos and that local orchestration (e.g. Aspire `AppHost`) is configured to run them together from the same run command.
     - Link directly to each companion GitHub repository with a short description of its role.
     - State explicitly whether companion resources start automatically or must be cloned locally and started manually from the Dashboard.
     - Explain how paths are discovered (e.g. sibling folders) and how to override them (Dashboard action or CLI).
   - Write setup sections directly — do not frame core workflows or companion-repo wiring as "optional".

4. **`## Local Development Tools`**
   - Short bullet list of local dev tools wired up automatically (Aspire Dashboard traces/logs, test workbench, dev mail inbox like MailDev, mobile emulator/logcat, DB viewer, local API/guide docs).

5. **`## Build & Test`**
   - Minimal copy-pasteable build and test commands in one fenced block.

6. **`## Documentation`**
   - Thin hub of 3–5 verified relative links into `docs/`.

---

## `docs/development.md`

Write `development.md` as a **task-oriented playbook (~80–110 lines)** for day-to-day workflows, not a textbook tour of the repository. Link back to `README.md` for initial setup instead of repeating it.

### Structure

1. **`## How Local Development Works`**
   - One short paragraph explaining what `aspire run` (or the local runner) starts on its own for core development.
   - A 3-bullet standalone testing flow when applicable:
     - **Trigger traffic:** how to simulate events/requests (e.g. SimpleClient).
     - **See what happened:** the easiest place to inspect results (e.g. Admin UI / Dashboard).
     - **Check channel output:** where side effects show up (e.g. MailDev, Android emulator).
   - One short paragraph explaining companion-repo dependencies when testing end-to-end (linking to each repo and pointing to `README.md` for path config).

2. **Non-obvious task sections (include only what the code/compiler won't tell you):**
   - **`## Auth & Admin RBAC`** — local dev auth vs. exact `user-secrets` and bootstrap flow for real OIDC login.
   - **`## Running Tests`** — copy-pasteable commands only (fast loop, Docker/integration tests, full suite, frontend tests).
   - **`## Database & Migrations`** — where migrations vs. repeatable scripts live and real SQL gotchas (e.g. never edit merged migrations, `SET QUOTED_IDENTIFIER ON`).
   - **`## Adding a Feature`** — 4-bullet checklist for repo conventions (vertical slices, visibility, central package management); let architecture tests enforce the rules instead of writing essays about them.
   - **`## Frontend & Docs`** — standalone `npm` commands when iterating outside Aspire.
   - **`## Common Gotchas`** — 3–5 genuinely useful troubleshooting bullets (Docker not running, SQL persistence flag, avoiding duplicate AppHosts, missing push/external creds).

---

## `docs/architecture.md`

Write `architecture.md` as a **calm, plain-English explanation (~50–70 lines)**, NOT a dense specification dump. A developer should finish reading it in under a minute and *understand* how the system works without holding 30 implementation details in their head.

### Rules
- **Explain, don't info-dump:** Tell the story of how data/requests flow and *why* the main design choices exist. Keep prose high-level — skip exact API paths, event/class names, table names, SQL hints, HTTP headers, and error-code tables (those belong in code, ADRs, or guides).
- **Production-only diagram:** Show the real production architecture — omit local dev stand-ins (e.g. local mail sinks, test clients, local-only brokers) from the diagram and list them under **Resources → Local development** instead.
- **Full service names:** Use explicit project/service names (e.g. `MyService.Worker`, `MyService.Api`), not generic labels like `Worker` or `Api`.
- **Separate channels & clients:** Split distinct outputs and distinct clients (e.g. Web, Mobile, Admin UI) into their own nodes.
- **Show the center of gravity:** Keep one clean Mermaid diagram (~8–11 nodes). When a database acts as the queue/state hub, place it between `Ingest` and `Dispatch` so the save-then-work flow is immediately obvious.
- **Link source folders inline:** Link project and resource names directly to their source directories (e.g. `../src/...`) instead of adding a separate Code Layout section.

### Structure
1. **One-line opener** — what the service receives and delivers.
2. **`## How It Works`** — 1 simple Mermaid diagram + 3–5 numbered plain-English steps walking through the lifecycle end to end.
3. **`## Why It's Built This Way`** — 3–4 short bullets explaining the *reasoning* behind the core architectural choices.
4. **`## Authentication & Authorization`** *(when applicable)* — split into `### Authentication` (how APIs authenticate with a link to the identity provider repo, plus any trusted internal pipelines) and `### Authorization *(owned by <owner>)*` (what regular users can access vs. how elevated/admin permissions work).
5. **`## Resources`** — short one-line explanation of each runtime resource and local dev resource, with inline links to source folders.
6. **`## Key Libraries`** — compact grouped list of the main libraries used (no version numbers that rot).
7. **`## Deeper Details`** — 2–4 links to ADRs, `development.md`, and detailed guides.

---

## `docs/guides/*`

- **Short, direct filenames:** e.g. `deployment.md`, `sending-a-notification.md`, `operations-and-troubleshooting.md`.
- **Deployment / environment setup guides:** Structure around provisioning a new environment — (1) Azure & external resources to provision, (2) Key Vault secret names (`--`) table, (3) App settings table (key, possible values/format, what it does), (4) Frontend/UI env vars table if applicable, (5) short first-boot checklist.
- **Operations guides:** Lead with Admin UI / operator playbooks before low-level diagnostics.
- **No one-time migration playbooks** in evergreen guides.

---

## Do NOT include (in any repo doc)

- **No diagrams in `README.md`** — keep architecture diagrams in `docs/architecture.md`.
- **No giant resource or directory tables** — they duplicate `AppHost`/the file tree and go stale immediately.
- **No code or CI narration** — never summarize `Directory.Build.props`, `azure-pipelines.yml`, or individual test classes in prose.
- **No phase/roadmap/status banners** (e.g. "Phase 0–3 complete").
- **No unverified links, flags, or commands** — verify every relative link, config key, and CLI command exists in the repo before finishing.
