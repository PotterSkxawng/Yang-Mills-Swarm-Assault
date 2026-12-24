# Coherence Rigidity for Intermediate Laws: Exact Rank-One Common-Mode Gaussian Phase Diagram

## Summary card

- **Scope:** exact finite-dimensional Gaussian algebra on the nonlocal rank-one (all-to-all) block model class. This is not an actual 4D SU(2) Wilson theorem and not a Wilson counterexample; it extends the dense reflection-positive Gaussian common-mode calculation and isolates the exact common-mode-elimination hypothesis needed for uniform coherence bounds.
- **Labels:** exact closed-form theorem, threshold/discontinuity corollary, and exact rational checks = `PROVED` (model class). Actual 4D SU(2) Wilson coherence, weighted coherence, coherence-to-M2 transport, and mass-gap targets remain `OPEN`.
- **One-line result:** in the rank-one common-mode Gaussian block model, zero coarse-fibre cross covariance gives zero coherence on every coarse function, while every nonzero cross covariance gives `Theta(n'^4)` coherence on the constant coarse mode on a 4D torus; the coherence ratio is discontinuous at the common-mode-free endpoint.

## 1. Model and exact theorem (`PROVED`)

Let `N >= 2`, `0 < V < N`, `O := N - V`, and let `M` cubes be a balanced collection of subsets `S_1,...,S_M` of `[N]`, each of size `V`, such that every block lies in exactly `MV/N` cubes (for example all translates of a block-cube on a torus).

Fine Gaussian coordinates are `X = (c_1,...,c_N,d_1,...,d_N)` with centred covariance

    G = I_{2N} + (1/N) K (x) J,    K = [[alpha, beta], [beta, delta]],

i.e. `Cov(c_y,c_z) = delta_{yz} + alpha/N`, `Cov(d_y,d_z) = delta_{yz} + delta/N`, and `Cov(c_y,d_z) = beta/N` for all `y,z`. Positivity is equivalent to `Gamma := I_2 + K = [[1+alpha, beta], [beta, 1+delta]]` positive definite; write `det = det Gamma = (1+alpha)(1+delta) - beta^2 > 0`.

The coarse variables are `c = (c_1,...,c_N)`; `Q = E[. | c]`, `P = I - Q`; for a cube `S`, `P'_S = E[. | X_{[N]\S}]` is the Gaussian exterior conditional expectation; `w_S(g) = P P'_S Jg` for coarse `g`, and

    R_coh(g) := ||sum_S w_S(g)||^2 / sum_S ||w_S(g)||^2.

Let `g_c = sum_{y=1}^N c_y`.

**Theorem.** If `beta = 0`, then `w_S(g) = 0` for every cube `S` and every coarse function `g`; in particular `R_coh(g_c) = 0`. If `beta != 0` and `Gamma` is positive definite, then

    R_coh(g_c) = M O det Gamma / [ V(1+alpha) + O det Gamma ].

**Proof (condensed).** Writing `S_c = sum_{y in O} c_y`, `S_d = sum_{y in O} d_y`, the exterior conditional mean of any inside coarse variable `c_i` (`i in S`) is `r_c S_c + r_d S_d` with

    D_0 := det(I_2 + (O/N)K) = 1 + (O/N)(alpha+delta) + (O^2/N^2)(alpha delta - beta^2),
    r_d = beta / (N D_0),      r_c = [alpha + (O/N)(alpha delta - beta^2)] / (N D_0).

Hence `P'_S g_c = (1+a_c) S_c + a_d S_d` with `a_c = V r_c`, `a_d = V r_d`. Projecting onto the coarse span `{c_y}` (whose covariance is `C_c = I_N + (alpha/N) J_N`, inverse `I_N - alpha/(N(1+alpha)) J_N`) gives `w_S = P P'_S g_c` with `c`-coefficient `-q` on every block and `d`-coefficient `a_d` on the `O` exterior blocks, where

    q = beta O a_d / [N(1+alpha)].

Using `v^T G v = sum_i v_i^2 + (1/N)(alpha (sum v_c)^2 + 2 beta (sum v_c)(sum v_d) + delta (sum v_d)^2)`:

    ||w_S||_G^2 = O a_d^2 [ 1 + delta O/N - beta^2 O/(N(1+alpha)) ],
    ||sum_S w_S||_G^2 = M^2 a_d^2 O^2 det Gamma / [N(1+alpha)].

Dividing gives the stated formula; at `beta = 0`, `P'_S g = E[g(c) | c_O]` is coarse-measurable and killed by `P`. In particular, in this block model coarse-only or fibre-only common modes (`alpha` or `delta` nonzero, `beta = 0`) are harmless.

## 2. Sharp threshold and discontinuity (`PROVED`)

1. **4D torus:** take `N = M = L^4` blocks, `V = n^4` blocks per cube, fine cube side `n' = 2n`, and fixed aspect `c = L/n' > 1` (no-wrap). With `q = V/N = (1/(2c))^4 <= 1/16` and `O = N(1-q)`,

       R_coh(g_c) = L^4 * (1-q) det Gamma / [ q(1+alpha) + (1-q) det Gamma ] = Theta(L^4) = Theta((n')^4).

   Hence `R_coh(g_c)/n'^3 = Theta(n') -> infinity` linearly in `n'` for every fixed `beta != 0` with `Gamma` positive definite. No constant `C` gives a uniform `R_coh <= C n'^3` on this family unless `beta = 0`.

2. **Discontinuity at the product endpoint:** for fixed `N,V,M` and fixed `alpha,delta` with `Gamma` PD,

       lim_{beta -> 0} R_coh(g_c) = M O (1+delta) / [ V + O(1+delta) ] > 0,

   which equals `M O / N = M(N-V)/N` when `alpha = delta = 0`, while the value at `beta = 0` is exactly `0`. Arbitrarily weak coarse-fibre cross covariance produces volume-scale `Theta(M)` coherence; exact zero cross covariance gives zero. On the 4D torus the small-`beta` value is still `Theta(n'^4)`.

3. **Sign structure:** for pure cross-coupling (`alpha = delta = 0`, `|beta| < 1`), `R_coh = M O (1-beta^2) / [V + O(1-beta^2)]`, decreasing to `0` as `|beta| -> 1^-` (the boundary of the positive-definite cone). For `alpha = delta = 1`, `R_coh = M O (4-beta^2) / [2V + O(4-beta^2)]`, decreasing in `|beta|` on `|beta| < 2` from the `beta -> 0` limit through `3M(N-V)/(3N-V)` at `beta = 1` to `0` at `|beta| -> 2^-`. The `alpha = beta = delta = 1` slice is the dense reflection-positive Gaussian formula `3M(N-V)/(3N-V)` (e.g. `720/47` at `N=16, V=1, M=16`), reproduced at `beta = 1`.

## 3. Exact rational certification

`verify_rigidity.py` (pure Python 3 standard library, exact `fractions.Fraction`, deterministic, no file reads) builds the exact `2N x 2N` rational covariance `G`, the exterior conditional projection `P'_S`, and the `G`-orthogonal coarse projection `Q` by exact Gaussian elimination; it computes `w_S` and the Rayleigh quotient directly without the closed form. Log: `87 PASS / 0 FAIL`.

- 66 `(N,V,alpha,beta,delta)` parameter cases (`N in {4,6}`, `V in {1,2,3}` or `{2,3,4}`, eleven positive-definite parameter sets including `beta = 1, 1/2, -1/2, -1/3, 1/3, -1, 1/1000, 0`) match the closed form exactly.
- 9 additional cases verify `beta = 0` gives `w_S = 0` for arbitrary rational coarse coefficient vectors.
- Selected exact values: `N=4,V=1, (alpha,beta,delta)=(1,1,1)`: `R = 36/11`; `(0,1/2,0)`: `R = 36/13`; `(0,-1/3,0)`: `R = 32/11`; `(1,0,2)`: `R = 0`.
- 4D torus `n'=4, L=6, N=1296, V=16, M=1296, (1,1,1)`: `R = 155520/121`, `R/n'^3 = 2430/121 = 20.0826...`; `n'=8, L=10, N=10^4, V=256, M=10^4`: `R/n'^3 = 19.195...`; the ratio grows asymptotically as `(45/47) n'`.
- Discontinuity table at `N=16, V=1, M=16, alpha=delta=0`: `beta = 1/10 -> 14.9905`, `beta = 1/1000 -> 14.999999`, limit `15`, actual value at `beta = 0`: `0`.

## 4. Consequence for common-mode elimination

The product-Gaussian sharp `C = 1` coherence theorem lives on the zero-cross-covariance stratum (`beta = 0`) and has no neighbourhood inside this intermediate-law family: any nonzero coarse-fibre cross mode drives the coherence scale from `O(n'^3)` to `Theta(n'^4)`. Consequently a uniform coherence bound for actual 4D SU(2) Wilson or for non-Wilson intermediate tower laws cannot follow from reflection positivity, translation covariance, bounded covariance, or interpolation from the product endpoint; it requires a direct proof of common-mode elimination (vanishing cross-path coarse-fibre covariance together with `O(n'^3)` seam damping) or an equivalent Wilson-specific estimate. This is a model-class obstruction/rigidity theorem, not an actual-Wilson result; all actual-Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
