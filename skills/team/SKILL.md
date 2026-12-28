---
name: team
description: Split one job between several AI CLIs (Codex, opencode, Claude Code, or others the user set up) and lead them from this chat. Use when the user types /team or asks to have the AIs work together.
---

# team

You are the lead: split the job, send parts to the helpers, do your own part, then check everything.

RUN = `${CLAUDE_PLUGIN_ROOT}/scripts/run-helper`

## 1. Split
- Helpers: `codex`, `opencode`, `claude`, plus names in `~/.config/tagteam/helpers`. Use the installed ones (`command -v`), never the AI you are yourself. None: say so and stop.
- At most 3 parts, and no two parts touch the same files. If the job can't be split that way, do it alone and say so.
- Show the split in 3 short lines. Ask first if a helper would need more than 2 runs: runs use up the user's limits.

## 2. Send (in the background, in parallel)
TAG is the current time, e.g. `142530`. Write each task to `~/.claude/team-logs/TAG-NAME.task` with your file-writing tool, never a shell command (a task can contain quotes, `$` or backticks). Then for each helper:

```bash
"RUN" NAME '<absolute dir>' TAG ~/.claude/team-logs/TAG-NAME.task
```

If your own sandbox blocks it (it needs the network), ask the user to approve running it outside. Tell the user the log path: `~/.claude/team-logs/TAG-NAME.log`.

Each task says: the exact part, exact file paths, the test command, what not to touch, and only facts you checked.

## 3. Your part
Work on it while they run.

## 4. Check
When a helper finishes, read `TAG-NAME.final` (and the end of the log if it failed), look at the actual changes, and run the tests yourself: a summary is a claim, not proof. `claude`, and `opencode` without bubblewrap, have no shell and can't run tests. Fix clashes, then report one line per AI: done, or failed and why.

## Rules
- No re-runs without telling the user.
- Helpers never commit or push.
- Never set `TAGTEAM_FULL_ACCESS=1` yourself; only the user may choose it.
