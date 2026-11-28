#!/usr/bin/env bash
# Create the continuity notes in a project. Never overwrites a file that exists.
#
#   bash scaffold.sh <project-folder> [--part <name>]... [--server] [--branch <name>] [--name <project name>]
#
#   --part <name>   also create <name>/AGENTS.md (repeat for each part)
#   --server        also create SERVER-CHANGES.md (for projects with a live system)
#   --branch        the main branch named in the notes (default: the repo's current branch, else main)
#   --name          the project name in START-HERE.md (default: the folder's name)
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
templates="$here/../templates"

usage() { sed -n '2,10p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }

project=""; parts=(); server=0; branch=""; name=""
while [ $# -gt 0 ]; do
  case "$1" in
    --part)   parts+=("${2:?--part needs a name}"); shift 2 ;;
    --server) server=1; shift ;;
    --branch) branch="${2:?--branch needs a name}"; shift 2 ;;
    --name)   name="${2:?--name needs a value}"; shift 2 ;;
    -h|--help) usage 0 ;;
    -*) echo "Unknown option: $1" >&2; usage 1 ;;
    *)  [ -z "$project" ] || { echo "Only one project folder, please." >&2; exit 1; }
        project="$1"; shift ;;
  esac
done
[ -n "$project" ] || usage 1
[ -d "$project" ] || { echo "Not a folder: $project" >&2; exit 1; }
project="$(cd "$project" && pwd)"

[ -n "$name" ] || name="$(basename "$project")"
if [ -z "$branch" ]; then
  branch="$(git -C "$project" symbolic-ref --short HEAD 2>/dev/null || true)"
  [ -n "$branch" ] || branch="main"
fi
today="$(date +%Y-%m-%d)"

# Escape a value for the right side of a sed s|||.
esc() { printf '%s' "$1" | sed -e 's/[\\|&]/\\&/g'; }

# render <template> <part name>  -> stdout
render() {
  sed -e "s|{{PROJECT}}|$(esc "$name")|g" \
      -e "s|{{BRANCH}}|$(esc "$branch")|g" \
      -e "s|{{DATE}}|$today|g" \
      -e "s|{{PART}}|$(esc "${2:-}")|g" "$templates/$1"
}

made=(); kept=()
# place <template> <destination relative to project> [part]
place() {
  local dest="$project/$2"
  if [ -e "$dest" ]; then kept+=("$2"); return; fi
  mkdir -p "$(dirname "$dest")"
  render "$1" "${3:-}" > "$dest"
  made+=("$2")
}

# CLAUDE.md: create it, or append the rules block if it has none yet.
if [ ! -e "$project/CLAUDE.md" ]; then
  render CLAUDE.md > "$project/CLAUDE.md"; made+=("CLAUDE.md")
elif grep -q 'continuity-notes: start' "$project/CLAUDE.md"; then
  kept+=("CLAUDE.md")
else
  { printf '\n'; render CLAUDE.md; } >> "$project/CLAUDE.md"
  made+=("CLAUDE.md (rules block appended)")
fi

place START-HERE.md START-HERE.md
place DECISIONS.md  DECISIONS.md
place RUN-LOG.md    RUN-LOG.md
[ "$server" = 1 ] && place SERVER-CHANGES.md SERVER-CHANGES.md
for p in "${parts[@]+"${parts[@]}"}"; do
  place AGENTS.md "$p/AGENTS.md" "$p"
done

echo "Project: $project (branch $branch)"
for f in "${made[@]+"${made[@]}"}"; do echo "  made: $f"; done
for f in "${kept[@]+"${kept[@]}"}"; do echo "  kept (already there): $f"; done
echo "Next: fill the TODO lines in START-HERE.md and each AGENTS.md, then commit \"Add continuity notes\"."
