---
name: mobile-design-guidelines
description: Write or update the rules for how a website or web app works on phones and tablets, in .specs/mobile-design-guidelines.md or a package's additions to it. Covers breakpoints, touch targets, mobile navigation, forms, performance and mobile testing. Use to add mobile guidelines, make the spec mobile-first, or record mobile evidence. Not for general visual design or native apps (use design-guidelines), checking the UI against the rules (use spec-reviewer), or fixing or building mobile layouts.
---

# Mobile Design Guidelines

Write the canonical page of mobile rules that people and agents follow when they build
web surfaces for phones and tablets. [design-guidelines](../design-guidelines/SKILL.md)
owns shared visual and interaction design. Follow spec-creator's
[conventions](../spec-creator/references/conventions.md) for the header, layering, and closing
block, and its [voice rules](../spec-creator/references/voice-and-decisions.md).

Writing the page does not change the UI. Proposed screen changes follow spec-creator's
change-spec workflow.

## When the page applies

| Surface | Action |
|---|---|
| Web pages or web apps used on phones or tablets | Write or update the mobile page |
| Hybrid app with web content in a native shell | Apply web rules to the web content; native chrome follows platform guidance |
| One package confirmed as desktop-only (for example, an internal console) | Skip that package; record the reason as a Decision in its package overview or design delta, never in a global page |
| A whole product confirmed as desktop-only | Skip; the reason belongs in design-guidelines' closing Decisions, or in each package overview if there is no design page |
| Native iOS or Android apps | Before writing anything, explain that the baseline is web-specific and that native mobile concerns belong in design-guidelines with platform guidance. If the user still wants this page, keep platform-neutral rules, drop web-only rules (one URL, breakpoints, search visibility), and verify platform values from official sources. Otherwise skip, and record the reason as for desktop-only |
| Backend-only library or service | Skip; do not ask mobile questions |

## Evidence-only requests

For "record mobile evidence" or "capture mobile acceptance results", fill in
[the design evidence record](../design-guidelines/references/evidence-template.md) against
the adopted `Mobile definition of done` and applicable package deltas, then stop. Do not
rerun tailoring or rewrite the canonical page. Emulation is not a real-device result, so
label which one each observation came from. If no mobile page exists, do not create a
record: say that there are no adopted mobile requirements to check against and offer to
write the page.

Design drift reviews belong to [spec-reviewer](../spec-reviewer/SKILL.md).

## Authority

The rules start from the generic [baseline](references/baseline.md). It is a default, not
a mandate: keep the rules that apply, adapt values the project has settled, and omit the
rest or mark it not applicable, with a reason. Never paste it verbatim as the canonical page.

- `.specs/design-guidelines.md` governs where the two pages overlap: brand, palette,
  type families, accessibility target, motion policy, and shared interaction conventions.
  Reference those decisions and add mobile detail; do not restate or silently override them.
- A settled project value (breakpoints, minimum text size, target size, performance
  budget) takes precedence over the baseline. Where they differ materially or the baseline
  is stronger, present the difference and ask whether to adopt, scope, or decline the
  baseline rule. Record the answer as a Decision, or leave it in Open questions if
  unanswered.

Keep adopted policy, observed implementation, and enforcement distinct, as spec-creator's
[conventions](../spec-creator/references/conventions.md#policy-implementation-and-enforcement)
define them.

## Workflow

### 1 — Locate the spec set and inspect the project

Read `.specs/README.md`, `.specs/design-guidelines.md` and its package deltas,
`.specs/development-guidelines.md`, package overviews, and any supplied brief. Then
inspect the evidence that settles mobile facts:

- the viewport meta tag and breakpoint configuration (Tailwind `--breakpoint-*` theme
  variables or `screens`, CSS custom media, framework config);
- base font size and form-control sizes;
- navigation, header, and sticky or fixed components;
- image pipeline and formats, and lazy loading;
- performance budgets or Core Web Vitals reporting, and any device or browser support matrix.

Use available browser tools for narrow-viewport renders when relevant. If only source is
available, state that rendered behavior on devices remains unverified. Do not install
tools to document the project.

Choose placement using the existing spec layout:

- **Shared rules:** `.specs/mobile-design-guidelines.md`, scoped `Repo-wide`.
- **Genuine package differences**, such as a marketing package's persistent booking bar: a
  thin delta in the package's existing mobile or design page; otherwise
  `NN-mobile-design.md` in the package's spec location (`.specs/<package>/specs/` by default)
  with the next suitable reading-order number.
- **Screen-specific layouts and flows:** feature specs, not this page.

### 2 — Tailor the baseline and confirm decisions

Choose the path from the evidence. A missing mobile page does not mean the product ignores
mobile: a responsive layout, viewport meta tag, or breakpoint configuration is evidence of
existing decisions.

| Evidence | Path |
|---|---|
| No UI yet; mobile use expected | Greenfield: propose baseline rules, confirm material choices |
| Existing web UI, with or without mobile handling | Adoption: inspect, summarize observed mobile behavior, confirm intent and gaps |
| A new package within an established product | Inherit the global mobile page; record only package differences |
| Existing canonical mobile page | Incremental update: ask only about material changes; do not rerun onboarding or replace settled rules unprompted |

Read [baseline.md](references/baseline.md) and [tailoring.md](references/tailoring.md).
For each baseline area, decide whether it applies, which project facts change it, and
whether a material decision is still open. Then:

1. **Inherit.** Reuse decisions and answers already recorded in design-guidelines or given
   in the session. Do not ask about them again.
2. **Ask in small rounds.** One to three questions at a time, only about material decisions
   the evidence cannot settle. For an existing project, first summarize what the evidence
   shows.
3. **Summarize before writing.** Separate adopted rules, proposed baseline rules, observed
   implementation, conflicts with existing decisions, and known gaps. If no material
   decision is unresolved (as in an agreed update to an existing page), or the user has
   approved the direction or delegated the choices, state the summary and proceed.
   Otherwise, end your turn with the summary and questions about only the unresolved
   decisions, and write the page after the answers. Do not treat silence as agreement, or
   write a draft full of proposals instead of asking.

### 3 — Author the page

Read [page-template.md](references/page-template.md) and select applicable sections.
Resolve the owner and date from session and repository context.

- Open with a Read first link to design-guidelines when that page exists. When it does
  not and visual surfaces are in scope, omit the link and say so in Open questions. (When
  spec-creator invokes this skill, design-guidelines has already run.)
- State rules as observable consequences a builder can check: "the page never scrolls
  sideways at any width down to 320 CSS px", not "mobile-friendly layout".
- Record breakpoints by the project's actual names and values, linking the authoritative
  configuration. For a greenfield project with no settled system, propose the baseline's
  breakpoints; they are adopted only once confirmed or delegated.
- Distinguish standard accessibility criteria from stronger project policy.
- For greenfield projects, say explicitly that the UI, breakpoint configuration, and
  enforcement are not implemented. Do not fabricate configuration files, budgets, device
  labs, or passing checks.

### 4 — Define mobile acceptance and expose gaps

Write `## Mobile definition of done` for UI tasks on mobile-used surfaces. Start from the
template's rows, add from the baseline's Testing section, and keep only what applies. Each
requirement names the surface and state, the expected behavior, and the evidence type.
Name a command or tool only after verifying that it exists; otherwise the check is a manual
review. Planned automation goes in Open questions.

### 5 — Cross-link and hand off

- **Invoked independently:** update `.specs/README.md` to index the global page and any
  package delta, and the package's README and overview detail-pages table where they exist.
  Run the [spec-creator checklist](../spec-creator/references/checklist.md). If the code falls
  short of an adopted rule, end your summary by offering to draft a change spec for the fix,
  even if the user wanted no questions. Do not create one unasked.
- **Invoked by spec-creator:** reuse its scope, owner, date, and discovery answers. Return
  the page paths, adopted decisions, unresolved questions, and gaps, then stop. Its Phase 4
  does the indexing, checklist, and change-spec offer for the whole set.
- **Either way:** when `.specs/design-guidelines.md` exists, add a one-line pointer to the
  mobile page in its Adaptation and accessibility section (or equivalent), without moving
  any of its rules. Package pages link to globals; global pages never depend on package
  pages. Verify relative links from their actual file locations.

Say what was written, which baseline rules were adapted or omitted and why, what evidence was
inspected, and what remains unverified.
