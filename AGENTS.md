# AGENTS.md

This repo ships one set of skills to several harnesses. `skills/` is the only copy; the manifests just point at it.

| Path | Used by |
| --- | --- |
| `skills/<name>/SKILL.md` | Everything |
| `.claude-plugin/` | Claude Code plugin and marketplace |
| `.codex-plugin/plugin.json`, `.agents/plugins/marketplace.json` | Codex plugin and marketplace |
| `gemini-extension.json` | Gemini CLI extension |
| `plugin.json` | Kiro power, in the [Agent Plugins](https://agent-plugins.org) format. Codex can read it too |
| `package.json`, `opencode.js` | OpenCode plugin |
| `install.sh` | Generic `.agents/skills` directories |
| `evals/` | Tests for the skills. Not installed by `npx skills` or `install.sh` |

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
- Keep page rules shared by the spec skills in `skills/spec-creator/references/conventions.md`. The other skills link there, not to `spec-creator/SKILL.md`.
- Refer to bundled files by path relative to the skill folder.
- Write for any agent. Don't rely on one harness's tool names or variables, such as `${CLAUDE_PLUGIN_ROOT}`.

## Checks

```sh
python3 scripts/check.py
claude plugin validate .
scripts/evals.py              # quick evals: skill selection and a few core cases
scripts/evals.py <skill>      # every case for one skill
scripts/evals.py all          # everything
```

## Evals

The evals run with [`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals), so they use your Claude account and its limits. `scripts/evals.py --help` lists the options. Run the quick set after any change to a description, and a skill's own cases after changing that skill.

- `evals/triggers/` checks which skill loads for a request, including requests that should load none.
- `evals/<skill>/` checks what a skill does. Each case is a `case.yaml`, plus a `fixture.sh` that builds its sample project.
- Add a case for each new rule or mode. Check that it fails without the rule. If it passes anyway, say in its `description` that it only guards against harm.
- Prefer regex and file checks. Use an `llm` grader only for meaning, with one question and concrete PASS and FAIL conditions.
- When a case fails, read the output first, then decide whether the skill or the grader is wrong. The runner prints where it saved the traces of failed runs.

## Releasing

Set the same new `version` in `.claude-plugin/plugin.json`, `.codex-plugin/plugin.json`, `gemini-extension.json`, `plugin.json`, and `package.json`. `scripts/check.py` fails if they differ. Claude Code users don't get changes until the version changes.

## Version control

Use `jj`, not `git`.
