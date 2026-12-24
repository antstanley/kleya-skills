# Design drift review (R2 adaptation)

Use to compare implemented visual or interaction behavior with canonical design policy.
This is R2 applied to design, not a fourth mode: follow the
[R2 procedure](r2-canonical-vs-code.md) and its verdict rubric, including
[Guidelines and visual claims](r2-canonical-vs-code.md#guidelines-and-visual-claims), with
the additions below. Produce a review with its evidence. Do not edit the UI, accept
observed deviations as policy, or change the canonical guidelines.

## Establish the comparison

Read the global design guidelines, the separate mobile page if the specs still have one, and the
applicable package deltas with their decisions. Apply each rule at the widths and input it names;
two values for one rule, with no condition separating them, are a policy conflict. Resolve inheritance before judging a local
difference: an adopted compact admin layout need not match an expressive marketing page. A
package cannot silently weaken shared accessibility commitments; an unresolved
contradiction is a policy conflict.

State the routes/components and states in scope, the canonical revision, the
implementation/build identity, and the available evidence. Select the relevant typography,
semantic color, spacing, component variant, responsive/content-extreme, focus, motion, and
accessibility rules. Map each to its actual token, component boundary, and rendered or
interactive behavior. Judge against the adopted policy only; this review has no palette,
font ban, or preferred aesthetic of its own.

Record results and artifact/environment provenance in
[the design evidence record](../../design-guidelines/references/evidence-template.md),
or in your reply using its columns when you are not writing files. Reuse an existing compatible record. Check old evidence against the current requirements
and relevant source/build changes. Unrelated file changes alone do not invalidate it, and
an earlier task passing does not validate it. An unknown revision, changed relevant code,
missing artifacts, or inadequate state coverage leaves current behavior `UNVERIFIED` until
suitable evidence is collected. Attribute supplied checks; do not claim you ran them.

## Apply R2 in both directions

**Forward pass.** For each applicable rule, resolve the source and then the evidence its
observable claim needs. A token declaration does not prove that a nested component uses it;
a screenshot does not prove subsequent focus movement. Run available authorized checks, but
do not invent commands, install tools, or expand into unrelated UI fixes.

**Reverse pass.** Inspect significant UI patterns on the selected surfaces for rules
missing from the spec. Repetition alone does not establish intentional policy. A new
component variant is a candidate omission to confirm, not a reason to redesign the page.

For each finding, record the guideline anchor, implementation location, route/state,
evidence IDs, impact on the adopted rule, and a concrete remedy. Classify it as one of:

- **Implementation drift:** evidenced mismatch or missing behavior against settled policy.
  Keep the rule and propose a scoped implementation change.
- **Documentation drift:** the implementation differs, and an authoritative accepted
  decision establishes the new intent. Propose the corresponding spec update. Observed code
  alone is not authority to replace policy.
- **Unspecified pattern or policy conflict:** report it as unresolved, with the intent or
  inheritance decision needed. Do not choose a winner silently.
- **Verification gap:** the required observation is unavailable or stale. Name the exact
  recheck.

Disclosed barriers, deferrals, and exceptions remain findings, not passes. Keep an issue's
historical result separate from current evidence; a verified fix can close that finding
without claiming that the entire site conforms.

## Report and hand off

Use R2's verdicts; the evidence record's labels describe single observations and do not
replace them. `CONFORMS` covers only the stated scope and requires both passes. It does not
adopt a formal accessibility target or establish site-wide conformance.

Give the report and evidence in your reply. Write files only when the user asks you to save the
review or update a report. Then update the existing report of this review, or, if there is none,
create `.specs/reviews/YYYY-MM-DD-<scope>-design-drift.md` and link any evidence record from it.
Include every R2 step, the classified findings, the inspected scope, and the untested
remainder. Propose one concrete follow-up per finding; author fixes only when separately
requested or already authorized in the session.
