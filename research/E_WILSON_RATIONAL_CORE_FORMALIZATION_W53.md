# Finite rational kernel-certificate for the Wall-I defect constants and class-extremum kill test (atom E_WILSON)

**Status label:** PROVED finite/rational core only. The actual-Wilson defect bound `∃ ℓ0, K : D_N(h; ℓ0) ≤ 2/137 ∀ N ≥ K`, the moving principal box, continuum limits, and the mass gap remain OPEN.

## Scope

This note packages the strongest finite/rational statements attached to the open atom `E_WILSON` (actual-Wilson fixed-box Wall-I defect bound and tuned-box transfer) in two independent machine-checkable forms:

1. a self-contained Lean 4 core file (no Mathlib, no `sorry`, no `axiom`, no `native_decide`, no `unsafe`), and
2. an exact-rational certificate with an independent pure-stdlib verifier (no floating-point decision).

No actual-Wilson theorem, no continuum statement, and no Clay target is claimed or promoted.

## Machine-checked statements

### A. Wall-I rational constants and dyadic contraction

Let `D* = s* = 2/137`, `C* = 1708/25`, `q = C* s* = 3416/3425`, `c = 1/8192`.

- `C* s* = q = 3416/3425 < 1`, `1 − q = 9/3425`, `C*⁻¹ q = s*`, and the one-cutoff split `3/274 + 1/274 = 2/137`.
- **Dyadic defect theorem (Lean core, rational):** if `δ : ℕ → ℚ` satisfies `δ_j ≥ 0`, `δ_{j+1} ≤ C* δ_j²`, and `δ_0 ≤ s*`, then for every `j`,
  `δ_j ≤ C*⁻¹ (C* δ_0)^{2^j}`, `δ_j ≤ C*⁻¹ q^{2^j}`, and `δ_j ≤ s*`.
- **Exact dyadic levels (Lean kernel `decide`, zero axioms):**
  `(25/1708) q^{1024} > 1/8192 > (25/1708) q^{2048}`, with witnesses
  `1708 · 3425^{1024} < 25 · 8192 · 3416^{1024}` and `25 · 8192 · 3416^{2048} < 1708 · 3425^{2048}`.
- **Log-gap bracket (exact rational verifier):** `2631195/10^9 < log(3425/3416) < 2631196/10^9`, via the exact series `2 atanh(9/6841)`.
- `δ = e^c − 1` satisfies `1220777/10^10 < δ < 1220778/10^10`.

### B. Class-extremum kill test at `β = 1, L = 1`

With exact Bessel-series enclosures and the proved tail bound `r_n ≤ e^{1/8} 2^{-n}/(n+1)!` (`r_n = I_{n+1}(1)/I_1(1)`):

- `r_1 ∈ (0.24019, 0.24020)` and `r_3 < r_2 < r_1 < 1`.
- For the relaxed class `mI ≤ K ≤ MI` at `β = 1, L = 1`, the class infimum upper exponent satisfies `A_2 < δ` and `A_3 < δ` (as-printed bounds `A_2 < 0.141 δ`, `A_3 < 6·10^{-5} δ`; corrected canonical weights give smaller values), hence the class infimum of `X_T` is `< c` for `T = 2, 3`.
- The opposite class-only inequality fails at the admissible `K = mI`: the low-sector sums `Q_2 = 3r_1² + 6r_1⁴ + 5r_1⁶ ∈ (0.194, 0.195)` and `Q_3 = 3r_1³ + 6r_1⁶ + 5r_1⁹ ∈ (0.042, 0.043)` both exceed `δ`, so `X_T ≥ log(1 + Q_T) > c`.
- **Exact 3×3 rational attainment testbed:** for `D = diag(1, 1/2, 1/3)`, `m = 1/10`, `M = 10`, `T = 2`, the choice `K_* = mI + (M−m)P_0` attains the class lower bound exactly with value `13/360000`; `K = mI` gives ratio `13/36`. The `13/360000` identity is proved both in the Lean core file and by the rational verifier.
- *Erratum note:* the printed `A_2/δ = 0.14033` uses weight `(2n+1)^2` (an overcount); the corrected canonical exponent is about `0.01006093 δ` (gauge) with full-space upper about `0.04679634 δ`. The `< δ` conclusion is unchanged, and both weightings are certified.

### C. Actual-Wilson fixed-box `(1,1,1)` rational window certificates

Using the exact two-sided transfer bound and the low-sector multiplicities `1, 3, 6, 5` on the one-site spatial torus `(1,1,1)`:

- `β = 1, T = 1`: `X_1 > 0.00281196425972 > 23 c`.
- `T = 1`: `X_1 > c` for all `β ∈ [1/5000, 8/5]`, certified by exact rational adaptive bisection (41 nodes; 21 leaves; SHA-256 leaf digest pinned).
- `T = 2`: `X_2 > c` for all `β ∈ [1/30, 12/25]`, certified similarly (39 nodes; 20 leaves; digest pinned).

These are finite fixed-box actual-Wilson statements, not the moving principal box and not the open defect bound `D_N(h; ℓ0) ≤ 2/137`.

## Verification and reproducibility

- Lean core file: `E_WilsonCore.lean`; compiled directly with core Lean 4.37.0-rc2, exit 0; `#print axioms` shows the kernel-`decide` theorems depend on no axioms and the rational-algebra theorems depend only on the standard axioms `propext`, `Classical.choice`, `Quot.sound`.
- Rational certificate: `certificate.json`; independent verifier `verify_certificate.py` (pure Python 3 standard library, exact `Fraction` arithmetic); result `PASS=38 FAIL=0 TOTAL=38`, including 10 corruption controls that are all rejected.
- Pins: SHA-256 hashes of seed reports, Lean anchors, toolchain files and outputs are recorded in `pins.json`. The shared Mathlib cache was absent at audit time, so no Mathlib rebuild was performed; existing Mathlib-dependent anchors were statically scanned clean of `sorry`/`axiom`/`native_decide`/`unsafe`.
- Existing core-only anchor `C12Core.lean` (373 lines, `import Init`) was independently recompiled with core Lean 4.37.0-rc2, exit 0.

## Limits

All results are finite/rational/algebraic or finite-interval analytic certificates. The actual-Wilson atom `E_WILSON`, the moving principal box, continuum existence/uniqueness, the mass gap and Clay remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
