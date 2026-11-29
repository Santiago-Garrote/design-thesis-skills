# A thesis project as setup.sh lays it out: set one up in a scratch folder and run what it ships inside it. The
# tools read the spec and the research from the project, so they are only checked assembled.

[no-cd]
check:
    #!/usr/bin/env bash
    set -euo pipefail
    project="$(mktemp -d)"
    trap 'rm -rf "$project"' EXIT
    bash setup.sh "$project"
    cd "$project"
    just guard-test
    just ask-test
    just check
    just views
    just status
    # An upgrade straight after setup must find nothing to do.
    upgrade="$(bash "{{ justfile_directory() }}/setup.sh" --upgrade --dry-run "$project")"
    echo "$upgrade"
    grep -q '^Already up to date' <<<"$upgrade"
