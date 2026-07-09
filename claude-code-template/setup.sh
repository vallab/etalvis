#!/usr/bin/env bash
# One-time setup for the Claude Code project template.
# Safe to re-run.
set -euo pipefail

cd "$(dirname "$0")"

echo "==> Setting up Claude Code project template"

# 1. git
if [ ! -d .git ]; then
  git init -q
  echo "  - initialized git repo"
else
  echo "  - git repo already present"
fi

# 2. make hook scripts executable
if compgen -G ".claude/hooks/*.sh" > /dev/null; then
  chmod +x .claude/hooks/*.sh
  echo "  - made .claude/hooks/*.sh executable"
fi

# 3. sanity checks
if command -v jq >/dev/null 2>&1; then
  echo "  - jq found ($(jq --version))"
else
  echo "  - WARNING: jq not found. The format.sh hook needs it. Install: https://jqlang.github.io/jq/"
fi

for f in .claude/settings.json .mcp.json; do
  if command -v python3 >/dev/null 2>&1; then
    python3 -c "import json,sys;json.load(open('$f'))" \
      && echo "  - $f is valid JSON" \
      || { echo "  - ERROR: $f is invalid JSON"; exit 1; }
  fi
done

echo ""
echo "Done. Start Claude Code with:  claude"
echo "Then try:  /plan add a feature   and   /review"
