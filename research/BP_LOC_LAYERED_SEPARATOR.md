# earlier report - `BP_loc(n',1)` in the deterministic common-mode layered separator: seam cancellation and the upgraded Wall-II obstruction

**Slot:** earlier report (Exploitation Reserve: Bridges/Lean/statement, C22/C23). **Workdir / all writes:** `the working archive report/` only; public candidate via `the release process/submit_public.py --wave report --slot earlier report`; `the public repository` untouched. **Date:** 2026-12-23.
**Canonical labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Main theorem (`PROVED`, constrained pure-link layered class).** Consider the deterministic common-mode layered pure-link measures of earlier report Theorem A / earlier report / earlier report, with the gauge-covariant prescription of §1 (any compact group `G` with a nontrivial character; includes `SU(2)`, `U(1)`, and every finite nonabelian `G` with a nontrivial irrep). On the 4D torus `Λ_M` (`M=bL_0`, `b=2^k`, `n_0≥2`, even `L_0≥2n_0+4`, fine cube `n'=bn_0`), these measures satisfy
   \[
   \boxed{\ BP_{\rm loc}(n',1)\quad\text{with}\quad \varepsilon=\frac{n'^4}{M^4}=\Bigl(\frac{n_0}{L_0}\Bigr)^4\ }
   \tag{0.1}
   \]
   in the exact Def.-83 sense of `research/WP2_STATEMENT_SPEC_CUBE.md` (`ϖ=1`, `ε=ϖ n'^4/L^4`, all `t≥0`, all real gauge-invariant local `f`). The proof is new and rests on two lemmas: **seam cancellation** (every cycle in the non-path-link subgraph of a contractible box has zero `σ`-holonomy; the missing check flagged in earlier report and earlier report) and **conditional product-Haar reduction** (the hidden common holonomy `σ` is eliminated from local laws), followed by the exact product-Haar ANOVA bound `E_n(F) ≥ Var(F)`.
2. **Upgraded bridge-ledger obstruction (`COUNTEREXAMPLE` in the constrained pure-link class; `PROVED` class theorem).** Together with earlier report/earlier report, Theorem 1 gives
   \[
   \boxed{\ E+\mathrm{FVC}+(H1)+\text{RP/rank-one transfer}+BP_{\rm loc}(n_k,1)\ \not\Longrightarrow\ (H2)_{\rm diag}\ }
   \tag{0.2}
   \]
   for every compact `G` with a nontrivial character, in particular `G=SU(2)`, `U(1)`, `Z_2`, `S_3`, `Q_8`, `2T`. The top split fails at one step with the exact witness `f_4`: `E'_{n'}(f_4)=0`, `Var(f_4)=v>0`, `E[f_4\mid c_b]=0`, so `C_A=+∞` (no finite `C_A>0` solves `S(n',n;C_A,C_B)`). This closes the `BP_loc OPEN` cell for the deterministic common-mode forward layered separator in the earlier report ledger (and the earlier report "separate seam-cancellation check"), showing that even the actually-sufficient local Wall-II hypothesis `BP_loc` cannot replace finite-`β` isotropic plaquette locality in `SC-W`.
3. **Ordering erratum in the inherited earlier report display (`AUDIT`, repaired here).** earlier report eq. (2.1) writes `U_e = η_e g_{v(e)}g_{v(e)+e_μ}^{-1}` (and `U^σ_e g_{v(e)}g_{v(e)+e_μ}^{-1}`). For nonabelian `G` this literal right-multiplication is **not** gauge covariant (nor path-telescoping): for `Q_8`/`S_3`, exact trials show gauge-covariance failure in `117/200` and `146/200` cases (`checks.log §6`). The gauge-covariant prescription is `U_e = g_{v(e)} U^0_e g_{v(e)+e_μ}^{-1}` (conjugation by iid Haar vertex fields `g_v`); all conclusions of earlier report Theorem A (coarse pushforward product Haar, gauge invariance, reflection positivity, rank-one transfer, `E/FVC`, `(H1)`, `E'=0`) hold unchanged with the repaired formula. All nonabelian statements in this report use the repair; abelian `Z_2`/`U(1)` are unaffected. `checks.log §6` verifies the repaired identity and path product in 200 exact trials per group.
4. **Scope / actual Wilson `OPEN`.** Every theorem here is a constrained pure-link/layered model-class result or exact finite algebra; none is an actual finite-`β` 4D `SU(2)` Wilson Gibbs-measure theorem. Actual-Wilson `E/FVC`, `(H2)_diag`, `BP_loc`, `BP`, `SC-W*`, `FT-W*`, and the Clay mass gap remain `OPEN`. The full-support latent-`τ` finite-group measures of earlier report/earlier report still have `BP_loc` `OPEN` (the present proof uses the exact deterministic seam cancellation; the latent per-line perturbation is not covered - see §7).
5. **C23 statement fidelity (`AUDIT`, no defect found in the pinned spec).** The WP2 definitions `E = (1/n^4)Σ_x ∫(f−P_xf)^2`, `K = (1/L^4)Σ_x P_x`, `IsLocal L f := ∃b s, s≤L/2 ∧ DependsOn(box b s) f`, and `BPloc(C,ϖ)` match (0.1) with `ϖ=1`, `ε=n'^4/M^4`. The proof's only geometric side conditions are `s+1<M` (automatic for `s≤M/2`, `M≥16`) and `n'^2<|S|` (automatic from `L_0≥2n_0+4`; §2). No Lean file is produced in this slot; the two finite lemmas (seam potential, ANOVA) are Lean-ready statements for C23.

---

## 1. Setting and pinned definitions

Let `G` be a compact group with Haar probability measure and a nontrivial irreducible character `χ`; put `g = Re χ` (or `χ` if real), `v := ∫ g^2 dHaar = Var_Haar(g) > 0` (`v=1` for `SU(2)` fundamental; `v=1/2` for `U(1)`; for finite `G`, `v>0` for any nontrivial irrep since `g` is nonconstant and mean zero). Fix integers `n_0≥2`, even `L_0≥2n_0+4`, `b=2^k≥2`; set `M=bL_0` (fine 4D torus side `Λ_M`), coarse side `L_0`, fine cube `n'=bn_0`. Spatial directions are `1,2,3`, time direction `0`; a spatial link is `e=(x,μ)` with base `x∈Λ_M`, `μ∈{1,2,3}`, endpoint `x+e_μ`.

**Path/non-path/special links (earlier report §2.1).** A spatial link `(x,μ)` is a **path link** iff its two transverse coordinates `{x_j : j∈{1,2,3}\setminus{μ\}}` are both divisible by `b`; let `E_path` be the set of path links (they lie on the disjoint straight block paths of the side-`b` block map `c_b`; `|E_path|=3bL_0^3` per time slice). The remaining spatial links are fibre links. Put
\[
S:=\{(x_2,x_3)\in(\mathbb Z/M\mathbb Z)^2:\ (x_2,x_3)\not\equiv(0,0)\bmod b\},\qquad |S|=M^2-L_0^2=(1-b^{-2})M^2 .
\]
For each `y∈S` the **non-path direction-1 line** `ℓ_y` is the line through `(0,y)` in direction `1`; its **special link** is `s_y:=((0,y),1)`, and all other links of `ℓ_y` are fibre.

**Deterministic common-mode layered measure (with the gauge-covariant repair of §0.3).** Per time slice `t∈Λ_M`:
- sample `σ_t∼Haar_G`, `η_e∼Haar_G` for `e∈E_path` (`t`-slice path links), and `g_v∼Haar_G` for spatial vertices `v` of the slice, all independent;
- define the un-gauged spatial field `U^{0,(t)}` by `U^{0,(t)}_e = η_e` on path links, `U^{0,(t)}_{s_y}=σ_t` for `y∈S`, and `U^{0,(t)}_e=e_G` on all other fibre links;
- impose the gauge conjugation `U^{(t)}_e := g_{v(e)} U^{0,(t)}_e g_{v(e)+e_\mu}^{-1}`.
Let `μ_sp^{(t)}` be the law of the slice spatial links, and sample temporal links `T_{t,y}∼Haar_G` i.i.d. (independent of all `σ,η,g`). The 4D measure is
\[
\mu:=\Bigl(\bigotimes_{t=0}^{M-1}\mu_{\rm sp}^{(t)}\Bigr)\otimes{\rm Haar}_{\rm temporal}.
\tag{1.1}
\]
Gauge invariance: under `U_e→φ_{v(e)}U_eφ_{v(e)+e_μ}^{-1}`, `T_{t,y}→φ_{t,y}T_{t,y}φ_{t+1,y}^{-1}`, relabel `g_v→φ_v g_v`; Haar is preserved, so `μ` is gauge invariant. Coarse pushforward: along a block path `∏U_e = g_{v_0}(η_{e_0}\cdots\eta_{e_{b-1}})g_{v_b}^{-1}`, which is Haar and independent across disjoint paths; temporal paths likewise, so `(c_b)_*μ` is product Haar on the coarse 4D torus (`(H1)` `BP(n_0,1)`). Reflection positivity and rank-one transfer hold by product-over-time slicing, so `D≡0` and `E/FVC` hold exactly (earlier report Thm A, earlier report §1.1; `earlier report` ordering replaced by the conjugation above).

**Cube chain (`WP2_STATEMENT_SPEC_CUBE.md` §2.3).** For `x∈Λ_M`, `V_x` is the set of links with base point in `x+[0,n')^4`; `P_x f := E_μ[f \mid σ(\text{links outside } V_x)]`; `K := M^{-4}∑_{x∈Λ_M}P_x`; `E_{n'}(f):=n'^{-4}∑_x E_μ[(f−P_xf)^2]`; `Var(f):=E_μ[(f−μ(f))^2]`. `IsLocal M f` means `f` depends only on links with base points in some box `b+[0,s)^4`, `s≤M/2`. `BP_loc(n',ϖ)` is Def. 83(a): for every real gauge-invariant local `f` and all `t≥0`, `‖K^t(f−μ(f))‖_2 ≤ (1−ϖ n'^4/M^4)^t ‖f−μ(f)‖_2`.

---

## 2. Lemma A - seam cancellation (non-path cycle lemma) (`PROVED`)

**Lemma A.** Let `W` be a box of vertices of the spatial torus whose set of `x_1`-coordinates is a proper consecutive arc (length `<M`). Let `H_W` be the subgraph of the spatial torus whose edges are the **non-path links** with both endpoints in `W`, each edge labelled by `σ` if it is special and by `e_G` otherwise. Then the product of labels around every cycle of `H_W` is `e_G`; equivalently, the total signed number of special edges on every cycle is `0`.

*Proof.* Project a closed walk of `H_W` to the `x_1`-coordinate. Since the arc of `x_1`-coordinates in `W` is a proper consecutive arc of `Z/M`, lifting it to integers turns the direction-1 edges inside `W` into edges of a finite path graph; directions `2,3` do not change `x_1`. The projection of the closed walk is a closed walk on a path graph, hence crosses every edge of that path equally often in both directions (each edge is a cut). Special edges are precisely the non-path direction-1 edges based at `x_1=0` (all other non-path links carry label `e_G`), and every direction-1 edge of the walk is non-path by definition of `H_W`; direction-1 edges at `x_1=0` connect the lifted coordinates `0` and `1`. Therefore the signed number of special edges equals the net forward-minus-backward crossings of the lifted edge `{0,1}`, which is `0`. ∎

*Remark (`x_1=0` may be interior if the box straddles the torus origin; the lifted path-graph argument is unchanged).* For `s≤M/2`, the vertex box of a local support has side `≤s+1≤M/2+1<M` (since `M=bL_0≥2(2n_0+4)≥16`), so Lemma A applies.

**Corollary A1 (trivializing potential).** For every such `W` there is an integer-valued potential `p:V(W)→Z` with `p(y)−p(x)=1` on every special non-path edge `x→y`, and `p(y)=p(x)` on every other non-path edge of `W`. Consequently the spatial gauge transformation
\[
h_v := \sigma^{p(v)}\qquad(v\in V(W))
\tag{2.1}
\]
satisfies `h_x U^{0}_e h_y^{-1}=e_G` for every non-path link `e=(x,y)` of `W`, and `h_x U^{0}_e h_y^{-1} = h_x η_e h_y^{-1}` for every path link `e` (with `σ` replaced slicewise by `σ_t`). ∎

---

## 3. Lemma B - hidden-`σ` elimination and conditional product-Haar form (`PROVED`)

Fix a legal geometry and a local gauge-invariant real `f` supported on links with base points in a box `B` of side `s≤M/2`. Let `W` be the vertex box of side `s+1` (Lemma A applies) and, for each time slice `t`, let `h^{(t)}` be the spatial gauge transformation (2.1) built from `σ_t` on `W`.

**Lemma B1 (`σ`-blindness of the local law).** Let `φ^{(t,y)}:=h^{(t)}_y` be the 4D gauge transformation acting on spatial links at slice `t` and on temporal links connecting slices `t,t+1`. Under the change of variables
\[
\eta'_e:=h^{(t)}_x\eta_e h^{(t)}_y{}^{-1}\ (e\in E_{\rm path}),\qquad g'_v:=h^{(t)}_v g_v,\qquad T'_{t,y}:=h^{(t)}_yT_{t,y}h^{(t+1)}_y{}^{-1},
\tag{3.1}
\]
the variables `(η'_e,g'_v,T'_{t,y})` are again independent `Haar_G` and are independent of all `(σ_t)`. The transformed configuration `h·(U,T)` is the configuration built from `(η',g',T')` and the *trivial* in-gauged field `h·U^{0,(t)}·h^{-1}` (path links `η'_e`, all fibre links `e_G`); by gauge invariance `f(U,T)=f(h·(U,T))`. In particular `E_μ[f\mid(σ_t)]=μ(f)` for every local gauge-invariant `f`.

*Proof.* For fixed `σ`, the maps are bijections by fixed group multiplications: `η_e↦h_xη_eh_y^{-1}`, `g_v↦h_vg_v`, `T↦h^{(t)}T(h^{(t+1)})^{-1}`; left/right translations preserve Haar. Distinct variables remain independent. By (2.1), `h_x U^{0}_e h_y^{-1}=e_G` on non-path links and `=h_xη_eh_y^{-1}=η'_e` on path links. Gauge invariance of `f` gives `f(U,T)=f(h·(U,T))`; since the right side depends on `(η',g',T')` and `h U^0 h^{-1}` is independent of `σ`, the conditional law of `f` given `σ` does not depend on `σ`; averaging gives `E[f\midσ]=μ(f)`. ∎

**Lemma B2 (conditional product-Haar representation).** For `σ≡e_G` (trivial in-gauged field), set `\widehat T_{t,y}:=g^{(t)}_yT'_{t,y}(g^{(t+1)}_y)^{-1}`. Then `\widehat T` is i.i.d. `Haar_G`, independent of `(η',g')`, and by 4D gauge invariance (transformation `φ=g'`)
\[
f(h·(U,T)) = f\bigl(U^{0'}(η'),\ \widehat T\bigr) =: F(η',\widehat T),
\tag{3.2}
\]
where `U^{0'}(η')` has spatial links `η'_e` on path links and `e_G` on fibre links. Moreover for every `x`:
\[
P_x f = P_x^{\rm prod}F\quad\text{a.e.},\qquad
E_{n'}(f)=E_{(σ,η',\widehat T)}\,E_{n'}^{\rm prod}(F_{\rm fixed}),
\tag{3.3}
\]
with `P_x^{prod}` the conditional expectation w.r.t. independent Haar variables on `E_path∪E_time` inside `V_x`, given all variables with base outside `V_x`.

*Proof.* The map `T'↦\widehat T=g'T'(g')^{-1}` is a bijection for fixed `g'`; conditioning on `g'`, `\widehat T` is i.i.d. Haar, hence (since its conditional law does not depend on `g'`) it is i.i.d. Haar independent of `(g',η')`. Equation (3.2) is exactly 4D gauge invariance under the gauge transformation `φ_{t,y}=g'^{(t)}_y`: it turns spatial links `g'_xU^{0'}_eg'_y{}^{-1}` into `U^{0'}_e` and temporal links `T'_{t,y}` into `\widehat T_{t,y}=g'_yT'_{t,y}(g'^{(t+1)}_y)^{-1}`. Thus `f(U,T)=F(η',\widehat T)` does not depend on `(σ,g')` at all. Now consider conditioning on the original links outside `V_x` and on `σ`. Under the bijection `(σ,η,g,T)↔(σ,η',g',\widehat T)`, the outside links are functions of `σ` and of `(η',g',\widehat T)` with base points outside `V_x` only (they never involve inside-base path/temporal variables); the inside variables `η'_e,\widehat T_e` with base in `V_x` are independent i.i.d. Haar and independent of `(σ,g')`. Since `F` depends only on `(η',\widehat T)`, averaging over `(σ,g')` and the inside variables gives `P_xf=E[F\mid\text{outside variables}]=P_x^{prod}F`, proving the first identity in (3.3); averaging over x gives the second. ∎

*`σ_t` is determined by outside links.* In each time slice `t`, `V_x` contains at most `n'^2` non-path direction-1 transverse positions `y` (base spatial cube footprint), hence at most `n'^2` special links `s_y`. Since `n'^2=b^2n_0^2 < b^2L_0^2(1-b^{-2})=(b^2-1)L_0^2=|S|` (as `L_0≥2n_0+4` gives `L_0^2>4n_0^2` and `1-b^{-2}≥3/4`), at least one special link `s_y` of each slice lies outside `V_x`, and its line product reveals `σ_t` as in §4. Thus `σ` is measurable from links outside every cube, so the conditional expectation above is over `σ` fixed by the conditioning. This is the only place `L_0≥2n_0+4` and `n_0≥2` enter.

---

## 4. Theorem 1 - `BP_loc(n',1)` for the deterministic common-mode layered separator (`PROVED`)

**Product-Haar ANOVA lemma.** Let `Y_j` (`j∈J`) be independent variables with laws `ν_j` and `F∈L^2(∏ν_j)`. Let `E_{n'}^{prod}(F)=n'^{-4}∑_{x∈Λ_M}E[(F−P_x^{prod}F)^2]`. Then
\[
E_{n'}^{\rm prod}(F)\ \ge\ \operatorname{Var}(F).
\tag{4.1}
\]
*Proof.* Decompose `F=∑_{A⊂J}F_A` into orthogonal ANOVA components (`F_A` depends on variables `A`, mean zero in each factor; `Var(F)=∑_{A≠∅}‖F_A‖²`). For a product-measure conditional expectation, `F_A−P_x^{prod}F_A=F_A` if `A∩V_x≠∅` and `0` otherwise. Hence
\[
E_{n'}^{\rm prod}(F)=\sum_{A\neq\emptyset}\|F_A\|^2\,\frac{|\{x\inΛ_M:A\cap V_x\neq\emptyset\}|}{n'^4}.
\]
Every nonempty `A` contains a link `ℓ`, and `ℓ` lies in exactly `n'^4` cubes `V_x` (one cube anchor per choice of the remaining `n'−1` coordinates in each of the four directions); all those cubes meet `A`. Thus the fraction is `≥1` for every `A≠∅`, giving (4.1). ∎

**Proof of Theorem 1.** For every local gauge-invariant real `f`:
1. By Lemma B2, `E_{n'}(f)=E_σ\,E_{n'}^{prod}(F)` (where `F` is a fixed function of i.i.d. Haar `(η',\widehat T)`, as in (3.2), and we average over the law of `σ`); by (4.1) applied conditionally on each fixed realization, `E_{n'}^{prod}(F)≥Var(F)=E[(F−E F)^2]`. By Lemma B1, `E F = μ(f)` and `Var(F)=E_μ[(f−μ(f))^2]=Var_μ(f)` (since `f` and `F(η',\widehat T)` have the same law and the latter is independent of `σ`). Hence
   \[
   E_{n'}(f)\ \ge\ \operatorname{Var}_\mu(f)
   \qquad\text{for every real gauge-invariant local }f.
   \tag{4.2}
   \]
2. Since each `P_x` is an orthogonal conditional-expectation projection on `L^2(μ)`, `K=M^{-4}∑_xP_x` satisfies `0≤K≤I` and `K\mathbf 1=\mathbf 1`. For real `f`, `⟨f,(I−K)f⟩_μ = M^{-4}∑_x E_μ[(f−P_xf)^2] = (n'^4/M^4)E_{n'}(f)` (because `E[(f−P_xf)^2]=⟨f,(I−P_x)f⟩`). By (4.2),
   \[
   \langle f,(I-K)f\rangle_\mu\ \ge\ \Bigl(\frac{n'}{M}\Bigr)^4\operatorname{Var}_\mu(f).
   \]
   Decompose `f−μ(f)` in the spectral measure of the self-adjoint contraction `K` (spectrum in `[0,1]`): `‖K^t(f−μ(f))‖_2^2 ≤ (1−ε)^{2t}‖f−μ(f)‖_2^2` with `ε=(n'/M)^4=(n_0/L_0)^4`. This is `BP_loc(n',1)` with `ε=n'^4/M^4`. ∎

*Sharpness of the exponent on local functions.* Product Haar has `BP(n,1)` with equality in (4.1) for linear/Fourier characters; the anisotropic choices of `G,b,L_0,n_0` do not enter `ε` beyond `(n_0/L_0)^4`, matching the reverse flat-refinement separator exponent `(n_0/L_0)^4` of earlier report/earlier report/earlier report.

---

## 5. Corollary - upgraded forward separator `E+FVC+(H1)+RP+BP_loc ⇏ (H2)_diag` (`COUNTEREXAMPLE` in the constrained pure-link class)

Keep the geometry of Theorem 1 and the notation `S' = {(0,y_2,y_3):(y_2,y_3)∈S}` (one vertex per non-path direction-1 line at `x_1=0`) and `S'_{\rm tr}` for those transverse positions on the time slice `t=1` (or any time slice with `t\not\equiv0\bmod b`). For `y∈S`, let `P_y(U)` be the product of spatial links along the non-path direction-1 line `ℓ_y` at slice `t=1`. Because `U_e=g_xU^{0}_eg_y^{-1}` on the line and `∏U^{0}=σ_1` (`e_G` on non-special line links), telescoping the conjugations gives
\[
P_y(U)=g_{(0,y)}\sigma_1 g_{(0,y)}^{-1}\qquad(y\in S).
\]
Hence `g_y:=g(P_y)=\operatorname{Re}\chi(P_y)=g(\sigma_1)=:X` is the same for all `y∈S`, with `E[X]=∫g\,dHaar=0`, `Var(X)=v>0`. Define the **global** gauge-invariant test function
\[
f_4(U):=\frac{1}{|S|}\sum_{y\in S}g_y(U)=g(\sigma_1)=X.
\tag{5.1}
\]
Then:
- **`E/FVC`, `(H1)`, RP, rank-one transfer:** hold by earlier report Thm A / earlier report §1.1 (with the conjugation repair); `D≡0`.
- **`BP_loc(n',1)`:** holds by Theorem 1.
- **Failure of `(H2)_diag` at the top step (`E'_{n'}(f_4)=0`, `C_A=∞`).** A 4D cube `V_x` of side `n'` meets at most `n'^2` transverse positions of `S` in slice `t=1`; since `n'^2<|S|`, there is `y_0∈S` whose entire line `ℓ_{y_0}` at slice `t=1` is disjoint from `V_x`. The outside links then determine `P_{y_0}(U)` and hence `X=g(\sigma_1)=f_4(U)`. Thus `P_x f_4=f_4` a.s. for every cube anchor `x`, so
  \[
  E'_{n'}(f_4)=n'^{-4}\sum_x E_\mu[(f_4-P_xf_4)^2]=0,\qquad \operatorname{Var}_\mu(f_4)=v>0.
  \tag{5.2}
  \]
  The side-`b` block map `c_b` uses only path links and temporal links (spatial path links have base time `0\bmod b`, so slice `t=1` spatial links are fibre links not used by `c_b`), hence `c_b` is independent of `σ_1`; therefore `E[f_4\mid c_b]=E[X]=0`, `μ(Var(f_4\mid c_b))=v`, and `E^{c_b}_{n_0}(F_{f_4})=0` with `F_{f_4}:=E[f_4\mid c_b]`. Applying the split inequality `S(n',n_0;C_A,C_B)` to `f_4` gives
  \[
  \frac{v}{C_A}+0\le 0,
  \tag{5.3}
  \]
  impossible for every finite `C_A>0` and every `C_B>0`: the sharp required constant is `C_A=+∞` at one step. Consequently `(H2)_diag` fails along every dyadic tower containing this side-`b` step (in particular the legal diagonal towers of earlier report/earlier report), while `E`, FVC, `(H1)`, reflection positivity/rank-one transfer and `BP_loc(n',1)` all hold.

**Scope.** `G=SU(2)` (fundamental `χ=Tr`, `v=1`), `U(1)` (`v=1/2`), `Z_2` (`v=1`), and finite nonabelian groups `S_3,Q_8,2T` (nontrivial irrep) are all instances. Nonabelian links are genuine `G`-valued links; no abelianness is used. This is a `COUNTEREXAMPLE` in the constrained pure-link/layered class only, not an actual finite-`β` 4D Wilson Gibbs measure, since there are no temporal plaquettes and the spatial law is singular (fibre links flat-constrained with hidden common holonomy).

*Nonlocality of `f_4` (consistency with `BP_loc`).* `f_4` depends on the line holonomy of every one of the `|S|` non-path lines in slice `t=1`; any box of side `≤M/2` meets at most `n'^2` of them and misses at least one, while `f_4` is a nonzero-weight average over all lines (and for `g` nonconstant, `f_4` is not determined by any proper subset of lines - e.g. for `SU(2)` fundamental, `E[f_4\mid\text{all lines except }y_0]=0`). Hence `f_4` is **not local** in the Def.-83 sense and does not contradict `BP_loc(n',1)`. It is exactly the orthogonal global hidden mode of the forward separator; Theorem 1 shows the slow/zero-Dirichlet mode is invisible to the local algebra that `BP_loc` tests.

---

## 6. Certified checks (`checks.py` → `checks.log`, pure stdlib, 322 PASS / 0 FAIL, exit 0)

Run from `the working archive report/`: `/usr/bin/python3 checks.py > checks.log` (~16 s). Sections:
1. **§1 Non-path cycle lemma (seam cancellation):** union-find with integer `σ`-potentials on the non-path subgraph of spatial boxes for `(M,b)=(8,2)` at side `s=2,3,4`, shifts `lo=0..2`, and all shifts `lo=-3..4` at `s=4`; and `(M,b)=(16,4)` at `s=2,4`, shifts `0,1,12`. Every cycle residual is exactly `0` (`nonzero=0` in every row; 53 cycles per `s=4` box at `b=2`, 73 at `b=4`).
2. **§2 Exact local curvature vs `σ`:** for `Q_8` and `S_3`, exact enumeration over all path-link Haar assignments for 12 single/pair plaquette clusters in a box (≤3 path variables each) gives total-variation distance `0` between curvature distributions for every `σ` (and every `σ=0` normalization); exact character sums: `Q_8` 2D irrep `∑χ=0`, `mean|χ|²=1`; `S_3` sign `∑=0`, `mean sign²=1`.
3. **§3 GF(2) probe:** for `(M,b)=(4,2)` and `(8,2)`, exact `F_2` linear algebra over all plaquettes shows the parity functional on special links lies in the row span of the path-incidence equations (rank `40` of `192` plaquettes; rank `320` of `1536` at `M=8`): no product of plaquettes with zero path boundary can carry odd `σ`-power - the abelian shadow of Lemma B1.
4. **§4 ANOVA exact rational checks:** (i) `d=1`, `L=3`, `n=2`: all `2^8=256` real functions on 3 Bernoulli variables satisfy `E_n(F)≥Var(F)` exactly, with minimum ratio `1` and equality for the 6 nonconstant linear characters; (ii) `d=2`, `L=4`, `n=2` (16 Bernoulli variables, `N=65536` configs): exact `E_n/Var` for `linear` `=1`, `x_{00}x_{11}` `=7/4`, `x_{00}x_{01}` `=3/2`, plaquette monomial `=9/4`, all `≥1`.
5. **§5 Geometry/constants:** legal rows `(n_0,L_0,b)=(2,8,2),(2,8,4),(2,8,8),(3,10,4),(2,16,2),(2,8,16)` checked exactly: `M=bL_0`, `n'=bn_0`, `|S|=(b²−1)L_0²`, footprint `n'^2<|S|` (`16<192`, `64<960`, `256<4032`, `144<1500`, …, `1024<16320`), `n'+1<M`, `ε=(n'/M)^4=(n_0/L_0)^4` (`1/256`, `81/10000`, `1/4096`, …).
6. **§6 Gauge-covariance ordering audit:** for `S_3` and `Q_8`, 200 deterministic trials each verify the repaired prescription `U_e=g_xU^0_eg_y^{-1}`: path product telescopes to `g_{\rm start}(∏U^0)g_{\rm end}^{-1}` and gauge conjugation `U→φUφ^{-1}` equals relabelling `g→φg` (`ok=True`); the literal earlier report right-multiplication `U^0_e g_xg_y^{-1}` fails gauge covariance in `146/200` (`S_3`) and `117/200` (`Q_8`) trials.

---

## 7. Red-team audit and open boundary

- **R1 (hidden mode vs BP_loc).** `f_4` is global (misses the Def.-83 local box test); `E_μ[f\midσ]=μ(f)` for local gauge-invariant `f` by Lemma B1, so `Cov_\mu(f,h)=0` for every hidden-`σ` function `h`, including `f_4`. No local/global witness pair for Thm 84(iv) exists; `BP_loc` holds, full `BP` fails.
- **R2 (do NOT claim local product-Haar marginal).** In the deterministic model, some local loop products are identically `e_G` (e.g. plaquettes containing two special links and no path link), so the local gauge-invariant marginal is *not* the product-Haar marginal of all links; only the conditional product-Haar representation of Lemma B2 after gauge elimination holds. The full-support latent-`τ` model of earlier report has exact product-Haar local marginals but lacks this gauge trivialization; its `BP_loc` remains `OPEN` (as in earlier report/earlier report).
- **R3 (box side/endpoints).** `DependsOn(box b s)` with `s≤M/2` involves links with endpoints in a vertex box of side `≤s+1≤M/2+1<M` (`M≥16`), so Lemma A's proper-arc hypothesis always holds. No wrap-around cycle can invalidate the potential.
- **R4 (σ determination).** `n'^2=(bn_0)^2<(b^2−1)L_0^2=|S|` requires `L_0>2n_0`; legal `L_0≥2n_0+4` and `n_0≥2` satisfy it strictly (`checks.log §5`). Each slice outside every cube contains a special link of `S`.
- **R5 (boundary gauge factors).** Conditioning on outside links constrains `g` at boundary vertices, but Lemma B2's change of variables moves `g` out of `F`; only inside path/temporal Haar variables remain, and those are independent of all outside links. Verified algebraically and by exact cluster enumeration.
- **R6 (K positivity).** `P_x` are orthogonal conditional-expectation projections, so `K` is self-adjoint with `0≤K≤I` (not merely a self-adjoint contraction); the spectral power bound and the local Dirichlet quotient `⟨f,(I−K)f⟩=(n'^4/M^4)E_{n'}(f)` are exact.
- **R7 (compact groups).** All arguments use only bi-invariance of Haar, gauge covariance, and conditional expectations on finite products; no Lie structure or finiteness of `G` is used. `SU(2)` and `U(1)` are covered. For finite `G`, everything is finite sums (exact cluster/character checks in §6).
- **R8 (ordering erratum).** The inherited earlier report right-multiplication formula is not gauge covariant for nonabelian `G`; we repaired it to `g_xU^0_eg_y^{-1}` and re-derived every conclusion used (`μ` gauge invariant, coarse pushforward product Haar, `E'=0` for `f_4`). earlier report/earlier report statements on nonabelian `E'=0` are unaffected (their exact-zero argument uses only exterior visibility of the line product, which holds for the repaired conjugation formula as shown).
- **R9 (does not close actual Wilson).** All statements are constrained/layered pure-link class results. In particular `(H1)+(H2)_diag+BP_loc⇒E` remains `OPEN` (flat-family members with `(H1)` have `D≤0`; earlier report/earlier report); forward-separator models have `(H1)` but fail `(H2)` and `E` holds (`D=0`), so they do not test that cell.
- **R10 (open full-support `BP_loc`).** The full-support finite-group latent-`τ` measures (`P(U_1,…,U_M|\tau)=|G|^{-M}(1+\tau m g(\prod U_i))`, earlier report/earlier report) have exact product-Haar local marginals and hidden modes orthogonal to local functions, but the inside-outside coupling through the full line product in `P_x` is not covered by Lemma B2; `BP_loc` there remains `OPEN`.
- **R11 (no Lean deliverable in this slot).** The two finite combinatorial kernels (Lemma A potential existence; ANOVA inequality (4.1) on finite products) are stated in a Lean-ready form; no `.lean` file is produced here.

---

## 8. Consumer bridge and updated ledger (mass-gap routeI / bridges)

| Statement | Status after earlier report |
|---|---|
| Deterministic common-mode layered `G`-pure-link (any compact `G` with nontrivial `χ`; incl. `SU(2)`, `U(1)`, finite nonabelian) on `Λ_M`: `BP_loc(n',1)`, `ε=(n_0/L_0)^4` | `PROVED` (Theorem 1; 322 PASS checks) |
| `E+FVC+(H1)+RP/rank-one transfer+BP_loc(n_k,1) ⇏ (H2)_diag` in constrained pure-link class | `PROVED` class theorem / `COUNTEREXAMPLE` class: `E'_{n'}(f_4)=0`, `C_A=∞` (Corollary) |
| Full-support latent-`τ` finite-`G` layered (earlier report/earlier report): `E+FVC+(H1)+RP ⇏ (H2)_diag`; `BP_loc` | separation `PROVED`; `BP_loc` `OPEN` |
| Reverse flat-constraint finite-`G` family (earlier report/earlier report/earlier report): `(H2)(1,1,1)+BP_loc(n_k,1)`, `D=15log(N_G/|G|)>2/137`, `(H1)`/full `BP` fail | `PROVED`; same `ε=(n_0/L_0)^4` as Theorem 1 |
| `(H1)+(H2)+BP_loc ⇒ E` in pure-link class | `OPEN`; no counterexample in flat family (`(H1)` forces `D≤0`) |
| Literal `FT-W`/repaired `FT-W**`/`SC-W*` for actual Wilson | `COUNTEREXAMPLE`/`PROVED` abstract; actual Wilson `OPEN` |
| Actual 4D `SU(2)` Wilson `E`, `(H2)_diag`, `BP_loc`, `SC-W*`, `FT-W*`, mass gap, Clay | `OPEN` |

**What this changes for mass-gap routeI.** `BP_loc` is the primary sufficient local hypothesis of One Cube Thm 84/Thm 66 (`BP_loc ⇒ covariance decay ⇒ torus-limit gap ≥ 16ϖ/(625e^2 n_k) ⇒ continuum gap`). The reverse separator already showed `(H2)+BP_loc ⇏ E`. Corollary 5 now shows the dual: even `E/FVC+(H1)+RP/rank-one+BP_loc` does not imply the block-spin split `(H2)_diag`. Therefore a proof of `SC-W*` for actual finite-`β` Wilson must use the isotropic plaquette curvature coupling (finite-`β` temporal-spatial plaquettes) to rule out exterior-visible hidden holonomy; reflection positivity, rank-one transfer purity, coarse `BP`, and the local cube-chain gap `BP_loc` are together insufficient.

---

## 9. Exact labels, files, and credits

- **Labels:** Theorem 1 and Lemmas A, B1, B2, A1, ANOVA: `PROVED` in the stated constrained pure-link layered class. Corollary 5: `COUNTEREXAMPLE` in the constrained pure-link class (sharp `E'=0`, `C_A=∞`) and `PROVED` class theorem. Ordering repair: `AUDIT` (`PROVED` finite identity; literal inherited formula refuted). Checks: exact finite arithmetic/certified computation. Actual-Wilson bridges, `(H1)+(H2)+BP_loc⇒E`, full-support latent `BP_loc`: `OPEN`.
- **Files:** `the working archive report/REPORT.md`, `checks.py`, `checks.log`; probe scripts listed in the header. All writes confined to `the working archive report/`. Public candidate submitted only via `the release process/submit_public.py --wave report --slot earlier report`; `the public repository` untouched.
- **Credits (read-only inputs, no external material copied):** earlier report (Theorem A layered separator), earlier report (exact `E'=0` sharpening), earlier report/earlier report/earlier report (nonabelian `BP_loc` for the reverse flat-refinement separator, `ε=(n_0/L_0)^4`), earlier report S1 (`Z_2` origin), earlier report/earlier report (seam-cancellation and `BP_loc` open flags), earlier report/earlier report (full-support latent-`τ` model), earlier report synthesis, `research/WP2_STATEMENT_SPEC_CUBE.md` (Defs. `E`, `K`, `IsLocal`, `BPloc`), `research/CUBE_AUDIT.md` (One Cube Def. 83/Thm. 84/Cor. 102 summary). External scope unchanged from the verified earlier report survey (an external public claim October Lean package existence only, no uniqueness/mass gap; Alpöge-Sussman cite-only; no actual-Wilson bridge input).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
