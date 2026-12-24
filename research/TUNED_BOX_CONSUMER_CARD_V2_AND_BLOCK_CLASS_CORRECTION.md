# Tuned-box Wilson consumer theorem card v2, mass-gap rate schedule, and block-class correction

## Summary

This note updates the finite-volume consumer contract for the tuned-box Wilson trace criterion `X <= 1/8192` on the mass-gap route. It records the exact consumer-ready theorem statements and constants for Smith's defect `D`, the equivalent finite-volume condition `E`, quantitative dyadic mass-gap rates, and the independent `(H2)`/`BP_loc` route, with every missing actual 4D SU(2) Wilson hypothesis named. It adds a one-parameter mass-gap rate schedule obtained from exact-side tuned-box ascent, and corrects a claimed exact block-class supremum: that supremum is false as stated on the full one-sided block/PSD class, with an explicit 18-state finite-slice counterexample, while the weaker block-class obstruction `X_T > c` survives. No proof of the actual Wilson tuned-box trace bound, `E`, `(H2)`, or the mass gap is claimed; those remain open.

**Scope labels:** `PROVED` = finite PSTS algebra or exact rational/interval computation; `PROVED-CONDITIONAL` = proved implication with named open Wilson hypotheses; `COUNTEREXAMPLE` = explicit exact counterexample to a stated claim in its stated class; `OPEN` = actual 4D SU(2) Wilson statement.

## 1. Exact constants

- `c = 1/8192 = 1.220703125e-4`
- `delta = e^c - 1 = 1.220777633837710765035...e-4`
- `a_* = log(1/delta) = 9.010852311502157306091...`
- `2/137 = 0.014598540145985401`
- `C_* = 1708/25 = 68.32`, `q_max = C_*(2/137) = 3416/3425 = 0.997372262774 < 1`
- `log(3425/3416) = 0.00263119578786518...`
- `Phi_*(c) = 2.7942523523224948e-5`, `Phi_vol(c) = 2.3014909716850123e-4`
- `x_* = 2.7115718183142349e-3 = 22.213 c` (root of `Phi_*(x_*)=2/137`)
- `x_crit_vol = 9.5442790265896e-4` (root of `Phi_vol`; legacy, do not conflate)
- `R_* = 5.170790562716...`, `u = 32/63`
- `q_c = C_* Phi_*(c) = 0.0019090332071067284...`, `log(1/q_c) = 6.261158339362721...`
- `delta_10^max = 9.892663e-4 = 8.104 c > c`, `delta_11^max = 6.686121e-5 = 0.5477 c < c`

## 2. Single-box map `X -> D` (PROVED)

Let `R_s` be a normalized positive self-adjoint torus transfer operator (PSTS; actual Wilson transfer at `beta > 0` is a PSTS), `S >= 3` an integer, and `X := X_{(2S)^3}(S) = log Tr R_{(2S)^3}^S`. For the four mixed spatial tori `s_i(2S) = ((4S)^i, (2S)^{3-i})`, define `b_i(2S) = 2 X_{s_i(2S)}(2S) - X_{s_i(2S)}(4S)` and `D(2S) = sum_{i=0}^3 2^{3-i} b_i(2S)`.

**Theorem (sharp convex mixed-aspect map).** `D(2S) <= Phi_*(X)`, where
`Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`.

*Proof sketch.* Convex spatial elongation in each doubled direction gives `X_{s_i(2S)}(S) <= 3^i X`. Positivity and time-squaring give `theta_{s_i(2S)}(2S) <= (e^{3^i X}-1)^2`; dropping the nonnegative `-X(4S)` term yields the bound.

`Phi_*` is strictly increasing with `Phi_*(0)=0`; its unique root of `Phi_*(x_*)=2/137` satisfies `271157/10^8 < x_* < 271158/10^8`. At `X <= c`, `D(2S) <= Phi_*(c) = 2.7942523523224948e-5 < 2/137` (factor `522.4` below `2/137`).

**Do not conflate the two mixed-aspect functions.** The older volume-elongation bound `Phi_vol(x) = 2 sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}x}-1)^2)` gives `Phi_vol(c)=2.3014909716850123e-4 < 2/137` and root `x_crit_vol=9.5442790265896e-4=7.819c`; it is valid but more than `8x` weaker at `c`. The linear bound `D(2S) <= 512 X` gives `512c=1/16=0.0625 > 2/137`, so the quadratic mixed-aspect map is essential.

## 3. Smith `E` and exact-side ascent (PROVED-CONDITIONAL)

On the exact-shooting SU(2) sequence with odd block factor `L >= 13`, modulus `M_B`, spacing `a_N = L^{-N}`, and fixed admissible physical side `s in 2 M_B N`, let `S_N=sL^N` and `X_N^cub(s)=X_{(2S_N)^3}(S_N)`.

1. `E <=> (B_*(x_*))`, where `(B_*(x_*))` asserts `exists s in 2M_B N, K: forall N>=K, X_N^cub(s) <= x_*`. The forward direction uses `Phi_*(x_*)=2/137`; the reverse uses Smith dyadic doubling at `j=10`.
2. At `c = 1/8192`, `E <=> B_*(c)` existentially, but the forward dilation is `j=11`, not `j=10`: `delta_10^max = (25/1708)(3416/3425)^1024 = 9.892663e-4 = 8.104c > c`, while `delta_11^max = (25/1708)(3416/3425)^2048 = 6.686121e-5 < c`. No same-box equivalence is claimed.
3. **Along-tuning route.** Assume `(B_tun)`: `exists t0>0, N0, forall N>=N0 exists T0 in [3,N t0]` with `X(T0) <= c`. Choose a fixed integer/admissible `t1` with `T1 = N t1` exact and `t1/t0 >= R_* = 5.170790562716...`; then for all large `N`,
   `X(T1) < u^{t1/(2 t0)}/64 <= u^{R_*/2}/64 = x_*`, `u = 32/63`,
   hence `D(2T1) < Phi_*(x_*) = 2/137`, i.e. `D_N(h; 2t1) < 2/137`.
   Certified surrounding ratios: `t1/t0 = 26/5` works, `5` fails, `6` works. Literal `E` at fixed side `l0=2t1` needs the exact side `T1=N t1`; with floors one only gets `D` at moving sides `2 floor(N t1)` with limiting side `2t1`, which cannot be plugged into fixed-side Prop. 10.76 without a separate floor-smoothing input.

## 4. Quantitative mass-gap rate schedule (PROVED-CONDITIONAL)

Assume the static map, exact-side ascent, `(B_tun)`, fixed admissible `l0=2t1`, and ratio `R=t1/t0 >= R_*`. Then for all large `N`,
`D_N(h;l0) <= Phi_*(X(T1)) < Phi_*(X_R) <= Phi_*(x_*) = 2/137`, where `X_R := u^{R/2}/64`.
Put `q_R := C_* Phi_*(X_R)`, `C_*=1708/25`; then `q_R <= 3416/3425 < 1`, and Smith Lemma 10.75 / Prop. 10.76 give the uniform dyadic gap rate
`m_{l0} >= l0^{-1} log(1/q_R) = (1/(2t1)) log(1/(C_* Phi_*(u^{R/2}/64)))`.

The rate is strictly increasing in `R` on `R >= R_*`:

| route | `X` bound | `Phi_*` | `q=C_* Phi_*` | rate `x l0` |
|---|---:|---:|---:|---:|
| `E` only / worst case `D<=2/137` | - | `2/137` | `3416/3425` | `0.002631195787865` |
| tuned `R=26/5=5.2` | `<x_*` | `<=2/137` | `<=3416/3425` | `>=0.002631195788` |
| tuned `R=6` | `2.047615048371e-3` | `8.206164824658e-3` | `0.560645180821` | `0.578667049812` |
| tuned `R=8` | `1.040058437268e-3` | `2.070729041324e-3` | `0.141472208103` | `1.955651990354` |
| tuned `R=10` | `5.282836506757e-4` | `5.281605952450e-4` | `0.036083931867` | `3.321907613363` |
| tuned `R=16` | `6.923017938764e-5` | `8.976677691371e-6` | `0.000613286619874` | `7.396678162178` |
| tuned `R=20` | `1.786135139656e-5` | `5.968243892504e-7` | `0.000040775042274` | `10.107440372705` |
| direct fixed-side `X_N(l0)<=c` | `c` | `2.794252352322e-5` | `0.001909033207107` | `6.261158339363` |

The `R=16` and direct-`c` rows reproduce earlier pinned/direct constants, providing a cross-check; `R=20` gives a stronger pinned rate and `R=6` shows that a 16% larger ascent ratio than the minimal `R_*` raises the certified rate by about `220x`. At `R=R_*` itself the rate gain over the generic `log(3425/3416)/l0` vanishes, so consumers needing a quantitative rate should use a certified strict `R>R_*`.

**Consequences of `E` (PROVED-CONDITIONAL).** Assume `E` at admissible `l0` with uniform `D_N(h;l0) <= D_0 <= 2/137` for `N>=K` (in particular `D_0=Phi_*(X_R)` from the schedule or `2/137` worst case), and put `q=C_*D_0<1`:
- Dyadic doubling: `D_N(h;2^j l0) <= C_*^{-1} q^{2^j} <= (25/1708)(3416/3425)^{2^j}` for every `j>=0`.
- Uniform gap/thermal: every dyadic gap rate `m < l0^{-1} log(1/q)` is available; under the quoted Smith chain this yields Hypothesis 10.16, `ker H = C Omega`, `spec H subset {0} union [m,infinity)` plus clustering. Full continuum existence/Wightman/stress inputs remain separate and open.
- `E` is equivalent to the finite-volume criterion package up to dyadic dilation (`j>=12` for `E => FVC`) and gives zero-flux/twist/flux gap inequalities at the stated scales.

## 5. `(H2)` / block-averaging separation (PROVED separations; actual Wilson link OPEN)

The two mass-gap routes are independent; the slash in a combined consumer map is not an implication to both.

- `X <= c` is a single-box transfer-trace statement on an aspect-2:1 torus. It does not imply `(H2)`, `(H2)_diag`, `BP_loc`, `(H1)`, the Def.-44 diagonal limit/nontriviality, or AC regularity.
- **Separations in constrained/abstract classes:** a pure-link gauge flat-refinement model satisfies `(H2)` with constants `1` and `BP_loc(n,1)`, yet has `X = 3 log 2 = 2.0794415... >> c`; an i.i.d. time-slice massless scalar has `X=0` exactly, yet `BP_loc(n,varpi)` fails for every fixed `n>=2, varpi>0` on large `L`. Thus `X<=c` does not imply `(H2)/BP_loc`, and `(H2)` does not imply `X<=c` or `E`.
- **Conditional block-averaging consumer chain:** `(H1)+(H2)_diag` gives diagonal `BP(n_k,varpi)` with `varpi=min(1/2,1/C_A)/Gamma`; `BP_loc` forces covariance decay and continuum gap `m_*^imp=min(1/2,1/C_A)/(16 e^2 Gamma l)`. Def.-44 existence/nontriviality and uniform regularity are separate inputs, all open for actual Wilson.
- No implication is known in either direction between the finite-box trace route and the block-averaging route for actual 4D Wilson.

## 6. Block-class correction and finite-slice guard (COUNTEREXAMPLE; obstruction survives)

A parallel block-class analysis claimed that on the truncated 4D SU(2) Wilson `(1,1,1)` slice, over the one-sided class `0 <= K <= M I` (`M=e^{3 beta}`) on the full gauge-invariant space,
`sup_K X_T(D^{1/2} K D^{1/2}) = log dim H_N`, attained by `K=M D_min D_P^{-1}` zero on the omitted block `Q`, with `X_T = log(Tr R^T/lambda_max(R)^T)`.

**This exact formula is false as stated.** The proof's rank bound ("any nonzero eigenvalue of `R` is an eigenvalue of `P R P`, so `R` has at most `dim H_N` nonzero eigenvalues") fails whenever `K` has support on `ran Q`, which the stated class allows.

**Counterexample at `beta=1, N=1`.** `P_1` retains labels `n_i <= 1`, with `dim H_1=15`. Adjoin the 3-state cubic orbit `(2,0,0),(0,2,0),(0,0,2)` in `Q`, each with multiplicity `d(2,0,0)=1`. Exact rational Bessel enclosures give `c_0(1)=1.13031820798497`, `c_1(1)=0.271495339534077`, `c_2(1)=0.044336849848664`, hence
`c_2 c_0^2 = 0.0566456129088 > c_1^3 = 0.0200118452924 = D_min(P_1)`.
Define `K = M D_min D^{-1}` on the 18-state span `S = ran P_1 + orbit(2,0,0)`, zero outside `S` (diagonal in the electric basis, centre- and cubic-symmetric). On `S`, `D >= D_min`, so `0 <= K <= M I`, and `R = D^{1/2} K D^{1/2} = M D_min P_S` has 18 equal nonzero eigenvalues. Therefore for every integer `T >= 1`,
`X_T = log 18 = 2.890293... > log 15 = log dim H_1 = 2.708035...`, contradicting the claimed equality.

**Stronger bound.** Taking `R = M min(D,D_min)` diagonal in the `D` eigenbasis (equivalently `K = M min(I, D_min D^{-1})`) gives `lambda_max(R)=M D_min` and, at `T=1`,
`Tr R / lambda_max(R) = 18 + sum_{D<D_min} D/D_min >= 34.112364...` (certified sum over states with `n_i <= 4` and multiplicities `d(n)`, omitted terms nonnegative), so `X_1 >= log 34.112364... >> log 15`.

**Disposition.** The exact supremum, the `K*`-attainment claim, the `PROVED-EXACT` label, and the exact `M_eff=dim H_N-1` claim are withdrawn; the true full-class supremum is strictly larger and is not determined here. What survives: there exists an admissible block-class `K` with `X_T > c` at every `beta>0, N>=1, T>=1` (already `log 18 > c`), so block/PSD-only data cannot prove `X_T<=c`; and block/PSD data cannot certify the multiplicity criterion `q_T - log M_eff >= a_*` (the equal-eigenvalue extremal has `q_T=0`, `M_eff>=17`). If `K` is restricted to operators supported on `ran P_N` (zero on `Q`), the `log dim H_N` statement is trivially true, but that is not the class stated.

**Finite-slice guard.** A sectorwise PSD-index certificate gives `T_cert(3/2)=16=T_min` and `T_cert(2)=27` on the fixed `(1,1,1)` slice, `nmax=4`, `beta=3/2,2`, conditional on stored floating quadrature eigenvalues padded `1+/-1e-10` relative; exact interval quadrature and any principal-box/actual-Wilson upgrade remain open. For actual Wilson at `beta_W>=264`, `c0=beta_W/2`, `eps=12(log c0+5.42)/c0`, `T>=3`, and the sharpened threshold `T^4 eps < V_T=(3/16)d_T/(d_T+6/T^2)`, `d_T=1-e^{-a_*/T}` (the older `16T^4 eps<=3/32` factor is non-sharp), one has `X_T > c`; the excluded window is `T <= Theta((log N/log log N)^{1/4}) = o(Ns)`. Fixed/slow boxes cannot supply the tuned-box bound; the principal box lies outside this no-go region and is not decided by it.

## 7. Exact checks and open hypotheses

A pure standard-library deterministic checker (`checks.py`, fixed-point outward-rounded `exp`/`log1p`, exact `Fraction`/integer comparisons; `32 PASS / 0 FAIL`) certifies the `delta` and `a_*` brackets, `Phi_*(c)`, `Phi_vol(c)>8Phi_*(c)`, the `x_*` bracket, the direct-`c` rate `6.261158339...`, the ratio tests `26/5` works and `5` fails, the exact rational `X_R` values and interval rates for `R=6,8,10,16,20` (including monotonicity, `R=16` matching `7.396678162...`, and `R=20>10`), the Bessel values `c_0,c_1,c_2`, the inequalities `c_2 c_0^2 > c_1^3`, `dim H_1=15` plus 3 orbit states, `log18>log15>c`, the `T=1` ratio lower bound `>=34.112364`, `3log2>2>c`, and `C_*(2/137)=3416/3425`, `delta_10>c>delta_11`.

**Missing actual-Wilson hypotheses (all OPEN):** (i) the tuned-box trace bound `(B_*(x_*))` (equivalently `(B_*(c))` or `E`) for actual 4D SU(2) Wilson; (ii) trajectory/side matching between the exact-shooting sequence and the tuned sequence, including exact admissible side or pinned-box datum (floor smoothing is a separate open input); (iii) principal spectral convergence `(P)_s` if the continuum criterion is used; (iv) quoted Smith Lemma 10.75 / Prop. 10.76 / Hypothesis 10.16 and the existence/OS chain for continuum gap and Wightman/stress conclusions; (v) for the independent block-averaging route, `(H1)`, `(H2)_diag` / `(H2)-W`, Def.-44 existence/nontriviality, and uniform AC regularity; (vi) exact interval quadrature for finite-slice entries and the corrected full-class block supremum. None of (i)-(vi) follows from another in the present state of knowledge.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
