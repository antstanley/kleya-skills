. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index '[Design guidelines](design-guidelines.md)' '[Admin](../apps/admin/.specs/README.md)'
guidelines
mkdir -p apps/admin/.specs
printf '# Admin specs\n\nRead the [global specs](../../../.specs/README.md) first.\n\n- [Overview](00-overview.md)\n- [Design](01-design.md)\n' > apps/admin/.specs/README.md
page() { printf '# %s\n\n**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam%s\n\n%s\n\n## Assumptions and open questions\n\n**Assumptions**\n\n- (None at this stage.)\n\n**Decisions**\n\n- %s\n\n**Open questions**\n\n- (None at this stage.)\n' "$@"; }
page 'Admin overview' '' 'The admin web app. See [Design](01-design.md).' '(None at this stage.)' > apps/admin/.specs/00-overview.md
page 'Admin design' ' · **Scope:** apps/admin' 'Read first: [global design guidelines](../../../.specs/design-guidelines.md). The admin sidebar is always open.' \
  '*Sidebar.* **Always open.** Staff move between queues constantly.' > apps/admin/.specs/01-design.md
