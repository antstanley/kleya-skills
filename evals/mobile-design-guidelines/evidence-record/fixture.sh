. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
index '[Design guidelines](design-guidelines.md)' '[Mobile design guidelines](mobile-design-guidelines.md)' '[Storefront](storefront/specs/00-overview.md)'
design_page
mobile_page
overview storefront Storefront 'The storefront package is the public web shop. Its mobile differences are in [02-mobile-design.md](02-mobile-design.md).'
{
  printf '# Storefront mobile design\n\n**Status:** Implemented · **Date:** 2026-11-05 · **Owner:** Sam Ortiz · **Scope:** storefront\n\nRead first: [global mobile design guidelines](../../mobile-design-guidelines.md).\n\n- Product pages keep an Add to cart bar at the bottom of the screen. It never hides focused content.\n'
  closing '*Add to cart bar.* **Persistent on product pages.** Product pages are long.'
} > .specs/storefront/specs/02-mobile-design.md
echo '- [Mobile design](02-mobile-design.md)' >> .specs/storefront/specs/README.md
