. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
index '[Design guidelines](design-guidelines.md)' '[Mobile design guidelines](mobile-design-guidelines.md)' '[Storefront](storefront/specs/00-overview.md)'
design_page
mobile_page
overview storefront Storefront 'The storefront package is the public web shop. Its design differences are in [02-design.md](02-design.md).'
{
  printf '# Storefront design\n\n**Status:** Implemented · **Date:** 2026-11-05 · **Owner:** Sam Ortiz · **Scope:** storefront\n\nRead first: [design guidelines](../../design-guidelines.md). This page records what differs in the storefront.\n\n## Visual language\n\n- Prices use the accent color.\n'
  closing '*Price color.* **Accent.** Shoppers compare prices first.'
} > .specs/storefront/specs/02-design.md
echo '- [Design](02-design.md)' >> .specs/storefront/specs/README.md
