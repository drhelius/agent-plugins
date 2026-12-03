# Agent Plugins

Plugins for AI agents that work with the Gear emulators. Each plugin adds the emulator's MCP server, so the agent can
run, debug and inspect games, and the emulator's agent skills, which teach the agent how to use it.

| Plugin | Emulator |
|---|---|
| `gearboy` | [Gearboy](https://github.com/drhelius/Gearboy), Game Boy / Game Boy Color |
| `gearsystem` | [Gearsystem](https://github.com/drhelius/Gearsystem), Sega Master System / Game Gear / SG-1000 |
| `gearcoleco` | [Gearcoleco](https://github.com/drhelius/Gearcoleco), ColecoVision |
| `geargrafx` | [Geargrafx](https://github.com/drhelius/Geargrafx), TurboGrafx-16 / PC Engine / SuperGrafx / PCE CD-ROM² |
| `gearlynx` | [Gearlynx](https://github.com/drhelius/Gearlynx), Atari Lynx |
| `geartowns` | [Geartowns](https://github.com/drhelius/Geartowns), FM Towns |
| `geardox` | [Geardox](https://github.com/drhelius/Geardox), MS-DOS PC/AT |

The plugins follow the [Agent Plugins](https://agent-plugins.org) format and also carry a Claude Code manifest.

## Requirements

Install the emulator first, from its downloads or with Homebrew (`brew install --cask drhelius/geardome/gearboy`).
The plugin looks for the executable in this order:

1. The `<NAME>_BIN` environment variable, for example `GEARBOY_BIN`
2. `PATH`
3. `/Applications/<Name>.app` and `~/Applications/<Name>.app` on macOS
4. `~/.local/bin`

On Windows the plugin needs `sh`, which comes with Git for Windows, and the emulator on `PATH` or in `<NAME>_BIN`.

If you already added the emulator's MCP server by hand, remove it, or the agent will start two emulators.

## Install

Replace `gearboy` with any plugin from the table.

### Claude Code

```
/plugin marketplace add drhelius/agent-plugins
/plugin install gearboy@drhelius
```

### Codex

```
codex plugin marketplace add drhelius/agent-plugins
codex plugin add gearboy@drhelius
```

### GitHub Copilot CLI

```
copilot plugin marketplace add drhelius/agent-plugins
copilot plugin install gearboy@drhelius
```

## Updates

Each plugin carries the skills of the emulator's latest release, and its version is that release. A weekly workflow
picks up new releases. To sync by hand, run `scripts/sync.sh`, optionally followed by plugin names. It needs `git`,
`jq` and an authenticated `gh`.

Each emulator's `MCP_README.md` describes its MCP tools and options.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
