. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
mkdir -p examples/foo/specs src
echo 'export const slug = (title) => title.toLowerCase().replaceAll(" ", "-");' > src/slug.js
echo '{ "name": "slug", "type": "module", "exports": "./src/slug.js" }' > package.json
cat > examples/foo/specs/00-overview.md <<'Y'
# Foo

Version 3, last edited by Kim

## Contract

`foo(x)` returns `x` twice.

## Guarantees

- Never throws.

## Coming in the next iteration

- Streaming.
Y
