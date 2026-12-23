# kleya-skills

Agent skills for Kleya, packaged as one plugin. Every install route uses the same [`skills/`](skills/) directory.

## Skills

| Skill | What it does |
| --- | --- |
| `spec-creator` | Writes and updates design specs, including change specs |
| `spec-reviewer` | Checks specs against each other and against the code |
| `development-guidelines` | Adds a coding, testing and tooling guidelines page to a spec |
| `design-guidelines` | Adds a visual and interaction design guidelines page to a spec |
| `mobile-design-guidelines` | Adds a mobile web design guidelines page to a spec |
| `reasoning-semiformally` | Checks patches and traces bugs using structured reasoning templates |

The first five link to each other, so install them together.

## Install

### Claude Code

```text
/plugin marketplace add antstanley/kleya-skills
/plugin install kleya@kleya-skills
```

### Codex

```sh
codex plugin marketplace add antstanley/kleya-skills
codex plugin add kleya@kleya-skills
```

### Gemini CLI

```sh
gemini extensions install https://github.com/antstanley/kleya-skills
```

### Kiro

In the Powers panel, choose **Add Custom Power**, then **Import power from a repository URL**, and enter:

```text
https://github.com/antstanley/kleya-skills
```

### OpenCode

```sh
opencode plugin -g kleya-skills@git+https://github.com/antstanley/kleya-skills.git
```

Leave out `-g` to install it for the current project only.

### `npx skills`

```sh
npx skills add antstanley/kleya-skills
```

### `.agents/skills`

For any other harness that reads the generic skills directory, run this from a clone:

```sh
./install.sh                  # ~/.agents/skills
./install.sh --project DIR    # DIR/.agents/skills
```

Re-running it updates the skills it installed. It won't replace a skill of the same name from elsewhere unless you pass `--force`.

Use one route per agent, or the same skill may be loaded twice.

## Contributing

See [AGENTS.md](AGENTS.md).

## Licence

[MIT](LICENSE)
