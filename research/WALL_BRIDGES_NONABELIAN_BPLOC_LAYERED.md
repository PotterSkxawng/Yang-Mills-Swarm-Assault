# report - Nonabelian `BP_loc` proved for flat-coarse pure-link separators; full-support nonabelian layered forward separators; restricted-orbit defect classification

**Slot:** report (`C22` Bridge/Consumer 1, B1) · **Wave:** report · **Date:** 2026-12-23
**Scope:** finite-group constrained pure-link measures and abstract bridge algebra only; no finite-β 4D SU(2) Wilson input is closed or refuted; actual Wilson `SC-W`/`FT-W`, `(H1)+(H2)+BP_loc ⇒ E`, and Clay mass gap stay OUTSIDE what is proved here (see labels at end).

---

## 0. Result summary

1. **Nonabelian `BP_loc` theorem (`PROVED`).** The report gap "`BP_loc` for nonabelian finite `G` is a `PROOF SKETCH WITH GAPS`" (report §4.1/§7, report §3/§6, report Thm 4A) is closed. For **every finite group `G`**, every `n0≥2`, every even `L0≥2n0+4`, every `b=2^k`, the flat-coarse Haar-refinement law `μ_G(U)∝1{c_b(U) flat} dHaar(U)` on the fine 4-torus `Λ_{bL0}^4` satisfies
   \[
   (H2)\text{ exactly with }(C_{A,j},C_{B,j},\Gamma)=(1,1,1),\qquad
   BP_{\rm loc}(n_k,1)\ \text{with contraction rate }\varepsilon=(n_0/L_0)^4>0,
   \]
   in the strong form `‖K^t g‖₂ ≤ (1−ε)^t ‖g‖₂` for every mean-zero local gauge-invariant `g` and all `t≥0`, where `K=L_f^{-4}Σ_x P_x`. The proof is the gauge-trivialization/holonomy-label argument of report Lemma D, here made fully rigorous: (a) the basepoint choice avoids transverse cube footprints so the holonomy class `Z` is measurable outside every cube; (b) the block-margin needed for a local support `Q` is a contractible coarse window of size `≤n0+2<L0`; (c) the carried label `Z` is the conjugation class of a commuting 4-tuple, not a tuple or orbit count. Exact finite checks: Q8 4-cycle flat count `8³=512` and all flat connections pure gauge; 2D `L=2` tree-gauge-fixed flat counts equal `|Hom(Z²,G)|` for `Z2,S3,Q8`; 4D `L=2` tree-gauge-fixed flat counts equal `c4(G)=16,126,736` for `Z2,S3,Q8`; explicit `K` spectral-contraction checks.

2. **Restricted-orbit separator classification (`PROVED`).** Let `Ω` be any nonempty conjugation-invariant union of conjugacy classes in `Hom(Z^4,G)` (equivalently, any gauge-invariant union of flat coarse gauge orbits), `N_Ω=Σ_{[t]∈Ω}|[t]|` the number of commuting 4-tuples in `Ω`, and `μ_Ω` the Haar refinement of the uniform law on the corresponding flat configurations `F_Ω`. Then
   \[
   Z(S)=\frac{N_Ω}{|G|^{3V+1}},\qquad Z(2S)=\frac{N_Ω}{|G|^{48V+1}},\qquad
   \boxed{D_Ω=15\log\frac{N_Ω}{|G|}},\qquad V=L_0^4,
   \]
   `(H2)` exact `(1,1,1)`, `BP_loc(n_k,1)` at rate `(n0/L0)^4`, and:
   - `E` fails iff `N_Ω/|G|>e^{2/2055}=1.0009737098…`;
   - if `N_Ω>1`, full `BP(n_k,ϖ)` and coarse `(H1)` fail for every positive constant (global holonomy-class indicator is outside-measurable for every cube);
   - if `N_Ω=1` (single gauge orbit, pure-gauge coarse law), `(H1)` holds, full `BP(n_k,1)` holds, and `D_Ω=−15\log|G|<0` (negative defect, loses RP; no counterexample to `(H1)+(H2)+BP_loc⇒E`).
   This upgrades the restricted-holonomy assertion of report §0.6 from "persists by report Lemmas C-D" to a complete proof and gives the exact minimal-`Ω` defect table (last column below).

3. **Full-support nonabelian layered forward separator (`PROVED` in constrained pure-link class).** report Thm 4B extended the positive-density full-support forward separator only to finite **abelian** `G`; the singular hidden-holonomy report construction covered nonabelian `G` but with singular support and open `BP_loc`. We extend the **full-support, positive-density, locally product-Haar** construction to **every finite group `G`**, in particular nonabelian `Q8` and `2T⊂SU(2)` (nonabelian `SU(2)`-valued links), using a latent `τ∈G` and `σ_y=τ` with probability `m` else uniform, and any nontrivial irreducible character `χ` of `G`. Then on `Λ_M^3` (`M=bL0`, `|S|=(1−b^{-2})M²`):
   \[
   (1-m)^{|S|}\le \frac{d\mu_{\rm sp}}{dU_{\rm Haar}}\le(1+(q-1)m)^{|S|},\qquad
   \operatorname{Var}(f_\chi)=\frac1{|S|}+\Bigl(1-\frac1{|S|}\Bigr)m^2\ge m^2,
   \]
   \[
   E[f_\chi\mid c_b]=0,\qquad E'^{(3D)}_{n'}(f_\chi)\le\frac{M^3n'}{|S|^2}
   =\Bigl(1-\frac1{b^2}\Bigr)^{-2}\frac{n_0}{L_0},\qquad n'=bn_0,
   \]
   and every contractible box of side `<M` is exactly product Haar. The 4D time-layered law (independent slice copies, temporal links iid Haar, no temporal plaquettes) is pure-link, gauge invariant, **strictly positive density**, RP, has rank-one transfer (`θ_i≡0`, `D=0`, `E`/FVC exact), coarse `(H1)` `BP(n0,1)`, and fails `(H2)_diag` with
   \[
   \boxed{C_A\Gamma\ \ge\ \Bigl(1-\frac1{b^2}\Bigr)^2 m^2\,\frac{L_0}{n_0}}
   \quad\Longrightarrow\quad C_A\Gamma\to\infty\ \text{along }L_{0,k}\to\infty.
   \]
   Samples (`m=1/2`): `(b,n0,L0)=(2,2,8)` gives `C_AΓ≥9/16`; `(2,3,10):15/32`; `(4,2,8):225/256`; `(8,2,10):19845/16384`; diagonal `b=2,L0=2n0·2^k` gives `(9/64)(L0/n0)`. Thus `E+FVC+(H1)+RP ⇏ (H2)_diag` in a **full-support positive-density nonabelian pure-link** class. `BP_loc` for this layered family is not claimed (see Open).

4. **Exact finite-group/orbit data (`PROVED` integers; `D=15ln(N_G/|G|)` decimal).** 164 PASS / 0 FAIL; all entries satisfy the universal bounds `c4(G)≥4|G|−3` and `c4/|G|≥8` (equality only `Z2` at 8), and every minimal restricted union above `|G|` still exceeds the `E`-failure threshold `e^{2/2055}`:

| `G` | `|G|` | `c4=N_G` | `c4/|G|` | `D` | orbits on `Hom(Z^4,G)` | `min N_Ω>|G|` | `D_Ω` |
|---|---:|---:|---:|---:|---|---:|---:|
| `Z2` | 2 | 16 | 8 | 31.191623 | 16×1 | 3 | 6.081977 |
| `Z3` | 3 | 81 | 27 | 49.437553 | 81×1 | 4 | 4.315231 |
| `Z4` | 4 | 256 | 64 | 62.383246 | 256×1 | 5 | 3.347153 |
| `Z6` | 6 | 1296 | 216 | 80.629176 | 1296×1 | 7 | 2.312260 |
| `S3` | 6 | 126 | 21 | 45.667837 | 1,40×2,15×3 | 7 | 2.312260 |
| `Q8` | 8 | 736 | 92 | 67.826829 | 16×1,360×2 | 9 | 1.766746 |
| `D4` | 8 | 736 | 92 | 67.826829 | 16×1,360×2 | 9 | 1.766746 |
| `D5` | 10 | 700 | 70 | 63.727429 | 1,312×2,15×5 | 11 | 1.429653 |
| `A4` | 12 | 576 | 48 | 58.068015 | 1,85×3,80×4 | 13 | 1.200641 |
| `S4` | 24 | 2016 | 84 | 66.462252 | 1,15×3,275×6,40×8 | 25 | 0.612330 |
| `2T⊂SU(2)` | 24 | 5856 | 244 | 82.457523 | 16×1,1280×4,120×6 | 25 | 0.612330 |

`Q8` has `376` conjugation orbits on `Hom(Z^4,Q8)` (not `736`), confirmed; `D_Ω(Q8, min)=15ln(9/8)=1.766746…`. The centralizer formula `c4(G)=Σ_{g∈G} c3(C_G(g))` (with `c3(H)=#` pairwise commuting triples in `H`) is exact for all checked groups. Exact constants inherited/audited: `η_*=e^{1/2055}−1=4.867364226148×10^{-4}`, `e^{2/2055}=1.0009737098…`, cubic `x_*=0.002711571818314…`, `δ_*=e^{x_*}−1=0.002715251454291…`, `δ_*/η_*=5.5785…`.

---

## 1. Proof of the nonabelian `BP_loc` theorem and restricted-Ω classification

### 1.1 Objects

Fix a finite group `G` (`|G|≥2`, identity `e`), `n0≥2`, even `L0≥2n0+4`, `b=2^k`, coarse torus `Λ_{L0}` with `V=L0^4` vertices and `4V` links, fine torus `Λ_{bL0}` with side `L_f=bL0`, cube side `n_k=bn0`. Let `c_b:G^{4b^4V}→G^{4V}` be the straight-path block map (ordered product of the `b` fine links along each disjoint block path). A coarse connection `V` is **flat** if every coarse plaquette product is `e`.

Let `Ω` be a nonempty union of `G`-conjugacy classes of commuting 4-tuples in `G^4` (equivalently, a gauge-invariant union of gauge orbits of flat coarse connections on `Λ_{L0}`; this uses `π_1(T^4)=Z^4`). Put
\[
F_\Omega=\{V\in G^{4V}:\ V\text{ flat and }[h(V)]\in\Omega\},\qquad
N_\Omega=\#\{(h_0,\dots,h_3)\in\Omega\},\qquad
d\mu_\Omega(U)=\frac{1}{Z_0}\,\mathbf 1\{c_b(U)\in F_\Omega\}\,d{\rm Haar}(U),
\]
where `Z_0=Haar(c_b(U)∈F_Ω)=|F_Ω|/|G|^{4V}`.

### 1.2 Lemma A (count and defect) - `PROVED`

`|F_Ω|=N_Ω |G|^{V-1}` and `Z_0=N_Ω |G|^{-3V-1}`. Hence for the doubled box `2S` (coarse side `2L_0`, `V'=16V`, same `N_Ω`),
\[
Z(S)=N_Ω|G|^{-3V-1},\quad Z(2S)=N_Ω|G|^{-48V-1},\quad
D_\Omega=16\log Z(S)-\log Z(2S)=15\log\frac{N_\Omega}{|G|}.
\]
*Proof.* On the torus, tree-gauge-fixing identifies flat connections modulo `G^V`-gauge with `Hom(Z^4,G)`: the four root-based coordinate holonomies `(h_0,…,h_3)` commute iff the connection is flat; every conjugacy class orbit of flat connections has stabilizer the constant gauge transformations (`|G|`), hence size `|G|^V/|G|=|G|^{V-1}`. Summing over `N_Ω` tuples gives `|F_Ω|`. ∎

Consequences (`PROVED`): (i) `D_Ω≤2/137 ⇔ N_Ω/|G|≤e^{2/2055}`; (ii) `D_Ω<0` is possible for `N_Ω=1` and signals loss of RP; (iii) for every finite `G` with `|G|≥2`, `N_G=c4(G)≥2|G|−1` (diagonal tuples and `(g,g,g,e)`), and in fact `≥4|G|−3` (tuples with at most one nonidentity entry, report), so the full `Ω=Hom(Z^4,G)` always fails `E`; `c4/|G|≥8` is verified for all tabulated groups with equality only `Z2`.

### 1.3 Lemma B (`(H2)` exact `(1,1,1)`) - `PROVED`

`μ_Ω` is the Haar refinement of the uniform probability `ρ_Ω` on coarse links supported on `F_Ω` along `c_b`. v7 Thm 110 (`QUOTE`) gives `S(n',n;1,1)` for all real `f` and every compact group (finite groups are compact with Haar = uniform counting). Straight-path Haar refinement composes at dyadic steps (disjoint block paths; conditioning on coarse products composes), so every intermediate law is a Haar refinement of the previous one and `(H2)_diag` holds with `(C_{A,j},C_{B,j})=(1,1)`, `Γ=1`.

### 1.4 Lemma C (holonomy label is outside-measurable) - `PROVED`

Let `Z(U):=[h(c_b(U))]∈\Omega/G` be the conjugacy class of the four coordinate holonomies based at a coarse point. Let `V_x` be any fine cube of side `n_k` in the 4-torus; its projection to coarse base indices spans at most `n0+1` consecutive values per coordinate. Since `L0≥2n0+4`, each complement has at least `n0+3≥3` values. Choose a coarse basepoint `c` whose four coordinates all avoid the corresponding forbidden windows. The four coordinate loops through `c` use block paths whose **three fixed transverse coordinates** avoid the cube's transverse footprint, hence contain no fine link of `V_x`; their holonomy tuple, and therefore its conjugacy class `Z` (independent of basepoint), is determined by fine links outside `V_x`. Thus `σ(Z)⊂σ(links outside V_x)` for every cube translate `x`.

### 1.5 Lemma D (local gauge-trivialization) - `PROVED`

Let `f` be a real bounded gauge-invariant function depending only on fine links in a cube `Q` of side `n_k`, with `μ_Ω(f)=0`. Let `P` be the union of coarse edges whose block paths meet `Q`. Every such edge has both endpoints in a coordinate window of length at most `n0+3<L0` (the cube spans `≤n0+1` coarse block indices; include the two boundary block vertices). This window is a proper box in the torus and hence contractible. Fix `V∈F_Ω`. Since `V` is flat, `V|_P` is pure gauge: there is a coarse vertex gauge transformation `g` supported on the vertices of `P` with `(g·V)_e=e` for all `e∈P`. Lift `g` piecewise constantly to fine vertices (`g̃(x)=g(⌊x/b⌋)` inside the affected blocks, identity outside). Then `c_b(g̃·U)=(g·c_b(U))` on all coarse edges meeting `Q`, `g̃` is a fine gauge transformation, and product Haar is invariant under `g̃`. Since `f` is fine gauge-invariant and depends only on links whose coarse block edge lies in `P`,
\[
F_f(V):=\mathbb E_{\mathrm{Haar}}[f\mid c_b(U)=V]
=\mathbb E_{\mathrm{Haar}}[f\mid c_b(U)=g\cdot V]
=F_f^{\rm triv},
\]
where the right side is independent of `V` (on `P` all coarse block products are identity, and `f` sees no other coarse edge). Averaging over the uniform law `ρ_Ω` gives `F_f^{\rm triv}=\mu_Ω(f)=0`. Hence
\[
F_f(V)=0\quad\text{for every }V\in F_\Omega,\qquad \mathbb E_{\mu_\Omega}[f\mid Z]=0.
\tag{1.1}
\]

### 1.6 Theorem 1 (`BP_loc` for every finite `G`, and restricted `Ω`) - `PROVED`

Set `𝒱_0={g∈L²(μ_Ω):\mathbb E[g|Z]=0}`. Let `P_xg=\mathbb E[g\mid\text{links outside }V_x]` and `K=L_f^{-4}Σ_xP_x`.

1. By Lemma C, `Z` is outside-measurable for every cube, so `P_x` and `K` preserve `𝒱_0`; `K` is self-adjoint, positive contraction, `K1=1`.
2. By Lemma D, every mean-zero local gauge-invariant `f` lies in `𝒱_0`.
3. For `g∈𝒱_0`, `F_g:=\mathbb E[g\mid c_b]` is gauge-invariant on `F_Ω`, hence a function of `Z`; by tower `F_g=\mathbb E[g|Z]=0` a.e. Applying `S(n_k,n0;1,1)` (Lemma B) to `g∈𝒱_0∩L²_0`:
   \[
   E'_{n_k}(g)\ \ge\ \mu_\Omega(\operatorname{Var}(g\mid c_b))+E^c_{n_0}(F_g)
   =\|g\|_2^2-\|F_g\|_2^2+0=\|g\|_2^2.
   \]
4. Since `P_x` are orthogonal projections, `E'_{n_k}(g)=(L_f^4/n_k^4)\langle g,(I-K)g\rangle`. Hence for all `g∈𝒱_0∩L²_0`,
   \[
   \langle g,(I-K)g\rangle\ \ge\ \Bigl(\frac{n_k}{L_f}\Bigr)^4\|g\|_2^2
   =\Bigl(\frac{n_0}{L_0}\Bigr)^4\|g\|_2^2=:\varepsilon\|g\|_2^2.
   \tag{1.2}
   \]
   By the spectral theorem, `K` restricted to `𝒱_0∩L²_0` has spectrum in `[-1,1−ε]`, so `‖K^tg‖₂≤(1−ε)^t‖g‖₂` for all `t≥0`. Every zero-mean local gauge-invariant `f` is in `𝒱_0∩L²_0`, so `BP_loc(n_k,1)` holds (indeed BP on the cyclic subspace generated by local functions) with exponent `(n0/L0)^4`.

**Full BP / `(H1)` dichotomy.** If `N_Ω>1`, pick a nonconstant function `φ(Z)` of the holonomy class (e.g. indicator of one orbit in `Ω`). It is gauge-invariant, `Var(φ)>0`, and `P_xφ=φ` a.e. for every fine cube by Lemma C, so `E_{n_k}(φ)=0`; full `BP(n_k,ϖ)` fails for all `ϖ>0`. On the coarse torus, the same `φ` is determined outside every coarse cube (choose basepoint outside the cube's window using `L0≥2n0+4`), so `E^c_{n0}(φ)=0` and `(H1)` fails for all `ϖ_0>0`. If `N_Ω=1`, the law is uniform on a single gauge orbit; coarse gauge-invariant functions are constant (`(H1)` holds trivially), and in (1.2) `𝒱_0=L²_0`, giving full `BP(n_k,1)`. ∎

**Red-team/consumer checks.** (i) `Z` must be the **conjugacy class** of a commuting 4-tuple; for `Q8` there are `376` conjugacy orbits of size `1` (16 central tuples) and `2` (360), not `736` orbits - using `736` would conflate tuples with orbits and break the outside-measurability/stabilizer count. (ii) The restricted law `Ω` is gauge-invariant only if `Ω` is a union of conjugacy classes; a non-invariant subset would break Lemma D. (iii) The exponent `(n0/L0)^4` is the same as in the abelian/`Z_2` proofs; `b`-independence verified exact (`(bn0/(bL0))^4=(n0/L0)^4`). (iv) `N_Ω=1` positive control has `D=−15ln|G|`; this is consistent with Smith's RP consequence `D=Σw_ib_i≥0` and does not contradict `(H1)+(H2)+BP_loc⇒E`.

---

## 2. Full-support nonabelian layered forward separator (`PROVED`)

Let `G` be any finite group, `q=|G|≥2`, and `χ` a nontrivial irreducible complex character of `G` (so `Σ_gχ(g)=0` and `q^{-1}Σ_g|χ(g)|²=1`). Fix `b≥2`, even `L0≥2n0+4`, `n0≥2`, `M=bL0`, `n'=bn0`, `m∈(0,1)`. Let `S={y∈(Z_M)²:(y_2,y_3)∉(bZ_{L_0})²}`, so `|S|=M²−L_0²=(1−b^{-2})M²`; a line in direction 1 through transverse `y∈S` is a non-path line (avoids the block paths of `c_b`).

**Spatial slice `μ_sp` (nonabelian finite `G`).** Draw `τ∈G` uniformly. Conditional on `τ`, draw `σ_y∈G` (`y∈S`) i.i.d. with kernel
\[
w_\tau(\sigma)=\frac{1-m}{q}+m\,\mathbf 1_{\sigma=\tau}\quad
\Longleftrightarrow\quad
\Pr(\sigma_y=\tau\mid\tau)=\frac{1+(q-1)m}{q},\quad
\Pr(\sigma_y=\sigma\ne\tau\mid\tau)=\frac{1-m}{q}.
\]
Conditional on `(σ_y)`, on each non-path line `ℓ_y` draw its `M` links i.i.d. Haar-conditioned on the ordered line product equalling `σ_y` (uniform on a fiber of size `q^{M-1}`); on all path lines and remaining spatial components take i.i.d. Haar links. Let `μ_sp` be the marginal.

**Lemma 2.1 (`PROVED`).**
1. `μ_sp` is pure-link `G`-valued and gauge invariant: `(σ_y)_y` has law `P(σ)=\frac1qΣ_τ∏_yw_τ(σ_y)`, invariant under simultaneous conjugation `σ_y↦gσ_yg^{-1}` (substitute `τ↦g^{-1}τg`), and the conditional fiber law on a closed line is covariant under gauge transformations (`P_y↦g_{\rm base}P_yg_{\rm base}^{-1}`).
2. Strictly positive density relative product Haar on all spatial links:
   \[
   (1-m)^{|S|}\le \frac{d\mu_{\rm sp}}{dU_{\rm Haar}}\le\bigl(1+(q-1)m\bigr)^{|S|},
   \]
   because `q w_τ(σ)∈[1−m,\,1+(q-1)m]` and the density is `\frac1qΣ_τ∏_y q w_τ(σ_y(U))`.
3. Every link set meeting each non-path line in a **proper** subset (in particular every contractible box/cube of side `<M`) has exactly product-Haar marginal; `(c_b)_*μ_sp` is product Haar on `Λ_{L0}^3`.
4. For `f_χ(U)=\frac1{|S|}Σ_{y∈S}χ(σ_y(U))`:
   `\mathbb Ef_χ=0`, `E[f_χ|c_b]=0`, and
   \[
   \operatorname{Var}(f_χ)=\frac1{|S|}+\Bigl(1-\frac1{|S|}\Bigr)m^2\ge m^2.
   \]
   *Proof:* conditional on `τ`, `\mathbb E[χ(σ_y)|τ]=(1-m)q^{-1}Σ_σχ(σ)+mχ(τ)=mχ(τ)`. Orthogonality `\mathbb E_τχ(τ)=0`, `\mathbb E|χ(τ)|²=1` gives the cross moment `m²` and `\mathbb E|χ(σ_y)|²=1`. Independence of path links from `(τ,σ)` gives `c_b`-independence.
5. For cube side `n'` (`n'^2<M²/4≤|S|`): at most `n'^2` non-path lines meet a cube's transverse footprint; each contributes at most `‖χ(σ_y)−\mathbb Eχ(σ_y)‖₂=1` to `‖f_χ−P_xf_χ‖₂`, so
   \[
   E'^{(3D)}_{n'}(f_χ)\le\frac{M^3 n'}{|S|^2}
   =\Bigl(1-\frac1{b^2}\Bigr)^{-2}\frac{n_0}{L_0}.
   \]

**Theorem 2 (`PROVED`; constrained full-support pure-link class).** Form the 4D time-layered law on `Λ_M^4`: temporal links i.i.d. Haar and independent, each time slice an independent copy of `μ_sp`, no temporal plaquettes. Then `μ_{4D}` is pure-link `G`-valued, gauge invariant, has strictly positive density on all 4D links, is reflection-positive across time planes, has rank-one time transfer (`θ_i≡0`, `D=0`, `E` and FVC exact), coarse `(H1)` `BP(n0,1)` (product Haar pushforward), and for `f_4(U)=f_χ(U|_{x_0=1})` supported on a non-block time slice:
`E[f_4|c_b]=0`, `μ_{4D}(\operatorname{Var}(f_4|c_b))=\operatorname{Var}(f_χ)\ge m²`, `E^c_{n_0}(F_{f_4})=0`, `E'^{4D}_{n'}(f_4)=E'^{(3D)}_{n'}(f_χ)\le(1-b^{-2})^{-2}n_0/L_0`.
Hence the composite split `S(n_k,n_0;C_AΓ,Γ)` (report composition lemma) applied to `f_4` forces
\[
C_A\Gamma\ \ge\ \Bigl(1-\frac1{b^2}\Bigr)^2 m^2\frac{L_0}{n_0}.
\]
Along legal diagonal towers `L_{0,k}\to\infty` with `n_0` fixed this diverges, so no uniform `(H2)_diag` constants exist. For `G=Q8,2T` the links are genuine nonabelian `SU(2)`-valued links; for `G=Z_q` embedded diagonally in `SU(2)` this recovers the abelian diagonal-subgroup case of report Thm 4B. ∎

**Exact checks (`checks.log` §S5).** Character irreducibility verified for Q8 2D, S3 standard, S3 sign; weights normalized; `\mathbb Eχ(σ)=0`; cross moment `m²`; `\mathbb E|χ(σ)|²=1`; `Var(f_χ)≥m²` for `|S|=1,2,5,192`; exhaustive density bounds and normalization for `k=1,2` lines for Q8/S3; full conjugation invariance of the 2-line marginal for Q8; geometry counts and divergence constants as listed in §0.

---

## 3. Bridge/consumer map and red-team audit

| Result | Wall/consumer moved | Status / next needed lemma |
|---|---|---|
| Theorem 1 nonabelian `BP_loc` | mass-gap routeI `BP_loc` side of the reverse separator `(H2)+BP_loc ⇏ E`; closes the report/341/429 proof gap for all finite nonabelian `G`, incl. `Q8,2T⊂SU(2)` | `PROVED` class theorem; actual-Wilson `BP_loc` still `OPEN` |
| Restricted-Ω classification | `(H2)`+`BP_loc` vs `(H1)` vs `E` complete dichotomy in flat-coarse finite-group class; `D_Ω=15ln(N_Ω/|G|)` | `PROVED`; supplies exact minimal-Ω defect `Q8: D=15ln(9/8)` |
| Theorem 2 full-support nonabelian forward separator | Opening 38 forward `SC-W` separator: removes singular-support/abelian-only objections; links to `E+FVC+(H1)+RP ⇏ (H2)_diag` | `PROVED` class theorem; `BP_loc` for these layered laws `OPEN` |
| `(H1)+(H2)+BP_loc ⇒ E` | Not refuted: reverse has `(H1)` failing when `N_Ω>1`; forward has `(H2)` failing; `N_Ω=1` has `E` holding with negative defect | `OPEN` in pure-link class and for actual Wilson |
| Constants audit | `η_*`, `e^{2/2055}`, cubic `x_*`, `δ_*` independently recomputed; `δ_*/η_*=5.5785` | `PROVED` arithmetic; no inherited constant contradicted |

**Red-team checks performed.** (a) 2D/4D tree-gauge-fixed enumerations agree with `|Hom(Z²,G)|` and `c4(G)` for `Z2,S3,Q8`; (b) centralizer identity `c4=Σ_gc3(C(g))` exact on orders `≤12`; (c) Q8 orbit histogram `16×1+360×2` and total `376`; (d) contractible 4-cycle Q8 flat set equals the trivial gauge orbit of size `8³`; (e) spectral contraction and projection identity verified on random rational/float operators; (f) density bounds verified exhaustively, not sampled; (g) no Wilson-specific claim inferred from a constrained pure-link theorem.

**Open (explicit).** Actual finite-β 4D SU(2) Wilson `SC-W`, `FT-W`, `E`, `(H1)`, `(H2)_diag`, `BP_loc`, `(H1)+(H2)+BP_loc⇒E`, and the Clay mass gap; `BP_loc` for the full-support layered forward models of Theorem 2 (the trial `f_χ` is a winding-line average, not a Def.-83 local function); whether `N_Ω/|G|` behaves below `e^{2/2055}` for any minimal union beyond the tested groups (asymptotic group-theoretic question).

**Labels (final).** Theorem 1 (finite-`G` `BP_loc`, restricted `Ω` and dichotomy): `PROVED` (constrained pure-link class). Lemma A/B/C/D and Theorem 2: `PROVED` (constrained pure-link class). All finite-group tables and numerics: `PROVED` exact integer/centralizer identities with decimal `D` (`NUMERICAL` only in the displayed decimal log values). Actual 4D SU(2) Wilson bridges, `(H1)+(H2)+BP_loc⇒E`, and layered forward `BP_loc`: `OPEN`.

---

## 4. Credits and public output

- Internal prior art audited/cited: report/282/284, report/338/341/342/345/429, report synthesis; report composition lemma; v7 Thm 110/Haar refinement (`QUOTE` via corpus). No external unlicensed material copied; no external result supplies any bridge estimate (external scope follows report: an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0 existence only, no uniqueness/gap; Alpöge-Sussman cite-only no licence; Cohen one-phase vocabulary only; all remain non-inputs).
- Reproduce: `cd the working archive && python3 checks.py > checks.log 2>&1` (Python 3.9 stdlib only; **164 PASS / 0 FAIL**; exit 0).
- Public candidate submitted via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/WALL_BRIDGES_NONABELIAN_BPLOC_LAYERED.md` with `checks.py` attached as public-safe extra; permanent integrator owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
