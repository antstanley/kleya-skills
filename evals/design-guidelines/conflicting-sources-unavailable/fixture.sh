. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
mkdir -p src
printf '# Brand guide\n\nHeadings are Georgia. The brand color is red, #b3261e. Layouts are spacious and editorial.\n' > BRAND.md
printf ':root { --font: Inter, sans-serif; --brand: #1d4ed8; --row-height: 28px; }\nh1, h2 { font-family: var(--font); color: var(--brand); }\n' > src/theme.css
