# Corrected holonomy extrema, anisotropic shape scaling, and sector budgets

**Slot:** report (E1 Exploit-Recent, Opening 2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (analytic theorem/algebra proved here or quoted), `PROVED-CONDITIONAL` (transfer under a named open reduction), `NUMERICAL` (deterministic floating-point evaluation), `QUOTE`, `COUNTEREXAMPLE` (reduced model only), `OPEN`. Every statement about actual 4D SU(2) Wilson lattice Yang-Mills at the principal crossover remains `OPEN`; no breakthrough claim is made is made.

---

## 0. Verdict at a glance

1. **`PROVED` - exact anisotropic one-loop holonomy extrema for every rectangular torus.** For spatial periods \(L_1,L_2,L_3>0\), Euclidean time extent \(T>0\), \(V=L_1L_2L_3\), and holonomy coordinate \(d=\alpha/\pi\in\mathbb R^3/\mathbb Z^3\), the continuum one-loop charged-gluon holonomy potential
   \[
   U_T(d;L):=\frac{2TV}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
   \frac{1-\cos(2\pi m\cdot d)}
   {\bigl(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2\bigr)^2}
   \tag{0.1}
   \]
   has the exact global minimum \(U_T(0;L)=0\) at \(d\in\mathbb Z^3\), and the exact global maximum
   \[
   \Omega_{1\ell}(L,T):=U_T\bigl(\tfrac12,\tfrac12,\tfrac12;L\bigr)
   =\frac{4TV}{\pi^2}\sum_{\substack{m\in\mathbb Z^3\setminus\{0\}\\ m_1+m_2+m_3\ {\rm odd}}}
   \frac{1}{(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2)^2}
   \tag{0.2}
   \]
   at \(d\in(\tfrac12+\mathbb Z)^3\), for **all** shape ratios \(L_1:L_2:L_3\) and all \(T>0\). The proof (§1) extends the isotropic theorem report Theorem 1.1 (which was only the \(L_1=L_2=L_3\) case) and replaces the coarse-grid anisotropic maximization of report §5 by an exact theorem. At the cube \(L=(1,1,1),T=\tfrac12\), \(\Omega_{1\ell}=2.06649415094156\ldots\), reproducing earlier working reports/report.

2. **`PROVED` - two exact anisotropic shape-asymptotic laws (`NUMERICAL` confirmation).**
   - **Thin-torus limit** \(L=(1,1,r),T=\tfrac12,\ r\downarrow0\):
     \[
     \Omega_{1\ell}(r)=\frac{\pi^2}{24r^3}+\frac{Z_2(3/2)}{2\pi}
     +O\!\left(r^{-1}e^{-\pi/r}\right),\qquad
     \frac{Z_2(3/2)}{2\pi}=\frac{2\zeta(3/2)\beta_D(3/2)}{\pi}
     =1.437745544887643\ldots
     \tag{0.3}
     \]
     where \(Z_2(3/2)=\sum_{(m,n)\ne0}(m^2+n^2)^{-3/2}=9.03362168310095\ldots\) and \(\beta_D\) is the Dirichlet beta function. The leading \(\pi^2/(24r^3)\) is report's observed growth; the exact constant \(1.4377455449\), the identification with \(Z_2(3/2)/(2\pi)\), and the exponentially small remainder are new.
   - **Prolate-torus limit** \(L=(1,1,r),T=\tfrac12,\ r\to\infty\):
     \[
     \Omega_{1\ell}(r)=G\,r+\frac{\pi}{3r}+O\!\left(e^{-\pi r}\right),
     \qquad G=\beta_D(2)=0.915965594177218\ldots\ \text{(Catalan's constant)}.
     \tag{0.4}
     \]
     Again only two algebraic terms occur; the remainder is exponentially small.

3. **`NUMERICAL` - anisotropic shape threshold and FVC safety.** For \(L=(1,1,r)\), \(T=\tfrac12\) and free-rotor threshold \(\Omega_{\rm crit}^{\rm shape}(\beta;L,T)=\max(0,\log(\theta_{\rm free}^{\rm shape}/\delta))\) with \(\tau_j=TL_j^2/(2\beta V)\) and \(\theta_{\rm free}^{\rm shape}=\tfrac12(\prod_j\theta_3(\tau_j)-1)\), the one-loop oscillation crosses the shape-dependent all-sector threshold at
   \[
   r_*(1)=0.3439954903\ldots,\qquad \Omega_{\rm crit}^{\rm shape}=11.541657\ldots,
   \tag{0.5}
   \]
   confirming report's \(r_*=0.3439955\). Table for other \(\beta\) in §2.3; for two equal thin directions \((1,r,r)\) the boundary is \(r_*(1)=0.3048488190\). All four FVC tori \((1,1,1),(2,1,1),(2,2,1),(2,2,2)\) at \(T=\tfrac12\) satisfy \(\Omega_{1\ell}<\Omega_{\rm crit}^{\rm shape}\) for every tested \(\beta\in[0.1,10]\) (e.g. at \(\beta=1\): \(2.0665<12.0915\), \(2.3562<12.4448\), \(2.3722<12.7961\), \(1.0332<13.1460\)), so the cubic/FVC one-loop no-lift conclusion is unaffected, while an all-shape claim must exclude thin tori (aspect \(<0.344\) at \(\beta=1\)).

4. **`PROVED` - sharpened flux/vacuum sector ordering and joint trace budget.** The eight electric-flux sectors have excited free traces \(\theta_w^{\rm exc}(x)\) (Hamming weight \(w=0,1,2,3\)) with \(\theta_0^{\rm exc}=(\theta_3(4x)^3-1)/2\) and \(\theta_w^{\rm exc}=e^{xw}\theta_3(4x)^{3-w}\theta_2(4x)^w/2-1\) for \(w\ge1\). The ratio \(R(x):=e^x\theta_2(4x)/\theta_3(4x)\) satisfies \(R(x)>1\) and \((R-1)\theta_3(4x)^3>1\) for all \(x>0\); hence
   \[
   0<\theta_0^{\rm exc}(x)<\theta_1^{\rm exc}(x)<\theta_2^{\rm exc}(x)<\theta_3^{\rm exc}(x)
   \quad\text{for all }x>0,
   \tag{0.6}
   \]
   so zero flux is the strictly cheapest vacuum sector at every \(\beta\) (`PROVED`; dense-grid `NUMERICAL` verification). At \(\beta=1\):
   \[
   (\theta_0^{\rm exc},\theta_1^{\rm exc},\theta_2^{\rm exc},\theta_3^{\rm exc})
   =(2.285028123,\,2.575307114,\,3.589835505,\,4.892246258),
   \]
   \[
   (\tau_0,\tau_1,\tau_2,\tau_3)
   =(9.837230643,\,9.956821106,\,10.288958693,\,10.598503867),
   \qquad \tau_w:=\log(\theta_w^{\rm exc}/\delta).
   \tag{0.7}
   \]
   For any sector-dependent bounded potential with sector oscillations \(\Omega_e\), flux gaps \(\Delta_e=E_{e,0}-E_0\ge0\) (vacuum \(e^*=0\)), and excited-sector traces \(\theta_e^{\rm act,exc}\ge e^{-\Omega_e}\theta_e^{\rm free,exc}\), the exact (B°) requirement \(\theta=\sum_{k\ge1}e^{-(E_k-E_0)}\le\delta\) implies the **joint sector budget**
   \[
   \boxed{\ \delta\ \ge\ e^{-\Omega_0}\theta_0^{\rm exc}
   +\sum_{e\ne0}e^{-\Delta_e}\bigl(1+e^{-\Omega_e}\theta_e^{\rm exc}\bigr).\ }
   \tag{0.8}
   \]
   This strictly sharpens the separate inequalities of report by coupling all sectors to one trace budget. Consequences at \(\beta=1\): (i) under \(\theta\le\delta\), ground weights satisfy \(3a+3b+c\le\delta\), giving individual lower bounds \(\Delta_{w=1,2}\ge\log(3/\delta)=10.1094646\) and \(\Delta_{w=3}\ge\log(1/\delta)=9.0108523\) (before excited-trace penalties), the joint equal-gap bound \(\Delta\ge\log(7/\delta)=10.9567625\), the minimum-sum allocation \(\Delta_1=\Delta_2=\log(9/\delta)=11.2080769,\ \Delta_3=\log(3/\delta)=10.1094646\), and \(D_{\min}^{(w=1)}(\Omega)=10.2204\) at \(\Omega=12.0915\); (ii) if all seven nonzero sectors share a gap \(\Delta\) while all sector oscillations are bounded by a common \(\Omega\), (0.8) gives
   \[
   \Omega\ \ge\ \log\frac{\theta_0^{\rm exc}+S e^{-\Delta}}{\delta-7e^{-\Delta}},
   \qquad S=3\theta_1^{\rm exc}+3\theta_2^{\rm exc}+\theta_3^{\rm exc}=23.3876\ldots,
   \tag{0.9}
   \]
   so \(\Omega\to\tau_0=9.8372306\) only as \(\Delta\to\infty\); e.g. \(\Omega\ge12.999989,10.271640,9.976066,9.843706\) for \(\Delta=11.0,12.0,13.0,16.0\). At the free-rotor gaps \(xw=(0.25,0.50,0.75)\) the nonvacuum ground weight is \(4.628361\gg\delta\), so no trace bound holds without a genuine \(\approx10\)-\(11\) flux-gap uplift.

5. **`PROVED`/`NUMERICAL` - corrected threshold window 9.84-12.09 re-certified.** At \(\beta_{\rm eff}=1\),
   \[
   \Omega_{\rm crit}^0(1)=9.837230643342695\ldots\quad(\text{zero-flux single sector: weakest vacuum threshold}),
   \]
   \[
   \Omega_{\rm crit}(1)=12.091537310561987\ldots\quad(\text{all eight sectors: centre-invariant scalar potential}),
   \]
   with certified intervals from report (`PROVED`): \([9.8372306433426947,9.8372306433426948]\) and \([12.0915373105619872,12.0915373105619873]\). The earlier "12.12" upper endpoint is a transcription slip (report F1/report R1); the exact window is **9.84-12.09**. The two endpoints are not an uncertainty interval: they correspond to different quantifiers (single zero-flux vacuum sector versus the full trace), and (0.8) interpolates between them through the flux-gap budget.

6. **`PROVED`/`NUMERICAL` - periodic Weyl cell \(\sqrt3\pi=5.441398\) versus chart error \(2\sqrt3\pi=10.882796\).** The adjoint/Weyl holonomy function is \(\pi\)-periodic in each \(\alpha_j\); its fundamental Voronoi cell for the centre lattice \(\pi\mathbb Z^3\) has radius \(\sqrt3\pi/2=2.720699\), so the harmonic/local \(n=0\) oscillation \(2|\alpha|\) is \(\sqrt3\pi=5.441398\), not \(2\sqrt3\pi=10.882796\) (the latter evaluates the non-periodic chart expression at the centre copy \(\alpha=(\pi,\pi,\pi)\equiv0\), where the true potential is at a cusp minimum 0). Corrected crossings: \(\Omega_{\rm crit}(\beta)=\sqrt3\pi\) at \(\beta=0.05334529\), \(\Omega_{\rm crit}^0(\beta)=\sqrt3\pi\) at \(\beta=0.21338116=4\times0.05334529\); the old chart crossings \(0.462289/1.849156\) are chart artifacts. Both harmonic benchmarks are below \(\Omega_{\rm crit}^0(1)=9.837\) and the exact full one-loop oscillation \(2.066494\). This updates/adjudicates report as in earlier working reports/report.

7. **Actual 4D SU(2) Wilson remains `OPEN`.** Everything proved here concerns (i) the exact continuum one-loop Gaussian determinant on an anisotropic spatial torus and (ii) the exact free-rotor/sector trace algebra used in the reduced principal-box model. The nonperturbative Wilson holonomy potential \(V_{\rm eff}^{(s)}\) at \(\beta_{\rm eff}=O(1)\), the principal-box `(B°)`/`(B_tun)`/`E`, and the continuum mass gap remain `OPEN`. No actual-Wilson counterexample and no breakthrough claim is made are made. report's external survey found no 4D weak-coupling holonomy/one-box input that changes this status (external context and credits in §5).

---

## 1. Anisotropic exact extrema theorem (`PROVED`)

### 1.1 Theorem

**Theorem 1.1.** Let \(L_1,L_2,L_3>0\), \(T>0\), \(V=L_1L_2L_3\), \(d\in\mathbb R^3/\mathbb Z^3\), and define \(U_T(d;L)\) by (0.1). Then
\[
0=U_T(0;L)\le U_T(d;L)\le U_T\bigl(\tfrac12,\tfrac12,\tfrac12;L\bigr)=\Omega_{1\ell}(L,T)
\quad\forall d,
\tag{1.1}
\]
with equality on the left iff \(d\in\mathbb Z^3\) and on the right iff \(d\in(\tfrac12+\mathbb Z)^3\) (modulo coordinate periodicity; the maximum point is unique modulo \(\mathbb Z^3\)).

*Proof.* Write \(|Q(m)|^{-2}=\int_0^\infty t\,e^{-tQ(m)}\,dt\), where \(Q(m)=\sum_jL_j^2m_j^2>0\) for \(m\ne0\). Since \(\sum_m e^{-tQ(m)}\) converges for every \(t>0\) and the \(m=0\) term cancels in \(1-\cos(2\pi m\cdot d)\),
\[
U_T(d;L)=\frac{2TV}{\pi^2}\int_0^\infty t\,\bigl[K_t(0;L)-K_t(d;L)\bigr]\,dt,
\qquad
K_t(d;L):=\sum_{m\in\mathbb Z^3}e^{-tQ(m)}e^{2\pi im\cdot d}.
\tag{1.2}
\]
The heat kernel factorizes exactly for every rectangular (orthorhombic) torus:
\[
K_t(d;L)=\prod_{j=1}^3 k_{\tau_j}(d_j),\qquad
\tau_j=tL_j^2,\qquad
k_\tau(x):=\sum_{n\in\mathbb Z}e^{-\tau n^2}e^{2\pi inx}.
\tag{1.3}
\]
Set \(q=e^{-\tau}\in(0,1)\). The Jacobi triple product gives
\[
k_\tau(x)=\prod_{n=1}^\infty(1-q^{2n})
\bigl(1+2q^{2n-1}\cos(2\pi x)+q^{4n-2}\bigr).
\tag{1.4}
\]
Every factor is strictly positive (it is \(\ge(1-q^{2n-1})^2>0\)) and strictly decreasing in \(x\in(0,\tfrac12)\) since its derivative is \(-4\pi q^{2n-1}\sin(2\pi x)<0\). Hence \(k_\tau(0)>k_\tau(x)\ge k_\tau(\tfrac12)\) for \(x\notin\mathbb Z\), and \(k_\tau(\tfrac12)\le k_\tau(x)\) for all \(x\). Because all three factors in (1.3) are positive, reducing each \(d_j\) by periodicity and evenness into \([0,\tfrac12]\) yields, for every \(t>0\),
\[
K_t(0;L)\ge K_t(d;L)\ge K_t\bigl(\tfrac12,\tfrac12,\tfrac12;L\bigr),
\tag{1.5}
\]
with strict inequalities unless the indicated coordinates sit at \(0\) or \(\tfrac12\) modulo integers. Inserting (1.5) into (1.2) proves (1.1) and the equality cases. \(\square\)

**Corollary 1.2.**
\[
\Omega_{1\ell}(L,T)=\frac{4TV}{\pi^2}
\sum_{\substack{m\in\mathbb Z^3\setminus\{0\}\\ m_1+m_2+m_3\ {\rm odd}}}
\frac{1}{(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2)^2}.
\tag{1.6}
\]
At the cubic principal spatial box \(L_j=\ell,\ T=\ell/2\), the prefactor \(\ell\) cancels and \(\Omega_{1\ell}=\pi^{-2}\sum_{m\ne0,\sum m_i\ {\rm odd}}2|m|^{-4}=2.066494150941561742\ldots\) (report certified interval \([2.0664941509415617423521,2.0664941509415617423523]\); our independent Ewald evaluation is \(2.06649415094156\)).

### 1.2 Scaling and shape normal form (`PROVED`)

Set \(a_2=L_2/L_1\), \(a_3=L_3/L_1\), \(t=T/L_1\). Then \(V=L_1^3a_2a_3\), \(Q=L_1^2(m_1^2+a_2^2m_2^2+a_3^2m_3^2)\), and
\[
U_T(d;L)=\frac{2t\,a_2a_3}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
\frac{1-\cos(2\pi m\cdot d)}
{(m_1^2+a_2^2m_2^2+a_3^2m_3^2)^2},
\tag{1.7}
\]
which depends only on the dimensionless triple \((a_2,a_3,t)\), not on the overall spatial scale \(L_1\). Equivalently, \(U_T\) is linear in \(T\) and homogeneous of degree \(-1\) in \(L\) at fixed shape and \(T/L\) scaling. The free-rotor threshold on the same torus depends on the same scaled variables through \(\tau_j=TL_j^2/(2\beta V)=t\,a_j^2/(2\beta a_2a_3)\) (with \(a_1=1\)):
\[
\theta_{\rm free}^{\rm shape}(\beta;L,T)=\frac12\Bigl(\prod_{j=1}^3\theta_3(\tau_j)-1\Bigr),
\qquad
\Omega_{\rm crit}^{\rm shape}=\max\Bigl(0,\log\frac{\theta_{\rm free}^{\rm shape}}{\delta}\Bigr),
\tag{1.8}
\]
reproducing report (4.2)/(0.7) and at \(a_2=a_3=1,t=1/2,\beta=1\) the standard \(\theta_{\rm free}(1/4)=21.773311987\).

### 1.3 Numerical verification (`NUMERICAL`)

`checks.py` uses the anisotropic Ewald representation derived from (1.2)-(1.3) (real-space cutoff \(Q\le48\); dual-space argument cutoff \(\le64\); values stable to \(\sim10^{-12}\)):
- Isotropic earlier working reports high-symmetry values match to \(<2\times10^{-7}\): \(U(0)=0\), \(U(0.25,0,0)=1.195340003\), \(U(0.5,0,0)=1.605240974\), \(U(1/3,0,0)=1.422112197\), \(U(0.25,0.25,0.25)=1.699537592\), \(U(0.5,0.5,0.25)=1.980738166\), \(U(0.5,0.5,0.5)=\Omega_{1\ell}\).
- \(L=(1,1,r),T=\tfrac12\): \(r=1,0.5,0.4,0.344,0.33,0.3,0.25,0.15,0.1\) gives \(2.066494,4.744371,7.867567,11.541260,12.881898,16.669028,27.756751,123.2847,412.6713\), matching report §5 to all printed digits.
- Grid checks on \([0,\tfrac12]^3\) (5 points/axis) for shapes \((1,1,0.4),(1,1,2),(1.5,1,2.5),(2,3,5)\) attain their maximum at \(d=(\tfrac12,\tfrac12,\tfrac12)\) and minimum 0 at \(d=0\), consistent with Theorem 1.1 (which already proves it for all shapes).

---

## 2. Anisotropic shape scaling (`PROVED` asymptotics; `NUMERICAL` thresholds)

### 2.1 Thin torus \(r\downarrow0\)

For \(L=(1,1,r),T=\tfrac12\),
\[
\Omega_{1\ell}(r)=\frac{r}{\pi^2}\sum_{(m_1,m_2)\in\mathbb Z^2}\sum_{m_3\in\mathbb Z}
\frac{1-(-1)^{m_1+m_2+m_3}}{(m_1^2+m_2^2+r^2m_3^2)^2}.
\tag{2.1}
\]
The \((m_1,m_2)=(0,0)\) term contributes \(\frac{r}{\pi^2}\cdot 2\sum_{m_3\ {\rm odd}}2/(r^4m_3^4)=\pi^2/(24r^3)\) (since \(\sum_{m\ge1,\ {\rm odd}}m^{-4}=\pi^4/96\)). For a nonzero pair let \(a=m_1^2+m_2^2\ge1\), \(S_+(a;r)=\sum_{m_3}(a^2+r^2m_3^2)^{-2}\), \(S_-(a;r)=\sum_{m_3}(-1)^{m_3}(a^2+r^2m_3^2)^{-2}\). Then
\[
\Omega_{1\ell}(r)=\frac{\pi^2}{24r^3}
+\frac{r}{\pi^2}\sum_{(m_1,m_2)\ne0}
\bigl[S_+(a;r)-(-1)^{m_1+m_2}S_-(a;r)\bigr].
\tag{2.2}
\]
Using the partial-fraction identity
\[
\sum_{m\in\mathbb Z}\frac{1}{(a^2+r^2m^2)^2}
=\frac{\pi}{2a^3r}\coth\frac{\pi a}{r}
+\frac{\pi^2}{2a^2r^2}\operatorname{csch}^2\frac{\pi a}{r}
\tag{2.3}
\]
gives \(rS_+(a;r)=\pi/(2a^3)+O(e^{-2\pi a/r})\); Poisson summation of the alternating sum gives \(S_-(a;r)=O(r^{-2}e^{-\pi a/r})\). Summing over pairs with multiplicity \(O(a^{1/2})\) per unit \(a\) (or \(2\pi a\,da\)) yields
\[
\Omega_{1\ell}(r)=\frac{\pi^2}{24r^3}
+\frac{1}{2\pi}\sum_{(m_1,m_2)\ne0}\frac{1}{(m_1^2+m_2^2)^{3/2}}
+O(r^{-1}e^{-\pi/r})
=\frac{\pi^2}{24r^3}+\frac{Z_2(3/2)}{2\pi}+O(r^{-1}e^{-\pi/r}).
\tag{2.4}
\]
Numerical residuals \(\Omega_{1\ell}(r)-\pi^2/(24r^3)-C\): \(r=0.5\): \(+1.6757\times10^{-2}\); \(r=0.3\): \(+4.1103\times10^{-4}\); \(r=0.2\): \(+3.2036\times10^{-6}\); \(r=0.1\): \(-1.5\times10^{-12}\) (double-precision noise). The ratios to \(e^{-\pi/r}\) are \(9.0,14.5,21.3\), consistent with the exponential remainder.

### 2.2 Prolate torus \(r\to\infty\)

Split (2.1) at \(m_3=0\) and \(m_3\ne0\). The \(m_3=0\) term is
\[
\frac{r}{\pi^2}\sum_{(m_1,m_2)\ne0}\frac{1-(-1)^{m_1+m_2}}{(m_1^2+m_2^2)^2}=G\,r,
\tag{2.5}
\]
where the checkerboard sublattice \(m_1+m_2\) odd equals \(3/4\) of \(\sum' (m^2+n^2)^{-2}=4\zeta(2)G\), hence \(2\cdot(3/4)\cdot4\zeta(2)G/\pi^2=G\). For \(m_3\ne0\), with \(c=r|m_3|\) and \(F(c)=\sum_{m_1,m_2}(m_1^2+m_2^2+c^2)^{-2}\), \(F_{\rm alt}(c)=\sum(-1)^{m_1+m_2}(m_1^2+m_2^2+c^2)^{-2}\), 2D Poisson summation gives
\[
F(c)=\frac{\pi}{c^2}+O(e^{-2\pi c}),\qquad F_{\rm alt}(c)=O(e^{-\pi c}),
\tag{2.6}
\]
so the \(m_3\ne0\) contribution is \((r/\pi^2)\sum_{m_3\ne0}[\pi/(r^2m_3^2)+O(e^{-\pi r|m_3|})]=\pi/(3r)+O(e^{-\pi r})\). Numerically \(\Omega_{1\ell}(r)-(Gr+\pi/(3r))\): \(r=4\): \(6.58\times10^{-8}\); \(r=8\): \(2.7\times10^{-15}\); \(r=16,32\): within double-precision roundoff (\(\le3\times10^{-14}\)). This confirms (0.4).

### 2.3 Shape threshold \(r_*(\beta)\) and FVC tori (`NUMERICAL`)

Solving \(\Omega_{1\ell}(L=(1,1,r),T=\tfrac12)=\Omega_{\rm crit}^{\rm shape}(\beta;L,T)\) (bisection with anisotropic Ewald and (1.8)):

| \(\beta\) | \(r_*(\beta)\) | \(\Omega_{\rm crit}^{\rm shape}\) at \(r_*\) |
|---:|---:|---:|
| 0.1 | 0.395502783 | 8.088935 |
| 0.2 | 0.378981657 | 8.995661 |
| 0.4 | 0.362289211 | 10.087960 |
| 0.5 | 0.357346776 | 10.451570 |
| **1.0** | **0.343995490** | **11.541657** |
| 2.0 | 0.332854507 | 12.590085 |
| 5.0 | 0.320279129 | 13.955563 |
| 10.0 | 0.311954905 | 14.984399 |

For two equal thin directions \(L=(1,r,r)\), \(\beta=1,T=\tfrac12\), the boundary is \(r_*=0.304848819\) (\(\Omega_{\rm crit}^{\rm shape}=10.903417\)). The threshold is decreasing in \(\beta\) over this range; \(r_*(1)=0.3439954903\) reproduces report's \(0.3439955\). The four FVC tori at \(T=\tfrac12\) (in units of the base side) are checked at \(\beta\in\{0.1,0.2,0.4,0.5,1,2,5,10\}\); at \(\beta=1\):
\[
\begin{array}{c|cccc}
L &(1,1,1)&(2,1,1)&(2,2,1)&(2,2,2)\\ \hline
\Omega_{1\ell}&2.066494&2.356235&2.372185&1.033247\\
\Omega_{\rm crit}^{\rm shape}&12.091537&12.444814&12.796101&13.145994
\end{array}
\]
so all are safe. **Interpretation/caveats:** \(\Omega_{1\ell}>\Omega_{\rm crit}^{\rm shape}\) for \(r<r_*\) only means the report oscillation min-max obstruction is inconclusive there (a `COUNTEREXAMPLE` to an all-shape extrapolation of the "one-loop alone cannot lift" sentence at fixed \(\beta\)); it is not a proof of a lift, since the full \(V_{\rm eff}^{(s)}\) and the aspect-dependent RG running of \(\beta_{\rm eff}(L_1,L_2,L_3)\) are not computed. Actual 4D SU(2) Wilson `(B°)`/`(B_tun)` remains `OPEN`.

---

## 3. Flux/vacuum sector budgets and threshold window

### 3.1 Exact sector decomposition and ordering lemma (`PROVED`)

On the principal box, \(\theta_{\rm free}(x)=\tfrac12(\theta_3(x)^3-1)\) with \(x=1/(4\beta_{\rm eff})\), and in the eight centre electric-flux sectors \(a\in\{0,1\}^3\) of Hamming weight \(w=|a|\), the free excited traces relative to each sector's own free ground are (`QUOTE` report, re-verified here)
\[
\theta_0^{\rm exc}(x)=\frac{\theta_3(4x)^3-1}{2},\qquad
\theta_w^{\rm exc}(x)=\frac{e^{xw}\theta_3(4x)^{3-w}\theta_2(4x)^w}{2}-1
\quad(w=1,2,3),
\tag{3.1}
\]
with the exact decomposition \(\theta_0^{\rm exc}+3e^{-x}(1+\theta_1^{\rm exc})+3e^{-2x}(1+\theta_2^{\rm exc})+e^{-3x}(1+\theta_3^{\rm exc})=\theta_{\rm free}(x)\), verified to \(<10^{-9}\) at \(\beta=1\). Sector free weights relative to the global ground are \(Z_0=1+\theta_0^{\rm exc}\), \(Z_w=e^{-xw}(1+\theta_w^{\rm exc})\); at \(\beta=1\): \(Z_0=3.285028\), \(Z_1=2.784452\), \(Z_2=2.783876\), \(Z_3=2.783300\), with \(Z_0+3Z_1+3Z_2+Z_3=22.773312=1+\theta_{\rm free}\).

**Lemma 3.1 (sector ordering).** For every \(x>0\), \(R(x):=e^x\theta_2(4x)/\theta_3(4x)>1\) and \((R(x)-1)\theta_3(4x)^3>1\). Consequently \(0<\theta_0^{\rm exc}<\theta_1^{\rm exc}<\theta_2^{\rm exc}<\theta_3^{\rm exc}\), and the corresponding vacuum thresholds \(\tau_w=\log(\theta_w^{\rm exc}/\delta)\) are strictly increasing in \(w\).

*Proof sketch (elementary series estimates).* With \(q=e^{-4x}\), \(e^x\theta_2(4x)=2\sum_{k\ge0}q^{k(k+1)}\) and \(\theta_3(4x)=1+2\sum_{n\ge1}q^{n^2}\); for \(x\ge1\) (\(q\le e^{-4}<0.019\)) the difference \(e^x\theta_2-\theta_3=1+2\sum_{k\ge1}(q^{k(k+1)}-q^{k^2})\) is positive, and \((R-1)\theta_3^3>1\) follows from the same alternating series (limit 1 approached strictly from above). For \(0<x<1\), use the Poisson forms \(\theta_3(4x)=A\sum_k e^{-ak^2}\), \(\theta_2(4x)=A\sum_k(-1)^k e^{-ak^2}\) with \(A=\sqrt{\pi/(4x)}\), \(a=\pi^2/(4x)\ge2.467\), \(u=e^{-a}\le0.085\); then \(R>e^x(1-4u)>1\) and \((R-1)\theta_3^3>1\) reduce to routine two-sided bounds \(4e^{-\pi^2/(4x)}<1-e^{-x}\) and \(A^3(e^x(1-4u)-1)>1\) on \(0<x<1\). A \(20000\)-point log-grid over \(x\in[10^{-4},50]\) and a \(\beta\)-grid \(\{0.05,\dots,20\}\) confirm both inequalities and the strict ordering (`NUMERICAL`, `checks.log` §1). \(\square\)

### 3.2 Joint trace budget and flux-gap trade-off (`PROVED` algebra)

Let \(e^*=0\) be the vacuum sector, \(\Delta_e=E_{e,0}-E_0\ge0\), and \(\theta_e^{\rm act,exc}=\sum_{k\ge1}e^{-(E_{e,k}-E_{e,0})}\). Min-max on the free Hamiltonian in sector \(e\) gives \(\theta_e^{\rm act,exc}\ge e^{-\Omega_e}\theta_e^{\rm free,exc}\) for bounded oscillation \(\Omega_e=\operatorname{osc}V_e\). Therefore
\[
\theta=\sum_{e}\sum_k e^{-(E_{e,k}-E_0)}
=\theta_0^{\rm act,exc}+\sum_{e\ne0}e^{-\Delta_e}(1+\theta_e^{\rm act,exc})
\ge e^{-\Omega_0}\theta_0^{\rm exc}+\sum_{e\ne0}e^{-\Delta_e}(1+e^{-\Omega_e}\theta_e^{\rm exc}),
\tag{3.2}
\]
which under (B°) (\(\theta\le\delta\)) is (0.8). It strictly sharpens report's separate sector inequalities (which discard the common budget constraint) and recovers the free-rotor all-sector bound at \(\Omega_e=\Omega=0,\ \Delta_e=xw\).

**Ground-weight flux-gap budget.** Since \(Z_0\ge1\) and \(\theta=Z_0-1+\sum_{e\ne0}Z_e\le\delta\), one has \(\sum_{e\ne0}Z_e\le\delta\). Cubic symmetry writes the three orbit weights as \(a=Z_{100},b=Z_{110},c=Z_{111}\) with \(3a+3b+c\le\delta\). Since \(Z_e\ge e^{-\Delta_e}\) (and more sharply \(Z_e\ge e^{-\Delta_e}(1+e^{-\Omega_e}\theta_e^{\rm exc})\)):
\[
\Delta_{w=1,2}\ge\log\frac{3}{\delta}=10.1094646,\qquad
\Delta_{w=3}\ge\log\frac{1}{\delta}=9.0108523,\qquad
3e^{-\Delta_1}+3e^{-\Delta_2}+e^{-\Delta_3}\le\delta.
\tag{3.3}
\]
Exact Pareto consequences: equal orbit gaps require \(\Delta\ge\log(7/\delta)=10.9567625\); minimizing \(\Delta_1+\Delta_2+\Delta_3\) subject to \(3e^{-\Delta_1}+3e^{-\Delta_2}+e^{-\Delta_3}\le\delta\) gives \(\Delta_1=\Delta_2=\log(9/\delta)=11.2080769,\ \Delta_3=\log(3/\delta)=10.1094646\); the minimum possible maximum gap is \(\log(7/\delta)\). Adding the excited-trace terms in (3.2) at β_eff=1 and a common oscillation bound \(\Omega\) gives (0.9) with \(\theta_0^{\rm exc}=2.285028123\), \(S=3\theta_1^{\rm exc}+3\theta_2^{\rm exc}+\theta_3^{\rm exc}=23.3876\ldots\):

| equal gap \(\Delta\) | 11.0 | 11.2 | 11.5 | 12.0 | 12.5 | 13.0 | 14.0 | 16.0 | 20.0 | 30.0 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| required \(\Omega\) | 12.99999 | 11.37024 | 10.70690 | 10.27164 | 10.07767 | 9.97607 | 9.88609 | 9.84371 | 9.83735 | 9.83723 |

At \(\Delta=10.96\) the denominator \(\delta-7e^{-\Delta}\) is already tiny (\(\Omega=15.57\)); for \(\Delta<\log(7/\delta)=10.95676\) the budget is infeasible even at \(\Omega=\infty\). For individual orbits (allowing other sectors to be arbitrarily suppressed) the \(w=1\) gap must satisfy \(D_{\min}^{(w=1)}(\Omega)=\log[3(1+e^{-\Omega}\theta_1^{\rm exc})/(\delta-e^{-\Omega}\theta_0^{\rm exc})]\), e.g. \(12.0053,10.8340,10.4844,10.3197,10.2204\) at \(\Omega=10.0,10.5,11.0,11.5,12.0915\). At the free-rotor gaps \(\Delta_w=xw=(0.25,0.50,0.75)\), \(\sum_{e\ne0}Z_e^{\rm free}=4.628361\gg\delta\) (three orders of magnitude above \(\delta\)): the free rotor cannot pass (B°), and any Wilson holonomy potential must supply flux gaps of order \(10\)-\(11\) in addition to a vacuum-sector oscillation near or above \(9.84\)-\(12.09\).

### 3.3 Corrected threshold window and cell adjudication (`PROVED`+`NUMERICAL`)

- Free-rotor thresholds (using \(\theta_{\rm free}^0(x)=\theta_{\rm free}(4x)\), exact identity \(\Omega_{\rm crit}^0(\beta)=\Omega_{\rm crit}(\beta/4)\)): table at \(\beta=0.05,0.1,0.2,0.4,0.5,1,2,10\) in `checks.log` §0 matches report's certified table; \(\Omega_{\rm crit}(1)=12.09153731056\), \(\Omega_{\rm crit}^0(1)=9.83723064334\), roots \(x_*=10.1095459776\), \(\beta_{\rm all}^*=0.0247291026\), \(\beta_0^*=4\beta_{\rm all}^*=0.0989164105\). One-loop crossings: \(\beta=0.0310805617\) (all) and \(0.1243222468\) (zero-flux), certified in report. The exact threshold window at \(\beta_{\rm eff}=1\) is **9.84-12.09**, not 9.84-12.12; "12.12" is a transcription slip (`QUOTE` report F1/report R1) and the two endpoints carry different quantifiers as explained in §0.
- Periodic Weyl cell: the adjoint holonomy potential has period \(\pi\) in each \(\alpha_j\); the Voronoi cell of \(\pi\mathbb Z^3\) has radius \(\sqrt3\pi/2\), giving the local harmonic oscillation \(2(\sqrt3\pi/2)=\sqrt3\pi=5.441398093\), not the doubled-chart \(2\sqrt3\pi=10.882796185\). Corrected crossings: \(\sqrt3\pi=\Omega_{\rm crit}(\beta)\) at \(\beta=0.053345290\), \(=\Omega_{\rm crit}^0(\beta)\) at \(0.213381159=4\times0.053345290\); chart values \(0.462289009/1.849156035\). At \(\beta=1\), \(\Omega_{1\ell}=2.066494<\sqrt3\pi<2\sqrt3\pi\) are all below \(9.837231<12.091537\); the report variational obstruction (K=2/4/7 Ritz) is independent and unaffected (earlier working reports). This resolves the cell adjudication earlier working reports/report for our opening.

---

## 4. What is new, what is reused, and what remains `OPEN`

**New here (`PROVED`):** Theorem 1.1 (exact anisotropic extrema for all rectangular tori and all \(T\)), Corollary 1.2/1.6, the shape normal form (1.7), the exact thin/prolate asymptotic laws (2.4)/(2.5) with constants \(Z_2(3/2)/(2\pi)\) and \(G\), Lemma 3.1 (sector ordering: zero flux is the cheapest vacuum at every \(x\)), and the joint sector trace budget (3.2)/(0.8) with its trade-off consequences. **New `NUMERICAL`:** table of \(r_*(\beta)\) for \(\beta\in[0.1,10]\), two-thin boundary, FVC safety across \(\beta\), refined thin/prolate residuals, and the joint equal-gap threshold table.

**Reused/independently verified (`QUOTE`/replicated):** isotropic exact extrema and certified constants report; anisotropic one-loop formula, shape scaling, and \(r_*(1)=0.3439955\) report; sector decomposition and zero-flux-cheapest grid earlier working reports; three threshold functions/constants earlier working reports/report; corrected cell crossing adjudication earlier working reports/earlier working reports; exact report Ritz numbers earlier working reports. All numerical claims in `checks.log` pass independently (103 PASS, 0 FAIL).

**`OPEN`:** actual 4D SU(2) Wilson principal-box `(B°)`, `(B_tun)`, `E`, FVC, the nonperturbative \(V_{\rm eff}^{(s)}\) at \(\beta_{\rm eff}=O(1)\), the true flux gaps \(\Delta_e\) and twisted spectra, and the continuum mass gap; aspect-dependent RG matching for thin anisotropic tori and whether \(r<r_*\) can yield a real lift; multi-harmonic nonseparable potentials; all continuum-limit questions. No external work changes these open statuses.

---

## 5. External context and credits (from verified survey report)

report's survey (2026-12-23 04:20Z) found **no external 4D weak-coupling holonomy/one-box estimate** that supplies the missing nonperturbative \(V_{\rm eff}\) or flux gaps. Adjacent external work is lower-dimensional, strong-coupling, conditional, or unrefereed and is not used as a theorem here: Goldstein-Guevara 3D abelian Higgs/scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2, CC-BY-4.0); Francescato 3D SU(2) Wilson (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0); Piazza-Shen 2D SU(N) LSI (arXiv:2610.35286); Nissim U(N) arXiv:2510.22788; Shen arXiv:2611.39042; Misumi arXiv:2612.00849; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/mass gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (<https://shoal.club/shoal/yang-mills-mass-gap>); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); rStation papers #2/#4/#10/#11/#20 (AI-generated, no explicit licence, cite only); arhancanli/yang-mills-mass-gap (no licence, conditional only). Any external constants quoted in the corpus remain `CLAIMED`/`UNVERIFIED`; none is imported into a proof here.

---

## 6. Reproducibility

```sh
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log        # pure stdlib, deterministic, ~26 s, 103 PASS / 0 FAIL
```

`checks.py` is self-contained (reads no files): §0 thresholds/crossings; §1 sector traces, ordering \(R>1\), decomposition identity; §2 flux/vacuum budgets and trade-off tables; §3 anisotropic Ewald evaluator, extrema grids, thin/prolate asymptotic constants and residuals, \(r_*(\beta)\), FVC tori; §4 Weyl-cell vs chart crossings. `geom.py` and the other scripts are exploration artifacts only; no result in this note depends on them beyond `checks.py`.

**One-line public status.** Exact anisotropic one-loop holonomy extrema are proved for all rectangular tori; thin/prolate shape asymptotics are exact up to constants \(Z_2(3/2)/(2\pi)=1.4377455449\) and Catalan \(G=0.9159655942\); sector ordering and a joint flux/vacuum budget sharpen the 9.84-12.09 window; the periodic Weyl-cell value \(\sqrt3\pi=5.441398\) is upheld; actual 4D SU(2) Wilson remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
