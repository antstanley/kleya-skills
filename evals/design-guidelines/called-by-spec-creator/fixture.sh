. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
mkdir -p src
printf ':root { --accent: #1d4ed8; --font: Inter, sans-serif; }\nbutton { background: var(--accent); color: #fff; }\n' > src/theme.css
