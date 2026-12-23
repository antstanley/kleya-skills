. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
git_repo
spec_index '- [Development guidelines](development-guidelines.md)'
js_repo
js_clean_page
mkdir -p jobs
printf '[project]\nname = "jobs"\nversion = "0.1.0"\nrequires-python = ">=3.13"\n\n[dependency-groups]\ndev = ["ruff==0.14.0", "pytest==8.4.0"]\n\n[tool.ruff]\nline-length = 100\n' > jobs/pyproject.toml
echo 'def main() -> int: return 0' > jobs/main.py
