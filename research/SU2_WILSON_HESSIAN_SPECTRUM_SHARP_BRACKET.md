# Global Hessian Spectrum, Sharp Curvature Bracket, and Fully Frustrated Critical Point for Finite-Volume 4D SU(2) Wilson Theory

**Integrator card**

- **Claims and labels:**
  1. `PROVED`: (Sharp single-plaquette Hessian floor) For every holonomy `P in SU(2)` and every four tangent vectors `B_1,...,B_4 in su(2) ~= R^3`, writing `P = p_0 + p`, `S = sum_i B_i`, `K = sum_{i<j} B_i x B_j`, `r^2 = sum_i |B_i|^2`,
     `p_0 |S|^2 - 2 p . K >= -4 r^2`,
     with equality at `P = -I` and `B_1 = B_2 = B_3 = B_4`. The exact constant is `4`, not the previously quoted loose envelope constant `5`.
  2. `PROVED`: (Global Hessian floor) On any finite 4D hypercubic box (periodic torus `L >= 2` included) with at most six incident plaquettes per link, the actual SU(2) Wilson action `V_beta` satisfies
     `Hess V_beta >= -24 beta g`.
     Hence the canonical product metric satisfies `CD(2 - 24 beta, infinity)` for `0 <= beta < 1/12`. The Langevin generator has Poincare gap at least `2 - 24 beta` on mean-zero functions and log-Sobolev constant at most `2/(2 - 24 beta)`.
  3. `PROVED`: (Fully frustrated critical point and exact spectrum) On every periodic 4D torus with even side `L`, there is an explicit central link configuration `U*` (`U_e = (+/-) I`) with every plaquette holonomy equal to `-I`. It is a critical point and global maximum of `V_beta`, with `V_beta(U*) = 2 beta P = 12 beta V`. At `U*`, `Hess V_beta = -beta Q`, where `Q = d^* d` is the lattice curl Laplacian on 1-cochains. For each of the three Lie-algebra colors and each Fourier momentum `k != 0`, `Q` has eigenvalue `lambda(k) = sum_mu |e^{i k_mu} - 1|^2 = sum_mu 4 sin^2(k_mu/2)` with multiplicity `3`, and one zero eigenvalue in the gradient direction; at `k = 0` all four directions are zero. Consequently `lambda(k) <= 16`, with equality only at `k = (pi,...,pi)`; the bottom Hessian eigenvalue at `U*` is `-16 beta` with multiplicity `9`. On the horizontal (gauge-quotient) tangent space at `U*` the Hessian has Morse index `9(V-1)` and nullity `12` (harmonic 1-forms), while the gauge orbit contributes `3(V-1)` exact-form zeros.
  4. `PROVED`: (Curvature ceiling `beta = 1/8`) At `U*`, for the `lambda = 16` horizontal multi-link mode `X`,
     `(Ric + Hess V_beta)(X,X) = (2 - 16 beta) |X|^2`.
     Therefore `CD(rho, infinity)` fails for every `rho > 0` and every `beta > 1/8` (even `CD(0, infinity)` fails). Combined with claim 2, the exact full-CD critical coupling satisfies the strictly sharpened bracket
     `1/12 <= beta_CD <= 1/8`
     in place of the previous bracket `1/15 <= beta_CD <= 1/3`.
  5. `ERRATUM/SHARPENING`: The prior per-plaquette envelope bound `-5 beta r^2` and global bound `Hess V_beta >= -30 beta g` are valid but not sharp. Equality in `|S|^2 <= 4 r^2` forces all `B_i` equal and hence `K = 0`, so the two inequalities used for the abstract corner `sqrt(16+9)=5` cannot be saturated simultaneously. The exact single-plaquette constant is `4`, certified by Lemma 1 and the equality example; the global floor improves from `-30 beta` to `-24 beta`, the sufficient CD threshold from `1/15` to `1/12`, and the failure threshold from `1/3` to `1/8`.
- **Scope:** exact finite-volume actual 4D SU(2) Wilson lattice gauge theory with the canonical product bi-invariant metric. The results are exact finite-volume spectral/curvature/optimization obstructions and a sharpened exact bracket for the canonical-metric Bakry-Emery threshold; they are not a thermodynamic-limit, continuum-limit, OS-reconstruction, or mass-gap proof, and the Clay statement remains `OPEN`. The exact value of `beta_CD` inside `[1/12,1/8]`, quotient Ricci curvature beyond the horizontal Hessian, and non-curvature stochastic-localization schemes remain `OPEN`. A planned dimension-4 Z_2 enumeration is infeasible at the minimal `2^4` torus (`V=16`, `E=64`, `P=96`, gauge-fixed dimension `n=E-V+1=49`, i.e. `2^49` orbits) and is recorded only as an obstruction note; no 4D finite-group enumeration is claimed.
- **Constants:** exact local floor `4`; global Hessian floor `24 beta`; sufficient CD threshold `1/12`; `rho(1/13)=2/13`, `rho(1/12)=0`, `rho(1/11)=-2/11`; fully frustrated torus action `2 beta P = 12 beta V`; maximum Fourier eigenvalue `16`; bottom Hessian eigenvalue `-16 beta` with multiplicity `9`; failure threshold `1/8`; values `2 - 16 beta` at `beta = 0, 1/12, 1/8, 1/7, 1, 2` equal `2, 2/3, 0, -2/7, -14, -30`; `L=2` counts `V=16, E=64, P=96`, total tangent dimension `192`, gauge orbit dimension `45`, horizontal dimension `147`, Morse index `135`, horizontal nullity `12`, total nullity `57`; general horizontal formulas `9(V-1)` index, `12` nullity, `9V+3` dimension; prior-to-new bracket shifts lower `+1/60` and upper `-5/24`.
- **Artifacts:** `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=70 FAIL=0`, exit 0, pure Python 3 standard library, exact `Fraction` arithmetic, deterministic, no file reads or network).
- **One-line public summary:** Sharpens the finite-volume 4D SU(2) Wilson curvature bracket to `1/12 <= beta_CD <= 1/8` via an exact per-plaquette Hessian floor of `4`, a global floor of `-24 beta`, and an explicit fully frustrated critical point whose exact Fourier Hessian spectrum has bottom eigenvalue `-16 beta` and Morse index `9(V-1)`.
- **Opening exploited:** the prior Bakry-Emery curvature-ceiling analysis computed only linkwise single-link curvature (`2 - 6 beta`, threshold `1/3`) and a crude global envelope `-30 beta` (`CD` below `1/15`), explicitly leaving the global multi-link Hessian modes, the exact full-CD threshold, the gauge-quotient/optimization landscape, and the sharpness of its per-plaquette constant open.
- **Ledger item moved:** alternate mathematical formulation (stochastic/optimization/random geometry) item moves from a loose finite-volume curvature bracket `[1/15,1/3]` to the exact per-plaquette Hessian constant `4`, global floor `-24 beta`, sharpened bracket `[1/12,1/8]`, and a fully frustrated critical point with exact Fourier Hessian spectrum, bottom eigenvalue `-16 beta`, Morse index `9(V-1)`, and 12 horizontal harmonic null modes; the exact `beta_CD` value, thermodynamic/continuum limit, and Clay statement remain `OPEN`.

---

## 1. Conventions and local geometry

Let `G = SU(2)` with fundamental trace `tr_f(U) = tr(U)` and normalized Haar measure. On a finite 4D hypercubic lattice with link set `E` and plaquette set `P`, the Wilson action is

```
V_beta(U) = beta * sum_{p in P} (1 - (1/2) tr_f U_p),
```

where `U_p` is the oriented product of the four link variables around `p`. Each link belongs to at most `2(d-1) = 6` plaquettes in 4D, with equality on every periodic torus `L >= 2`. The character-coupling convention `exp(x tr_f U_p)` has `x = beta/2`.

Equip each link copy of `SU(2)` with the bi-invariant metric induced by `<X,Y> = -(1/2) tr(XY)` on `su(2)`, and link space `SU(2)^E` with the product metric. In unit quaternion coordinates `U = a + b i + c j + d k`, `SU(2)` is the unit round `S^3`; its sectional curvature is `1`, so

```
Ric = 2 g
```

on each link factor (`2g` on the product).

Write a holonomy as `P = p_0 + p` with `p_0 in R`, `p in R^3`, `p_0^2 + |p|^2 = 1`, and write a local tangent variation as four vectors `B_i in su(2) ~= R^3`. For a plaquette term `V_p = beta (1 - (1/2) tr_f U_p)`, the exact second variation (confirmed by dual-number differentiation in `checks.py`) is

```
Hess V_p(B) = beta * ( p_0 |S|^2 - 2 p . K ),
S = B_1 + B_2 + B_3 + B_4,
K = sum_{1 <= i < j <= 4} B_i x B_j.
```

For a global tangent field `X = (X_e)`, each plaquette rewrites the four link variations in right-trivialized parallel-transported coordinates `B_i`; the maps are orthogonal (`Ad`-conjugations), so `|B_i| = |X_e|`, and the local formula sums over plaquettes.

## 2. Sharp single-plaquette Hessian floor

### Lemma 1 (quartic inequality, `PROVED`)

For all `B_1,...,B_4 in R^3`, with `S = sum_i B_i`, `K = sum_{i<j} B_i x B_j`, `r^2 = sum_i |B_i|^2`,

```
|S|^4 + 4 |K|^2 <= 16 r^4.
```

**Proof.** Rotate coordinates in `R^3` so that the vector `K` points along the third axis (the case `K = 0` is immediate). Write `B_i = (x_i, y_i, z_i)` and let `s = (1,1,1,1)`, `e = s/2`, `A` the `4 x 4` skew matrix with `A_ij = 1` for `i < j`, `-1` for `i > j`, and `0` on the diagonal. Then `K_z = sum_{i<j}(x_i y_j - y_i x_j) = x^T A y`, and `|S|^2 = (s.x)^2 + (s.y)^2 + (s.z)^2`.

Normalize `r^2 = |x|^2 + |y|^2 + |z|^2 = 1`. Decompose `x = alpha e + x_perp`, `y = beta e + y_perp`, `z = gamma e + z_perp` with `x_perp, y_perp, z_perp` orthogonal to `e`. Put `t = alpha^2 + beta^2 + gamma^2 in [0,1]`. Then `|S|^2 = 4t`. Direct arithmetic gives

```
A e = (3/2, 1/2, -1/2, -3/2),       |A e|^2 = 5.
```

Let `P_e = I - e e^T` and `M = P_e A P_e`. On `e^perp`, `M` is represented by a real skew-symmetric `3 x 3` matrix with `||M||_F^2 = tr(P_e A^T P_e A) = tr(A^T A) - 2|Ae|^2 = 12 - 10 = 2`. A direct exact check gives `M e = 0` and `M^3 + M = 0`; hence on the 3D space `e^perp`, `M` has eigenvalues `0, +i, -i`, i.e. operator norm `1`.

Since `A` is skew, `A^T e = -A e`. Therefore

```
x^T A y = beta (x_perp . A e) - alpha (A e . y_perp) + x_perp^T M y_perp,
```

and by Cauchy-Schwarz plus `||M|| = 1`,

```
|x^T A y| <= sqrt(5) ( |beta| |x_perp| + |alpha| |y_perp| ) + |x_perp| |y_perp|
          <= sqrt(5) sqrt( (alpha^2 + beta^2)(|x_perp|^2 + |y_perp|^2) )
             + (1/2)(|x_perp|^2 + |y_perp|^2)
          <= sqrt(5) sqrt(t(1-t)) + (1/2)(1-t).
```

Write the last bound as `(1-t)^{1/2} [ sqrt(5) sqrt(t) + (1/2) sqrt(1-t) ]`. Squaring the bracket,

```
[ sqrt(5) sqrt(t) + (1/2) sqrt(1-t) ]^2
  = 5t + (1/4)(1-t) + sqrt(5) sqrt(t(1-t))
  = 1/4 + (19/4) t + sqrt(5) sqrt(t(1-t)).
```

Using `sqrt(5) < 9/4` and `t <= 1`, `sqrt(t(1-t)) <= 1/2`, this is at most

```
4(1+t) - [ 15/4 - (3/4) t - sqrt(5) sqrt(t(1-t)) ] <= 4(1+t),
```

because `(3/4)t + sqrt(5) sqrt(t(1-t)) <= 3/4 + 9/8 = 15/8 < 15/4`. Multiplying by `4(1-t)` yields

```
4 |K_z|^2 = 4 |x^T A y|^2 <= 16 (1-t^2).
```

Finally `|S|^4 + 4|K|^2 = (4t)^2 + 4|K_z|^2 <= 16 t^2 + 16(1-t^2) = 16`, which is the normalized inequality. QED.

### Theorem 1 (sharp local floor, `PROVED`)

For every `P = p_0 + p in SU(2)` and every `B_1,...,B_4 in su(2)`,

```
p_0 |S|^2 - 2 p . K >= -4 sum_i |B_i|^2.
```

**Proof.** Since `(p_0)^2 + |p|^2 = 1`, Cauchy-Schwarz in `R^2` and Lemma 1 give

```
p_0 |S|^2 - 2 p . K
  >= -|p_0| |S|^2 - 2 |p| |K|
  >= - sqrt( |p_0|^2 + |p|^2 ) sqrt( |S|^4 + 4 |K|^2 )
  >= -4 r^2.
```

Equality is attained at `P = -I` (`p_0 = -1`, `p = 0`) and `B_1 = B_2 = B_3 = B_4`, where `K = 0` and `|S|^2 = 16 |B_1|^2 = 4 r^2`, giving `-|S|^2 = -4 r^2`. QED.

**Sharpness audit of the inherited constant.** The earlier envelope proved `|S|^2 <= 4 r^2`, `|K| <= (3/2) r^2`, and combined them into `sqrt(16+9)=5`. That bound is valid, but equality in `|S|^2 <= 4 r^2` requires `B_1 = B_2 = B_3 = B_4` (since `4r^2 - |S|^2 = sum_{i<j}|B_i-B_j|^2`), which forces `K = 0`; the two extrema cannot occur simultaneously. The exact constant is `4`, certified by Theorem 1 and the equality example. In particular the earlier sentence calling `5` "exact at the abstract extremal corner" is corrected.

## 3. Global Hessian floor and improved CD lower threshold

### Theorem 2 (global floor `-24 beta` and `CD` below `1/12`, `PROVED`)

Let `V_beta` be the actual finite-volume SU(2) Wilson action on a finite 4D hypercubic box with at most six plaquettes per link. For every tangent field `X`,

```
Hess V_beta(X,X) >= -24 beta g(X,X).
```

Consequently, for `0 <= beta < 1/12`, the Gibbs measure satisfies `CD(rho_beta, infinity)` with

```
rho_beta = 2 - 24 beta > 0.
```

In particular the Langevin generator `L = Delta - grad V_beta . grad` has spectral gap at least `rho_beta` on mean-zero functions and log-Sobolev constant at most `2/rho_beta`.

**Proof.** For each plaquette `p`, Theorem 1 gives `Hess V_p(X) >= -4 beta sum_{e in p} |X_e|^2`. Summing over plaquettes and using that every link is in at most six plaquettes,

```
Hess V_beta(X,X) >= -4 beta * sum_p sum_{e in p} |X_e|^2
                 >= -4 beta * 6 * sum_e |X_e|^2
                 = -24 beta g(X,X).
```

Since `Ric = 2g`, `Ric + Hess V_beta >= (2 - 24 beta)g`; the Bakry-Emery criterion gives the stated `CD`, Poincare, and log-Sobolev bounds. At `beta = 1/13`, `rho = 2/13`; at `beta = 1/12`, `rho = 0`; at `beta = 1/11`, `rho = -2/11`. QED.

This replaces the earlier global floor `-30 beta` and sufficient threshold `1/15` by `-24 beta` and `1/12`.

## 4. Fully frustrated critical point and exact multi-link Hessian spectrum

### 4.1 Existence and criticality (`PROVED`)

Let `L >= 2` be even and identify coordinates `x = (x_1, x_2, x_3, x_4)` with `x_i in Z_L`. Define a central link configuration `U*` by `U_{x,mu} = (-1)^{s_mu(x)} I` with exponents modulo 2:

```
s_1(x) = x_2 + x_3 + x_4,
s_2(x) = x_3 + x_4,
s_3(x) = x_4,
s_4(x) = 0.
```

These parities are well defined on `Z_L` for even `L`. For each ordered pair `mu < nu`, the sum of the four boundary exponents around an elementary plaquette equals `1 mod 2` (each derivative in the transverse direction contributes one; direct check for all six planes). Therefore every plaquette holonomy is `U_p = -I`.

Because every holonomy is central (`+/- I`), every first derivative of `V_beta` vanishes at `U*`: for any tangent `B`, `d/dt tr_f(-I exp(tB))|_0 = d/dt (-2 cos(t|B|))|_0 = 0`. Thus `U*` is a critical point. Since each Wilson term is at most `2`, with equality exactly at holonomy `-I`, `U*` is a global maximum:

```
V_beta(U*) = 2 beta P = 12 beta V
```

on the 4D torus (`P = 6V`, `V = L^4`). At `beta = 7/5` on `L = 2` (`V=16`, `P=96`), `V_beta(U*) = 1344/5`.

### 4.2 Exact Fourier spectrum (`PROVED`)

At `U*`, every local parallel-transport map is central, so the second variation is particularly simple. Writing `X_e in su(2)` and `D_p X = sum_{e in boundary p} sign(e) X_e` for the oriented plaquette curl, the local formula reduces to

```
Hess V_beta(X,X) = - beta sum_{p in P} |D_p X|^2 = - beta Q(X),
```

where `Q = d^* d` is the lattice curl Laplacian on 1-cochains. `Q` has a three-color factor (`su(2) ~= R^3`); we diagonalize one color component.

For a momentum `k in (2 pi / L) Z_L^4`, put `z_mu = e^{i k_mu}` and `w_mu = z_mu - 1 in C`. On a Fourier mode `X_mu(x) = e^{i k.x} \hat X_mu`, the curl is

```
\widehat{D_{mu nu}} = w_mu \hat X_nu - w_nu \hat X_mu.
```

Hence the quadratic form at momentum `k` is

```
Q(k)(X) = sum_{mu<nu} | w_mu X_nu - w_nu X_mu |^2.
```

The algebraic identity (checked exactly for all `2^4` momenta on `L=2` in `checks.py`) is

```
Q(k)(X) = lambda(k) sum_mu |X_mu|^2 - | sum_mu \bar w_mu X_mu |^2,
lambda(k) = sum_mu |w_mu|^2 = sum_mu 4 sin^2(k_mu/2).
```

Therefore, for each color component:

- if `k = 0`, then `w = 0` and `Q(0) = 0` on all four directions;
- if `k != 0`, `Q(k)` has the one-dimensional kernel spanned by `X_mu = w_mu` (the gradient direction) and eigenvalue `lambda(k)` with multiplicity `3` on its orthogonal complement.

Since every `|w_mu|^2 = 4 sin^2(k_mu/2) <= 4`, we have `0 <= lambda(k) <= 16`, with equality `lambda(k) = 16` if and only if every `z_mu = -1`, i.e. `k = (pi,...,pi)` (available because `L` is even). Counting colors and multiplicity `3` per color at that unique momentum gives bottom Hessian eigenvalue

```
-16 beta,     multiplicity 3 x 3 = 9.
```

At `L=2` the momentum histogram is `{0: 1, 4: 4, 8: 6, 12: 4, 16: 1}`; per color the positive rank is `sum_{k != 0} 3 = 45`, hence the full positive rank (Morse index of `Hess V_beta` at `U*`) is `3 x 45 = 135 = 9(V-1)`. The total link tangent dimension is `3E = 12V = 192`; the gauge orbit dimension at the central point is `3(V-1) = 45`; the horizontal dimension is `9V+3 = 147`; the horizontal nullity is `12` (the four constant harmonic 1-forms per color, corresponding to harmonic `H^1(T^4; R) tensor su(2)`); the total nullity is `3(V-1) + 12 = 3V+9 = 57`; and `135 + 57 = 192`. For general even `L`, the same formulas give index `9(V-1)`, horizontal nullity `12`, and horizontal dimension `9V+3`. Exact `L=2` checks in `checks.py` also verify `Hess V_beta(X,X) = -sum_p |D_p X|^2` on rational test fields.

### 4.3 Curvature ceiling and exact bracket (`PROVED`)

At `U*`, take any horizontal eigenvector `X` with `Q(X) = 16 |X|^2` (e.g. the `k = (pi,...,pi)` transverse mode, which is orthogonal to gradients and to the kernel). Since `Ric = 2g` on the product link space,

```
(Ric + Hess V_beta)(X,X) = (2 - 16 beta) |X|^2.
```

Thus for every `beta > 1/8` the tensor `Ric + Hess V_beta` has a negative horizontal multi-link eigenvalue `2 - 16 beta < 0` at the global-maximum critical point `U*`. Choosing a local smooth test function `f` with `grad f(U*) = X` and `Hess f(U*) = 0` gives `Gamma_2(f)(U*) < 0`, so `CD(rho, infinity)` fails for every `rho > 0` (indeed `CD(0, infinity)` fails). Since `U*` exists on every even torus, this failure is volume-independent.

The values of `2 - 16 beta` at `beta = 0, 1/12, 1/8, 1/7, 1, 2` are `2, 2/3, 0, -2/7, -14, -30`. Combining Theorem 2 (CD for `beta < 1/12`) with this failure (for `beta > 1/8`) gives

```
1/12 <= beta_CD <= 1/8.
```

This strictly improves the previous bracket `1/15 <= beta_CD <= 1/3`: the lower bound rises by `1/12 - 1/15 = 1/60`, and the upper bound drops by `1/3 - 1/8 = 5/24`. The exact value of `beta_CD` inside `[1/12,1/8]` remains `OPEN`; this report does not claim `beta_CD = 1/8` because the global sharp Hessian floor could in principle lie between `-24 beta` and `-16 beta` (random and structured perturbations of `U*` did not go below `-16 beta`, but that is not a proof of a global `-16 beta` floor).

### 4.4 Optimization and quotient-geometry reading

- **Extensive Morse index at an explicit critical point.** At `U*` the Hessian is negative semidefinite with `9(V-1)` negative modes and bottom eigenvalue `-16 beta`; on the gauge quotient the index is `9(V-1)` with `12` harmonic flat directions. Thus the actual 4D SU(2) Wilson action is not merely non-convex at an isolated point: it has an explicit volume-growing negative subspace at a global-maximum critical point for every `beta > 0`.
- **Gauge-horizontal failure.** The `k = (pi,...,pi)` transverse modes lie in the orthogonal complement of the gauge-orbit exact 1-forms, so the negative Hessian eigenvalue `-16 beta` is not a gauge artifact. Any optimization or curvature-based stochastic-localization argument that assumes a positive-semidefinite or uniformly bounded-below positive horizontal Hessian on the quotient is obstructed at every `beta > 1/8`.
- **What remains open.** Full quotient Ricci curvature (O'Neill terms), non-canonical or gauge-fixed metrics, non-curvature stochastic localization, and the exact thermodynamic/continuum limit are outside this finite-volume spectral ceiling and remain `OPEN`.

## 5. Finite-group dimension-4 obstruction note

The earlier finite-group plan proposed extending exact Z_2 landscape enumeration from the reported 2D/3D boxes to the 4D `2^4` torus. This is infeasible: on `d=4, L=2`, `V=16`, `E=64`, `P=96`, and the gauge-fixed dimension is `n = E - V + 1 = 49`, so exhaustive gauge-orbit enumeration would require `2^49` states, versus `2^17` in the 3D `L=2` case. No 4D Z_2 landscape table is claimed. The exact `L=2` Fourier mode enumeration of the actual SU(2) curl operator (`2^4 = 16` momenta) replaces it and is fully certified in `checks.py`.

## 6. Reproducible exact checks

`checks.py` is deterministic pure Python 3 standard library using `fractions.Fraction`; it reads no files and performs no network access. The companion log `checks.log` reports **70 PASS / 0 FAIL** (exit code 0). Groups:

| Group | Content |
|---|---|
| A | 4 checks: trace-form metric, basis squares `-I`, commutator norms `4`, round `S^3` sectional curvature `1`, Ricci coefficient `2`. |
| B | 5 checks: dual-number second derivative of `-1/2 tr(P(t))` equals `p_0|S|^2 - 2p.K` on identity, `-I`, quarter-turn, generic SU(2), and pure-imaginary holonomies. |
| C | 32 checks: `Ae` norm squared `5`; `PAP` annihilates `e`, skew, Frobenius squared `2`, cubic identity `M^3+M=0`; rational bound `sqrt(5)<9/4`; quartic inequality on 4 deterministic rational quadruples; local floor `q >= -4r^2` on 5 unit holonomies x 4 quadruples = 20 inequalities; sharp equality `-224/25`; inherited constant-5 looseness. |
| D | 27 checks: `L=2` torus counts `V=16,E=64,P=96`; incidence 6; all 96 plaquette holonomies `-I`; global-maximum action `1344/5` at `beta=7/5`; critical first derivatives zero; exact Fourier identity and histogram `{0:1,4:4,8:6,12:4,16:1}`; rank per color `45`; max `lambda=16` unique; Morse index `135`, gauge `45`, horizontal `147`, nullity `12`; min eigenvalue `-16 beta` multiplicity `9`; curvature values; failure for `beta>1/8`; `Hess = -curl^2` rational field checks; global floor `24 beta`; `rho` values; sharpened bracket and old-bracket shifts. |
| E | 2 checks: generic rational links unit; dual full-plaquette second derivative equals the transported local formula with Ad-conjugated inverse-link tangents. |

No inherited constant is used without re-derivation. The new exact per-plaquette constant `4` and `L=2` spectrum are independent of the prior `5`/`30` envelope; the comparison is explicit.

## 7. Ledger status change and files

- **Opening exploited -> result -> ledger change:** the prior linkwise curvature ceiling left global multi-link modes, the exact per-plaquette constant, the full-CD threshold, and the quotient optimization landscape open. Result: exact per-plaquette floor `4` (Theorem 1), global floor `-24 beta` and `CD` for `beta < 1/12` (Theorem 2), explicit fully frustrated global-maximum critical point `U*` with exact Fourier Hessian spectrum, bottom eigenvalue `-16 beta` (multiplicity 9), Morse index `9(V-1)`, 12 horizontal null modes, and failure for `beta > 1/8` (Theorems/claims 3-4). Ledger item moves from bracket `[1/15,1/3]` to `[1/12,1/8]` with sharp constants; exact `beta_CD` and all continuum/Clay targets remain `OPEN`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
