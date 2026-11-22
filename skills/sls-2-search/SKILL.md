---
name: sls-2-search
description: SLS step 2. Run one snowballing round, the start set first and then backward and forward rounds, with my include/exclude gate.
disable-model-invocation: true
---
# SLS 2 — Search

Runs one round of rows 2a–2d of `ai/flow-sls.md`, following `ai/running.md`. Requires the protocol frozen (1c done).

## The paper library
The search goes through the paper library (`ai/papers.md`). Before the first row: if `research/papers.nix` does not exist, run `just library-init` (a review whose rounds came before the library: `just library-import`, once, after telling me how long it takes). If the `pax` MCP tools are not available in this session, say so: the snowballer then falls back to the profile's `curl` sources, and a restart from the thesis environment brings them back.

## Which round
- No `sls/2-search/R0.md` yet → the start set: rows 2a, 2b.
- Otherwise → round `k` = last round + 1: rows 2c, 2d, built from the papers that added something new to a question still open (accepted `sls/4-synthesis/SQ*.coverage.md`, *Read*, marked *new*). Name them, and the questions they serve, when you start.
- Round `k-1` included no new papers, or no question is open → the stop rule is already met: tell me and stop.

## Rows
1. **2a** — dispatch `snowballer`. Inputs: `sls/1-protocol/criteria.md`, the SQ files, `0-start/seeds.md` if present. Outputs: `search-string.md`, `R0.md`. Tell it to label every search `R0`.
   **2c** — dispatch `snowballer`, one per direction in parallel. If the last round included more than 20 papers, ask me first how to batch them (*Large batches* in `ai/running.md`): a round may be run over its papers in batches, each batch its own pair of files (`R{k}-backward.md`, then `R{k}-backward-2.md`…), and the round is complete when every paper of the last round was examined. Inputs: the last round files, `criteria.md`, the SQ files, the accepted coverage files, and the list of papers to follow. Give the papers to follow by P ID: they are the seeds of `refs` and `cited_by`, labelled `R{k}-backward` and `R{k}-forward`. Outputs: `R{k}-backward.md`, `R{k}-forward.md`.
2. **2b / 2d** — gate. Present the count first: candidates, proposed includes, and how many papers that would add to read, per question. Never offer to accept more than 20 includes in one choice without that count in the card. I decide each candidate; included papers get the next free P IDs, in order, written in the round file's *P ID* column and *Newly included* section.
3. **Record in the library** — once the round file holds the decisions: `just library-record research/sls/2-search/{the round file}` adds each include with its P ID and each exclusion with its criterion and round. It skips what is already recorded, so it can be run again after a failure; report any row it could not record. Then `just check`, before the gate's commit: it fails when the library and the round file disagree.

Done when the round's gate is done.
