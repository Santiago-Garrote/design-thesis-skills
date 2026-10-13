#!/usr/bin/env bash
# Set up a new thesis project: copy the thesis-agnostic workflow in workflow/ (ai/, agents, hooks,
# research method docs, dev environment) into it. The skills themselves stay user-level.
# Usage: setup.sh [dest]   (dest defaults to the current directory)
set -euo pipefail

SRC="$(dirname "$(realpath "$0")")/workflow"
DEST="$(realpath "${1:-$PWD}")"

[ -d "$SRC/ai" ] || { echo "No workflow found at $SRC." >&2; exit 1; }
[ ! -e "$DEST/ai" ] || { echo "$DEST already has ai/: already set up, nothing copied." >&2; exit 1; }

# -n: never overwrite a file the project already has.
cp -rn "$SRC/." "$DEST/"

mkdir -p "$DEST/research/0-start" "$DEST/research/ai-log/decisions" "$DEST/research/ai-log/raw" \
         "$DEST/research/sls" "$DEST/research/dsrm"
[ -d "$DEST/.git" ] || git -C "$DEST" init -q

echo "Copied the workflow ($(find "$SRC" -type f | wc -l) files) from $SRC to $DEST."
echo "Step 0 (research/0-start/) is empty. Next: direnv allow, then restart Claude Code in $DEST."
