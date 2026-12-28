---
name: team
description: Split one job between the AI CLIs on this computer (Codex, opencode, Claude, Gemini, Qwen, Copilot, Aider or any other) and lead them from this chat. Use when the user types /team or asks to have the AIs work together.
---

You lead: split the job, send parts to helpers, do your own part, check everything.

RUN = `${CLAUDE_PLUGIN_ROOT}/scripts/run-helper`

1. **Pick.** `"RUN" --list` shows the usable AIs. Use the ones the user names, or else up to two. Never yourself. None: offer the team setup skill and stop.
2. **Split** into at most 3 parts that share no files, and show it in 3 short lines. Can't be split: do it alone and say so. Ask first if a helper needs more than 2 runs; runs use up the user's limits.
3. **Send.** TAG is the time, e.g. `142530`. Write each task to `~/.claude/team-logs/TAG-NAME.task` with your file tool, never the shell. Say the exact part and files, the test command, what not to touch, and only facts you checked. Then, in the background and in parallel:
   ```bash
   "RUN" NAME '<absolute dir>' TAG ~/.claude/team-logs/TAG-NAME.task
   ```
   If your own sandbox blocks it, ask the user to approve running it outside.
4. **Do your own part** while they run.
5. **Check.** Read `TAG-NAME.final` (and `.log` if it failed), look at the real changes, and run the tests yourself: a summary is not proof, and some helpers have no shell. Fix clashes. Report one line per AI: done, or failed and why.

Helpers never commit or push. No re-runs without telling the user. Never set `TEAM_FULL_ACCESS=1` yourself.
