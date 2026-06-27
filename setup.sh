#!/usr/bin/env bash
#
# setup.sh — bootstrap a project created from this template.
# Run once in a fresh copy:  ./setup.sh
#
# Idempotent: safe to re-run. Wires up git, graphify, and Obsidian.

set -euo pipefail

say() { printf '\n\033[1m==> %s\033[0m\n' "$1"; }

# 1. Git ----------------------------------------------------------------------
say "Git"
if [ -d .git ]; then
  echo "git repo already initialized — skipping init"
else
  git init
  git add -A
  git commit -m "Initial commit from template" >/dev/null
  echo "git initialized + first commit made"
fi

# 2. graphify (knowledge-graph skill) -----------------------------------------
say "graphify"
if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 not found — install Python 3.10+ then re-run, skipping graphify"
else
  if python3 -c "import graphify" >/dev/null 2>&1; then
    echo "graphify python package already installed"
  else
    echo "installing graphifyy (provides the graphify CLI + /graphify skill)..."
    pip install graphifyy -q --break-system-packages 2>/dev/null || pip install graphifyy -q
  fi

  # Install the /graphify skill into ~/.claude/skills (global, one-time per machine)
  if command -v graphify >/dev/null 2>&1; then
    graphify install || echo "graphify install reported an issue — run it manually if /graphify is missing"
    # Per-repo post-commit hook: rebuilds the graph after every commit
    graphify hook install || echo "graphify hook install skipped"
  else
    echo "graphify CLI not on PATH yet — open a new shell and run: graphify install && graphify hook install"
  fi
fi

# 3. Obsidian (vault app) -----------------------------------------------------
say "Obsidian"
echo "This repo is already an Obsidian vault (.obsidian/ + notes/)."
if [ "$(uname)" = "Darwin" ]; then
  if [ -d "/Applications/Obsidian.app" ]; then
    echo "Obsidian app already installed."
  elif command -v brew >/dev/null 2>&1; then
    echo "Installing Obsidian via Homebrew..."
    brew install --cask obsidian || echo "brew install failed — get it from https://obsidian.md/download"
  else
    echo "Homebrew not found. Download Obsidian from https://obsidian.md/download"
  fi
else
  echo "Download Obsidian from https://obsidian.md/download"
fi
echo "Then: Obsidian → Open folder as vault → select this folder."

say "Done"
echo "Next: open this folder in Claude Code / Cowork and run  /graphify .  to build a graph."
