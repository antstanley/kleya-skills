. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/tidepool.sh"
index '[Design guidelines](design-guidelines.md)' '[Storefront](storefront/specs/00-overview.md)'
full_page
overview storefront Storefront 'The storefront package is the public web shop. Its design differences are in [02-design.md](02-design.md).'
{
  printf '# Storefront design\n\n**Status:** Implemented · **Date:** 2026-11-05 · **Owner:** Sam Ortiz · **Scope:** storefront\n\nRead first: [global design guidelines](../../design-guidelines.md).\n\n- Product pages keep an Add to cart bar at the bottom of the screen on phones. It never hides focused content.\n'
  closing '*Add to cart bar.* **Persistent on product pages.** Product pages are long.'
} > .specs/storefront/specs/02-design.md
echo '- [Design](02-design.md)' >> .specs/storefront/specs/README.md
