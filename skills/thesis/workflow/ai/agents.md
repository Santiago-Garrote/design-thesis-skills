# Agents

Workers called by the step skills (`skills.md`), defined in `.claude/agents/<name>.md`. Each one proposes; I decide at the gate. What every agent does, whatever its role, is in `agent-contract.md`.

| Agent | Used in | Does |
|---|---|---|
| `protocol-critic` | SLS 1 | Drafts the protocol from step 0; checks that SQs are answerable, criteria can be applied without ambiguity, and the form covers every SQ |
| `snowballer` | SLS 2 | Proposes the search string and start set; fetches backward and forward candidates; pre-screens each against I/X |
| `reader` | SLS 3 | Drafts the record for each paper: five Cs, Q scores, extraction fields, concepts, with pages |
| `synthesizer` | SLS 4, SLS 5, DSRM 1 | Proposes concepts; drafts SQ answers and gap; drafts the problem in DSRM 1 from the observation and the gap |
| `designer` | DSRM 3 | For each open decision: options, trade-offs against objectives and prior art; critiques my proposals |
| `builder` | DSRM 3 | Produces the current layer in its form (below) |
| `demonstrator` | DSRM 4 | Proposes demonstrations; writes problem instances; runs or traces them |
| `evaluator` | DSRM 5 | Measures against baselines; drafts evaluations and threats to validity |
| `drafter` | DSRM 6 | Turns my outline and claims into section prose |
| `examiner` | DSRM 6 | Plays the committee: asks the questions I will face at the defense |
| `skeptic` | Any step | Looks for counter-evidence and attacks claims, gaps, objectives and results |
| `citation-checker` | Any step | Checks that each cited claim appears in the source at the cited page |

## Builder output per layer
Layers from `research/dsrm/3-design/step.md`. The layer itself lives outside `research/`, in `artifact/L<n>/`; `research/dsrm/3-design/L<n>.md` describes it.

| Layer | Form | Check |
|---|---|---|
| 1. Paper design | Spec document: the artifact's parts, interfaces and behaviour, diagrams | Consistency review, worked examples by hand |
| 2. Executable model | Code and tests | Test suite, problem instances run end to end |
| 3. Formal specification | TLA+ / Alloy / Coq model | Model checker or proof |
| 4. Prototype | The artifact on the platform it is meant for | Runs on that platform, measured against the baselines |

Besides the layers themselves, the builder also produces the problem instances, any tools the layers need, and figures. A thesis whose artifact needs other layers changes this table and `research/dsrm/3-design/step.md` together.
