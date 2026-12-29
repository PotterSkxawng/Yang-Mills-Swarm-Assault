# Integrator card

- **Exact claims and labels:**
  1. **Machine-checked scalar coboundary criterion and uniqueness (`PROVED`, Lean 4, rational sequences).** For every `b : Nat -> Rat` and `B : Rat`, a bounded moving primitive `alpha` with `alpha(k+1) - alpha k = b k - B` exists iff the centered partial sums `N |-> sum_{k<N}(b k - B)` are bounded; when `B` and `B'` both satisfy the criterion, `B = B'`. Formalized as `scalar_forward`, `scalar_backward`, `scalar_iff`, `B_unique` in `C12Core.lean`.
  2. **Machine-checked alternating periodic witness and normalization erratum (`PROVED`, Lean 4).** The alternating sequence `b_even = 3/10, b_odd = 4/5` admits the exact bounded moving primitive `alpha_even = 0, alpha_odd = -1/4` with coefficient `B = 11/20` (`alt_step`, `alt_bounded`, `alt_moving_primitive`); with the normalization `alpha_k(0) = 0` at `delta = 0` no coefficient `B` can solve the coboundary for this model (`alt_no_normalized`).
  3. **Machine-checked periodic affine-quadratic primitive (`PROVED`, Lean 4).** For `b_even = 4/5, b_odd = 3/10`, `ell_even = 1/3, ell_odd = -1/2`, `q_even = 1/5, q_odd = -1/7`, `F(delta) = delta/2`, the explicit periodic `a_even(delta) = -delta/9 - (92/525) delta^2`, `a_odd(delta) = 1/4 + (4/9) delta + (52/525) delta^2` satisfies `a_{k+1}(delta/2) - a_k(delta) = b_k + ell_k delta + q_k delta^2 - 11/20` for all `k : Nat, delta : Rat` (`per_coboundary`).
  4. **Machine-checked saturated transient core (`PROVED`, Lean 4).** For `delta_k = -2 * (1/2)^k` (equivalently `-2^(1-k)` as `c_k - B_L`), `delta_{k+1} = delta_k/2`, `sum_{k<N} delta_k = -4 (1 - 2^(-N))`, the centered partial sums are bounded strictly by `4`, `a(delta) = -2 delta` is an exact stationary primitive, and the full-orbit minimax value is `1` (every rational `B` has a finite `k` with `|delta_k - B| >= 1`, attained at `B = -1`) (`sat_step`, `sat_psum`, `sat_bounded`, `sat_primitive`, `sat_minimax_lower`, `sat_minimax_attained`).
  5. **Exact rational certificate (`CERTIFIED EXACT`, pure stdlib).** `certify.py` independently checks the above identities on deterministic grids (`checks.log`: 24 PASS / 0 FAIL), including the finite-prefix minimax formula `1 - 2^(-m)` and the corrected `k<=2` value `3/4`, the extremal Abel equality for `N = 2..24`, harmonic and block-drift examples, and three corruption controls that are all rejected.
  6. **Boundary errata carried explicitly (`ERRATUM`).** The printed linear-orbit transient clause `(T)` is replaced by the exact-orbit clause `c_k(F^{circ k} delta_0) = B` (or `delta_0 = 0`); the finite-prefix minimax at `k<=2` is `3/4` (full `sup` including the limit is `1`); the Jordan tail is not cited as a failure witness.
  7. **Actual 4D SU(2) Wilson status (`OPEN`).** `(SI+)`, `(SI+)_as^32`, bounded moving coboundary for actual Wilson, the scalar sequence `b_k^0 = c_{2,k}^0(R_*^G)`, `B_eff <= B_L`/`= B_L`, literal `(E1)`, and mass gap remain `OPEN`; no model-class statement is promoted to a Wilson theorem or counterexample.
- **Scope:** rational scalar difference equations and exact low-dimensional/model-class witnesses only; core Lean 4 formalization with no Mathlib import.
- **Constants:** alternating `(3/10, 4/5, B = 11/20, alpha = (0, -1/4))`; periodic affine-quadratic `(4/5, 3/10; ell = 1/3, -1/2; q = 1/5, -1/7; B = 11/20; a_even, a_odd as above)`; saturated offsets `-2^(1-k)`, partial sums `-4(1-2^(-N)) < 4`, full-orbit minimax `1`, prefix radius `1-2^(-m)` with `k<=2: 3/4`; Abel extremal constant `2M` attained by `eps_0 = -M, eps_{N-1} = 2M`.
- **Files:** `C12Core.lean` (Lean 4 source); `audit_lean.py` and `lean_audit.log` (source scan, compile, `#print axioms` audit: 8 PASS / 0 FAIL); `certify.py` and `checks.log` (exact rational certificate: 24 PASS / 0 FAIL); `STATEMENT_FIDELITY.md` (declaration-by-declaration fidelity table and errata); `REPORT.md`.
- **One-line public summary:** A machine-checked rational core and exact certificates for the C12 scalar moving-coboundary criterion, periodic affine-quadratic normal-form witnesses, normalization erratum, and saturated transient minimax, with actual Wilson inputs left open.
- **Opening exploited:** The C17/C12 seed reports supply the exact scalar-reduction criterion, the repaired moving-coboundary theorem, the alternating and periodic quadratic witnesses, the saturated transient model, the sharp Abel lemma, and the normalization erratum, but no machine-checked proof of this rational core; this lane selects the strongest finite/rational/algebraic statements and formalizes them.
- **Ledger item moved:** C12-L5 primary: normalization/sign/errata and minimal-lemma rational core moved from paper/prose status to `PROVED` in Lean 4 plus `CERTIFIED EXACT` rational checks. Cross-support: C12-L1 (scalar bounded-partial-sum criterion and uniqueness), C12-L2 (exact moving-coordinate/stationary primitive algebra and bounded partial sums), C12-L7 (exact alternating and saturated model separators). Actual-Wilson C12-L1/L2/L5/L7 inputs remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger status change

**Opening exploited.** The seed corpus reduces the L10 step-homogeneity problem to exact difference-equation and scalar algebra: a bounded moving primitive exists iff centered scalar partial sums are bounded (C17/C12 Theorem 1 and Theorem A); the normalization `a_k(0)=0` must be dropped (periodic rescue `alpha_odd = -1/4`); the saturated model `R_{k+1}=R_k/2+1`, `R_0=0`, `R_*=2`, `c_2(R)=B_L-2+R` has exact offsets `-2^(1-k)`, partial sums `-4(1-2^(-N))`, minimax `1`, and stationary primitive `-2 delta`; the periodic state-dependent example has explicit rational `a_even`, `a_odd`; and the sharp Abel bound is `2M/v_{N-1}-M/v_0`. None of this core was machine-checked in Lean, and a machine-checkable bridge was missing between the paper statements and the exact witness arithmetic.

**Result.** `C12Core.lean` compiles with core Lean 4 (`exit 0`, zero warnings) and proves the scalar iff criterion and uniqueness (`scalar_iff`, `B_unique`), the alternating witness and normalization obstruction (`alt_step`, `alt_bounded`, `alt_moving_primitive`, `alt_no_normalized`), the exact periodic affine-quadratic primitive (`per_coboundary`), and the saturated transient orbit/partial sums/primitive/minimax (`sat_step`, `sat_psum`, `sat_bounded`, `sat_primitive`, `sat_minimax_lower`, `sat_minimax_attained`). `audit_lean.py` confirms zero forbidden source constructs (`sorry`, `admit`, `axiom`, `opaque`, `native_decide`, `unsafe`) and that every exported theorem depends only on the standard kernel axioms `propext`, `Classical.choice`, `Quot.sound`. `certify.py` independently re-checks the exact rational identities and witnesses plus prefix-minimax and Abel certificates with corruption controls (`24 PASS / 0 FAIL`).

**Ledger status change.** C12-L5 moves from open prose/errata status to a machine-checked rational core (`PROVED` in Lean 4 + `CERTIFIED EXACT` arithmetic) with the corrected transient/orbit clause and prefix-minimax table explicitly recorded; C12-L1/L2/L7 gain exact machine-checked scalar/periodic/saturated cores. Actual-Wilson inputs are untouched and remain `OPEN`.

## 2. Lean formalization (`C12Core.lean`)

The file imports only `Init` and works over `Nat` and `Rat`. `psum f N` is defined recursively by `psum f 0 = 0`, `psum f (n+1) = psum f n + f n`; `Bounded f` means `exists C : Rat, 0 <= C` and `forall k, -C <= f k <= C`.

1. **Finite-sum algebra.** `psum_add`, `psum_const` (`psum (fun _ => c) N = N*c`) and `telescope` (`psum (fun k => a(k+1)-a k) N = a N - a 0`) are proved by induction on `N`.
2. **Scalar criterion (`scalar_forward`, `scalar_backward`, `scalar_iff`).** If `alpha` is bounded by `C` and `alpha(k+1)-alpha k = b k - B`, then `psum (b-B) N = alpha N - alpha 0`, bounded by `2C`. Conversely, if `psum (b-B)` is bounded by `C`, then `alpha k := psum (b-B) k` satisfies the step and is bounded by `C`. This is the exact rational content of the scalar reduction and the constant-coordinate equation of the affine-quadratic classification.
3. **Uniqueness (`B_unique_aux`, `B_unique`).** If `0 < Y-X` and both centered partial sums are bounded by `M, M'`, then `N*(Y-X) <= M+M'` for all `N : Nat`, i.e. `N <= (M+M')*(Y-X)^{-1}`; `exists_nat_gt_rat` (proved from `Rat.ceil`) provides a larger natural, a contradiction. Symmetry gives uniqueness.
4. **Alternating witness and erratum (`bAlt`, `alphaAlt`, `alt_step`, `alt_bounded`, `alt_no_normalized`).** `bAlt k` is `6` on even `k` and `16` on odd `k` (scaled by `20`); `alphaAlt k` is `0` on even `k` and `-5` on odd `k`; parity splitting proves `alphaAlt(k+1)-alphaAlt k = bAlt k - 11`, and `|alphaAlt| <= 5` uniformly. `alt_no_normalized` proves no `B` equals `bAlt k` for both `k=0,1`; at `delta=0` with `a_k(0)=0` and `F(0)=0`, the coboundary would force exactly that.
5. **Periodic affine-quadratic witness (`per_coboundary`).** With `aPer` as in the Integrator card, parity splitting and rational polynomial normalization prove the exact coboundary for all `k` and `d`. The linear and quadratic coefficients satisfy `(1/2) beta_{k+1} - beta_k = ell_k` and `(1/4) gamma_{k+1} - gamma_k = q_k`; the scalar partial sums alternate between `0` and `1/4`.
6. **Saturated model (`delta`, `sat_step`, `sat_psum`, `half_pow_bounds`, `sat_bounded`).** `delta k := -2 * (1/2)^k`; `delta 0 = -2`; `delta(k+1) = delta k / 2`; induction gives `psum delta N = -4 * (1 - (1/2)^N)`; `0 <= (1/2)^N <= 1` gives `-4 <= psum delta N <= 4` (strictly `< 4` for `N>=1` in `certify.py`). `satA d := -2*d` satisfies `satA(d/2)-satA d = d`.
7. **Minimax (`sat_minimax_upper`, `sat_minimax_attained`, `sat_minimax_lower`).** `delta k` lies in `[-2,0]`, so `|delta k - (-1)| <= 1` and `delta 0 - (-1) = -1` attains `1` at `B = -1`. For arbitrary `B : Rat`: if `B >= 0`, `k=0` gives `|-2-B| = 2+B >= 2`; if `-B <= 1` (i.e. `B >= -1`), `k=0` gives `|-2-B| = 2+B >= 1`; if `-B >= 3`, `k=0` gives `|-2-B| = -B-2 >= 1`; in the remaining case `1 < -B < 3`, `exists_delta_small ((-B)-1)` (proved from the Archimedean lemma and `(1/2)^N * (N+1) <= 1`) yields `k` with `delta k >= 1+B`, hence `delta k - B >= 1`. Thus every rational `B` is separated by at least `1` from some finite offset.

## 3. Axiom, sorry, and source audit

`audit_lean.py` strips comments and strings, scans for forbidden source constructs (0 hits), verifies all 27 exported declarations are present, generates `C12CoreAudit.lean` with `#print axioms` for every exported declaration, and compiles both the generated audit file and the untampered source with the pinned Lean 4 core binary.

```
PASS source_forbidden_tokens (count=0 [])
PASS all_exported_declared (missing=[])
PASS lean_audit_compile_rc0 (rc=0)
PASS axioms_all_standard (bad=[])
PASS all_theorems_axiom_printed (missing=[])
PASS no_sorryAx_in_output (clean)
PASS lean_source_compile_rc0 (rc=0)
PASS lean_source_no_warnings (clean)
SUMMARY PASS=8 FAIL=0 TOTAL=8
```

Every `#print axioms` line in `lean_audit.log` lists only `[propext, Classical.choice, Quot.sound]`; no `sorryAx`, `Lean.ofReduceBool`, or project-specific axiom appears. The source itself contains zero `sorry`, `admit`, `axiom`, `opaque`, `native_decide`, or `unsafe` tokens in code.

## 4. Exact rational certificate (`certify.py`)

`certify.py` is pure Python 3 stdlib (`fractions.Fraction`), deterministic, reads no files, and exits nonzero on any failed check. Its 24 checks (`checks.log`: `SUMMARY PASS=24 FAIL=0 TOTAL=24`) cover: alternating coboundary for `k<400` and `max|S_N|=1/4`; periodic affine-quadratic coboundary on `k<60` and a rational `delta` grid; exact linear/quadratic recurrences; scalar partial sums; saturated recurrence for `k<200`, partial-sum formula for `N<=120`, strict `< 4` bound, primitive; minimax lower on a rational `B` grid, attainment at `B=-1`, prefix formula `1-2^(-m)` for `m<=14`, and the corrected `k<=2` radius `3/4`; Abel extremal equality for `N=2..24` and sampled bounded-primitive inequalities; harmonic `H_128 > 4` and block-drift partial sums `[4, -4, 12, -20, 44]`; and corruption controls (mutated periodic coefficient `92/525 -> 93/525`, mutated partial-sum constant `-4 -> -5`, and wrong mean `1/2`) all rejected.

## 5. Statement fidelity and scope

`STATEMENT_FIDELITY.md` maps every Lean declaration to its seed statement and records fidelity status. The formalized core is faithful to the exact scalar criterion, uniqueness, alternating witness, normalization erratum, periodic affine-quadratic witness, and saturated transient statements. Deliberate boundaries: (i) the full Banach-space Lipschitz moving primitive and the general infinite backward-orbit series are paper-level theorems, not Lean-formalized here; the periodic instance is machine-checked exactly; (ii) the Abel inequality is certified exactly on finite ranges rather than proved as a general Lean induction; (iii) the moving-CFN constant `C_v` algebra belongs to the parallel computation lane and is not duplicated; (iv) the corrected transient clause `(T_corr)` and the prefix-minimax correction `k<=2: 3/4` are recorded as errata (the full-orbit Lean minimax statement is `1`, consistent with the limit-inclusive seed statement). All actual 4D SU(2) Wilson targets remain `OPEN`.

## 6. Reproducibility

Files are self-contained in this lane (`C12Core.lean`, `audit_lean.py`, `certify.py`, `checks.log`, `lean_audit.log`, `STATEMENT_FIDELITY.md`, `REPORT.md`). Re-run `audit_lean.py` to regenerate `C12CoreAudit.lean` and `lean_audit.log` (pinned Lean toolchain, core-only compile, rc 0) and `certify.py` to regenerate `checks.log` (24/0). The Lean source is also copied to the public `lean/YM/report/C12Core.lean` path in the submission package.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
