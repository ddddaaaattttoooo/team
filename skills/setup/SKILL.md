---
name: setup
description: Set up which AIs the team skill can use, or add a new AI CLI as a helper. Use when the user types /team:setup or asks to add an AI to the team.
---

RUN = `${CLAUDE_PLUGIN_ROOT}/scripts/run-helper`

1. Run `"RUN" --list`, tell the user which AIs already work, and ask which other one to add. None to add: stop.
2. Read that tool's `--help`. Find how it takes one task without a window, how it approves its own actions, and which folder in the home directory holds its data. Don't guess an option that isn't in the help.
3. Add one line to `~/.config/team/helpers` (the task is added as the last argument):
   ```
   name | ~/.its-folder | command and options | command that only edits files, no shell
   ```
   The third field runs inside bubblewrap on Linux. The fourth is for computers without it: leave it out if the tool has no such mode. Show the line and get the user's OK before saving.
4. Offer one small test, since it uses their account: a task file saying "Create hello.txt containing hi", run in a new empty folder. Say whether it worked, and show the end of the log if it didn't.
