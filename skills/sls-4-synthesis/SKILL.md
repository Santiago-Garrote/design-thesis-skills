---
name: sls-4-synthesis
description: SLS step 4. Update the concepts from the accepted paper records and accept them.
disable-model-invocation: true
---
# SLS 4 — Synthesis

Runs rows 4a–4b of `ai/flow-sls.md`, following `ai/running.md`.

## Rows
1. **4a** — dispatch `synthesizer`. Inputs: every accepted `sls/3-reading/P*.md`, the existing `sls/4-synthesis/C*.md` and `SQ*.coverage.md`, the SQ files, the round files. Outputs: new `C{n}.md` files, and existing ones it updates; `SQ{n}.coverage.md` for every SQ, new or updated.
2. **4b** — gate, one decision per new or updated concept, then one per coverage file whose status changed: show the question, the rule, the papers read and which of them added something, and ask whether the question is open, saturated or complete. A question I confirm saturated gets its audit draw: run `just audit-draw SQ{n}`, paste the line it prints in the coverage file's *Audit* section, and move the drawn papers from *Deferred* to *To read next*, before the decision file is written. The draw cannot be chosen or redone: `just check` recomputes it. Merges and splits I ask for are applied as changes. Then update the key papers (`research/sls/3-reading/step.md`, *Rules*) from the papers each accepted concept rests on: ask me with the list and the test each passes, and record the list in the 4b decision files.

Then run `just views` to regenerate the concept matrix, the paper × question matrix and the coverage summary.

Done when every new or updated concept is decided.
