. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
printf '[project]\nname = "tinyparse"\nversion = "0.1.0"\n' > pyproject.toml
printf 'def parse(text):\n    """Split comma-separated text into fields."""\n    return text.split(",")\n' > tinyparse.py
