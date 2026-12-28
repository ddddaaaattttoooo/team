<h1 align="center">team</h1>

<p align="center">
One job, three AIs. Claude Code splits the work with Codex and opencode, does its own part,<br>
then checks what came back. Codex or opencode can lead too.
</p>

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

**Codex, opencode and other tools that read `~/.agents/skills`** (Linux, macOS)
```bash
curl -fsSL https://raw.githubusercontent.com/ddddaaaattttoooo/team/main/install.sh | sh
```

Restart the tool. The AI you talk to is the lead, and the others are its helpers, so you need at least one more AI CLI installed and logged in: [Codex](https://github.com/openai/codex), [opencode](https://opencode.ai) or [Claude Code](https://claude.com/claude-code).

## Use

In Claude Code:
```
/team:team add a dark mode, write tests for the parser, and update the docs
```
Anywhere else: `use the team skill to ...`. Codex asks before starting helpers, because they need the network; say yes.

1. The lead splits the job into up to three parts that don't touch the same files, and shows you the split.
2. The helpers work in the background while the lead does its own part.
3. The lead reads their changes, runs the tests, fixes clashes, and tells you how each one did.

Follow along with `tail -f ~/.claude/team-logs/*.log`.

## Add another AI

Any AI CLI that takes its task as the last argument can be a helper. Put one line per helper in `~/.config/team/helpers`:

```
name | folders it keeps its own data in | command
gemini | ~/.gemini | gemini --yolo -p
```

These always run inside [bubblewrap](https://github.com/containers/bubblewrap) (Linux), so they can write only in the project and their own folders. The Gemini line is an example I haven't tested.

## Good to know

- **It uses your own accounts.** Every run counts toward that AI's limits or costs.
- **Helpers are limited by default.** Codex runs in its own sandbox and can write only in the project folder and temp folders. opencode has no sandbox, so on Linux it runs in [bubblewrap](https://github.com/containers/bubblewrap), where it can write only in the project folder (not its `.git`) and its own data, and can't reach system sockets or your SSH and GPG keys. It limits accidents and most tricks, but it is not a VM: it shares your network, so services listening there can be reached. Without bubblewrap (macOS too) opencode can edit files but gets no shell, and the lead runs its tests. Claude Code as a helper can edit files in the project but gets no shell. Helpers can still read your other files, opencode's shell can use the internet, and MCP tools you have set up keep working.
- **They are told not to commit or push,** but that is an instruction, not a lock. Work in a git repo so you can undo.
- **Full access is up to you.** Starting your AI tool with `TEAM_FULL_ACCESS=1` turns off all of these limits. They can then change or delete anything your user can. Use it only in a container or VM.

## License

MIT
