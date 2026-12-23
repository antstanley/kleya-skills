. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
mkdir apps/site
echo '<h1>Desk</h1><a href="/privacy.html">Privacy</a>' > apps/site/index.html
echo '<h1>Privacy</h1><p>Entries stay in your browser.</p>' > apps/site/privacy.html
