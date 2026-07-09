# Milestones — etalvis.com

**Version:** v0.2 · 2026-07-09 11:45

**Project:** etalvis.com — online course platform · **Last updated:** 2026-07-09
**Status:** Draft — target dates TBD until owner approves demo (M2); estimates are relative to M2 approval date (T).

| ID | Milestone | Owner | Target date | Status | Depends on |
|----|-----------|-------|-------------|--------|-----------|
| M1 | Kickoff — scope drafted (v0.3), static demo built in `06-src/demo/` | vaish | 2026-07-09 | Done | — |
| M2 | Owner approves demo + scope | Site owner | TBD | Blocked | M1 |
| M3 | Project setup — Next.js app scaffolded in `06-src/`, Supabase + Vercel wired, CI deploy working | vaish | T + 1 week | Not started | M2 |
| M4 | Public pages + Learning Path scroll experience (landing, catalog, course detail, about, contact) | vaish | T + 3 weeks | Not started | M3 |
| M5 | Auth + student experience — signup/login/reset, enroll, dashboard, lesson player, progress tracking | vaish | T + 5 weeks | Not started | M3 |
| M6 | Admin course management — create/edit courses, modules, lessons; publish/unpublish | vaish | T + 6 weeks | Not started | M5 |
| M7 | Stripe payments — one-time course purchase, error handling (no double charge) | vaish | T + 7 weeks | Not started | M5 |
| M8 | Test suite in `07-test/` — auth, enrollment, payment flows passing | vaish | T + 8 weeks | Not started | M6, M7 |
| M9 | Acceptance checklist signed off in `08-validation/`; deployed live at etalvis.com with seeded sample course + admin credentials | Site owner | T + 9 weeks | Not started | M8 |

**Status legend:** Not started · In progress · At risk · Done · Blocked

### Phase timeline

| Phase | Start | End | Key deliverable |
|-------|-------|-----|-----------------|
| Initiation | 2026-06-27 | 2026-07-09 | Scope statement, static demo |
| Planning | 2026-07-09 | M2 | Project plan, milestones, risk register |
| Execution | M2 (T) | T + 7 weeks | MVP build (M3–M7) |
| Validation | T + 7 weeks | T + 9 weeks | Test suite + owner sign-off (M8–M9) |
| Closeout | T + 9 weeks | T + 10 weeks | Handover: README, admin credentials, live site |
