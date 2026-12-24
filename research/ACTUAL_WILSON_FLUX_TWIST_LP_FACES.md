# Actual finite Wilson boxes at the shape-resolved flux/twist LP threshold: cubic sharpness and strong-coupling face selection

## Summary

On the actual one-site cubic 4D SU(2) lattice Wilson box, the shape-resolved cubic LP constant `K=3/2` for the one-axial-twist flux budget is asymptotically attained from below as `beta -> 0+`, for every fixed Euclidean time depth `T>=1`. Thus the constant `3/2` cannot be lowered even when the class is restricted from positive centre-graded transfer data to actual finite-N SU(2) Wilson transfer operators on the cubic `(1,1,1)` geometry.

For every other spanning twist subset in the generic 127-subset classification, and for the three non-axial minimal bounded sets of the tetragonal `S_2` orbit table, the actual strong-coupling limit lies strictly below the corresponding LP constant: the limit is `3/(2 max_{k in S}|k|)`, where `|k|` is the Hamming weight, hence at most `3/4` except for the axial basis `{001,010,100}`.

All statements below concern actual finite 4D SU(2) Wilson theory on the one-site spatial torus `(1,1,1)` (exact transfer operator) and exact finite algebra. Continuum principal-box limits and finite-`beta` spectra on non-cubic physical lattice tori remain open.

## 1. Setup and exact cubic identities

On the spatial torus `(1,1,1)` the three spatial links are self-loops at one site; gauge invariance is simultaneous conjugation. In the link-representation basis `n=(n_1,n_2,n_3) in Z_{>=0}^3`, the gauge-invariant multiplicity is
`d(n_1,n_2,n_3) = #{(j_1,j_2,j_3): 0<=j_i<=n_i, |j_1-j_2|<=j_3<=j_1+j_2}`.
The Wilson transfer operator is
`T_beta = D_beta^{1/2} K_beta D_beta^{1/2}`, where
`D_beta = diag(prod_i c_{n_i}(beta))`, `c_n(beta) = 2 I_{n+1}(beta)/beta`, and
`K_beta = omega([U,V]) omega([V,W]) omega([W,U])`, `omega(g)=exp(beta cos theta_g)`.
Since `cos theta in [-1,1]`, `exp(-3beta) I <= K_beta <= exp(3beta) I`, and hence `exp(-3beta) D_beta <= T_beta <= exp(3beta) D_beta`.

`K_beta` commutes with `(-1)^{n_i}`, so the eight centre sectors `e=(n_1 mod 2,n_2 mod 2,n_3 mod 2)` are invariant. Let `Pi_e` be the projection, `Z_e(T)=Tr(Pi_e T_beta^T)>0`, `Z=sum_e Z_e`, `p_e=Z_e/Z`, `r_k=sum_e (-1)^{k.e} p_e`, and `d_k=1-r_k=2 sum_{e:k.e=1} p_e`. On the cubic box, write `a,b,c` for the per-sector probabilities of Hamming weights 1,2,3. Then
`p_flux = 3a+3b+c`, `d_1 = d_2 = 2(a+2b+c)`, `d_3 = 2(3a+c)`, and exactly
`(3/2) d_1 - p_flux = 3b+2c > 0`.
Hence `p_flux <= (3/2) d_1`, with equality iff no weight-2 or weight-3 flux is present. Equivalently `p_flux <= (3 d_1+3 d_2+d_3)/8`. This is the cubic `S_3` LP inequality. In threshold form, if `z<=A<=delta` and `d_1 <= (delta-A)/[(3/2)(1+delta)]`, then `X=log Z <= 1/8192`, where `delta=e^{1/8192}-1`.

## 2. Strong-coupling sector traces (exact finite actual Wilson theorem)

The Bessel expansion gives
`c_n(beta) = sum_{j>=0} (beta/2)^{n+2j}/(j!(n+1+j)!) = (beta/2)^n/(n+1)! (1+O(beta^2))`, with
`c_0 = 1+beta^2/8+O(beta^4)`, `c_1 = beta/4+O(beta^3)`, `c_2 = beta^2/24+O(beta^4)`, and `c_0>c_1>c_2>...`.

In sector `e`, every state has `n_i>=e_i`, so the largest eigenvalue of `D_beta` is
`D_e^* = c_1^{|e|} c_0^{3-|e|}`, attained on the minimal subspace `n=e` of dimension
`m_e = 1` for `|e|=0,1`, `m_e=2` for `|e|=2`, and `m_e=5` for `|e|=3`. The next distinct `D` eigenvalue in sector `e` satisfies `D_e^{next} = rho_e D_e^*` with `rho_e = O(beta^2)` (explicitly `rho_e in {c_2/c_0, c_3/c_1}`), and `Tr(D_beta|_e)=m_e D_e^*(1+O(beta^2))`.

**Theorem 1 (sector-trace asymptotics).** For every fixed integer `T>=1` and every `e in Z_2^3`,
`m_e (exp(-3beta) D_e^*)^T <= Z_e(T) <= m_e (exp(3beta) D_e^*)^T + exp(3beta T) (D_e^{next})^{T-1} Tr(D_beta|_e)` for `T>=2`, and `exp(-3beta) Tr(D_beta|_e) <= Z_e(1) <= exp(3beta) Tr(D_beta|_e)` for `T=1`. Consequently
`Z_e(T) = m_e (D_e^*)^T (1+O_T(beta))` as `beta -> 0+`.

*Proof.* Upper bound: `K_beta <= exp(3beta) I` gives `T_beta <= exp(3beta) D_beta`; Weyl monotonicity for positive compact operators gives `lambda_j(T_beta|_e) <= exp(3beta) mu_j(D_beta|_e)`, where `mu_j` are the `D` eigenvalues with multiplicity. The first `m_e` equal `D_e^*`, and the remaining sum is bounded by `(D_e^{next})^{T-1} Tr(D_beta|_e)`. Lower bound: on the `m_e`-dimensional minimal subspace, `D_beta=D_e^* I` and `K_beta >= exp(-3beta) I`, so the compression of `T_beta` is at least `exp(-3beta) D_e^* I`; Cauchy interlacing gives `lambda_j(T_beta|_e) >= exp(-3beta) D_e^*` for `j<=m_e`, and hence `Z_e(T) >= m_e (exp(-3beta) D_e^*)^T`. For `T=1`, use `Z_e(1)=Tr(D_beta K_beta)` and the two-sided bounds on `K_beta`. Dividing the `T>=2` upper bound by `m_e(D_e^*)^T` gives `exp(3beta T) + O(beta^{2T-2})`, and the `T=1` ratio is `exp(+-3beta)(1+O(beta^2))`. ∎

**Corollary 2 (cubic actual-Wilson limit).** With `A=Z_{100}(T)`, `B=Z_{110}(T)`, `C=Z_{111}(T)` and `x=B/A`, `y=C/A`,
`x = 2(c_1/c_0)^T (1+O_T(beta)) = O(beta^T)`, `y = 5(c_1/c_0)^{2T}(1+O_T(beta)) = O(beta^{2T})`, so
`p_flux/d_1 = (3+3x+y)/(2(1+2x+y)) = 3/2 - (3x+2y)/(2(1+2x+y)) -> 3/2` as `beta -> 0+`, strictly from below. For `T=1`, the exact deficit is `(3B+2C)/Z`.

**Corollary 3 (sharp ceiling).** Over actual finite `(1,1,1)` Wilson boxes, `sup_{beta>0} p_flux/d_1 = 3/2`, and the value is not attained at any finite `beta>0`. Therefore no inequality `p_flux <= K d_1` with `K<3/2` can hold for all actual finite cubic Wilson boxes; the LP inequality with `K=3/2` is optimal in the actual finite-N Wilson class.

## 3. Applying the shape-resolved LP tables

The shape-resolved positive-sector LP classification gives sharp constants for all nonempty twist subsets `S subset Z_2^3\{0}`: basis 3-sets have `K_S=3/2` (28 subsets), line-containing 4-sets `5/4` (28), caps and 5/6-sets `1` (7+21+7), all seven `7/8` (1), and non-spanning subsets (7 singles, 21 pairs, 7 lines) are blind (`K_S=infinity`).

Under the actual cubic strong-coupling limit, `A` dominates and for any twist `k`,
`d_k = 2(A/Z) sum_{e:|e|=1} 1_{k.e=1}(1+o(1)) = 2(A/Z)|k|(1+o(1))`, since each 1-bit of `k` pairs with exactly one weight-1 sector. Hence for every spanning subset `S`,
`lim_{beta -> 0+} p_flux/max_{k in S} d_k = 3/(2 max_{k in S}|k|) in {3/2,3/4,1/2}`.

Consequences:

- The **unique** spanning subset attaining the LP constant `K_S=3/2` is the axial basis `{001,010,100}`. All other 27 basis subsets have limit `3/4` (max weight 2) or `1/2` (contains `111`), strictly below `3/2`.
- line-containing 4-sets (`K=5/4`), caps (`K=1`), 5-sets (`K=1`), and 6-sets (`K=1`) all have actual strong-coupling limit at most `3/4 < K_S`.
- all seven twists (`K=7/8`) have limit `1/2 < 7/8`.
- In the cubic `S_3` orbit-class table: `K_1` (axial) gives `R=3/2=K`; `K_1 union K_2` gives `R=3/4<K=1`; `K_1 union K_3` gives `R=1/2<K=1`; `K_2 union K_3` gives `R=1/2<K=5/4`; all seven give `R=1/2<K=7/8`.
- In the tetragonal `S_2` orbit-union table (31 nonempty unions: 11 blind, 4 with `K=3/2`, 4 with `5/4`, 11 with `1`, 1 with `7/8`), the four minimal bounded size-3 sets have actual strong-coupling limits
  `{001,010,100}: 3/2`, `{100,101,110}: 3/4`, `{001,010,111}: 1/2`, `{101,110,111}: 1/2`.
  Only the axial basis is sharp; the other three are strictly below `K_S=3/2`.

Note that the `S_2` orbit-union table is applied here as a twist-subset table to actual cubic `(1,1,1)` data; physical `S_2`-shaped lattice tori (with different side lengths) require their own spectra and are not claimed unconditionally here.

## 4. Conditional extension to physical non-cubic boxes

Let `N_i` be the number of lattice sites in direction `i` on a rectangular spatial torus, and `T>=1`. Under the standard minimal-electric-string strong-coupling picture (assumed, not proved here for multi-site boxes), the flux distribution is dominated as `beta -> 0+` by sectors minimizing `L(e)=sum_i N_i e_i`. Then:

- On a generic box with a unique shortest direction, every spanning twist set has limit `1/2`, strictly below every spanning LP constant (`K_S>=7/8`).
- On an `S_2` box with two equal shortest directions, every spanning twist set has limit `1` or `1/2` (the value `1` occurs if no twist in `S` has both shortest-direction bits set); all four minimal `S_2` size-3 sets have limit at most `1<3/2`.
- On an `S_2` box with a unique shortest direction, every spanning twist set has limit `1/2`.

These are conditional statements; direct finite-`beta` spectra on physical non-cubic boxes remain open.

## 5. Numerical cross-check on actual cubic spectra

As a numerical check, the exact identity and the approach to `3/2` are visible in the inherited small-`beta` truncated actual `(1,1,1)` SU(2) spectra (floating-point quadrature entries, not interval-certified). For the `nmax=2` truncation:

| `beta` | `X(1)` | `p_flux` | `d_100` | `p_flux/d_100` | `3/2 - ratio` |
|---:|---:|---:|---:|---:|---:|
| 0.001 | 0.00075059 | 0.00075019 | 0.00050037 | 1.49925046 | 7.495e-4 |
| 0.002 | 0.00150237 | 0.00150075 | 0.00100150 | 1.49850183 | 1.498e-3 |
| 0.004 | 0.00300949 | 0.00300297 | 0.00200598 | 1.49700732 | 2.993e-3 |
| 0.006 | 0.00452135 | 0.00450665 | 0.00301344 | 1.49551645 | 4.484e-3 |
| 0.010 | 0.00755925 | 0.00751829 | 0.00503722 | 1.49254562 | 7.454e-3 |
| 0.015 | 0.01138318 | 0.01129062 | 0.00758344 | 1.48885241 | 1.115e-2 |

The exact cubic identity holds to `<1e-12`, and the `nmax=1` and `nmax=2` truncations agree on the ratios to `<1e-6`. The deficit scales as `(3/4)beta+O(beta^2)`, matching Corollary 2 with `T=1`.

## 6. Verification and reproduction

All exact algebra and the operator-bound derivation are checked by a deterministic pure standard-library Python script with exact rational and high-precision decimal arithmetic: exact rational enclosure of `delta` (width `2.1e-61`), inherited constants and thresholds, Walsh and cubic identities, exact primal/dual LP certificates for all 127 twist subsets, cubic and tetragonal orbit tables, the strong-coupling face table, and operator-bound brackets for `T=1,2,4,8` (at `beta=0.001`, `T=1`: ratio in `[1.49924593,1.49925491]`). The empirical table uses read-only inherited floating spectra and is not part of the rigorous proof.

## Status

- Exact finite actual 4D SU(2) Wilson theorem on `(1,1,1)`: sector-trace asymptotics, cubic `3/2` limit and sharp ceiling, and strong-coupling face selection for the LP tables.
- Conditional on the minimal-electric-string strong-coupling asymptotics: qualitative limits on physical `S_2` and generic boxes.
- Open: finite-`beta` spectra on physical `S_2`/generic boxes, fixed-`A` boundary sharpness at finite `beta`, and all continuum principal-box limits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
