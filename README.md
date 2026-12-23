# kleya-skills

Agent skills for Kleya, packaged as one plugin. Every install route uses the same [`skills/`](skills/) directory.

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
