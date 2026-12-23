# Shared pieces for the design-guidelines cases.

# specs_index [line...]: .specs/README.md, with one bullet per argument.
specs_index() {
  mkdir -p .specs
  { printf '# Specs\n\n'; for l in "$@"; do printf -- '- %s\n' "$l"; done; } > .specs/README.md
}

# guidelines [rule]: adopted guidelines for a web app, plus the theme they cite.
guidelines() {
  mkdir -p .specs src
  [ -f .specs/README.md ] || specs_index '[Design guidelines](design-guidelines.md)'
  [ -f src/theme.css ] || printf ':root { --surface: #ffffff; --text: #1a1a1a; }\n' > src/theme.css
  cat > .specs/design-guidelines.md <<X
# Design guidelines

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam · **Scope:** Repo-wide

This page governs the look and behavior of the web product, which support staff use all day.

## Visual foundations

- Body text is Inter, 16 px.
- Colors are the semantic roles in [theme.css](../src/theme.css).
- Table rows are 48 px high.

## Interaction conventions

- Every control has visible keyboard focus.
- Pages change without animation.
${1:+- $1
}
## Adaptation and accessibility

The target is WCAG 2.2 Level AA for the whole web product.

## Design definition of done

| Requirement | Scope and expected result | Evidence | Existing enforcement |
|---|---|---|---|
| Visible focus | Every control, on keyboard focus | Interaction check | Manual review |

## Assumptions and open questions

**Assumptions**

- (None at this stage.)

**Decisions**

- *Motion.* **No page transitions.** Staff switch pages hundreds of times a day, and animation slows them down.
- *Density.* **48 px rows.** Staff scan long tables, and tall rows reduce misreads.

**Open questions**

- (None at this stage.)
X
}
