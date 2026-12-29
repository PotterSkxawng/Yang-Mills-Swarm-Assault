# Tuned-box Wilson consumer theorem card v3: absolute mass-gap floor, finite-ascent envelope, and scope corrections

## Summary

This note updates the finite-volume consumer contract for the tuned-box Wilson trace criterion `X <= 1/8192` on the mass-gap route. It gives the exact consumer-ready theorem statements and constants for Smith's defect `D`, the equivalent finite-volume condition `E`, quantitative dyadic mass-gap rates, and the independent `(H2)`/`BP_loc` route, with every missing actual 4D SU(2) Wilson hypothesis named. The new result is an **absolute tuned-box mass-gap floor**: if the actual-Wilson tuned-box condition `(B_tun)` holds with parameter `t0`, then under exact-side/trajectory matching and the quoted Smith chain the continuum gap satisfies `Delta >= (1/2) log(63/32) / t0 = 0.338699411795903... / t0`. This constant is the exact supremum of the ascent-rate schedule when expressed at fixed `t0`; no finite ascent ratio attains it, and finite ratios certify explicit fractions (e.g. ratio 64 gives `0.311823395446/t0`, ratio 128 gives `0.325261403622/t0`). The note also corrects a prose interpretation in the earlier card: its "~220x" comparison was between dimensionless `m*l0` coefficients at different box sides `l0=2R t0`; at fixed `t0` the physical gap gain from the minimal ratio to `R=6` is `189.53x`, and the physical gap floor saturates at `L/t0`. No proof of the actual Wilson tuned-box trace bound, `E`, `(H2)`, or the mass gap is claimed; those remain open.

**Scope labels:** `PROVED` = finite PSTS algebra or exact rational/interval computation; `PROVED-CONDITIONAL` = proved implication with named open Wilson hypotheses; `COUNTEREXAMPLE` = explicit exact counterexample to a stated claim in its stated class; `OPEN` = actual 4D SU(2) Wilson statement.

## 1. Exact constants

- `c = 1/8192 = 1.220703125e-4`
- `delta = e^c - 1 = 1.220777633837710765...e-4`
- `a_* = log(1/delta) = 9.010852311502157306...`
- `2/137 = 0.014598540145985401`
- `C_* = 1708/25 = 68.32`, `q_max = C_*(2/137) = 3416/3425 = 0.997372262774 < 1`
- `log(3425/3416) = 0.00263119578786518...`
- `Phi_*(c) = 2.7942523523224948e-5`, `Phi_vol(c) = 2.3014909716850123e-4`
- `x_* = 2.7115718183142349e-3 = 22.213 c` (root of `Phi_*(x_*)=2/137`), bracketed by `271157/10^8 < x_* < 271158/10^8`
- `x_crit_vol = 9.5442790265896e-4` (root of `Phi_vol`; legacy, do not conflate)
- `R_* = 5.170790562716...`, bracketed by `5.170781654175 < R_* < 5.170792542572`; `u = 32/63`
- `q_c = C_* Phi_*(c) = 0.0019090332071067284...`, `log(1/q_c) = 6.261158339362721...`
- `delta_10^max = 9.892662648327e-4 = 8.104 c > c` (and `< x_*`), `delta_11^max = 6.686121378372e-5 < c`
- `L = (1/2) log(63/32) = 0.338699411795903...`
- `g(6) = 0.048222254151`, `g(16) = 0.231146192568`, `g(20) = 0.252686009318`, `g(32) = 0.284947270136`, `g(64) = 0.311823395446`, `g(128) = 0.325261403622`

## 2. Single-box map `X -> D` (PROVED)

Let `R_s` be a normalized positive self-adjoint torus transfer operator (PSTS; actual Wilson transfer at `beta > 0` is a PSTS), `S >= 3` an integer, and `X := X_{(2S)^3}(S) = log Tr R_{(2S)^3}^S`. For the four mixed spatial tori `s_i(2S) = ((4S)^i, (2S)^{3-i})`, define `b_i(2S) = 2 X_{s_i(2S)}(2S) - X_{s_i(2S)}(4S)` and `D(2S) = sum_{i=0}^3 2^{3-i} b_i(2S)`.

**Theorem (sharp convex mixed-aspect map).** `D(2S) <= Phi_*(X)`, where
`Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`.

*Proof sketch.* Convex spatial elongation in each doubled direction gives `X_{s_i(2S)}(S) <= 3^i X`. Positivity and time-squaring give `theta_{s_i(2S)}(2S) <= (e^{3^i X}-1)^2`; dropping the nonnegative `-X(4S)` term yields the bound.

`Phi_*` is strictly increasing with `Phi_*(0)=0`; its unique root of `Phi_*(x_*)=2/137` satisfies `271157/10^8 < x_* < 271158/10^8`. At `X <= c`, `D(2S) <= Phi_*(c) = 2.7942523523224949e-5 < 2/137` (factor `522.4` below `2/137`).

**Do not conflate the two mixed-aspect functions.** The older volume-elongation bound `Phi_vol(x) = 2 sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}x}-1)^2)` gives `Phi_vol(c)=2.3014909716850123e-4 < 2/137` and root `x_crit_vol=9.5442790265896e-4=7.819c`; it is valid but more than `8x` weaker at `c`. The linear bound `D(2S) <= 512 X` gives `512c=1/16=0.0625 > 2/137`, so the quadratic mixed-aspect map is essential.

## 3. Smith `E` and exact-side ascent (PROVED-CONDITIONAL)

On the exact-shooting SU(2) sequence with odd block factor `L >= 13`, modulus `M_B`, spacing `a_N = L^{-N}`, and fixed admissible physical side `s in 2 M_B N`, let `S_N=sL^N` and `X_N^cub(s)=X_{(2S_N)^3}(S_N)`.

1. `E <=> (B_*(x_*))`, where `(B_*(x_*))` asserts `exists s in 2M_B N, K: forall N>=K, X_N^cub(s) <= x_*`. The forward direction uses `Phi_*(x_*)=2/137`; the reverse uses Smith dyadic doubling at `j=10`.
2. At `c = 1/8192`, `E <=> B_*(c)` existentially, but the forward dilation is `j=11`, not `j=10`: `delta_10^max = (25/1708)(3416/3425)^1024 = 9.892663e-4 = 8.104c > c`, while `delta_11^max = (25/1708)(3416/3425)^2048 = 6.686121e-5 < c`. No same-box equivalence is claimed.
3. **Along-tuning route.** Assume `(B_tun)`: `exists t0>0, N0, forall N>=N0 exists integer T0 in [3,N t0]` with `X(T0) <= c`. Choose a fixed integer/admissible `t1` with `T1 = N t1` exact and `R = t1/t0 >= R_* = 5.170790562716...`; then for all large `N`,
   `X(T1) < u^{T1/(2T0)}/64 <= u^{R/2}/64 =: x_R`, `u = 32/63`,
   hence `D(2T1) < Phi_*(x_R) <= Phi_*(x_*) = 2/137`, i.e. `D_N(h; 2t1) < 2/137`.
   Certified surrounding ratios: `t1/t0 = 26/5` works, `5` fails, `6` works. Literal `E` at fixed side `l0=2t1` needs the exact side `T1=N t1`; with floors one only gets `D` at moving sides `2 floor(N t1)` with limiting side `2t1`, which cannot be plugged into fixed-side Prop. 10.76 without a separate floor-smoothing input.

## 4. Quantitative rate schedule and absolute mass-gap floor (PROVED-CONDITIONAL)

Assume the static map, exact-side ascent, `(B_tun)` with parameter `t0`, fixed admissible `l0=2t1`, and ratio `R=t1/t0 >= R_*`. Then for all large `N`,
`D_N(h;l0) <= Phi_*(X(T1)) < Phi_*(x_R) <= Phi_*(x_*) = 2/137`, where `x_R := u^{R/2}/64`.
Put `C_*=1708/25`, `q_R := C_* Phi_*(x_R) <= 3416/3425 < 1`, and
`F(R) := log(1/q_R) = log(1/(C_* Phi_*(u^{R/2}/64)))`, `g(R) := F(R)/(2R)`.
Smith Lemma 10.75 / Prop. 10.76 give the uniform dyadic gap rate
`m_{l0} >= (1/l0) F(R) = F(R)/(2R t0) = g(R)/t0`, and hence `Delta >= g(R)/t0`.

**Theorem (absolute tuned-box mass-gap floor).** Under the same hypotheses,
`Delta >= L/t0`, where `L := (1/2) log(63/32) = 0.338699411795903...`.
Moreover `g(R) < L` for every finite `R >= R_*` and `g(R) -> L`, so `L/t0` is the exact supremum of this pinning-ascent route at fixed `t0`.

*Proof.* For `0 <= x <= x_*`, put `y_i=3^i x <= 27x_* < 0.08`. For `0 <= y <= 0.08`, `e^y-1 >= y+y^2/2`; with `z=(e^y-1)^2` one has `z >= y^2+y^3+y^4/4` and `z <= y^2 e^{2y}`, and `log(1+z) >= z-z^2/2` gives
`log(1+z) >= y^2 + y^3 - y^4((1/2)e^{4y}-1/4) >= y^2`
(the last bracket is positive and `y((1/2)e^{4y}-1/4) < 0.036 < 1` for `y<=0.08`). Hence `Phi_*(x) >= 2 sum_i 2^{3-i} 9^i x^2 = 1870 x^2`. With `x_R^2 = u^R/4096`,
`q_R >= (C_* 1870/4096) u^R = 31.191015625 u^R > u^R`,
so `F(R) <= R log(1/u)` and `g(R) <= L`. As `x -> 0`, `Phi_*(x) = 1870 x^2 + O(x^3)`, so `q_R = (C_* 1870/4096) u^R (1+O(x_R))` and
`g(R) = L - [log(C_* 1870/4096) + O(u^{R/2})]/(2R) -> L`.
For every admissible `t1`, `Delta >= g(t1/t0)/t0`; admissible `t1` are unbounded, so the right-hand side tends to `L/t0`, while `g(R)<=L` for all `R`. Therefore `Delta >= L/t0`. Since `q_R > u^R` for every finite `x_R>0`, `g(R)<L` for every finite `R`; the bound is approached but not attained by any single finite box. ∎

**Certified table** (outward rational/interval enclosures; all rows are lower bounds):

| route | `R=t1/t0` | `l0/t0=2R` | `X` bound `x_R` | `F(R)=m l0` | `g(R)=m t0` lower bound |
|---|---:|---:|---:|---:|---:|
| tuned | `6` | `12` | `2.047615e-3` | `0.578667049812` | `0.048222254151` |
| tuned | `8` | `16` | `1.040058e-3` | `1.955651990354` | `0.122228249397` |
| tuned | `10` | `20` | `5.282837e-4` | `3.321907613363` | `0.166095380668` |
| tuned | `16` | `32` | `6.923018e-5` | `7.396678162178` | `0.231146192568` |
| tuned | `20` | `40` | `1.786135e-5` | `10.107440372705` | `0.252686009318` |
| tuned | `32` | `64` | `3.06e-7` | `18.236625288680` | `0.284947270136` |
| tuned | `64` | `128` | `6.05e-12` | `39.913394617129` | `0.311823395446` |
| tuned | `128` | `256` | `2.33e-21` | `83.266919327142` | `0.325261403622` |
| tuned | `inf` | `inf` | `0` | `~ R log(63/32)` | **`L=0.338699411795903`** |
| direct fixed-side `X<=c` | - | arbitrary `l0` | `c` | `6.261158339363` | `Delta>=6.261158339363/l0` |
| generic `E` worst case | - | arbitrary `l0` | - | `0.002631195787865` | `Delta>=0.002631195787865/l0` |

Notes:
- The rate `m_{l0}` is a gap at the chosen box side `l0=2R t0`. The same table read at fixed `l0` gives `m_{l0} >= F(R)/l0`; read at fixed `t0` it gives `Delta >= g(R)/t0`. Both readings are exact; the second is the scale intrinsic to `(B_tun)` and yields the absolute floor `L/t0`.
- Asymptotic approach: `g(R) = L - log(31.191015625)/(2R) + o(1/R) = L - 1.7200/R + o(1/R)`. Thus `R=64` gives `92.07%` of `L`, `R=128` gives `96.03%`, and `R=1024` exceeds `99.5%`.
- The minimal-ratio boundary `R=R_*` gives only the generic rate `0.0026312/l0`; any strict `R>R_*` improves it. The direct-`c` row is a separate fixed-side input (`X<=c` at the box of side `l0`), not a limit of the tuned rows at fixed `t0`.
- The earlier card's statement that a 16% larger ascent raises the rate by "~220x" compared `m l0` coefficients while `l0` also grows by `1.1604x`; the fixed-`t0` physical gap ratio `R_* -> 6` is `189.53x`. The corrected table above keeps both columns explicit.

**Consequences of `E` (PROVED-CONDITIONAL).** Assume `E` at admissible `l0` with uniform `D_N(h;l0) <= D_0 <= 2/137` for `N>=K` (in particular `D_0=Phi_*(x_R)` from the schedule or `2/137` worst case), and put `q=C_*D_0<1`:
- Dyadic doubling: `D_N(h;2^j l0) <= C_*^{-1} q^{2^j} <= (25/1708)(3416/3425)^{2^j}` for every `j>=0`.
- Uniform gap/thermal: every dyadic gap rate `m < l0^{-1} log(1/q)` is available; under the quoted Smith chain this yields Hypothesis 10.16, `ker H = C Omega`, `spec H subset {0} union [m,infinity)` plus clustering. Full continuum existence/Wightman/stress inputs remain separate and open.
- `E` is equivalent to the finite-volume criterion package up to dyadic dilation (`j>=12` for `E => FVC`) and gives zero-flux/twist/flux gap inequalities at the stated scales.

## 5. `(H2)` / block-averaging separation (PROVED separations; actual Wilson link OPEN)

The two mass-gap routes are independent; the slash in a combined consumer map is not an implication to both.

- `X <= c` is a single-box transfer-trace statement on an aspect-2:1 torus. It does not imply `(H2)`, `(H2)_diag`, `BP_loc`, `(H1)`, the Def.-44 diagonal limit/nontriviality, or AC regularity.
- **Separations in constrained/abstract classes:** a pure-link gauge flat-refinement model satisfies `(H2)` with constants `1` and `BP_loc(n,1)`, yet has `X = 3 log 2 = 2.0794415... >> c`; an i.i.d. time-slice massless scalar has `X=0` exactly, yet `BP_loc(n,varpi)` fails for every fixed `n>=2, varpi>0` on large `L`. Thus `X<=c` does not imply `(H2)/BP_loc`, and `(H2)` does not imply `X<=c` or `E`.
- **Conditional block-averaging consumer chain:** `(H1)+(H2)_diag` gives diagonal `BP(n_k,varpi)` with `varpi=min(1/2,1/C_A)/Gamma`; `BP_loc` forces covariance decay and continuum gap `m_*^imp=min(1/2,1/C_A)/(16 e^2 Gamma l)`. Def.-44 existence/nontriviality and uniform regularity are separate inputs, all open for actual Wilson.
- No implication is known in either direction between the finite-box trace route and the block-averaging route for actual 4D Wilson.

## 6. Finite-slice guards and scope corrections

- **Block-class supremum correction.** A parallel block-class analysis claimed that on the truncated 4D SU(2) Wilson `(1,1,1)` slice, over the one-sided class `0 <= K <= M I` (`M=e^{3 beta}`) on the full gauge-invariant space, `sup_K X_T(D^{1/2} K D^{1/2}) = log dim H_N`, attained by `K=M D_min D_P^{-1}` zero on the omitted block `Q`, with `X_T = log(Tr R^T/lambda_max(R)^T)`. This exact formula is false as stated: the proof's rank bound fails whenever `K` has support on `ran Q`, which the class allows. At `beta=1, N=1`, adjoining the 3-state cubic orbit `(2,0,0),(0,2,0),(0,0,2)` to the 15-state retained space gives `c_2 c_0^2 = 0.0566456 > c_1^3 = 0.0200118 = D_min(P_1)`; setting `K = M D_min D^{-1}` on that 18-state span gives 18 equal nonzero eigenvalues and `X_T = log 18 = 2.890293... > log 15 = log dim H_1 = 2.708035...`. The full-class supremum is `+infinity` (for any `m`, choose `m` states and set `K=M d_min D^{-1}` on their span). What survives: an admissible block-class `K` with `X_T > c` exists, so block/PSD data alone cannot certify `X_T<=c` or the multiplicity criterion; the exact `log dim H_N` statement holds only for `K=P_N K P_N`.
- **Actual-Wilson fixed-slice ceiling.** On the actual 4D SU(2) Wilson `(1,1,1)` spatial slice at `beta=1`, `T=1`, every character cutoff and the full trace-class space satisfy `X_1 >= log(1+e^{-6}(Q-1)) > 0.00281196425973 = 23.03561 c > c`, with `Q=1+3r+6r^2+5r^3 in (2.13602683409403,2.13602683409405)`, `r=c_1(1)/c_0(1)`, `c_n(1)=2 I_{n+1}(1)`. This is a finite `beta=1` slice statement for the actual Wilson multiplication operator `K=omega([U,V])omega([V,W])omega([W,U])`, not the moving principal box `T_N=Ns`, `beta_N -> infinity`; it neither proves nor refutes `(B_tun)`.
- **Sector-resolved finite-slice truncation.** Refining the same one-site slice by the three commuting link sign flips gives an exact centre-block two-sided compression optimum and a strictly smaller certified operator-norm tail at even cutoffs (on the certified grid `beta in {1/2,1,3/2,2,3}`, `N=1..10`). The gain is a finite-`beta` constant factor that vanishes as `beta -> infinity` and gives no moving-box bound.
- **Fixed/slow-box obstruction.** For actual Wilson at `beta_W>=264`, `c0=beta_W/2`, `eps=12(log c0+5.42)/c0`, `T>=3`, and the sharpened threshold `T^4 eps < V_T=(3/16)d_T/(d_T+6/T^2)`, `d_T=1-e^{-a_*/T}` (the older `16T^4 eps<=3/32` factor is non-sharp), one has `X_T > c`; the excluded window is `T <= Theta((log N/log log N)^{1/4}) = o(Ns)`. Fixed/slow boxes cannot supply the tuned-box bound; the principal box lies outside this no-go region and is not decided by it.

## 7. Exact checks and open hypotheses

A pure standard-library deterministic checker (`checks.py`, exact `Fraction` algebra with outward-padded 140-digit `Decimal` enclosures for `exp`/`log`, fixed relative/absolute padding; `59 PASS / 0 FAIL`) certifies the `delta` and `a_*` brackets, `Phi_*(c)`, `Phi_vol(c)>8Phi_*(c)`, the `x_*` and `x_crit_vol` brackets, the generic rate, `delta_10/11` brackets, `R=26/5` works and `R=5` fails via exact integer powers, the `R_*` bracket, the floor-safe squared integer inequality, the direct-`c` rate, `L`, the rates and fixed-`t0` floors for `R=6,8,10,16,20,32,64,128`, `q_R>u^R` for every `R` (hence `g(R)<L`), monotonicity of `g` on the grid, the elementary-bound certificate, and the independent Bessel-series fixed-slice cross-check `X_1>23.0356c`. It also records the `219.93x` coefficient ratio versus the `189.53x` fixed-`t0` physical gap ratio.

**Missing actual-Wilson hypotheses (all OPEN):** (i) the tuned-box trace bound `(B_*(x_*))` (equivalently `(B_*(c))` or `E`, or its tuned-box form with parameter `t0`) for actual 4D SU(2) Wilson; (ii) trajectory/side matching between the exact-shooting sequence and the tuned sequence, including exact admissible side or pinned-box datum (floor smoothing is a separate open input); (iii) principal spectral convergence `(P)_s` if the continuum criterion is used; (iv) quoted Smith Lemma 10.75 / Prop. 10.76 / Hypothesis 10.16 and the existence/OS chain for continuum gap and Wightman/stress conclusions; (v) for the independent block-averaging route, `(H1)`, `(H2)_diag`, Def.-44 existence/nontriviality, and uniform AC regularity; (vi) exact interval quadrature for finite-slice entries and the corrected full-class block supremum. None of (i)-(vi) follows from another in the present state of knowledge.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
