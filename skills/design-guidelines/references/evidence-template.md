# Design evidence record

A record of observations against adopted requirements. It neither adopts design policy nor
changes the UI.

## Result labels

| Label | Meaning |
|---|---|
| `verified` | The named check was performed and met the expectation in the recorded scope and environment. |
| `failed` | Evidence shows the expectation is unmet. Record the barrier and affected journey. An approved deferral or documented exception doesn't change this. |
| `not tested` | Required evidence is missing, unavailable, stale, or insufficient. Never count it as a pass. An unavailable browser or screen reader leaves its check here. |
| `not applicable` | The requirement doesn't apply to this surface or state, with an explicit reason. An inaccessible implementation is not a reason. |

Labels describe single observations. They don't replace spec-reviewer verdicts, where
`not tested` becomes `UNVERIFIED`.

## What evidence can show

- Source inspection doesn't prove rendered behavior.
- A screenshot doesn't prove focus movement, keyboard activation, or announcements.
- An automated scan doesn't prove keyboard activation or screen-reader announcements, and
  doesn't establish accessibility on its own.
- DOM or accessibility-tree inspection doesn't prove screen-reader behavior.
- Browser device emulation is not a real-device result. Say which one each observation came from.
- One journey, a sample, or a component library doesn't establish site-wide conformance.

## Where the record goes

Reuse the project's artifact layout. If a task or review covers the work, keep the record
beside its artifacts; otherwise use
`.specs/reviews/YYYY-MM-DD-<scope>-design-evidence.md`. Choose an unused descriptive name and
never overwrite historical results. Link the record from its task or review, if any.
`.specs/README.md` lists `.specs/reviews/` as one entry; add it if it is missing.

## Filling it in

- Resolve the global design guidelines, any separate mobile page the specs still have, and
  applicable package deltas before selecting checks. Link each row to its exact requirement.
- Use separate rows for source inspection, rendered appearance, keyboard interaction, and
  assistive-technology results when they prove different things. Refer to shared environments
  by ID.
- Record the build that was tested, not the checkout at the time of writing. For a dirty tree,
  add the relevant changed paths and content hashes, or a saved patch.
- Attribute supplied evidence to its author or report. Never present it as a check you
  performed.
- Before reusing older evidence, establish that its requirements, relevant implementation,
  and environment still apply. A different commit alone doesn't invalidate unrelated
  evidence. If you can't establish the relationship, the current result is `not tested`; keep
  the historical outcome separately.
- State missing metadata and artifacts. Don't invent evidence to fill a field.

Adapt this skeleton and remove the placeholders:

```markdown
# Design evidence — <scope>

**Date:** YYYY-MM-DD · **Collector:** <human/agent/tool identity> · **Scope:** <surfaces>
**Requirements:** <global guideline and applicable package-delta links/anchors>
**Implementation:** <tested revision/build; relevant dirty-file hashes or patch if needed>
**Related task/review:** <resolving link, when one exists>

## Environments

| ID | Browser/platform | Viewport, orientation, zoom/text size | Network profile | Theme/motion | Assistive technology | Tools |
|---|---|---|---|---|---|---|
| E1 | <name/version, OS; real device or emulation> | <actual values> | <throttling profile, or not relevant> | <actual preferences> | <name/version or not used/unavailable> | <actual command/version or manual method> |

## Results

| ID | Requirement | Route/screen and state | Environment | Expected behavior | Method and actual observation | Evidence | Current result and rationale |
|---|---|---|---|---|---|---|---|
| D1 | <link/anchor and criterion or project rule> | <journey/state> | E1 | <observable expectation> | <steps and actual outcome; performed here or supplied by whom> | <artifact link plus capture revision/date; or unavailable> | <verified / failed / not tested / not applicable; why> |

## Coverage and limits

<Requirements/states inspected and those excluded, with reasons. Missing environment or
artifact metadata. Full process coverage versus sampled components. Outstanding browser,
keyboard or assistive-technology checks. No broader claim than these results support.>

## Follow-up

| Result ID | Barrier or missing evidence | Resolution evidence needed | Owner/tracking |
|---|---|---|---|
| <D1> | <known failure or verification gap> | <concrete recheck> | <known owner/link or unassigned> |

<For a recheck, link the previous record and identify the result being superseded. Keep
historical failures available; only a new applicable passing check resolves a current gap.>
```

Verify local links. Keep large logs and screenshots with the project's review artifacts and
link them; don't copy them into canonical policy. Before removing temporary evidence, keep a
compact durable record in an agreed location and update the references to it. Never claim a
removed artifact still exists.
