# Design-guidelines page template

Keep only the sections and rows that apply, and remove the placeholders. A small product needs
a short page. In the tables, "Every screen" holds the value that applies by default, and "Where it
differs" holds each exception with its condition, or "—".

```markdown
# Design Guidelines

**Status:** Draft · **Date:** YYYY-MM-DD · **Owner:** <human owner> · **Scope:** Repo-wide

<What surfaces the page governs, which screens and input methods they support, and what design
discipline the project adopts. For a greenfield project, explicitly distinguish adopted policy
from UI not yet implemented.>

Rules apply to every supported screen unless they name a condition.

## Context and authority

<Audience and task context, including where and on what people use the product. Reference existing
product specs rather than repeating them.>

| Source | Authority | Evidence scope |
|---|---|---|
| <relative link to actual token, theme, or breakpoint source> | <exact values and aliases> | <what was inspected> |
| <existing brand document, if any> | <identity commitments> | <revision or scope> |

<Put any unresolved conflict between sources in Open questions.>

## Design principles

| Adopted principle | Consequence for design |
|---|---|
| <project-specific principle> | <observable rule that guides another screen> |

## Visual foundations

| Foundation | Every screen | Where it differs | Source or implementation evidence |
|---|---|---|---|
| Semantic color and themes | <roles, contrast treatment, state meaning> | — | <source or explicitly unimplemented policy> |
| Typography | <roles, minimum sizes, line length, fallbacks> | <size and its condition> | <source> |
| Spacing and density | <spacing rhythm, row and control height> | <compact sizes and their condition> | <source> |
| Shape and elevation | <borders, radius, depth and their meanings> | — | <source> |
| Imagery and iconography | <asset treatment, consistency, accessible alternatives> | — | <source> |

## Layout and navigation

<Responsive or adopted adaptive approach; smallest design width; sideways-scroll rule; how
secondary content collapses.>

| Breakpoint | Minimum width | Layout | Navigation |
|---|---|---|---|
| <name from the linked configuration, or adopted and not implemented> | <value> | <columns, panes> | <menu, bottom bar, sidebar> |

<Navigation depth, header behavior, primary action per view, and where a repeated action stays
visible.>

## Interaction conventions

<Applicable keyboard/focus, touch, and feedback rules: target size with its condition and allowed
exceptions, alternatives to hover and gestures, form rules. Reference existing component/API
contracts. State shared behavior; feature specs own specific flows.>

| State or pattern | Expected behavior | Applicable surfaces |
|---|---|---|
| <loading, empty, error, success, disabled, selected, focus, offline, as applicable> | <concrete behavior> | <scope> |

## Motion and interruptions

<Purpose, permitted and excluded contexts, authoritative timing/easing sources where
they exist, and the reduced-motion alternative. Static interfaces are a valid choice. Pop-up
policy and its recorded exceptions.>

## Loading speed

<Web only: load targets, layout-shift rule, image formats and sizing, lazy loading. Name budgets
and tooling only after verifying they exist.>

## Accessibility

<Adopted accessibility standard, version, level, and applicable journeys, or a statement that
the target is unsettled. Concrete requirements chosen with accessibility.md, each linked to
its authoritative criterion. Stronger project policies, listed separately.>

<Reflow, zoom, text expansion, orientation, localization, themes, and relevant content extremes.>

## Content and UX voice

<Labels, instructions, error guidance, tone, and terminology needed across surfaces.>

## Design definition of done

| Requirement | Scope and expected result | Evidence | Existing enforcement |
|---|---|---|---|
| <adopted requirement> | <surface, state, widths and input, and observable result> | <render, interaction check, device check, or source inspection> | <verified command or manual review; no invented automation> |

<For accessibility rows, also name the journey, the automated and manual checks, and the
environments to record.>

## Assumptions and open questions

**Assumptions**

- <Facts the discipline relies on, or (None at this stage.)>

**Decisions**

- *<label>.* **<adopted choice>.** <Why it fits the audience and context.>

**Open questions**

- *<gap>.* <Known implementation/evidence gap and the question about resolving it.>
```

## Definition of done for web products used on phones or tablets

Start from these rows and keep what applies:

| Requirement | Scope and expected result | Evidence |
|---|---|---|
| Layout and reflow | Changed screens with long content show the adopted layout at each breakpoint, and lose nothing at 320 px | Rendered check at each width |
| Touch | Changed controls meet the adopted size and spacing; everything shown on hover is reachable by tap | Inspection and touch check |
| Rotation and forms | Changed journeys keep their place and entered values when rotated and with the keyboard open | Device or emulator check |
| Loading speed | The changed page meets the adopted targets on a throttled connection | Recorded measurement |
| Real devices | Before a major launch, key journeys work on the supported devices, in the conditions of use | Real-device check |

## Examples of accurate claims

- **Policy:** "Every interactive control has a visible keyboard-focus treatment."
- **Policy with a condition:** "Table rows are 44 px high; 32 px at 1024 px and wider with a
  mouse." Not "Table rows are 32 px high on desktop" alone, which leaves phones without a value
  and touch laptops unclear.
- **Implementation:** "Shared buttons use the focus-ring token defined in the linked
  theme source." Write this only after verifying the definition and usage.
- **Enforcement:** "The component test command exercises focus restoration for dialogs."
  Name the real command and test only after inspecting them.
- **Gap:** "The viewport tag sets `maximum-scale=1`, which blocks zoom in browsers that honor it.
  Which change removes it?" This goes in Open questions.

For a greenfield page, an adopted palette or breakpoint can appear as policy, but a nonexistent
`theme.css` must not appear as its implementation source. A Draft header does not excuse
false implementation claims.

## Package delta

Use the same header, with **Scope:** set to the package, and the same closing block. Open with
a link to the global page:

```markdown
Read first: [global design guidelines](../../design-guidelines.md).
This page records the workbench's density and interaction differences.
```

That link suits `.specs/<package>/specs/NN-design.md`; adjust it for other layouts. Include
only scoped differences and their rationale. Shared accessibility requirements are inherited,
and a local preference doesn't override a global requirement. Resolve contradictory policies
explicitly.
