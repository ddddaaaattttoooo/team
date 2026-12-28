#!/bin/sh
# Installs team for tools that read ~/.agents/skills, like Codex and opencode (Linux, macOS)
set -eu
U=https://raw.githubusercontent.com/ddddaaaattttoooo/team/main
D=$HOME/.agents/skills
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
for f in scripts/run-helper skills/team/SKILL.md skills/setup/SKILL.md; do curl -fsSL "$U/$f" -o "$T/$(echo "$f" | tr / -)"; done
mkdir -p "$D/team" "$D/team-setup"
cp "$T/scripts-run-helper" "$D/team/run-helper"; chmod +x "$D/team/run-helper"
fix() { sed "s#\${CLAUDE_PLUGIN_ROOT}/scripts/run-helper#$D/team/run-helper#; s#^name: setup#name: team-setup#" "$1"; }
fix "$T/skills-team-SKILL.md" > "$D/team/SKILL.md"
fix "$T/skills-setup-SKILL.md" > "$D/team-setup/SKILL.md"
echo "Installed. AIs found: $("$D/team/run-helper" --list | tr '\n' ' ')"
echo "Restart your AI tool, then say: use the team skill to <your job>"
