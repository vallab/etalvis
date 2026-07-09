---
description: Run the test suite and triage failures
allowed-tools: Read, Grep, Glob, Bash
---

Run this project's tests and report results.

1. Find the test command (check package.json scripts, Makefile, pyproject.toml,
   or ask if unclear). Don't assume a runner.
2. Run it.
3. If everything passes, say so concisely.
4. If anything fails, report only the failing tests with their error messages,
   then propose a minimal fix for each — write a failing test first if one is
   missing.
