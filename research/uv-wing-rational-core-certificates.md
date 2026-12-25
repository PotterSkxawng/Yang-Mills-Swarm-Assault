# A kernel-checked rational core for UV-wing covariance barriers: exact tilted-parity gap, parity boundary, and Gaussian sharpness certificates

## Integrator card

- **Claims / labels.**
  1. **Symbolic tilted-parity spectral gap and bounded-density barrier core (2-bit finite model)** - `PROVED` (kernel-checked in Lean 4 and independently certified in exact rational arithmetic). For `w(x_1,x_2) = (1 + e x_1x_2)/4` on `{±1}²` with `0 <= e <= 1`, the singleton-cube resampling sum `Q = E_1` and variance `V = Var` satisfy (with `Q16 = 16 E_1`, `V16 = 16 Var`):
     `Q16 - (1-e) V16 = 4e(1-e)(fpm-fmp)^2 + (1+e)(1-e^2)(fpp+fmm-fpm-fmp)^2 >= 0`.
     Hence `E_1(f) >= (1-e) Var(f)` for every function `f`, and in particular `E_1(f) >= ((1-e)/(1+e)) Var(f)`. The witness `f = x_1+x_2` attains `E_1/Var = 1-e`, so the infimum is exactly `lambda_1 = 1-e`. For `0<e<1` this is strictly above the density-ratio bound `a/b = (1-e)/(1+e)` with gap `e(1-e)/(1+e)`. This formalizes the exact finite core of the bounded-density barrier boundary and confirms the published erratum against the alternative formula `(3 - sqrt(1+8e^2))/2` (which at `e=1/2` is `0.63397...`, exceeding the exact value `1/2`).
  2. **3-bit even-parity boundary counterexample** - `PROVED` (exact finite enumeration, kernel-checked). Uniform on `{x in {±1}^3 : x_1 x_2 x_3 = 1}`: all means are zero, covariance is `I_3`, and each coordinate is uniquely determined by the other two. With singleton cubes `E_1(X_1) = 0 < Var(X_1) = 1`. Abstract boundary model only.
  3. **Gaussian sharpness and all-chaos finite kernel** - `PROVED` (formalized finite algebraic identities). The scalar tensor-power inequality `q/k <= 1_{q>=1}` for `1<=k`, `0<=q<=k`; the sharpness identity `N/(3N-2) - 1/3 = 2/(3(3N-2)) > 0` for every `N>=1`; the exact `N=4` integer-matrix inverse certificate `A4s*C4s = 12 I_4` (`C=I+(1/2)J`, `m=1`, `M=3`) with scaled bound `var4s <= en4s` and equality at `u=(1/2,1/2,1/2,1/2)`. The full infinite-dimensional Gaussian all-chaos theorem remains a paper proof; only its finite algebraic kernel is formalized.
  4. **Smooth hidden-mode residual core** - `PROVED` (formalized polynomial identity and ratio bound). `X_1-X_2X_3 = Z_1-Y_2Z_3-Y_3Z_2-Z_2Z_3` when `Y_1=Y_2Y_3`; exact ratio samples `13/20`, `301/10100`; and `(3e^2+e^4)/(1+e^2) < 1` for `0<=e<=1/2`. The Gaussian moment evaluation in the source remains analytic (not formalized).
  5. **Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`** remains **`OPEN`**. No claim in this report is a Wilson theorem, a Wilson counterexample, or a Clay-level mass-gap result.
- **Scope.** Finite rational/algebraic cores over `Q` for model classes (`{±1}²` tilted parity, `{±1}³` even-parity boundary, rank-one Gaussian sharpness at `N=4` and symbolic `N`, smooth-mixture residual algebra). No actual-Wilson statement and no general finite-product density-ratio theorem is formalized.
- **Constants.** `Q16 = 16 E_1`; `V16 = 16 Var`; gap identity coefficients `4e(1-e)` and `(1+e)(1-e^2)`; `a/b=(1-e)/(1+e)`; `lambda_1=1-e`; `V16(2,0,0,-2)=32(1+e)`; sharpness `N/(3N-2)`, excess `2/(3(3N-2))`; `N=4` values `2/5`, `K_i=6/5`; smooth ratios `13/20`, `301/10100`; `3e^2+e^4 < 1+e^2` on `[0,1/2]`.
- **Files.** `REPORT.md`, `AUDIT.md`, `CLAIM.md`, `lean/UVWingCore.lean`, `lean/compile.log`, `certificate.py`, `certificate.log`, `certificate.json`. Reproduce: in the pinned Lean workspace run `lake env lean <path>/lean/UVWingCore.lean` (exit 0; diagnostics in `lean/compile.log`); then `python3 certificate.py` (exit 0, all checks PASS, corruptions rejected).
- **One-line public summary.** A self-contained Lean 4 development and exact rational certificate formalize the finite algebraic cores of UV-wing covariance barriers: the tilted-parity gap `lambda_1=1-e` with witness and strict gap over `a/b`, the 3-bit even-parity covariance-identity boundary, Gaussian sharpness `N/(3N-2)`, and smooth hidden-mode residual identities, with no `sorry` and no custom axioms.
- **Opening exploited -> result -> ledger change.** The previous-wave Gaussian all-chaos barrier, bounded-density barrier, parity boundary, smooth hidden-mode counterexample, and exact tilted-parity `lambda_1=1-e` computations (together with an unfinished prior prototype) -> a complete kernel-checked Lean 4 rational core plus independent exact certificate and axiom/statement-fidelity audit -> moves the rational/finite core of the barrier/counterexample ledger items from an unfinished sketch to a `PROVED` machine-checked artifact (model-class scope); actual-Wilson status is unchanged at `OPEN`.

## 1. Formalized Lean 4 development

All theorems are in `lean/UVWingCore.lean`, using only `import Init` under the pinned toolchain `leanprover/lean4:v4.37.0-rc2`. Compilation exits `0` with no `sorry` and no custom axioms.

### 1.1 Tilted-parity 2-bit model (`Q16`, `V16`, symbolic `e`)

For `f : {±1}² -> Q` write `(fpp,fpm,fmp,fmm)` for its values. On the tilted-parity measure `w(x_1,x_2)=(1+e x_1x_2)/4` (`0<=e<=1`), we work with the exact scalings

```
Q16 e fpp fpm fmp fmm = 2(1-e²)[(fpp-fmp)² + (fpm-fmm)² + (fpp-fpm)² + (fmp-fmm)²] = 16 E_1(f),
V16 e fpp fpm fmp fmm = 4[(1+e)(fpp²+fmm²) + (1-e)(fpm²+fmp²)]
                          - [(1+e)(fpp+fmm) + (1-e)(fpm+fmp)]² = 16 Var(f).
```

Kernel-checked theorems:

- `V16_sos`: `V16 = (1-e²)(fpp+fmm-fpm-fmp)² + 2(1+e)(fpp-fmm)² + 2(1-e)(fpm-fmp)²`.
- `V16_nonneg`, `tilted_parity_identity`:
  `Q16 - (1-e) V16 = 4e(1-e)(fpm-fmp)² + (1+e)(1-e²)(fpp+fmm-fpm-fmp)²`.
- `tilted_parity_ge`: `(1-e) V16 <= Q16`, i.e. `E_1(f) >= (1-e) Var(f)` for all `f` (with equality on constants and on the witness).
- `tilted_ab_ge`: `((1-e)/(1+e)) V16 <= Q16` for `0<=e<=1`.
- `tilted_witness_eq`, `tilted_witness_pos`, `tilted_ratio_eq`: for `f=(2,0,0,-2)=x_1+x_2`, `Q16=(1-e)V16`, `V16=32(1+e)>0`, and `Q16/V16 = 1-e`.
- `tilted_witness_gap`: for `0<e<1`, `((1-e)/(1+e)) V16 < Q16` at the witness, with exact gap `(e(1-e)/(1+e)) V16 > 0`.

Thus the infimum `lambda_1` over nonconstant functions on the 2-bit tilted-parity model is exactly `1-e`, attained by `x_1+x_2`, and the density-ratio bound `a/b=(1-e)/(1+e)` is strictly non-sharp for every `e in (0,1)`.

### 1.2 3-bit even-parity boundary

`parityStates3 = [(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)]`. Exact sums certify mean zero (`parity_mean_x1`), variance one (`parity_var_x1`), covariance zero (`parity_cov_12`), and `parity_fiber_unique`: every coordinate is uniquely determined by the other two (`by decide`, no axioms). Hence the covariance is `I_3` while singleton-cube resampling gives `E_1(X_1)=0 < Var(X_1)=1`.

### 1.3 Gaussian finite kernel and sharpness

- `tensor_scalar`: `(q : Rat)/(k : Rat) <= (if q = 0 then 0 else 1)` for `1<=k`, `0<=q<=k` (the scalar eigenvalue inequality behind the all-chaos tensor-power lemma).
- `sharpness_identity`: `N/(3N-2) - 1/3 = 2/(3(3N-2))` for `N>=1`; `sharpness_pos`: `1/3 < N/(3N-2)`.
- `A4s_mul_C4s`: integer-scaled `N=4` matrices `A4s*C4s = 12 I_4` (so `A4*C4 = I_4` for `C=I+(1/2)J` and its precision `A=I-(1/6)J`).
- `n4_scaled_identity`, `n4_scaled_ge`, `n4_scaled_at_u`: scaled forms `en4s=5 E_1`, `var4s=2 Var` satisfy `var4s <= en4s` with equality at `u=(1/2,1/2,1/2,1/2)` (i.e. `E_1/Var = 2/5` at `N=4`).

### 1.4 Smooth hidden-mode residual

- `residual_identity`: if `y1=y2*y3`, then `(y1+z1)-(y2+z2)(y3+z3) = z1-y2 z3-y3 z2-z2 z3`.
- Exact ratio sample identities at `e=1/2` (`13/20`) and `e=1/10` (`301/10100`).
- `smooth_ratio_lt_one`: for `0<=e<=1/2`, `3e^2+e^4 < 1+e^2`.

## 2. Independent exact rational certificate

`certificate.py` (pure Python 3 stdlib, exact `Fraction` arithmetic) independently checks:

- the tensor scalar table for `k=1..8`, `q=0..k` (44 rows);
- the 5-variable polynomial identity for the corrected tilted-parity gap, its factor sign forms on `[0,1]`, the witness identity `Q16=(1-e)V16`, `V16=32(1+e)`, and the gap numerator `e-e^2`;
- exact LDL^T PSD certificates for `Q-(1-e)C` and `Q-((1-e)/(1+e))C` at `e in {0,1/4,1/2,3/4,1}` and direct expectation enumeration of `E_1/Var` for the witness;
- confirmation that the disputed formula `(3-sqrt(1+8e^2))/2` equals `0.63397459621556135323627682924706... > 0.5` at `e=1/2`;
- the 3-bit even-parity means, covariance matrix, fiber uniqueness, and `E_1(X_1)=0 < Var(X_1)=1`;
- rank-one Gaussian inverse identities for `N=4,8,16`, exact ratios `N/(3N-2)` for `N=4,8,16,32,1024`, the `N=4` SOS identity and LDL^T of `Q-(2/5)C`;
- the smooth residual polynomial identity, sample ratios, and the bound `3e^2+e^4 < 1+e^2` on `[0,1/2]`;
- four deliberate corruptions (flipped gap sign, nonzero parity covariance, wrong sharpness ratio, wrong SOS coefficient), all rejected.

The script emits `certificate.json` including the SHA-256 of the Lean source and per-check details.

## 3. Axiom, `sorry`, and statement-fidelity audit

Recorded in `AUDIT.md` and `lean/compile.log`:

- Compilation exit `0`; zero errors; zero `sorry`.
- `#print axioms` shows no `sorryAx` and no custom axioms; every audited theorem depends only on Lean's standard `[propext, Classical.choice, Quot.sound]` (or fewer; `parity_fiber_unique` depends on none).
- **Not formalized:** the full infinite-dimensional Gaussian all-chaos theorem (Wiener chaos, arbitrary dimension Schur complement), the general bounded-density product-space barrier beyond the 2-bit model, all-k crossover/rate certificates, E4 obstruction, separated-parity/U(1) and gauge-compression results, and all analytic parts of source counterexamples.
- **Scope:** all formalized statements are over `Rat` and finite model spaces. No toy, finite-model, or rational-core statement is presented as an actual 4D SU(2) Wilson proof or counterexample. Actual Wilson targets remain `OPEN`.
- **Erratum / draft correction:** an intermediate gap coefficient `e(3-e)(1-e)` was found false by a concrete counterexample and by the tactic check; the corrected coefficient `4e(1-e)` is used consistently in Lean and Python.

## 4. Ledger status change

- The rational/finite core of the bounded-density barrier boundary and non-Gaussian/parity boundary (the bounded-density/resampling and finite-volume exact-test ledger items) moves from an unfinished prototype to a **`PROVED` kernel-checked artifact** (model-class scope), with independent exact certificate, zero `sorry`, and audited axioms.
- The finite algebraic kernel of the Gaussian all-chaos barrier/sharpness (the Gaussian fine/fibre ledger item) is formally certified (`PROVED` finite identities), while the full Gaussian theorem and actual Wilson remain as stated by the campaign (`OPEN` for actual Wilson).
- No actual-Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` claim is made or implied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
