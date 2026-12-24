# report - Nonabelian full-support layered separator for `SC-W` and exact finite-group certificates

**Slot:** report (Campaign C22, Bridge/Consumer B2). **Wave:** report.
**Labels:** `PROVED` (finite-dimensional/class theorem), `COUNTEREXAMPLE` (in the explicitly stated constrained pure-link class), `OPEN` (actual 4D SU(2) Wilson and `BP_loc` in this model).

---

## 0. Verdict at a glance

1. **New theorem (`PROVED`; `COUNTEREXAMPLE` in the full-support pure-link gauge class).** report proved the full-support, positive-density, locally-Haar forward separator `E+FVC+(H1)+RP ⇏ (H2)_diag` for every finite **abelian** group. We extend it to **every finite group `G` with `|G|≥2`, including nonabelian `Q_8`, `S_3`, `2T ⊂ SU(2)`, and arbitrary finite `G`**. For every admissible geometry (`b=2^k≥2`, `n_0≥2`, even `L_0≥2n_0+4`, `M=bL_0`, `n'=bn_0`) and every `m∈(0,1)`, there is a pure-link, gauge-invariant, reflection-positive layered `G`-measure with:
   - full support and positive density relative to product Haar,
   \[
   (1-m)^{|S|}\le \frac{d\mu_{\rm sp}}{dU_{\rm Haar}}\le(1+m)^{|S|},\qquad |S|=(1-b^{-2})M^2;
   \]
   - exact product-Haar marginal on every link set missing at least one link from every non-path direction-1 line (in particular every contractible box of side `<M`);
   - exact `E` and FVC with rank-one temporal transfer (`D=0`, `θ_i≡0`);
   - coarse `(H1)` `BP(n_0,1)` because the block pushforward is product Haar;
   - failure of the composite split with the exact lower bound
   \[
   \boxed{\ C_A\ \ge\ (1-b^{-2})^2\,m^2 v\,{L_0}/{n_0}\ }
   \tag{0.1}
   \]
   for every nonconstant real central class function `x:G→[-1,1]` with `E_Haar x=0`, `v=E_Haar x^2>0` (one may take `x=Re χ/χ(e)` for a nontrivial irreducible character). Along diagonal towers `L_{0,k}=2^k`, `b_k=2^k`, the composite constant `C_AΓ` diverges, so `(H2)_diag` fails.
2. **Exact group constants (`PROVED`/certified).** `Q_8` (sign character): `v=1`, one-step `b=2,m=1/2` bound `C_A≥9L_0/(64n_0)` (same constant as the abelian `Z_2` case). `S_3` (sign): `v=1`. `2T` (order-3 character real part, values `1` on 8 elements and `-1/2` on 16): `v=1/2`, bound `C_A≥9L_0/(128n_0)`. All exact moments, densities and counts are reproduced in `checks.py`.
3. **Not proved / not claimed.** `BP_loc` for this full-support layered model remains **OPEN** (our test `f_4` is a global winding-line average, not a Def.-83 local function). Actual 4D SU(2) Wilson bridges `SC-W` and `FT-W` remain **OPEN**; the present model has no temporal plaquettes and a nonlocal spatial line law, so it is not a finite-`β` Wilson Gibbs measure. The `(H1)+(H2)_diag+BP_loc ⇒ E` cell remains **OPEN**.

---

## 1. Construction for every finite group `G`

Let `G` be finite, `q=|G|≥2`. Choose a nonconstant real **central** class function `x:G→[-1,1]` with `E_Haar x=0`; set
\[
v:=\mathbb E_{\rm Haar}[x(g)^2]>0.
\tag{1.1}
\]
Existence: for any nontrivial irreducible character `χ`, `x(g)=Re χ(g)/χ(e)` is central, has mean zero, `|x|≤1`, and `x(e)=1` so `v>0`.

Fix `b=2^k≥2`, even `L_0≥2n_0+4`, `n_0≥2`, `M=bL_0`, `n'=bn_0`, and `0<m<1`. On the 3D spatial torus `Λ_M^3` (link directions `1,2,3`), let
\[
S:=\{(y_2,y_3)\in(\mathbb Z_M)^2:\ (y_2,y_3)\notin (b\mathbb Z_{L_0})^2\},\qquad |S|=M^2-L_0^2=(1-b^{-2})M^2\ge\tfrac34M^2,
\tag{1.2}
\]
and let `ℓ_y` be the direction-1 winding line with transverse coordinates `(y_2,y_3)`. These are exactly the non-path direction-1 lines of the straight-path block map `c_b`.

**Latent class law.** Draw `Z∈{+1,-1}` uniformly. Given `Z=z`, independently for `y∈S` draw `σ_y∈G` with
\[
p_z(\sigma):=\frac1q\bigl(1+z\,m\,x(\sigma)\bigr).
\tag{1.3}
\]
Because `x` is a class function and `|mx(σ)|<1`, each `p_z` is a positive conjugation-invariant probability density relative to Haar (uniform counting).

**Spatial slice `μ_sp`.** Given `σ=(σ_y)`, condition the `M` link variables on each line `ℓ_y` to have ordered product `σ_y` (for example, take `M-1` links iid Haar and set the last to the required product), independently across `y`; all other spatial links are iid Haar independent of everything. This makes sense for nonabelian `G`: product order is fixed along the oriented line.

**4D layered law.** On `Λ_M^4` (direction 0 = time), take temporal links iid Haar and take the spatial links on each time slice as independent copies of `μ_sp`, with no temporal plaquette weight. This is the same layering device as report/283/284 and report.

---

## 2. Theorem and proof

### Theorem 2.1 (`PROVED`, all finite `G`)

For every finite `G` with `|G|≥2` and every admissible `(b,L_0,n_0,m,x)` as above:

1. **Full support and density.** `μ_sp` is gauge invariant and, relative to product Haar on the spatial links,
   \[
   \frac{d\mu_{\rm sp}}{dU_{\rm Haar}}(U)
   =\frac12\left[\prod_{y\in S}\bigl(1+m x(\sigma_y(U))\bigr)
                    +\prod_{y\in S}\bigl(1-m x(\sigma_y(U))\bigr)\right],
   \tag{2.1}
   \]
   so `(1-m)^{|S|}≤dμ_sp/dU_Haar≤(1+m)^{|S|}`. The 4D law `μ` therefore has full support and the same positive spatial density (times 1 for temporal Haar).
2. **Exact local product-Haar marginals.** If a set of spatial links intersects every non-path line `ℓ_y` in a proper subset, its `μ_sp`-marginal is exactly product Haar (and independent of `Z`, `σ`). In particular every contractible box of side `<M` is product Haar.
3. **Coarse pushforward and `(H1)`.** With `c_b` the straight-path block map, `(c_b)_*μ` is product Haar on the coarse 4D torus `Λ_{L_0}^4`; hence coarse `(H1)` `BP(n_0,1)` holds (for every compact gauge group; see §2.2).
4. **Rank-one transfer, `E` and FVC.** The temporal transfer operator is `Tφ=∫φ dμ_sp`, so `T^2=T`, `Tr T=Tr T^2=1`, all excited traces vanish (`θ_i≡0`, `b_i=0`), and `D=16log Z(S)−log Z(2S)=0` on every torus and physical box. Thus `E` and FVC hold exactly; the measure is reflection-positive across every time plane.
5. **Failure of composite split and of `(H2)_diag`.** Let `f_4(U):=|S|^{-1}\sum_{y∈S}x(\sigma_y(U|_{t=0}))` depend on the spatial links at time slice `0`. Then
   \[
   \mathbb E_\mu[f_4\mid c_b]=0,\qquad
   \operatorname{Var}_\mu(f_4)\ge m^2 v^2,\qquad
   E'^{4D}_{n'}(f_4)\le \Bigl(1-\frac1{b^2}\Bigr)^{-2}v\,\frac{n_0}{L_0}.
   \tag{2.2}
   \]
   Consequently every composite split `S(n',n_0;C_A,C_B)` for `(μ,c_b)` satisfies (0.1):
   \[
   C_A\ \ge\ \Bigl(1-\frac1{b^2}\Bigr)^2 m^2 v\,\frac{L_0}{n_0}.
   \tag{2.3}
   \]
   Along any dyadic diagonal family with `b_k=2^k`, `L_{0,k}=2^k` even and `≥2n_0+4`, the composition lemma (report Lemma 2.1) gives `C_AΓ≥(1-2^{-2k})²m²v L_{0,k}/n_0→∞`, so no finite uniform `(C_A,Γ)` satisfy `(H2)_diag`. Hence
   \[
   \boxed{\ E+\mathrm{FVC}+(H1)+\mathrm{RP/rank\text{-}one\ transfer}
   \not\Rightarrow (H2)_{\rm diag}\ }
   \tag{2.4}
   \]
   in a full-support, positive-density, locally-Haar pure-link class for **every finite `G`**, including nonabelian `Q_8, S_3, 2T`.
6. **Scope on `BP_loc`.** No assertion is made about `BP_loc` for this measure. The test function `f_4` is a global line-holonomy average, not a local function in Def. 83; whether `BP_loc` holds or fails for these full-support layered measures remains **OPEN**.

*Proof.*
**(1) Density/gauge invariance.** Conditional on `σ`, the `M` links on each line are uniform on tuples with product `σ_y`, an event of product-Haar probability `1/q`; thus their density relative to unrestricted Haar on that line is `q·1{σ_y(U)=σ_y}`. On the full spatial configuration the density is `q^{|S|}P(σ(U))`, where, with `p_z` from (1.3),
\[
P(\sigma)=\frac12\Bigl(\prod_{y\in S}p_+(\sigma_y)+\prod_{y\in S}p_-(\sigma_y)\Bigr)
=\frac{1}{2q^{|S|}}\Bigl[\prod_{y}(1+m x(\sigma_y))+\prod_{y}(1-m x(\sigma_y))\Bigr].
\]
Multiplying by `q^{|S|}` gives (2.1). Since `|x|≤1`, each factor lies in `[1-m,1+m]`, proving the bounds. A gauge transformation acts on each line product by conjugation with its basepoint group element; `x` is central, so `P(σ)` is invariant under independent conjugations of the `σ_y`. Conditional on `σ`, the uniform tuple law with product `σ_y` is invariant under link gauge transformations (which conjugate the product consistently). Hence `μ_sp`, and therefore `μ`, is gauge invariant.

**(2) Proper-subset marginals.** On a line, if a subset `A` of the `M` links is proper, then for fixed `σ_y` and fixed configuration of `A`, the number of completions of the complementary `M−|A|` links with total product `σ_y` is `q^{M−|A|−1}`, independent of the `A`-configuration and of `σ_y`. Thus the marginal on `A` is product Haar and independent of `σ_y`. Given `Z`, the `σ_y` are independent and the proper-subset links are independent of `σ_y`, so across lines the marginal is product Haar independent of `Z`, hence independent of everything. A box of side `<M` intersects each direction-1 line in `<M` links (and other links are already Haar), giving the claim.

**(3) Coarse pushforward.** All straight-path links are disjoint from the non-path lines `{ℓ_y}` (by definition of the non-path direction-1 lines) and are iid Haar by construction (spatial path links, all direction-2/3 links, and temporal links). Disjoint path products of iid Haar links are independent Haar on the coarse torus, so `(c_b)_*μ` is product Haar in 4D. For product Haar on links, let `(φ_A)` be an orthonormal product basis of `L^2(G^E)` with each factor either `1` or a mean-zero function on one link. Then `P_xφ_A=0` whenever `A` meets the cube `V_x`, and `P_xφ_A=φ_A` otherwise. Every fixed link lies in exactly `n_0^4` cube translates, so for every nonempty `A` the number of cubes meeting `A` is at least `n_0^4`. Therefore
\[
E_{n_0}(f)=\sum_{A\ne\emptyset}\langle f,\phi_A\rangle^2\,\frac{\#\{x:V_x\cap A\ne\emptyset\}}{n_0^4}\ge\sum_{A\ne\emptyset}|\langle f,\phi_A\rangle|^2=\operatorname{Var}(f),
\]
which is `BP(n_0,1)` (also v7 Prop. 103(i), valid for all compact groups).

**(4) Transfer and `E`.** With temporal links Haar and spatial slices iid `μ_sp`, the normalized transfer operator is the rank-one projection `Tφ=∫φ dμ_sp`; hence `T^2=T`, `Tr T=Tr T^2=1`, all excited traces vanish, and `D=16log1−log1=0`; reflection positivity follows from product slicing across time planes (as in report §2.4 / report Lemma A.3).

**(5) Split lower bound.** The block map `c_b` uses only path links and temporal links; all of these are independent of the non-path line links and `σ` at slice `0`, even though spatial path links based at time `0` share the slice. Hence `E[f_4|c_b]=E f_4=0`, so `Var(f_4|c_b)=Var(f_4)`. Also `F_{f_4}=E[f_4|c_b]=0`, so `E^c_{n_0}(F_{f_4})=0`.
Now compute `Var(f_4)`. Let `x_y:=x(σ_y)`. Since `E[x_y|Z=z]=z m v` and `E[x_y^2]=v`,
\[
\mathbb E[x_y]=0,\qquad \mathbb E[x_y x_{y'}]=\mathbb E_Z[Z^2m^2v^2]=m^2v^2\quad(y\ne y').
\]
Therefore
\[
\operatorname{Var}(f_4)=\frac{v}{|S|}+\Bigl(1-\frac1{|S|}\Bigr)m^2v^2\ge m^2v^2,
\]
because `0≤v≤1`.
For a 3D cube `V_x` of side `n'`, at most `(n')^2` non-path lines meet its transverse `(x_2,x_3)` footprint. If a line does not meet `V_x`, its complete line product is determined by links outside `V_x`, so `P_x x_y=x_y`. For every affected line, `P_x` is an orthogonal projection and `E x_y=0`, so `‖x_y−P_x x_y‖₂≤‖x_y‖₂=√v`. Hence `‖f−P_x f‖₂≤(n')^2√v/|S|`. Averaging over the `M^3` spatial cube anchors,
\[
E^{(3D)}_{n'}(f)\le\frac{M^3}{(n')^3}\Bigl(\frac{(n')^2\sqrt v}{|S|}\Bigr)^2
=\frac{M^3n'v}{|S|^2}
\le \Bigl(1-\frac1{b^2}\Bigr)^{-2}v\,\frac{n'}{M}
=\Bigl(1-\frac1{b^2}\Bigr)^{-2}v\,\frac{n_0}{L_0}.
\]
For the 4D cube form, exactly `n'` time anchors meet the fixed slice `t=0`; conditioning on the complementary 4D cube reduces to conditioning on the complementary 3D spatial cube at slice `0`, so `E'^{4D}_{n'}(f_4)=E^{(3D)}_{n'}(f)`. The composite split gives `Var(f_4)/C_A≤E'^{4D}_{n'}(f_4)`, yielding (2.3). The diagonal divergence and (2.4) follow from the composition lemma quoted in §1. ∎

### Remark 2.2 (why class density and not a shared nonabelian `τ`)

A naive nonabelian analogue using one Haar `τ` shared across lines and noise `ε_y` has product `σ_y=τ ε_y`; it is **not** gauge invariant under independent conjugations at different line basepoints. Our construction (1.3) instead biases each line's **conjugacy class** toward a latent sign `Z` via a central class function, which makes the density invariant under independent conjugations. This is the essential nonabelian repair, recorded so it is not silently lost in any consumer.

---

## 3. Exact finite-group table and certified checks

`checks.py` models `Q_8` and `2T` as explicit finite subgroups of the unit quaternions, `S_3` as permutations, and verifies exact `Fraction` arithmetic:

| `G` (nonabelian, `⊂SU(2)` for first/last) | `|G|` | class function `x` used | values | `v=E x^2` | `m=1/2,b=2` bound (2.3) |
|---|---:|---|---|---:|---|
| `Q_8` | 8 | sign character of `Q_8/[Q_8,Q_8]` | `+1` (4), `-1` (4) | `1` | `9L_0/(64n_0)` |
| `S_3` | 6 | sign character | `+1` (3), `-1` (3) | `1` | `9L_0/(64n_0)` |
| `2T` | 24 | `Re χ_3/1` for order-3 character of `2T/{±1}=A_4→C_3` | `1` (8 elements `±1,±i,±j,±k`), `-1/2` (16 half-quaternions) | `1/2` | `9L_0/(128n_0)` |

`checks.log` records **43 PASS / 0 FAIL**, including:
- exact group closure and inverses for `2T` (24 elements), character homomorphism for `Q_8` and `S_3`, centrality and exact class distribution of `x` on `2T`;
- exact joint normalization and mixed moment `E[x_yx_y']=m²v²=1/4` by exhaustive enumeration for `Q_8` with `|S|=2,3`, and exact `Var(f)` (`5/8` and `1/2`);
- density bounds `(1-m)^4≤density≤(1+m)^4` on sample sign patterns;
- geometry checks `|S|=(1-b^{-2})M²`, `n'^2<|S|` (unaffected line), and the exact constants `9/16` (`Q_8`) and `9/32` (`2T`) at `(b,n_0,L_0)=(2,2,8)`;
- monotone divergence of the composite lower bound along `b_k=2^k`, `L_{0,k}=2^k`, `n_0=2`.

---

## 4. Red-team audit and relation to prior results

1. **Correctness of the nonabelian gauge invariance.** Audited in Remark 2.2: a shared-`τ` construction fails independent gauge conjugations; the latent-`Z`/class-density construction is invariant because `x` is central and the line-product conditional law is gauge covariant. The exact density formula (2.1) is checked by exhaustive enumeration for `Q_8`.
2. **No overclaim to `BP_loc`.** report explicitly left `BP_loc` for the full-support layered measure `OPEN`; our test `f_4` is global and does not settle it. No consumer may upgrade (2.4) to `E+FVC+(H1)+RP+BP_loc ⇏ (H2)_diag`.
3. **No overclaim to actual Wilson.** The model has no temporal plaquettes, uses nonlocal winding-line product weights, and is not a finite-`β` isotropic 4D SU(2) Wilson Gibbs measure. Actual Wilson `SC-W` (`E/FVC ⇒ H2/BP_loc`), `FT-W*` (`(H2)+BP_loc ⇒ E/FVC`), `(H1)+(H2)+BP_loc ⇒ E`, and the Clay mass gap remain **OPEN**.
4. **Constants and quantifiers.** The bound (2.3) depends on `v`; no sharpness of `v` over all class functions is claimed (for `2T`, `v=1/2` may not be maximal). `m` is any fixed `(0,1)`; `b` may depend on tower level, as required for the composite map of a dyadic tower. The dyadic composition lemma requires `C_{B,j}≥1`; this is the standard universal baseline.
5. **Delta versus report.** report Theorem 4B covers finite **abelian** `G` (with latent group `τ`); nonabelian groups were covered there only by the reverse separator (Theorem 4A). Theorem 2.1 closes the nonabelian full-support forward extension for every finite `G` and supplies explicit constants for `Q_8,S_3,2T`, matching the campaign objective to extend finite-group pure-link separators to nonabelian layered systems.

---

## 5. Consumer bridge

| Source / result | Exact implication or obstruction | Consumer |
|---|---|---|
| Theorem 2.1 (2.4) | `E+FVC+(H1)+RP/rank-one transfer+full support+exact local Haar ⇏ (H2)_diag` for every finite `G`, including nonabelian `Q_8,S_3,2T` | C22 Wall bridges; C11/C12/C15/C22 structural obstructions: no structural proof of `SC-W` from gauge invariance, full support, local Haar marginals, rank-one transfer, `(H1)`, or `E/FVC` alone |
| (2.3) | composite split lower bound `C_AΓ≥(1-2^{-2k})²m²v L_{0,k}/n_0→∞` | C11 fibre margin / C12 SDPI / C22 `(H2)_diag` quantifier audit |
| report Thm 4A + this theorem | reverse separator `(H2)_diag+BP_loc ⇏ E`, `D=15log(N_G/|G|)>2/137`, and forward full-support separator now both cover nonabelian finite `G` | C22 separator ledger |
| report Thm 4A/4B, report/283 | single-orbit control and flat-refinement laws still leave `(H1)+(H2)_diag+BP_loc ⇒ E` unrefuted/`OPEN` | C22; C16/C17 existence-side conditional charts unaffected |
| `BP_loc` | **OPEN** for the full-support layered measures; S2 compact U(1) Villain layered model already gives `E+FVC+RP ⇏ BP_loc` (quoted) | C20/C22 |

**Missing actual-Wilson lemma unchanged:** to prove `SC-W` one must use Wilson-specific finite-`β`, isotropic 4D plaquette coupling and dynamical pinning/UV control, not the structural properties isolated here. No circularity is introduced: the theorem is a class separator, and every actual-Wilson arrow remains `OPEN`.

---

## 6. Reproducibility

Run from this slot directory:
```sh
python3 checks.py > checks.log 2>&1
```
`checks.py` uses only Python 3 standard library (`fractions`, `itertools`, `sys`), is deterministic, reads no files, and ends with `SUMMARY 43 PASS 0 FAIL` and `ALL report CHECKS PASSED` (exit 0).

**Final labels:** Theorem 2.1 and the exact finite-group identities/constants: `PROVED`; the resulting forward separator in the constrained full-support pure-link class: `COUNTEREXAMPLE` in that class; `BP_loc` in this model and all actual 4D SU(2) Wilson bridge targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
