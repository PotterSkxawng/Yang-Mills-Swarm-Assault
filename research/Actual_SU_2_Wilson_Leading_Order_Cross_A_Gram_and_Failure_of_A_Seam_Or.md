# Actual SU(2) Wilson Leading-Order Cross-A Gram and Failure of A-Seam Orthogonality at Order `beta_W^2`

**Scope.** The main theorem below is a statement about actual 4D SU(2) Wilson lattice gauge theory on a finite periodic torus at sufficiently small inverse coupling `beta_W > 0`, at the first nonvanishing order of the convergent character expansion, for one gauge-invariant coarse observable (the coarse plaquette trace). It does **not** prove or refute an all-`g`/all-order coherence bound `R_coh <= C n'^3`; all-order actual-Wilson coherence, weighted coherence, common-mode elimination, mass gap and Clay remain open. Product-Gaussian and product-law comparisons are explicitly scoped model-class statements.

## 0. Results at a glance

1. **Actual-Wilson leading-order leakage Gram is non-diagonal across cut states (`PROVED`, leading order).** For the `b=2` straight-path block map and the gauge-invariant coarse-plaquette observable `g_P = Tr_fund(V_{\partial[0,2]^2})` on a coarse `2x2` plaquette, write `W_x(beta) = P_beta P'_{x,beta} Jg_P` for cube anchor `x` of even side `n' >= 4`, and `mu_beta` for the normalized Wilson measure with plaquette expansion `1 + (beta_W/2) chi_{1/2} + O(beta_W^2)`. Then `W_x(beta) = beta_W Q_{1,x} + O(beta_W^2)`, where `Q_{1,x}` is the explicit order-`beta_W` leakage function. Exactly `5 n'^2` anchors have `Q_{1,x} != 0`, falling into `17` fine function types but only **5 geometric cut states**: one corner-pair state cutting the bottom and left coarse links at `(0,0)`, and four single-edge states cutting the top or right coarse link with one of its two fine halves interior. Each state has `n'^2` anchors.
2. **Exact aggregate leading Gram (`PROVED`, leading order).** With `S_state` the sum of `Q_{1,x}` over the `n'^2` anchors of a state,
   - `||S_{C_BL}||_0^2 = n'^4/16` for the corner-pair state;
   - `||S_state||_0^2 = n'^2(n'^2+2)/16` for each of the four single-edge states;
   - the only nonzero off-diagonal aggregate inner product is
     `langle S_{T_0}, S_{R_1} rangle_0 = n'^4/16 > 0` (`81` at `n'=6`, `16` at `n'=4`),
     where `T_0` cuts the top coarse edge near corner `(2,2)` with interior half based at `(1,2)`, and `R_1` cuts the right coarse edge near `(2,2)` with interior half based at `(2,1)`. Every other pair of distinct cut states is orthogonal at leading order.
3. **Old A-seam orthogonality is FALSE for actual Wilson at `O(beta_W^2)` (`COUNTEREXAMPLE`, leading order).** The explicit anchors
   `x_* = (1,2,-n'+1,-n'+1)` (cut set `{top}`) and `y_* = (2,1,-n'+1,-n'+1)` (cut set `{right}`) have **disjoint** cut sets yet
   `langle Q_{1,x_*}, Q_{1,y_*} rangle_0 = 1/16`, with individual norms `1/16` each. Analyticity of finite-lattice Wilson expectations at `beta_W=0` gives
   `langle W_{x_*}(beta), W_{y_*}(beta) rangle_beta = beta_W^2/16 + O(beta_W^3) != 0`,
   and for the aggregates
   `langle S_{T_0}(beta), S_{R_1}(beta) rangle_beta = beta_W^2 n'^4/16 + O(beta_W^3) != 0`.
   Thus old `A`-seam orthogonality fails for actual 4D SU(2) Wilson at the first nontrivial order, and the disjoint-cut orthogonality valid for independent-product fine laws fails here because neighboring coarse paths share fine plaquettes at the corner `(2,2)`. The individual A-seam cross entry is nonzero (`1/16`), the aggregate cross entry is nonzero (`n'^4/16`, aggregate correlation `n'^2/(n'^2+2)`), and no cancellation occurs across anchor subtypes.
4. **Scope guard.** The result refutes an orthogonality step used in old sign-Gram arguments; it does not establish or refute the actual-Wilson coherence bound `R_coh <= C n'^3`, nor any statement at moderate or large `beta_W`. Leading `V_2`-channel arithmetic forcing any constant `C >= 1` is unaffected. All-order actual-Wilson coherence remains open.

## 1. Setup and first-order expansion

On a finite 4D periodic torus of even side `M=2L`, with fine links `U_{x,mu} in SU(2)`, Haar measure, and `b=2` straight-path block map `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`, let `Q_beta=E_{mu_beta}[ . | c]`, `P_beta=I-Q_beta`, and `P'_{x,beta}=E_{mu_beta}[ . | U_ext(x)]` for a fine cube `V_x` of even side `n'=2n >= 4` (no-wrap torus). Let `mu_beta(dU) proportional to exp(beta_W F_1(U)) dU` with `F_1=sum_p cos(theta_p) = (1/2) sum_p Tr_fund(U_p)`, so the normalized plaquette expansion is `1+(beta_W/2)chi_{1/2}+O(beta_W^2)`.

For `g_P = Tr_fund(V_{\partial[0,2]^2})` on the coarse plaquette with corners `(0,0),(2,0),(2,2),(0,2)` and `W_x(beta)=P_beta P'_{x,beta} Jg_P`:
- At `beta_W=0`, `W_x(0)=0`; for cubes cutting a coarse link of the plaquette, `P'_{x,0}Jg_P=0` by Haar integration over an interior half-link.
- At order `beta_W`, `P'_{x,beta}Jg_P = beta_W Q_{1,x}+O(beta_W^2)` with
  `Q_{1,x} = (1/2) sum_{q in Q(x)} E_0[chi_{1/2}(V_{g_P}) chi_{1/2}(V_q) | ext(x)]`,
  where `Q(x)` is the set of unit fine plaquettes having the same nonempty interior fine-link set as `g_P`.
- Under the sign involution `s` (which fixes every coarse link), `Q_{1,x}` is `s`-odd, hence orthogonal to the `s`-even coarse subspace: `P_0 Q_{1,x}=Q_{1,x}`. Therefore `W_x(beta)=beta_W Q_{1,x}+O(beta_W^2)`.
- Finite-lattice Wilson expectations are real-analytic near `beta_W=0`, so `langle W_x(beta),W_y(beta) rangle_beta = beta_W^2 langle Q_{1,x},Q_{1,y} rangle_0 + O(beta_W^3)`.

## 2. Exact leading-order computation

Enumerating all cube anchors touching `g_P` at `n'=6` (and independently at `n'=4`) gives `5 n'^2` nonzero anchors (`180` and `80`) and `17` distinct `Q_{1,x}` functions built from merged exterior trace loops. All coefficients are exact rationals; SU(2) Haar integration is evaluated by a 120-element binary-icosahedral spherical 11-design (verified exact for link degree `<= 11`; moment 12 differs from Haar as required). The `17x17` Gram matrix has entries in `(1/16) Z`, with type norms `1/16` (5 types), `1/8` (8 types), `3/16` (4 types), and reproduces the known exact table `[[1,0,...],[0,1,1,1,1,...],...]`.

Grouping the `17` types by geometric cut state (each group has `n'^2` anchors with-type multiplicities `(n'-1)^2, n'-1, n'-1, 1` for single-edge states, and `n'^2` for the corner-pair type) yields the exact aggregate Gram:

| state | cut coarse edge(s) | # anchors | representative anchor (`n'=6`) | `||S_state||_0^2` |
|---|---|---:|---|---:|
| `C_BL` | bottom + left at corner `(0,0)` | `n'^2` | `(-5,-5,-5,-5)` | `n'^4/16` |
| `T_1` | top, interior half based at `(0,2)` | `n'^2` | `(-5,2,-5,-5)` | `n'^2(n'^2+2)/16` |
| `T_0` | top, interior half based at `(1,2)` | `n'^2` | `(1,2,-5,-5)` | `n'^2(n'^2+2)/16` |
| `R_0` | right, interior half based at `(2,0)` | `n'^2` | `(2,-5,-5,-5)` | `n'^2(n'^2+2)/16` |
| `R_1` | right, interior half based at `(2,1)` | `n'^2` | `(2,1,-5,-5)` | `n'^2(n'^2+2)/16` |

Only `langle S_{T_0}, S_{R_1} rangle_0 = n'^4/16` is nonzero off-diagonal; geometrically these are the two coarse edges meeting at corner `(2,2)`. The sum of all entries equals `(7 n'^4+8 n'^2)/16 = 7n^4+2n^2` (`n'=2n`), matching the known exact order-`beta_W` total (`585` at `n'=6`, `120` at `n'=4`).

## 3. Counterexample and proof

Take `x_*=(1,2,-n'+1,-n'+1)` and `y_*=(2,1,-n'+1,-n'+1)`. The first cube cuts only the top coarse link (interior half based at `(1,2)`); the second cuts only the right coarse link (interior half based at `(2,1)`). Their `Q_{1,x}` functions satisfy exactly
`||Q_{1,x_*}||_0^2 = ||Q_{1,y_*}||_0^2 = 1/16`, `langle Q_{1,x_*},Q_{1,y_*} rangle_0 = 1/16`.
By the order-`beta_W` expansion and analyticity, for all sufficiently small `beta_W > 0`,
`langle W_{x_*}(beta),W_{y_*}(beta) rangle_beta = beta_W^2/16 + O(beta_W^3) != 0`,
and the state sums satisfy `langle S_{T_0}(beta),S_{R_1}(beta) rangle_beta = beta_W^2 n'^4/16 + O(beta_W^3) != 0`. Since the two cut sets `{top}` and `{right}` are distinct (and disjoint), old `A`-seam orthogonality is false for actual 4D SU(2) Wilson at leading nontrivial order. Both the per-anchor and aggregate interpretations are nonzero, so no summation cancellation is involved.

## 4. Verification and scope

A deterministic pure-Python standard-library verification script (23 PASS / 0 FAIL) checks: the 11-design moments and moment-12 failure; the `n'=6` and `n'=4` enumerations (`5 n'^2` anchors, `17` types, exact counts, exact `17x17` Gram table, norms); the conditional-expectation word formula against direct full-Haar loop integrals (max error `< 2e-15`); the five-state partition and exact aggregate rational formulas at `n'=4,6,8,10,12`; and the explicit `1/16` per-anchor and `81 = 6^4/16` aggregate counterexample entries.

All statements about actual 4D SU(2) Wilson above are limited to: finite no-wrap periodic torus; even cube side `n' >= 4`; sufficiently small `beta_W > 0`; leading order `beta_W^2` in the convergent character expansion; gauge-invariant coarse-plaquette observable `g_P`. They do not assert all-order, all-`g`, moderate/large-`beta_W`, weighted/common-mode, mass-gap, or Clay results. Independent-product fine laws have exact disjoint-cut orthogonality; the present result shows that this structure is lost for actual Wilson at order `beta_W^2` due to shared fine plaquettes at the coarse-plaquette corner.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
