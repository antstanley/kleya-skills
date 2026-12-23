. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
# Breaks the adopted rule that every timestamp is an RFC3339 string.
sed -i.bak 's/new Date().toISOString()/Date.now()/' apps/editor/entry.js; rm apps/editor/entry.js.bak
