# Design-guidelines page template

Keep only the sections and rows that apply, and remove the placeholders. A small product needs
a short page.

```markdown
# Design Guidelines

**Status:** Draft · **Date:** YYYY-MM-DD · **Owner:** <human owner> · **Scope:** Repo-wide

<What surfaces the page governs and what design discipline the project adopts. For a
greenfield project, explicitly distinguish adopted policy from UI not yet implemented.>

## Context and authority

<Audience and task context, referencing existing product specs rather than repeating them.>

| Source | Authority | Evidence scope |
|---|---|---|
| <relative link to actual token/theme source> | <exact values and aliases> | <what was inspected> |
| <existing brand document, if any> | <identity commitments> | <revision or scope> |

<Put any unresolved conflict between sources in Open questions.>

## Design principles

| Adopted principle | Consequence for design |
|---|---|
| <project-specific principle> | <observable rule that guides another screen> |

## Visual foundations

| Foundation | Adopted usage | Source or implementation evidence |
|---|---|---|
| Semantic color and themes | <roles, contrast treatment, state meaning> | <source or explicitly unimplemented policy> |
| Typography | <roles, hierarchy, readability, fallbacks> | <source> |
| Layout and density | <grid, spacing rhythm, content width, surface differences> | <source> |
| Shape and elevation | <borders, radius, depth and their meanings> | <source> |
| Imagery and iconography | <asset treatment, consistency, accessible alternatives> | <source> |

## Interaction conventions

<Applicable navigation, keyboard/focus, forms and feedback rules. Reference existing
component/API contracts. State shared behavior; feature specs own specific flows.>

| State or pattern | Expected behavior | Applicable surfaces |
|---|---|---|
| <loading, empty, error, success, disabled, selected, focus, as applicable> | <concrete behavior> | <scope> |

## Adaptation and accessibility

<Adopted accessibility standard, version, level, and applicable journeys, or a statement that
the target is unsettled. Concrete requirements chosen with accessibility.md, each linked to
its authoritative criterion. Stronger project policies, listed separately.>

<Responsive reflow, input methods, text expansion, localization, zoom, themes, and relevant
content extremes.>

## Motion

<Purpose, permitted and excluded contexts, authoritative timing/easing sources where
they exist, and the reduced-motion alternative. Static interfaces are a valid choice.>

## Content and UX voice

<Labels, instructions, error guidance, tone, and terminology needed across surfaces.>

## Design definition of done

| Requirement | Scope and expected result | Evidence | Existing enforcement |
|---|---|---|---|
| <adopted requirement> | <surface/state and observable result> | <render, interaction check, or source inspection> | <verified command or manual review; no invented automation> |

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

## Examples of accurate claims

- **Policy:** "Every interactive control has a visible keyboard-focus treatment."
- **Implementation:** "Shared buttons use the focus-ring token defined in the linked
  theme source." Write this only after verifying the definition and usage.
- **Enforcement:** "The component test command exercises focus restoration for dialogs."
  Name the real command and test only after inspecting them.
- **Gap:** "Legacy dialogs do not restore focus. Which change will bring them into line
  with the adopted interaction rule?" This goes in Open questions.

For a greenfield page, an adopted palette can appear as policy, but a nonexistent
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
