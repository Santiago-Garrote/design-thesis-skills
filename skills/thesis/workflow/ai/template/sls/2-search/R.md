---
id: R{k}
row: 2a | 2c
by: snowballer
status: proposed
inputs: [sls/1-protocol/criteria.md, {0-start/seeds.md | sls/2-search/R{k-1}*.md}]
---
# Round {k}: {start | backward | forward}

Saved as `R0.md` (start set) or `R{k}-backward.md` / `R{k}-forward.md`; a round run in batches adds `R{k}-backward-2.md`, `R{k}-forward-2.md`…

## Examined
{P IDs whose references (backward) or citing papers (forward) were examined. For R0: seeds and search string.}

## Candidates
| Reference | pax ID | Found by | Proposed | Criterion | Serves | Decision | P ID |
|---|---|---|---|---|---|---|---|
| {Authors (year). *Title*. Venue. DOI} | {the result's id in the paper library, e.g. openalex:W2072794470} | {the providers, or the seeds (P IDs) whose references or citations listed it} | {include / exclude} | {I_ / X_} | {SQ IDs it would serve, from title and abstract} | {set at gate 2b / 2d} | {assigned if included} |

## Newly included
{P IDs, or "none": the stop rule is met.}
