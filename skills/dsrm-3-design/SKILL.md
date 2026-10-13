---
name: dsrm-3-design
description: DSRM activity 3. Prepare and record a design decision, build and accept the next artifact layer, or describe an artifact that already exists.
disable-model-invocation: true
argument-hint: "[decide <topic> | build | describe]"
---
# DSRM 3 — Design

Runs rows 8a–8d of `ai/flow-dsrm.md`, following `ai/running.md`. Requires 7c done.

## Which path
- `decide <topic>` → rows 8a, 8b for that decision.
- `build` → rows 8c, 8d for the cheapest layer not yet accepted (layer order in the profile, `ai/profiles/`, *Build layers*).
- `describe` → the artifact already exists: rows 8c, 8d in their *describe* variant (`ai/flow-dsrm.md`, *Other entry points*). Design-centred: the artifact from step 0 becomes layer 0, the foundation and usually the baseline; the layers built on it start at 1. Context-initiated, retroactive: the solution becomes layer 1. First reconstruct its design decisions: for each decision its builders made, row 8b only, with no options file (the choice was theirs, already made). Write `DEC{n}.md` from my account and the sources: *Chosen* is their choice, *Why* their reason with its source, *Rejected* the alternatives they considered, or "not known".
- No argument → list the open decisions (from earlier builder reports and my requests) and the next layer, and ask me which.

## Decide
1. **8a** — dispatch `designer`. Inputs: the accepted `O*.md`, `sls/4-synthesis/C*.md`, `dsrm/3-design/DEC*.md`. Output: `DEC{n}.options.md`.
2. **8b** — mine, and a gate. Present the options file; write `DEC{n}.md` from my choice and reason (*Rows by me*), then record the decision (`ai/gate.md`).

## Describe
1. **8c, describe** — dispatch `builder` in describe mode. Inputs: the step 0 file (`0-start/artifact.md` or `0-start/solution.md`), the accepted `O*.md`, the accepted `DEC*.md` if any. Outputs: `artifact/L{n}/` and `dsrm/3-design/L{n}.md`, with `{n}` 0 for design-centred and 1 for retroactive.
2. **8d** — gate. I accept the description only once it matches the artifact as it is.

## Build
1. **8c** — dispatch `builder`. Inputs: the accepted `DEC*.md` and the current layer (for design-centred, layer 0 is the first one built on). Client engagement: also `0-start/context.md`, so the layer fits the client's setting. Outputs: `artifact/L{n}/` and `dsrm/3-design/L{n}.md`. Decisions the builder reports as open go to *Decide* before the layer is accepted.
2. **8d** — gate. I accept the layer only once I can explain it.

Done when the chosen path's gate is done.
