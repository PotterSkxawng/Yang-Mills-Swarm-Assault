# Sharp Schur-threshold equality erratum and an exact 2D Z2 block-map strict-gap certificate

**Date:** 2026-12-24 · Pure-stdlib exact rational computation and finite-dimensional block algebra.

**Scope:** everything below is finite-dimensional block algebra, exact rational diagonal-block enumeration, or a 2D Z2 classical-spin finite-group block-map toy. **No actual 4D SU(2) Wilson theorem or counterexample is claimed; actual Wilson fibre margin, weighted coherence, SDPI margin, coarse excess, and mass gap remain open.**

## 1. Erratum: the lower SDPI-equality iff condition

Let `T = [[A,C],[C*,D]] > 0` on `H_c (+) H_v`, `B = C* A^{-1} C >= 0`, `S_V = D - B > 0`, `alpha_D = 1/lambda_min(D)`, `alpha_SDPI = 1/lambda_min(S_V)`, `kappa = lambda_max(D^{-1}B) < 1`. Earlier work stated that `alpha_SDPI = alpha_D` iff there exists a bottom eigenvector `v` of `D` with `Bv=0` (equivalently `Cv=0`). That statement is false.

**Counterexample 1 (simple bottom eigenvalue).** Take `A=1`, `D=diag(1/2,1)`, `C=(0,3/4)`, `c0=4`. Then `T>0` and `0<=T<=4I`; `B=diag(0,9/16)`, `S_V=diag(1/2,7/16)`. The bottom eigenspace of `D` is `span(e1)` and `B e1=0`, so the old condition holds, yet `lambda_min(S_V)=7/16<1/2=lambda_min(D)`, giving `alpha_D=2 < 16/7=alpha_SDPI`. Even the stronger necessary condition `E_min(D) subset ker B` holds here; `B` lowers the other eigenvalue `1` to `7/16`, below `lambda_min(D)`.

**Counterexample 2 (degenerate bottom).** Take `A=1`, `D=(1/2)I_2`, `C=(0,1/4)`, `c0=2`. Then `B=diag(0,1/16)`, `S_V=diag(1/2,7/16)`, and `E_min(D)=R^2` intersects `ker B=span(e1)` nontrivially, yet `alpha_D=2 < 16/7=alpha_SDPI` (here `kappa=1/8` and `alpha_SDPI=alpha_D/(1-kappa)`).

**Corrected theorem (proved).** For every positive block `T`,
`alpha_SDPI = alpha_D  <=>  lambda_min(S_V) = lambda_min(D)  <=>  S_V - lambda_min(D) I >= 0  <=>  B <= D - lambda_min(D) I`.

*Proof.* Since `S_V = D - B <= D`, we have `lambda_min(S_V) <= lambda_min(D)` and `alpha_SDPI >= alpha_D`. A symmetric matrix has `lambda_min(S_V)=lambda_min(D)` iff `S_V - lambda_min(D)I` is positive semidefinite; rewriting it as `(D - lambda_min(D)I) - B` yields the equivalent Loewner inequality. Because the kernel of the PSD matrix `D - lambda_min(D)I` is `E_min(D)`, the inequality forces `B` (hence `C`) to vanish on all of `E_min(D)`; the converse fails as Counterexample 1 shows. ∎

**Exhaustive rational check.** On the 289 admissible diagonal 2-channel blocks with `d_i in {1/2,1,2,3}`, `c_i in {0,1/4,1/2,3/4,1}`, the old "exists bottom eigenvector in `ker B`" condition mismatches lower equality on 28 blocks; the corrected criterion `S_V - lambda_min(D)I >= 0` has 0 mismatches. On the same grid:
- upper Schur equality `alpha_SDPI = alpha_D/(1-kappa)` iff some bottom eigenvector of `D` attains the top generalized eigenvalue `kappa`: 0 mismatches (199 equality cases) - this inequality's iff characterization stands;
- weighted-bracket equality `lambda_min(S_V)=(1-q)lambda_min(D)` (for `q=alpha_D W/n'^2<1`) iff `E_min(D) intersect E_max(B) != {0}`: 0 mismatches (243 `q<1` blocks, 181 equality);
- upper sandwich edge `kappa = alpha_D W/n'^2` iff `E_min(D) intersect E_max(B) != {0}`: 0 mismatches (181 equality).

**Sharp Schur ceiling spot checks.** Exact rational witnesses confirm the attainable ceiling `sup alpha_SDPI = a0/(1-a0K_W/n'^2)` when `q=a0K_W/n'^2<1`: with `n'=2`, `c0=4`, `a0=2`, `K_W=1`, the construction `A=1/4,C=1/4,D=1/2` gives `alpha_D=2`, `W=1`, `kappa=1/2`, `alpha_SDPI=4`. At the critical threshold `q=1` (`a0=2,K_W=2`, `D=1/2,C=1/2`, `A=1/(4s)`, `s=1/2-eps`), `alpha_SDPI=1/eps=10,100,1000` for `eps=10^{-1},10^{-2},10^{-3}`, with `alpha_D=2` and `W<2`, so the uniform supremum is unbounded. A pointwise `q=4>1` block (`A=1,D=diag(1,10),C=(0,2)`) still has finite `alpha_SDPI=1` (`alpha_D=1,B=diag(0,4),W=16,kappa=2/5,S_V=diag(1,6)`), confirming that `q>=1` forces only unboundedness of the supremum, not pointwise singularity.

## 2. Exact 2D Z2 classical-spin block-map testbed: strict `alpha_SDPI > alpha_D`

**Model.** Fine torus `(Z/4) x (Z/2)` with 8 classical Z2 spins and uniform measure; block size `n'=2` in both directions (two `2x2` blocks on coarse torus `2x1`); coarse variables are block sums; `Q=E[. | block sums]`, `H_c0` = mean-zero coarse functions, `H_v=ker Q`. For anchor `a=(x,y)`, `V_a` is the `2x2` base-site cube `{x,x+1} x {y,y+1}` mod `(4,2)`, `P'_a=E[. | exterior of V_a]`, and `T = n'^{-2} sum_a (I-P'_a) = (1/2) sum_{x=0}^3 (I-P'_x)` (the two `y` anchors duplicate the same cube since the second side has length 2). This extends the 1D Z2 block-map construction to dimension 2; it is a sub-legal torus and is not the 2D Z2 gauge-link model.

**Symmetry decomposition.** The group `G = <translation by 2 in x, translation by 1 in y, global spin flip> ~= Z2^3` commutes with `Q`, all `P'_a`, and `T`. The 8 sectors have dimensions `(d, dim H_c0, dim H_v)`:
`(0,0,0): (44,8,35)`, `(0,0,1): (32,6,26)`, `(0,1,0): (28,0,28)`, `(0,1,1): (32,0,32)`, `(1,0,0): (28,4,24)`, `(1,0,1): (32,6,26)`, `(1,1,0): (28,0,28)`, `(1,1,1): (32,0,32)`. Totals: `sum d=256`, `sum h_c0=24`, `sum h_v=231`.

**Exact rational certificate.**
1. In every sector the exact quadratic-form matrix of `D_block - (1/2)I` on `H_v` passes the rational congruence PSD test. Thus `D_block - (1/2)I` is positive definite on the full 231-dimensional `H_v`, so `lambda_min(D_block) > 1/2` and `alpha_D < 2`.
2. In the spin-flip-odd sector `chi=(0,0,1)`, exact elimination gives an explicit rational vector `w` with
   `w^T (S_V - (1/2)I) w = -35676106560/747523943 < 0`, `||w||^2 = 420367424630231808576/558792045358267249 > 0`.
   Hence `lambda_min(S_V) < 1/2` on the full `H_v`, so `alpha_SDPI > 2`.
3. Therefore `alpha_SDPI > 2 > alpha_D` strictly. This shows that strict Schur gap is realized by a finite-group block-map toy in dimension 2; the analogous 1D Z2 toy has `alpha_D = alpha_SDPI = 1`.

**Numerical pilot (not part of the proof).** A pure-stdlib floating-point Jacobi diagonalization estimates `lambda_min(D_block)=1` in every active sector and `lambda_min(S_V) ~= 0.176084` in the `(0,0,1)` sector (next smallest `~=0.512975` in `(1,0,1)`), suggesting `alpha_D~=1` and `alpha_SDPI~=5.679`. Only the rational separator `t=1/2` is certified; the floating values are labeled numerical.

**Mechanism note.** By the corrected lower-equality theorem, strictness means `S_V - lambda_min(D)I` has a negative direction; it does not require `C` to act on a particular bottom eigenvector, and the erratum shows bottom-eigenvector coupling is neither necessary nor sufficient in general. In the toy, `C` is nonzero in the spin-flip-odd sector and the exact negative witness proves `S_V` drops below `1/2` while `D_block` stays above `1/2`.

## 3. Reproducibility, labels, and scope

- Reproducible pure-Python standard-library scripts (exact `fractions.Fraction`, deterministic) verify 24 assertions for the erratum, grid, ceiling checks, and scope, and 30 assertions for the exact 2D symmetry-sector certificate; both exit 0 with zero failures. Floating-point pilot code is separate and labeled numerical.
- Labels: corrected block-class equality theorem `PROVED`; erratum witnesses `COUNTEREXAMPLE` in the finite-dimensional block class; 2D strict-gap realization `PROVED` by exact rational computer certificate in the stated finite-group toy; floating estimates `NUMERICAL`.
- Flags: statements that "lower equality holds iff some bottom eigenvector lies in `ker B`" must be corrected to `S_V - lambda_min(D)I >= 0` (equivalently `B <= D - lambda_min(D)I`); `E_min(D) subset ker B` is necessary but not sufficient. The accepted upper-equality iff characterization and the sharp Schur ceiling survive independent exact checks.
- **No toy-to-Wilson promotion.** The 2D Z2 classical-spin toy is not actual 4D SU(2) Wilson theory and does not adjudicate any 2D Z2 gauge-link table. Actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda0>0`, weighted coherence, SDPI margin, relative coarse excess, and the mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
