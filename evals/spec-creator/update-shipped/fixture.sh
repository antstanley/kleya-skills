. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
sed -i.bak 's/text, createdAt/text, pinned: false, createdAt/' apps/editor/entry.js; rm apps/editor/entry.js.bak
