. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
mkdir -p src
cat > src/theme.css <<'X'
:root { --surface: #ffffff; --text: #1a1a1a; }
[data-theme="dark"] { --surface: #18181b; --text: #66666b; }
X
guidelines
