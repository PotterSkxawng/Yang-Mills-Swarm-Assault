# Weighted coherence on the 8-edge star for asymmetric product laws, and actual Wilson leading-order weighted coherence for the coarse-plaquette trial

**Scope.** Two exact results on the weighted coherence `(W)` functionals used in block-average coherence estimates for 4D SU(2) lattice gauge theory. (1) On the 8-edge two-shell vertex star, the weighted bound is proved for all iid two-half product laws, with the symmetry assumption on the coarse map removed, giving an explicit strict bound `< 2` and sharp star8 constant `2`. (2) For actual 4D SU(2) Wilson lattice gauge theory at leading small-coupling order `beta_W^2`, the exact weighted coherence invariants are computed for the gauge-invariant coarse-plaquette trial: `R_coh ~ (7/5) n'^2` and `R_w ~ 7 beta_W^2/(16 n'^2)`. All-order actual-Wilson weighted coherence, common-mode elimination, seams, and mass gap remain open. All arithmetic is exact rational (`Fraction`), pure Python 3 standard library, with a machine-checkable certificate logging **209 PASS / 0 FAIL** and **9/9 corruption tests detected**.

## 1. Results card

1. **Asymmetric weighted coherence on the 8-edge star (`PROVED`; product-law testbed, even `n' >= 4`).** Let each coarse straight path `e` carry two iid fine halves `X_e^0, X_e^1 ~ p` on a finite alphabet, with coarse variable `c_e = m_e(X_e^0, X_e^1)` for an arbitrary (possibly asymmetric) map `m_e`, and let `g = prod_e f_e(c_e)` be a mean-zero product mode. On the 8-edge two-shell vertex star, with `A_e^± = (T_e^±)^* T_e^±`, `f_2 = ||f_e||^2_nu`, `h_± = <f_e, A_e^± f_e>`, `a_± = h_± - ||A_e^± f_e||^2`:
   `R_coh = n'^3`,
   `R_w(n') = 4n'(a_+ + a_-) / [(n'+12) f_2 - 4(h_+ + h_-)] <= 4n'/(n'+8+sqrt((n'+8)^2 - 16)) < 2`.
   The symmetric fair-bits sum model with top mode attains `R_w = 2n'/(n'+8) -> 2` (`2/3, 6/7, 1, 10/9, 6/5` at `n'=4,6,8,10,12`), so the sharp star8 weighted constant over all product laws (symmetric or not) is `K_W^{star8} = 2` (supremum, not attained). This settles the asymmetric-map weighted question on the extremal star; the global asymmetric all-support weighted constant remains open.
2. **Actual Wilson leading-order weighted coherence (`PROVED`; actual 4D SU(2) Wilson, leading order `beta_W^2`, coarse-plaquette trial, even `n' >= 4`, no-wrap finite torus).** For the gauge-invariant trial `g_P = chi_{1/2}(V_{[0,2]^2})` and canonical block map, with `W_x(beta) = P_beta P'_{x,beta} Jg_P`, `N = ||sum_x W_x||^2_{mu_beta}`, `D = sum_x ||W_x||^2_{mu_beta}`, `B = sum_x ||(I-P'_{x,beta})Jg_P||^2_{mu_beta}`:
   `N(beta) = beta_W^2 (7n'^4 + 8n'^2)/16 + O(beta_W^4)`,
   `D(beta) = beta_W^2 (5n'^2 + 8n')/16 + O(beta_W^4)`,
   `B(beta) = n'^3(n'+4) + O(beta_W^2)`,
   hence
   `R_coh(beta) = n'(7n'^2+8)/(5n'+8) + O(beta_W^2)`,
   `L(beta) = beta_W^2 (5n'+8)/[16n'^2(n'+4)] + O(beta_W^4)`,
   `R_w(beta) = beta_W^2 (7n'^2+8)/[16n'^3(n'+4)] + O(beta_W^4)`.
   Exact identity `R_w = beta_W^2 rho lambda_L/n'^2` at leading order; `R_coh ~ (7/5)n'^2`, `L ~ 5 beta_W^2/(16n'^2)`, `R_w ~ 7 beta_W^2/(16n'^2)`. Exact values at `n'=4: rho=120/7, lambda_L=7/512, lambda_W=15/1024`; `n'=6: 780/19, 19/2880, 13/1728`; `n'=8: 76, 1/256, 19/4096`.
3. **Certified spectrum of the leading-order leakage Gram (`PROVED`, exact rational).** The 17-type leading-order Gram `G = G16/16` (design-checked SU(2) Haar contraction) has exact congruence inertia `(12,0,5)` (positive semidefinite, rank 12, 5 kernel directions) and characteristic polynomial `det(xI-16G) = (x-1) det(xI-A4)^2 det(xI-(A4+J4)) det(xI-(A4-J4))` (degree 17, 7 distinct real roots, Sturm-isolated in rational intervals of width `<= 1/1024`). The `5x5` cut-state aggregate Gram `G_agg(n')` is positive definite for `n'=4,6,8,10,12` with exact rational eigenvalues `{n'^4/16, [n'^2(n'^2+2)/16]^(x2), n'^2(n'^2+1)/8, n'^2/8}` certified by exact eigenvectors and Sturm root isolation.
4. **Open.** Actual 4D SU(2) Wilson all-order weighted coherence `(W)`, common-mode elimination, seams, uniform fibre margin, and transport remain `OPEN`; the leading-order statement applies to one trial observable at small `beta_W` and proves no all-order bound. The global asymmetric all-support weighted constant is `OPEN` (no counterexample found; star8 is resolved).

## 2. Asymmetric star8 proof

### 2.1 Exact factorization

Each edge `e` has fine pair `(X,Y) ~ p ⊗ p`. Define `X_e^+(Y) = E_X f_e(m_e(X,Y))`, `X_e^-(X) = E_Y f_e(m_e(X,Y))`, `A_e^± = (T_e^±)^* T_e^±`, `w_e^± = X_e^± - (A_e^± f_e)(c_e)`. On the 8-edge star, exact anchor enumeration gives `N_I = n'^3(n'+4)` inside anchors and exactly 8 cut-only states, each a singleton `{e}` with sign `±` and count `n'^3` (four of each sign).

- Inside anchors: both halves of some edge are averaged, giving `E_nu f_e = 0`, so `P'_x Jg = 0` and `w_x = 0`.
- Cut-only state `{e},sigma`: `P'_x Jg = (prod_{e' != e} f_{e'}(c_{e'})) X_e^sigma(ext)`; conditional expectation on `c_e` replaces `X_e^sigma` by `A_e^sigma f_e`, so `w_x = w_e^sigma ⊗ tensor_{e' != e} f_{e'}`.
- `<w_e^sigma, f_e> = <X_e^sigma, f_e> - <A_e^sigma f_e, f_e> = ||T_e^sigma f_e||^2 - <f_e, A_e^sigma f_e> = 0`. Hence the 8 cut-state leakage vectors are pairwise orthogonal (the inner product factorizes across edges and one factor vanishes).

Therefore, with `f_2 = ||f||^2_nu`, `h_± = ||X_e^±||^2 = <f_e, A_e^± f_e>`, `a_± = ||w_e^±||^2 = h_± - ||A_e^± f_e||^2`:
`D = 4 n'^3 f_2^7 (a_+ + a_-)`, `N = 4 n'^6 f_2^7 (a_+ + a_-)`, so `R_coh = N/D = n'^3`. For `B`: inside anchors contribute `N_I f_2^8 = n'^3(n'+4) f_2^8`; each cut state contributes `f_2^8 - h_sigma f_2^7`; summing four `+` and four `-` states gives `B = n'^3 f_2^7[(n'+12) f_2 - 4(h_+ + h_-)]`. Hence `L = 4(a_+ + a_-)/[(n'+12)f_2 - 4(h_+ + h_-)]` and `R_w = n' L`.

### 2.2 Operator bound `R_w < 2`

Let `B_op = (A_e^+ + A_e^-)/2` on the mean-zero coarse space. Since each `A_e^± = (T_e^±)^* T_e^±` is a symmetric contraction preserving constants, `0 <= B_op <= I`. The exact identity
`||A^+ f||^2 + ||A^- f||^2 - 2||B_op f||^2 = (1/2)||(A^+ - A^-)f||^2 >= 0`
gives `a_+ + a_- = 2<f,B_op f> - ||A^+ f||^2 - ||A^- f||^2 <= 2(<f,B_op f> - ||B_op f||^2)`, while `h_+ + h_- = 2<f,B_op f>`. Diagonalizing `B_op` on the mean-zero space with eigenvalues `mu in [0,1]` and weights `w_mu`, `f_2 = sum w_mu`:
`R_w(n') <= 8n' sum_mu mu(1-mu) w_mu / sum_mu (n'+12-8mu) w_mu <= 8n' max_{mu in [0,1]} mu(1-mu)/(n'+12-8mu)`.
With `s = n'+8`, `r = sqrt(s^2 - 16)`, the derivative numerator is `8(mu - mu_*)(mu - mu_{**})` with `mu_* = (s+4-r)/8 in (0,1)`, `mu_{**} = (s+4+r)/8 > 1`; the maximum is at `mu_*`, and `(s-r)(s+r)=16` yields
`max mu(1-mu)/(n'+12-8mu) = (s-r)/32`, `8n' (s-r)/32 = 4n'/(s+r)`.
Since `r < s` and `r > n'-8` (`r^2 - (n'-8)^2 = 32n'-16 > 0` for `n' >= 8`; for `n' < 8`, `s = n'+8 > 2n'`), we have `2n' < s+r`, hence `R_w(n') <= 4n'/(n'+8+sqrt((n'+8)^2-16)) < 2`.

### 2.3 Sharpness and asymmetric witness

For symmetric `m(x,y)=x+y` on fair bits, `nu = (1/4,1/2,1/4)`, `f=(1/2,0,-1/2)`: `f_2=1/8`, `h_+=h_-=1/16`, `a_+=a_-=1/32`, giving `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8) -> 2`. For the asymmetric witness `p=(2/3,1/3)`, `m(0,0)=m(1,1)=0`, `m(0,1)=1`, `m(1,0)=3`, `f=(-4/9,5/9,5/9)`: `h_+=h_-=2/81`, `a_+=a_-=4/405`, `f_2=20/81`, so `R_w(n') = 8n'/[5(5n'+56)] -> 8/25 < 2` (`8/95, 24/215, 2/15, 24/145` at `n'=4,6,8,12`).

## 3. Actual Wilson leading-order weighted coherence

Inputs (leading-order leakage for the gauge-invariant coarse-plaquette loop `g_P = chi_{1/2}(V_{[0,2]^2})`): `W_x(beta) = beta_W Q_{1,x} + O(beta_W^2)`, with exactly `5n'^2` nonzero `Q_{1,x}` in five cut states `C_BL, T_1, T_0, R_0, R_1` (each `n'^2` anchors); 17 types with exact Gram `G16/16` (norms `5 x 1/16, 8 x 1/8, 4 x 3/16`); aggregate cut-state Gram `G_agg(n')` with diagonal `n'^4/16` for `C_BL` and `a = n'^2(n'^2+2)/16` for each single-edge state, and the only nonzero off-diagonal `<S_{T_0}, S_{R_1}>_0 = b = n'^4/16`.

**Parity.** The fine sign involution `s` fixes `g_P`, maps `mu_beta` to `mu_{-beta}`, and preserves `mu_beta` inner products paired with `beta -> -beta`; thus `N(beta), D(beta), B(beta)` are even analytic functions and the ratios have `O(beta_W^2)` relative corrections to their leading coefficients.

**Coefficients.**
- `N_2 = ||sum_x Q_{1,x}||^2_0 = 1^T G_agg(n') 1 = (7n'^4 + 8n'^2)/16`.
- `D_2 = sum_x ||Q_{1,x}||^2_0` sums individual type norms with counts `n'^2` (corner) and four blocks `[(n'-1)^2, n'-1, n'-1, 1]`:
  `D_2 = n'^2/16 + 4[(n'-1)^2 + 2(n'-1)+2(n'-1)+3]/16 = (5n'^2 + 8n')/16`.
- `B_0`: at `beta=0`, `P'_{x,0} Jg_P = 0` iff the cube contains at least one of the 8 fine links of `g_P` (averaging an interior link gives zero since a fundamental character has zero Haar mean; if all links are inside, `E_0[chi_{1/2}(V)]=0`); otherwise `(I-P'_{x,0})Jg_P=0`. Each intersecting anchor contributes `||Jg_P||^2_0 = E_0[chi_{1/2}^2] = 1`. The exact union count of cube anchors intersecting at least one plaquette fine link is `n'^3(n'+4)` (checked `n'=4,6,8,10,12: 512, 2160, 6144, 14000, 27648`), so `B_0 = n'^3(n'+4)`.

Thus
`R_coh = n'(7n'^2+8)/(5n'+8) + O(beta_W^2)`, `L = beta_W^2 (5n'+8)/[16n'^2(n'+4)] + O(beta_W^4)`, `R_w = beta_W^2 (7n'^2+8)/[16n'^3(n'+4)] + O(beta_W^4)`, with exact `R_w = R_coh L/n'^2` at leading order. Asymptotically `R_coh ~ (7/5)n'^2` (the known first-order single-plaquette odd channel), `L ~ 5 beta_W^2/(16n'^2)`, `R_w ~ 7 beta_W^2/(16n'^2)`; weighted coherence is small at fixed small `beta_W` as `n'` grows, while all-order actual-Wilson `(W)` remains open.

**Certified spectral facts.** `G16` is symmetric positive semidefinite with inertia `(12,0,5)`. Under the permutation `[0] [1..4] [9..12] [5..8] [13..16]`, `G16` is block diagonal `[1] ⊕ A4 ⊕ A4 ⊕ C8` with `A4 = [[1,1,1,1],[1,2,1,2],[1,1,2,2],[1,2,2,3]]`, `C8 = [[A4,J4],[J4,A4]]`; hence `det(xI-16G) = (x-1) det(xI-A4)^2 det(xI-(A4+J4)) det(xI-(A4-J4))`, 7 distinct real eigenvalues, isolated by Sturm sequences in intervals of width `<= 1/1024`. `G_agg(n')` has exact eigenpairs: `C_BL` eigenvalue `n'^4/16`; `T_1`, `R_0` eigenvalue `a`; `T_0 + R_1` eigenvalue `a+b = n'^2(n'^2+1)/8`; `T_0 - R_1` eigenvalue `a-b = n'^2/8`. At `n'=4` the spectrum of `16 G_agg` is `{32, 256, 288 (x2), 544}`; at `n'=6` `{72, 1296, 1368 (x2), 2664}`.

## 4. Certification

The companion script `certify.py` (pure Python 3 standard library, exact `Fraction`, deterministic, no file reads) runs 209 PASS / 0 FAIL and 9/9 corruption tests detected. It verifies: star8 geometry `n'=4..12`; 24 random finite models for operator identities, contractions, factorization, exact rational bound tests (by squaring, no floating point); grid checks of the scalar maximum at `mu = k/40` and exact `B(n) < 2` checks through `n=10^6` (60-bit interval enclosure `B(10^6) in [1.999984000,1.999984000]`); exact asymmetric witness and sharp symmetric values; exhaustive 16 binary maps at `n'=4,8,16,32`; the 17x17 Gram inertia, block decomposition, characteristic polynomial factorisation, Sturm root isolation, and 5x5 aggregate spectra; the anchor count `n'^3(n'+4)`; and closed rational formulas for the leading Wilson coefficients. Corruption tests tamper each load-bearing formula/entry (coefficients, cross terms, Gram entry, weight denominator, inertia, bound) and every tampered claim is rejected.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
