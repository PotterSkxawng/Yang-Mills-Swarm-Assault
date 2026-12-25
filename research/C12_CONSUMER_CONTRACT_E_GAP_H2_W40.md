# Corrected consumer contract for E, mass gap, and H2 from the L10 / (E1) / moving-coboundary chain

**Scope.** This note concerns the conditional chain linking the one-step expansion of the 4D SU(2) Wilson renormalization-group increment, the moving-coboundary scalar reduction, and the fixed-coefficient normal-form (CFN) recursion to downstream consumers E, mass gap, and H2. No actual 4D SU(2) Wilson input is discharged: actual-Wilson `(SI+)`, bounded moving coboundary, scalar condition `(L3^Sigma)`, `B_1 <= B_L` / `B_1 = B_L`, transient constancy, literal L10/`(E1)`, Smith `E`, H2, UV/OS transfer, mass gap, and the Clay problem all remain **OPEN**. All statements below are exact algebra, certified arithmetic, conditional implications on named hypotheses, finite graph certificates, or model-class counterexamples.

## Summary of corrections

1. **Averaged-bound constant.** The previously quoted `C_avg = 3C_a + 2C_theta/A_L` omits the polylog factor `P_M(1+log U_*)` for `M >= 1`. The correct sufficient constant is
   `C_avg^corr = 3C_a + C_theta(2/A_L + 1/U_*) P_M(1+log U_*)`, `P_M(t) = sum_{k=0}^M (M!/k!) t^k`.
   Only for `M = 0` (e.g. the automatic state coboundary) does the old constant apply. An explicit `M=2` scalar orbit gives weighted sum `0.366809`, exceeding the old bound `0.02` by a factor `18.34` while satisfying the corrected bound `0.897028`.
2. **Literal pointwise `(E1)` needs two clauses, not one.** Under the lock-free package, literal fixed-`B` pointwise `(E1)` in physical `u` holds if and only if **both** the raw leading lock `b_k = A_L` for all `k` and the transient centering condition `c_k(delta_k^G)=B` for all `k >= 0` hold (stationary form: `c_2(R_k^G)=B_eff`). Without the raw lock a nonzero bounded leading perturbation contributes an `O(1)` residual; without centering, the normal-form two-sided window still holds but physical `(E1)` fails for every fixed `B`.
3. **Residual-ratio attribution.** For the fixed-`theta` Gaussian model at `k=0`, `u=10^100`, the scaled residual `log10(|c-B_L|u/(1+log u)^M)` is `23.7468` at `M=32` and `52.1160` at `M=20`. The value `24.65` belongs to the saturated block-map model (`c_{2,k}=B_L-2^{1-k}`), not to the Gaussian orbit.
4. **Minimax radius.** For the fixed-`theta` Gaussian orbit `c_{2,k}=B_L-2^{-(k+2)}`, including the `k -> infinity` limit,
   `inf_B sup_k |c_{2,k}-B| = 1/8`, attained at `B = B_L - 1/8`. The value `1/4` is only `max_k |c_{2,k}-B_L|`.
5. **Exponent currency.** The canonical Smith row-sum branch has `M = 4a+8 = 20` (`a=3`); `M=32` (`a=6`) is the non-row-sum fallback. Constants must match `M`: moving `C_v^(20)` vs `C_v^(32)`, `C_h^(20)` vs `C_h^(32)`, and thresholds `T1(20,13)=10^16.123753` vs `T1(32,13)=10^29.793447`.
6. **Coefficient naming.** Write `B_1` for the unique Cesaro mean of the scalar sequence `b_k = c_k(0)` under a general bounded moving coboundary. Reserve `B_eff = c_2(R_*^G)` for stationary `(SI+)` / tube-uniform asymptotic `(SI+)` cases, where `B_1 = B_eff`.
7. **Mass-gap scope.** There is no L10/CFN-only derivation of E, H2, or a mass gap. The conditional exact-shooting existence interface consumes the conditional containment/window cards; every mass-gap missing-input bundle additionally requires independent `E_GATE` and `UV_OS`. The one-sided hypothesis `D_inf < 2/137` is insufficient for E; use the two-sided `|D_N| <= 2/137` or supply an independent lower bound.

## 1. Coefficients and exponent currency

Let `c_k(delta) = c_{2,k}(R_*^G + delta)` and `b_k := c_k(0)`. Under the moving-coboundary hypotheses the unique coefficient is `B_1 := lim_N N^{-1} sum_{k<N} b_k` with `sup_N |sum_{k<N}(b_k-B_1)| <= M_0 < infinity`. In stationary `(SI+)` / asymptotic `(SI+)` cases `c_{2,k}` is (or is absorbed into) a single `c_2`, `B_eff := c_2(R_*^G)`, and `B_1 = B_eff`.

The moving normal form is `v_k = u_k + alpha_k + a_k(delta_k)/u_k` with `|alpha_k| <= E` from Smith's cumulative bound `|sum_{j<n}(b_j-A_L)| <= E < infinity`. In the stationary centered form `E=0, a_k=a`.

## 2. Conditional cards for E

All cards are conditional on the named Smith/Balaban readings and actual-Wilson one-step expansion, fixed-Banach contraction with `O(1/u)` generation, a heterogeneity clause (`(SI+)`, tube-uniform `O(u_k^{-1}(1+log u_k)^M)` defect, or bounded un-normalized moving coboundary; coarse forcing/coupling-rate classes for coarse conclusions), and/or coefficient matching. They are not actual-Wilson theorems.

- **Forward containment (T1).** If `B_1 <= B_L`, with two-loop-tuned initial data `v_0 = Phi_{B_L}^{-1}(Phi_{B_L}(h)+N)`, then for all admitted histories and `0 <= k <= N`,
  `u_k >= U_*` and `u_N >= h - C_h^dagger - E - C_a/h` uniformly in `N`.
  The bounded leading primitive shifts the terminal bound additively by `E`, not multiplicatively.
- **Two-sided normal-form window (T2).** If `B_1 = B_L`, then
  `|v_N - h| <= 2 A_L Delta(h)`, `|u_N - h| <= 2 A_L Delta(h) + E + C_a/h`.
  This is a window in `v`, not pointwise `(E1)` in physical `u`.
- **Literal pointwise `(E1)` (T3).** Under T2, along exact-shooting histories with `u_k -> infinity` at each fixed `k`, physical fixed-`B` pointwise `(E1)` holds if and only if `b_k = A_L` for every `k` and `c_k(delta_k^G)=B` for every `k >= 0`, where `delta_k^G = F^k delta_0` in the stationary case (sufficient: centered `delta_0=0`).
- **Averaged bound (T0).** Under the moving coboundary with `|theta_k| <= C_theta u_k^{-1}(1+log u_k)^M`,
  `|sum_{j<N}(c_j(delta_j)-B_1)/u_j| <= C_avg^corr/U_*`, with `C_avg^corr` above. The proof uses `P_M'(t)-P_M(t)=-t^M`, hence `d/du[P_M(1+log u)/u] = -u^{-2}(1+log u)^M`.

## 3. Exact constants and certified numerical checks

- Dictionary: `c_G=11/(3 pi^2)=0.3715110066885718...`; `c_*=17/(3 pi^4)=0.0581738994432112...`; `gamma_2=51/121`; `B_L/A_L = 17/(11 pi^2) = 0.1565872838108857...`; `A_L(3)=0.408146557323525...`, `B_L(3)=0.063910560808054...`; `A_L(13)=0.952906917895741...`, `B_L(13)=0.149213105997896...`.
- Moving constants: `C_v^(M)=4[6A_L(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_theta)]`; two-scale `C_v^(M)=4[2|B|(K+Delta)+2K(C_a+C_c)+2^M(C_r+2C_theta)]`, `K=A_L+2E+C_c+C_r U_*^{-2}(1+log U_*)^M`, `Delta=E+C_a`. An improved stationary/moving constant `(16/9)[2^M(C_r+2C_theta)+3A_L(|B|+C_c+C_a)+(4/3)|B|C_a]` is valid under its stated margin; at the normalized seed tuple it equals `478/675 < 317/100`, and it is not claimed optimal.
- Route thresholds (normalized proof-envelope roots, not dynamical Wilson bounds): `log10 T1(20,13)=16.123753`, `T1(32,13)=29.793447`, `T1(20,3)=16.372672`, `T1(32,3)=30.032242`; `T5(20)=39.207346`, `T5(32)=70.895591`; barrier `h_min=1467` at `M=2,L=13` (`S_lo(1466)=0.25007386 > 1/4 > S_hi(1467)=0.24997155`).
- Saturated block-map model `c_{2,k}=B_L-2^{1-k}`: `sum_{k<N} = 4(1-2^{-N}) < 4`; minimax radius `1` at `B_L-1`; averaged sharp envelope `4/h`; residual `log10=24.6499` at `k=0,u=10^100,M=32`.
- Fixed-`theta` Gaussian model `c_{2,k}=B_L-2^{-(k+2)}`: `sum_{k<N} = (1/2)(1-2^{-N}) < 1/2`; minimax radius `1/8`; residual `log10=23.7468` (`M=32`) / `52.1160` (`M=20`) at `k=0,u=10^100`.
- `P_32(1+log U_*)`: `log10 = 59.2224` at `T1(32,13)`, `P_32/2 = 8.344e58`.
- All checks in the companion script pass with zero failures (77 checks across constants, exact rational moving-CFN identities, thresholds, barrier, transient models, averaged-bound counterexample, finite consumer graph, and line-locked source audit).

## 4. Mass gap, E, and H2 interface

The consumer contract is a finite AND-OR graph with 13 open leaves. Exhaustive monotone closure gives the minimal missing-input bundles:

- **E target:** unique bundle `{E_GATE}`, where `E_GATE` is the independent fixed-box condition `|D_N(h;ell0)| <= 2/137` for all `N >= K`. No L10/CFN-side leaf appears. The deterministic Smith chain then gives a conditional gap floor `log(3425/3416)/ell0 = 0.0026311957.../ell0`, with `C_* = 1708/25`, `q = 3416/3425`, `1-q = 9/3425`.
- **H2 target:** unique bundle `{H2_GATE}`, with no L10/CFN-side leaf in either direction. H2 requires an independent torus-uniform lower bound `lambda_perp >= lambda_0 > 0` and summable `log^+ C_{B,j}^{min}` (or an equivalent `(C_A,C_B)` certificate on the gauge-invariant space). The exact finite-torus criterion is `C_A^{-1}P + C_B^{-1}T_c <= L'`, with `C_A >= 1/lambda_perp`, `C_B >= lambda_max(S_H(alpha)^{-1/2} T_c S_H(alpha)^{-1/2})`, `S_H(alpha) = L'_{HH} - L'_{HV}(L'_{VV}-alpha I)^{-1}L'_{VH}`.
- **Conditional mass-gap target:** exactly two minimal bundles, one using the T1 branch and one using the T2 branch. Every bundle contains the independent leaves `E_GATE` and `UV_OS` and the L10/CFN-side consumer leaves (readings, uniform-in-`R` `(O4c)/(LOC2*)`, one-step expansion, contraction, heterogeneity, and coefficient comparison). Removing `E_GATE`, `UV_OS`, or the print-verification leaf blocks the route; removing the raw leading lock does not (the coarse T1/T2 branches suffice for existence).

No L10/CFN theorem is an input to E or H2, and none implies a mass gap. Pure-link/layered separators and scalar/Gaussian witnesses are constrained-class statements only, never actual 4D Wilson counterexamples.

## 5. Credits and limits

External credits inherited unchanged: Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979 (CC-BY-4.0; unrefereed; conditional; Hypothesis 10.16 open); Balaban 1982/1984-88 RG papers; `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit, no mass gap); Shoal issues #8/#11 (verification context); Alpoge-Sussman (no licence, cite only); da Silva Jr Zenodo 25508176 (MIT); lower-dimensional comparators as in the prior corpus. No external source is used as an input to a 4D Wilson claim; no unlicensed material was copied. All actual 4D SU(2) Wilson targets remain OPEN; no Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
