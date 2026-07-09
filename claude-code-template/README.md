# Claude Code Project Template

**Version:** v0.1 · 2026-06-28 11:30

A starter repo pre-wired for [Claude Code](https://code.claude.com). Clone it, run `./setup.sh`, and every teammate gets the same behavioral guardrails, slash commands, subagents, and hooks from the first session.

## What's included

```
claude-code-template/
├── CLAUDE.md                 Behavioral guidelines (Karpathy) + a map of the .claude config
├── README.md                 This file
├── .gitignore                Ignores local Claude config, secrets, OS/editor junk
├── setup.sh                  One-time setup: git init, make hooks executable, sanity checks
├── .mcp.json                 Project-scoped MCP servers (empty; team-shared)
├── .mcp.json.example         Annotated MCP examples (stdio + http) to copy from
└── .claude/
    ├── settings.json         Permissions (allow/ask/deny), env, hooks — committed, team-wide
    ├── commands/             Custom slash commands
    │   ├── plan.md           /plan   — draft an implementation plan, no code
    │   ├── review.md         /review — review your uncommitted diff
    │   └── test.md           /test   — run tests and triage failures
    ├── agents/               Project subagents (markdown + YAML frontmatter)
    │   ├── code-reviewer.md  Read-only quality/security reviewer
    │   └── planner.md        Read-only research-and-planning agent
    └── hooks/
        └── format.sh         PostToolUse hook: auto-format files after edits
```

## How the pieces fit

- **`CLAUDE.md`** loads into context every session — it's the project's standing instructions. Keep the behavioral rules, fill in the "Project-Specific Guidelines" section with your stack and commands.
- **`.claude/settings.json`** is committed and applies to everyone. The `permissions` block pre-allows safe read/edit and read-only git, asks before `git push`, and denies reading `.env`/`secrets`. Personal tweaks go in `.claude/settings.local.json` (gitignored).
- **Slash commands** (`/plan`, `/review`, `/test`) are just markdown. Add your own by dropping a `name.md` into `.claude/commands/` — it becomes `/name`. `$ARGUMENTS` injects what the user typed; `` !`cmd` `` runs a shell command; `@path` includes a file.
- **Subagents** run in their own context window with restricted tools, so reviews and research don't flood your main conversation. Invoke with "use the code-reviewer subagent…" or `@agent-code-reviewer`.
- **Hooks** run shell scripts on lifecycle events. `format.sh` fires after every Edit/Write and formats the file if a matching formatter is installed. Edit or remove the hook entry in `settings.json` to change this.
- **`.mcp.json`** declares MCP servers shared with the whole team. It ships empty; copy entries from `.mcp.json.example`.

## Use this template for a new project

1. Copy the folder to your new project's location (without any old `.git/`):
   ```bash
   cp -R claude-code-template my-new-project
   cd my-new-project
   ```
2. Run the one-time setup:
   ```bash
   ./setup.sh
   ```
   This initializes git (if needed), makes the hook scripts executable, and sanity-checks that `jq` is available and the JSON files parse.
3. Open the folder and start Claude Code:
   ```bash
   claude
   ```
   Try `/plan add a health-check endpoint`, then `/review`.

## Customize

- **Permissions:** edit `.claude/settings.json` → `permissions`. See the [permissions docs](https://code.claude.com/docs/en/permissions).
- **Add a command:** create `.claude/commands/<name>.md`. See [slash commands](https://code.claude.com/docs/en/slash-commands).
- **Add a subagent:** create `.claude/agents/<name>.md` with `name`/`description`/`tools`/`model` frontmatter. See [subagents](https://code.claude.com/docs/en/sub-agents).
- **Add a hook:** add an entry under `hooks` in `settings.json` pointing at a script. See [hooks](https://code.claude.com/docs/en/hooks).

## Git

**Remote:** _not set yet._

```bash
git remote add origin <url>
git push -u origin main
```
