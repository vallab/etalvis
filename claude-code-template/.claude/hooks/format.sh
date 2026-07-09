#!/usr/bin/env bash
# PostToolUse hook: format a file right after Claude edits or writes it.
# Wired up in .claude/settings.json under hooks.PostToolUse (matcher "Edit|Write").
# Claude Code passes the hook payload as JSON on stdin; we pull the file path
# from tool_input.file_path and run a formatter based on extension.
#
# This is a starting point — add your project's formatters, or delete the hook
# entry from settings.json if you don't want auto-formatting.

set -euo pipefail

INPUT=$(cat)
FILE=$(printf '%s' "$INPUT" | jq -r '.tool_input.file_path // empty')

# Nothing to do if no path or the file no longer exists.
[ -z "$FILE" ] && exit 0
[ -f "$FILE" ] || exit 0

case "$FILE" in
  *.js|*.jsx|*.ts|*.tsx|*.json|*.css|*.md|*.html)
    command -v prettier >/dev/null 2>&1 && prettier --write "$FILE" >/dev/null 2>&1 || true
    ;;
  *.py)
    command -v ruff >/dev/null 2>&1 && ruff format "$FILE" >/dev/null 2>&1 || true
    ;;
  *.go)
    command -v gofmt >/dev/null 2>&1 && gofmt -w "$FILE" >/dev/null 2>&1 || true
    ;;
  *.rs)
    command -v rustfmt >/dev/null 2>&1 && rustfmt "$FILE" >/dev/null 2>&1 || true
    ;;
esac

exit 0
