. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index '[Design guidelines](design-guidelines.md)' '[Admin](admin/README.md)' '[Marketing](marketing/specs/00-overview.md)'
guidelines
for p in admin marketing; do
  mkdir -p .specs/$p/specs
  printf '# %s overview\n\n**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam\n\nThe %s web package.\n\n## Detail pages\n\n| Page | Covers |\n|---|---|\n| [Domain model](01-domain-model.md) | Entities |\n\n## Assumptions and open questions\n\n**Assumptions**\n\n- (None at this stage.)\n\n**Decisions**\n\n- (None at this stage.)\n\n**Open questions**\n\n- (None at this stage.)\n' $p $p > .specs/$p/specs/00-overview.md
  printf '# %s domain model\n\n**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam\n\nAn Item has a `name`.\n\n## Assumptions and open questions\n\n**Assumptions**\n\n- (None at this stage.)\n\n**Decisions**\n\n- (None at this stage.)\n\n**Open questions**\n\n- (None at this stage.)\n' $p > .specs/$p/specs/01-domain-model.md
done
printf '# Admin specs\n\nRead the [global specs](../README.md) first.\n\n- [Overview](specs/00-overview.md)\n- [Domain model](specs/01-domain-model.md)\n' > .specs/admin/README.md
