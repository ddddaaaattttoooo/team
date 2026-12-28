#!/bin/sh
# Installs the team skill for Codex, opencode and other tools that read ~/.agents/skills (Linux, macOS)
set -eu
U=https://raw.githubusercontent.com/ddddaaaattttoooo/tagteam/main
D=$HOME/.agents/skills/team
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$U/skills/team/SKILL.md" -o "$T/SKILL.md"
curl -fsSL "$U/scripts/run-helper" -o "$T/run-helper"
mkdir -p "$D"
sed "s#\${CLAUDE_PLUGIN_ROOT}/scripts/run-helper#$D/run-helper#" "$T/SKILL.md" > "$D/SKILL.md"
cp "$T/run-helper" "$D/run-helper"; chmod +x "$D/run-helper"
echo "installed in $D"
for c in codex opencode claude; do command -v "$c" >/dev/null && echo "found $c" || echo "no $c (fine, it is just not used)"; done
command -v bwrap >/dev/null || echo "tip: install bubblewrap (Linux) so opencode can run tests safely"
echo "Restart your AI tool, then ask: use the team skill to <your job>"
