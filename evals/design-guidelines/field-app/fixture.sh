. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/tidepool.sh"
index '[Design guidelines](design-guidelines.md)'
design_page
sed -i.bak 's/Public customers rely on the product/Inspectors rely on it every day/' .specs/design-guidelines.md && rm .specs/design-guidelines.md.bak
