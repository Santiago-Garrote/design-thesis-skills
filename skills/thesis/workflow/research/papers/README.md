# Papers

PDFs saved by hand or by `reader`, named `P{n}.pdf` after their P ID. The library of the review keeps every paper's PDF in the Nix store (`ai/papers.md`); this folder is where a PDF waits until a gate adds it there.

- **Where they come from:** I drop the ones I get myself here (e.g. through the university library). `reader` saves here every PDF it reaches on its own.
- **Into the library:** `just library-record-pdfs` (gate 3c) adds each one the library has no artifact for, and backs it up in `research/.pdfs/`.
- **Off this computer:** `just papers-push` copies that backup to the `papers` release of the thesis's private GitHub repository; `just papers-pull` restores it on another machine. The PDFs are never in git.
