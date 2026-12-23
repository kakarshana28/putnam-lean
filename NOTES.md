# Development Notes

This file records the state of the repository and the decisions made while preparing it. New entries should be dated and added at the top.

## 2026-12-23 — Repository packaging

- The supplied archive contains eight Lean source files and eight Markdown proof files.
- The eight problem folders are Putnam 1988 B1, Putnam 2001 A1, Hermite’s Identity, Putnam 2018 A1, Nesbitt’s Inequality, Putnam 2019 A1, Putnam 2005 A1 and Putnam 2016 B1.
- The Markdown filenames were preserved. The Lean filenames were changed from names containing spaces to `Problem_N_Solution.lean` so the files can be imported as Lean modules. The Lean source contents were not rewritten during this packaging step.
- The development editor was Live Lean. Running `#eval Lean.versionString` there returned `4.38.0-rc2`.
- The repository toolchain and Mathlib dependency have been set to the matching `v4.38.0-rc2` release.
- The eight Lean files contain `#print axioms` commands for their main theorem or theorems. A clean repository build and inspection of the axiom output still need to be confirmed by the GitHub Actions run.
- No external statement review is recorded yet. Reviewer details and any corrections should be added to `REVIEW.md` only after an actual review has taken place.

## Notes for future entries

For each new entry, record the date, the problem or repository area, what changed, what failed, what fixed it, and whether the result was checked in Lean. Keep failed attempts when they explain an important part of the work; do not rewrite the history to make the process look cleaner than it was.
