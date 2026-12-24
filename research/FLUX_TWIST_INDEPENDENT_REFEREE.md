# Independent Referee and Replication Report: Flux/Twist Sector Thermodynamics and Twisted-Ratio Constraints

## Integrator card

- **Exact claims and labels:**
  1. **PROVED (finite-volume centre-graded algebra).** The Walsh dictionary on \(\mathbb Z_2^3\), the sharp all-subset twist-budget constants \(K_S\) for all \(127\) nonempty twist subsets (exact rational primal/dual certificates; \(35\) blind, \(92\) spanning), the three shape-saturated tables (cubic \(S_3\), rectangular \(S_2\), generic), the sufficient threshold \(d_k\le(\delta-A)/[K_S(1+\delta)]\) under \(z\le A\), and the shape-orbit trace/gap floors are all confirmed by an independent exact implementation.
  2. **COUNTEREXAMPLE (positive centre-graded kernel class only; not actual Wilson).** All \(35\) non-spanning twist sets admit a strictly positive kernel with \(r_k=1\) on \(S\) and \(X>c\); all \(91\) proper spanning sets admit positive data with identical measured twists and different \(X\) (hence different dominant-sector order). Explicit same-twist, same-\(p_{\rm flux}\), same-\(X\) pairs with opposite dominant sector are exhibited for representative sets of sizes \(3,4,5\).
  3. **PROVED (reduced anisotropic free-rotor model); NUMERICAL (root brackets).** The anisotropic sector calculus identities, positivity, and twisted-ratio formula are verified at 70-digit precision; switching roots are verified to \(30+\) digits: \(\beta_*^{T_1}=0.829867143714526\ldots\), \(\beta_*^{T_2}=2.000443671854695\ldots\).
  4. **NUMERICAL (exact finite 2+1D \(\mathbb Z_2\) transfer matrices; toy model).** An independent transfer-matrix construction matches direct brute-force 3D gauge partition functions (\(2\times2\times1\), \(2\times3\times1\)), reproduces all sampled seed isotropic and anisotropic table rows, and finds no genuine violation of shortest-cycle dominance, twisted-ratio ordering, or the no-thermal-switching observation on added stress points (\(2\times5\), \(3\times4\), extreme couplings).
  5. **ERRATA (five, all minor; main inequalities and constants survive).** (E1) Literal "tensor an \(X=c\) kernel with a neutral block" construction is not at \(X=c\); corrected rescaling restores sharpness. (E2) On \(S_2\), one inclusion-minimal bounded saturated set has size \(4\) (five minimal sets total, sizes \(3,3,3,3,4\)); the "all minimal sets have size \(3\)" phrasing is inaccurate but all constants/counts are correct. (E3) For six measured twists, equal \(p_{\rm flux}\) and \(X\) force identical sector data, so the "identical \(p_{\rm flux}\) and \(X\) if desired" ambiguity holds only for \(|S|\le5\), not \(|S|=6\). (E4) The maximum twisted ratio at \(T_2,\beta=1\) is along the thick direction \(k=(1,0,0)/(0,1,0)\), not the thin direction \(k=(0,0,1)\) as a parenthetical guessed; quoted values are correct. (E5) The \(n=1\) thermal fraction row for \(2\times4,\beta=0.60\) came from truncated Lanczos spectra rather than the full trace; exact traces give \(0.527/0.241/0.233\) versus \(0.562/0.224/0.213\) reported; the no-switching conclusion is unaffected.
- **Scope:** finite-volume exact algebra, reduced anisotropic free-rotor model, and exact finite \(2+1\)D \(\mathbb Z_2\) toy matrices only. No actual 4D SU(2) Wilson principal-box theorem, sector gap, twisted ratio, or continuum transfer is proved here; those remain OPEN.
- **Constants:** \(c=1/8192=1.220703125\times10^{-4}\); \(\delta=e^c-1=1.220777633837710765\times10^{-4}\); \(L=\log(1/\delta)=9.010852311502157\ldots\); \(L+\log3=10.109464600170\ldots\); \(L+\log2=9.7039990\ldots\); \(P=\delta/(1+\delta)=1.2206286222\times10^{-4}\); \(r_{\min}=0.999755874275555\ldots\); \(r_3=0.999918624759\ldots\); \(r_{23}=0.999902349710\ldots\); \(r_{13}=0.999877937138\ldots\); \(r_{\rm all}=0.999860499586\ldots\).
- **Files:** `CLAIM.md`, `algebra_referee.py`, `algebra_referee.log` (84 PASS / 0 FAIL), `z2_referee.py`, `z2_referee.log` (29 PASS / 0 FAIL), `REPORT.md`.
- **One-line public summary:** Independent exact replication and adversarial referee report on flux/twist sector budgets, shape-resolved thresholds, partial-twist blindness, anisotropic free-rotor switching, and exact 2+1D \(\mathbb Z_2\) transfer tables, with five minor errata and locked scope verdicts.
- **Opening exploited:** the finite-volume shape-resolved flux/twist budget theorem, the anisotropic free-rotor sector calculus and switching-root tables, and the all-subset twist-budget replication seed.
- **Ledger item moved:** twisted-ratio constraints with neutral spectral input and partial-twist blindness, shape-resolved LP thresholds, anisotropic boxes and switching, and exact reduced-model/toy sector tables are moved from unverified seed status to independently certified status (`PROVED` finite-volume, `COUNTEREXAMPLE` positive-kernel class, `NUMERICAL` toy/reduced), with five exact errata recorded; actual 4D SU(2) Wilson sector data, gaps, sector-resolved convergence, and FVC bridge input remain OPEN.

---

## 1. Opening exploited -> result -> ledger status change

The seed campaign left a sharp finite-volume algebra: Walsh inversion of flux-sector probabilities, a nine-orbit classification of sharp twist-subset LP constants \(K_S\), shape-symmetry reductions (\(S_3,S_2,1\)), orbit trace/gap floors, partial-twist non-identifiability witnesses, an anisotropic free-rotor calculus with switching roots, and exact \(2+1\)D \(\mathbb Z_2\) transfer matrices as a toy testbed. This referee work independently rederived the algebra from the definitions (without importing seed code), rebuilt the \(\mathbb Z_2\) transfer operator from a boundary-basis/homology construction, and attacked every stated claim at its boundary and at its sharpness witness.

**Ledger change.** The finite-volume threshold/LP/shape/orbit/blindness package is independently certified (`PROVED` finite-volume; `PROVED-CONDITIONAL` for continuum transfer on sector-resolved convergence); the positive-kernel witnesses are certified `COUNTEREXAMPLE` in that class; the free-rotor results are confirmed (`PROVED` reduced model; roots `NUMERICAL`); the \(2+1\)D \(\mathbb Z_2\) statements are confirmed as `NUMERICAL` toy results; five exact errata are recorded. No actual-Wilson ledger item is closed: the missing dynamical input is unchanged.

---

## 2. Independent exact algebra referee (`algebra_referee.py`, 84 PASS / 0 FAIL)

All checks below use exact `Fraction` arithmetic unless stated; constants and free-rotor values use 80-digit `Decimal`.

### 2.1 Walsh dictionary and constants
- Verified constants against quoted digits: \(\delta\), \(L\), \(L+\log3\), \(L+\log2\), \(r_{\min}\), \(r_3\), \(r_{23}\), \(r_{13}\), \(r_{\rm all}\).
- Verified on 500 random rational probability vectors:
  \[
  p_e=\frac18\sum_k\chi_e(k)r_k,\qquad p_{\rm flux}=\frac18\sum_{k\ne0}d_k,\qquad
  p_e=\frac14\sum_{k:\,k\cdot e=1}d_k-p_{\rm flux}.
  \]
- Verified the zero-flux dominance identity \(p_0-p_e=\frac14\sum_{k:k\cdot e=1}r_k\) on positive-\(r\) samples.

### 2.2 All-127-subset LP constants \(K_S\)
The LP is \(K_S=\max\{\sum_{e\ne0}p_e: p_e\ge0,\ 2\sum_{e:k\cdot e=1}p_e\le1\ \forall k\in S\}\), with dual \(K_S=\min\{\sum_{k\in S}y_k: y_k\ge0,\ 2\sum_{k:e\cdot k=1}y_k\ge1\ \forall e\ne0\}\). For all \(92\) spanning subsets, an explicit primal vertex and exact dual certificate were transported from six GL(3,2) representatives using the contragredient sector action \(e\mapsto M^{-T}e\); all primal and dual feasibility checks pass exactly, and objective primal = objective dual proves optimality without trusting vertex enumeration. As an independent cross-check, exhaustive rational vertex enumeration was also run on the six bounded orbit representatives and agrees. Result:
\[
\begin{array}{c|cccccc}
S\text{ type}&\text{basis (3)}&\text{4-set with line}&\text{4-cap}&5\text{-set}&6\text{-set}&\text{all 7}\\\hline
\#\text{ subsets}&28&28&7&21&7&1\\
K_S&3/2&5/4&1&1&1&7/8
\end{array}
\]
and \(K_S=\infty\) for all \(35\) non-spanning subsets (7 singles, 21 pairs, 7 Fano lines), each with an explicit flat direction \(e\in S^\perp\setminus\{0\}\).

### 2.3 Shape-saturated tables and orbit floors
- \(S_3\): 7 saturated sets; counts \(K=3/2:1,\ 1:2,\ 5/4:1,\ 7/8:1,\ \infty:2\); sector orbits \(3,3,1\).
- \(S_2\): 31 saturated sets; counts \(K=3/2:4,\ 5/4:4,\ 1:11,\ 7/8:1,\ \infty:11\); sector orbits \(2,2,1,1,1\).
- Generic: 127 sets; counts \(K=3/2:28,\ 5/4:28,\ 1:35,\ 7/8:1,\ \infty:35\); sector orbits \(1^7\).
- The gap-floor constants \(L+\log3\), \(L+\log2\), \(L\) are confirmed numerically and algebraically from \(Z_O\le(\delta-z)/g\) and \(Z_O\ge m_e e^{-sE_{e,0}}\).

### 2.4 Threshold sufficiency and sharpness
For all \(92\) spanning subsets and \(A\in\{0,\delta/4,\delta/2,3\delta/4\}\), the scaled primal vertex at \(\varepsilon_S(A)=(\delta-A)/[K_S(1+\delta)]\) satisfies \(d_k\le\varepsilon_S(A)\) for \(k\in S\), and at \(A=0\) using \(1.02\,\varepsilon_S(0)\) gives \(X>c\). Thus the sufficient threshold and its sharpness in the positive centre-graded kernel class are independently confirmed.

### 2.5 Partial-twist blindness and ambiguity
- **Non-spanning \(S\) (all 35):** with \(e\in S^\perp\setminus\{0\}\) and \(t=2\delta\), the strictly positive convolution kernel with eigenvalues \(1\) on \(e=0\) and \(t\) on \(e\) has \(X=\log(1+2\delta)>c\) and \(r_k=1\) for all \(k\in S\).
- **Proper spanning \(S\) (all 91):** exact nullspaces confirm a nonzero direction preserving measured twists and total sum but changing \(p_{\rm flux}\) (hence \(X\)); explicit same-twist, same-\(p_{\rm flux}\), same-\(X\) pairs with opposite dominant sector are exhibited for representative sets \(\{1,2,4\}\), \(\{1,2,3,4\}\), \(\{1,2,4,7\}\), \(\{1,2,3,4,5\}\), \(\{1,2,4,5,6\}\).
- **Sharp rank refinement (E3):** adding the \(p_{\rm flux}\) row to the total-sum and \(|S|\) twist rows gives nullspace dimensions \(3,2,1,0\) for \(|S|=3,4,5,6\). Hence for \(|S|=6\) no two distinct sector distributions share all six twists, \(p_{\rm flux}\), and \(X\); the "identical \(p_{\rm flux}\) and \(X\) if desired" ambiguity holds only for \(|S|\le5\).

---

## 3. Independent \(2+1\)D \(\mathbb Z_2\) transfer referee (`z2_referee.py`, 29 PASS / 0 FAIL)

### 3.1 Independent construction and normalization
Cycles are generated as boundaries of the \(V-1\) independent faces plus four homology representatives; each cycle is labelled by its boundary-basis coordinate \(b\in\mathbb F_2^{V-1}\) and homology \(h\in\mathbb F_2^2\). The spatial kernel is an XOR convolution by
\[
g[b]=\cosh(\beta_s/2)^V\bigl[\tanh(\beta_s/2)^{|b|}+\tanh(\beta_s/2)^{V-|b|}\bigr],
\]
because each boundary class has exactly the two face-subset preimages \(S\) and its complement. Temporal weights are \(\kappa_h(b)=\cosh(\beta_t)^{2V}\tanh(\beta_t)^{|m_h(b)|}\), scaled by one global constant that cancels all ratios. Matrix-vector products use a Walsh-Hadamard convolution; small blocks use dense Jacobi and large blocks use Lanczos with reorthogonalization. The exact \(n=1\) sector trace is evaluated independently as
\[
\operatorname{Tr}T_h=\|g\|_2^2\sum_b\kappa_h(b).
\]
Direct enumeration of all \(2^{3VN_t}\) gauge fields on \(2\times2\times1\) and \(2\times3\times1\) gives \(Z_{\rm brute}/\operatorname{Tr}T=2^{3VN_t}\) to \(10^{-10}\) relative accuracy at three coupling pairs each, confirming normalization and transfer structure.

### 3.2 Seed table replication
- All eight sampled isotropic rows (\(2\times2\), \(2\times3\), \(2\times4\), \(3\times3\), at the tabulated \(\beta,n\)) match seed \(X\), twists, and gaps within printed precision.
- All \(36\) anisotropic table rows (nine coupling pairs for each of four shapes) match within the tabulated precision; no coupling-anisotropy switch of the dominant sector appears.
- Ten sampled thermal-fraction rows match; the one exception is the \(2\times4,\beta=0.60,n=1\) row (E5 below).

### 3.3 Expanded stress scan
Added points \(2\times5\) and \(3\times4\) at \(\beta=1.0\), plus anisotropic extremes \((\beta_s,\beta_t)=(0.25,1.5)\), \((1.5,0.25)\), \((2.0,0.15)\) across shapes, show:
- gap dominance by the shortest-cycle sector \((1,0)\) for \(L_x<L_y\) (tied on square tori, with \((1,1)\) never dominant);
- twisted-ratio ordering \(r_{11}\le r_{10}<r_{01}\) for \(L_x<L_y\) within double-precision resolution;
- no thermal-\(n\) argmax switch over \(n\in\{1,2,4,8,16,32\}\) away from exact square-shape ties.
All statements remain `NUMERICAL` finite-matrix toy observations, not actual-Wilson results.

---

## 4. Free-rotor anisotropic calculus (70-digit checks)

Using 80-digit `Decimal` theta sums:
- Verified the anisotropic sector identities \(Z_0=(A_0+1)/2\), \(Z_e=\frac12\prod_j f_{e_j}(4x_j)\), \(\sum_e Z_e=1+\theta_{\rm free}\), \(\theta_e^{\rm exc}=e^{x\cdot e}Z_e-1\), the switching criterion \(\theta_e^{\rm exc}<\theta_0^{\rm exc}\iff B_e<1+1/A_0\), and full-weight vacuum dominance \(0<Z_e<Z_0\) at four anisotropic points (including \(x=(0.05,0.5,2)\)).
- Confirmed quoted table values: isotropic benchmark \((2.285028123,2.575307114,3.589835505,4.892246258)\); \(T_1,\beta=0.5\): \(\theta_0=1.128673865\), thin flux \(1.090826017\); \(T_1,\beta=1\): \(\theta_0=3.494037229\); \(T_2,\beta=1\): \(\theta_0=5.069480103\), \(\theta_{001}=4.928680709\), difference \(0.140799394\), and thin flux is the global minimiser.
- Confirmed twist values: \(T_2,\beta=1\): \(r_{111}=0.0110996\), max \(0.0112019\); \(T_1,\beta=1\): \(r_{111}=0.0156254\), max \(0.0297844\). Direction audit (E4): the maximum is along the thick direction, \(r_{100}=r_{010}=0.011201909\) and \(r_{001}=r_{111}=0.011099611\) at \(T_2\); \(r_{100}=0.029784396\) versus thin \(r_{010}=r_{001}=0.015625386\) at \(T_1\).
- Roots: \(\beta_*^{T_1}=0.829867143714526\ldots\) and \(\beta_*^{T_2}=2.000443671854695\ldots\), with phase signs on both sides confirmed.
- Cross-checks: the cubic-symmetric spectra counterexample with equal total trace, spectrum, and gap but twist-orbit ratios \((1/2,2/5,3/10)\) and \((2/5,2/5,3/5)\) is exact; the weighted FVC slack arithmetic gives \(0.102497582=7.021084\,D_*\) for the naive substitution, uniform \(\eta_*=e^{D_*/30}-1=4.867364226\times10^{-4}\), and \(\delta_{\rm tw}=8\eta_*/(7(1+\eta_*))=5.559995720\times10^{-4}\).

---

## 5. Consolidated errata

| ID | Seed statement | Exact audit result | Impact |
|---|---|---|---|
| E1 | Sharpness proof: tensor a pure-flux kernel at \(X=c\) (trace \(1+\delta\)) with neutral block of trace \(1+A\) "gives \(z=A\) and \(X=c\)" | Literal tensor has \(Z=(1+\delta)(1+A)\), so \(X=c+\log(1+A)\). At \(A=\delta/2\), \(X=1.831073313951\times10^{-4}>c\). Corrected witness rescales the flux part to trace \(1+(\delta-A)/(1+A)\); then \(Z=1+\delta\), \(z=A\), and active defects equal \(\varepsilon_S(A)\) exactly. | Construction slip only; threshold theorem and sharpness remain true. |
| E2 | \(S_2\) table: "all minimal bounded sets have size 3" | Exact enumeration finds five inclusion-minimal bounded saturated sets: four of size \(3\) with \(K=3/2\) (\((1,2,4),(2,4,7),(1,3,5),(3,5,7)\) in bit labels) and one of size \(4\) with \(K=1\), namely \((2,3,4,5)\). | Wording only; counts \(4,4,11,1\), blind \(11\), and constants unchanged. |
| E3 | Proper spanning \(S\): same measured twists may have "identical \(p_{\rm flux}\) and \(X\) if desired" | Exact rank: nullspace with rows (total, \(p_{\rm flux}\), \(d_k,k\in S\)) has dimension \(3,2,1,0\) for \(|S|=3,4,5,6\). For \(|S|=6\), same twists and same \(p_{\rm flux}\) fix the full sector distribution; only different-\(X\) ambiguity exists. | Refines ambiguity statement; dominant-sector ambiguity via different \(X\) holds for all 91 proper spanning sets. |
| E4 | \(T_2,\beta=1\) max twist ratio parenthetically guessed at \(k=(0,0,1)\) | Maximum is at thick direction \(k=(1,0,0)\) or \((0,1,0)\): \(0.011201909\); \(k=(0,0,1)\) gives \(0.011099611=r_{111}\). At \(T_1,\beta=1\), max is \(r_{100}=0.029784396\). | Direction label only; quoted numbers correct. |
| E5 | \(2\times4,\beta=0.60\) thermal fractions at \(n=1\): \(0.562/0.224/0.213\) | Those values used a truncated Lanczos spectrum (56 of 128 eigenvalues). Exact traces \(\operatorname{Tr}T_h\) give \(0.527/0.241/0.233\). | One table entry; no-switching conclusion unchanged; exact \(n=1\) fractions should replace it. |

---

## 6. Scope verdicts by ledger item

| Ledger item (descriptive) | Verdict | Evidence |
|---|---|---|
| Actual-Wilson twisted ratios \(r_{k,N}\) and neutral trace \(z_N\) at principal box | **OPEN** | No actual 4D SU(2) Wilson values are supplied by the seeds or this referee; only finite-volume algebra and toy/reduced models. |
| Actual-Wilson sector gaps \(E_{e,0}\) and flux-vacuum ordering near \(\beta\sim1\) | **OPEN** | Gap floors are conditional on \(X\le c\) and actual spectral input; no Wilson dynamics evaluated. |
| Shape-resolved LP thresholds (cubic \(S_3\), \(S_2\), generic) on finite Wilson boxes | **PROVED** finite-volume algebra; **PROVED-CONDITIONAL** continuum under sector convergence; actual Wilson **OPEN** | 92/92 spanning certificates exact; shape tables \(S_3,S_2,1\) verified; thresholds sharp in positive-kernel class. |
| Twisted-ratio constraints with \(z/A\)/neutral spectral input; partial-twist blindness and witnesses | **PROVED** finite-volume algebra; **COUNTEREXAMPLE** positive-kernel class; conditional on supplied \(z\le A\) and sector data; actual Wilson **OPEN** | All 35 blind sets and 91 proper spanning ambiguity directions verified; E1/E3 corrections; no actual-Wilson input. |
| Anisotropic boxes and flux-vacuum switching; symmetry-protected vs thermal switching | **PROVED** reduced free-rotor identities; **COUNTEREXAMPLE** reduced model; **NUMERICAL** roots/toy \(2+1\)D \(\mathbb Z_2\); actual Wilson **OPEN** | Switching roots verified; \(T_1/T_2\) opposite phases confirmed; toy Z2 switching only at square-shape symmetry ties. |
| Sector-resolved \((P_{\rm sec})/(B_{\rm tun})\) and FVC four-torus slack allocation | **PROVED-CONDITIONAL** algebra; actual Wilson **OPEN** | Weighted slack arithmetic and uniform \(\eta_*,\delta_{\rm tw}\) verified; sector-resolved convergence still unproved. |
| Exact \(2+1\)D \(\mathbb Z_2\) / free-rotor / 2D \(SU(2)\) sector tables and separators | **PROVED** exact finite identities; **NUMERICAL** finite matrices/roots; no actual-Wilson overclaim | Brute-force normalization and 36 anisotropy rows match; E4/E5 recorded; toy scope explicit. |
| Bridge to constructive/existence consumers with missing dynamical input named | **OPEN** | Missing input remains actual Wilson twisted ratios \(r_{k,N}\), neutral trace \(z_N\), sector-resolved convergence \((P_{\rm sec})\), and a uniform dynamical bound on \(z_N\); no bridge closes without them. |

---

## 7. Reproducibility

Run from this work directory (Python 3 standard library only; deterministic; no file reads):
```sh
python3 algebra_referee.py   # SUMMARY PASS=84 FAIL=0; ALL REFEREE CHECKS PASSED
python3 z2_referee.py        # SUMMARY PASS=29 FAIL=0; ALL Z2 REFEREE CHECKS PASSED
```
Logs: `algebra_referee.log`, `z2_referee.log`. The algebra script uses `Fraction` for all linear/LP/certificate checks and 80-digit `Decimal` for constants, free-rotor theta values, and root brackets. The \(2+1\)D \(\mathbb Z_2\) script uses double precision and reports its numerical scope; table comparisons are against the seed printed precision.

## 8. Final referee verdict

The core finite-volume theorems, exact LP constants, shape tables, orbit bounds, blindness witnesses, reduced free-rotor switching calculus, and sampled \(2+1\)D \(\mathbb Z_2\) transfer tables survive independent attack. Five minor errata (E1-E5) are recorded; none changes a main inequality or constant, except that the literal sharpness tensor construction must be rescaled as in E1 and the \(|S|=6\) same-\(X\) ambiguity claim must be dropped as in E3. No statement in this report is an actual 4D SU(2) Wilson theorem or counterexample.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
