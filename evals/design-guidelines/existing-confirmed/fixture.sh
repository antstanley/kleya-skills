. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
mkdir -p src
printf '{ "name": "ops", "dependencies": { "react-aria-components": "1.5.0" } }\n' > package.json
printf '# Design\n\nInter for all text. Grays only. Screens are static. Controls come from React Aria.\n' > DESIGN.md
cat > src/tokens.css <<'X'
:root {
  --font: Inter, sans-serif;
  --gray-50: #fafafa; --gray-100: #f4f4f5; --gray-200: #e4e4e7; --gray-300: #d4d4d8;
  --gray-400: #a1a1aa; --gray-500: #71717a; --gray-600: #52525b; --gray-700: #3f3f46;
  --gray-800: #27272a; --gray-900: #18181b; --gray-950: #09090b;
}
X
