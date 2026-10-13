---
name: dsrm
description: Run design science activities 1 to 6, with the design–demonstration–evaluation loop, starting the entry activity from step 0.
disable-model-invocation: true
---
# DSRM

Sibling skills are read from this skill's base directory: `../<name>/SKILL.md`.

Runs DSRM activities 1–6 (`ai/flow-dsrm.md`), resuming where the files show the work stopped (`ai/running.md`). Requires the SLS gap gate (5c) done. Every entry point runs the activities in this order; the entry point, fixed by step 0 (`ai/kickstart.md`), decides which activity starts from step 0 instead of from blank (`ai/entry-points.md`, *What changes in each activity*). Tell each step skill the entry point when you call it.

1. **Problem.** Read and follow `../dsrm-1-problem/SKILL.md`.
2. **Objectives.** Read and follow `../dsrm-2-objectives/SKILL.md`.
3. **First pass of design, by entry point:**
   - Design-centred: read and follow `../dsrm-3-design/SKILL.md` with `describe`: the existing artifact becomes layer 0, the foundation. Then the design loop builds on it.
   - Context-initiated, retroactive: read and follow `../dsrm-3-design/SKILL.md` with `describe` (the solution becomes layer 1, its decisions reconstructed), then `../dsrm-4-demonstration/SKILL.md` with `record` (its observed uses become the demonstrations), then `../dsrm-5-evaluation/SKILL.md`. Its iteration gate decides whether the design loop runs at all.
   - Otherwise: straight to the design loop.
4. **Design loop.** Repeat until the iteration gate sends us to Communicate:
   1. Read and follow `../dsrm-3-design/SKILL.md`.
   2. Read and follow `../dsrm-4-demonstration/SKILL.md`. Context-initiated, client engagement: the demonstrations are planned and run in the client's setting.
   3. Read and follow `../dsrm-5-evaluation/SKILL.md`. Its iteration gate decides: next layer or fix → 4.1; objective wrong → step 2, then back to 4.1; all met → step 5.
5. **Communicate.** Read and follow `../dsrm-6-communicate/SKILL.md`, section by section. If writing exposes a hole, its gate sends us to step 2 or 4.

Done when every chapter section is final and `contribution.md` is decided.
