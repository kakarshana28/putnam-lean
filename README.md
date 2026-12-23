# Putnam-Style Proofs Formalized in Lean 4

This repository contains eight mathematical problems, each with a written proof in Markdown and a formalization in Lean 4. The set includes six problems from the William Lowell Putnam Mathematical Competition, along with Hermite’s identity and Nesbitt’s inequality.

I wanted the written argument and the Lean proof to be easy to compare. Each problem therefore has its own folder containing the mathematical explanation and the corresponding Lean source file. The Markdown file explains the reasoning in ordinary mathematical language. The Lean file states the result, proves it with supporting lemmas where needed, and includes an `#print axioms` check for the main theorem.

## Problems

| # | Problem | Main theorem | Written proof | Lean source |
|---:|---|---|---|---|
| 1 | Putnam 1988 B1 | `putnam_1988_b1` | [`Problem_1_Solution.md`](Problems/01_Putnam_1988_B1/Problem_1_Solution.md) | [`Problem_1_Solution.lean`](Problems/01_Putnam_1988_B1/Problem_1_Solution.lean) |
| 2 | Putnam 2001 A1 | `putnam_2001_a1` | [`Problem_2_Solution.md`](Problems/02_Putnam_2001_A1/Problem_2_Solution.md) | [`Problem_2_Solution.lean`](Problems/02_Putnam_2001_A1/Problem_2_Solution.lean) |
| 3 | Hermite’s Identity | `hermite_identity` | [`Problem_3_Solution.md`](Problems/03_Hermite_Identity/Problem_3_Solution.md) | [`Problem_3_Solution.lean`](Problems/03_Hermite_Identity/Problem_3_Solution.lean) |
| 4 | Putnam 2018 A1 | `putnam_2018_a1` | [`Problem_4_Solution.md`](Problems/04_Putnam_2018_A1/Problem_4_Solution.md) | [`Problem_4_Solution.lean`](Problems/04_Putnam_2018_A1/Problem_4_Solution.lean) |
| 5 | Nesbitt’s Inequality | `nesbitt_inequality`, `nesbitt_equality_iff` | [`Problem_5_Solution.md`](Problems/05_Nesbitt_Inequality/Problem_5_Solution.md) | [`Problem_5_Solution.lean`](Problems/05_Nesbitt_Inequality/Problem_5_Solution.lean) |
| 6 | Putnam 2019 A1 | `putnam_2019_a1_final` | [`Problem_6_Solution.md`](Problems/06_Putnam_2019_A1/Problem_6_Solution.md) | [`Problem_6_Solution.lean`](Problems/06_Putnam_2019_A1/Problem_6_Solution.lean) |
| 7 | Putnam 2005 A1 | `putnam_2005_a1_exists_representation` | [`Problem_7_Solution.md`](Problems/07_Putnam_2005_A1/Problem_7_Solution.md) | [`Problem_7_Solution.lean`](Problems/07_Putnam_2005_A1/Problem_7_Solution.lean) |
| 8 | Putnam 2016 B1 | `putnam_2016_b1_final` | [`Problem_8_Solution.md`](Problems/08_Putnam_2016_B1/Problem_8_Solution.md) | [`Problem_8_Solution.lean`](Problems/08_Putnam_2016_B1/Problem_8_Solution.lean) |

The problem tracker in [`PROBLEMS.md`](PROBLEMS.md) records the current status of the statements, proofs, reviews and build checks.

## Development environment

The proofs were developed in the browser using [Lean 4 Web](https://live.lean-lang.org/), rather than through a local Lean installation. The version reported by the editor was `4.38.0-rc2`.

The repository pins that Lean toolchain in `lean-toolchain` and uses the matching Mathlib release `v4.38.0-rc2` in `lakefile.lean`. The dependency lockfile is included as `lake-manifest.json`. This gives the repository a reproducible Lake project independent of the browser editor.

## Build and verification

A machine with Lean 4, Lake and Git can build the project from the repository root:

```bash
lake exe cache get
lake build
```

`PutnamLean.lean` imports all eight problem modules, so building the `PutnamLean` library checks the full set together. To check one source file directly, run (for example):

```bash
lake env lean Problems/04_Putnam_2018_A1/Problem_4_Solution.lean
```

GitHub Actions is configured to build the library and run Lean's kernel-based check. The workflow result is the repository-wide verification record. A passing source-file check in the browser and a passing GitHub Actions build are separate pieces of evidence; the latter should be checked before describing the repository as reproducible from a fresh clone.

Each Lean file includes an `#print axioms` command for its main result (and, in some cases, supporting results). The exact output should be reviewed after a clean build. Lean verifies the formal statement and proof term; it does not, by itself, establish that the formal statement matches the intended English problem. That comparison remains a mathematical review task and is tracked separately in `REVIEW.md`.

## Repository layout

```text
putnam-lean/
├── README.md
├── PROBLEMS.md
├── NOTES.md
├── REVIEW.md
├── lean-toolchain
├── lakefile.lean
├── lake-manifest.json
├── PutnamLean.lean
├── Problems/
│   ├── 01_Putnam_1988_B1/
│   │   ├── Problem_1_Solution.md
│   │   └── Problem_1_Solution.lean
│   ├── 02_Putnam_2001_A1/
│   ├── 03_Hermite_Identity/
│   ├── 04_Putnam_2018_A1/
│   ├── 05_Nesbitt_Inequality/
│   ├── 06_Putnam_2019_A1/
│   ├── 07_Putnam_2005_A1/
│   └── 08_Putnam_2016_B1/
└── .github/
    └── workflows/
        └── lean.yml
```

The Lean source files use underscores in their filenames so they can be imported as modules. The Markdown proof filenames from the supplied problem archive have been kept unchanged. The contents of the eight Lean and Markdown files have otherwise been carried over without rewriting their proofs.

## Use of tools and assistance

I used the Live Lean browser editor to work with Lean and check proof attempts. I also used ChatGPT for help understanding Lean errors, finding relevant Mathlib declarations, suggesting ways to structure proofs, and preparing the repository files. I reviewed suggestions against the Lean editor and kept the written proofs alongside the formalizations so the mathematical reasoning can be read independently of the code.

The repository should be judged on the actual proof files, their clean build, the axiom-check output, and whether I can explain the mathematics and formalization. Any external review or correction should be recorded in `REVIEW.md`; none is claimed unless it is documented there.

## Project records

- [`PROBLEMS.md`](PROBLEMS.md): problem-by-problem progress tracker.
- [`NOTES.md`](NOTES.md): dated development notes and issues encountered.
- [`REVIEW.md`](REVIEW.md): record of statement reviews and feedback.
