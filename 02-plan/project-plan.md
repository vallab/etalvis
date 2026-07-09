# Project Management Plan — etalvis.com

**Version:** v0.2 · 2026-07-09 11:45

**Project:** etalvis.com — online course platform · **PM:** vaish · **Last updated:** 2026-07-09
**Status:** Draft — pending owner approval of demo (see [`../01-scope/scope-statement.md`](../01-scope/scope-statement.md))

## Approach

Hybrid — phased, iterative delivery with Claude Code as the sole development resource.

- **Phase 1 (MVP first):** build the in-scope MVP feature set end to end, in milestone order (see [`../03-schedule/milestones.md`](../03-schedule/milestones.md)). Phase 2 items stay in a backlog until after launch.
- **Owner feedback gates:** the static demo in `../06-src/demo/` gates the start of the build; each subsequent milestone ends with an owner review before the next begins.
- **Why hybrid:** a single developer (vaish + Claude Code) cannot parallelize; a fixed scope (waterfall-style baseline) plus iterative build-and-review cycles keeps rework low while letting the owner steer look-and-feel early.

## Stakeholders

| Stakeholder | Role | Interest / influence | Comms cadence |
|-------------|------|----------------------|---------------|
| Site owner | Sponsor — approves demo/scope, supplies course content, pricing, branding, Stripe & video accounts | High / High | Weekly + per-milestone reviews |
| vaish | PM + developer — plans, builds, tests, reports | High / High | Daily (working) |
| Claude Code | Development agent — implements under vaish's direction | High / Med | Per session |
| Learners / students | End users — represented via acceptance criteria, no direct comms | High / Low | Indirect (usability checks) |

## Communications

| What | Audience | Channel | Frequency | Owner |
|------|----------|---------|-----------|-------|
| Status update | Site owner | Email / call | Weekly | vaish |
| Demo & milestone review | Site owner | Screen share / deployed preview URL | Per milestone (M2, M4–M9) | vaish |
| Open-questions log (pricing model, video production, branding — per scope) | Site owner | Email, tracked in scope doc | As needed until resolved | vaish |
| Acceptance sign-off | Site owner | Checklist in `../08-validation/` | Once, at M9 | Site owner |

## Governance / RACI

| Decision / activity | Responsible | Accountable | Consulted | Informed |
|---------------------|-------------|-------------|-----------|----------|
| Scope & demo approval | vaish | Site owner | — | — |
| Design / branding direction | vaish | Site owner | — | — |
| Course content & pricing | Site owner | Site owner | vaish | — |
| Build & technical decisions (stack fixed by scope: Next.js, Supabase, Stripe, hosted video, Vercel) | vaish | vaish | Claude Code | Site owner |
| Stripe & video-hosting account setup | Site owner | Site owner | vaish | — |
| Test results & quality | vaish | vaish | — | Site owner |
| Acceptance sign-off (M9) | Site owner | Site owner | vaish | — |

## Budget (summary)

Per scope constraints: third-party services are usage-based; no fixed development cost (owner-developer).

| Category | Estimate | Actual | Notes |
|----------|----------|--------|-------|
| Supabase (auth + DB) | Free tier → ~$25/mo | TBD | Free tier likely sufficient for MVP |
| Vercel (hosting) | Free tier → ~$20/mo | TBD | Pro tier only if traffic requires |
| Stripe fees | ~2.9% + $0.30 per transaction | TBD | Usage-based, no fixed cost |
| Video hosting (Mux or Cloudflare Stream) | Usage-based (~$5–20/mo at MVP volume) | TBD | Depends on catalog size & views |
| Domain (etalvis.com) | Already owned | — | DNS access assumed per scope |
