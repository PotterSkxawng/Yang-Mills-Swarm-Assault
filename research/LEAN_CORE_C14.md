# F1 formalization/reproducibility for Campaign C14 (higher chaos, SU(2) character chaos, intermediate laws)

**Role:** Campaign C14, F1 · **Date:** 2026-12-23
**Labels (strict):** `PROVED` (kernel-checked finite rational algebra/arithmetic or exact Python rational identity), `PROVED-CONDITIONAL` (conditional on named analytic/Bessel/measure inputs), `COUNTEREXAMPLE` (explicit rational finite witness), `OPEN` (actual 4D SU(2) Wilson inputs). **Nothing below is a proof about the actual 4D SU(2) Wilson measure.**

---

## 0. Verdict at a glance

1. **Lean 4 kernel core (`PROVED`, 46 theorems, standard axioms only).** `lean/YM/W38_236/Core.lean` compiles under Lean `4.37.0-rc2` with `exit=0`; `AxiomAudit.lean` reports every theorem depends only on `[propext, Classical.choice, Quot.sound]`; no `sorry`, `axiom`, `native_decide`, `implemented_by`, or `extern`; no Mathlib import (only `Init`).
2. **Wilson-rigidity finite algebra formalized (`PROVED`).**
   - For `W_n(r) = (n+1)r_n(r_n−r_{n+2}) − (n+2)r_{n+1}(r_{n−1}−r_{n+1})`, the fixed-parameter recurrence `r_{n−1}−r_{n+1} = c(n+1)r_n` at `n,n+1` forces `W_n(r)=0` (`W_eq_zero_of_steps`, `W_eq_zero_of_recurrence`).
   - Converse: `W_n=0` with `r_n,r_{n+1}≠0` gives `q_{n+1}=q_n` for `q_n=(r_{n−1}−r_{n+1})/((n+1)r_n)` (`qRatio_eq_of_W_eq_zero`, via `rat_div_eq_of_cross`).
   - Exact rational defect corner `r=(1, 6/25, 1/25, 0, 1/25, 0, …)` satisfies `W_n(r)=0` for **all** `n≥1`, certified by the three theorem families `defectCorner_W_one`, `defectCorner_W_even : ∀k, W_{2k+2}=0`, `defectCorner_W_odd : ∀k, W_{2k+3}=0`; `defectCorner_even/odd` identify the alternating tail. The underlying positive singular law `μ=(1/25)ν_c+(24/25)(1+\cos θ)\,dU` (a prior report) is non-Wilson (`r_2=1/25<1`) and refutes unconditional positive-measure rigidity; its positivity/normalization/cosine moments are checked analytically and in `checks.py`.
   - Finite-truncation perturbation at `λ=2` (β=1): `delta6 = (0,1,−4,25,−204,2065,−24984)` satisfies the recurrence at `n=1,…,5` (`delta6_recurrence`); perturbing any `c=2` recurrence sequence by `ε·delta6` gives `W_1=…=W_4=0` (`perturbed_W_zero_up_to_4`), the exact finite-`N` non-Wilson witness algebra (a prior report Theorem 2.4).
3. **SU(2) single-plaquette character chaos formalized (`PROVED`, with a `PROVED-CONDITIONAL` Bessel bridge).**
   - Exact fusion/ballot row table through `k=12` in closed form `c(k,n)=C(k,(k−n)/2)−C(k,(k−n)/2−1)` (`binom`, `fusion`, `fusion_rows`).
   - Even-moment excess over first-character-chaos truncation is positive for `k=2,4,6,8,10,12` under positive character ratios `t_2>0`, `t_{2i}≥0` (`excess2_pos` … `excess12_pos`): `t_2`, `3t_2+t_4`, `9t_2+5t_4+t_6`, `28t_2+20t_4+7t_6+t_8`, `90t_2+75t_4+35t_6+9t_8+t_{10}`, `297t_2+275t_4+154t_6+54t_8+11t_{10}+t_{12}`. Thus first-chaos truncation strictly understates every even moment (a prior report).
   - Polynomial positivity-failure certificate: with `X=χ_{1/2}`, `q(X)=(2−X)^5`, Haar moments `μ_0..μ_6=(1,0,1,0,2,0,5)`, `evalQ = 132`, `evalXQ = −165` (`haar_Q`, `haar_XQ`), so the `D≤1` expectation is `truncQ(t_1)=132−165t_1` (`truncQ_eq`), and `t_1>17/20` implies `truncQ<0` (`truncQ_neg_of_gt`), an exact rational certificate that the first-chaos truncated functional is not a positive measure at β=2.
   - Rational Bessel bounds: `term1`/`term2` recurrences for `I_1(2)`/`I_2(2)`; `term2_first_three : psum term2 3 = 11/16`; `term1_partial_le : ∀N, psum term1 N ≤ 272/171` via the geometric majorant `term1(3+j) ≤ (1/144)(1/20)^j`; conditional bridge `bessel_t1_lower_from_bounds : 11/16≤I_2, 0<I_1≤272/171 ⇒ 17/20 < 2I_2/I_1`. Combined with positivity of Bessel terms (analytic standard step, `PROVED-CONDITIONAL`) this yields `t_1(2)>17/20` and hence `E_{D≤1}[q]<0` at β=2.
4. **Higher-chaos product-Gaussian exact rational fiber certificate (`PROVED` finite arithmetic + `PROVED` exact enumeration in `checks.py`).**
   - Lean formalizes the three-state 4D torus fiber `β=(2,0,0,0)` (`L=4, n=2, M=8, n'=4`): weights `w=(2,4,2)`, `λ_0=(1/2,5/8,1/2)`, `G=8`, `Y_1=72/5`, `Y_2=656/25`, coarse `λ_B=1/2`, `a=2`. The variance numerator `Y_2−Y_1^2/G=8/25` and `delta²=((1/2)/(G·2))(Y_2−Y_1^2/G)=1/100` are kernel-checked (`fiber_values`, `fiber_delta2_certificate`, `fiber_variance_certificate`); the same fiber gives the submaximal `β_fiber=9/10`.
   - `checks.py` independently re-enumerates the full exact product-Gaussian fiber decomposition for `m=1,…,6` and reproduces all rational table entries: `m=2: (β,δ²,ε_D,ℓ)=(15/14,1/100,1/16,1/48)`, `m=3: (29/28,29/3675,1/32,7/384)`, `m=4: (29/28,1/160,1/32,1/64)`, `m=5: (29/28,559/117600,1/32,79/6144)`, `m=6: (29/28,1927/470400,1/32,287/24576)`, cumulative maxima stabilizing at `D=2`; it also reproduces the exact product all-chaos `‖S‖_m`/`ε_{X,m}` formulas for `L=4,n=2` through `m=6`.
5. **Reproducibility.** `python3 checks.py` → `checks.log`: **322 PASS / 0 FAIL** (pure Python stdlib, deterministic; validations include all finite rational tables, exact fusion/ballot equivalence through `k=12`, geometric Bessel majorants and Decimal cross-check, full product-Gaussian fibers `m≤6`, and Lean source/axiom-log hygiene). `compile_core.log` records `exit=0`; `axiom_audit.log` records all 46 theorem lines with only standard axioms.

---

## 1. Lean theorem inventory (all kernel-checked)

- Helpers (12): `rat_div_nonneg`, `rat_div_pos`, `rat_le_div_iff`, `rat_div_le_iff`, `rat_lt_div_iff`, `rat_div_le_div_left`, `rat_div_eq_of_cross`, `rat_mul_ne_zero`, `rat_cast_add_one`, `rat_cast_add_two`, `natCast_nonneg`, `natCast_pos_of_pos`.
- Wilson rigidity (11): `W_eq_zero_of_steps`, `W_eq_zero_of_recurrence`, `qRatio_eq_of_W_eq_zero`, `defectCorner_even`, `defectCorner_odd`, `defectCorner_W_one`, `defectCorner_W_even`, `defectCorner_W_odd`, `delta6_recurrence`, `W_eq_zero_of_perturbation`, `perturbed_W_zero_up_to_4`.
- Character chaos (15): `fusion_rows`; `excess2_pos`, `excess4_pos`, `excess6_pos`, `excess8_pos`, `excess10_pos`, `excess12_pos`; `haar_Q`, `haar_XQ`, `truncQ_eq`, `truncQ_neg_of_gt`; `term1_first_four`, `term2_first_three`, `term1_pos`; geometric/partial-sum/Bessel chain `psum_shift`, `geom_identity`, `pow_nonneg`, `geom_le_inv`, `term1_partial_le`, `bessel_t1_lower_from_bounds` (some counted in next line total).
- Higher-chaos fiber (5): `fiber_values`, `fiber_delta2_certificate`, `fiber_variance_certificate` plus the definitions `fiberG/Y1/Y2`.
- **Audit:** `AxiomAudit.lean` has exactly 46 `#print axioms` lines, all `[propext, Classical.choice, Quot.sound]` (no `sorryAx`, no extra axiom). `compile_core.log`: `exit=0`.

---

## 2. Statement fidelity, scope, and non-claims

- `Core.lean` is pure rational/finite algebra and arithmetic; it does **not** encode measure theory, SU(2) representation theory, Bessel functions, or any 4D lattice estimate. The representation-theoretic meaning of `fusion` as `[χ_0]χ_{n/2}χ_{1/2}^k` and the analytic identity `I_ν(2)=Σ term` are external mathematical inputs; their finite rational consequences are what Lean certifies. Python `checks.py` verifies the ballot/recurrence equivalence through `k=12` and the exact rational Bessel majorant values.
- The Bessel positivity/limit step (`I_1(2)=lim psum term1 N`, `I_2(2)≥psum term2 3`) is classical and labelled `PROVED-CONDITIONAL` where it enters the Lean bridge; the conditional theorem `bessel_t1_lower_from_bounds` itself is `PROVED`.
- The defect corner `r=(1,6/25,1/25,0,…)` is a rational sequence; its realization by the positive singular central measure `(1/25)ν_c+(24/25)(1+\cosθ)dU` is a prior report's proven analytic identity, re-audited in `checks.py` (positivity and cosine moments). It is a single-plaquette counterexample, not a blocked 4D Wilson marginal.
- Product-Gaussian table entries are finite-dimensional rational matrix invariants computed by exact occupation-fiber decomposition; no floating-point eigenvalues enter. The Lean fiber certificate covers `delta²_2=1/100`; the full `m≤6` table is certified in `checks.py`.
- **Consumer bridge:** this package gives a reusable kernel-checked rational core for C14 and adjacent threads (Wilson/invariant `W_n` algebra, character-chaos moment-excess and positivity certificates, Bessel rational bounds, finite product-Gaussian fiber variance certificate). It supplies no actual 4D SU(2) Wilson `(H2)` estimate, no intermediate-law all-`f` bound, and no continuum input; those remain `OPEN`.

---

## 3. Files and reproduction

All under `the working archive`; public-safe files are submitted via `the submission tool --wave the current campaign --slot this report` (integrator owns review/commit/push).

- `lean/YM/W38_236/Core.lean` - 46-theorem self-contained Lean core (`import Init` only).
- `lean/YM/W38_236/AxiomAudit.lean` - `#print axioms` audit source.
- `compile_core.log` - `exit=0`.
- `axiom_audit.log` - 46 standard-axiom lines.
- `checks.py` → `checks.log` - **322 PASS / 0 FAIL** (`python3 checks.py`).
- `REPORT.md` - this report.

Local reproduction (toolchain path used here; any Lean 4.37.0-rc2 binary works):
```sh
cd the working archive
TOOL=$HOME/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin
mkdir -p ../build/YM/W38_236
$TOOL/lean -o ../build/YM/W38_236/Core.olean YM/W38_236/Core.lean
LEAN_PATH=../build $TOOL/lean YM/W38_236/AxiomAudit.lean > ../axiom_audit.log
cd .. && python3 checks.py
```

---

## 4. Exact labels

- `PROVED`: Lean kernel-checked rational core (46 theorems) and exact Python rational identities (322 checks).
- `PROVED-CONDITIONAL`: linkage of the Bessel-series definitions/positivity and SU(2) character meaning to the formal finite core; single-plaquette measure realization of the defect corner.
- `COUNTEREXAMPLE`: rational defect corner `W_n=0` all `n`, non-Wilson `r_2=1/25<1`; positivity failure of the `D≤1` character-chaos functional at β=2 given `t_1(2)>17/20`; first-chaos truncation understating all even moments.
- `OPEN`: actual 4D SU(2) Wilson `(H2)`/intermediate-law all-`f` bounds and any continuum/mass-gap claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
