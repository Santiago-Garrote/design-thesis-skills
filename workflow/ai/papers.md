# Paper library

The papers of the review live in a library kept by `pax`, a tool that finds, declares and fetches academic papers, with Nix storing each PDF under its hash. The agents reach it through `pax-mcp`, an MCP server over the same library that also keeps an embedding index of the papers' text.

## The line
- **The library holds identity, not judgement:** each paper's metadata, DOI, PDF and P ID; the exclusions with their criterion; a log of every search. My decisions, the records, the concepts and the coverage stay in the research files.
- **Agents search and read it; only my gates change it.** The guard refuses an agent any call that adds, excludes, edits or fetches a paper (`spec/README.md`).
- **The round files stay the record of screening.** The library follows them: `just check` fails when the two disagree on a P ID or an exclusion.

## Files
In `research/`, kept in git:

| File | Holds |
|---|---|
| `papers.nix` | Every included paper: metadata, DOI, the URL its PDF comes from, the PDF's hash, its P ID (as its alias) |
| `excluded.nix` | Every excluded paper: reason, criterion, stage (screening or full text), round |
| `search-log.jsonl` | Every search and citation lookup: query, provider, date, filters, totals, what it returned, its label |
| `flake.nix`, `.gitignore` | How Nix builds each paper; what git leaves out |

Left out of git, on this computer only: `.pdfs/` (the backup of the PDFs added from a file), `.gcroots/` (keeps those PDFs in the Nix store), `.pax-ai/` (the embedding index, rebuilt from the papers at any time).

## By row
| Row | Who | Library use |
|---|---|---|
| 2a | `snowballer` | `search` (label `R0`) with the criteria that metadata can check as filters; `related` for the seeds; `show` and abstracts for pre-screening. Every candidate row gets its *pax ID*. |
| 2b, 2d | Me | After the decisions are written in the round file: `just library-record <round file>` adds each include with its P ID and each exclusion with its criterion and round; seeds with the label `seeds`. |
| 2c | `snowballer` | `refs` / `cited_by` from the P IDs given, all at once (labels `R{k}-backward`, `R{k}-forward`); each result names the seeds that returned it, and each seed whether its list is complete. A list longer than the protocol's limit is ranked with `rank_by` (the seed, once indexed). |
| 3 (before 3a) | Me | `just papers-sync`, then `just paper-pdf P{n}` for each paper of the work set: its path is the reader's source. |
| 3a | `reader` | Reads the PDF at the path given. When there is none, it downloads the full text into `research/papers/P{n}.pdf`, as before. |
| 3b | `citation-checker` | The same PDF; `show` checks a reference's title, authors and year by DOI. |
| 3c | Me | `just library-record-pdfs P{n}…` adds the PDFs the reader downloaded and backs them up; a paper the full text excludes moves to the exclusions with `just library-exclude P{n} X{m} "reason"`. Then `index`, so the new papers enter the embedding index. |
| 4a, 5a | `synthesizer` | `semantic_search` and `similar` over the papers read, to find where to look (below). |
| 1b, 5b, 6c… | `skeptic` | `semantic_search` for counter-evidence inside the review; `search` and `related` outside it. |
| 5a | Me, then `synthesizer` | `just papers-stats`: the PRISMA counts for `limitations.md` and the Method chapter (below). |

## Labels
Every search and lookup is labelled with the round it belongs to: `R0`, `R{k}-backward`, `R{k}-forward`, matching the round files; seeds added at gate 2b get `seeds`. `pax stats --by-label` then counts each round's records, so its numbers can be checked against the round file's.

## PDFs
- **Where each comes from:** the URL the library recorded (an open copy, downloaded again on any machine), or a file: one the reader downloaded, or one I got through the university library and saved as `research/papers/P{n}.pdf`.
- **A PDF added from a file** has no URL to download it again: `pax` clears any paywalled URL it had, and keeps the file in `research/.pdfs/` (`pax export pdfs`, run by `just library-record-pdfs`). That folder is on this computer only: `just papers-push` copies it to the `papers` release of the thesis's GitHub repository, and refuses if the repository is public (publishing paywalled papers). `just papers-pull` brings it back on another machine.
- `just papers-sync` fetches every paper that is missing, from its URL or from the backup.

## Embeddings
The index splits each paper's full text into passages (OCR for scanned PDFs) and embeds them with a local model, so the library can be searched by meaning. It runs on this computer: nothing is sent to a web service.
- **Start it:** `just embeddings` starts Ollama and loads the model (from the environment, no download). Ollama must be running for `index` and for `semantic_search`'s query; `similar` only reads the index.
- **Build it:** the `index` tool, after each gate 3c. It is incremental: only new or changed papers are embedded. One call covers the whole library and reports its progress while it runs (each paper, each OCR page, the passages embedded), so it is called once and waited for, never started again alongside itself. Each paper is saved as soon as it is embedded: if a call stops anyway, calling it again picks up where it left off.
- **What it is for:** finding where to look. A passage it returns is a lead, never evidence: a claim cites a record (`P{n}.md`) and its page. A passage that shows a record missed something is reported, so I decide whether the paper is read again.

## Reporting
`just papers-stats` prints the PRISMA 2020 flow diagram counts: records identified per database and by citation searching, duplicates removed, records screened, excluded (by criterion), awaiting a decision, reports not retrieved, included. They count only what went through `pax`: a review started before the library (`just library-import`) reports its earlier rounds from the round files, and says so in `limitations.md`.

## Setting it up
- **New thesis:** after the restart into the thesis environment, `just library-init`.
- **A review already under way:** `just library-import`, once: it sets up the library, records every round file's decisions (one lookup per paper, so it takes a while), then the PDFs in `research/papers/`. It can be run again: what is already recorded is skipped. A paper it cannot find (no DOI, no OpenAlex record) is added by hand: `pax search "<title>"`, then `pax add <id>` and `pax edit <key> --alias P{n}`.
- **Semantic Scholar key:** without one, Semantic Scholar's shared limit slows every round. A free key goes in `.env` at the project root (`SEMANTIC_SCHOLAR_API_KEY=…`), which git ignores and the environment loads.
- **The MCP server** is declared in `.mcp.json` and enabled in `.claude/settings.json`; it starts with Claude Code, from the thesis environment.

## Without pax
`pax` is built for x86_64 Linux (WSL included). Elsewhere the environment loads without it: `just check` says the library is not checked, and the workflow runs as before it: the profile's sources through `curl`, PDFs in `research/papers/`.

## Known limits
- dblp is asked only when named (`providers: ["dblp"]` in `search`), and sometimes answers automated clients with a bot check; OpenAlex covers the same venues.
- pax keys an exclusion by the DOI it resolves a reference to; `just check` also matches exclusions by title and year, so a row excluded by its OpenAlex record is found.
- Indexing runs on the CPU: a first `index` over a few hundred papers takes tens of minutes, reporting each paper as it goes. Later ones embed only the new papers.
- Semantic Scholar withholds some papers' references at the publisher's request; the seed is then marked incomplete, and the reference list is read from the paper itself (`snowballer`).
