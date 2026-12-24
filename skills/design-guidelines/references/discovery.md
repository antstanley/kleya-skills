# Design discovery

How to settle the decisions that change what builders should produce. This is not a
questionnaire: use existing context, ask the next useful question, and stop once you can write
accurate guidelines. [SKILL.md](../SKILL.md#2--discover-and-confirm-design-decisions) picks
the route and sets the rules for asking and confirming. For a
new surface or package in an established product, use whichever section below fits it, for
its local differences only.

## Greenfield

Cover these topics only where unresolved:

| Topic | Useful question | Decision it informs |
|---|---|---|
| Audience and success | Who uses this, and what should they accomplish most often? | Task hierarchy, clarity, and appropriate density |
| Product surfaces | Is the current scope a marketing site, working interface, reading surface, native app, or a combination? | Surface-specific behavior and platform expectations |
| Identity | Are there brand assets or references to follow, and what do you like or dislike about them? | Typography, color, imagery, and expression |
| Screens and input | Which devices do people use it on, where, and by touch or mouse? Is any part desktop-only? | Supported screens, density conditions, and devices to test |
| Constraints | Which languages, accessibility needs, or existing systems must it support? | Adaptation and interaction requirements |
| Web defaults | Does the stack define its own breakpoints? Are there load-time budgets? Which actions must stay in reach on long pages? | Which [web baseline](web-baseline.md) rules apply, and with what values |
| Accessibility target | Is an accessibility target already adopted, and which journeys and platform constraints matter most? For an unspecified web target, propose WCAG 2.2 AA. | Confirmed target/scope and additional commitments; follow [accessibility guidance](accessibility.md) |
| Remaining direction | Should this use a compact working layout or a spacious guided flow, and why? | A concrete choice appropriate to the audience |

When the user is unsure, offer two or three relevant directions with practical implications.
Don't ask for hex values or scores on abstract taste dials unless that is how they want to
work. Translate preferences into proposed rules: "restrained motion" becomes state-change
transitions with a reduced-motion alternative. A numeric motion score alone is not an
acceptance criterion. For a web topic with no preference, propose the baseline default with its
practical consequence: "a bottom booking bar keeps the action in thumb reach on long pages".

Example: the user says "a calm scheduling app for receptionists on desktop and tablets."
Do not ask again who it is for or which devices it supports. Ask whether speed for trained
staff or guidance for occasional staff takes priority, and whether an existing brand must
be followed. Use the answers to propose density and interaction conventions.

## Existing project

Inspect representative evidence before asking the user to describe what is already there:

1. Read design/brand documents, existing guidelines, and relevant product specs.
2. Inspect token and theme definitions, global styles, component variants, and assets.
3. Sample important surfaces and states. Where tools permit, inspect current renders and
   keyboard behavior; otherwise name the missing evidence. Supplied screenshots can be
   stale: compare their target, theme, and revision with current styles before relying on them.
4. For web products, look at how the UI adapts: the viewport tag, breakpoint configuration, text
   and control sizes, sticky bars that could hide focused content, hover-only menus, image sizing
   and lazy loading, and pop-ups on entry. A viewport tag that restricts zoom (`user-scalable=no`,
   or `maximum-scale` below 2) fails the W3C's
   [zoom test rule](https://www.w3.org/WAI/standards-guidelines/act/rules/b4f0c3/) for Resize
   Text; record it as a gap, not as policy.
5. Compare patterns across surfaces. Separate shared foundations from local differences
   and accidental one-offs; an oddity isn't a rule because it exists in code. If old docs and
   code conflict, ask which is authoritative.

Prepare a short evidence summary:

| Observation | Evidence | Follow-up |
|---|---|---|
| Most controls share a tokenized radius | Theme source and shared input/button components | Confirm only if intent or scope is uncertain |
| One legacy form uses unrelated colors | Form styles differ from shared semantic tokens | Is this a deliberate exception or inconsistency to consolidate? |
| Marketing pages animate; work screens are static | Current representative renders | Confirm whether this surface distinction is intentional |
| No focus tests were found | Test configuration and source inspection | Separate the adopted keyboard rule from absent automation |
| An automated audit passed, but keyboard activation was not inspected | Audit scope and missing interaction evidence | Record the audit's bounded result and mark the remaining journey checks `not tested` |

Establish the desired treatment if it is not already clear:

- **Preserve:** document the incumbent identity and intentional behavior.
- **Consolidate:** adopt a consistent rule from existing patterns and list implementation
  gaps; do not silently update components.
- **Change:** record the requested direction and distinguish policy from proposed UI
  changes. Route implementation work through a change spec when requested.

Refer to evidence when you ask: "The shared theme uses compact controls, while the new
settings screen uses larger spacing. Is settings an intentional exception?"

## Summary before writing

Present a short paragraph or table that covers:

- Surfaces, audiences, and supported screens in scope.
- Existing authorities and adopted principles.
- Direction for typography, color, density, interaction, and motion as far as settled.
- Values that differ by width or pointer, with their conditions.
- Shared rules versus package-specific differences.
- Accessibility target and scope, stronger project policies, observed barriers, and required
  evidence, as far as settled.
- Observed but unconfirmed choices, proposed policies, conflicts with the web baseline, known implementation gaps, and
  evidence limitations.
- Remaining material decisions that need an answer.
