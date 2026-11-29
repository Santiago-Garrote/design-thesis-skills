---
name: thesis
description: Run a design science thesis (a literature study, then design, demonstration and evaluation of an artifact) from its entry point, through the SLS and DSRM skills; or, with an argument, report where the thesis stands, write a complete review of it, build a field profile, upgrade the project's workflow files, or export the thesis document. In an empty project, set it up first.
disable-model-invocation: true
argument-hint: "[status | review | profile | upgrade [path] | export]"
---
# Thesis

The top facade (`ai/skills.md`). It is for design science theses: the thesis designs an artifact and evaluates it, after a systematic literature study. It works for any such thesis, in any field (`ai/profiles/`): the skills are user-level, and each thesis project holds its own copy of the workflow rules (`ai/`) and its own research (`research/`). Everything it says to me follows *Talking to me* in `ai/gate.md`: plain words, no bare IDs or codes, method terms explained the first time.

Sibling skills are read from this skill's base directory: `../<name>/SKILL.md`.

## With `status`
Follow `ai/status.md`. Change nothing.

## With `review`
Follow `ai/review.md`: run `just review-facts`, read what it points to, and write the complete review to `research/review/{today}.md`. Change no other file. Commit it (`review the thesis`), then tell me in a few lines what it found that I should act on, and where the file is.

## With `profile`
Build or change the project's profile, following `ai/profiles/README.md`, *Building one*.

## With `export`
Follow `ai/export.md`: run `just export`, then tell me in plain words what was exported, which references to check, and where the files are. Remind me that the exported files are a copy: edits to the text go through the final section files.

## With `upgrade`
Bring the project's workflow files up to this skill's version, then finish what the new version needs, so that only the restart is left to me.

**Which project:** the path given after `upgrade` (`/thesis upgrade ~/theses/mine`), else the current folder. It must have an `ai/` folder; if not, say it is not a thesis project and stop. Below, *the project* is that folder: run every command there (`git -C <project>`, `cd <project> && …`), and every command that needs its tools inside its environment: `nix develop <project> -c bash -c 'cd <project> && <command>'`. Run from outside the project, this session is not in its AI log: say so once; the commits are the record of what the upgrade did.

0. **Save what is not saved.** If `git -C <project> status --porcelain --untracked-files=all` lists research or artifact files, show me what they are, in plain words and counted by kind ("53 concepts and 19 coverage files drafted on 16 October, waiting for the concepts gate"), and ask with a decision card whether to commit them as they are before upgrading (recommended: the upgrade's undo is the last commit), and with what message. Leave their status as it is: committing saves them, it decides nothing.
1. Run `bash setup.sh --upgrade --dry-run <project>` from this skill's base directory. Tell me, in plain words, what would be updated, added, kept and in conflict.
2. For each conflict (a file changed both in the project and in the skill), show me what each side changed (`git diff --no-index <project file> <skill file>`, summarised in plain words; the skill's version of a file is in the repository this skill is linked from, `$(realpath <this skill's base directory>)/../..`, under `workflow/` or `runtime/`) and ask, with a decision card:
   - **Move mine to this thesis's files, take the skill's** (recommend it when my changes are specific to this thesis): rules that change how a step runs go to *Rules for this thesis* in `ai/project.md`, with their source; knowledge about the topic goes to *Notes for this thesis*; my own tools go to `project-tools.nix`, my own `just` recipes to `project.just`. Show me what moves where before saving.
   - **Take the skill's**: my changes are dropped (git history keeps them). Say what I would lose, in plain words.
   - **Keep mine**: the skill's improvements to this file are not applied.
   - **Merge**: you write a version with both changes and show it to me before saving.
3. **What earlier upgrades dropped.** For each earlier commit named `upgrade the workflow files` (`git log --grep`), look at what it removed from workflow files (`git diff <commit>^ <commit>`) that the skill's current version does not contain: my own tools in `flake.nix`, recipes in `justfile`, rules or notes about this thesis in the method docs. Summarise each in plain words and ask, with a decision card, whether to move it to this thesis's files (as in step 2) or let it go.
4. **Old copies of the skills.** If the project has its own copies of this skill's siblings in `.claude/skills/` (from before the skills were installed per user), they may be run instead of the installed ones. Show how each differs from the installed version, in plain words; anything specific to this thesis goes to *Rules for this thesis*; then ask to remove the copies (`git rm -r`).
5. **Rules the skill now covers.** For each rule in *Rules for this thesis*, check whether the skill's new version does the same by default. If it does, say so and ask whether to remove it from the project's rules.
6. Write what moves to this thesis's files, run `bash setup.sh --upgrade --take <file> … <project>` with the files to take, then write the merged files. `git add` every new workflow file (`project-tools.nix`, `project.just`, `.mcp.json`…): the environment only sees files git tracks. Run `just check`, then commit: `upgrade the workflow files`.
7. **Finish what the new version needs**, in the project's environment (the first time, Nix builds the new tools: say it can take a few minutes):
   - **The paper library** (`ai/papers.md`), when `research/papers.nix` does not exist: with no round file, `just library-init`. With round files, it is a review under way: tell me how many decided rows they hold and that `just library-import` records them (about half a second each, and five for a paper it has to look up), then run it. Report what it recorded and, in plain words, each row it could not, with how to add it by hand.
   - Then run `just check`. Fix with me what the new checks find that the upgrade itself caused; list, in plain words, what they find that was already there (an older file's leftover placeholder), and ask whether to fix it now.
   - Commit: `set up the paper library` (or `import the review into the paper library`).
8. **What is left to me.** If agents (`.claude/agents/`), hooks (`.claude/settings.json`), the MCP servers (`.mcp.json`), skills or the environment changed, they load only in a new session: tell me, step by step, to close Claude Code, open a terminal in the thesis folder, run `direnv allow`, and start Claude Code there. Name what the new version adds that I may want to set up then (a Semantic Scholar key in `.env`; `just embeddings` for the embedding index), and that `/thesis review` is the first thing to run after it.

## No argument: run the thesis
1. **Setup.** If the project has no `ai/` folder, it is a new thesis:
   1. Run `bash setup.sh <project root>` from this skill's base directory: it copies the workflow (rules, agents, hooks, method docs, environment) into the project and starts its git history.
   2. **Profile.** Show me the profiles in `ai/profiles/`, each with its *For* line, and ask which fits my field, with a decision card; or offer to build one (`ai/profiles/README.md`). Write `ai/project.md` from `ai/template/project.md`, asking me for the title ("untitled" is fine for now) and my name; the citation style and university template can stay at their defaults until export.
   3. **AI policy.** Ask whether I have checked what my university or programme allows when using AI for a thesis. Record my answer in `ai/project.md`. If I have not checked, say it is worth doing before writing chapters, and go on.
   4. **Git identity.** If `git config user.name` is empty in the project, ask for the name and email to sign this thesis's history with, and set them with `git config` (in the project only). Every gate saves a commit, so the history is my undo and my record.
   5. Commit: `set up the thesis workflow`.
   6. **Restart, once.** The AI log hooks and the agents only load when Claude Code starts. Tell me, step by step: close Claude Code; open a terminal in the thesis folder; run `direnv allow` (it loads the thesis environment: Python, git and the other tools the workflow needs, through Nix); then start Claude Code from that same terminal and run `/thesis` again. If `nix` or `direnv` is not installed, explain how to install them for my operating system (on Windows, inside WSL). Stop here.
2. **AI log.** Check it is running (`ai/running.md`, *Before anything: the AI log*).
3. **Paper library** (`ai/papers.md`). If `pax` is not on PATH, say the library is not available here (*Without pax*) and go on. Otherwise:
   - If `research/papers.nix` does not exist: with no round file yet, run `just library-init` and commit (`set up the paper library`). With round files, it is a review under way: tell me how many decided rows they hold and that `just library-import` records them, about five seconds each, then ask with a decision card whether to run it now (in the background) or later. After it, run `just check` and commit (`import the review into the paper library`), naming any row it could not record.
   - If the `pax` MCP tools are missing from this session, the server did not start: tell me to restart from the thesis environment.
   - If `.env` has no `SEMANTIC_SCHOLAR_API_KEY`, say once that a free key makes every round faster and where it goes.
   - **Embeddings:** if `curl -sf localhost:11434/api/tags` fails, say the embedding index needs Ollama, and offer `just embeddings`. It is optional: everything else works without it.
4. **Project settings.** If `ai/project.md` is missing (a project set up before profiles existed), ask for the profile and the AI policy as in 1.2–1.3, write it, and commit.
5. **Entry point.** If one of the required step 0 files exists (`ai/kickstart.md`), it fixes the entry point. Otherwise, choose it with me, following `ai/entry-points.md`, *Choosing one*.
6. **Step 0.** If the entry point's required file does not exist, step 0 is mine to complete before anything else, as a row by me (`ai/running.md`, *Rows by me*):
   - Introduce it from `ai/kickstart.md`, *In plain words*.
   - Show me the templates in `ai/template/0-start/` for my entry point: its required file, and `seeds.md` and `notes.md`, which are optional.
   - Problem-centred: show me the shapes an observation can take (`ai/kickstart.md`, *Shapes of an observation*), each with its sentence and source, and ask which fits mine, with a decision card.
   - Ask whether I answer here or write the files myself. If I write them, wait until I say they are done, then read them and point out any `{placeholder}` left.
   - If I answer here, write each file from its template with my words only, `by: me`, `status: provisional`. Ask for any field my words leave empty; never fill it yourself.
   - Commit: `step 0: {entry point}`.

   Step 0 stays `provisional`: its gate runs at the start of SLS 1 (`../sls-1-protocol/SKILL.md`).
7. **SLS.** Read and follow `../sls/SKILL.md`.
8. **DSRM.** Read and follow `../dsrm/SKILL.md`. The entry activity starts from step 0 (`ai/entry-points.md`, *What changes in each activity*).

Each facade resumes from where the files show the work stopped (`ai/running.md`, *Where to start*), so this skill can be run again at any time.
