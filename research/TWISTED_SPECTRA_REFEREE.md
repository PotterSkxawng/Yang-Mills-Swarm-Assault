# Twisted spectra and flux-sector ceilings at the principal box

**Labels:** `PROVED` = finite algebra or exact reduced-model theorem; `PROVED-CONDITIONAL` = transfer under a stated reduction; `NUMERICAL` = independently evaluated tables; `QUOTE` = prior result not re-proved; `ERROR/FLAG` = audit finding; `OPEN` = actual-Wilson item.

---

## 0. Verdict at a glance

| item | verdict | key numbers / finding |
|---|---|---|
| Toron threshold and one-loop core computation | **VERIFIED (`NUMERICAL`)** | Independent erfc/Epstein Ewald code reproduces every quoted digit: \(\Omega_{1\ell}=2.066494151\), \(Z_3(2)=16.532315959762\), \(\Omega_{\rm crit}(1)=12.09154\), \(\Omega_{\rm crit}^0(1)=9.83723\); crossings \(0.031081,0.124322\); \(k_{\rm crit}^F/\beta=58.34876\), \(k_{\rm crit}^G/\beta=204.40584\), cube \(8.522612,3.019663\). |
| Sector-resolved twisted/flux free spectrum | **PROVED (reduced scalar-sector model)** + **NUMERICAL** | The free rotor splits into 8 flux sectors with exact relative free traces; sector \(w=0,1,2,3\) (Hamming weight) at \(\beta_{\rm eff}=1\) has excited free traces \(2.285028,\,2.575307,\,3.589836,\,4.892246\), hence vacuum-sector oscillation thresholds \(9.83723,\,9.95682,\,10.28896,\,10.59850\). Zero-flux vacuum is the *cheapest* sector at every crossover \(\beta_{\rm eff}\) checked. |
| Flux-vacuum loophole | **CLOSED in reduced model** | Any nonzero-flux vacuum requires a *larger* oscillation threshold than the zero-flux value \(\Omega_{\rm crit}^0\) (\(9.957\) vs \(9.837\) at \(\beta_{\rm eff}=1\)); zero-flux vacuum reproduces report's \(\Omega_{\rm crit}^0\) exactly. The all-sector \(\Omega_{\rm crit}=12.0915\) remains the common-potential bound; sector splitting cannot lower the vacuum-sector requirement below \(9.837\) at \(\beta_{\rm eff}=1\). |
| Flux-gap budget at crossover | **PROVED finite-\(N\) algebra** + **NUMERICAL** | Exact Walsh dictionary verified. Under \(X\le c\), cubic Wilson forces \(sE_{e,0}\ge L+\log3=10.10946\) (\(|e|=1,2\)) and \(\ge L=9.01085\) (\(|e|=3\)), with bottom multiplicities. Free-rotor gaps are \(xw=w/(4\beta_{\rm eff})\): \(0.25,0.50,0.75\) at \(\beta=1\) (short by factors \(40.4,20.2,12.0\)); one-loop is \(\pi\)-periodic with \(\Omega_{1\ell}=2.0665<10.11\); instanton/vortex are \(<1.1\times10^{-7}\); a single cosine is \(\le6<9.01\). |
| Twist spectra at crossover | **NUMERICAL reduced model; OPEN for actual Wilson** | Free-rotor twist ratios at \(\beta_{\rm eff}=1\) are \(r_{(100)}=0.02206\), \(r_{(110)}=0.02196\), \(r_{(111)}=0.02196\), versus necessary \(r_{\min}=0.999755874\) (allowed deficit \(2.44\times10^{-4}\), actual deficit \(0.9780\), factor \(\sim4000\)). Free rotor crosses \(r_{\min}\) only at \(\beta_{\rm eff}=0.024729\), the free-rotor endpoint. Small-torus exact spectra (earlier working reports) only control \(\beta_W\lesssim1.2\times10^{-3}\), far outside the crossover. |
| Instanton/vortex/Casimir ceiling | **VERIFIED (`NUMERICAL`)** | `TORON_POTENTIAL.md` budget sums at \(\beta=0.4,1,2\): \(3.517,6.586,7.952\), all below \(\Omega_{\rm crit}^0=(7.770,9.837,11.009)\). Residuals \(\Omega_{\rm crit}-\Omega_{1\ell}=8.5804,10.0250,11.0795\) (zero-flux \(5.7033,7.7707,8.9424\)). Minor audit: report printed table used \(m_g/\Lambda=2.09\) although its stated \(3.8/0.55=6.9091\); corrected glue term is smaller (\(2.352\) vs \(4.520\) at \(\beta=1\)), so the ceiling survives a fortiori. |
| Cross-report flag | **ERROR/FLAG** | the constant-mode report's claimed harmonic oscillation \(2\sqrt3\pi=10.8828\) uses \(|\alpha|\le\sqrt3\pi\); on the period-\(\pi\) adjoint/Weyl holonomy cell the radius is \(\sqrt3\pi/2\) (as TORON_PRINCIPAL itself states), giving \(\sqrt3\pi=5.4414\) and crossing \(\Omega_{\rm crit}\) at \(\beta=0.0533\), \(\Omega_{\rm crit}^0\) at \(0.2134\), not \(0.4623/1.8492\). Its Gaussian upper at \(\beta=1\) halves from \(10.887\) to \(5.458\). earlier working reports one-loop result is unaffected. |
| Actual 4D SU(2) Wilson at a principal box | **OPEN** | No proof or counterexample of `(B°)`/`(B_tun)`/`E`; no breakthrough claim is made. The referee verdict is obstruction/consistency, not an actual-Wilson theorem. |

**Bottom line.** In the controlled reduced principal-box model, neither twisted/flux splitting nor a flux-vacuum choice circumvents the toron scale: the cheapest vacuum sector is zero-flux and requires the `TORON_POTENTIAL.md` \(\Omega_{\rm crit}^0\) (9.837 at \(\beta=1\), 7.770 at 0.4, 11.009 at 2), while flux gaps needed to suppress the other seven sectors are \(\ge9.01\)-\(10.11\), an order of magnitude above free-rotor gaps and above every known one-loop/instanton/vortex/glueball ceiling. The actual Wilson twisted spectrum and flux gaps at the crossover remain **OPEN**; existing small-torus twisted spectra are strong-coupling toys, not crossover data.

---

## 1. Independent replication of the `TORON_POTENTIAL.md` core computation

All numbers below are produced by `checks.py` with an independently coded evaluation (different split from `TORON_POTENTIAL.md`: closed-form \(\mathrm{erfc}\) integral for \(t\le1\) plus winding tail \(t>1\)). It does not read prior report files.

### 1.1 Thresholds and free-rotor data (`NUMERICAL`)

With \(c=1/8192\), \(\delta=e^c-1=1.220777633837\times10^{-4}\), \(L=\log(1/\delta)=9.010852312\), \(x=1/(4\beta_{\rm eff})\):
\[
\theta_{\rm free}=\tfrac12(\theta_3(x)^3-1),\qquad \theta_{\rm free}^0=\tfrac12(\theta_3(4x)^3-1),\qquad
\Omega_{\rm crit}^{(\rm all,0)}=\max\bigl(0,\log(\theta_{\rm free}^{(\rm all,0)}/\delta)\bigr).
\]
The independently recomputed table matches `TORON_POTENTIAL.md` (1.5) to its printed digits:

| \(\beta_{\rm eff}\) | \(\theta_{\rm free}\) | \(\Omega_{\rm crit}\) (all) | \(\theta_{\rm free}^0\) | \(\Omega_{\rm crit}^0\) (zero-flux) |
|---:|---:|---:|---:|---:|
| 0.05 | 2.048747e-2 | 5.12291 | 6.183461e-9 | 0 |
| 0.10 | 2.890796e-1 | 7.76980 | 1.362122e-4 | 0.10956 |
| 0.20 | 1.496640 | 9.41407 | 2.048747e-2 | 5.12291 |
| 0.40 | 5.134756 | 10.64688 | 2.890796e-1 | 7.76980 |
| 0.50 | 7.374805 | 11.00892 | 5.274405e-1 | 8.37113 |
| 1.00 | 21.77331 | 12.09154 | 2.285028 | 9.83723 |
| 2.00 | 62.49844 | 13.14599 | 7.374805 | 11.00892 |
| 10.0 | 703.8440 | 15.56741 | 87.54300 | 13.48298 |

Free-rotor crossing: \(x_*=10.109545978\), \(\beta_{\rm eff}^*=1/(4x_*)=0.024729103\) (`VERIFIED`).

### 1.2 One-loop holonomy potential and curvature (`NUMERICAL`)

Using
\[
U_{1\ell}(d)=\frac1{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{1-\cos(2\pi m\cdot d)}{|m|^4}
=2\pi\bigl[Z_d(-\tfrac12)-Z_0(-\tfrac12)\bigr],
\]
the independent Ewald code gives \(Z_3(2)=16.532315959762\) (known cubic Epstein value) and the `TORON_POTENTIAL.md` point values \(U_{1\ell}(0.25,0,0)=1.195340003\), \((0.5,0,0)=1.605240974\), \((1/3,0,0)=1.422112197\), \((0.25,0.25,0.25)=1.699537592\), \((0.5,0.25,0)=1.753379452\), \((0.5,0.5,0.25)=1.980738166\), \((0.5,0.5,0.5)=2.066494151\). The \(N=8\) grid on \([0,\tfrac12]^3\) has min \(0\) at \(d=0\) and max \(2.066494151\) at \(d=(\tfrac12,\tfrac12,\tfrac12)\); cusp ratio \(U_{1\ell}(10^{-4},0,0)/(2\pi\,10^{-4})=0.999905\) (slope \(2\)); truncation drift \(2.1\times10^{-12}\); rigorous Epstein bound \(2Z_3(2)/\pi^2=3.350147643\). The relation with report is verified: \(\min V_{1\ell}=-Z_3(2)/\pi^2=-1.675073821\), \(\max V_{1\ell}=+0.391420330\).

One-loop crossings: \(\Omega_{1\ell}=2.066494151\) equals \(\Omega_{\rm crit}\) at \(\beta_{\rm eff}=0.031081\) and \(\Omega_{\rm crit}^0\) at \(\beta_{\rm eff}=0.124322\) - matching `TORON_POTENTIAL.md`. Harmonic-well escape scales: \(\omega_F=5.4013313223\), \(k_{\rm crit}^F=58.348760\,\beta_{\rm eff}\) (Weyl-fixed well), \(\omega_G=10.1095459809\), \(k_{\rm crit}^G=204.405840\,\beta_{\rm eff}\) (generic well). The quoted report cube thresholds are re-evaluated: \(K_{\rm cube}(B^\circ)/\beta=8.522612\), \(K_{\rm cube}(E)/\beta=3.019663\) at \(\beta=0.4,1,2\), with \(y_*=\phi^{-1}(2/137)=0.007353207196\).

### 1.3 Budget / ceiling replication (`NUMERICAL`)

With \(\Omega_{\rm inst}=6e^{-2\pi^2\beta}\), \(\Omega_{\rm vort}=6e^{-18\beta}\) (thin vortex \(n_s=3\)), and the text-consistent illustrative glueball term \(\Omega_{\rm glue}=6e^{-2s m_g}\) at \(s m_g=u(3.8/0.55)\), \(u=e^{-\beta/c_1}\), the total \(\Omega_{1\ell}+\Omega_{\rm inst}+\Omega_{\rm vort}+\Omega_{\rm glue}\) is \(3.892,2.348,2.127,2.232,4.419,7.698\) at \(\beta=0.1,0.2,0.4,0.5,1,2\), all below the corresponding all-sector and zero-flux thresholds wherever those are positive (at \(\beta=0.1\) the zero-flux threshold \(0.110\) is below the budget sum, but the all-sector failure bound still holds). Using report's printed \(m_g/\Lambda=2.09\) gives the larger sums \(4.138,2.869,3.517,4.089,6.586,7.952\), still below thresholds; the printed \(2.09\) is arithmetically inconsistent with its stated \(3.8/0.55=6.9091\) (see §6).

Residuals required of a nonperturbative potential \(V_X\):
\[
\Omega_{\rm crit}-\Omega_{1\ell}=8.5804\ (5.7033),\quad 10.0250\ (7.7707),\quad 11.0795\ (8.9424)
\]
at \(\beta_{\rm eff}=0.4,1,2\) (all-sector; zero-flux in parentheses) - matching `TORON_POTENTIAL.md` (0.6). The massive-scalar Casimir ceiling (quoted `TORON_POTENTIAL.md`, model formula) remains \(\le\Omega_{1\ell}/4=0.516624\) per real scalar at \(\mu=0\) (needs \(N_{\rm dof}\ge23.4\) for \(12.09\)) and \(2.4\times10^{-7}\) at the single-state thermal threshold \(\mu=2.868\); not re-evaluated here (not needed for the Opening 4 verdict).

---

## 2. Sector-resolved twisted/flux reduction at the principal box (`PROVED` reduced model; `PROVED-CONDITIONAL` for Wilson)

Let \(M=T^3/\mathbb Z_2\) with holonomy coordinates and reduced Hamiltonian \(\widehat H=-x\Delta+U_{\rm eff}\), \(x=1/(4\beta_{\rm eff})\). The centre group \(K=\mathbb Z_2^3\) decomposes \(\widehat H=\bigoplus_{e\in K}\widehat H_e\) into electric-flux sectors (the centre-twist unitaries \(C_k\) act by characters \((-1)^{k\cdot e}\)). For the free rotor, sector \(e\) contains plane waves with \(m\equiv e\pmod 2\) modulo Weyl \(m\sim-m\). Put \(w=|e|\) (Hamming weight). Exact free excited traces relative to each sector's own free ground are
\[
\theta_0^{\rm exc}(x)=\frac{\theta_3(4x)^3-1}{2},\qquad
\theta_w^{\rm exc}(x)=e^{xw}\frac{\theta_3(4x)^{3-w}\theta_2(4x)^w}{2}-1\quad(w=1,2,3),
\tag{2.1}
\]
and the sector free trace relative to the global zero-flux ground is \(Z_w^{\rm free}=e^{-xw}(1+\theta_w^{\rm exc})\). Here \(\theta_2(4x)=\sum_{n\in\mathbb Z}e^{-x(2n+1)^2}\) is the odd-parity theta sum; \(\theta_2(4x)=0\) at \(x=\infty\), and the identity
\[
\theta_0^{\rm exc}+3e^{-x}(1+\theta_1^{\rm exc})+3e^{-2x}(1+\theta_2^{\rm exc})+e^{-3x}(1+\theta_3^{\rm exc})=\theta_{\rm free}(x)
\tag{2.2}
\]
is verified to machine precision in `checks.log` §3.

**Sector oscillation-gap theorem (`PROVED` for scalar sector potentials; `PROVED-CONDITIONAL` for actual Wilson under a scalar sector-block reduction).** Suppose in each flux sector \(\widehat H_e=-x\Delta_e+V_e\) with bounded measurable scalar \(V_e\) and oscillation \(\Omega_e:=\operatorname{osc}V_e\); let \(E_{e,0}\) be the sector ground energy, \(E_0=\min_eE_{e,0}\) the global ground, and \(\Delta_e:=E_{e,0}-E_0\ge0\) the dimensionless flux gap (\(s\) times physical gap). Min-max gives for every \(k\ge1\)
\[
E_{e,k}-E_{e,0}\ge E_{e,k}^{\rm free}-E_{e,0}^{\rm free}-\Omega_e .
\]
Hence, with \(\theta_{e^*}^{\rm free,exc}=\theta_w^{\rm exc}\) for the vacuum sector \(e^*\),
\[
\boxed{\ \theta(s)\ \ge\ e^{-\Omega_{e^*}}\theta_{e^*}^{\rm free,exc},\qquad
\theta(s)\ \ge\ e^{-\Delta_e}\bigl(1+e^{-\Omega_e}\theta_{e}^{\rm free,exc}\bigr)\ \ (e\ne e^*).\ }
\tag{2.3}
\]
For zero-flux vacuum (\(e^*=0\)) the first inequality is exactly `TORON_POTENTIAL.md`'s zero-flux bound \(\theta\ge e^{-\Omega_0}\theta_{\rm free}^0\), giving the threshold \(\Omega_{\rm crit}^0\). For nonzero-flux vacuum \(w\), it gives the alternative vacuum threshold \(\tau_w=\log(\theta_w^{\rm exc}/\delta)\). Nonvacuum sectors trade flux gap against oscillation via \(\Delta_e+\Omega_e\ge\log(\theta_e^{\rm free,exc}/\delta)\) (up to the \(+1\) ground term in (2.3), which only weakens the bound further).

**Sector thresholds (`NUMERICAL`, `checks.log` §3):**

| \(\beta_{\rm eff}\) | \(\theta_0^{\rm exc}\) | \(\theta_1^{\rm exc}\) | \(\theta_2^{\rm exc}\) | \(\theta_3^{\rm exc}\) | \(\tau_0=\Omega_{\rm crit}^0\) | \(\tau_1\) | \(\tau_2\) | \(\tau_3\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.05 | 6.18e-9 | 8.25e-9 | 1.000 | 3.000 | 0 | 0 | 9.011 | 10.109 |
| 0.10 | 1.36e-4 | 1.82e-4 | 1.000 | 3.000 | 0.110 | 0.397 | 9.011 | 10.109 |
| 0.20 | 2.049e-2 | 2.718e-2 | 1.027 | 3.001 | 5.123 | 5.406 | 9.038 | 10.110 |
| 0.40 | 0.2891 | 0.3646 | 1.360 | 3.081 | 7.770 | 8.002 | 9.318 | 10.136 |
| 0.50 | 0.5274 | 0.6459 | 1.637 | 3.224 | 8.371 | 8.574 | 9.504 | 10.181 |
| **1.00** | **2.285028** | **2.575307** | **3.589836** | **4.892246** | **9.83723** | **9.95682** | **10.28896** | **10.59850** |
| 2.00 | 7.375 | 7.923 | 9.111 | 10.46 | 11.009 | 11.081 | 11.220 | 11.358 |
| 10.0 | 87.54 | 89.27 | 91.56 | 93.90 | 13.483 | 13.503 | 13.528 | 13.553 |

The zero-flux threshold \(\tau_0=\Omega_{\rm crit}^0\) is the smallest of all eight sector thresholds on the dense grid \(\beta_{\rm eff}\in[0.01005,20.005]\) (`NUMERICAL` ordering check; at \(\beta\le0.05\) several thresholds truncate at \(0\), so the ordering is weak there but never violated). The \(w=2,3\) excited traces tend to \(1,3\) as \(\beta_{\rm eff}\to0\) because of free ground-state degeneracy \(2^{w-1}\) (multiple minimal momenta in a fixed flux sector). **Consequence:** a flux-vacuum choice never lowers the required vacuum-sector oscillation below report's zero-flux value \(\Omega_{\rm crit}^0\); at \(\beta_{\rm eff}=1\) it costs at least \(9.9568\) (weight-1 sector) instead of \(9.8372\), and the other seven sectors must still be suppressed by flux gaps or their own oscillation.

---

## 3. Flux gaps and twist ratios at the crossover

### 3.1 Exact finite-\(N\) flux/twist dictionary (`PROVED`; earlier working reports independently re-verified)

With \(Z_{e,N}=\operatorname{Tr}(\Pi_eR^T)\), \(z=Z_0-1\), \(\varphi=\sum_{e\ne0}Z_e\), \(q=\varphi/(1+z)\), \(p_e=Z_e/Z\), \(r_k=\sum_e(-1)^{k\cdot e}p_e\),
\[
X=\log(1+z)+\log(1+q)=\log(1+z)+\log\frac{8}{\sum_k r_k},\qquad \sum_{k\ne0}(1-r_k)=8(1-p_0).
\]
Under \(X\le c\): \(r_k\ge r_{\min}=(1-\delta)/(1+\delta)=0.999755874276\) for all seven twists; \(F_k=-\log r_k\le2.44155528\times10^{-4}\); \(\sum_{k\ne0}(1-r_k)\le9.76502898\times10^{-4}\). Under cubic symmetry (`TRACE_TWIST.md`), with \(A=3a/Z,B=3b/Z,C=c/Z\) and \(p=A+B+C\), \(d_i=1-r_i\):
\[
p\le\tfrac32d_1,\qquad d_1\le d_2+d_3,\qquad d_3\le d_1+d_2,\qquad 3d_2\le3d_1+d_3,
\]
and sharp conditional thresholds at \(z=0\): \(r_1,r_3\ge r_{\min}\), \(r_2\ge r_c=(3-\delta)/(3(1+\delta))\), all-seven \(r_{\rm all}=(7-\delta)/(7(1+\delta))=0.999860499586\), one-axial sufficient \(r_3(0)=(3+\delta)/(3(1+\delta))=0.999918624759\). The random-trial inverse/polytope checks pass to \(2.2\times10^{-16}\); the report \(K_7\) bad endpoint \(w=\delta/(4-3\delta)=3.05222\times10^{-5}\) has \(X=2.136328\times10^{-4}>c\) and \(r_k=r_{\min}\). report refines report's unrestricted-class statement ("one or two twists never suffice"): on actual cubic Wilson boxes one axial twist controls all flux, \(p\le\tfrac32d_1\).

### 3.2 Necessary flux gaps under `(B°)` (`PROVED` finite \(N\); earlier working reports)

Under \(X\le c\) and \(z=0\), the three cubic orbit weights satisfy \(3a+3b+c\le\delta\); in general \(z\ge0\) only tightens this. Hence for every nonzero sector (with bottom multiplicity \(m_e\)):
\[
sE_{e,0}\ \ge\ L+\log(3m_e)\quad(|e|=1,2),\qquad sE_{(1,1,1),0}\ \ge\ L+\log m_{111},
\tag{3.1}
\]
with \(L=\log(1/\delta)=9.010852\). At \(\beta_{\rm eff}=1\) this requires a minimum nonzero-sector gap \(10.10946\) (weight \(1,2\)) or \(9.01085\) (weight \(3\)), before multiplicity penalties.

**Comparison with free rotor and toron ceilings (`NUMERICAL`):**

| \(\beta_{\rm eff}\) | free gaps \(g_1,g_2,g_3=xw\) | required \(w_{1,2}\) | required \(w_3\) | shortfall \(w_1\) |
|---:|---:|---:|---:|---:|
| 0.4 | 0.625, 1.250, 1.875 | 10.1095 | 9.0109 | 16.2× |
| 0.5 | 0.500, 1.000, 1.500 | 10.1095 | 9.0109 | 20.2× |
| **1.0** | **0.250, 0.500, 0.750** | **10.1095** | **9.0109** | **40.4×** |
| 2.0 | 0.125, 0.250, 0.375 | 10.1095 | 9.0109 | 80.9× |

Known holonomy-sector ceilings at \(\beta_{\rm eff}=1\) are all far below these gaps: one-loop \(\Omega_{1\ell}=2.0665\) and \(\pi\)-periodic (no centre-cell splitting); instanton \(+\) thin-vortex \(\le1.07\times10^{-7}\); a single cosine (glueball/vortex sheet) \(\le6<9.01\); the generous report total budget \(6.586<10.109\). Thus **no controlled mechanism at the crossover can generate the flux gap required by `(B°)`** in the reduced model. This is a ceiling statement, not a proof that actual Wilson lacks a nonperturbative flux gap.

### 3.3 Free-rotor twisted spectra vs thresholds (`NUMERICAL`)

Exact free twisted traces on the Weyl quotient are
\[
Z^{\rm free}_{\rm tw}(k)=\frac12\Bigl(\theta_3(x)^{3-|k|}\theta_4(x)^{|k|}+1\Bigr),\qquad r_k^{\rm free}=Z^{\rm free}_{\rm tw}(k)/Z_{\rm free},
\]
where \(Z_{\rm free}=(\theta_3(x)^3+1)/2\). At the crossover these are far from the necessary twist budgets:

| \(\beta_{\rm eff}\) | \(r_{(100)}^{\rm free}\) | \(r_{(110)}^{\rm free}\) | \(r_{(111)}^{\rm free}\) | \(r_{\min}\) | \(1-r_{(111)}^{\rm free}\) |
|---:|---:|---:|---:|---:|---:|
| 0.05 | 0.986436 | 0.973233 | 0.960382 | 0.999755874 | 0.039618 |
| 0.10 | 0.827371 | 0.703426 | 0.614435 | 0.999755874 | 0.385565 |
| 0.20 | 0.422287 | 0.261905 | 0.217380 | 0.999755874 | 0.782620 |
| 0.40 | 0.116950 | 0.082871 | 0.081556 | 0.999755874 | 0.918444 |
| 0.50 | 0.073228 | 0.059897 | 0.059706 | 0.999755874 | 0.940294 |
| **1.00** | **0.022057** | **0.021956** | **0.021956** | **0.999755874** | **0.978044** |
| 2.00 | 0.007874 | 0.007874 | 0.007874 | 0.999755874 | 0.992126 |
| 10.0 | 0.000709 | 0.000709 | 0.000709 | 0.999755874 | 0.999291 |

The Fourier identity \(\sum_{k\ne0}(1-r_k)=8(1-p_0)=6.846007774\) holds at \(\beta=1\). The free rotor crosses \(r_{\min}\) only at \(\beta_{\rm eff}=0.024729\) (same endpoint as the free-rotor trace), i.e. well outside the crossover window \(\beta_{\rm eff}=O(1)\). By contrast, finite-\(N\) exact small-torus data (report `FULL_SPECTRUM`, report `SMALLTORUS_GAPS`) satisfy per-torus trace/twist bounds only for \(\beta_W\lesssim1.2\times10^{-3}\) on the \(1^3\) slice (and \(D_2\le2/137\) at \(\beta\lesssim0.315\) on \(2^4/4^4\)); they are strong-coupling `TOY` data, not a crossover twisted spectrum. **No controlled actual-Wilson twisted transfer spectrum or flux gap at \(\beta_{\rm eff}=O(1)\) exists in the current corpus (`OPEN`).**

---

## 4. What this says about the toron thresholds and flux-twist routes

1. **The toron thresholds are independently confirmed.** The exact one-loop oscillation \(2.066494151\), the \(9.83723\)-\(12.09154\) window at \(\beta=1\), the residual target \(10.0250/7.7707\), the crossings and oscillator curvature scales all replicate. No numerical error was found in the core threshold/one-loop table.
2. **Flux/twist splitting does not offer a cheaper escape at crossover.** The sector-resolved theorem (2.3) shows any vacuum sector needs at least \(\Omega_{\rm crit}^0\) (zero-flux vacuum) or \(\tau_w\ge\Omega_{\rm crit}^0\) (nonzero-flux vacuum); the latter costs more at \(\beta_{\rm eff}\ge0.2\). Suppressing the other seven sectors by a flux gap needs \(\ge9.01\)-\(10.11\), which exceeds every known ceiling and the free-rotor gap by factors \(16\)-\(81\). One-loop is \(\pi\)-periodic and cannot split centre sectors; instanton/thin-vortex contributions are exponentially negligible at \(\beta_{\rm eff}=O(1)\); a single cosine exchange is bounded by \(6<L\). The one-loop-only budget defect is \(\ge7.77\)-\(11.08\) after subtracting \(2.0665\).
3. **Twist bounds alone cannot close the box, but they are violently violated by the free rotor at crossover.** Exact thresholds \(r_{\min},r_{\rm all},r_3\) and the cubic one-axial inequality are verified. They are necessary/sufficient conditional algebra, not dynamical inputs; the free rotor at \(\beta=1\) misses \(r_{\min}\) by \(0.978\), while the allowed deficit is \(2.44\times10^{-4}\). The actual Wilson \(r_k(s)\) at a fixed principal box remains `OPEN`.
4. **Consumer chain / quantifier caution.** `TORON_POTENTIAL.md`'s all-sector theorem applies when one scalar oscillation bound holds uniformly across the box; the sector theorem (2.3) is the correct form when \(V_e\) differs across flux sectors and gaps \(\Delta_e\) are present. Both route the claim to the same missing dynamical inputs: a controlled actual-Wilson \(V_{\rm eff}\) (oscillation/curvature), the flux gaps \(\Delta_e\), and twisted thermal traces. No step in the chain is an actual-Wilson theorem; in particular, small-torus spectra at \(\beta_W\sim10^{-3}\) cannot be substituted for \(\beta_{\rm eff}=O(1)\).
5. **What would settle the flux-twist question.** Either (i) prove an actual-Wilson lower bound on the vacuum-sector oscillation \(\Omega_{e^*}\ge\Omega_{\rm crit}^0\) (or \(\tau_w\)), or construct a controlled nonperturbative sector potential/flux gap with \(\Delta_{e\to e^*}\ge L+\log3\) and twist ratios above \(r_{\min}\); or (ii) prove failure by an upper bound \(\Omega_e+\Delta_e<\log(\theta_e^{\rm free,exc}/\delta)\) uniformly along the principal tuning. Neither exists; no actual-Wilson counterexample or a breakthrough claim is made.

---

## 5. Cross-report flags (`ERROR/FLAG`)

1. **Constant-mode report factor-2 domain error (load-bearing for its claimed lift window).** It takes the holonomy torus to have \(|\alpha|\le\sqrt3\pi\) and obtains harmonic zero-point oscillation \(2\sqrt3\pi=10.8828\), Gaussian upper \(10.887\) at \(\beta=1\), and crossings \(\beta=0.4623\) (all-sector) and \(1.8492\) (zero-flux). But the adjoint/Weyl holonomy cell has period \(\pi\) in \(\alpha\) (equivalently eight fixed points at \(\alpha_j\in\pi\mathbb Z\); TORON_PRINCIPAL itself states maximum torus distance \(\sqrt3\pi/2\)). On that cell the same quadratic formula gives oscillation \(2(\sqrt3\pi/2)=\sqrt3\pi=5.441398\); the Gaussian upper at \(\beta=1\) becomes \(5.45818\) (still above report's full one-loop \(2.0665\), because report omits nonzero spatial momenta and uses only constant-link modes). The corrected crossings are \(\beta=0.0533\) (all-sector) and \(\beta=0.2134\) (zero-flux), not \(0.4623/1.8492\). report's extrapolation of the non-periodic near-identity polynomial \(W(V)\) to \(|\alpha|=\sqrt3\pi\) is outside its cell; its claimed corrections to TORON_PRINCIPAL/TORON_DYNAMICS on central-point Hessians should not be exported without this repair. earlier working reports's continuum one-loop result is independent and unaffected.
2. **Illustrative glueball ratio inconsistency (non-load-bearing).** `TORON_POTENTIAL.md` §6.2 writes \(m_g/\sqrt\sigma=3.8\), \(\Lambda/\sqrt\sigma=0.55\), then sets \(m_g/\Lambda=2.09\); actually \(3.8/0.55=6.9091\). Its printed glueball-envelope table/\(sum_all\) values (e.g. \(4.520\) at \(\beta=1\)) therefore use an inconsistent (but *more generous*) ratio. Correct values are \(2.352\) at \(\beta=1\), \(0.054\) at \(0.4\), \(5.631\) at \(2\); all ceiling conclusions and `sum_all` below-threshold claims survive a fortiori. Fix the table or relabel it as a deliberately generous \(m_g/\Lambda=2.09\) envelope.
3. **Twist statement reconciliation.** `TRACE_TWIST.md`'s "one or two twists never suffice" is valid in the unrestricted positive-flux class but is superseded on actual cubic Wilson boxes by `TRACE_POSITIVITY.md`'s unconditional inequality \(p\le\tfrac32 d_1\): one axial twist controls all flux under exact cubic symmetry. The numerical thresholds \(r_{\min},r_{\rm all},r_3(0)\) agree; use report's cubic form for principal cubic boxes.
4. **No other discrepancy found** in the replicated `TORON_POTENTIAL.md` tables, one-loop values, exact flux/twist identities, or cubic dictionary.

---

## 6. Files, reproduction, and label summary

All writes are in `the working archive`:
- `REPORT.md` - this verdict card.
- `checks.py` - pure Python 3 stdlib, deterministic, reads no files; sections 0-6: thresholds; oscillator/cube curvature; independent one-loop Ewald/Epstein evaluator + grid/cusp/truncation; sector-resolved free spectra + twist ratios; cubic flux/twist dictionary + gap budget; ceiling/budget audit + glueball-ratio audit; liaison flags.
- `checks.log` - captured output (`python3 checks.py > checks.log`, exit 0, `125 PASS / 0 FAIL`).

Run:
```sh
cd the working archive
python3 checks.py > checks.log
```

**Label summary.** `PROVED` = sector oscillation-gap theorem (2.3) in the reduced scalar sector-potential model; exact free-rotor sector-trace formulas (2.1)-(2.2); exact finite-\(N\) flux/twist dictionary and necessary thresholds \(r_{\min},r_{\rm all},r_3,r_7\); cubic inequality \(p\le\tfrac32d_1\) (quoted report, re-verified); report budget subadditivity. `PROVED-CONDITIONAL` = transfer to actual Wilson under sector-resolved principal convergence and scalar sector potentials. `NUMERICAL` = all independently evaluated threshold, one-loop, sector, twist, gap and budget tables. `QUOTE` = report model ceilings (instanton/vortex/glueball/massive Casimir), earlier working reports small-torus toy spectra, report reported claims. `ERROR/FLAG` = report factor-2 domain; report glueball ratio typo; earlier working reports wording reconciliation. `OPEN` = actual 4D SU(2) Wilson twisted spectrum, flux gaps, \(V_{\rm eff}\), `(B_tun)`/`(B°)`/`E`; no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
