# Endpoint decoupling, range separation of the quartic one-vertex soft mode, and first finite-coupling generation of the off-diagonal fibre operator in 4D SU(2) Wilson theory

**Scope.** These are finite-torus theorems for actual 4D SU(2) Wilson lattice gauge theory at the two exact decoupled endpoints (product Haar and flat/ordered Haar) and a small-coupling exact perturbation result. They are not a uniform-in-coupling or dyadic-tower lower bound; the full-tower fibre margin, weighted coherence, `M2` transport, mass gap, and continuum limit remain open.

## 1. Definitions

On the torus `Lambda_M = (Z/M)^4`, `M = 2L` even, with `n' = 2n < M`, let `T = n'^{-4} sum_x (I - P'_x)` where `P'_x` is conditional expectation given links outside the cube `V_x` of links based in `x + [0,n')^4`. Split `T = [[A, C], [C*, D]]` on `H_c (+) H_v`, where `H_c` is the coarse-link algebra, `H_v = ker E[. | coarse]`, `D = D_block = P T P|_{H_v}`, `alpha_D = 1/lambda_min(D)`, `W = n'^2 ||C* A^{-1/2}||^2`, `kappa = ||A^{-1/2} C D^{-1} C* A^{-1/2}||`, and `rho = ||(P_R D^{-1} P_R)|_R||` on `R = range C*` (`rho = 0` if `R = {0}`).

## 2. Endpoint block-diagonality and spectra

At the product-Haar endpoint `beta = 0`, `T` is diagonal in the fine-link Peter-Weyl basis: a nontrivial basis monomial supported on a set `S` of fine links has eigenvalue
`lambda(S) = n'^{-4} |union_{e in S} A_e|`, where `A_e` is the box of `n'^4` cube anchors containing link `e`. The straight-path `b = 2` coarse links use pairwise disjoint pairs of path links. On each coarse-link pair, every centred function of the pair product `c_a = U_{a1} U_{a2}` is a sum of tensor components with exact fine-link support equal to that pair; products over a set of coarse links have exact support equal to the union of their pairs. These products form an orthogonal basis of `H_c`, so `T H_c` is contained in `H_c`; by self-adjointness `T H_v` is contained in `H_v`. Therefore `C = QTP = 0` and `C* = PTQ = 0`. The exact `beta = 0` spectra are `lambda_min(D_block) = 1` in full space (single-link matrix elements) and `lambda_min(D_block^{gi}) = 1 + 2/n'` in the gauge-invariant sector.

At the flat/ordered endpoint `beta = infinity`, Haar measure is supported on flat connections. Decomposing by exact vertex support `S`, basis modes are `T`-eigenvectors with `lambda(S) = n'^{-4} |union_{v in S} A(v)|`, `A(v) = v - {1,...,n'-1}^4` of size `(n'-1)^4`. The coarse field determines the block-vertex variables and the torus holonomies, so `H_c` is the direct sum over `S` contained in the set of all-even vertices. Thus `T` preserves `H_c` and `H_v`, and again `C = C* = 0`. The minimum on `H_v` is attained at singleton supports: `lambda_min(D_block^{flat}) = (1 - 1/n')^4`, with global infimum `1/16` at `n' = 2`, attained by gauge-dependent one-vertex holonomy-conjugation modes `f_{v,mu} = W_gamma - (1/2) tr(W_gamma) I_2` (`W_gamma = g_v h_mu g_v^{-1}`, `v` a non-block vertex). Gauge-invariant flat functions depend only on the holonomies and lie in `H_c`, so the gauge-invariant fibre space is trivial at the flat endpoint.

## 3. Range separation and the ordered-phase cap

At both endpoints `C* = 0`, hence `W = kappa = 0`, `R = {0}`, and `rho = 0`, while `alpha_D > 0`:
- at `beta = 0`: `alpha_D = 1` in full space (`n'/(n'+2) < 1` in the gauge-invariant sector);
- at the flat endpoint: `alpha_D = (1 - 1/n')^{-4}`; at tower rung `n' = 2 n_0`, this is `A_ord(n_0) = (2 n_0/(2 n_0 - 1))^4`, e.g. `A_ord(2) = 256/81`.

Every quartic one-vertex mode is in `H_v` and is orthogonal to `R = {0}`; all `H_v` modes are orthogonal to `R` at the endpoint. Therefore the quartic ordered-phase lower-edge cap `a_0 >= A_ord(n_0)` constrains any uniform full fibre-margin constant bounding `alpha_D`, but it does not constrain an effective-margin constant bounding `rho`: at the flat endpoint `rho = 0` while `alpha_D = A_ord(n_0) > 0`. A candidate actual-Wilson consumer theorem using the effective margin `(F_eff)` rather than the full fibre margin `(F)` avoids this endpoint obstruction. An exact rational block certificate `T = [[1, 0], [0, 81/256]]` with `c_0 = 4` realizes `rho = 0 < alpha_D = 256/81` with `0 < T <= c_0 I`.

## 4. First finite-coupling generation of the off-diagonal coupling

Use `mu_beta proportional to exp(beta A) mu_0` with `A = sum_p Tr(U_p)` (`beta = beta_W/2` in the standard convention `exp(beta_W sum_p (1 - (1/2) ReTr U_p))`). For `g in H_c` and `f in H_v(mu_0)`, set `m(beta) = <f, C*_beta g>_beta = <f, (I - Q_beta) T_beta g>_beta`. At `beta = 0`, `T_0 g` is coarse-measurable, so `m(0) = 0`. Expanding the tilted conditional expectations gives
`m'(0) = E_0[f T_1 g] = - n'^{-4} sum_y E_0[f Cov_0(g, A | F_y)]`,
with `T_1 = -n'^{-4} sum_y (P'_{y,beta})'|_0`.

Fix an all-even vertex `x`, set `e_a = (x,0)`, `e_b = (x,1)`, `a' = (x+e_0,0)`, `b' = (x+e_1,1)`, `n_1 = (x+e_0,1)`, `n_2 = (x+e_1,0)`, so the coarse links are `c_{x,0} = U_{e_a} U_{a'}` and `c_{x,1} = U_{e_b} U_{b'}`, and the plaquette trace is `chi_p = Tr(U_{e_a} U_{n_1} U_{n_2}^{-1} U_{e_b}^{-1})`. Take
`g = Tr(c_{x,0} c_{x,1})` and
`f = Re[(U_{a'})_{00} (U_{b'})_{11} (U_{n_1})_{10} (U_{n_2})_{01}]`.
Then `g` is coarse and `f` lies in the product-Haar fibre space. Exact SU(2) Haar integration gives `E_0[f g chi_p] = 1/64`; the only contributing plaquette is `p` because every link in the supports of `f` and `g` must appear an even number of times. Cube anchors containing `x` but neither `x+e_0` nor `x+e_1` are counted by
`n'^4 - 2 (n'-1) n'^3 + (n'-1)^2 n'^2 = n'^2`,
and each contributes `1/64`; all other anchors either contain a link of `f` (killing the `F_y`-measurable covariance against `f`) or make both terms cancel. Hence
`m'(0) = - n'^{-4} * n'^2 * (1/64) = - 1/(64 n'^2)`,
so `m(beta) = -beta/(64 n'^2) + O(beta^2)` (`-beta_W/(128 n'^2) + O(beta_W^2)` in standard normalization). Therefore `C*_beta != 0`, and consequently `W > 0`, `kappa > 0`, and `rho > 0`, for every sufficiently small nonzero coupling. The off-diagonal weighted-`M2`/effective-margin structure is exactly zero at both endpoints and is generated strictly inside the coupling interval; uniform-in-coupling and tower bounds remain open.

## 5. Verification

An exact rational pure-stdlib check suite (246 PASS / 0 FAIL) certifies: anchor-box sizes and union counts `n'^4, n'^3(n'+1), n'^3(n'+2)` and asymmetry count `n'^2`; disjointness of coarse-link pairs; both endpoint spectra and the quartic table; `A_ord(n_0)`; the block separation certificate; quaternion `S^3` moments and all rank-2 SU(2) Haar integral formulas; the Schur conjugation average and flat one-vertex mode norm `3/2`; `E_0[f g chi_p] = 1/64` by two independent exact methods (tensor contraction and quaternion moments); uniqueness of the contributing plaquette on legal tori; and negative/tamper controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
