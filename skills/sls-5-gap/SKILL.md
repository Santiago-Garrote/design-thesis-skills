---
name: sls-5-gap
description: SLS step 5. Answer the review questions, state the gap, and challenge it, once snowballing has stopped.
disable-model-invocation: true
---
# SLS 5 — Gap

Runs rows 5a–5c of `ai/flow-sls.md`, following `ai/running.md`. Requires the stop rule met: every question saturated or complete in its accepted coverage file, or the last round found no new paper (`ai/flow-sls.md`). Otherwise, tell me which questions are still open and stop.

## Rows
1. **5a** — dispatch `synthesizer`. Inputs: the accepted `sls/4-synthesis/C*.md` and `SQ*.coverage.md`, `sls/1-protocol/SQ*.md`, the round files. The limitations state, per question, papers found, read, deferred and audited, with the rule applied; and the review's PRISMA counts from `just papers-stats` (run it, and give its output as an input: `ai/papers.md`, *Reporting*), saying which rounds came before the library if any did. Outputs: `SQ{n}.answer.md` per SQ, `gap.md`, `solutions.md`, `history.md`, `limitations.md`.
2. **5b** — dispatch `skeptic`. Inputs: the 5a files. Output: `sls/5-gap/gap.skeptic.md`.
3. **5c** — gate. Before it, extend the key papers with any paper `gap.md` rests on (test 2, `research/sls/3-reading/step.md`) and ask me to confirm the list; then ask whether I have read each in full, list any I have not, and hold the gate until I have. The gap is stated in my words: if I change it, the change is mine verbatim.

Done when 5c is done.
