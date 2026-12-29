# Adversarial Exact Audit of Plaquette-Channel Coherence: Block-Map Geometry, Incidence Census, and Channel Conventions

## Summary

We report an independent adversarial audit of the leading-order support and kill-test formulation for all-order plaquette-channel coherence in actual four-dimensional SU(2) lattice gauge theory with Wilson action and a straight-path `b=2` block map. All certified computations are exact finite lattice geometry or exact rational algebra, deterministic, pure standard-library, and carry explicit negative/corruption controls. The audit (i) confirms that the first-order four-path plaquette-channel constants `3 n'^2` (base-in-cube) and `5 n'^2` (closed-link) belong to a direction-staggered pairing (S-map), whereas the canonical even-site block map (C-map) assigns only `1/8` of fine links and gives unit plaquettes with `0` or `2` assigned links (`3/4` / `1/4`, never 4); (ii) verifies the canonical-map two-path channel baseline `R_coh^(1)(g) <= 2 n'^2` and its exact nonzero-anchor parity census; (iii) shows that the published disjoint-leading-active-plaquette example based on the cut-path counterexample pair is invalid because those two anchors share the same unique active fine plaquette, and supplies verified explicit disjoint pairs; (iv) records exact rational checks of the channel Cauchy-Schwarz implication, a convention-scaling warning for the coefficient `1/16`, and a statement-repair erratum to a channel-space lemma; and (v) isolates the exact minimal missing finite-order coefficient needed to settle the all-order kill test.

## 1. Setting and scope

Fine periodic no-wrap four-dimensional torus, SU(2) links, Haar measure, Wilson weight `dmu_beta = Z(beta)^{-1} exp(beta_W F_1) dmu_0` with `F_1 = (1/2) sum_p chi_{1/2}(U_p)` and standard fundamental character `chi_{1/2} = Tr_fund` (`chi_{1/2}(e) = 2`). Two block maps appear in the literature:

- **S-map (direction-staggered pairing):** a fine link `(v,mu)` belongs to the coarse path starting at `s` with `s_mu` the even floor of `v_mu`; transverse coordinates are unrestricted. Every fine link is assigned.
- **C-map (canonical even-site straight-path block map):** `C_{y,mu} = U_{2y,mu} U_{2y+e_mu,mu}` with coarse sites `y`; a fine link `(v,mu)` is assigned only when all transverse coordinates `v_nu` (`nu != mu`) are even.

For a coarse function `g`, set `Jg = g o c`, `Q_beta = E_beta[.|c]`, `P_beta = I - Q_beta`, `P'_{x,beta} = E_beta[.|ext_x]`, and leakage `w_x^beta(g) = P_beta P'_{x,beta} Jg`. Coherence is `R_coh = ||sum_x w_x||^2 / sum_x ||w_x||^2`. All theorem labels below refer to exact finite geometry/rational algebra unless an actual-Wilson scope is explicitly stated; no all-order Wilson theorem is claimed.

## 2. Certified exact audit results

### 2.1 Block-map geometry (`8^4` torus)

- Fine links: `16384`; S-map assigns `16384`, canonical C-map assigns `2048 = 1/8`.
- Unit plaquettes: `24576`; S-map touches four distinct coarse paths on all `24576`; C-map has `18432 = 3/4` with zero assigned links, `6144 = 1/4` with two assigned links, and none with four (at most two coarse paths).
- Canonical C-map: the map from a two-assigned unit plaquette `p` to its unordered perpendicular path pair `S(p)` is injective (`6144` pairs, `0` collisions).

### 2.2 Canonical C-map nonzero-anchor census

For a fixed two-assigned plaquette `p` and the support conditions (U) both unassigned links of `p` outside the cube, (A) at least one assigned link inside, (P) no coarse path in `S(p)` has both halves inside, exhaustive enumeration for even `n' = 2, 4, 6, 8` gives the channel counts:

| convention | parity `(0,0)` | `(1,0)` | `(0,1)` | `(1,1)` | max |
|---|---|---|---|---|---|
| base-in-cube | `n'^2` | `n'^2` | `n'^2` | `2 n'^2` | `2 n'^2 <= n'^3` |
| closed-link | `2 n'^2` | `2 n'^2` | `2 n'^2` | `2 n'^2` | `2 n'^2 <= n'^3` |

For the even-even parity (0,0) at `n'=2,4` the looser "at least one link inside, no canonical path fully inside" rule gives `20,144` in both conventions; these include anchors with an unassigned link inside the cube, where the channel covariance vanishes, and strictly exceed the true nonzero counts `4,16` (base) / `8,32` (closed). Exact per-channel Cauchy-Schwarz then yields the canonical-map first-order baseline `R_coh^(1)(g) <= 2 n'^2` for every mean-zero coarse `g`, and the exact coarse-plaquette trial value `R_coh^(1)(g_P) = n'(7 n'^2 + 8)/(5 n' + 8)`, giving `7/5 <= C_1 <= 2` for the first-order constant in `R_coh^(1) <= C_1 n'^2`.

### 2.3 Active plaquettes for the coarse-plaquette trial and disjoint pairs

For `g_P` the trace of the `2x2` fine square loop in the `(0,1)` plane at the origin (four canonical C-map coarse paths):

- The number of cube anchors with a nonempty leading active-plaquette set `Q(x)` is `5 n'^2`: `80`, `180`, `320` at `n'=4,6,8`.
- At `n'=8` there are `12` distinct active plaquettes; anchors have `|Q(x)| = 1,2,3` with multiplicities `260,56,4`.
- The cut-path counterexample anchors `x_*=(1,2,-n'+1,-n'+1)` and `y_*=(2,1,-n'+1,-n'+1)` share the **same** unique active plaquette `q_D = plaquette at base (1,1,0,0)` in the `(0,1)` plane, checked at `n'=4,6,8`. Their *cut sets* `{top}` and `{right}` are disjoint, which is what refutes cut-path channel factorization, but their leading active plaquette sets are equal, so they are not a disjoint-leading-active-plaquette pair.
- Explicit singleton anchors at `n'=8`: `x_A=(-7,-7,-7,-7)` with `q_A` at base `(0,0,0,0)`, `x_B=(-7,2,-7,-7)` with `q_B` at `(0,1,0,0)`, `x_C=(2,-7,-7,-7)` with `q_C` at `(1,0,0,0)`, `x_D=(1,2,-7,-7)` with `q_D` at `(1,1,0,0)`; each has a unique active plaquette and the four plaquettes are distinct, so any two anchors form an explicit disjoint pair. Singleton-anchor counts are `64,49,49,98`; counts of all anchors (singleton or multi) having a given `q` active are `64,64,64,128`, matching the parity census above.
- Canonical C-map path pairs: `S(q_A)={((0,0,0,0),0),((0,0,0,0),1)}`, `S(q_B)={((0,0,0,0),1),((0,2,0,0),0)}`, `S(q_C)={((0,0,0,0),0),((2,0,0,0),1)}`, `S(q_D)={((0,2,0,0),0),((2,0,0,0),1)}`; under the S-map the same plaquettes carry four-path sets, which are different channel indices. The two assigned C-map links of `q_D` are exactly the two `g_P` cut links `(1,2,0,0)d0` and `(2,1,0,0)d1`; its other two links are unassigned.

### 2.4 Abstract rational checks and conventions

- **Orthogonal-channel Cauchy-Schwarz:** if `w_x = sum_p w_{x,p}` with `w_{x,p} in K_p`, pairwise orthogonal `K_p`, and each channel receives at most `M` anchors, then `R_coh <= M`. Verified on exact rational vectors (`R = 42521/33533 <= 4`), with tightness `R = 4 = M` and a negative control where non-orthogonal "channels" give `R = 2 > 1`. Without a support condition tying channels to active plaquettes, the decomposition does not yield an incidence bound (two anchors with identical vector in one shared channel give `R = 2`, incidence 2).
- **Beta-action convention:** with `F_1 = (1/2) sum_p chi_{1/2}(U_p)`, the nonzero pair coefficient is `beta_W^2/16 + O(beta_W^3)`. Rescaling `F_1 -> 2 F_1` (`beta' = beta/2`) maps `1/16 -> 1/4`; the exact rational `1/16` is convention-dependent while vanishing/nonvanishing is invariant. Consumers must pin the convention before quoting `1/16`.
- **Finite-order persistence:** if the first nonzero coefficient has magnitude at least `1/16` at order `k in {2,3,4}`, then `beta^k/16 - 10 beta^{k+1} > 0` at `beta = 1/1000` in exact rational arithmetic; a crude remainder constant `10^9` breaks the bound at that `beta`, illustrating why the small-coupling threshold `epsilon > 0` must be chosen.

### 2.5 Statement-repair erratum to the two-path channel lemma

The literal channel space `H_{S(p)} = closure span{ B_{e,ij} B_{f,kl} Phi(U) : Phi in L^2(dU) }` (depending only on coarse links) is too small. For `q_D` and the anchor `x_*`, the two unassigned links of `q_D` are exterior to the cube and appear in the open-word expression for the leakage `Q_{1,x_*}` (verified by running the leading-order word algebra at `n'=4`: type 5 has two terms and four unassigned-link edge appearances). The repair is to enlarge the channel space to functions linear with zero Haar mean in each fibre `B_e` (`e in S`), independent of fibres outside `S`, with arbitrary dependence on coarse links and unassigned fine links. The leave-one-out path argument (`e in S triangle S'`) still gives orthogonality across distinct `S`, and the Cauchy-Schwarz theorem and anchor census survive verbatim. Related caution: on the canonical C-map a unit plaquette character has zero assigned links (`3/4` of plaquettes) or two assigned plus two unassigned links, so the S-map fibre-degree selection rule for the `beta^3` measure term is incomplete; unassigned-link contractions must be tracked in finite-order coefficient computations.

## 3. Ledger of exact claims

| Claim | Label | Scope |
|---|---|---|
| S-map vs C-map link/plaquette geometry (`1/8` links; `3/4` zero-assigned, `1/4` two-assigned; injective two-path pairs) | Exact finite geometry (`PROVED`) | `8^4` torus, exact enumeration |
| Canonical C-map nonzero-anchor census `[n'^2,n'^2,n'^2,2n'^2]` base / `[2n'^2]^4` closed; naive `20,144` vs true `4,16` | Exact finite geometry (`PROVED`) | even `n'=2,4,6,8` |
| `g_P` active-plaquette scan; shared `q_D` for the cut-path pair; explicit disjoint pairs `x_A..x_D`; counts `64,49,49,98` / `64,64,64,128` | Exact finite geometry (`PROVED`) | `n'=4,6,8` (`n'=8` for pairs) |
| Orthogonal-channel Cauchy-Schwarz: orthogonal localization `=> R_coh <= M`; weak-form caveat; `1/16 -> 1/4` convention scaling; finite-order persistence | Exact rational algebra (`PROVED`) | abstract/rational scope |
| Two-path channel space needs unassigned-link dependence in `K_S`; theorem survives | Statement-repair erratum | canonical C-map first-order lemma |
| All-order finite-beta channel-factorization kill with explicit disjoint pair (`c_2=c_3=0`, candidate `c_4 != 0`) | `OPEN` (minimal exact coefficient) | actual 4D SU(2) Wilson, small nonzero `beta_W`, trial `g_P` |

## 4. Reproducibility and scope guard

The audit script is pure Python 3 standard library, uses exact `Fraction` arithmetic where stated, is deterministic, reads no files, and logs `TOTAL PASS=53 FAIL=0` with positive, tightness, negative, and corruption controls across all four sections. It certifies finite geometry and rational algebra only. The all-order plaquette-channel coherence statements at finite coupling on the canonical block map remain open; the decisive missing step for a counterexample is one exact nonzero finite-order coefficient for an explicit disjoint-leading-active-plaquette pair, while the coherence inequality itself is neither proved nor refuted by such a counterexample.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
