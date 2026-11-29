#!/usr/bin/env bash
# The skill runs `setup.sh` from its own folder; the script lives at the repository's root (README.md).
exec bash "$(dirname "$(realpath "$0")")/../../setup.sh" "$@"
