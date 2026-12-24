---
name: spec-reviewer
description: Check the specs and guidelines in a repo's .specs/ directory against each other or against the code, and report a verdict without editing them. Use to review a spec, change spec or RFC, or to ask whether the code still matches the spec, whether a change spec is finished, or whether the code or UI follows the project's written coding, design or mobile guidelines (design drift). Not for writing or merging specs (use spec-creator) or judging whether a patch works (use reasoning-semiformally).
---

# Spec Reviewer

Review a spec by certificate: state premises, resolve every reference or claim through a fixed sequence, classify what does not match, and end with a verdict from a fixed rubric. Tie every reported issue to a specific reference that did not resolve, a claim that did not map to code, or a contradiction between two passages — never to an impression.

A **canonical spec** describes what exists in the current branch or, before anything is built, the target. A **change spec** proposes a change to one that is built or `Locked`. Both follow spec-creator's [conventions](../spec-creator/references/conventions.md); read them first for the layout and page format.

**A canonical body claim that no code backs is a divergence.** Surface it; never soften it to "deferred", even if the page or the user calls it that, or edit the body to match a half-built feature. Adopted guideline rules are policy, not implementation claims; R2 says how to review them.

## Choose the mode

| Mode | Question | Typical requests |
|---|---|---|
| **R1** — change spec vs canonical spec | Do its references resolve, and does it contradict what stays in force? Used before acceptance or merge. | "review this change spec", "is the change spec consistent with the spec", "validate the change spec before merge", "does this RFC still line up with the spec" |
| **R2** — canonical spec vs code | What does the spec claim that the code lacks (missing) or does differently (incorrect), and what does the code ship that the spec omits (unspec'd)? | "does the implementation match the spec", "check the spec against the code", "find spec divergences", "is the spec still accurate", "audit the spec against what we built", "review design drift", "has the UI drifted from our guidelines" |
| **R3** — change spec vs code | Has the proposed delta shipped (NONE / PARTIAL / IMPLEMENTED), and which gaps remain? | "has this change spec been implemented", "is the change spec done", "how much of the change spec is implemented", "did we finish the tagging change", "is this RFC ready to mark Implemented" |

If the request names no comparison ("review the spec"), use R1 for a change spec and R2 for a canonical spec.

Combine modes in this order, each with its own verdict block:

- **Full spec-set review: R2, then R1.** Run R2 on each canonical page, then R1 on each pending change spec. Say where a divergence R2 found affects a section the change spec also touches.
- **Clearing a change spec for merge: R3, then R1.** If the user also wants the canonical set reviewed, run R2 first. R3 must return IMPLEMENTED before the status moves to `Implemented`; R1 confirms the delta still fits the canonical spec before the merge.

Do not use this skill to write or change a spec; that is spec-creator's job.

Skip the templates in two cases:

- The request or the spec change is trivial (a typo, a date bump, formatting). Review it normally; if the request is to fix a one-line typo, just fix it.
- There are no references to resolve and no code to map: one self-contained prose page with no entities or cross-links. Review it normally.

## Workflow

### 1 — Gather the inputs

1. **Locate the spec set.** Read `.specs/README.md` for the layout. Global pages are in `.specs/`; per-package pages are in `.specs/<package>/specs/` or, when co-located, `<package-location>/.specs/`. Change specs are in `.specs/changes/`.
2. **Read the canonical pages in scope end to end**, plus their `canonical-types.schema.json`; many divergences are schema-vs-prose or schema-vs-code. For R1 and R3, read the whole change spec.
3. **For R2 and R3, locate the code.** For R2, map each page to the package, module, or routes it describes. For R3, start from the `file:line` pointers in the change spec's `Implementation notes` and widen as needed. If the mapping is unclear, check the likely candidates and say what you assumed; ask only when there are too many to check.
4. **State the mode** (R1, R2, R3, or a combination) so the user can redirect you, then continue.

### 2 — Apply the template

Read the template for the mode and follow it literally; do not reconstruct it from memory.

- **R1:** [references/r1-change-vs-canonical.md](references/r1-change-vs-canonical.md)
- **R2:** [references/r2-canonical-vs-code.md](references/r2-canonical-vs-code.md). When comparing the UI with design or mobile design guidelines, including any design-drift request, also read [references/design-drift.md](references/design-drift.md).
- **R3:** [references/r3-change-vs-code.md](references/r3-change-vs-code.md)

Background in spec-creator, to read with the template:

- R1 and R3: [change-specs.md](../spec-creator/references/change-specs.md) — the change-spec document structure, lifecycle, and merge procedure.
- R1 and R2: [checklist.md](../spec-creator/references/checklist.md) — the structural rules. "Change specs" and "Cross-links" apply to R1; "Branch reality", "Schema sidecar", and "Cross-links" apply to R2.

### 3 — Report

Give the written-out steps and the template's verdict block in your reply. Create or edit a report file only when the user asks you to save the review or update an existing report. Finding an earlier report or evidence record in `.specs/reviews/` is not such a request: use it as input, and offer to update it if it is now out of date.

End with one concrete fix per issue, naming its anchor (path, heading, `file:line`, or field) and the edit that resolves it. The template says which remedy fits each kind of issue.

Suggest and route; do not rewrite canonical pages or change specs, write missing code, or flip a status unprompted. When the user accepts a spec edit, hand it to the skill that owns the page: `development-guidelines`, `design-guidelines`, or `mobile-design-guidelines` for its own page, and `spec-creator` for everything else.

## When invoked by spec-creator

| Point | Run |
|---|---|
| A change spec has been drafted, before it is presented | R1 |
| Investigation, when the user reports that code may have drifted from a spec | R2, before any rewrite |
| The user asks to merge a change spec | R3, then R1, before the merge proceeds |

The spec set, owner, and date are already established: skip input 1, state the mode, and return the review. spec-creator owns the resulting edits.

A review needs only the spec and the code, so a sub-agent can run it.
