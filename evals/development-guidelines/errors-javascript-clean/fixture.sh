. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
git_repo
spec_index '- [Development guidelines](development-guidelines.md)'
echo '{ "name": "uploads", "type": "module" }' > package.json
mkdir -p src
echo 'export const main = () => {};' > src/main.js
cat > .specs/development-guidelines.md <<X
$HEADER

The rules for everyone, human or agent, who writes code here. The repo is JavaScript and adopts Clean Code.

## Clean Code — the pervasive style

- **Small functions that do one thing.**

## Limits and bounds

Every limit is a named constant.

$(closing)
X
