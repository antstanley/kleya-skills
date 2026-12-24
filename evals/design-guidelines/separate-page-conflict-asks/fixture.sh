. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/tidepool.sh"
index '[Design guidelines](design-guidelines.md)' '[Mobile design guidelines](mobile-design-guidelines.md)'
design_page 'Body text is 14 px.'
mobile_page
python3 - <<'X'
p = ".specs/mobile-design-guidelines.md"
s = open(p, encoding="utf-8").read()
s = s.replace("## Touch interaction\n\n", "## Touch interaction\n\n- Body text is at least 16 px.\n", 1)
open(p, "w", encoding="utf-8").write(s)
X
