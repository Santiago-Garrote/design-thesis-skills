---
name: sls-3-reading
description: SLS step 3. Read the newly included papers (or one, by P ID), draft their records, check their citations, and accept them.
disable-model-invocation: true
argument-hint: "[P{n}]"
---
# SLS 3 — Reading

Runs rows 3a–3c of `ai/flow-sls.md`, following `ai/running.md`.

## Work set
With an argument, only that paper. Otherwise, the papers waiting to be read, in this order:
1. Once coverage files exist: every paper in *To read next* of an accepted `sls/4-synthesis/SQ*.coverage.md` whose status is open, taking each question's papers in its reading order, and the audit draws of saturated questions.
2. Before any coverage file exists (the start of a review): every included paper with no record, in an order that alternates between the questions they serve (the round files' *Serves* column).

Never a deferred paper, unless I ask for it. Say how many papers wait, per question, before *Large batches* (`ai/running.md`) asks how many to read now.

## Rows
0. **PDFs** — from the paper library (`ai/papers.md`): run `just papers-sync` (on a new machine, `just papers-pull` first), then `just paper-pdf P{n}` for each paper of the work set. A path is that paper's source for 3a and 3b; a paper with none is read from `research/papers/P{n}.pdf` if I saved one there (a paywalled paper I got myself), else online. Before dispatching, list the papers with no PDF and ask whether I can provide any of them.
1. **3a** — dispatch one `reader` per paper, in parallel. Inputs: the paper (its PDF path from row 0, or `papers/P{n}.pdf` if present, and its reference line from the round file), `sls/1-protocol/quality.md`, `extraction-form.md`, `criteria.md`, every live `SQ*.md` (criteria that name a question can only be checked against it), and the accepted `sls/4-synthesis/C*.md` once any exist. For a paper whose round-file reason says "full text decides": read the abstract and introduction first and stop early, recording the X criterion, when one clearly applies. Outputs: `sls/3-reading/P{n}.md`, with its *Serves* section, and `papers/P{n}.pdf` if the reader downloads it.
2. **3b** — dispatch one `citation-checker` per record, in parallel. Inputs: `P{n}.md`, the paper (the same PDF path). Output: `P{n}.citations.md`.
3. **3c** — gate, one decision per record. At this gate, also propose which papers are key (`research/sls/3-reading/step.md`, *Rules*), with the test each passes. The list is provisional: it is fixed at 4b, and I read the key papers in full before the gap gate (5c), not now.

4. **Library** — after the gate:
   - `just library-record-pdfs` adds to the library the PDFs the readers saved in `research/papers/`, and backs them up in `research/.pdfs/`. Then `just papers-push`, which copies that backup to the private GitHub repository's `papers` release (it refuses a public one).
   - A paper I excluded at 3c on its full text: `just library-exclude P{n} X{m} "reason"`.
   - **Embedding index:** call the `index` tool, so the papers just read enter it. If it reports `failed` (Ollama not running), run `just embeddings` and call it again; a paper reported `fallback` is indexed from its title only, and is named in my summary.

Done when every paper in the work set has a decided record, and the library holds its PDF, if any.
