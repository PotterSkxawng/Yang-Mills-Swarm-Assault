# Hypercubic contact branches, corrected frame cuts, and the order-corrected channel window in the Ward/F3-to-reconstruction chain

**Abstract.** For the 19-dimensional non-scalar curvature-frame block `V19 = A + W` (`A = Sym^2_0 R^4`, `dim 9`; `W`, `dim 10`) under the 384-element hyperoctahedral group `B4`, the space of `B4`-equivariant frame contacts is `C = Hom_{B4}(Lambda^2, End(V19))`, of dimension `10 = 3(End A) + 5(End W) + 1(A->W) + 1(W->A)`. The canonical derivative contact `dD` lies in `C`; its conjugacy orbit under `End_{B4}(V19)` (`dim 5`) has dimension `3` (`1` on `A`, `2` on `W`). We stratify the allowed contact loci by the four branches `N in {0,A,W,V19}` of the orbit-representation and rigidity theorem for the normalized curvature frame: their dimensions in `C` are `3, 6, 7, 10`, hence codimensions `7, 4, 3, 0`. For the actual stress/curvature frame, the nonvanishing of a traceless insertion excludes `N=A,V19`, leaving only `N=0` (codimension `7`) or `N=W` (codimension `3`). Thus the often-quoted "seven noncanonical contact conditions" is exact only on the `N=0` branch; the normalized-frame branch `N=W` needs only three conditions. An explicit `B4`-equivariant contact supported on `Hom(W,A)` lies outside every nonvacuous branch while satisfying all scalar-sector contact conditions, separating scalar Ward/F3 from frame covariance.

We also correct the hypothesis cut sets for frame covariance: because the proof of the normalized-frame theorem uses the scalar canonical-contact conclusion derived from scalar F3 (which depends on the increment-birth input `(I2)`), the frame-covariance cut requires one clustering alternative, one `F3/(I2)` alternative, and the three frame assumptions (two-frame separatedness, the one-frame-plus-scalar Ward identity, and the annular condition); the minimal cuts therefore have cardinality `5`, not `4`. Scalar covariance and scalar reconstruction cuts remain `{E, I2}` (cardinality `2`).

Finally, restoring the Taylor order `m` in the weighted channel bound gives the exact per-step tolerance `kappa + eta <= m + d - 5 + theta`. For the first-order `m=1, w=6, d=6` channel this is `kappa + eta <= 2` (not `1`); with fixed `{0,4,5}` subtraction and the full Ward source the raw exponent is `sigma_fixed(kappa) = max(1,kappa)`, so the Ward/F3 and scalar reconstruction chain survives for every `kappa < 2`, with `eta` window `(0,1)` for `kappa <= 1` and `(0,2-kappa]` (closed iff net log power `<= 0`, else open) for `1 < kappa < 2`. All actual 4D SU(2) Wilson dynamical inputs remain open; every result here is exact finite-dimensional representation theory, explicit rational linear algebra, finite hypergraph enumeration, or exact one-variable algebra.

## 1. Exact contact-space certificate

Let `F = Sym^2(Lambda^2 R^4)` (`dim 21`), `F0 = span{s,omega}`, `A = iota(Sym^2_0 R^4)` (`dim 9`), `W = (F0+A)^perp` (`dim 10`) and `V19 = A + W`. Over the 384 signed coordinate permutations `B4`, `D(b) = Sym^2(Lambda^2 b)` acts as a signed permutation on the 21 basis elements.

Exact character averaging over all 384 elements gives:
- `dim(F0,A,W,V19) = (2,9,10,19)`, character norms `(2,2,3)` for `F0,A,W`;
- `Hom_{B4}(Lambda^2,F) = 0`;
- `End_{B4}(A) = 2`, `End_{B4}(W) = 3`, `End_{B4}(V19) = 5`;
- `dim Hom_{B4}(Lambda^2, End(V19)) = 10`, with block dimensions `3,5,1,1`.

The certificate is not character-only: exact Reynolds averaging of seed maps `outer(u,v) in End(block)` over all 384 elements produces explicit integral bases - three independent `End A` contacts, five independent `End W` contacts, one `A->W` contact and one `W->A` contact. Each is verified to satisfy `D(b) K(X) D(b)^{-1} = K(b X b^{-1})` for all 384 `b` and all six `X in so(4)`, to preserve the block structure, and to vanish on `F0`. Exact rational rank of the ten flattened matrices equals the character upper bound `10`.

Five explicit `B4`-commuting endomorphisms of `V19` (two scalar on the two `B4` irreducibles of `A`, three on the three irreducibles of `W`) commute with all 384 elements and form a basis of `End_{B4}(V19)`. Expressing `dD` in the ten-dimensional contact basis and mapping `Z -> [Z,dD(.)]` gives rank `3`: rank `1` from `End_{B4}(A)` and rank `2` from `End_{B4}(W)`, with zero cross components. The canonical contact therefore has a three-dimensional `B4`-commuting conjugacy orbit, with two-dimensional stabilizer; the complement in `C` has dimension `7`.

## 2. Branch stratification of admissible frame contacts

Let `K: so(4) = Lambda^2 -> End(V19)` be a `B4`-equivariant contact and let `N subset V19` be the orthogonal complement of the span of single-frame-insertion functionals against scalar fields. The orbit-representation lemma and rigidity theorem give `N in {0,A,W,V19}`. The contact must preserve `N`, and on the quotient `V' = V19/N` it must be conjugate to the quotient canonical contact `dD'` by an invertible `B4`-commuting map `G'` on `V'`. The canonical contact on `V'` has `B4`-commuting conjugacy orbit of dimension `1` on `A` and `2` on `W`. Therefore:

| branch `N` | quotient `V'` | conditions on the block components of `K` | dim in `C` | codim in `C` |
|---|---|---:|---:|---:|
| `0` | `V19` | cross blocks `= 0`; `End A` in orbit `O_A` (dim `1`); `End W` in orbit `O_W` (dim `2`) | `3` | `7` |
| `A` | `W` | `A->W = 0`; `End W` in orbit `O_W` (dim `2`); `End A` free (`3`); `W->A` free (`1`) | `6` | `4` |
| `W` | `A` | `W->A = 0`; `End A` in orbit `O_A` (dim `1`); `End W` free (`5`); `A->W` free (`1`) | `7` | `3` |
| `V19` | `0` | no constraint (vacuous) | `10` | `0` |

Here `O_A = {G_A dD_A G_A^{-1}}` and `O_W = {G_W dD_W G_W^{-1}}` with `G_A in End_{B4}(A)^x`, `G_W in End_{B4}(W)^x`; their dimensions are certified by the tangent ranks above. For the actual curvature frame and stress tensor, nonvanishing of a traceless insertion implies `A not subset N`, so only `N=0` (codim `7`) and `N=W` (codim `3`) can occur.

**Separation from scalar Ward/F3.** A pure `Hom(W,A)` contact `K_bad` is `B4`-equivariant, kills `F0`, and preserves `V19`; scalar-sector probes see only `F0`, so every scalar-sector contact condition is satisfied. Yet `K_bad` fails the `N=0` cross-block condition, fails the `N=W` condition `W->A = 0`, and fails `N=A` because its zero `End W` block cannot lie in the nonzero orbit `O_W`. It is admissible only on the vacuous `N=V19` branch. Hence scalar F3 plus `B4` symmetry leaves all ten contact parameters unconstrained; the one-frame Ward identity and dynamics must decide the branch.

## 3. Corrected hypothesis cuts for frame covariance

The normalized-frame covariance theorem assumes the scalar sector already has canonical contact; its proof obtains this from the scalar covariance step, which uses scalar Ward/F3 (hence the increment-birth input `(I2)`) and clustering. The stress tensor used to define the frame is itself constructed from the Ward theorem under `(I2)`. Consequently a dependency cut for frame covariance must include an `F3/(I2)` alternative in addition to a clustering alternative and the three frame assumptions: separation of two-frame lists, the one-frame-plus-scalar Ward identity, and the annular decay condition. Enumerating all subsets gives four minimal cuts: one of the two clustering alternatives (assumed gap input or the fixed-box seed route), one of the two `(I2)` alternatives (assumed directly or through the four-root OPE/floor refinement), together with the three frame assumptions. The minimum cardinality is `5`.

Scalar covariance and scalar reconstruction cuts remain a clustering alternative together with an `(I2)` alternative (four cuts, minimum cardinality `2`); the Ward/F3 cut is the singleton direct `(I2)` input or its four-root refinement; coordinate clustering cuts are single clustering alternatives.

## 4. Order-corrected channel window

For a channel of Taylor order `m`, weighted order `w`, dimension `d`, weight-floor exponent `kappa` and damping `theta`, the step-`j` bound is
`B_j^(m) <= C beta_N a^{w-5} L^m s_j^{m+d-w} (1+log(1/s_j))^P`.
Dividing by the per-step Ward right side gives the exact ratio
`Q_j = L^m a^{w-6-theta} s_j^{m+d-w+1-kappa-eta}`,
which is uniformly bounded over all scales iff `kappa+eta <= m+d-5+theta`. For the actual first-order `m=1, w=6, d=6` channel (`theta=0`), `Q_j = L s_j^{2-kappa-eta}`; the exact maximum over `j` is independent of the cutoff `N` when `kappa+eta <= 2` and grows with `N` when `kappa+eta > 2`. The previously used `kappa+eta <= 1` is the order-zero `m=0, w=7, d=6` profile, whose channel is excluded by the `B4` order-zero selection rule.

With the order-zero selection rule and exact `{0,4,5}` subtraction, the full Ward source (`m=0,1,2`) has raw exponent `sigma_fixed(kappa) = max(1,kappa)`, hence `sigma_fixed(kappa) < 2` iff `kappa < 2`. The exact increment-birth `eta` window is `(0,1)` for `0 <= kappa <= 1`, and `(0,2-kappa]` if the net log power is `<= 0` (otherwise `(0,2-kappa)`) for `1 < kappa < 2`. Explicit choices: `eta = 1/2` for `kappa <= 1`, `eta = (2-kappa)/2` for `1 < kappa < 2`. Removing only the first-order `d_C=6` channel is power-neutral because first-order channels exist in every even dimension `d >= 6`; the scalar Ward/F3 and scalar reconstruction chain therefore survives fixed `{0,4,5}` subtraction throughout `kappa < 2`. All actual 4D SU(2) Wilson inputs (`(I2)`, clustering/gap input, extended OPE with exact coincident subtraction, finite floor, Ward/F3 as a Wilson theorem, scalar/frame Euclidean covariance, Wightman reconstruction, mass gap) remain open.

## 5. Reproducibility

An accompanying deterministic pure-Python standard-library script verifies all finite statements: 384-element character norms, explicit contact/commutant bases and ranks, the branch dimension/codimension table, the separating witness, corrected minimal cuts by exhaustive subset enumeration, and the exact `Q_j` exponent bounds on an `L=16` rational grid. Its output is `TOTAL PASS=100 FAIL=0` (optional source locators for the quoted Smith manuscript lines are checked when the TeX tree is present). Credit: the contact count and `7`-dimensional gap were first computed by earlier campaign threads; this note adds the explicit stratified basis proof, the branch-dependent codimensions `7,4,3,0`, the separation witness, the corrected frame cut sets, and the order-corrected channel window.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
