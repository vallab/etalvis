# Project Template

A starter template with coding-agent guardrails and knowledge-graph tooling pre-wired, so any new project starts with the same infra.

## What's included

- **`CLAUDE.md`** — [Karpathy behavioral guidelines](https://github.com/multica-ai/andrej-karpathy-skills) for Claude Code / Cowork: think before coding, simplicity first, surgical changes, goal-driven execution. Plus a project-specific section to fill in.
- **`.cursor/rules/karpathy-guidelines.mdc`** — the same guidelines as an always-on Cursor rule.
- **graphify** — `/graphify` turns any folder (code, docs, papers, images) into a navigable knowledge graph + Obsidian vault + audit report. Installed by `setup.sh`.
- **Obsidian vault** — the repo root is a vault (`.obsidian/` + `notes/`). Open the folder in Obsidian to browse your markdown as a linked graph.
- **`.gitignore`** — ignores graphify output, Obsidian local state, and common OS/editor junk.

## Use this template for a new project

1. Copy this folder to your new project's location (a fresh copy, without the old `.git/`):
   ```bash
   cp -R "claude setup a template project" my-new-project
   rm -rf my-new-project/.git
   cd my-new-project
   ```
2. Run the one-time setup:
   ```bash
   ./setup.sh
   ```
   This initializes git, installs graphify (`pip install graphifyy && graphify install`), installs the per-repo post-commit graph hook, and installs the Obsidian app (macOS via Homebrew, otherwise it points you to the download).
3. Open the folder in Claude Code / Cowork and build the project's graph:
   ```
   /graphify .
   ```

## Notes

- graphify installs its `/graphify` skill globally (`~/.claude/skills/`), so once `setup.sh` has run on a machine, every copied project gets `/graphify` automatically.
- graphify output lives in `graphify-out/` (gitignored) — rebuild any time. It includes `graph.html`, `GRAPH_REPORT.md`, and its own Obsidian vault.
- Obsidian: File → Open folder as vault → select the project folder.
