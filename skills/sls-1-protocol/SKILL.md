---
name: sls-1-protocol
description: SLS step 1. Freeze step 0, draft and challenge the review protocol, then freeze it. With "change", record a change to a frozen protocol.
disable-model-invocation: true
argument-hint: "[change | need]"
---
# SLS 1 — Protocol

Runs rows 1a–1c of `ai/flow-sls.md`, following `ai/running.md`.

## Before 1a: freeze step 0
If any `research/0-start/` file is `provisional`, run a gate for row 0 (`ai/gate.md`): I accept each file, and step 0 is frozen from then on (`ai/kickstart.md`). The entry point's required file (`observation.md`, `objectives.md`, `artifact.md`, `context.md` or `solution.md`: `ai/kickstart.md`) must be accepted; 1a does not start without it.

## Rows
1. **1a** — dispatch `protocol-critic`. Inputs: the accepted `0-start/*.md`. For an entry point other than problem-centred, also the line of *What changes in each activity* for SLS 1 (`ai/entry-points.md`).
2. **1b** — dispatch `skeptic`. Inputs: `0-start/*.md` and the SQ files from 1a. Outputs: new counter-evidence `SQ{n}.md` files and `sls/1-protocol/protocol.skeptic.md`.
3. **1c** — gate. Once every file is decided, the protocol is frozen. Each SQ's kind, unit and enough-when rule are decided here (`research/sls/1-protocol/step.md`, *How much each question needs*). For every question about which instances exist, ask **census or kinds** as its own decision card: what each would cost in papers to read, and what the thesis could claim with each.

## With `change`
The protocol is frozen. Ask me what changes and why, write `sls/1-protocol/changes/{date}-{slug}.md` from its template in my words, apply the change to the protocol file, and record the decision as a gate. If the change alters how a later step runs (not only what the protocol says), also add it to *Rules for this thesis* in `ai/project.md`, with the change file as its source, so every step applies it (`ai/running.md`).

## With `need`
Adopt *How much each question needs* (`research/sls/1-protocol/step.md`) in a review that started without it. A protocol change, so in this order:
1. **Change record.** Write `sls/1-protocol/changes/{date}-need-driven-depth.md` from its template, from my words: depth follows each question's needs, with the departure from reading every included paper stated. Record it as a gate.
2. **Rules per question.** Dispatch `protocol-critic` in *need* mode. Inputs: every live `SQ*.md`, `criteria.md`, the round files. Outputs: the SQ files, with *Kind*, *Unit*, *Enough when* and *Reading order* added and nothing else changed. Gate 1c for them: census or kinds as its own card where it applies, with an estimate of the papers to read under each.
3. **Links.** Dispatch `reader` in *link* mode for every record with no *Serves* section that is not rejected (accepted ones, and any still waiting at 3c) (*Large batches* in `ai/running.md`): it adds *Serves* from the record and the paper, changing nothing else. Gate 3c for them.
4. **Coverage.** Run `../sls-4-synthesis/SKILL.md`: its 4a writes every `SQ{n}.coverage.md` from the records so far.
5. Report, in plain words, how many papers each question has read, needs next, and defers, and the total against the papers included.

Done when 1c is done, the change is recorded, or the `need` adoption reaches its coverage gate.
