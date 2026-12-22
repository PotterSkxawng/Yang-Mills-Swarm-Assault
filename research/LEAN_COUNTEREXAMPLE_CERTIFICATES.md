# Exact rational counterexample certificates in Lean 4

**Attribution / verification protocol:** Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5), per `research/SHOAL_YM_AUDIT.md`; an external public claim 2026 Yang-Mills Lean package archived in `yang-mills-group/YM` at `319ecd5274241200b27bb5b143a59133fd670ea6`; L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only, no files copied). None of these external projects is used to assert an actual-Wilson result here.

**Labels used:** `PROVED` (kernel-checked exact finite arithmetic), `COUNTEREXAMPLE` (in the explicitly stated abstract/toy class only), `OPEN` (actual 4D SU(2) Wilson targets).

---

## 0. Verdict at a glance

1. **22 Lean theorems kernel-checked, zero axioms.** `W36Counterexamples.lean` imports neither Mathlib nor any project module and contains no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, or `extern`. Every theorem is proved by core `decide` on an exact integer/rational certificate; `#print axioms` reports `does not depend on any axioms` for all 22 (`lean_compile.log`). This avoids the currently broken shared Mathlib olean path (`unknown module prefix 'Mathlib'`) by keeping the certificates in pure Lean core.
2. **Exact rational certificates formalized:** the 2×2 endpoint-interpolation family (`α=β=1` but `C_B^min(2)=5/4, 25/16 > 1`), the sharp normalized 2×2 operator counterexample (`α=3/2, β=1, δ²=1/4, C_B^min(2)=3/2`), the RP Gaussian constant-sector H2 obstruction (`C_A^min=47/2`, `C_B^min(∞)=77/62`), the 4×4 strict-gap certificate (Sylvester minors, inverse witness, PSD check, rational Gram bound `> 2`), the BL/X_avg Gaussian limits (`15/45632, 15/1472, 15/4336, 15/271`), the recent report formal-series closure mismatches (`8/27`, `19/3456`, `-30`, `-31/82944`), and the report PSTS separation rational bounds.
3. **Scope unchanged:** every counterexample below lives in an abstract/operator/Gaussian/PSTS/formal-series class. None refutes actual 4D SU(2) Wilson `E`, `(B_tun)`, `(H2)`, or the mass gap; those remain `OPEN`. This report claims no breakthrough result is claimed.

---

## 1. Method and reproducibility

**Command (from `lean`):**

```sh
lake env lean the working archive > \
  the working archive 2>&1
python3 the working archive > \
  the working archive 2>&1
```

`build.sh` runs both. `lean_compile.log` ends with 22 lines of `'<name>' does not depend on any axioms`; `checks.log` ends `ALL report CHECKS PASSED` (84 lines of PASS).

**Rational representation.** `Q := Int × Int` with cross-multiplied `qeq`, `qlt`, `qle` and raw `qadd/qsub/qmul/qdiv/qpow`. Every literal used has positive denominator. Rational equality and order are decided by integer arithmetic; closed finite checks reduce in the kernel.

**Hybrid verification role.** Lean kernel-checks the final rational identities/inequalities and the explicit matrix certificates listed below. `checks.py` independently recomputes the same rational objects with Python `fractions.Fraction`, including the full exact 4×4 matrix inverse, Schur complements, and Rayleigh quotients that produce the constants used in the Lean certificate. Both logs are included.

---

## 2. Formalized certificates (all `PROVED` as exact finite arithmetic)

### 2.1 Endpoint-interpolation family (source: `research/H2_INTERPOLATION.md` §2; report)

Take `T = [[a0,c0],[c0,a0]]`, `T_c = diag(0,1)`, with `a0 = 1/(1-x)`, `c0 = sqrt(x)/(1-x)`. Then `α=β=1` for every `x<1`, while the exact `2×2` complement at `C_A=2` is `C_B^min = 1+x/(C_A-1) = 1+x`.

Lean checks two rational points:
- `x=1/4`: `a0=d0=4/3`, `c0=2/3`; endpoint constants are `1`; `C_B^min(2)=5/4>1`; Gram determinant at `C_A=2, C_B=5/4` is exactly `0`.
- `x=9/16`: `a0=d0=16/7`, `c0=12/7`; endpoint constants are `1`; `C_B^min(2)=25/16>1`; Gram determinant is exactly `0`.

**Consequence (`COUNTEREXAMPLE` to endpoint-only interpolation bounds):** `C_A` uniform and `α=β=1` do not force `C_B-1=O(1/n)`; the cross parameter `δ`/leakage is indispensable. Actual-Wilson `δ` bound remains `OPEN`.

### 2.2 Sharp normalized `2×2` operator counterexample (source: `research/H2_CROSS_BOUND.md` §3; report)

`T = [[3/10,1/5],[1/5,4/5]]`, `T_c = diag(1/4,0)`. Lean checks:
- `T>0`, `I-T>0` via exact `2×2` determinant/trace minors (`det T=1/5`, `det(I-T)=1/10`).
- `α = 1/(D-C²/A) = 3/2`; `S0 = A-C²/D = 1/4`; `β = (1/4)/S0 = 1`; `δ² = (1/4)C²/(AD-C²)² = 1/4`.
- At `C_A=2`: `S_a = A-C²/(D-1/2) = 1/6`, `C_B^min(2)=(1/4)/S_a = 3/2`; scalar Gram bound `β+δ²/(2-α)=3/2` equals it (fibre dimension 1).
- Ten repeated steps: `(3/2)^10 = 59049/1024 > 50` (and `>1`).

**Consequence (`COUNTEREXAMPLE` in normalized Hilbert space):** `0<T,T_c≤I`, fixed `α`-margin `m=1/2`, `β=1`, yet `δ²=1/4` is not `O(1/n)`; a tower repeating this local law has `∏ C_B ≥ (3/2)^k → ∞`. Requires Wilson-specific locality/leakage to exclude; actual-Wilson `δ_j²=O(1/n)` is `OPEN`.

### 2.3 RP Gaussian constant-sector H2 obstruction (sources: `research/H2_INTERPOLATION.md` §3, `research/BL_BOUND.md` §2; earlier working reports)

With fine covariance `C_f=I_{2N}+(1/N)J_{2N}` and coarse map reading `c`, the constant sector at cube fraction `ρ=1/16` has exact Riesz data
`γ_f=ρ²/(3-2ρ)=1/736`, `γ_c=ρ²/(2-ρ)=1/496`, `A=(ρ+γ_f)/2=47/1472`, `D=(5ρ+γ_f)/6=77/1472`, `C²=(ρ-γ_f)²/12=675/1472²`, `E=(ρ+γ_c)/2=1/31`.

Lean checks all six identities, plus:
- `C_A^min = 1/(D-C²/A) = 47/2` (vertical threshold; equivalently `D-2/47=C²/A`).
- `C_B^min(∞) = E/(A-C²/D) = 77/62 = 1+15/62 > 1`.
- At `C_B=77/62`, the exact H2 determinant `(A-(62/77)E)(D-1/C_A)-C²` is strictly negative for `C_A=25,50,100,1000`; for `C_A=25` the frontier `E/(A-C²/(D-1/25))` is strictly above `77/62`.
- Ten repeated steps: `(77/62)^10 > 8`.

The source also gives the short algebraic monotonicity argument for every finite admissible `C_A>47/2`: `D-a<D` makes the denominator `A-C²/(D-a)` smaller than `2/77`, so `C_B^min(C_A)>77/62`; Lean certifies the identity at threshold, four explicit finite values, and the product.

**Consequence (`COUNTEREXAMPLE` to RP/covariance-only routes, not actual Wilson):** all-to-all RP Gaussian has bounded covariance spectrum `[1,3]` and `C_A^min=47/2`, but `C_B^min≥77/62` at every scale, so `∏ C_B` diverges along a repeated tower. It fails actual-Wilson structural requirements (not local finite-range Gibbs/Haar; see `COUNTEREXAMPLE_AUDIT.md` §2.3), so actual-Wilson `(H2)` remains `OPEN`.

### 2.4 `4×4` strict-gap certificate: scalar Gram is sufficient, not exact (source: `research/H2_CROSS_BOUND.md` §2; report)

For the exact rational matrices (2.1) of `H2_CROSS_BOUND` (2 coarse + 2 fibre dimensions), `C_A=2` (`a=1/2`), `B_c=diag(3/5,7/10)`, Lean checks:
- All four leading principal minors of `40T` positive, and of `40(I-T)` positive: `T>0` and `T≤I` (exact Sylvester certificates; `det(40T)=421219`, `det(40(I-T))=12979`).
- Explicit inverse witness `V=421219·(40T)^{-1}`: all 16 entries of `(40T)V = 16848760 I` checked exactly, and the four Gershgorin row sums of the lower-right `2×2` block give `α_U=693240/421219` (max row sum; `<2`).
- `S_a-B_c/2` at `a=1/2` scaled by `2240` is `[[503,469],[469,567]]`, positive definite (`503+567>0`, determinant positive): so `C_B^min(2)≤2`.
- Exact rational strict gap: `beta_L=5174/3421`, `delta2_L=453682205760/2306530797493`, and
  `beta_L + delta2_L/(2-α_U) = 412794956616986/199636223159659 > 2`.

The Python log verifies the full Fraction derivation of `S0`, `S_a`, `β_L`, `δ²_L`, `α_U` from the matrices. Thus the scalar Gram bound is strictly above the true threshold `C_B^min(2)≤2`; scalar endpoint/Gram estimates cannot be exact when `dim H_⊥≥2`. `PROVED` finite-dimensional operator fact; no actual-Wilson claim.

### 2.5 BL / `X_avg` Gaussian asymptotic limits (source: `research/BL_BOUND.md` §2-3; report)

At limiting cube fraction `q=V/N=1/16`, Lean checks exact rational limits:
`q²(1-q)/(2(3-2q)(2-q)) = 15/45632` (RP `‖S‖/N`), `q(1-q)/(2(3-2q)) = 15/1472` (RP `ε_X`), `q²(1-q)/(1+q(1-q)) = 15/4336` (coarse-product `‖S‖/N`), `q(1-q)/(1+q(1-q)) = 15/271` (coarse-product `ε_X`), and all four are strictly positive.

**Consequence (`COUNTEREXAMPLE` to generic RP/coarse-law proof routes):** `ε_X≥15/1472` or `15/271` cannot vanish with `n'`; actual-Wilson locality remains `OPEN`.

### 2.6 New report formal-series closure mismatches (source: the working archive §0.2-0.3; report)

From the exact one-step marginal in `t=2r_1(β)`: `E[χ_2]=t^8/432+...`, `E[χ_3]=t^12/82944+...`.
- Single-Wilson single-coupling closure predicts `E[χ_2]=t^8/128`; Lean checks exact/Wilson ratio `1/432 ÷ 1/128 = 8/27`, mismatch `1/128-1/432 = 19/3456`.
- Natural two-coupling single-plaquette closure predicts `E[χ_3]=-5/13824 t^12`; Lean checks predicted/exact ratio `(-5/13824)/(1/82944) = -30`, mismatch `-5/13824 - 1/82944 = -31/82944`.

**Consequence (`PROVED` finite formal-series arithmetic; `COUNTEREXAMPLE` to single-Wilson and two-coupling closure at the crossover):** these coarse-action classes are killed at `β^8`/`t^12`; membership of the exact pushforward in a larger effective class remains `OPEN` for actual SU(2).

### 2.7 PSTS separation rational bounds (source: `research/SEPARATION_THEOREMS.md` §2.4; report)

For `y=8/25` and `y=1/1000`, Lean checks exact rational inequalities `y^8<1/8192`, `2y^8<1/4097`, and `16(y-y²/2)-y^16 > 2/137`. With `y=8/25`, the proved lower bound is `4.300799988… > 2/137` (more than 294× threshold); with `y=1/1000`, it is `0.015992 > 2/137` while `b_3≤2·10^-24`.

**Consequence (`PROVED` rational part of report Thm 1; abstract PSTS separation):** `(M°)` and `(B°)` at printed thresholds hold while the Smith-shaped defect fails; this is not a refutation of literal Smith `E` or v4 `(M°)` for actual Wilson (`OPEN`).

---

## 3. What is NOT formalized here / limitations

- Transcendental thresholds (`q_*` purity root, `δ=e^{1/8192}-1`, `x_crit*`, zero-free exponential toys, theta/heat-kernel evaluations) are not in this module; they require Mathlib real analysis or separate rational-bracket formalization (cf. report). This module deliberately covers the exact rational/algebraic cores.
- The Lean statements formalize exact finite certificates, not the analytic derivation of the underlying models (for example, reflection positivity of `C_f`, Gaussian conditional-expectation identities, and operator interpretation of `T,T_c`). Those derivations are quoted from the cited source reports with `PROVED` exact algebra there; `checks.py` independently verifies the finite rational derivations.
- Actual 4D SU(2) Wilson `E`, `(B_tun)`, `(H2)`, `(P)/(CTL)`, and the mass gap remain `OPEN`. The obstructions here constrain proof architectures (O3, O9, O14-O16, O31) and supply machine-checked rational fixtures for future Lean work; they are not actual-Wilson counterexamples.

---

## 4. Opening connections

- **O3 (coarse-action membership at crossover):** report exact formal-series mismatches are now kernel-checked rational fixtures (`8/27`, `19/3456`, `-30`, `-31/82944`).
- **O9/O14/O15 (dressed Schur, direct M2, cross-parameter interpolation):** exact 2×2 normalized counterexample and RP Gaussian `C_B^min≥77/62` plus 4×4 strict-gap certificate formalize why endpoint/Gram-only/abstract-RP bounds cannot give summable `C_B`.
- **O16 (intermediate non-Wilson tower classification):** rational certificates distinguish class-level failures from actual-Wilson obligations.
- **O18/O20/O29/O31:** BL/X_avg limits and PSTS separation rational bounds provide reusable exact fixtures; all actual-Wilson steps remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
