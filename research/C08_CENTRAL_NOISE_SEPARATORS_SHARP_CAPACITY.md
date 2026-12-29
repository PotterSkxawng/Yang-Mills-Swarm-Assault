# Concentrated central-noise nonabelian layered separators: new BP_loc rate, sharp capacity ceiling, and a rational counterexample to the fixed-character 9/64 ceiling

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (constrained pure-link layered class; compact group with a central involution `z` of order 2, in particular SU(2), `z=-I`, and finite groups such as Q8 and 2T; real central class function `g` odd under `z`, `g(zU)=-g(U)`, `Gmax=||g||_inf`, `v_p=\int g^2 p`; strictly positive continuous central probability density `p` on `G`): for the **centre-twist noise layered measure** `\mu_p` on `\Lambda_M^4` (`b=2^k\ge2`, `n_0\ge2`, even `L_0\ge2n_0+4`, `M=bL_0`, `n'=bn_0`; latent `\tau_t\in\{\pm1\}` i.i.d. uniform per time slice, `\sigma_{y,t}:=\tau_t\,\eta_{y,t}` (`\tau_t` acting via `z`) with `\eta_{y,t}\sim p` i.i.d. central on non-path columns `y\in S`, `|S|=(b^2-1)L_0^2`, line links Haar-conditioned on ordered product `\sigma_{y,t}`, all path/spatial other/temporal links i.i.d. Haar and independent across slices), one has:
     - gauge invariance; strictly positive full-support density relative product Haar on all 4D links, bounded per slice by `p_min^{|S|} \le \rho \le p_max^{|S|}` (`p_min=inf p>0`); every box of side `\le M/2` is exactly product Haar; coarse block pushforward is product Haar, so `E`, FVC, coarse `(H1)` `BP(n_0,1)`, reflection positivity and rank-one time transfer hold exactly.

     - **new BP_loc theorem:** with `a_\rho(p)=\int p(h)\chi_\rho(h)\,dHaar(h)` and `\Lambda_*(p):=\max_{\rho\ne1}|a_\rho(p)|/d_\rho<1`, `BP_loc(n',1-\Lambda_*(p)^2)` holds with contraction exponent `(1-\Lambda_*(p)^2)n'^4/M^4`. This is a new exact rate for arbitrary real class functions (odd sector) and SU(2) classes, distinct from the linear-tilt rate `1-m^2\Lambda(g)^2\rho_K`.
     - **capacity theorem:** `f_4(U)=|S|^{-1}\sum_{y\in S}g(\sigma_{y,t=1})` has `E f_4=0`, `E[f_4\mid c_b]=0`, `Var(f_4)=v_p/|S|+(1-1/|S|)c^2` with `c=\int g\,p`, and `E'_{n'}(f_4)\le v_p b^4 n_0/((b^2-1)^2L_0)`. Hence every composite split forces
       \[
       C_A\ \ge\ \Bigl[R+\frac{1-R}{|S|}\Bigr]\frac{(b^2-1)^2}{b^4}\frac{L_0}{n_0},\qquad R:=\frac{c^2}{v_p}\in[0,1],
       \]
       so `(H2)_diag` fails along `L_0\to\infty`. The coefficient obeys the sharp ceiling `C_A\ge (1-b^{-2})^2 L_0/n_0` at `R=1` (numerically `9/16` at `b=2`).
  2. `PROVED` sharpness: for `G=SU(2)`, `g=Tr_fund`, `p` a mollified/concentrated central density near the conjugacy class `Tr U=1` (`\theta=\pi/3`), `c\to1`, `v_p\to1`, `R\to1`, and `\Lambda_*(p)\to\max_{\ell\ge1}|\chi_\ell(1)|/(\ell+1)=1/2` exactly (character sequence at `t=1`: `1,1,0,-1,-1,0` periodic; max ratio `1/2` at `\ell=1`). Thus the capacity coefficient approaches `9/16` at `b=2` while `BP_loc(n',1-\Lambda_*(p)^2)` remains bounded below near `3/4`; no discontinuous sign-like class-function sequence is needed.
  3. `COUNTEREXAMPLE` (exact rational; constrained pure-link layered class; scope: universality of the earlier report fixed-character ceiling across admissible latent kernels; not a refutation of earlier report Theorem 1, whose hypotheses fix the linear-tilt kernel `q_\tau=(1+\tau m g)dHaar`): with `G=SU(2)`, `g=Tr_fund`, `p_2(t)=(1+t/2)^2/(5/4)` and its strictly positive mixture `p_\delta=(99/100)p_2+1/100` (`p_min=1/100`, `p_max=1589/500`), one has exact
     `c=99/125`, `v_p=599/500`, `R=39204/74875`, `\Lambda_*(p_\delta)=99/250`, `BP_loc(n',52699/62500)` (uniform, `>3/4`), and capacity coefficient at `b=2`
     `(9/16)R = 88209/299500 \approx 0.294521 > 9/64 \approx 0.140625 = \max_{m<1/2} m^2 v(b^2-1)^2/b^4` in the earlier report linear-tilt family for `Tr_fund`. Exact polynomial sequence `q(t)^k`, `q(t)=1-(t-1)^2/9`, gives `k=7`: `R=49053573366/79859386855` (`0.61425`), capacity coefficient `220741080147/638875094840 \approx 0.34551`, `\Lambda=90419/241643`, BP_loc rate `50215743888/58391339449 \approx 0.8600`; exact checks certify monotonicity toward `9/16` and `\Lambda<1/2`.
  4. `OPEN` scope: actual finite-beta 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `E`, FVC, uniform `\lambda_min^\perp`, mass gap, Clay remain `OPEN`. The actual-Wilson avoiding property is unchanged: quantitative volume-uniform plane-`(1,4)` plaquette curvature coupling on non-path columns. The new family still has independent time slices/no temporal plaquettes; earlier report skeleton and weak-isotropic reweighting counterexamples apply with `c^2` in place of `m^2v^2`.
- **Scope.** Constrained pure-link layered measures on the 4D torus with compact/finite group links (SU(2), Q8, 2T, ...); exact finite/compact operator algebra and exact rational checks. No actual finite-beta Wilson theorem, continuum, mass-gap or Clay claim.
- **Constants.** `\Lambda_*(p)=\max_{\rho\ne1}|a_\rho(p)|/d_\rho`; `R=c^2/v_p`; capacity coefficient `[R+(1-R)/|S|](b^2-1)^2/b^4`; p2: `c=4/5,v_p=6/5,R=8/15,\Lambda=2/5,rate=21/25,coeff=3/10`; p2 mixture `\delta=1/100`: `c=99/125,v_p=599/500,R=39204/74875,\Lambda=99/250,rate=52699/62500,coeff=88209/299500`; q7: `R=49053573366/79859386855,coeff=220741080147/638875094840,\Lambda=90419/241643,rate=50215743888/58391339449`; Q8 witness: `p(1)=3,p(-1)=1/8,p(other)=13/16`, `\Lambda=23/64`, `c=23/32`, `v_p=25/16`, `R=529/1600`, `rate=3567/4096`; ceiling `(1-b^-2)^2`, `9/16` at b=2; report linear-tilt `Tr_fund` max `9/64`.
- **Files.** `REPORT.md` (this file); `checks.py` (pure Python 3 stdlib, exact `Fraction`/integer arithmetic, deterministic, no external reads); `checks.log` (**133 PASS / 0 FAIL**, exit 0).
- **One-line public summary.** A new full-support central-noise nonabelian layered separator family gives a new exact `BP_loc(n',1-\Lambda_*(p)^2)` theorem, saturates the `9/16` capacity ceiling with the continuous SU(2) fundamental character at uniform `BP_loc` rate near `3/4`, and yields an exact rational witness strictly above the fixed-character `9/64` linear-tilt ceiling.
- **Opening exploited.** earlier report Theorem 1's claim of a sharp universal coefficient ceiling `m^2v(b^2-1)^2/b^4\le(1-b^-2)^2` for the linear-tilt latent-`\tau` family (fixed-character `Tr_fund` max `9/64` at b=2, approached to `9/16` only by a sign-like discontinuous SU(2) class-function sequence), plus earlier report/147's operator-norm observation `\Lambda(g)=\max_\rho|c_\rho|/d_\rho`. Exploited by replacing the linear tilt with a general central-noise kernel `q_\tau(\sigma)=p(\tau^{-1}\sigma)` and computing the exact response norm `\Lambda_*(p)` and ratio `R=c^2/v_p`.
- **Result -> ledger status change (C08-L3).** Real-class/SU(2) layered separator extension gains a new full-support kernel family with an exact BP_loc/capacity tradeoff; the `9/16` ceiling is now approached by a continuous SU(2) character at rate near `3/4`; the fixed-`g` `9/64` coefficient ceiling is refuted across admissible kernels by the rational witness `88209/299500`; avoiding-property verdict stands qualitatively and the quantitative actual-Wilson estimate remains `OPEN`.

---

## 1. Model and exact structural properties

Let `G` be a compact group with Haar probability and a central involution `z` of order `2` (`z^2=e`, `z\in Z(G)`). The main instances are `G=SU(2)`, `z=-I`, and finite subgroups `Q8, 2T\subset SU(2)`. Let `g:G\to\mathbb R` be a real central class function with mean zero on Haar, odd under `z`: `g(zU)=-g(U)`, and finite `Gmax=||g||_inf>0`; put `v_p:=\int g^2 p\,dHaar` for a central probability density `p`. Assume `p` is continuous, central (`p(hUh^{-1})=p(U)`), and strictly positive (`p_min:=\inf p>0`); put `p_max:=\sup p<\infty`.

Geometry: `b=2^k\ge2`, `n_0\ge2`, even `L_0\ge2n_0+4`, `M=bL_0`, `n'=bn_0`. On the 4-torus `\Lambda_M^4` with direction-1 lines `\ell_{y,t}` indexed by `y\in(\mathbb Z_M)^2`, `t\in\mathbb Z_M`, let
\[
S=\{y\in(\mathbb Z_M)^2:(y_2,y_3)\notin(b\mathbb Z_{L_0})^2\},\qquad |S|=M^2-L_0^2=(b^2-1)L_0^2,
\]
and `P=(\mathbb Z_M)^2\setminus S` the path columns (`|P|=L_0^2`). Legal geometry gives `n'^2<|S|` and `n'<M/2`.

**Centre-twist noise layered measure `\mu_p`.**
- Time slices `t` are independent.
- In slice `t`, draw `\tau_t\in\{+1,-1\}` uniformly. For `y\in S`, draw `\eta_{y,t}` i.i.d. with law `p(\eta)\,dHaar(\eta)` (central), set `\sigma_{y,t}:=\tau_t\,\eta_{y,t}` (with `\tau_t` acting via `z`; notation identified as element `\tau_t z\in\{e,z\}`). Conditional on `(\sigma_{y,t})`, draw the `M` links on each line `\ell_{y,t}` i.i.d. Haar conditioned on their ordered product being `\sigma_{y,t}`.
- All direction-1 links on path columns `P`, all spatial links in directions `2,3`, and all temporal links are i.i.d. Haar independent of everything else. There are no temporal plaquettes.

**Proposition 1 (`PROVED`, structural properties).**
1. *Gauge invariance.* Conditional on `\tau_t`, the law of the `M` links on a non-path line has density `p(\tau^{-1}U_1\cdots U_M)` relative to Haar`^M`. Under a gauge transformation, the closed-line ordered product is conjugated at its base vertex and `p(\tau^{-1}hPh^{-1})=p(\tau^{-1}P)` because `p` and `\tau` are central. Haar is gauge invariant; hence `\mu_p` is gauge invariant.
2. *Full support and density bounds.* Conditional on `\tau_t`, the map `(\eta_y)\mapsto(\sigma_y=\tau_t\eta_y)` has density `\prod_{y\in S}p(\tau_t^{-1}\sigma_y)`; integrating `\tau_t` gives spatial-slice density `\int\prod_{y\in S}p(\tau^{-1}\sigma_y)\ge p_min^{|S|}` and `\le p_max^{|S|}` relative to Haar on the non-path line products (and hence on all spatial links). The 4D density relative product Haar (with path/spatial-other/temporal Haar factors) is bounded by `p_min^{M|S|}` and `p_max^{M|S|}`; in particular full support with strictly positive density.
3. *Product-Haar local marginals.* Conditional on `\tau_t`, for any proper subset of links on a line, integrating the complementary links gives `\int p(\tau^{-1}U_{subset}R)\,dHaar(R)=1`, independent of `U_{subset},\tau_t` (and across lines independence given `\tau_t`). Every box of side `\le M/2` meets each direction-1 line in at most `M/2<M` links, a proper subset; all other links are Haar. Hence `\mu_p` restricted to every box of side `\le M/2` is exactly product Haar. In particular `Var(f)=\int f^2` for mean-zero local `f` supported in such a box, and product-Haar Peter-Weyl basis modes are orthonormal in `L^2(\mu_p)`.
4. *Coarse pushforward and bridge properties.* `c_b` uses direction-1 path blocks on columns `P` (Haar), direction-2/3 blocks (Haar) and temporal blocks (Haar), all independent of `(\tau_t,\eta_{y,t})` on `S`. Disjoint block paths are Haar and independent; hence `(c_b)_*\mu_p` is product Haar on the coarse torus, giving coarse `(H1)` `BP(n_0,1)`. Independent time slices with temporal links i.i.d. Haar and no temporal plaquettes give rank-one time transfer (`\theta_i\equiv0`), `D=0`, and exact `E`/FVC; product-over-time slicing gives reflection positivity.

Thus this family has every structural property used in the forward separator (full support, strictly positive density, exact product-Haar local marginals, coarse `(H1)`, `E`/FVC, RP, rank-one transfer) and additionally a new nontrivial correlation mechanism.

## 2. New BP_loc theorem for central-noise kernels

For a real central density `p`, define the Fourier coefficients `a_\rho(p):=\int p(h)\,\chi_\rho(h)\,dHaar(h)` over irreducible characters `\chi_\rho` of dimension `d_\rho`, and
\[
\Lambda_*(p):=\max_{\rho\ne 1}\frac{|a_\rho(p)|}{d_\rho}\in[0,1].
\]
For `p` strictly positive, `\Lambda_*(p)<1` on SU(2) and finite groups (for finite groups, nontrivial 1D characters can attain `|a_\rho|=1` only if `p` is supported on a sign; strict positivity on all elements prevents this). For example `p_2` below has `\Lambda_*=2/5`, `p_\delta` has `99/250`, and the class-`\pi/3` limit has `1/2`.

**Theorem 1 (`PROVED`, exact BP_loc rate).** In the centre-twist noise layered model on a legal 4D torus, for every real gauge-invariant local `f` supported in a box of side `\le M/2`,
\[
E_{n'}(f)\ :=\ n'^{-4}\sum_{x\in\Lambda_M^4} E_{\mu_p}\bigl[(f-P_xf)^2\bigr]\ \ge\ \bigl(1-\Lambda_*(p)^2\bigr)\,\operatorname{Var}_{\mu_p}(f).
\]
Equivalently `BP_loc(n',1-\Lambda_*(p)^2)` holds with contraction exponent `(1-\Lambda_*(p)^2)n'^4/M^4` for all `t\ge0` and all real gauge-invariant local `f`.

*Proof.* Fix a cube `V_x` of side `n'` and a time slice `t` it meets. At most `n'^2` non-path lines of `S` meet `V_x`; call them hit lines `H_t`; each hit line is met in `n'` links, a proper subset of its `M` links. For a hit line write `\sigma_y=P_{in}D_{out}` with `P_{in}` the product of the `n'` links inside `V_x` and `D_{out}` the product of the remaining `M-n'` links outside.

Condition on `\tau_t` and all links outside `V_x`. For each hit line, integrating over the links inside `V_x` (on which the only change of measure is the factor `p(\tau_t^{-1}P_{in}D_{out})`, which integrates to `1` over `P_{in}`) shows that the conditional expectation of a function of the line has the response form
\[
(T_\tau\phi)(D):=\int_{G^{n'}}\phi(U)\,p(\tau^{-1}U_1\cdots U_{n'}D)\,dHaar(U_1)\cdots dHaar(U_{n'}).
\]
If `\phi` is trivial on at least one of the `n'` inside links, integrating that link over Haar collapses the density to `1` and the remaining mean-zero factor integrates to `0`. If `\phi` is nontrivial on all `n'` links, put `h(P):=E[\phi(U)\mid U_1\cdots U_{n'}=P]`; then `\|h\|_2\le\|\phi\|_2` (orthogonal projection) and
\[
(T_\tau\phi)(D)=\int_G h(P)\,p(\tau^{-1}PD)\,dHaar(P).
\]
This is convolution by the translated central density `p_\tau(X)=p(\tau^{-1}X)`. On the irrep `\rho`, its Fourier transform is `\int p(\tau^{-1}X)\rho(X)\,dHaar(X)=\rho(\tau)\int p(Y)\rho(Y)\,dHaar(Y)=\rho(\tau)\,(a_\rho(p)/d_\rho)\,I` by Schur's lemma and centrality of `p`; its operator norm on nontrivial Fourier modes is exactly `|a_\rho(p)|/d_\rho\le\Lambda_*(p)`, and the trivial mode acts as `1`. On a hit line, a product-Haar basis mode either has a trivial factor on the whole line (mapped to the constant `1`, outside sector) or a nontrivial mode on every one of the `n'` inside links (mapped to the nontrivial sector with norm `\le\Lambda_*(p)`); if it is nontrivial on a proper nonempty subset of the `n'` inside links, its response is `0`. On multiple hit lines, the response is the tensor product of the single-line maps, with norm `\le\Lambda_*(p)^{|T|}\le\Lambda_*(p)` for the active set `T\ne\emptyset`; trivial/nontrivial sectors are orthogonal.

Now expand a local gauge-invariant `f` in the product-Haar orthonormal Peter-Weyl basis on its support box `B` (legal because `\mu_p|_B` is Haar). Split `f=f_{out}^x+f_{in}^x`, where `f_{out}^x` contains modes whose support is disjoint from `V_x`; `P_xf_{out}^x=f_{out}^x`. Both parts are identical in `L^2(\mu_p)` and in Haar on `B`, and orthogonal. For each fixed `\tau`, the map `P_x^\tau` (conditional expectation given outside links under the `\tau`-conditional law) satisfies
\[
\|P_x^\tau f_{in}^x\|_{L^2(\mu_{\tau})}\ \le\ \Lambda_*(p)\,\|f_{in}^x\|_{L^2(\mu_\tau)}=\Lambda_*(p)\,\|f_{in}^x\|_{Haar}.
\]
Averaging over the posterior of `\tau` given outside links (Jensen/orthogonal conditional expectation):
\[
\|P_x f_{in}^x\|_{L^2(\mu_p)}^2=E_{outside}\bigl|E_{\tau|outside}[P_x^\tau f_{in}^x]\bigr|^2
\le E_{\tau}\|P_x^\tau f_{in}^x\|_{L^2(\mu_\tau)}^2
\le\Lambda_*(p)^2\|f_{in}^x\|_{Haar}^2.
\]
Since `P_x` is the orthogonal projection in `L^2(\mu_p)`,
\[
\|f-P_xf\|_{L^2(\mu_p)}^2=\|f_{in}^x-P_xf_{in}^x\|^2
\ge\bigl(1-\Lambda_*(p)^2\bigr)\|f_{in}^x\|_{Haar}^2.
\]
Every nonconstant product-Haar basis mode has nonempty support, and every fixed 4D link lies in exactly `n'^4` translated cubes `V_x`; hence
\[
n'^{-4}\sum_x\|f_{in}^x\|_{Haar}^2\ \ge\ \sum_{\text{modes}}|c_\phi|^2=\operatorname{Var}_{\mu_p}(f)
\]
(using product-Haar marginal on `B`). Summing gives `E_{n'}(f)\ge(1-\Lambda_*(p)^2)\operatorname{Var}(f)`. Finally `K=M^{-4}\sum_xP_x` is a self-adjoint contraction with `\langle f,(I-K)f\rangle=(n'^4/M^4)E_{n'}(f)`, and the spectral theorem gives `\|K^t(f-\mu_p f)\|_2\le(1-(1-\Lambda_*(p)^2)n'^4/M^4)^t\|f-\mu_p f\|_2`. ∎

*Relation to prior rates.* In the linear-tilt family `q_\tau=(1+\tau m g)dHaar`, the response norm is `m\Lambda(g)`, giving `BP_loc(n',1-m^2\Lambda(g)^2\rho_K)`. Here the density is a general probability density `p` on the product, the response norm is the central-density Fourier norm `\Lambda_*(p)`, and the rate is geometry-uniform `1-\Lambda_*(p)^2` (the posterior concentration factor is absent in this conservative bound; it can only improve the actual finite-geometry rate). For `p_2` mixture the exact certified rate is `52699/62500`; for the class-`\pi/3` concentrated sequence the limit is `3/4`.

## 3. Capacity theorem and sharp ceiling

Let `f_4(U):=|S|^{-1}\sum_{y\in S}g(\sigma_{y,t=1}(U))` be the hidden winding-line average on a non-block time slice `t=1` (all direction-1 links there are outside the coarse block paths; `c_b` is independent of the non-path latents).

**Theorem 2 (`PROVED`, exact hidden-mode capacity).** In the setting above, for every strictly positive central density `p` and every real central class function `g` odd under the central involution `z`:
1. `E_{\mu_p} f_4=0` and `E_{\mu_p}[f_4\mid c_b]=0`.
2. With `c:=\int g\,p` and `v_p:=\int g^2 p`,
   \[
   \operatorname{Var}_{\mu_p}(f_4)=\frac{v_p}{|S|}+\Bigl(1-\frac1{|S|}\Bigr)c^2.
   \]
3. For every cube `V_x` of side `n'`,
   \[
   E'_{n'}(f_4):=n'^{-4}\sum_x\|f_4-P_xf_4\|_{L^2(\mu_p)}^2\ \le\ \frac{v_p\,b^4 n_0}{(b^2-1)^2 L_0}.
   \]
4. Consequently every composite split `S(n',n_0;C_A,C_B)` forces
   \[
   C_A\ \ge\ \Bigl[R+\frac{1-R}{|S|}\Bigr]\frac{(b^2-1)^2}{b^4}\frac{L_0}{n_0},\qquad R:=\frac{c^2}{v_p}\in[0,1],
   \]
   which diverges as `L_0\to\infty` with `n_0,b` fixed. Thus `(H2)_diag` fails while `E`, FVC, coarse `(H1)`, RP/rank-one transfer and `BP_loc(n',1-\Lambda_*(p)^2)` hold.

*Proof.* For `\tau=\pm1` central, `g(\tau\eta)=\tau g(\eta)` (oddness), and `\eta\sim p` gives `E[g(\sigma_y)\mid\tau]=\tau c`, `E[g(\sigma_y)^2]=v_p`; averaging over uniform `\tau` gives zero mean and cross moment `E[g(\sigma_y)g(\sigma_{y'})]=\frac12[(c)^2+(-c)^2]=c^2` for `y\ne y'`. Hence the variance formula. `c_b` is a function of path/temporal/other Haar links independent of `\tau` and `\eta`, so `E[f_4\mid c_b]=E f_4=0`.

For a cube `V_x`: if its time interval avoids `t=1`, `f_4` is outside-measurable, `P_xf_4=f_4`, contribution `0`. Otherwise `V_x` meets at most `n'^2` lines of `S` in slice `t=1`; for every non-hit line the entire line is outside `V_x`, so `g(\sigma_y)=(g\circ \text{line product})` is outside-measurable. Therefore
\[
f_4-P_xf_4=\frac1{|S|}\sum_{y\in H_t}\bigl(g(\sigma_y)-P_xg(\sigma_y)\bigr),
\]
where `H_t` is the set of hit lines. Because `P_x` is an orthogonal projection in `L^2(\mu_p)`, `\|(I-P_x)g(\sigma_y)\|_2\le\|g(\sigma_y)\|_2=\sqrt{v_p}`; the triangle inequality gives `\|f_4-P_xf_4\|_2\le(n'^2/|S|)\sqrt{v_p}`. There are `n'M^3` cube anchors whose time interval contains `t=1`, so
\[
E'_{n'}(f_4)\le n'^{-4}(n'M^3)\frac{n'^4 v_p}{|S|^2}=\frac{v_p n'M^3}{|S|^2}=\frac{v_p b^4 n_0}{(b^2-1)^2L_0}.
\]
Since `E[f_4\mid c_b]=0`, the composite split gives `\operatorname{Var}(f_4)/C_A\le E'_{n'}(f_4)`, hence the stated `C_A` bound after substituting `|S|=(b^2-1)L_0^2`. ∎

**Remark (general real class functions).** For an arbitrary real central class function `g`, decompose `g=g_+ + g_-` under `U\mapsto zU` (`g_-(zU)=-g_-(U)`). The symmetric `\tau` mixture has marginal `\bar p=(\bar p+p(z\cdot))/2`; centering `g` by its `\bar p`-mean leaves cross covariance `c_-^2` with `c_-:=\int g_- p`, while `g_+` contributes only independent variance. Thus the same theorem holds with `c^2` replaced by `c_-^2`; this vanishes for centre-even `g` (e.g. the SU(2) adjoint character), for which the linear-tilt earlier report kernel remains the applicable construction. The SU(2) fundamental trace `Tr_fund` and spin-3/2 classes are centre-odd and fall in the main theorem.

**Theorem 3 (`PROVED`, sharp ceiling and saturation by a continuous SU(2) class).**
1. For every `p,g` in Theorem 2, `0\le R\le1` by Cauchy-Schwarz, and the forced lower-bound coefficient is at most `(1-b^{-2})^2` (numerically `9/16` at `b=2`). For fixed `m` and fixed `L_0\to\infty` the leading coefficient is `R(1-b^{-2})^2`.
2. Let `G=SU(2)`, `g=Tr_fund` (`Gmax=2`, `g(-U)=-g(U)`), and let `p_n` be any sequence of strictly positive central probability densities converging weakly to the uniform Haar measure on the conjugacy class `\{U: Tr U=1\}` (`\theta=\pi/3`). Then
   \[
   c_n\to g(\theta=\pi/3)=1,\qquad v_{p_n}\to1,\qquad R_n\to1,
   \]
   and
   \[
   \Lambda_*(p_n)\to \max_{\ell\ge1}\frac{|\chi_\ell(1)|}{\ell+1}=\frac12,
   \]
   so for every `\varepsilon>0` eventually `R_n>1-\varepsilon` and the forced capacity coefficient at `b=2` exceeds `(1-\varepsilon)(9/16)`, while `BP_loc(n', 1-\Lambda_*(p_n)^2)` holds with rate `>3/4-\varepsilon`.
3. *Proof of the character ratio.* For SU(2) characters `\chi_\ell(t)=U_\ell(t/2)` (`d_\ell=\ell+1`), the recurrence `\chi_{\ell+1}(t)=t\chi_\ell(t)-\chi_{\ell-1}(t)` at `t=\chi_1(1)=1` gives the periodic sequence `\chi_\ell(1):1,1,0,-1,-1,0,\ldots` (period 6). For `\ell\ge1`, `|\chi_\ell(1)|/(\ell+1)` equals `1/2` at `\ell=1`, `1/4` at `\ell=3`, `1/5` at `\ell=4`, `1/7` at `\ell=6`, `1/8` at `\ell=7`, etc., and never exceeds `1/2`; weak convergence gives `a_\ell(p_n)=\int p_n\chi_\ell\to\chi_\ell(\theta=\pi/3)`, and boundedness `|a_\ell|/(\ell+1)\le1` with exhaustiveness of the finite cases gives `\Lambda_*(p_n)\to1/2`.

Thus the familiar numerical ceiling `9/16` (`b=2`) is saturated in the limit by a single continuous SU(2) class function `Tr_fund` in the centre-twist family, without requiring sign-like discontinuous class functions; the price is only `BP_loc` rate bounded below near `3/4`, not tending to `0`. In the earlier report linear-tilt family, by contrast, `Tr_fund` has `v=1`, `Gmax=2`, `m<1/2`, so the coefficient is `<m^2(9/16)<9/64` at `b=2`.

## 4. Exact rational witnesses and counterexample to the fixed-character 9/64 ceiling

**p_2-density.** On SU(2) let `t=Tr_fund(U)=2\cos\theta`; Haar moments are `E[t^{2r}]=C_r` (Catalan), odd moments `0`. Set
\[
p_2(t):=\frac{(1+t/2)^2}{E[(1+t/2)^2]}=\frac{1+t+t^2/4}{5/4}=1+\frac45\chi_1(t)+\frac15\chi_2(t),
\]
where `\chi_1=t` (spin 1/2) and `\chi_2=t^2-1` (spin 1). Exact:
\[
c=\int t\,p_2=\frac45,\quad v_p=\int t^2p_2=\frac65,\quad R=\frac{8}{15},\quad \Lambda_*(p_2)=\frac25,\quad 1-\Lambda_*^2=\frac{21}{25},\quad \frac{9}{16}R=\frac{3}{10}.
\]
`p_2` vanishes only at `t=-2`; mix with Haar to make it strictly positive everywhere:
\[
p_\delta=(1-\delta)p_2+\delta,\qquad \delta=\frac1{100}.
\]
Then `p_\delta\ge1/100>0`, `p_\delta\le1589/500`, and exact:
\[
c=\frac{99}{125},\quad v_p=\frac{599}{500},\quad R=\frac{39204}{74875},\quad \Lambda_*(p_\delta)=\frac{99}{250},\quad \text{BP rate}=1-\Lambda_*^2=\frac{52699}{62500},
\]
\[
\text{capacity coefficient at }b=2=\frac{9}{16}R=\frac{88209}{299500}\approx0.2945208681.
\]
Since `88209/299500 > 9/64 = 0.140625`, this full-support, product-Haar-local, `BP_loc(n',52699/62500)` layered nonabelian separator with `g=Tr_fund` forces a capacity coefficient strictly larger than the largest coefficient `<9/64` available in earlier report's linear-tilt kernel at the same `g` and `b=2` (`m<1/2`, `v=1`). This is a `COUNTEREXAMPLE` to the universality of the fixed-character `9/64` ceiling across admissible kernels, not to earlier report Theorem 1 (which explicitly fixes `q_\tau=(1+\tau m g)dHaar` and `mGmax<1`). It also demonstrates that `9/16` is not solely a sign-character/discontinuous-class phenomenon.

**Concentrating polynomial sequence.** Set `q(t):=1-(t-1)^2/9=(8+2t-t^2)/9`, so `0\le q\le1` on `[-2,2]`, with unique maximum `q(1)=1`. Define `p_k:=q^k/E[q^k]` (degree `2k` polynomial, nonnegative on `[-2,2]`, zero only at `t=-2`), and for strict positivity mix `p_k^{(\delta)}=(1-\delta)p_k+\delta` (`\delta=1/1000`). Exact rational computation in `checks.py` gives:

| `k` | `R_k` | capacity coefficient `(9/16)R_k` | `\Lambda_*(p_k)` | BP rate `1-\Lambda^2` |
|---:|---:|---:|---:|---:|
| 1 | `2/21` | `3/56` | `1/7` | `48/49` |
| 3 | `28322/79605` | `14161/70760` | `119/435` | `175064/189225` |
| 5 | `51308450/99268757` | `230888025/794150056` | `5065/15043` | `200637624/226291849` |
| 7 | `49053573366/79859386855` | `220741080147/638875094840` | `90419/241643` | `50215743888/58391339449` |

All rows satisfy `R_k<1`, `R_k` and the coefficient strictly increasing, `\Lambda_*(p_k)<1/2` (`>3/4` BP rate), and `k=7` already exceeds both `9/64` and the `p_2` mixture coefficient (`R_7\approx0.61425`, coefficient `\approx0.34551`). The exact mixed `k=7,\delta=1/1000` witness has `\Lambda=90328581/241643000`, `R=8159252545473561/13311185746219750`, capacity coefficient `73433272909262049/212978971939516000\approx0.34479`, BP rate `50232086903526439/58391339449000000\approx0.8603`; all values are strictly positive/full-support. As `k\to\infty`, `p_k` concentrates at `t=1` (conjugacy class `\theta=\pi/3`), so Theorem 3 applies with limit `R=1`, `\Lambda_*=1/2`, coefficient `9/16`, BP rate `3/4`.

**Finite-group exact witness (Q8).** To certify that the mechanism is genuinely nonabelian and works on a finite nonabelian group, take `G=Q8`, `g=\chi_{2D}` (`2` at `1`, `-2` at `-1`, `0` on the other six elements), central density `p(1)=3`, `p(-1)=1/8`, `p(other)=13/16` (values relative to counting; mean over 8 elements is `1`, `p>0`). `checks.py` verifies by exact enumeration: `p` is central and gauge-invariant on line products, proper-subset marginals are product Haar, `E g(\sigma)=0`, `E g(\sigma)^2=25/16`, `E g(\sigma_1)g(\sigma_2)=529/1024=(23/32)^2`, `R=529/1600`, Fourier coefficients `a_{1D}=3/16` (three nontrivial 1D irreps), `a_{2D}=23/32`, so `\Lambda_*(p)=\max(3/16,23/64)=23/64`, exact `BP_loc` rate `3567/4096`, and finite-`|S|=192` capacity coefficient `307917/1638400\approx0.1879` (exceeding e.g. the `p_2` finite-size analogue and positive).

## 5. Actual-Wilson avoiding property: what changes and what does not

The new family has full support, strictly positive density, exact product-Haar local marginals, coarse `(H1)`, `E`/FVC, RP, rank-one transfer, and a uniform-in-geometry `BP_loc(n',1-\Lambda_*(p)^2)` with rate as high as `52699/62500` (`p_2` mixture) or `\approx0.860` (`q^7` mixture), yet `(H2)_diag` fails with `C_A\gtrsim0.29\,L_0/n_0` (and the coefficient tending to `9/16` in the concentrated limit). Thus adding a genuinely nonabelian, product-Haar-local, strictly full-support latent kernel does not restore `(H2)_diag`; the obstruction is structural to independent time slices/no temporal plaquettes and non-path winding holonomies.

earlier report's two qualitative counterexamples remain valid for this family:
- *Skeleton temporal coupling (Theorem 3 of earlier report):* reweighting by any positive bounded gauge-invariant `w` depending on plaquettes not touching non-path direction-1 lines leaves the non-path latent law unchanged, hence preserves `E[f_4|c_b]=0`, `Var(f_4)\ge c^2`, `E'_{n'}(f_4)\le v_p b^4n_0/((b^2-1)^2L_0)` and the divergent `C_A` bound.
- *Weak isotropic plaquette coupling (Theorem 4 of earlier report):* the same bounded-density perturbation proof with `|f_4|\le Gmax` gives `E_mu[Var_mu(f_4|c_b)]\ge(5/8)c^2` and `C_A\ge[(5/8)c^2(b^2-1)^2/(Gmax^2b^4)]L_0/n_0\to\infty` if `eps\asymp L_0^{-4}`.

Therefore the exact avoiding property is unchanged: **quantitative volume-uniform plane-(1,4) plaquette curvature coupling on the non-path columns carrying the hidden winding-line holonomies**. Actual finite-`\beta_W` 4D SU(2) Wilson has the same positive `\beta_W` on every plaquette in all six planes, including every plane-(1,4) plaquette on non-path columns, so it lies outside all these counterexample families; but no quantitative lower bound sufficient for `(H2)_diag`, `(H1)`, `BP_loc`, `E`/FVC or mass gap is proved here. All actual-Wilson targets remain `OPEN`.

## 6. Exact checks and reproducibility

Run `python3 checks.py > checks.log` in this report directory (pure Python 3 standard library; exact `Fraction`/integer arithmetic; deterministic; no file/network reads). Final log: **133 PASS / 0 FAIL**, exit 0.

- **A. SU(2) Haar algebra (14 checks):** Catalan moments `1,1,2,5,14,42,132,429`; characters `\chi_\ell(t)` via recurrence; exact orthonormality `E\chi_l^2=1`, `E\chi_l\chi_m=0` for `l\ne m\le8`; values at `t=1` period-6 pattern and max ratio `1/2`.
- **B. `p_2` and mixtures (35 checks):** normalization, character coefficients `(1,4/5,1/5)`, `c=4/5`, `v_p=6/5`, `\Lambda=2/5`, `R=8/15`, coefficient `3/10`, rate `21/25`; `\delta=1/100` exact constants `99/125, 599/500, 39204/74875, 99/250, 52699/62500, 88209/299500`, positivity/minimum, bounds `1/100` and `1589/500`, `>9/64`, `<9/16`, rate `>3/4`, finite-`|S|=192` value; `\delta=1/1000` checks.
- **C. `q^k` sequence (45 checks):** exact `R_k`, coefficient, `\Lambda_k<1/2`, rate `>3/4`, strict monotonicity for `k=1..7`; `q^7` beats `9/64` and `p_2` mixture; mixed `q^7,\delta=1/1000` exact constants and positivity.
- **D. Q8 nonabelian finite audit (30 checks):** group associativity/inverses; central positive density mean `1`; 1D/2D character table; Fourier coefficients `3/16,23/32`; exact hidden moments `0,25/16,529/1024`; convolution operator action on 1D characters and 2D character `C_p\chi_2=(23/64)\chi_2`; proper-subset product-Haar marginal on line length 3; gauge invariance of line density; `\Lambda=23/64`, rate `3567/4096`, finite coefficient.
- **E. Comparisons/scope (6 checks):** report linear-tilt `Tr_fund` max `9/64` arithmetic; our rational witnesses strictly exceed it; `R\le1`; explicit scope marker (no actual-Wilson promotion).

No external code or unlicensed material was copied. All prior internal reports are credited as read-only openings/seeds: earlier report/370/492 (layered separators, deterministic common-mode and full-support constructions), earlier report/147 (exact posterior-phase rule, operator norm `\Lambda(g)`, real-class/SU(2) separator), earlier report (finite-group/SU(2) class testbeds), earlier report (chief erratum), earlier report (linear-tilt ceiling `m^2v(b^2-1)^2/b^4`, `9/16` ceiling, skeleton/weak-isotropic reweighting counterexamples). The present work uses a different kernel, new response norm `\Lambda_*(p)`, new hidden-mode ratio `R=c^2/v_p`, and independent exact checks.

## 7. Final labels and open boundary

- **`PROVED` (constrained pure-link layered class):** Proposition 1 structural properties (gauge invariance, full-support positive density, product-Haar local marginals, coarse product Haar, `E`/FVC/`(H1)`/RP/rank-one); Theorem 1 exact `BP_loc(n',1-\Lambda_*(p)^2)`; Theorem 2 hidden-mode variance, `E'` bound, capacity lower bound `[R+(1-R)/|S|](b^2-1)^2/b^4\cdot L_0/n_0`; Theorem 3 sharp ceiling `(1-b^{-2})^2` in the centre-twist family, saturation by `Tr_fund` with `\Lambda_*\to1/2`, exact period-6 character ratio; Q8 finite witness constants.
- **`COUNTEREXAMPLE` (exact rational, constrained class; scope: universality across latent kernels):** fixed-character `Tr_fund` `9/64` ceiling of earlier report's linear-tilt family is exceeded by `p_2` mixture witness `88209/299500` (`BP_loc` rate `52699/62500`) and q7 witness `220741080147/638875094840`; earlier report Theorem 1 itself remains valid within its stated kernel.
- **`OPEN`:** actual finite-beta 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `E`, FVC, uniform `\lambda_min^\perp`, mass gap, Clay; quantitative volume-uniform plane-(1,4) plaquette curvature control of non-path hidden modes; whether the full group of centre-even real class functions admits a centre-twist separator with comparable efficiency (the natural construction requires the linear tilt or another scalar kernel).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
