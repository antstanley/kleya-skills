#!/usr/bin/env python3
"""Check that the manifests agree, every skill loads in every harness, and every skill has evals."""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFESTS = [
    ".claude-plugin/plugin.json",
    ".codex-plugin/plugin.json",
    "gemini-extension.json",
    "plugin.json",
]
MARKETPLACES = [
    ".claude-plugin/marketplace.json",
    ".agents/plugins/marketplace.json",
]
errors: list[str] = []


def load(path: str) -> dict:
    return json.loads((ROOT / path).read_text(encoding="utf-8"))


def check_manifests() -> None:
    manifests = {path: load(path) for path in MANIFESTS}
    for field in ("name", "version", "description"):
        values = {path: manifest.get(field) for path, manifest in manifests.items()}
        if None in values.values() or len(set(values.values())) != 1:
            errors.append(f"manifests disagree on {field}: {values}")

    # package.json has its own name, so only its version has to match.
    first = manifests[MANIFESTS[0]]
    if load("package.json").get("version") != first.get("version"):
        errors.append(f"package.json: version must be {first.get('version')!r}")

    name = first.get("name")
    marketplaces = {path: load(path) for path in MARKETPLACES}
    if len({m.get("name") for m in marketplaces.values()}) != 1:
        errors.append("marketplaces disagree on name")
    for path, marketplace in marketplaces.items():
        if [plugin.get("name") for plugin in marketplace["plugins"]] != [name]:
            errors.append(f"{path}: must list exactly one plugin, named {name!r}")


def check_skill(path: Path) -> None:
    where = path.relative_to(ROOT)
    # Gemini only looks one directory deep.
    if len(path.relative_to(ROOT / "skills").parts) != 2:
        errors.append(f"{where}: must be at skills/<name>/SKILL.md")
        return

    # Gemini skips a skill unless the frontmatter is the first thing in the file.
    match = re.match(r"---\n(.*?)\n---\n", path.read_text(encoding="utf-8"), re.S)
    if not match:
        errors.append(f"{where}: must start with --- delimited frontmatter")
        return
    fields = dict(re.findall(r"^([\w-]+):[ \t]*(.*?)[ \t]*$", match[1], re.M))

    name = fields.get("name", "").strip("\"'")
    if name != path.parent.name:
        errors.append(f"{where}: name {name!r} must match its directory")
    if not re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", name) or len(name) > 64:
        errors.append(f"{where}: name must be lowercase-hyphenated, 64 characters at most")

    description = fields.get("description", "").strip("\"'")
    if not description or description[0] in "|>":
        errors.append(f"{where}: description must be a non-empty single line")
    elif len(description) > 1024:
        errors.append(f"{where}: description must be 1024 characters at most")


def check_evals(skills: list[str]) -> int:
    seen: dict[str, Path] = {}
    tagged: set[str] = set()
    cases = [f for f in (ROOT / "evals").rglob("case.yaml") if "results" not in f.parts]
    for case in cases:
        where = case.relative_to(ROOT)
        text = case.read_text(encoding="utf-8")
        name = re.search(r"^name: *(\S+)", text, re.M)
        tags = re.search(r"^tags: *\[(.*)\]", text, re.M)
        if not name or not tags:
            errors.append(f"{where}: needs a top-level name and a one-line tags list")
            continue
        if name[1] in seen:
            errors.append(f"{where}: same name as {seen[name[1]]}")
        seen[name[1]] = where
        tagged.update(re.findall(r"[\w-]+", tags[1]))
    for skill in skills:
        if skill not in tagged:
            errors.append(f"skills/{skill}: no eval case is tagged {skill}")
    return len(cases)


check_manifests()
skills = sorted((ROOT / "skills").rglob("SKILL.md"))
for skill in skills:
    check_skill(skill)
for directory in sorted((ROOT / "skills").iterdir()):
    if directory.is_dir() and not (directory / "SKILL.md").is_file():
        errors.append(f"{directory.relative_to(ROOT)}: missing SKILL.md")

evals = check_evals([skill.parent.name for skill in skills])

for error in errors:
    print(f"error: {error}", file=sys.stderr)
if errors:
    sys.exit(1)
print(f"ok: manifests agree, {len(skills)} skill(s) valid, {evals} eval cases")
