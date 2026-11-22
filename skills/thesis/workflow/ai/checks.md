# Checks

Two `just` recipes, both running `ai/tools/research.py` (a third, `just status`, is in `status.md`). Neither is an agent: both are scripts, so they give the same answer every time.

## `just check`
Runs after every gate. Fails if any of these is broken:
- **Spec:** `ai/spec/flow.toml` and the flow tables state the same rows, run by the same agent, writing the same files (`spec/README.md`).
- **Status:** every file's `status` is one of the six in `files.md`.
- **Traceability:** the linking sections name IDs that exist and are not retired or rejected: O *Traces to* → RQ, H *Tested by* → RQ, D *Feeds* → O and *Artifact layer* → L, E *Question* → RQ, *Objective* → O and *Demonstrations used* → D runs, L *Decisions implemented* → DEC.
- **ID rule:** compared with the last commit, no file with an ID was removed and no ID changed; it was retired instead (`research/dsrm/README.md`).
- **Papers:** every P ID cell of a round file holds an ID or nothing, and every reading record's paper was let in by a round.
- **Paper library:** once `research/papers.nix` exists, the library and the round files agree: every P ID a round assigns is a paper of the library (or one of its exclusions, after a full-text exclusion), the library names no other P ID and no paper without one, and every exclusion a round decided is recorded (`papers.md`). Skipped, and said so, when `pax` is not available.
- **Stale chapters:** an accepted chapter section whose outline or outline inputs changed after its decision file.
- **Complete files:** every file except rejected and retired ones matches a template, has every `##` section of it (a source in parentheses after a heading, as in `## Type (Shaw)`, is ignored), and has no `{placeholder}` or `[ ]` left outside code blocks (`files.md`).
- **Decisions:** every file with a decided status has a decision file targeting it, and every decision targets a file that exists (`ai-log.md`).
- **Audit draws:** a saturated question, once accepted, records its audit draw, and the draw recomputes: the deferred papers with the lowest hash of question and P ID, so the same deferred papers always give the same draw and no seed is chosen (`just audit-draw SQ{n}`). Every drawn paper is read or next to read.
- **Stop rule:** reports whether the last snowballing round added new papers (`flow-sls.md`).

## `just views`
Regenerates `views/` from frontmatter (`files.md`). Never edited by hand.
- Paper list
- Concept matrix
- Traceability: RQ → O → D → E
- Chapter status
- AI usage: decisions per row, accepted as proposed, changed or rejected (for the Method chapter)
