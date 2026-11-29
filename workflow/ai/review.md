# Review

What `/thesis review` gives me: the whole thesis, written out, so I can read at any time what was done, what is being done and what is missing, without opening the research files. `/thesis status` says where I am in a few lines; the review is the full account.

It reads; it changes no research file. It writes one file, `research/review/{date}.md`, and commits it (`review the thesis`). Earlier reviews stay, so the folder is a history: comparing two shows what changed between them.

## How
1. Run `just review-facts` (`ai/tools/research.py review-facts`). It prints every fact the review is written from, counted by code: the steps, the history of gates, every decision with my words, every question with its coverage, the papers by decision and criterion, the paper library's counts, what waits for my decision, uncommitted files, the problems `just check` finds, and the claims the reviews flagged.
2. Read what the facts point to, and only that: step 0 (`0-start/`), each question's file, the protocol changes (`sls/1-protocol/changes/`), and the files a decision names when its words alone do not say what it did.
3. Write the review below. Follow *Talking to me* (`ai/gate.md`): every ID with what it stands for, no row numbers or file names in the prose, method terms explained the first time. Every number comes from the facts; nothing is estimated without saying so.

## The review
- **The thesis in one paragraph:** what I observed, in my words from step 0, and what the thesis sets out to do about it.
- **What was done:** the steps finished, each in two or three sentences: what it produced and what it decided. Dates from the history.
- **The decisions that shape the review:** every decision that changed what the review asks, lets in or reads (step 0, the protocol and its changes, screening, how much each question needs), one by one: what was decided, in plain words; what it lets in or keeps out, with one paper on each side when it is about a criterion; and what it has cost or saved, in papers. Decisions on single papers are counted, not listed, except the ones where I changed or rejected what was proposed.
- **What we are doing now:** the current step and where in it; what waits for my decision; anything uncommitted, and the risk if it stays so.
- **The questions:** one line each, in plain words: what it asks, where it came from (my observation, my notes, or the skeptic), how far it is (papers read, what they added, what is still to read), and whether it is open, saturated or complete.
- **What is missing:** to finish the current step, to finish the literature study, and to reach the end, as counts where the files allow ("140 papers wait for one question"), and as steps not started. What makes it large, when it is large: which questions or criteria hold most of what is left.
- **Problems and risks:** what `just check` reports, the claims the citation checks flagged, papers with no PDF, and anything in the facts that contradicts the plan, in plain words, each with what fixes it.
- **Next:** the one command that continues the work, and what it does first.

End with the facts' date and the last commit, so the review says when it was true.
