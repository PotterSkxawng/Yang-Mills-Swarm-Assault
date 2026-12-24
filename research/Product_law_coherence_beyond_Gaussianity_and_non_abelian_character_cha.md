# Product-Law Coherence beyond Gaussianity, Non-Abelian and SU(2) Character-Chaos Scope, and Exact Rational Certification

## Result card

- **Main theorem (`PROVED`).** Let each coarse straight path carry two iid halves from an arbitrary probability law and a coarse variable that is a symmetric function of the two halves. If the associated single-edge half-conditional operator has pure point spectrum (automatic for every finite-alphabet law and for the Gaussian law), then the 4D straight-path block-average coherence satisfies
  `R_coh(g) <= n'^3`
  for every mean-zero coarse function `g`, all chaos orders, on every no-wrap legal torus and cube side `n' >= 1`. The constant `C = 1` is sharp: adjacent collinear pairs attain `R_coh = n'^3` exactly for `n' >= 3`, and single-edge modes approach the bound as `mu -> 0^+`. This lifts the sharp `C = 1` product-Gaussian coherence theorem to every symmetric iid two-half product law, with no Gaussianity or seam-orthogonality used.
- **Single-edge canonical operator (`PROVED`).** For every edge `e`, the operator `A_e = (T_e^+)^* T_e^+` on mean-zero coarse functions satisfies `0 <= A_e <= (1/2) I`. The three components `T_e^+ h`, `T_e^- h`, and `r = h - T_e^+ h - T_e^- h` are orthogonal with squared norms `<h, A_e h>`, `<h, A_e h>`, and `<h, (1 - 2 A_e) h>`. Eigenfunctions with eigenvalue `mu in [0, 1/2]` generate an exact three-state cylinder representation with weights `mu, mu, 1 - 2 mu`; the bounded-occurrence cylinder variance lemma (valid for arbitrary finite-state laws) then closes the `n'^3` bound.
- **Product-Haar SU(2) and finite-group character-chaos degeneracy (`PROVED`).** For the group-product block map `c_e = U_{e,0} U_{e,1}` with iid Haar halves, Haar invariance gives `T_e^+ = T_e^- = 0` on every mean-zero function. Hence `A_e = 0`, all leakage vectors vanish, and `R_coh(g) = 0/0` is empty at `beta_W = 0`. The product-law theorem applies only vacuously there. This is certified exhaustively on the finite non-abelian groups `S_3` and `Q_8` and by exact SU(2) character integration.
- **Non-abelian coupled testbeds (`PROVED`, certified).** For iid uniform halves on `S_3` (resp. `Q_8`) with coarse variable the conjugacy class of the commutator, `A_e` is nonzero: the mean-zero spectra are `{2/9}` (resp. `{1/5}`), and single-edge exact ratios are `R_coh/n'^3 = 5/7` (resp. `3/4`). Perpendicular, aligned, and collinear pair checks on `S_3` all satisfy `R_coh <= n'^3`, with collinear saturation `R_coh/n'^3 = 1` at `n' = 3`.
- **Symmetry hypothesis is essential (`PROVED`, re-certified witness).** With an asymmetric coarse map on iid biased bits, `A_+ != A_-` and the single-edge ratio is exactly `2` at `n' = 2, 3`; the cross term `h^{+-} = -4/405 < 0` is positive after subtraction. This sharpens the boundary of the lift theorem (companion asymmetric-map example, independently re-certified).
- **Wilson leading character channels (`PROVED` exact rational arithmetic).** Order-`beta_W` single-plaquette: `R^{(1)}/n'^3 = (7n^2+2)/(2 n^2 (5n+4)) < 1` with `R^{(1)} ~ (7/5) n'^2`. Leading `V_2` channel: `R^{(2)} = n'^2(2n'^2-2n'+1)/(2n'-1) = n'^3 - n'^2(n'-1)/(2n'-1) < n'^3`, ratio increasing to `1^-`. Weighted quotient `K_{V2} = (2n'^2-2n'+1)/(128(n'+1)(n'+3)) < 1/64`; `A_0 = (n'+1)(n'+3)/n'^2 = 1 + 4/n' + 3/n'^2`. Thus the exact leading Wilson channels are compatible with `C = 1` and force `C >= 1` asymptotically.
- **Scope.** The positive theorems concern independent-product two-half fine laws with a symmetric coarse map, explicit finite non-abelian testbeds, and exact SU(2) character or Wilson leading-channel arithmetic. Actual interacting 4D SU(2) Wilson coherence at all orders remains `OPEN`: the plaquette action correlates fine halves across coarse paths, so the product-law factorization hypothesis fails. No actual-Wilson coherence theorem or counterexample is claimed.
- **Files.** The included verification script and captured results file (`TOTAL PASS=770 FAIL=0`, pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files).

---

## 1. Setting and the single-edge canonical operator

Let `S` be a finite set of coarse straight paths `e` on a 4D no-wrap legal torus with cube side `n' >= 1`. A coarse path has two fine half-sites `b_e` and `b_e + e_{d(e)}`. For each `e in S`, let `Phi_{e,0}`, `Phi_{e,1}` be iid draws from a law `rho_e` and let `c_e = m_e(Phi_{e,0}, Phi_{e,1})` with `m_e(x,y) = m_e(y,x)` symmetric. Write `nu_e` for the law of `c_e` and `H_e^c = L^2_0(nu_e)` for mean-zero coarse functions.

For a coarse function `g`, put `Jg = g o c`, `Q = E[ . | c_e : e in S]`, `P = I - Q`, and let `P'_x` average the fine halves inside cube `x` while fixing all exterior halves. Define
```
w_x(g) = P P'_x J g,       R_coh(g) = || sum_x w_x(g) ||^2 / sum_x || w_x(g) ||^2 .
```
Only anchors whose cube cuts at least one path and contains no complete path contribute for products of mean-zero factors; Section 1.5 handles general mean-zero `g`.

For each edge define `T_e^+ f = E[f(c_e) | Phi_{e,0}]`, `T_e^- f = E[f(c_e) | Phi_{e,1}]`, and `A_e = (T_e^+)^* T_e^+ = (T_e^-)^* T_e^-` on `H_e^c`; equality uses symmetry of `m_e`. Also `(T_e^+)^* z = E[z(Phi_{e,0}) | c_e]`.

**Lemma 1 (single-edge canonical contraction, `PROVED`).** For every `h in H_e^c`,
```
h = T_e^+ h + T_e^- h + r ,        r := h - T_e^+ h - T_e^- h ,
```
is an orthogonal decomposition with `||T_e^+ h||^2 = ||T_e^- h||^2 = <h, A_e h>` and `||r||^2 = <h, (1 - 2 A_e) h>`. Hence `0 <= A_e <= (1/2) I`.

*Proof.* `T_e^+ h` and `T_e^- h` are mean-zero functions of the independent halves `Phi_0` and `Phi_1`, hence orthogonal. Since `<h, T_e^+ h> = E[h(c_e) E[h(c_e) | Phi_0]] = ||T_e^+ h||^2` and similarly for `-`, the remainder `r` is orthogonal to both. Thus `||h||^2 = 2 ||T_e^+ h||^2 + ||r||^2` and `<h, (1 - 2 A_e) h> = ||r||^2 >= 0`; `A_e >= 0` as a square gives the bound. QED.

The Gaussian testbed is the special case of standard Gaussian halves, `c_e = (Phi_0 + Phi_1)/sqrt(2)`, `h = He_m(c_e)`: then `A_e h = 2^{-m} h`, `mu_m = 2^{-m} in (0, 1/2]`.

**Lemma 2 (eigenfunction cylinder representation, `PROVED`).** Let `A_e v = mu v`, `mu in [0, 1/2]`, and put `z_e^+ = T_e^+ v`, `z_e^- = T_e^- v`, `r_e = v - z_e^+ - z_e^-`. These are mutually orthogonal with squared norms `mu ||v||^2`, `mu ||v||^2`, `(1 - 2 mu) ||v||^2`, and `E[z_e^{+-} | c_e] = mu v`, `E[r_e | c_e] = (1 - 2 mu) v`. For a multi-index `k = (k_e)` of eigenfunctions `v_e` with eigenvalues `mu_e`, let `T = (T_e)` be independent three-state variables with `Pr(+-) = mu_e`, `Pr(M) = 1 - 2 mu_e >= 0`; write `z_e^M = r_e` and `P_T v = tensor_e z_e^{T_e}`. For an anchor `x` with cut set `A_x` and exterior signs `sigma_e(x)`, every admissible anchor (no path fully inside) satisfies
```
w_x(v) = sum_T ( 1{T_e = sigma_e(x) for all e in A_x} - prod_{e in A_x} mu_e ) P_T v .      (1)
```
*Proof.* `P'_x Jv = tensor_{cut} z_e^{sigma_e} tensor_{uncut} v_e`; expanding `v_e = z_e^+ + z_e^- + r_e` gives the first term. Applying `Q` and using Lemma 2's conditional means gives `Q P'_x Jv = (prod_{e in A_x} mu_e) v`. Subtracting gives (1); anchors with a fully-inside path vanish because each `v_e` is mean-zero, and anchors cutting no path are killed by `P`. QED.

Because the `P_T v` are orthogonal with `||P_T v||^2 = ||v||^2 Pr(T)`, identity (1) gives
```
R_coh(v) = Var_T( sum_x f_x(T) ) / sum_x Var_T(f_x(T)),    f_x(T) = 1{T_e = sigma_e(x) for all e in A_x},   (2)
```
over admissible anchors with `A_x != empty`.

**Lemma 3 (bounded-occurrence cylinder variance, restated for arbitrary finite laws).** For independent finite-state coordinates with arbitrary laws `p_{e,b}`, cylinder indicators `X_s = prod_{e in A_s} 1{B_e = s_e}`, weights `x_s >= 0` and atom loads `sum_{s : (e,b) in s} x_s <= M`, one has `Var(sum_s x_s X_s) <= M sum_s x_s Var(X_s)`.

*Proof.* With `Z_{e,b} = 1{B_e = b} - p_{e,b}` and `Z_{T,tau} = prod_{e in T} Z_{e,tau_e}`, expand `sum_s x_s X_s = const + sum_{empty != T} sum_tau c_{T,tau} Z_{T,tau}` where `c_{T,tau} = sum_{s : T subseteq A_s, s|_T = tau} x_s prod_{e in A_s \ T} p_{e,s_e} >= 0`. Because `<Z_{e,b}, Z_{e,b}> = p_{e,b}(1-p_{e,b}) > 0` and `<Z_{e,b}, Z_{e,b'}> = -p_{e,b} p_{e,b'} < 0` for `b != b'`, all cross terms with `tau != tau'` are nonpositive:
`||sum_tau c_{T,tau} Z_{T,tau}||^2 <= (prod_{e in T} p_{e,tau_e}(1-p_{e,tau_e})) sum_tau c_{T,tau}^2`.
For fixed `(T,tau)`, every contributing `s` contains atom `(e_0, tau_{e_0})` for any `e_0 in T`, so `sum x_s <= M`; Cauchy-Schwarz with `a_s = prod_{e in A_s \ T} p_{e,s_e} in [0,1]` gives `c_{T,tau}^2 <= M sum_{s in C} x_s a_s^2`. Summing over `(T,tau)` against the diagonal variance expansion `Var(X_s) = p_{A_s}(1 - p_{A_s}) = sum_{empty != T subseteq A_s} (prod_{e in A_s \ T} p_{e,s_e}^2)(prod_{e in T} p_{e,s_e}(1-p_{e,s_e}))` proves the claim. QED.

**Theorem 1 (Product-Law Coherence, `PROVED`).** Assume each `A_e` has pure point spectrum in `H_e^c` (automatic for every finite-alphabet product law and for the Gaussian law). Then for every finite support `S`, every cube side `n' >= 1` on a no-wrap legal torus, and every mean-zero coarse `g in L^2(nu_1 x ... x nu_S)`,
```
R_coh(g) <= n'^3 .
```
`C = 1` is sharp: adjacent collinear pairs attain `R_coh = n'^3` exactly for `n' >= 3`; single-edge eigenfunctions give `R_coh/n'^3 = (1 - 2 mu)/(1 - mu) -> 1` as `mu -> 0^+`.

*Proof.* For a product `v = tensor_e v_{e,k_e}` of eigenfunctions, fix a signed atom `(e, sigma)`. Anchors cutting `e` with sign `sigma` have their longitudinal coordinate equal to one of two values and each transverse coordinate in a range of length `n'`, total `n'^3`; admissibility only removes anchors. Lemma 3 applied to (2) with `M = n'^3` gives `R_coh(v) <= n'^3`.

Distinct multi-indices are orthogonal: for `k != k'` the local spaces `V_{e,k} = span{z_{e,k}^+, z_{e,k}^-, r_{e,k}}` are mutually orthogonal in `L^2(rho_e x rho_e)`. Indeed `<z_k^+, z_{k'}^+> = <v_k, A_e v_{k'}> = 0`, `<z_k^+, z_{k'}^-> = 0` by independence, `<z_k^+, v_{k'}> = <v_k, A_e v_{k'}> = 0`, and the remaining pairings follow by subtraction. Hence `w_x(v^{(k)})` and `w_y(v^{(k')})` are orthogonal in fine `L^2` for all `x, y`. Expanding a mean-zero ANOVA component of `g` in the product eigenbasis gives
```
R_coh(g) = ( sum_k |c_k|^2 D_k R_coh(v^{(k)}) ) / ( sum_k |c_k|^2 D_k ) <= n'^3 ,
```
a weighted average. QED.

**Sharpness (`PROVED`).** For the adjacent collinear pair `((0,0,0,0),0)`, `((2,0,0,0),0)` at `n' >= 3`, only two admissible cut states occur (`(e,-)` and `(f,+)`, each with `n'^3` anchors); their cut sets are disjoint so the blocks are orthogonal and `R_coh = n'^3` for any eigenfunctions with positive eigenvalues. At `n' = 2` a third cut state occurs, giving ratio `< 1` (for the uniform 3-state sum eigenmode, `371/395`).

**Single-edge identity (`PROVED`).** For `S = {e}` and any `h in H_e^c`, `W_+- = T_e^{+-} h - A_e h`, so `||W_{+-}||^2 = <h, A_e(1-A_e)h>`, `<W_+, W_-> = -<h, A_e^2 h>`, and
```
R_coh(h) / n'^3 = <h, A_e(1 - 2 A_e) h> / <h, A_e(1 - A_e) h> <= 1.      (3)
```
**ANOVA reduction (`PROVED`).** Every `g` decomposes orthogonally into components `g_U` mean-zero in each coordinate of `U subseteq S`; distinct `U` are orthogonal in the leakage forms because a coordinate in `U U'` gives a mean-zero fine factor against a function independent of that coordinate. Each `g_U` is handled by the product-eigenbasis argument on `U` with the same signed-cut count `n'^3`.

**Why this is more than a restatement of the Gaussian proof.** The Gaussian proofs diagonalize `T^*T` by Hermite polynomials with eigenvalues `2^{-m}`. Here the exact replacement is: for any symmetric iid two-half product law, `A_e = T_e^*T_e` is self-adjoint with spectrum in `[0, 1/2]`, and its eigenfunctions reduce the coherence quotient to a weighted cylinder-variance ratio, to which the bounded-occurrence lemma applies for arbitrary state probabilities.

---

## 2. Exact rational certification

The included verification script yields **`TOTAL PASS=770 FAIL=0`** in about 41 seconds (pure Python 3 stdlib, exact `Fraction`, deterministic, no file input).

**A. Geometry / Gram cross-checks.** Single-edge cut counts are `n'^3` per sign for `n'=2,3,4`; the adjacent collinear pair has two states of count `n'^3` for `n'=3,4` giving `R = n'^3`, and three states of count `8` at `n'=2` giving `R/n'^3 = 3/11` for fair bits. The aligned transverse pair reproduces `1/11, 4/21, 9/34` at `n'=4,6,8` (formula `n'^3 * 2(n'-2)^2 / [n'(3n'+10)]`). Perpendicular, mixed three-edge and four-star configurations satisfy `R <= n'^3`.

**B. Single-edge operator checks.** For ten finite product models the script verifies `D A = T^T diag(p) T` symmetry, exact PSD of `A` and `(1/2)I - A` on the mean-zero subspace, exact characteristic-polynomial spectra, explicit eigenvectors, and the direct single-edge ratio:

| model (alphabet, coarse map) | coarse law | mean-zero spectrum of `A` | single-edge `R/n'^3` |
|---|---|---|---|
| fair/biased 2-state sum (`0,1,2`) | `(1/4,1/2,1/4)` or `(1/9,4/9,4/9)` | `{1/2, 0}` | `0` |
| biased 2-state OR, `p=(1/3,2/3)` | `(1/9, 8/9)` | `{1/4}` | `2/3` |
| biased 2-state XOR, `p=(1/3,2/3)` | `(5/9, 4/9)` | `{1/10}` | `8/9` |
| uniform 3-state sum, uniform 4-state sum | binomial-like | `{1/2, 1/6, 0,0}`; `{1/2, 1/6, 1/12, 0,0,0}` | `4/5`; `10/11` |
| nonuniform 3-state sum `(1/2,1/3,1/6)` | `(1/4,1/3,5/18,1/9,1/36)` | `{1/2, 1/6, 0,0}` | `4/5` |
| unordered pair on 3 states | `(1/9,2/9,2/9,1/9,2/9,1/9)` | `{1/2, 1/2, 0,0,0}` | `0` |
| `S_3` commutator class | `(1/2, 1/2)` | `{2/9}` | `5/7` |
| `Q_8` commutator | `(5/8, 3/8)` | `{1/5}` | `3/4` |

**C. Variance lemma on arbitrary laws.** 90 deterministic random families (2 to 4 coordinates, alphabet sizes 2 to 3, rational nonuniform laws, 1 to 5 events, integer weights, `M` = maximum atom load) give 180 exact passes, including the intermediate ANOVA bound; 32 families attain equality. A duplicate-event family attains `Var(2X) = 4 Var(X) = M * 2 Var(X)` at `M = 2`.

**D. Direct fine-space engine.** A clean-room engine builds the full fine product measure on `q^{2k}` states, computes `P'_x J g` by conditional averaging over inside halves, `Q` by coarse conditional averaging, `w_x = P P'_x J g`, and `R_coh` directly with no Gram or eigenbasis assumptions. Results: single-edge `unif3_sum` eigenmode `R/n'^3 = 4/5` at `n'=4`; 14 random non-eigenfunction tables match identity (3); collinear pairs attain `R/n'^3 = 1` at `n'=3,4` for `unif3_sum` and `bias23_xor`, and at `n'=3` for `bias23_or`, `unif3_unord`, `S3_comm`; at `n'=2` the collinear ratios are `371/395` and `1859/1899`, below `1`; aligned, perpendicular, mixed three-edge, and random-table configurations across non-Gaussian models all satisfy `R/n'^3 <= 1` (exact fractions in the log).

---

## 3. Non-abelian and SU(2) character-chaos scope

### 3.1 Product-Haar group-product degeneracy (`PROVED`)

Let `G` be a compact or finite group with Haar probability `m_G`, and take `c_e = U_{e,0} U_{e,1}` with iid Haar halves. Right invariance of Haar gives, for every mean-zero `h` and every fixed `u`,
`E[h(U_0 U_1) | U_1 = u] = int h(xu) dm_G(x) = int h dm_G = 0`, and similarly conditional on `U_0`. Hence `T_e^+ = T_e^- = 0`, `A_e = 0`, `mu_e = 0`, and by (1) `w_x(v) = 0` for all anchors and mean-zero factors. Therefore `w_x(g) = 0` for every mean-zero coarse `g` and `R_coh(g) = 0/0` is empty. The product-law theorem applies only vacuously at `beta_W = 0` for the product-Haar SU(2) character-chaos block map.

Certification: exhaustive checks on `S_3` and `Q_8` that `sum_a h(a b) = 0` for all zero-mean basis functions and all `b`, with right translation a bijection; exact SU(2) Peter-Weyl integration against the class-angle Haar measure, verifying orthonormality `E[chi_j chi_k] = delta_{jk}` for spins `0, 1/2, ..., 9/2` (100 checks), `E[chi_j] = delta_{j0}`, dimensions `2j+1`, and the fusion ring `chi_a chi_b = sum_{c=|a-b|}^{a+b} chi_c`.

### 3.2 Coupled non-abelian symmetric coarse maps (`PROVED`, certified)

For iid uniform halves on `S_3` or `Q_8` and coarse variable the conjugacy class of the commutator `x_0 x_1 x_0^{-1} x_1^{-1}` (symmetric under exchange), `A_e` is nonzero. On `S_3`, the coarse law is `(1/2,1/2)` and the mean-zero spectrum is `{2/9}`, giving single-edge ratio `5/7`, perpendicular pair ratios `2201/2422, 2482/2667` at `n'=2,3`, aligned pair ratio `5/7` at `n'=2`, and collinear saturation `1` at `n'=3`. On `Q_8`, the commuting-pair count is 40 of 64, the mean-zero spectrum is `{1/5}`, and the single-edge ratio is `3/4`. All direct fine-space ratios are at most `1`.

### 3.3 The symmetry hypothesis is essential (`PROVED`, re-certified example)

For an asymmetric coarse map the two half-conditional operators can differ. Take iid halves on `{0,1}` with `p=(2/3,1/3)`, the asymmetric map `c=0` on `(0,0),(1,1)`, `c=1` on `(0,1)`, `c=3` on `(1,0)`, and `f(0)=-4/9`, `f(1)=f(3)=5/9`. Then `w^+ = (-2/45, -1/9, 2/9)` differs from `w^- = (-2/45, 2/9, -1/9)`, so `A_+ != A_-`; `h^{+-} = <w^+, w^-> = -4/405` is negative, giving positive cross term `C = 4/405`; direct evaluation yields `R_coh/n'^3 = 2` exactly at `n'=2,3`. Dropping symmetry therefore raises the single-edge ceiling from `1` to `2`, showing the boundary of Theorem 1 is sharp.

### 3.4 Actual Wilson leading character channels (`PROVED` arithmetic; all-order `OPEN`)

For actual 4D SU(2) Wilson at `beta_W > 0`, the plaquette action correlates fine halves across different coarse paths and Theorem 1 does not apply. The exact leading character channels are compatible with `C=1` and force `C >= 1` asymptotically:

- Order `beta_W` single coarse-plaquette trial: `R^{(1)}(n) = 4n(7n^2+2)/(5n+4)` for `n'=2n`, so `R^{(1)}/n'^3 = (7n^2+2)/(2 n^2 (5n+4)) < 1` for all `n >= 1` (checked `n=1..40`; `1/2` at `n'=2`, `15/56` at `n'=4`), with `R^{(1)} ~ (7/5) n'^2`.
- Leading `V_2` channel: `R^{(2)}(n') = n'^2(2n'^2-2n'+1)/(2n'-1)`, so `R^{(2)}/n'^3 = 1 - (n'-1)/(n'(2n'-1)) < 1` (checked `n'=2..30`; `25/28` at `n'=4`, `481/496` at `n'=16`), strictly increasing to `1`, with exact positive gap `n'^3 - R^{(2)} = n'^2(n'-1)/(2n'-1)`.
- Weighted quotient and baseline: `K_{V2}(n') = (2n'^2-2n'+1)/(128(n'+1)(n'+3)) < 1/64`, since `1/64 - K_{V2} = (10n'+5)/(128(n'+1)(n'+3)) > 0` (checked `n'=2..40`); `A_0(n') = (n'+1)(n'+3)/n'^2 = 1 + 4/n' + 3/n'^2`.
- Inherited `beta_W^2` character-chaos trial ratios (split-inequality ratios, not diagonal coherence): `R_A = n/(n+1) + beta_W^2/[16(n+1)^2]` and `R_B = 1 - 3/((2n+1)(2n+3)) + beta_W^2 (n+2)(17n+16)/[16(2n+1)^2(2n+3)^2]`, with `R_B < 1` for `beta_W < 2.898`.

The exact obstruction for the product-law lift to actual Wilson is therefore independence of fine halves across coarse paths, not Gaussianity. Actual interacting 4D SU(2) Wilson all-`g`/all-order coherence remains `OPEN`.

---

## 4. Files and reproducibility

- Included verification script and captured results file: `TOTAL PASS=770 FAIL=0`; Sections A to H; pure Python 3 standard library, exact `Fraction` arithmetic, deterministic seeds, no file input.
- Run the included `.py` script with `python3`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
