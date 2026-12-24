# Compact-group full-support layered separator for arbitrary real class functions (including SU(2) classes)

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (compact-group layered pure-link class theorem): for every compact group `G` with Haar probability, every continuous real class function `ψ` with `∫ψ=0`, `0<c=∫ψ²<∞`, normalized `‖ψ‖_∞=1`, and every `α∈(0,1)`, the explicit 4D time-layered measure `μ_{G,ψ,α}` below exists, is gauge-invariant, has full support with strictly positive density `(1−α)^{|S|} ≤ dμ/dHaar ≤ (1+α)^{|S|}`, exact product-Haar local marginals (every contractible box/cube of side `<M`), product-Haar coarse pushforward (`(H1)` `BP(n0,1)`, lower split steps `(1,1,1)`), reflection positivity, rank-one time transfer, and `D≡0` (`E`, FVC exact).
  2. `PROVED` (witness and split forcing): the gauge-invariant global winding-line observable `f_4=|S|^{-1}∑_{y∈S}ψ(∏_{ℓ_y}U)` satisfies `E[f_4|c_b]=0`, exact variance `Var(f_4)= c/|S|+(1−1/|S|)α²c³ > α²c³`, and `E'^{4D}_{n'}(f_4)=E^{3D}_{n'}(f_4) ≤ (1−b^{-2})^{-2} n_0/L_0`. Hence any split `S(n',n_0;C_A,C_B)` forces
     \[
     C_A\ \ge\ \alpha^2 c^3\,(1-b^{-2})^2\,\frac{L_0}{n_0},
     \]
     independent of `C_B`; this diverges linearly as `L_0→∞` along legal tori.
  3. `PROVED` / `COUNTEREXAMPLE` in the constrained compact layered pure-link class: `E+FVC+(H1)+RP` (even with full support, positive density, local product Haar, and arbitrary real class function/`SU(2)` classes) does not imply uniformly bounded `(H2)_diag`.
  4. `PROVED` no-go for the naive hidden-mode route on `C08-L2` (`BP_loc`): every local gauge-invariant `f` is exactly product-Haar conditional on the latent `τ`, hence `Cov(f,f_4)=0`; `f_4` is global, not a Def.-83 local function. Whether `BP_loc` holds with some `ϖ>0` for this compact model remains `OPEN` (neither proved nor refuted here).
  5. `OPEN`: actual finite-`β` 4D `SU(2)` Wilson `(H2)_diag`, `(H1)`, `BP_loc`, `SC-W*`, `FT-W*`, mass gap, Clay.
- **Scope:** constrained compact-group / `SU(2)`-class layered pure-link measures (independent spatial time slices, no temporal plaquettes, temporal links i.i.d. Haar, nonlocal winding-line latent-`τ` density). No actual finite-`β` 4D `SU(2)` Wilson Gibbs measure is constructed or refuted.
- **Constants:** `|S|=(1−b^{-2})M²`, `M=bL_0`, `n'=bn_0`, legal `n_0≥2`, even `L_0≥2n_0+4`, `b=2^k≥2`; density exponent `|S|`; variance lower bound `α²c³`; split floor `C_A ≥ α² c³ (1−b^{-2})² L_0/n_0`. For `SU(2)` spin-`j` character `χ_j`: `c=1/(2j+1)²`, `C_A ≥ α²(1−b^{-2})² L_0/((2j+1)^6 n_0)`; fundamental (`j=1/2`, `c=1/4`): `C_A ≥ 9α²L_0/(1024n_0)` at `b=2` (`9L_0/(4096n_0)` at `α=1/2`).
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (491 PASS / 0 FAIL, exact rational/stdlib, deterministic).
- **One-line public summary:** A bounded-density latent-holonomy construction gives full-support positive-density 4D layered separators for every compact group and every real class function (including `SU(2)` conjugacy classes), with explicit divergent top split constant `C_A`.
- **Opening exploited:** full-support latent-`τ` finite-group layered forward separator (earlier report Thm 2 / earlier report Thm 2) and the explicitly open extension to real class functions and `SU(2)` classes; replaces the finite-group combinatorial weighting by a bounded positive density `1+αψ(τ)ψ(line product)` on each closed winding line, valid on compact groups.
- **Ledger item moved:** `C08-L3` (nonabelian layered separators extended to real class functions / `SU(2)` classes, with the actual-Wilson property that avoids them stated) and `C08-L7` (composite split/capacity constant `C_A` and a compact/`SU(2)` counterexample separator); `C08-L2` `BP_loc` cell remains `OPEN` with the hidden-mode witness route proved impossible.

---

## 1. Setting and construction

Let `G` be a compact Hausdorff group with normalized Haar probability `dg`. Let `ψ:G→R` be a continuous real **class function** (`ψ(hgh^{-1})=ψ(g)`), not identically zero, with
\[
\int_G \psi(g)\,dg=0,\qquad c:=\int_G\psi(g)^2\,dg\in(0,\infty).
\]
Normalize `‖ψ‖_∞=1` (rescaling a nonzero class function does not change the construction; rescale below accordingly). Fix
\[
\alpha\in(0,1),\qquad n_0\ge2,\qquad L_0\ge2n_0+4\ \text{even},\qquad b=2^k\ge2,
\]
and put `M=bL_0`, `n'=bn_0`. Spatial directions are `1,2,3`; a spatial link is `(x,μ)` with base `x∈Λ_M^3`. Let
\[
S:=\{(y_2,y_3)\in(\mathbb Z_M)^2:\ (y_2,y_3)\not\equiv(0,0)\bmod b\},\qquad |S|=M^2-L_0^2=(1-b^{-2})M^2.
\]
For each `y∈S`, let `ℓ_y` be the closed direction-1 line through `(0,y)`, with its `M` links. The remaining direction-1 lines (`y∈(b\mathbb Z_{L_0})^2`) are **path lines**; all their spatial links, and all direction-2/3 links, are called free links.

**Spatial slice `μ_sp`.** Draw `τ∼Haar_G`. Conditionally on `τ`:
1. On each non-path line `ℓ_y` (`y∈S`), independently across `y`, draw the `M` links `U_1,…,U_M` on `ℓ_y` with law `μ_τ` having density relative to product Haar on `G^M`:
   \[
   \frac{d\mu_\tau}{dU_{\rm Haar}}(U_1,\dots,U_M)=1+\alpha\,\psi(\tau)\,\psi(U_1\cdots U_M).
   \tag{1.1}
   \]
2. All free links are i.i.d. Haar on `G`, independent of `τ` and of the non-path line links.

Normalization and positivity of (1.1): `∫ ψ(U_1⋯U_M)dHaar(U)=∫_G ψ(g)dg=0`, and `|αψ(τ)ψ(U_1⋯U_M)|≤α<1`, so the density lies in `[1−α,1+α]` and integrates to `1`.

**4D time-layered law `μ`.** On `Λ_M^4` with time direction `0`, draw temporal links i.i.d. Haar on `G`, and draw each spatial time slice `t∈Λ_M` independently from `μ_sp` (so each slice carries its own independent `τ_t`). There are no temporal-plaquette constraints. Write `μ` for the resulting law on 4D links.

*Finite groups are included:* a finite group with uniform counting measure is compact, `dg` is the uniform probability, and the same construction applies; it is a different bounded-density parametrization from the finite combinatorial latent-`τ` weights of earlier report, chosen so that positivity and all constants are pointwise explicit on continuum groups such as `SU(2)`.

---

## 2. Basic properties (`PROVED`)

### 2.1 Gauge invariance and full-support density

**Gauge invariance.** Under a gauge transformation `U_e↦g_{v(e)}U_e g_{v(e)+e_\mu}^{-1}`, the ordered product around the closed line `ℓ_y` changes by conjugation at its base vertex: `∏_{ℓ_y}U ↦ g_{v_y}(∏_{ℓ_y}U)g_{v_y}^{-1}`. Since `ψ` is a class function, every factor `1+αψ(τ)ψ(∏_{ℓ_y}U)` is unchanged, and product Haar on free and temporal links is gauge-invariant; hence `μ` is gauge-invariant.

**Density.** Given `τ` and all free links,
\[
\frac{d\mu_{\rm sp}}{dU_{\rm Haar}}(U)
=\mathbb E_\tau\prod_{y\in S}\bigl(1+\alpha\psi(\tau)\psi(\sigma_y(U))\bigr),
\qquad \sigma_y(U):=\prod_{\ell_y}U .
\tag{2.1}
\]
Every factor lies in `[1−α,1+α]`, each factor is strictly positive, and the expectation over `τ` preserves the bracket. Since `|S|≥192` for legal geometry (`M=bL_0≥16`; `|S|=(1−b^{-2})M²`), the spatial density is strictly positive and bounded:
\[
(1-\alpha)^{|S|}\ \le\ \frac{d\mu_{\rm sp}}{dU_{\rm Haar}}\ \le\ (1+\alpha)^{|S|}.
\tag{2.2}
\]
The 4D density relative to product Haar on all 4D links is the same expression (temporal links have density `1`). In particular `μ` has full support and strictly positive density.

### 2.2 Exact local product-Haar marginals and coarse product Haar

**Lemma 2.1 (`PROVED`).** Fix `τ` and let `A` be a proper subset of the `M` links on a line `ℓ_y` (`|A|<M`). Under `μ_τ`, the links in `A` are exactly i.i.d. Haar on `G`, independent of `τ`. Consequently, under `μ_sp`, any set of spatial links whose intersection with every non-path line `ℓ_y` is a proper subset is exactly product-Haar.

*Proof.* Write `U_A` for the links in `A` and `V` for the remaining `M−|A|≥1` links, with product `W=∏_{j}V_j`. Under product Haar, `W` is Haar on `G` and independent of `U_A`; changing variables `g=U_A^{\rm prod}W` (left translation of Haar) gives
\[
\int_{G^{M-|A|}}\psi\bigl(U_A^{\rm prod}W\bigr)\,d{\rm Haar}(V)
=\int_G\psi\bigl(U_A^{\rm prod}g\bigr)\,dg
=\int_G\psi(g)\,dg=0.
\]
Therefore integrating (1.1) over `V` leaves density exactly `1` on `U_A`, independent of `τ`. Product across independent lines gives the joint statement. ∎

Every contractible box or cube `V_x` of side `n'<M` meets each closed direction-1 line `ℓ_y` in at most `n'<M` links (possibly `0`), hence is a proper subset; so `V_x` has exactly product-Haar marginal. Path lines and direction-2/3 links are Haar by construction.

**Coarse pushforward and `(H1)`.** The straight-path block map `c_b` to `Λ_{L_0}` uses only:
- path-line direction-1 links (i.i.d. Haar on `G`; blocks on disjoint paths have independent Haar products),
- direction-2/3 links (i.i.d. Haar),
- temporal links (i.i.d. Haar).

It never uses a non-path line link. Thus `(c_b)_* μ` is product Haar on the coarse 4D torus. Product Haar has `λ_min^⊥=1`, exact cube incidence, `(H1)` `BP(n_0,1)` and all lower split steps `S(1,1)` with `(C_A,C_B,Γ)=(1,1,1)`.

### 2.3 Reflection positivity, rank-one transfer, `E`/FVC

The measure `μ` is a product over independent identically distributed spatial slices times i.i.d. Haar temporal links with no temporal plaquettes. The temporal transfer operator is the rank-one positive operator `T f=\int f\,d\mu_{\rm sp}` (`T²=T`, spectrum `{0,1}`), all excited traces `θ_i` vanish, and `μ` is reflection-positive across every time plane (the standard product-slice RP construction; alternatively the RP form is a sum of squares blockwise because temporal links are unconstrained Haar). Hence `D=Σ_i w_i(2\log1-\log1)=0`, and `E` and FVC hold exactly on every box and torus.

---

## 3. Witness, exact variance, and sharp split forcing (`PROVED`)

Define on the time slice `t=0` the real gauge-invariant **global** observable
\[
f_4(U):=\frac1{|S|}\sum_{y\in S}\psi(\sigma_y(U|_{t=0})).
\tag{3.1}
\]
It depends on all non-path winding lines of one time slice; it is not a local function in the Def.-83 sense.

### 3.1 Mean and exact variance

For a fixed `τ` and one line `y`, using `∫ψ=0`, `∫ψ²=c`, `∫|ψ|≤1`, and Haar invariance:
\[
\mathbb E_{\mu_\tau}\bigl[\psi(\sigma_y)\bigr]
=\int_G\psi(g)\bigl(1+\alpha\psi(\tau)\psi(g)\bigr)\,dg
=\alpha c\,\psi(\tau),
\tag{3.2}
\]
and, writing `d:=∫_G ψ(g)^3\,dg` (finite since `‖ψ‖_∞=1`),
\[
\mathbb E_{\mu_\tau}\bigl[\psi(\sigma_y)^2\bigr]
=\int_G\psi(g)^2\bigl(1+\alpha\psi(\tau)\psi(g)\bigr)\,dg
=c+\alpha d\,\psi(\tau).
\tag{3.3}
\]
Therefore `E_μ f_4=αc E_τψ(τ)=0`. By the law of total variance, conditionally on `τ` the summands for different `y` are independent (the lines are independent under `μ_τ`), so
\[
\operatorname{Var}_\mu(f_4)
=\mathbb E_\tau\!\left[\frac{\operatorname{Var}_{\mu_\tau}(\psi(\sigma_y))}{|S|}\right]
+\operatorname{Var}_\tau\!\left(\mathbb E[f_4\mid\tau]\right).
\]
The first average is
\[
\frac1{|S|}\mathbb E_\tau\!\left[c+\alpha d\,\psi(\tau)-\alpha^2 c^2\psi(\tau)^2\right]
=\frac{c-\alpha^2c^3}{|S|},
\]
using `Eφ=0`, `Eφ²=c`. The second is `Var_τ(αcψ(τ))=α²c²·c=α²c³`. Hence the exact identity
\[
\boxed{\ \operatorname{Var}_\mu(f_4)
=\frac{c}{|S|}+\Bigl(1-\frac1{|S|}\Bigr)\alpha^2 c^3\ }
\tag{3.4}
\]
and, because `α²c²<1` and `c≤1`,
\[
\operatorname{Var}_\mu(f_4)>\alpha^2c^3>0.
\tag{3.5}
\]

### 3.2 Independence from the coarse map and `E'` bound

The coarse block map `c_b` is a function of path-line links, direction-2/3 links and temporal links, all independent of the non-path line links and of `τ`. Hence `E_μ[f_4|c_b]=E f_4=0`; in particular `F_{f_4}:=E[f_4|c_b]=0` and `E^c_{n_0}(F_{f_4})=0`.

For the fine cube chain, if a 4D cube `V_x` misses time slice `0`, then `f_4` is outside-measurable and `P_x f_4=f_4`; if it meets slice `0`, then `P_x^{4D}f_4=P_{x_{\rm sp}}^{3D}f_4`, and exactly `n'` temporal anchors intersect slice `0`. The same counting as earlier report gives
\[
E'^{4D}_{n'}(f_4)=\frac1{n'^4}\sum_{x\in\Lambda_M^4}\|f_4-P_xf_4\|_2^2
=\frac1{n'^3}\sum_{x_{\rm sp}\in\Lambda_M^3}\|f_4-P_{x_{\rm sp}}f_4\|_2^2
=E^{3D}_{n'}(f_4).
\]
For a 3D cube at `x`, only the `≤n'^2` non-path lines whose transverse coordinate lies in its `n'×n'` footprint can have `σ_y` changed by conditioning on the links inside the cube; for all other `y`, `σ_y` is measurable from outside. For an affected `y`, `‖ψ(σ_y)-P_xψ(σ_y)‖₂≤‖ψ(σ_y)‖₂≤1` by contractivity of conditional expectation. Therefore
\[
\|f_4-P_xf_4\|_2\le\frac{n'^2}{|S|}.
\]
Squaring, summing over `M^3` spatial anchors and dividing by `n'^3`:
\[
E'^{4D}_{n'}(f_4)\le \frac{M^3}{n'^3}\Bigl(\frac{n'^2}{|S|}\Bigr)^2
=\frac{M^3n'}{|S|^2}
=\frac{n_0}{L_0}\Bigl(1-\frac1{b^2}\Bigr)^{-2}.
\tag{3.6}
\]

### 3.3 Split forcing and divergence

Apply any straight-path split `S(n',n_0;C_A,C_B)` (earlier report composition / v7 split inequality) to `f_4`:
\[
\frac{\mu(\operatorname{Var}(f_4\mid c_b))}{C_A}
+\frac{E^c_{n_0}(F_{f_4})}{C_B}
\le E'^{4D}_{n'}(f_4).
\]
Here the second term is `0`, and since `E[f_4|c_b]=0` the numerator is `E[f_4^2]=Var_\mu(f_4)`. Combining (3.5) and (3.6):
\[
\frac{\alpha^2c^3}{C_A}\le \frac{\operatorname{Var}_\mu(f_4)}{C_A}
\le \frac{n_0}{L_0}\Bigl(1-\frac1{b^2}\Bigr)^{-2},
\]
i.e.
\[
\boxed{\ C_A\ \ge\ \alpha^2 c^3\Bigl(1-\frac1{b^2}\Bigr)^2\frac{L_0}{n_0}. }
\tag{3.7}
\]
This bound is independent of `C_B` and of the sign/magnitude of `∫ψ³`. For fixed `n_0,b,α,ψ`, the right side tends to `+∞` linearly along every legal tower `L_0→∞` (e.g. `b=2`, `α=1/2`, `c=1/4`, `n_0=2`: `C_A ≥ 9 L_0/8192`; `L_0=8,16,64,1024` gives `9/1024, 9/512, 9/128, 9/8`). Hence **no uniform `(H2)_diag` constants exist** in this compact-group layered class, despite full support, positive density, local product Haar, reflection positivity, rank-one transfer, exact `E`/FVC, and coarse `(H1)`.

---

## 4. Explicit `SU(2)` classes and real class functions

Let `G=SU(2)`. Its conjugacy classes are parametrized by `θ∈[0,π]` with Haar class measure `(2/π)sin²θ dθ` on central class functions. Every continuous real class function is a function of `θ`; normalized characters `χ_j` for spin `j∈½Z_{≥0}` form an orthonormal basis (`∫|χ_j|²dμ=1`, `χ_j(e)=2j+1`, `|χ_j(g)|≤2j+1`, `∫χ_j=0` for `j>0`).

Choose `ψ:=χ_j/(2j+1)` for any `j>0`. Then `‖ψ‖_∞=1`, `∫ψ=0`, and
\[
c=\int_{SU(2)}\psi^2\,d\mu=\frac{1}{(2j+1)^2}.
\]
The theorem applies verbatim with `α∈(0,1)` and gives
\[
C_A\ \ge\ \frac{\alpha^2}{(2j+1)^6}\Bigl(1-\frac1{b^2}\Bigr)^2\frac{L_0}{n_0}.
\tag{4.1}
\]
At `b=2`, `(1−b^{-2})²=9/16`:
\[
C_A\ge \frac{9\alpha^2}{16(2j+1)^6}\,\frac{L_0}{n_0}.
\tag{4.2}
\]
- Fundamental (`j=1/2`, `c=1/4`, fundamental trace class function): `C_A ≥ 9α² L_0/(1024 n_0)` (`9L_0/(4096n_0)` at `α=1/2`).
- Adjoint (`j=1`, `c=1/9`): `C_A ≥ 9α² L_0/(11664 n_0)`; similarly for any spin.
More generally, for **any** nonzero continuous real class function `φ` on `SU(2)` (or any compact group) with `∫φ=0`, set `ψ=φ/‖φ‖_∞`, `c=∫ψ²∈(0,1]`; (3.7) applies with no character assumption. Thus this proves the compact/`SU(2)`-class and general-real-class-function extension of the layered forward separator.

---

## 5. `BP_loc` boundary: hidden mode cannot be a local witness

**Proposition 5.1 (`PROVED`).** For the measure `μ` of §1, every local gauge-invariant mean-zero function `f` (support in a box meeting each `ℓ_y` in a proper subset) satisfies `E_μ[f|τ]=μ(f)` and, for the global witness `f_4` above, `Cov_μ(f,f_4)=0`. Hence `f_4` cannot serve as the local/global witness pair of Thm 84(iv); `BP_loc` for this compact layered model remains `OPEN`.

*Proof.* Fix `τ`. For a line `ℓ_y`, let `A` be the proper subset of its links used by `f`, with product `g_A=U_A^{\rm prod}`, and let `W` be the product of the remaining links. Under product Haar `W` is Haar and independent of `U_A`; the joint density (1.1) can be written in terms of `σ_y=g_AW`. By left-Haar invariance, `W'=g_AW` is independent of `g_A` and Haar; hence under `μ_τ`, `σ_y` is independent of `U_A` (with the tilted law `dν_τ(σ)=(1+αψ(τ)ψ(σ))dHaar(σ)`, independent of `U_A`). Integrating `σ_y` out shows the marginal of `U_A` is product Haar independent of `τ`, so `E[f|τ]=E_Haar f=μ(f)`. Given `τ`, lines are independent; thus `f` is conditionally independent of `(σ_y)_{y∈S}` given `τ`, and `f_4` is a function of `(σ_y)_{y∈S}` on slice `0`. For mean-zero `f`, `Cov_μ(f,f_4)=E[f f_4]=E_τ[E(f|τ)E(f_4|τ)]=0`. ∎

This generalizes the finite-group observation earlier report Prop. 3.1/Cor. 3.2 to compact groups and arbitrary real class functions. It isolates the exact open issue: proving or refuting `BP_loc` here requires controlling the inside/outside coupling of the latent `τ` through `P_x`, not the orthogonal global mode `f_4`; no local witness built from the hidden mode exists.

---

## 6. What the separator excludes and what actual Wilson avoids

**Logical statement (`PROVED`, constrained compact layered class).** For every compact `G` (including `SU(2)`), every continuous real class function `ψ`, every `α∈(0,1)`, and every legal dyadic tower `L_0→∞`, the measure `μ_{G,ψ,α}` satisfies
\[
E,\quad \mathrm{FVC},\quad (H1)\ BP(n_0,1),\quad \mathrm{RP/rank\text{-}one\ transfer},\quad \text{full support + positive density + local product Haar},
\]
yet the top split requires `C_A ≥ α²c³(1−b^{-2})² L_0/n_0 → ∞`. Therefore
\[
E+\mathrm{FVC}+(H1)+\mathrm{RP}\ \not\Longrightarrow\ \text{uniform }(H2)_{\rm diag}
\]
even in a compact/`SU(2)`-valued, full-support, positive-density, nonabelian, arbitrary-real-class-function layered class.

**What actual finite-`β` 4D `SU(2)` Wilson has that avoids them.** The construction violates precisely the *temporal-plaquette locality and isotropy* of Wilson: it has **no temporal plaquettes** (temporal links are independent Haar and spatial slices are independent copies), and it couples all `|S|` winding lines in a slice through a single latent `τ_t` with a **nonlocal global density** (2.1). Actual Wilson has strictly local isotropic plaquette weights (`β_W Re tr` of temporal-spatial and temporal-temporal plaquettes) coupling neighboring time slices and all link variables locally; it admits no independent-slice factorization and no hidden per-slice `τ` whose only imprint is a global winding-line class-function tilt. Consequently any actual-Wilson proof of `SC-W*`/`(H2)_diag` from Wall-I data must use finite-temperature plaquette curvature/temporal coupling quantitatively to rule out this long-range winding-line mechanism; gauge invariance, Haar refinement, full support, reflection positivity, exact `E`/FVC, and coarse `(H1)` are each insufficient, and even adding `BP_loc` cannot rescue the general implication structurally (the present models have `(H2)_diag` failing at the top step, while deterministic/reverse separators of earlier report/earlier report have `BP_loc` yet fail `(H2)_diag` or `E`).

**No actual-Wilson claim.** `μ` is not a finite-`β` 4D `SU(2)` Wilson Gibbs measure; it has no temporal plaquettes and its spatial density is a nonlocal function of line holonomies. Actual-Wilson `E`, FVC, `(H1)`, `(H2)_diag`, `BP_loc`, `SC-W*`, `FT-W*`, mass gap, and Clay remain `OPEN`.

---

## 7. Reproductible checks

`checks.py` (Python 3 stdlib only, deterministic, exact `Fraction`/integer arithmetic) verifies:
1. `SU(2)` character means/norms exactly for spins `j=1/2,…,4` via the Haar moment formula `E[x^{2k}]=(2k)!/(4^k k!(k+1)!)` and Chebyshev `U_{2j}` polynomials; confirms `∫χ_j=0`, `∫χ_j²=1`, `c=1/(2j+1)²`.
2. The exact variance identity (3.4) and lower bound `Var≥α²c³>0` over rational grids of `c,α,|S|`.
3. Legal geometry tables `(n0,L0,b)`: `|S|=(1−b^{-2})M²`, `n'<M`, `n'^2<|S|`, the exact `E'` identity `M³n'/|S|²=(1−b^{-2})^{-2}n0/L0`, and positive split bound (3.7).
4. Explicit `SU(2)` constants (4.1)-(4.2) at `j=1/2,1,3/2,2`, `α=1/2,3/4`, `L_0=8,16,64,1024`, `n_0=2`; fundamental closed form `9α²L_0/(1024n_0)`.
5. Density positivity/brackets `0<(1−α)^{|S|}≤1≤(1+α)^{|S|}`.
6. Finite-group character specializations `S3` sign `c=1`, `Q8` 2D real `c=1/4`, `A4` 3D `c=1/9`; and strict divergence of the `SU(2)` fundamental bound along `L_0=8,16,64,1024`.

Result: **491 PASS / 0 FAIL** (see `checks.log`). All writes are confined to this submission directory; `the public repository` is untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
