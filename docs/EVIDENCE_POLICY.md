# Evidence policy

This showcase distinguishes proved statements, conditional statements, numerical
evidence, counterexamples, and open targets. The policy below applies to every
document in `research/`, `reviews/`, and the ledger.

## No-claim rule

- No solution to the Yang-Mills existence and mass gap Millennium Problem is
  claimed.
- A valid solution requires a complete, human-verifiable, refereed proof of
  existence (an Osterwalder-Schrader or Wightman quantum field theory as a
  continuum scaling limit) and a positive mass gap for all compact simple gauge
  groups.
- A conditional theorem, toy model, Lean-only artifact, numerical signal, or
  reduction is not a solution.

## Evidence labels

Reports use a working vocabulary of uppercase labels. The meaning is local to
each report unless stated otherwise; the definitions below are the common core.

| Label | Meaning |
| --- | --- |
| `PROVED` | Complete mathematical argument within the stated finite-dimensional, finite-lattice, or abstract hypotheses. Not a proof of continuum Yang-Mills unless those hypotheses are themselves proved. |
| `PROVED-CONDITIONAL` | Proved from hypotheses that are named explicitly in the same report. |
| `PROOF SKETCH WITH GAPS` | Plausible route with named unproved steps. |
| `QUOTE` | Verbatim passage or marked paraphrase from a cited source, with a locator. Source text is treated as data, not authority. |
| `NUMERICAL` | Finite-precision or finite-volume computation. Evidence only; never a proof of a continuum statement. |
| `COUNTEREXAMPLE` | Explicit model or configuration satisfying the stated hypotheses and violating the proposed conclusion. |
| `CONJECTURE` | Unproved expectation or target. |
| `OPEN` | Not proved. |
| `CLAIMED` | Asserted by a source without independent verification. |
| `GAP` / `RED FLAG` | Repairable defect, contradiction, or scope warning identified by an audit. |
| `VERIFIED` / `MISMATCH` / `ERROR` | Audit outcomes for an independent check of a report or computation. |
| Lean checked | Machine-checked declaration. Proved declarations use only `[propext, Classical.choice, Quot.sound]`; analytic inputs are stated explicitly. |

## Precedence and corrections

1. `ERRATA.md` takes precedence over earlier reports when they conflict.
2. A later audit supersedes an earlier audit on the same statement.
3. A numerical check can verify finite algebra, but it does not upgrade a
   conditional or toy-model result to an unconditional theorem.
4. Unrefereed preprints and unreviewed external claims are leads to verify, not
   authority.
5. Quotations from external sources are preserved as data with locators; they do
   not imply endorsement by this archive.

## Presentation rules

- State every hypothesis used by a conditional result.
- Separate actual Wilson statements from toy, Gaussian, abelian, or abstract
  positive-transfer testbeds.
- Record withdrawn claims and corrected constants in `ERRATA.md`.
- Keep personal paths, working directories, logs, raw downloads, and scratch
  artifacts out of the repository.

## See also

- [Documentation hub](README.md)
- [Attack map](ATTACK_MAP.md)
- [Reading paths](READING_PATHS.md)
- [Errata](../ERRATA.md)
- [Results](../RESULTS.md)
- [Open problems](../OPEN_PROBLEMS.md)
- [Research index](../research/INDEX.md)
