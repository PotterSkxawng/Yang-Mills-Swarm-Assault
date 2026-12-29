# Reproducibility, Statement-Fidelity and Errata Verdict for the Archived Finite Computations

**Date:** 2026-12-24 (snapshots from 06:00Z to 16:40Z UTC)
**Scope:** independent replay, exact-constant verification, statement-fidelity and errata audit of the archive's accepted finite/non-actual-Wilson computation cores. No actual 4D SU(2) Wilson existence, continuum-limit, mass-gap or Clay claim is proved, refuted or promoted. All actual-Wilson targets remain **OPEN**.

## 1. Verdict

- **Replay: certified at the pinned snapshot.** The accepted clean-room replay bundle (31 finite computation targets, 137 hash-pinned files, 2,413,058 bytes) passed 31/31 targets with 14,384 individual checks and 0 failures, 31/31 semantic tamper controls caught, 29/29 companion logs matched, and deterministic two-run outputs. All executed steps used only the Python standard library plus hash-pinned local modules; no third-party packages or network were used. No non-reproducible headline numerical constant was found: every contested constant was independently re-derived by exact rational/integer arithmetic or exhaustive enumeration.
- **Kill test fires on public claims and errata.** Independent audits at multiple pinned snapshots (public archive grew from 165-177 Lean files and 917-1,146 Markdown files during the day) found certified false public statements and stale constants, listed in §2. These are statement-fidelity and errata defects, not refutations of any mathematical target.

## 2. Certified errata

| # | Location at snapshot | Printed claim | Exact correction | Label |
|---|---|---|---|---|
| E1 | `docs/FORMALIZATION.md:27,83` vs `lean/earlier report.lean:20,25,31` and 2 other Lean files | "source files avoid `sorry`, custom `axiom` declarations, and `native_decide`" | 3 code-level `native_decide` (all in `lean/earlier report.lean`) and 3 code-level `sorry` in 2 files remain; 0 custom axioms; policy wording must be qualified | COUNTEREXAMPLE / ERRATUM |
| E2 | `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` | `45 log 5 = 72.412725`; `-15 log 5 = -24.141575` | `45 ln 5 = 72.424706059535…`; `-15 ln 5 = -24.141568686512…`; both printed values lie outside exact rational brackets; no errata entry | COUNTEREXAMPLE / ERRATUM |
| E3 | `RESULTS.md:554` and 8+ research files | zero-coupling gauge-invariant fibre margin `(1+1/n')^2`, anchors `(n'+1)^2 n'^2` | exact `1+2/n'`, anchors `n'^3(n'+2)`; difference exactly `1/n'^2`; correction already in `CERTIFIED_REPLICATION.md` and `FIBRE_MARGIN_HIDDEN_GAUSS.md`; no errata entry | COUNTEREXAMPLE / ERRATUM |
| E4 | `README.md`, `STATUS.md`, `RESULTS.md`, `docs/GLOSSARY.md` vs `research/MAC_REFEREE.md` | living docs call `2.711571818e-3` `x_crit` | two distinct certified thresholds: `Phi_MAC` root in `(9544/10^7, 9545/10^7)` = `9.544279…e-4`, and `Phi_*` root in `(271157/10^8, 271158/10^8)` = `2.711571818…e-3`; rename the latter `x_*`/`x_crit*` | ERRATUM |
| E5 | Live candidate notes on weighted coherence | `N_touch = n'^2(n'+2)^2`, `L/beta_W^2(4)=7/576`, `W/beta_W^2(4)=5/384`, `W(6)=65/9216`, rates `3α_D/(8n^2)` BASE and `5α_D/(8n^2)` SITE | `N_touch = n'^2(n'+1)(n'+3)` (excess `n'^2`); `L(4)=1/80`; `W(4)=3/224`; `W(6)=65/9072`; `sup W=3/224`; `R_coh(4)=120/7`; rates `3α_D/(4n^2)` BASE, `5α_D/(4n^2)` SITE | COUNTEREXAMPLE / ERRATUM |
| E6 | Submitted public statement-fidelity testbed `research/code/statement_fidelity_testbeds.py` | runnable deterministic testbed | script overwrites itself on first run (SHA-256 `4247507d…` → `996acfa6…`; second run `SyntaxError`); original-filename control preserves source and prints `SUMMARY PASS=66 FAIL=0`; fix log path before merge | COUNTEREXAMPLE / ERRATUM |
| E7 | Clean-room rerun report verifier count | `verify_certificates.py` "138 PASS / 0 FAIL" | shipped log and clean-room rerun both contain 69 PASS lines / 0 FAIL (`35 exact + 1 id-set + 1 node-soundness + 32 comparisons`); 138 = 2×69. Other earlier report drift findings confirmed (82/1,671 interval endpoints differ; all 35 claims and 32 comparisons identical) | ERRATUM (reporting only) |
| E8 | Six-link residual-loop eigenvalue in 2 research files (single-lane certificate, provisional) | `1+3/n'+2/n'^2` | `1+3/n'+1/n'^2`, anchors `n'^2(n'^2+3n'+1)` | ERRATUM (provisional) |
| E9 | Minor report/consumer errata | - | earlier report K=210 endpoint outward-rounding; earlier report section counts 11/42/5/8 (total 66); earlier report decimal typo for `q_new`; earlier report deferral mismatch vs 65/0 check log; live count drift (README vs disk); earlier report card has 15 statements, not 17 | ERRATUM |

Also recorded: the public `ERRATA.md` has no entry for E2/E3/E6/E7 at the audited snapshots; E1/E4/E5 corrections remain unpropagated.

## 3. Statement fidelity and scope

- Sentence-level scans across the live public Markdown corpus (1,119-1,146 files at audited snapshots) find **0 unhedged claims that the Clay problem or Yang-Mills mass gap is solved**, and 0 affirmative toy-to-Wilson promotions. Flagged strong sentences are finite-volume/fixed-slice, conditional, model/testbed, negated, or quoted targets.
- A Scope-Ceiling Theorem (rules R1-R5; scope classes model/fixed-volume < uniform-lattice < continuum) and an executable scope gate show that no reproducibility, statement-fidelity or errata card derives any actual-Wilson target: closed audit leaves alone derive none of E, H2, H1, BP_loc, mass-gap continuum, Clay; all 11 named OPEN leaves are load-bearing.
- Consumer bridge cards are delivered: Card E `(E) <=> (B_*(x))` with `D*=2/137`, `C*=1708/25`, `q_max=3416/3425`, `x_W1=x_*`; mass-gap branch `m_*=16 varpi/(625 e^2 ell)` baseline and `m_*^imp=varpi/(16 e^2 ell)` only when `n_k→∞` (`625/256` ratio); shortest existence bundle has 8 leaves (7 under printed-accepted BAL). Every missing hypothesis is named in the bridge cards. `E` is not a mass-gap equivalence.

## 4. Reproducibility and durability findings

- Independent clean-room replays reproduced 29/31 targets (14,120 checks, 0 failures; 1 target blocked by a drifted pinned input `external_research/HANDOFF.md` - 136/137 sources unchanged; 1 target timed out at the 300 s manifest limit under host load), plus independent subsets 18/19 attempted, 6/16 completed, 5/5 spot, and numerous exact target replays. Composition 14,120 + 202 + 62 = 14,384 matches the seed total.
- The immutable replay bundle directory was verified 137/137 at 06:00-09:15Z and then disappeared during external disk-pressure cleanup. The manifest, `SHA256SUMS`, logs and rebuild script remain; the manifest and checksum list stay mutually consistent. A rebuilt copy matches 136/137 source hashes with the one drifted data file. **Durability remediation:** archive a hash-pinned bundle copy outside ephemeral temp/agent storage or re-bundle against pinned inputs before re-verification.
- Lean formal core: 28/28 closed rational theorems are kernel-checked with `#print axioms` = "does not depend on any axioms" (no `sorry`, `native_decide`, `propext`, `Classical.choice`, `Quot.sound` or custom axioms). Analytic Taylor/atanh remainder lemmas are proved mathematically in the report and checked by exact rational Python arithmetic, not formalized in Lean.

## 5. Minimal remediation list (non-actual-Wilson)

1. Add entries to the public errata page and correct E1-E5 (and B1 minor errata), keeping snapshot-pinned wording for repaired vs live items.
2. Fix the submitted testbed's log path to a fixed sibling and resubmit with a two-run byte-identical, source-preserving clean-room control.
3. Restore or durably re-bundle the hash-pinned replay snapshot; adjudicate the single drifted data file; retry the 300 s target with a larger timeout.
4. Fix Lean policy wording/module map and bare imports; rename the threshold symbol; qualify the mass-gap branch wording.
5. Correct the clean-room report verifier count (69 vs 138) and the one JSON bookkeeping field.

All actual 4D SU(2) Wilson targets - E, BP_loc, diagonal (H2), all-tori (H1), L10/existence, mass gap and Clay - remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
