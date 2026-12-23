. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
git_repo
spec_index '- [Development guidelines](development-guidelines.md)'
printf '[package]\nname = "uploads"\nversion = "0.1.0"\nedition = "2024"\n' > Cargo.toml
mkdir -p src
echo 'fn main() {}' > src/main.rs
cat > .specs/development-guidelines.md <<X
$HEADER

The rules for everyone, human or agent, who writes code here. The repo is Rust and adopts Clean Code.

## Clean Code — the pervasive style

- **Small functions that do one thing.**

## Limits and bounds

Every limit is a named constant.

$(closing)
X
