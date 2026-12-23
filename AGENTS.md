# AGENTS.md

This repo ships one set of skills to several harnesses. `skills/` is the only copy; the manifests just point at it.

| Path | Used by |
| --- | --- |
| `skills/<name>/SKILL.md` | Everything |
| `.claude-plugin/` | Claude Code plugin and marketplace |
| `.codex-plugin/plugin.json`, `.agents/plugins/marketplace.json` | Codex plugin and marketplace |
| `gemini-extension.json` | Gemini CLI extension |
| `install.sh` | Generic `.agents/skills` directories |

`npx skills` finds `skills/` without a manifest.

## Adding a skill

Create `skills/<name>/SKILL.md`, starting with this frontmatter:

```markdown
---
name: <name>
description: What the skill does and when to use it, on one line.
---
```

- Don't nest skills in category folders. Gemini CLI only looks one level deep.
- Don't link to files outside `skills/`. `npx skills` and `install.sh` only copy skill folders. Links to another skill (`../<other-skill>/...`) work when both are installed, so list skills that depend on each other in the README.
- Refer to bundled files by path relative to the skill folder.
- Write for any agent. Don't rely on one harness's tool names or variables, such as `${CLAUDE_PLUGIN_ROOT}`.

## Checks

```sh
python3 scripts/check.py
claude plugin validate .
```

## Releasing

Set the same new `version` in `.claude-plugin/plugin.json`, `.codex-plugin/plugin.json`, and `gemini-extension.json`. Claude Code users don't get changes until the version changes.

## Version control

Use `jj`, not `git`.
