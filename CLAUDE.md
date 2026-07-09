# CLAUDE.md

**Version:** v0.2 · 2026-07-09 10:33

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

---

**These guidelines are working if:** fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, and clarifying questions come before implementation rather than after mistakes.

Source: [andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills), derived from [Andrej Karpathy's observations](https://x.com/karpathy/status/2015883857489522876).

---

## Tooling available in this project

This project was created from a template. The following infra is already wired up:

- **graphify** (`/graphify`) — turns any folder of files (code, docs, papers, images) into a navigable knowledge graph, plus an Obsidian vault and an audit report. Installed globally (in `~/.claude/skills/`) and as a per-repo post-commit hook by `./setup.sh`. Run `/graphify .` to build a graph of this project. If `/graphify` reports it isn't installed, run `./setup.sh` once.
- **Obsidian vault** — the repo root is an Obsidian vault. Open this folder in Obsidian (File → Open Vault) to browse `CLAUDE.md`, `README.md`, and `notes/` as a linked graph. graphify also writes its own vault to `graphify-out/obsidian/`.
- **MarkItDown** (`markitdown`) — converts PDF, Word (`.docx`), PowerPoint (`.pptx`), Excel (`.xlsx`/`.xls`), images, audio, HTML, CSV/JSON/XML, EPub, ZIP, and YouTube URLs into Markdown. Installed by `./setup.sh`.

## Rule: convert files with MarkItDown first

**Always run a supported non-text file through MarkItDown before reading, extracting, summarizing, or analyzing its contents.** Applicable formats: `.pdf`, `.docx`, `.pptx`, `.xlsx`, `.xls`, images (`.png`, `.jpg`, …), audio (`.wav`, `.mp3`), `.html`, `.csv`, `.json`, `.xml`, `.epub`, `.zip`, and YouTube URLs.

```bash
markitdown <file> -o <file>.md   # then work from the Markdown
```

Exceptions — do NOT route through MarkItDown when:
- The task is to edit/produce a file in its native format (e.g. modify a `.docx` and return a `.docx`) — use the format's own skill (docx/pptx/xlsx/pdf).
- The file is already Markdown or plain text.
- The format isn't supported by MarkItDown — handle it natively.

## Rule: version every document

Every Markdown document this project creates carries a version line immediately under its title (the H1):

```
**Version:** v0.1 · 2026-06-27 14:32
```

- Format: `v<MAJOR>.<MINOR> · <YYYY-MM-DD HH:MM>` (24-hour, local time).
- New documents start at **v0.1**.
- Bump **MINOR** for routine content updates; bump **MAJOR** for a substantive rewrite or formal approval.
- Refresh the date-time stamp on every edit.

## Project-Specific Guidelines

### Rule: PMI folder structure

This project follows a folder structure per PMI guidelines. When adding, changing, or filling in any file or information, place it in the corresponding directory:

- `01-scope/` — scope documents (charter, requirements, scope statements)
- `02-plan/` — project plans and planning documents
- `03-schedule/` — schedules, timelines, milestones
- `04-risk/` — risk registers and risk-related documents
- `05-assets/` — project assets (images, media, resources)
- `06-src/` — source code
- `07-test/` — tests
- `08-validation/` — validation and acceptance documents

Never place files at the repo root (except top-level docs like `CLAUDE.md`/`README.md`). If unsure which directory a file belongs in, ask before creating it.

<!-- Add per-project rules here as the project grows, e.g.: -->
<!-- - Use TypeScript strict mode -->
<!-- - All API endpoints must have tests -->
<!-- - Follow existing error handling patterns in src/utils/errors.ts -->
