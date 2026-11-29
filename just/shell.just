# The shell scripts: shellcheck over the ones that set up and install the skills, and the git hooks.

[no-cd]
check:
    shellcheck setup.sh install.sh skills/thesis/setup.sh .githooks/pre-commit
