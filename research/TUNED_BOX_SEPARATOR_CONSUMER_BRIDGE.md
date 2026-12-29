# Certified consumer bridge for local reflection-positive and PSTS tuned-box separators

## Summary

This note certifies, in exact rational and directed-rounding interval arithmetic, the consumer bridge between the tuned-box trace criterion `(B_tun)` and the Smith defect criterion `E`, together with the two model-class separators that determine which hypotheses are genuinely missing for four-dimensional SU(2) Wilson theory. The bridge constants are bracketed independently; an explicit analytic positive symmetric torus system (PSTS) is exhibited for which the full chain `(B_tun) => D(2T_1) < 2/137` fires non-vacuously at the same scale; and explicit local reflection-positive and abstract-PSTS families fix the exact pass/fail boundaries. None of these model-class statements proves or refutes `(B_tun)`, `E`, the mass gap, `(H2)`, `(H1)`, `BP_loc`, or the Clay problem for actual four-dimensional SU(2) Wilson theory; those remain open.

## 1. The bridge

Let `c = 1/8192`, `delta = e^c - 1`, `a_* = log(1/delta)`, and let `Z` be a normalized positive symmetric torus system with `X_s(T) = log Tr R_s^T`, `X(T) := X_{(2T)^3}(T)`, `D_s(T) = Z_s(T) - 1`. The tuned-box datum is

```
(B_tun):  exists t0 > 0, N0:  for all N >= N0 exists integer T0,
          3 <= T0 <= N t0,   X(T0) <= c = 1/8192.
```

The consumer chain has four proved algebra steps and two open actual-theory inputs.

1. **Same-scale ascent.** If `X(T0) <= c`, then for every integer `T >= T0`,
   `X(T) <= G(c) <= H(c) := (2187/512) c + (e^{27c} - 1)^2 = 5.3232025110664e-4 < 533e-6 < x_*^{MAC} = 2.7115718183e-3`.
   This uses convex elongation (the PSTS permutation symmetry, positivity and time-convexity), time-squaring `D_s(2T) <= D_s(T)^2`, and time-convexity of `T -> log Tr R_s^T`.
2. **Static mixed-aspect consumer map.** For `S >= 3`,
   `D(2S) := sum_{i=0}^3 2^{3-i} [2 X_{s_i(2S)}(2S) - X_{s_i(2S)}(4S)] <= Phi_*(X_{(2S)^3}(S))`,
   where `s_i(2S) = ((4S)^i, (2S)^{3-i})` and
   `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`.
   Certified brackets: `Phi_*(c) = 2.7942523523225e-5 < 2/137`; `Phi_*(533e-6) = 5.37690260058e-4 < 2/137`, a margin of `27.1505`.
3. **Smith defect.** Under the exact-side/trajectory match (`l_0 = 2t_1` admissible, `T_1 = N t_1` exact, no floor), steps 1-2 give `D(2T_1) < 2/137`, i.e. `E`. The constants are `C_* = 1708/25`, `q_N = C_* D_N`, `q_max = 3416/3425`, `log(3425/3416) = 0.00263119579...`; dyadic dilation at `j = 10` gives `delta_10^max = 9.892662648e-4 > c`, at `j = 11` gives `delta_11^max = 6.686121378e-5 < c`.
4. **Equivalent thresholds.** `x_*^{MAC} = 2.7115718183e-3` is the unique root `Phi_*(x_*^{MAC}) = 2/137`; the single-cubic equivalence `E <=> (B_*(x_*^{MAC}))` holds, and at `c = 1/8192` the forward dilation is `j = 11`. The older pressure threshold `x_*^{(v4)} = log(2/(1+e^{-1/14341})) = 3.486446438e-5` satisfies `x_*^{(v4)} < c`.

All brackets are certified by exact rational arithmetic and 160-digit decimal arithmetic with an outward guard of `10^-130`; the Bessel enclosures use positive-term series with geometric tails.

## 2. Explicit non-vacuous PSTS witness

For `q = 2` and `A = 113/100`, let `alpha_N = A/N^4` and define, for `n = (n_1,n_2,n_3,n_4)` with all `n_mu >= 3`,

```
Z_N(n) = 1 + (q - 1) exp(-alpha_N n_1 n_2 n_3 n_4).
```

This is a PSTS: the exchange axiom (P1) holds because the product is permutation-symmetric, and (P2) holds with `T_s` having eigenvalues `1` (once) and `exp(-alpha_N V(s))` (multiplicity `q - 1`), `V(s) = s_1 s_2 s_3`.

- **`(B_tun)` at `t0 = 1` with `T0 = N`:** `8 alpha_N T0^4 = 8A = 226/25 = 9.04 > a_*`, so `X_{N,N} = log(1 + e^{-226/25}) in (1.18563807488e-4, 1.18563807488e-4) < c` for every integer `N >= 3`.
- **Static consumer at `S = 3`:** direct evaluation on the four mixed tori gives `D(2S) in (2.249446905e-7, 2.249446905e-7) <= Phi_*(X) <= Phi_*(c) < 2/137`, with actual `D(2S)` equal to `124.2` times below `Phi_*(c)`. Squaring positivity `D_s(4S) <= D_s(2S)^2` and convex elongation `X_{t_i}(S) <= 3^i X(S)` hold on all four tori.
- **Same-scale conclusion:** `X(T_1) = 1.185638e-4 <= 533e-6`, so `t_1 = t_0 = 1` needs no ascent ratio.

Thus the abstract chain `(B_tun) => D(2T_1) < 2/137` is realized by an explicit analytic PSTS.

**Boundary.** The critical constant at `t0 = 1` is `A_c = a_*/8 in (1.12635653893776, 1.12635653893777)`. `A = 113/100` passes; `A = 112/100` fails at `t0 = 1` because `8A = 8.96 < a_*`, with `X_fail = log(1 + e^{-8.96}) in (1.28438005221e-4, 1.28438005221e-4) > c`, but passes at `t0 = 2` because `8A t0^4 = 143.36` and `X < 10^-60`. Inside the PSTS class, `(B_tun)` is therefore a marginal scale-fixing condition, not a consequence of positivity or symmetry.

## 3. Local reflection-positive separator

For integers `q >= 2` and `0 < r < 1`, let `T(r) = r I_q + ((1-r)/q) J_q`. It is symmetric, entrywise strictly positive, stochastic with simple Perron eigenvalue `1` and eigenvalue `r` of multiplicity `q - 1`. On the 4D lattice torus `(Z/2T Z)^3 x Z/T Z`, take the nearest-neighbour time-only transfer operator `R_{N,T} = T(r_N)^{otimes (2T)^3}` with `r_N = 1 - gamma_N/N`.

- **Exact trace:** `X_{N,T} = (2T)^3 log(1 + (q-1) r_N^T)`.
- **Dichotomy:** `(B_tun)` holds if and only if `gamma_N -> infinity`. If `gamma_{N_j} <= G` along a subsequence, then for every fixed `t0 > 0` and all large `j`, `X_{N_j,T} > c` for every integer `3 <= T <= N_j t0`.
- **Certified rational witness:** `q = 2`, `r_N = 1 - 1/N` (`gamma_N = 1`), `t0 = 1`: for every `N >= 2` and `3 <= T <= N`, `X_{N,T} >= 216 log(5/4) > 216/5 = 43.2 > c` (certified by `(1-1/N)^N >= 1/4` and `e^{1/5} < 5/4`); for `t0 = 2`, `X_{N,T} > c` on `3 <= T <= 2N` (certified by `e^{1/17} < 17/16` and `216/17 > c`).
- **Positive control:** if `r_N <= 1 - gamma_0` for a fixed `gamma_0 > 0`, the same product family satisfies `(B_tun)` with `T0(N) = ceil((log((q-1)/delta) + 3 log N)/gamma_0)`.
- **Not a PSTS:** the local family violates the exchange axiom (P1); with `q = 2`, `r = 1/2`, `(9/8)^8 = 2.565785... != (5/4)^12 = 14.551915...`. It is a valid local, reflection-positive, strictly positive, unique-vacuum four-dimensional lattice spin transfer family with a uniform positive physical gap, yet `(B_tun)` fails.

Consequently, locality, reflection positivity, strict positivity, a unique vacuum, and a positive lower bound on the physical gap do not imply `(B_tun)`. A proof for actual Wilson theory must use an additional input absent from this family, such as the PSTS exchange symmetry (which actual Wilson theory possesses) together with a quantitative gap-rate/multiplicity bound, or genuine spatial coupling and extensivity.

## 4. Class-only two-sided operator extremum

On a finite lattice with positive diagonal operator `D` with eigenvalues `d_0 >= d_1 >= ... > 0`, `m = e^{-beta P}`, `M = e^{beta P}`, and `T_D = D^{1/2} K D^{1/2}` for a positive gauge-invariant `K` with `mI <= K <= MI`, put `X_T(K) = log(Tr(T_D^T) / lambda_max(T_D)^T)`. Then

```
min_{mI <= K <= MI} X_T(K) = log(1 + e^{-2 beta P T} sum_{i>=1} (d_i/d_0)^T),
```

attained at `K_* = mI + (M-m)P_0`, which is an operator and not multiplication by a class function. At `beta = 1`, `L = 1`, with `r_n = I_{n+1}(1)/I_1(1)`, `S_T = sum_{n>=0} (2n+1)^2 r_n^T` and `A_T = e^{-6T}(S_T^3 - 1)`, a certified rational Bessel computation gives `S_1 = 4.423925318`, `S_2 = 1.558870650`, `S_3 = 1.126231900`, `A_1 = 0.212134467 > delta`, `A_2 = 1.71311504e-5 < 0.141 delta`, `A_3 = 6.526208e-9 < 6e-5 delta`; the invariant low sector gives `e^{-6} Q_1 = 0.002815929 > delta` with `Q_1 = 3r_1 + 6r_1^2 + 5r_1^3`, while `e^{-12} Q_2 = 1.1920395e-6`. Hence the class infimum of `X_T` exceeds `c` at `T = 1` (lower bound `23.0357 c`) and falls below `c` at `T = 2, 3`. No proof using only `mI <= K <= MI` and the spectrum of `D` can certify the tuned-box ceiling at `T >= 2`; actual Wilson theory needs a Wilson-specific lower bound on its multiplication operator. This statement concerns the relaxed class, not actual Wilson `X_T`.

## 5. Proof chain and missing hypotheses

The unique minimal chain to the Clay target has eight open leaves:

```
{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}
```

with eight singleton cuts; the all-group lift adds one leaf (`9` leaves, `9` cuts). The gap target has seven alternative bundles (sizes `1,2,3,3,3,4,5`) and eighteen minimal cuts, every one containing `E_WILSON`; six alternative bundles are Wall-II inputs independent of `E_WILSON`. The tuned-box work touches only the `E_WILSON` leaf.

**Explicit missing hypotheses for actual 4D SU(2) Wilson theory:**

1. `(B_tun)` along the asymptotic-freedom tuning (equivalently `(M°)` along the tuning, or the moving-box pressure bound `(P)` along the tuning), or the pinned-box version.
2. Exact-side/trajectory matching between the tuned sequence and the exact-shooting sequence, with admissible `l_0 = 2t_1` and exact `T_1 = N t_1`; floors give only a moving-side defect.
3. Quoted Smith inputs for the mass-gap chain: dyadic doubling (Lemma 10.75), gap/thermal consequence (Proposition 10.76, Hypothesis 10.16), and continuum existence/OS/Wightman/stress inputs.
4. For `(H2)_diag`, `(H1)`, and `BP_loc`: their own inputs (diagonal limit and nontriviality, uniform regularity, `BP_loc` along the tuning, or the Cube-D / all-tori / mixing alternatives). There is no implication in either direction between the single-box trace criterion and these Wall-II inputs; the flat-refinement model satisfies `(H2)` and `BP_loc` with `X = 3 log 2 >> c`, while an i.i.d. time-slice massless scalar has `X = 0` and fails `BP_loc`.
5. Fixed and sub-principal boxes cannot supply `(B_tun)` along the tuning: for each fixed `T`, `liminf_{beta -> infinity} X(T; beta) >= log 2`.

## 6. Reproducibility

All checks are pure Python 3 standard library, deterministic, with no file or network reads. The certificate has 58 named checks (constants, local and PSTS separators and witnesses, end-to-end consumer instance, Bessel class-extremum re-certification, proof-chain antichain enumeration) plus 10 injected-corruption controls, all rejected. Selected certified values: `delta in (0.0001220777633837710, 0.0001220777633837711)`; `a_* in (9.010852311502157, 9.010852311502158)`; `Phi_*(c) = 2.7942523523225e-5`; `H(c) = 5.3232025110664e-4`; `Phi_*(533e-6) = 5.37690260058e-4`; `q = 28(e^{27c}-1) = 0.0924374047204`; `log(1/q) = 2.381223569`; `I_1(1) in (0.565159103992, 0.565159103993)`; `r_1 = 0.240193724...`; `Q_1 = 1.1360268...`.

**Scope statement.** The finite algebraic and interval statements above are proved within their stated model classes. The implications to Smith's defect criterion and gap are conditional on the named open actual-Wilson inputs. Actual four-dimensional SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, `(M°)`, Smith `E`, the mass gap, `(H2)`, `(H1)`, `BP_loc`, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
