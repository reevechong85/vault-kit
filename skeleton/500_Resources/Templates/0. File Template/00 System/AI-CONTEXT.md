# AI Context

> This file is the entry point for AI assistants working on this project.
> Humans should read `README.md` first.
> **The "Read First" list below is the single authoritative read order** —
> other docs (vault CORE_RULES, 600_Projects/README.md) point here.

---

## Read First (in this order)

1. `00 System/_current-status.md` — where the project is RIGHT NOW
2. `00 System/_ai-feedback.md` — what you've learned about the user's preferences on THIS project
3. `02 Plan/decisions.md` — hardened decisions (treat as constraints)
4. `00 System/README.md` — project overview (skim only)
5. `03 Build/code-location.md` — where the actual implementation lives (if the project has code)

## Source of Truth

| Type of info | Lives in |
|:---|:---|
| Current project status | `00 System/_current-status.md` |
| Project/product decisions (hard) | `02 Plan/decisions.md` |
| Soft preferences & AI corrections | `00 System/_ai-feedback.md` |
| Setup and implementation details | `03 Build/` |
| Operational history | `04 Run/` (dated files) |
| Reviews, reports, retrospectives | `05 Review/` (dated files) |
| Snapshots & exports | `06 Snapshot/` |
| Credentials this project needs | `.env.example` (checklist only — real values live in `.env`, never committed) |

## Logs & Records Convention

`04 Run/` and `05 Review/` start EMPTY on purpose. Do not pre-create log files.
When something happens worth recording, create a dated file:

```text
04 Run/YYYY-MM-DD-topic.md      (a run, an incident, an operation)
05 Review/YYYY-MM-DD-topic.md   (a test report, a review, findings)
```

Dated files = history. Underscore files (`_current-status.md`) = current truth.
Never mix the two: AI assistants over-trust old files when they are mixed.

## Project Goal

Describe the goal in 3-5 bullets.

## Current Constraints

- Constraint 1
- Constraint 2
- Constraint 3

## Do Not

- Do not rely on anything inside `99 Archive` unless the user asks for historical material.
- Do not assume credentials or live access are configured unless `_current-status.md` says so.
- Do not perform destructive actions unless the user explicitly asks.
- Do not commit secrets — real values go in `.env` (gitignored); `.env.example` is a checklist, not a vault.

## Update Cadence (what AI must write back)

- After each session → append to `00 System/_changelog.md`
- When user corrects you → write to `00 System/_ai-feedback.md`
- When a key decision is made → write to `02 Plan/decisions.md`
- When status changes → update `00 System/_current-status.md` (including the Last-updated date)

## AI Handoff Protocol (cross-tool collaboration)

This template supports sequential handoff across different AI tools
(Claude Code, Codex, Cursor, Gemini, ChatGPT, etc.).
The root `CLAUDE.md` / `AGENTS.md` / `GEMINI.md` symlinks all point to this file,
so every tool auto-loads the same context.

**Before you leave (end of session):**
Run the Update Cadence list above — status, changelog, feedback, decisions.

**When you arrive (start of session, possibly a different AI):**
Read this `AI-CONTEXT.md`, then follow the "Read First" list at the top. Then start work.

**Trust the files, not your internal memory.** Each AI tool has its own
session state — but the files are the only truth shared across tools.
