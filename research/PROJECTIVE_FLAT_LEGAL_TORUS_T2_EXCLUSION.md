# Legal-torus exclusion of action 2 in the projective-flat sector, sharp action floors, and explicit noncentral-link saddles

**Scope:** Exact finite 4D lattice gauge theory on a torus `Λ=(Z/L_0)×…×(Z/L_3)` over `SU(2)` or its complexification `SL(2,C)`. No actual continuum `SU(2)` Wilson existence, `(H2)`, or mass-gap statement is claimed.

## Integrator card

- **Claims.**
  1. **Projective-flat (central-plaquette) classification.** On every 4D torus with all `L_i≥2`, any connection `U` whose plaquette holonomies all lie in the centre `{+I,-I}` (over `SU(2)` or `SL(2,C)`) is a critical point of the Wilson action `A(U)=Σ_P(1-½ tr U_P)`, satisfies `A(U)=2·wt(z)` for a Z2 2-cocycle `z` of negative plaquettes, and has `A(U)≠2`. Hence `2∉V_crit` throughout this real and complex sector on every legal `L≥8` torus.
  2. **Sharp action floors.** On `L^4`, `L≥3`: every nonzero Z2 2-cocycle has weight `≥6` (link-star coboundary attains 6; weights 2-5 are impossible), and every nonzero cohomology class in `H²(T^4;Z2)` has weight `≥L²` (wrapping cocycle `c_{μν}` attains `L²`). Therefore in the projective-flat sector on `L=8`: action values are `0` or `≥12`, the positive floor `12` is attained, and a nonzero Z2 cohomology class forces action `≥2L²=128`.
  3. **Explicit noncentral-link real critical points of action 12.** For every `L≥3`, `U_μ(x)=s_μ(x)g_μ` with `g_1=iσ_3`, `g_2=diag((3+4i)/5,(3-4i)/5)`, `g_3=g_4=I` and `s` the single-link `-1` cochain at any link is a real unitary critical point with all plaquettes `±I`, exactly the six `-I` plaquettes forming the link star of that link, action `12`, and `2L^4` noncentral links (trace `6/5` is a gauge-invariant witness that it is not gauge-equivalent to any all-central-link configuration).
  4. **Boundary sharpness.** On degenerate `(2,2,1,1)` a central-plaquette saddle has one `-I` plaquette and action `2` (its lift to `(2,2,L_3,L_4)` has action `2L_3L_4`: `18` at `(2,2,3,3)`, `128` at `(2,2,8,8)`); on `(1,1,1,1)` constant links `iσ_1,iσ_3,I,I` have one `-I` plaquette and action `2`. Thus the all-sides-`≥2` hypothesis is sharp.
- **Open scope.** General real critical points with noncentral plaquette curvature, non-projective-flat complex saddles, nonlinear `t=2` convolution/zero coincidences, zero-mode/log separation, and all actual 4D continuum `SU(2)` Wilson targets remain open.
- **One-line summary.** A cohomological classification proves the Wilson action is never 2 on a legal 4D torus in the entire projective-flat/central-curvature sector (real or complex), gives sharp action floors 12 and 2L², and constructs explicit noncentral-link real critical points at action 12.

## 1. Projective-flat sector

Let `z_P=1` if `U_P=-I` and `0` if `U_P=+I`. The ordered product of the six face holonomies around any 3-cube telescopes to `I`; since every face holonomy is central, the product is the product of the six signs, so `z` is a Z2 2-cocycle. Every link variation preserves this condition and gives zero first derivative: if a face word is written `A U B=±I`, then `BA=±U^{-1}` and `d tr(AUB)[X]=±tr X=0` for traceless `X`. Since `1-½ tr(+I)=0` and `1-½ tr(-I)=2`, `A(U)=2·wt(z)` (real, nonnegative, even, also over `SL(2,C)`).

A single marked plaquette is never a cocycle when every `L_i≥2`: choose a transverse direction and the 3-cube containing that face; its opposite face is distinct, so exactly one of the six faces is marked. Since `A=2` requires `wt(z)=1`, `A(U)≠2`. All flat torons (real or complex, arbitrary commuting holonomy), all link-star Z2 twists, and all central-plaquette lifts of the 2D `L=2` action-2 saddle are covered.

## 2. Z2 cocycle weight floors

For plane `μν` and transverse coordinates, let `λ_{μν}(z)` be the parity of the sum of `z` over the `L²` plaquettes of that slice. Summing cube equations over 3-torus slabs shows `λ_{μν}` is independent of transverse coordinates; it vanishes on coboundaries, and the dual wrapping cocycles `c_{μν}` (base coordinates `x_μ=x_ν=0`, transverse arbitrary) satisfy `wt(c_{μν})=L²` and `λ_{ρσ}(c_{μν})=δ_{μν,ρσ}`. Since `dim H²(T^4;Z2)=6`, the six `λ` form a basis of `(H²)*`. Hence a cocycle with all `λ=0` is a coboundary; otherwise some `λ=1`, and every one of the `L²` disjoint slices in that plane contains at least one marked plaquette, so `wt(z)≥L²`.

For weights: for a marked face `P`, the four cubes containing `P` each need another marked face, and any other face shares at most one cube with `P`; hence `wt≥5`. If `wt=5`, the support is `P` plus one companion from each of the four cubes containing `P` (`5^4=625` choices); exhaustive enumeration at `L=3` and `L=4` finds no cocycle (the incidence is local and identical for all `L≥3`). The link star `δ(δ_e)` is a cocycle of weight 6. On `L=2`, exhaustive GF(2) search shows the first nonzero cocycle weight is 4 (wrapping cocycle).

Consequently, on legal `L=8`: `wt=0` gives `A=0`; nonzero coboundaries have `wt≥6` and `A≥12` (attained); nonzero `H²` classes have `wt≥L²=64` and `A≥128`.

## 3. Explicit noncentral-link critical points at action 12

With `s` equal to `-1` on one link `e_0` and `+1` elsewhere, and diagonal commuting `g_1=iσ_3`, `g_2=diag((3+4i)/5,(3-4i)/5)`, `g_3=g_4=I`, all `U_μ(x)=s_μ(x)g_μ` satisfy `U_P=(δs)_P I∈{±I}` with `-I` exactly on the six plaquettes containing `e_0`. Therefore `U` is an exact real critical point with action `12`; the link trace `6/5∉{±2}` shows it is not gauge-equivalent to any all-central configuration (gauge transformations preserve link traces), and exactly `2L^4` links are noncentral. This is a new lower entry in the real noncentral-link critical spectrum on legal tori, below previously known noncentral examples at `128` (shape lift) and `8192` (constant links); the action-2 exclusion nevertheless holds because the projective-flat cocycle floor is `12`.

## 4. Reproducibility

A deterministic pure-Python standard-library check script verifies: `dim H²=6` on `L=2,3,4`; all link stars are cocycles; `λ` vanishes on coboundaries; `λ(c)` is the identity matrix; slice constancy on random cocycles; no weight-1 cocycle; local `5^4` exhaustion finds no weight-5 cocycle on `L=3,4`; `L=2` exhaustive weight 1-3 none and weight-4 exists; the explicit action-12 configuration on `L=3,8` has all plaquettes `±I` with exactly the six defect link-star `-I` plaquettes and `2L^4` noncentral links; and the boundary actions `2, 18, 128, 2` on `(2,2,1,1)`, `(2,2,3,3)`, `(2,2,8,8)`, `(1,1,1,1)` respectively. Result: 76 PASS, 0 FAIL, exit 0.

**Credits/context.** Builds on prior finite-torus exclusions for all-central links, constant links, constant abelian flux, 2D U(1) lifts and the non-legal `(2,2,1,1)` saddle, and on the exact `L=1` constant-link spectrum. New here: the projective-flat classification over `SU(2)` and `SL(2,C)`, the slice-functional cohomology proof, exact cocycle weight floors, the explicit action-12 noncentral-link critical family, and the exact checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
