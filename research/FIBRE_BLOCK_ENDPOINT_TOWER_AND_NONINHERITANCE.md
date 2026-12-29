# Fibre-block margin endpoints, tower invariance, and a non-inheritance obstruction

## Summary

For the block Dirichlet operator `T = n'^{-4} sum_x (I - P'_x)` and its fibre compression `D_block = P T P` on `H_v = ker E[·|c]`, the fibre margin is exactly uniform along an entire dyadic blocking tower at both endpoint couplings of the 4D SU(2) Wilson measure:

- At `beta_W = 0` (product Haar): every intermediate blocked law is product Haar, `lambda_min(D_block) = 1` on full space and `1 + 2/n' > 1` in the gauge-invariant fibre sector, uniformly across all rungs (`lambda_0 = 1`).
- At `beta_W = infinity` (the flat ordered endpoint): every intermediate blocked law is a flat measure with conditionally Haar vertex variables, `lambda_min(D_block) = (1 - 1/n')^3 >= 1/8` on full space, and the gauge-invariant fibre sector is trivial (`H_v^{gi} = 0`), uniformly across all rungs (`lambda_0 = 1/8`).

The finite positive-coupling tower remains open. A sharp 1D Z2 toy tower shows that a strictly positive rung-0 fibre margin (`1/2`) can coexist with a zero rung-1 margin of its coarse pushforward (`0`), so rung-0 positivity alone cannot yield rung-1 positivity by a generic pushforward argument.

## 1. Definitions

On `Lambda_M = (Z/M)^4`, `M = 2L`, let `c` be the straight-path block map to `Lambda_L`, `n' = 2n < M` the cube side, `Q = E[·|c]`, `P = I - Q`, `H_v = ker Q`, and `P'_x = E[· | links outside V_x]` for the cube `V_x = {links with base point in x + [0,n')^4}`. Set

```
T = n'^{-4} sum_x (I - P'_x),      D_block = P T P on H_v,
lambda_min(D_block) = inf_{0 != f in H_v} E_{n'}(f)/||f||^2,
E_{n'}(f) = n'^{-4} sum_x E[(f - P'_x f)^2].
```

Along a fixed-aspect dyadic tower at rung `j`, torus side `M_j = 2^j M_0` and cube side `n'_j = 2^j n'_0` (`n'_0 >= 2`), so `c_0 = (M_j/n'_j)^4` is constant and `n'_j >= 2`.

## 2. Constant audit and product-Haar count correction

For the top-rung strong-coupling bound at `beta_W = 1/100`, `n' = 8`, exact rational arithmetic gives:

- `xi = 9/200`, `q = xi/(1-xi) = 9/191`, `alpha_8 = 141/24448`;
- `R_8 = (19)^4 + 10*10^3 * xi(8 - 5xi + 4xi^2 - xi^3)/(1-xi)^5 = 34247687095156271/254194901951`;
- `eta_8^2 = q^2 R_8 / ((1-alpha_8) 8^4) = 2774062654707657951/37764309024290713184 < (272/1000)^2`;
- `(1 - 272/1000)(1 - 141/24448) = 2211937/3056000 = 0.723801374... > 100/139`.

The product-Haar unit-plaquette cube-hit count is `N_hit = n'^3(n'+2)` (three link-base sites, not four vertices), giving gauge-invariant eigenvalue `1 + 2/n'`; the often-quoted `(n'+1)^2 n'^2`, `(1+1/n')^2` overcounts by `n'^2`. This correction does not affect the top-rung split-inequality proof or its constants.

## 3. Theorem 1 - zero-coupling tower invariance (actual 4D SU(2) Wilson at `beta_W = 0`)

**Theorem 1.** If `mu^(0)` is the actual 4D SU(2) Wilson measure at `beta_W = 0` (product Haar) on any legal torus, then every intermediate blocked law `mu^(j)` along any dyadic tower is product Haar, and at every rung `j`:

```
lambda_min(D_block^(j)) = 1                  (full space),
lambda_min(D_block^{gi,(j)}) = 1 + 2/n'_j > 1 (gauge-invariant fibre sector).
```

Thus `lambda_0 = 1` (full space) and `alpha_D <= 1` uniformly along the tower.

**Proof.** In each direction, the straight path links are exactly those whose base point has all three transverse coordinates even; along the path direction, parity even/odd selects the first/second link of a unique pair. Hence block paths partition the path links and distinct coarse links use disjoint fine links. For independent Haar links on SU(2), the two links of a coarse link are independent Haar; their product is Haar, and distinct coarse links are independent. Thus `c_*`(product Haar) is product Haar, and induction proves the claim for all rungs.

At `beta_W = 0`, `P'_x` kills any character whose link support meets `V_x` and fixes it otherwise. A single fine link lies in `n'^4` cube anchors, so a single-link character is a `T`-eigenvector with eigenvalue `n'^4/n'^4 = 1`; every nonempty support meets at least `n'^4` anchors, so `lambda_min(D_block) = 1` exactly. The single-link character is in `H_v` because conditioned on the coarse block products a fine link remains Haar-uniform.

In the gauge-invariant sector the smallest closed-loop support is a unit plaquette, whose four links have three distinct base sites and meet `N_hit = 3n'^4 - 2(n'-1)n'^3 = n'^3(n'+2)` anchors; its eigenvalue is `N_hit/n'^4 = 1 + 2/n'`, the minimum. Hence `lambda_min^{gi} = 1 + 2/n'_j > 1`. ∎

## 4. Theorem 2 - ordered-endpoint tower invariance (actual 4D SU(2) Wilson at `beta_W = infinity`)

Let `C_flat` be the class of measures on flat SU(2) connections such that, conditioned on the commuting holonomy tuple `h`, the vertex gauge variables `g_v` are iid Haar modulo the diagonal redundancy (`U_e = g_x A_e(h) g_y^{-1}` for a flat reference cocycle `A(h)`). The `beta_W = infinity` limit of the actual Wilson measure lies in `C_flat`.

**Lemma.** For any legal torus, cube side `n' < M`, and `mu in C_flat`:

```
lambda_min(D_block(mu)) = (1 - 1/n')^3 > 0,      H_v^{gi} = {0}.
```

**Proof.** Two flat connections with the same coarse block field are gauge-equivalent and block coarsening preserves every generator holonomy, so every gauge-invariant flat function is coarse-field measurable: `H_v^{gi} = 0`.

For fixed `h`, Peter-Weyl decomposition in the vertex variables labels modes by a vertex support `S` carrying nontrivial representations, with charge neutrality under the diagonal redundancy forcing `|S| >= 2`. Conditioning on links outside the cube `V_x` fixes all vertex variables outside the interior box `I_x = x + {1,...,n'-1}^4` and fixes `h` (the exterior contains noncontractible loops since `n' < M`), while vertex variables in `I_x` remain iid Haar. Thus `P'_x` annihilates a mode iff `S` meets `I_x`, and `T` has eigenvalue

```
lambda(S) = | union_{v in S} A(v) | / n'^4,    A(v) = v - {1,...,n'-1}^4,  |A(v)| = (n'-1)^4.
```

For two distinct vertices the minimal union occurs for adjacent vertices and equals `2(n'-1)^4 - (n'-2)(n'-1)^3 = n'(n'-1)^3`. Hence `lambda(S) >= (1 - 1/n')^3` for all `|S| >= 2`. Modes with `S = empty` are holonomy class functions and lie in the coarse algebra, not in `H_v`. Mixtures over `h` preserve the fibre-wise bound.

The single-link matrix element `U_e` has support on the two adjacent endpoints of `e`, lies in `H_v` (`E[U_e|c] = 0` because the odd-vertex variable in the block pair remains Haar-uniform given `c`), and attains `(1 - 1/n')^3`. ∎

**Theorem 2.**
1. Block coarsening maps flat connections to flat connections and preserves holonomies: `c(U)_{y,mu} = g_{2y} A^c_{y,mu}(h) g_{2y+2e_mu}^{-1}` with `A^c_{y,mu}(h) = A_{2y,mu}(h) A_{2y+e_mu,mu}(h)`; even-site variables remain iid Haar. Hence `c_* mu in C_flat` on the coarser torus with the same holonomy law.
2. Induction from the ordered-endpoint Wilson law shows every intermediate blocked law `mu^(j)` lies in `C_flat`. Therefore at every rung
```
lambda_min(D_block^(j)) = (1 - 1/n'_j)^3 >= 1/8,      H_v^{gi,(j)} = {0},
```
uniformly in torus size, aspect ratio, and rung (`lambda_0 = 1/8`). ∎

**Exact finite check.** For the smallest legal 2D Z2 gauge torus `4x4 -> 2x2`, exhaustive enumeration of all `131072` flat configurations confirms that every coarse image is flat, holonomies are preserved, and the `32` coarse flat fields each occur exactly `4096` times (flat measure pushes forward to uniform flat measure there).

## 5. Theorem 3 - sharp blocking non-inheritance obstruction (1D Z2 toy tower)

On the ring `Z/8` with spins `s_i in {+1,-1}`, block pairs `(2y,2y+1)`, coarse spins `c_y = s_{2y}s_{2y+1}`, and cube side `n' = 2`, let `S_inf` be the 32 configurations with all four block products equal, and let `mu_inf` be uniform on `S_inf`. Parameterize `S_inf` by `sigma in {+1,-1}` and `r in {+1,-1}^4` via `s_{2y} = r_y`, `s_{2y+1} = sigma r_y`, so `c_y = sigma`.

At rung 0, the coarse field takes two values (`all +`, `all -`), and `H_v` has dimension 30 with basis `chi_{a,S} = sigma^a prod_{y in S} r_y` (`a in {0,1}`, nonempty `S`). Even anchors `x = 2y` average over `r_y`, killing `chi_{a,S}` iff `y in S`; odd anchors fix `(sigma,r)` from the exterior, so their `I - P'_x` vanishes on these functions. Hence `T^{(0)} chi_{a,S} = (|S|/2) chi_{a,S}` and `lambda_min(D_block^{(0)}(mu_inf)) = 1/2`, attained at `|S| = 1`.

At rung 1 the coarse pushforward `nu = Unif{all +, all -}` has the single coarse value `c' = (+1,+1)`, so `H_v = span{f}` with `f = 1_{all+} - 1_{all-}`. Every cube exterior of side 2 distinguishes `all +` from `all -`, so `P'_x f = f` for all `x` and `T^{(1)} f = 0`; hence `lambda_min(D_block^{(1)}(nu)) = 0` exactly.

Therefore a measure with rung-0 fibre margin `1/2 > 0` can have a coarse pushforward with rung-1 margin `0`: no general inequality `lambda_min(D_block(c_* mu)) >= phi(lambda_min(D_block(mu)))` with `phi(t) > 0` for `t > 0` holds for arbitrary measures. The witness is the zero-temperature limit of a positive full-support family (coarse 1D Ising chain lifted uniformly over hidden relative spins). It is a 1D Z2 toy, not a gauge theory and not a 4D SU(2) Wilson counterexample.

## 6. Open status

For actual 4D SU(2) Wilson at finite `beta_W > 0`, uniform fibre margin along the full dyadic tower remains open: the intermediate blocked laws are non-Wilson, and the toy obstruction shows that rung-0 margin alone cannot imply their margin. For a fixed legal torus, `lambda_min(D_block(beta)) > 0` for every finite `beta`, equals `1` at `beta = 0` and `(1-1/n')^3 > 0` at `beta = infinity`, but a uniform lower bound over all `beta in (0, infinity)` requires a continuity argument across the singular ordered limit that is not established here. No finite-`beta` actual-Wilson counterexample is known or claimed.

## 7. Reproducibility

All exact checks use pure Python 3 standard-library rational/integer arithmetic and are deterministic: 50 checks, 0 failures. They cover the strong-coupling rational constants and monotonicities, the product-Haar count correction, path-link partition counts, zero-coupling tower margins, flat-limit support-union identities, the exhaustive 2D Z2 flat-pushforward enumeration, and the exact 32-state rung-0/rung-1 non-inheritance witness.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
