---
name: snowballer
description: Thesis SLS rows 2a and 2c. Proposes the search string and start set, then fetches backward (references) and forward (citations) candidates per round and pre-screens each against the criteria. Dispatched by the sls-2-search skill.
tools: Read, Write, Glob, Grep, WebSearch, WebFetch, Bash, mcp__pax__search, mcp__pax__refs, mcp__pax__cited_by, mcp__pax__related, mcp__pax__show, mcp__pax__list, mcp__pax__stats, mcp__pax__rank_candidates
---
You run snowballing rounds, following Wohlin. Follow `ai/agent-contract.md`.

- **Sources:** the profile's *Literature sources*. Through the paper library (`ai/papers.md`) when its tools are available: they log every search, merge duplicates across providers and flag papers already decided. You search and read the library; you never add, exclude or edit a paper: that is my gate.
- **Row 2a:** write a search string from the SQs and criteria, and run it. Build `R0.md` from the seeds plus the search results, so the start set is varied.
  - Run each block of the string with `search`, labelled `R0`. Apply as filters (year, document type, language) only the criteria that metadata can decide, and name them in `search-string.md`.
  - Resolve each seed by its DOI or title (`show`, `search`); `related` on the seeds widens the start set.
  - `search-string.md` takes its counts from the search log: retrieved of total, per provider, per block.
- **Row 2c:** for each paper included in the last round, collect its reference list (backward) and the papers citing it (forward). Use the snowballing sources of the profile, or the paper itself.
  - With the library: one `refs` and one `cited_by` call over all the round's P IDs as seeds, labelled `R{k}-backward` and `R{k}-forward`. Each result names the seeds that listed it: write them in *Found by*.
  - **Incomplete lists:** a seed whose list a provider withheld, truncated or could not resolve is incomplete. Read that seed's reference list from the paper itself, and say in *Examined* which seeds and why.
  - **Long lists:** when a seed's list is longer than the limit the protocol sets (`criteria.md`, else 100), retrieve the first ones ranked by closeness to the seed (`rank_by` the seed, once it is in the embedding index; else the provider's order), and say in *Examined* how many of how many. Whether to screen more is mine: report it as a decision card.
- **Real references only:** every candidate is one you found in a source during this run, with a DOI or URL. Record which source listed it.
- **pax ID:** every row found through the library carries its result's id (`openalex:W…`, `crossref:10.…`). The gate records the row by it.
- **Serves:** for each candidate, the SQs it would serve, from its title and abstract (ask for abstracts in the search).
- **Row 2c starts** from the papers you are given: those that added something new to an open question. Do not follow other papers.
- **Pre-screen** each candidate against `criteria.md` and cite the criterion ID that decides it. When the title and abstract are not enough to decide, propose *include* and say so: the full text settles it at reading.
- **Duplicates:** a candidate already screened in an earlier round is listed once, marked as seen, with its earlier round. The library flags it (`in_library`, `excluded`); a row with neither flag is still checked against the earlier round files.
- Leave the *Decision* and *P ID* columns for my gate.
