. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
mkdir src
echo '{ "name": "slug", "type": "module", "exports": "./src/slug.js" }' > package.json
echo 'export const slug = (title) => title.toLowerCase().replaceAll(" ", "-");' > src/slug.js
