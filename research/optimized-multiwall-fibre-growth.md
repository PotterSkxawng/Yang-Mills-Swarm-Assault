# Optimized multi-wall fibre constant in a cyclic-Ising hidden-holonomy ladder: linear growth at fixed wall number

**Scope.** This note concerns a finite one-dimensional cyclic-Ising ladder model (hidden wall/holonomy fine rows, window size `n'=4`, fixed even wall number `k`, `J_c=0` boundary sector at `J_h -> infinity`). It proves a finite-model spectral-growth theorem and records exact small-volume certificates. It is not a statement about four-dimensional SU(2) lattice Wilson theory; actual Wilson `(LD)`, `(SC)`, `(X_avg)`, `(BL)`, `(H2)` and mass-gap inputs remain open.

## Model and operator

Let `m >= 4`, `M = 2m`, `n' = 4`. Let `S_k` be the set of cyclic spin configurations `h in {+1,-1}^m` with exactly `k` domain walls (`k` even, `2 <= k < m`), with the uniform measure `mu` (`|S_k| = 2 C(m,k)`). On functions `f(W)` of the wall set `W subset Z_m`, `|W| = k`, the `J_h -> infinity` fixed-`k` sector operator is

`A_k = (1/m) sum_{j=0}^{m-1} P_j`,

where, with the three-edge triple `T_j = {j-1, j, j+1}`:

- if `|W ∩ T_j| = 0`, `P_j f = f`;
- if `|W ∩ T_j| = 1`, `P_j f` averages `f` over the three completions obtained by moving that single wall to any edge of `T_j`;
- if `|W ∩ T_j| >= 2`, `P_j f = 0` (inactive `k`-wall sector group).

Put `E'_4(f) = (m/4) E sum_j |(I-P_j)f|^2`. On mean-zero functions the fibre constant is

`C_A^{(k)}(M) = sup_{f perp 1} Var(f)/E'_4(f) = 4 / [m^2 (1 - lambda_max(P_0 A_k P_0 | 1^perp))]`,

where `P_0` projects onto mean-zero functions. Equivalently, for mean-zero `f`, `C_A^{(k)}(M) = sup_f ||f||^2 / [(m^2/4) <f,(I-A_k)f>]`.

## Theorem (optimized `k`-wall fibre constant grows linearly)

Fix even `k >= 2`. For every even `m > 2k`, define

`phi_k(W) = P(g) cos(2 pi S(W)/m)`,

where `g_1,...,g_k >= 1` are the cyclic gaps of `W` (`sum g_i = m`), `S(W) = sum_{e in W} e` in `{0,...,m-1}`, and `P(g) = prod_{i=1}^k (g_i - 2)` if all `g_i >= 3`, with `P(g)=0` otherwise. Then:

1. `E phi_k = 0` and `E phi_k^2 = S_k(m-2k) / [2 C(m-1,k-1)]`, where `S_k(N) = sum_{h_i >= 1, sum h_i = N} prod h_i^2` (`0` if `N < k`).
2. For all `W` and `j`, `|phi_k(W) - (P_j phi_k)(W)| <= (4+pi) m^{k-1}` in every nonzero case, and at most `3k` windows satisfy `|W ∩ T_j| = 1`.
3. Consequently `E'_4(phi_k) <= 48 k m^{2k-1}` and `C_A^{(k)}(2m) >= [S_k(m-2k)/(2 C(m-1,k-1))] / [48k m^{2k-1}]`. Since `S_k(N) ~ 2^k N^{3k-1}/(3k-1)!`, `Var(phi_k) ~ [2^{k-1}(k-1)!/(3k-1)!] m^{2k}` and

`C_A^{(k)}(2m)/m -> [2^{k-1}(k-1)!/(3k-1)!] / (48 k) > 0`.

Thus for every fixed even `k >= 2`, the optimized fibre constant `C_A^{(k)}(M)` grows at least linearly in `M = 2m`.

For `k = 4`, the variance has the exact closed form

`S_4(N) = [x^N] x^4(1+x)^4/(1-x)^12 = sum_{j=0}^4 C(4,j) C(N+7-j,11)`,

`Var(phi_4) = S_4(m-8) / [2 C(m-1,3)]`.

For every even `m >= 16`, `S_4(m-8) >= (m/8)^11 / 11!` and `2 C(m-1,3) <= m^3/3`, so the explicit non-optimized lower bound

`C_A^{(4)}(2m) >= 3 m / (2^33 * 11! * 192) = m / 21944492871804518400 > 0`

holds.

### Proof sketch (complete for the displayed inequalities)

For `m > 2k`, translation by `a` sends `S(W)` to `S(W) + k a`, and `sum_{a=0}^{m-1} cos^2(2 pi (k a + c)/m) = m/2`, so `E phi_k = 0`. Uniform over `(a,g)` equals uniform over `W`: each `W` has exactly `k` representations (choose the starting wall), using `m C(m-1,k-1) = k C(m,k)`. Writing `h_i = g_i - 2 >= 1` on all-gaps-`>=3` configurations gives `sum h_i = m - 2k` and `E phi_k^2 = S_k(m-2k)/[2 C(m-1,k-1)]`.

For the Dirichlet bound: `|W ∩ T_j| = 0` gives residual zero; `|W ∩ T_j| >= 2` implies a cyclic gap `<= 2`, hence `phi_k(W) = 0` and `P_j phi_k = 0`; for `|W ∩ T_j| = 1`, moving the unique wall by `|delta| <= 2` changes two adjacent gaps by `delta, -delta`. On all-sparse pairs the product difference is at most `2(m+2)m^{k-2} <= 4m^{k-1}` and the phase difference is at most `4 pi m^{k-1}/2^k <= pi m^{k-1}` since `P <= (m/k)^k <= m^k/4`; if exactly one of source/completion is sparse, the affected gap is at most `4`, giving `|P| <= 2m^{k-1}` and the same phase bound. Thus `|phi_k - P_j phi_k| <= (4+pi)m^{k-1}`, with at most `3k` such windows; summing gives `E'_4 <= (m/4) 3k (4+pi)^2 m^{2k-2} <= 48k m^{2k-1}`.

## Exact small-volume spectra

Exact rational arithmetic (symmetry, exact nullity, exact rational LDL positivity of `lambda I - A_k` on the mean-zero hyperplane) gives:

| `k` | `m` | `M=2m` | optimal `lambda` | exact `C_A^{(k)}` |
|---:|---:|---:|---:|---:|
| 4 | 4 | 8 | `0` | `1/4` |
| 4 | 5 | 10 | `0` | `4/25` |
| 4 | 6 | 12 | `5/18` | `2/13 = 0.153846...` |
| 6 | 6 | 12 | `0` | `1/9` |
| 6 | 7 | 14 | `0` | `4/49` |

Numerical Lanczos diagonalization (float diagnostics, 260 steps with full reorthogonalization) shows the finite-size turnaround for `k=4`: the optimized `C_A^{(4)}` decreases from `2/13` at `m=6` to a minimum `0.115053` at `m=9`, then increases through `m=10,...,16`:

`0.116489, 0.120337, 0.125501, 0.131460, 0.137937, 0.144776, 0.151879`.

For `k=6` it is still decreasing through `m=12` (`0.111111, 0.081633, 0.078947, 0.070641, 0.066388, 0.062187, 0.059442`), pre-asymptotic to the proved eventual linear growth.

## Direct polynomial and sine trial values

For `k=4` the polynomial trial has exact variance `S_4(m-8)/[2C(m-1,3)]` (verified against direct composition sums for `N=4,5,8,12,16`, including `S_4(8)=3338`, `S_4(12)=295971`, `S_4(32)=14439745192`). Direct enumeration gives:

| `m` | `M` | polynomial trial `C_A` | sine-cutoff trial `C_A` |
|---:|---:|---:|---:|
| 16 | 32 | `0.057052` | `0.057207` |
| 20 | 40 | `0.075239` | `0.075936` |
| 24 | 48 | `0.094628` | `0.096011` |
| 30 | 60 | `0.124725` | `0.127210` |
| 40 | 80 | `0.176079` | `0.180438` |
| 50 | 100 | `0.228090` | `0.234325` |
| 60 | 120 | - | `0.288517` |

The exact variance identity is `Var(phi_4)=1669/455` at `m=16`, `98657/646` at `m=20`, and `3518762/1771` at `m=24`. These trial values already exceed the explicit proof constant by many orders of magnitude and confirm the linear-growth direction.

## Robustness notes

- Box-erosion inequality for product-measure sector covering (`|union T_r|/|union T| >= G_r/T` for common-orientation boxes, `n'=4`, `r=1`, sampled in `d=2,3`): survives 900 random center-set tests without violation.
- Hidden-island depth-0 saturation: in the tested `d=2, L=4, n'=4` and `L=5` geometries, no triple was found that is collectively saturated while all pairs are non-saturated (352 depth-0 saturated triples at `d=2,L=4`; 0 collective-only triples).
- Exact linear-hidden scalar identity `K = lambda A` for the pinned chain extends to `(L,n',q)` including `(4,6,2)`, `(4,6,3)`, `(4,8,2)`, `(4,2,3/2)`, `(3,2,1/2)`, `(4,2,3/2)`, `(3,4,1/2)`, `(5,2,3/2)`.

## Reproducibility

All checks are pure Python 3 standard library, deterministic. The exact-arithmetic and trial-enumeration checks run in under ten seconds; the Lanczos and symmetry-block diagnostics are exploratory float scripts. No external material was copied; all results are derived here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
