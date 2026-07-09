---
description: Review the current working changes for quality and correctness
allowed-tools: Read, Grep, Glob, Bash(git diff:*), Bash(git status:*)
---

Review my uncommitted changes.

Current diff:
!`git diff`

Status:
!`git status --short`

Organize feedback by priority — Critical (must fix), Warnings (should fix),
Suggestions (consider). For each, point to the file and line and show the fix.
Check: correctness, error handling, naming, dead code, exposed secrets, and
whether each change actually traces to its intent. Flag anything out of scope.
