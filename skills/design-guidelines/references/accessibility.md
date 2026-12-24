# Accessibility in design guidelines

Use this to set the accessibility target and write its requirements. It doesn't call for a
full audit, UI fixes, tool installation, or wider project scope.

## Establish the target

Read existing accessibility policies, design decisions, component documentation, and product
constraints first. Record the adopted standard, version, and level; the surfaces and important
journeys it applies to; and any additional project commitments. A target states intent. It is
not verified conformance or a legal conclusion.

**Web:** keep an established target and propose upgrades explicitly. With no settled target,
recommend **WCAG 2.2 Level AA** and confirm it, or adopt it when the user has delegated the
choice. If it stays unsettled and doesn't block the rest, write the settled requirements and
leave the target in Open questions.

The [W3C Recommendation](https://www.w3.org/TR/WCAG22/) is normative; its
[Understanding documents](https://www.w3.org/WAI/WCAG22/Understanding/) help interpret it. AA
means all applicable A and AA criteria in the declared scope, and conformance covers full
pages and complete processes, not sampled components.

**Native or mixed:** establish platform-specific guidance and assistive-technology
expectations, and verify any platform requirement you name from its official source. If you
can't reach the source, leave the value in Open questions. A web
checklist alone doesn't establish native accessibility.

## Discover barriers and needs

| Starting point | Inspect or ask | Record |
|---|---|---|
| Greenfield | Existing commitments; important journeys; target platforms/input methods; known assistive-technology needs; component-library constraints | Confirmed policy, absent implementation, and planned acceptance evidence |
| Existing project | Current semantic structure, keyboard behavior, themes/contrast, zoom/reflow, forms/status feedback, and relevant media; available audits and tests | Observed barriers, intentional identity, target, and evidence limits |
| Existing guidelines | Decisions and only the surfaces affected by the requested update | Target inherited; new contradictions or gaps made explicit |

Don't require users to disclose disabilities or name every assistive technology; propose
practical testing when that detail is unknown. Preserve the visual identity while identifying
barriers, but brand preference doesn't make a failed requirement pass.

## Requirements to make concrete

Select the areas that apply; this is not the whole standard. Link the specific criteria behind
each acceptance rule, and check their levels, thresholds, conditions, and exceptions at the
source.

| Area | Decisions and observable expectations |
|---|---|
| Keyboard and focus | All applicable actions work by keyboard; focus order is meaningful and the focus indicator is visible; sticky content does not obscure focus contrary to the target; skip navigation works on activation; modal entry, containment, exit, and focus restoration are defined. |
| Visual adaptation | Text and control contrast meet applicable criteria in supported themes; information is not conveyed by color alone; zoom, reflow, and text-spacing changes preserve content and controls. |
| Semantics | Headings, landmarks, reading order, accessible names, roles, and states express the interface; prefer native controls where they meet the need. |
| Forms and feedback | Persistent labels/instructions, associated and understandable errors, recovery guidance, and announced status changes are specified for relevant flows. |
| Input and timing | Applicable target-size and spacing rules, alternatives to dragging/complex gestures, timeout handling, and accessible authentication are specified where those interactions exist. |
| Motion | Define preference-aware alternatives, pause/stop controls where required, and flashing limits; separate extra project motion policy from the selected conformance level. |
| Content and media | Meaningful images have appropriate alternatives; decorative images do not add noise; captions, transcripts, and audio description follow the applicable media criteria; instructions use clear language. |

These WCAG 2.2 criteria cover the rules that phones, tablets, and zoom put under most strain. Name
the relevant ones in acceptance rules when the adopted target includes them:

| Rule | Related criterion |
|---|---|
| Content works at 320 CSS px without two-dimensional scrolling | 1.4.10 Reflow (AA) |
| Text can be enlarged to 200% | 1.4.4 Resize Text (AA) |
| Layout works in both orientations | 1.3.4 Orientation (AA) |
| Targets are large enough or spaced apart | 2.5.8 Target Size (Minimum) (AA); 2.5.5 Target Size (Enhanced) (AAA) |
| Gestures have simple alternatives | 2.5.1 Pointer Gestures (A); 2.5.7 Dragging Movements (AA) |
| Content revealed on hover or focus is dismissible, hoverable, and persistent | 1.4.13 Content on Hover or Focus (AA) |
| Nothing depends on hover | No single criterion: keyboard access is 2.1.1 Keyboard (A); reaching it by tap is project policy |
| Sticky bars never entirely hide the focused control | 2.4.11 Focus Not Obscured (Minimum) (AA); no part hidden is 2.4.12 (AAA) |

Don't present stronger project policy as a standard minimum. In WCAG 2.2, Target Size
(Minimum) is AA, but Target Size (Enhanced) and Animation from Interactions are AAA. A project
can adopt larger targets or reduced-motion rules without AA requiring them.

## Acceptance

Put accessibility acceptance in `Design definition of done`. Each item names the journey and
state, the criterion or project policy, the expected behavior, and the automated and manual
evidence needed. Combine available automated checks with manual keyboard, visual, and
assistive-technology checks suited to the changed journeys; the W3C's
[evaluation guidance](https://www.w3.org/WAI/test-evaluate/) says no tool alone can determine
whether a site meets accessibility standards.

Name the environment to record: revision, route or screen and state, browser and platform,
assistive technology and version when used, and viewport, zoom, theme, and motion preference
as relevant. Label results as [evidence-template.md](evidence-template.md) defines, and never
claim compliance beyond what those results show.

Example: for skip navigation, test first-Tab visibility, activate the link, and verify that
keyboard navigation continues from the main content. Test reduced-motion behavior when it is
adopted policy.

## Known barriers

Keep the adopted requirement in the body. In Open questions, put each known barrier, missing
check, or unsettled target, with the affected surface and the evidence that would resolve it.
Approving a deferral doesn't make a failed criterion conformant or not applicable.

Package deltas inherit shared requirements. Give a reason when one doesn't apply to a surface,
and resolve contradictory policy explicitly.
