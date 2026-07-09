# Scope Statement — etalvis.com

**Version:** v0.3 · 2026-07-09 11:20

**Project:** etalvis.com — online course platform (Coursera-style)
**Sponsor:** Site owner · **Project Manager:** vaish · **Last updated:** 2026-07-09
**Status:** Draft — pending owner approval of demo

## Objective

Build and launch etalvis.com, an online course platform where learners browse a course catalog, enroll in courses, watch video lessons, track progress, and earn certificates — and instructors/admins manage course content.

A static demo (3 pages: landing, catalog, course detail) exists in `../06-src/demo/` to present the vision to the owner. This scope covers the real website, to be built with Claude Code.

## In scope

### Phase 1 — MVP
- **Public pages:** landing, course catalog (search + category filter), course detail (syllabus, instructor, reviews, pricing), about, contact
- **Authentication:** email/password signup and login, password reset
- **Student experience:** enroll in a course, dashboard ("My Courses"), lesson player (video + curriculum sidebar), progress tracking per lesson
- **Admin (basic):** create/edit courses, modules, and lessons; upload video links; publish/unpublish
- **Payments:** one-time course purchase via Stripe checkout
- **Learning Path section (animated):** see "Feature spec — Learning Path scroll experience" below
- **Responsive design:** desktop, tablet, mobile
- **Tech stack:** Next.js (App Router) + Supabase (auth + database) + Stripe + video via embedded hosting (Mux or Cloudflare Stream), deployed on Vercel

## Feature spec — Learning Path scroll experience

The centerpiece of the landing page. Presents the 10-course learning path (per etalvis.com) as a scroll-driven, animated journey rather than a static list.

### Content (source: etalvis.com, in this exact order)

Intro banner before step 1 — prerequisites: basic arithmetic (addition, subtraction, multiplication, division) and basic English reading/understanding skills. Tagline: "Complete the courses in the order shown below to build a strong foundation in Embedded Systems." Teaching method: "known to unknown".

1. **Electronics Foundation Course** — Electrical Fundamentals, Electronics Fundamentals, Number Systems, Digital Electronics
2. **C Programming Foundation Course** — intro to programming through arrays, strings, pointers, structures, storage class; 200+ practice problems
3. **Embedded Hardware Foundation Course** — Microprocessor, Memory Map, Controller, Microcontroller, Intro to Embedded Systems
4. **Embedded Software Foundation Course — GPIO** — LEDs, 7-segment displays, push buttons, keypad matrix, dot-matrix (6 sections)
5. **Embedded Software Foundation Course — Controllers** — LED, LCD, Timer, Interrupt, DMA/DAC/ADC, PWM, relays & motors (18 chapters)
6. **Embedded Software Foundation Course — Interface Protocols** — Intro to BUS, UART, I2C, SPI
7. **Microprocessor Internals Foundation Course** — instruction decoding, 2.5 h fully animated, eTalVis exclusive
8. **8085 Microprocessor Foundation Course** — Introduction, Software, Peripheral Interface, Assessment
9. **ARM Controller Foundation Course** — why ARM came to be, ARM Microprocessor, ARM Microcontroller
10. **Networking Concepts Foundation Course** — serial/synchronous communication, Ethernet, PHY/MAC/IP/TCP, Hub/Switch/Router, ARP/NAT

### Interaction & animation requirements

- **Scroll-triggered reveal:** each course step animates into view as the user scrolls to it (fade + slide/pop-in), one step at a time, in path order. Steps not yet reached stay hidden or dimmed.
- **Pop-up text:** as each step becomes active, a short description card "pops up" next to the step number (the topic list above). Only the active step's card is expanded; previous ones collapse to a compact state.
- **Path visual:** a connecting line (vertical timeline or winding path) progressively draws itself as the user scrolls, linking step 1 → 10, signalling "complete in order".
- **Step markers:** large numbered badges (1–10) matching the path order; active step highlighted in brand blue.
- **Implementation guidance (for Claude Code):** use IntersectionObserver or a scroll-animation library (e.g. Framer Motion `whileInView` / GSAP ScrollTrigger); CSS transforms + opacity only (no layout-shifting animations).

### Acceptance criteria (this feature)

- All 10 steps and the prerequisites banner render with the exact course names above
- Animations trigger reliably on scroll in both directions, on desktop and mobile
- Respects `prefers-reduced-motion`: static list fallback, no motion
- No jank: animation uses transform/opacity, ≥ 55 fps on a mid-range phone
- Each step links to its course detail page
- Content is server-rendered (SEO): course names visible without JavaScript

### Phase 2 — post-launch (planned, not in MVP)
- Certificates of completion (PDF)
- Ratings and reviews submitted by students
- Subscriptions / bundles / coupons
- Quizzes and assignments
- Instructor self-service portal (multi-instructor)
- Email notifications (enrollment, progress nudges)

## Out of scope

- Native mobile apps (iOS/Android)
- Live classes / webinars / real-time chat
- Community forums or social features
- Marketplace model with revenue sharing (single-owner platform only)
- Multi-language content / localization
- SCORM / LMS interoperability
- Custom video hosting infrastructure (use a hosted video service)

## Deliverables

1. Deployed, working website at etalvis.com (Phase 1 features)
2. Source code in `../06-src/` with README (build, run, deploy instructions)
3. Admin credentials and a seeded sample course for owner review
4. Test suite in `../07-test/` covering auth, enrollment, and payment flows
5. Acceptance checklist in `../08-validation/` signed off by owner

## Acceptance criteria

- A visitor can find a course, pay for it, and watch a lesson within one session, on mobile and desktop
- Progress persists across logins
- Admin can create a new course and see it live without developer help
- Payment errors are handled gracefully (no double charge, clear messaging)
- Lighthouse performance and accessibility scores ≥ 90 on key pages

## Assumptions

- Owner approves the demo direction (clean/professional style) before build starts
- Owner provides course content (videos, descriptions, pricing); placeholder content used until then
- Domain etalvis.com is owned and DNS access is available
- Stripe and video-hosting accounts will be created by/with the owner
- Development is done with Claude Code; no additional developers

## Constraints

- Budget for third-party services: Supabase, Vercel, Stripe fees, video hosting (~usage-based)
- Single developer (vaish + Claude Code) — phased delivery, MVP first
- All project files follow the PMI folder structure (see `CLAUDE.md`)

## Open questions (to resolve with owner)

- Pricing model confirmed: one-time purchase only, or subscriptions at launch?
- Who produces the course videos, and how many courses at launch?
- Branding assets: is there an existing logo/color palette, or design from scratch?
