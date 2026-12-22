# Full non-adiabatic constant-mode quantum mechanics at the principal box

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved actual-Wilson items marked **OPEN**.

**Errata note:** the `2 sqrt(3) pi` harmonic oscillation and its crossings quoted below use the doubled holonomy domain `|alpha| <= sqrt(3) pi`; on the period-`pi` adjoint/Weyl cell the local harmonic value is `sqrt(3) pi = 5.441398` with crossings `0.053345` and `0.213381`, and the full one-loop holonomy oscillation is `2.066494` (`ERRATA.md`, `TORON_REFEREE.md`, `TWISTED_SPECTRA_REFEREE.md`). The variational constant-mode obstruction at `beta >= 0.21` is unaffected.

---

## 0. Verdict at a glance

1. **Exact full non-adiabatic constant-mode Hamiltonian (`PROVED` algebra in the constant-link sector; Wilson transfer `PROOF SKETCH WITH GAPS`).** Fix the principal box of `PRINCIPAL_BOX_ATTACK`: spatial lattice side \(n_s=2Ns\) (physical \(L=2s\)), time extent \(Ns\) (physical time \(s=L/2\)), spacing \(a_N=1/N\), and tune \(\beta_N\to\infty\) with \(\beta_{\rm eff}(s)=O(1)\). On constant-in-space links \(g_j(t)\in SU(2)\), write \(g_j=\exp(i\,v_j\!\cdot\!\sigma/n_s)\) near identity with \(v_j=(\alpha_j,Z_j^1,Z_j^2)\in\mathbb R^3\). The exact lattice commutator term has the scaling limit
   \[
   n_s^4\Bigl(1-\tfrac12\Re\Tr[g_i,g_j]^\dagger\Bigr)\longrightarrow 2\,|v_i\times v_j|^2,
   \qquad W(V):=\sum_{1\le i<j\le3}|v_i\times v_j|^2
   =\frac12\Bigl[(\Tr G)^2-\Tr G^2\Bigr],\quad G=VV^T .
   \tag{0.1}
   \]
   Hence, in dimensionless units \(\widehat H=sH\), the full non-adiabatic constant-mode problem is the 9D (quotiented by \(SO(3)\)) matrix quantum mechanics
   \[
   \widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta\,W(V),
   \qquad V=(v_1,v_2,v_3)\in(\mathbb R^3)^3,
   \tag{0.2}
   \]
   acting on \(SO(3)\)-left-invariant (physical, functions of \(G=VV^T\)) wavefunctions; here \(\beta=\beta_W\) in the bare constant-link lattice sector and \(\beta=\beta_{\rm eff}(s)\) after the principal RG replacement (`PROOF SKETCH WITH GAPS`). This is the exact non-adiabatic replacement for the harmonic/adiabatic normal-mode truncation of `TORON_DYNAMICS`/`TORON_PRINCIPAL`; it retains the quartic \(Z^4\) terms and the exact non-adiabatic coupling.

2. **Correction bundle to the harmonic/BO normal-mode analysis (`PROVED` in the reduced model; `checks.log` §1-§2).**
   - The exact off-Cartan quadratic form at a commuting triple with \(|\alpha|=:a>0\), after the tilt gauge \(\sum_i\alpha_i Z_i=0\) and residual \(U(1)\) quotient, is a **4-dimensional** isotropic oscillator with
     \[
     \widehat H_M=-\frac{1}{4\beta}\Delta_M+\beta\Bigl(a^2\Tr M^TM+(\det M)^2\Bigr),\qquad M\in\mathbb R^{2\times2},
     \tag{0.3}
     \]
     restricted to \(SO(2)\)-invariant states. The physical normal frequency is
     \[
     \omega(\alpha)=\frac{2|\alpha|}{L}\qquad(\text{not }\sqrt2|\alpha|/L),
     \tag{0.4}
     \]
     and the invariant four-dimensional oscillator ground energy is \(E_{\rm harm}(\alpha)=2\omega=4|\alpha|/L\), i.e.
     \[
     s\,E_{\rm harm}(\alpha)=2|\alpha|
     \qquad(\text{not }3|\alpha|/(2\sqrt2)).
     \tag{0.5}
     \]
     The exact normal thermal trace is the \(U(1)\)-singlet projection
     \[
     Z_{\rm fast}^{\rm inv}(u)=\frac{1}{2\pi}\int_0^{2\pi}\!\!\frac{d\theta\,e^{2u}}{4(\cosh u-\cos\theta)^2}
     =\frac{e^{2u}\cosh u}{4\sinh^3 u},\qquad u=s\omega=|\alpha|,
     \tag{0.6}
     \]
     with ground weight \(1\) and first invariant excitation \(4e^{-2u}\) (gap \(2|\alpha|\); not the 3-mode product \(\prod_{r=1}^3[2\sinh(\omega s/2)]^{-1}\)).
   - The torus \(T^3/W\) has \(\alpha_j\in[-\pi,\pi]\) (period \(2\pi\), global Weyl) and maximum \(|\alpha|=\sqrt3\,\pi\); hence the harmonic zero-point potential oscillation is
     \[
     \operatorname{osc}\bigl(sE_{\rm harm}\bigr)=2\sqrt3\,\pi=10.882796\ldots
     \qquad(\text{not }3\sqrt6\,\pi/8=2.88574\ldots).
     \tag{0.7}
     \]
     The Hessian of the exact commutator potential vanishes **only at \(V=0\)** (all holonomies \(+I\)); the other seven points with holonomies \(\pm I\) have positive stiffness \(|v|=\pi\) or \(\sqrt2\pi,\sqrt3\pi\) and are not zeros of \(E_f\) (`checks.log` §1; correction to `TORON_DYNAMICS` (2.5), `TORON_PRINCIPAL` (3.3)).
   - Since the exact potential satisfies \(W(V)\ge |\alpha|^2\Tr M^TM\) pointwise, the exact non-Gaussian transverse ground energy obeys
     \[
     E_f^{\rm exact}(\alpha,\beta)\ge 2|\alpha|,
     \tag{0.8}
     \]
     and the Gaussian trial \(\chi_\sigma(M)=e^{-\Tr M^TM/(2\sigma^2)}\) (which is \(SO(2)\)-invariant) gives the upper bound
     \[
     E_f^{\rm exact}(\alpha,\beta)\le \min_{\sigma>0}\Bigl[\frac{1}{2\beta\sigma^2}+2\beta|\alpha|^2\sigma^2+\frac{\beta\sigma^4}{2}\Bigr].
     \tag{0.9}
     \]
     At \(\beta=1\): \(E_f^{\rm exact}(0,1)\le0.94494\), \(E_f^{\rm exact}(\sqrt3\pi,1)\le10.88701\), so the exact transverse zero-point potential has oscillation between \(\approx9.94\) and \(10.887\) - non-Gaussianity **raises** the minimum and does not lower the barrier relative to (0.7).
   - The corrected harmonic zero-point potential alone has oscillation \(2\sqrt3\pi\), which equals \(\Omega_{\rm crit}(\beta)\) at \(\beta=0.462289\) and \(\Omega_{\rm crit}^0(\beta)\) at \(\beta=1.849156\) (`NUMERICAL`, `checks.log` §2). Thus at \(\beta=O(1)\) its oscillation is below the all-sector free-rotor threshold \(\Omega_{\rm crit}(1)=12.092\), but *above* the zero-flux threshold \(\Omega_{\rm crit}^0(1)=9.837\); the zero-point potential cannot be dismissed at \(\beta=1\) by the crude oscillation bound alone.

3. **Full non-adiabatic variational obstruction (`PROVED` min-max + exact Gaussian moments; `NUMERICAL` Ritz diagonalisation; `COUNTEREXAMPLE` in the reduced constant-mode model).** Take the \(K\)-dimensional gauge-invariant trial family \(F_i(V)=P_i(G)e^{-a\Tr G}\) with \(P_i\) polynomials in \(G=VV^T\), and let \(\lambda_0\le\cdots\le\lambda_{K-1}\) be the generalized Rayleigh-Ritz eigenvalues of (0.2). Courant-Fischer and \(\widehat H_{\rm cl}\ge0\) give
   \[
   E_j\le \lambda_j\ (j<K),\qquad
   \theta_{\rm cl}(\beta)=\sum_{j\ge1}e^{-E_j}\ge
   B_K(\beta):=\sum_{j=1}^{K-1}e^{-\lambda_j}.
   \tag{0.10}
   \]
   - **K=2 analytic certificate (`PROVED`):** with \(P_0=1,\ P_1=\Tr G\), closed-form Gamma moments give \(R_1(1)=5.77982\) at \(a=1.10235\), so \(\theta_{\rm cl}(1)\ge e^{-5.77982}=3.09\times10^{-3}=25.3\,\delta\); \(R_1(0.3)=8.63393\) (\(1.46\,\delta\)); the threshold \(R_1=\log(1/\delta)=9.010852\) is at
     \[
     \beta_c^{(2)}=0.263904\ldots .
     \tag{0.11}
     \]
   - **K=4/7 explicit certificates (`PROVED` matrices, `NUMERICAL` eigenvalues):** basis \(\{1,e_1,e_2,e_1^2\}\) with \(a=0.31\) at \(\beta=0.21\) gives \(B_4=1.3498\times10^{-4}=1.106\,\delta\); at \(\beta=0.25,0.3,0.5,1,10\): \(B_4/\delta=1.848,3.075,10.99,41.60,974.3\). At \(\beta=1\) the 7-state basis \(\{1,e_1,e_2,e_3,e_1^2,e_1e_2,e_1^3\}\), \(a=1.2\), gives
     \[
     (\lambda_0,\ldots,\lambda_6)=(3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116),
     \tag{0.12}
     \]
     \(B_7=6.4567\times10^{-3}=52.89\,\delta\), and \(E_1-E_0\le\lambda_1=5.2525<9.0109\). The explicit K=4 certificate establishes failure for every \(\beta\ge0.21\); below \(0.21\) these trial spaces stop certifying failure.
   - Consequently the **full non-adiabatic constant-mode model fails \((B^\circ)\) for every \(\beta\ge0.21\)** (explicit \(K=4\) certificate; local flat chart; with a smooth compact-domain cutoff controlled for \(\beta\ge0.25\)), and by the analytic K=2 certificate for every \(\beta\ge0.2639\). In particular at \(\beta_{\rm eff}=1\) the complete non-adiabatic toron zero-mode trace is at least \(6.46\times10^{-3}\), **53× above \(\delta=1.2208\times10^{-4}\)**; the first excited gap is at most \(5.25/s\), far below the required \(9.01/s\). The full non-adiabatic integration does **not** lift \((B^\circ)\) at the principal crossover.

4. **Non-adiabatic oscillation obstruction for an added holonomy potential (`PROVED` model; `PROVED-CONDITIONAL` for Wilson).** If one adds to (0.2) any bounded \(SO(3)\)-invariant potential \(U\) with dimensionless oscillation \(\Omega=s(\sup U-\inf U)\) (in \(\widehat H\)-units), then on the same trial subspace \(E_j(\widehat H_{\rm cl}+U)-E_0(\widehat H_{\rm cl}+U)\le\lambda_j+\Omega\), hence
   \[
   \theta(\beta,U)\ge e^{-\Omega}B_K(\beta).
   \tag{0.13}
   \]
   Therefore failure persists whenever \(\Omega<\log(B_K(\beta)/\delta)\): with K=7 at \(\beta=1\), every added potential with \(\Omega<3.968\) cannot lift; with K=4 the allowed oscillation is \(3.73\) at \(\beta=1\), \(2.40\) at \(0.5\), \(1.12\) at \(0.3\), \(6.88\) at \(10\) (`NUMERICAL`). This extends `TORON_PRINCIPAL`'s bounded-oscillation theorem from the adiabatic rotor to the full non-adiabatic 9D zero-mode problem (with a smaller explicit allowance than the free-rotor value \(12.09\), because the exact transverse zero-point energy already absorbs much of the trace budget).

5. **Lifting/lowering threshold (`PROVED` asymptotic + `NUMERICAL`).** As \(\beta\downarrow0\), \(\widehat H_{\rm cl}=(4\beta)^{-1}(-\Delta_V)+\beta W\) has kinetic gaps \(\Delta\lambda_1/(4\beta)\to\infty\) on the compact quotient, so \(\theta_{\rm cl}\to0\) and \((B^\circ)\) holds for sufficiently small \(\beta\). Combined with item 3, the true lifting threshold of the full constant-mode model is confined to
   \[
   0<\beta_{\rm lift}^{\rm true}\le 0.25
   \tag{0.14}
   \]
   for the compact constant-mode model (\(\le0.21\) in the local flat chart, exploratory optimum near \(0.20\)), i.e. below the strong-coupling end, far from \(\beta_{\rm eff}=O(1)\). Conversely at large \(\beta\to\infty\), the trial states localise in the central quartic well and have \(E_j=O(\beta^{-1/3})\to0\), so the same variational obstruction grows (at \(\beta=10\), \(B_4/\delta=974\), and \(B_K\to K-1\) as \(\beta\to\infty\)); the full non-adiabatic constant-mode sector fails at all large \(\beta\) as well, consistent with the free-rotor weak-coupling divergence.

6. **Actual 4D SU(2) Wilson status.** Everything in (0.1)-(0.13) is `PROVED`/`NUMERICAL` in the constant-link zero-mode quantum mechanics (bare \(\beta_W\)), and transfers to the principal renormalised zero-mode model with \(\beta\to\beta_{\rm eff}(s)\) only conditionally on the standard principal holonomy reduction (P\(_{\rm hol}\): common running coupling for temporal kinetic and commutator terms; nonzero modes integrated out into a bounded effective potential \(U\)). In actual 4D SU(2) Wilson the nonperturbative \(V_{\rm eff}^{(s)}\) and its oscillation/coupling to nonconstant modes remain **OPEN**; an escape at \(\beta_{\rm eff}=O(1)\) would need a nonzero-mode potential of dimensionless oscillation above the item-4 bound (at least \(\gtrsim4/s\) at \(\beta=1\) from our trial states, and larger if more states are added), not supplied by any controlled calculation here. No unconditional counterexample to actual Wilson and no a breakthrough claim are made.

---

## 1. Exact constant-mode reduction and scaling limit

### 1.1 Exact lattice constant-link action (`QUOTE`/`PROVED`)

Use the principal box of `PRINCIPAL_BOX_ATTACK` §1: \(a_N=1/N\), spatial side \(L_N=2Ns\) (\(n_s=2Ns\) links, physical \(L=2s\)), time extent \(T_N=Ns\) (\(n_t=Ns\)), and \(\beta_N\to\infty\) with \(\beta_{\rm eff}(s)=c_1(\ell(\beta_N)-\log(Ns))=O(1)\). For constant-in-space links \(U_i(\tau,x)=g_i(\tau)\in SU(2)\), the Wilson action is exactly (`TORON_DYNAMICS` (1.1))
\[
S_{\rm const}=\beta_W\sum_\tau\Bigl\{
n_s^3\sum_{j=1}^3\bigl(1-\tfrac12\Re\Tr[g_j(\tau+1)g_j(\tau)^\dagger]\bigr)
+n_s^3\sum_{1\le i<j\le3}\bigl(1-\tfrac12\Re\Tr[g_i(\tau),g_j(\tau)]\bigr)
\Bigr\},
\tag{1.1}
\]
with \([g_i,g_j]=g_ig_jg_i^\dagger g_j^\dagger\). Write \(g_j=\exp(i\,v_j\!\cdot\!\sigma/n_s)\) near the identity, where \(v_j=(\alpha_j,Z_j^1,Z_j^2)\); on a commuting triple \(v_j=(0,0,\alpha_j)\) the physical holonomy \(g_j^{n_s}=\exp(i\alpha_j\sigma^3)\) has eigenangle \(\alpha_j\), and the flat kinetic term is
\[
\widehat H_{\rm kin}=-\frac{1}{4\beta_W}\sum_j\partial_{v_j}^2
\quad\Longrightarrow\quad -\frac{1}{4\beta_W}\Delta_\alpha\quad\text{on the commuting torus},
\tag{1.2}
\]
matching \(x=1/(4\beta_{\rm eff})\) of `TORON_PRINCIPAL` (1.2).

### 1.2 Exact commutator limit (`PROVED` algebra; `checks.log` §1)

Since \(X_j=v_j\!\cdot\!\sigma/n_s\), \(g_ig_jg_i^{-1}g_j^{-1}=\exp(i[X_i,X_j]+O(n_s^{-3}))\) with
\[
[X_i,X_j]=\frac{2i}{n_s^2}(v_i\times v_j)\!\cdot\!\sigma,
\qquad
1-\tfrac12\Re\Tr[g_i,g_j]^\dagger
=1-\cos\!\Bigl(\frac{2|v_i\times v_j|}{n_s^2}\Bigr)+O(n_s^{-6})
=\frac{2|v_i\times v_j|^2}{n_s^4}+O(n_s^{-8}).
\tag{1.3}
\]
Multiplying by \(n_s^4\) gives (0.1). Numerically `checks.log` §1: at \(v_1=(0.7,-0.4,1.1)\), \(v_2=(-0.3,0.8,0.5)\), \(n_s^4(1-\frac12\Re\Tr)=3.644973\) at \(n_s=1000\) vs \(2|v_1\times v_2|^2=3.644800\), and the second derivative of \(W\) at \(v_1=(0,0,a),v_2=(Z,0,0)\) is \(4a^2\), i.e. \(W=2a^2Z^2+O(Z^4)\) in the \(n_s^4(1-\frac12\Re\Tr)\) normalisation, equivalently \(W_{\rm our}=\frac12n_s^4(1-\frac12\Re\Tr)\to\sum|v\times v|^2\). This factor 2 (and the factor 2 in the normal frequency below) corrects `TORON_DYNAMICS` (2.1)-(2.5).

The spatial potential is
\[
V_{\rm sp}=\frac{1}{a_N}\,\beta_W n_s^3\sum_{i<j}(1-\tfrac12\Re\Tr[g_i,g_j]^\dagger)
\longrightarrow \frac{2\beta_W}{L}\sum_{i<j}|v_i\times v_j|^2,
\qquad L=2s,
\tag{1.4}
\]
so \(\widehat H_{\rm sp}=sV_{\rm sp}=\frac{L}{2}\frac{2\beta_W}{L}W=\beta_W W\). Together with (1.2) this proves (0.2) with \(\beta=\beta_W\) in the constant-link scaling limit; replacing \(\beta_W\) by the running \(\beta_{\rm eff}(s)\) is the principal holonomy reduction `PROOF SKETCH WITH GAPS`.

The physical invariance group is simultaneous conjugation \(g_i\mapsto hg_ih^{-1}\), which in the Lie-algebra chart is \(SO(3)\) acting on all \(v_i\) simultaneously. Therefore physical wavefunctions are \(SO(3)\)-invariant functions of \(V\); equivalently functions of the Gram matrix \(G=VV^T\) (six variables). Functions of \(G\) are automatically even under the Weyl inversion \(v_i\mapsto-v_i\). The physical gauge-invariant inner product is the restriction of the flat measure \(dV\) on \(V\) to invariant functions (equivalently the quotient measure weighted by orbit volume); all Gaussian integrals below use this exact measure. The underlying constant-mode quotient is compact; periodic/large-gauge identifications occur at distance \(O(\pi)\)-\(2\pi\) in the \(v\)-coordinates, so wavefunctions localised near \(V=0\) and cut off before the nearest identification descend to physical states. In the commuting variables the induced kinetic operator is the flat torus Laplacian (1.2).

---

## 2. Exact normal-mode problem: correction of the harmonic/BO analysis

### 2.1 Gauge-fixed normal Hamiltonian and exact harmonic spectrum (`PROVED`; `checks.log` §1)

At a generic commuting triple choose the common axis along \(T^3\) and write \(v_i=(Z_i,\alpha_i)\), \(Z_i\in\mathbb R^2\), \(\alpha\in\mathbb R^3\setminus\{0\}\). Then exactly
\[
W(V)=\sum_{i<j}\Bigl[\,|\alpha_i Z_j-\alpha_j Z_i|^2
+(Z_i^1Z_j^2-Z_i^2Z_j^1)^2\,\Bigr].
\tag{2.1}
\]
The two tilt gauge directions are \(\alpha\cdot Z=0\); impose this slice and identify the remaining four coordinates as a \(2\times2\) real matrix \(M\) (rows indexed by an orthonormal basis of \(\alpha^\perp\), columns by the two off-Cartan generators). Then (2.1) becomes
\[
W=| \alpha|^2\Tr(M^TM)+(\det M)^2,
\tag{2.2}
\]
and the residual gauge group is \(SO(2)\) acting by right multiplication \(M\mapsto MR(\theta)\). The kinetic operator is \(-\frac{1}{4\beta}\Delta_M\) on this slice, so the fixed-\(\alpha\) normal Hamiltonian is exactly (0.3). Its quadratic part is the 4D isotropic oscillator of frequency \(\omega=2a/L\) (physical), with dimensionless gap \(a=|\alpha|\) per coordinate and \(SO(2)\)-invariant ground energy \(2a\) in \(\widehat H\)-units. The invariant thermal trace is (0.6): check `checks.log` §1 gives \((Z_{\rm fast}^{\rm inv}(u)-1)/e^{-2u}\to4\).

This corrects three points in the earlier harmonic/BO notes:
- \(\omega=\sqrt2|\alpha|/L\to 2|\alpha|/L\) (factor \(\sqrt2\), from the missing factor 2 in `TORON_DYNAMICS` (2.1)/(2.5));
- the invariant ground of the 4D normal oscillator is \(2\omega\), not \(\frac32\omega\) of three uncoupled normals (`TORON_PRINCIPAL` (3.3));
- the Hessian is positive at all collinear triples except \(V=0\); the seven other points with holonomies \(\pm I\) have \(|v|=\pi,\sqrt2\pi,\sqrt3\pi\) and are not zeros of \(E_f\) (`TORON_DYNAMICS` §2.1 statement that the Hessian vanishes at eight central points is incorrect). Consequently the oscillation variable is \(|\alpha|\in[0,\sqrt3\pi]\), not \([0,\sqrt3\pi/2]\).

### 2.2 Exact non-Gaussian transverse ground energy (`PROVED` bounds; `NUMERICAL` table)

Equation (2.2) gives the operator inequality
\[
H_M(\alpha,\beta)\ge -\frac{1}{4\beta}\Delta_M+\beta|\alpha|^2\Tr(M^TM)
\quad\Longrightarrow\quad
E_f^{\rm exact}(\alpha,\beta)\ge 2|\alpha|,
\tag{2.3}
\]
so the quartic determinant term can only raise the transverse zero-point potential; it cannot lower it. The \(SO(2)\)-invariant Gaussian trial of width \(\sigma\) gives (0.9); minimising over \(y=\sigma^2>0\) solves \(2\beta^2y^3+4\beta^2|\alpha|^2y^2-1=0\). `checks.log` §2 gives at \(\beta=1\): \(E_f(0)\le0.94494\), \(E_f(\sqrt3\pi)\le10.88701\), and at \(\beta=10\): \(0.43860\) and \(10.88322\); the harmonic lower bound is \(2|\alpha|\) with maximum \(2\sqrt3\pi=10.88280\). Thus the exact non-Gaussian oscillation is trapped in roughly \([9.94,10.89]\) at \(\beta=1\), still far below the free-rotor threshold \(12.09\) for the all-sector trace, and nearly equal to the corrected harmonic value.

At the level of the *adiabatic effective potential* the corrected oscillation \(2\sqrt3\pi\) crosses \(\Omega_{\rm crit}(\beta)\) at \(\beta=0.462289\) and \(\Omega_{\rm crit}^0(\beta)\) at \(\beta=1.849156\): so the exact transverse zero-point potential alone could in principle lift the all-sector free-rotor trace only for \(\beta<0.462\), and zero-flux only for \(\beta<1.85\). The full non-adiabatic variational bound of §3 is stronger: it proves failure for all \(\beta\ge0.21\) (all sectors, including the zero-flux-type local states), so the lift window is narrower still.

---

## 3. Variational obstruction for the full non-adiabatic 9D problem

### 3.1 Min-max theorem (`PROVED` model)

Let \(\widehat H_{\rm cl}(\beta)\) be (0.2) on the local chart (or compact quotient with a smooth cutoff; see §3.4), with eigenvalues \(0\le E_0\le E_1\le\cdots\). For any \(K\)-dimensional subspace \(\mathcal S\subset L^2_{\rm inv}\) and any orthonormal basis \(F_0,\dots,F_{K-1}\) of \(\mathcal S\), let \(\lambda_0\le\cdots\le\lambda_{K-1}\) be the eigenvalues of the generalized Rayleigh-Ritz matrix \(H_{ij}=\langle F_i,\widehat H_{\rm cl}F_j\rangle\), \(S_{ij}=\langle F_i,F_j\rangle\). Courant-Fischer gives \(E_j\le\lambda_j\) for \(j<K\), and \(\widehat H_{\rm cl}\ge0\) gives \(E_0\ge0\). Hence
\[
\theta_{\rm cl}(\beta)=\sum_{j\ge1}e^{-E_j}
\ge\sum_{j=1}^{K-1}e^{-E_j}
\ge\sum_{j=1}^{K-1}e^{-\lambda_j}=B_K(\beta).
\tag{3.1}
\]
If \(B_K(\beta)>\delta=e^{1/8192}-1=1.22077763\times10^{-4}\), then \((B^\circ)\) fails (`PROVED` for the model at each explicit matrix/eigenvalue certificate; eigenvalues below are obtained by exact symbolic moments plus double-precision diagonalisation).

### 3.2 Trial functions and exact moments

Take \(F_i(V)=P_i(G)e^{-a\Tr G}\) with \(G=VV^T\) and real polynomials \(P_i\). These are \(SO(3)\)-invariant. Under \(|F|^2\propto e^{-2a\Tr G}=e^{-2a|V|^2}\), the nine entries of \(V\) are i.i.d. Gaussians of variance \(\sigma^2=1/(4a)\); all needed integrals are exact Gaussian moments of \(G\) (Wick/Isserlis). The gradient is computed from \(\partial F/\partial V_{ia}=2[(S_{\!P}-aP I)V]_{ia}\), \(S_{\!P}=\partial P/\partial G\) symmetric. `checks.py` implements this symbolically/numerically and verifies the invariant-basis K=2 values against the closed-form radial basis \(\{e^{-as},se^{-as}\}\), \(s=\Tr G\), to \(3\times10^{-14}\).

### 3.3 Explicit variational certificates (`PROVED` local chart; `NUMERICAL` table, `checks.log` §3)

**K=2 closed form.** For \(P_0=1,P_1=\Tr G\), the matrices are explicit Gamma functions; minimising \(\lambda_1\) over \(a\) gives:

\[
\begin{array}{c|c|c|c|c}
\beta & a_{\rm opt} & \lambda_0 & \lambda_1 & e^{-\lambda_1}/\delta\\ \hline
1.0 & 1.10235 & 3.36908 & 5.77982 & 25.31\\
0.5 & 0.69312 & 4.24503 & 7.28216 & 5.633\\
0.3 & 0.49334 & 5.03295 & 8.63393 & 1.458\\
0.25& 0.43755 & 5.34804 & 9.17490 & 0.849\\
0.2 & 0.37736 & 5.76086 & 9.88337 & 0.418
\end{array}
\tag{3.2}
\]

The threshold \(e^{-\lambda_1}=\delta\) is \(\beta_c^{(2)}=0.263904\ldots\). At \(\beta=1\), \(\theta_{\rm cl}\ge3.09\times10^{-3}\) and \(E_1-E_0\le\lambda_1=5.780<9.0109\).

**K=4 basis \(\{1,e_1,e_2,e_1^2\}\).** Using exact moments of \(G\):

\[
\begin{array}{c|c|c|c|c}
\beta & a & (\lambda_0,\ldots,\lambda_3) & B_4/\delta & \log(B_4/\delta)\\ \hline
1.0 & 1.2 & (3.2809,5.4550,7.3615,8.6887) & 41.60 & 3.728\\
0.5 & 0.568 & (4.1440,6.6937,9.1934,13.696) & 10.99 & 2.397\\
0.3 & 0.400 & (4.9154,7.9365,10.934,16.444) & 3.075 & 1.123\\
0.25 & 0.350 & (5.2260,8.4356,11.665,17.743) & 1.848 & 0.614\\
0.21 & 0.310 & (5.5400,8.9418,12.386,18.929) & 1.106 & 0.101\\
10.0 & 3.900 & (1.5314,2.4748,3.4801,5.5346) & 974.3 & 6.882
\end{array}
\tag{3.3}
\]

The delivered K=4 certificate at \(\beta=0.21\) gives \(B_4/\delta=1.106>1\); the same grid at \(\beta=0.2\) (not included in `checks.py`) gives \(B_4/\delta=0.956<1\), so the K=4 threshold lies between \(0.20\) and \(0.21\) (`NUMERICAL`).

**K=7 at \(\beta=1\), \(a=1.2\), basis \(\{1,e_1,e_2,e_3,e_1^2,e_1e_2,e_1^3\}\).**
\[
(\lambda_0,\ldots,\lambda_6)=(3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116),
\tag{3.4}
\]
\[
B_7=6.4567\times10^{-3}=52.89\,\delta,
\qquad E_1-E_0\le5.2525<9.01085.
\tag{3.5}
\]
Thus at \(\beta=1\) the full non-adiabatic constant-mode sector has at least \(0.00646\) thermal trace at \(s\), 53× above the \((B^\circ)\) budget. The exact first gap is at most \(5.25/s\), parametrically below the required \(9.01/s\).

### 3.4 Compactification/cutoff and added potential (`PROOF SKETCH WITH GAPS` / `PROVED`)

The trial functions are localised in the flat chart near \(V=0\). On the compact constant-mode quotient, periodic/large-gauge identifications occur at distance at least \(\sim2\pi\) in the \(v\)-components; multiply by a smooth \(SO(3)\)-invariant cutoff equal to 1 on \(|v_i|\le2.8\) and 0 for \(|v_i|\ge3.4\) (before any identification). For \(\beta\ge0.25\), \(a_{\rm opt}\ge0.35\), the Gaussian tail under \(|F|^2\) beyond \(|v_i|=2.8\) is below \(1.2\times10^{-2}\) per vector (total tail weight \(<0.036\)), and the cutoff kinetic cost (gradient squared \(\lesssim(1.5/0.6)^2=6.25\), times \(1/(4\beta)\le1\) and tail weight \(<0.036\)) is below \(0.23\) in \(\widehat H\)-units, against the margin \(\log(B_4/\delta)=0.614\) at \(\beta=0.25\) and larger at \(\beta>0.25\). At \(\beta=0.21\) the margin is only \(0.10\), so we state \(\beta\in[0.21,0.25)\) as a local-chart certificate and \(\beta\ge0.25\) as a compact-domain certificate; the K=4 threshold lies between \(0.20\) and \(0.21\) in the local chart.

**Added bounded potential.** Let \(U\) be bounded, \(SO(3)\)-invariant on the zero-mode configuration space, and let \(\Omega=s(\sup U-\inf U)\) in \(\widehat H\)-units. On the trial subspace every expectation of \(U\) lies in \([\inf U,\inf U+\Omega]\). Min-max on the same \(K\)-dimensional subspace gives \(E_j(\widehat H_{\rm cl}+U)\le\lambda_j+\inf U+\Omega\), while \(E_0\ge\inf U\). Hence \(E_j-E_0\le\lambda_j+\Omega\) and (0.13) follows. If \(U\) is singular (e.g. a repulsive stratum potential), the Dirichlet/cube argument of `TORON_DYNAMICS` Theorem 4.1 extends (0.13) with the same \(K\)-state bound on a regular subdomain; we leave the full singular-\(U\) case as `PROOF SKETCH WITH GAPS`.

---

## 4. Lifting versus obstruction at the principal box

1. **Full non-adiabatic constant-mode model: obstruction at the principal crossover (`COUNTEREXAMPLE` reduced model).** At \(\beta=1\) (the generic principal value), the full zero-mode quantum mechanics has \(\theta\ge0.00646\gg\delta\); equivalently the gap (relative to ground) is bounded above by \(5.25/s<9.01/s\). Non-adiabatic mixing, the quartic \(\det M\) term and the exact \(SU(2)\) Haar/gauge structure do not lift \((B^\circ)\). The same holds for every \(\beta\ge0.21\) with explicit \(K=4\) certificate, and for every \(\beta\ge0.2639\) with the closed-form \(K=2\) certificate. At large \(\beta\), the ground localises in the quartic well at \(V=0\) with energy \(O(\beta^{-1/3})\) and the bound grows without limit (\(B_4\to3\)); there is no weak-coupling escape either.
2. **Where lifting can occur.** As \(\beta\downarrow0\), \(\widehat H_{\rm cl}\to(4\beta)^{-1}(-\Delta_V)\) on the compact quotient, whose first nonzero eigenvalue is a positive constant; hence \(\theta_{\rm cl}(\beta)\to0\) and \((B^\circ)\) holds for sufficiently small \(\beta\). Thus a genuine lifting threshold \(\beta_{\rm lift}^{\rm true}\) exists and is bounded above by \(0.25\) for the compact constant-mode model (\(\le0.21\) in the local flat chart, exploratory optimum near \(0.20\)). For orientation, the corrected harmonic zero-point potential alone has oscillation \(2\sqrt3\pi=10.883\), which crosses \(\Omega_{\rm crit}\) at \(\beta=0.462\) and \(\Omega_{\rm crit}^0\) at \(1.849\); these are only adiabatic necessary thresholds and are superseded by the full non-adiabatic bound \(0.21\). The exact non-Gaussian transverse ground energy satisfies \(E_f^{\rm exact}\ge2|\alpha|\) and has Gaussian upper bound \(10.887\) at \(\sqrt3\pi\) (\(\beta=1\)), so it is *higher*, not lower, than the corrected harmonic barrier; non-Gaussianity shrinks the lift window rather than opening one.
3. **What would be needed to lift at \(\beta=O(1)\).** By (0.13), any additional bounded holonomy potential from nonzero modes must have oscillation at least \(\Omega>\log(B_K(\beta)/\delta)\): at \(\beta=1\), \(\Omega>3.97/s\) from K=7 (and \(>3.73/s\) from K=4); at \(\beta=0.5\), \(>2.40/s\); at \(\beta=10\), \(>6.88/s\). These are weaker than the free-rotor bound \(12.09/s\) because the exact transverse zero-point energy already consumes much of the thermal budget; additional delocalised holonomy trial states would raise the required \(\Omega\) further toward the free-rotor value. No controlled Wilson calculation produces such a potential; at \(\beta_{\rm eff}=O(1)\) it is precisely the unknown nonperturbative \(V_{\rm eff}\).

---

## 5. Status for actual 4D SU(2) Wilson and limitations

- **`PROVED` (constant-link/zero-mode model, local chart):** exact scaling-limit Hamiltonian (0.2); commutator identity (1.3); exact normal-mode Hamiltonian (0.3), frequency (0.4), invariant ground energy (0.5), invariant thermal trace (0.6), oscillation (0.7), pointwise lower bound (2.3), Gaussian upper bound (0.9); min-max variational theorem (3.1) and added-potential bound (0.13); explicit \(K=2\) certificate and threshold \(0.263904\); exact moment matrices reproducing all listed Ritz eigenvalues.
- **`NUMERICAL`:** optimized K=2 threshold \(\beta_c^{(2)}=0.263904\); K=4 certificate at \(\beta=0.21\) and its table; K=7 Ritz values at \(\beta=1\); Gaussian transverse bounds; harmonic crossing couplings \(0.462289,1.849156\); all decimal roots.
- **`PROVED-CONDITIONAL`:** transfer of the obstruction/threshold to principal SU(2) Wilson under (P\(_{\rm hol}\)): the minimal renormalised zero-mode Hamiltonian is (0.2) with \(\beta=\beta_{\rm eff}(s)\), any additional nonconstant-mode effect is a bounded \(SO(3)\)-invariant potential \(U\), and (0.13) applies. Also conditional on the standard constant-holonomy/renormalised coupling reduction of `PRINCIPAL_BOX_ATTACK` §2.3.
- **`PROOF SKETCH WITH GAPS`:** derivation of the renormalised zero-mode EFT with a common \(\beta_{\rm eff}\) for kinetic and commutator terms from actual 4D Wilson; compactification/cutoff transfer at \(\beta\in[0.21,0.25)\); singular-\(U\) extension; coupling to nonzero spatial momentum modes and glueball/flux sectors; one-loop/two-loop matching of the commutator coefficient.
- **`COUNTEREXAMPLE` (reduced model):** the full non-adiabatic constant-mode model itself violates \((B^\circ)\) at every \(\beta\ge0.21\), including \(\beta=1\) by a factor 53 in trace and gap \(\le5.25/s\); this is a counterexample to using the unsuppressed toron zero-mode sector to satisfy \((B^\circ)\) at the principal crossover.
- **`OPEN` (actual Wilson):** actual 4D SU(2) \((B^\circ)\), \((B_{\rm tun})\), E, S1\(_5\); the nonperturbative \(V_{\rm eff}^{(s)}\) and its oscillation; whether nonzero modes plus confinement produce a potential above the \(\Omega\) thresholds (0.13). The present note does not disprove actual Wilson \((B_{\rm tun})\) and does not claim a candidate result; confinement expectations still allow a large-\(s\) gapped continuum to satisfy \((B_{\rm tun})\) as in `PRINCIPAL_BOX_ATTACK` §2.2, while the constant-mode sector analysed here remains an obstruction at the crossover.

---

## 6. Checks and reproducibility

All files are in the working archive:

- `checks.py` - pure Python 3 stdlib, deterministic, reads no files; ~40 s. Sections:
  0. \(\delta,\log(1/\delta),c_1\), free-rotor table and thresholds \(\beta_{\rm all}^*=0.02472895,\beta_0^*=0.09891581\), identity \(\theta_0(\beta)=\theta_{\rm all}(\beta/4)\).
  1. exact commutator scaling \(n_s^4(1-\frac12\Re\Tr)\to2|v_1\times v_2|^2\), identity \(W=\frac12[(\Tr G)^2-\Tr G^2]\), quadratic Hessian coefficient, harmonic corrections \(\omega=2|\alpha|/L\), invariant ground \(2|\alpha|\), oscillation \(2\sqrt3\pi\), singlet thermal trace asymptotics.
  2. exact quartic transverse bounds, Gaussian minimisation, harmonic crossing couplings.
  3. K=2 Gamma-moment Ritz values and threshold \(\beta_c^{(2)}\); exact Wick/invariant polynomial algebra with consistency check against K=2; K=4 table and K=7 \(\beta=1\) certificate.
- `checks.log` - captured output (`python3 checks.py > checks.log`).
- `TORON_QUANTUM.md` - this note.

Run:
```
cd the working archive
python3 checks.py > checks.log
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
