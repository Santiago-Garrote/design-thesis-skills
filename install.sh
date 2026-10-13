#!/usr/bin/env bash
# Install the thesis skills: link each skill folder of this repository into the Claude Code skills directory,
# so a `git pull` here updates them in place.
#
# Usage: ./install.sh               install (or repair) the links
#        ./install.sh --uninstall   remove the links that point into this repository
#
# The skills directory is ~/.claude/skills, or $CLAUDE_SKILLS_DIR when set. A skill folder already there
# with the same name is moved to a backup next to it, never deleted.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
BACKUP="$(dirname "$DEST")/skills-backup-$(date +%Y%m%d-%H%M%S)"

if [ "${1:-}" = "--uninstall" ]; then
  for skill in "$SRC"/*/; do
    target="$DEST/$(basename "$skill")"
    if [ -L "$target" ] && [ "$(readlink -f "$target")" = "$(readlink -f "$skill")" ]; then
      rm "$target"
      echo "  removed: $(basename "$skill")"
    fi
  done
  exit 0
fi

mkdir -p "$DEST"
for skill in "$SRC"/*/; do
  skill="${skill%/}"
  name="$(basename "$skill")"
  target="$DEST/$name"
  if [ -L "$target" ] && [ "$(readlink -f "$target")" = "$(readlink -f "$skill")" ]; then
    echo "  already linked: $name"
    continue
  fi
  if [ -e "$target" ] || [ -L "$target" ]; then
    mkdir -p "$BACKUP"
    mv "$target" "$BACKUP/"
    echo "  backed up: $name → $BACKUP/$name"
  fi
  ln -s "$skill" "$target"
  echo "  linked: $name"
done
echo "Installed into $DEST. Restart Claude Code to load new or changed skills."
