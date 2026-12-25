# Continuous critical-point support floor and complex constant-link critical strata for 4D Wilson action

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All results are finite 4D lattice statements over `SU(2)` or `SL(2,C)`. No actual 4D continuum Wilson existence, mass-gap, `(H2)`, `O4c`, or mass-gap routeI theorem is claimed.

## Main results

1. **Continuous-criticality support floor (`PROVED`, exhaustive computer-assisted certificate).** Let `U` be a critical point of the 4D Wilson action `A(U)=Σ_P(1−½tr U_P)` over `SU(2)` or `SL(2,C)` on a 4D torus with all side lengths `≥3`, and let `S={P: U_P∉{+I,−I}}` be its noncentral-plaquette set. Then:
   - **(C, cube-boundary):** every 3-cube meets `S` in `0` or `≥2` faces;
   - **(L, link-gradient):** every link meets `S` in `0` or `≥2` plaquettes.
   An exhaustive pruned back-tracking certificate proves no nonempty set of plaquettes of weight `≤24` satisfies both (C) and (L), in the local `Z^4` lift and on periodic tori of sides `L=3,4,5,8`. Hence every such continuous `SU(2)` or `SL(2,C)` critical point with noncentral curvature on the checked all-side-`≥3` tori has **at least 25 noncentral plaquettes**. This strengthens the cube-only support bound `5` to a critical-point support floor valid for continuous and complex groups.
2. **Complex constant-link three-active-link sector (`PROVED` unramified branch; displayed ramified strata `PROVED`).** For constant links `g_1,g_2,g_3∈SL(2,C)`, `g_4=I`, with `x=tr g_1,y=tr g_2,z=tr g_3,a=tr g_1g_2,b=tr g_1g_3,c=tr g_2g_3,d=tr g_1g_2g_3`, the Fricke identity
   `R:=d²−Td+P=0`, `T=az+by+cx−xyz`, `P=x²+y²+z²+a²+b²+c²−xya−xzb−yzc+abc−4`
   gives the critical equations `f_u=λR_u`, `R=0`, `λR_d=0`, where `f=6−½[(x²+y²+a²−xya)+(x²+z²+b²−xzb)+(y²+z²+c²−yzc)]` is the per-site action.
   - Unramified branch (`R_d≠0`, `λ=0`): complete solution over `C` has critical values `f∈{6,0,−2}`. The value `f=−2` has the explicit witness in `SL(2,C)` with entries in `Q(√2)`: `g_1=diag(1+√2,√2−1)`, `g_2=[[√2,1],[1,√2]]`, `g_3=[[0,1],[−1,0]]` (traces `2√2,2√2,0,4,0,0`).
   - Ramified branch (`R_d=0`): exact displayed critical strata are `(±2,0,0;0,0,0)` (`f=2, λ=−1`), `(0,0,0;±2,0,0)` (`f=4, λ=−1/2`), and `x=y=z=0`, `a,b,c∈{±1}`, `abc=1` (`f=9/2, λ=−1/3`). A 3000-start complex Newton census finds no other ramified critical values; completeness of this ramified classification is `OPEN` (so full three-active-link exclusion is `PROVED-CONDITIONAL`).
   - On every torus of volume `V=∏L_i>1`, every listed value gives `V f≠2` (all nonzero `2f` are integers `≥1`, so `V f=2` would require `V≤4`).

## Proofs and verification

- **Cube condition:** the ordered product of six face holonomies around any 3-cube equals `I`; five central `±I` faces force the sixth to be `±I`.
- **Link condition:** at a link, the derivative of `tr U_P` is `tr(XU_P)`; it vanishes for all traceless `X` iff `U_P=±I`. A critical point cannot have exactly one nonzero incident derivative.
- **Exhaustive support search:** every valid support contains a seed plaquette (translation/rotation). Back-tracking fixes a constraint with multiplicity one and branches on its five unselected containing plaquettes; a disjoint-candidate-set lower bound is soundly pruned. Local `maxw=24`: `found 0`, `5,749,521` nodes, `4,599,617` pruned; periodic `L=3,4,5,8` `maxw=24`: `found 0`. The explicit full-plane support on `3^4` has `81≥25` noncentral plaquettes and satisfies (C),(L); removing one plaquette creates a deficient link/cube.
- **Trace and matrix checks:** exact rational Fricke identity on 30 random `SL(2,C)` triples; exact verification of the unramified equations/values, the displayed ramified critical strata, and direct commutator action `−2` for the explicit `Q(√2)` witness. The reproducible check script reports `33 PASS / 0 FAIL`.

## Scope and open items

The support floor `25` is a sparse-support obstruction only: in continuous groups a noncentral contribution can be arbitrarily small, so it does not by itself exclude action `2`; on anisotropic tori abelian flux can have action below `2`. Four-active-link complex constant links, nonconstant complex `SL(2,C)` saddles, completeness of the ramified three-active-link locus, atypical values at infinity, nonlinear `(H2)` convolution collisions, and all actual 4D continuum Wilson `(H2)`/mass-gap statements remain `OPEN`. The listed constant-link critical values exclude action `2` for `V>1`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
