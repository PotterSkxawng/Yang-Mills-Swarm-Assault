# LOOP_MCMC - Gauge-invariant loop coordinates, exact block-averaged measures, loop-coordinate Markov chains, and spectral-gap / H2 / (BL) implications

**Working dir (all writes):** `[internal archive]`.
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Loop-coordinate Markov chain dictionary (`PROVED`).** On a finite torus with cube side \(n\), the random-cube heat-bath operator \(K_n=|X|^{-1}\sum_x P_{V_x}\) preserves the gauge-invariant loop algebra \(\mathcal A'\) and is self-adjoint Markov on \(L^2(\mu')\). On mean-zero loop coordinates
   \[
   \langle f,(I-K_n)f\rangle=\frac{n^d}{|X|}\,E'_{n}(f),\qquad
   1-\|K_n\|_{L^2_0}=\frac{n^d}{|X|}\,\lambda_{\min}(E'_n),\qquad
   \mathrm{BP}(n,\varpi)\iff \lambda_{\min}(E'_n)\ge\varpi.
   \]
   Thus the loop-coordinate Poincaré constant is exactly the inverse spectral gap of the cube-resampling chain. In loop coordinates \(P_{V_x}\) is the conditional expectation given the exterior-link \(\sigma\)-field; single-plaquette moves are not generally irreducible (in 2D \(\mathbb Z_2\) they are deterministic due to the torus parity constraint), whereas cube moves are genuine parity-preserving cluster moves. (§1.)

2. **Exact block-averaged measures in loop coordinates (`PROVED` in 2D; `NUMERICAL` exact in 3D Gaussian).**
   - 2D \(\mathbb Z_2\): straight-path \(b\times b\) blocking maps the loop-coordinate product law with \(t=\tanh\beta\) to the same family with \(t\mapsto t^{b^2}\); holonomies are preserved. Checked exactly in rational arithmetic on \(4\times2\to2\times1\) (error \(0\)) and to \(3.8\times10^{-14}\) on \(4\times4\to2\times2\) (dims \(131072\to32\)).
   - 2D \(U(1)\) Villain quadratic: \(F^c_P=\sum_{r\in\{0,1\}^2}F_{2P+r}\), covariance multiplies by \(4\), so the exact coarse law is again Gaussian-Maxwell with \(\beta\mapsto\beta/4\).
   - 2D \(SU(2)\): the coarse face density is the \(b^2\)-fold class convolution; character coefficients obey \(r_j\mapsto r_j^{b^2}\). The Wilson family is **not closed**: matching \(r_{1/2}^4\) with an effective \(\beta_{\rm eff}\) mispredicts \(r_1^4\) by a factor \(2.6\)-\(3.5\) at \(\beta=1,2\) (`NUMERICAL`).
   - 3D \(U(1)\) Gaussian: the exact block-averaged law remains Gaussian, but its coarse covariance on the 2-dimensional closed-form fibre is **not** scalar-Maxwell; anisotropy ratio reaches \(4/3=1.3333\) at \(K=(0,\pi,\pi)\) (`NUMERICAL`, exact Fourier computation).

3. **2D \(\mathbb Z_2\) loop-coordinate chain computed exactly (`NUMERICAL`, exact finite matrices).** On \(4\times2\) (\(512\) loop states), cube kernels \(P_x\) are built from the GF(2) even-parity flip map on affected plaquettes; row sums, reversibility and translation invariance hold to \(<3\times10^{-15}\). Cube-chain gaps decrease with \(\beta\) and increase with cube size; e.g. for \(n'=2\) the chain spectral gap `gap(K_2)` is \(0.49875,0.37167,0.05909,0.002753\) at \(\beta=0.05,0.5,1.2,2.0\), while the Poincaré constant \(1/\lambda_{\min}(E'_2)\) grows from \(1.003\) to \(181.6\). Using the exact H2 constants quoted from report (`QUOTE`) on the same \(4\times2\to2\times1\) toy, the transfer bound \(\mathrm{BP}_{\rm fine}\ge\min(1/C_A,\mathrm{BP}_{\rm coarse}/C_B)\) holds at all six tested \(\beta\) (ratios \(1.11\) to \(21.8\)). (§3.1.)

4. **Gaussian Maxwell loop-coordinate H2 and chain gaps in 2D and 3D (`PROVED` reduction; `NUMERICAL` constants).** The first-chaos loop-coordinate form is diagonal in momentum with exact local-cube symbol \(Q_m(k)=m^{-d}z(k)^*(C_V^TC_V)^+z(k)\). For \(d=2\), the pipeline reproduces report exactly: at \(n=2,L=8\), \(C_B^{\min}(C_A=1)=1.929916\), \(C_B^{\min}(2)=1.702320\), \(C_B^{\min}(\infty)=1.669074\).
   - **Exact feasibility refinement (`PROVED` linear algebra + `NUMERICAL`):** the true joint threshold is \(\alpha=1/C_A<\alpha_{\max}\) where the Schur complement \(S_{\rm eff}(\alpha;K)\) must remain positive definite, not merely \(D_{pp}-\alpha I>0\). Hence the projection number \(1/\lambda_\perp\) is only a lower bound: in 2D \(n=2\), \(C_A^{\min,\rm joint}=0.74370\) vs \(0.70452\) (projection); in 3D \(n=2,L=8\), \(1.22031\) vs \(0.98180\).
   - 2D minimal-torus \(C_B^{\min}(1)=1.9299,1.6084,1.4537,1.3625,1.3021\) for \(n=2,\dots,6\) (`NUMERICAL`); volume growth at \(n=2\): \(1.9299\to2.2915\to2.4951\) for \(L=8,16,32\).
   - 3D Maxwell \(n=2,L=8\): \(C_A^{\min}=1.22031\), \(C_B^{\min}(2)=2.92223\), \(C_B^{\min}(4)=2.38787\), \(C_B^{\min}(\infty)=2.15946\); at \(L=12\): \(1.26072,3.39887,2.33641\). A partial \(n=3\) block at the small-momentum axis \(K=(0,1,0)\) gives \(\alpha_*=0.93249\) (\(C_A\ge1.0724\)), \(C_B(2)=2.1735\), \(C_B(\infty)=1.8367\), improving on \(n=2\).

5. **Spectral-gap collapse of the free-loop chain / why (BP_f) is a separate wall (`PROVED` formula + `NUMERICAL`).** In the massless Gaussian loop models the first-chaos Poincaré constant \(\lambda_{\min}(E'_n)=\min_{k\ne0}\lambda_{\min}D(k)\sim c\,(2\pi/L)^2\to0\), and the cube-chain spectral gap scales as \(L^{-(d+2)}\): in 2D \(n=2\), \(\mathrm{BP}_{\rm fine}=0.3933,0.1073,0.0274\) and cube gap \(=2.46\times10^{-2},1.68\times10^{-3},1.07\times10^{-4}\) for \(L=8,16,32\); in 3D \(n=2\), \(\mathrm{BP}_{\rm fine}=0.1808,0.0844\) and gap \(=2.83\times10^{-3},3.91\times10^{-4}\) for \(L=8,12\). Thus local loop-coordinate cube chains have no uniform-in-volume Poincaré gap at tree level; a nonperturbative mass/toron-tunnelling input is required. This is the `BP_f` denominator in the `(BL)` implication (§1.5).

6. **H2 / (BL) implications and the 4D \(SU(2)\) obstruction (`QUOTE`/`PROVED-CONDITIONAL` + structural `PROOF SKETCH WITH GAPS`).**
   - (H2) constants \((C_A,C_B)\) and coarse chain BP transfer to fine BP: \(\varpi'\ge\min(1/C_A,\varpi_c/C_B)\); equivalently the fine loop-chain gap is controlled by the coarse loop-chain gap and \(C_B\).
   - Conversely the loop-chain gap gives the fibre constant \(C_A=1/\varpi'\), but **cannot** give \(C_B\): \(C_B\) is governed by the off-diagonal Schur/exterior-leakage block \(L'_{HV}\) (equivalently the boundary-layer operator \(S=\sum_x D_x\) of `(BL)`), which is not determined by the exact block-averaged coarse measure alone (`QUOTE` Prop. C of H2_ALTERNATIVE_CURVATURE; `PROVED` algebraic decomposition here). `(BL)` plus the loop-chain gap gives `(X_avg)` with \(\varepsilon_X\le C_\partial/(\varpi n')\), and conditionally \(C_B\le1+K/\sqrt n\) (`QUOTE`/`PROVED-CONDITIONAL`, report/report).
   - For 4D \(SU(2)\) the identified obstructions are: (i) non-closure/non-Gaussianity of the exact block-averaged loop law; (ii) \(C_B\) depends on the fine-fibre off-diagonal block not fixed by the coarse loop measure; (iii) toron/flat-connection zero modes and free-field \(L^{-2}\) BP collapse block a uniform loop-chain gap at weak coupling; (iv) second/higher-chaos factor loss and compact Polyakov loops not covered by the quadratic loop expansion. None is a counterexample to actual \(SU(2)\) Wilson `(H1)/(H2)`; actual Wilson `(H2)`, all-tori `(H1)`, `(BL)` and the loop-coordinate bounds at weak coupling remain `OPEN`.

---

## 1. Loop-coordinate Markov chains and exact operator dictionary

### 1.1 Gauge quotient and loop coordinates (`PROVED`; `QUOTE` H2_SCHUR_ATTACK §1.1, H2_ALTERNATIVE_CURVATURE §4.1)

Let \(\Lambda_L\) be a finite \(d\)-dimensional torus, \(U_e\in G\) compact (finite or compact Lie) links, \(E\) links, \(V=L^d\) vertices, and \(\mu'\) a gauge-invariant probability measure on \(G^E\). On the gauge-invariant Hilbert space \(\mathcal A'=L^2(\mu')^{G^V}\):

- Wilson-loop characters \(\chi_j(U_\gamma)\) (all closed lattice paths \(\gamma\), all representations \(j\)) generate a dense \(*\)-subalgebra of \(\mathcal A'\) (Peter-Weyl + Stone-Weierstrass on compact \(G^E/G^V\)).
- For a cube \(V_x\) of side \(n\) (links with bases in \(x+[0,n)^d\), as in the local-cube convention of H2_SCHUR_ATTACK) let \(P_x\) be conditional expectation given the links outside \(V_x\). Because \(V_x\) is gauge-stable, \(P_x\) preserves \(\mathcal A'\). It acts on loop coordinates as the conditional expectation onto the \(\sigma\)-field generated by loops that avoid the interior of \(V_x\) (exterior links).
- For a straight-path block map \(c\), \(Q=UU^*\) with \(U F=F\circ c\) maps coarse gauge-invariant functions into \(\mathcal A'\) and is the orthogonal projection onto the coarse loop subalgebra; \(P=I-Q\) is the fibre projection.

### 1.2 Cube-resampling chain and Poincaré/spectral-gap dictionary (`PROVED`; cf. SPECTRAL_INDEPENDENCE Lemma 1.1)

Let \(|X|=L^d\) be the number of cube starts and
\[
E'_n(f):=\frac1{n^d}\sum_{x\in X}\mathbb E_{\mu'}\!\left[\operatorname{Var}_{\mu'}(f\mid U_{E\setminus V_x})\right]
=\frac1{n^d}\sum_x\|(I-P_x)f\|^2 .
\]
Define the random-cube heat-bath (Glauber) Markov kernel on loop coordinates
\[
(K_n f)(U):=\frac1{|X|}\sum_{x\in X}\mathbb E_{\mu'}[f\mid U_{E\setminus V_x}]
=\frac1{|X|}\sum_x (P_x f)(U) .
\]
Then \(K_n\) is self-adjoint, \(0\preceq K_n\preceq I\), \(K_n1=1\), and for every \(f\in\mathcal A'\)
\[
\langle f,(I-K_n)f\rangle_{\mu'}=\frac1{|X|}\sum_x\|(I-P_x)f\|^2
=\frac{n^d}{|X|}\,E'_n(f). \tag{1.1}
\]
Consequently, on mean-zero gauge-invariant loop functions,
\[
1-\|K_n\|_{L^2_0(\mu')}=\frac{n^d}{|X|}\,\lambda_{\min}(E'_n),\qquad
\lambda_{\min}(E'_n)=\inf_{f\perp1}\frac{\langle f,L'f\rangle}{\|f\|^2},\quad L'=\frac1{n^d}\sum_x(I-P_x). \tag{1.2}
\]
Equivalently \(\mathrm{BP}(n,\varpi)\iff E'_n(f)\ge\varpi\,\|f\|^2\) for mean-zero \(f\), and the Poincaré constant is \(\varpi^{-1}=1/\lambda_{\min}(E'_n)\). This is the exact loop-coordinate version of the Markov-chain dictionary: a spectral-gap bound for \(K_n\) on the Wilson-loop algebra is the same statement as a Poincaré inequality for the loop-coordinate cube form.

### 1.3 Exact block-averaged measure, coarse chain, and gap transfer (`PROVED`/`QUOTE`)

Given the exact block-averaged measure \(\mu^c:=c_*\mu'\) on coarse loop coordinates, let \(P^c_y\) be the coarse cube conditional expectations and
\[
L_c=\frac1{n^d}\sum_{y\in X_c}(I-P^c_y),\qquad T_c=UL_cU^*.
\]
The coarse chain \(K^c_n=|X_c|^{-1}\sum_y P^c_y\) has spectral gap \((n^d/|X_c|)\lambda_{\min}(L_c)\). The split inequality \(S(n',n;C_A,C_B)\) of v7 is exactly
\[
\frac1{C_A}(I-Q)+\frac1{C_B}T_c\preceq L'\quad\text{on }L^2_0(\mu') \tag{1.3}
\]
(`QUOTE`/`PROVED` H2_SCHUR_ATTACK §1.2, SPECTRAL_INDEPENDENCE §1.2). If \(S(n',n;C_A,C_B)\) holds and \(\mathrm{BP}_{\mu^c}(n,\varpi_c)\) holds, then \(\mathrm{BP}_{\mu'}(n',\varpi')\) holds with
\[
\varpi'=\min\!\left(\frac1{C_A},\frac{\varpi_c}{C_B}\right) \tag{1.4}
\]
(v7 Thm. 100/101; `QUOTE`/`PROVED` SPECTRAL_INDEPENDENCE (3.6)). In loop-coordinate chain language, for dyadic \(n'=bn\) (\(b=2\)): since \(n'^d/|X'|=n^d/|X_c|\), (1.4) reads
\[
\mathrm{gap}(K'_{n'})\ \ge\ \min\!\left(\frac{n'^d/L'^d}{C_A},\,\frac{\mathrm{gap}(K^c_n)}{C_B}\right)
=\frac{n^d}{L^d}\min\!\left(\frac1{C_A},\,\frac{\varpi_c}{C_B}\right), \tag{1.5}
\]
using \(\mathrm{gap}(K'_{n'})=(n'^d/L'^d)\varpi'\), \(\mathrm{gap}(K^c_n)=(n^d/L^d)\varpi_c\), and \(n'^d/L'^d=n^d/L^d\).

### 1.4 Exact Schur criterion and the Schur-renormalized coarse loop generator (`PROVED`; H2_SCHUR_ATTACK §1.2)

In the decomposition \(H=\operatorname{Ran}Q\), \(P=I-Q\), write
\[
L'=\begin{pmatrix}L'_{HH}&L'_{HP}\\L'_{PH}&L'_{PP}\end{pmatrix},\quad
\lambda_\perp=\inf\sigma(PL'P|_{PH'}),\quad
S(\alpha)=U^*L'U-U^*L'P(PL'P-\alpha I)^{-1}PL'U,\quad \alpha=1/C_A.
\]
Then (1.3) holds iff \(\alpha<\lambda_\perp\) and \(C_B^{-1}L_c\preceq S(\alpha)\), i.e.
\[
C_B\ge C_B^{\min}(C_A):=\lambda_{\max}\!\left(S(\alpha)^{-1/2}L_cS(\alpha)^{-1/2}\right). \tag{1.6}
\]
The operator \(S(\alpha)\) is the effective coarse loop-coordinate generator after minimizing over fibre variations with penalty \(\alpha\): its quadratic form on coarse loop functions \(F\) is
\[
\langle UF,S(\alpha)UF\rangle
=\inf_{r\in H^\perp}\Big\{\langle U F+r,L'(UF+r)\rangle-\alpha\|r\|^2\Big\}. \tag{1.7}
\]
The exact joint feasibility threshold is the largest \(\alpha\ge0\) for which \(PL'P-\alpha I\succeq0\) and \(S(\alpha)\succeq0\) simultaneously; the positive part \(S(\alpha)\succ0\) is strictly stronger than \(\alpha<\lambda_\perp\) when \(\dim H>1\), and determines the exact \(C_A^{\min}\). A coarse loop-coordinate chain built only from \(\mu^c\) and \(L_c\) sees \(L_c\) and the compression \(QL'Q\), but not the off-diagonal \(PL'U\) inside \(S(\alpha)\).

### 1.5 (BL) and H2/spectral-gap implications (`QUOTE`/`PROVED-CONDITIONAL`)

For the aligned cube pair \(T(x)\) (coarse cube corresponding to the fine cube \(V'_x\)) define on \(L^2(\mu^c)\)
\[
M_x=U^*P'_xU,\qquad P_{T(x)}=\text{coarse conditional expectation outside }T(x),
\]
\[
D_x:=M_x-P_{T(x)}=(I-P_{T(x)})M_x(I-P_{T(x)})\succeq0,\qquad S:=\sum_{x\in X'}D_x . \tag{1.8}
\]
Here the identity \(D_x=(I-P_T)M_x(I-P_T)\) uses \(M_xP_T=P_T\) (`QUOTE` XAVG_RP §1, BL_BOUND §1). The boundary-layer hypothesis is
\[
\text{(BL)}:\qquad \|S\|_{L^2(\mu^c)}\le C_\partial\, n'^{d-1}\qquad (n'^3\text{ in }d=4). \tag{1.9}
\]
The exact implications are:

1. **`(BL)` + loop-chain gap ⇒ averaged exterior covariance (`PROVED` algebra, `QUOTE` report Thm. 2.1).** If (BL) holds and \(\mathrm{BP}_f\) holds for \(\mu'\) with Poincaré constant \(\varpi\) (equivalently \(\lambda_{\min}(E'_{n'})=\varpi\), i.e. the loop-coordinate cube chain has gap \((n'^d/L'^d)\varpi\)), then
   \[
   \text{(X\_avg)}:\quad \langle F,SF\rangle_{\mu^c}\le\varepsilon_X\sum_x\|g_x\|^2,\qquad
   \varepsilon_X\le\frac{C_\partial}{\varpi\,n'} . \tag{1.10}
   \]
   Thus the Poincaré constant of the loop-coordinate chain is exactly the denominator that converts a boundary-layer norm into the averaged exterior-covariance loss \(\varepsilon_X\).

2. **`(X_avg)` + H2-type fibre/leakage control ⇒ summable \(C_B\) (`QUOTE`/`PROVED-CONDITIONAL`, report Thm. 3.1 via XAVG_RP §5, BL_BOUND §4).** Combining \(\varepsilon_X\le B/n'\) with the strong-coupling fibre \((F)\) and leakage \((D)\) inputs gives \(C_{B,j}\le1+K/\sqrt{n_{j-1}}\) along a dyadic tower, whose product is bounded. The stronger \(C_B\le1+K/n\) needs \(p=2\) or \(O(n'^3)\) shell constants and is not supplied by the present `(BL)` route (`QUOTE` XAVG_RP §5, BL_BOUND §4).

3. **H2 ⇒ loop-chain gap along tower (`PROVED`/`QUOTE`).** \((H1)_0\) plus \(S(n_j,n_{j-1};C_A,C_B)\) with bounded \(C_A\) and bounded \(\prod C_B\) gives a uniform loop-coordinate Poincaré constant along the dyadic tower (Cor. 102). Conversely, the loop-coordinate gap alone yields the fibre constant \(C_A=1/\varpi'\) (`QUOTE` SPECTRAL_INDEPENDENCE §3.3) but not \(C_B\); \(C_B\) requires the Schur exterior block \(S(\alpha)\) or equivalently \(S=\sum_xD_x\) control.

4. **Loop-coordinate interpretation of \(D_x\).** For a coarse loop function \(F\), \(U^*P'_xUF\) is the compressed fine-cube conditional expectation; \(D_x\) is the part of this compression not measurable from the coarse exterior of \(T(x)\). Summing over cubes produces exactly the non-orthogonal boundary-layer leakage that is absent from both the coarse loop law and local fibre variance. In the Gaussian alias block of §3.2, the Schur correction \(D_{sp}(D_{pp}-\alpha)^{-1}D_{sp}^*\) is the finite-dimensional prototype of this leakage; it is why \(C_A^{\min}\) must be computed from the joint Schur positivity, and why coarse-law-only data cannot fix \(C_B\).

---

## 2. Exact block-averaged measures in loop coordinates

### 2.1 2D \(\mathbb Z_2\) pure gauge (`PROVED`; exact rational check)

On an \(L_x\times L_y\) torus, gauge-invariant functions are generated by the \(P=L_xL_y\) plaquette bits \(\omega_p\in\{\pm1\}\) with \(\prod_p\omega_p=1\), plus two holonomies \(h_x,h_y\in\{\pm1\}\). Gauge-orbit counting gives
\[
\mu_{t}(\omega,h_x,h_y)=\frac1{Z}\mathbf 1_{\{\prod\omega_p=1\}}\prod_p(1+t\omega_p)\cdot\frac12\cdot\frac12,\qquad t=\tanh\beta . \tag{2.1}
\]
For the straight-path block map \(b=2\), the coarse plaquette bits are
\[
\omega^c_{I,J}=\prod_{a,b\in\{0,1\}}\omega_{2I+a,2J+b}, \tag{2.2}
\]
and coarse holonomies equal the fine ones: coarse \(x\)-holonomy along a coarse cycle of length \(L_x/2\), each coarse link being a product of two fine links, covers each fine \(x\)-cycle link once, so \(h_x^c=h_x\), \(h_y^c=h_y\). Each coarse block has \(b^2=4\) independent fine plaquettes with marginal mean \(t\); hence \(\mathbb E[\omega^c_{I,J}]=t^4\) and, on disjoint blocks, the push-forward measure is again (2.1) with
\[
t^c=t^{b^2}=t^4 \qquad (\tanh\beta_c=(\tanh\beta)^4). \tag{2.3}
\]
Our exact rational check on \(4\times2\to2\times1\) gives zero discrepancy (computing push-forward weights as `Fraction` polynomials at \(t=1/3\)); on \(4\times4\to2\times2\) the floating check gives error \(3.81\times10^{-14}\) over \(131072\to32\) states (`results/z2_checks.log`, `results/checks.log` C4).

**Loop-coordinate cube kernel.** Let \(V\) be a cube of side \(m\) (links with bases \(x_0+[0,m)^2\)) on the torus. The set \(A_x\) of plaquettes touching \(V\) has \(|A_x|=m^2+2m\) on a non-wrapping torus (on \(4\times2\) with \(m=2\), wrap reduces it to \(6\)). Fixing exterior links fixes all plaquettes outside \(A_x\) and the product \(\prod_{p\in A_x}\omega_p\) (the boundary flux). The inside links modulo interior gauge transformations (at vertices with all incident links inside \(V\)) have dimension \(2m^2-(m-1)^2=|A_x|-1\) (when non-wrapping), equal to the dimension of even-parity flips on \(A_x\). Therefore the conditional law of the loop coordinates given exterior links is
\[
\mathbb P_{x,t}(\delta\mid\omega)\propto\prod_{p\in A_x}\big(1+t\,\omega_p(-\omega_p)^{\delta_p}\big),\qquad \delta\in\{0,1\}^{A_x},\quad \sum_{p\in A_x}\delta_p=0\ \mathrm{mod}\ 2, \tag{2.4}
\]
with a deterministic holonomy shift \(h\mapsto h\oplus T_x(\delta)\), where \(T_x\) is the GF(2)-linear map obtained by solving \(\operatorname{curl}_{V}f=\delta\) and reading off the change of the two representative cycles. Formula (2.4) is the exact heat-bath transition kernel in loop coordinates; for \(m=1\) on a torus where the cube does not wrap, \(|A_x|=3\) (a triple of plaquettes) and the kernel is a parity-preserving 3-plaquette cluster move. Single-plaquette heat-bath is the identity on the even-parity constraint.

### 2.2 2D \(U(1)\) Villain quadratic / Gaussian field-strength sector (`PROVED`)

In 2D the plaquette field strengths \(F_p\) are the gauge-invariant loop coordinates in the zero-flux sector (\(\sum_p F_p=0\)), with Gaussian weight \(\prod_p e^{-\beta F_p^2/2}\). The straight-path block map gives by Abelian Stokes
\[
F^c_P=\sum_{r\in\{0,1\}^2}F_{2P+r}. \tag{2.5}
\]
The four fine plaquettes in a block are disjoint across blocks, so \(F^c_P\) are Gaussian with variance \(4/\beta\) (white on the coarse zero-sum subspace); equivalently the exact block-averaged law is the same model with \(\beta^c=\beta/4\). This closure is what makes the 2D Gaussian model of §3.2-3.3 exactly solvable; harmonic holonomies are separate flat modes not coupled to \(F\) in the Abelian zero-flux sector.

### 2.3 2D \(SU(2)\): class convolution, character blocking, non-closure (`PROVED` at face-weight level + `NUMERICAL`)

For a central class density \(h(\theta)\) on \(SU(2)\) (class angle \(\theta\in[0,\pi]\), Haar class measure \(dg=(2/\pi)\sin^2\theta\,d\theta\)), write
\[
h(\theta)=\sum_{j\in\frac12\mathbb Z_{\ge0}} d_j\,r_j\,\chi_j(\theta),\qquad d_j=2j+1,\quad
r_j=\frac1{d_j}\int h(g)\chi_j(g)\,dg . \tag{2.6}
\]
The \(b^2\)-fold convolution density \(h^{*b^2}\) has coefficients \(r_j\mapsto r_j^{b^2}\). In 2D pure gauge on a torus the gauge-invariant face variables carry the product of single-plaquette class densities subject to the single global torus relation; blocking a \(b\times b\) block of faces sends the coarse face holonomy to the ordered product of the \(b^2\) fine face holonomies, so at the level of face/character data the exact block-averaged law has coefficients \(r_j^{b^2}\) (standard 2D lattice-gauge factorization; `PROVED`). For the Wilson density \(h_\beta(\theta)=e^{\beta\cos\theta}/Z\),
\[
r_j(\beta)=\frac{\int_0^\pi e^{\beta\cos\theta}\chi_j(\theta)\sin^2\theta\,d\theta}
{(2j+1)\int_0^\pi e^{\beta\cos\theta}\sin^2\theta\,d\theta}. \tag{2.7}
\]
Quadrature (2000-point Simpson, `su2_class.py`) gives at \(\beta=1\): \(r_{1/2}=0.24019372\), \(r_1=0.03922510\); after blocking \(r_{1/2}^4=0.003328\), \(r_1^4=0.000002\), while the Wilson density with \(\beta_{\rm eff}=0.01331\) matching \(r_{1/2}^4\) predicts \(r_1=0.000007\) (mismatch \(5.0\times10^{-6}\)); at \(\beta=2\): \(r_{1/2}^4=0.035194\), \(r_1^4=0.000320\), \(\beta_{\rm eff}=0.14089\), predicted \(r_1=0.000826\) (mismatch \(5.06\times10^{-4}\)). Thus the Wilson family is not closed under exact blocking even in 2D; the heat-kernel family (arbitrary \(r_j\)) is the natural closed coordinate system.

### 2.4 3D \(U(1)\) Gaussian: exact pushforward is Gaussian but not Maxwell (`NUMERICAL`, exact finite Fourier computation)

In \(d\ge3\), the fine Gaussian Maxwell field lives on closed 2-cochains in the exact sector: in Fourier, at each \(k\ne0\),
\[
\hat F(k)=\sqrt{M^d}\ U(k)X(k),\qquad
U(k)\ \text{orthonormal basis of }\ker d_2(k),\quad \dim\ker d_2(k)=d-1, \tag{2.8}
\]
where \(d_2(k)\) is the discrete exterior derivative symbol with entries \(e^{ik_\mu}-1\). The block sum on component \((\mu\nu)\) gives
\[
\hat F^c_{\mu\nu}(K)=2^{-d}\sum_{\nu\in\{0,1\}^d}(1+e^{ik_\nu^{(\nu,\mu)}})(1+e^{ik_\nu^{(\nu,\nu)}})\,\hat F_{\mu\nu}(k_\nu),\qquad
k_\nu=\tfrac{K+2\pi\nu}{2}. \tag{2.9}
\]
The coarse covariance \(\Sigma_F^c(K)\) is obtained from (2.9) and is supported on the coarse closed subspace. It is not in general a scalar multiple of the coarse projector \(U_c(K)U_c(K)^*\): at \(L=8\), \(K=(0,\pi,\pi)\), the two coarse-fibre eigenvalues are \(1536,2048\) (ratio \(4/3\)); at \(K=(0,2\pi/8,2\pi/8)\) the ratio is \(1.039\), while at axis momenta and \(K=(\pi,\pi,\pi)\) it is \(1\) (`gauss3d_diag.py`, log in `results/checks.log` C7). Hence the exact block-averaged measure is Gaussian but leaves the closed "Maxwell with one coupling" family in 3D; the same mechanism is stronger in 4D.

---

## 3. Solved loop-coordinate testbeds: chain gaps, Schur constants, volume scaling

### 3.1 2D \(\mathbb Z_2\) pure gauge: exact loop-coordinate chain (`NUMERICAL`, exact finite matrices)

We implemented the state space (2.1), the GF(2) flip/holonomy map, and the exact kernel (2.4) for \(L_x\times L_y=4\times2\) (fine states \(2^{9}=512\)). Checks (`run_z2.py`, `results/z2_chain.log`): symmetry of the weighted Dirichlet matrix \(<3\times10^{-16}\), translation invariance of \(L'\) \(<3\times10^{-15}\), kernel constant vector residual \(<10^{-15}\); each cube kernel is stochastic to \(2\times10^{-16}\) and reversible to \(9\times10^{-19}\). The spectral gaps/Poincaré constants were obtained by exact translation-character decomposition (\(\mathbb Z_4\times\mathbb Z_2\)) and Lanczos on the small blocks (conjugate characters identified; verified against dense 70-step Lanczos to \(<10^{-7}\)).

**Table 3.1 - exact loop-coordinate cube chain on \(4\times2\) (`NUMERICAL`; `m=n'` cube side in links).**

| \(\beta\) | \(m\) | Poincaré const. \(1/\lambda_{\min}(E'_m)\) | \(\lambda_{\min}(E'_m)=\mathrm{BP}\) | cube-chain gap \(K_m\) | \(t=\tanh\beta\) |
|---:|---:|---:|---:|---:|---:|
| 0.05 | 1 | 0.50499 | 1.98025 | 0.24753 | 0.04996 |
| 0.05 | 2 | 1.00251 | 0.99750 | 0.49875 | 0.04996 |
| 0.30 | 1 | 0.68088 | 1.46868 | 0.18358 | 0.29131 |
| 0.30 | 2 | 1.10130 | 0.90802 | 0.45401 | 0.29131 |
| 0.50 | 1 | 1.07982 | 0.92608 | 0.11576 | 0.46212 |
| 0.50 | 2 | 1.34527 | 0.74334 | 0.37167 | 0.46212 |
| 0.80 | 1 | 2.77628 | 0.36019 | 0.04502 | 0.66404 |
| 0.80 | 2 | 2.41083 | 0.41480 | 0.20740 | 0.66404 |
| 1.20 | 1 | 12.0501 | 0.08299 | 0.01037 | 0.83365 |
| 1.20 | 2 | 8.46126 | 0.11819 | 0.05909 | 0.83365 |
| 2.00 | 1 | 246.212 | 0.004062 | 0.000508 | 0.96403 |
| 2.00 | 2 | 181.594 | 0.005507 | 0.002753 | 0.96403 |

**Coarse loop chain \(2\times1\), \(n=1\), and transfer check.** Coarse loop-state space has \(2^{3}=8\) states, \(\mathrm{BP}_{\rm coarse}(n=1)=\lambda_{\min}(E^c_1)\) equals \(0.90033,0.80262,0.62005,0.46295,0.23841,0.07833,0.01633,0.003318,0.0006707,1.229\times10^{-5}\) at \(\beta=0.05,0.1,0.2,0.3,0.5,0.8,1.2,1.6,2.0,3.0\) (`results/z2_checks.log`). On the same \(4\times2\to2\times1\) toy, report (`QUOTE`, H2_ALTERNATIVE_CURVATURE §4.3 table) gives exact H2 constants \(C_B^{\min}(C_A=1)=1.004992,1.019867,1.077918,1.169820,1.430219,1.913957,2.421457,2.609826,2.654833,2.666448\) at the same \(\beta\)'s (with \(C_A^{\min}\le0.75<1\)). Checking the loop-chain transfer bound (1.4) with \(C_A=1\) gives (`results/z2_transfer.log`):

| \(\beta\) | \(\mathrm{BP}_{\rm fine}(n'=2)\) | \(\mathrm{BP}_{\rm coarse}(n=1)\) | \(C_B^{\min}(1)\) (quoted) | rhs \(\min(1,\mathrm{BP}_c/C_B)\) | holds |
|---:|---:|---:|---:|---:|:---:|
| 0.05 | 0.997498 | 0.900332 | 1.004992 | 0.895860 | yes |
| 0.30 | 0.908015 | 0.462950 | 1.169820 | 0.395745 | yes |
| 0.50 | 0.743343 | 0.238406 | 1.430219 | 0.166692 | yes |
| 0.80 | 0.414795 | 0.078331 | 1.913957 | 0.040926 | yes |
| 1.20 | 0.118186 | 0.016325 | 2.421457 | 0.006742 | yes |
| 2.00 | 0.005507 | 0.000671 | 2.654833 | 0.000253 | yes |

This is a genuine gauge-invariant loop-coordinate validation of the H2⇒BP transfer; it is a tiny toy (\(n'=2,n=1,L=4\times2\)) and not a 4D assertion. Note the single-site heat-bath on loop coordinates is deterministic, so the chain tested is the cube-resampling chain \(K_m\), not plaquette Glauber.

### 3.2 Gaussian loop-coordinate symbols and exact Schur feasibility (`PROVED` reduction; `NUMERICAL` constants)

For the Gaussian Maxwell field in \(d=2,3\), the first-chaos loop-coordinate Dirichlet form is diagonal in momentum. Let \(q=\binom d2\), \(r=d-1\), let \(C_V\) be the local incidence matrix from links of the side-\(m\) cube to all touching plaquettes, and put
\[
z_m(k)_\alpha=C_V^T\big(e^{ik\cdot p}\big)_{\text{component }\alpha},\qquad
Q_m(k)_{\alpha\beta}=\frac1{m^d}z_m(k)_\alpha^*\,(C_V^TC_V)^+z_m(k)_\beta, \tag{3.1}
\]
with gauge-orthogonal pseudoinverse on the gauge complement (verified residual \(<2\times10^{-15}\) in 2D and \(<10^{-14}\) in 3D). For a closed-fibre basis \(U(k)\) of \(\ker d_2(k)\),
\[
D(k)=U(k)^*Q_{n'}(k)U(k)\quad(r\times r),\qquad
\lambda_{\min}(E'_{n'})=\min_{k\ne0}\lambda_{\min}D(k) \tag{3.2}
\]
(and the fine loop-chain gap is \((n'^d/M^d)\lambda_{\min}(E'_{n'})\), \(M=2L\)). This reproduces the 2D \(U(1)\) formula of H2_SCHUR_ATTACK §3.1.

For the exact block-averaged coarse law, let \(K\) be a coarse momentum, \(k_\nu=(K+2\pi\nu)/2\), \(U_c=U(K)\), and let \(M(k)\) be the diagonal matrix with entries \((1+e^{ik_\mu})(1+e^{ik_\nu})\) on components \((\mu\nu)\). Then
\[
\Sigma_F^c(K)=2^{-2d}\sum_\nu M(k_\nu)\,M^d\,U(k_\nu)U(k_\nu)^*\,M(k_\nu)^* \tag{3.3}
\]
(setting \(\beta=1\)), and the actual coarse cube-form matrix \(B_c(K)\) is computed from the coarse link precision kernel
\[
P_c(K)=C_{\rm curl}(K)^*\,\Sigma_F^c(K)^+\,C_{\rm curl}(K),\qquad
B_c(K)=\frac{L^d}{n^d}\big(z_a^*P_{\rm loc}^+z_b\big)_{a,b}, \tag{3.4}
\]
where \(P_{\rm loc}\) is the restriction of the inverse-Fourier transform of \(P_c(K)\) to links of the coarse cube (no \(1/L^d\) after the DFT; validated in 2D by checking \(B_c(K)=R_K\Sigma_Y(K)\) to \(10^{-15}\)). In the alias Gaussian coordinates \(X=(X_\nu)\), \(N=2^d r\), \(D_f=\mathrm{diag}_\nu D(k_\nu)\), the coarse projection is \(Q=A^*(AA^*)^{-1}A\) with \(A=(U_c^*M(k_\nu)U(k_\nu))_\nu\), and the coarse form matrix on \(X\) is
\[
C_X=\frac1{s^2}A^*(AA^*)^{-1}B_c(K)(AA^*)^{-1}A,\qquad s^2=\frac{M^d}{4^d},\qquad
C_S=V^*C_XV, \tag{3.5}
\]
where \(V\) is an orthonormal basis of \(S=\operatorname{Ran}Q\). In the decomposition \(S\oplus S^\perp\), the H2 inequality at \(K\) is
\[
D(K)-\alpha P_{S^\perp}-C_B^{-1}C_X(K)\succeq0,\qquad \alpha=1/C_A. \tag{3.6}
\]
Writing \(D_S=V^*D_fV\), \(D_{pp}=V_p^*D_fV_p\), \(D_{sp}=V^*D_fV_p\), this is equivalent to
\[
D_{pp}-\alpha I\succ0,\qquad
S_{\rm eff}(\alpha;K):=D_S-D_{sp}(D_{pp}-\alpha I)^{-1}D_{sp}^*\succ0
\]
and
\[
C_B\ge \lambda_{\max}\!\left(S_{\rm eff}(\alpha;K)^{-1/2}C_S(K)S_{\rm eff}(\alpha;K)^{-1/2}\right). \tag{3.7}
\]
Hence
\[
\frac1{C_A}<\alpha_{\max}:=\min_K\sup\{\alpha\ge0: S_{\rm eff}(\alpha;K)\succ0\},\qquad
C_A^{\min,\rm joint}=\frac1{\alpha_{\max}}; \tag{3.8}
\]
the projection number \(1/\lambda_\perp=1/\min_{K}\min\sigma(D_{pp})\) is merely a lower bound. This is a strict linear-algebra refinement of the feasibility statement in H2_SCHUR_ATTACK §1.2; the C_B evaluations at C_A=1,2,∞ remain unchanged. (At α=0, \(S_{\rm eff}(0;K)\) is the Schur complement of the positive-definite \(D_f\) onto \(S\), hence positive.)

**Checks (`results/checks.log`).** 2D \(n=2,L=8\): \(C_A^{\min,\rm joint}=0.743699\), projection \(0.704519\), \(C_B(1)=1.929916\), \(C_B(2)=1.702320\), \(C_B(\infty)=1.669074\), gauge residual \(1.1\times10^{-16}\), alias normalization errors \(<10^{-15}\). Momentum canonicalization under coordinate permutations and \(k\mapsto-k\) checked against direct dense local-cube evaluation: max error \(5.1\times10^{-16}\); identity \(Q(-k)=\overline{Q(k)}\) verified to \(5.1\times10^{-16}\); all closed-fibre \(D(k)\) eigenvalues positive (min \(0.7402\) over sample in checks, exact dense tables below).

### 3.3 2D Maxwell loop-coordinate tables (`NUMERICAL`)

**Table 3.3a - dyadic minimal tori \(L=2n+4\) (first chaos).**

| \(n\) | \(L\) | \(C_A^{\min,\rm joint}\) | projection \(1/\lambda_\perp\) | \(C_B(1)\) | \(C_B(2)\) | \(C_B(\infty)\) | \(\mathrm{BP}_{\rm fine}\) | \(\mathrm{BP}_{\rm coarse}\) | cube gap fine | cube gap coarse | transfer check (\(C_A=2,C_B(2)\)) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---:|
| 2 | 8 | 0.743699 | 0.704519 | 1.929916 | 1.702320 | 1.669074 | 0.393298 | 0.649587 | 0.024581 | 0.040599 | 0.393298 ≥ 0.381590 |
| 3 | 10 | 0.789681 | 0.770337 | 1.608389 | 1.473591 | 1.460056 | 0.439960 | 0.643837 | 0.039596 | 0.057945 | 0.439960 ≥ 0.436917 |
| 4 | 12 | 0.823827 | 0.812346 | 1.453718 | 1.362606 | 1.349179 | 0.469653 | 0.639206 | 0.052184 | 0.071023 | 0.469653 ≥ 0.469106 |
| 5 | 14 | 0.849110 | 0.841517 | 1.362482 | 1.296547 | 1.286598 | 0.490017 | 0.635163 | 0.062502 | 0.081016 | 0.490017 ≥ 0.489888 |
| 6 | 16 | 0.868316 | 0.862926 | 1.302133 | 1.251224 | 1.244520 | 0.504784 | 0.631656 | 0.070985 | 0.088827 | 0.504784 ≥ 0.500000 |

Here \(\mathrm{BP}\) denotes \(\lambda_{\min}(E_n)\) (the BP constant \(\varpi\), not its reciprocal); cube gap means spectral gap of \(K_n=(n^2/L^2)\varpi\). The transfer check is (1.4) with \(C_A=2,C_B=C_B^{\min}(2)\). Values at \(n=2,3,4,5,6\) for \(C_B(1)\) reproduce H2_SCHUR_ATTACK Table 1. The \(C_A^{\min,\rm joint}\) column replaces the projection lower bound; in particular at \(n=2\) the true joint threshold is \(0.7437\), not \(0.7045\).

**Table 3.3b - volume dependence at \(n=2\) (`NUMERICAL`).**

| \(L\) | \(C_A^{\min,\rm joint}\) | \(C_B(1)\) | \(C_B(2)\) | \(C_B(\infty)\) | \(\mathrm{BP}_{\rm fine}\) | \(\mathrm{BP}_{\rm coarse}\) | cube gap fine | cube gap coarse |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 0.743699 | 1.929916 | 1.702320 | 1.669074 | 0.393298 | 0.649587 | 2.4581×10⁻² | 4.0599×10⁻² |
| 16 | 0.770083 | 2.291536 | 1.930424 | 1.840607 | 0.107269 | 0.181198 | 1.6761×10⁻³ | 2.8312×10⁻³ |
| 32 | 0.778700 | 2.495072 | 2.013461 | 1.898761 | 0.027409 | 0.046559 | 1.0707×10⁻⁴ | 1.8187×10⁻⁴ |

The factors \(\mathrm{BP}(L=8)/\mathrm{BP}(L=16)\approx3.67\), \(\mathrm{BP}(16)/\mathrm{BP}(32)\approx3.91\) approach \(4=(16/8)^2\), confirming the free-field zero-mode scaling \(\mathrm{BP}\sim c(2\pi/L)^2\); cube gaps scale by the additional \((n/L)^2\) factor, i.e. \(L^{-4}\) in 2D. H2 constants increase with volume at fixed \(n\) (as in the 2D prototype of H2_SCHUR_ATTACK Table 2) and appear to approach finite limits; no `SU(2)` conclusion is drawn from this abelian testbed.

### 3.4 3D Maxwell (`NUMERICAL`; exact finite Fourier/local-cube computations)

**Table 3.4a - 3D closed-2-form Maxwell \(n=2\) (actual block-averaged coarse form via (3.3)-(3.5)).**

| \(L\) | \(C_A^{\min,\rm joint}\) | projection | \(C_B(2)\) | \(C_B(3)\) | \(C_B(4)\) | \(C_B(\infty)\) | \(\mathrm{BP}_{\rm fine}\) | cube gap fine | worst \(\alpha\) \(K\) | worst \(C_B\) \(K\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| 8 | 1.220315 | 0.981801 | 2.922232 | 2.510978 | 2.387866 | 2.159464 | 0.180836 | 2.8256×10⁻³ | (0,7,0) | (0,7,0)/(7,0,0) |
| 12 | 1.260722 | 0.981331 | 3.398866 | 2.813508 | 2.644057 | 2.336407 | 0.084393 | 3.9071×10⁻⁴ | (0,0,1) | (0,0,11)/(0,0,1) |

Unlike 2D, in 3D \(C_A=1\) is **infeasible** at \(n=2\) (joint threshold \(1.22\)-\(1.26\), and the projection itself is \(0.98\)); \(C_B^{\min}\) at the feasible \(C_A=2\) is about \(2.9\)-\(3.4\). Values increase with volume, as in 2D; \(\mathrm{BP}_{\rm fine}\) halves from \(L=8\) to \(12\) (vs \((12/8)^2=2.25\)), again the free-field \(L^{-2}\) zero-mode scaling. The cube-chain gap ratio \(2.826\times10^{-3}/3.907\times10^{-4}=7.23\) matches \((12/8)^3\times(0.1808/0.0844)=7.23\).

**Partial \(n=3\) block check (`NUMERICAL`, one block, not a full momentum scan).** For \(L=10,n=3,M=20\), the small-momentum axis block \(K=(0,1,0)\) (computed with CG at the fine cube side \(m=6\) and the exact coarse precision kernel (3.3)-(3.4)) gives
\[
\alpha_*=0.932488\ (C_A\ge1.07240),\quad C_B(2)=2.17353,\quad C_B(\infty)=1.83665,\quad
D_S\ {\rm eigs}\ [0.26328,0.27598],\quad C_S\ {\rm eigs}\ [0.36006,0.42175].
\]
For comparison the same block at \(n=2,L=8\) has \(\alpha_*=0.819461\ (C_A\ge1.22031)\), \(C_B(2)=2.92223\), \(C_B(\infty)=2.15946\), \(D_S\) eigs \([0.27401,0.29640]\), \(C_S\) eigs \([0.35721,0.47084]\). Thus the constants improve with \(n\) at the axis block (consistent with \(1+O(1/n)\) behavior), but the full \(n=3\) momentum scan and the \(4D\) Maxwell calculation (M4 of H2_SCHUR_ATTACK) are not completed here. Also, at this block the actual coarse covariance \(\Sigma_Y(K)\) is isotropic \(2070.774\,I\), while the actual coarse form \(B_c(K)\) has eigenvalues \(745.6,873.4\), so the renormalized coarse loop generator differs from the Maxwell reference even where covariance is isotropic.

**3D non-closure summary.** The exact block-averaged 3D Gaussian law is Gaussian with covariance (3.3), and its anisotropic coarse covariance (ratio up to \(4/3\)) proves it is not a scalar Maxwell law. Its actual coarse form \(B_c(K)\) must therefore be recomputed from the link-precision kernel (3.4) rather than using the Maxwell symbol \(Q_n(K)\); our 3D tables use the actual \(B_c\). In 2D the same pipeline reproduces \(B_c=R_K\Sigma_Y\) exactly, confirming implementation.

---

## 4. Obstruction for 4D \(SU(2)\) Wilson (actual theory) and what is *not* claimed

The following separates actual-Wilson statements from toy/testbed results.

### 4.1 Actual 4D \(SU(2)\) Wilson: status (`OPEN`)

For the actual 4D \(SU(2)\) Wilson measure along the continuum tuning, none of the following is proved here or elsewhere in the audited corpus: weak-coupling `(H2)` along the dyadic tower, all-tori `(H1)`, the boundary-layer bound `(BL)` at any \(\beta_W>0\), or a uniform weak-coupling loop-coordinate Poincaré constant. The results below are obstructions to **routes/sufficient conditions** and exact properties of solvable testbeds, not counterexamples to actual Wilson `(H1)/(H2)/(BL)`.

### 4.2 Identified obstructions

**O1 - Exact block-averaged loop measure is not a closed local Gibbs family (`PROVED` 2D/Gaussian, `NUMERICAL` 3D Gaussian, `PROOF SKETCH WITH GAPS`/`CONJECTURE` for 4D \(SU(2)\)).**
- `PROVED` (2D \(\mathbb Z_2\)): closure with \(t\mapsto t^4\) and preserved holonomies. `PROVED` (2D \(U(1)\) Gaussian): closure with \(\beta\mapsto\beta/4\).
- `NUMERICAL` (3D \(U(1)\) Gaussian): Gaussian pushforward remains Gaussian but its coarse covariance is non-scalar on the 2D closed fibre (anisotropy \(4/3\) at \(K=(0,\pi,\pi)\)), so it leaves the Maxwell family; the actual coarse generator differs from the Maxwell symbol.
- `PROVED`+`NUMERICAL` (2D \(SU(2)\) Wilson): Wilson class density is not closed under convolution (character mismatch by factor \(2.6\)-\(3.5\) at \(\beta=1,2\)); only the full heat-kernel character family closes.
- For 4D \(SU(2)\) Wilson, the exact block-averaged measure is non-Gaussian and nonlocal in loop coordinates; the number of independent Wilson loops touching a cube of side \(n\) grows like the number of links \(\sim n^4\), and no finite local class/character closure exists. A proof of H2/Poincaré along intermediate tower laws cannot assume the coarse laws remain Wilson measures (as already flagged in v7 Remark 123). This implication for 4D \(SU(2)\) is `PROOF SKETCH WITH GAPS` (no counterexample; no closure theorem).

**O2 - \(C_B\) is not determined by the coarse loop-coordinate law (`PROVED` finite-dimensional algebra; `QUOTE` Prop. C of H2_ALTERNATIVE_CURVATURE).**
From (1.6)-(1.7), \(C_B^{\min}\) requires \(PL'U\) (the exterior leakage of coarse loop observables across cube boundaries) and the Schur complement \(S(\alpha)\); the coarse law \(\mu^c\) and coarse form \(L_c\) only determine \(QL'Q\) and \(L_c\). Exact Schur algebra in (3.7)-(3.8) exhibits the same obstruction in the Gaussian alias block: the joint threshold \(\alpha_{\max}\) depends on \(D_{sp}(D_{pp}-\alpha I)^{-1}D_{sp}^*\), and the \(C_B\) condition involves \(C_S\) compared to \(S_{\rm eff}\), not merely the coarse form matrix. Thus a loop-coordinate MCMC constructed solely on the exact block-averaged measure cannot certify H2; it must also control fine exterior conditional covariance/boundary leakage. This is `PROVED` algebra and is consistent with the finite-dimensional counterexample family of H2_ALTERNATIVE_CURVATURE §5 (where fixed coarse data allow \(C_B\to\infty\)).

**O3 - Local loop-coordinate chain has no uniform weak-coupling Poincaré gap due to flat/toron zero modes (`PROVED` free-field formula + `NUMERICAL` 2D/3D; `QUOTE`/`PROOF SKETCH WITH GAPS` for SU(2)).**
In the Gaussian loop-coordinate models the cube-resampling chain spectral gap is exactly \((n'^d/M^d)\lambda_{\min}(E'_{n'})\), with \(\lambda_{\min}(E'_{n'})=\min_{k\ne0}\lambda_{\min}D(k)\sim c\,|k|^2\) as \(k\to0\). Tables 3.3b/3.4a confirm \(\mathrm{BP}_{\rm fine}\propto L^{-2}\) and cube gap \(\propto L^{-(d+2)}\) as the torus grows: the massless zero mode gives no uniform-in-\(L\) Poincaré constant. For \(SU(2)\) at weak coupling the same role is played by the classical toron/flat-connection manifold \(U_\mu=e^{ia_\mu\sigma_3}\) (zero action for every \(\beta_W\); `PROVED` classical algebra in SPECTRAL_INDEPENDENCE §4.2(6)); local cube moves cannot efficiently move torons, and the tree-level free Maxwell/scalar limit has vanishing BP constant (`QUOTE`/`PROVED` formula, SPECTRAL_INDEPENDENCE §4.2(5)). A nonperturbative mass/toron-tunnelling input is therefore required for any uniform loop-chain Poincaré bound at weak coupling. This is an obstruction to the H1/BP input of the H2⇒BP tower and to the `(BL)+(BP_f)⇒(X_avg)` route (where \(1/\varpi\) appears in (1.10)), not a counterexample to actual Wilson H2.

**O4 - Higher-chaos and compact Polyakov/holonomy sectors (`QUOTE` H2_SCHUR_ATTACK §2.3-2.9).**
At weak coupling the gauge-invariant loop observable starts at second Wiener chaos; first-chaos bounds transfer to chaos \(m\) only with factor \(m\) (`PROVED` number-operator bound, sharp general transfer), not uniformly in the loop algebra. Noncontractible Polyakov loops have \(O(1)\) holonomy at weak coupling (flat-connection toy: \(\operatorname{Tr}\prod_{j=1}^L e^{i\theta\sigma_3/(2L)}=2\cos\theta\), all even powers contribute; `COUNTEREXAMPLE` to quadratic truncation of loop coordinates). Neither second-chaos nor quadratic loop truncation controls the compact holonomy sector or the area-law difference of parallel Polyakov loops; these are precisely the nonperturbative 4D \(SU(2)\) degrees of freedom not visible in the 2D/3D Gaussian and 2D \(\mathbb Z_2\) loop-coordinate testbeds.

**O5 - Even the first-chaos Gaussian loop-coordinate H2 constants are not uniformly close to 1 at small \(n\) in 3D (`NUMERICAL`).**
At \(n=2,L=8\), 3D closed-2-form Maxwell has \(C_A^{\min,\rm joint}=1.2203>1\) and \(C_B^{\min}(2)=2.922\); even at the feasible \(C_A=4\), \(C_B^{\min}=2.388\). The \(n=3\) partial block shows improvement (axis block \(C_A\ge1.073,C_B(2)=2.174\)), consistent with decay, but a uniform proof would need a full 3D/4D volume-uniform symbol estimate (M4 not completed; the 4D closed-2-form local-cube inverse is much larger). This is a quantitative warning, not a 4D no-go.

---

## 5. Proved vs conditional vs numerical status

| Item | Label | Where |
|---|---|---|
| Loop-coordinate gauge quotient; \(P_{V_x},Q\) preserve \(\mathcal A'\) | `PROVED` (quoted/proved) | §1.1 |
| \(K_n=\frac1{|X|}\sum P_x\) Markov; \(1-\|K_n\|=\frac{n^d}{L^d}\lambda_{\min}(E'_n)\); BP⇔gap | `PROVED` | §1.2 (1.1)-(1.2) |
| Exact Schur criterion; \(S(\alpha)\) effective coarse generator; coarse gap transfer (1.4) | `PROVED`/`QUOTE` | §1.3-1.4 |
| Joint feasibility threshold \(\alpha_{\max}\) via \(S_{\rm eff}(\alpha;K)\succ0\) | `PROVED` algebra | §3.2 (3.8) |
| `(BL)+(BP_f)⇒(X_avg)` with \(\varepsilon_X\le C_\partial/(\varpi n')\); `(X_avg)⇒C_B\le1+K/\sqrt n` conditional on `(F),(X),(D)` | `QUOTE`/`PROVED-CONDITIONAL` | §1.5 (1.10) |
| 2D \(\mathbb Z_2\) block closure \(t\mapsto t^{b^2}\), holonomy preservation | `PROVED` + exact rational check | §2.1, C4 |
| 2D \(\mathbb Z_2\) loop-coordinate cube kernel (2.4), flip/holonomy map | `PROVED` / exact finite enumeration | §2.1, §3.1 |
| 2D \(\mathbb Z_2\) exact loop-chain gaps on \(4\times2\); H2 transfer using quoted report constants | `NUMERICAL` (exact finite matrices; H2 values `QUOTE`) | §3.1, Tables 3.1 |
| 2D \(U(1)\) Villain/Gaussian closure \(\beta\mapsto\beta/4\) | `PROVED` | §2.2 |
| 2D Gaussian Maxwell H2 constants and chain gaps, \(n=2\ldots6\), volumes \(L=8,16,32\) | `PROVED` reduction + `NUMERICAL` constants | §3.2-3.3 |
| 3D \(U(1)\) Gaussian block pushforward: Gaussian but anisotropic covariance, not Maxwell | `PROVED` Fourier formula + `NUMERICAL` exact check | §2.4, C7 |
| 3D Maxwell H2 constants/chain gaps at \(n=2,L=8,12\); partial \(n=3\) block | `NUMERICAL` (exact Fourier/local-cube, CG for \(m=6\)) | §3.4 |
| 2D \(SU(2)\) class convolution \(r_j\mapsto r_j^{b^2}\); Wilson non-closure | `PROVED` face/character algebra + `NUMERICAL` mismatch | §2.3 |
| 4D \(SU(2)\) actual Wilson H2/H1/(BL)/loop Poincaré at weak coupling | `OPEN` | §4 |
| Obstructions O1-O5 for 4D \(SU(2)\) | see labels in §4; method-level, not actual-Wilson counterexamples | §4 |

**Separation of actual Wilson vs toy results.** Every positive theorem in §1 is an abstract finite-volume operator identity valid for any compact gauge-invariant measure. Every explicit numerical constant in §2.3-§3.4 is for a toy/testbed: 2D \(\mathbb Z_2\), 2D/3D \(U(1)\) Gaussian, 2D \(SU(2)\) class convolution, on small tori or first-chaos sectors. None of these numerical tables is asserted for 4D \(SU(2)\) Wilson along the weak-coupling tuning; none refutes actual Wilson `(H2)/(BL)`.

---

## 6. Files and reproducibility

All files are in `[internal archive]`; pure Python stdlib; no writes outside this directory.

- `LOOP_MCMC.md` - this report.
- `linalg.py` - real/complex small linear algebra (Gauss-Jordan inverse/solve, real-symmetric and Hermitian Jacobi, pseudoinverse, nullspace/Gram-Schmidt).
- `spectral_small.py` - Lanczos extremal-eigenvalue helper with full reorthogonalisation.
- `z2_loop.py` - exact 2D \(\mathbb Z_2\) loop-coordinate model, GF(2) cube-flip/holonomy map, cube heat-bath kernel, translation-sector gaps.
- `checks_z2.py`, `run_z2.py`, `z2_transfer.py` - 2D \(\mathbb Z_2\) closure checks, chain gaps and transfer check; logs `results/z2_checks.log`, `results/z2_chain.log`, `results/z2_transfer.log` and JSON `results/z2_checks.json`, `results/z2_transfer.json`.
- `gauss_loop.py`, `run_gauss.py`, `run_2d_table.py`, `cgcheck.py`, `n3_block.py`, `gauss3d_diag.py` - Gaussian Maxwell local-cube symbol, exact alias/Schur formulas, exact block-averaged coarse form, 2D tables and 3D runs; results in `results/gauss_2d_table.json`/`.log`, `results/gauss_2d_n2_L8.json`, `results/gauss_3d_n2_L8.json`, `results/gauss_3d_n2_L12.json`, `results/n3_block.log`, `results/cgcheck.log`.
- `su2_class.py` - 2D \(SU(2)\) character quadrature and blocking non-closure; log `results/su2_class.log`.
- `checks.py` - master fast verification (C1-C7); writes `results/checks.log` (`ALL_CHECKS_OK=True`, ~2.5 s with caches present).
- Cache files `results/cube_d*_m*.pkl`, `results/qcache_d*_m*_M*.pkl` are generated local-cube/Q-symbol caches (safe to delete; scripts recompute).

**Reproduce:** `python3 checks.py`; `python3 checks_z2.py`; `python3 z2_transfer.py` (after `run_z2.py`); `python3 run_2d_table.py`; `python3 run_gauss.py 3 2 8`; `python3 run_gauss.py 3 2 12`; `python3 su2_class.py`. All reported floating values are double precision and not interval-certified; performance of the 3D \(L=12\) run was ~465 s (exact DFT of the coarse precision kernel dominates) and the 2D/3D first-chaos calculations are exact finite-dimensional reductions.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
