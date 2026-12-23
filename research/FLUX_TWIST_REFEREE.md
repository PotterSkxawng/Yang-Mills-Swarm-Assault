# report - R2 Referee/Replication: Opening 5 (Flux/twist sector splitting)

**Slot:** report (R2 Referee/Replication, Opening 5) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` = exact finite-lattice/finite-matrix/finite-algebra statement under displayed hypotheses (not a 4D SU(2) Wilson theorem unless stated); `PROVED-CONDITIONAL` = conditional on the named convergence input; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = reproducible double-precision evaluation of exact formulas; `COUNTEREXAMPLE` = explicit failure in the stated model class (none is an actual-Wilson counterexample); `QUOTE` = prior/sibling result cited and not replayed here; `OPEN` = unresolved.

---

## 0. Verdict card

| item | verdict | replicated values / finding |
|---|---|---|
| Exact finite-\(N\) principal-box flux-split/all-twist dictionary | `PROVED` (`QUOTE` earlier working reports; independently re-derived here) | \(X=\log(1+z)+\log(8/\sum_k r_k)\), \(\sum_k r_k=8p_0\), \(\sum_{k\ne0}(1-r_k)=8(1-p_0)\); 400 random sector vectors max rel. err. \(5.5\times10^{-14}\) |
| Certified constants | `PROVED` rational intervals (this slot) | \(\delta\in1.22077763383771076\ldots\times10^{-4}\) (width \(1.7\times10^{-41}\)); \(L=9.01085231150215726\ldots\) (width \(1.4\times10^{-37}\)); \(\log3=1.09861228866810978\ldots\) (width \(6.2\times10^{-48}\)) |
| Cubic-symmetry dictionary, sharp twist thresholds and \(K_S\) LP | `PROVED` (re-derived; exact `Fraction` vertex enumeration) | \(d_1=\tfrac23A+\tfrac43B+2C,\ d_2=\tfrac43(A+B),\ d_3=2(A+C)\); \(K_{\{1\}}=\tfrac32,K_{\{1,2\}}=1,K_{\{1,3\}}=1,K_{\{2,3\}}=\tfrac54,K_{\rm all}=\tfrac78\); \(r_{\min}<r_c<r_{\rm all}<r_{13}<r_{23}<r_{1c}<1\); ship shape/examples verified |
| Free-rotor sector-resolved spectrum and thresholds at \(\beta_{\rm eff}=1\) | `PROVED` theta algebra / `NUMERICAL` tables (replicated) | \(\Theta_{0,1,2,3}^{\rm exc}=2.285028,2.575307,3.589836,4.892246\); \(\tau_w=9.837231,9.956821,10.288959,10.598504\); zero-flux cheapest on a 401-point grid \(\beta\in[0.01005,20.005]\) |
| Free-rotor crossings | `NUMERICAL` (replicated) | \(x^*=10.1095459776\), \(\beta_{\rm free}=0.0247291026\), \(\beta_0=1/x^*=0.0989164105\), \(\beta_f=1.0142415725\) (bracket \([1.0142415713,1.0142415729]\)) |
| Free twisted ratios | `NUMERICAL` (replicated) | \(r_1=0.022056699,r_2=0.021955535,r_3=0.021955524\); \(p_0=0.144249028\); deficit \(1-r_3=0.978044\) is \(4006\times\) the allowed \(2\delta/(1+\delta)\) |
| Sectorwise twist lower bound and flux-gap ceiling | `PROVED` in holonomy model (`QUOTE` report; inequality re-tested on 300 feasible random allocations and specialized values re-derived) | \(r_k\ge[1-\delta+e^{-\Omega}(T_0+T_k-2)]/(1+\delta)\); at \(\Omega_{\rm crit}(1)\): \(r\ge0.999875147016,\ 0.999875134101,\ 0.999875134099\); \(\Omega\ge L+\log3-x=9.8594646\) at \(\beta=1\), beats \(\Omega_{\rm crit}^0=9.8372306\) for \(\beta\lesssim1.01424\), never beats \(\Omega_{\rm crit}=12.0915373\) on grid |
| Reconciling report orbit/character thresholds | `NUMERICAL` (replicated) | weight-1 orbit \(11.13352\), weight-2 orbit \(11.13331\), singlet \(10.03449\), total flux \(11.98067\), twisted \(\pm\) \(11.37527/11.42099\); these bound a single global \(\Omega\) and are distinct from the sector-vacuum \(\tau_w\) (no conflict) |
| Flux-vacuum dominance (earlier working reports) | `PROVED` finite algebra (this slot reproduced identity); strict positivity `QUOTE` Smith Lemma 4.39 | \(p_0-p_e=\tfrac14\sum_{k:e\cdot k=1}r_k\); under \(X\le c\), \(p_0-p_e\ge r_{\min}=0.999755874276\) for all \(e\ne0\); with \(r_k>0\), \(p_0>p_e\) strictly |
| report cubic-sharp weight-2 twist bound | `PROVED` in model (`QUOTE` report; value re-derived here) | At \(\Omega_{\rm crit}(1)\): \(r_2\ge0.999875134101=r_2^\star>r_c=0.999837249517\); refines (does not refute) report's unrestricted bound |
| 2D benchmarks | `PROVED` formulas / `NUMERICAL` (replicated) | 2D \(\mathbb Z_2\): \(s_*=\sqrt{L/2}=2.1225989154/\sqrt\sigma\), \(r_*=\tanh(L/2)=r_{\min}\); 2D SU(2) heat kernel: \(y_*=3.0036175373\), \(s_*=2.1225989508/\sqrt\kappa\), difference \(3.538\times10^{-8}\); 2D \(\mathbb Z_2\) \(\beta_*(N=1..5)=(0.011049330,0.336347118,0.702836435,0.983515365,1.204720961)\) |
| 2+1D \(\mathbb Z_2\) transfer-matrix benchmark | `NUMERICAL` finite matrices (independently reconstructed here) | \(2\times2\): all three rows \(X=2.669\times10^{-11},1.05256\times10^{-4},1.23207\), twists \(1/1/1,\ 0.999895/0.999895/0.999790,\ 0.079979/0.079979/0.006796\); \(2\times3\): all three rows match to printed digits except table \(q\) at \(\beta=1.5\) (see §4.3) |
| Misumi arXiv:2612.00849 and rStation #6/#8 comparator | audit `QUOTE`/`FACT`; no transfer | Magnetic 't Hooft flux on \(\mathbb R^2\times T^2\), fixed \(N\), \(g_0\to0\), free gap \(\omega_0=2\operatorname{arcsinh}[\sin(\pi/(2N))]\) (\(1.316958\) at \(N=2\), \(0.049078\) at \(N=64\)); not the principal-box electric flux \(e\) or centre twist \(k\); "rStation twist windows" is a mislabel |
| Actual 4D SU(2) Wilson at a principal box | **`OPEN`** | No proof or counterexample of sector data, \((B^\circ)\), \((B_{\rm tun})\), Smith \(E\), or the mass gap; no breakthrough claim is made |

**Bottom line.** The Opening-5 exact sector/threshold package is internally consistent and independently reproduced: at \(\beta_{\rm eff}=1\) the free-rotor threshold ladder is \(9.837231 < 9.956821 < 10.288959 < 10.598504\) with zero-flux the cheapest vacuum, the twist ratios are \(0.02206/0.02196\), the flux ceiling \(9.859465\) overtakes \(\Omega_{\rm crit}^0\) only for \(\beta_{\rm eff}\lesssim1.01424\), and the cubic LP \(K_S\) values and finite-group/2D benchmarks are confirmed. The only substantive audit finding is a proof gap in report Prop. 4.1 (its intermediate upper bound \(Z_e\le Z_e^0\) is false; the final inequality was not refuted but is not proved by that argument). Several non-load-bearing prose/table errata are listed in §5. Actual 4D SU(2) Wilson remains OPEN.

---

## 1. What was replicated, and how

`checks.py` is self-contained (no imports of candidate code, no file reads; pure Python `math`, `random`, `fractions`; deterministic seed `20261223`). Sections: (0) rational-interval constants; (1) theta sums/identities, free-rotor tables, roots, sector traces, twist ratios; (2) random finite-\(N\) sector algebra and cubic dictionary; (3) exact `Fraction` LP vertex enumeration for \(K_S\), sharpness vertices, random feasible test of the twist bound, flux-gap ceiling and crossings, report reconciled thresholds; (4) 2D \(\mathbb Z_2\)/SU(2) and 2+1D \(\mathbb Z_2\) transfer matrices; (5) Misumi \(\omega_0(N)\) comparator; (6) referee errata and sibling spot-checks. Runtime \(\approx15\)-\(25\) s under load; `checks.log` ends `SUMMARY: PASS=112 FAIL=0`.

### 1.1 Certified constants (`checks.py` §0)

All constants are enclosed in rational intervals (`Fraction`) with explicit positive series/remainder bounds: \(\delta=e^{1/8192}-1\); \(L=\log(1/\delta)=13\log2-\log(\delta/c)\) with \(c=1/8192\) and \(\log2=2\operatorname{atanh}(1/3)\); \(\log3=2\operatorname{atanh}(1/2)\). The derived threshold order at \(A=0\) is
\[
r_{\min}=0.999755874276<r_c=0.999837249517<r_{\rm all}=0.999860499586<r_{13}=0.999877937138<r_{23}=0.999902349710<r_{1c}=0.999918624759<1,
\]
with \(r_{1c}=r_3(0)=(3+\delta)/(3(1+\delta))\), \(r_{\min}=(1-\delta)/(1+\delta)\), \(r_{\rm all}=(7-\delta)/(7(1+\delta))\).

### 1.2 Free-rotor theta identities and sector data (`checks.py` §1)

Conventions verified: \(M=T^3/\mathbb Z_2\) with **global** Weyl inversion \(\alpha\to-\alpha\) (not independent sign flips), \(x=1/(4\beta_{\rm eff})\) at principal aspect; \(\theta_3(x)=\sum_ne^{-xn^2}\), \(\theta_4,\theta_2\) as standard. Identities \(\theta_3+\theta_4=2\theta_3(4x)\), \(\theta_3(4x)\pm\theta_2(4x)=\theta_3(x),\theta_4(x)\) hold to \(<10^{-15}\). Sector traces
\[
\Theta_w^{\rm free}(x)=\tfrac12\theta_3(4x)^{3-w}\theta_2(4x)^w\ (w=1,2,3),\quad
\Theta_0^{\rm free}=\tfrac12(\theta_3(4x)^3+1),\quad
\theta_w^{\rm exc}=e^{xw}\Theta_w^{\rm free}-1\ (w\ne0),\ \theta_0^{\rm exc}=\tfrac12(\theta_3(4x)^3-1)
\]
reproduce the earlier working reports table exactly (β=0.05…10 rows all PASS). At β=1 the sector thresholds \(\tau_w=\log(\theta_w^{\rm exc}/\delta)\) are \((9.837231,9.956821,10.288959,10.598504)\), and zero-flux is the cheapest vacuum on the 401-point grid. Twisted traces \(T_k^{\rm free}=\tfrac12(\theta_4(x)^{|k|}\theta_3(x)^{3-|k|}+1)\), \(Z_{\rm free}=\tfrac12(\theta_3(x)^3+1)\) give \(r_k=T_k^{\rm free}/Z_{\rm free}\); the exact Fourier identity \(\sum_{k\ne0}(1-r_k)=6.846007774495=8(1-p_0)\) and \(\sum_k r_k=8p_0\) hold to \(<10^{-12}\). Asymptotics checked: \(r_1(0.025)=7.09\times10^{-4}\to0\) as \(x\to0\) (\(\beta\to\infty\)); \(r_1(25)=0.99999999997\to1\) as \(x\to\infty\) (\(\beta\to0\)).

Roots (bisection): \(x^*=10.109545977620\), \(\beta_{\rm free}=1/(4x^*)=0.024729102628\), \(\beta_0=1/x^*=0.098916410511\), and \(\beta_f=1.014241572484\) solving \(\theta_{\rm free}^0(x)=3e^{-x}\).

### 1.3 Finite-\(N\) algebra, cubic LP, and thresholds (`checks.py` §2-3)

- The exact finite-\(N\) flux-split/all-twist identities and the cubic dictionary \((A,B,C)\leftrightarrow(d_1,d_2,d_3)\) pass on 400 and 300 random positive samples respectively (max error \(\le5.5\times10^{-14}\) and \(4.4\times10^{-16}\)); the cone inequalities \(p_{\rm flux}\le\tfrac32d_1\), \(d_1\le d_2+d_3\), \(d_3\le d_1+d_2\), \(3d_2\le3d_1+d_3\) hold on every sample.
- Exact `Fraction` vertex enumeration of the cubic LP gives
\[
K_{\{1\}}=\tfrac32\ (d=(1,2,3)),\quad
K_{\{1,2\}}=1\ (1,1,2),\quad
K_{\{1,3\}}=1\ (1,4/3,1),\quad
K_{\{2,3\}}=\tfrac54\ (2,1,1),\quad
K_{\rm all}=\tfrac78\ (1,1,1),
\]
each attained at \(X=c\) by explicit positive orbit weights (pure weight-1 for \(K_{\{1\}}\); mixed vertices for the others). Pure singlet gives \(r_1=r_3=r_{\min},r_2=1\); pure weight-1 gives \(r_2=r_c,r_3=r_{\min}\); pure weight-2 gives \(r_1=r_2=r_c,r_3=1\), matching the sharp threshold claims.
- The sectorwise twist bound \(r_k\ge[1-\delta+e^{-\Omega}(T_0+T_k-2)]/(1+\delta)\) held with zero violations on 300 random feasible allocations at \(\Omega\ge\Omega_{\rm crit}\), and at \(\Omega_{\rm crit}(1)\) yields \(0.999875147016,\ 0.999875134101,\ 0.999875134099\).
- Flux-gap ceiling \(\Omega\ge L+\log3-x\): at \(\beta=1\), \(9.8594646\) lies between \(\Omega_{\rm crit}^0=9.8372306\) and \(\Omega_{\rm crit}=12.0915373\); it dominates \(\Omega_{\rm crit}^0\) on 195 of 401 grid points near the lower end (consistent with the crossing \(\beta_f=1.01424157\)) and never exceeds \(\Omega_{\rm crit}\) on the grid.
- report's different threshold family - \(\log(T_A/\delta)\) for orbit/twist sums with one global \(\Omega\) - reproduces \(9.8372,11.9807,11.1335,11.1333,10.0345,11.3753,11.4210\). These are weaker/stronger in different classes from \(\tau_w\); see §5 item 6.

---

## 2. Integration of report Opening-5 sibling findings

The opening-5 platoon delivered report..046,048 after my initial read; their verdict cards and logs were read read-only. I independently re-derived/spot-checked the algebraic items marked ✓ in `checks.py` §3/§6, and cite the rest as `QUOTE` (not replayed in this slot; their own logs report PASS):

- **report (B1)**: general-\(M\) all-twist master theorem \(r_{\rm all}(M,A)=1-\tfrac{M(\delta-A)}{(M-1)(1+\delta)}\) (reduces to \(r_{\min}\) at \(M=2\) and \(r_{\rm all}\) at \(M=8\)); unconditional finite-\(N\) flux-vacuum theorem \(p_{0,N}-p_{e,N}=\tfrac14\sum_{k:e\cdot k=1}r_{N,k}>0\) from reflection positivity \(r_{N,k}>0\), so zero-flux is strictly the most probable sector at every finite Wilson box; cubic linear twist facet \(3r_1+3r_2+r_3\ge7-8(\delta-z)/(1+\delta)\); 2D \(\mathbb Z_q\) and SU(2)/SU(3) heat-kernel benchmarks. ✓ identity and \(p_0-p_e\ge r_{\min}\) reproduced in `checks.py` §6.1; strict positivity is `QUOTE` Smith Lemma 4.39.
- **report (B2)**: independent adjudication of the 2D SU(2) torus normalization conflict (an earlier working report §4 item 1) in favour of report: the exact 2D lattice formula carries \((a_R/d_R)^{n^2}\), report's \(a_R^{n^2}\) and its thresholds \(1.12750/0.49681\) are withdrawn (corrected \(D_3\) root \(2.7251055970\), \(D_2\) root \(1.0255995853\)); checks against brute-force \(S_3,D_4\) integrals; exact LP table agrees with my \(K_S\); independent 3+1D \(\mathbb Z_2\) transfer benchmark. `QUOTE` (not replayed here); algebraic \(K_S\) table agrees exactly.
- **report (B3)**: flux-vacuum identity \(p_0-p_e=\tfrac14\sum_{k:e\cdot k=1}r_k\) (independently equivalent to report), covering-number theorem \(\tau_S\) for arbitrary twist subsets \(S\subset\mathbb Z_2^3\setminus\{0\}\) with exact dual certificates: the two 4-twist orbits differ (\(\tau_S=2\) vs \(5/2\)), 5/6 twists do not improve on \(\tau=2\), only all seven improve to \(\tau=7/4\), and non-spanning \(S\) is blind. `QUOTE` (τ_S table not re-enumerated here; m=3,7 rows match my \(K_S\) arithmetic).
- **report (E1)**: exact compact sector-trace forms; new cubic-sharp weight-2 twist bound \(r_2\ge1-\tfrac43[\delta-e^{-\Omega}(\theta_{\rm free}^0+\Theta_3^{\rm free})]/(1+\delta)\); separable Mathieu parity-gap testbed. ✓ at \(\Omega_{\rm crit}(1)\) this equals \(0.999875134101=r_2^\star>r_c\), and my `checks.py` §3.7 random test agrees with its message: report's (0.2) is valid but not cubic-sharp for weight-2 twists; report is a refinement, not a refutation.
- **report (E2)**: exact linear master inequality \((B^\circ)\iff1+z\le e^c p_0\), tetrahedral \((r_1,r_2,r_3)\) polytope, additive bottom-shell budget \(\sum_hd_hm_he^{-\varepsilon_h}\le\delta\), neutral-flux frontier, orbit-resolved E-feasible region. `QUOTE`; identity \(\sum_k r_k=8p_0\) consistent with my checks.
- **report (E3)**: cubic-orbit calculus, piecewise one-twist LP maximum \(F(d_1)\), exact finite-group 2D rotor benchmarks \(\mathbb Z_2,\mathbb Z_2^2,\mathbb Z_2^3,D_4,Q_8,S_3,SU(2)\) (e.g. \(D_4/Q_8\) splitting \(1.3847480774\), \(SU(2)\) excess \(3.00419\times10^{-7}\) over \(L\)), and \(Z_2^3\) principal-lattice crossings. `QUOTE` (tables not replayed here).
- **report (R1)**: independent red-team of Opening 5: verified principal-box algebra, 2D and 2+1D transfer benchmarks (2×2 matches mine exactly), cubic LP, and a valuable errata ledger: stale E-only factor-7 flux-gap claims in `E_FLUX.md`/`EXTRA_ASSUMPTIONS_IMPLY_H2.md`/`R4_TO_BPLOC.md`/`OS_TRANSFER_GAP.md`/`2D_ANALOG.md` (direction of inequality reversed; new positive-sector counterexample at \(\varepsilon=7\)), overclaim in `CORRECTIONS_MASTER` C10 replacement, mixed-aspect orbit-factor restriction (factor 3 only on isotropic \(T_0,T_3\); at most \(S_2\) on \(T_1,T_2\)), "one axial twist" cubic-only scope, and the rStation-twist-window mislabel. `QUOTE`; I recomputed the \(\varepsilon=7\) counterexample numbers: \(q=e^{-7}=9.11882\times10^{-4}\), \(f(q)=2\log(1+q)-\log(1+q^2)=1.822101\times10^{-3}<1/548=1.824818\times10^{-3}\), while \(\log(7/t_0)=8.944419>7\).
- **report (S)**: state map, coordinate-convention audit of the one-loop grading (\(C_k\) shifts physical holonomy \(\alpha\) by \(\pi k\), period \(2\pi\); recommended wording), \(\mathbb Z_q\) benchmark family, confirmation that the "log-8 floor" cosine-well result is numerical/model-level and actual Wilson OPEN. `QUOTE`.

---

## 3. External comparator: exact convention audit

Raw evidence: `the working archive` and `rstation_index.json`/`rstation_p{2,4,6,8,11}.html` (snapshot 2026-12-23). External content is `CLAIMED`, unrefereed where noted, and no estimate transfers.

| object | definition | relation to Opening 5 |
|---|---|---|
| Electric centre-flux sector \(e\in\mathbb Z_2^3\) | eigenvalues of centre-twist unitaries \(C_k\); \(Z_e=\operatorname{Tr}(\Pi_eR^T)\ge0\) | our "flux sector"; **not** a magnetic 't Hooft flux partition function |
| Centre twist \(k\in\mathbb Z_2^3\) | insertion \(C_k\) multiplying spatial links on a hyperplane by \((-1)^{k_j}\); \(r_k=\operatorname{Tr}(C_kR^T)/\operatorname{Tr}R^T\) | time-space 't Hooft twist; \(r_k\) is a ratio, not a gap |
| Magnetic 't Hooft flux (Misumi; rStation #6/#8) | one unit of space-space flux \(n_{34}=1\) through compact \(T^2\); rStation #6 SU(2) \(2\le N\le64\), #8 SU(3) \(n_{34}=1\bmod3\) | different geometry/limit; no transfer |
| rStation #2/#11 "windows" | strong-coupling LSI/DLR windows \(\beta_W<1/8\), \(\beta_W<9/56\) at fixed spacing | coupling windows, **not** twist windows |
| 2D/2+1D benchmarks | \(M=|Z(G)|^d\): \(2,4,8\) for 2D, 2+1D, 4D SU(2) | benchmark only; not 4D bounds |

- **Misumi arXiv:2612.00849v1** (T. Misumi, 2026-12-01): pure SU(2) Wilson lattice gauge theory on \(\mathbb R^2\times T^2\) with one unit of **magnetic** 't Hooft flux, fixed number \(N\) of compact sites, weak bare coupling \(g_0\to0\); the flux removes compact adjoint zero modes, giving free gap \(\omega_0=2\operatorname{arcsinh}[\sin(\pi/(2N))]\) (lattice units). We independently evaluate \(\omega_0(N)\) (checks.py §5): \(N=2,3,4,8,16,64\): \(1.316957897,0.962423650,0.747819402,0.387747037,0.195721735,0.049077532\) (all \(<1.32\), asymptotically \(\pi/N\)). Principal-box thresholds are dimensionless \(sE=O(1)\) numbers \(L=9.010852\), \(L+\log3=10.109465\); the free weight-1 gap at \(\beta_{\rm eff}=1\) is \(0.25\). The two settings differ in dimension (two noncompact directions vs 4-torus transfer trace), limit (fixed \(N\), \(g_0\to0\) vs \(N\to\infty,\beta_N\to\infty\) at fixed physical box with \(\beta_{\rm eff}=O(1)\)), and flux type (magnetic vs electric/centre twist). No constant transfers.
- **rStation** (20 AI-generated preprints, unrefereed, explicit AI disclaimers, no explicit licence found; cite URLs only). #2: Bakry-Émery/LSI \(\beta_W<1/8\) (strong coupling); #11: linkwise forced-Hessian LSI/DLR/uniqueness \(\beta_W<9/56\) (strong coupling); #10: Dobrushin \(\beta<1/9\); #4: purity recursion \(1-Q\le1/69\) at 4D strong coupling, with "twist" only as Grover's symmetry-twist discussion of near-degenerate states; #6: fixed-\(N\), \(g_0\to0\) SU(2) twisted-tube glueball, certified one-loop polarization splitting \(0.0530<\Delta_N^{(1)}<0.1147\) for \(2\le N\le64\) (reproducing Misumi Table I at seven values, \(N>64\) open; no continuum statement); #8: SU(3) analogue \(2\le N\le40\), conditional on SU(3) analogues of Misumi's Theorems 1-3; #5/#13/#14: flat/open tubes and gap monotonicity. **The phrase "rStation twist windows" in the opening brief is a mislabel**: only #6/#8 concern twisted tubes (fixed-\(N\) weak coupling), and #2/#4/#11 are strong-coupling windows. No rStation paper supplies a 4D principal-box twist-ratio window or sector data.

**External result classification:** Misumi 2612.00849 is `CLAIMED` (unrefereed preprint; not a 4D R⁴ theorem, explicitly R²×T² with fixed \(N\)); rStation #6/#8 are `CLAIMED`, AI-generated, unverified, unrefereed, not inputs to any bound here.

---

## 4. Independent benchmark replication details

### 4.1 2D \(\mathbb Z_2\) and SU(2) (`checks.py` §4)
- 2D \(\mathbb Z_2\) in principal aspect (\(L=2N,M=N\)): exact threshold \(x=L=9.010852312\), \(s_*=\sqrt{L/2}=2.1225989154\), \(r_*=\tanh(L/2)=r_{\min}=0.999755874276\); \(\beta_*(N=1..5)\) matches report to \(2\times10^{-8}\). Series check: the printed report formula `log(β/tanh β) = −β²/3+7β⁴/90−…` in fact equals \(\log(\tanh β/β)\) (sign/ratio erratum, §5).
- 2D SU(2) heat kernel \(X(y)=\log\sum_{m\ge0}e^{-ym(m+2)}\): root \(y_*=3.0036175373\) (hence \(3y_*=9.010852612>L\) by \(3.0\times10^{-7}\)), \(s_*=\sqrt{3y_*/2}=2.1225989508\); \(s_{\rm SU(2)}-s_{\mathbb Z_2}=3.538\times10^{-8}\), coming from the \(m=2\) relative term \(e^{-5y_*}=3.0\times10^{-7}\).

### 4.2 2+1D \(\mathbb Z_2\) transfer matrices (`checks.py` §4)
Independent construction from the Euclidean slice sum: Hilbert space = \(2^{L_xL_y-1}\)-dimensional Gauss-law subspace; plaquette flip operators \(F_p\) commute; \(K=DHD\) with \(D=\exp(\frac\beta2\sum_pF_p)\) and \(H\) diagonal in electric flux with link weights \(2\cosh\beta\) (\(E_e=0\)) / \(2\sinh\beta\) (\(E_e=1\)). This reproduces:
- \(2\times2\) (32 states, four 8-dim sectors): \((\beta,n)=(0.2,8)\): \(X=2.669065\times10^{-11},z=0,q=2.669075\times10^{-11},r=(1,1,1)\); \((0.6,16)\): \(X=1.052564\times10^{-4},z=2.2\times10^{-16},q=1.052619\times10^{-4},r=(0.999895,0.999895,0.999790)\); \((1.5,16)\): \(X=1.232069,q=2.428317,r=(0.079979,0.079979,0.006796)\). All match PRINCIPAL_FLUX §6.2 to printed digits.
- \(2\times3\) (128 states, four 32-dim sectors): \((0.2,8)\): \(X=1.861733\times10^{-11},q=1.861737\times10^{-11},r=(1,1,1)\); \((0.6,16)\): \(X=7.166108\times10^{-4},z=2.6\times10^{-13},q=7.168677\times10^{-4},r=(0.998568,1.000000,0.998567)\); \((1.5,16)\): \(X=1.269195,q=2.557986,r=(0.004077,0.119606,0.000549)\). All exact identities \(\sum_{k\ne0}(1-r_k)=4q/(1+q)\), \(q=4/\sum_kr_k-1\), \(X=\log(1+z)+\log(1+q)\) hold to \(<10^{-15}\).

### 4.3 Minor table discrepancy in `PRINCIPAL_FLUX` §6.2
For \(2\times3\), \(\beta=1.5\), \(n=16\), the table prints \(q=2.5588\); the independently replicated value is \(q=2.557986\) (difference \(-0.0008\), \(0.03\%\)). Since the exact identity \(q=4/\sum_kr_k-1\) with the table's own \(r=(0.004077,0.119606,0.000549)\) gives \(2.55799\), the replicated value is correct and the printed \(2.5588\) is a minor table typo/rounding; \(X=1.2692\) and all three twists match.

---

## 5. Audit findings, errata and statement-fidelity notes

1. **report §2 prose asymptotic inversion (`ERROR`, non-load-bearing).** It states "at \(x\to0\) (weak coupling) twisted ratios approach \(1\)". In fact \(r_k^{\rm free}\to0\) as \(x\to0\) (\(\beta_{\rm eff}\to\infty\)): \(r_1(0.025)=7.09\times10^{-4}\), and \(r_k\to1\) as \(x\to\infty\) (\(\beta_{\rm eff}\to0\)): \(r_1(25)=0.99999999997\). The report table values themselves are correct.
2. **report §4 series sign/argument typo (`ERROR`, non-load-bearing).** The printed "exact rational series \(\log(\beta/\tanh\beta)=-\beta^2/3+7\beta^4/90-62\beta^6/2835+\cdots\)" is the series of \(\log(\tanh\beta/\beta)\); \(\log(\beta/\tanh\beta)=+\beta^2/3-7\beta^4/90+\cdots\). Checked at \(\beta=0.01\): true \(+3.333\times10^{-5}\), printed series \(-3.333\times10^{-5}\). The threshold formula \(\tanh\beta_*=\delta^{1/(LM)}\) and tables are unaffected.
3. **report §1 zero-flux crossing (`ERROR`, corrected by report; confirmed).** Printed \(0.09891581\) vs exact \(1/x^*=0.098916410511\) (difference \(6.005\times10^{-7}\)). The exact relation is \(\beta_0^{\rm cross}=1/x^*=4\beta_{\rm free}\).
4. **PRINCIPAL_FLUX §6.2 table entry (`ERROR`, minor).** \(2\times3,\beta=1.5,n=16\): printed \(q=2.5588\), replicated \(q=2.557986\).
5. **report Prop. 4.1 proof gap (`COUNTEREXAMPLE` to intermediate claim; final inequality `OPEN`).** The proof asserts \(e^{-\Omega}Z_e^0\le Z_e\le Z_e^0\) and hence \(d_k=1-r_k\ge e^{-\Omega}(1-r_k^0)\). The upper bounds are false. In the 1D reduced scalar rotor (\(\cos m\alpha\) basis, \(x=0.25\)) with \(\pi\)-periodic Weyl-even potential \(U(\alpha)=-0.01\cos2\alpha\) (oscillation \(\Omega=0.02\)), `checks.py` §6.2 gives \(Z_0=1.386318<Z_0^0=1.386319\), \(Z_1=0.890004>Z_1^0=0.886135\), and \(Z=2.276288>Z^0=2.272454\); the same failure occurs at amplitudes \(-0.1\) and (for total \(Z\)) \(-0.001\). The intermediate bound \(Z_e\le Z_e^0\) and \(Z\le Z^0\) therefore fail already for scalar multiplication potentials. The final inequality (4.1) was **not** violated in my tests (amplitudes \(-0.1\ldots1.0\) and 14 random cosine-series potentials; worst \(d/(e^{-\Omega}d^0)=1.0042\)), so I do not label (4.1) false; it is a `PROOF SKETCH WITH GAPS`/`OPEN` item, not a proved theorem by the given argument. A valid bound conditional on \((B^\circ)\) (using \(Z\le1+\delta\) instead of \(Z\le Z^0\)) is
   \[
   \Omega\ge\log\frac{(1-\min_kr_k^0)Z^0}{(1+\delta)(1-r_{\min})}=11.42109\quad(\beta_{\rm eff}=1),
   \]
   still below \(\Omega_{\rm crit}=12.09154\); report's printed \(\Omega_{\rm twist}=8.296\) is not established as a necessary threshold by its argument (though it is weaker than the valid \(11.42109\)).
6. **Reconciliation of threshold families (`NO CONFLICT`).** earlier working reports \(\tau_w=(9.83723,9.95682,10.28896,10.59850)\) are vacuum-sector thresholds (oscillation measured relative to a chosen sector's own free ground); report's \((9.8372,11.1335,11.1333,10.0345,11.9807,11.3753,11.4210)\) are thresholds on one global \(\Omega\) from orbit/twist sums. Both were re-derived and are internally consistent; they answer different questions.
7. **report refinement (`NO ERROR in report`).** report's sectorwise bound (0.2) is valid in the unrestricted positive sector-trace class; report sharpens the weight-2 case under cubic symmetry to \(r_2\ge r_c+\tfrac43e^{-\Omega}(\theta_{\rm free}^0+\Theta_3^{\rm free})/(1+\delta)\), equal to \(0.999875134101\) at \(\Omega_{\rm crit}\). It should be cited as a cubic refinement, not as disproving report.
8. **report sibling errata integrated (`QUOTE` earlier working reports).** (a) 2D SU(2) torus formula: \(Z_n\) carries \((a_R/d_R)^{n^2}\); report's formula and thresholds \(1.12750/0.49681\) are withdrawn (report correct; corrected \(D_3\) root \(2.7251055970\), \(D_2\) root \(1.0255995853\)). (b) Stale E-only factor-7 flux-gap claims in `E_FLUX.md`, `EXTRA_ASSUMPTIONS_IMPLY_H2.md`, `R4_TO_BPLOC.md`, `OS_TRANSFER_GAP.md`, `2D_ANALOG.md` remain direction-reversed; universal consequence is \(\ell_0\Delta_{\rm flux}\ge\log(m_f/t_i)\ge6.998509\) (8.097121 only for a 3-orbit, 8.944419 only for 7 degenerate bottoms), with the \(\varepsilon=7\) positive-sector counterexample. (c) `CORRECTIONS_MASTER` C10 replacement sentence overclaims (flux bound gives flux part \(F\le1/548\) only with \(q\le\eta\le1/16440\); neutral \(D_0\le1/548\) is still needed for E). (d) Hypercubic 3-orbit factor only on isotropic tori \(T_0,T_3\), not mixed-aspect \(T_1,T_2\). (e) "One axial twist controls all flux" is a cubic-principal-box statement only; on mixed-aspect FVC tori use three independent/all-seven twists. (f) "rStation twist windows" is a mislabel (see §3).
9. **report coordinate caveat (`ERROR`, previously corrected).** The claimed twist-grading incompatibility was a coordinate-mix artifact; in physical holonomy \(\alpha\in(\mathbb R/2\pi\mathbb Z)^3\), \(C_k:\alpha\to\alpha+\pi k\) and \(U_{1\ell}\) is \(\pi\)-periodic, preserving \(m\bmod2\). Confirmed by earlier working reports; my theta/twist formulas use this convention.
10. **External claims** (Misumi, rStation) are `CLAIMED`/unrefereed and live in different limits; none should be cited as a 4D SU(2) Wilson theorem or as an input to \((B^\circ)\)/\(E\).

---

## 6. OPEN items and blockers

- **Actual 4D SU(2) Wilson at a principal box:** all sector-resolved data \(z_N(s),\varphi_N(s),r_{N,k}(s)\), flux/neutral gaps and thermal traces, the effective nonperturbative holonomy potential \(V_{\rm eff}^{(s)}\), sector-resolved continuum convergence \((P_{\rm sec})\), and the one-box equivalence \((B_{\rm tun})\Leftrightarrow\exists s\,X_{\rm cont}(s)<1/8192\) remain **OPEN**. No actual-Wilson counterexample is constructed; all no-gos are finite positive-sector/spectral or reduced-model results.
- **report final inequality (4.1)** for scalar multiplication potentials: proof invalid as written; final inequality untested beyond small 1D samples - **OPEN** (not load-bearing for the main package; the valid bound \(11.42109\) replaces \(8.296\) as a necessary threshold if needed).
- **Uniform-in-\(N\) control** of nonconstant modes and strong-coupling-to-principal-trajectory bridges: **OPEN**.
- **External comparator:** Misumi's R²×T² fixed-\(N\) weak-coupling theorem is not a 4D continuum or principal-box result; rStation #6's \(N>64\) conjecture and all rStation claims are unverified/unrefereed; no external input closes any estimate here.
- **Sibling reports** report..046,048 were read at finalization; their `checks.log`s report PASS and the handful of algebraic items I spot-checked agree; I did not replay their finite-group tables or the 2D nonabelian brute-force integrals (report), so those remain `QUOTE`/externally reported within this verdict card.

---

## 7. Credits

Internal prior slots cited: report (`PRINCIPAL_FLUX`), report (`TRACE_TWIST`), report (`ZERO_FLUX_TRACE`), report, report, report, report, report, report, report (global survey and raw external snapshots; 97/97 checks), and report..046,048. External credits (see report §7 for full list): Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim Yang-Mills package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence); T. Misumi arXiv:2612.00849v1 (unrefereed); rStation `https://rstation.ai/problems/yang_mills/papers` #2/#4/#6/#8/#11 (AI-generated, unrefereed, no explicit licence; cite only); T. Grover arXiv:2611.07400; an external public claim Haldane gap preprint (Sept 24, 2026); J. Piazza & H. Shen arXiv:2610.35286; H. Shen arXiv:2611.39042; R. Nissim arXiv:2510.22788; Smith Zenodo 24094979; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0) and `hairer/humanise-yang-mills` (CC-BY-4.0); Yi Yu Zenodo 25530047 (cite only). No unlicensed material was copied.

**Final one-line status:** Opening-5 sector-resolved thresholds, twist ratios, cubic LP, and 2D/2+1D benchmarks are independently replicated (112/112 checks); the strongest current claims are exact finite-\(N\)/reduced-model results; actual 4D SU(2) Wilson remains **OPEN**; one proof gap (report Prop. 4.1) and several minor errata are recorded.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
