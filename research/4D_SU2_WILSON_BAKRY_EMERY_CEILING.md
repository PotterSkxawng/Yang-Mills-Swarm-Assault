# Bakry-Emery Curvature Ceiling for Actual Finite-Volume 4D SU(2) Wilson Theory

**Integrator card**

- **Claims and labels:**
  1. `PROVED`: For the actual SU(2) Wilson action `V_beta = beta * sum_p (1 - (1/2) tr_f U_p)` on any finite 4D hypercubic box (at most six plaquettes per link; exactly six on a periodic torus `L >= 2`) with its canonical product bi-invariant metric, the linkwise Bakry-Emery curvature lower bound is exactly `2 - 6 beta`: for every link and every tangent variation `X`, `(Ric + Hess V_beta)(X,X) >= (2 - 6 beta)|X|^2`, and the bound is attained at an explicit configuration. Hence the exact linkwise curvature threshold is `beta = 1/3`.
  2. `PROVED`: For every `beta > 1/3`, including `beta = 1` and the entire weak-coupling region, the Bakry-Emery condition `CD(rho, infinity)` fails for every `rho > 0` on the actual 4D SU(2) Wilson Gibbs measure. An explicit one-link witness has `(Ric + Hess V_beta)(X,X) = (2 - 6 beta)|X|^2 < 0`.
  3. `PROVED`: A rigorous global Hessian bound on correlated four-link variations gives `Hess V_beta >= -30 beta * g` on link space. Therefore `CD(2 - 30 beta, infinity)` holds for `0 <= beta < 1/15`, with explicit Poincare lower bound `2 - 30 beta` and log-Sobolev upper bound `2/(2 - 30 beta)`. Together with claim 2 this bounds the exact full-CD critical coupling by `1/15 <= beta_CD <= 1/3`.
  4. `PROVED` corollary: the Wilson action has negative Hessian directions at an explicit critical configuration for every `beta > 0`; in particular it is not geodesically convex for any positive coupling and convex-optimization / strong-log-concavity assumptions fail at every `beta > 0`.
- **Scope:** finite-volume actual 4D SU(2) Wilson lattice gauge theory and a method-class curvature obstruction for stochastic-localization / Langevin-hypercontractivity routes. This is not a proof of the existence of a continuum limit, a continuum mass gap, or the Clay problem; those remain `OPEN`. No claim is made against stochastic or optimization methods that avoid the canonical-metric Bakry-Emery curvature criterion, nor about a quotient metric or gauge-fixed metric. The single-plaquette heat-bath Markov chain is a different semigroup and is not used here.
- **Constants:** linkwise curvature scalar `2 - 6 beta`; linkwise threshold `beta = 1/3` (equivalently `x = 1/6` in the character-coupling convention `exp(x tr_f U_p)` with `beta = 2x`); explicit witness Hessian eigenvalue `-6 beta`; per-plaquette envelope constant `5`; 4D plaquette-link incidence `6`; global Hessian bound `-30 beta`; Ricci coefficient `2`; sufficient CD threshold `beta < 1/15`; certified values `2 - 6 beta` at `beta = 0, 1/6, 1/3, 1/2, 1, 2` are `2, 1, 0, -1, -4, -10`; `rho(1/16) = 1/8`, `rho(1/15) = 0`, `rho(1/14) = -1/7`.
- **Artifacts:** `REPORT.md`, `checks.py`, `checks_output.txt` (`SUMMARY PASS=51 FAIL=0`, exit 0, pure Python 3 standard library, exact `Fraction` arithmetic, deterministic, no file reads or network).
- **One-line public summary:** Proves an explicit volume-independent Bakry-Emery curvature ceiling for actual finite-volume 4D SU(2) Wilson theory: linkwise curvature fails above `beta = 1/3`, global CD holds below `beta = 1/15`, obstructing curvature-based stochastic-localization routes at `beta ~ 1` and at weak coupling.
- **Opening exploited:** prior alternate-framework work supplied a single-plaquette stochastic-dynamics benchmark and a data-underdetermination barrier; this report opens the curvature/stochastic-localization route on the actual Wilson Gibbs measure and computes its exact Hessian and Ricci geometry.
- **Ledger item moved:** alternate mathematical formulation (stochastic/optimization/random geometry) full Clay-attack target moves from an undifferentiated `OPEN` row to a proved method-class curvature obstruction with exact constants on actual finite-volume 4D SU(2) Wilson; the continuum/Clay leaf remains `OPEN`.

---

## 1. Setup and conventions

Let `G = SU(2)` with fundamental character `tr_f(U) = tr(U) = 2 cos(theta)` and normalized Haar measure. For a finite hypercubic 4D lattice with link set `E` and plaquette set `P`, define the Wilson action

```
V_beta(U) = beta * sum_{p in P} (1 - (1/2) tr_f U_p),   U_p = product of links around p.
```

The Gibbs weight is `exp(-V_beta)`. This is the standard Wilson convention; if the weight is written `exp(x tr_f U_p)` per plaquette (the character-coupling convention of prior single-plaquette work), then `beta = 2x`. Every link belongs to at most `2(d-1) = 6` plaquettes in 4D, with equality on a periodic torus `L^4` for `L >= 2`.

Equip each link copy of `SU(2)` with the bi-invariant metric induced by `g(X,Y) = -(1/2) tr(XY)` on `su(2)`, and equip link space `SU(2)^E` with the product metric. Under this metric `SU(2)` is the unit round 3-sphere `S^3`: writing `U = a I + b T_1 + c T_2 + d T_3` with `T_a^2 = -I`, `a^2+b^2+c^2+d^2 = 1`, the metric is the Euclidean metric restricted to the unit sphere in `(a,b,c,d)`. Constant scaling of this metric changes no sign threshold below, because Ricci and Hessian are (0,2) tensors.

## 2. Geometry of SU(2) and the single-plaquette Hessian

### 2.1 Ricci curvature

In the orthonormal basis `T_a = i sigma_a`, direct quaternion multiplication gives `[T_1,T_2] = -2 T_3` and cyclic permutations (the sign convention is immaterial). For a left-invariant metric on a compact group, sectional curvature in an orthonormal pair is `K(X,Y) = (1/4) ||[X,Y]||^2`. Hence `K(T_a,T_b) = 1` for all pairs, and for `S^3` of dimension 3,

```
Ric(X,Y) = 2 g(X,Y).
```

### 2.2 Hessian of one plaquette term

Fix a plaquette term `V_p = beta (1 - (1/2) tr_f U_p)`. Let `P in SU(2)` be the holonomy of the four links at a fixed configuration. A tangent vector on the four links, after parallel transport to the holonomy, is represented by `A_1, A_2, A_3, A_4 in su(2)`. Along the geodesic `U_i(t) = U_i exp(t A_i)` in right-trivialized coordinates, the holonomy is `P(t) = P exp(t A_1) exp(t A_2) exp(t A_3) exp(t A_4)`. Expanding to second order in `t` gives

```
d^2/dt^2 tr_f P(t)|_{t=0} = tr(P S^2) + sum_{i<j} tr(P [A_i,A_j]),
```

where `S = A_1 + A_2 + A_3 + A_4`. Writing `P = p_0 I + p` with `p_0^2 + |p|^2 = 1`, and `K = sum_{i<j} A_i x A_j` (standard cross product in `R^3`), the quaternion trace identities `tr(P S^2) = -2 p_0 |S|^2` and `tr(P [A_i,A_j]) = 4 p . (A_i x A_j)` yield the exact formula

```
Hess V_p(A) = beta * ( p_0 |S|^2 - 2 p . K ).
```

This formula is verified exactly in `checks.py` against a dual/quaternion second derivative on five deterministic rational configurations.

### 2.3 Exact envelope bound

Let `r^2 = sum_i |A_i|^2`. Two elementary inequalities hold for all `A_i in su(2)`:

1. `|S|^2 <= 4 r^2`, with exact identity `4 r^2 - |S|^2 = sum_{i<j} |A_i - A_j|^2 >= 0`. Equality holds when `A_1 = A_2 = A_3 = A_4`.
2. `|K| <= sum_{i<j} |A_i| |A_j| <= ((sum_i |A_i|)^2 - r^2)/2 <= (3/2) r^2`, using Cauchy-Schwarz `(sum_i |A_i|)^2 <= 4 r^2`.

For unit `(p_0,p)` in `R^4`, the Cauchy-Schwarz inequality in `R^4` gives

```
p_0 |S|^2 - 2 p . K >= - sqrt(|S|^4 + 4 |K|^2)
                       >= - sqrt((4 r^2)^2 + 4 (3/2 r^2)^2) = -5 r^2.
```

Therefore each plaquette term satisfies the rigorous global lower bound

```
Hess V_p(A) >= -5 beta * sum_{e in p} |X_e|^2,
```

and the envelope constant `5 = sqrt(4^2 + 3^2)` is exact at the abstract extremal corner.

### 2.4 Summing over plaquettes

Summing over all plaquettes and using that each link lies in at most six plaquettes gives, for every tangent field `X = (X_e)_{e in E}`,

```
Hess V_beta(X,X) >= -5 beta * 6 * sum_e |X_e|^2 = -30 beta * |X|^2 = -30 beta * g(X,X).
```

On a periodic `L^4` torus with `L >= 2` the incidence count is exactly 6 for every link, verified combinatorially for `L = 2, 3` and for dimensions `d = 2, 3, 4`.

## 3. Main theorems

### Theorem 1 (linkwise curvature ceiling, `PROVED`)

Let `G_beta` be the finite-volume SU(2) Wilson Gibbs measure on any finite 4D hypercubic box with at most six plaquettes per link. For every link `e`, every configuration, and every tangent vector `X` supported on that link,

```
(Ric + Hess V_beta)(X,X) = [ 2 + beta * sum_{p containing e} (1/2) tr_f U_p ] |X|^2.
```

Since `|tr_f U_p| <= 2`, the bracket lies in `[2 - 6 beta, 2 + 6 beta]`. Its exact minimum `2 - 6 beta` is attained:
- minimum `2 - 6 beta` at the configuration with one chosen link `L = -I` and all other links `I` (all six incident holonomies equal `-I`), where the Hessian block on that link is `-6 beta * g`;
- maximum `2 + 6 beta` at the all-identity configuration.

Consequently the linkwise Bakry-Emery condition holds exactly for `0 <= beta <= 1/3` and its curvature scalar is strictly negative for every `beta > 1/3`.

### Theorem 2 (failure of CD above `beta = 1/3`, `PROVED`)

For every finite 4D SU(2) Wilson torus `L >= 2` and every `beta > 1/3`, the Gibbs measure does not satisfy `CD(rho, infinity)` for any `rho > 0` with respect to the canonical product metric. At the explicit critical configuration of Theorem 1 (all links `I` except one link `L = -I`), the Hessian eigenvalue on the three-dimensional tangent space of that link is `-6 beta`, so for any nonzero tangent vector `X` there,

```
Gamma_2(f)(U) = (Ric + Hess V_beta)(X,X) = (2 - 6 beta)|X|^2 < 0
```

for a local smooth test function `f` with `grad f(U) = X`. This is volume-independent: it holds on every finite torus at every `beta > 1/3`, including `beta = 1` (`2 - 6 beta = -4`) and `beta = 2` (`-10`).

### Theorem 3 (global CD below `beta = 1/15`, `PROVED`)

For `0 <= beta < 1/15`, the finite-volume Gibbs measure satisfies

```
Ric + Hess V_beta >= (2 - 30 beta) g,   rho_beta := 2 - 30 beta > 0.
```

Hence `CD(rho_beta, infinity)` holds; the Langevin generator `L = Delta - grad V_beta . grad` has spectral gap at least `rho_beta` on mean-zero functions and log-Sobolev constant at most `2/rho_beta`. At `beta = 1/16`, `rho_beta = 1/8`; at `beta = 1/15`, `rho_beta = 0`. Together with Theorem 2, the exact full-CD critical coupling satisfies `1/15 <= beta_CD <= 1/3`; the exact value of `beta_CD` is not claimed.

### Corollary 4 (optimization landscape, `PROVED`)

At the explicit configuration with one link `L = -I` and all other links `I`, the Wilson action restricted to that link is `V(t) = 6 beta (1 - cos t)` in geodesic angle `t` from `-I`; it has a critical point with second derivative `-6 beta` for every `beta > 0`. Thus the Wilson action is not geodesically convex at any positive coupling, and its Hessian has negative directions of magnitude `6 beta` even for arbitrarily small `beta`. Any optimization or stochastic-sampling argument that assumes positive semidefinite action Hessian or strong convexity is invalid on actual Wilson at every `beta > 0`.

## 4. Interpretation for alternate formulations

- **Stochastic localization / Langevin hypercontractivity:** the standard Bakry-Emery curvature certificate `CD(rho, infinity)` cannot be established at any coupling `beta > 1/3` on actual finite-volume 4D SU(2) Wilson theory with the canonical metric. Since lattice studies and the campaign focus include `beta ~ 1` and weak coupling `beta > 1/3`, this closes the curvature-based stochastic-localization route in that entire regime, independently of volume. The obstruction is not a finite-size artifact: it is produced by a single critical link configuration on any torus.
- **Optimization / landscape:** Corollary 4 gives the exact non-convexity witness at every `beta > 0`, with negative curvature magnitude `6 beta`. The same witness is a critical point, so local quadratic or convex-optimization reductions cannot be globally valid.
- **Random geometry:** the calculation uses the canonical round `S^3` geometry of `SU(2)`; the linkwise threshold `beta = 1/3` is a tensor inequality and is independent of constant metric rescalings. The global sufficient bound `1/15` uses a conservative per-plaquette envelope constant `5`; no claim is made that `1/15` is optimal.
- **What survives:** for `0 <= beta < 1/15`, the curvature criterion does give a positive full-configuration Poincare bound `2 - 30 beta` uniform in volume and a log-Sobolev bound. This is a finite-volume Euclidean link-space inequality, not a transfer-matrix mass gap, not a continuum limit, and not a proof of the Clay statement. Gauge-invariant functions are a subspace of mean-zero full functions, so the bound applies to them, but no continuum or thermodynamic-limit mass-gap conclusion is drawn. Methods that do not rely on a canonical-metric Bakry-Emery curvature estimate, and quotient/gauge-fixed metrics, are outside the scope of this ceiling and remain candidate routes.

## 5. Reproducible exact checks

`checks.py` is deterministic pure Python 3 standard library using `fractions.Fraction` only, reads no files, and performs no network access. Its companion output `checks_output.txt` (identical to the local run log) reports **51 PASS / 0 FAIL** (exit code 0). The checks cover:

| Group | Checks | Exact content |
|---|---:|---|
| A | 9 | Quaternion unit norm multiplicativity, conjugate inverse, trace-form metric `delta_ab`, basis squares `-I`, bracket structure constants, round `S^3` sectional curvature `1`, Ricci coefficient `2`, sphere linear-function Hessian `-f g` on rational orthonormal tangent data |
| B | 21 | Exact dual-number second derivative of the Wilson plaquette term equals `beta(p_0|S|^2 - 2p.K)` on 5 rational configurations; `P = +/-I` extremes give `Hess V_p = +/- beta |S|^2`; Cauchy identity `4r^2 - |S|^2 = sum_{i<j}|A_i-A_j|^2`; exact `|K|` bound and envelope `|S|^4 + 4|K|^2 <= 25 r^4` with corner constant `5` |
| C | 17 | Exact torus plaquette incidence `2(d-1)` for `(d,L) = (2,2),(3,2),(4,2),(4,3)` giving `6` in 4D; `L=2` torus witness has 96 plaquettes, 6 with trace `-2`, 90 with trace `+2`, incident Hessian scalar `-6`; identity incident scalar `+6`; exact threshold `1/3`; curvature values `2,1,0,-1,-4,-10`; full-CD threshold `1/15`; `rho(1/16)=1/8`, `rho(1/15)=0`, `rho(1/14)=-1/7`; character coupling map `x_c = 1/6` |
| D | 2 | Negative Hessian eigenvalue `-3/50` at `beta = 1/100`; exact witness geodesic second derivative `-6 beta` |

No inherited constant is used without re-derivation; the character-coupling conversion `x = beta/2` is checked exactly.

## 6. Ledger status and remaining open items

The alternate-formulation target previously read as an undifferentiated `OPEN` statement. This report moves it to a proved method-class curvature obstruction on actual finite-volume 4D SU(2) Wilson theory:

- exact linkwise threshold `beta = 1/3` and explicit volume-independent failure witness for every `beta > 1/3`;
- rigorous global `CD` lower-bound regime `0 <= beta < 1/15`;
- exact non-convexity witness for every `beta > 0`;
- a clear statement of what the obstruction does and does not cover.

Remaining open items: exact value of the full-CD threshold in `[1/15, 1/3]`; quotient/gauge-fixed metric curvature; non-curvature stochastic-localization schemes; actual finite-volume transfer-matrix mass gap; continuum limit, reflection positivity/OS reconstruction, existence, and mass gap for 4D SU(2) Wilson; all Clay-level claims remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
