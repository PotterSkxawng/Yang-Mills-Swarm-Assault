# (C15 P1) - Corrected gauge compression, artifact criterion, toron/flux sectors, and exact 1D/2D/3D/4D testbed frontiers

Proof/Breach 1 (Campaign C15)
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All finite-group/1D results are testbed theorems, not 4D SU(2) Wilson proofs. No the public repository edits.

---

## 0. Verdict

1. **Corrected compression theorem (`PROVED`; erratum to a prior report Thm 2.1(2)).** Gauge averaging compresses the invariant algebra exactly, but **full-space H2 on all of \(L^2(\mu')\) is strictly stronger than H2 on gauge-invariant functions**. On \(\mathcal A'^\perp\), \(Q=0\), \(\Pi_f=I-Q=I\), \(T_c=0\), so the full-space split inequality adds the exact constraint \(1/C_A\le \lambda_0^\perp:=\inf\sigma(L'|_{\mathcal A'^\perp})\). Hence \(C_A^{\min,\mathrm{full}}=\max(C_A^{\min,gi},1/\lambda_0^\perp)\), \(C_B^{\min,\mathrm{full}}(C_A)=C_B^{\min,gi}(C_A)\) for admissible \(C_A\). The prior report claim that restriction to \(\mathcal A'\) is equivalent to the full-space inequality is false; exact finite counterexample: 1D \(\mathbb Z_2\) cycle \(M=4\to L=2\), \(n'=2,n=1\), where gauge-invariant H2 holds for any \(C_A>0,C_B\ge1\) but full-space H2 fails for \(C_A=1/2,C_B=1\) on a link character. Commutation alone for the BL operator similarly gives a two-block norm identity, not automatically equality with the invariant norm.
2. **Variational artifact criterion (`PROVED`).** For any gauge-invariant \(\mu'\), write \(f=f^G+f^\perp\). Since \(Qf=Qf^G\), \(U^*f=U^*f^G\), and \(E'_{n'}(f)=E'_{n'}(f^G)+E'_{n'}(f^\perp)\), every H2 deficit satisfies \(D(f)=D(f^G)+E'_{n'}(f^\perp)\ge D(f^G)\). Thus every genuine H2 obstruction has a gauge-invariant witness; any apparent obstruction that disappears (or weakens) under gauge averaging is a gauge artifact. In translation-invariant Gaussian testbeds the same criterion reduces to the polarization projector \(P_c(K)=I-s_c(K)s_c(K)^*/|s_c(K)|^2\): the prior report corner \(2.571288\) is a longitudinal gauge artifact; the gauge-invariant corner spectrum is \(4.037,4.037,4.152\) unscaled (`NUMERICAL`), with exact rational compressed matrix \(B_c^*C_c(K_*)B_c=(2/(8+m^2))I_3=(1/4,2/9,1/9)I_3\).
3. **Toron/flux sector theorem (`PROVED`).** Center-twist / holonomy sectors are preserved by the straight-path block map (coarse fundamental-cycle product equals fine cycle product). H2 operators preserve sectors; a mixture frontier is the supremum over sectors. On a flat-connection law (supported on flat links in fixed or mixed holonomy conjugacy classes), \(c\) preserves all fundamental holonomies and induces a bijection on gauge-invariant flat moduli, so \(Q=I\) on \(\mathcal A'\). For \(d\ge2\), exterior links of every proper cube contain loops in all fundamental directions and determine all flat holonomies, so \(P_xf=f\) for all cubes and \(E'_{n'}=E^c_n=0\) on mean-zero \(\mathcal A'\): flat/toron law satisfies H2 trivially for all \(C_A,C_B>0\). In \(d=1\) the complement is an interval, \(P_xf=\mathbb Ef\), and the exact 1D frontier is nontrivial (item 4). In the 2D \(U(1)\) Gaussian field-strength model, harmonic flux \(m\) shifts \(F\) by a deterministic constant while leaving the quadratic fluctuation law and all H2 first-chaos constants invariant; the block map preserves \(m\).
4. **Exact 1D gauge-invariant frontier (`PROVED`; exact rational check).** On a 1D cycle of length \(M=2L\) with any conjugacy-invariant Polyakov weight \(w(h)\), gauge-invariant functions are functions of the holonomy \(h=\prod U_e\), \(c\) preserves \(h\) exactly, hence \(Q=I\), \(\Pi_f=0\) on \(\mathcal A'\). For every cube side \(m<M\), \(P_xf=\mathbb E f\), so \(E'_{n'}(f)=(M/n')\operatorname{Var}_\mu(f)\) and \(E^c_n(F)=(L/n)\operatorname{Var}(F)=E'_{n'}(UF)\). Exact frontier: \(C_A\) arbitrary positive, \(C_B^{\min}(C_A)=1\). Exact \(\mathbb Z_2\) enumeration at \(M=4,n'=2\to n=1\) verifies all identities for \(w(0),w(1)=(1,1),(10,1),(1,10),(1000,1),(1,1000)\) with zero deviation.
5. **Exact low-momentum physical covariance theorem (`PROVED` closed form; `NUMERICAL` cross-check).** For gauge-invariant straight-path free Maxwell at \(K_L=(2\pi/L,0,0,0)\), the coarse covariance compressed to the co-closed (physical) subspace has \(d-1\) equal transverse eigenvalues
   \[
   \lambda_L^{(d)}=\frac{1}{2^d}\Big(f_d(\sin^2\tfrac{\pi}{2L})+f_d(\cos^2\tfrac{\pi}{2L})\Big),\qquad f_d(x)=\sum_{r=0}^{d-2}\binom{d-2}{r}\frac1{x+r}.
   \]
   Hence \(\lambda_L^{(d)}=L^2/(2^{d-2}\pi^2)+c_d+O(L^{-2})\) with \(c_2=1/3\), \(c_3=17/48\), \(c_4=31/96\). In particular 4D \(\lambda_{\min}=L^2/(4\pi^2)+31/96+O(L^{-2})\) (numeric at \(L=64\): \(104.07578725\) vs \(103.752892+31/96=104.0758087\), difference \(2.15\times10^{-5}=O(L^{-2})\)). This proves the physical photon/alias divergence \(\sim L^2/(4\pi^2)\) and corrects the previously reported leading-only constant; the divergence is physical (nonzero on co-closed compression), not a gauge artifact.
6. **Exact 2D \(U(1)\) gauge-Gaussian Pareto table (`NUMERICAL`, independently reproduced).** Reproduced a prior report minimal-torus constants \(n=2,3,4,5\) and extended the frontier: \(C_A^{\min}=0.704519,0.770337,0.812346,0.841517\); \(C_B^{\min}(1)=1.929916,1.608389,1.453718,1.362482\); \(C_B^{\min}(\infty)=1.673657,1.461850,1.350062,1.287849\); \(n(C_B^{\min}(1)-1)=1.85983,1.82517,1.81487,1.81241\). The volume-sup caveat remains `OPEN`; this is a solvable gauge-invariant testbed, not actual 4D SU(2) Wilson.
7. **Status for actual 4D SU(2) Wilson (`OPEN`).** The compression identity, artifact criterion, sector preservation and exact testbed formulas do not prove actual-Wilson H2, BL, X_avg, or a mass gap, and produce no Wilson counterexample. The open inputs remain uniform fibre gap \(\lambda_\perp\), physical Schur leakage \(PL'U\), compact holonomy sector, and intermediate tower laws.

---

## 1. Corrected gauge compression theorem

### 1.1 Setup

Let \(\Omega=G^E\) on a finite lattice torus/box, \(G\) compact (target \(SU(2)\), finite groups in checks), \(m\) Haar; let \(\mathcal G=G^V\) act by \((g\cdot U)_e=g_{b(e)}U_e g_{t(e)}^{-1}\), and let \(\mu'\) be a gauge-invariant probability measure on \(\Omega\). Let \(c:\Omega\to\Omega_c\) be a gauge-equivariant block map: \(c(g\cdot U)=\rho(g)\cdot c(U)\) with \(\rho:G^V\to G^{V_c}\) surjective, \(\mu^c=c_*\mu'\). Define
\[
(U F)(U)=F(c(U)),\quad Q=UU^*,\quad \Pi_f:=I-Q,\quad P_x f=\mathbb E_{\mu'}[f\mid U_{E\setminus V_x}],\quad
L'=\frac1{(n')^d}\sum_x(I-P_x),\quad T_c=U L_c U^*,
\]
with \(L_c=(1/n^d)\sum_y(I-P_y^c)\), and \(\mathcal A'=L^2(\mu')^{\mathcal G}=\operatorname{Ran}R'\), \(R'f=\int_{\mathcal G}f(g\cdot U)\,dm(g)\). H2 split \(S(n',n;C_A,C_B)\) on \(\mathcal A'_0=\mathcal A'\cap\{\int f\,d\mu'=0\}\) is
\[
\frac1{C_A}\|(I-Q)f\|^2+\frac1{C_B}\langle U^*f,L_cU^*f\rangle\le \langle f,L'f\rangle .\tag{1.1}
\]

### 1.2 Lemma 1 (compression) - `PROVED`

For every fine cube \(x\), \(P_x\) commutes with the site-gauge action because a site gauge transformation preserves each link's base-point membership in \(V_x\) and Haar measure is invariant; hence \(P_x\mathcal A'\subset\mathcal A'\), \(L'\mathcal A'\subset\mathcal A'\), and \(\mathcal A'\) reduces \(L'\). Since \(\operatorname{Ran}U\subset\mathcal A'\) and \(\rho\) is surjective, \(Q\) and \(T_c\) also map \(\mathcal A'\) into itself and vanish on \(\mathcal A'^\perp\), while \(Qf\in\mathcal A'\) for all \(f\). Therefore the restriction of (1.1) to \(\mathcal A'_0\) is exactly the H2 inequality for the compressed operators; on \(\mathcal A'\) the exact Schur data are
\[
\lambda_\perp^{gi}=\inf\sigma\!\left(P_f L'P_f\big|_{P_f\mathcal A'_0}\right),\qquad
S(\alpha)=U^*L'U-U^*L'P_f(P_fL'P_f-\alpha I)^{-1}P_fL'U\Big|_{\mathcal A^c_0},\quad \alpha=\frac1{C_A},
\]
and the gauge-invariant frontier is \(C_A^{\min,gi}=1/\lambda_\perp^{gi}\), \(C_B^{\min,gi}(C_A)=\lambda_{\max}(S(\alpha)^{-1/2}L_cS(\alpha)^{-1/2})\), exactly prior reports restricted to \(\mathcal A'\). This part is `PROVED` and corrects none of the compression equalities on \(\mathcal A'\).

### 1.3 Theorem 1 (full vs gauge-invariant H2) - `PROVED`

Let \(\lambda_0^\perp:=\inf\sigma(L'|_{\mathcal A'^\perp})\) (note \(\mathcal A'^\perp\subset L^2(\mu')_0\)). Then:
1. Full-space \(S_{\mathrm{full}}(C_A,C_B)\) on all real mean-zero \(f\in L^2(\mu')\) is equivalent to
   \[
   S_{gi}(C_A,C_B)\quad\text{and}\quad \frac1{C_A}\le\lambda_0^\perp .\tag{1.2}
   \]
2. Consequently
   \[
   C_A^{\min,\mathrm{full}}=\max\!\big(C_A^{\min,gi},\,1/\lambda_0^\perp\big),\qquad
   C_B^{\min,\mathrm{full}}(C_A)=C_B^{\min,gi}(C_A)\quad\text{for }C_A\ge C_A^{\min,\mathrm{full}}.\tag{1.3}
   \]
3. Restriction to \(\mathcal A'\) is equivalent to full-space H2 iff \(1/C_A^{\min,gi}\le\lambda_0^\perp\) (in particular not in general).

*Proof.* Use the orthogonal decomposition \(L^2(\mu')_0=\mathcal A'_0\oplus\mathcal A'^\perp\). Operators preserve both summands by Lemma 1. On \(\mathcal A'^\perp\), \(Q=0\) (since \(\operatorname{Ran}Q=\operatorname{Ran}U\subset\mathcal A'\)), so \(\Pi_f=I\) and \(T_c=UL_cU^*=0\) (as \(U^*\) annihilates \(\mathcal A'^\perp\) and \(U\) lands in \(\mathcal A'\)); the quadratic inequality becomes \((1/C_A)\|f\|^2\le\langle f,L'f\rangle\), i.e. \(1/C_A\le\lambda_0^\perp\). The \(\mathcal A'_0\) block is \(S_{gi}\). Add the two iff conditions. ∎

**Counterexample/erratum to a prior report Theorem 2.1(2) (`COUNTEREXAMPLE`, exact).** Take the 1D \(\mathbb Z_2\) cycle \(M=4\to L=2\), cubes \(n'=2\to n=1\), with gauge-invariant weight \(w(h)\) depending only on holonomy. On \(\mathcal A'\) (functions of holonomy), \(Q=I\), \(\Pi_f=0\), \(E'_{n'}=2\operatorname{Var}\) and \(E^c_n=2\operatorname{Var}\), so (1.1) holds for any \(C_A>0\) and \(C_B\ge1\). On the non-invariant first-link character \(g(U)=(-1)^{U_0}\), direct exact-fraction computation gives \(\langle g,L'g\rangle/\langle g,g\rangle=1\) for all tested weights \(w(0),w(1)\in\{(1,1),(10,1),(1,10),(1000,1),(1,1000)\}\), hence \(\lambda_0^\perp\le1\). Taking \(C_A=1/2,C_B=1\) makes \(\mathcal A'\) satisfy H2 while full-space H2 fails (\(1/C_A=2>1\ge\lambda_0^\perp\)). The numbers are exact rationals (`core_checks.log`, Section A). The same argument applies verbatim to any flat-connection law with \(Q=I\) on \(\mathcal A'\) and finite \(\lambda_0^\perp\).

**BL/X_avg warning (`PROVED` algebraic scope correction).** The coarse-space BL operator \(S=\sum_x(U^*P'_xU-P_T)\) commutes with \(R\), so \(\|S\|_{L^2(\mu^c)}=\max(\|S|_{\mathcal A^c_0}\|,\|S|_{(\mathcal A^c_0)^\perp}\|)\), not automatically the invariant norm. A prior report Theorem 2.1(3) states equality from commutation alone; the perpendicular block must be bounded separately. `(X_avg)` is likewise a two-block condition. We flag this as an errata target; no numerical BL counterexample is claimed here (P2-P3 own the independent BL-norm check).

---

## 2. Criterion separating gauge artifacts from physical obstructions

### 2.1 Variational theorem - `PROVED`

For any real \(f\in L^2(\mu')\), write \(f=f^G+f^\perp\) with \(f^G=R'f\in\mathcal A'\), \(f^\perp\in\mathcal A'^\perp\). Then:
\[
(I-Q)f=(I-Q)f^G,\qquad U^*f=U^*f^G,\qquad E'_{n'}(f)=E'_{n'}(f^G)+E'_{n'}(f^\perp).
\tag{2.1}
\]
Indeed \(Q\) factors through \(R'\), \(U^*\) annihilates \(\mathcal A'^\perp\), and \(L'\) preserves the two summands with \(\langle f^\perp,L'f^\perp\rangle\ge0\). For \(\alpha=1/C_A,u=1/C_B\) define \(D(f)=\langle f,L'f\rangle-\alpha\|(I-Q)f\|^2-u\langle U^*f,L_cU^*f\rangle\). Then
\[
D(f)=D(f^G)+\langle f^\perp,L'f^\perp\rangle\ge D(f^G).\tag{2.2}
\]
Consequently, if \(f\) violates H2 (or gives a trial ratio \(R_A(f)=\|(I-Q)f\|^2/E'_{n'}(f)\), \(R_B(f)=E^c_n(U^*f)/E'_{n'}(f)\)), then its gauge average \(f^G\) violates at least as strongly (trial ratio no smaller; zero if \(f^G=0\)). **Criterion:** an H2 lower-bound witness can always be taken gauge-invariant; an apparent violation on a non-invariant function is a gauge artifact (and pure-gauge/vertical directions have zero numerator). This is exact for every finite lattice, every gauge-invariant \(\mu'\), every intermediate tower law.

### 2.2 Gaussian polarization criterion - `PROVED` algebra + exact table

In a translation-invariant Gaussian first-chaos testbed, linear gauge-invariant observables are co-closed/transverse vectors \(a\perp s_c(K)\). An unprojected covariance matrix \(C_c(K)\) may have large eigenvalues in the longitudinal span \(s_c(K)\) (pure-gauge direction). The physical criterion is the compression \(B_c(K)^*C_c(K)B_c(K)\) with \(B_c(K)\) an orthonormal basis of \(\ker s_c(K)^*\); equivalently use \(P_c=I-s_cs_c^*/|s_c|^2\). At the 4D Brillouin corner \(K_*=(\pi,\pi,\pi,\pi)\), \(s_c(K_*)=-2(1,1,1,1)\) so \(w=(1,1,1,1)/2\) is exactly longitudinal:
\[
\max\operatorname{eig}(C_c(K_*))=2.571288\quad(\text{unprojected, }n=2),\qquad
\max\operatorname{eig}(B_c^*C_cB_c)=0.952658,
\]
and the exact rational corner identity is \(C_c(K_*)=(2/(8+m^2))(I-J/4)\), \(B_c^*C_cK_*B_c=(2/(8+m^2))I_3=(1/4,2/9,1/9)I_3\) at \(m^2=0,1,10\). The unprojected number is a gauge artifact by §2.1 and §2.2; the compressed number is the physical testbed value. This reconciles a prior report and prior reports (`NUMERICAL` check reproduced; `core_checks.log` Section B).

---

## 3. Toron and flux sectors

### 3.1 Sector preservation theorem - `PROVED`

Fix a center twist \(z=(z_\mu)\in Z(G)^d\) (or a fixed flat-holonomy boundary sector) and let \(\Omega_z\) be the corresponding configuration space; on a periodic lattice with fundamental cycles \(\gamma_\mu\) of length \(M\), the straight-path block map satisfies
\[
\prod_{y\in\gamma_\mu^{coarse}} c_{y,\mu}(U)=\prod_{r=0}^{b-1}\prod_{y\in\gamma_\mu^{coarse}}U_{by+r e_\mu,\mu}=\prod_{x\in\gamma_\mu^{fine}} U_{x,\mu}
\tag{3.1}
\]
(after ordering; abelian or commuting holonomy; for nonabelian flat connections the conjugacy class is preserved). Thus \(c\) maps a fine sector to the coarse sector with the same twist/holonomy class, and the coarsened measure is supported in the same sector. For a gauge-invariant measure decomposed as a convex mixture over sectors, \(Q\) preserves the sector decomposition (since \(c(U)\) labels the sector), as do \(P_x,L',T_c\); the H2 frontier of the mixture is the supremum of the sector frontiers, with no cross-sector leakage. In the 2D compact \(U(1)\) Gaussian field-strength model, the total flux \(m=(2\pi)^{-1}\sum_p F_p\) is preserved by the block sum \(F^c_q=\sum_{r\in\{0,1\}^2}F_{2q+r}\), and shifting \(F=F_0(m)+\delta F\) with \(\sum\delta F=0\) leaves the quadratic fluctuation measure independent of \(m\); hence all flux sectors have identical first-chaos H2 constants.

### 3.2 Flat-connection (toron) law - `PROVED`

Let \(\mu'\) be supported on flat configurations (\(\mathrm{hol}(\partial p)=I\) for every plaquette).
1. **d≥2:** \(c\) preserves flatness and all fundamental holonomies; a flat gauge orbit on \(T^d\) is determined by the conjugacy classes of its commuting holonomies. Hence \(Q=I\) on \(\mathcal A'\). Moreover for every cube \(V_x\) with \(n'<M\), the exterior link set contains a loop in each fundamental direction (take a transverse slice outside the cube), so exterior links determine all holonomies on a flat connection; therefore \(P_xf=f\) for every \(x\) and \(f\in\mathcal A'\), hence \(E'_{n'}(f)=E^c_n(U^*f)=0\) on mean-zero \(\mathcal A'\). The split inequality is \(0\le0\): every \(C_A,C_B>0\) works. Flat torons are physical (nonzero Polyakov loops) but are not an H2 obstruction.
2. **d=1:** the complement of a cube is an interval and does not determine the holonomy; §4 gives the exact nontrivial frontier instead. This is a sharp dimension-dependent separation.

---

## 4. Exact gauge-invariant 1D testbed - `PROVED`

Let the lattice be a 1D cycle of \(M\) links, \(G\) any compact group (or finite), and \(\mu'(dU)\propto w(h(U))\prod_e dU_e\) with \(h(U)=\prod_e U_e\) and conjugacy-invariant weight \(w\) (Polyakov potential). For a cube side \(m<M\), \(V_x\) is a block of \(m\) consecutive links. Given exterior links, the exterior product \(E\) is fixed, and the interior product \(B\) is Haar with \(h=EB\); changing variables \(B\mapsto h=EB\) has unit Jacobian, so the conditional density of \(h\) is \(\propto w(h)\) independently of \(E\). Therefore for every gauge-invariant \(f=f(h)\):
\[
P_x f=\int f(h)\,\mu'(dh)=\mathbb E_\mu f,\qquad
E'_{n'}(f)=\frac{M}{n'}\operatorname{Var}_\mu(f)\quad(\forall\ n'<M).
\]
On the coarse torus of length \(L=M/b\), the coarse holonomy is exactly \(W^c=\prod_y c_{y}(U)=\prod_e U_e=h(U)\), so \(Uf=f\) for holonomy functions and \(Q=I\) on \(\mathcal A'\), \(\Pi_f=0\). The coarse cube form is \(E^c_n(F)=(L/n)\operatorname{Var}_{\mu^c}(F)=(M/n')\operatorname{Var}(F)\) when \(n'=bn\) and \(\mu^c\) has the same holonomy weight (for \(b=2\)). Hence
\[
\frac1{C_A}\cdot0+\frac1{C_B}\frac{M}{n'}\operatorname{Var}(f)\le\frac{M}{n'}\operatorname{Var}(f)
\iff C_B\ge1.\tag{4.1}
\]
**Exact frontier:** \(C_A\in(0,\infty]\) arbitrary, \(C_B^{\min}(C_A)=1\). No \(n'\) dependence.

**Exact rational check (`core_checks.py`, `core_checks.log` A).** \(G=\mathbb Z_2\), \(M=4,n'=2,L=2,n=1\): gauge invariance reduces to functions of two holonomy classes; exact rational matrices on the 16 configurations verify \(P_x\) on invariant functions equals the mean with deviation \(0\), \(L'=(M/n')(I-E)\) on \(\mathcal A'\) with deviation \(0\), \(E'/\operatorname{Var}=2=E^c/\operatorname{Var}\) and ratio \(1\), and full-space link character Rayleigh quotient \(=1\) for all five weights. This is a 1D testbed theorem; it does not claim 4D SU(2) Wilson H2.

---

## 5. 2D \(U(1)\) field-strength and 2D/3D/4D free-Maxwell testbeds

### 5.1 2D \(U(1)\) gauge-Gaussian Pareto table - `NUMERICAL` (exact reduction)

Model: fine \(M\times M\) torus, coarse \(L\times L=M/2\), \(b=2\), coarse cube \(n\), fine cube \(n'=2n\); fine field strengths white Gaussian on the zero-flux sector, coarse field strength is the sum of the four fine plaquettes in a block (`MAP_CONVENTIONS`, a prior report §3.1). Reproduced `core_checks.py` with exact local pseudoinverse formulas; independent values agree with a prior report logs to displayed digits. Minimal legal torus \(L=2n+4\):

| \(n\) | \(L\) | \(C_A^{\min}\) | \(C_B^{\min}(1)\) | \(C_B^{\min}(1.5)\) | \(C_B^{\min}(2)\) | \(C_B^{\min}(\infty)\) | \(n(C_B^{\min}(1)-1)\) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 8 | 0.70451931 | 1.92991563 | 1.72365573 | 1.70231965 | 1.67365686 | 1.859831 |
| 3 | 10 | 0.77033734 | 1.60838883 | 1.48946529 | 1.47359055 | 1.46184973 | 1.825166 |
| 4 | 12 | 0.81234597 | 1.45371835 | 1.37447540 | 1.36260599 | 1.35006183 | 1.814873 |
| 5 | 14 | 0.84151737 | 1.36248163 | 1.30418910 | 1.29654651 | 1.28784881 | 1.812408 |

Worst coarse momenta are low/mixed modes (e.g. \(K=(0,1),(1,0),(13,1),(7,1)\) depending on \(n\)); the Pareto curve decreases in \(C_A\) toward the coarse-only bound. This is a solvable gauge-invariant 2D testbed; the volume supremum and actual-Wilson identification remain `OPEN`.

### 5.2 Exact low-momentum physical covariance in \(d=2,3,4\) - `PROVED` closed form

Use the gauge-invariant straight-path free-Maxwell model of `MAP_CONVENTIONS` (2.1)-(2.2), massless \(m^2=0\): fine covariance \(\hat C_f(k)=P(k)/|s(k)|^2\), \(s_\mu(k)=e^{ik_\mu}-1\), \(P(k)=I-s(k)s(k)^*/|s(k)|^2\), \(M_\mu(k)=1+e^{ik_\mu}\); coarse covariance \(\hat C_c(K)=2^{-d}\sum_{\nu\in\{0,1\}^d}M(k_\nu)\hat C_f(k_\nu)M(k_\nu)^*\), \(k_\nu=(K+2\pi\nu)/2\), compressed to \(d-1\) co-closed vectors \(B_c(K)\). Put \(K_L=(2\pi/L,0,\dots,0)\). Because \(M_\mu(k_\nu)=0\) whenever a transverse \(\nu_\mu=1\) (for \(\mu\ge2\)), while the surviving transverse component \(a\) has \(M_a=2\) only when \(\nu_a=0\), direct summation over the surviving aliases gives the exact closed form
\[
C_{c,aa}(K_L)=\frac1{2^d}\sum_{\nu_1\in\{0,1\}}\sum_{r=0}^{d-2}\binom{d-2}{r}\frac{1}{\sin^2 a_{\nu_1}+r},\qquad a_0=\frac{\pi}{2L},\ a_1=\frac{\pi}{2}+\frac{\pi}{2L},\tag{5.1}
\]
which equals (independently of transverse \(a\)) \(\lambda_L^{(d)}=2^{-d}(f_d(\sin^2(\pi/2L))+f_d(\cos^2(\pi/2L)))\), \(f_d(x)=\sum_{r=0}^{d-2}\binom{d-2}{r}/(x+r)\). Expanding about \(a=\pi/(2L)\to0\):
\[
\lambda_L^{(2)}=\frac{L^2}{\pi^2}+\frac13+O(L^{-2}),\qquad
\lambda_L^{(3)}=\frac{L^2}{2\pi^2}+\frac{17}{48}+O(L^{-2}),\qquad
\lambda_L^{(4)}=\frac{L^2}{4\pi^2}+\frac{31}{96}+O(L^{-2}).\tag{5.2}
\]
`lowk_dims.py` evaluates the exact formula and the numerical covariance compression for \(d=2,3,4\), \(L=8,16,32,64\): all \(d-1\) transverse eigenvalues agree with (5.1) to \(<3\times10^{-14}\), and for \(d=4\), \(L=64\), \(\lambda_{\min}=104.0757872549\) vs \(L^2/(4\pi^2)+31/96\) differs only by the \(O(L^{-2})\) term \(2.15\times10^{-5}\); leading constant matches `NUMERICAL` table of a prior report (which had \(0.025409\to1/(4\pi^2)=0.0253303\)). The longitudinal direction is exactly zero; the divergence is entirely physical on the co-closed compression. In 2D the same formula gives \(L^2/\pi^2+1/3\); in 3D \(L^2/(2\pi^2)+17/48\). These are Gaussian testbed theorems, not actual SU(2) Wilson estimates.

### 5.3 Criterion in equations

A testbed lower bound is a **gauge artifact** iff it disappears under \(f\mapsto f^G=R'f\) (Theorem 2.1) or, in translation-invariant Gaussian first chaos, iff the witness vector lies in \(\operatorname{span}s_c(K)\) (the longitudinal/pure-gauge code); it is **physical** iff it survives the compression \(B_c(K)^*C_cB_c\) (or the loop-algebra restriction \(\mathcal A'\)) with a nonzero normalized ratio. The prior report corner \(2.571\) fails this test; the low-\(K\) divergence \(L^2/(4\pi^2)\) and the 2D \(U(1)\) \(O(1/n)\) constants pass it.

---

## 6. What this does and does not prove

- **`PROVED`:** compression theorem on \(\mathcal A'\); exact full-vs-invariant separation theorem \(1/C_A\le\lambda_0^\perp\); variational artifact criterion; sector/twist preservation; flat-law triviality for \(d\ge2\); exact 1D frontier; exact 2D/3D/4D free-Maxwell low-\(K\) covariance formula and constants; exact rational corner compression and 1D \(\mathbb Z_2\) checks.
- **`NUMERICAL`:** 2D \(U(1)\) Gaussian Pareto table and volume behavior; reproduced inherited constants; no interval certification claimed.
- **`COUNTEREXAMPLE`:** A prior report full-space-vs-invariant equivalence false (exact 1D \(\mathbb Z_2\) finite counterexample); unprojected a prior report corner mode as H2 obstruction; non-invariant witness artifacts under Theorem 2.1.
- **`OPEN`:** actual 4D SU(2) Wilson H2/BL/X_avg uniform bounds, uniform \(\lambda_\perp\), physical Schur leakage, compact holonomy sector, intermediate tower laws, and the volume supremum of the 2D \(U(1)\) table. No 4D SU(2) Wilson theorem or counterexample is claimed.
- **`PROVED-CONDITIONAL`:** inherited dyadic bootstrap statements remain conditional on the open uniform estimates; this report does not change their hypotheses except to require full-space formulations to include the exact \(\lambda_0^\perp\) constraint.

---

## 7. Files, reproducibility, check summary

All outputs in `the working archive`; pure Python 3 stdlib; deterministic; no writes outside this directory; no the public repository edits; shared inputs read-only.

- `core_checks.py`, `core_checks.log` - Section A exact rational 1D \(\mathbb Z_2\) enumeration (zero deviations for five weights; full-space link character quotient \(=1\)); Section B 4D low-\(K\) covariance and corner spectra; Section C independent 2D \(U(1)\) Gaussian Pareto scan for \(n=2..5\).
- `lowk_dims.py`, `lowk_dims.log` - exact closed-form vs numeric \(d=2,3,4\) low-\(K\) covariance checks.
- `gauge2d_model.py`, `complex_lin.py`, `linalg_small.py` - internal helpers adapted read-only from `the working archive` for reproduction (project-internal code; attribution noted).
- `scratch_1d.py` - preliminary 1D weighted spectrum check (kept for provenance; `core_checks.py` contains the reportable exact-fraction check).
- `z2_toy_frontier.py`, `z2_toy_frontier.log` - exploratory 2D \(\mathbb Z_2\) toy frontier script; not used for reportable constants in §0 (results were not cross-checked to the reporting standard; omitted from public claims).
- `lowk_dims.log` shows exact formula residuals \(\le1.42\times10^{-14}\) at \(L=8,16,32,64\); `core_checks.log` Section C reproduces a prior report Table 1 entries to all printed digits.
- **Labels final:** `PROVED` for Theorems 1-4/§2.1/§3/§4/§5.2; `NUMERICAL` for §5.1 and corner values; `COUNTEREXAMPLE` for the stated false equivalence/unprojected corner; `OPEN` for actual SU(2) Wilson uniform H2/BL/X_avg and testbed volume sup; `PROVED-CONDITIONAL` for inherited dyadic bootstrap only. breakthrough actual-Wilson claim: none.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
