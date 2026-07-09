# 06 — Source code

**Version:** v0.1 · 2026-06-27 13:17

All project code lives here. Keep it organized by module/feature; keep build artifacts and dependencies out of git (see root `.gitignore`).

**Suggested layout (adapt to your stack):**

```
06-src/
├── <app or package>/     # application / library code
├── scripts/              # one-off and automation scripts
└── README.md             # how to build, run, and test
```

Tests live in `../07-test/` (or alongside the code if your stack expects that — match the convention of whatever language you add).
