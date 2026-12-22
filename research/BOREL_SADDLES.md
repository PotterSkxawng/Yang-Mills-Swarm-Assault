# BOREL_SADDLES - complex critical values/cuts of the full 4D SU(2) Wilson/H2 forms at Borel `a=2`

**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **No continuum of finite complex critical values (`PROVED`, algebraic).** On the complexified finite-torus configuration space \(X=(\mathrm{SL}_2(\mathbb C))^E\), the Wilson action \(A_{\mathbb C}\) is a regular polynomial function. Its critical locus \(\{dA_{\mathbb C}=0\}\) is an affine algebraic set, hence has finitely many irreducible components, and \(A_{\mathbb C}\) is constant on each component. Therefore the set of finite critical values of the full complexified 4D action is **finite and discrete**, not a cut/interval. Any "cut through \(a=2\)" in the Borel plane can only come from (i) a choice of branch cut attached to an isolated singularity \(t_0<2\), (ii) non-finite/asymptotic values at infinity (not classified here), or (iii) nonlinear Borel operations/zeros in normalized H2 combinations - not from a continuum of finite critical points.

2. **A real 4D torus can have an exact critical value \(A=2\), but not on the legal H2 tori by the known constructions (`PROVED` + `COUNTEREXAMPLE` to overbroad wording).** On the 4D torus of shape \((2,2,1,1)\) there is an explicit real unitary SU(2) critical configuration with action exactly \(2\): take the exact 2D \(L=2\) single-\(-I\)-plaquette saddle (`C=iσ₁, D=iσ₃`, commutator `-I`) and replicate it in the two unit transverse directions. Exhaustive finite-lattice residual checks give action `2` and zero critical residual (`checks` §B). On a general 4D shape \((2,2,L_3,L_4)\) the same lift has action \(2L_3L_4\): it is `8` on \((2,2,2,2)\) and `128` on the legal side-8 slice replication. Thus “no 4D torus has a critical value at 2” is false, while on legal \(L^4\), \(L\ge8\), this mechanism does not produce \(A=2\).

3. **All previously known real channels on legal tori miss \(A=2\) (`PROVED`/`QUOTE`).** In the real \(\{0,\pi\}\) sector, cube parity forbids a single \(-I\) plaquette; the minimal nonempty cocycle is a single-link star (six \(-I\) faces), action `12`, and wrapping planes cost \(2L^2\ge128\) on \(L=8\). Constant abelian fluxes cost \(L^4(1-\cos(2\pi n/L^2))\approx2\pi^2n^2>19.7\) for \(L\ge4\). A complete 2D complexified U(1) classification shows no 2D critical value \(A_{2D}=2/L^2\) for any \(L\ge2\) (`PROVED`, §2.4), so the U(1) 2D route also cannot lift to 4D action `2`.

4. **Complexification changes positivity (`NUMERICAL` toy evidence).** The reduced one-site (`L=1`) constant-link 4D action (not a legal H2 torus) has explicit complex critical points with actions \(0,-2,9/2\). In particular complex critical values can be **negative real**; positive-action/OPE arguments do not control the full complexified critical-value set.

5. **The decisive legal-torus question remains open (`PROOF SKETCH WITH GAPS` / `CONJECTURE` gap).** For legal \(L^4\), \(L\ge8\) (and uniformly along the H2 tower), we neither prove nor disprove a complex (or non-{0,π} real) critical value \(A_{\mathbb C}=2\), nor an atypical value/pinch exactly at 2, nor an H2-specific convolution/zero producing 2. The finite algebraic value set is the right object, but its dependence on \(L\) is unclassified.

6. **Implications for a uniform Borel remainder (`PROVED`/`PROVED-CONDITIONAL`).** If a positive-real Borel singularity at \(t=2\) (or at any \(t_0<2\)) with nonzero Stokes coefficient in the relevant unnormalized or normalized H2 form exists, then the lateral ambiguity/error is \(\asymp e^{-t_0\beta}\) (up to powers); since \(2<c_*=3\pi^2/11=2.691710\), no lateral Borel-Laplace remainder with rate \(c_r>c_*\) can hold for that form/scheme. If no positive singularity lies in \((0,2]\) and the next positive singularity is \(t_1>c_*\), then a uniform rate \(c_r\in(c_*,t_1)\) is *arithmetically* compatible with the dyadic budget, but still requires complex-saddle/contour control, zero-mode separation, uniform Stokes/all-chaos bounds, and the independent large-cube \(O(1/n)\)/`(G0)+(NG)` input. Off-axis complex singularities do not directly create a positive-axis Laplace jump, but they obstruct any disk-analyticity hypothesis \(B1\) of the earlier working report.

---

## 1. Setup and the finite-critical-value theorem

### 1.1 Complexified action and finite critical values

Let \(\Lambda=(\mathbb Z/L\mathbb Z)^4\) (or anisotropic side lengths \(L_\mu\)) with \(E=4|\Lambda|\) links and \(P=6|\Lambda|\) plaquettes. The holomorphic Wilson action on \(X=(\mathrm{SL}_2(\mathbb C))^E\) is
\[
A_{\mathbb C}(U)=\sum_p\Bigl(1-\tfrac12\operatorname{tr}U_p\Bigr),
\qquad U_p=U_{x,\mu}U_{x+\mu,\nu}U_{x+\nu,\mu}^{-1}U_{x,\nu}^{-1},
\tag{1.1}
\]
a regular polynomial function on the smooth affine variety \(X\). On the real unitary slice \(U_e\in\mathrm{SU}(2)\), \(A_{\mathbb C}=A\ge0\) and \(\operatorname{tr}U_p=2\cos\theta_p\), recovering \(A=\sum_p(1-\cos\theta_p)\) (`QUOTE` earlier working reports). A link variation \(U_e\mapsto e^{tX}U_e\), \(X\in\mathfrak{sl}_2(\mathbb C)\), gives \(\delta A_{\mathbb C}=-\tfrac12\sum_e\operatorname{tr}(X C_e(U))\) for an algebraic staple matrix \(C_e(U)\) (explicitly evaluated in `borel_saddles_checks.py` §B/F). Critical points solve the \(3E\) polynomial equations \(C_e(U)-\tfrac12\operatorname{tr}(C_e(U))I=0\).

**Proposition 1.1 (finiteness of finite critical values; `PROVED`).** The set
\[
\mathcal V_{\mathrm{crit}}(\Lambda):=\{A_{\mathbb C}(U): dA_{\mathbb C}(U)=0,\ U\in X\}
\]
is finite.

**Proof.** \(V=\{U\in X:dA_{\mathbb C}(U)=0\}\) is a Zariski-closed algebraic subset of the affine variety \(X\), hence is a finite union of irreducible components. On the smooth locus of any component \(V_j\subseteq V\), the differential of \(A_{\mathbb C}|_{V_j}\) vanishes; over characteristic \(0\) a regular function with zero differential on an irreducible variety is constant. Hence \(A_{\mathbb C}(V_j)\) is a single point and \(\mathcal V_{\mathrm{crit}}(\Lambda)\) is finite. ∎

**Corollary 1.2 (`PROVED`).** The real critical values of \(A\) on \(\mathrm{SU}(2)^E\) form a finite subset of \(\mathcal V_{\mathrm{crit}}(\Lambda)\cap[0,2P]\). There is no continuum of critical values and no “critical-value cut” in the complex \(a\)-plane from finite critical points. The exact value \(2\) is an **algebraic membership question** in this finite set:
\[
2\in\mathcal V_{\mathrm{crit}}(\Lambda)
\iff
\exists\,U\in(\mathrm{SL}_2(\mathbb C))^E:\quad dA_{\mathbb C}(U)=0,\quad A_{\mathbb C}(U)=2.
\tag{1.2}
\]

**Remark 1.3 (what “cuts at \(a=2\)” can still mean; `PROOF SKETCH WITH GAPS` for (ii)).**
- (i) **Branch-cut choice:** if there is a true singularity at \(t_0<2\) on the positive ray, any conventional branch cut \([t_0,\infty)\) passes through the point \(2\); this is not an intrinsic singularity at \(2\), and its lateral ambiguity is governed by \(e^{-t_0\beta}\), not \(e^{-2\beta}\).
- (ii) **Atypical values at infinity / pinches:** \(X\) and the level sets of \(A_{\mathbb C}\) are noncompact. A noncritical bifurcation value or Chern-class/pinch singularity exactly at \(a=2\) is not excluded by Proposition 1.1 and has not been classified here.
- (iii) **Nonlinear H2 operations:** products, ratios, variances, free-energy logarithms and Borel reciprocals can create new singularities from finite input singularities and zeros of Borel transforms; these are classified in §4.1.

### 1.2 What a Borel singularity at `t=2` requires

For an unnormalized finite-torus integral \(I_h(\beta)=\int_{\mathrm{SU}(2)^E}e^{-\beta A(U)}h(U)\,dU\), the Laplace/pushforward dictionary (`QUOTE` report §2.1, report §4.1) formally gives \(\mathcal B I_h(t)=\int_0^t\rho_h(s)\,ds\) after zero-mode separation. An intrinsic positive-`t` singularity at \(t=2\) requires at least one of:
1. an isolated holomorphic critical value \(A_{\mathbb C}(U_c)=2\) whose Lefschetz thimble has nonzero intersection with the real integration cycle and nonzero Stokes/observable projection;
2. an atypical value/pinch at \(a=2\) at infinity;
3. a nonlinear construction in a normalized H2 form producing a singularity at \(t=2\) from other input singularities or zeros (§4.1).

A complex critical point whose value is **not** \(2\) cannot by itself create a singularity at \(t=2\); an off-axis value with branch cut chosen to avoid \(2\) is not an intrinsic \(t=2\) singularity.

---

## 2. Exact classifications in tractable sectors

### 2.1 Real `{0,π}` sector on legal tori (`QUOTE` earlier working report + `PROVED`)

When every plaquette holonomy \(U_p\in\{\pm I\}\), all plaquettes have \(\sin\theta_p=0\) and every link variation vanishes. Let \(S=\{p:U_p=-I\}\). Contractible cube boundaries give
\[
|S\cap\partial\text{cube}|\equiv0\pmod2
\tag{2.1}
\]
for every elementary 3-cube, i.e. \(S\) is a mod-2 2-cocycle. A single \(-I\) face has four adjacent cubes with odd parity, so it is not critical on any 4D torus with both transverse sides \(>1\). On \(L^4\), \(L\ge3\), the smallest nonempty cocycle is the six-face single-link star (action \(12\)); wrapping \(\mathbb Z_2\) planes have support \(L^2\) (action \(2L^2\), \(\ge128\) for \(L=8\)). Hence **no real `{0,π}` critical value equals 2 on legal tori** (`PROVED`; local exhaustive check through support 5 quoted from an earlier working report).

### 2.2 An explicit 4D critical value \(A=2\) on shape \((2,2,1,1)\) (`PROVED`; `COUNTEREXAMPLE` to overbroad absence)

On the 2D \(2\times2\) torus, work in the gauge-fixing used in `borel_saddles_checks.py` §B. Let
\[
C=i\sigma_1=\begin{pmatrix}0&i\\ i&0\end{pmatrix},\qquad
D=i\sigma_3=\begin{pmatrix}i&0\\0&-i\end{pmatrix}\in\mathrm{SU}(2),
\]
so \([C,D]=CDC^{-1}D^{-1}=-I\). Define links \(u_1(x_1,x_2),u_2(x_1,x_2)\) by
\[
\begin{array}{c|cccc}
 & u_1 & & u_2 &\\ \hline
(0,0)& I && I\\
(1,0)& A=-C && B=-I\\
(0,1)& I && D\\
(1,1)& C && E=D .
\end{array}
\tag{2.2}
\]
The four plaquettes are
\[
p_{00}=B=-I,\qquad p_{10}=AC^{-1}B^{-1}=I,\qquad
p_{01}=ED^{-1}=I,\qquad
p_{11}=CDA^{-1}E^{-1}=I.
\tag{2.3}
\]
Thus the action is \(2\), and at every link the two adjacent plaquettes are central \(\pm I\); their staple contributions are proportional to the identity, so the traceless critical residual vanishes identically. This gives an **exact real SU(2) critical point at action 2** in 2D (`PROVED`; verified numerically to residual `0.00e+00` in `checks` §B).

Now extend the configuration to 4D by declaring links in directions 3 and 4 to be \(I\) and making the link field independent of \(x_3,x_4\). Every extra plaquette is then either the same 2D plaquette or \(I\); the first variation in the extra directions vanishes because the parallel transports cancel (`PROVED`; verified on shapes \((2,2,1,1)\) and \((2,2,2,2)\) with full periodic residual `0.00e+00`). The total 4D action is
\[
A_4=2\,L_3L_4.
\tag{2.4}
\]
Consequences:
- On the 4D torus of shape \((2,2,1,1)\), \(A_4=2\): an **explicit full 4D SU(2) critical value at 2 exists** (`PROVED`). Here the single \(-I\) face in the 12-plane has its two transverse copies identified because \(L_3=L_4=1\), so the naive cube-parity obstruction of §2.1 is absent.
- On a legal H2-shaped torus with \(L_3,L_4\ge8\), the same replicated lift has \(A_4=2L_3L_4\ge128\), not 2. Forbidding a single localized \(-I\) defect on \(L_\perp\ge2\) is exactly the cube-parity argument.
- **This is not a counterexample to absence of \(a=2\) singularities on legal H2 tori.** It is a counterexample to any dimension-only claim that “the complexified 4D action has no critical value 2.”

Whether the \((2,2,1,1)\) critical point produces a Borel singularity at \(t=2\) depends on the local pushforward/Stokes weight of its critical manifold; the critical value existence itself is `PROVED`, while the nonzero Stokes coupling for a specific normalized H2 observable is not computed here (`PROOF SKETCH WITH GAPS`).

### 2.3 Constant abelian fluxes in 4D (`PROVED`)

For links in a common maximal torus with constant field strength, periodic link variables on an \(L_\mu\times L_\nu\) slice force \(\theta_{\mu\nu}=2\pi n/L_\mu L_\nu\) (\(n\in\mathbb Z\)) (torus holonomy quantization). For an \(L^4\) torus, a nonzero flux in one plane has action
\[
A_{\text{flux}}=L^4\Bigl(1-\cos\frac{2\pi n}{L^2}\Bigr)\longrightarrow 2\pi^2n^2 .
\tag{2.5}
\]
For \(L\ge2\), \(n\ne0\), the minimum at \(n=1\) satisfies \(L^4(1-\cos(2\pi/L^2))>16>2\) (values in `checks` §D: \(19.48684,19.72336,19.73822,19.73915\) for \(L=4,8,16,32\)). Summing over planes only increases the action. Hence **no constant abelian-flux saddle has action 2** (`PROVED` arithmetic). These constant-flux configurations are also critical in the full SU(2) action because off-diagonal link variations have zero trace against diagonal plaquettes (`QUOTE` earlier working report §4.2).

### 2.4 Complete 2D U(1) complex classification (`PROVED`) and why it does not lift to 4D action 2

Let the link phases be \(a_\mu(x)\in\mathbb C\), plaquette holonomy \(z_p=e^{i\theta_p}\), and \(s_p:=\sin\theta_p\). Varying a link in 2D gives
\[
s_{p_1}=s_{p_2}
\tag{2.6}
\]
for every pair of plaquettes sharing a link (up to the two oriented faces; the sign convention cancels in the equation). The dual lattice is connected, so \(s_p=s\) is constant for all plaquettes. Hence every plaquette holonomy is a root of \(z-z^{-1}=2is\), i.e. either \(z_+\) or \(z_-=-z_+^{-1}\); their cosines are \(\pm\kappa\), \(\kappa=\frac12(z_++z_+^{-1})\), and \(\kappa^2+s^2=1\). Let \(M=L^2\), and let \(N_\pm\) be the counts of the two branches, \(m=N_+-N_-\). Torus integrability for the abelian plaquettes is
\[
z_+^{m}(-1)^{N_-}=1,
\qquad
A_{2D}=M-\kappa m.
\tag{2.7}
\]
This classifies all 2D U(1) critical points:
- \(m=0\) and \(N_-\) even: \(z_+\) is free, \(\kappa\) free, and \(A_{2D}=M=L^2\) (a continuous critical family with fixed action \(L^2\)).
- \(m\ne0\): \(z_+^m=\pm1\), so \(z_+\) is a root of unity, \(\kappa=\cos(\pi k/m)\in[-1,1]\), and \(A_{2D}\) is real. If \(1\le |m|\le M-1\), then \(A_{2D}\ge M-|m|\ge1\). If \(|m|=M\) (all plaquettes on one branch), \(A_{2D}=M(1-\cos(2\pi k/M))\) for \(k\ne0\), and using \(\sin(\pi/M)\ge2/M\),
  \[
  A_{2D}\ge2M\sin^2(\pi/M)\ge \frac{8}{M}>\frac{2}{M}=\frac{2}{L^2}.
  \tag{2.8}
  \]
- The flat solution (\(s=0\), all \(z_p=1\)) has \(A_{2D}=0\).

Thus **no 2D U(1) critical point has \(A_{2D}=2/L^2\) for any \(L\ge2\)** (`PROVED`; numerical table `checks` §C). By the same 2D-to-4D replication rule as §2.2, a 2D critical configuration lifted to \(L^4\) has 4D action \(L^2A_{2D}\); producing 4D action 2 would require exactly \(A_{2D}=2/L^2\), which is impossible. In particular the 2D abelian-flux lift gives the familiar \(2\pi^2\) constant, not 2.

**4D U(1) nonconstant classification (`PROOF SKETCH WITH GAPS`).** In 4D, variation at a link forces \(\sin\theta_{x,\mu\nu}\) to be independent of \(x_\mu,x_\nu\), i.e. \(s_{\mu\nu}\) is a function only of the two complementary coordinates. Constant-plane fluxes are classified above, but nonconstant transverse functions \(s_{\mu\nu}(x_\rho,x_\sigma)\) satisfying cube/global integrability and \(A=2\) are not classified. No explicit solution at \(A=2\) is known.

### 2.5 Off-unitary complex critical values: one-site toy reduction (`NUMERICAL`; not legal)

For a one-site 4D torus (`L=1` in all directions), all links are constant; the action reduces to
\[
A_1(g_1,\dots,g_4)=\sum_{1\le i<j\le4}\Bigl(1-\tfrac12\operatorname{tr}[g_i,g_j]\Bigr),
\qquad g_i\in\mathrm{SL}_2(\mathbb C).
\tag{2.9}
\]
This is a finite-dimensional holomorphic action; it is not an H2/legal torus, but it tests what complexification can do. A deterministic Newton search (12 complex variables; `explore_l1.py` during exploration; hardcoded solution check in `borel_saddles_checks.py` §F) finds critical points with
\[
A_1=0,\qquad A_1=-2,\qquad A_1=\frac92
\tag{2.10}
\]
(residuals `≤2.9e-9`). The `-2` solution has genuinely complex traces of commutators; the `9/2` solution has traces `(2,-1,-1,2,2,-1)`. Thus the complexified critical-value set is not restricted to the nonnegative real interval seen on the unitary slice; positivity/OPE arguments cannot exclude an off-unitary value exactly 2 (`NUMERICAL`; exhaustive algebraic classification of (2.9) not claimed).

On legal \(L^4\), a constant-link configuration multiplies (2.9) by \(L^4\), so none of these values can give 2 without tuning \(A_1=2/L^4\); no such small nonzero critical value was found, and no proof of absence is claimed.

---

## 3. The legal-torus \(a=2\) question: exact reduction and remaining gap

For fixed legal \(L\ge8\), Proposition 1.1 turns the question “is there a Borel singularity at 2?” into the finite membership test (1.2) plus:
- atypical-value/pinch exclusion at 2;
- thimble intersection/Stokes nonzero condition for the particular observable (partition function, normalized H2 forms, free-energy combinations);
- nonlinear convolution/zeros specific to H2 ratios/variance/log (§4.1).

**What is currently proved for legal tori.**
1. `PROVED`: all `{0,π}` real critical values are \(\ge12\), not 2 (§2.1).
2. `PROVED`: all constant abelian flux critical values are \(>2\) (§2.3).
3. `PROVED`: no 2D U(1) critical configuration can lift to 4D action 2 (§2.4).
4. `PROVED`: the critical values that do exist are finite; no finite-critical-value cut/continuum can pass through 2 (Prop. 1.1).
5. `COUNTEREXAMPLE` (to dimension-only absence): action 2 occurs in 4D on \((2,2,1,1)\) (§2.2), but its legal-torus lift is 128.

**What is not proved.**
- `PROOF SKETCH WITH GAPS`: absence of a non-{0,π} real critical point with \(A=2\) on legal \(L^4\). No discrete maximum principle/Pohozaev/energy-gap theorem at the exact threshold 2 is available; the real critical-value set can in principle contain 2.
- `PROOF SKETCH WITH GAPS`: absence (or presence) of a complex non-unitary critical point with \(A_{\mathbb C}=2\) on legal \(L^4\), uniformly in \(L\ge8\). The system (1.2) is polynomial with coefficients independent of \(L\) locally but has \(3E=12L^4\) variables; neither Gröbner/resultant elimination nor a uniform non-existence theorem is supplied in the docs.
- `PROOF SKETCH WITH GAPS`: exclusion of atypical values/pinches at \(a=2\) at infinity on the noncompact SL\(_2(\mathbb C)\) fibers.
- `PROOF SKETCH WITH GAPS`: H2-specific convolution coincidences or Borel-transform zeros at 2 for all trial functions/conditional expectations.

No unconditional proof of **absence** or **presence** of a full legal-torus 4D \(a=2\) singularity is claimed here. This is a sharp narrowing of O-C1/O-B3, not a closure of it.

---

## 4. Nonlinear propagation in normalized/H2 forms and consequence for a uniform Borel remainder

### 4.1 Singularity propagation (`PROVED` algebra + `PROOF SKETCH WITH GAPS` for full H2)

Let \(g_0\ne0\) and write formal Borel transforms in the standard convolution convention \(\mathcal B(fg)=\mathcal Bf*\mathcal Bg\). Then:
- **Product:** \(\operatorname{Sing}(\mathcal B(fg))\subseteq \overline{\operatorname{Sing}(\mathcal Bf)+\operatorname{Sing}(\mathcal Bg)}\) (Minkowski sum).
- **Reciprocal/ratio:** if \(g=g_0+\tilde g\), then \(\mathcal B(f/g)=g_0^{-1}\mathcal Bf*\sum_{n\ge0}(-\tilde g/g_0)^{*n}\). New finite singularities can lie at
  \[
  s_f+\sum_{j=1}^{n} s_{\tilde g,j},
  \qquad n\ge1,\quad s_\bullet\in\operatorname{Sing},
  \tag{4.1}
  \]
  and additionally at poles generated by zeros of the analytically continued \(\mathcal Bg\). Hence a singularity at \(t=2\) can arise even if \(2\) is not itself a critical value of \(A\), whenever a positive sum of lower singularities equals 2 (for example \(1+1=2\), \(2/3+2/3+2/3=2\), etc.) or \(\mathcal Bg\) has a zero/pole coincidence at 2.
- **Variance/conditional expectation:** H2 forms \(A_\mu(f)=\mu(\operatorname{Var}(f|c))\), \(B_{\mu,n}(f)\), \(C_{\mu,n'}(f)\) are rational combinations of conditional expectations and products of unnormalized conditional integrals; their Borel singularities are governed by the same convolution/zero rules, not only by critical values of the bare action.
- **Free energy/log:** if an unnormalized input has a nonzero exponentially small sector \(e^{-t_0\beta}h(\beta)\), then \(\log(I_0(1+e^{-t_0\beta}h/I_0))\sim e^{-t_0\beta}h/I_0+\cdots\); normalization/log does **not** generically remove a singularity. Finite-support examples with nonzero log coefficients (corrected cumulative through area 14: `C=-666704/\pi`; see `BOREL_WORLDSHEET.md`) are `PROVED` + `NUMERICAL` counterexamples to automatic normalization cancellation in truncated/2D models.

For a single plaquette the exact Borel logarithm is \(\mathcal B R(t)=-2/\pi\log(1-t/2)+\text{analytic}\) (`QUOTE` earlier working reports), and the corrected area≤10 truncation has cumulative log coefficient \(C=-13968/\pi\) (area-10 term `672 R^10`, `-13440/\pi`; `QUOTE` `4D_SERIES_HIGHER.md`). Those algebraic facts remain valid in the finite-support truncation, but the all-area/spin sum is nonuniform and cannot be used to decide the exact legal-torus singularity.

### 4.2 Consequences for a uniform Borel-Laplace remainder

1. **Positive real singularity at \(t\le2\) (`PROVED-CONDITIONAL` obstruction).** Suppose the weak-coupling Borel transform of an observable \(F\in\{A,B,C,\log Z,\ldots\}\) has a nonzero Stokes discontinuity at a positive real singularity \(t_0\in(0,2]\) (in particular at \(t_0=2\)). Then the lower/upper lateral Borel-Laplace sums differ by
   \[
   |F^+(\beta)-F^-(\beta)|=c\,\beta^{-p}e^{-t_0\beta}(1+o(1)),\qquad c\ne0,
   \tag{4.2}
   \]
   so the exact real integral (which lies on one lateral/median side and receives the nonzero thimble weight) cannot be uniformly approximated by either lateral Borel sum at any rate \(c_r>t_0\). Since \(t_0\le2<c_*=2.691710\), the claimed exponential remainder \(C\beta^p e^{-c_r\beta}\) with \(c_r>c_*\) fails. Along the dyadic tuning \(\beta_k=sk\) with \(s=\log2/c_*\), the ratio of \(e^{-2\beta_k}\) to \(2^{-k}\) is \(2^{(1-2/c_*)k}=2^{0.256978k}\), which is \(1.24\times10^3\) at \(k=40\) and diverges (`PROVED` arithmetic; `checks` §A/G). This is the precise sense in which a nonzero \(t=2\) singularity caps the Borel-Laplace rate below \(c_*\).

2. **Cancellation can occur for a special observable (`PROVED-CONDITIONAL`).** The obstruction in item 1 requires a nonzero Stokes/observable coefficient. If an input critical value at 2 exists but the relevant thimble intersection or coefficient of the specific normalized H2 combination vanishes (or numerator and denominator exponential sectors cancel exactly), that particular form may have no \(t=2\) term. No general theorem guarantees such a cancellation for all \(f,L\); earlier working reports give finite-support and solvable-model examples where normalization/log/connected subtraction does not cancel (`COUNTEREXAMPLE` to universal cancellation).

3. **No singularity at 2 is not sufficient (`PROVED` logic + `PROOF SKETCH WITH GAPS`).** Even if every legal-torus form has no positive singularity at \(a=2\), a uniform remainder with \(c_r>c_*\) additionally requires:
   - absence of any lower positive singularity/cut/convolution in \((0,2)\);
   - a next positive singularity \(t_1>c_*\) (candidate \(12\pi^2/11\) only under an unproved OPE/local-channel assumption, or conservative \(6\pi^2/11\));
   - exclusion or contour control of off-axis complex singularities in \(|t|\le c_*\) (these do not create a positive-axis Laplace jump but do violate the disk-analyticity formulation \(B1\) of report if they lie inside the disk; the lateral positive-ray sum can avoid isolated off-axis points only with a contour-deformation proof);
   - separation of the fixed-torus zero-mode/log sector (earlier working report `QUOTE`; O-B4) and a log-Borel construction;
   - uniform exponential type/Stokes bounds, matching to exact finite-volume forms (B2-B3), all-chaos control over all \(f\), and the fixed-\(\beta\) large-cube \(O(1/n)\)/`(G0)+(NG)` input (O-B5). None of these follows from the \(a=2\) classification.

4. **Conditional positive statement (`PROVED-CONDITIONAL`).** Assume for a given H2 form that no singularity of its Borel transform (including induced convolution/zero singularities) lies on the closed positive segment \((0,2]\), that the first positive singularity is \(t_1>c_*\), and that the uniform sectorial/Stokes/uniform-large-cube hypotheses (B1′-B4) hold with a lateral contour avoiding off-axis singularities in \(|t|>t_*\) for some \(t_*<t_1\). Then the earlier working reports dyadic arithmetic yields a uniform remainder \(C\beta^p e^{-c_r\beta}\) for any \(c_r\in(c_*,t_1)\), the rung target \(C_{B,k}\le1+K/n_k\), and \(\prod_k C_{B,k}<\infty\). This is conditional and does not assert the hypotheses for SU(2).

### 4.3 What would close the \(a=2\) question

A complete closure would require either:
- **Absence proof:** for every legal \(L\ge8\), prove the polynomial system (1.2) has no solution on \(X\) coupled to the relevant cycles, and exclude atypical-value/pinch and convolution/zero coincidences at 2 uniformly along the H2 tower. A uniform localization/center-forcing lemma for critical points with small complex action, or a certified algebraic/complex-saddle argument, would suffice.
- **Presence proof:** exhibit an explicit legal-torus critical point (real or complex) with \(A_{\mathbb C}=2\), or an H2 convolution/zero producing 2, and verify a nonzero Stokes/observable coefficient. The \((2,2,1,1)\) configuration of §2.2 shows the algebraic value 2 is attainable in a 4D torus with small transverse directions; extending it to \(L_\perp\ge8\) without multiplying the action is the missing construction.
No such proof is supplied here; no fabricated classification is claimed.

---

## 5. Status table

| Item | Result | Label |
|---|---|---|
| Finite critical value set of full complexified 4D Wilson action | \(V=\{dA_{\mathbb C}=0\}\) affine algebraic, finitely many components; \(A_{\mathbb C}\) constant on each ⇒ finite critical values; no finite critical-value continuum | `PROVED` |
| Exact membership test for \(a=2\) | \(2\in V\iff\exists U\in(\mathrm{SL}_2\mathbb C)^E:\ dA_{\mathbb C}(U)=0,\ A_{\mathbb C}(U)=2\) | `PROVED` algebraic reduction |
| Real `{0,π}` saddles on legal tori | cube parity; single \(-I\) plaquette forbidden; minimal nonempty cocycle support 6 (link star), action 12; wrapping planes \(2L^2\) | `QUOTE` earlier working report / `PROVED` |
| Explicit 4D action-2 saddle on \((2,2,1,1)\) | 2D \(L=2\) single \(-I\) saddle via \(C=i\sigma_1,D=i\sigma_3,[C,D]=-I\), lifted to 4D; action 2, residual 0; lift to \((2,2,L_3,L_4)\) has action \(2L_3L_4\) | `PROVED`; `COUNTEREXAMPLE` to dimension-only absence |
| Legal-torus lift of that saddle | \(2\cdot 8\cdot 8=128\) on \(L_\perp=8\); not 2; cube parity forces localization/closure | `PROVED` |
| Constant abelian 4D flux | \(A=L^4(1-\cos(2\pi n/L^2))\approx2\pi^2n^2>2\) for all \(L\ge2,n\ne0\) | `PROVED` |
| 2D U(1) complex critical classification | \(\sin\theta_p\) constant; balanced family \(A=L^2\); unbalanced root-of-unity values; no \(A=2/L^2\) for \(L\ge2\) | `PROVED` |
| 4D U(1) nonconstant transverse \(s_{\mu\nu}\) | \(s_{\mu\nu}\) independent of \(x_\mu,x_\nu\), integrability; no classification at \(A=2\) | `PROOF SKETCH WITH GAPS` |
| One-site (`L=1`) constant-link complex toy | finds actions \(0,-2,9/2\) (off-unitary can be negative real); not legal H2 | `NUMERICAL` |
| Legal \(L\ge8\) non-`{0,π}`/complex critical value at 2 | neither existence nor absence proved; finite algebraic test isolated | `PROOF SKETCH WITH GAPS` / `CONJECTURE` gap |
| Atypical values/pinches at infinity at \(a=2\) | noncompact SL\(_2(\mathbb C)\) fibers not classified | `PROOF SKETCH WITH GAPS` |
| H2-specific convolution/zeros at 2 | convolution sums and reciprocal zeros can create 2; no uniform exclusion or construction | `PROVED` algebra / `PROOF SKETCH WITH GAPS` |
| Nonzero positive singularity at \(t\le2\) | forces lateral ambiguity \(\asymp e^{-t\beta}\); rate cannot exceed \(t_0< c_*\); no \(c_r>c_*\) Borel-Laplace remainder | `PROVED-CONDITIONAL` |
| Absence of singularity at 2 ⇒ uniform remainder? | not sufficient alone; need next positive \(t_1>c_*\), zero-mode/log treatment, uniform Stokes/all-chaos, large-cube \(O(1/n)\) | `PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS` |
| Actual legal-torus 4D `(H2)` and uniform Borel remainder | unchanged: neither proved nor refuted here | - |

---

## 6. Files, reproducibility, limits

- `BOREL_SADDLES.md` - this report.
- `borel_saddles_checks.py` - deterministic stdlib checks (exit 0):
  - **A:** constants \(2<c_*=3\pi^2/11<2\pi^2\) and dyadic obstruction factor;
  - **B:** exact SU(2) matrices \(C=i\sigma_1,D=i\sigma_3\), commutator \(-I\), full finite-periodic-lattice action and critical-residual checks for the single-\(-I\) saddle on \((2,2)\), \((2,2,1,1)\), \((2,2,2,2)\), and action-lift formula \(2L_3L_4\);
  - **C:** U(1) 2D critical-action classification for \(L=2,\dots,8\), including the rigorous bound \(A\ge 2M\sin^2(\pi/M)\ge8/M>2/M\) for all-plus/all-minus flux and table of values;
  - **D:** constant abelian flux actions for \(L=2,4,8,16,32\), all \(>2\);
  - **E:** `{0,π}` parity/star action arithmetic;
  - **F:** hardcoded reduced `L=1` constant-link critical points with actions \(4.5\) and \(-2\), residuals verified `≤3e-9` (explicitly labelled toy/numerical);
  - **G:** singularity/convolution/remainder arithmetic statements.
- `borel_saddles_checks_output.txt` - captured output of `python3 borel_saddles_checks.py` (exit 0).

**Limits/caveats.** The explicit action-2 critical point lives on the anisotropic 4D torus \((2,2,1,1)\) and its replicated lifts; it is not a legal H2 torus and no claim is made that its critical value automatically yields a nonzero Stokes coefficient for every normalized H2 observable. The U(1) 2D classification is complete for U(1) on a torus, but nonconstant 4D U(1), nonabelian complex saddles, atypical values at infinity, and H2-specific convolution/zeros on legal tori remain open. The `L=1` values are numerical toy evidence, not an exhaustive algebraic classification and not a legal-torus result. No claim of a breakthrough, no proof of `(H2)`, and no fabricated absence/presence theorem for the full legal 4D SU(2) Borel singularity at \(a=2\) is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
