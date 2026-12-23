# Tailoring the mobile baseline

Settle what the evidence and earlier answers already settle, ask only about material
decisions that remain open, and stop when the page can be written accurately. The rules for
conflicts between project and baseline values are under Authority in
[SKILL.md](../SKILL.md#authority).

## What changes each baseline area

When none of these facts exist, propose the [baseline](baseline.md) rule as written.

| Baseline area | Project facts that change it | How to tailor |
|---|---|---|
| Responsive or adaptive layout | An adopted adaptive design, separate device experiences, or a subdomain mobile site | Record the settled approach |
| Design width | An adopted smallest design width | Keep the 320 px check whatever the design width |
| Breakpoints | Existing breakpoint configuration, including a component framework's own | Use the project's names and values instead of the Tailwind defaults |
| Typography | Type families, scale, and minimum sizes in design-guidelines | Link families and scale; add only mobile minimums and line length |
| Contrast and accessibility | The adopted target and level in design-guidelines | Link them. With no settled target, recommend WCAG 2.2 Level AA and confirm it under design-guidelines' [accessibility rules](../../design-guidelines/references/accessibility.md) |
| Navigation | Site depth, catalogue size, existing header and menu components | Drop rules the site is too small to need, such as breadcrumbs |
| Calls to action | Whether the surface has conversion actions (marketing, commerce, booking) or task actions (operational apps) | Keep only where the surface has such actions; a persistent bar only for actions needed throughout long pages |
| Touch targets | An existing project rule or component-library minimum | Record the size as project policy, never as an AA requirement |
| Forms | Existing form components and validation conventions in design-guidelines | Link the conventions; add the mobile rules |
| Pop-ups | Legally required consent or age gates; existing dialog conventions | A required prompt is a recorded exception, not a violation |
| Motion | Motion policy in design-guidelines | Link it; add the mobile replacements |
| Performance | Existing budgets, Core Web Vitals reporting, CDN and image pipeline | Use the project's budgets as the load target |
| Search visibility | Whether pages are public and indexed, or behind sign-in | Keep for public, indexed pages; otherwise mark not applicable, with the reason |
| Testing | Supported device and browser matrix; available real devices; existing performance tooling | Name the project's matrix and verified tooling |

Example conflict: the baseline's 16 px body text against an adopted 14 px for dense tables.
Never present a proposed value as already implemented.

## Discovery questions

| Topic | Useful question | Decision it informs |
|---|---|---|
| Mobile scope | Which surfaces do people use on phones and tablets, and are any intentionally desktop-only? | Applicability and package deltas |
| Indexing | Are these pages public and search-indexed, or behind sign-in? | Whether the search-visibility section applies |
| Key actions | Which actions must stay reachable throughout long pages, if any? | Persistent action bar and header contents |
| Breakpoints | Greenfield only: adopt the Tailwind CSS defaults, or does the stack define its own? | Breakpoint table |
| Support matrix | Which devices, operating systems, and browsers must be supported and tested? | Mobile definition of done environments |
| Performance | Are there performance budgets or field metrics already tracked? | Performance targets and evidence |

When the user has no preference, propose the baseline default with its practical
consequence ("a bottom booking bar keeps the action in thumb reach on long service pages").

Example: the design page already adopts WCAG 2.2 AA, Inter, and a compact operational
style for a booking product. Do not ask about contrast, type, or density. Ask whether
the public booking pages are indexed and whether "Book" must stay visible while scrolling.

## Existing-project adoption

Summarize observations with their sources before asking about intent (for example,
"breakpoints are Tailwind defaults; body text is 14 px; the header is sticky; product images
are unsized JPEGs"):

- Viewport meta tag present, and whether it restricts zoom (`user-scalable=no`, or
  `maximum-scale` below 2). Some browsers ignore the restriction, but it conflicts with the
  baseline and fails the W3C's
  [zoom test rule](https://www.w3.org/WAI/standards-guidelines/act/rules/b4f0c3/) for
  Resize Text; record it as a gap, not as policy.
- Breakpoint configuration and where it lives.
- Base text and form-control sizes.
- Sticky or fixed headers and bars, and whether they can obscure focused content.
- Hover-only menus, tooltips, or controls.
- Image formats, sizing, and lazy loading.
- Pop-ups or interstitials on entry.

An isolated oddity is not a mobile rule because it exists in code. Establish whether the
intended treatment is preserve, consolidate, or change.

## Accessibility criteria worth naming

Name these WCAG 2.2 criteria in acceptance rules when the adopted target includes them.
Verify thresholds, levels, and exceptions against the
[W3C Recommendation](https://www.w3.org/TR/WCAG22/) rather than from memory. They support
the mobile rules and are not the whole standard; accessibility target, scope, and conformance
language follow design-guidelines' accessibility reference.

| Mobile rule | Related criterion |
|---|---|
| Content still works at 320 CSS px without two-dimensional scrolling | 1.4.10 Reflow (AA) |
| Users can enlarge text to 200% | 1.4.4 Resize Text (AA) |
| Layout works in both orientations | 1.3.4 Orientation (AA) |
| Tap target size and spacing | 2.5.8 Target Size (Minimum) (AA); 2.5.5 Target Size (Enhanced) (AAA) |
| Gestures have simple alternatives | 2.5.1 Pointer Gestures (A); 2.5.7 Dragging Movements (AA) |
| Content revealed on hover or focus is dismissible, hoverable, and persistent | 1.4.13 Content on Hover or Focus (AA) |
| Nothing depends on hover | No single criterion: keyboard access is 2.1.1 Keyboard (A); reachability by tap is project policy |
| Sticky headers and action bars never entirely hide the focused component | 2.4.11 Focus Not Obscured (Minimum) (AA); no part hidden is 2.4.12 Focus Not Obscured (Enhanced) (AAA) |
