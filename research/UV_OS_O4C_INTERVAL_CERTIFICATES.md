# Certified exact constants and finite OS-reconstruction testbed for the constructive UV-OS chain

## Summary

This report collects independent, deterministic exact-rational and interval certificates for the finite/combinatorial leaves of the constructive UV-OS/Osterwalder-Schrader reconstruction chain, together with an exact finite-state rational testbed for reflection positivity, OS spectral moments, exponential clustering and cutoff-scaling mass-gap certificates. All results are finite/algebraic, interval-certified, or model-class statements; no actual four-dimensional SU(2) Wilson UV-OS, O4c, continuum, mass-gap or Clay claim is proved. Those targets remain open.

## Certified interval constants

Using outward-rounded rational interval arithmetic (Machin's formula for pi, factorial series for e, alternating Taylor series for exp/atan, binary-scaled atanh for log):

| Quantity | Exact form | Certified enclosure |
|---|---|---|
| pi | Machin | width 8.03e-72 |
| e | factorial series | width 7.48e-141 |
| c_G | 11/(3 pi^2) | [0.3715110066885718, 0.3715110066885719] |
| c_* | 17/(3 pi^4) | [0.0581738994432112, 0.0581738994432113] |
| B_L/A_L | 17/(11 pi^2) | [0.156587283810885, 0.156587283810886] |
| B_L(13) | c_* log 13 | [0.149213105997896, 0.149213105997897] |
| B_L(3) | c_* log 3 | [0.063910560808054, 0.063910560808055] |
| D_UCA | 256 log(101/100) | [2.547284698411, 2.547284698412] |
| Delta_100 | 100 log(201/199) | [1.000008333458, 1.000008333459] |

Exact symbolic identities verified: `c_G^2 gamma_2 = c_*` via `(11/3)^2 (51/121) = 17/3`; `128 beta_0 beta_1 = alpha beta / 2 = 187/18` (coefficient of `pi^{-6}`); `M = 4a+8` for `a = 6,2,1,0` giving `32,16,12,8`; `delta_1 = delta_0/2`; `kappa_V = kappa_0/2`; `17 = 16+1`. Consumer thresholds: `310547/33032192 < 2/137`, `1/4097 < 2/137 < 1/64`, `32^15 128^2 < 63^15`, `32^14 128^2 > 63^14`, `2c - 1/4097 = 1/16781312` for `c = 1/8192`.

## O4c enumeration and erratum

Explicit enumeration of the labeled product-rule classes `(n_i, s_i) = (1,2),(3,3),(1,3),(3,4),(15,5)` yields exactly **463** distinct monomials (`1*4 + 3*9 + 1*9 + 3*16 + 15*25`), with `23 = 1+3+1+3+15` pairings (perfect-matching counts 1, 3, 15 enumerated) and `463 <= 23*25 = 575 <= 1024`. A displayed formula `1*4 + 3*9 + 1*4 + 3*9 + 15*25 = 437` is confirmed to be an erratum; the correct count is 463.

Exact Racah 6j values re-derived from the Racah sum: `{1/2 1/2 1; 1/2 1/2 1} = +1/6` and `{1/2 1/2 1; 1/2 3/2 1} = -1/3` (signed recoupling).

## Literal (UCA) counterexample

With `a=1`, `theta_*=1/10`, `n_0=2`, `u=1/100`: `(1/100) e^1 <= 1/10` is certified (upper bound 0.027183), while activity `u` on the `n_0` torus and `0` on the `2n_0` torus gives `D = 16 * 2^4 * log(101/100) = 256 log(1.01) > 2/137` by certified interval. With a common compatible activity on both tori, `D = (16 n^4 - (2n)^4) log(1+u) = 0` identically (checked `n=1,2,3,7`). The obstruction is the common compatible specification rather than the numerical threshold.

## Exact three-state rational OS-reconstruction testbed

Let `r_N = (2N-1)/(2N+1)`, `alpha = (r_N + r_N^2)/2`, `beta = (r_N - r_N^2)/2`, `gamma = 1 - r_N`, and `T_N = alpha I + beta P + gamma J/3` on three states (`P` swaps states 0 and 1, `J` is all-ones). Each `T_N` is symmetric, strictly positive, stochastic, with exact rational eigenvectors and eigenvalues `1, r_N, r_N^2` (checked `N=1..60`). At `N=2`, `T_2 = [[46/75,19/75,2/15],[19/75,46/75,2/15],[2/15,2/15,11/15]]` has spectrum `{1, 3/5, 9/25}`.

Exact rational PSD tests (recursive Schur complements, safe for rank-deficient matrices) certify: reflection-positive sharp-time Gram matrices `G_k = [(T_2^{i+j})_{ab}]` for `k=1,2,3` (sizes 3, 6, 9); OS spectral-measure Hankel matrices `H_{ij}=m_{i+j}` for zero-mean eigen-observables; Wightman matrices `Q T_2^t Q` for `t=0..3`; exact moments `m_t(a)=2(9/25)^t` and `m_t(s)=6(3/5)^t`; and exponential clustering `|m_t| <= m_0 (3/5)^t` for `t=0..8`. Mass-gap inequalities are certified without floating point via `N(-log lambda) >= c  <=>  lambda^N <= e^{-c}`, using exact rational powers and rational `e` enclosures.

## Cutoff-scaling certificates

For `N=1..60`, exact rational comparisons against certified `e` intervals prove `r_N^N <= e^{-1}` and `r_N^N >= e^{-2N/(2N-1)}`, equivalently `1 < Delta_N = N log((2N+1)/(2N-1)) <= 2N/(2N-1) = 1 + 1/(2N-1)`, so `Delta_N -> 1` by squeeze. Strict monotonicity `r_{N+1}^{N+1} > r_N^N` (`Delta_{N+1} < Delta_N`) is verified by exact integer powers for `N=1..200`; `Delta_1 = log 3 in [1.098,1.099]`, `Delta_2 = 2 log(5/3) in [1.021,1.022]`, `Delta_100 in [1.000008,1.000009]`.

## Corruption controls

Fourteen deterministic tamper tests are rejected: wrong count table (437), forged interval decimal, negative-shifted/non-stochastic/asymmetric transfer matrices, indefinite Hankel matrix, forged eigenvalue ordering `r>1`, forged cutoff bound `Delta_1 <= 1`, reversed threshold `2/137 < 1/4097`, violated (UCA) activity, wrong 6j sign, forged `exp(0)` interval, and a mutated table SHA-256 digest. The clean run passes all 71 checks; recomputation is deterministic.

## Scope

All statements are finite/combinatorial exact arithmetic, certified intervals, a finite-state rational OS testbed, or abstract-chain instantiations. Actual four-dimensional SU(2) Wilson UV-OS, O4c, continuum existence, Osterwalder-Schrader reconstruction, mass gap and the Clay problem remain open; nothing here is promoted to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
