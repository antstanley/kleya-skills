. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
git_repo
spec_index '- [Development guidelines](development-guidelines.md)'
js_repo
js_clean_page
mkdir -p gateway
printf 'module example.com/gateway\n\ngo 1.25\n' > gateway/go.mod
printf 'package main\n\nfunc main() {}\n' > gateway/main.go
