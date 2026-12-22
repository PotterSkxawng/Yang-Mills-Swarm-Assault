# report LEAN_REPORT - SDPI Gram reduction, leakage/X_avg scalar algebra, worst-case RP block

**Module:** `lean/YM/report/SDPIGram.lean` (standalone, zero-import beyond Lean core `Init`)
**Date:** 2026-12-22 IST · **Work/report dir:** `[internal archive]`

---

## 1. Compile and axiom status

- **Command:** `lake env lean YM/report/SDPIGram.lean` (single-file compile from `lean/`).
- **Status:** **PASS**, `compile_exit=0` (`checks.log`); only non-semantic unused-variable linter warnings.
- **Imports:** `import Init` only. No `Mathlib`, no `YM.*`, no `sorry`, no `axiom`, no `native_decide` (`checks.log` forbidden-token scan: none).
- **Axiom audit:** `#print axioms` on all 27 main declarations in `axioms.log` reports only
  `[propext, Classical.choice, Quot.sound]` (Lean's standard axioms).
- **Environment note:** The shared Mathlib olean directory `.lake/packages/mathlib/.lake/build/lib/lean`
  is **absent** in this workspace (and was periodically wiped during the session). The existing
  Mathlib-importing `lean/YM/report/*.lean` files (`OperatorCore`, `SplitTheorem`, `Constants`, `Main`)
  and the earlier `YM/report` files therefore cannot be compiled here; `report` deliberately avoids
  Mathlib and type-checks using only the Lean toolchain core.
- **Source inspection:** read `research/SDPI_GRAM_CLOSE.md`, `M1_BETA_PROOF.md`,
  `M2_LEAKAGE_PROOF.md`, `XAVG_RP.md`, `SDPI_VERIFY.md`, and inspected `lean/YM/report/*` and
  `lean/YM/report/*` (Hilbert-space `(X_avg)`/split theorem files).

## 2. What is formalized in `YM.report.SDPIGram`

All statements are over Lean core `Rat` (equivalently exact finite rational (`Fraction`) block algebra,
matching the exact-arithmetic calibration used in report/report).

### 2.1 Gram reduction and worst-case 2x2 block algebra (report)
- `qform`, `PSD2`, `psd2_iff`: symmetric 2x2 quadratic form and exact criterion
  `PSD2 A C D ↔ 0 ≤ A ∧ 0 ≤ D ∧ C² ≤ A D`.
- `Block2` with `S = A - C²/D`, `det`, `alpha = A/(D S)`, `beta0 = Bc/A`,
  `kappa = C²/(A D)`, `beta = Bc/S`, `deltaSq = Bc C²/(D² S²)`,
  `gramPSD`, `gramMargins`.
- `beta_eq`: `beta = beta0 / (1 - kappa)`.
- `deltaSq_eq_alpha_beta_kappa`: `deltaSq = alpha * beta * kappa`.
- `deltaSq_le_reduction`: `deltaSq ≤ alpha * beta * kappa / (1 - kappa)`.
- `beta0_le_beta`, `inv_D_le_alpha`: monotonicity needed for the margin criterion.
- `gram_margin_det_identity` and **`gramPSD_iff_margins`**:
  `[[A - Bc/CB, C], [C, D - 1/CA]] ≥ 0` iff
  `alpha ≤ CA`, `beta ≤ CB`, `deltaSq ≤ (CA - alpha)(CB - beta)`.
- `ratio_bound` and **`conditional_gram_closure`** (report Prop. 3):
  under `alpha ≤ CA0 - m`, `beta0 ≤ 1 + K0/n`, `kappa ≤ K1/n`,
  `0 < n`, `2K1 ≤ n`, `K0 + 2K1 ≤ n`, Gram holds with
  `CB = 1 + (K0 + 2 K1 + 4 CA0 K1 / m)/n`.
- `calibration_family`: `(A,C,D,Bc) = (5,1,3,2)` gives
  `S=14/3`, `beta0=2/5`, `kappa=1/15`, `beta=3/7`, `alpha=5/14`, `deltaSq=1/98`;
  `calibration_gram`: same block satisfies Gram at `CA=1, CB=2`.

### 2.2 M2 leakage/coherence scalar reductions (report)
- `contraction_single`: `0 ≤ m ≤ 1, r ≥ 0 ⇒ m(1-m)r ≤ (1-m)r`
  (scalar form of `M_x(I-M_x) ≤ I-M_x`).
- `m2_leakage_bound_basic`: from `sumWx ≤ n4 A` and `sumNorm ≤ Rcoh sumWx`,
  `alpha (sumNorm/(n4 n4))/A ≤ alpha Rcoh / n4` (`n4 = n'^4`).
- `m2_leakage_bound_refined`: with `sumWx ≤ rho2 n4 A`,
  `alpha (sumNorm/(n4 n4))/A ≤ alpha rho2 Rcoh / n4`.
- `m2_conditional_coherence`: `Rcoh ≤ C n2` gives
  `alpha rho2 Rcoh/(n2 n2) ≤ alpha rho2 C/n2` (C2 ⇒ `M2` shape).

### 2.3 X_avg / boundary / p=1 obstruction (report)
- `xavg_of_BL_BP`: exact rational implication `(BL)+(BP_f) ⇒ (X_avg)` with
  `ε_X = C∂/(ϖ n')`.
- `boundary_T_count`: `2 n'^3(n'-1) - n'^3(n'-2) = n'^4`;
  `boundary_cut_count`: cut translates `= 2 n'^3`.
- `iid_first_chaos_epsilon`: `(2 · 1/4)/((n'+1)·1/2) = 1/(n'+1)`.
- `iid_nsquare_eps_identity`: `n'^2 ε_X = n' - 1 + 1/(n'+1)`;
  `iid_nsquare_eps_ge`: `n' - 1 ≤ n'^2 ε_X`;
  `iid_p2_unbounded`: for every rational `B ≥ 0` some `n ≥ 0` has
  `n^2 ε_X > B` (refutes uniform p=2 for ε_X = 1/(n+1)).

### 2.4 Worst-case reflection-positive Gaussian block algebra (report §3)
- `rpR`, `rpA`, `rpCsq`, `rpD`, `rpKappa`, `rpTrial`.
- `rp_kappa_formula`: `kappa = (1-r)^2/((1+r)(5+r))`.
- `rp_r_1_16`: `r = 1/46`; `rp_kappa_1_16`: `kappa = 675/3619`;
  `rp_kappa_1_16_pos`: `675/3619 > 0`.
- `rp_block_pos_1_16`: at `rho=1/16`, `A>0`, `D>0`, `Csq < A*D`.
- `rp_trial_1_16`: trial ratio `= 1472/1457`; `rp_trial_gt_one`: `> 1`.
- `rp_cov_psd`: 2x2 covariance block `[[2,1],[1,2]]` quadratic form is nonnegative.

## 3. Scope and honest limitations

- This formalizes the **abstract rational block/algebraic core** of report/report/report; it does **not**
  formalize the measure-theoretic SU(2) Wilson estimates, stochastic M1/M2 positivity, or any
  `(H2)`-closure/unconditional diagonal theorem. The source gaps `(M1)-(M4)` remain open exactly as
  recorded in `SDPI_GRAM_CLOSE.md`.
- Higher-dimensional Hilbert-space operator identity versions of the X_avg core are the subject of
  `lean/YM/report/OperatorCore.lean` and siblings; they require Mathlib and could not be compile-checked
  in this environment after the shared Mathlib oleans disappeared.
- `checks.py` independently re-verifies the exact rational instances with Python `Fraction`
  (calibration, Gram margin, conditional closure, RP `675/3619` and `1472/1457`, boundary counts,
  iid `1/(n'+1)` identity, p=2 unboundedness). Output: `checks.log` (all pass).

## 4. Files
- `lean/YM/report/SDPIGram.lean` - standalone Lean module (all declarations).
- `[internal archive]` - this report.
- `[internal archive]`, `checks.py`, `checks.log` - compile/forbidden-token/rational checks.
- `[internal archive]` - `#print axioms` audit (standard axioms only).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
