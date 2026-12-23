. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
jj_repo
spec_index '- [Development guidelines](development-guidelines.md)'
printf '[package]\nname = "uploads"\nversion = "0.1.0"\nedition = "2024"\n' > Cargo.toml
cat > .specs/development-guidelines.md <<X
$HEADER

The rules for everyone, human or agent, who writes code here. The repo is Rust and adopts Tiger Style.

## Tiger Style — the pervasive style

- **Limits on everything.**

## Version control

- **Conventional Commits** for the subject line.
- **\`jj\` is the sole version-control front end.** Do not run \`git commit\` against a jj working copy.
- **jj does not run Git hooks.** Run \`cargo test\` before \`jj git push\`.

$(closing)
X
