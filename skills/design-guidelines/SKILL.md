---
name: design-guidelines
description: Write or update the visual and interaction design rules in a repo's specs, .specs/design-guidelines.md, or a package's additions to them. Covers color, type, layout, components, motion, accessibility and UX wording, including native apps. Use to add design guidelines, document a design system, or record design evidence. Not for software design docs (use spec-creator), phone and tablet rules for websites (use mobile-design-guidelines), checking the UI for drift (use spec-reviewer), or designing or building UI.
---

# Design Guidelines

Write the page that keeps a product's visual and interaction design consistent as humans
and agents extend it. Follow spec-creator's
[conventions](../spec-creator/references/conventions.md) for the header, layering, and closing
block, and its [voice rules](../spec-creator/references/voice-and-decisions.md).

## Choose the path

| Request or situation | Do this |
|---|---|
| Write or update design guidelines, standalone or from spec-creator | Follow the [workflow](#workflow) |
| "Record design evidence", "capture design acceptance results" | Follow [Evidence-only requests](#evidence-only-requests) |
| Find drift between the design and its guidelines | Use [spec-reviewer](../spec-reviewer/SKILL.md), which owns that comparison and its verdict |
| Change or redesign screens | Not this skill. Proposed UI changes go through spec-creator's change-spec workflow |
| Mobile layout, touch, or performance rules for web surfaces used on phones and tablets | Use [mobile-design-guidelines](../mobile-design-guidelines/SKILL.md). The page written here governs where the two overlap |
| Backend-only library or service | Don't create a page. If the user explicitly asked for one, clarify which surface they mean; don't invent a brand |

The page covers human-facing visual surfaces: websites, product interfaces, native apps, and
reading surfaces.

## Rules for every path

- Keep adopted policy, observed implementation, and enforcement distinct, as spec-creator's
  [conventions](../spec-creator/references/conventions.md#policy-implementation-and-enforcement)
  define them. Record known gaps in the page's Open questions, and report them.
- Existing brand commitments and the user's intent outrank generic taste advice. Preserve the
  project's framework, token names, and design system. Don't impose blanket font bans,
  mandatory animation libraries, or a default premium or experimental aesthetic.
- Don't change the UI, install tools, or invent fonts, tokens, components, screenshots, test
  commands, or passing checks.

## Evidence-only requests

Read [evidence-template.md](references/evidence-template.md) and record the available
observations against the adopted requirements. Collect authorized checks when you can;
missing tools stay explicit verification gaps. Don't run design discovery or rewrite
canonical policy. If no adopted requirement covers the request, say so and offer to write
guidelines first.

## Workflow

### 1 — Locate the spec set and inspect the project

Read `.specs/README.md`, existing design and development guidelines, package overviews, and
any supplied brief. Inspect `DESIGN.md`, brand documentation, token sources, theme
configuration, shared components, and representative screens. Use browser tools or current
visual fixtures when available and relevant; if you only have source, state that rendered
appearance and interaction are unverified.

Choose where the rules go:

- **Shared rules:** `.specs/design-guidelines.md`, scoped `Repo-wide`. This need not mean one
  visual identity: unrelated products can share accessibility rules and own their brands
  locally.
- **Genuine package differences:** `.specs/<package>/specs/NN-design.md`, with the next
  suitable reading-order number, or the package's co-located `.specs/` if the project uses
  one. Reuse an existing design page instead of adding a competing one. The page contains
  only deltas.
- **Screen-specific layouts, flows, and feature states:** feature specs, not this page.

### 2 — Discover and confirm design decisions

Take the first route that matches. A missing guidelines file or `DESIGN.md` doesn't make a
project greenfield:

| Evidence | Route |
|---|---|
| Guidelines already cover this surface | **Update.** Read the page and its Decisions, then ask only about new contradictions or missing choices the request raises. If the request reverses a recorded Decision and the user hasn't acknowledged that, show them the Decision and its reason, and ask before editing. Preserve unrelated decisions and their rationale: a request for dark-mode guidance doesn't authorize changing the brand, density, or component library |
| New surface or package within an established product | **Inherit** the shared decisions, then discover only the local differences |
| Existing UI, or meaningful brand or design assets | **Existing project.** Inspect first, summarize observed choices with evidence, then confirm intent and settle whether to preserve, consolidate, or change |
| No UI, brand, or established visual system | **Greenfield.** Ask about audience and tasks, brand, constraints, and direction. Don't silently select a complete visual identity |

For every route except Update, read [discovery.md](references/discovery.md) for the questions
and the summary to present before writing. Read
[accessibility.md](references/accessibility.md) too, and on updates that touch accessibility.

On every route:

- Ask one to three questions per round. Skip anything already supplied or confirmed.
- Ask for confirmation only of material decisions that remain unresolved. If the user already
  approved the direction or delegated the choices ("choose for me"), state the summary and
  proceed without another approval gate.
- Silence is not agreement, and guesses are not policy. If an unresolved detail doesn't block
  the rest, write the settled part and put the detail in Open questions. If a major choice is
  unresolved and the user is unavailable, don't write the page, even as a draft: report the
  pending question with the discovery summary.

### 3 — Author the page

Read [page-template.md](references/page-template.md) and use the sections that apply. Take the
owner and date from the session or repository.

- Write each principle as an observable consequence that someone building another screen can
  apply. "Calm" might mean stable layouts, state-change feedback, and no ambient animation on
  operational screens.
- Record visual foundations by semantic role, usage, and authoritative source. Link existing
  CSS, theme, or token definitions instead of copying the inventory. Include exact values
  only when they are adopted policy or verified, and say which.
- Treat an existing `DESIGN.md` as an input. Don't overwrite it or generate a parallel export.
- Specify the applicable state behavior, responsive adaptation, keyboard and focus
  conventions, content extremes, and reduced-motion behavior. Expression can differ between
  marketing, operational, and reading surfaces that share foundations.
- Name the adopted accessibility target and platform conventions, using
  [accessibility.md](references/accessibility.md) to choose concrete requirements.
- Include UX voice and labels. Coding style and toolchain belong in development-guidelines;
  reference component and API specs rather than repeating their contracts.
- For greenfield, state that the UI and enforcement are not implemented.
- If a whole product is confirmed as desktop-only or is a native app, record a Decision
  explaining why there is no mobile-design-guidelines page. If only one package is
  affected, record it in that package's design delta or overview instead.

### 4 — Define design acceptance

Write `## Design definition of done`: the requirements that UI tasks must meet. For each,
name the surface and state, the expected behavior, and the evidence type. Link the actual
command where an automated check exists, and label manual review as manual. Manual acceptance
can be adopted now.

Select checks that suit the product and task; don't require visual snapshots on backend-only
tasks. Examples:

- Inspect a dialog's keyboard entry, focus containment, dismissal, and focus restoration.
- Render the agreed layouts (narrow web widths belong to the mobile page, when there is one) with representative long content; inspect
  reflow, clipped text, and control access.
- Check the selected loading, empty, error, and success states against their conventions.
- Verify the reduced-motion alternative for any motion added by the task.
- Compare representative current renders with adopted visual rules and applicable
  references; use token checks for exact values and visual review for hierarchy.

Use the result labels and evidence limits in
[evidence-template.md](references/evidence-template.md) for anything you report as checked.
The page holds reusable requirements; results for a specific revision go in an evidence
record, written when the user asks for acceptance capture or a review needs a handoff.

### 5 — Cross-link and hand off

- **Invoked independently:** index the global page and any package delta in
  `.specs/README.md`, and update the package's README and overview detail-pages table. Check
  that links resolve and run the [spec-creator checklist](../spec-creator/references/checklist.md).
  If the code falls short of an adopted rule, end your summary by offering to draft a change spec
  for the fix, even if the user wanted no questions. Don't create one unasked.
- **Invoked by spec-creator:** reuse its scope, owner, date, and discovery answers. Return the
  page paths, adopted decisions, unresolved questions, and gaps, then stop. Its Phase 4 does the
  indexing, checklist, and change-spec offer for the whole set.

Either way, say what was written, what evidence was inspected, and what remains unverified.

[sources.md](references/sources.md) records research provenance for maintainers of this skill.
You don't need it to run the workflow.
