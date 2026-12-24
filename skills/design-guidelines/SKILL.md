---
name: design-guidelines
description: Write or update the visual and interaction design rules in a repo's specs, .specs/design-guidelines.md, or a package's additions to them. One page covers every screen from phone to desktop, for websites, web apps and native apps, including color, type, layout, breakpoints, touch targets, navigation, forms, motion, accessibility, load-time targets and UX wording. Use to add design or mobile guidelines, document a design system, make the spec mobile-first, or record design or mobile evidence. Not for software design docs (use spec-creator), checking the UI for drift (use spec-reviewer), or designing, building or fixing UI.
---

# Design Guidelines

Write the one page that keeps a product's visual and interaction design consistent, on every
screen it supports, as humans and agents extend it. Follow spec-creator's
[conventions](../spec-creator/references/conventions.md) for the header, layering, and closing
block, and its [voice rules](../spec-creator/references/voice-and-decisions.md).

## Choose the path

| Request or situation | Do this |
|---|---|
| Write or update design guidelines, or phone, tablet, or touch rules, standalone or from spec-creator | Follow the [workflow](#workflow) |
| "Record design evidence", "capture mobile acceptance results" | Follow [Evidence-only requests](#evidence-only-requests) |
| The specs have a separate mobile guidelines page | Follow [Separate mobile pages](#separate-mobile-pages) |
| Find drift between the design and its guidelines | Use [spec-reviewer](../spec-reviewer/SKILL.md), which owns that comparison and its verdict |
| Change or redesign screens | Not this skill. Proposed UI changes go through spec-creator |
| Backend-only library or service | Don't create a page or ask design questions. If the user explicitly asked for one, clarify which surface they mean; don't invent a brand |

## Rules for every path

- **One rule, one place.** Phones, tablets, and desktops share one page, organized by topic. Never
  write a separate mobile page or a "Mobile" section, even when the request says "mobile
  guidelines".
- **Say where a value applies.** A rule with no condition holds on every supported screen. When a
  value suits only some, name the condition beside it, and give the value for the rest: "Body text
  is 16 px; 14 px at 1024 px and wider with a mouse." Layout depends on width, and control size on
  the pointer: a tablet on its side is wide, but still used by touch.
- Keep adopted policy, observed implementation, and enforcement distinct, as spec-creator's
  [conventions](../spec-creator/references/conventions.md#policy-implementation-and-enforcement)
  define them. Record known gaps in the page's Open questions, and report them.
- Existing brand commitments, settled values, and the user's intent outrank generic advice,
  including this skill's [web baseline](references/web-baseline.md). Preserve the project's
  framework, token names, and design system. Don't impose blanket font bans, mandatory animation
  libraries, or a default premium or experimental aesthetic.
- Don't change the UI, install tools, or invent fonts, tokens, components, configuration,
  screenshots, test commands, or passing checks.

## Evidence-only requests

Read [evidence-template.md](references/evidence-template.md) and record the available
observations against the adopted requirements, including package deltas. Collect authorized checks
when you can; missing tools stay explicit verification gaps. Don't run design discovery or rewrite
canonical policy. If no adopted requirement covers the request, don't create a record: say so and
offer to write guidelines first.

## Workflow

### 1 — Locate the spec set and inspect the project

Read `.specs/README.md`, existing design and development guidelines, package overviews, and
any supplied brief. Inspect `DESIGN.md`, brand documentation, token sources, theme and breakpoint
configuration, shared components, and representative screens. Use browser tools or current
visual fixtures when available and relevant, at narrow and wide widths; if you only have source,
state that rendered appearance and interaction are unverified.

Choose where the rules go:

- **Shared rules:** `.specs/design-guidelines.md`, scoped `Repo-wide`. This need not mean one
  visual identity: unrelated products can share accessibility rules and own their brands
  locally.
- **Genuine package differences:** `.specs/<package>/specs/NN-design.md`, with the next
  suitable reading-order number, or the package's co-located `.specs/` if the project uses
  one. Reuse an existing design page instead of adding a competing one. The page contains
  only deltas. A package with no differences gets no page: its overview links the global one.
- **Screen-specific layouts, flows, and feature states:** feature specs, not this page.

### 2 — Discover and confirm design decisions

Take the first route that matches. A missing guidelines file or `DESIGN.md` doesn't make a
project greenfield:

| Evidence | Route |
|---|---|
| Guidelines already cover this surface | **Update.** Read the page and its Decisions, then ask only about new contradictions or missing choices the request raises. A topic the page doesn't cover yet, such as phones, is a missing choice. If the request reverses a recorded Decision and the user hasn't acknowledged that, show them the Decision and its reason, and ask before editing. Preserve unrelated decisions and their rationale: a request for dark-mode guidance doesn't authorize changing the brand, density, or component library |
| New surface or package within an established product | **Inherit** the shared decisions, then discover only the local differences |
| Existing UI, or meaningful brand or design assets | **Existing project.** Inspect first, summarize observed choices with evidence, then confirm intent and settle whether to preserve, consolidate, or change |
| No UI, brand, or established visual system | **Greenfield.** Ask about audience and tasks, brand, constraints, and direction. Don't silently select a complete visual identity |

Then read what the route needs:

- [discovery.md](references/discovery.md), for the questions and the summary to present before
  writing. Not needed for an Update that adds no new topic.
- [accessibility.md](references/accessibility.md). For an Update, only when it touches
  accessibility.
- [web-baseline.md](references/web-baseline.md), for web pages, web apps, and web content inside a
  native shell. It holds default rules for the topics the project hasn't settled. For an Update,
  only when it adds a topic. Never apply it to native UI.

On every route:

- **Ask before you write.** If the request leaves a material choice open, end your turn with the
  summary and one to three questions, and edit nothing. Don't write proposals onto the page, or list
  the choices as Open questions, instead of asking. "Shall I use these defaults?", with the main
  values, can be one of the questions.
- Skip anything already supplied or confirmed. If the user already approved the direction or
  delegated the choices ("choose for me", "use defaults", "no questions"), state the summary and
  proceed without another approval gate.
- Silence is not agreement, and guesses are not policy. A baseline rule is a proposal until the
  user confirms it or delegates the choice.
- Once the material choices are settled, a detail that is still open goes in Open questions. If a
  major choice is unresolved and the user is unavailable, don't write the page, even as a draft:
  report the pending question with the discovery summary. When the user tells you to write now
  anyway, write what is settled and leave the rest open.
- Where a settled value differs from a stronger baseline rule, show both and ask whether to adopt,
  scope, or decline the baseline. If nobody can answer, the settled value stays, and the
  difference goes in Open questions.
- A request for some topics only, such as touch rules, needs only those topics. If the page doesn't
  exist yet, create it with them, and list what is unsettled, such as brand and type, in Open
  questions.

### 3 — Author the page

Read [page-template.md](references/page-template.md) and use the sections that apply. Take the
owner and date from the session or repository.

- Name the screens and input methods the product supports in the opening paragraph. Everything
  after it applies to all of them unless a rule names a condition.
- Write each principle as an observable consequence that someone building another screen can
  apply. "Calm" might mean stable layouts, state-change feedback, and no ambient animation on
  operational screens. "Mobile-friendly" might mean that the page never scrolls sideways at any
  width down to 320 px.
- Record visual foundations by semantic role, usage, and authoritative source. Link existing
  CSS, theme, breakpoint, or token definitions instead of copying the inventory. Include exact
  values only when they are adopted policy or verified, and say which.
- Treat an existing `DESIGN.md` as an input. Don't overwrite it or generate a parallel export.
- Specify the applicable state behavior, responsive adaptation, keyboard and focus
  conventions, content extremes, and reduced-motion behavior. Expression can differ between
  marketing, operational, and reading surfaces that share foundations.
- Name the adopted accessibility target and platform conventions, using
  [accessibility.md](references/accessibility.md) to choose concrete requirements. Keep standard
  minimums apart from stronger project policy.
- Include UX voice and labels. Coding style and toolchain belong in development-guidelines;
  reference component and API specs rather than repeating their contracts.
- For greenfield, state that the UI, configuration, and enforcement are not implemented.

Supported screens change what goes in:

| Product | On the page |
|---|---|
| Confirmed as desktop-only | A Decision with the reason. No phone layout or touch rules. Zoom and reflow rules stay, because they also serve desktop users who zoom in |
| Only one package is desktop-only | The same Decision in that package's design delta, or in its overview if it has none. Nothing on the global page |
| Native app | Platform conventions, with values verified from official sources. No web breakpoints, single-URL rule, or web load-time targets |
| Web content in a native shell | Say on the page which rules cover the web content, and that the native parts, such as its bars, follow iOS and Android conventions |

Before finishing, read the page once as someone building a phone screen and once as someone
building a desktop screen. Each must find exactly one value for every rule. Add the missing
condition, or remove the duplicate, wherever they find none or two.

### 4 — Define design acceptance

Write one `## Design definition of done`: the requirements that UI tasks must meet. For each,
name the surface and state, including widths and input where they matter, the expected behavior,
and the evidence type. Link the actual command where an automated check exists, and label manual
review as manual. Manual acceptance can be adopted now; planned automation goes in Open questions.

Select checks that suit the product and task; don't require visual snapshots on backend-only
tasks. Examples:

- Inspect a dialog's keyboard entry, focus containment, dismissal, and focus restoration.
- Render the adopted layouts, from the narrowest to the widest, with representative long content;
  inspect reflow, clipped text, and control access.
- Use changed journeys by touch: target size, no hover dependence, and rotation.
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

Either way, say what was written, which baseline rules were adapted or left out and why, what
evidence was inspected, and what remains unverified.

## Separate mobile pages

Some spec sets still have a `mobile-design-guidelines.md`, or a package `NN-mobile-design.md`, from
before the rules were kept on one page.

**For any other request,** change each rule where it already lives, on both pages if both state it,
and end by offering to fold the mobile page into the design page. Don't fold it in unasked.

**When the user agrees to fold it in:**

1. List every rule that both pages set with different values and no condition that separates them.
   Ask which is right, or where each applies, and wait for the answer. No page outranks the other.
2. Move each rule to its topic on the design page, with its condition. Keep adopted values as they
   are; this is not a reason to apply the web baseline.
3. Merge the two definitions of done, and carry over every Assumption, Decision, and Open question.
4. Point every link and index entry at the design page, then delete the mobile page. If you can't
   delete files, replace its content with a `Deprecated` header and a link, and tell the user.

[sources.md](references/sources.md) records research provenance for maintainers of this skill.
You don't need it to run the workflow.
