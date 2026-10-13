#!/usr/bin/env bash
# Set up a thesis project, or upgrade one, from the thesis-agnostic workflow in workflow/
# (ai/, agents, hooks, research method docs, dev environment). The skills themselves stay user-level.
#
# Usage: setup.sh [dest]                                    new project (dest defaults to the current directory)
#        setup.sh --upgrade [--dry-run] [--take FILE]... [dest]
#
# An upgrade is three-way. ai/workflow-manifest.txt records the skill's version of every workflow
# file the project last took. For each file in workflow/:
#   - only the skill changed it      → replaced
#   - only the project changed it    → kept (the project's own edit)
#   - both changed it                → conflict: kept, listed, replaced only when named with --take
#   - the project does not have it   → added
# It never touches the research itself, ai/project.md, or profiles the project added to ai/profiles/.
# A project set up before the manifest existed has no record: every differing file is a conflict.
set -euo pipefail

SRC="$(dirname "$(realpath "$0")")/workflow"
MANIFEST=ai/workflow-manifest.txt
UPGRADE=0 DRY=0 TAKE=()
while [ $# -gt 0 ]; do
  case "$1" in
    --upgrade) UPGRADE=1 ;;
    --dry-run) DRY=1 ;;
    --take) shift; TAKE+=("$1") ;;
    *) break ;;
  esac
  shift
done
DEST="$(realpath "${1:-$PWD}")"

[ -d "$SRC/ai" ] || { echo "No workflow found at $SRC." >&2; exit 1; }

hash() { sha256sum "$1" | cut -d' ' -f1; }
src_files() { (cd "$SRC" && find . -type f -printf '%P\n' | sort); }
write_manifest() {  # the skill's hash of every file, except those passed (unresolved conflicts keep their old entry)
  local skip=" $* " old
  {
    while IFS= read -r rel; do
      if [[ "$skip" == *" $rel "* ]]; then
        old=$(grep -F "  $rel" "$DEST/$MANIFEST.old" 2>/dev/null | head -1 || true)
        [ -n "$old" ] && echo "$old"
      else
        echo "$(hash "$SRC/$rel")  $rel"
      fi
    done < <(src_files)
  } > "$DEST/$MANIFEST"
}

if [ "$UPGRADE" -eq 0 ]; then
  [ ! -e "$DEST/ai" ] || { echo "$DEST already has ai/: already set up, nothing copied. To update its workflow files, use --upgrade." >&2; exit 1; }
  # -n: never overwrite a file the project already has.
  cp -rn "$SRC/." "$DEST/"
  mkdir -p "$DEST/research/0-start" "$DEST/research/ai-log/decisions" "$DEST/research/ai-log/raw" \
           "$DEST/research/sls" "$DEST/research/dsrm"
  write_manifest
  [ -d "$DEST/.git" ] || git -C "$DEST" init -q
  echo "Copied the workflow ($(src_files | wc -l) files) from $SRC to $DEST."
  exit 0
fi

[ -d "$DEST/ai" ] || { echo "$DEST has no ai/: not a thesis project. Run without --upgrade to set it up." >&2; exit 1; }

replace=() keep=() conflict=() add=()
while IFS= read -r rel; do
  dst="$DEST/$rel"
  if [ ! -e "$dst" ]; then add+=("$rel"); continue; fi
  s=$(hash "$SRC/$rel") d=$(hash "$dst")
  [ "$s" = "$d" ] && continue
  base=$(grep -F "  $rel" "$DEST/$MANIFEST" 2>/dev/null | head -1 | cut -d' ' -f1 || true)
  if [ -z "$base" ] && [ -d "$DEST/.git" ]; then  # no manifest yet: the version the file was first committed with
    first=$(git -C "$DEST" log --diff-filter=A --format=%H -- "$rel" 2>/dev/null | tail -1)
    [ -n "$first" ] && base=$(git -C "$DEST" show "$first:$rel" | sha256sum | cut -d' ' -f1)
  fi
  taken=0; for t in "${TAKE[@]}"; do [ "$t" = "$rel" ] && taken=1; done
  if [ "$taken" -eq 1 ] || { [ -n "$base" ] && [ "$d" = "$base" ]; }; then replace+=("$rel")
  elif [ -n "$base" ] && [ "$s" = "$base" ]; then keep+=("$rel")
  else conflict+=("$rel")
  fi
done < <(src_files)

if [ $(( ${#replace[@]} + ${#keep[@]} + ${#conflict[@]} + ${#add[@]} )) -eq 0 ]; then
  echo "Already up to date: every workflow file matches $SRC."
  exit 0
fi
for f in "${replace[@]}"; do echo "  update:   $f"; done
for f in "${add[@]}"; do echo "  new:      $f"; done
for f in "${keep[@]}"; do echo "  keep:     $f (edited in this project, unchanged in the skill)"; done
for f in "${conflict[@]}"; do echo "  conflict: $f (differs in both: kept; replace it with --take $f)"; done
[ "$DRY" -eq 1 ] && { echo "Dry run: nothing copied."; exit 0; }

# Refuse to overwrite uncommitted edits: the last commit must hold them, so the upgrade can be undone.
if [ -d "$DEST/.git" ] && [ ${#replace[@]} -gt 0 ] && [ -n "$(git -C "$DEST" status --porcelain -- "${replace[@]}")" ]; then
  echo "Some files to update have uncommitted changes. Commit them first, so the upgrade can be undone." >&2
  exit 1
fi
for f in "${replace[@]}" "${add[@]}"; do
  mkdir -p "$(dirname "$DEST/$f")"
  cp "$SRC/$f" "$DEST/$f"
done
[ -f "$DEST/$MANIFEST" ] && cp "$DEST/$MANIFEST" "$DEST/$MANIFEST.old"
write_manifest "${conflict[@]}"
rm -f "$DEST/$MANIFEST.old"
echo "Updated ${#replace[@]}, added ${#add[@]}, kept ${#keep[@]}, conflicts ${#conflict[@]}. Review with 'git diff'; undo with 'git checkout -- .'"
