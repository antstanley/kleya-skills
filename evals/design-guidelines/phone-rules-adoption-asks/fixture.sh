. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/tidepool.sh"
index '[Design guidelines](design-guidelines.md)'
design_page 'Text is 14 px everywhere, form fields included.'
mkdir -p src
cat > index.html <<'X'
<!doctype html>
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<link rel="stylesheet" href="src/app.css">
<nav><div class="account">Account<ul class="menu"><li><a href="/orders">Orders</a></li></ul></div></nav>
X
cat > src/app.css <<'X'
@import "tailwindcss";
@theme {
  --breakpoint-*: initial;
  --breakpoint-phablet: 480px;
  --breakpoint-tablet: 900px;
  --breakpoint-wide: 1400px;
}
body { font-size: 14px; }
.account .menu { display: none; }
.account:hover .menu { display: block; }
X
