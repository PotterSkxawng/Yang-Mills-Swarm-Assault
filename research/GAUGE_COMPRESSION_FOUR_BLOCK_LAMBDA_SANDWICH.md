# Gauge compression: four-block threshold refinement, density-ratio lambda_min_perp sandwich, and W-block dominance in finite models

## Integrator card

- **Exact claims/labels:**
  1. **Density-ratio spectral sandwich (`PROVED`, finite torus, gauge-invariant laws).** Let `mu` be a gauge-invariant probability law on fine links of a finite torus with `0 < a <= dmu/dHaar <= b < infinity`, and let `lambda_min_perp(mu)` be the infimum of the Rayleigh quotient of `L' = n'^{-d} sum_x (I - P'_x)` on the orthogonal complement `(A')^perp` of the gauge-invariant subspace. Then `(A')^perp` is the same subspace for `mu` and `Haar`, and
     \[
     \frac{a}{b}\ \le\ \lambda_{\min}^{\perp}(\mu)\ \le\ 1 .
     \]
     The lower bound follows by comparing each conditional-expectation distance under `mu` and Haar plus the exact Haar bound `L'_Haar >= I` on non-empty ANOVA supports; the upper bound is attained by a single-link nontrivial character trial (with Haar one-sided mean zero), which lies in `(A')^perp`.
  2. **Actual 4D SU(2) Wilson specialization (`PROVED`, finite legal torus, all `beta_W >= 0`).** For `dmu_beta = Z^{-1} exp((beta_W/2) sum_p chi_{1/2}(U_p)) dHaar` with `|chi_{1/2}| <= 2` and `6 M^4` plaquettes, one has
     \[
     e^{-12\beta_W M^4}\ \le\ \lambda_{\min}^{\perp}(\beta_W,M,n')\ \le\ 1,
     \]
     with equality `lambda_min_perp = 1` at `beta_W = 0`. At every finite `beta_W, M` the lower bound is strictly positive, but it decays with volume, so it does not give a uniform-in-torus positive floor.
  3. **Four-block threshold refinement (`PROVED`, finite algebra; consolidates the four-block correction).** On `A'^perp = W direct-sum K_g` with `W = U((A'^c)^perp)` and `K_g = A'^perp cap ker U^*`, full-space H2 is equivalent to: gauge-invariant H2 on `A'`, `L_{KK} - C_A^{-1} I >= 0`, and the `W`-Schur inequality `C_B^{-1} T_c|_W <= L_{WW} - L_{WK}(L_{KK} - C_A^{-1} I)^{-1} L_{KW}`. In particular every full-space H2 pair satisfies the scalar necessary conditions
     \[
     C_A \ge \frac{1}{\lambda_{\min}(L_{KK})},\qquad
     C_B \ge \max(r_A, r_B),
     \]
     where `r_A = sup_{G in A'^c_0} E^c_n(G)/E'_{n'}(UG)` and `r_B = sup_{F in (A'^c)^perp} E^c_n(F)/E'_{n'}(UF)`. If `L_{WK} = 0`, these scalar floors together with gauge-invariant H2 are also sufficient. The old two-block identity `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)` and the claim that `W` has no `C_B` effect are false; the `W` block is active and couples to `K_g`.
  4. **W-block scalar dominance verdict (`PROVED` for the 1D `Z_2` `4 -> 2` family and the exact 2D `Z_2` Wilson `4x2 -> 2x1` toy; `OPEN` in general).** In the 1D family with `p = P(H=0) in (0,1)`, `p_* = min(p,1-p)`, `r_A = 1` and `r_B(p) = (2-2p_*)/(2-p_*) < 1` for every finite `p`, so the `W` block never raises the `C_B` floor there. In the 2D `Z_2` Wilson toy at `m = 1/2`, exact rational certificates give `r_B = 273/269 > 1` and `r_A = 273/257 > r_B` (ratio `257/269 < 1`), so again `W` is strictly dominated by the gauge-invariant coarse ratio; `r_B > 1` still certifies that the `W` block contributes a nontrivial necessary `C_B` condition. Arbitrary orbit-weight searches in the 2D toy did not exceed `r_B/r_A < 1` (best recorded numerical ratio `0.9086833371580615`). Whether `r_B <= r_A` holds for every gauge-invariant law is `OPEN`; a proof or an explicit counterexample is the minimal missing scalar lemma for comparing full and gauge-invariant `C_B` frontiers.
  5. **Minimal missing actual-Wilson lemma for `C08-L4` (`OPEN`).** Uniform-in-torus positive lower bound on `lambda_min(L_{KK})` together with the `W`-Schur condition at `beta_W > 0`. The density-ratio sandwich decays as `e^{-12 beta_W M^4}` and cannot supply it; fixed-torus small-`beta` results (`1 + 3 beta_W^2/(16 n') + O(beta_W^3) <= C_A^{min,full}` via the single-link `K_g` vector, where the old `3/(4n'^4)` is only a non-sharp upper bound) are finite-volume only. Actual 4D SU(2) Wilson `lambda_min_perp` uniform bounds, full-space H2 for all `beta_W>0`, `(H2)_diag`, and the mass gap remain `OPEN`.
- **Scope:** exact finite-lattice/finite-group algebra and certified rational computations; the only actual-Wilson statements are the finite-torus density sandwich at all `beta_W>=0` and cited finite-volume small-`beta` facts. No weak-coupling or continuum claim.
- **Constants:** `a/b`; `e^{-12 beta_W M^4}`; `6 M^4` plaquettes; `lambda_min_perp <= 1`; `r_B(p) = (2-2p_*)/(2-p_*)`; `r_B = 273/269`, `r_A = 273/257`, ratio `257/269`; search ratio `0.9086833371580615`; `3/(16n')` versus `3/(4n'^4)`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (**97 PASS / 0 FAIL**, pure Python 3 stdlib exhaustive rational checks), plus exploratory `explore_1d.py`, `explore_2d.py` (not part of the certified rerun).
- **One-line public summary:** A density-ratio spectral sandwich bounds `lambda_min_perp` two-sidedly and certifies the actual-Wilson finite-torus bounds, while a four-block threshold refinement shows the `W` block contributes its own `C_B` floor, strictly dominated by the gauge-invariant coarse ratio in the exact 1D family and 2D Wilson toy, leaving a uniform-in-torus fibre floor as the precise missing lemma.
- **Opening exploited:** the four-block correction (`earlier report` Theorem 1, audited by `earlier report`), the C08 verdict card density-ratio and small-`beta` statements (`earlier report`), the unconsolidated density-ratio and `r_B` search scripts of `earlier report`, and the exact 1D/2D `r_B` versus `r_A` tables of `earlier report` together with the `2x2->1x1` exact brackets of `earlier report`; sibling `earlier report` owns the independent red-team coefficient/ledger audit.
- **Ledger item moved:** `C08-L4` (gauge compression physical kernels, full vs invariant H2, universal `lambda_min_perp` bounds): the density-ratio sandwich is now proved and exact-certified, the four-block criterion is refined to exact scalar plus Schur thresholds, the `W`-block scalar dominance question is settled in the exact 1D and 2D models and isolated as an open general inequality, and the minimal missing actual-Wilson uniform fibre-floor lemma is stated.

---

## 1. Density-ratio spectral sandwich (`PROVED`)

Let `Lambda_M` be a finite torus, `H` product Haar on fine links, `mu` a gauge-invariant probability with density `rho = dmu/dH` satisfying `0 < a <= rho(x) <= b < infinity` for all configurations (finite torus, finite group or compact group with continuous positive density; the same proof applies to any equivalent pair). Let `A'` be the space of gauge-invariant `L^2` functions and `P'_x` the conditional expectation onto functions depending only on links outside cube `V_x`. Define `L' = n'^{-d} sum_x (I - P'_x)` and `lambda_min_perp(mu) = inf_{0 != f in (A')^perp_mu} <f,L'f>_mu / ||f||_mu^2` (on a finite torus with continuous compact group the infimum is the bottom of the spectrum; finite-dimensional in the finite-group case).

**Lemma 1.1 (gauge-invariant complement is measure independent).** `rho` is gauge invariant, so multiplication by `rho` maps `A'` onto `A'`. If `f in (A')^perp_mu` and `h in A'`, then `0 = <f,h>_mu = <f,rho h>_H`; since `rho A' = A'`, `f in (A')^perp_H`. The converse uses `1/rho`. Hence `(A')^perp_mu = (A')^perp_H` as a subspace of functions.

**Lemma 1.2 (Haar bottom bound).** On `L^2(H)` decompose by ANOVA over link coordinates. A function whose non-empty support set is `S` is an eigenfunction of `L'_Haar` with eigenvalue `N(S)/n'^d`, where `N(S)` is the number of fine cube anchors `x` whose cube `V_x` meets `S`. Every single link lies in exactly `n'^d` cubes (one choice of the remaining `n'-1` anchor coordinates per direction), so `N(S) >= n'^d` for every nonempty `S`. Therefore `L'_Haar >= I` on mean-zero `L^2(H)` and, in particular, on `(A')^perp_H` (which contains no constants since `1 in A'`).

**Lemma 1.3 (distance comparison).** For every cube `x`, let `F_x` be the outside-link sigma-field. The conditional expectation `P_{x,mu}` is the orthogonal projection in `L^2(mu)` onto `L^2(F_x)`, so for every `f`,
\[
\|f-P_{x,\mu}f\|^2_\mu \le \|f-g\|^2_\mu \le b\|f-g\|^2_H \quad\text{for every } g\in L^2(F_x);
\]
taking `g = P_{x,H} f` gives `||f-P_{x,mu}f||^2_mu <= b||f-P_{x,H}f||^2_H`. Reversing the roles of `mu` and `H` gives the lower comparison `a||f-P_{x,H}f||^2_H <= ||f-P_{x,mu}f||^2_mu`. Averaging over `x` with the factor `n'^{-d}` yields
\[
a\,\langle f,L'_H f\rangle_H \le \langle f,L'_\mu f\rangle_\mu \le b\,\langle f,L'_H f\rangle_H .
\tag{1.1}
\]

**Theorem 1.1.** For every gauge-invariant `mu` with `0 < a <= dmu/dH <= b` and every `f in (A')^perp`,
\[
\frac{\langle f,L'_\mu f\rangle_\mu}{\|f\|^2_\mu}
\ge \frac{a\,\langle f,L'_H f\rangle_H}{b\,\|f\|^2_H}
\ge \frac{a}{b},
\]
using Lemma 1.3, Lemma 1.2 and `||f||^2_mu <= b||f||^2_H`. Hence `lambda_min_perp(mu) >= a/b`.

**Upper bound `lambda_min_perp(mu) <= 1`.** Take a nontrivial irreducible character `chi` of the compact group `G` and let `f(U) = Re chi(U_e)` on a fixed single link `e` (for SU(2) use `chi_{1/2}=tr U_e`; for a finite group use a nontrivial irreducible character). For every fixed `U_e`, the Haar average over the left endpoint gauge rotation satisfies `int_G chi(g U_e) dg = 0`, and similarly for the right endpoint. Since `mu` is gauge invariant, averaging the gauge rotation at the base vertex gives `<f,h>_mu = 0` for every gauge-invariant `h` (in particular `f` is orthogonal to `1` and lies in `(A')^perp_mu`). The same averaging gives `mu(f)=0`. Only the `n'^d` cubes containing the base vertex of `e` have `(I-P'_x)f != 0`; each conditional expectation is a contraction, so `||(I-P'_x)f||^2_mu <= ||f||^2_mu`, and therefore
\[
\langle f,L'_\mu f\rangle_\mu = n'^{-d}\sum_x \|(I-P'_x)f\|^2_\mu \le n'^{-d}\cdot n'^d\|f\|^2_\mu = \|f\|^2_\mu .
\]
Thus `lambda_min_perp(mu) <= 1`. This completes the proof of the sandwich `a/b <= lambda_min_perp(mu) <= 1`. ∎

**Finite-model certificates.** `checks.py` Section 1 builds the exact rational weighted operator `L'` on the 1D `Z_2` ring `4 -> 2` (`n'=2`) for `p = P(H=0) in {1/2, 3/4, 1/4, 9/10, 1/10, 99/100}`. The dense matrix `A - (a/b)B` on the 14-dimensional `(A')^perp` is certified positive semidefinite by exact rational symmetric elimination, with `a/b = min(p,1-p)/max(p,1-p)` (`1, 1/3, 1/3, 1/9, 1/9, 1/99`); the single-link trial quotient is exactly `1`. For the 2D `Z_2` `2x2 -> 1x1` toy at `m=1/2, 4/5`, `a/b = ((q-p)/(q+p))^4 = 1/81, 1/6561`, and both are below the certified lower `lambda_min_perp` brackets `12500/25221 = 0.495618...` and `100000/1300673 = 0.076883...` coming from the exact floor brackets of `earlier report`.

## 2. Actual 4D SU(2) Wilson specialization (`PROVED`, finite torus)

Use the standard finite-torus Wilson measure of `earlier report`, `dmu_beta = Z^{-1} exp((beta_W/2) sum_p chi_{1/2}(U_p)) dHaar`, where `chi_{1/2}(U) = tr U` for SU(2) fundamental and `|chi_{1/2}(U_p)| <= 2`. On a 4D torus of side `M` there are `C(4,2) M^4 = 6 M^4` plaquettes. Hence the action `S = (beta_W/2) sum_p chi_{1/2}(U_p)` satisfies
\[
|S| \le \frac{\beta_W}{2}\cdot 2\cdot 6M^4 = 6\beta_W M^4,
\]
so the density `rho = e^S/Z` has `max rho / min rho <= e^{12 beta_W M^4}`. Taking `a = min rho`, `b = max rho` in Theorem 1.1 gives
\[
e^{-12\beta_W M^4}\ \le\ \lambda_{\min}^{\perp}(\beta_W,M,n')\ \le\ 1.
\tag{2.1}
\]
At `beta_W = 0`, `rho = 1` and `L'_Haar >= I` while the single-link character attains quotient `1`, so `lambda_min_perp = 1`. The lower bound (2.1) is strictly positive at every finite `beta_W, M`, but its logarithm `-12 beta_W M^4` tends to `-infinity` as `M -> infinity` at fixed `beta_W > 0`. It therefore cannot prove a positive lower bound uniform in the torus side or cube size. `checks.py` Section 1 verifies `6 M^4 = 393216` at `M=16`, `|S| <= 6 beta_W M^4`, the density log-ratio `2 max|S| = 12 beta_W M^4 = 196608/25` at `beta_W = 1/100`, and the sample exponential ordering on a smaller torus.

Small-coupling complement (inherited, finite-volume): the single-link vector `h_e = tr U_e` is a nontrivial-character single-link function, so by the proof above `h_e in (A')^perp_mu`; moreover for `b=2` every fine link has an odd endpoint and the centre gauge transformation `-I` at that endpoint fixes the coarse block products while flipping `tr U_e`, so `h_e in K_g = A'^perp cap ker U^*`. Hence `lambda_min(L_{KK}) <= <h_e,L'h_e>/||h_e||^2 = 1 - 3 beta_W^2/(16n') + O(beta_W^3)` (`earlier report` sharp coefficient) and every full-space H2 pair at small positive `beta_W` on a fixed finite torus obeys `C_A >= 1/lambda_min(L_{KK}) >= 1 + 3 beta_W^2/(16 n') + O(beta_W^3)`, strictly above the gauge-invariant frontier `C_A^{min,gi} < 1`. The older `3/(4n'^4)` expression is only a non-sharp upper bound on the same Rayleigh quotient; `checks.py` Section 3 verifies `3/(16n') > 3/(4n'^4)` for `n'=2,3,4,6,8` (`3/32>3/64`, `3/64>3/1024`, etc.).

## 3. Four-block threshold refinement (`PROVED`, finite algebra)

Let `L^2(mu') = U A'^c direct-sum H_perp direct-sum W direct-sum K_g`, where `A'^c` is the coarse gauge-invariant space, `U F = F o c` is the isometric pullback, `Q = U U^*`, `P = I-Q`, `T_c = U L_c U^*`, `H_perp = A' cap ker U^*`, `W = U((A'^c)^perp)` and `K_g = A'^perp cap ker U^*`. On the four sectors:
- `U A'^c`: `Q=I, P=0, T_c = U L_c^{A'^c} U^*`;
- `H_perp`: `Q=0, P=I, T_c=0`;
- `W`: `Q=I, P=0, T_c = U L_c^{(A'^c)^perp} U^* != 0` in general;
- `K_g`: `Q=0, P=I, T_c=0`.

Write the restriction of `L'` to `A'^perp = W direct-sum K_g` as the block matrix `[[L_WW, L_WK],[L_KW, L_KK]]`. The quadratic form of full-space H2 is `L' - C_A^{-1} P - C_B^{-1} T_c`, which splits orthogonally into the gauge-invariant form on `A'` and, on `W direct-sum K_g`,
\[
\begin{pmatrix} L_{WW} - C_B^{-1} T_c|_W & L_{WK} \\ L_{KW} & L_{KK} - C_A^{-1} I \end{pmatrix} \succeq 0 .
\tag{3.1}
\]
Thus full-space H2 holds iff gauge-invariant H2 holds on `A'`, `L_{KK} - C_A^{-1} I` is positive semidefinite (strictly positive in the interior), and the Schur complement
\[
L_{WW} - C_B^{-1} T_c|_W - L_{WK}(L_{KK} - C_A^{-1} I)^{-1} L_{KW} \succeq 0
\tag{3.2}
\]
is positive semidefinite (with the usual limiting interpretation on the boundary). Testing (3.1) on `f in K_g` (where `P=I, T_c=0`) gives the scalar `C_A` floor
\[
C_A \ge \frac{1}{\lambda_{\min}(L_{KK})},
\tag{3.3}
\]
and testing on `f = U F` with `F in (A'^c)^perp` (where `P=0` and `T_c U F = U L_c F`) gives
\[
C_B \ge r_B := \sup_{0\ne F\in(A'^c)^\perp} \frac{E^c_n(F)}{E'_{n'}(UF)},
\qquad
C_B \ge r_A := \sup_{0\ne G\in A'^c_0} \frac{E^c_n(G)}{E'_{n'}(UG)},
\tag{3.4}
\]
with `E^c_n(F) = <F,L_c F>_{mu^c}` and `E'_{n'}(UF) = <UF,L' UF>_{mu'}`. The second inequality is already part of gauge-invariant H2 on `A'`; the first is the new `W` scalar condition. If `L_{WK}=0`, (3.1) is diagonal and these scalar floors with gauge-invariant H2 are equivalent to full-space H2. If `L_{WK} != 0`, the coupled condition (3.2) is strictly stronger than the scalar floors. ∎

**Relation to inherited results.** This is the finite-algebra content of the four-block correction: the old two-block formula `S_full <=> S_gi and C_A >= 1/lambda_min_perp` (and `C_B^{min,full}=C_B^{min,gi}`) is refuted by the nonzero `W` block; the exact `1D` counterexample has `W=span{f_0,f_1}` with `Q=I, P=0, T_c f_0 != 0` and `W` ratio `2/3` (Haar) and `6/7` (holonomy weights `(3,1)`), reproduced by direct exact calculation in `checks.py` (`p=1/2 -> 2/3`, `p=3/4 -> 6/7`). The universal upper `lambda_min_perp <= 1` of Theorem 1.1 survives, but `1/lambda_min_perp` is not the exact pure-fibre `C_A` threshold when `L_{WK} != 0` or when `lambda_min` is attained on `W`: the `C_A` scalar threshold is `1/lambda_min(L_{KK})`, not `1/lambda_min_perp`; the `W` block contributes `C_B` constraints instead.

## 4. Exact W-block dominance: 1D family, 2D Wilson toy, and the open general inequality

### 4.1 One-dimensional `Z_2` family (`PROVED` exact for all `p`)

Consider the 1D `Z_2` ring `M=4 -> L=2`, `n'=2, n=1`, with gauge-invariant law specified by `p = P(H=0) in (0,1)`: weight `p/8` on each of the 8 configurations of holonomy `H=0`, and `(1-p)/8` on each of the 8 configurations of `H=1`. Gauge orbits are determined by the holonomy `H = sum_e U_e mod 2`; `A' = span{1,h}` with `h(U) = (-1)^H`; `A'^c = span{1,h}` on the coarse 2-link ring; `B^c = (A'^c)^perp` is 2-dimensional with basis `g_0(V)=(-1)^{V_0}`, `g_1(V)=(-1)^{V_1}`; `K_g` is 12-dimensional. Direct exact evaluation (`checks.py` Section 2) gives:
- for the gauge-invariant coarse mode `h`, `E^c(h)/E'(U h) = 1`, so `r_A = 1`;
- on `B^c`, the generalized pencil `(A_c, A_f)` has determinant roots `r_B(p)` and a smaller root, with
\[
r_B(p) = \frac{2-2p_*}{2-p_*},\qquad p_* = \min(p,1-p),
\]
and `r_B(p) < 1` for every `p in (0,1)` (`p=1/2: 2/3`; `p=1/4,3/4: 6/7`; `p=1/10,9/10: 18/19`; `p=1/100,99/100: 198/199`; `p=1/3,2/3: 4/5`). Hence `r_B(p) < r_A = 1`, and the `W` block never raises the scalar `C_B` floor in this family; full-space H2 adds only the single-link `K_g` floor `C_A >= 1`.

### 4.2 Two-dimensional `Z_2` Wilson toy (`PROVED` exact rational, inherited certificate)

On the `2D Z_2` `4x2 -> 2x1` torus (`n'=2, n=1`) at Wilson parameter `m = tanh(beta) = 1/2`, the exact rational certificate `earlier report/exact_2d_cert.log` gives `||S_B|| = 32/273`, `||S_gi|| = 128/273`, and the two coarse-form ratios
\[
r_B = \max_{F \in B^c} \frac{E^c(F)}{E'_2(UF)} = \frac{273}{269} = 1.014869888\ldots > 1,
\qquad
r_A = \max_{F \in A^c_0} \frac{E^c(F)}{E'_2(UF)} = \frac{273}{257} = 1.062256809\ldots .
\]
Thus `r_B > 1` (the `W` block imposes a genuine non-unit `C_B` floor, unlike the 1D family where `r_B<1`), but still `r_B/r_A = 257/269 = 0.95539... < 1`: the gauge-invariant coarse ratio `r_A` dominates. `checks.py` verifies the exact arithmetic identities `273/269 > 1`, `273/269 < 273/257`, and `(273/269)/(273/257) = 257/269 < 1`.

### 4.3 General inequality (`OPEN`) and numerical evidence

**Question (`OPEN`).** Is `r_B(mu) <= r_A(mu)` for every gauge-invariant fine law `mu` and equivariant block map? Equivalently, does the `W` block ever raise the scalar `C_B` floor above the gauge-invariant coarse ratio? The 1D exact family and the exact 2D Wilson toy both satisfy `r_B < r_A`; the `earlier report` partial search over arbitrary orbit weights on the 2D `4x2 -> 2x1` toy recorded best numerical ratio `r_B/r_A = 0.9086833371580615 < 1` (`best_rb.txt`; not a proof) and `earlier report` reported no counterexample to the related BL norm inequality in 120 sparse plus 12 dense random orbit-weight laws. No proof is known; a counterexample would show the natural full-space `C_B` frontier can strictly exceed the gauge-invariant coarse ratio, and a proof would reduce the scalar part of the full-space reduction to `C_A >= 1/lambda_min(L_{KK})` and `C_B >= r_A` (with the Schur coupling (3.2) still required when `L_{WK} != 0`). This is the minimal missing scalar lemma.

## 5. Minimal missing actual-Wilson lemma and ledger status

For actual 4D SU(2) Wilson on a legal fine torus `Lambda_M` with `M = bL`, `n' = b n_0` and dyadic block map `c_b`:

- **Proved here:** density-ratio sandwich `e^{-12 beta_W M^4} <= lambda_min_perp <= 1` at every finite `beta_W >= 0`; exact four-block scalar/Schur criterion (3.1)-(3.4); exact 1D all-law and 2D Wilson-toy `r_B`/`r_A` verdicts; finite-model PSD certificates.
- **Open minimal missing lemma (uniform fibre floor and W-Schur control).** There do not exist constants `beta_1 > 0`, `c_A > 0`, `C_B < infinity` independent of the torus side `M` and cube `n'` along a dyadic tower such that for all `beta_W in (0,beta_1)` (or all `beta_W > 0`) and all legal tori,
  \[
  \lambda_{\min}(L_{KK}(\beta_W,M,n')) \ge c_A
  \quad\text{and}\quad
  \text{the }W\text{-Schur inequality (3.2) holds for } C_A = c_A^{-1},\ C_B = C_B .
  \]
  More precisely, one needs a uniform positive lower bound on `lambda_min(L_{KK})` together with (3.2) at `(C_A,C_B)` independent of `(M,n')`; the scalar `r_B <= r_A` question of §4.3 is the complementary scalar piece.
- **Why density equivalence cannot supply it:** the only general lower bound proved here is `e^{-12 beta_W M^4} -> 0` as `M -> infinity` at fixed `beta_W > 0`; any uniform lower bound must use finite-`beta` Gibbs curvature (plaquette coupling) beyond absolute continuity with respect to Haar. The fixed-torus small-`beta` result `C_A^{min,full} >= 1 + 3 beta_W^2/(16n') + O(beta_W^3)` is non-uniform in `L,n'` and does not give `beta_1` independent of the torus.
- **Ledger status:** `C08-L4` finite algebra and density sandwich are `PROVED`; 1D/2D `W` dominance is `PROVED`/exact; general `r_B <= r_A` and the uniform actual-Wilson fibre floor remain `OPEN`; physical gauge-invariant H2 at all `beta_W>0`/all tori remains `OPEN` (its own minimal missing lemma is the all-rung uniform split inequality with summable `C_B` excess for intermediate non-Wilson block laws, as isolated in `earlier report`). No toy, finite-model, or finite-volume perturbative result is presented as an actual 4D SU(2) Wilson all-coupling theorem.

## 6. Reproducibility

From `the working archive report/`: `python3 checks.py` (pure Python 3 standard library; exact `Fraction` arithmetic; deterministic; writes `checks.log`), last run **97 PASS / 0 FAIL**, exit 0. Sections: (1) exact 1D `4 -> 2` PSD certificates for the density-ratio sandwich at six `p` values, 2D exact bracket comparisons, Wilson plaquette/action/log-ratio arithmetic; (2) exact 1D generalized pencil identities for `r_B(p)` and `r_A=1` at nine `p` values, 2D Wilson toy rational comparisons, search-ratio arithmetic; (3) decay/non-uniformity and small-`beta` coefficient arithmetic. Exploratory scripts `explore_1d.py` and `explore_2d.py` are kept only as search aids and are not invoked by `checks.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
