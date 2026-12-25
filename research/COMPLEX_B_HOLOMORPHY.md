# Complex-\(B\) holomorphy in Balaban's Renormalization Group II: page-locked print verdict and independent proof

## Summary

We inspect the published page images of T. Balaban, *Renormalization Group Approach to Lattice Gauge Field Theories II. Cluster Expansions*, Commun. Math. Phys. **116**, 1-22 (1988), DOI 10.1007/BF01239022 (Project Euclid `cmp/1104161193`), and lock the printed statements of Lemmas 1-2 (pp. 9, 11), the proof-body analyticity estimates (pp. 5-7, 10), and the gauge-invariance statement (p. 11). The domain of both lemmas is printed as

\[
\mathbf U^{c}_{k+1}\!\big(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0\big)\times\big\{B:|B|<\varepsilon_1 g_k^{-1}\ \text{on }Y\big\}, \tag{1.34}
\]

a product of the **complexified** configuration space \(\mathbf U^c_{k+1}\) and a ball in the fluctuation field \(B\). Both lemmas state that \(\mathbf V'_k(Y,\mathbf U,\mathbf J,B)\) and \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\) are “defined and **analytic** on the space” (1.34). The page images visibly print a script \(\mathfrak g^c\)-valued field \(X\) and complex-valued parameters \(s(Y_0)\) (p. 5); they print “\(\mathbf H_k(s(Y_0),B')\) is an analytic function of \(s(Y_0), B\), for \(|s(Y_0)|\le e^{\kappa_1}\) and \(g_k|B|<\varepsilon_1\)” with \(B'=g_kCB-h\widetilde D(g_kCB)\) (p. 6, (1.19)-(1.20)); they print the analytic extension in the complex contour parameter \(t_\Box\) with radius \(1/|t_\Box|=8B_0C_1e^{16\kappa_1}\alpha_2^{-1}g_k|B|\) and the Cauchy representation (1.22)-(1.23) (p. 7); and they print analyticity of \(\mathbf F^{(k)}\) in \((\mathbf U,\mathbf J)\) on \(\mathbf U^{\prime c}_{k+1}\) and in \(B'\) on \(\{B':e^{16\kappa_1}|B'|\le a_1\text{ on }Y\}\) (p. 10), with \(G^c\)-valued gauge invariance (p. 11). Thus complex-\(B\) holomorphy on (1.34) is printed, not an OCR inference; the “real-\(B\)-only” doubt is removed.

We also give an independent proof of holomorphy of the printed activities that fills the only implicit point in the printed proof: the Cauchy contour radius in (1.23) is \(B\)-dependent and tends to \(\infty\) as \(B\to0\). Using a holomorphic contraction fixed-point lemma for (1.3)-(1.4), a local fixed-contour Cauchy argument on \(\Omega_B\setminus\{0\}\), and Hartogs' removable-singularity theorem at \(B=0\) (the printed bound (1.24) is \(O(|B|)\) there), we prove holomorphy of \(\mathbf V'_k\) and \(\mathbf V_k\) on the whole complex domain (1.34), including the quadratic-form coefficients \(Q\). A fallback half-radius complexification lemma covers the weaker reading in which only real-analyticity is granted.

**Scope.** This is a primary-source print verdict and an analyticity proof on the printed complex domains. It makes no claim about actual 4D SU(2) lattice gauge field dynamics; existence, mass gap, coupling-constant limits and dynamical constants remain separate and open.

---

## 1. Primary-source page lock

**Source identity.** Title page: *Communications in Mathematical Physics*, Commun. Math. Phys. **116**, 1-22 (1988), © Springer-Verlag 1988; “Renormalization Group Approach to Lattice Gauge Field Theories II. Cluster Expansions”, Tadeusz Balaban (Boston University). The published PDF is 22 pages, PDF 1.2, 2,267,099 bytes, SHA-256 `5ce83489877f4315a831899d2460e1941caaa9a5620111eef04666b351c5cb47`. Page images were rendered at 220 dpi for pp. 5-11. The text-layer OCR is used only for locators; it loses the superscript \(c\) in \(\mathbf U^c_{k+1}\) (printing `Wk`), writes `Y'k` for \(\mathbf V'_k\), `UJ^x` for \(\mathbf U^{\prime c}_{k+1}\), `Vk(Y,U, J,£)` for \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\), `Gc` for \(G^c\), drops the tilde of \(\widetilde D\) in (1.19), and drops displays (1.42)-(1.43). Page images are authoritative.

### 1.1 Proof-body analyticity steps (pp. 5-7)

- **p. 5:** \(X\) is an arbitrary \(\mathfrak g^c\)-valued function, \(s(Y_0)\) is complex valued with \(|s(\Delta)|\le e^{\kappa_1}\). From (1.12)-(1.13), for \(\varepsilon_2\) satisfying \(4C_2B_0e^{16\kappa_1}\varepsilon_2\le1\), the map \(X\mapsto C(A'-H(s(Y_0))X)\) sends \(\{|X|<4C_2\varepsilon_2^2\}\) into itself and is contractive; “hence the fixed point is an analytic function of \(A',s(Y_0)\)”, with (1.14) \(|D(H(s(Y_0)),A')|\le4C_2|A'|^2\).
- **p. 6:** the fixed point of (1.4) is “an analytic function of \(B',s(Y_0)\)” with (1.16); (1.17) defines \(\mathbf H_k(s(Y_0),B')\), which is “an analytic function of \(s(Y_0),B'\)” with (1.18). Eq. (1.19) is \(B'=g_kCB-h\widetilde D(g_kCB)\); (1.20) is
  \[
  |B'|\le O(1)g_k|B|+4C_2(O(1)g_k|B|)^2\le C_1g_k|B|<C_1\varepsilon_1,
  \]
  with \(C_1\) absolute and \(g_k|B|<\varepsilon_1\). The paragraph ends: “Gathering together the above statements and estimates we obtain that \(\mathbf H_k(s(Y_0),B')\) is an **analytic function of \(s(Y_0),B\)**, for \(|s(Y_0)|\le e^{\kappa_1}\) and \(g_k|B|<\varepsilon_1\).”
- **p. 7:** (1.21) \(|\mathbf H_k(s(Y_0),B')|\le4B_0C_1e^{16\kappa_1}g_k|B|<4B_0C_1e^{16\kappa_1}\varepsilon_1\), “and the same for all admissible norms”. Analytic extension in \(t_\Box\) gives \(|t_\Box|4B_0C_1e^{16\kappa_1}g_k|B|\le\tfrac12\alpha_2\); at equality,
  \[
  \frac{1}{|t_\Box|}=8B_0C_1e^{16\kappa_1}\alpha_2^{-1}g_k|B|<8B_0C_1e^{16\kappa_1}\alpha_2^{-1}\varepsilon_1, \tag{1.22}
  \]
  and (1.23) is the Cauchy representation integrating \(t_\Box\) over that circle and each \(\sigma(\Delta)\) over \(|\sigma(\Delta)|=e^{\kappa_1}\). The text states that (1.23) is analytic on \(\mathbf U^{\prime c}_{k+1}(\Box_0,(1+2\beta)\alpha_0,(1+2\beta)\alpha_1,\alpha_0)\), restricts to \(\mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\), and “All terms (1.23) with the localization domain \(Y\) are defined and analytic on this space.”

### 1.2 Lemma 1 (p. 9)

> **Lemma 1.** *The second expression in the fluctuation field action in (I.2.13) is represented as the sum*
> \[
> \mathbf E_k(U_k(\exp iB'V^{(k)}))-\mathbf E_k(U_k(V^{(k)}))=\sum_{Y\in\mathbf D_k}\mathbf V'_k(Y,U_{k+1},B). \tag{1.33}
> \]
> *For each term in the sum there exists a function \(\mathbf V'_k(Y,\mathbf U,\mathbf J,B)\), **defined and analytic on the space***
> \[
> \mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\times\{B:|B|<\varepsilon_1g_k^{-1}\text{ on }Y\}, \tag{1.34}
> \]
> *i.e. it depends on configurations \(\mathbf U,\mathbf J,B\) restricted to the interior of \(Y\), and such that \(\mathbf V'_k(Y,U_{k+1},B)=\mathbf V'_k(Y,U_{k+1},J_{k+1},B)\) (1.35). There exist absolute constants \(C_1,C_2,q\), for which*
> \[
> |\mathbf V'_k(Y,\mathbf U,\mathbf J,B)|\le E_0\varepsilon_1C_1M^q\exp C_2\kappa_1\exp(-(1-2\delta)\kappa d_k(Y)). \tag{1.36}
> \]

The page image visibly prints \(\mathbf U^c_{k+1}\) with superscript \(c\) and \(\mathbf V'_k\).

### 1.3 The \(\mathbf F^{(k)}\) part (p. 10) and Lemma 2 (p. 11)

- **p. 10:** replacing \(U_{k+1},J_{k+1}\) by variables \(\mathbf U,\mathbf J\) gives “an analytic function on the space \(\mathbf U^{\prime c}_{k+1}(T_\eta,\alpha'_0,\alpha'_1)\)”. After (1.38): “It is an analytic function of \((\mathbf U,\mathbf J)\) in the space \(\mathbf U^{\prime c}_{k+1}(T_\eta,\alpha'_0,\alpha'_1)\), and of \(B'\) in the domain \(\{B':e^{16\kappa_1}|B'|\le a_1\text{ on }Y\}\). … The underintegral expression is analytic in \(\sigma(Y)\) on the polydisc \(|\sigma(Y)|\le e^{\kappa_1}\).” The second-order expansion in \(B'\) has coefficient bound (1.40) when \(e^{16\kappa_1}|B'|\le\tfrac13a_1\); substituting (1.19) replaces \(|B'|\) by \(C_1\varepsilon_1\).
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
  |Q(Y,B,b,b')|\le C_3\varepsilon_1M^4\exp C_2\kappa_1\exp\!\big(-\tfrac18(\kappa_1-1)d_k(Y)-\tfrac12(\kappa_1-1)M^{-4}|Y|\big), \tag{1.43}
  \]
  and the function \(\mathbf V''_k(Y,B)\) satisfies the bound (1.36). The functions \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\), and both terms in (1.42), are gauge invariant with respect to the simultaneous gauge transformations (I.3.29), for \(G^c\)-valued transformations \(u\) in a sufficiently small neighborhood of all \(G\)-valued transformations.”

**Supporting definitions.** Part I (*Commun. Math. Phys.* **109** (1987) 249-301) defines \(\mathbf U^c\) as a space of complex configurations: “The gauge field configuration \(U\) … has values in \(G^c\), the configuration \(J\) … values in \(\mathfrak g^c\)”, and \(\mathbf U^c_j(X,\alpha_0,\alpha_1,\gamma_0)\) is a union of orbits \([(U,J)]\). Independently, Smith's theorem (B3)(b) states \(W(g,U,B)=g^{-2}\mathcal V_U(gB)+\mathcal W_U(gB)\) with \(\mathcal V_U,\mathcal W_U\) “holomorphic and independent of \(g\) on \(\{|z(b)|<\varepsilon_1\}\), real for real arguments”, citing (1.33)-(1.43) of Balaban (1988); its proof uses “Cauchy's estimate on the complex lines through \(z\)”. Thus the usual packaging \(z=g_kB\) on the per-bond polydisc matches the printed complex-\(B\) statement under an admissible max-bond norm.

---

## 2. Independent proof route

All hypotheses below are the printed primitives of §1 (pp. 5-7, 10-11 and Part I §1).

### 2.1 Setting and finite-dimensionality

Fix \(k\), \(Y\in\mathbf D_k\). Let \(\Omega_U:=\mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\). Conditions I.(i)-(iii) are strict open bounds on finitely many bonds of \(Y\), so \(\Omega_U\) is an open subset of a finite-dimensional complex manifold. Let \(\Omega_B:=\{B\in(\mathfrak g^c)^{b(Y)}:g_k|B|<\varepsilon_1\}\), where \(b(Y)\) is the finite number of bonds of \(Y\); \(N:=\dim_{\mathbf C}(\mathfrak g^c)^{b(Y)}=3b(Y)\ge1\) and \(\Omega_B\) is a balanced open ball.

### 2.2 Lemma H1 (holomorphic contraction fixed point)

Let \(D\subset\mathbf C^m\) be open, \(B_r=\{x\in E:\|x\|<r\}\) a ball in a complex Banach space \(E\), and \(\Phi:D\times B_r\to E\) holomorphic. Assume that on every compact \(K\times B_r\) (\(K\subset D\)), \(\Phi\) maps into \(B_r\) and is a strict contraction with constant \(q<1\). Then the unique fixed point \(x(z)\) is holomorphic on \(D\).

*Proof.* The Picard iterates \(x_0(z)=0\), \(x_{n+1}(z)=\Phi(z,x_n(z))\) are holomorphic in \(z\) and converge uniformly on compact subsets of \(D\) at rate \(q^n r\). The uniform limit of holomorphic maps is holomorphic (Weierstrass), the limit satisfies \(\Phi(z,x(z))=x(z)\) by continuity, and uniqueness follows from the contraction property. ∎

Apply H1 to the printed maps:

1. **\(D(H(s),A')\):** (1.12)-(1.13) define \(X\mapsto C(A'-H(s)X)\) on \(|X|<4C_2\varepsilon_2^2\), \(|A'|<\varepsilon_2\), analytic in \((A',s,X)\) for \(|s|\le e^{\kappa_1}\). The printed estimate gives
   \[
   |C(A'-H(s)X)|\le2C_2\varepsilon_2^2+2C_2B_0^2e^{32\kappa_1}|X|^2
   =4C_2\varepsilon_2^2\!\left(\tfrac12+\tfrac{x^2}{2}\right)\le4C_2\varepsilon_2^2,\qquad x:=4C_2B_0e^{16\kappa_1}\varepsilon_2\le1,
   \]
   on \(|X|<4C_2\varepsilon_2^2\); the printed text states the map is contractive on this domain (for small auxiliary \(\varepsilon_2\)). H1 gives \(D(H(s),A')\) holomorphic in \((A',s)\) on \(|A'|<\varepsilon_2\), \(|s|\le e^{\kappa_1}\), with (1.14).
2. **\(A_0(s,H_0(s)B')\):** Eq. (1.4) defines a contraction on the \(A\)-ball; the printed estimates (1.15)-(1.16) with \(4C_4B_0^2e^{32\kappa_1}\varepsilon_3\le1\) and \(2B_0e^{16\kappa_1}\varepsilon_3\le\varepsilon_2\) give a self-map and strict contraction for small \(\varepsilon_3\). H1 yields holomorphy in \((B',s)\) on \(|B'|<\varepsilon_3\), \(|s|\le e^{\kappa_1}\), with (1.16).
3. **\(\mathbf H_k(s,B')\):** (1.17) is a finite composition and linear combination of holomorphic maps, hence holomorphic in \((s,B')\) on \(|s|\le e^{\kappa_1}\), \(|B'|<\varepsilon_3\), with (1.18). Since \(B'=B'(B)=g_kCB-h\widetilde D(g_kCB)\) is holomorphic in \(B\) on \(|B|<\varepsilon_1/g_k\) by H1 applied to \(D\) and linear maps, with \(|B'|\le C_1g_k|B|<C_1\varepsilon_1\) by (1.20) (and \(C_1\varepsilon_1<\varepsilon_3\) for small \(\varepsilon_1\)), the composition \((s,B)\mapsto\mathbf H_k(s(Y_0),B'(B))\) is holomorphic on \(\{|s(\Delta)|\le e^{\kappa_1}\}\times\{|B|<\varepsilon_1/g_k\}\) with bound (1.21).

### 2.3 Lemma H2 (fixed-contour Cauchy holomorphy away from \(B=0\))

Let \(E_U:=\mathbf U^{\prime c}_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\) be the larger printed analyticity domain and \(M:=4B_0C_1e^{16\kappa_1}g_k\). For fixed \(\xi\in\Omega_U\) and \(B\in\Omega_B\setminus\{0\}\), one term of (1.23) is

\[
T(\xi,B)=\frac{1}{2\pi i}\oint_{|t|=R(B)}\frac{dt}{t^2}\prod_{\Delta\subset Y_0\setminus\Box_0^4}\int ds(\Delta)\frac{1}{2\pi i}\oint_{|\sigma(\Delta)|=e^{\kappa_1}}\frac{d\sigma(\Delta)}{(\sigma(\Delta)-s(\Delta))^2}\,
\mathbf E\!\big(\Box_0,(t_\Box^c\zeta_\Box+t_\Box\zeta_\Box)\mathbf H_k(\sigma(Y_0),B'(B))\big),
\]

with \(R(B)=\alpha_2/(8B_0C_1e^{16\kappa_1}g_k|B|)=\alpha_2/(2M|B|)\) from (1.22). Then \(T\) is holomorphic on \(\Omega_U\times(\Omega_B\setminus\{0\})\).

*Proof.* Fix \((\xi_0,B_0)\) with \(B_0\neq0\). Choose \(0<\delta<\min(|B_0|,\varepsilon_1/g_k-|B_0|)\) so that \(|B|<|B_0|+\delta\) on \(V_0:=\{|B-B_0|<\delta\}\). Put \(r:=\alpha_2/(4M(|B_0|+\delta))\). For \(B\in V_0\), \(R(B)\ge\alpha_2/(2M(|B_0|+\delta))=2r\). For \(|t|\le2r\) and \(B\in V_0\),
\[
|t|\,|\mathbf H_k|\le2r\cdot M|B|<2rM(|B_0|+\delta)=\alpha_2/2,
\]
so \(A=(t_\Box^c\zeta_\Box+t_\Box\zeta_\Box)\mathbf H_k\) stays in the printed analyticity ball of \(\mathbf E\) and all bounds are uniform. The integrand
\[
G(\xi,B,t)=t^{-2}\prod_\Delta\int ds(\Delta)\frac{1}{2\pi i}\oint_{|\sigma(\Delta)|=e^{\kappa_1}}\frac{d\sigma(\Delta)}{(\sigma(\Delta)-s(\Delta))^2}\,\mathbf E(\Box_0,A)
\]
is holomorphic in \((\xi,B,t)\) on \(\Omega_U\times V_0\times\{0<|t|<2r\}\): \(\xi\)-holomorphy is the printed analyticity on \(E_U\); \(B\)-holomorphy follows from §2.2; \(t\)-holomorphy follows because \(\mathbf E\) is analytic in \(A\) and \(t^{-2}\) is holomorphic off \(0\); the \(\sigma\)-contours are fixed with \(|\sigma|=e^{\kappa_1}>1\ge s(\Delta)\) and the \(s\)-integrals are over a compact interval. Hence \(T_r(\xi,B):=(2\pi i)^{-1}\oint_{|t|=r}G(\xi,B,t)\,dt\) is holomorphic on \(\Omega_U\times V_0\) (Cauchy's formula for a fixed circle / differentiation under the integral). For fixed \(B\in V_0\), \(G(\xi,B,\cdot)\) is holomorphic on the annulus \(r\le|t|\le R(B)\) (checked up to \(2r\le R(B)\)), so Cauchy's theorem makes \(T_r\) equal to the defining \(R(B)\)-circle integral \(T\). The local holomorphic functions coincide on overlaps because both equal the same contour integral. ∎

### 2.4 Lemma R (removable set \(B=0\))

Let \(\Omega_U\subset\mathbf C^m\) be open, \(\Omega_B\subset\mathbf C^N\) a ball about \(0\), and \(F\) holomorphic on \(\Omega_U\times(\Omega_B\setminus\{0\})\) and locally bounded near \(\Omega_U\times\{0\}\). Then \(F\) extends holomorphically to \(\Omega_U\times\Omega_B\).

*Proof.* For fixed \(\xi\), \(B\mapsto F(\xi,B)\) is holomorphic on the punctured ball and bounded near \(0\); Hartogs' removable-singularity theorem (\(N\ge2\); Riemann's theorem for \(N=1\)) extends it over \(B=0\). The extension is locally bounded and separately holomorphic in each complex coordinate (in \(\xi\) by original holomorphy, in \(B\) by construction); Osgood's lemma (separate analyticity) gives joint holomorphy. ∎

### 2.5 Theorem A (holomorphy of \(\mathbf V'_k\) on (1.34))

Assume the printed primitives of pp. 5-7. Then for every \(Y\in\mathbf D_k\), \(\mathbf V'_k(Y,\mathbf U,\mathbf J,B)\) is holomorphic on \(\Omega_U\times\Omega_B\) and satisfies (1.36) with the printed absolute constants.

*Proof.* Fix \(Y\). The sum in (1.33)/(1.23) over admissible \((\Box_0,Y_0,j,X)\) with localization domain \(Y\) is finite. Each term \(T(\xi,B)\) is holomorphic on \(\Omega_U\times(\Omega_B\setminus\{0\})\) by Lemma H2. By the printed bound (1.24),

\[
|T(\xi,B)|\le8B_0C_1e^{16\kappa_1}\alpha_2^{-1}g_k|B|\cdot E_0(\alpha_1/\alpha_3)^5(L^j\eta)^5
\exp\!\big(-(\kappa_1-1)M^{-4}|Y_0\setminus\Box_0^4|\big)\exp(-\kappa d_j(X))=O(g_k|B|)
\]

uniformly for \(\xi\in\Omega_U\) and \(B\) near \(0\). Thus each \(T\) is locally bounded near \(\{B=0\}\), and Lemma R extends it holomorphically across \(B=0\) to \(\Omega_U\times\Omega_B\). A finite sum is holomorphic, and (1.29)/(1.36) gives the bound on the whole complex domain. ∎

### 2.6 Theorem B (holomorphy of \(\mathbf V_k\) on (1.34))

Assume additionally the printed \(\mathbf F^{(k)}\) analyticity and bounds of p. 10. Then \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\) is holomorphic on \(\Omega_U\times\Omega_B\), decomposes as (1.42), satisfies (1.43) and (1.36) for \(\mathbf V''_k\), and the printed \(G^c\) gauge invariance holds on the identity component of \(\Omega_U\).

*Proof.* On p. 10 each localized \(\mathbf F^{(k)}\) term \(\mathbf V_\Box(H_1B')\) is analytic in \((\mathbf U,\mathbf J)\) on \(\mathbf U^{\prime c}_{k+1}(T_\eta,\alpha_0',\alpha_1')\), in \(B'\) on \(\{B':e^{16\kappa_1}|B'|\le a_1\text{ on }Y\}\), and in \(\sigma(Y)\) on the polydisc. The second-order \(B'\) expansion gives coefficients obeying (1.40) on \(e^{16\kappa_1}|B'|\le\tfrac13a_1\). Substituting the holomorphic \(B'(B)\) from §2.2 with \(|B'|\le C_1g_k|B|<C_1\varepsilon_1\) and \(C_1\varepsilon_1e^{16\kappa_1}\le\tfrac13a_1\) gives holomorphic dependence on \(B\in\Omega_B\) for every localized term and for \(Q(Y,B)\). All \(\sigma\)-contours are fixed and no \(t_\Box\) occurs, so the fixed-contour/sum argument gives holomorphy on \(\Omega_U\times\Omega_B\). Adding \(\mathbf V'_k\) by Theorem A gives \(\mathbf V_k\). Decomposition (1.42), bounds (1.43)/(1.36), and gauge invariance for \(G^c\)-valued transformations are printed on p. 11. ∎

### 2.7 Corollary (packaging to \(\mathcal V_U,\mathcal W_U\) and the complex-\(B\) clause)

Let \((U_A,J_A)\) be the holomorphic family of Smith (B1) on \(D_{r_0}\), and shrink \(r_0\) so that \((U_A,J_A)\in\Omega_U\) for all bonds of \(A\in D_{r_0/2}\) (possible since \(U_{k+1}(1)=1\) and \(\Omega_U\) is open). By Theorems A-B, \(A\mapsto\mathbf V'_k(Y,U_A,J_A,B)\) and \(A\mapsto\mathbf V_k(Y,U_A,J_A,B)\) are holomorphic in \((A,B)\in D_{r_0/2}\times\Omega_B\) with bounds (1.36)/(1.43) uniform in \(A\). Setting \(z=g_kB\) and using the admissible max-bond norm gives the per-bond polydisc \(\{|z(b)|<\varepsilon_1\}\). Summing over \(Y\ni b\) with exponential decay \(e^{-(1-2\delta)\kappa d_k(Y)}<\infty\) gives \(\mathcal V_U(z),\mathcal W_U(z)\) holomorphic in \((A,z)\) on \(D_{r_0/2}\times\{|z(b)|<\varepsilon_1\}\), depending on \(g_k\) only through \(z=g_kB\). This is exactly the complex-\(B\) clause needed downstream; holomorphy of the covariance \(C_A\) and the Gaussian margin are separate Smith/PBG inputs.

### 2.8 Fallback: real-analytic complexification at half radius

If \(f(x)=\sum_\alpha c_\alpha x^\alpha\) is real analytic on the real polydisc \(|x_i|\le R\) with absolute bound \(\sum_\alpha|c_\alpha|R^{|\alpha|}\le M\), then for every complex \(z\) with \(|z_i|<R/2\),
\[
|f(z)|\le\sum_\alpha|c_\alpha||z^\alpha|\le\sum_\alpha|c_\alpha|(R/2)^{|\alpha|}\le\sum_\alpha|c_\alpha|R^{|\alpha|}\le M.
\]
Hence \(f\) extends holomorphically to \(|z_i|<R/2\) with the same bound \(M\). This covers even a strictly real-analytic reading with a radius loss, though the printed complex-space reading above avoids the loss.

### 2.9 Obstruction and counterexample check

Potential failure points were tested: (i) “print is real-\(B\) only” is false (\(\mathfrak g^c\)-valued \(X\), complex \(s\), \(\mathbf U^c\), \(G^c\), and p. 6 analyticity in \(s(Y_0),B\) for \(g_k|B|<\varepsilon_1\) are printed); (ii) the \(B\)-dependent contour degenerates at \(B=0\), resolved by Lemmas H2 and R; (iii) per-bond polydisc vs norm ball, resolved by “all admissible norms”; (iv) the secondary reconstruction note sometimes cited for complex-\(B\) is not needed because (1.34)/(1.36)/(1.43) are already on the complex domain with absolute constants (any extra factor is absorbable in \(a'\)); (v) infinite-dimensional \(B\) cannot defeat Hartogs on a fixed localization domain because \(b(Y)<\infty\); (vi) gauge quotients are irrelevant locally because the functions are \(G^c\)-invariant analytic functions on the configuration space.

The only counterexample is to a naive weakening: \(f_\varepsilon(x)=\sqrt{\varepsilon^2+x^2}-\varepsilon\) is real analytic with \(|f_\varepsilon'(x)|<1\) uniformly in \(x,\varepsilon\), yet \(f_\varepsilon''(0)=1/\varepsilon\to\infty\) as the complex singularity approaches the real axis. Thus real analyticity plus a uniform first-derivative bound cannot replace a fixed complex polydisc in Cauchy estimates. No counterexample to the printed complex-\(B\) holomorphy was found; the proof route succeeds.

---

## 3. Reproducibility

A deterministic pure-Python standard-library checker verifies: SHA-256 pins for the published PDF and all seven page images (pp. 5-11); PDF magic/size and PNG dimensions; 1076-line OCR layout with 22 page breaks and line/page locators for every quoted passage; transcript token assertions with tampered-transcript and wrong-domain negative controls; Smith (B3)(b) and Part I lines; exact rational algebra for the fixed-point/contour inequalities (1.13), (1.15)-(1.16), (1.20), (1.22); and analytic sanity checks (Cauchy contour derivative with \(r=c/|B|\), half-radius coefficient majorant, real-analytic obstruction, contraction toy). Result: **110 PASS, 0 FAIL, total 110**, exit 0.

---

## 4. Scope and remaining open items

- **Established here:** the printed RG2 Lemmas 1-2 and proof body give complex-\(B\) holomorphy on domain (1.34) with absolute constants; the page images settle the OCR ambiguity; an independent holomorphic-contraction + contour/Hartogs proof establishes holomorphy of the localized activities on (1.34); the real-analytic fallback holds at half radius.
- **Not claimed:** no actual 4D SU(2) Wilson existence theorem, no mass gap, no evaluation of the dynamical constant \(B_{\mathrm{eff}}\), no proof of history independence or of the uniform-in-background bound. Those remain open and separate; holomorphy of \(C_A\) and the Gaussian margin are independent inputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
