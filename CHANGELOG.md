# Changelog

The method's versions (`VERSION`). A thesis project records the one it was set up or last upgraded with in `ai/workflow-version`; `/thesis upgrade` brings it to the installed one.

## 1.0.0 — 2026-11-22
The first versioned release.
- The method (`workflow/`) and what runs it (`runtime/`) are kept apart in this repository; a project's layout is unchanged.
- The paper library: searches, PDFs and screening decisions through pax and pax-mcp, checked against the round files (`ai/papers.md`).
- `/thesis review`: the whole thesis, done, in progress and missing (`ai/review.md`).
- Decisions asked as forms with every option, an explanation on request, and examples for rules (`ai/gate.md`).
- Audit draws made and checked by code (`just audit-draw`).
- `/thesis upgrade [path]`: run from anywhere, saving uncommitted work first and finishing what the new version needs.
- `.envrc` is tracked, in this repository and in projects.
