<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.png">
    <img src="assets/logo-light.png" width="420" alt="team">
  </picture>
</p>

<p align="center">Make your AIs work together instead of one at a time.</p>

<p align="center">
  <a href="#install"><img src="https://img.shields.io/badge/Install-plugin-2f6f78?style=for-the-badge&logo=github&logoColor=white" alt="Install team"></a>
  <a href="https://ko-fi.com/ddddaaaattttoooo"><img src="https://img.shields.io/badge/Support-on%20Ko--fi-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white" alt="Support team on Ko-fi"></a>
  <a href="https://discord.gg/gr4uwUyYTG"><img alt="Join the Discord" src="https://img.shields.io/badge/Join-on%20Discord-5865F2?style=for-the-badge&logo=discord&logoColor=white" /></a>
</p>

> **New:** team has a new logo and a simpler page. The plugin works the same as before.

With team, you give one job to the AI you're talking to. It splits it up, hands parts to the others, does its own part and checks everything at the end.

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

In Claude Code:

```
/team:team add dark mode and write tests
```

Everywhere else, just say "use the team skill to add dark mode and write tests".

## Which AIs

It finds these by itself if they're installed and logged in: **Claude Code, Codex, opencode, Gemini CLI, Qwen Code, GitHub Copilot CLI, Aider**.

Using something else? Run `/team:setup` (or say "use the team-setup skill") and it adds it, as long as it works from the command line. Or write the line yourself in `~/.config/team/helpers`:

```
name | ~/.its-folder | command and options
```

I only tested Claude, Codex and opencode with real jobs. The other four should work. If one doesn't, please open an issue.

## Is it safe?

Helpers can only change the project you're in. On Linux, install `bubblewrap` so they can run tests too. Without it most of them can only edit files, and Aider won't run.

They can still read your other files and use the internet, and it's not a VM. Use it in a git repo so you can undo things. Every run also counts toward that AI's limits.

`TEAM_FULL_ACCESS=1` turns the limits off. Only do that in a VM or container.

## License

[MIT](LICENSE) © Dato Datukishvili (ddddaaaattttoooo)
