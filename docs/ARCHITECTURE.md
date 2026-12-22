# Repository architecture

This repository is a read-only research showcase for work on the Yang-Mills
existence and mass gap problem. It records reductions, conditional theorems,
counterexamples, no-go results, audits, corrections, and Lean 4 formalizations.
No solution is claimed.

## Top-level layout

| Path | Role |
| --- | --- |
| `README.md` | Purpose, status summary, layout, and reading order |
| `STATUS.md` | Dated snapshot of the open fronts and verified results |
| `RESULTS.md` | Summary of verified results, obstructions, and Lean scope |
| `OPEN_PROBLEMS.md` | Minimal open statements that still block a solution |
| `ERRATA.md` | Corrected constants and withdrawn claims |
| `LICENSE` | MITNC-1.0 license terms |
| `CITATION.cff` | Citation metadata |
| `docs/` | Architecture, evidence policy, and glossary |
| `research/` | Curated reports and `INDEX.md` |
| `reviews/` | Consolidated review note |
| `ledger/` | Claim ledger and source manifest |
| `lean/` | Lean 4 modules and pinned build metadata |
| `governance/` | Read-only archive notice |

## Evidence flow

1. `ledger/CLAIMS.md` and `ledger/MANIFEST-sources.md` record external claims
   and their provenance. Raw source files are not redistributed.
2. `research/` contains working reports with definitions, hypotheses, proofs,
   counterexamples, numerical checks, and audits. `research/INDEX.md` lists the
   curated set by theme.
3. `STATUS.md`, `RESULTS.md`, `OPEN_PROBLEMS.md`, and `ERRATA.md` consolidate
   the map. When an older report conflicts with `ERRATA.md` or a later audit,
   the correction takes precedence.
4. `lean/` holds machine-checked deterministic cores. Proved declarations use
   only the standard Lean axioms; analytic hypotheses are stated explicitly.
5. `reviews/CONSOLIDATED_REVIEW.md` records the scope of consolidated
   verification and which items remain conditional or open.

## Reading order

Start with `README.md`, `STATUS.md`, and `OPEN_PROBLEMS.md`, then `RESULTS.md`
and `ERRATA.md`. Use `research/INDEX.md` to locate a report for a specific route
or obstruction, and `docs/EVIDENCE_POLICY.md` before citing any label.

## Design constraints

- Static text and Lean source only; no build system, generated site, or data
  dump is included.
- Relative links only; no external assets are required to read the archive.
- Every claim is labeled with its hypotheses and evidence level; see
  `docs/EVIDENCE_POLICY.md`.
