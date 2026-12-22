# TORON_POTENTIAL - One-loop, instanton, vortex, and glueball contributions to the Wilson holonomy potential at \(\beta_{\rm eff}=O(1)\); test of \(\Omega\ge 9.84\text{-}12.09\) and \(K_{\rm crit}\)

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved items marked **OPEN**.

---

## 0. Verdict at a glance

1. **Scope and status (`PROOF SKETCH WITH GAPS` / OPEN).** A controlled first-principles computation of the *full* Wilson holonomy potential \(V_{\rm eff}^{(s)}(\phi)\) at \(\beta_{\rm eff}=O(1)\) does not exist: at the principal point the running coupling is \(O(1)\), perturbation theory is uncontrolled, and the nonperturbative glueball/vortex/instanton measure is unproved. What is computed here is the **complete one-loop continuum holonomy potential** (all nonzero spatial momenta, exact Epstein-zeta/Poisson evaluation) plus explicit, labelled semiclassical/gapped models for the instanton, thin-vortex, and glueball sectors. The result is a **sharp quantitative obstruction**, not a proof of lift and not an unconditional failure of actual 4D SU(2) Wilson `(B_tun)`/`(B°)`.
2. **Exact one-loop holonomy potential (`PROVED` formula; `NUMERICAL` maxima).** On the principal spatial torus \(T^3\), side \(L=2s\), in a constant Cartan holonomy \(\alpha\in[0,\pi]^3\) modulo Weyl/centre shifts (\(d:=\alpha/\pi\), period \(1\), \(d\sim-d\)), the four charged gluon polarizations (W\(^\pm\), two polarizations each) give the zero-temperature Casimir potential
   \[
   U_{1\ell}(d):=sV_{1\ell}(\alpha)
   =\frac{1}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
     \frac{1-\cos(2\pi\,m\cdot d)}{|m|^4}
   =2\pi\bigl[Z_d(-\tfrac12)-Z_0(-\tfrac12)\bigr],
   \tag{0.1}
   \]
   where \(Z_d(s)=\sum_{n\in\mathbb Z^3}|n+d|^{-2s}\). It is positive, vanishes at centre points \(d\in\mathbb Z^3\), has cusp \(U_{1\ell}\simeq2|\alpha|\) as \(|\alpha|\to0\), and attains its numerical maximum \(2.066494151\ldots\) at \(d=(\tfrac12,\tfrac12,\tfrac12)\). Thus the exact one-loop oscillation is
   \[
   \Omega_{1\ell}:=\operatorname{osc}_M U_{1\ell}=2.0664942\ldots
   \tag{0.2}
   \]
   (`NUMERICAL`, grid + symmetry; rigorous bound \(\Omega_{1\ell}\le 2Z_3(2)/\pi^2=3.350148\) with \(Z_3(2)=16.532316\)). This replaces the homogeneous-mode-only estimate \(3\sqrt6\pi/8=2.885737\) (`QUOTE` report) by the full one-loop result; both are far below \(\Omega_{\rm crit}\sim 8\text{-}13\). One-loop alone cannot lift for \(\beta_{\rm eff}\ge0.0311\) (all sectors) or \(\beta_{\rm eff}\ge0.1243\) (even zero-flux) (`NUMERICAL`).
3. **Threshold window 9.84-12.09 and \(K_{\rm crit}\) tested (`PROVED` oscillator algebra; `NUMERICAL` roots).** At \(\beta_{\rm eff}=1\), \(x=\tfrac14\):
   \[
   \Omega_{\rm crit}(1)=12.09154,\qquad \Omega_{\rm crit}^0(1)=9.83723;
   \tag{0.3}
   \]
   the quoted window is exactly \([\Omega_{\rm crit}^0(1),\Omega_{\rm crit}(1)]\). The full table over \(\beta_{\rm eff}=0.1\text{-}2\) is given in §1. For a localized harmonic well \(U=U_0+\tfrac12 k|\alpha|^2\) at a Weyl-inversion fixed point, the exact Weyl-even 3D oscillator trace \(\theta=\sum_{j\ge1}\binom{2j+2}{2}e^{-2j\omega}\) gives
   \[
   \omega_F=5.4013313,\qquad k_{\rm crit}^{F}=2\omega_F^2\beta_{\rm eff}=58.34876\,\beta_{\rm eff};
   \tag{0.4}
   \]
   at a generic (non-fixed) minimum all oscillator levels are allowed and \(k_{\rm crit}^{G}=204.40584\,\beta_{\rm eff}\). Both dwarf the cube-criterion sufficient-failure thresholds (`QUOTE`/verified report) \(K_{\rm cube}(B^\circ)=8.5226\beta_{\rm eff}\) and \(K_{\rm cube}(E)=3.0197\beta_{\rm eff}\) (the latter for \(\beta\ge0.4\)). The one-loop potential has Lipschitz constant \(2\) (cusp slope), and at \(\beta_{\rm eff}=1\) the report gradient criterion \(TG_{\rm crit}=2.518\) already forces failure for one-loop alone; the oscillation criterion covers all \(\beta_{\rm eff}\gtrsim0.031\).
4. **Instanton/caloron sector (`QUOTE` scaling + model `CONJECTURE`/`NUMERICAL`).** \(S_I=2\pi^2\beta_{\rm eff}\); leading instantons are centre-neutral, and a unit-prefactor holonomy coupling \(U_{\rm inst}=-e^{-S_I}\sum_j\cos(2\alpha_j)\) gives \(\Omega_{\rm inst}=6e^{-2\pi^2\beta_{\rm eff}}\): \(2.23\times10^{-3}\) at \(\beta=0.4\), \(1.61\times10^{-8}\) at \(\beta=1\). Reaching \(\Omega_{\rm crit}\) requires prefactors \(C\ge4.8\times10^3\) (\(\beta=0.4\)) and \(7.5\times10^8\) (\(\beta=1\)), and \(C\ge5.5\times10^9\) at \(\beta=1\) for \(k_{\rm crit}^F\). Only for \(\beta_{\rm eff}\lesssim0.1\) is \(C=O(1\text{-}10)\) enough, precisely where the dilute gas is uncontrolled.
5. **Thin centre-vortex sector (`QUOTE` action + model).** A thin centre-vortex sheet wrapping a spatial torus costs \(2\beta_{\rm eff}n_s^2\), giving at most \(6e^{-2\beta_{\rm eff}n_s^2}\): \(9.1\times10^{-8}\) at \(\beta=1,n_s=3\), and \(\to0\) as \(n_s\to\infty\). Thick vortices are nonperturbative and uncontrolled; a single-sheet model gives at most \(O(6)<\Omega_{\rm crit}\).
6. **Glueball/gapped sector: exact massive-Casimir formula + thermal tradeoff (`PROVED` model formula; `NUMERICAL`).** For one real charged scalar of mass \(M\), \(\mu=M L/(2\pi)=Ms/\pi\),
   \[
   U_1(d;\mu)=\frac{\mu^2}{2}\sum_{m\ne0}\frac{1-\cos(2\pi m\cdot d)}{|m|^2}
   K_2(2\pi\mu|m|),\qquad
   \Omega_1(\mu)\le\Omega_1(0)=\frac{\Omega_{1\ell}}4=0.516624\ldots
   \tag{0.5}
   \]
   (`NUMERICAL`, monotone decreasing in \(\mu\ge0\)). To reach \(\Omega=12.09\) needs \(N_{\rm dof}\ge23.4\) even at \(\mu=0\), and \(5.0\times10^7\) at the single-particle thermal threshold \(\mu=2.868\) where \(e^{-sM}=e^{-\pi\mu}=\delta\). A glueball-exchange cosine \(6e^{-2sm_g}\) is bounded by \(6<\Omega_{\rm crit}\) for all \(m_g\). With the illustrative one-loop relation \(u=s\Lambda=e^{-\beta_{\rm eff}/c_1}\) (\(C_\Lambda=1\)) and \(m_g/\sqrt\sigma=3.8,\ \Lambda/\sqrt\sigma=0.55\), one finds \(sm_g\le1.83\) for \(\beta_{\rm eff}\in[0.05,2]\), so even the lightest glueball thermal weight \(e^{-sm_g}\ge0.16\gg\delta\) and \(\Omega_{\rm glue}\le5.9<\Omega_{\rm crit}\). Suppressing the thermal trace needs \(sm_g\gtrsim9\text{-}12\), i.e. \(u\gtrsim4.3\text{-}5.7\), far outside the positive-\(\beta_{\rm eff}\) one-loop regime.
7. **Combined budget and sharp residual obstruction (`PROVED` subadditivity + oscillation theorem; `PROVED-CONDITIONAL` on holonomy reduction).** Write \(V_{\rm eff}=V_{1\ell}+V_X\). Since \(\operatorname{osc}(V_{1\ell}+V_X)\le\Omega_{1\ell}+\operatorname{osc}(V_X)\), the earlier working reports theorem gives failure whenever \(\operatorname{osc}(V_X)<\Omega_{\rm crit}(\beta_{\rm eff})-\Omega_{1\ell}\) (all sectors; zero-flux analog). Numerically the **nonperturbative piece \(V_X\) alone must supply**
   \[
   \operatorname{osc}(V_X)\ \ge\
   \begin{cases}
   8.5804\ (5.7033), & \beta_{\rm eff}=0.4,\\
   10.0250\ (7.7707), & \beta_{\rm eff}=1,\\
   11.0795\ (8.9424), & \beta_{\rm eff}=2,
   \end{cases}
   \tag{0.6}
   \]
   (all-sector values; zero-flux in parentheses). The sum of all controlled/model pieces (one-loop + unit instanton + \(n_s=3\) thin vortex + exchange glueball) is \(2.9\text{-}7.95<\Omega_{\rm crit}\) for \(\beta_{\rm eff}\ge0.1\), and the shortfall persists by factors \(2\text{-}100\) for the individual nonperturbative mechanisms. At \(\beta_{\rm eff}=0.05\) the uncontrolled model sum can exceed \(\Omega_{\rm crit}\), but every semiclassical model is then invalid (and the free rotor itself still fails).
8. **Bottom line (`OPEN`).** For actual 4D SU(2) Wilson at \(\beta_{\rm eff}=O(1)\), the full \(V_{\rm eff}\) is still **OPEN**. What is proved conditionally is a sharp obstacle: no computable one-loop/instanton/thin-vortex/gapped-gas contribution reaches the required \(\Omega\ge9.84\text{-}12.09\) (residual \(\ge7.77\text{-}11.08\) after one-loop) or the localized-well curvature \(k\ge58.35\beta_{\rm eff}\) (fixed point; \(204.4\beta_{\rm eff}\) generic); an actual lift must come from a genuinely nonperturbative holonomy potential of that size, localized on a Weyl-fixed centre point with that curvature, while not generating low-lying thermal states. No proof of `(B_tun)`/`E` and no counterexample to actual Wilson are claimed; no a breakthrough claim is made.

---

## 1. Principal box, \(V_{\rm eff}\), and the exact thresholds

### 1.1 Definitions (`QUOTE`)

At fixed \(s>0\), take spatial \((2s)^3\), Euclidean time \(s\) (aspect \(2:2:2:1\)), \(a_N=1/N\), and tune \(\beta_N\to\infty\) along \(\ell(\beta_N)=\log N+C(h)+o(1)\). Then (`QUOTE` report (1.1))
\[
\beta_{\rm eff}(s)=c_1(C(h)-\log s)+o(1)=O(1),\qquad c_1=\frac{11}{3\pi^2}=0.3715110067\ldots
\tag{1.1}
\]
and the renormalized holonomy Hamiltonian is (`QUOTE` `PRINCIPAL_BOX_ATTACK` (2.7); reduction `PROOF SKETCH WITH GAPS`)
\[
\widehat H=sH_{\rm hol}^{(s)}=-x\Delta_{T^3/\mathbb Z_2}+U_{\rm eff}(\phi),\qquad
x=\frac{1}{4\beta_{\rm eff}(s)},\quad U_{\rm eff}=sV_{\rm eff}^{(s)}.
\tag{1.2}
\]
Here \(M=T^3/\mathbb Z_2\) has holonomy coordinates \(\alpha\in[0,\pi]^3\) (centre shifts \(\alpha\to\alpha+\pi k\) and Weyl inversion \(\alpha\to-\alpha\); in \(d=\alpha/\pi\) coordinates period \(1\), \(d\sim-d\)). The free Weyl-even spectrum on \(M\) is \(\varepsilon_m=x|m|^2\), \(m\in\mathbb Z^3/\{\pm\}\), with trace \(\theta_{\rm free}(x)=\frac12(\theta_3(x)^3-1)\); zero-flux keeps even momenta, \(\theta_{\rm free}^0(x)=\theta_{\rm free}(4x)\) (`QUOTE` report §1.2).

For bounded measurable \(V\), \(\Omega:=\operatorname{osc}_M U_{\rm eff}\), min-max gives the exact lower bound (`PROVED` report Theorem 2.1)
\[
\theta(s):=\sum_{k\ge1}e^{-s(E_k-E_0)}
\ge e^{-\Omega}\theta_{\rm free}(x)\quad(\text{all}),\qquad
\theta(s)\ge e^{-\Omega}\theta_{\rm free}^0(x)\quad(\text{zero-flux}).
\tag{1.3}
\]
Consequently \((B^\circ)\), i.e. \(\theta(s)\le\delta=e^{1/8192}-1=1.22077763\times10^{-4}\), **fails** whenever
\[
\Omega<\Omega_{\rm crit}(\beta_{\rm eff}):=\max\Bigl(0,\log\frac{\theta_{\rm free}(1/(4\beta_{\rm eff}))}{\delta}\Bigr)
\quad\Bigl(\text{or }\Omega<\Omega_{\rm crit}^0:=\max\Bigl(0,\log\frac{\theta_{\rm free}^0(1/(4\beta_{\rm eff}))}{\delta}\Bigr)\Bigr).
\tag{1.4}
\]
This is the criterion tested throughout.

### 1.2 Threshold tables (`NUMERICAL`, `checks.log` §0-§1)

\[
\begin{array}{c|c|c|c|c|c}
\beta_{\rm eff}& x & \theta_{\rm free}&\Omega_{\rm crit}\ \text{(all)}&\theta_{\rm free}^0&\Omega_{\rm crit}^0\ \text{(zero-flux)}\\ \hline
0.05 & 5.000 & 2.049\times10^{-2} & 5.1229 & 6.18\times10^{-9} & 0\\
0.10 & 2.500 & 2.891\times10^{-1} & 7.7698 & 1.36\times10^{-4} & 0.1096\\
0.20 & 1.250 & 1.497 & 9.4141 & 2.05\times10^{-2} & 5.1229\\
0.40 & 0.625 & 5.135 & 10.6469 & 2.891\times10^{-1} & 7.7698\\
0.50 & 0.500 & 7.375 & 11.0089 & 5.274\times10^{-1} & 8.3711\\
1.00 & 0.250 & 21.773 & 12.0915 & 2.285 & 9.8372\\
2.00 & 0.125 & 62.498 & 13.1460 & 7.375 & 11.0089\\
10.0 & 0.025 & 703.84 & 15.5674 & 87.54 & 13.4830
\end{array}
\tag{1.5}
\]
At \(\beta_{\rm eff}=1\) the pair \((\Omega_{\rm crit}^0,\Omega_{\rm crit})=(9.8372,12.0915)\) is precisely the quoted 9.84-12.09 window; at \(\beta_{\rm eff}=0.4\) the pair is \((7.7698,10.6469)\), and at \(\beta_{\rm eff}=2\) it is \((11.0089,13.1460)\). Notice the zero-flux threshold is *not* the relevant one for the all-sector trace (the total trace is at least the zero-flux trace), but passing even zero-flux requires the smaller value.

---

## 2. Exact continuum one-loop holonomy potential

### 2.1 Derivation (`PROVED` continuum one-loop algebra)

Put a constant Cartan holonomy \(A_j=\alpha_j/L\) on the spatial torus \(L=2s\). Adjoint (W\(^\pm\)) momenta are \(k_j=2\pi n_j/L\pm2A_j=(2\pi/L)(n_j\pm d_j)\) with \(d_j=\alpha_j/\pi\). Each of the two charged colours has two physical polarizations, so the holonomy-dependent zero-point energy is
\[
E_{1\ell}(\alpha)=\sum_{\text{4 real modes}}\frac12\sum_{n\in\mathbb Z^3}\omega_n
=2\sum_{n\in\mathbb Z^3}\frac{2\pi}{L}|n+d|
=\frac{4\pi}{L}\sum_{n\in\mathbb Z^3}|n+d|,
\tag{2.1}
\]
and subtracting the \(d=0\) constant gives \(sE_{1\ell}=2\pi[Z_d(-\frac12)-Z_0(-\frac12)]\). Poisson summation on the Epstein zeta,
\[
Z_d(s)=\frac{1}{\Gamma(s)}\int_0^\infty dt\,t^{s-1}\Bigl(\frac{\pi}{t}\Bigr)^{3/2}
\sum_{m\in\mathbb Z^3}e^{2\pi i m\cdot d-\pi^2|m|^2/t},
\tag{2.2}
\]
at \(s=-\frac12\) yields the absolutely convergent winding representation (for \(d\ne0\) mod 1; analytic continuation at \(d=0\))
\[
U_{1\ell}(d)=\frac{1}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
\frac{1-\cos(2\pi m\cdot d)}{|m|^4}.
\tag{2.3}
\]
This is the exact one-loop (Gaussian) holonomy potential of free gluons on the spatial torus at zero temperature, i.e. the vacuum-energy part of \(V_{\rm eff}^{(s)}\) in (1.2). It is finite (zeta-regularized), gauge invariant, periodic under \(d\to d+\mathbb Z^3\) and even under \(d\to-d\), and has no local \(F=0\) counterterm. It is a *continuum* one-loop statement; finite-\(a_N\) Wilson lattice artifacts vanish in the principal limit \(a_N=1/N\to0\) at fixed \(s\), and higher orders in \(g^2\) are not included (and are uncontrolled at \(\beta_{\rm eff}=O(1)\)).

### 2.2 Properties and numerical evaluation (`NUMERICAL`, `checks.log` §2)

The fast evaluation uses the Poisson/Epstein form
\[
\Delta Z(-\tfrac12)= -\frac{\pi}{2}\int_0^1\!dt\,t^{-3}\sum_{m\ne0}(\cos(2\pi m\cdot d)-1)e^{-\pi^2m^2/t}
-\frac{1}{2\sqrt\pi}\sum_{n\in\mathbb Z^3}\bigl[g(|n+d|^2)-g(n^2)\bigr],
\tag{2.4}
\]
with \(g(a)=2e^{-a}-2\sqrt{\pi a}\,\mathrm{erfc}(\sqrt a)\), which converges to \(10^{-9}\) with shells \(|m|\le5\), \(|n|\le6\) (truncation check \(M=3,R=4\) vs \(M=5,R=6\): \(|\Delta U|\le1.2\times10^{-9}\)). Representative values:
\[
\begin{array}{c|c}
d & U_{1\ell}(d)\ \text{(4 charged polarizations)}\\ \hline
(0,0,0),\ (1,0,0) & 0\\
(0.25,0,0) & 1.195340\\
(0.5,0,0) & 1.605241\\
(1/3,0,0) & 1.422112\\
(0.25,0.25,0.25) & 1.699538\\
(0.5,0.25,0) & 1.753379\\
(0.5,0.5,0.25) & 1.980738\\
(0.5,0.5,0.5) & 2.066494151
\end{array}
\tag{2.5}
\]
A full grid scan on \([0,\tfrac12]^3\) (using periodicity and evenness) finds the minimum \(0\) at \(d=(0,0,0)\) and the maximum \(2.066494151\) at \(d=(\tfrac12,\tfrac12,\tfrac12)\). Hence
\[
\Omega_{1\ell}=2.06649415\ldots
\quad(\text{grid }N=8;\ \text{rigorous upper bound } 2Z_3(2)/\pi^2=3.350148,\ Z_3(2)=16.532316).
\tag{2.6}
\]
Near a centre point \(U_{1\ell}\simeq2|\alpha|\) (checked: \(U_{1\ell}(10^{-4},0,0)/(2\pi\cdot10^{-4})=0.99991\)), so the minimum is a conical cusp with Lipschitz slope \(2\), and the interior maximum gradient is \(1.620<2\) (numerical). Compare the homogeneous-off-Cartan estimate of report, \(s\operatorname{osc}E_f=3\sqrt6\pi/8=2.885737\) (`QUOTE`): including all nonzero momenta reduces the oscillation to \(2.0665\) (the full one-loop Casimir has negative contributions from nonzero modes). Both are \(\ll\Omega_{\rm crit}\).

The one-loop oscillation crosses \(\Omega_{\rm crit}(\beta_{\rm eff})\) at \(\beta_{\rm eff}=0.031081\) (all sectors) and \(\Omega_{\rm crit}^0(\beta_{\rm eff})\) at \(\beta_{\rm eff}=0.124322\): for every \(\beta_{\rm eff}\) above these values, one-loop alone is insufficient to lift by (1.3)-(1.4). In particular at \(\beta_{\rm eff}=0.4,1,2\) the shortfall \(\Omega_{\rm crit}-\Omega_{1\ell}\) is \(8.5804,10.0250,11.0795\).

---

## 3. Curvature thresholds \(K_{\rm crit}\) (test of harmonic/localized wells)

### 3.1 Exact oscillator thresholds (`PROVED` algebra; `NUMERICAL` roots)

Near a nondegenerate minimum of \(U_{\rm eff}\) write \(U_{\rm eff}=U_0+\frac12k|\alpha|^2\). In \(\widehat H=-x\Delta+U_{\rm eff}\) the three Cartesian oscillators have frequency \(\omega=\sqrt{2kx}=\sqrt{k/(2\beta_{\rm eff})}\) (since \(x=1/(4\beta_{\rm eff})\)). The trace of a localized well depends on the Weyl stratum of the minimum:

- **Fixed point of \(d\to-d\)** (the eight points \(d\in\{0,\tfrac12\}^3\)): the Weyl-even subspace keeps only states with even total oscillator quantum number \(N=2j\); the trace is \(\theta_F(\omega)=\sum_{j\ge1}\binom{2j+2}{2}e^{-2j\omega}\) (ground state \(N=0\)). Solving \(\theta_F(\omega)=\delta\) gives \(\omega_F=5.4013313223\) and
  \[
  k_{\rm crit}^{F}=2\omega_F^2\beta_{\rm eff}=58.348760\,\beta_{\rm eff}.
  \tag{3.1}
  \]
- **Generic (non-fixed) minimum:** all \(N\ge1\) states occur; \(\theta_G(\omega)=(1-e^{-\omega})^{-3}-1\), whose root is \(\omega_G=10.1095459809\) and
  \[
  k_{\rm crit}^{G}=2\omega_G^2\beta_{\rm eff}=204.405840\,\beta_{\rm eff}.
  \tag{3.2}
  \]

A well at a fixed point is therefore the most favorable possibility; a generic-point well needs \(3.5\times\) more curvature. These are *escape scales* (a harmonic well with \(k\ge k_{\rm crit}\) can have \(\theta\le\delta\)); they are not sufficient conditions for the full rotating-wave/tunnelling potential, which only makes escape harder.

### 3.2 Comparison with the report cube criterion (`QUOTE`/verified `NUMERICAL`, `checks.log` §1)

`E_FAIL` (report) proves a Dirichlet-cube sufficient-failure criterion: a local harmonic bound \(\Delta_Q\le\frac38 k\ell^2\) on a cube implies failure whenever \(F_0(\beta,\ell)e^{-\frac38 k\ell^2}>\text{threshold}\); optimizing over \(\ell\le\pi\) defines the **sufficient-failure** thresholds below. They are one-sided: failure is forced for \(k<K_{\rm cube}\); escaping requires \(k\ge K_{\rm cube}\), but not every \(k\ge K_{\rm cube}\) escapes. Values (verified):
\[
\begin{array}{c|c|c|c|c|c}
\beta_{\rm eff} & K_{\rm cube}(B^\circ) & K_{\rm cube}(B^\circ)/\beta & K_{\rm cube}(E) & K_{\rm cube}(E)/\beta & \ell^*(B^\circ)\\ \hline
0.1 & 0.59595 & 5.9595 & \text{None} & - & \pi\\
0.2 & 1.70452 & 8.5226 & 0.52029 & 2.6014 & 2.775\\
0.4 & 3.40904 & 8.5226 & 1.20787 & 3.0197 & 1.962\\
0.5 & 4.26131 & 8.5226 & 1.50983 & 3.0197 & 1.755\\
1.0 & 8.52261 & 8.5226 & 3.01966 & 3.0197 & 1.241\\
2.0 & 17.0452 & 8.5226 & 6.03933 & 3.0197 & 0.878\\
5.0 & 42.6131 & 8.5226 & 15.0983 & 3.0197 & 0.555
\end{array}
\tag{3.3}
\]
At \(\beta_{\rm eff}=1\) the hierarchy is
\[
K_{\rm cube}(E)=3.020\ <\ K_{\rm cube}(B^\circ)=8.523\ <\ k_{\rm crit}^{F}=58.35\ <\ k_{\rm crit}^{G}=204.4.
\tag{3.4}
\]
The one-loop potential has only Lipschitz slope \(2\) (cusped minimum), far below even the cube threshold at \(\beta_{\rm eff}\ge0.2\); at \(\beta_{\rm eff}=1\) the report gradient criterion \(TG_{\rm crit}=2.518004\) (with \(G=2\)) already forces failure for one-loop alone. Instanton unit-prefactor curvature \(4e^{-2\pi^2\beta}\) at \(\beta=1\) is \(1.07\times10^{-8}\) vs \(k_{\rm crit}^{F}=58.35\) (factor \(5.45\times10^9\), §4).

---

## 4. Instanton / caloron sector

### 4.1 Scaling and model (`QUOTE` + `CONJECTURE`/`NUMERICAL`)

For SU(2) with \(\beta_W=4/g_0^2\), a unit instanton has action \(S_I=2\pi^2\beta_{\rm eff}\) (`QUOTE` `TORON_DYNAMICS` §5.1; `INSTANTON_TUNING` Prop. 1.1). Leading instantons are centre-neutral and do not split centre-flux sectors; their holonomy-dependent contribution starts at \(O(e^{-S_I})\). A periodic, Weyl-even, centre-invariant dilute-gas model potential is
\[
U_{\rm inst}(\alpha)=-C_I\,e^{-2\pi^2\beta_{\rm eff}}\sum_{j=1}^3\cos(2\alpha_j),
\tag{4.1}
\]
which has \(\Omega_{\rm inst}=6C_I e^{-2\pi^2\beta_{\rm eff}}\) and curvature at the minimum \(\alpha=0\) \(k_{\rm inst}=4C_I e^{-2\pi^2\beta_{\rm eff}}\). (The functional form and prefactor are a model, not derived from the Wilson measure; any instanton contribution is nonperturbative and at \(\beta_{\rm eff}\le0.1\) the dilute gas overlaps.)

\[
\begin{array}{c|c|c|c|c|c|c}
\beta_{\rm eff} & S_I & e^{-S_I} & \Omega_{\rm inst}(C_I=1) & k_{\rm inst} & C_\Omega^{\rm req}=\Omega_{\rm crit}/\Omega_{\rm inst} & C_k^{\rm req}=k_{\rm crit}^F/k_{\rm inst}\\ \hline
0.05 & 0.9870 & 3.727\times10^{-1} & 2.236 & 1.491 & 2.29 & 1.96\\
0.10 & 1.9739 & 1.389\times10^{-1} & 0.8335 & 0.5556 & 9.32 & 10.5\\
0.20 & 3.9478 & 1.930\times10^{-2} & 0.1158 & 7.719\times10^{-2} & 81.3 & 1.51\times10^2\\
0.40 & 7.8957 & 3.724\times10^{-4} & 2.234\times10^{-3} & 1.489\times10^{-3} & 4.77\times10^3 & 1.57\times10^4\\
0.50 & 9.8696 & 5.172\times10^{-5} & 3.103\times10^{-4} & 2.069\times10^{-4} & 3.55\times10^4 & 1.41\times10^5\\
1.00 & 19.7392 & 2.675\times10^{-9} & 1.605\times10^{-8} & 1.070\times10^{-8} & 7.53\times10^8 & 5.45\times10^9\\
2.00 & 39.4784 & 7.157\times10^{-18} & 4.294\times10^{-17} & 2.863\times10^{-17} & 3.06\times10^{17} & 4.08\times10^{18}
\end{array}
\tag{4.2}
\]
Thus in the controlled weak-coupling window \(\beta_{\rm eff}\gtrsim0.4\) a single-instanton contribution is \(10^{-3}\text{-}10^{-17}\) of the threshold; an \(O(1)\) instanton prefactor cannot rescue it. At \(\beta_{\rm eff}=0.05\text{-}0.1\) where \(C_I=O(1\text{-}10)\) would formally suffice, the instanton gas is invalid (and the free rotor itself still fails up to \(\beta_{\rm eff}^*=0.0247\)). No rigorous multi-instanton/caloron bound exists at \(\beta_{\rm eff}=O(1)\): this is an order-of-magnitude obstruction, not a theorem.

---

## 5. Thin centre-vortex sector

A thin centre-vortex sheet wrapping a spatial torus has lattice action \(S_v=2\beta_{\rm eff}n_s^2\) (`QUOTE` `TORON_DYNAMICS` §5.1; `E_FAIL` §4.2). In the principal continuum limit \(n_s=2Ns\to\infty\) at fixed physical box, so thin vortices are UV-decoupled. Modelling a single sheet's periodic holonomy contribution by \(6e^{-2\beta_{\rm eff}n_s^2}\) gives:
\[
\begin{array}{c|c|c|c|c}
\beta_{\rm eff} & n_s & S_v & \Omega_{\rm vort} & C^{\rm req}=\Omega_{\rm crit}/\Omega_{\rm vort}\\ \hline
0.05 & 3 & 0.900 & 2.439 & 2.10\\
0.10 & 3 & 1.800 & 0.9918 & 7.83\\
0.20 & 3 & 3.600 & 0.1639 & 57.4\\
0.40 & 3 & 7.200 & 4.48\times10^{-3} & 2.38\times10^3\\
1.00 & 3 & 18.00 & 9.14\times10^{-8} & 1.32\times10^8\\
0.10 & 10 & 20.00 & 1.24\times10^{-8} & 6.28\times10^8\\
1.00 & 10 & 200.0 & 8.30\times10^{-87} & 1.46\times10^{87}
\end{array}
\tag{5.1}
\]
At the very coarse lattice \(n_s=3\), \(\beta_{\rm eff}\lesssim0.1\) one needs an \(O(1\text{-}10)\) sheet fugacity; everywhere in the controlled regime and in the continuum limit the thin-vortex contribution is negligible. **Thick vortices** (size \(O(1/\Lambda)\)) have tension \(\tau s^2=O(1)\) unknown; a single-sheet gas with tension \(\tau\) gives at most a cosine oscillation \(6e^{-\tau s^2}\le6<\Omega_{\rm crit}\) (unless there are multiple species/harmonics), so thick-vortex dynamics would have to supply a non-cosine nonperturbative potential of the required size, which is precisely the open crossover problem.

---

## 6. Glueball / gapped sector and the thermal-trace tradeoff

### 6.1 Exact massive twisted Casimir (`PROVED` model formula; `NUMERICAL`)

A massive excitation of mass \(M\) in a gapped phase contributes a holonomy-dependent vacuum energy only through virtual charged/gapped modes. The cleanest computable model is one real charged scalar of mass \(M\) on \(T^3\) with twist \(d\). With \(\mu=ML/(2\pi)=Ms/\pi\),
\[
U_1(d;\mu)=\frac{\mu^2}{2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
\frac{1-\cos(2\pi m\cdot d)}{|m|^2}K_2(2\pi\mu|m|),
\tag{6.1}
\]
which follows from the same Poisson/Mellin calculation: \(I(\mu^2,\pi^2m^2)=\int_0^\infty t^{-3}e^{-\mu^2t-\pi^2m^2/t}dt=\frac{2\mu^2}{\pi^2|m|^2}K_2(2\pi\mu|m|)\). As \(\mu\to0\), \(K_2(z)\sim2/z^2\) and \(U_1\to\frac{1}{4\pi^2}\sum(1-\cos)/|m|^4=U_{1\ell}/4\). Numerical evaluation gives (`checks.log` §5):
\[
\begin{array}{c|c|c|c|c}
\mu=Ms/\pi & U_1^{\max} & 4U_1^{\max} & e^{-sM}=e^{-\pi\mu} & N_{\rm dof}\text{ for }\Omega=12.09\\ \hline
0 & 0.516624 & 2.06649 & 1 & 23.4\\
0.02 & 0.483903 & 1.93561 & 0.9391 & 25.0\\
0.05 & 0.442001 & 1.76800 & 0.8546 & 27.4\\
0.10 & 0.375429 & 1.50172 & 0.7304 & 32.2\\
0.20 & 0.264849 & 1.05940 & 0.5335 & 45.7\\
0.50 & 0.079467 & 0.317868 & 0.2079 & 152\\
1.00 & 7.408\times10^{-3} & 2.963\times10^{-2} & 4.32\times10^{-2} & 1.63\times10^3\\
2.00 & 3.416\times10^{-5} & 1.366\times10^{-4} & 1.87\times10^{-3} & 3.54\times10^5\\
2.868 & 2.404\times10^{-7} & 9.615\times10^{-7} & \delta=1.221\times10^{-4} & 5.03\times10^7
\end{array}
\tag{6.2}
\]
Key facts: (i) the maximum oscillation per real scalar is \(0.5166\) at \(\mu=0\) (massless limit) and decreases monotonically in \(\mu\ge0\) (`NUMERICAL`); to reach \(12.09\) even with massless modes requires \(N_{\rm dof}\ge23.4\), and at a thermal-suppressed mass \(\mu=2.868\) requires \(5\times10^7\) real scalars. (ii) At the single-particle thermal-suppression threshold \(e^{-sM}=e^{-\pi\mu}=\delta\) (\(\mu=2.86824\)), a single scalar's holonomy oscillation is \(2.4\times10^{-7}\) - seven orders of magnitude below \(\Omega_{\rm crit}\sim10\). (iii) The thermal trace of a single massive particle is \(\ge e^{-sM}\); for a canonical gas with momentum tower the report threshold is \(sM\gtrsim12.2\), where (6.1) is even smaller (exponentially \(\sim e^{-2\pi\mu}\)). Any glueball gas that is gapped enough to satisfy the thermal trace bound has an exponentially negligible holonomy potential, unless it has an astronomically large number of species. Conversely, a potential of size \(\gtrsim10\) from this mechanism requires light (\(\mu\lesssim0.1\)) degrees of freedom, whose thermal trace is \(e^{-\pi\mu}\gtrsim0.5\gg\delta\): it would re-fail `(B°)` unless accompanied by a separate nonperturbative barrier.

### 6.2 Exchange/torelon estimate and physical box scale (`CONJECTURE`/`NUMERICAL`)

A single glueball-exchange cosine potential has amplitude bounded by \(6e^{-m_g L}\) (periodic cosines range \([-3,3]\)), hence \(\Omega_{\rm glue}\le6<\Omega_{\rm crit}\) for all \(m_g L\ge0\). A single virtual torelon wrapping a spatial cycle costs \(e^{-sE_{\rm tor}}\sim e^{-\sigma Ls}=e^{-2\sigma s^2}\); at \(\sigma s^2\gtrsim1\) it is again at most \(O(6)\).

Using the illustrative one-loop relation \(u=s\Lambda=e^{-\beta_{\rm eff}/c_1}\) (\(C_\Lambda=1\), scheme-dependent) and \(m_g/\sqrt\sigma=3.8,\ \Lambda/\sqrt\sigma=0.55\) (\(m_g/\Lambda=2.09\), report), one gets:
\[
\begin{array}{c|c|c|c|c}
\beta_{\rm eff} & u=s\Lambda & sm_g & e^{-sm_g} & \Omega_{\rm glue}=6e^{-2sm_g}\\ \hline
0.05 & 0.874 & 1.827 & 0.161 & 0.155\\
0.10 & 0.764 & 1.597 & 0.203 & 0.246\\
0.20 & 0.584 & 1.220 & 0.295 & 0.523\\
0.40 & 0.341 & 0.712 & 0.491 & 1.444\\
1.00 & 0.0678 & 0.142 & 0.868 & 4.520\\
2.00 & 0.00459 & 0.0096 & 0.990 & 5.886
\end{array}
\tag{6.3}
\]
At every \(\beta_{\rm eff}\in[0.05,2]\), \(sm_g<2\), so even the lightest glueball thermal weight exceeds \(\delta\) by orders of magnitude; the exchange oscillation stays below \(\Omega_{\rm crit}\). Passing via a gapped gas needs \(sm_g\gtrsim9\text{-}12\), i.e. \(u\gtrsim4.3\text{-}5.7\), where the one-loop relation gives \(\beta_{\rm eff}<0\): that is the strong-coupling/large-box regime where the free-rotor description has broken down and the actual confining spectrum (unknown) is the relevant physics. This is a quantitative version of the statement that the \(\beta_{\rm eff}=O(1)\) positive-coupling box is far too small in glueball units to suppress the thermal trace without an additional toron barrier.

---

## 7. Combined budget, residual obstruction theorem, and sharp obstruction

### 7.1 Residual oscillation theorem (`PROVED` in reduced model; `PROVED-CONDITIONAL` for Wilson)

Suppose \(V_{\rm eff}=V_{1\ell}+V_X\) with \(V_X\) bounded measurable (e.g. the nonperturbative remainder). Then
\[
\operatorname{osc}(V_{\rm eff})\le \Omega_{1\ell}+\operatorname{osc}(V_X),\qquad \Omega_{1\ell}=2.0664942\ldots
\tag{7.1}
\]
Combined with (1.3)-(1.4), `(B°)` fails whenever
\[
\operatorname{osc}(V_X)<\Omega_{\rm crit}(\beta_{\rm eff})-\Omega_{1\ell}
\quad(\text{all sectors}),\qquad
\operatorname{osc}(V_X)<\Omega_{\rm crit}^0(\beta_{\rm eff})-\Omega_{1\ell}
\quad(\text{zero-flux}),
\tag{7.2}
\]
with the right sides truncated at \(0\). Equivalently any successful lift must satisfy
\[
\Omega_{1\ell}+\operatorname{osc}(V_X)\ge \Omega_{\rm crit}(\beta_{\rm eff})
\quad(\text{or }\Omega_{\rm crit}^0).
\tag{7.3}
\]
At \(\beta_{\rm eff}=1\) this is the sharpened target: total oscillation \(\ge12.0915\) (all) or \(\ge9.8372\) (zero-flux), of which the exact one-loop Casimir contributes \(2.0665\), so the nonperturbative piece alone must contribute \(\ge10.0250\) (all) or \(\ge7.7707\) (zero-flux).

### 7.2 Numerical budget (`NUMERICAL`, `checks.log` §6)

\[
\begin{array}{c|c|c|c|c|c|c|c|c}
\beta_{\rm eff} & \Omega_{\rm crit} & \Omega_{\rm crit}^0 & \Omega_{1\ell} & \text{res}_{\rm all} & \text{res}_0 & \Omega_{\rm inst}(C=1) & \Omega_{\rm vort}(n_s=3) & \Omega_{\rm glue}^{\rm ex}\\ \hline
0.05 & 5.123 & 0 & 2.066 & 3.056 & 0 & 2.236 & 2.439 & 0.155\\
0.10 & 7.770 & 0.110 & 2.066 & 5.703 & 0 & 0.8335 & 0.9918 & 0.246\\
0.20 & 9.414 & 5.123 & 2.066 & 7.348 & 3.056 & 0.1158 & 0.1639 & 0.523\\
0.40 & 10.647 & 7.770 & 2.066 & 8.580 & 5.703 & 2.23\times10^{-3} & 4.48\times10^{-3} & 1.444\\
0.50 & 11.009 & 8.371 & 2.066 & 8.942 & 6.305 & 3.10\times10^{-4} & 7.41\times10^{-4} & 2.021\\
1.00 & 12.092 & 9.837 & 2.066 & 10.025 & 7.771 & 1.61\times10^{-8} & 9.14\times10^{-8} & 4.520\\
2.00 & 13.146 & 11.009 & 2.066 & 11.080 & 8.942 & 4.29\times10^{-17} & 1.39\times10^{-15} & 5.886
\end{array}
\tag{7.4}
\]
`sum_all` \(=\Omega_{1\ell}+\Omega_{\rm inst}+\Omega_{\rm vort}+\Omega_{\rm glue}^{\rm ex}\) is \(4.14,2.87,3.52,4.09,6.59,7.95\) at \(\beta_{\rm eff}=0.1,0.2,0.4,0.5,1,2\), all below \(\Omega_{\rm crit}\) (shortfall factor \(1.6\text{-}3.3\)); at \(\beta_{\rm eff}=0.05\) the uncontrolled sum \(6.90\) exceeds \(\Omega_{\rm crit}=5.12\), but all three nonperturbative models are invalid there and the free rotor itself is still far above threshold. `sum_all` double-counts gapped degrees of freedom if the massive Casimir is also included; it is a generous bookkeeping line, not a theorem.

### 7.3 Sharp obstruction statement

**Theorem 7.1 (conditional budget obstruction; `PROVED-CONDITIONAL` on the principal holonomy reduction (1.2) and the stated model assumptions).** Let \(V_{\rm eff}=V_{1\ell}+V_{\rm inst}+V_{\rm vort}+V_{\rm glue}\) on \(M=T^3/\mathbb Z_2\), with \(V_{1\ell}\) the exact one-loop potential (2.3) and suppose (i) \(V_{\rm inst}\) is a dilute-instanton periodic contribution with \(\operatorname{osc}\le6C_Ie^{-2\pi^2\beta_{\rm eff}}\), (ii) \(V_{\rm vort}\) is a thin-sheet contribution with \(\operatorname{osc}\le6e^{-2\beta_{\rm eff}n_s^2}\), and (iii) \(V_{\rm glue}\) is a gapped/exchange contribution with \(\operatorname{osc}\le\min(6,0.516624N_{\rm dof})\) (or the exact massive-scalar bound (6.1)). If \(\Omega_{1\ell}+\operatorname{osc}(V_{\rm inst})+\operatorname{osc}(V_{\rm vort})+\operatorname{osc}(V_{\rm glue})<\Omega_{\rm crit}(\beta_{\rm eff})\), then \(X>\frac1{8192}\) and `(B°)`/`(B_tun)` fails at that \(\beta_{\rm eff}\); if the same sum is below \(\Omega_{\rm crit}^0\), even the zero-flux trace exceeds \(\delta\). Numerically the hypothesis holds for the unit-prefactor models at every \(\beta_{\rm eff}\in[0.1,2]\) in (7.4) and for separately bounded pieces (4.2), (5.1), (6.2)-(6.3).

**Sharp obstructions/consequences.**
1. Any lift at \(\beta_{\rm eff}=O(1)\) must be a **nonperturbative holonomy potential \(V_X\) with**
   \[
   \operatorname{osc}(V_X)\ge
   \begin{cases}
   \Omega_{\rm crit}-\Omega_{1\ell}=10.0250\ (7.7707), & \beta_{\rm eff}=1,\\
   8.5804\ (5.7033), & \beta_{\rm eff}=0.4,\\
   11.0795\ (8.9424), & \beta_{\rm eff}=2,
   \end{cases}
   \tag{7.5}
   \]
   (all sectors; zero-flux in parentheses). If it is a localized harmonic well, its curvature must be at least \(58.35\beta_{\rm eff}\) at one of the 8 inversion-fixed points or \(204.4\beta_{\rm eff}\) at a generic minimum (Table 3.1); the Dirichlet-cube sufficient-failure thresholds are lower, \(8.52\beta_{\rm eff}\) (\(B^\circ\)) and \(3.02\beta_{\rm eff}\) (E).
2. The glueball/gapped sector cannot supply both a large holonomy potential and a small thermal trace in a controlled free-gas model: at the single-state threshold \(\mu=2.868\), one real scalar has \(\Omega_1=2.4\times10^{-7}\) (6.2); massless maximization gives only \(0.5166\) per scalar, requiring \(N_{\rm dof}\ge23.4\) for \(\Omega=12.09\). A glueball exchange cosine is bounded by \(6\). Thus a gapped gas alone does not lift at \(\beta_{\rm eff}=O(1)\); it must be accompanied by a separate strong nonperturbative toron barrier (the open crossover problem).
3. One-loop alone fails for all \(\beta_{\rm eff}\ge0.0311\) (all) / \(\ge0.1243\) (zero-flux); at \(\beta_{\rm eff}=1\) its oscillation \(2.0665\) and Lipschitz constant \(2\) are below every threshold (\(G_{\rm crit}=2.518\), \(K_{\rm cube}=8.523\), \(k_{\rm crit}^F=58.35\)).
4. At \(\beta_{\rm eff}\lesssim0.05\) the semiclassical budget is invalid and can formally exceed threshold; that regime is deep strong coupling (the free rotor threshold is \(\beta_{\rm eff}^*=0.0247\)), not a controlled derivation of a lift.

---

## 8. What is proved, what is open, and what would decide it

- **`PROVED` (continuum one-loop/model algebra):** formulas (2.1)-(2.3), positivity/periodicity/evenness of \(U_{1\ell}\), cusp \(2|\alpha|\), Poisson/winding identity; exact Epstein bound \(U_{1\ell}\le3.350148\); harmonic-oscillator trace equations for \(k_{\rm crit}^{F,G}\); subadditivity (7.1); Ruelle/derivative algebra for (6.1) and Kaluza-Klein reduction (2.1).
- **`NUMERICAL`:** maxima \(\Omega_{1\ell}=2.066494151\), all threshold tables (1.5), (2.5), (3.3), (4.2)-(6.3), (7.4), roots \(0.031081,0.124322\), \(Z_3(2)=16.532316\); all assertions pass in `checks.py`.
- **`QUOTE`:** principal scaling (1.1), renormalized holonomy Hamiltonian (1.2), free-rotor spectrum/traces and oscillation theorem (1.3)-(1.4), homogeneous-mode \(E_f=3|\alpha|/(2\sqrt2 s)\) (report), instanton action \(2\pi^2\beta_{\rm eff}\), thin-vortex action \(2\beta_{\rm eff}n_s^2\), cube criterion and \(y_*=0.0073532\), illustrative glueball/scale ratios \(m_g/\sqrt\sigma=3.8,\Lambda/\sqrt\sigma=0.55\).
- **`PROOF SKETCH WITH GAPS`:** identification of actual Wilson transfer with the renormalized holonomy Hamiltonian (1.2) plus potential \(V_{\rm eff}^{(s)}\); exact non-Gaussian toron integral at \(\beta_{\rm eff}=O(1)\); semiclassical instanton/vortex model forms and prefactors.
- **`PROVED-CONDITIONAL`:** transfer of (1.3)-(1.4) and Theorem 7.1 to actual Wilson under (1.2) and the stated model assumptions; failure on any compact region where the budget inequality holds.
- **`CONJECTURE`:** actual nonperturbative \(V_{\rm eff}^{(s)}\) at \(\beta_{\rm eff}=O(1)\); whether full Wilson supplies the required large oscillation/curvature; glueball-scale effective potential form (6.1)/(6.3) in actual SU(2).
- **`OPEN`:** actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `E`, `(P)`; the exact nonperturbative holonomy potential and full non-Gaussian toron measure; multi-instanton/caloron and thick-vortex contributions at \(\beta_{\rm eff}=O(1)\); a rigorous continuum spectral calculation of \(V_{\rm eff}^{(s)}\). No unconditional counterexample to actual Wilson and no a breakthrough claim are made.

**What would settle it.** A proof of lift needs a controlled computation or rigorous lower bound of the nonperturbative \(V_{\rm eff}^{(s)}\) at a fixed physical box satisfying (7.5) and (3.1)/(3.2), and a matching upper bound on the thermal trace. A proof of failure needs an upper bound \(\operatorname{osc}(V_{\rm eff})<\Omega_{\rm crit}\) for all \(s\) (or a direct lower bound on \(X_{\rm cont}(s)\)); none exists. The present budget shows that no known perturbative/semiclassical contribution is close; the open problem is the nonperturbative holonomy dynamics at the crossover.

---

## 9. Files and reproducibility

All writes are in `the working archive`:

- `TORON_POTENTIAL.md` - this note.
- `checks.py` - pure Python 3 stdlib, deterministic, no files read; sections:
  - 0: constants, free-rotor thresholds, \(\Omega_{\rm crit},\Omega_{\rm crit}^0\) table;
  - 1: exact oscillator \(K_{\rm crit}^{F,G}\), \(y_*\), report cube \(K_{\rm crit}(B^\circ,E)\) recomputation;
  - 2: \(Z_3(2)\) Ewald test, Poisson/Epstein \(U_{1\ell}\) evaluator, grid max/min, cusp/gradient checks, truncation check, crossing couplings;
  - 3: instanton scaling/prefactor table;
  - 4: thin-vortex table;
  - 5: \(K_2\) massive-scalar Casimir table, thermal tradeoff, illustrative glueball scale table;
  - 6: combined budget, residual targets, curvature targets.
- `checks.log` - captured output (`python3 checks.py > checks.log`, exit 0, all asserts pass).

Run:
```
cd the working archive
python3 checks.py > checks.log
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
