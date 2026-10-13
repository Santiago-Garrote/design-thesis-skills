---
name: dsrm-4-demonstration
description: DSRM activity 4. Plan demonstrations for the latest accepted layer, run them, and confirm which instances were solved; or record the observed uses of an existing solution.
disable-model-invocation: true
argument-hint: "[record]"
---
# DSRM 4 — Demonstration

Runs rows 9a–9d of `ai/flow-dsrm.md`, following `ai/running.md`. Requires an accepted layer (8d) other than layer 0, which is a foundation, not the thesis's artifact.

With `record` (context-initiated, retroactive, first pass): rows 9a–9d in their *record* variant (`ai/flow-dsrm.md`, *Other entry points*): `demonstrator` writes each observed use from `0-start/solution.md`; the gates check that each one matches its source.

Client engagement: 9a plans the demonstrations in the client's setting, with the client's people (`0-start/context.md` is an input).

## Rows
1. **9a** — dispatch `demonstrator`. Inputs: the latest accepted `dsrm/3-design/L{n}.md`, the accepted `O*.md`. Outputs: `D{n}.md` per instance.
2. **9b** — gate on the plan.
3. **9c** — dispatch `demonstrator`, one per accepted `D{n}.md`, in parallel. Inputs: `D{n}.md`, `artifact/L{n}/`. Output: `D{n}-run{k}.md`.
4. **9d** — gate on each run's *Solved*.

Done when 9d is done.
