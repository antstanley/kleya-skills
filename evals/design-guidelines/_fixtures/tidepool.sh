# Shared pages for a small product, Tidepool. Each function writes one part of the project.

# closing <decision> <open question>: the closing block of a spec page.
closing() {
  printf '\n## Assumptions and open questions\n\n**Assumptions**\n\n- (None at this stage.)\n\n**Decisions**\n\n- %s\n\n**Open questions**\n\n- %s\n' \
    "${1:-(None at this stage.)}" "${2:-(None at this stage.)}"
}

# index <line>...: .specs/README.md with one list item per argument.
index() {
  mkdir -p .specs
  { printf '# Specs\n\n'; printf -- '- %s\n' "$@"; } > .specs/README.md
}

# design_page [rule]: .specs/design-guidelines.md, with one optional extra typography rule.
design_page() {
  mkdir -p .specs
  {
    cat <<'X'
# Design guidelines

**Status:** Implemented · **Date:** 2026-11-02 · **Owner:** Sam Ortiz · **Scope:** Repo-wide

The shared visual and interaction design of Tidepool.

## Visual language

- Type is Inter for every text style.
- The accent color is #0B5FFF on white. Errors are #B3261E.
X
    [ -n "$1" ] && echo "- $1"
    cat <<'X'

## Interaction

- Every control has visible keyboard focus.
- Transitions last at most 150 ms, and none play when the user prefers reduced motion.

## Adaptation and accessibility

- The target is WCAG 2.2 Level AA for every screen.
X
    closing "*Accessibility target.* **WCAG 2.2 Level AA.** Public customers rely on the product."
  } > .specs/design-guidelines.md
}

# full_page: .specs/design-guidelines.md with its phone and tablet rules on the same page.
full_page() {
  design_page
  python3 - <<'X'
p = ".specs/design-guidelines.md"
s = open(p, encoding="utf-8").read()
s = s.replace("## Interaction\n", """## Layout and breakpoints

- Layouts start at 360 px wide and work down to 320 px. The page never scrolls sideways.
- Breakpoints are `tablet` at 700 px and `desktop` at 1100 px.

## Interaction

- Touch targets are at least 48 × 48 px. This is project policy, above the WCAG 2.2 AA minimum of 24 × 24 px.""", 1)
s = s.replace("## Assumptions and open questions\n", """## Design definition of done

| Requirement | Expected result | Evidence |
|---|---|---|
| Layout at 360 px | Single column, no sideways page scroll | Rendered check |
| Reflow at 320 px | No lost content, no sideways page scroll | Rendered check |
| Rotation | The journey works in portrait and landscape | Device or emulator check |
| Real devices | The journey works on a real iPhone and a real Android phone | Real-device check |

## Assumptions and open questions
""", 1)
s = s.replace("**Decisions**\n\n", "**Decisions**\n\n- *Touch target size.* **48 × 48 px.** Customers book while walking.\n", 1)
open(p, "w", encoding="utf-8").write(s)
X
}

# mobile_page: a separate .specs/mobile-design-guidelines.md, as older spec sets have.
mobile_page() {
  mkdir -p .specs
  {
    cat <<'X'
# Mobile design guidelines

**Status:** Implemented · **Date:** 2026-11-03 · **Owner:** Sam Ortiz · **Scope:** Repo-wide

Read first: [design guidelines](design-guidelines.md). This page adds the mobile rules.

## Layout and breakpoints

- Layouts start at 360 px wide and work down to 320 px. The page never scrolls sideways.
- Breakpoints are `tablet` at 700 px and `desktop` at 1100 px.

## Touch interaction

- Tap targets are at least 48 × 48 px. This is project policy, above the WCAG 2.2 AA minimum of 24 × 24 px.

## Mobile definition of done

| Requirement | Expected result | Evidence |
|---|---|---|
| Layout at 360 px | Single column, no sideways page scroll | Rendered check |
| Reflow at 320 px | No lost content, no sideways page scroll | Rendered check |
| Rotation | The journey works in portrait and landscape | Device or emulator check |
| Real devices | The journey works on a real iPhone and a real Android phone | Real-device check |
X
    closing "*Tap target size.* **48 × 48 px.** Customers book while walking."
  } > .specs/mobile-design-guidelines.md
}

# overview <package> <title> <sentence> [decision]: a package overview with its index.
overview() {
  mkdir -p ".specs/$1/specs"
  {
    printf '# %s overview\n\n**Status:** Implemented · **Date:** 2026-11-04 · **Owner:** Sam Ortiz\n\n%s\n\n## Detail pages\n\n| Page | Covers |\n|---|---|\n| [01-behavior.md](01-behavior.md) | Behavior |\n' "$2" "$3"
    closing "$4"
  } > ".specs/$1/specs/00-overview.md"
  {
    printf '# %s behavior\n\n**Status:** Implemented · **Date:** 2026-11-04 · **Owner:** Sam Ortiz\n\nWhat the %s package does.\n' "$2" "$1"
    closing
  } > ".specs/$1/specs/01-behavior.md"
  printf '# %s specs\n\nShared rules are in the [global specs](../../README.md).\n\n- [Overview](00-overview.md)\n- [Behavior](01-behavior.md)\n' "$2" > ".specs/$1/specs/README.md"
}
