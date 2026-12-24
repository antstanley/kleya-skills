# Spec conventions

The format and layout rules for every page in a spec set. All the spec skills follow them. For voice, tense, and how to write a Decision, see [voice-and-decisions.md](voice-and-decisions.md).

## Layered structure

| Layer | Location | Holds |
|---|---|---|
| **Global** | `.specs/` | Repo-wide, cross-cutting pages and the shared types schema |
| **Per-package** (default) | `.specs/<package>/specs/` | Numbered pages and the package schema. `<package>` is the app, package, or workspace name |
| **Per-package, co-located** (optional) | `<package-location>/.specs/`, e.g. `apps/web/.specs/` | The same content, for a self-contained package whose specs should travel with it |
| **Change specs** | `.specs/changes/`, then `.specs/changes/merged/` | Proposed deltas, in [their own format](change-specs.md) |
| **Review records** | `.specs/reviews/` | Dated evidence and review reports. Not spec pages, so the header, closing block, and length rules below do not apply |

If a package already has a spec set, use its location; never start a second one. A **single-project repo** uses only `.specs/`: the numbered set (`00-overview.md`, …) and the unnumbered cross-cutting pages sit side by side, with one schema.

Rules:

1. **Links run one way.** Per-package specs may reference global specs; global specs do not reference per-package specs. The `README.md` indexes are exempt.
2. **No duplicated content.** If two per-package specs say the same thing about a cross-cutting concern, promote it to global and have both reference it.
3. **A per-package page that shadows a global topic opens with a one-paragraph "Read first" link** to the global page and states only the package's deltas. From `.specs/<package>/specs/` that link is `../../<name>.md`; from a co-located `apps/web/.specs/` it is `../../../.specs/<name>.md`. With no deltas, there is no page: the package overview links the global one.
4. **App-specific limits live in per-package specs.** The rule for how limits are declared lives in the global development guidelines.
5. **A type goes in the global schema only when at least two packages reference it.** Per-package schemas `$ref` it.
6. **`.specs/README.md` indexes every spec file.** `.specs/reviews/` is one entry, not one per file.
7. **Each package set has its own `README.md`**, at `.specs/<package>/README.md`, or `<package-location>/.specs/README.md` when co-located. It points to the global specs, then lists the set.

## Policy, implementation, and enforcement

Keep three kinds of statement distinct, above all on guidelines pages:

| Kind | What belongs in the body | What it must not imply |
|---|---|---|
| Adopted policy | A settled rule, such as "every control has visible focus". It is a current contract even before all code conforms | That existing code already conforms |
| Observed implementation | What this branch verifiably contains | That repetition proves intent, or that code proves rendered behavior |
| Enforcement | A check, command, or gate verified to exist | That an adopted rule already has automated coverage |

Unconfirmed choices, planned automation, and known conformance gaps go in Open questions. Never weaken an adopted rule to match a bug.

## Naming

- **Numbered pages**: `NN-name.md`, two-digit zero-padded prefix, kebab-case. Used for per-package sets.
- **Global specs**: kebab-case, no number (`architecture-principles.md`). They are standalone references, not a series.
- **Schema sidecar**: `canonical-types.schema.json`, JSON Schema Draft 2020-12.

## Header

Every markdown spec page opens with:

```markdown
# <Title>

**Status:** Draft · **Date:** YYYY-MM-DD · **Owner:** <Name>
```

- **Status**:
  - `Draft`: the owner has not confirmed the page yet. New pages start here. While nothing it describes is built, change it by editing it, not with a change spec.
  - `Locked`: the owner has agreed the page, but it is not built yet. Only the owner locks or reopens a page. From here on, changes go through a change spec.
  - `Implemented`: the owner has confirmed the page and its implementation claims match the branch. An adopted guidelines page can be `Implemented` with known conformance gaps in Open questions.
  - `Deprecated`: the page no longer applies.
- **Date**: the last meaningful revision; today for new pages.
- **Owner**: the human accountable for the page's correctness.
- **Scope**: append `· **Scope:** Repo-wide` on global specs, and `· **Scope:** apps/editor` (the package) on per-package pages that shadow a global one. Optional elsewhere.

Use markdown headings for structure; do not wrap the spec in code comments or quote blocks.

## Closing block

Every page ends with `## Assumptions and open questions`, holding three labels in this order: **Assumptions**, **Decisions**, **Open questions**. Never omit one; write `(None at this stage.)` when it is empty. What belongs under each is in [the Decisions pattern](voice-and-decisions.md#the-decisions-pattern).

## Length

Aim for 100–300 lines. Above that, consider splitting; below 50, consider merging into another page. Architecture and guidelines pages are often longer (200–400 lines is normal for `architecture-principles.md`).
