. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
mkdir -p src
printf ':root { --accent: #1d4ed8; --radius: 4px; --control-height: 32px; }\n' > src/theme.css
printf 'button { background: var(--accent); border-radius: var(--radius); height: var(--control-height); }\n' > src/button.css
printf 'input { border: 1px solid var(--accent); border-radius: var(--radius); height: var(--control-height); }\n' > src/input.css
printf '.settings-form button { background: #7e22ce; border-radius: 20px; height: 48px; }\n' > src/settings.css
