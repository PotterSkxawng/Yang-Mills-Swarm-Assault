# report: S Scout - Opening 2 (Corrected holonomy extrema and anisotropic shape)

**Slot:** report (S Scout) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `QUOTE`, `OPEN`. Every new theorem below is in the reduced continuum one-loop / holonomy-rotor model; actual 4D SU(2) Wilson remains `OPEN`. No a breakthrough claim.

---

## 0. Verdict at a glance

1. **`PROVED` (new, analytic): global one-loop holonomy maximum for every rectangular spatial shape and every Euclidean time.** Let \(L_1,L_2,L_3>0\) be spatial sides, \(V=L_1L_2L_3\), \(T>0\) Euclidean time, \(d=\alpha/\pi\in\mathbb R^3/\mathbb Z^3\) the Cartan holonomy coordinate. Then
   \[
   U_{1\ell}(d;L,T)=\frac{2TV}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{1-\cos(2\pi m\cdot d)}{(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2)^2}
   \]
   satisfies
   \[
   0\le U_{1\ell}(d)\le \Omega_{1\ell}(L;T):=U_{1\ell}(\tfrac12,\tfrac12,\tfrac12)
   =\frac{4TV}{\pi^2}\!\!\sum_{\substack{m\in\mathbb Z^3\setminus\{0\}\\m_1+m_2+m_3\ \mathrm{odd}}}\!\!\frac{1}{(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2)^2}.
   \]
   Minimum \(0\) iff \(d\in\mathbb Z^3\) (centre points); maximum iff \(d\in(\tfrac12,\tfrac12,\tfrac12)+\mathbb Z^3\). In particular the maximizer **does not move with shape**, and report's grid maximum (`NUMERICAL`) is upgraded to `PROVED` for all anisotropic rectangular tori.
   *Proof:* heat-kernel representation \(U_{1\ell}=\frac{2TV}{\pi^2}\int_0^\infty t\,[K_t(0)-K_t(d)]dt\), factorization \(K_t(d)=\prod_{j=1}^3\psi_{a_j}(d_j)\), \(a_j=tL_j^2/\pi\), and the Jacobi triple product showing each factor \(\psi_a(x)\) is strictly increasing in \(\cos2\pi x\), hence minimized at \(x\equiv\tfrac12\pmod1\). Full details §1.
2. **`PROVED` (new): anisotropic exact closed form, scale invariance and thin-torus asymptotic.** \(\Omega_{1\ell}(\lambda L;\lambda T)=\Omega_{1\ell}(L;T)\). For \(L=(1,1,r)\), \(T=\tfrac12\):
   \[
   \Omega_{1\ell}(r)=\frac{\pi^2}{24r^3}+C+o(1)\quad(r\downarrow0),\qquad
   C=\frac{1}{2\pi}\sum_{(m_1,m_2)\ne(0,0)}(m_1^2+m_2^2)^{-3/2}=\frac{Z_2(3/2)}{2\pi}=\frac{2\zeta(3/2)\beta(3/2)}{\pi}=1.43774554\ldots
   \]
   (at \(r=0.08\): \(\Omega_{1\ell}=804.62820787\), leading\(+C=804.62820787\), diff \(<10^{-6}\); `NUMERICAL` cross-check).
3. **Verified inherited core (`NUMERICAL`, independent code).** Window at \(\beta_{\rm eff}=1\): \(\Omega_{\rm crit}^0(1)=9.837231\) (zero-flux), \(\Omega_{\rm crit}(1)=12.091537\) (all sectors), i.e. **9.84-12.09** (the old "12.12" is the \(\beta_{\rm eff}=1.018728\) value, already corrected in report/009/010/321); roots \(x_*=10.1095459776\), \(\beta_{\rm eff}^{\rm all,*}=0.0247291026\), \(\beta_{\rm eff}^{0,*}=0.0989164105\). Cubic one-loop table and \(\Omega_{1\ell}=2.0664941509\) reproduced to \(<5\times10^{-9}\); cusp \(U_{1\ell}\simeq2|\alpha|\), slope \(2\pi\) in \(d\) (ratio \(0.9999054\) at \(d=10^{-4}\)); Weyl cell \(\sqrt3\pi=5.441398\) vs doubled-chart \(2\sqrt3\pi=10.882796\), corrected crossings \(0.053345/0.213381\) vs chart \(0.462289/1.849156\); oscillator \(k_F/\beta_{\rm eff}=58.34876\), \(k_G/\beta_{\rm eff}=204.40584\).
4. **Flux/vacuum sector budgets verified and sharpened (`PROVED` reduced model + `NUMERICAL`).** At \(\beta_{\rm eff}=1\): \(\theta_w^{\rm exc}=(2.285028,\,2.575307,\,3.589836,\,4.892246)\), thresholds \(\tau_w=(9.83723,\,9.95682,\,10.28896,\,10.59850)\) for Hamming weights \(w=0,1,2,3\); \(\tau_0\) is the cheapest vacuum sector on a dense scan \(\beta_{\rm eff}\in[0.05,20]\). \(U_{1\ell}\) is period-1 in \(d\) (commutes with all centre twists), and its oscillation restricted to **every** flux sector is exactly \(\Omega_{1\ell}=2.0664942\). Hence for \(V_{\rm eff}=U_{1\ell}+V_X\) the sector-resolved residuals are
   \[
   \tau_w-\Omega_{1\ell}=(7.77074,\ 7.89033,\ 8.22246,\ 8.53201)\quad(w=0,1,2,3),
   \]
   and the all-sector residual is \(10.02504\); necessary flux-gap scales remain \(L=\log(1/\delta)=9.010852\) (weight 3) and \(L+\log3=10.109465\) (weights 1,2), with known-multiplicity refinements.
5. **`ERRATUM` (new, substantive) - report's anisotropic non-adiabatic scaling rule `Ω_allow(shape)=κ Ω_allow(iso)` is false.** The spectral identity \(H_{\rm aniso}\simeq\kappa H_{\rm iso}(\beta)\), \(\kappa=2T/V^{1/3}\), is correct (unitarily, after two dilations; §3.2), but the finite-\(K\) trace is nonlinear in the eigenvalues:
   \[
   \Omega_{\rm allow}^{\rm aniso}(K,\beta)
   =\log\!\Big(\frac1\delta\sum_{j=1}^{K-1}e^{-\kappa\lambda_j^{\rm iso}(\beta)}\Big),
   \qquad\text{not}\qquad \kappa\log\!\Big(\frac1\delta\sum_{j=1}^{K-1}e^{-\lambda_j^{\rm iso}(\beta)}\Big).
   \]
   Monotonicity is **opposite** to report's table: \(\kappa<1\) (short Euclidean time) makes \(B_K\) larger and the obstruction stronger; \(\kappa>1\) (long time) makes it smaller and can make the bound vacuous. Explicit counterexample at \(K=2\), \(\lambda_1=5.77982\), \(\beta=1\): at \(\kappa=4\) (\(T=2\ell\)) correct \(\Omega_{\rm allow}=-14.108<0\) vs claimed \(\kappa\Omega_{\rm allow}=+12.924\); at \(\kappa=1/16\) (\(T=\ell/32\)) correct \(8.650\) vs claimed \(0.202\). Consequently report Table 4.2 ratios and the claimed crossover \(T/\ell=0.881364\) are artifacts; at \(T=2\ell\) the free-rotor bound dominates on all FVC tori (correct \(\Omega_{\rm allow}\le\Omega_{\rm iso}=6.3594<\Omega_{\rm crit}=9.8372\)), opposite to report. report's anisotropic **one-loop** formula (0.7), its \(r_*\approx0.3439955\) threshold and the free-rotor thresholds \(\Omega_{\rm crit}^{\rm shape}\) are unaffected and independently confirmed (§3).
6. **Actual 4D SU(2) Wilson status `OPEN`.** No controlled nonperturbative \(V_{\rm eff}^{(s)}\), no actual-Wilson lift/counterexample, no breakthrough claim is made. External survey report found no direct theorem for this opening; adjacent anisotropic results (Shen arXiv:2611.39042 semi-strong couplings, 3D+; rStation #4 arbitrary-aspect purity recursion, AI/unrefereed) give no 4D principal-box input.

---

## 1. Global one-loop maximum for arbitrary shape (`PROVED`)

**Setup and formula.** For SU(2) Wilson on a spatial torus with sides \(L_1,L_2,L_3\), Euclidean time extent \(T\), constant Cartan holonomy \(A_j=\alpha_j/L_j\), \(d_j=\alpha_j/\pi\), the four real charged gluon polarizations give the zero-temperature Casimir energy
\[
E_{1\ell}(d;L)=2\sum_{n\in\mathbb Z^3}|D(n+d)|,\qquad D=\mathrm{diag}(1/L_1,1/L_2,1/L_3),
\]
and \(T E_{1\ell}\) regularized against \(d=0\) is the \(U_{1\ell}\) in §0 (Poisson summation on \(D\mathbb Z^3\), density \(V\)):
\[
U_{1\ell}(d)=\frac{2TV}{\pi^2}\int_0^\infty t\sum_{m\ne0}(1-\cos2\pi m\cdot d)e^{-tQ_m}\,dt,\qquad Q_m=\sum_j m_j^2L_j^2.
\tag{1.1}
\]
(Equivalently \(U_{1\ell}(d)=4\pi T[\sum_n|D(n+d)|-\sum_n|Dn|]\) regularized; for the cube \(L_j=L,T=L/2\) this is \(1/\pi^2\sum_{m\ne0}(1-\cos2\pi m\cdot d)/|m|^4\), matching report (2.3).)

**Proof of the extremum theorem.** Since \(1-\cos\ge0\), Tonelli applies to (1.1):
\[
U_{1\ell}(d)=\frac{2TV}{\pi^2}\int_0^\infty t\,[K_t(0)-K_t(d)]\,dt,\qquad
K_t(d):=\sum_{m\in\mathbb Z^3}e^{-tQ_m}\cos(2\pi m\cdot d)=\prod_{j=1}^3\psi_{a_j}(d_j),
\tag{1.2}
\]
where \(a_j=tL_j^2/\pi>0\) and
\[
\psi_a(x):=\sum_{n\in\mathbb Z}e^{-\pi a n^2}\cos(2\pi n x)=\theta_3(x,ia).
\]
By Jacobi's triple product with \(q=e^{-\pi a}\in(0,1)\),
\[
\psi_a(x)=\prod_{m=1}^\infty(1-q^{2m})\bigl(1+2q^{2m-1}\cos(2\pi x)+q^{4m-2}\bigr).
\tag{1.3}
\]
Every factor is positive: \(1+2r\cos\theta+r^2=|1+re^{i\theta}|^2\ge(1-r)^2>0\) for \(r=q^{2m-1}\in(0,1)\). Every factor is **strictly increasing in \(\cos\theta\)** because its coefficient \(2q^{2m-1}>0\). All factors depend on \(x\) only through the same \(\cos(2\pi x)\). Hence \(\psi_a(x)\) is strictly decreasing in \(\cos(2\pi x)\), i.e. strictly minimized at \(\cos(2\pi x)=-1\), \(x\equiv\frac12\pmod1\), with \(\psi_a(1/2)\ge\prod_m(1-q^{2m})(1-q^{2m-1})^2>0\).
Therefore for every \(t>0\) and every \(j\), \(\psi_{a_j}(d_j)\ge\psi_{a_j}(1/2)>0\), so \(K_t(d)\ge K_t(\frac12,\frac12,\frac12)\), with equality iff every \(d_j\equiv\frac12\pmod1\). Inserting into (1.2) gives \(U_{1\ell}(d)\le U_{1\ell}(\frac12,\frac12,\frac12)\) for all \(d,t\), with strict inequality otherwise. Nonnegativity of the original series gives \(U_{1\ell}\ge0\), with equality iff \(m\cdot d\in\mathbb Z\) for all \(m\in\mathbb Z^3\), i.e. \(d\in\mathbb Z^3\). At the half point \(1-\cos(\pi(m_1+m_2+m_3))=1-(-1)^{m_1+m_2+m_3}\), which is \(2\) for odd sum and \(0\) for even sum, giving the odd-parity closed form in §0. ∎

**Consequences.**
- The Weyl-cell maximizer is \(\alpha=\pi d=(\pi/2,\pi/2,\pi/2)\) modulo \(\pi\mathbb Z^3\) (the Voronoi corner at distance \(\sqrt3\pi/2\) from a centre point), for every shape. This is consistent with earlier working reports's adjudication: the doubled-chart point \(\alpha=(\pi,\pi,\pi)\) is the same centre point and gives the factor-2 error \(2\sqrt3\pi\) when a non-periodic quadratic function is extended across it.
- \(\Omega_{1\ell}(L;T)\) is homogeneous of degree \(0\) in \((L,T)\): \(U_{1\ell}(\lambda L;\lambda T)=U_{1\ell}(L;T)\) (prefactor \(TV\) scales as \(\lambda^4\), denominator \(Q_m^2\) as \(\lambda^4\)).
- At the cube \(L_j=L,T=L/2\): \(U_{1\ell}(\frac12)= (2/\pi^2)\sum_{\mathrm{odd}}|m|^{-4}=2.0664941509\ldots\) (independent evaluation §2).
- **Thin-torus asymptotic** (`PROVED`): for \(L=(1,1,r),T=\frac12\),
  \[
  \Omega_{1\ell}(r)=\frac{2r}{\pi^2}\!\!\sum_{\substack{m\in\mathbb Z^3\\m_1+m_2+m_3\ \mathrm{odd}}}\!\frac{1}{(m_1^2+m_2^2+r^2m_3^2)^2}.
  \]
  The \(m_1=m_2=0\), \(m_3\) odd contribution is
  \[
  \frac{2r}{\pi^2}\sum_{m_3\ \mathrm{odd}}\frac{1}{r^4m_3^4}
  =\frac{2}{\pi^2r^3}\cdot\frac{\pi^4}{48}=\frac{\pi^2}{24r^3}.
  \]
  For the remainder, group \(m_3\equiv 1-m_1-m_2\pmod2\) for each fixed \((m_1,m_2)\ne0\), \(a=m_1^2+m_2^2\). As \(r\downarrow0\),
  \[
  \sum_{m_3\equiv p\ (2)}\frac{1}{(a+r^2m_3^2)^2}
  =\frac{1}{2r}\int_{-\infty}^{\infty}\frac{ds}{(a+s^2)^2}+O(a^{-2})
  =\frac{\pi}{4r\,a^{3/2}}+O(a^{-2}),
  \]
  and summing \((2r/\pi^2)\) times this against \((m_1,m_2)\ne0\) is dominated by the convergent sum \(\sum_{(m_1,m_2)\ne0}(m_1^2+m_2^2)^{-3/2}=Z_2(3/2)\), giving \(C=Z_2(3/2)/(2\pi)=\frac{2\zeta(3/2)\beta(3/2)}{\pi}=1.43774554\ldots\). (The \(O(a^{-2})\) part is \(O(r)\).) ∎
  Numerically at \(r=0.08\): \(\Omega_{1\ell}=804.62820787\), \(\pi^2/(24r^3)+C=804.62820787\), difference \(<10^{-6}\) (`checks.log` §2).

**Label:** `PROVED` (exact continuum one-loop formula and theta extremum theorem); numerical values `NUMERICAL`. Transfer to actual Wilson's \(V_{\rm eff}\) is not claimed: one-loop is only the Gaussian piece; the nonperturbative remainder remains `OPEN`.

---

## 2. Independent verification of inherited Opening 2 core (`NUMERICAL`)

All numbers below are printed by `checks.py > checks.log` (51 PASS / 0 FAIL).

### 2.1 Threshold window and roots
- \(c=1/8192\), \(\delta=e^c-1=1.22077763383771\times10^{-4}\), \(L=\log(1/\delta)=9.010852311502157\).
- \(\Omega_{\rm crit}(\beta)=\max(0,\log(\theta_{\rm free}(1/(4\beta))/\delta))\), \(\theta_{\rm free}=\frac12(\theta_3(x)^3-1)\); \(\Omega_{\rm crit}^0(\beta)=\Omega_{\rm crit}(\beta/4)\). Reproduced table at \(\beta=0.05,0.1,0.2,0.4,0.5,1,2,10\): all-sector \(5.122911,7.769799,9.414075,10.646885,11.008922,12.091537,13.145994,15.567409\); zero-flux \(0,0.109555,5.122911,7.769799,8.371133,9.837231,11.008922,13.482982\).
- **Window:** at \(\beta_{\rm eff}=1\) the pair \((\Omega_{\rm crit}^0,\Omega_{\rm crit})=(9.837231,12.091537)\), rounded **9.84-12.09**. "12.12" is \(\Omega_{\rm crit}(1.018728)\), a transcription slip already corrected in report/009/010 and report; the window is \(\beta_{\rm eff}\)-dependent (not a uniform constant).
- Roots: \(x_*=10.1095459776\), \(\beta_{\rm eff}^{\rm all,*}=1/(4x_*)=0.0247291026\); \(x_0^*=x_*/4=2.5273864944\), \(\beta_{\rm eff}^{0,*}=0.0989164105\). (report's printed roots \(0.02472895/0.09891581\) solve \(\theta_{\rm free}=c\), not \(\delta\); report F5 upheld.)

### 2.2 Cubic one-loop potential
Ewald evaluator reproduced report (2.5) to \(<5\times10^{-7}\) (printed 6-digit refs) and the key value exactly:
`0, 1.1953400028, 1.6052409744, 1.4221121974, 1.6995375920, 1.7533794524, 1.9807381662, 2.0664941509` at `d=(0,0,0),(.25,0,0),(.5,0,0),(1/3,0,0),(.25,.25,.25),(.5,.25,0),(.5,.5,.25),(.5,.5,.5)`.
Truncation stability `Qmax/Bmax 46→56`: diff `0.0e+00`. Cusp: \(U(\epsilon,0,0)/(2\pi\epsilon)=0.990542,0.999054,0.999905\) at \(\epsilon=10^{-2},10^{-3},10^{-4}\). Grid check \(U(d)\le U(\frac12)\) for 3 shapes (cube and anisotropic) passes; period-1 \(U(d+e_j)=U(d)\) diff \(4.4\times10^{-16}\); scale invariance check diff \(<10^{-9}\).

### 2.3 Weyl-cell adjudication, curvature thresholds
- Periodic Weyl cell radius \(\sqrt3\pi/2=2.720699\), quadratic oscillation \(2(\sqrt3\pi/2)=\sqrt3\pi=5.441398\); doubled chart \(2\sqrt3\pi=10.882796\). Corrected crossings of \(\Omega_{\rm crit}\) and \(\Omega_{\rm crit}^0\): \(0.0533453,0.2133812\); old chart crossings \(0.4622890,1.8491560\). Upheld per earlier working reports/report; report factor-2 error remains an erratum in `research/TORON_QUANTUM.md`.
- Oscillator roots: \(\omega_F=5.4013313\), \(k_{\rm crit}^F/\beta_{\rm eff}=2\omega_F^2=58.34876\); \(\omega_G=10.1095460\), \(k_{\rm crit}^G/\beta_{\rm eff}=204.40584\). Reproduced.

---

## 3. Anisotropic shape scaling: verification and report erratum

### 3.1 Correct anisotropic free-rotor data (`PROVED` model; `NUMERICAL` values)
For spatial sides \(L_1,L_2,L_3\), Euclidean time \(T\), coupling \(\beta\), volume \(V\), the constant-holonomy kinetic Hamiltonian is
\[
H_{\rm kin}=-\sum_{j=1}^3\frac{L_j^2}{2\beta V}\partial_{\alpha_j}^2
\quad\Longrightarrow\quad
\widehat H=T H_{\rm kin}=-\sum_j \tau_j\partial_{\alpha_j}^2,\qquad
\tau_j=\frac{T L_j^2}{2\beta V}.
\]
On Weyl-even functions on the \(2\pi\)-periodic holonomy torus, \(\theta_{\rm free}^{\rm shape}=\frac12(\prod_{j=1}^3\theta_3(\tau_j)-1)\), hence
\[
\Omega_{\rm crit}^{\rm shape}(L,T;\beta)=\max\Big(0,\log\frac{\theta_{\rm free}^{\rm shape}}{\delta}\Big).
\]
Checks reproduce the report table at \(T=\ell/2,\beta=1\) for FVC tori: sides \((1,1,1),(2,1,1),(2,2,1),(2,2,2)\) give \(\Omega_{\rm crit}^{\rm shape}=12.0915,12.4448,12.7961,13.1460\), and \(\tau_j\) values; e.g. \((2,1,1)\): \((\tau_1,\tau_2,\tau_3)=(\frac12,\frac18,\frac18)\), \(\theta_{\rm free}=30.99\), \(\Omega=12.4448\).

### 3.2 Constant-mode anisotropic scaling identity (`PROVED`, with presentation clarification)
For constant-in-space links \(g_j=\exp(iv_j\cdot\sigma/n_s)\) the anisotropic scaling limit (report (0.5)) is
\[
H_{\rm aniso}=-\sum_j c_j\Delta_{v_j}+\sum_{i<j}q_{ij}|v_i\times v_j|^2,\quad
c_j=\frac{T L_j^2}{2\beta V},\quad q_{ij}=\frac{2\beta TV}{L_i^2L_j^2}.
\]
Setting \(v_j=\lambda_j w_j\) with \(A=T/(2\beta V)^{1/3}\), \(\lambda_j=\sqrt{c_j/A}\), gives all kinetic and quartic coefficients equal to
\[
H_{\rm aniso}\simeq A\Big[-\sum_j\Delta_{w_j}+\sum_{i<j}|w_i\times w_j|^2\Big]=2A\,H_{\rm iso}(\tfrac12).
\]
To compare with \(H_{\rm iso}(\beta)\) one needs a **second, isotropic** dilation \(w_j=(2\beta)^{-1/3}u_j\): \(H_{\rm iso}(\beta)\simeq A'[-\Delta_u+W(u)]\) with \(A'=2^{-4/3}\beta^{-1/3}\), and \(A/A'=2T/V^{1/3}=:\kappa\). Hence
\[
\operatorname{spec}H_{\rm aniso}(L,T;\beta)=\kappa\,\operatorname{spec}H_{\rm iso}(\beta),\qquad \kappa=\frac{2T}{V^{1/3}},
\tag{3.1}
\]
and for the cube \(H_{\rm aniso}=\kappa H_{\rm iso}\) in the original variables. Checked algebraically: with \((L,T,\beta)=(1.7,1.0,0.6),0.8,1.3\), \(A=0.577961\), \(\lambda=(1.2282,0.7225,0.4335)\), \(A/A'=1.58947338=\kappa\). **Clarification:** report (0.6) writes "Setting \(v_j=\lambda_j w_j\) gives \(H_{\rm aniso}=\kappa H_{\rm iso}(\beta)\)"; the displayed map alone gives \(2A H_{\rm iso}(1/2)\), and the \(\beta\)-match uses the second dilation. The spectral statement (3.1) is valid.

### 3.3 `ERRATUM` / `COUNTEREXAMPLE`: report's \(\Omega_{\rm allow}\) scaling and Table 4.2
report (0.6) infers from (3.1) that the non-adiabatic allowed oscillation scales linearly:
\[
\Omega_{\rm allow}(K,\text{shape};\beta)=\kappa\,\Omega_{\rm allow}(K,\beta)\qquad\text{(false).}
\]
For any \(K\)-dimensional Ritz trial subspace of \(H_{\rm iso}\) with eigenvalues \(\lambda_0\le\dots\le\lambda_{K-1}\), min-max gives for \(U\) bounded with oscillation \(\Omega\) (oscillation invariant under dilation):
\[
\theta(\widehat H_{\rm aniso}+U)\ge e^{-\Omega}B_K^{\rm aniso}(\kappa,\beta),\qquad
B_K^{\rm aniso}(\kappa,\beta):=\sum_{j=1}^{K-1}e^{-\kappa\lambda_j(\beta)}.
\]
Thus the sharp sufficient-failure allowance is
\[
\Omega_{\rm allow}^{\rm aniso}(K,\beta)=\log\frac{B_K^{\rm aniso}(\kappa,\beta)}{\delta}
=\log\frac{1}{\delta}\sum_{j=1}^{K-1}e^{-\kappa\lambda_j(\beta)}.
\tag{3.2}
\]
The logarithm of a sum of exponentials is not linear in \(\kappa\), and the direction is opposite: for \(\kappa<1\), \(e^{-\kappa\lambda}>e^{-\lambda}\), so \(\Omega_{\rm allow}^{\rm aniso}\ge\Omega_{\rm allow}^{\rm iso}\); for \(\kappa>1\), \(\Omega_{\rm allow}^{\rm aniso}\le\Omega_{\rm allow}^{\rm iso}\) (and may become negative/vacuous). Equivalently \(B_K^{\rm aniso}(\kappa,\beta)=B_K^{\rm iso}(\beta/\kappa^3)\) since \(H_{\rm iso}(\beta)\) scales as \(A'(\beta)=2^{-4/3}\beta^{-1/3}\).

**Explicit counterexample (exact K=2 certificate, \(\lambda_1=5.77982\) at \(\beta=1\); TORON_QUANTUM/report).** \(\Omega_{\rm allow}^{\rm iso}(2,1)=\log(e^{-5.77982}/\delta)=3.231032\).
- Cube \(T=2\ell\): \(\kappa=4\); correct (3.2) gives \(\log(e^{-4\cdot5.77982}/\delta)=-14.1084<0\), report linear rule gives \(4\times3.231032=+12.9241\).
- Cube \(T=\ell/32\): \(\kappa=1/16\); correct gives \(8.6496\), linear gives \(0.2019\).

**Corrected K=7 illustration (`NUMERICAL`, quoted eigenvalues \(3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116\)):** at \(\kappa=(1/16,0.5,0.63,0.7937,1,2,4)\) the correct values are
\[
\Omega_{\rm allow}^{\rm aniso}=(10.25088,\ 6.98224,\ 6.15358,\ 5.16221,\ 3.96820,\ -1.46426,\ -11.99840),
\]
versus the wrong linear values \(\kappa\Omega_{\rm iso}=(0.24801,\ 1.98410,\ 2.49996,\ 3.14956,\ 3.96820,\ 7.93640,\ 15.87279)\). For K=84, \(\Omega_{\rm iso}=6.3594\) at \(\beta=1\); the correct values are bounded above by \(\log(83/\delta)=13.4297\) and are monotone decreasing in \(\kappa\). Consequently:
- At \(T=2\ell\) (\(\kappa=4\) on the cube, \(2\) on \((2,2,2)\)): correct \(\Omega_{\rm allow}^{\rm aniso}\le6.3594<\Omega_{\rm crit}^{\rm shape}=9.8372\) (cube), so the free-rotor bound strictly dominates; report Table 4.2 claimed ratios \(>1\) (2.586, 1.155) are wrong.
- The claimed crossover "\(\kappa\Omega_{\rm allow}=\Omega_{\rm crit}\) at \(T/\ell=0.881364\)" is an artifact of the false linear rule. It is reproduced (`0.881370`, bisection) only to document the erratum.
- On all FVC tori at \(T=\ell/2\) (\(\kappa=1,0.7937,0.6300,0.5000\)), correct \(\Omega_{\rm allow}^{\rm aniso}\ge6.3594\) (not \(6.359,5.05,4.01,3.18\)); free-rotor dominance still holds on the cube and likely elsewhere but must be re-evaluated with (3.2) from the full eigenvalue list.
- On FVC tori at \(T=\ell/32\) (\(\kappa\le1/16\)), correct \(\Omega_{\rm allow}^{\rm aniso}\ge6.3594\) and \(\le13.4297<\Omega_{\rm crit}^{\rm shape}=16.27\)-\(17.31\); free-rotor dominance survives, but report's ratios \(0.011\)-\(0.024\) are wrong by ~3 orders of magnitude.

**What survives in report (`PROVED`/verified):** anisotropic kinetic/quartic coefficients (0.5); spectral identity (3.1); free-rotor \(\tau_j\) formula and shape thresholds table; anisotropic one-loop prefactor (0.7) \(U_{1\ell}(d)=\frac{2TV}{\pi^2}\sum(1-\cos2\pi m\cdot d)/Q_m^2\) and \(r_*=0.3439955\); both x-branches of the report/FVC discussion are independent of this erratum.

### 3.4 Anisotropic one-loop threshold \(r_*\), verified
Recomputing \(U_{1\ell}(\frac12,\frac12,\frac12; (1,1,r),T=\frac12)\) and \(\Omega_{\rm crit}^{\rm shape}(r;\beta=1)\):
\[
\begin{array}{c|cccccccc}
r&1&0.5&0.4&0.36&0.344&0.33&0.30&0.25\\
\hline
\Omega_{1\ell}&2.066494&4.744371&7.867567&10.253890&11.541260&12.881898&16.669028&27.756751\\
\Omega_{\rm crit}^{\rm shape}&12.091537&11.735406&11.619957&11.565287&11.541664&11.520058&11.470437&11.375375
\end{array}
\]
Root \(r_*=0.3439955\), \(\Omega_{1\ell}=\Omega_{\rm crit}^{\rm shape}=11.54166\) (`NUMERICAL`); report §5 confirmed and sharpened by the `PROVED` max theorem (the maximizer stays at \(d=(\frac12,\frac12,\frac12)\) for every \(r\)). For \(r<r_*\) one-loop alone exceeds \(\Omega_{\rm crit}^{\rm shape}\) at this reduced-model parameter choice; this is **not** a proof of lift for actual Wilson (the anisotropic principal RG matching \(\beta_{\rm eff}(s;\text{shape})\) is `OPEN`, and one-loop is uncontrolled there). On the four FVC tori the minimum aspect is \(1/2>r_*\), so cubic/FVC conclusions survive. (Shen arXiv:2611.39042 is anisotropic lattice YM at semi-strong couplings, 3D+; it does not provide this crossover matching.)

---

## 4. Flux/vacuum sector budgets

### 4.1 Exact free sector traces (`PROVED`; values `NUMERICAL`)
With \(x=1/(4\beta_{\rm eff})\), \(\theta_3=\theta_3(4x)\), \(\theta_2=\theta_2(4x)=\sum_{n\in\mathbb Z}e^{-x(2n+1)^2}\), a sector of Hamming weight \(w=|e|\) has free excited trace
\[
\theta_0^{\rm exc}=\frac{\theta_3^3-1}{2},\qquad
\theta_w^{\rm exc}=e^{xw}\frac{\theta_3^{3-w}\theta_2^w}{2}-1\quad(w=1,2,3),
\]
and the identity \(\theta_0^{\rm exc}+3e^{-x}(1+\theta_1^{\rm exc})+3e^{-2x}(1+\theta_2^{\rm exc})+e^{-3x}(1+\theta_3^{\rm exc})=\theta_{\rm free}(x)\) holds to \(<10^{-10}\) (`checks.log` §3). At \(\beta_{\rm eff}=1\):
\[
\begin{array}{c|cccc}
w&0&1&2&3\\ \hline
\theta_w^{\rm exc}&2.285028&2.575307&3.589836&4.892246\\
\tau_w=\log(\theta_w^{\rm exc}/\delta)&9.83723&9.95682&10.28896&10.59850\\
\tau_w-\Omega_{1\ell}&7.77074&7.89033&8.22246&8.53201
\end{array}
\]
Zero-flux threshold \(\tau_0=\Omega_{\rm crit}^0(1)\) is the cheapest on the dense scan \(\beta_{\rm eff}\in[0.05,20]\) (`NUMERICAL`; minimum gap \(1.05\times10^{-2}\); ordering is not proved in closed form here). Free twist ratios \(r_{(100)}=0.0220567\), \(r_{(110)}=r_{(111)}=0.0219555\) at \(\beta=1\) (fractional gaps vs \(r_{\min}=0.999755874\) unchanged). Gap thresholds \(L=9.010852\), \(L+\log3=10.109465\), \(L+\log6=10.802612\), \(L+\log9=11.208077\) verified.

### 4.2 Sector-uniform one-loop residual theorem (`PROVED` reduced model; `PROVED-CONDITIONAL` for Wilson)
In the rotor model \(\widehat H=-x\Delta+U_{1\ell}+V_X\), \(U_{1\ell}\) is period-1 in \(d\) (check diff \(4.4\times10^{-16}\)) and hence commutes with all centre shifts \(C_k\). For every flux sector \(e\), multiplication by \(U_{1\ell}\) restricted to that sector has essential range \([0,\Omega_{1\ell}]\) (it is a nonconstant continuous function invariant under the sector's translation character; sector wavefunctions contain arbitrary localized wavepackets). Hence \(\operatorname{osc}(U_{1\ell}|_e)=\Omega_{1\ell}\) in every sector, and \(\operatorname{osc}((U_{1\ell}+V_X)|_e)\le\Omega_{1\ell}+\operatorname{osc}(V_X)\). Applying report Theorem (2.3) sector by sector:
- If the vacuum lies in sector \(e^*=w\), then \(\Omega_{1\ell}+\operatorname{osc}(V_X)\ge\tau_w\), i.e. \(\operatorname{osc}(V_X)\ge\tau_w-\Omega_{1\ell}\) (residual table).
- Every non-vacuum sector \(e\) must satisfy \(\Delta_e+\Omega_{1\ell}+\operatorname{osc}(V_X)\ge\tau_{|e|}\) (the \(+1\) ground term in report (2.3) only weakens the bound), so flux gaps \(\Delta_e\) trade linearly against one-loop plus remainder: \(\Delta_e\ge \tau_{|e|}-\Omega_{1\ell}-\operatorname{osc}(V_X)\). Multiplicity-refined gap scales remain \(L+\log(3m_e)\) (weights 1,2) and \(L+\log m_{111}\) (weight 3).
- For the full all-sector window, \(\operatorname{osc}(V_X)\ge\Omega_{\rm crit}(1)-\Omega_{1\ell}=10.02504\) at \(\beta_{\rm eff}=1\); the zero-flux/cheapest-vacuum window is \(7.77074\).
At \(\beta_{\rm eff}=1\) all relaxed one-loop residuals \(7.77\)-\(8.53\) exceed every controlled/model nonperturbative envelope (instanton/vortex \(<10^{-7}\), glueball exchange \(\le6\), massive Casimir \(\le0.5166\) per scalar, generous report envelope \(6.31\), though see caveat report envelope is a model bookkeeping line). **No mechanism to beat these in the reduced model; actual Wilson `OPEN`.**

**Sector caveat:** \(\tau_w\) values assume scalar sector potentials and the principal holonomy reduction; they are not actual-Wilson flux thresholds (report scope). The ordering \(\tau_0\le\tau_w\) is `NUMERICAL` dense scan, not a proof; it would be a useful target to prove algebraically from the theta expressions.

---

## 5. External state and credit (`QUOTE` from report, no direct theorem)

- report global survey (2026-12-23 04:20Z, `the working archive`, 97 checks) found **no external theorem, estimate, or Lean artifact directly addressing Opening 2's 4D principal-box holonomy extrema/anisotropic thresholds**. Clay status remains Unsolved; KITP statements 3/4; an external public claim Oct package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) proves Wightman existence from Wilson lattice but no unique infinite-volume limit and no mass gap; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no license; cite only) SU(2), subsequential, no gap; Shoal `shoal/yang-mills-mass-gap` issues #8/#11 no mass-gap proof. None changes the Opening 2 model status.
- Adjacent external anisotropic work: **H. Shen, arXiv:2611.39042** (2026-11-28), anisotropic lattice YM at semi-strong couplings (uniqueness, 3D+ small transverse couplings; not 4D weak-coupling/crossover matching); **rStation paper #4** (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, unrefereed, no explicit license; claimed total-purity recursion with arbitrary aspect ratios; `CLAIMED`, no 4D continuum proof); **T. Misumi arXiv:2612.00849** (SU(2) on \(R^2\times T^2\) with 't Hooft flux at fixed compact \(N\), weak coupling; not \(R^4\)); **rStation #2/#11** LSI/forced-Hessian strong-coupling windows (AI-generated, `CLAIMED`); **Grover arXiv:2611.07400**, **an external public claim Haldane gap (Sept 24, 2026)** purity bootstrap (not gauge-specific). Credit: cite URLs/IDs as above; no copying from unlicensed sources; rStation no explicit license (cite only).
- Any public summary of this opening should credit: earlier working reports/earlier working reports internal reports; earlier working reports/report adjudications; report; report external survey; and external sources with the license notes recorded in `the working archive` §7 (Shoal, an external public claim `yang-mills-group/YM` pin `319ecd5`, Apache-2.0; Alpöge-Sussman cite-only; Shen arXiv:2611.39042; rStation cite-only; Misumi arXiv:2612.00849; Grover arXiv:2611.07400).

---

## 6. State map: proved / claimed / open

| Item | Status | Evidence |
|---|---|---|
| Continuum one-loop formula \(U_{1\ell}(d;L,T)\) and Poisson identity | `PROVED` | report (2.1)-(2.3), re-derived here; anisotropic prefactor confirmed |
| Global max at \(d=(\frac12,\frac12,\frac12)+\mathbb Z^3\), min at \(\mathbb Z^3\), all shapes/times | **`PROVED` (new, this slot)** | heat-kernel + Jacobi triple product §1; numeric checks `checks.log` §1-2 |
| \(\Omega_{1\ell}\) odd-parity closed form; scale invariance; thin-torus \(\pi^2/(24r^3)+C\) | **`PROVED` (new, this slot)** | §1; numeric at \(r=0.08\) |
| Threshold window at \(\beta_{\rm eff}=1\): 9.84-12.09 (zero-flux 9.837231, all 12.091537) | `NUMERICAL` (verified; report etc. correction) | `checks.log` §0 |
| Cubic \(\Omega_{1\ell}=2.0664941509\), cusp slope \(2\pi\), point table | `NUMERICAL` (independently replicated; max now `PROVED`) | `checks.log` §2 |
| Periodic Weyl cell \(\sqrt3\pi\) vs chart \(2\sqrt3\pi\); crossings 0.053345/0.213381 vs 0.462289/1.849156 | `PROVED` geometry + `NUMERICAL` crossings (adjudicated) | report/036/321; `checks.log` §4 |
| Anisotropic free-rotor \(\tau_j\), \(\Omega_{\rm crit}^{\rm shape}\), FVC table; \(r_*=0.3439955\) | `PROVED` model + `NUMERICAL` | §3.1, §3.4; report confirmed |
| Constant-mode anisotropic spectral scaling \(H_{\rm aniso}\simeq\kappa H_{\rm iso}(\beta)\) | `PROVED` (with second-dilation clarification) | §3.2 |
| report claim \(\Omega_{\rm allow}^{\rm aniso}=\kappa\Omega_{\rm allow}^{\rm iso}\), Table 4.2, \(T/\ell=0.881364\) | **`COUNTEREXAMPLE` / `ERRATUM`** | §3.3; exact K=2 values; K=7 corrected values |
| Sector free traces, thresholds \(\tau_w\), residual table, sector-uniform one-loop oscillation | `PROVED` model + `NUMERICAL` | §4; report formulas |
| Actual 4D SU(2) Wilson \(V_{\rm eff}^{(s)}\), \((B^\circ)/(B_{\rm tun})/E\) | `OPEN` | no nonperturbative Wilson computation; no a candidate result |

---

## 7. Top three concrete attacks / actionable notes

1. **Close the sector-ordering and budget algebra (`B1/B2`, low risk, high value).**
   Prove \(\theta_w^{\rm exc}\ge\theta_0^{\rm exc}\) for all \(x>0\), \(w=1,2,3\) (equivalently \(\tau_0\le\tau_w\)), so zero-flux is proved the cheapest vacuum sector. Candidate routes: rewrite \(\theta_w^{\rm exc}\) in \(u=e^{-x}\) as \(2^{w-1}B^wA^{3-w}-1\) with \(A=1+2\sum_{n\ge1}u^{4n^2}\), \(B=\sum_{k\ge0}u^{4k(k+1)}\); test \(BA^2-1\ge(A^3-1)/2\) etc. via termwise bounds or theta identities. Independently, extend §4.2 to an explicit **conditional sector-budget theorem**: for \(V_{\rm eff}=U_{1\ell}+V_X\) in the reduced rotor model, any lift with vacuum in sector \(w\) needs \(\operatorname{osc}(V_X)\ge\tau_w-\Omega_{1\ell}\) and non-vacuum sectors need \(\Delta_e+\operatorname{osc}(V_X)\ge\tau_{|e|}-\Omega_{1\ell}\); combine with multiplicity-refined \(L+\log(3m_e)\) and report's \(+1\) term. Deliver a clean sector residual table at \(\beta_{\rm eff}=0.4,1,2\).
2. **Recompute and replace report's anisotropic non-adiabatic thresholds with the correct formula (`E3/B2/E1`).**
   Use (3.2) with the existing K=28/84/210 Ritz spectra: \(\Omega_{\rm allow}^{\rm aniso}=\log(\sum_{j=1}^{K-1}e^{-\kappa\lambda_j(\beta)}/\delta)\), or equivalently evaluate \(B_K^{\rm iso}(\beta/\kappa^3)\). Recompute the four FVC tori at \(T=\ell/2,\ell/32,2\ell\), the true cube crossover where free-rotor and non-adiabatic certificates exchange dominance (monotone in \(\kappa\)), and the combined bound \(\Omega<\max(\Omega_{\rm crit}^{\rm shape},\Omega_{\rm allow}^{\rm aniso})\). State whether the free-rotor bound dominates everywhere on the four tori (at \(T=2\ell\) and \(T=\ell/32\) it does by monotonicity/upper bound; at \(T=\ell/2\) check the full spectrum). Issue erratum to `research/report.md` §0 item 6 / §4.2-4.3 / §6(0.6).
3. **Rigorous anisotropic one-loop threshold and principal RG matching (`R1/R2/E2`).**
   Upgrade the \(r_*=0.3439955\) crossing to a `PROVED` bracketed interval using rigorous Ewald tails plus the new max theorem (max is at \(d=(\frac12,\frac12,\frac12)\) for every \(r\), so only a 1D root in \(r\) is needed: \(\Omega_{1\ell}(r)=\frac{\pi^2}{24r^3}+C+R(r)\), with explicit \(R(r)>0\) bound). Combine with an anisotropic principal box: derive whether the RG matching \(\beta_{\rm eff}(s;L_1,L_2,L_3)\) at fixed aspect is fixed by the shortest cycle or by the geometric mean, and determine if any fixed-aspect principal family has \(\Omega_{1\ell}\ge\Omega_{\rm crit}^{\rm shape}\) at \(\beta_{\rm eff}=O(1)\); without this matching, \(r<r_*\) is only a reduced-model curve, not a Wilson statement. Also test whether the thin-torus regime is excluded by the FVC box shapes used in E/FVC chains (all four FVC tori have aspect \(\ge1/2\) at \(T=\ell/2\); check other times/shapes).

---

## 8. Reproducibility and files

```
cd [redacted]/yang-mills/the working archive
python3 checks.py > checks.log    # 51 PASS / 0 FAIL, exit 0, ~16 s
```
`checks.py` is pure Python 3 stdlib, deterministic, reads no files. Sections: 0 constants/window/roots; 1 triple product/theta-minimum; 2 anisotropic Ewald evaluator, point table, cusp, grid, period-1, scale invariance, \(r\) table/\(r_*\), thin-torus asymptotic \(C\); 3 sector traces/thresholds/residuals, ordering scan, twist ratios, gap thresholds; 4 Weyl-cell adjudication and oscillator roots; 5 anisotropic scaling algebra, dilation check, FVC table, report erratum (K=2 counterexample, monotonicity, K=7 corrected values, wrong-rule root reproduction, \(T=2\ell\) dominance).

**Label summary.** `PROVED`: global one-loop max/min theorem for all rectangular shapes/times; odd-parity closed form; scale invariance; thin-torus asymptotic \(\pi^2/(24r^3)+Z_2(3/2)/(2\pi)\); anisotropic spectral identity \(H_{\rm aniso}\simeq\kappa H_{\rm iso}(\beta)\); sector-uniform one-loop oscillation in reduced model. `NUMERICAL`: threshold window/roots, cubic one-loop table/cusp/curvature, \(r_*\), FVC thresholds, sector table/ordering, report errata numbers. `COUNTEREXAMPLE`/`ERRATUM`: report linear \(\Omega_{\rm allow}\) scaling, Table 4.2 and \(T/\ell=0.881364\) artifact. `QUOTE`: earlier working reports/earlier working reports formulas and model bounds; report/036/321 adjudications; report external survey. `OPEN`: actual 4D SU(2) Wilson \(V_{\rm eff}^{(s)}\), \((B^\circ)/(B_{\rm tun})/E\), anisotropic principal RG matching, nonperturbative sector potentials. No a breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
