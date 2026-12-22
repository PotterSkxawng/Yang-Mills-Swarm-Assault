# Exact rational and interval certificates for cross-parameter delta bounds

**Date:** 2026-12-22

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All rational interval certificates below are exact `Fraction` arithmetic (`certlib.py`); no floating point enters any eigenvalue/positivity test. Only the quoted Maxwell alias table in §6 is double-precision `NUMERICAL` data.

---

## 0. Verdict at a glance

1. **Exact constants for the scalar endpoint family (`PROVED`, exact rationals/rational brackets).** For `T_x = (1−x)^{-1}[[1,√x],[√x,1]]` in the coarse-first block ordering of `H2_CROSS`, `B_c=1`, rational Pythagorean grids `x=s²` certify exactly
   `α=β=1`, `α_D=β_0=1−x`, `κ=δ²=x`, equality in the sharpened bound
   `δ²=α_Dβ_0κ/(1−κ)²`, strict improvement over the old bound `αβκ/(1−κ)=x/(1−x)`, and
   `C_B^min(C_A)=1+x/(C_A−1)`. Required constant `K_2*(n)=nδ²/m` therefore grows linearly in `n`
   (`table_scalar_family.csv`), giving explicit finite-`n` failure witnesses for every fixed `K_2`.
2. **Exact fractional-Stein/Löwner-Heinz profile (`PROVED`).** On the same family,
   \[
   C_\theta(x):=\|T_c^{\theta/2}T^{-\theta/2}\|^2
     =\tfrac12\big[(1-s)^\theta+(1+s)^\theta\big],\quad s=\sqrt x,\ \theta\in[0,1],
   \]
   with exact rational interval brackets for `θ=1/4,1/2,3/4`:
   `C_{1/2}²=(1+√(1−x))/2`; at `x=9/25`, `C_{1/2}²=9/10` (exact); at `x=16/25`, `C_{1/2}²=4/5`.
   For fixed `θ∈(0,1)`, `C_θ` decreases from `1` to `2^{θ−1}` as `x↑1`, while `β^θ=1` and
   `C_B^min(2)=1+x` ranges up to `2`. Thus the full fractional interpolation curve is bounded and
   insensitive to the additive cross term: it cannot prove `δ²=O(m/n)` without a separate
   cross/leakage estimate (`table_stein_fractional.csv`).
3. **Exact finite-`n` obstruction certificates (`COUNTEREXAMPLE`, exact rationals).**
   - Normalized `2×2` pair (`H2_CROSS_BOUND` (0.5)): `α=3/2`, `β=1`, `δ²=1/4`, `C_B^min(2)=3/2`;
     with fixed margin `m=1/2`, `K_2*(n)=n/2`, so `K_2=1` succeeds at `n=2` and fails for all
     `n≥3`; `(3/2)^{10}=59049/1024>50` (`table_2x2_obstruction_K2.csv`).
   - RP Gaussian constant sector (`H2_CROSS` (3.1)-(3.4)): all exact values re-derived from
     `ρ=1/16` (`A=47/1472`, `D=77/1472`, `C²=675/1472²`, `E=1/31`, `α=47/2`, `α_D=1472/77`,
     `β=77/62`, `β_0=1472/1457`, `κ=675/3619`, `δ²=675/124`, equality in the sharpened bound,
     old/new ratio `3619/2944`). At `C_A^0=100` (`m=153/2`), `K_2=1` fails for all `n>1054/75≈14.05`
     (e.g. `n=16`: `153/32<675/124`); `K_2*(16)=600/527>1`; `(77/62)^{10}>8`
     (`table_RP_obstruction.csv`). These are obstructions to universal positivity/RP/endpoint
     arguments, **not** counterexamples to actual SU(2) Wilson locality.
4. **Erratum + repaired exact certificate for the `4×4` strict-gap example (`PROVED`).**
   `H2_CROSS_BOUND` §2 uses `α≤α_max=693240/421219` to infer a lower bound on `β+δ²/(2−α)`;
   the expression is increasing in `α`, so the valid lower bound needs `α_min`, not `α_max`.
   The displayed `2.067735755` is above the exact value. Exact interval arithmetic gives
   `α∈[1.640941713623,1.640941713623]`, `β∈[1.514255450019,1.514255450020]`,
   `δ²∈[0.197464392095,0.197464392096]`, hence true Gram bound `β+δ²/(2−α)=2.064206251` and
   certified `C_B^min(2)∈[1.835546043943,1.835546043944]<2`. The strict-gap conclusion
   `C_B^min(2)<2<β+δ²/(2−α)` **survives**, but the rational certificate must be replaced by the
   one in `table_4x4_intervals.csv` (exact endpoints included). A monotone rational lower bound
   `β_lo+δ²_lo/(2−α_lo)>2` is checked in exact arithmetic (`checks.log §D`).
5. **Strong-coupling finite-`n` constants (`PROVED` for the exact trial expressions; `PROOF SKETCH WITH GAPS` for all-`f` upper bound).** With `L_odd(n,β)=β²(7n²+2)/(256n⁶)` (exact finite-`n` trial, report) and `L_even(n,β)=β⁴(2n−1)²/(1024n⁴)` (leading `O(n'^3)` piece), `n(L_odd+L_even)` is strictly decreasing in integer `n≥2`, with exact maximum at `n=2` (e.g. `β=1/10,m=1`: `K_2*(2)=3009/81920000≈3.67310×10⁻⁵`, `K_2*(128)≈8.6×10⁻⁵·K_2*(2)`). Crossover `L_odd=L_even` at `β=1/10` is bracketed to `n*∈[26.962711648,26.962711648]`. Thus the strong-coupling trial shows no obstruction to `O(m/n)` (indeed it decays like `1/n` in `K_2`); the matching all-`f` upper bound remains `PROOF SKETCH WITH GAPS`, and weak coupling/intermediate tower laws remain `OPEN` (`table_strong_trial_K2.csv`).
6. **Maxwell alias-block scaling re-expressed as required `K_2` (`NUMERICAL`, quoted earlier interpolation report).** For all six 2D/3D moving/fixed-`L` path/cube series, `K_2*(n)=nδ²/m` (displayed `m=1`) is strictly decreasing over the measured range, with empirical decay exponents `0.90`-`2.33`; all satisfy the target shape comfortably at this tree-level small-torus level (`table_maxwell_K2.csv`). No actual-Wilson or nonlinear claim is made.

**Bottom line.** The exact certificates sharpen and verify the abstract obstructions, repair one invalid rational certificate direction while preserving its conclusion, and make the finite cases and constants reproducible. For actual 4D SU(2) Wilson, an unconditional proof of `δ_j²=O(m/n_{j-1})` (equivalently the all-`f` leakage/coherence estimate `κ_j=O(1/n_{j-1})` in `H2_CROSS`, under its stated hypotheses) remains **`OPEN`**; the only rigorous exact positive shape is at strong coupling for trial/lower-bound pieces and conditionally for the granted all-`f` upper bound. No breakthrough claim is made.

---

## 1. Exact algebra and certificate method

`certlib.py` implements exact `Fraction` matrix algebra. Certificates use:

- **Positive definiteness:** exact Sylvester/LDL leading-pivot test `is_pd(M)` (symmetric rational `M`); no floating point.
- **Eigenvalue brackets:** for symmetric rational `A`, `tI−A≻0 ⇔ t>λ_max(A)`, so rational bisection gives rigorous `[lo,hi]` with `lo,hi` exact `Fraction`s (`eig_max_interval`, `tol=10⁻¹²` in table runs).
- **Generalized eigenproblem:** for `S≻0`, `B=Bᵀ≥0`, `λS−B≻0 ⇔ λ>λ_max(S⁻¹B)`, giving rigorous brackets for `β`, `C_B^min(C_A)` (`generalized_eig_max_interval`).
- **Exact `δ²`:** in coarse-first blocks `T=[[A,C],[C*,D]]`, `S=A−CD⁻¹C*`, `B_c` on coarse, we certify
  `α=λ_max((T⁻¹)_{vv})`, `β=λ_max(S⁻¹B_c)`,
  `δ²=λ_max(D⁻¹C*S⁻¹B_cS⁻¹CD⁻¹)`. The identity `(T⁻¹)_{vv}=(D−C*A⁻¹C)⁻¹` is checked exactly in §D.
- **Fractional powers:** exact rational brackets for `a^{p/q}` by bisection on exact `q`-th powers (`pow_interval`).

Every `PASS` below is an exact comparison of `Fraction`s.

---

## 2. Scalar `2×2` family, finite cases, and fractional Stein profile

With coarse-first ordering `T_x=[[A,C],[C*,D]]=(1−x)⁻¹[[1,s],[s,1]]`, `s²=x`, `B_c=1`:

| `s` | `x` | `α_D=β_0` | `κ=δ²` | `C_{1/2}` | `K_2*(2)` | `K_2*(16)` |
|---:|---:|---:|---:|---:|---:|---:|
| `1/3` | `1/9` | `8/9` | `1/9` | `0.985598559653` | `2/9` | `16/9` |
| `3/5` | `9/25` | `16/25` | `9/25` | `0.948683298051` | `18/25` | `144/25` |
| `4/5` | `16/25` | `9/25` | `16/25` | `0.894427191000` | `32/25` | `256/25` |
| `12/13` | `144/169` | `25/169` | `144/169` | `0.832050294338` | `288/169` | `2304/169` |

All satisfy `α=β=1`, `C_B^min(C_A)=1+x/(C_A−1)`, exact Gram equality, and equality in the sharpened bound (`182/182` checks). The full grid and `K_2*` at `n=2,4,8,16,32` are in `table_scalar_family.csv`; fractional brackets are in `table_stein_fractional.csv`.

**Fractional Stein/Löwner-Heinz identity (`PROVED`).** Since `T^{-θ}` has eigenbasis `(1,±1)/√2` with eigenvalues `(1∓s)^θ`, the scalar `C_θ` is exactly
\[
C_\theta=\|T_c^{\theta/2}T^{-\theta/2}\|^2=(\mathbf e_1,T^{-\theta}\mathbf e_1)
=\tfrac12[(1-s)^\theta+(1+s)^\theta].
\]
Consequences: `C_1=β=1`, `C_0=1`; for `θ∈(0,1)`, `C_θ` strictly decreases in `s` from `1` to `2^{θ−1}`; at `θ=1/2`, `C_{1/2}²=(1+√(1−x))/2`. Exact brackets verify `C_θ≤β^θ=1` at all grid points and `s=3/5`: `C_{1/2}²=9/10`, `C_{1/2}=3/√10`; `s=4/5`: `C_{1/2}²=4/5`. Because `C_B^min(2)=1+x` can approach `2` while every fractional constant is bounded away from the additive worst case and by `1`, fractional interpolation alone gives no additive `C_A^{-1}P+C_B^{-1}T_c≼T` control; a cross/leakage bound is mandatory.

---

## 3. Exact finite-`n` obstructions and scaling failure

For any obstruction block with fixed `(α,β,δ²)` and fixed margin `m=C_A^0−α>0`, the target
`δ²≤mK_2/n` is equivalent to `K_2≥K_2*(n):=nδ²/m`. Thus a scale-independent block has
`K_2*(n)` linear in `n` and fails for `n>mK_2/δ²`.

- **Normalized `2×2` pair** (`checks.log §B`, `table_2x2_obstruction_K2.csv`): exact `T=[[3/10,1/5],[1/5,4/5]]`, `B_c=1/4`; `0<T≤I`, `0≤B_c≤I`; `α=3/2`, `β=1`, `δ²=1/4`, `α_D=5/4`, `β_0=5/6`, `κ=1/6`; sharpened bound equality; `C_A=2` gives `m=1/2`, `C_B^min(2)=3/2`; `K_2*(n)=n/2`; `K_2=1`: PASS at `n=2`, FAIL at `n=3` and all larger tested `n`; `(3/2)^10=59049/1024≈57.67>50`.
- **RP Gaussian constant sector** (`checks.log §C`, `table_RP_obstruction.csv`): exact derivation from `ρ=1/16`, `γ_f=1/736`, `γ_c=1/496`; all constants exact as listed in §0; `C_B^min(24)=376/31`, `C_B^min(50)=2378/1643`, `C_B^min(100)=692/527`; `C_A^0=100,K_2=1` threshold `n>1054/75≈14.053`; failure witness at `n=16`: `153/32<675/124`; `(77/62)^10≈8.73>8`; `K_2*(16)=600/527>1`, `K_2*(128)=4800/527`.
- **Scalar `T_x`** gives `K_2*(n)=nx/m`, linear in `n` for every fixed `x>0`; at `x=9/25,m=1`, `K_2*(16)=144/25`. No fixed `(K_2,m,x>0)` survives all `n`.

**Scope (`COUNTEREXAMPLE` vs actual Wilson).** These are counterexamples to universal endpoint/RP/coarse-law/block arguments for `δ²=O(m/n)`; the RP model is all-to-all and not actual local SU(2) Wilson. Actual Wilson locality/cancellation may still imply the target (open).

---

## 4. Exact interval certificate and erratum for the `4×4` strict-gap example

The rational `T` and `B_c` of `H2_CROSS_BOUND` (2.1) satisfy, certified by exact `Fraction` arithmetic (`table_4x4_intervals.csv`):

| quantity | exact rational lower bound | exact rational upper bound | decimal |
|---|---:|---:|---:|
| `α` | `3039911398375305715/1852540753360715776` | `1519955699188210087/926270376680357888` | `1.640941713623` |
| `β` | `1664941474719/1099511627776` | `52029421085/34359738368` | `1.514255450019`-`1.514255450020` |
| `δ²` | `77043236778926958143327/390162681794923669225472` | `9630404597393188891701/48770335224365458653184` | `0.197464392095`-`0.197464392096` |
| `C_B^min(2)` | `1009102109317/549755813888` | `2018204218635/1099511627776` | `1.835546043943`-`1.835546043944` |
| `β+δ²/(2−α)` | `635906980912029763319345138475606361/308063683407140223628203029721776128` | `3312015525583380068048526384749493/1604498351076167075256982407479296` | `2.064206250730`-`2.064206250734` |

Also certified: `0<T≤I`, `0<B_c<I`, `S_0≻0`, `(T⁻¹)_{vv}=(D−C*A⁻¹C)⁻¹`, `S_a≻0` at `a=1/2`, `2S_a−B_c≻0` (so `C_B^min(2)<2`), and valid lower bound `β_lo+δ²_lo/(2−α_lo)>2` in exact arithmetic.

**Erratum (`H2_CROSS_BOUND` §2 rational certificate).** The inequalities `α≤693240/421219`, `β≥5174/3421`, `δ²≥453682205760/2306530797493` are all true, but the claimed inference
`β+δ²/(2−α) ≥ 5174/3421 + (453682205760/2306530797493)/(2−693240/421219) = 412794956616986/199636223159659 ≈ 2.067736`
is not valid: `α≤α_max` gives `1/(2−α)≤1/(2−α_max)`, opposite to the needed direction. Indeed `2.067736>2.064206251` (true value), so the displayed number cannot be a lower bound. The strict-gap conclusion still holds with the valid interval certificate above (`C_B^min(2)<2<2.064206251`). Recommend correcting `H2_CROSS_BOUND` §2 and its `checks.py §C` accordingly; our `checks.log §D` records both the invalid-direction flag and the repaired certificate.

---

## 5. Strong-coupling exact finite-`n` constants

From the earlier report (quoted exact trial coefficients; odd finite-`n` expression exact, even leading `O(n'^3)` expression only leading piece):

\[
L_{\rm odd}(n,\beta)=\frac{\beta^2(7n^2+2)}{256n^6},\qquad
L_{\rm even}(n,\beta)=\frac{\beta^4(2n-1)^2}{1024n^4}.
\]

Define `K_2^{trial}(n;β,m)=n(L_odd+L_even)/m`. Exact monotonicity: `nL_odd=β²(7/n³+2/n⁵)/256` strictly decreases; `nL_even=β⁴(4/n−4/n²+1/n³)/1024` has derivative `−β⁴(2n−1)(2n−3)/(1024n⁴)<0` for `n≥2`. Hence the maximum over integer `n≥2` is at `n=2`:

| `β` | `m` | `K_2^{trial}(2)` exact | decimal |
|---:|---:|---:|---:|
| `1/10` | `1` | `3009/81920000` | `3.673095703×10⁻⁵` |
| `1/5` | `1` | `759/5120000` | `1.482421875×10⁻⁴` |
| `1` | `1` | `39/8192` | `4.760742188×10⁻³` |

At `β=1/10`, the odd/even crossover solves `4(7n²+2)=β²n²(2n−1)²`; exact sign checks give `L_odd>L_even` at `n=26` and `<` at `n=27`, rational bisection brackets `n*≈26.962711648`. Since `K_2^{trial}` decreases in `n`, the strong-coupling trial is fully compatible with `δ²=O(m/n)` (indeed with `O(m/n)`) at fixed small coupling. The matching all-`f` upper bound `δ²≤C(β²/n⁴+β⁴/n²)` remains `PROOF SKETCH WITH GAPS` in report; if granted with constant `C`, the uniform `K_2` over `n≥2` is `K_2=C(β²/8+β⁴/2)/m` (evaluated at `n=2`; e.g. `13/10000` for `β=1/10,C=m=1`). Weak coupling and intermediate non-Wilson laws remain `OPEN`.

---

## 6. Maxwell alias-block scaling as required `K_2` (`NUMERICAL`, quoted earlier interpolation report)

For each row of `source_W34-02_table_scaling_series.csv` (copied read-only from the earlier interpolation report; double precision), I computed `K_2*(n)=n·delta²/m` with `m=1` and `delta²=delta²` from the earlier reported `delta`. All six series are strictly decreasing in `n` (`table_maxwell_K2.csv`):

| protocol | d | mode | n range | `K_2*(n_first)` | `K_2*(n_last)` | empirical `K_2` decay exponent |
|---|---:|---|---:|---:|---:|---:|
| moving `L=2n+4` | 2 | path | 2-8 | 12.905 | 3.221 | 1.001 |
| moving `L=2n+4` | 2 | cube | 2-8 | 0.36840 | 0.02183 | 2.039 |
| moving `L=2n+4` | 3 | path | 2-4 | 50.94 | 27.29 | 0.900 |
| moving `L=2n+4` | 3 | cube | 2-4 | 0.4746 | 0.1393 | 1.769 |
| fixed `L=20` | 2 | path | 2-8 | 81.06 | 3.221 | 2.327 |
| fixed `L=20` | 2 | cube | 2-8 | 0.36840 | 0.02183 | 2.039 |

Thus at this linearized/Maxwell tree-level small-torus level, `K_2*(n)` decays faster than `n⁰` in every measured series (empirical exponents `0.90`-`2.33`), consistent with `δ²` exponents `>1` in `INTERP_NUM`. These are finite-dimensional `NUMERICAL` data, not a nonlinear SU(2) Wilson proof.

---

## 7. Reproducibility and files

```sh
cd the working archive && python3 exact_certificates.py
```

Outputs: `checks.log` (**182/182 PASS**), `checks_summary.json`, `run.log`; tables
`table_scalar_family.csv`, `table_stein_fractional.csv`, `table_2x2_obstruction_K2.csv`,
`table_RP_obstruction.csv`, `table_4x4_intervals.csv`, `table_strong_trial_K2.csv`,
`table_maxwell_K2.csv`; inputs copy `source_W34-02_table_scaling_series.csv`.

**Open problem unchanged.** Prove (or find a Wilson-specific obstruction to) the all-`f`/all-scale cross or leakage estimate `δ_j²=O(m/n_{j-1})` (equivalently `κ_j=O(1/n_{j-1})` under the `H2_CROSS` comparability hypotheses) for the actual SU(2) tower at weak coupling and for non-Wilson intermediate laws. The exact checks here remove certificate/direction errors and quantify finite-`n` obstructions; they do not prove actual-Wilson `(H2)`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
