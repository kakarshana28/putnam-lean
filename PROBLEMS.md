# Problem Tracker

This tracker follows the fields in the project plan. “Source included” means the file is present in the repository; it does not mean that a fresh-clone CI build or an independent statement review has already passed.

| ID | Problem | Tier | Paper proof | Formal statement | Lean proof source | Reviewed by | Build / axiom check | Notes |
|---:|---|---|---|---|---|---|---|---|
| 1 | Putnam 1988 B1 | Not assigned | Markdown present | Lean theorem present | Source included | Not recorded | CI pending | `putnam_1988_b1` |
| 2 | Putnam 2001 A1 | Not assigned | Markdown present | Lean theorem present | Source included | Not recorded | CI pending | `putnam_2001_a1` |
| 3 | Hermite’s Identity | Not assigned | Markdown present | Lean theorem present | Source included | Not recorded | CI pending | `hermite_identity` |
| 4 | Putnam 2018 A1 | Not assigned | Markdown present | Lean theorem present | Source included | Not recorded | CI pending | `putnam_2018_a1` |
| 5 | Nesbitt’s Inequality | Not assigned | Markdown present | Lean theorems present | Source included | Not recorded | CI pending | `nesbitt_inequality`; equality condition also formalized |
| 6 | Putnam 2019 A1 | Not assigned | Markdown present | Lean theorem present | Source included | Not recorded | CI pending | `putnam_2019_a1_final` |
| 7 | Putnam 2005 A1 | Not assigned | Markdown present | Lean theorem present | Source included | Not recorded | CI pending | `putnam_2005_a1_exists_representation` |
| 8 | Putnam 2016 B1 | Not assigned | Markdown present | Lean theorem present | Source included | Not recorded | CI pending | `putnam_2016_b1_final` |

## Completion standard

A problem should be marked complete only after all of the following have been checked:

- The informal statement and Lean theorem match, including hypotheses, types, inequalities, divisibility and the meaning of division.
- The full Lean file builds with the pinned toolchain and Mathlib version.
- No `sorry`, `admit` or other unproved placeholder remains.
- The `#print axioms` output for the main theorem has been inspected and recorded.
- The proof can be explained without relying on the Lean code alone.
- Any external statement review is logged in `REVIEW.md`.

Tiers are left unassigned because no tier classification was included in the supplied problem archive.
