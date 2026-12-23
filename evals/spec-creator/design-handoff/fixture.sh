. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
mkdir src
echo "{ \"name\": \"desk-admin\", \"type\": \"module\" }" > package.json
echo ":root { --accent: #0a5; } .input { border: 1px solid var(--accent); border-radius: 8px; }" > src/theme.css
echo "<link rel=stylesheet href=theme.css><form><label>Name <input class=input></label></form>" > src/profile.html
echo "<form><label>Email <input style=\"border: 3px solid red\"></label></form>" > src/legacy-invite.html
