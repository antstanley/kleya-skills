. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/tidepool.sh"
index '[Design guidelines](design-guidelines.md)'
design_page
mkdir -p docs src
cat > src/theme.js <<'X'
export const breakpoints = { values: { xs: 0, sm: 600, md: 905, lg: 1240 } };
X
cat > docs/product.md <<'X'
# Wine shop

- Public site, found through search.
- Breakpoints come from our component library, in src/theme.js.
- Largest Contentful Paint budget: 1.8 seconds on phones.
- We support and test on iPhone SE and Pixel 7a.
- Tablets get a separate catalogue layout with a filter column. We accept the extra upkeep.
- The law requires a full-screen age check on the first visit.
X
