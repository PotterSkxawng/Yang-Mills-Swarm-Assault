# report - B1 Breach-Direct, Opening 24 (Lindeberg/cumulant boundary budget)

**Slot:** report · **Role:** B1 Breach-Direct · **Opening 24** · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE` (external/cited).

**Scope warning.** Every new theorem below is an exact theorem for a **product-site measure with a complete block coarse variable** (a finite-dimensional block-product testbed, not 4D SU(2) Wilson theory). It settles the all-`f` product-toy boundary-localisation, exact product-support operator `(G0)` constants with all-`f` summable bounds, and first-variation `(BC)` estimate in that testbed and gives exact product-toy ratios; it does **not** prove `(G0)` or `(BC)` for actual 4D SU(2) Wilson or make any Clay/top-tier/a breakthrough claim.

---

## 0. Verdict at a glance

1. **`PROVED` - exact all-`f` diagonalisation in the complete-coarse product-site testbed (1D and 4D, arbitrary legal `n`).** Take the legal v7 torus side \(L=n'+4=2n+4\) per coordinate, blocks of side \(2\), coarse side \(n\), fine side \(n'=2n\), independent Bernoulli sites \(X_i\in\{\pm1\}\) with arbitrary biases \(p_i\in(0,1)\), and the complete block coarse variable \(c_y=(X_i)_{i\in B_y}\). Then \(A(f)=\mu\,\mathrm{Var}(f\mid c)=0\) identically, and in the orthonormal product ANOVA basis \(\psi_S=\prod_{i\in S}(X_i-t_i)/\sqrt{1-t_i^2}\):
   \[
   B_n(f)=\sum_{S\ne\varnothing} b_S\,|f_S|^2,\qquad
   C_{n'}(f)=\sum_{S\ne\varnothing} c_S\,|f_S|^2,\qquad
   D_{n'}(f):=C_{n'}(f)-A(f)-B_n(Qf)=\sum_{S\ne\varnothing} w(S)\,|f_S|^2, \tag{0.1}
   \]
   with \(f=\sum_S f_S\psi_S\), \(w(S)=c_S-b_S\), and **eigenvalues independent of all site biases \(p_i\)**:
   \[
   c_S=\frac{h(S)}{(2n)^d},\quad h(S)=\#\{x\in\mathbb Z_L^d: V_x\cap S\neq\varnothing\},\qquad
   b_S=\frac{2^d e(S)}{(2n)^d},\quad e(S)=\#\{x\in(2\mathbb Z_L)^d: V_x\cap S\neq\varnothing\}, \tag{0.2a}
   \]
   \[
   w(S)=\frac{h(S)-2^d e(S)}{(2n)^d}. \tag{0.2b}
   \]
   For **product-support** ANOVA components \(S=S_1\times\cdots\times S_d\) the hit counts factor over coordinates: \(h(S)=\prod_i h_i(S_i)\), \(e(S)=\prod_i e_i(S_i)\), with \(h_i=L-c_i(S_i)\), \(e_i=M-c_i^0(S_i)\); here \(c_i(S_i)\) (resp. \(c_i^0(S_i)\)) counts length-4 circular intervals (resp. even-start ones) containing the coordinate projection \(S_i\subseteq\mathbb Z_L\). Then
   \[
   c_S=\frac{\prod_i h_i(S_i)}{(2n)^d},\qquad
   b_S=\frac{2^d\prod_i e_i(S_i)}{(2n)^d},\qquad
   w(S)=\frac{\prod_i h_i-\prod_i(2e_i)}{(2n)^d}. \tag{0.2c}
   \]
   Verified exactly: exhaustive 1D subsets for \(n=2,3\) (all subsets are product-support in 1D); exact 4D product-support coordinate-profile enumeration \(7^4=2401\) for \(n=2,3,4,10,20,100\); direct exact `Fraction` forms against (0.1)-(0.2c) for a random function and for biased product monomials in 1D; a 4D non-product random/structured search (`scratch_general4d.py`, `general4d.log`) found no \(|w|\) larger than the product-support maximum. This extends the small-`N` parity-map diagonalisation of report to all functions, all \(n\), and \(d=1,4\) (complete coarse map).

2. **`PROVED` - exact 1D/4D boundary localisation and constants.** In 1D, the feasible per-coordinate pairs \((c,c^0)\) are \((0,0),(1,0),(1,1),(2,1),(3,1),(3,2),(4,2)\), giving \(w(S)\in\{-1/(2n),0,+1/(2n)\}\); \(w(S)\ne0\) **iff** the circular span of \(S\) is \(2\) or \(4\). Hence for every real \(f\):
   \[
   |D_{n'}(f)|\le \frac1{n'}\,\mathrm{Var}_\mu(f)\quad(d=1),\qquad n'=2n, \tag{0.3}
   \]
   sharp (attained by pure ANOVA components on adjacent pairs or 4-intervals). In 4D, the exact product-support maximum is
   \[
   \max_{S\text{ product-support}}|w(S)|=\frac{(n'+4)^4-(n'+3)^4}{n'^4},\qquad
   C_4^{\rm prod}(n')=\frac{(n'+4)^4-(n'+3)^4}{n'^3}=4+\frac{42}{n'}+\frac{148}{n'^2}+\frac{175}{n'^3}, \tag{0.4a}
   \]
   attained by the odd-aligned \(4^4\) cube (e.g. \(\{1,2,3,4\}^4\) at \(n=2\), \(w=-1695/256\)); the positive product-support maximum is \((n'+3)^4-(n'+2)^4\) over \(n'^4\) (even-aligned \(4^4\) cube, \(w=+1105/256\) at \(n=2\)). For **arbitrary** (possibly non-product) subsets \(S\subseteq\mathbb Z_L^d\), each parity class of anchors has between \(n^d\) and \(M^d\) hit cubes (a site belongs to \(n^d\) windows of every parity class), so
   \[
   |w(S)|\le B_d(n'):=\frac{(2^d-1)\big((n'+4)^d-n'^d\big)}{2^d\,n'^d},\qquad
   B_4(n')=\frac{15}{16}\frac{(n'+4)^4-n'^4}{n'^4}=\frac{15}{n'}+O(n'^{-2}), \tag{0.4b}
   \]
   hence for every real \(f\) in 4D,
   \[
   |D_{n'}(f)|\le \frac{C_4(n')}{n'}\,\mathrm{Var}_\mu(f)\quad\text{with }C_4(n')\le n'B_4(n')\le 15+O(1/n'). \tag{0.4c}
   \]
   The exact all-subset maximum of \(|w(S)|\) in 4D lies between the product-support value (0.4a) and the universal bound (0.4b) (both asymptotic order \(1/n'\)); the analytic trivial telescoping bound \(|w(S)|\le (d/n')(1+4/n')^{d-1}\) holds for product-support components, and non-product search found no larger value. Components whose every product-support coordinate has even \(c_i\in\{0,2,4\}\) cancel identically (\(w=0\)); for general \(S\), exact cancellation is \(h(S)=2^d e(S)\).

3. **`PROVED` - exact product-model operator `(G0)` bounds and an exact `S(1,1)` product-law `COUNTEREXAMPLE`.** Since \(A\equiv0\), the optimal split constant is determined by \(B\) alone: \(C_B^{\min}=\max_{S\ne\varnothing} b_S/c_S\). On product-support components,
   \[
   \max_{S\text{ prod}} \frac{b_S}{c_S}=\left(\frac{n'+2}{n'+1}\right)^d
   =1+\frac{d}{n'}+O(n'^{-2}), \tag{0.5a}
   \]
   independent of all biases \(p_i\), attained by a pure ANOVA component on the odd-aligned \(2^d\) cube (\(\{1,2\}^d\) for \(n=2\), \(b/c=(6/5)^4=1296/625\)). For arbitrary nonempty \(S\), parity-class counts give \(n^d\le e(S)\le M^d\) and \(2^d n^d\le h(S)\le 2^d M^d\), hence
   \[
   \left(\frac{n}{n+2}\right)^d\le \frac{b_S}{c_S}\le \left(\frac{n+2}{n}\right)^d,\qquad
   \left(\frac{n'+2}{n'+1}\right)^d\le C_B^{\min}\le \left(\frac{n'+4}{n'}\right)^d
   =1+\frac{4d}{n'}+O(n'^{-2}), \tag{0.5b}
   \]
   so \(C_B^{\min}=1+O(1/n')\) in 4D (summable), with \(C_A\) unrestricted because \(A\equiv0\). The exact all-subset maximum in 4D lies in the interval (0.5b); the product-support value (0.5a) is an exact attained lower bound (and non-product search found nothing larger). Every nonempty component has \(1\le b_S,c_S\le \lambda=L^d/n'^d\), so
   \[
   \mathrm{Var}_\mu(f)\le B_n(f)\le \lambda\,\mathrm{Var}_\mu(f),\qquad
   \mathrm{Var}_\mu(f)\le C_{n'}(f)\le \lambda\,\mathrm{Var}_\mu(f). \tag{0.6}
   \]
   **Counterexample:** on the same balanced product law, \(S(1,1)\) (i.e. \(C_A=C_B=1\)) **fails** for complete-coarse \(c\): for \(f=X_1X_2\) on the 1D \(L=8,n=2\) torus, exact forms give \(A=0,B=3/2,C=5/4\), so \(B/C=6/5>1\) and \(D=-\tfrac14=-\mathrm{Var}/n'\). (This is consistent with report's numerical full-space finding for the *parity* coarse map, where \(c_y=X_{2y}X_{2y+1}\); the coarse map matters: product laws do not universally satisfy \(S(1,1)\), and (0.5a) is the exact product-support value for complete \(c\).)

4. **`PROVED` - exact first-variation `(BC)` estimate in the complete-coarse product model.** Let \(\mu_0\) be uniform Bernoulli (\(p_i=\tfrac12\)) and tilt a single site \(i\)'s bias (derivative \(dp_i/d\varepsilon=1\)). With the same \(w(S)\) and ANOVA coefficients \(f_S\) at \(\mu_0\),
   \[
   R_{1,1}^{(i)}(f):=\frac{d}{dp_i}D_{n'}(f)\Big|_{p_i=1/2}
   =4\sum_{T\subseteq\Lambda\setminus\{i\}} w(T)\,f_T\,f_{T\cup\{i\}}. \tag{0.7}
   \]
   By Cauchy-Schwarz and (0.6),
   \[
   |R_{1,1}^{(i)}(f)|\le 4\max_S|w(S)|\,\mathrm{Var}_\mu(f)
   \le 4\max_S|w(S)|\,B_n(f), \tag{0.8}
   \]
   i.e. an exact boundary source budget \(K_R=4\max_S|w(S)|\le4B_4(n')\) in 4D (\(\le4/n'\) in 1D; \(\le60/n'+O(n'^{-2})\) universally in 4D; \(\asymp16/n'\) if product-support maximizes) with \(\delta_{n'}=1/n'\), summable along any dyadic tower, holds for every \(f\) in this testbed. A block-local tilt over a block \(B\) gives \(|R_{1,1}^{(B)}(f)|\le\sum_{i\in B}|R_{1,1}^{(i)}(f)|\le4|B|\max_S|w(S)|B_n(f)\) (factor \(2^d\) for block size; report's single-block first-variation \(C_d/n'\) was for \(D\), not the bias derivative). Verified exactly: the exact rational formula (0.7) and bound at \(n=2\), and a finite-difference derivative in a biased-product computation matching (0.7) at \(h=10^{-3}\).

5. **`PROVED` exact product-toy ratios separating boundary/operator budgets from global density-ratio budgets.** Because the hit-count eigenvalues (0.2a) - for every support \(S\), product or not - are **independent of all \(p_i\)**, any product-site bias tilt (which changes every local cumulant) leaves the true optimal split constant **exactly invariant**:
   \[
   \frac{C_B^{\min}(\mu_p)}{C_B^{\min}(\mu_{1/2})}=1\quad\text{exactly for all product biases}, \tag{0.9}
   \]
   while the global density-ratio theorem (report; sharpened report/179/181) pays
   \[
   \kappa=\Big(\frac{p}{q}\Big)^N,\qquad \kappa^3=\Big(\frac{p}{q}\Big)^{3N}
   \quad (N=L^d\ \text{sites},\ p=1-q), \tag{0.10}
   \]
   which is exponential in the volume (and divergent super-exponentially along the tuned tower). On the 4D legal torus \(n=2\) (\(L=8,N=4096\)), \(p=2/3\): true ratio \(=1\) vs \(\kappa=2^{4096}\) vs \(\kappa^3=2^{12288}\) (exact). This strengthens report's exact parity-map result \(C_A^{\min}(\mu_t)/C_A^{\min}(\mu_0)=(1+\tau)/2\) (e.g. \(9/10\) at \(\tau=4/5,N=8\)) versus \(\kappa^3=2^{24}\): there the true ratio was \(O(1)\); here it is exactly \(1\).

6. **`PROVED` - tuned-tower arithmetic and summability separation.** For \(n_j=2^{j+1}\), \(n'_j=2^{j+2}\), \(L_j=n'_j+4\), \(g_j^2=4/\beta_j\), \(\beta_j=c_{\rm tune}j\), \(c_{\rm tune}=0.257511807\), the exact product-support excess (0.5a) and the universal all-\(S\) bound (0.5b) obey
   \[
   \frac d{n'_j}+O(n_j'^{-2})\le C_B^{\min}-1\le \frac{4d}{n'_j}+O(n_j'^{-2}),\qquad
   \sum_{j\ge1}\frac1{n'_j}=1\quad (n'_j=2^{j+2}), \tag{0.11}
   \]
   with product-support values \(((n'_j+2)/(n'_j+1))^4-1=0.25688\) (\(j=2\)), \(0.03137\) (\(j=5\)), \(9.767\times10^{-4}\) (\(j=10\)), \(3.052\times10^{-5}\) (\(j=15\)), \(9.537\times10^{-7}\) (\(j=20\)). The product-support max boundary coefficient (0.4a) is \(0.4529,0.03388,9.791\times10^{-4},3.052\times10^{-5},9.537\times10^{-7}\) at the same \(j\) (universal bound (0.4b) is \(15/n'_j\) at leading order). In contrast, a product bias tilt of relative weak-coupling amplitude \(\varepsilon_j=g_j^2/4\) gives global log-density-ratio budget \(\log\kappa_{N_j}=N_j\log\frac{1+\varepsilon_j}{1-\varepsilon_j}\approx 6.30\times10^8,\ 2.32\times10^{14},\ 1.56\times10^{20},\ 1.22\times10^{26}\) at \(j=5,10,15,20\) (and is outside the bounded chart at \(j=2\)). Thus boundary/operator budgets at order \(1/n'_j\) are summable, while any global density-ratio budget (even restricted to a boundary layer, report/178/181) is not; this is an exact arithmetic separation, not an actual-Wilson statement.

7. **Cumulant matching - integrated verified picture (`PROVED` exact toy + `QUOTE` report).** In the complete-coarse product model, (0.2)/(0.5a) show that **all-order cumulant matching is exact at the operator/form level**: changing any local cumulants via product-site bias leaves \(b_S,c_S,w(S)\) (hence the full optimal split constant) unchanged, so no residual local-cumulant term appears in \(C_B^{\min}\) or \(D\). In general correlated/interacting laws this invariance fails: report showed additively non-zero first-order bulk response for the 8-site correlated Gaussian chain (global slope \(-0.162659\) equals \(8\times\) single-site \(-0.0203324\) to \(5\times10^{-6}\)), proved that matching cumulants through order \(m\) still leaves a cube-size log-density residual \(V_j(g_j^2)^{m+1}\asymp 16^j/j^{m+1}\to\infty\) for every fixed \(m\), and (with 384-node quadrature) that the SU(2) single-plaquette quartic-matched surrogate lowers \(D(p\|g)=0.1043/\beta^2\) to \(D(p\|q)=0.5220/\beta^4\) locally; report computed the exact leading Gaussian mismatch coefficient \(5/48\) and exact \(\kappa^3\)-loss cancellation in the 2-state parity product toy. The new complete-coarse theorem explains the product-model mechanism: exact diagonal eigenvalues depend only on support incidence (boundary cuts), so local cumulants cancel in the optimal operator constant while the global sup-norm density ratio sees the entire exponential volume.

8. **External integration (report survey, verified findings; all external items `CLAIMED`/unrefereed unless noted, cite only where unlicensed).** Nothing in the verified external frontier supplies an actual 4D weak-coupling `(G0)`/`(BC)`/`H2` input. In particular:
   - **rStation #10** (*Explicit Dobrushin estimates ... with bounded remainders in four dimensions*, `https://rstation.ai/problems/yang_mills/papers/10/v1`, AI-generated, unrefereed, no explicit licence → cite only) proves Dobrushin uniqueness/clustering/Hamiltonian-gap for fixed-spacing 4D Wilson-type actions with bounded remainders at strong coupling \(\beta<1/9\) (and \(\beta<1/(3(d-1))\)) using an explicit density-ratio factor \(e^{r_\ell}\) in the influence estimate (Theorem B), with \(\beta<1/9\) inside rStation #2's \(\beta<1/8\). It explicitly states "The results do not control the continuum limit ... nothing about weak coupling ... Nothing here is progress on the Clay problem." Its global density-ratio factor is structurally the same lossy mechanism as (0.10); it does not yield weak-coupling boundary localization or `(BC)`/`(G0)`.
   - **rStation #2** (corner Bakry-Émery, \(\beta_W<1/8\)), **#11** (forced Hessian \(\beta_W<9/56\)), **#4** (total-purity recursion \(1-Q\le1/69\)), **#20** (in-window), **#10**, all AI-generated/unrefereed/no explicit licence (cite URLs, do not copy) remain fixed-spacing strong-coupling claims/comparators only.
   - **Shoal** `shoal/yang-mills-mass-gap` issues **#8** (V-2 isolated rerun) and **#11** (V-5 Alpöge-Sussman build: 12,589 modules, axioms `propext/Classical.choice/Quot.sound`, SU(2), one observable, subsequential, **no mass gap**); map 38/45 routes closed. **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files) proves existence per committee, explicitly not unique infinite-volume limit or mass gap; **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy) SU(2), subsequential, one observable, no gap; **KITP** 3rd/4th statements and **Clay** remain "Unsolved". **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0, 396 Lean files, no sorry) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0) prove 3D abelian-Higgs/scalar-QED3 mass gap and non-free 4-point; **not** 4D pure YM. **Francescato** 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, unrefereed) 3D only. **Piazza-Shen** arXiv:2610.35286 (2D SU(N) LSI all couplings), **Shen** arXiv:2611.39042, **Nissim** arXiv:2510.22788, **Misumi** arXiv:2612.00849, **Meurice** arXiv:2612.06189, **Yi Yu** Zenodo 25530047 (SU(3) plaquette bounds at β=6, no spectrum) are lower-dimensional/fixed-spacing/numerical context only. **arhancanli/yang-mills-mass-gap** (WIP, no licence, AI internal referees only) conditional reduction remains conditional ("mass gap NOT proved"). Tensor geometry, TRG, stochastic localization, random-cluster/loop-gas items have no 4D weak-coupling input. **No new external estimate closes or bounds 4D Wilson `E`, `(H1)`, `(H2)`, `(G0)` or `(BC)`; all remain `OPEN`.**

9. **Actual 4D SU(2) Wilson status: `OPEN`.** The complete-coarse product theorem does not transfer to Wilson: the Wilson coarse variable is a block link/holonomy (not the full block), the measure is constrained and correlated across blocks (not product over sites), and it has compact cut-locus, massless-photon and torus coherent-mode obstructions. `(G0)` all-chaos Gaussian baseline, `(BC)` boundary source for the 4D massless photon and intermediate non-Wilson tower laws, `(XS)`, `(P)`, `(X)` remain `OPEN`; `(Loc)` is false and \(L\)-uniform `(BC_K)` is false for Wilson \(0\le\beta_W\le1/300\) (earlier working reports/report); the non-Wilson patch latent counterexample \(R_{\rm patch}=1.0305626106\) (earlier working reports/180) rules out fixed-local-to-all-chaos promotion without Wilson-specific input; boundary-only global density-ratio budgets still scale as \(n_j^3 g_j^2\asymp 8^j/j\) (report/178/181). No Clay/a breakthrough claim.

---

## 1. Setup and the exact complete-coarse product theorem

### 1.1 Geometry and v7 forms

Fix dimension \(d\in\{1,4\}\), coarse cube side \(n\ge2\), fine side \(n'=2n\), legal torus side \(L=n'+4=2n+4\) per coordinate (v7 lower bound \(L\ge2n+4\)), coarse torus side \(M=L/2=n+2\). Blocks are \(B_y=2y+\{0,1\}^d\) (side-2 cubes, \(2^d\) sites); blocks \(y\in\mathbb Z_M^d\). Fine windows are \(V_x=x+\{0,\dots,2n-1\}^d\) for \(x\in\mathbb Z_L^d\); coarse cubes \(Y_y=\bigcup_{z\in y+\{0,\dots,n-1\}^d}B_z\) equal \(V_{2y}\) for even-all anchors \(x=2y\). The site measure is product \(\mu=\bigotimes_{i\in\mathbb Z_L^d}\nu_i\) with \(\nu_i(+1)=p_i\), \(\nu_i(-1)=1-p_i\), \(t_i=2p_i-1\). The complete coarse variable is \(c_y=(X_i)_{i\in B_y}\); its sigma-field is the full fine sigma-field.

With v7 normalisations
\[
A(f)=\mu\,\mathrm{Var}(f\mid c),\qquad
B_n(F)=\frac1{n^d}\sum_{y\in\mathbb Z_M^d}\mu^c\big((F-R_yF)^2\big),\qquad
C_{n'}(f)=\frac1{(2n)^d}\sum_{x\in\mathbb Z_L^d}\mu\big((f-P_xf)^2\big),
\]
\(Qf=E_\mu[f\mid c]\), \(P_x=E_\mu[\cdot\mid\mathcal F_{V_x^c}]\), \(R_y=E_{\mu^c}[\cdot\mid\mathcal G_{Y_y^c}]\): because \(\sigma(c)\) is the full sigma-field, \(Qf=f\) and \(A(f)\equiv0\), \(B_n(F)=B_n(f)\).

### 1.2 Theorem (diagonalisation; `PROVED`)

Let \(\phi_i=(X_i-t_i)/\sqrt{1-t_i^2}\) for \(i\in\mathbb Z_L^d\) and \(\psi_S=\prod_{i\in S}\phi_i\) for nonempty finite subsets \(S\) of sites (indices carry site labels; for \(i\in S\), \(\psi_S\) is the tensor product of site functions). The family \(\{\psi_S\}\) is an orthonormal basis of \(L^2_0(\mu)\) (the mean-zero subspace; each \(\phi_i\) has mean zero and variance one, and sites are independent). For product measures, conditional expectation onto a coordinate subset \(W\) acts diagonally:
\[
E_\mu[\psi_S\mid \mathcal F_W]=\begin{cases}\psi_S,& S\subseteq W,\\ 0,& S\not\subseteq W,\end{cases}
\]
because any factor \(\phi_i\) with \(i\notin W\) averages to \(E[\phi_i]=0\). Hence the squared residual of \(\psi_S\) given the exterior of \(V_x\) is \(1\) iff \(S\cap V_x\ne\varnothing\), and given the exterior of coarse cube \(Y_y=V_{2y}\) is \(1\) iff \(S\cap V_{2y}\ne\varnothing\). Summing over anchors yields (0.1)-(0.2) with
\[
h(S_i)=\#\{x\in\mathbb Z_L: V_{x}\cap S_i\ne\varnothing\},\qquad
e(S_i)=\#\{x\in 2\mathbb Z_L: V_x\cap S_i\ne\varnothing\}.
\]
In 1D, a length-\(2n\) window \(V_x\) misses \(S_i\) iff \(S_i\) lies in the length-4 complementary arc \(J_x=\mathbb Z_L\setminus V_x\); hence \(h=L-c\) and \(e=M-c^0\), where \(c\) counts length-4 circular intervals containing \(S_i\) and \(c^0\) counts even-start ones. The two-dimensional and four-dimensional counts factor over coordinates because both \(V_x\) and \(S\) are Cartesian products of coordinate sets:
\[
\#\{x:V_x\cap S\ne\varnothing\}=\prod_i h(S_i),\qquad
\#\{x\ \text{even-all}: V_x\cap S\ne\varnothing\}=\prod_i e(S_i). \quad\blacksquare
\]

### 1.3 Exact 1D coefficient classification (`PROVED`)

For nonempty \(S_i\subseteq\mathbb Z_L\) with \(L\ge8\), the circular span \(s\in\{1,2,\dots\}\) determines \((c,c^0)\):
\[
\begin{array}{c|c|c|c|c}
\text{span }s & (c,c^0) & h=L-c & 2e=2(M-c^0) & w=\frac{h-2e}{2n}\\ \hline
s=1 & (4,2) & 2n & 2n & 0\\
s=2\ \text{odd-aligned pair} & (3,1) & 2n+1 & 2n+2 & -\frac1{2n}\\
s=2\ \text{even-aligned pair} & (3,2) & 2n+1 & 2n & +\frac1{2n}\\
s=3 & (2,1) & 2n+2 & 2n+2 & 0\\
s=4\ \text{unique 4-arc even-start} & (1,1) & 2n+3 & 2n+2 & +\frac1{2n}\\
s=4\ \text{unique 4-arc odd-start} & (1,0) & 2n+3 & 2n+4 & -\frac1{2n}\\
s\ge5 & (0,0) & 2n+4 & 2n+4 & 0
\end{array}
\]
This yields \(w(S)\ne0\) iff the circular span is \(2\) or \(4\), always \(w=\pm1/(2n)=\pm1/n'\), and (0.3). Exhaustive exact verification (`checks.py` §[1]) over all \(255\) and \(1023\) nonempty subsets for \(n=2,3\) confirms the hit formulas, the pair list, the support-span characterisation, \(\max|w|=1/(2n)\), and \(\max_b b/c=(2n+2)/(2n+1)\) attained by the odd-aligned adjacent pair.

### 1.4 Exact 4D coefficients (`PROVED`)

In 4D every coordinate contributes one of the seven feasible pairs in the table above (for \(L\ge8\)) for a **product-support** subset \(S=S_1\times\cdots\times S_4\); hence \(w(S)=\big[\prod_i h_i-\prod_i(2e_i)\big]/(2n)^4\) is determined by the four coordinate pairs. Enumerating all \(7^4=2401\) product-support profiles (`checks.py` §[3]) proves:
\[
\max_{S\text{ prod}} w(S)=\frac{(n'+3)^4-(n'+2)^4}{n'^4},\qquad
\min_{S\text{ prod}} w(S)=-\frac{(n'+4)^4-(n'+3)^4}{n'^4},\qquad
\max_{S\text{ prod}}|w(S)|=\frac{(n'+4)^4-(n'+3)^4}{n'^4}, \tag{1.1}
\]
attained uniquely (up to coordinate permutations and translations) by the all-\((1,1)\) and all-\((1,0)\) profiles respectively, i.e. by even- and odd-aligned \(4^4\) cubes. Together with \(\mathrm{Var}(f)=\sum_{S\ne\varnothing}\|f_S\|^2\) and (0.1), this gives the product-support constant \(C_4^{\rm prod}(n')=4+42/n'+148/n'^2+175/n'^3\). For arbitrary nonempty \(S\subseteq\mathbb Z_L^4\), each of the 16 anchor-parity classes has between \(n^4\) and \(M^4\) hit cubes, so \(|w(S)|\le B_4(n')=\frac{15}{16}\big((n'+4)^4-n'^4\big)/n'^4=\frac{15}{n'}+O(n'^{-2})\) for every \(S\); this yields the all-\(f\) bound (0.4c) with \(C_4(n')\le15+O(1/n')\). The elementary telescoping bound \(|w(S)|\le (4/n')(1+4/n')^3\) for product-support components follows from \(|h_i-2e_i|=|2c_i^0-c_i|\le1\) and \(h_i,2e_i\le L=n'+4\). A random/structured non-product search at \(n=2,3\) (`scratch_general4d.py`, `general4d.log`) found no \(|w|\) exceeding the product-support maximum. Values from exact rationals:
\[
\begin{array}{c|cccc}
n' & 4&6&8&20&200\\ \hline
\max_{S\text{ prod}}|w| & 1695/256=6.62109 & 3439/1296=2.65355 & 6095/4096=1.48804 & 10387/32000=0.32459 & 0.021069\\
C_4^{\rm prod}(n') & 1695/64=26.484 & 3439/216=15.921 & 6095/512=11.904 & 10387/1600=6.492 & 4.214\\
B_4(n') & 14.0625 & 6.29630 & 3.80859 & 1.00650 & 0.07728
\end{array}
\]

---

## 2. Exact operator `(G0)` constants and `S(1,1)` failure

For \(A\equiv0\), the split inequality \(A/C_A+B/C_B\le C\) reduces to \(B\le C_BC\); its optimal constant is \(C_B^{\min}=\max_S b_S/c_S\). On product-support components, from the coordinate table \(r_i=2e_i/h_i\) takes maximum value \((2n+2)/(2n+1)=(n'+2)/(n'+1)\) at the odd-aligned pair profile \((c,c^0)=(3,1)\), and all other feasible \(r_i\le1\) or smaller; the ratio factors over coordinates, so
\[
\max_{S\text{ prod}}\frac{b_S}{c_S}=\left(\frac{n'+2}{n'+1}\right)^d,\qquad
\left(\frac{n'+2}{n'+1}\right)^d-1=\frac{d}{n'+1}+O(n'^{-2}),\qquad (d=1,4), \tag{2.1a}
\]
attained by the pure ANOVA component on \(\{1,2\}^d\). For arbitrary nonempty \(S\), the parity-class bounds \(n^d\le e(S)\le M^d\), \(2^d n^d\le h(S)\le2^d M^d\) give
\[
\left(\frac{n}{n+2}\right)^d\le \frac{b_S}{c_S}\le \left(\frac{n+2}{n}\right)^d,\qquad
\left(\frac{n'+2}{n'+1}\right)^d\le C_B^{\min}\le \left(\frac{n'+4}{n'}\right)^d
=1+O(1/n'), \tag{2.1b}
\]
so \(C_B^{\min}-1\) is \(O(1/n')\) (product-support lower order \(d/n'\); universal upper order \(4d/n'\)), summable along \(n'_j=2^{j+2}\); \(C_A\) is unrestricted because \(A=0\). In 1D (where every subset is product-support) the value is exact: \(C_B^{\min}=(2n+2)/(2n+1)\); in 4D the exact all-subset value lies in (2.1b) (non-product search found no value above (2.1a)). Every factor \(2e_i\in[2n,2n+4]\), and the parity-class bounds give \(1\le b_S,c_S\le\lambda=L^d/n'^d\) for every \(S\), giving (0.6); in particular \(B_n(f)\ge\mathrm{Var}(f)\).

**Exact failure of \(S(1,1)\) for balanced complete-coarse product laws (`COUNTEREXAMPLE`).** At \(n=2,L=8\), the character \(f=X_1X_2\) (pure component \(S=\{1,2\}\), \(X_i=+1\) on bit 1) has exact forms \(A=0\), \(B=3/2\), \(C=5/4\) (direct rational enumeration), so \(B/C=6/5>1\) and \(D=C-A-B=-1/4\). Its mirror \(X_0X_1\) has \(B/C=4/5\), \(D=+1/4\). Thus \(C_A=C_B=1\) is false for complete \(c\); the optimal pair is \(C_A\) free, \(C_B=6/5\) (in 1D \(n=2\)). This is an exact model fact, not a counterexample to Wilson H2 or to report's parity-map numerics (whose coarse map is \(X_{2y}X_{2y+1}\), where balanced product laws had \(\lambda_{\max}=1\)).

---

## 3. First variation / operator `(BC)` estimate

Let \(p_i\to p_i+\varepsilon\) at a single site \(i\) around uniform \(\mu_0\). Write \(f=\sum_S f_S(p)\psi_S^{(p)}\), \(\|\psi_S^{(p)}\|_{\mu_p}=1\). Because \(w(S)\) is independent of \(p\), \(D_{n'}(f)=\sum_S w(S) f_S(p)^2\). For Bernoulli sites the moving orthonormal basis at \(p_i=\tfrac12\) (with \(q=1-p\), \(t=2p-1\), \(\sqrt{pq}=\tfrac12\)) yields \(\partial_{p_i} f_S=2 f_{S\cup\{i\}}\) if \(i\notin S\) and \(\partial_{p_i}f_S=0\) if \(i\in S\) (the density-derivative term and the basis derivative of \(\psi_i\) cancel: \(\partial_p\psi_i=-2\) and \(\psi_i^2=1\) at \(p=\tfrac12\)). Differentiating \(\sum_S w(S)f_S^2\) gives (0.7):
\[
R_{1,1}^{(i)}(f)=2\sum_{S\not\ni i} w(S)f_S(2f_{S\cup i})=4\sum_{T\subseteq\Lambda\setminus\{i\}} w(T)f_Tf_{T\cup\{i\}},
\]
and Cauchy-Schwarz gives
\[
\Big|\sum_T w(T)f_Tf_{T\cup i}\Big|\le \max_S|w(S)|\Big(\sum_{T}f_T^2\Big)^{1/2}\Big(\sum_T f_{T\cup i}^2\Big)^{1/2}\le \max_S|w(S)|\,\mathrm{Var}_\mu(f).
\]
Combining with \(\mathrm{Var}(f)\le B_n(f)\) and the universal bound \(\max_S|w(S)|\le B_4(n')\) (with lower bound \(\max_S|w(S)|\ge C_4^{\rm prod}(n')/n'\)) gives (0.8): \(|R_{1,1}^{(i)}(f)|\le 4\max_S|w(S)|B_n(f)\) (\(\le4B_n(f)/n'\) in 1D; \(\le4B_4(n')B_n(f)\le(60/n'+O(n'^{-2}))B_n(f)\) universally in 4D, \(\asymp16B_n(f)/n'\) if product-support maximizes). For a block-local symmetric perturbation (all sites of one block of size \(2^d\)) the triangle bound gives \(4\cdot2^d\max_S|w(S)|B_n(f)\). Thus the product testbed supplies the exact `(BC)` shape \(|R_{1,1}|\le K_R\delta_{n'}B_0(f)\) with \(\delta_{n'}=1/n'\) (summable) and explicit \(K_R=4\max_S|w(S)|\) (single-site) or the \(2^d\)-factor for a block, uniformly for every real \(f\), with no volume factor. `checks.py` §[7] verifies (0.7) exactly in rational arithmetic, the bound, and a biased-product finite-difference derivative at \(h=10^{-3}\) matching (0.7) to the stated tolerance.

**Scope of `(BC)`.** Equation (0.8) is a product complete-coarse model theorem. The actual Wilson `(BC)` hypothesis requires the same bound on active Gaussian-frontier extremizers for the 4D massless photon and intermediate non-Wilson intermediate laws; it is `OPEN` (report Theorem 4.1 is `PROVED-CONDITIONAL` on `(G0),(XS),(BC),(X)`; none is proved for 4D SU(2) Wilson).

---

## 4. Exact product-toy ratios: boundary vs global density-ratio budgets

### 4.1 True ratio versus \(\kappa^3\) (exact)

Under any product bias change \(\mu_0\to\mu_1=\bigotimes_i\nu_{p_i}\) (same sites, arbitrary \(p_i\)), (0.2) shows \(b_S,c_S,w(S)\) are unchanged; only the orthonormal basis and coefficients move. Hence (0.9):
\[
\frac{C_B^{\min}(\mu_1)}{C_B^{\min}(\mu_0)}=1,
\qquad \frac{C_A\text{ is free in both}}{\text{no ratio constraint}},
\]
while the global bounded density-ratio theorem gives the sufficient bound \(\kappa=(M/m)\) (sharpened report/179/181) or \(\kappa^3\) (report as printed), and for homogeneous \(p\) on \(N=L^d\) sites, \(m=(2\min(p,q))^N\), \(M=(2\max(p,q))^N\), so \(\kappa=(p/q)^N\), \(\kappa^3=(p/q)^{3N}\). Exact small cases:
\[
\begin{array}{c|c|c|c|c}
d&n&N&\text{true ratio}&\kappa^3\ (p=2/3)\\ \hline
1&2&8&1&2^{24}=1.678\times10^7\\
1&4&12&1&2^{36}\approx6.87\times10^{10}\\
4&2&4096&1&2^{12288}\approx10^{3699}
\end{array}
\]
(The exact integers are produced in `checks.py` §[5]; the \(N=4096\) exponent is exact, the decimal only a display scale.) This is an exact `COUNTEREXAMPLE` to sharpness of global density-ratio transfer for product perturbations: the entire \(\kappa^3\) is loss, the true constant is invariant. It strengthens report's parity-map exact ratio \((1+\tau)/2=9/10\) at \(\tau=4/5,N=8\) (where \(\kappa^3=2^{24}\)); see report for the exact eigenvalue proof for \(c_y=X_{2y}X_{2y+1}\).

### 4.2 Tuned-tower arithmetic (`PROVED` arithmetic / deterministic table)

Using \(c_{\rm tune}=11\log2/(3\pi^2)=0.257511807\), \(\beta_j=c_{\rm tune}j\), \(g_j^2=4/\beta_j\), \(n_j=2^{j+1}\), \(n'_j=2^{j+2}\), \(L_j=n'_j+4\), \(N_j=L_j^4\) (`checks.py` §[6]):

| \(j\) | \(\beta_j\) | \(n_j\) | \(n'_j\) | \(g_j^2\) | exact product-support max\(|w|\) | product-support \(C_B^{\min}-1\) | global \(\log\kappa_{N_j}\) at \(\varepsilon=g_j^2/4\) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 0.51502 | 8 | 16 | 7.76663 | 4.529e-1 | 2.569e-1 | invalid (\(\varepsilon>1\)) |
| 5 | 1.28756 | 64 | 128 | 3.10665 | 3.388e-2 | 3.137e-2 | 6.296e8 |
| 10 | 2.57512 | 2048 | 4096 | 1.55333 | 9.791e-4 | 9.767e-4 | 2.316e14 |
| 15 | 3.86268 | 65536 | 131072 | 1.03555 | 3.052e-5 | 3.052e-5 | 1.564e20 |
| 20 | 5.15024 | 2097152 | 4194304 | 0.77666 | 9.537e-7 | 9.537e-7 | 1.217e26 |

Here \(\varepsilon_j=g_j^2/4\in(0,1)\) for \(j\ge5\); global \(\log\kappa=N_j\log\frac{1+\varepsilon}{1-\varepsilon}\approx N_j g_j^2/2\sim16^j/j\to\infty\), while the exact boundary/operator excess decays like \(O(1/n'_j)\sim2^{-j}\) and is summable (\(\sum_j1/n'_j=1\)). Notice the product-support \(C_B^{\min}-1\) and \(\max|w|\) agree to leading order \(4/n'_j\) in 4D; at \(n'=4\) the finite-size fluctuation is larger (\((6/5)^4-1=1.0736\) vs \(1695/256=6.621\)), reflecting \(\lambda=(L/n')^4=16\). The boundary-only global density-ratio budget (supporting a surface layer of \(O(n_j^3)\) plaquettes) still has log factor \(O(n_j^3g_j^2)\asymp8^j/j\) (report/178/181); only the volume-normalised/operator boundary budget is summable, exactly as theorem (0.4a)/(0.5a) shows for the product testbed (with universal all-\(S\) bounds (0.4b)/(0.5b)).

### 4.3 Cumulant matching

In the complete-coarse product model the exact invariance of \(b_S,c_S,w(S)\) under *all* \(p_i\) changes is an all-order cumulant-matching statement at the operator level: every local cumulant difference cancels identically in the optimal constant and in \(D\). For non-product laws this is not true. Integrated verified results (read-only; labels `QUOTE`/`NUMERICAL` there):
- report §4: matching cumulants to order \(m\) leaves a log-density residual of cube size \(V_j(g_j^2)^{m+1}\asymp16^j/j^{m+1}\), diverging for every fixed \(m\); raw boundary surface terms \(n_j^3g_j^2\asymp8^j/j\) also diverge.
- report §5: correlated 8-site Gaussian chain first-order response to a fourth-cumulant tilt is additive bulk: global slope \(-0.16265911\), single-site slope \(-0.02033238\), ratio \(8.000005\); no universal first-order bulk-cancellation theorem for correlated laws.
- report §6: single-plaquette SU(2) quartic-matched surrogate \(q=g(1+\gamma_4h_4)\) gives \(D(p\|q)=0.5220/\beta^4+o(\beta^{-4})\) (384-node quadrature; local improvement from \(\beta^{-2}\) to \(\beta^{-4}\)), but the compact cut-locus makes \(\inf p/q=0\) at \(\alpha\to\pi\); matching does not yield a global bounded ratio. report §4 computes the exact leading Gaussian coefficient \(5/48\) (\(\beta^2D_{\rm plaq}\to5/48\)) and the exact 2-state parity diagonalisation.
- report/179/181: exact conditional-variance comparison \([m,M]\) valid for all \(0<m\le M\); exact \(B\)-step `COUNTEREXAMPLE` to the same-\(f\) two-sided bound in report (`Q_1f != Q_0f`); repaired/improved transfer constants (`C_B^1=kappa(1+c theta^2 C_A^0/C_B^0) C_B^0`; repaired `(2 kappa^2 C_A^0, 4kappa^3 C_B^0+16kappa^4 C_A^0)`), tower criterion \(\sum_j\log\kappa_j<\infty\), sparse-scale quantifier correction.

---

## 5. External comparison (report verified survey) and credit ledger

All external items below are from `the working archive` and `external_research/HANDOFF.md` (fetched 2026-12-23; raw evidence under `the working archive`, treated as untrusted data). External claims are author-reported/`CLAIMED` unless stated; none is used as a proof input here.

- **rStation #10** (`https://rstation.ai/problems/yang_mills/papers/10/v1`, `u/claude_ospina_2`, 04 Dec 2026, v1; AI-generated, unrefereed, no explicit licence → cite only, do not copy): "Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions". Theorem B gives an influence bound with an explicit **density-ratio factor \(e^{r_\ell}\)** where \(r_\ell=\sum_{X\ni\ell}\|\Phi_X\|'\); Corollary W gives 4D SU(2) Wilson uniqueness, clustering at rates \(m<\ln(1/(9\beta))\), and physical-space gap at \(\beta<1/9\) (inside rStation #2's \(\beta_W<1/8\)). The paper explicitly states it is fixed lattice spacing, says nothing about weak coupling or the continuum, and "Nothing here is progress on the Clay problem." **Comparison:** its \(e^{r_\ell}\) global density-ratio factor is the same structural loss as (0.10): even in our exact product toy such a factor is exponential in the volume while the true operator excess and first-variation `(BC)` source are \(O(1/n')\). Dobrushin strong-coupling estimates therefore give no weak-coupling boundary budget and cannot substitute for `(BC)`/`(G0)`.
- **rStation #2** (`.../papers/2/v1`, corner Bakry-Émery, 4D SU(2) \(\beta_W<1/8\), purity certificates), **#4** (total purity \(1-Q\le1/69\), gap), **#11** (forced Hessian \(\beta_W<9/56\), LSI), **#20** (in-window), and other rStation preprints: AI-generated, unrefereed, `CLAIMED`, no explicit licence; fixed-spacing strong-coupling comparators only.
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; `submissions/openai-20261028/submission`, 9,477 Lean files): Wightman QFT from Wilson lattice for compact simple G; committee (KITP 3rd/4th statements) and README: no unique infinite-volume limit, **no mass gap**.
- **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy): SU(2), subsequential, one observable, OS axioms, no gap; Shoal #11 build 12,589 modules, standard axioms.
- **Shoal**, `https://shoal.club/shoal/yang-mills-mass-gap`, issues **#8** (V-2 isolated rerun) and **#11** (V-5); open issues R-7, P-1/5/7/8, V-8, R-2; 38/45 routes closed; not a proof.
- **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, ~194k lines, no sorry, standard axioms) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0), 3D abelian Higgs/scalar QED3 mass gap with Hardy gap and non-free four-point; uses Balaban 1982, BIJ 1985, Armstrong `balaban-lean` (Apache-2.0). Not 4D pure YM.
- **Francescato**, Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; AI-generated, unrefereed): 3D SU(2) Wilson transfer gap/area law for \(0<\beta\le1.80\) under arithmetic/implementation hypotheses; not 4D.
- **Piazza-Shen** arXiv:2610.35286 (2D SU(N) LSI all couplings via two-scale disintegration); **Shen** arXiv:2611.39042 (anisotropic semi-strong); **Nissim** arXiv:2510.22788 (U(N) 't Hooft large-N); **Misumi** arXiv:2612.00849 (R²×T² 't Hooft flux, fixed compact N, weak coupling); **Grover** arXiv:2611.07400 and an external public claim Haldane (purity bootstrap); **Meurice** arXiv:2612.06189 (TRG roadmap); **Yi Yu** Zenodo 25530047 (SU(3) plaquette bounds at β=6, no licence, exact rational certificates, fixed spacing); **arhancanli/yang-mills-mass-gap** (WIP, no licence, conditional reduction, "mass gap NOT proved"); **da Silva Jr** Zenodo 25508176 (MIT, conditional seed ≤0.058); **Maloney** 24628312, **Rémondière** 24287758, **George** 23227070, **Smith** 24094979, **One Cube** Hexagon 2610.00341v7, **v4** Preprints 202611.1282.v4, **Agience** entroptics-mass-gap, **Cohen** "One phase or many?", **bharathsrivats** `fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law Lean), **ColinBundschu/mass-gap** (Apache-2.0, incomplete), **scottnarmstrong/yang-mills-informalization** (Apache-2.0), **hairer/humanise-yang-mills** (CC-BY-4.0), **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0): conditional reductions, finite-volume/Lean/statement infrastructure, or lower-dimensional/numerical results; none supplies 4D weak-coupling `(G0)` or `(BC)`. Full URLs/commits/status in `the working archive` §§0-8 and `external_research/HANDOFF.md`.

**Bottom line of external comparison:** the verified report external frontier confirms no usable 4D weak-coupling boundary/cumulant estimate exists externally; Dobrushin-type estimates are strong-coupling, fixed-spacing, and density-ratio-lossy; the surviving target remains the internal conditional architecture `(G0)+(XS)+(BC)+(X)` with normalized \(\delta_n=O(n^{-q})\), \(q>0\).

---

## 6. What is proved, what is not, and open blockers

### 6.1 Proved here (`PROVED`, exact finite-model mathematics)
1. Theorem 1.2 exact all-`f` ANOVA diagonalisation (0.1)-(0.2) for product Bernoulli sites and complete block coarse variable, dimensions 1 and 4, arbitrary legal \(n\ge2\); exact verification exhaustive 1D \(n=2,3\), 4D profiles, direct rational forms including biased monomials.
2. Exact 1D/4D boundary localisation (0.3)-(0.4a) and universal all-\(S\) bound (0.4b)-(0.4c); exact product-support sharp constants \(\max|w|\) and extremizers; exact cancellation criterion for product-support coordinates (\(c_i\in\{0,2,4\}\)) and general \(h(S)=2^d e(S)\).
3. Exact product-support `(G0)` constant (2.1a) \(=((n'+2)/(n'+1))^d=1+d/n'+O(n'^{-2})\) independent of biases, with universal all-\(S\) bounds \((n/(n+2))^d\le b_S/c_S\le((n+2)/n)^d\); \(1\le b_S,c_S\le\lambda\); exact `S(1,1)` `COUNTEREXAMPLE` \(B/C=6/5\), \(D=-1/4\) at \(n=2\).
4. Exact first-variation formula (0.7) and operator `(BC)` bound (0.8) with \(\delta_{n'}=1/n'\), summable; exact rational and finite-difference verification.
5. Exact product-toy ratio (0.9) \(=1\) (all-\(S\) eigenvalue invariance) vs global \(\kappa=(p/q)^N,\kappa^3=(p/q)^{3N}\), tuned-tower table and summability separation (0.11).
6. All arithmetic in `checks.py` (`66 PASS / 0 FAIL` final; see `checks.log`). The 4D non-product search is `NUMERICAL` in `scratch_general4d.py`/`general4d.log` (found no \(|w|\) above the product-support maximum at \(n=2,3\)); the exact all-subset 4D maximizer remains `OPEN` (bounded by (0.4a)/(0.4b)).

### 6.2 Not proved / `OPEN`
- **Actual 4D SU(2) Wilson `(H2)` / boundary budget:** `OPEN`. The complete-coarse product law is not the Wilson measure and complete \(c\) is not a Wilson block variable; no gauge constraints, holonomy, compact cut-locus, massless photon or coherent modes.
- **Exact all-subset 4D complete-coarse maximizer:** `OPEN`; bounded between product-support values (0.4a)/(0.5a) and universal parity-class bounds (0.4b)/(0.5b); non-product search at \(n=2,3\) found no larger value (`NUMERICAL`). All inequalities needed for the summability/operator conclusions are proved universally for all \(S\).
- **`(G0)` all-chaos 4D free-Maxwell Gaussian baseline** (uniform `C_A^0`, `C_B^0<=1+K_0 delta_n`): `OPEN` (report; earlier working reports cube-average numerics not the v7 map).
- **`(BC)` boundary source for 4D massless photon / intermediate non-Wilson laws:** `OPEN`. `(Loc)` false (earlier working reports exact rational 1D Gaussian counterexample); `L`-uniform `(BC_K)` false for actual Wilson \(0\le\beta_W\le1/300\) (report `BL_BCK`); sparse-bundle lower bound `sum_x||Q_xF||^2 >=2k n'^3 c_0(β_W)||F||^2`.
- **`(XS)`, `(P)`, `(X)`, crossover prefix:** `OPEN`; compact Cartan/cut-locus control: `OPEN`; coherent-mode exclusion: patch latent counterexample `R_patch=1.0305626106>1` (report; refined report/180) refutes generic fixed-local-to-all-chaos promotion.
- **Boundary-only global density-ratio budget:** still non-summable \(8^j/j\) (report/178/181); only volume-normalised source/operator budgets can be summable.
- **Actual Wilson counterexample/lower bound:** none produced here; `(H2)_diag` remains `OPEN`; no top-tier/a candidate result/Clay claim.

### 6.3 Hidden failure modes / quantifier checks (`PROVED` warnings)
- **Global vs normalised (`Q1`):** \(B,C\) carry \(n^{-4}\sum_x\); a boundary layer contributes \(O(1/n)\) to forms but \(O(n^3)\) to \(\log(d\mu_1/d\mu_0)\) - never compare scalars without normalisation.
- **Essential bound vs typical cumulant (`Q2`):** compact Wilson cut-locus has \(\inf p/q=0\) on the full group; typical Edgeworth/KL scales \(O(\beta^{-2})\) are not \(L^\infty\) density bounds.
- **Fixed-local vs uniform frontier (`Q3`):** exact fixed-local identities do not uniformise over active extremizers; `(BC)` is exactly the missing uniformity.
- **Sparse-scale quantifier:** \(\kappa_j-1\ge c/j\) on infinitely many sparse scales does not diverge the product (counterexample \(S=\{2^m\}\)); the right condition is \(\sum_j(\kappa_j-1)=\infty\) / \(\sum_j\log\kappa_j=\infty\).
- **Complete-coarse vs parity coarse map:** exact `S(1,1)` failure here does not contradict parity-map numerics (report) or Wilson H2; coarse information matters.

---

## 7. Files and reproducibility

- `REPORT.md` - this report.
- `checks.py` - exact checks and tables: `python3 checks.py > checks.log 2>&1`; final line `=== SUMMARY: ... PASS / 0 FAIL ===`.
- `checks.log` - recorded output of `checks.py` (exact Fraction arithmetic; deterministic floats only in the tuned-tower display table).
- `scratch_explore.py`, `scratch_fast.py`, `scratch_diag.py`, `scratch_verify.py`, `verify.log`, `scratch_general4d.py`, `general4d.log` - exploratory scripts/logs retained for traceability (not needed for final checks); `general4d.log` is the `NUMERICAL` 4D non-product random/structured search.

**Reproduce:**
```sh
cd [redacted]/yang-mills/the working archive
python3 checks.py > checks.log 2>&1
tail -3 checks.log
```

**Public submission:** made via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/LINDEBERG_BOUNDARY_PRODUCT_THEOREM.md --extra the working archive:research/LINDEBERG_BOUNDARY_CHECKS.py`; private inbox record `integration/inbox/W37__W37-211__20261223T065009033694Z__exact-product-site-lindeberg-boundary-localization-and-g0-bc` (integrator review/commit/push only; no `the public repository` edit by this slot).

**Limits.** Everything new here is finite-product-model mathematics (`PROVED` in that model) plus exact rational/arithmetic checks; the tuned-tower float table is deterministic arithmetic/NUMERICAL display, and `check` tolerances on finite-difference derivative are declared. It is not actual 4D SU(2) Wilson theory, not a continuum construction, and not a Clay/top-tier/a candidate result. External results are `QUOTE`/`CLAIMED` from report's verified survey; unlicensed items are cited only, not copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
