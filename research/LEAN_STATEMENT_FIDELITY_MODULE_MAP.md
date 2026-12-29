# Lean Statement Fidelity and Canonical Module Map

Snapshot audit of the public `lean/` tree and the public documentation. This is a
statement-fidelity and documentation-integrity audit, not a new proof about four-dimensional
Yang-Mills theory. The Clay problem and all actual-Wilson targets remain open.

## Claims and labels

- **COUNTEREXAMPLE (statement-level, draft Clay challenge).** The draft target
  `lean/YM/ChallengeV02/YMChallengeV02.lean` is false as written. `IsPoincare` (lines 60-62)
  admits the time-reversing isometry `diag(-1,1,1,1)`, while `PoincareRep` is unitary
  (lines 295-301), `H` is self-adjoint (lines 305-313), and `spectrum_nonneg` holds (line 390).
  Conjugating the translation generator by the time-reversal unitary sends `H` to `-H`, so
  `Spec(H) = {0}`. Every positive `delta` is then an admissible gap and the `BddAbove` clause
  of `HasMassGap` (lines 403-410) fails. Thus `YangMillsTarget` (lines 531-535) is false, and
  the target theorem `yangMillsExistenceAndMassGap` is closed by `sorry` (lines 624-625).
  Repair: restrict `PoincareGroup` to proper orthochronous transformations, for example by
  adding a time-orientation condition `0 < (lin g) (timeVec 1) 0`, or remove the time-reversal
  path before describing the file as a Clay target.
- **PROVED (deterministic source-level audit).** The public module map and axiom-policy
  paragraph in `docs/FORMALIZATION.md` are incomplete or false at this snapshot. Stale
  threshold and coherence values and notation drift remain in `OPEN_PROBLEMS.md`,
  `docs/GLOSSARY.md`, `README.md`, `RESULTS.md`, and `STATUS.md`. Two unresolved bare Lean
  imports remain in `lean/YM/report/AxiomAudit.lean`. Explicit `lean/...` path references in
  public Markdown have 50 unique broken targets (127 occurrences). These are source verdicts
  and candidate corrections only.
- **OPEN.** Every actual 4D SU(2) Wilson target, including coherence bounds, principal-box
  trace bounds, continuum limits, existence, and the mass gap, remains open. No Lean artifact
  in this audit is an actual-Wilson proof.

## Scope and method

The audited public Lean tree contains 134 `.lean` files: 133 under `lean/YM/` (129 in 51
directory groups plus 4 root-level modules) and one root-level file `lean/earlier report.lean`.
The canonical map has 53 rows: 51 directory groups plus root-level containers `YM` and
`(root)`. The audit is a pure-Python standard-library static scan: file and group counts,
module-map parsing, comment-stripped banned-token scan, internal import resolution, hash
comparison, Markdown path and module-identifier checks, and cross-document constant checks.
No Lean compilation, kernel replay, or heavy build was run. Public counts in `README.md` and
`docs/FORMALIZATION.md` are refreshed automatically by the repository tooling, so exact
report and Markdown counts should be read from the run log accompanying this work; the Lean
tree counts above are the snapshot values.

## Findings

1. **Module map incomplete.** `docs/FORMALIZATION.md` (lines 7 and 61-72) lists 32 module
   groups while the tree has 51 directory groups. It omits `C09CORE`, an earlier working report, an earlier working report, an earlier working report,
   `W37R430`, `earlier report`, `W38C16`, `W38E100`, `earlier report`, `earlier report`, `earlier report`, `earlier report`,
   `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, and `earlier report`, and omits
   the root-level modules `W37Cavalry.lean`, `earlier report.lean`, and
   `earlier report.lean`. The count sentence covers only `lean/YM` files and excludes the
   root-level file `lean/earlier report.lean` (134 total files versus the stated 133).
2. **Axiom-policy overclaim.** `docs/FORMALIZATION.md:27` says source files avoid `sorry`,
   custom `axiom` declarations, and `native_decide`. A comment-stripped scan finds six code
   hits in three files: `lean/earlier report.lean:20,25,31` use `native_decide`;
   `lean/YM/ChallengeV02/YMChallengeV02.lean:625` has the draft target `sorry`; and
   `lean/YM/report/Target.lean:57,75` has two isolated placeholder `sorry`s. The placeholder
   comments are honest, but the blanket policy sentence should state these exceptions.
3. **Stale strong-coupling thresholds.** `OPEN_PROBLEMS.md:72-74` says the best conditional
   windows stop near `0.36`, methods cap near `0.38`, and G2-rest remains unproved at
   `beta_W = 0.4` or `0.5`. In contrast, `STATUS.md:27-30` and `RESULTS.md:134` report a
   conditional hybrid G2-rest certificate reaching `beta_W = 0.539` with exact interval
   brackets; `ERRATA.md:45-51` gives the conditional star/flow endpoint `beta_W <= 0.3637`,
   conditional Round-3 caps `Z_res <= 0.009446` at `beta = 0.4` and `<= 0.009578` at
   `beta = 0.5`, and unconditional frontier `0.3626`. `OPEN_PROBLEMS.md` item 19 should carry
   the exact frontier constants and the conditional status.
4. **Stale coherence exponent.** `OPEN_PROBLEMS.md:39-40` and `docs/GLOSSARY.md:67` state
   `R_coh <= C n'^2` for SDPI leakage coherence. The actual-Wilson coherence target and the
   public results entries use `R_coh <= C n'^3` (for example `RESULTS.md:129,299-303`).
   Reconcile to `n'^3` unless a distinct codimension-2 quantity was intended, in which case
   the object should be renamed.
5. **Flux-gap notation drift.** `README.md:134`, `RESULTS.md:17`, `STATUS.md:38`, and
   `docs/GLOSSARY.md:40` write `log(m_f / q_i)`, whereas `ERRATA.md:8-10` writes the same
   corrected bound as `log(m_f / t_i)`. Standardize to the ERRATA symbol.
6. **Status date drift.** `STATUS.md:3` gives `Snapshot: 2026-12-22`, while `RESULTS.md` and
   `ERRATA.md` include 2026-12-23 additions.
7. **Unresolved Lean imports.** `lean/YM/report/AxiomAudit.lean:1-2` contains bare
   `import FluxSplit` and `import PinnedCore`; the actual module names are
   `YM.report.FluxSplit` and `YM.report.PinnedCore`. All other internal `YM.*` imports resolve.
8. **Broken public-doc Lean paths.** Public Markdown contains 50 unique explicit `lean/...`
   targets that do not exist, with 127 total occurrences. Of these, 120 occurrences point to
   the nonexistent `lean/YM/report/...` prefix across audits and human-map documents; three
   are stale `lean/YM/report/MAC.lean` or `lean/YM/report/PinnedBox.lean` references (actual
   files are `lean/YM/report/MAC.lean` and `lean/YM/report/PinnedBox.lean`); the remaining four
   are standalone stale file references. Public Markdown also has 60 unique unresolved
   `YM.*` module identifiers, including 138 occurrences of the retired `YM.report` namespace.
9. **Duplicates and tree drift.** The public Lean tree has no two files with identical
   content; the 13 repeated basenames are distinct namespaced modules with different content.
   The auxiliary working Lean tree is stale relative to the public tree: 72 of 90 common files
   differ and 44 public-only files exist. report candidate formalization files contain exact
   duplicate staging copies; keep one canonical candidate per thread before integration.
10. **Guardrails survive.** Public prose consistently states that the Clay problem is open
    (`STATUS.md:7-10`, `OPEN_PROBLEMS.md:81-84`, `ERRATA.md:151-154`). The MAC(2) critical
    constant `x_crit = 2.711571818e-3` is consistent across README, RESULTS, and ERRATA, and
    the full finite-volume rounding `0.001837` versus `0.001836866` is consistent. No public
    statement was found presenting toy or Lean artifacts as a Clay solution.

## Canonical module map (summary)

The full file-level map is maintained with the audit. Groups by role:

- Transfer spectra and spectral criteria: an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report.
- Mixed-aspect comparison and tuning: an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report.
- Finite-volume criteria and reconstruction: an earlier working report, an earlier working report, an earlier working report, an earlier working report.
- Block inequalities and conditional split theorems: an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report.
- Flow, constants, and strong coupling: an earlier working report, an earlier working report, `C09CORE`, `ChallengeV02`.
- Exact rational certificates and earlier working reports cores: an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, `W37B2`, an earlier working report, `W37R430`, `earlier report`.
- report rational and finite cores: `W38C16`, `W38E100`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`.
- Root-level modules: `lean/earlier report.lean` and `lean/YM/{Test,W36Cavalry,W37Cavalry,earlier report}.lean`.

report candidate formalization files remain working artifacts: 40 scanned files across 17
threads, with 17 canonical core candidates and zero `sorry` tokens in the static scan. This
is not a kernel or axiom verification, and none of these files is in the public Lean tree at
this snapshot.

## Candidate corrections (not applied)

The audit produced eleven candidate unified-diff patches for review: qualify the
`docs/FORMALIZATION.md` axiom policy for the three marked exceptions; add the missing report,
report, C09CORE, and root-module rows to its module map; reconcile the `R_coh` exponent in
`OPEN_PROBLEMS.md` and `docs/GLOSSARY.md`; replace the stale strong-coupling item in
`OPEN_PROBLEMS.md` with the exact ERRATA/STATUS/RESULTS frontier constants; standardize the
flux-gap notation `q_i` to `t_i` in README, RESULTS, STATUS, and GLOSSARY; refresh the STATUS
snapshot date; and qualify the two report AxiomAudit imports. The public showcase tree was not
edited by this audit. The patch set, canonical file-level module map, and deterministic
audit log are the deliverable; all patches require integrator review before application.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
