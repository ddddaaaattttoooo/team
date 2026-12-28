<h1 align="center">team</h1>

<p align="center">Give one job to several AIs. The one you talk to splits it, the others help, and it checks the result.</p>

<p align="center">
  <a href="#install"><img src="https://img.shields.io/badge/Install-plugin-2f6f78?style=for-the-badge&logo=github&logoColor=white" alt="Install team"></a>
  <a href="https://ko-fi.com/ddddaaaattttoooo"><img src="https://img.shields.io/badge/Support-on%20Ko--fi-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white" alt="Support team on Ko-fi"></a>
  <a href="https://discord.gg/gr4uwUyYTG"><img alt="Join the Discord" src="https://img.shields.io/badge/Join-on%20Discord-5865F2?style=for-the-badge&logo=discord&logoColor=white" /></a>
</p>

## Install

**Claude Code**
```
/plugin marketplace add ddddaaaattttoooo/team
/plugin install team@team
```

**Codex, opencode and others** (Linux, macOS)
```bash
curl -fsSL https://raw.githubusercontent.com/ddddaaaattttoooo/team/main/install.sh | sh
```

Then restart the tool.

## Use

| | Claude Code | Others |
|---|---|---|
| Start a job | `/team:team add dark mode and write tests` | `use the team skill to ...` |
| Add an AI | `/team:setup` | `use the team-setup skill` |

## Which AIs

It finds these by itself if they're installed and logged in: **Claude Code, Codex, opencode, Gemini CLI, Qwen Code, GitHub Copilot CLI, Aider**.

Using something else? Run setup, and it adds any AI that works from the command line. Or write the line yourself in `~/.config/team/helpers`:

```
name | ~/.its-folder | command and options
```

Claude, Codex and opencode are tested with real jobs. The other four use the options from their own help or docs, so tell me if one breaks.

## Is it safe?

- Helpers can change only your project. On Linux, install `bubblewrap` so they can also run tests; without it, most of them can only edit files, and Aider won't run.
- They can still read your other files and use the internet, and it isn't a VM. Use it in a git repo, so you can undo.
- Every run counts toward that AI's limits or costs.
- `TEAM_FULL_ACCESS=1` turns the limits off. Only use it in a VM or container.

MIT license
