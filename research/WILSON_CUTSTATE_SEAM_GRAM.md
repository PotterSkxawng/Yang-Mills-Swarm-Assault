# Actual SU(2) Wilson Leading-Order Cut-State Classification, Nested-Seam Orthogonality, and Sharp Cross-A Correlation Ceilings

**Scope.** The results below concern actual 4D SU(2) Wilson lattice gauge theory on a finite periodic torus at sufficiently small inverse coupling `beta_W > 0`, at the first nonvanishing order of the convergent character expansion, for gauge-invariant single-trace observables built from simple closed coarse loops (straight coarse edges made of two collinear fine links). They do **not** prove or refute an all-coupling/all-order coherence bound `R_coh <= C n'^3`, and say nothing about weighted coherence, common-mode elimination, mass gap, or Clay. Product-Gaussian and product-law statements are explicit model-class comparisons; multi-trace/product coarse observables are outside the classification and remain open.

## 0. Results at a glance

1. **Cut-state classification at leading order (actual Wilson).** For the `b=2` straight-path block map, a simple closed coarse loop `gamma` in a coordinate plane, the coarse gauge-invariant observable `g_gamma = Tr_fund(V_gamma)`, and a fine cube `V_x` of even side `n' >= 4`, write `W_x(beta) = P_beta P'_{x,beta} Jg_gamma`. Then `W_x(beta) = beta_W Q_{1,x} + O(beta_W^2)`, where
   `Q_{1,x} = (1/2) sum_{q: I_q(x)=I_gamma(x) != empty} E_0[Tr(V_gamma) Tr(V_q) | ext(x)]`,
   and `I_gamma(x)`, `I_q(x)` are the fine-link sets lying inside the cube. Nonzero `Q_{1,x}` occur only in two local geometric cut-state classes:
   - **SW corner-pair states:** at a Pareto-minimal convex corner `v` of `gamma` with interior quadrant `(+e_0,+e_1)`, the cut set is the pair `{e_bottom, e_left}` of the two incident coarse edges, with one function type, `n'^2` anchors, and aggregate norm squared `n'^4/16`.
   - **Exposed-endpoint single-edge half-states:** on a top-type horizontal edge (interior below) or right-type vertical edge (interior left), at an endpoint half-link whose cube lies in the exterior half-strip beyond the endpoint, the cut set is the singleton `{e}` of that coarse edge, with four function types of multiplicities `(n'-1)^2, n'-1, n'-1, 1`, `n'^2` anchors, and aggregate norm squared `n'^2(n'^2+2)/16`.
   No nonzero cut state has more than two cut coarse edges, and the bound `2` is attained.

2. **Literal nested A-seam is orthogonal at `O(beta_W^2)` (actual Wilson).** Because nonzero cut states are either single-edge cuts on top/right-type edges or SW corner-pair cuts on bottom/left-type edges, no two nonzero cut states have strictly nested cut sets. Hence for `A` strictly contained in `A'`, the leading `beta_W^2` coefficient of `<W_{A,sigma}(beta), W_{A',sigma'}(beta)>_beta` vanishes identically; the nested inner product is `O(beta_W^3)`. This concerns the literal shared-edge old A-seam (`{e}` versus `{e,f}`), where the product-Gaussian testbed gives `+1/8` (`-1/8` for opposite signs); that product-Gaussian behavior is not realized at leading order by these actual-Wilson single-loop trials.

3. **Disjoint cut sets remain coupled (refinement of the earlier counterexample).** A previous computation showed that *disjoint singleton* cut sets `{top}` and `{right}` for the single coarse-plaquette trial have `||Q_{1,x_*}||^2 = ||Q_{1,y_*}||^2 = <Q_{1,x_*},Q_{1,y_*}> = 1/16`, so `<W_{x_*},W_{y_*}> = beta_W^2/16 + O(beta_W^3) != 0` and the aggregate cross inner product is `beta_W^2 n'^4/16 + O(beta_W^3)`. Thus the broad assertion `A != A' => orthogonal` is false for actual Wilson, while the narrower nested-seam assertion is true at leading order for single-trace loop trials.

4. **Sharp cross-A correlation ceilings.** Distinct nonzero cut states are orthogonal except a top-type single-edge state and a right-type single-edge state meeting at the same convex corner with interior quadrant `(-e_0,-e_1)`. Their aggregate inner product is `n'^4/16`; their basic `nq=1` type pair has equal norms `1/16` and cross inner product `1/16`, so the normalized cross-A correlation reaches the Cauchy-Schwarz ceiling `1` (sharp and attained). The aggregate correlation equals `n'^2/(n'^2+2)` (`18/19` at `n'=6`), strictly below `1` for finite `n'` with supremum `1`.

5. **Universality on rectangular trials.** Every coarse rectangle gives exactly the same 5-state, 17-type local structure and aggregate constants (`1` corner-pair state of norm `n'^4/16`; `4` single-edge states of norm `n'^2(n'^2+2)/16`; one nonzero cross pair of size `n'^4/16`). The single coarse-plaquette trial is the smallest instance.

## 1. Setup and order-`beta_W` reduction

On a finite 4D periodic torus of even side `M=2L`, with fine links `U_{x,mu} in SU(2)`, Haar measure, and the `b=2` straight-path block map `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`, let `Q_beta=E_{mu_beta}[ . | c]`, `P_beta=I-Q_beta`, and `P'_{x,beta}=E_{mu_beta}[ . | U_{ext(x)}]` for a fine cube `V_x` of even side `n'=2n >= 4` (no-wrap torus). Let `mu_beta(dU) ∝ exp(beta_W F_1(U)) dU` with `F_1=sum_p cos(theta_p) = (1/2) sum_p Tr_fund(U_p)`, so the normalized plaquette expansion is `1+(beta_W/2)chi_{1/2}+O(beta_W^2)`.

For `g_gamma = Tr_fund(V_gamma)` and `W_x(beta)=P_beta P'_{x,beta} Jg_gamma`:
- At `beta_W=0`, `W_x(0)=0` for every cube (product-Haar straight-path baseline).
- At order `beta_W`, `P'_{x,beta}Jg_gamma = beta_W Q_{1,x}+O(beta_W^2)` with `Q_{1,x} = (1/2) sum_q E_0[Tr(V_gamma)Tr(V_q) | ext(x)]` over unit fine plaquettes `q`; under the sign involution fixing coarse links, `Q_{1,x}` is odd while the coarse subspace is even, so `W_x(beta)=beta_W Q_{1,x}+O(beta_W^2)`.
- Finite-lattice Wilson expectations are real-analytic near `beta_W=0`, hence `langle W_x(beta),W_y(beta) rangle_beta = beta_W^2 langle Q_{1,x},Q_{1,y} rangle_0 + O(beta_W^3)`.

## 2. Why only two cut-state classes occur

Haar integration over a link appearing in exactly one of the two loop traces gives zero. Therefore `Q_{1,x}` has nonzero terms only for unit plaquettes `q` with `I_q(x)=I_gamma(x) != empty` (interior fine-link sets equal). A coarse loop turns only at coarse vertices (even coordinates), so a unit fine square can share at most two of its links with `gamma`: one link along a straight part, or two adjacent perpendicular links at a coarse turn vertex. Thus `|I_gamma(x)| in {1,2}`.

- For `|I|=2`, the cube must contain the two shared half-links at a turn but exclude the other two links of the unit corner plaquette. This is possible only at a convex corner with interior quadrant `(+e_0,+e_1)` and cube plane max-corner at the corner (`SW` configuration). Other convex quadrants force an extra link into `I_q` or exclude a shared link; reflex turns likewise produce an extra link. The remaining condition is that no other link of `gamma` lies in the negative box below the corner, i.e. the corner is Pareto-minimal. Direct SU(2) fusion over the two shared links gives one function type per such corner, `n'^2` anchors from the two transverse coordinates, and aggregate norm squared `n'^4/16`.
- For `|I|=1`, of the two unit plaquettes containing a horizontal shared link, the one above the link has its left vertical link with the same lower base, so it would contribute at least two interior links. Hence `q` is the plaquette below the link and the cube must extend in `+e_1`. This can isolate a single `gamma` link only on a top-type horizontal edge (interior below) when the cube spans beyond an endpoint half-link; for a bottom-type edge the cube enters the interior and captures at least a second link. The vertical case is identical: only right-type edges qualify, with cubes extending in `+e_0`. Each such state has the four-type count `(n'-1)^2, n'-1, n'-1, 1` and aggregate norm squared `n'^2(n'^2+2)/16`.

## 3. Nested seam, sharp ceilings, and exact certified instances

Since top/right-type edges carrying single-edge states are disjoint from bottom/left-type edges incident to SW corner pairs, and no straight coarse edge is incident to two SW corners, no nonzero cut sets are strictly nested; the literal nested seam therefore has zero `O(beta_W^2)` coefficient. Local exterior trace words at distinct corners have disjoint supports, so distinct cut states are orthogonal except a top-type and a right-type single-edge state meeting at a common interior-`(-e_0,-e_1)` corner; there the basic type words coincide up to translation, yielding norms `1/16`, cross `1/16`, correlation `1`, and aggregate cross `n'^4/16` with aggregate correlation `n'^2/(n'^2+2)`.

A deterministic pure-Python standard-library verification (27 PASS / 0 FAIL) uses exact rational coefficients and SU(2) Haar integration via the 120-element binary-icosahedral 11-design (exact for link degree `<= 11`; rational reconstruction verified). Certified at `n'=6`:

| trial | nonzero anchors | types | states | state diagonals | nonzero cross-state pairs |
|---|---:|---:|---:|---|---|
| coarse `1x1` (`2x2` fine) | `180` | 17 | 5 | corner `81`; 4 singles `171/2` | 1 pair = `81` |
| coarse `2x1` (`4x2` fine) | `180` | 17 | 5 | same | 1 pair = `81` |
| coarse `4x4` (`8x8` fine) | `180` | 17 | 5 | same | 1 pair = `81` |
| L-shaped coarse loop | `252` | 25 | 7 | `81`; six `171/2` | 2 pairs = `81` each |
| staircase coarse loop | `216` | 18 | 6 | two `81`; four `171/2` | 1 pair = `81` |

In every case there are no nested nonzero cut states, the maximum cut-set size is `2`, every cross pair has disjoint cut sets and individual correlation `1`, and the aggregate cross correlation is `18/19 = 6^2/(6^2+2)`. The full 17x17 Gram table and aggregate identities reproduce the earlier single-plaquette computation, confirming rectangular universality.

## 4. Scope and open items

All actual-Wilson claims above are limited to: finite no-wrap periodic torus; even cube side `n' >= 4`; sufficiently small `beta_W > 0`; leading order `beta_W^2` in the convergent character expansion; single-trace simple coarse-loop observables in a coordinate plane. Multi-trace or product coarse observables, superpositions, self-intersecting loops, moderate/large `beta_W`, all-order and all-observable coherence bounds, weighted coherence/common-mode elimination, SDPI transport, mass gap, and Clay remain open. Product-Gaussian nested seam `+1/8` is a testbed value and is not an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
