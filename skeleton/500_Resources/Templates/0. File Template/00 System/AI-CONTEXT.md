# AI Context

> This file is the entry point for AI assistants working on this project.
> Humans should read `README.md` first.

---

## Read First (in this order)

1. `00 System/_current-status.md` — where the project is RIGHT NOW
2. `00 System/_ai-feedback.md` — what you've learned about the user's preferences on THIS project
3. `00 System/README.md` — project overview (skim only)
4. `02 Plan/decisions.md` — hardened decisions (treat as constraints)
5. `03 Build/code-location.md` — where the actual implementation lives
6. `04 Run/issue-log.md` — open problems

## Source of Truth

| Type of info | Lives in |
|:---|:---|
| Current project status | `00 System/_current-status.md` |
| Project/product decisions (hard) | `02 Plan/decisions.md` |
| Soft preferences & AI corrections | `00 System/_ai-feedback.md` |
| Setup and implementation details | `03 Build/` |
| Operational history | `04 Run/` |
| Test results | `05 Review/test-report.md` |
| Snapshots & exports | `06 Snapshot/` |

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
- Do not commit secrets — `01 Source/credentials-needed.md` is a checklist, not a vault.

## Update Cadence (what AI must write back)

- After each session → append to `00 System/_changelog.md`
- When user corrects you → write to `00 System/_ai-feedback.md`
- When a key decision is made → write to `02 Plan/decisions.md`
- When status changes → update `00 System/_current-status.md`

## AI Handoff Protocol (cross-tool collaboration)

This template supports sequential handoff across different AI tools
(Claude Code, Codex, Cursor, Gemini, ChatGPT, etc.).

**Before you leave (end of session):**
1. Update `00 System/_current-status.md` — what's done, what's next
2. Append `00 System/_changelog.md` — what happened this session
3. If you learned a user preference → write to `00 System/_ai-feedback.md`
4. If a key decision was made → write to `02 Plan/decisions.md`

**When you arrive (start of session, possibly a different AI):**
1. Read this `AI-CONTEXT.md` first (you are here)
2. Read `00 System/_current-status.md` to know where things stand
3. Read `00 System/_ai-feedback.md` to learn what previous AIs got corrected on
4. Then start work

**Trust the files, not your internal memory.** Each AI tool has its own
session state — but the files are the only truth shared across tools.
