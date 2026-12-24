# report - Kernel-checked report rational/finite Wick core, axiom audit, and Lean/statement-fidelity CI

**Slot:** report (Campaign C23, Formalization/Reproducibility F1) · **Wave:** report
**Scope:** production Lean 4 file, axiom logs, independent pure-stdlib certificate checks, and read-only public-tree statement-fidelity audit. No `public repository` edits; no external material used.

## 0. Result card

1. **New kernel-checked Lean module `W38RationalCore.lean` (40 theorems, 0 `sorry`, 0 custom `axiom`, Init-only).** Self-contained over Lean core `Rat`/`Nat`/`List` (only `import Init`; no Mathlib). Compiled under toolchain `leanprover/lean4:v4.37.0-rc2`; `AxiomAudit.lean` prints axioms for all 40 theorems: every one depends only on `[propext, Classical.choice, Quot.sound]` (40/40 lines, no `sorryAx`). This formalizes the report finite rational/Wick arithmetic cores, not analytic/log measure-side steps.
2. **report cross-`A` seam counterexample formalized (`COUNTEREXAMPLE` to report/117's `A`-seam orthogonality).** In the finite Wick pairing algebra for `α=(1,1)` on four independent standard normals (`φ_{e,0},φ_{e,1},φ_{f,0},φ_{f,1}`), the module proves
   - `⟨W_{e,+}, W_{e,+}⟩ = 1/4`, `⟨W_{e,+}, W_{e,-}⟩ = -1/4`,
   - `⟨W_{ef,++}, W_{ef,++}⟩ = 3/16`, `⟨W_{ef,++}, W_{ef,-+}⟩ = -1/16`,
   - `⟨W_{e,+}, W_{ef,++}⟩ = +1/8 ≠ 0`, `⟨W_{e,+}, W_{ef,-+}⟩ = -1/8`.
   Hence `A={e} ≠ B={e,f}` has nonzero Dirac-Wick correlation; report/117's sign-Gram proof is invalid and the product-Gaussian sharp constant remains `OPEN` in `[1,2]` (`C=1` unproved; `C=2` and `10/9` already refuted).
3. **report fixed-`T` obstruction arithmetic certified.** `tBlockExcess 6 = 288 = (4/3)·6³ > 6³`, while total transverse-pair `R = 288/7 = (4/21)·6³`; any termwise fixed-`T` sign-Gram bound `R_T ≤ n'^3` fails at `n'=6`.
4. **report/131 threshold certificates formalized.** Exact rational identities:
   `1/8192 − 1/8194 = 1/33562624`, `2/8192 − 1/4097 = 1/16781312`,
   `2x − x²/(1−x)² − 1/4097 = 50311169/1125899856515072 > 0` at `x=1/8192`,
   and `2x − 3x² − 1/4097 = 4093/274945015808 > 0` at `x=1/8192`.
   (The analytic lower bound `g(x) ≥ 2x − x²/(1−x)²` for `e^x−1 ≤ x/(1−x)` and root `x_spec` remain cited from report/131, not formalized.)
5. **report sharp `/4` margin constant and improved tower-log bound formalized; public `YM.W37_377.K1star` `/16` flagged.** Module proves `k1starSharp n0 a = 4 * k1starOld n0 a` for all `n0,a : Rat`, samples `1/8 → 1/2` at `(n0,a)=(2,0)`, exact difference
   `gammaLogOld − gammaLogNew = 4 r K1² (n0−2K1) / (3 n0²(n0−K1))`,
   `gammaLogNew ≤ gammaLogOld` whenever `0<n0`, `0≤K1<n0`, `0≤r`, `2K1≤n0` (equality at `2K1=n0`), and sample `11/9 vs 4/3`. Public `W37_377/Core.lean` still carries `/16`; integrator patch required (not edited here).
6. **report composite KP-budget and cubical-amplitude arithmetic formalized.** For `u=v=9/200` and rational `e` bracket `2717/1000<e<25/9`, module proves `2(9/200)e<1/4` but `(9/200+9/200+(9/200)²)e>1/4` (conditional on rational `e` bracket; boundary counterexample to linear budget). Also `(1/16)^4=1/65536 ≠ 1/16384`, the `2×2×1` box vs naive `16^{-4}` mismatch.
7. **report final rational contradiction formalized.** For `e>27/10`, `(1/4)/e² < 9/175` (via `36(27/10)²=6561/25>175`); the Z7 Fourier/Gauss-sum and log-series portions remain cited from report.
8. **Independent certificate check: `checks.py` → `checks.log` = 237 PASS / 0 FAIL (pure stdlib).** Recomputes all rational identities with `Fraction`, independently evaluates the Wick polynomials via a dict-monomial evaluator, audits all 40 Lean declarations/axioms/imports, and snapshots public-tree fidelity.
9. **Read-only public audit (2026-12-23):** `public repository/lean` has 101 `.lean` files with exactly 3 code `sorry` in 2 declared target files (`ChallengeV02/YMChallengeV02.lean:625`; `report/Target.lean:57,75`); new public Lean candidate makes 102 files if integrated. Stale public anchors still present: `OPEN_PROBLEMS.md` item 8 `R_coh ≤ C n'^2`; `GLOSSARY.md` `R_coh <= C n'^2`; `FORMALIZATION.md` "source files avoid `sorry`" and "101 files"; `TARGET.md` "No Lean challenge exists yet". These are integrator patches; public repository untouched.

## 1. Lean formalization contents

File: `W38RationalCore.lean` (362 lines, 40 theorems, namespace `YM.W38_389`), SHA-256 `e0f1b52f2a4e80150a3eb442cfc06104a687dd4a1a7f2a4510dcf90434f82c63`; compiled olean SHA-256 `5b1452d0844349e5873d23874f1ec01ca18efd33b3e0a84807577376546a796e`.

| Section | Theorems | Content |
|---|---|---|
| 1 | `threshold_gap_8192_8194`, `threshold_gap_4096_4097`, `rank2_psi_margin(_pos)`, `rank2_psi_margin_quadratic(_pos)` | exact report/131 rational threshold identities and positivity |
| 2 | `seamRow_{two,four,six,eight,ten}`, `seamOffsetRow_four`, `rawUnionRow_four`, `seamRow_diff_sixteen_offset`, `rawUnionRow_diff_seamRow`, `rawUnionRow_four_ne_seamRow_four` | closed-link row sum `47,1535,7439,20831,44783`; offset row `65`; refutes raw union `2145` as fixed-cube row sum; exact polynomial differences `72n²−200n+143` and `32n³−144n²+256n−158` |
| 3 | `k1starSharp_eq_four_old`, `k1starOld_sample`, `k1starSharp_sample`, `k1starSharp_four_times_old_sample`, `gammaLogOld_sub_new`, `gammaLogNew_le_old`, `gammaLogNew_eq_old_at_half`, `gammaLogNew_sample`, `gammaLogOld_sample` | report `/4` correction and sharper tower-log bound |
| 4 | `kp_budget_cross` | report composite KP budget crossing arithmetic |
| 5 | `z7_final_rational_inequality` | report final rational inequality |
| 6 | Wick polynomial definitions + `wick_norm_We`, `wick_opposite_We`, `wick_norm_Wef`, `wick_opposite_Wef`, `wick_cross_A_compatible`, `wick_cross_A_incompatible`, `seam_orthogonality_fails` | report finite Wick counterexample |
| 7 | `tBlockExcess_six`, `tBlockExcess_six_eq_four_thirds`, `tBlockExcess_six_exceeds_cube`, `total_pair_excess_six` | fixed-`T` sign-Gram obstruction |
| 8 | `naive_cube_four`, `box_2x2x1_ne_naive` | cubical amplitude arithmetic mismatch |

All proofs are constructive kernel reductions (`simp`/`grind`/`Rat` lemmas); no `native_decide`, no `unsafe`, no `partial`, no `opaque`, no `extern`, no `implemented_by`, no custom axiom. `Compile`: `sh working archive/report/compile_lean.sh` → `compile.log` (exit 0, Lean 4.37.0-rc2, 40 axiom lines). `AxiomAudit.lean` lists `#print axioms` for every theorem; `axiom_audit.log` has 40/40 standard-axiom lines.

**Statement-fidelity limits (explicit):** the file formalizes finite exact rational/Wick algebra only. It does not formalize Gaussian measure construction, `log`/`exp` monotonicity, the analytic envelope `g`/rank theorem, Fourier/Gauss sums, spin-network Haar integrals, or any 4D SU(2) Wilson estimate. The hypotheses `2717/1000<e<25/9` and `e>27/10` are rational brackets of Euler's number supplied as theorem hypotheses; the proofs themselves are exact `Rat` implications.

## 2. Reproducibility and CI artifacts

- `checks.py` → `checks.log`: **237 PASS / 0 FAIL** (exit 0). Sections: A exact `Fraction` recomputation (threshold gaps, rank-2 margins, seam polynomials, `/4` relation, gamma comparison over 108 grid instances, KP crossing, Z7 inequality, T-block/cube arithmetic); B independent dict-monomial Wick evaluator matching all six inner products and general cross-`A` formula; C static Lean audit (banned tokens absent, `import Init` only, 40 unique theorem names, audit covers all 40, log has 40 standard-axiom entries, olean present, pubtree hashes equal); D read-only public snapshot (101 Lean files, 3 `sorry` in 2 files, old `/16`, 4 stale public-doc anchors).
- `compile_lean.sh` → `compile.log`; `make_audit.py` generates `AxiomAudit.lean` from theorem declarations; `pubtree/YM/W38_389/` simulates the public module path `YM.W38_389.W38RationalCore` and holds the compiled olean.
- Public candidate package includes `W38RationalCore.lean` and `AxiomAudit.lean` under `lean/YM/W38_389/`, `checks.py` under `research/`, plus this report.

## 3. Consumer bridge and labels

Consumer consequences: (i) any downstream citation of report/117's `C=1` sign-Gram proof must be withdrawn-report's `1/8` cross-`A` value is now kernel-checked in the finite Wick core; use `C∈[1,2] OPEN` for product-Gaussian, actual Wilson unchanged; (ii) W37_377's `/16` `K1star` should be read as the lossy old constant `k1starOld`, with report's sharp `/4` `k1starSharp = 4*k1starOld`; (iii) report/131 rank-2 rational margins and sharp gaps are certified exact, while analytic root/rank-envelope proofs remain report-level; (iv) public Lean tree counts/sorry declarations and stale doc anchors are recorded as integrator patch items.

**Labels:** all 40 Lean theorems and 237 exact checks = `PROVED` finite rational/Wick algebra (kernel-checked, standard axioms only); report cross-`A` seam orthogonality failure = `COUNTEREXAMPLE` in the finite Wick/model algebra (product-Gaussian `C=1` `OPEN`, actual Wilson `OPEN`); report KP crossing = `COUNTEREXAMPLE` conditional on standard rational `e` bracket; report final arithmetic = `PROVED` finite conditional rational step (full finite-group counterexample cited from report); analytic rank-envelope/log/Fourier/spin-network steps not formalized = `OPEN` at Lean level; actual 4D SU(2) Wilson mass gap = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
