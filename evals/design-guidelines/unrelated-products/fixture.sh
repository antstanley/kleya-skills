. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
mkdir -p bank game
printf ':root { --brand: navy; --font: Georgia, serif; }\n:focus-visible { outline: 2px solid; }\n' > bank/theme.css
printf ':root { --brand: orange; --font: Fredoka, sans-serif; }\n:focus-visible { outline: 2px solid; }\n' > game/theme.css
