# Complex-\(B\) holomorphy in Balaban's Renormalization Group II: page-locked print verdict and an independent holomorphy argument

## Summary

We read the published page images of T. Balaban, *Renormalization Group Approach to Lattice Gauge Field Theories II. Cluster Expansions*, Commun. Math. Phys. **116**, 1-22 (1988), DOI 10.1007/BF01239022 (Project Euclid `cmp/1104161193`), and lock the exact printed statements of Lemmas 1-2 (pp. 9, 11) together with the proof-body analyticity steps (pp. 5-7, 10) and the gauge-invariance statement (p. 11). The printed domain of both lemmas,

\[
\mathbf U^{c}_{k+1}\big(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0\big)\times\big\{B:|B|<\varepsilon_1 g_k^{-1}\ \text{on }Y\big\}, \tag{1.34}
\]

is a product of the **complexified** configuration space \(\mathbf U^c_{k+1}\) and a ball in the fluctuation field \(B\); both lemmas say that the localized activities \(\mathbf V'_k(Y,\mathbf U,\mathbf J,B)\) and \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\) are “defined and **analytic** on the space” (1.34). The proof body prints “\(\mathbf H_k(s(Y_0),B')\) is an analytic function of \(s(Y_0), B\), for \(|s(Y_0)|\le e^{\kappa_1}\) and \(g_k|B|<\varepsilon_1\)” with \(s(Y_0)\) complex valued, \(X\) an arbitrary \(\mathfrak g^c\)-valued function and \(B'=g_kCB-h\widetilde D(g_kCB)\) (pp. 5-6); it extends (1.10) analytically in the complex parameter \(t_\Box\) with contour \(1/|t_\Box|=8B_0C_1e^{16\kappa_1}\alpha_2^{-1}g_k|B|\) (pp. 7, (1.22)-(1.23)), and states analyticity of \(F^{(k)}\) in \(B'\) on \(\{B':e^{16\kappa_1}|B'|\le a_1\text{ on }Y\}\) with \(G^c\)-valued gauge invariance (pp. 10-11).

This removes any OCR-only or “real-\(B\) only” doubt: complex-\(B\) holomorphy is printed on (1.34). We also give an independent contour/Hartogs proof of holomorphy for the activities that fills the one point the printed text leaves implicit (the Cauchy contour radius depends on \(|B|\) and degenerates at \(B=0\)): each term of (1.23) is holomorphic on \(\mathbf U^c_{k+1}\times\{0<g_k|B|<\varepsilon_1\}\), is \(O(|B|)\) near \(B=0\) by the printed bound (1.24), hence extends holomorphically across \(B=0\) by Hartogs' removable-singularity theorem; finite summation over localization domains gives \(\mathbf V'_k\), and the same for \(\mathbf V_k\) via the \(B'\)-expansion (1.38)-(1.40).

**Scope.** This is a primary-source print verdict together with an analyticity proof on the printed complex domains. It makes no claim about actual 4D SU(2) lattice gauge dynamics; all dynamical existence/mass-gap/coupling-constant conclusions remain separate and open.

---

## 1. Primary-source page lock

**Source identity.** Title page of the PDF: *Communications in Mathematical Physics*, `Commun. Math. Phys. 116, 1-22 (1988)`, `© Springer-Verlag 1988`; “Renormalization Group Approach to Lattice Gauge Field Theories II. Cluster Expansions”, Tadeusz Balaban (Boston University); communicated by A. Jaffe; received 23 September 1985, revised 5 October 1987. The copy is 22 pages, PDF 1.2, 2,267,099 bytes, SHA-256 `5ce83489877f4315a831899d2460e1941caaa9a5620111eef04666b351c5cb47`; each page is a 600 dpi 1-bit scan. Text-layer OCR is used only for page/line locators; page images are authoritative (OCR loses the superscript \(c\): it prints `Wk` for \(\mathbf U^c_{k+1}\) and `Vk(Y,U, J,£)` for \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\), drops the tilde of \(\widetilde D\), and drops displays (1.42)-(1.43)).

### 1.1 Proof-body primitives (pp. 5-7)

- **p. 5:** “\(X\) is an arbitrary \(\mathfrak g^c\)-valued function on \(Y_0^{(k)}\), the parameters \(s(Y_0)\) are complex valued and satisfy the bound \(|s(\Delta)|\le e^{\kappa_1}\) …”. The change of variables (1.12) and the estimate (1.13) give: for \(\varepsilon_2\) with \(4C_2B_0e^{16\kappa_1}\varepsilon_2\le1\), the map is a contraction on \(\{X:|X|<4C_2\varepsilon_2^2\}\), “hence the fixed point is an analytic function of \(A',s(Y_0)\)” with (1.14) \(|D(H(s(Y_0)),A')|\le 4C_2|A'|^2\).
- **p. 6:** \(A_0\) is “an analytic function of \(B',s(Y_0)\)” with (1.16); \(H_k\) is given by (1.17) and is “an analytic function of \(s(Y_0),B'\)” with (1.18). Eq. (1.19) is \(B'=g_kCB-h\widetilde D(g_kCB)\) (the tilde is visible on the page image); (1.20) is
  \[
  |B'|\le O(1)g_k|B|+4C_2(O(1)g_k|B|)^2\le C_1g_k|B|<C_1\varepsilon_1,
  \]
  with \(C_1\) absolute and \(g_k|B|<\varepsilon_1\). Last sentence: “Gathering together the above statements and estimates we obtain that \(\mathbf H_k(s(Y_0),B')\) is an **analytic function of \(s(Y_0),B\)**, for \(|s(Y_0)|\le e^{\kappa_1}\) and \(g_k|B|<\varepsilon_1\).”
- **p. 7:** (1.21) \(|\mathbf H_k(s(Y_0),B')|\le 4B_0C_1e^{16\kappa_1}g_k|B|<4B_0C_1e^{16\kappa_1}\varepsilon_1\), “and the same for all admissible norms, if \(e^{32\kappa_1}\varepsilon_1\) is smaller than an absolute constant.” Then the analytic extension in \(t_\Box\): \(|t_\Box|4B_0C_1e^{16\kappa_1}g_k|B|\le\frac12\alpha_2\), equality gives
  \[
  \frac{1}{|t_\Box|}=8B_0C_1e^{16\kappa_1}\alpha_2^{-1}g_k|B|<8B_0C_1e^{16\kappa_1}\alpha_2^{-1}\varepsilon_1 \tag{1.22}
  \]
  and the Cauchy representation (1.23) integrates \(t_\Box\) over this circle and each \(\sigma(\Delta)\) over \(|\sigma(\Delta)|=e^{\kappa_1}\). The common domain is stated as: “the term (1.23) is an analytic function of configurations \(\mathbf U,\mathbf J\), defined on the space \(\mathbf U^{\prime c}_{k+1}(\Box_0,(1+2\beta)\alpha_0,(1+2\beta)\alpha_1,\alpha_0)\) … we take its subspace \(\mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\). All terms (1.23) with the localization domain \(Y\) are defined and analytic on this space.”

### 1.2 Lemma 1 (p. 9)

> **Lemma 1.** The second expression in the fluctuation field action in (I.2.13) is represented as the sum
> \[
> \mathbf E_k(U_k(\exp iB'V^{(k)}))-\mathbf E_k(U_k(V^{(k)}))=\sum_{Y\in\mathbf D_k}\mathbf V'_k(Y,U_{k+1},B). \tag{1.33}
> \]
> For each term in the sum there exists a function \(\mathbf V'_k(Y,\mathbf U,\mathbf J,B)\), **defined and analytic on the space**
> \[
> \mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\times\{B:|B|<\varepsilon_1g_k^{-1}\text{ on }Y\}, \tag{1.34}
> \]
> i.e. it depends on configurations \(\mathbf U,\mathbf J,B\) restricted to the interior of \(Y\), and such that
> \[
> \mathbf V'_k(Y,U_{k+1},B)=\mathbf V'_k(Y,U_{k+1},J_{k+1},B). \tag{1.35}
> \]
> There exist absolute constants \(C_1,C_2,q\), for which
> \[
> |\mathbf V'_k(Y,\mathbf U,\mathbf J,B)|\le E_0\varepsilon_1C_1M^q\exp C_2\kappa_1\exp(-(1-2\delta)\kappa d_k(Y)). \tag{1.36}
> \]

### 1.3 The \(F^{(k)}\) part (p. 10) and Lemma 2 (p. 11)

- **p. 10:** replacing \(U_{k+1},J_{k+1}\) by the variable \(\mathbf U,\mathbf J\) gives “an analytic function on the space \(\mathbf U^{\prime c}_{k+1}(T_\eta,\alpha'_0,\alpha'_1)\)”. After (1.38): “It is an analytic function of \((\mathbf U,\mathbf J)\) in the space \(\mathbf U^{\prime c}_{k+1}(T_\eta,\alpha'_0,\alpha'_1)\), and of \(B'\) in the domain \(\{B':e^{16\kappa_1}|B'|\le a_1\text{ on }Y\}\) … The underintegral expression is analytic in \(\sigma(Y)\) on the polydisc \(|\sigma(Y)|\le e^{\kappa_1}\).” The second-order expansion in \(B'\) has coefficient bound (1.40) when \(e^{16\kappa_1}|B'|\le\frac13a_1\); substituting (1.19) replaces \(|B'|\) by \(C_1\varepsilon_1\).
- **Lemma 2 (p. 11):**
  \[
  \mathbf P^{(k)}(g_k,U_{k+1},B)+\{\cdots\}=\sum_{Y\in\mathbf D_k}\mathbf V_k(Y,U_{k+1},B). \tag{1.41}
  \]
  “For each term in the sum there exists a function \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\), **defined and analytic on the space (1.34)**, and satisfying the corresponding equality (1.35). This function is a sum of two terms
  \[
  \mathbf V_k(Y,B)=\tfrac12\langle Q(Y,B),B,B\rangle+\mathbf V''_k(Y,B), \tag{1.42}
  \]
  The matrix elements of the operator of the quadratic form satisfy the bound
  \[
  |Q(Y,B,b,b')|\le C_3\varepsilon_1M^4\exp C_2\kappa_1\exp\big(-\tfrac18(\kappa_1-1)d_k(Y)-\tfrac12(\kappa_1-1)M^{-4}|Y|\big), \tag{1.43}
  \]
  and the function \(\mathbf V''_k(Y,B)\) satisfies the bound (1.36). The functions \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\), and both terms in (1.42), are gauge invariant with respect to the simultaneous gauge transformations (I.3.29), for \(G^c\)-valued transformations \(u\) in a sufficiently small neighborhood of all \(G\)-valued transformations.”

**Supporting definitions.** Part I (Commun. Math. Phys. **109** (1987) 249-301) defines the superscript \(c\): “The gauge field configuration \(U\) is defined at bonds of \(X\) and has values in \(G^c\), the configuration \(J\) … values in \(\mathfrak g^c\)”; “The space \(\mathbf U^c_j(X,\alpha_0,\alpha_1,\gamma_0)\) is a union of orbits \([(U,J)]\) …”. Independently, the TeX source of Smith's theorem states (B3)(b): \(W(g,U,B)=g^{-2}\mathcal V_U(gB)+\mathcal W_U(gB)\) with \(\mathcal V_U,\mathcal W_U\) “holomorphic and independent of \(g\) on \(\{|z(b)|<\varepsilon_1\}\), real for real arguments”, citing exactly (1.33)-(1.43) of Balaban (1988); its proof uses “Cauchy's estimate on the complex lines through \(z\)”. Smith's statement is a derived packaging of the printed Balaban (1988) lemmas.

---

## 2. What the page lock settles

1. (1.34) is **not** a real-\(B\) domain: \(\mathbf U^c_{k+1}\) is the complexified configuration space, and the proof body explicitly says \(H_k(s(Y_0),B')\) is analytic in \(s(Y_0),B\) for complex \(s(Y_0)\) and \(g_k|B|<\varepsilon_1\), with \(B'\) defined by (1.19) through the fixed-point map \(\widetilde D\) on \(\mathfrak g^c\)-valued fields.
2. Both Lemma 1 and Lemma 2 state analyticity on the whole space (1.34), and bounds (1.36), (1.43) are absolute on that complex space and “the same for all admissible norms”.
3. The printed proof fixes everything except one point: the Cauchy contour radius in (1.23) is \(R(B)=\alpha_2/(2\cdot 4B_0C_1e^{16\kappa_1}g_k|B|)\) (equivalently \(1/|t_\Box|\) in (1.22)), which depends on \(|B|\) and tends to \(\infty\) as \(B\to0\). Below we close this point independently.
4. No secondary reconstruction of complex-\(B\) holomorphy is needed; the printed constants already cover complex \(B\). Any extra factor from summing pieces is absorbable in the absolute constants.
5. Taking an admissible max-bond norm in (1.34) gives the per-bond polydisc \(\{|z(b)|<\varepsilon_1\}\) for \(z=g_kB\), matching the usual packaging of the activities into \(V_U(z),W_U(z)\).

---

## 3. Independent holomorphy argument

### 3.1 Setting

Fix \(k\) and a localization domain \(Y\in\mathbf D_k\). Let \(\Omega_U:=\mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\) and \(\Omega_B:=\{B\in(\mathfrak g^c)^{b(Y)}:g_k|B|<\varepsilon_1\}\), where \(b(Y)\) is the finite number of bonds of \(Y\) (the localized terms depend on \(B\) restricted to \(Y\)). Then \(\Omega_U\) is an open subset of a finite-dimensional complex space, and \(\Omega_B\subset\mathbf C^N\) with \(N=\dim_\mathbf C(\mathfrak g^c)^{b(Y)}\ge1\) is a balanced open ball (convex, hence a domain of holomorphy).

### 3.2 Lemma H (fixed-contour Cauchy differentiation)

Let \(D\subset\mathbf C^m\), \(V\subset\mathbf C^N\) be open, \(G(\xi,B,t)\) holomorphic on \(D\times V\times\{|t|<R\}\), \(0<r<R\). Then
\[
F(\xi,B):=\frac{1}{2\pi i}\oint_{|t|=r}G(\xi,B,t)\frac{dt}{t^2}
\]
is holomorphic on \(D\times V\), and \(F=\partial_tG(\xi,B,0)\).

*Proof.* On compact subsets of \(D\times V\), \(G\) and its derivatives are uniformly bounded on \(|t|\le r+\epsilon\); differentiating under the integral (or Morera plus Fubini) gives holomorphy. The integral is independent of the radius \(r\in(0,R)\) by Cauchy's theorem applied to the holomorphic function \(G(\xi,B,t)/t^2\) on an annulus; Cauchy's formula gives the derivative at \(t=0\). ∎

### 3.3 Lemma H2 (the \(B\)-dependent contour defines a holomorphic function on \(\Omega_B\setminus\{0\}\))

For a fixed localization term (fixed \(\Box_0,Y_0,j,X\)), let \(T(\xi,B)\) be the contour integral (1.23) with radius \(R(B)\) from (1.22). Then \(T\) is holomorphic on \(\Omega_U\times(\Omega_B\setminus\{0\})\).

*Proof.* Put \(M:=4B_0C_1e^{16\kappa_1}g_k\). Fix \((\xi_0,B_0)\) with \(B_0\neq0\). Choose \(0<\delta<\min(|B_0|,\varepsilon_1/g_k-|B_0|)\), and let \(V_0=\{B:|B-B_0|<\delta\}\). Then \(|B|\in(|B_0|-\delta,|B_0|+\delta)\), so \(|B|>0\) and \(|B|<2|B_0|\). Set \(r:=\alpha_2/(8M(|B_0|+\delta))\). For every \(B\in V_0\) and \(|t|\le 2r\),
\[
|t|\,|H_k(\sigma(Y_0),B)|\le 2r\cdot M|B|\le 2rM(|B_0|+\delta)=\frac{\alpha_2}{4}<\frac{\alpha_2}{2},
\]
so \(A=(t_\Box^c\zeta_\Box+t_\Box\zeta_\Box)H_k(\sigma(Y_0),B)\) stays inside the analyticity ball of \(E\) (the domain of (I.3.31) used on p. 7). Also \(2r\le R(B)\) for all \(B\in V_0\) because \(R(B)\ge\alpha_2/(2M(|B_0|+\delta))=4r\). The integrand \(G(\xi,B,t)=t^{-2}\prod_\Delta\int ds(\Delta)\frac{1}{2\pi i}\int_{|\sigma(\Delta)|=e^{\kappa_1}}\frac{d\sigma(\Delta)}{(\sigma(\Delta)-s(\Delta))^2}\mathbf E(\Box_0,A)\) is holomorphic in \((\xi,B,t)\) on \(\Omega_U\times V_0\times\{|t|<2r\}\): in \(\xi\) by the printed analyticity of (1.23) in \(\mathbf U,\mathbf J\); in \((B,t)\) because \(B\mapsto H_k(\sigma(Y_0),B)\) is analytic on \(\Omega_B\) (p. 6 sentence), \(E\) is analytic in \(A\), the \(\sigma\)-contours are fixed and \(|\sigma|=e^{\kappa_1}>1\ge s\). By Lemma H, \((2\pi i)^{-1}\oint_{|t|=r}G\,dt\) is holomorphic on \(\Omega_U\times V_0\). For fixed \(B\), Cauchy's theorem on the annulus between the \(r\)-circle and the \(R(B)\)-circle makes this equal to the defining integral \(T\). The local functions agree on overlaps (they equal the same contour integral), giving holomorphy on \(\Omega_U\times(\Omega_B\setminus\{0\})\). ∎

### 3.4 Lemma R (removable set \(B=0\))

Let \(F\) be holomorphic on \(\Omega_U\times(\Omega_B\setminus\{0\})\) and locally bounded near \(\Omega_U\times\{0\}\). Then \(F\) extends holomorphically to \(\Omega_U\times\Omega_B\).

*Proof.* For fixed \(\xi\), the map \(B\mapsto F(\xi,B)\) is holomorphic on the punctured ball and bounded near \(0\), so by Hartogs' removable-singularity theorem (\(N\ge2\); Riemann's theorem if \(N=1\)) it extends holomorphically across \(B=0\). The extension is locally bounded on the full product and holomorphic in each complex coordinate separately; Osgood's lemma (separate analyticity) yields joint holomorphy. ∎

### 3.5 Theorem A (holomorphy of \(\mathbf V'_k\) on (1.34))

Under the printed primitives of §1.1-§1.2, for every \(Y\in\mathbf D_k\) the function \(\mathbf V'_k(Y,\mathbf U,\mathbf J,B)\) of Lemma 1 is holomorphic on \(\Omega_U\times\Omega_B\) and satisfies (1.36) with the printed absolute constants.

*Proof.* For fixed \(Y\), the sum in (1.23) contains finitely many localization terms (a localization domain is a finite union of scale-\(k\) cubes; the parameters \(\Box_0,Y_0,j,X\) admissible in \(Y\) are finite). Each term is holomorphic on \(\Omega_U\times(\Omega_B\setminus\{0\})\) by Lemma H2. By the printed bound (1.24),
\[
|T(\xi,B)|\le 8B_0C_1e^{16\kappa_1}\alpha_2^{-1}g_k|B|\,E_0\Big(\frac{\alpha_1}{\alpha_3}\Big)^5(L^j\eta)^5\exp\big(-(\kappa_1-1)M^{-4}|Y_0\setminus\Box_0^4|\big)\exp(-\kappa d_j(X)),
\]
so \(T=O(|B|)\) uniformly on compact \(\xi\)-sets and \(B\to0\); Lemma R extends each \(T\) across \(B=0\). A finite sum is holomorphic, and the printed summation (1.29) gives (1.36) on all of \(\Omega_U\times\Omega_B\). ∎

### 3.6 Theorem B (holomorphy of \(\mathbf V_k\) on (1.34))

Under the printed \(F^{(k)}\)-analyticity and bounds on pp. 10-11, \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\) is holomorphic on \(\Omega_U\times\Omega_B\), decomposes as (1.42), satisfies (1.43) and (1.36) for \(\mathbf V''_k\), and has the printed \(G^c\) gauge invariance on the identity component.

*Proof.* By p. 10, each localized \(F^{(k)}\)-term is analytic in \((\mathbf U,\mathbf J)\) on \(\mathbf U^{\prime c}_{k+1}(T_\eta,\alpha'_0,\alpha'_1)\) and in \(B'\) on \(\{e^{16\kappa_1}|B'|\le a_1\text{ on }Y\}\), and analytic in \(\sigma(Y)\) on the polydisc; the expansion in \(B'\) has coefficient bound (1.40) on \(e^{16\kappa_1}|B'|\le\frac13a_1\). Substituting \(B'=g_kCB-h\widetilde D(g_kCB)\) (holomorphic in \(B\) on \(\Omega_B\)) and using \(|B'|\le C_1g_k|B|<C_1\varepsilon_1\), the printed instruction “Taking \(B'\) as in (1.19) … with \(|B'|\) replaced by \(C_1\varepsilon_1\)” places \(B'(B)\) in the domain of (1.40), so each localized \(B'\)-term and the quadratic form \(Q(Y,B)\) are holomorphic on \(\Omega_U\times\Omega_B\). Adding the \(\mathbf V'_k\)-terms (Theorem A) gives \(\mathbf V_k\). The decomposition (1.42) and bounds (1.43), (1.36) are printed on p. 11. Gauge invariance for \(G\)-valued transformations and analyticity extend it to \(G^c\)-valued transformations in a small neighborhood by the identity theorem (printed p. 11 and pp. 21-22). ∎

### 3.7 Corollary (packaging into \(V_U(z),W_U(z)\) and the complex-\(B\) clause of the joint holomorphy hypothesis)

Let \(A\mapsto(U_A,J_A)\) be the holomorphic family of Smith's (B1) on \(D_{r_0}\); shrink \(r_0\) so that \((U_A,J_A)\in\mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\) for all \(Y\ni b\) and \(A\in D_{r_0/2}\). By Theorems A-B, \(A\mapsto V'_k(Y,U_A,J_A,B)\) and \(A\mapsto V_k(Y,U_A,J_A,B)\) are holomorphic in \((A,B)\in D_{r_0/2}\times\Omega_B\) with bounds uniform in \(A\) and in the step \(k\). Set \(z=g_kB\), choose an admissible max-bond norm so that \(\Omega_B=\{|z(b)|<\varepsilon_1\}\), and sum over \(Y\ni b\) using exponential decay \(e^{-(1-2\delta)\kappa d_k(Y)}\) (finite through each bond, uniform geometric bound). This gives \(V_U(z),W_U(z)\) holomorphic in \((A,z)\) on \(D_{r_0/2}\times\{|z(b)|<\varepsilon_1\}\), independent of \(g_k\) in the sense of Smith (B3)(b) and bounded by \(|\mathcal V_U(z)|\le\frac12a\|z\|^2\), \(|\mathcal W_U(z)|\le a'N_b\) after absorbing finite norm/step factors into the absolute constants. This discharges the complex-\(B\)/\(V_U,W_U\) clause of the joint holomorphy hypothesis; the covariance holomorphy \(A\mapsto C_A\) and the Gaussian margin are separate inputs (Smith's Lemma 4.22(O1), the propagator bounds (2.18)-(2.24)).

### 3.8 Fallback: real-analytic complexification (half radius, no constant loss)

If only real-analyticity were granted on the real part of (1.34), write \(f(x)=\sum_\alpha c_\alpha x^\alpha\) on the real polydisc \(|x_i|\le R\) with absolute bound \(\sum_\alpha|c_\alpha|R^{|\alpha|}\le M\). For \(|z_i|\le R/2\),
\[
|f(z)|\le\sum_\alpha|c_\alpha|\,|z^\alpha|\le\sum_\alpha|c_\alpha|(R/2)^{|\alpha|}\le\sum_\alpha|c_\alpha|R^{|\alpha|}\le M.
\]
Thus \(f\) extends holomorphically to \(|z_i|<R/2\) with the same bound. With \(R=\varepsilon_1/(2g_k)\) this would give complex-\(B\) holomorphy on \(|B|<\varepsilon_1/(4g_k)\) without any constant loss. Under the actual page images this fallback is not needed.

### 3.9 Why the route cannot fail here

The candidate obstructions are all excluded: (i) the printed space is complex (`U^c`, `g^c`, `G^c`, complex `s` and `t_\Box`), not real-\(B\); (ii) the \(B\)-dependent contour is harmless by Lemma H2 and the \(O(|B|)\) bound plus Hartogs at \(B=0\); (iii) norm ball versus per-bond polydisc is reconciled by “all admissible norms”; (iv) no missing secondary note is required; (v) the fixed localization domain has finitely many bonds, so Hartogs applies; (vi) gauge invariance descends to the orbit space on the identity component. No counterexample exists because \(H_k\) is analytic in \(B\), not in \(\bar B\) or \(|B|\).

---

## 4. Reproducibility and consistency checks

A pure-stdlib deterministic check script (no network, no third-party modules) records **77 checks, 0 failures**. It:
- pins the SHA-256 of the 22-page source PDF, the seven page images (journal pp. 5-11) and the OCR text layer; checks the PDF header and size (2,267,099 bytes);
- locates every quoted statement by page and OCR line (`(1.19)`-`(1.23)`, `(1.34)`-`(1.36)`, `(1.38)`-`(1.43)`, Lemma 1 on p. 9, Lemma 2 on p. 11) and asserts the OCR-defect strings (loss of `c`, tilde, and displays);
- asserts the exact printed sentences and formulas against the line-locked transcript;
- checks the independent corroboration lines in Smith's TeX source and Part I's definition OCR;
- re-checks the printed constant algebra with exact rational arithmetic: the fixed-point image identity \(2C_2\varepsilon_2^2+2C_2B_0^2E^2(4C_2\varepsilon_2^2)^2=4C_2\varepsilon_2^2(\frac12+x^2/2)\) with \(x=4C_2B_0E\varepsilon_2\le1\) (so the map is a contraction with constant \(x^2\)), the \(A_0\) bound \(4C_4(B_0E)^3\varepsilon_3^2\le B_0E\varepsilon_3\le\frac12\varepsilon_2\), the contour identity \(1/|t_\Box|=8B_0C_1E\alpha_2^{-1}g_k|B|\), and the (1.20) coefficient \(C_1=O(1)+4C_2O(1)^2\varepsilon_1\);
- tests numerically the contour-deformation principle \((2\pi i)^{-1}\oint_{|t|=c/|B|}(e^{Bt}+B^2t)t^{-2}dt=B+B^2\) for three radii \(c\) and five complex \(B\) values (max error \(<10^{-9}\)), verifies the coefficient-sum complexification bound on a complex grid, and includes four corruption/negative controls (hash flip, tampered transcript, altered factor \(8\to4\), dropped display) all of which are rejected.

---

## 5. Scope statement

Everything proven above concerns the printed Balaban (1988) activities on the complex domain (1.34) and their analytic dependence on \(B\). It is a source-level theorem plus a self-contained analyticity proof; it does **not** assert convergence of the cluster expansion, actual-Wilson one-step estimates, coupling-constant or effective-coupling identities, history independence, a mass gap, or any 4D SU(2) Wilson theorem. Those remain open or conditional in the downstream dynamical program.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
