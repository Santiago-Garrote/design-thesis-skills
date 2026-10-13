---
name: sls
description: Run the systematic literature study, steps 1 to 5 with the snowballing loop.
disable-model-invocation: true
---
# SLS

Sibling skills are read from this skill's base directory: `../<name>/SKILL.md`.

Runs SLS steps 1–5 (`ai/flow-sls.md`), resuming where the files show the work stopped (`ai/running.md`).

1. **Protocol.** Read and follow `../sls-1-protocol/SKILL.md`.
2. **Search, read and synthesise, until every question has what it needs.** Repeat:
   1. Read and follow `../sls-3-reading/SKILL.md` while papers wait to be read: the papers to read next for open questions, then the audit draws.
   2. Read and follow `../sls-4-synthesis/SKILL.md`: concepts, and each question's coverage and status.
   3. **Stop rule (↺)**, from the accepted coverage files (`ai/flow-sls.md`): every question saturated or complete, or the last round found no new paper → step 3. An open question with papers to read next → 2.1. An open question with none → read and follow `../sls-2-search/SKILL.md` for one round, then 2.1.

   The first pass starts with the start set: if there is no `R0.md` yet, run `../sls-2-search/SKILL.md` first. Before the first coverage files exist, every included paper waits to be read.
3. **Gap.** Read and follow `../sls-5-gap/SKILL.md`.

Done when the gap gate (5c) is done. Next: the `dsrm` skill.
