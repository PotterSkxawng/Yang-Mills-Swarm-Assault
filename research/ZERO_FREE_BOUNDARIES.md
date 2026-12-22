# Sharpened zero-free strip and disc, source-covariance constants, and block-map Jacobian audit

**Date:** 2026-12-22

**Labels (strict):** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All new claims are finite-torus algebra/analysis or explicit toys; **no actual-Wilson 4D breakthrough claim is made**.

---

## 0. Verdict at a glance

1. **Zero-free disc correction (`PROVED`, sharp in the positive-measure class).** For a finite 4D torus with \(P_\Lambda\) plaquettes and Wilson energy \(E\in[-P_\Lambda,P_\Lambda]\), the existing positivity argument actually gives a **full horizontal zero-free strip** \(\mathbb R+i(-\pi/(2P_\Lambda),\pi/(2P_\Lambda))\), which contains the disc \(|\beta|<\pi/(2P_\Lambda)\). Thus the earlier reported “elementary disc” \(|\beta|<\log 2/(2P_\Lambda)\) in `ZEROS` and `E_ANALYTIC` is valid but weaker than the strip: the disc is at least **`π/(2P)`, larger by `π/log 2 = 4.532360`**. This is sharp for arbitrary symmetric probability measures on \([-P,P]\): \(\frac12(\delta_P+\delta_{-P})\) gives \(Z=\cosh(P\beta)\) with zeros at \(\pm i\pi/(2P)\). The transport-width tables improve at most by this factor; all ratios to \(\delta^*=0.583568\) remain \(\ge 570\) at \(n=2\), so no qualitative conclusion changes (`PROVED`).

2. **Sharp source-covariance (Herglotz/Carathéodory) constants (`PROVED`).** If \(F\) is holomorphic on the polydisc \(|h_j|<r_j\), \(F(0)\) real, and \(\operatorname{Re}(F(h)-F(0))\le M\), then for every multi-index \(\alpha\ne0\)
   \[
   |\partial^\alpha F(0)|\le \frac{2M\,\alpha!}{r^\alpha},\qquad \alpha!:=\prod_j\alpha_j!,
   \tag{0.1}
   \]
   In particular \(|\partial_j F(0)|\le 2M/r_j\), **mixed** \(|\partial_j\partial_k F(0)|\le 2M/(r_jr_k)\) for \(j\ne k\), and diagonal \(|\partial_j^2 F(0)|\le 4M/r_j^2\). All constants are sharp: \(H(z,w)=(1+zw)/(1-zw)\) has \(\operatorname{Re}H>0\), and \(G=1-H\) attains \(|G_{zw}(0)|=2\); \(H(z)=(1+z)/(1-z)\) gives \(|G_{zz}(0)|=4\). This sharpens the mixed second-derivative constant of `ZEROS` §5.3 from \(4M/(r_jr_k)\) to \(2M/(r_jr_k)\); the conditional application to actual Wilson BL remains `OPEN`. For bounded sources (\(|\phi_j|\le B_j\)) the source partition function has the exact zero-free tube \(\sum_j B_j|\operatorname{Im}h_j|<\pi/2\) (`PROVED`); this does not supply a uniform small covariance bound at weak coupling.

3. **A β-dependent zero-free transfer toy obstructing B° (`PROVED` toy/`COUNTEREXAMPLE` to zero-free-only implications).** Take
   \[
   T(\beta)=\begin{pmatrix}(1+r(\beta))/2 & (1-r(\beta))/2\\ (1-r(\beta))/2 & (1+r(\beta))/2\end{pmatrix},\qquad
   r(\beta)=e^{-a e^{-\beta}},\quad a>0,
   \]
   so \(T\) is symmetric nonnegative primitive for real \(\beta\), holomorphic/entire in \(\beta\), and \(Z_N(\beta)=\operatorname{Tr}T(\beta)^N=1+e^{-aN e^{-\beta}}\). Its zeros are **exactly**
   \[
   \operatorname{Im}\beta=\pm\frac{\pi}{2},\qquad
   \operatorname{Re}\beta=\log\frac{aN}{(2m+1)\pi}\quad(m\ge0),
   \tag{0.2}
   \]
   so \(Z_N\) is entire and zero-free in the maximal strip \(|\operatorname{Im}\beta|<\pi/2\) for every \(N\), with uniform complex-β spectral gap on every compact substrip (matching `ZERO_FREE_GAP_LEMMA`). Yet along the tuning \(\beta_N=\log N\),
   \[
   X_N=\log Z_N(\beta_N)\equiv\log(1+e^{-a})>\frac1{8192}
   \quad\text{whenever }a<\log\frac1{e^{1/8192}-1}=9.010852\ldots .
   \tag{0.3}
   \]
   At \(a=1\), \(X_N=\log(1+e^{-1})=0.3132617\approx 2566/8192\) for every \(N\). Thus even a β-dependent, reflection-positive/Perron, maximally wide zero-free strip plus compact-strip spectral gap does not imply B°: the quantitative gap relative to the volume/tuning is the missing datum. This is a toy counterexample only, not actual Wilson.

4. **Exact block-map Jacobian audit and anisotropic extension (`PROVED` isotropic audit; new exact anisotropic formula).** The straight-path isotropic identities of `RG_JACOBIAN` were independently rechecked in exact `Q(i,√2,√3)` arithmetic: \(T_KP_fT_K^\dagger=L I-c_K\lambda_c\lambda_c^\dagger\), \(M|_{V_K}=LI\), \(\det(M|_{V_K})=L^3\) for all tested \(L=2,3,4,N=2\) and \(L=2,N=3\) orbits, \(M|_V=L^3\), \(M_0=LI_4\) at \(K=0\), and \(\sum_s\operatorname{Ad}_{P_s}\operatorname{Ad}_{P_s}^T=LI\) for 24 random rational noncommuting SU(2) backgrounds. **New:** for anisotropic block factors \(L_\mu\),
   \[
   T_KT_K^\dagger=\operatorname{diag}(L_0,L_1,L_2,L_3),\qquad
   \det\nolimits_{V_K}(M)=\bigl(\prod_\mu L_\mu\bigr)\frac{\lambda_c^\dagger A^{-1}\lambda_c}{\lambda_c^\dagger\lambda_c},
   \quad A=\operatorname{diag}(L_\mu),
   \tag{0.4}
   \]
   so the scalar \(LI\) and constant \(L^3\) per sector are **isotropic only**; \(\det(V_K)\) becomes momentum-direction dependent. Exact test \(L=(2,3,2,3),N=2\): Gram diag \((2,3,2,3)\), axial \(K=(\pi,0,0,0)\) determinant \(18=3\cdot2\cdot3\) (not scalar). The “physical Jacobian” \(L^{(9N^4+3)/2}\) is a coarea/Gram determinant on the coarse transverse physical subspace, **not** the probability Jacobian of \(Q_*\): product Haar pushes to product Haar exactly, so the change-of-variables Radon-Nikodym factor is 1 and there is zero background-dependent Jacobian anomaly (`PROVED`). This does not alter the exact finite-torus Gaussian Hessian/coherent-mode results of `RG_JACOBIAN`, nor any actual-Wilson/H2/B° status.

5. **No breakthrough and no status upgrade.** Actual 4D Wilson zero-free strip \(>\delta^*\), source-polydisc covariance for BL, \(c_g\), \(B^\circ\), H2, and the mass gap remain `OPEN`; known strips still fail by hundreds to \(10^{13}\) in the table, and the exact 2D SU(2) pinching theorem remains the obstruction to positivity-only uniform strips across tuning. No breakthrough result is claimed.

---

## 1. Zero-free strip/disc correction and sharpness

### 1.1 Positivity gives the full strip (and a larger disc) - `PROVED`

Let \(\Lambda\) be a finite 4D torus with \(P=P_\Lambda\) plaquettes and Wilson energy \(E(U)\in[-P,P]\), \(Z_\Lambda(\beta)=\int e^{\beta E(U)}\,dU\) after factoring a nonzero exponential (zeros unchanged). For \(\beta=x+iy\), \(x,y\in\mathbb R\),
\[
\Re Z_\Lambda(x+iy)=\int e^{xE(U)}\cos\bigl(yE(U)\bigr)\,dU>0
\qquad\text{if }|y|<\frac{\pi}{2P},
\tag{1.1}
\]
because \(e^{xE(U)}>0\) and \(|yE(U)|\le |y|P<\pi/2\) so \(\cos(yE(U))>0\) for every configuration. Hence \(Z_\Lambda\ne0\) on the **whole strip** \(|\Im\beta|<\pi/(2P)\) for all real parts \(x\), and in particular on the disc
\[
|\beta|<\frac{\pi}{2P}.
\tag{1.2}
\]
This contains the previously quoted elementary disc \(|\beta|<\log 2/(2P)\) of `ZEROS` Lemma 1.1 and `E_ANALYTIC` Lemma 2.1(4), improving its radius by \(\pi/\log 2=4.532360\ldots\). The prior disc bound was valid (via \(|e^{\beta E}-1|\)) but strictly weaker than the strip already proved in the same lemmas.

### 1.2 Sharpness in the probability-measure class - `PROVED`

For any symmetric probability measure \(\mu\) on \([-P,P]\), \(Z_\mu(\beta)=\int e^{\beta E}d\mu(E)\) is zero-free on \(|\Im\beta|<\pi/(2P)\) by (1.1). The symmetric endpoint measure \(\mu=\frac12(\delta_P+\delta_{-P})\) gives \(Z(\beta)=\cosh(P\beta)\), whose zeros are exactly \(\beta=i\pi(2k+1)/(2P)\); the first zeros at \(\pm i\pi/(2P)\) lie on the boundary. Hence the strip/disc radius \(\pi/(2P)\) is **optimal** in the class of positive measures supported on \([-P,P]\); no support-only argument can improve it.

For actual SU(2) Wilson the measure is not an arbitrary supported measure: for one plaquette \(Z(\beta)=2I_1(\beta)/\beta\) with nearest zeros at \(\pm 3.8317059702\,i\) (zeros of \(J_1\)), far outside \(\pi/2=1.570796\); our check reproduces \(j_{1,1}=3.831705970208\). So (1.2) is sharp in the measure class, not for Wilson. The exact 2D SU(2) Theorem 2.1 of `ZEROS` still shows no volume-uniform positive strip across the character level crossing for Wilson.

### 1.3 Updated transport-width arithmetic (`PROVED` arithmetic)

For \(Z_{2S}\) on the doubled torus with \(P_{2S}=96n^4\), \(n=S/a\):
\[
\delta_{\rm strip}=\delta_{\rm sharp\,disc}=\frac{\pi}{192n^4},\qquad
\delta_{\rm old\,disc}=\frac{\log 2}{192n^4}=\frac{\log2}{\pi}\delta_{\rm strip},
\qquad
\frac{\delta^*}{\delta_{\rm strip}}=\frac{352}{\pi^2}n^4,
\quad \delta^*=\frac{11}{6\pi}.
\]
Here \(\delta^*=0.583568124670\ldots\) is the conformal transport threshold of `E_ANALYTIC` Cor. 3.2 / `ZEROS` §4.2. Table (vs `ZEROS` `transport_widths.csv`, whose strip column is unchanged; only its old disc column improves by 4.532):

| \(n\) | \(\pi/(192n^4)\) | old \(\log2/(192n^4)\) | \(\delta^*/\text{new}\) | \(\delta^*/\text{old}\) |
|---:|---:|---:|---:|---:|
| 2 | \(1.022654\times10^{-3}\) | \(2.256338\times10^{-4}\) | \(570.65\) | \(2586.3\) |
| 4 | \(6.391587\times10^{-5}\) | \(1.410212\times10^{-5}\) | \(9130.4\) | \(41380\) |
| 16 | \(2.496714\times10^{-7}\) | \(5.508639\times10^{-8}\) | \(2.337\times10^{6}\) | \(1.059\times10^{7}\) |
| 1012 | \(1.560007\times10^{-14}\) | \(3.441931\times10^{-15}\) | \(3.741\times10^{13}\) | \(1.695\times10^{14}\) |

Consequences for the transport route are exactly as in `ZEROS`/`E_ANALYTIC` (no closure): the rigorous strip \(\pi/(192n^4)\) is smaller than \(\delta^*\) by \(570\) at \(n=2\) to \(3.7\times10^{13}\) at \(n=1012\), the v4 disc \(0.09\) by \(6.48\times\), and the all-\(G\) disc \(0.0026\) by \(224\times\); even a hypothetical uniform strip of width \(0.09\) would fail. The 2D exact zero wall remains the obstruction to any volume-uniform positivity/reflection-positive strip across tuning.

---

## 2. Sharp source-covariance constants (Herglotz/Carathéodory)

### 2.1 Sharp coefficient lemma on a polydisc - `PROVED`

**Lemma 2.1 (Herglotz coefficients).** Let \(H\) be holomorphic on the unit polydisc \(\mathbb D^d\) with \(\operatorname{Re}H\ge0\), and \(H(z)=\sum_{\alpha\in\mathbb N^d}H_\alpha z^\alpha\). Then for every \(|\alpha|\ge1\),
\[
|H_\alpha|\le 2\operatorname{Re}H_0=2H(0).
\tag{2.1}
\]
**Proof.** For \(0<r<1\), let \(u_r(t)=\operatorname{Re}H(r_1e^{it_1},\ldots,r_de^{it_d})\). Then \(u_r\ge0\) is integrable on \(\mathbb T^d\), with total mean \(\int u_r\,dt/(2\pi)^d=\operatorname{Re}H(0)\), and for \(\alpha\ge0,|\alpha|\ge1\) its Fourier coefficient is
\[
\int_{\mathbb T^d}u_r(t)e^{-i\alpha\cdot t}\frac{dt}{(2\pi)^d}=\frac12 H_\alpha r^\alpha
\]
(because \(\operatorname{Re}H=\tfrac12(H+\overline H)\) and \(\alpha\) has all components nonnegative; the conjugate contributes only negative multi-indices). Hence
\[
\frac12|H_\alpha|\,r^\alpha=\Bigl|\int u_r(t)e^{-i\alpha\cdot t}\frac{dt}{(2\pi)^d}\Bigr|
\le\int u_r(t)\frac{dt}{(2\pi)^d}=\operatorname{Re}H(0).
\]
Letting \(r\uparrow1\) gives (2.1). \(\square\)

**Theorem 2.2 (sharp source-covariance bounds).** Let \(F\) be holomorphic on the polydisc \(|h_j|<r_j\), \(F(0)\) real, and \(\operatorname{Re}(F(h)-F(0))\le M\) there. Then for every \(|\alpha|\ge1\),
\[
|\partial^\alpha F(0)|\le \frac{2M\,\alpha!}{r^\alpha},\qquad \alpha!:=\prod_j\alpha_j!.
\tag{2.2}
\]
In particular for \(j\ne k\),
\[
|\partial_jF(0)|\le\frac{2M}{r_j},\qquad
|\partial_j\partial_kF(0)|\le\frac{2M}{r_jr_k},\qquad
|\partial_j^2F(0)|\le\frac{4M}{r_j^2}.
\tag{2.3}
\]
**Proof.** Put \(G=F-F(0)\). Then \(\operatorname{Re}G\le M\) and \(G(0)=0\). Set \(H=M-G\). Then \(H(0)=M>0\) and \(\operatorname{Re}H\ge0\). Apply Lemma 2.1 to the scaled function \(z\mapsto G(r_1z_1,\ldots,r_dz_d)\): its coefficient of \(z^\alpha\) is \(r^\alpha G_\alpha\), and the coefficients of \(G\) and \(-H\) agree for \(\alpha\ne0\), so \(|G_\alpha|\le2M/r^\alpha\). Since \(\partial^\alpha G(0)=\alpha!G_\alpha\), (2.2)-(2.3) follow. \(\square\)

This sharpens `ZEROS` §5.3 (0.2), which used \(4M/(r_jr_k)\) for all second derivatives: the mixed covariance constant is \(2M/(r_jr_k)\), while the diagonal variance constant \(4M/r_j^2\) remains sharp.

### 2.2 Sharpness constants - `PROVED`

- **Mixed:** \(H(z,w)=(1+zw)/(1-zw)\) has \(\operatorname{Re}H=(1-|zw|^2)/|1-zw|^2>0\) on \(\mathbb D^2\) (since \(|zw|<1\)) and \(H(0)=1\), \(H(z,w)=1+2zw+\cdots\). With \(M=1\), \(G=1-H\) satisfies \(\operatorname{Re}G\le1\), \(G(0)=0\), and \(\partial_z\partial_wG(0)=-2\), so \(|G_{zw}(0)|=2M\). Hence \(2M/(r_zr_w)\) in (2.3) is sharp and the old \(4M\) mixed bound is not.
- **Diagonal:** \(H(z)=(1+z)/(1-z)=1+2z+2z^2+\cdots\), \(G=1-H\); \(\partial_z^2G(0)=-4=-4M\), saturating \(4M/r_z^2\).
- **General multi-index:** \(H(z)= (1+{z}^\alpha)/(1-{z}^\alpha)\) for \(\alpha\in\mathbb N^d\setminus\{0\}\), where \({z}^\alpha\) is the corresponding monomial, is positive-real on \(\mathbb D^d\) (since \(|z^\alpha|<1\)) and yields \(|G_\alpha|=2\), so \(|G_\alpha|\le2M\) and \(|\partial^\alpha G(0)|=2\,\alpha!\) saturate (2.2).

These extremal functions are in the analytic class of the lemma, not claimed to be probability log-MGFs; sharpness is of the conditional analytic bound. For actual Wilson, the missing datum remains a uniform source polydisc with \(M=O(r_jr_k)\) of the scale needed for (BL)/X_avg (as in `ZEROS` §5.3); Gaussian block/fibre models already show source zero-freeness alone cannot give BL.

### 2.3 Source zero-free tube for bounded observables - `PROVED` (elementary)

If a probability measure \(\mu\) on \(\mathbb R^d\) is supported on \(|\phi_j|\le B_j\), then
\[
Z(h)=\int e^{h\cdot\phi}\,d\mu(\phi)
\]
is entire and zero-free in the tube \(\sum_j B_j|\operatorname{Im}h_j|<\pi/2\): for \(h=x+iy\),
\[
\Re Z(x+iy)=\int e^{x\cdot\phi}\cos(y\cdot\phi)\,d\mu(\phi)>0,
\]
since \(|y\cdot\phi|\le\sum_j B_j|y_j|<\pi/2\) and \(\cos>0\), \(e^{x\cdot\phi}>0\). On any closed sub-polydisc \(|h_j|\le r_j\) inside this tube, \(F=\log Z\) obeys (2.2)-(2.3). This is the exact source-strip analogue of §1; it is far from a uniform small-covariance bound or (BL) for Wilson at weak coupling (all such statements remain `OPEN`).

---

## 3. β-dependent zero-free transfer toy obstructing B°

`ZEROS` §4.3 gave a β-independent \(2\times2\) toy \(T=\operatorname{diag}(1,r)\), \(Z_N=1+r^N\), zero-free entire in β yet \(X_{12}>1/8192\) at \(r=0.6\). Here we give a **β-dependent analytic, nonnegative/reflection-positive, Perron-Frobenius** family with a **uniform zero-free strip** (so the spectral converse of `ZERO_FREE_GAP_LEMMA` is genuinely satisfied) and exact zeros, which still fails B° along a log tuning.

### 3.1 Definitions and exact zeros - `PROVED`

Fix \(a>0\) and define for complex \(\beta\)
\[
r(\beta)=e^{-a e^{-\beta}},\qquad
T(\beta)=\begin{pmatrix}\frac{1+r}{2}&\frac{1-r}{2}\\[2pt]\frac{1-r}{2}&\frac{1+r}{2}\end{pmatrix}.
\]
\(r(\beta)\) is entire and nonzero, so \(T\) is entire; its eigenvalues are \(1\) and \(r(\beta)\), hence
\[
Z_N(\beta)=\operatorname{Tr}T(\beta)^N=1+e^{-aN e^{-\beta}}.
\tag{3.1}
\]
Zeros solve \(e^{-aN e^{-\beta}}=-1\), i.e. \(-aN e^{-\beta}=i\pi(2k+1)\), \(k\in\mathbb Z\). Solving gives exactly (0.2):
\[
\beta=\log\frac{aN}{(2m+1)\pi}\pm i\frac{\pi}{2},\qquad m\ge0
\]
(simple zeros). Consequently: (i) \(Z_N\) is entire, (ii) zero-free on the open strip \(|\operatorname{Im}\beta|<\pi/2\) for all \(N\), (iii) the strip is maximal with zeros on both boundary lines, (iv) for real \(\beta\), \(0<r(\beta)<1\) and \(T(\beta)\) is symmetric with strictly positive entries, so it is reflection-positive/Perron and has a strict spectral gap at every real \(\beta\); (v) on any compact substrip \(\{\operatorname{Re}\beta\le B,\,|\operatorname{Im}\beta|\le\pi/2-\varepsilon\}\) and \(\operatorname{Re}\beta\ge A\) (or with \(x\ge A\)),
\[
|r(\beta)|=\exp\!\bigl(-a e^{-x}\cos y\bigr)\le \exp\!\bigl(-a e^{-B}\sin\varepsilon\bigr)<1,
\]
uniform complex-β spectral separation (on compact substrips \(\{\operatorname{Re}\beta\le B,\ |\operatorname{Im}\beta|\le\pi/2-\varepsilon\}\)). By `ZERO_FREE_GAP_LEMMA` Theorem A/Corollary C1 this is exactly the kind of family whose transfer traces are zero-free for all \(N\).

### 3.2 Quantitative failure of B° along \(\beta_N=\log N\) - `COUNTEREXAMPLE` (toy)

B° asks \(X(T)=\log\operatorname{Tr}R^T\le1/8192\) with normalized Perron eigenvalue 1, i.e. here \(X_N=\log(1+r(\beta_N)^N)\). Take the tuning \(\beta_N=\log N\) (for each fixed \(a>0\)); then
\[
r(\beta_N)^N=\exp\bigl(-a N e^{-\log N}\bigr)=e^{-a},\qquad
X_N=\log(1+e^{-a}).
\]
The exact criterion \(X_N\le1/8192\) is \(a\ge a^*:=\log(1/\delta)\) with \(\delta=e^{1/8192}-1\) and \(a^*=9.010852311503\ldots\). At \(a=1\), \(X_N=0.313261687518\), i.e. \(2566.24/8192\), for every \(N\). Even at \(a=9.5\) one has \(X_N<1/8192\), illustrating that the criterion is about the edge/gap scale \(aN\), not zero-freeness.

The mechanism is visible in the compact-strip spectral bound: along \(\beta_N=\log N\), \(\log(1/|r(\beta_N)|)=a/N\to0\), so the gap exponent closes as \(1/N\) and balances \(N\); this is precisely the quantitative rate that B° requires and that zero-freeness/analyticity does not supply. The earlier β-independent toy (`ZEROS` §4.3) is the \(N\)-independent-spectrum extreme; our family is the smooth β-dependent extreme with the maximal uniform zero-free strip.

**Scope.** This is a toy transfer matrix, not actual Wilson/gauge theory and not a contradiction to any actual-Wilson B° claim. It proves that any route from “zero-free strip + fixed-β PF gap + complex spectral separation” to B° must retain a quantitative gap-versus-volume/tuning estimate. That matches `AF_UNIFORM`'s marginal-spectator obstruction and `ZERO_FREE_GAP_LEMMA`'s uniformity warnings.

---

## 4. Exact block-map Jacobian/coarea and anisotropic extension

### 4.1 Isotropic identities independently rechecked - `PROVED`

For the straight-path map \((Q_LU)_{y,\mu}=\prod_{s=0}^{L-1}U_\mu(Ly+s\hat\mu)\) on \(\Lambda_{LN}\to\Lambda_N\), in one colour component and orthonormal Fourier blocks:
\[
T_K=\frac1{L^2}\operatorname{diag}_\mu m_{L,\mu}(p_{n,\mu}),\qquad
T_KP_fT_K^\dagger=L I_4-c_K\lambda_c(K)\lambda_c(K)^\dagger,
\qquad c_K=L^{-4}\sum_n s(p_n)^{-1}.
\tag{4.1}
\]
Our exact `Q(i,√2,√3)` script (`checks.py` §D) independently checked for full K-orbit representatives:
\[
T_KP_fT_K^\dagger=L I-c_K\lambda_c\lambda_c^\dagger,\quad
(T_KP_fT_K^\dagger)|_{V_K}=L I,\quad
\det(M|_{V_K})=L^3\quad(L=2,3,4;\,N=2;\;L=2,N=3),
\tag{4.2}
\]
and \(M_0=T_0P_fT_0^\dagger=LI_4\) at \(K=0\). Exact SU(2) background check in rational quaternions: for 24 random noncommuting paths (\(L=2,3,4\)), \(\sum_{s=0}^{L-1}\operatorname{Ad}_{P_s}\operatorname{Ad}_{P_s}^T=L I_3\), confirming background-independence of the left-trivialized \(DQ DQ^T=L\) per coarse link. Haar chart series \(\log j(\theta)=-\theta^2/3-\theta^4/90-2\theta^6/2835-\cdots\) rederived from first principles (`log((sin θ)/θ)^2`; in \(r=2\theta\): \(-r^2/12-r^4/1440-\cdots\)).

### 4.2 Anisotropic extension and exact counterexample to scalar \(LI\) - `PROVED`

Let \(L_\mu\ge1\) be direction-dependent block sizes, \(V=L_0L_1L_2L_3\), fine periods \(M_\mu=L_\mu N\), and use the normalized Fourier block \(T_K=\operatorname{diag}_\mu\bigl(V^{-1/2}m_{L_\mu,\mu}(p_{n,\mu})\bigr)\) with \(p_{n,\mu}=2\pi(j_\mu+Nn_\mu)/M_\mu\). Parseval/DFT in each direction gives \(\sum_{n_\mu=0}^{L_\mu-1}|m_{L_\mu,\mu}(p_{n,\mu})|^2=L_\mu^2\) for every coarse momentum, hence
\[
T_KT_K^\dagger=\operatorname{diag}(L_0,L_1,L_2,L_3)=:A,\qquad
\det\nolimits_{V_K}(M)=\det\nolimits_{V_K}(A)
=\det A\,\frac{\lambda_c^\dagger A^{-1}\lambda_c}{\lambda_c^\dagger\lambda_c},
\tag{4.3}
\]
for \(K\ne0\) (where \(V_K=\lambda_c^\dagger{}^\perp\) has dimension 3), because the longitudinal fine piece \(T_K(I-P_f)T_K^\dagger=c_K\lambda_c\lambda_c^\dagger\) vanishes on \(V_K\); at \(K=0\), \(\det(A)=V\). Equation (4.3) is the Schur-complement/determinant identity for \(A\) restricted to \(\lambda_c^\perp\).

For isotropic \(L_\mu=L\), (4.3) reduces to \(L^4\cdot(L^{-1}s_c)/s_c=L^3\), recovering (4.2). For \(L=(2,3,2,3)\), \(N=2\) (\(V=36\), exact field supported), our check verifies \(\operatorname{diag}(L)=(2,3,2,3)\) and \(\det(V_K)\) values \(18,15,16,15,15\) for the tested momenta, with exact formula check every time; axial \(K=(\pi,0,0,0)\) has \(\lambda_c=(-2,0,0,0)\) and determinant \(L_1L_2L_3=3\cdot2\cdot3=18\), not a scalar-isotropic value. Thus the scalar \(L I\) and sector-wise \(L^3\) of the isotropic map are special to equal block factors; any anisotropic RG argument must use (4.3), not a constant Jacobian.

### 4.3 Interpretation of `J_phys` - `PROVED` clarification

`RG_JACOBIAN` reports the full \(J_{\rm full}=L^{6N^4}\) and physical \(J_{\rm phys,SU(2)}=L^{(9N^4+3)/2}\). These are determinants of the pullback Gram matrix (coarea factors relative to orthonormal Lie-algebra coordinates) on all coarse links and on the coarse transverse physical subspace; they are not Haar probability Jacobians. Product Haar on fine links pushes forward under \(Q_L\) to product Haar on coarse links, so for every bounded measurable \(f\),
\[
\int f(Q_LU)\,dU_{\rm fine}=\int f(V)\,dV_{\rm coarse},
\tag{4.4}
\]
and the true change-of-variables density (Radon-Nikodym derivative) is identically 1, independent of \(L,N,\beta,U\). Correspondingly, chart factors `j(V)` cancel the Lie-coordinate Gram factors; the exact background-independent chart term of `RG_JACOBIAN` §1.4 remains the only local log-coordinate density. None of this produces a background-dependent one-loop flow, \(c_g\), Hessian correction, H2, or B° inequality; the quadratic constrained Gaussian Hessian/free result of `RG_JACOBIAN`/`CONSTRAINED_ONELOOP` is unchanged.

---

## 5. What this changes / what remains OPEN

| Item | Status | Evidence |
|---|---|---|
| Finite-torus zero-free full strip \(|\Im\beta|<\pi/(2P)\), sharp disc \(|\beta|<\pi/(2P)\), sharpness \(\cosh(P\beta)\) in positive-measure class | `PROVED` | §1, `checks.py` A |
| Updated transport width table: new disc = strip \(\pi/(192n^4)\); factor 4.532 over old `log2` disc | `PROVED` arithmetic | §1.3, `checks_results.json` |
| A width \(>\delta^*\) along 4D tuning, or any closure of S-Z* | `OPEN` | unchanged; 2D pinch `ZEROS` Thm 2.1; strips below δ* |
| Sharp Herglotz multi-index bound \(|\partial^\alpha F(0)|\le2M\alpha!/r^\alpha\); mixed \(2M/(r_jr_k)\); diagonal \(4M/r_j^2\) with exact extremals | `PROVED` | §2, `checks.py` B |
| Source zero-free tube \(\sum B_j|\Im h_j|<\pi/2\) for bounded observables | `PROVED` | §2.3 |
| Actual Wilson uniform zero-free source polydisc with covariance scaling for BL/X_avg | `OPEN` | `ZEROS` §5; Gaussian obstruction unchanged |
| β-dependent nonnegative transfer toy \(T(\beta)\), \(Z_N=1+e^{-aNe^{-\beta}}\), exact zeros on \(\Im\beta=\pm\pi/2\), maximal strip, gap on compacts, B° failure along \(\beta_N=\log N\) for \(a<a^*=9.010852\) | `PROVED` toy / `COUNTEREXAMPLE` to zero-free-only implication | §3, `checks.py` C |
| Zero-free transfer strip + fixed-β PF gap ⇒ B° for actual Wilson | `OPEN` / refuted as abstract implication by §3 toy | §3 |
| Isotropic block Gram/det identities \(M|_{V_K}=LI\), \(\det=L^3\), \(K=0\) \(LI_4\), background \(DQDQ^T=L\) | rechecked `PROVED` | §4.1, `checks.py` D |
| Anisotropic formula \(\operatorname{diag}(L_\mu)\), \(\det(V_K)=V(\lambda^\dagger A^{-1}\lambda)/(\lambda^\dagger\lambda)\); scalar \(LI\) fails | `PROVED` new | §4.2, `checks.py` D |
| `J_phys` is coarea determinant, not probability Jacobian; `Q_*`Haar = Haar with RN factor 1 | `PROVED` clarification | §4.3; `RG_SOURCE_MATCHING` §1.1 |
| Exact lattice \(c_g\), interacting constrained one-loop, L10 remainder, E, H2, B°, mass gap | `OPEN` | no claim |

---

## 6. Files and reproduce

Reproduce the checks from the report directory:
```
python3 checks.py        # ~8 s pure stdlib; writes checks_results.json and prints checks.log
```
- `checks.py` - four sections A-D: zero-free widths/sharpness/one-plaquette Bessel root; Herglotz extremal coefficients/grid; shifting-spectator toy zeros/zero-free strip/gap/B° threshold/2×2 realization; exact RG isotropic/anisotropic determinants, background quaternion checks, Haar chart series.
- `checks.log` - captured output, all assertions passed, exit 0.
- `checks_results.json` - machine-readable numbers/tables.
- `exact_field.py` - exact `Q(i,√2,√3)` arithmetic copied with attribution for independent checks (supports roots of unity orders 1,2,3,4,6,8).

**Caveats.** The Herglotz extremals saturate the analytic zero-free/real-part class, not necessarily probability log-MGFs; actual-Wilson source covariance remains open. The shifting-spectator transfer matrix is a two-state toy with a closing \(1/N\) gap, not a gauge theory; it refutes only zero-free-strip-only implications. The anisotropic extension is exact finite-torus Fourier algebra for a generalized straight-path block map; the physics target uses isotropic blockings. The zero-free disc correction is a factor 4.532 improvement in a bound that remains \(\ge570\times\) below \(\delta^*\) at \(n=2\) and does not change any open status. No breakthrough result is claimed; all actual-Wilson statements remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
