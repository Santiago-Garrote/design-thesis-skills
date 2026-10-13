---
name: thesis
description: Run the whole thesis workflow from its entry point, through the SLS and DSRM skills. In an empty project, set it up and ask for step 0 first.
disable-model-invocation: true
---
# Thesis

The top facade (`ai/skills.md`). Runs the SLS and the DSRM in the order the entry point needs. It works for any thesis: the skills are user-level, and each thesis project holds its own copy of the workflow rules (`ai/`) and its own research (`research/`).

Sibling skills are read from this skill's base directory: `../<name>/SKILL.md`.

1. **Setup.** If the project has no `ai/` folder, it is a new thesis. Run `bash setup.sh` from this skill's base directory, with the project root as the working directory: it copies `workflow/` (the workflow rules in `ai/`, the agents, the hooks, the `research/` method docs, the dev environment) into the project. Report what it printed. The agents and hooks it copied only load in a new session, so a session that ran setup goes no further than step 4.
2. **Entry point.** Read it from step 0: once `research/0-start/` is frozen, its files fix the entry point (`ai/entry-points.md`, *Step 0*), so an accepted `0-start/observation.md` means problem-centred initiation. Only while step 0 is not frozen, ask me which of the four applies, with the AskUserQuestion tool.
3. **Route.** Problem-centred initiation has its rows defined (`ai/kickstart.md`, `ai/flow-sls.md`, `ai/flow-dsrm.md`): go to step 4. The other three entry points have a route in `ai/entry-points.md` but no rows yet: tell me so and stop.
4. **Step 0.** If `research/0-start/observation.md` does not exist, step 0 is mine to complete before anything else (`ai/kickstart.md`). Ask me for it as a row by me (`ai/running.md`, *Rows by me*):
   - Show me the three templates in `ai/template/0-start/`: `observation.md` is required, `seeds.md` and `notes.md` are optional.
   - Ask whether I answer here or write the files myself. If I write them, wait until I say they are done, then read them and point out any `{placeholder}` left.
   - If I answer here, write each file from its template with my words only, `by: me`, `status: provisional`. Ask for any field my words leave empty; never fill it yourself.

   Step 0 stays `provisional`: its gate runs at the start of SLS 1 (`../sls-1-protocol/SKILL.md`). Stop here if step 0 was just written or setup ran in this session: tell me to run `direnv allow` (the flake gives `python3` and `just`, which the hooks and `just check` need), restart Claude Code in the project, and run `/thesis` again.
5. **SLS.** Read and follow `../sls/SKILL.md`.
6. **DSRM.** Read and follow `../dsrm/SKILL.md`.

Each facade resumes from where the files show the work stopped (`ai/running.md`, *Where to start*), so this skill can be run again at any time.
