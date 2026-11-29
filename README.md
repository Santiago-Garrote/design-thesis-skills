# Thesis skills for Claude Code

Claude Code skills that guide a **design science thesis**: a systematic literature study, then the design, demonstration and evaluation of an artifact, then the writing. The AI does the work (searching, reading, drafting, building, measuring); you make every decision, at checkpoints called *gates*. Every AI action is logged, so the thesis can show exactly how AI was used.

The rules are enforced, not only asked for: a hook checks every action of the AI against the workflow spec, refuses the ones that would break it (a helper accepting its own work, a status set without a recorded decision, an edit to a frozen file), and undoes shell commands that broke one.

Made to be usable without a software background: decisions are asked in plain words, every step explains itself, and `/thesis status` says where you are and what is left.

## What it follows
- **Literature study:** Kitchenham and Charters' systematic review, with Wohlin's snowballing search.
- **Design science:** Peffers et al.'s six activities and four entry points (starting from a problem, an objective, an existing artifact, or a client or a solution seen working).
- **Any field:** what changes between fields (where papers are found, what gets built, what counts as evidence) lives in *profiles*. `computing` and `general` are included; `/thesis profile` builds new ones.

## Requirements
- [Claude Code](https://claude.com/claude-code)
- [Nix](https://nixos.org/download) and [direnv](https://direnv.net): each thesis gets its own environment (Python, git, pandoc…) with no manual installs. On Windows, inside WSL.
- Optional: the [GitHub CLI](https://cli.github.com) (`gh`), to share paper PDFs between computers.

## Install
```bash
git clone https://github.com/Santiago-Garrote/design-thesis-skills.git
cd design-thesis-skills
./install.sh
```
`install.sh` links each skill into `~/.claude/skills/` (any folder already there with the same name is backed up first). Restart Claude Code afterwards.

## Use
In an empty folder for your thesis, start Claude Code and type `/thesis`. It sets the project up, asks you to restart once, and then guides you step by step.

| Command | What it does |
|---|---|
| `/thesis` | Continues the thesis from where the files show it stopped |
| `/thesis status` | Where the thesis stands: last saved work, work in progress, what is left |
| `/thesis review` | The complete review of the thesis: what was done and decided, what is in progress, what is missing |
| `/thesis profile` | Builds or changes the profile for your field |
| `/thesis export` | Builds the thesis as `.docx` and `.pdf` from the accepted sections |
| `/thesis upgrade [path]` | Brings a thesis project up to the installed version of the skill, from anywhere |
| `/sls`, `/dsrm`, `/sls-3-reading P12`, … | Run one part, or one step, directly |

## Update
```bash
git pull
```
The skills update in place. Each thesis project keeps its own copy of the workflow rules: run `/thesis upgrade` in it to bring them up to date. Your own edits are kept, and files changed on both sides are asked about.

## How it is organised
- `workflow/`: the method, as data: the rules (`ai/`, with the flow and its spec in `ai/spec/`), the agents' instructions (`.claude/agents/`), the method docs (`research/`). It is what makes a thesis follow this method, whatever runs it.
- `runtime/`: what runs the method today: the checks, the guard, the AI log hooks and the decision form (`ai/tools/`), the hooks' wiring (`.claude/settings.json`), the MCP servers (`.mcp.json`), the environment (`flake.nix`, `.envrc`) and the `justfile`.
- `setup.sh`: sets up or upgrades a thesis project. It lays `workflow/` and `runtime/` over the project with the paths they have here, so a project holds one tree, and records the method's version (`VERSION`) in `ai/workflow-version`.
- `skills/thesis/`: the entry skill; `skills/sls*/`, `skills/dsrm*/`: one skill per part and per step. They run the method in Claude Code.
- `VERSION`, `CHANGELOG.md`: the method's version, and what each version changed.
- `justfile`, `just/`, `flake.nix`: the checks of this repository, which CI runs (`nix develop --command just ci`): shellcheck, ruff, a project set up with `setup.sh` running its own tests and checks, and the thesis environment evaluating.
  The pre-commit hook (`.githooks/`, wired in when the shell loads) runs them all but the environment one: `just pre-commit`.

Uninstall with `./install.sh --uninstall`.

## License
MIT (`LICENSE`).
