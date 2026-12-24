# Crossing-Mode Audit and Exact Repair of the Layered Local Poincaré Rate

## Summary card

- **Scope:** finite-group, constrained pure-link layered sign-character models (full-support latent-`τ` law with `g=χ` a nontrivial sign homomorphism); exact operator algebra and rational arithmetic. These are model-class results, **not** actual finite-`β` 4D `SU(2)` Wilson theorems.
- **Labels:** exact posterior formula, crossing-mode orthogonality, and repaired `BP_loc` rate = `PROVED`; inherited `m^4` phase bound / `15/16` rate = `COUNTEREXAMPLE` (confirmed); actual-Wilson `BP_loc`, `(H1)`, `(H2)`, coherence, fibre margin, SDPI, mass-gap route/II and mass gap = `OPEN`.
- **One-line result:** the odd-line posterior correction to the layered phase-selection lemma is audited for arbitrary crossing exterior support; no crossing-mode blow-up occurs, and the withdrawn `1−m^4` rate is replaced by the proved exact rate `1−m² tanh²(K_s atanh m)` (at legal geometry just above `3/4`, still far below `15/16`).

## 1. Setting and the inherited erratum

Let `G` be a finite group with a nontrivial homomorphism `χ:G→{±1}`. Fix `b=2^k≥2`, `n0≥2`, even `L0≥2n0+4`, `M=bL0`, `n'=bn0`, `0<m<1`. On the 4D torus `Λ_M^4`: on each time slice `t`, draw `τ_t∈{±1}` uniformly; conditional on `τ_t`, line holonomies `σ_y∈G` are independent with density `(1+τ_t m χ(σ_y))/|G|`; conditional on `σ_y`, the `M` links of each direction-1 line `ℓ_{y,t}` are i.i.d. Haar subject to product `σ_y`; temporal links are Haar; time slices are independent. Call the law `µ`.

For a cube `V_x` of side `n'`, `P_x` is conditional expectation given links outside `V_x`, `E_{n'}(f)=n'^{-4}∑_x µ|f−P_x f|²`, and `BP_loc(n',ϖ)` is `E_{n'}(f)≥ϖ Var_µ(f)` for every local real gauge-invariant `f` supported in a box `B` of side `≤M/2`. A cube meets `n'^3` direction-1 lines (through `n'` time slices, `n'^2` lines per slice); each hit slice has `K_s=M²−n'^2` non-hit direction-1 lines. Legal geometry gives `K_s≥240`, with equality at `(b,n0,L0,M,n')=(2,2,8,16,4)`.

The earlier layered phase-selection lemma claimed `P_xφ=0` for odd matched-line sets `T` and `||P_xφ||²=m^{2|T|}≤m^4`. That is false: for odd `|T|` the exterior latent posterior
\[
\delta_t=\frac{O_t}{E_t}=\mathbb E[\tau_t\mid\{\chi(\sigma_\ell)\}_{\ell\text{ non-hit in slice }t}],
\quad E_t=\sum_{S\text{ even}}m^{|S|}\prod_{\ell\in S}\chi(\sigma_\ell),\quad O_t=\sum_{S\text{ odd}}m^{|S|}\prod_{\ell\in S}\chi(\sigma_\ell)
\]
multiplies the matched term. In the two-line toy `m=1/2,K=2`, `m²E[δ²]=1/10>1/16=m^4`, so `BP_loc(n',1−m^4)` (`15/16` at `m=1/2`) is withdrawn. It remained open whether crossing exterior support (where `δ` correlates with non-hit-line modes outside the cube) enlarges the per-cube norm beyond `m²`.

## 2. Exact posterior form for arbitrary crossing modes (`PROVED`)

Fix a cube `V_x` and a product-Haar/Peter-Weyl basis mode `φ=φ_in φ_out` on a local box `B` of side `≤M/2` (`φ_out` supported on exterior links). Let `H_t` be the `n'^2` hit lines of `V_x` in slice `t`. Then:

1. `P_xφ=φ` if the support `A` misses `V_x`.
2. `P_xφ=0` unless in every hit slice `t`, `A∩V_x` is a union of the full `n'`-link inside segments of a set `T_t⊆H_t` of lines, all carrying `χ`, with no other inside link in `A`; put `T=⋃_tT_t`.
3. In the matched case,
\[
P_x\phi=m^{|T|}\,\chi(D_T)\Big(\prod_{t:\,|T_t|\text{ odd}}\delta_t\Big)\,\phi_{\rm out},
\qquad
\|P_x\phi\|_µ^2=m^{2|T|}\,\mathbb E_µ\Big[\Big(\prod_{t:\,|T_t|\text{ odd}}\delta_t^2\Big)|\phi_{\rm out}|^2\Big],
\]
where `D_T` is the product of `χ` over all exterior links of lines in `T`.

*Proof.* Given exterior links, the inside density in a hit slice is proportional to `ρ_t(U_in)=∑_{S even}m^{|S|}∏_{ℓ∈S}χ(P_ℓD_ℓ)`, with `P_ℓ` the product of the `n'` inside links and `D_ℓ` the exterior product. Integrating over inside links against `φ_in` forces each hit line either to carry no inside `χ` or to carry `χ` on all `n'` inside links (Haar orthogonality; a proper nonempty subset integrates to `0`). Thus only matched `T_t` survive; in slice `t` the even-subset sum restricts to `S∩H_t=T_t`. The remaining sum over non-hit lines is `E_t` if `|T_t|` is even and `O_t=E_tδ_t` if `|T_t|` is odd. Dividing by the normalizing exterior factor `∏_tE_t` yields (3); the arbitrary exterior factor `φ_out` passes through. ∎

For `K=K_s` non-hit lines in a slice, the sign products have marginal `P(σ_1,…,σ_K)=2^{-K}·½[∏(1+mσ_i)+∏(1−mσ_i)]`, and
\[
\delta_K=\tanh\Big(\operatorname{atanh}(m)\sum_{i=1}^K\chi(\sigma_i)\Big),\qquad
|\delta_K|\le d_{\max}(K,m):=\tanh(K\operatorname{atanh}m)=\frac{(1+m)^K-(1-m)^K}{(1+m)^K+(1-m)^K}.
\]
Moreover `e_K:=E_µ[δ_K²]` is nondecreasing in `K` (martingale total-variance identity), `e_1=m²`, and grouping by the number `r` of minus signs gives the exact rational sum
\[
e_K=2^{-(K+1)}\sum_{r=0}^K\binom{K}{r}\frac{(A_r-B_r)^2}{A_r+B_r},
\qquad A_r=(1+m)^{K-r}(1-m)^r,\quad B_r=(1-m)^{K-r}(1+m)^r.
\]

## 3. Orthogonality across matched line sets (`PROVED`)

For a nonempty matched set `T` across the hit slices and an arbitrary exterior function `g` supported in `B\V_x`, put `R(T)={t:|T_t| odd}`. With `φ_{in,T}=∏_t∏_{ℓ∈T_t}χ(P_ℓ)` (modulus `1`),
\[
\|P_x(\phi_{{\rm in},T}g)\|_µ^2=m^{2|T|}\,\mathbb E_µ\Big[\Big(\prod_{t\in R(T)}\delta_t^2\Big)|g|^2\Big]\le m^{2|T|}d_{\max}^{2|R(T)|}\,\|\phi_{{\rm in},T}g\|_µ^2.
\]
For `T≠T'` and arbitrary `g_T,g_{T'}` supported in `B\V_x`,
\[
\langle P_x(\phi_{{\rm in},T}g_T),\,P_x(\phi_{{\rm in},T'}g_{T'})\rangle_µ=0.
\]
*Proof.* Pick `ℓ∈T△T'` in some slice. The product of the two images contains `χ(D_ℓ)` over the full exterior segment of `ℓ`, of length `M−n'>M/2` (since `n'<M/2`). Both `g_T,g_{T'}` depend only on links in `B` (side `≤M/2`), so on `ℓ` they see a proper subset `A` of that exterior segment. Exterior links on hit lines are i.i.d. product Haar, independent of the non-hit lines and of `δ_t`. Writing `D_ℓ=A∪A^c` with `A^c≠∅`, `E[χ(A^c)]=0` conditionally on all other variables, so the inner product vanishes. This covers arbitrary crossing exterior functions, not only basis monomials. ∎

## 4. Repaired local Poincaré inequality (`PROVED`)

**Theorem.** For every local real `f` supported in a box `B` of side `≤M/2` (gauge invariance not required),
\[
E_{n'}(f)\ge (1-c_*)\operatorname{Var}_µ(f),\qquad c_*=m^2d_{\max}(K_s,m)^2\ge m^4.
\]
Hence `BP_loc(n',ϖ_sup)` holds with `ϖ_sup=1−m²tanh²(K_s atanh m)`. Since `m≤d_max<1`, `1−m²<ϖ_sup≤1−m^4`. At `m=1/2` and `K_s=240`,
\[
\varpi_{\rm sup}=1-\frac14\Big(\frac{3^{240}-1}{3^{240}+1}\Big)^2
=\frac34+\frac{3^{240}}{(3^{240}+1)^2},
\]
exactly rational, exceeding `3/4` by `3.096698…×10^{−115}` and strictly below `15/16`.

*Proof.* Expand `f` in the product-Haar/Peter-Weyl basis of `B`; it is orthonormal under `µ` because `B` meets every direction-1 line in a proper subset. For a fixed cube `V_x`, split modes into `f_out^x` (support misses `V_x`; `P_x f_out=f_out`), `f_in^x=∑_{T≠∅}φ_{in,T}g_T` (matched; `P_x` given above), and `f_kill^x` (meets `V_x` but not matched; `P_x f_kill=0`). Since `P_x` is an orthogonal projection and `f_kill^x` is orthogonal to exterior-measurable functions,
`||f−P_x f||²=||f_in^x||²−||P_x f_in^x||²`.
By the orthogonality theorem and the fixed-`T` bound,
`||P_x f_in^x||²=∑_T||P_x(φ_{in,T}g_T)||²≤c_*∑_T||φ_{in,T}g_T||²=c_*||f_in^x||²`,
because `|T|=1` has `|R(T)|=1` and coefficient `m²d_max²=c_*`, while `|T|≥2` gives `m^{2|T|}d_max^{2|R|}≤m^{2|T|}≤m^4≤c_*`. Thus `||f−P_x f||²≥(1−c_*)||f_in^x||²`.

Summing over cube translates: every nonempty basis support meets at least one cube, and every fixed link lies in exactly `n'^4` cubes, so
\[
\sum_x\|f_{\rm in}^x\|^2=\sum_\phi|c_\phi|^2\,\#\{x:A_\phi\cap V_x\ne\varnothing\}\ge n'^4\sum_\phi|c_\phi|^2=n'^4\operatorname{Var}_µ(f).
\]
Averaging gives `E_{n'}(f)≥(1−c_*)Var_µ(f)`; the equivalent contraction form follows from `⟨f,(I−K)f⟩=(n'^4/M^4)E_{n'}(f)` and the spectral theorem. ∎

**Exact χ-sector constant.** If `f` is a superposition of `χ`-link characters (`|φ|=1` pointwise), then for a single-line matched mode in one slice (`|T|=1`, arbitrary exterior `χ`-support) `||P_xφ||²=m²e_K` exactly, independent of the exterior support. Exact values at `m=1/2`: `K=1: 1/16`; `K=2: 1/10`; `K=3: 29/224`; `K=4: 31/205`; `K=6: 5471/29930`. At `K=240`, `e_240=0.99999999999999985272459604575…`, so the per-mode rate is `1−¼e_240≈0.75000000000000003682`. This per-cube value cannot be lowered for χ-sector matched modes; global sharpness of the averaged `BP_loc` supremum over all local `f` is not claimed.

## 5. Consequences and scope

- The earlier `15/16` rate stays withdrawn; the erratum witnesses `1/10>1/16`, `31/205`, `5471/29930`, `29/224` are reproduced independently.
- The sign-character forward separator is restored at the repaired rate: `E+FVC+(H1)+RP/rank-one transfer+BP_loc(n',ϖ_sup)` does not imply `(H2)_diag` in the constrained pure-link layered class; the split constant `C_A≥(9/16)m²L0/n0` is independent of the phase rule. A deterministic common-mode layered model independently gives the maximal `BP_loc(n',1)` with `C_A=∞`.
- **Not changed:** actual finite-`β` 4D `SU(2)` Wilson `BP_loc`, `(H1)`, `(H2)`, `E/FVC`, coherence, fibre margin, SDPI Gram bounds, mass-gap route/II and mass gap remain `OPEN`.
- **Verification:** a deterministic pure-Python 3 standard-library script (287 checks, 0 failures) reproduces the exact rational values, the closed-sum identity against exhaustive enumeration for `K≤6`, the legal-geometry minimum `K_s=240`, the exact `K=240` rational rate, a 100-digit Decimal evaluation of `e_240`, and a `Z_2` toy operator audit of the crossing-mode formula and orthogonality.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
