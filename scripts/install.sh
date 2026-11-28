#!/usr/bin/env bash
# Install this skill for Claude Code.
#
#   bash install.sh                    # for you, in every project: ~/.claude/skills/continuity-notes
#   bash install.sh --project <folder> # for one project (and everyone who clones it): <folder>/.claude/skills/continuity-notes
#
# Copies SKILL.md, templates/ and scripts/. Run it again to update.
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dest="$HOME/.claude/skills/continuity-notes"
if [ "${1:-}" = "--project" ]; then
  [ -d "${2:-}" ] || { echo "Usage: bash install.sh --project <folder>" >&2; exit 1; }
  dest="$(cd "$2" && pwd)/.claude/skills/continuity-notes"
elif [ -n "${1:-}" ]; then
  sed -n '2,8p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 1
fi

mkdir -p "$dest"
cp "$src/SKILL.md" "$dest/"
rm -rf "$dest/templates" "$dest/scripts"
cp -r "$src/templates" "$src/scripts" "$dest/"
echo "Installed to $dest"
echo "Start a new Claude Code session; the skill is named continuity-notes."
