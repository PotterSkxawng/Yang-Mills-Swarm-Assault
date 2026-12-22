# Mode-resolved Gram bounds and exhaustive 4D alias-block scan

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Mode-resolved Gram lemma (`PROVED`, finite-dimensional algebra).** Whenever the H2 block objects \((T,T_A,T_B)=(\Phi,V,\Psi)\) are block-diagonal in an orthogonal decomposition \(H=\bigoplus_K H_K\) (here: coarse momentum sectors of the translation-invariant alias block), H2 at \((C_A,C_B)\) is equivalent to the per-sector scalar conditions \((C_A-\alpha_K)(C_B-\beta_K)\ge\delta_K^2\) for all \(K\), \(C_A>\max_K\alpha_K\). Therefore the scalar Gram bound should be applied **per sector**:
   \[
   C_B \ge \max_K\Big(\beta_K+\frac{\delta_K^2}{C_A-\alpha_K}\Big) \quad\text{(mode-resolved Gram)},
   \]
   not only to the mode-blind global maxima \(\beta_{\max}+\delta_{\max}^2/(C_A-\alpha_{\max})\). The latter can be arbitrarily larger (exact rational example and a blow-up family in §1; ratio \(900.9\times\) at \(C_A=10.001\) in a two-block rational model), and in the 4D cube data it diverges as \(C_A\downarrow\alpha_{\max}\) while the exact frontier stays finite.

2. **Exhaustive 4D \(L=8,n=2\) scan resolves report's candidate-set caveat (`NUMERICAL`, all 70 orbits both maps).** I recomputed \(\delta_K\) and the exact per-\(K\) frontier for **all 70** coarse-momentum orbits of the 4D \(L=8\) (\(M=16,n'=4\)) first-chaos alias block. Global constants agree with report:
   - path: \(\alpha_{\max}=47.18606535@(0,0,0,1)\), \(\beta_{\max}=1.689354047@(0,0,0,1)\), \(\delta_{\max}=8.714914277@(0,0,0,1)\), \(\rho_{\rm glob}=0.9761036\);
   - cube: \(\alpha_{\max}=3.726282189@(0,0,0,4)\), \(\beta_{\max}=1.385845745@(0,0,4,4)\), \(\delta_{\max}=0.5395157466@(0,0,0,2)\), \(\rho_{\rm glob}=0.2374154\) (local max \(0.4202019\) at \((0,0,0,2)\)).
   No non-candidate orbit exceeds these. Scan-vs-report α/β consistency is \(\le 7.1\times10^{-13}\) (path), \(\le 1.0\times10^{-14}\) (cube).

3. **The "cube Gram is loose/not sharp" reading of INTERP_NUM is an artifact of mode mixing (`NUMERICAL` + `PROVED`).** With per-sector Gram, over all 70 cube orbits and \(C_A\in\{3.73,3.735,3.74,3.75,3.76,3.8,4,5,6,8,10,20\}\):
   \[
   \max_K\Big(\beta_K+\frac{\delta_K^2}{C_A-\alpha_K}\Big)=\max_K C_B^{\min}(K;C_A)
   \]
   to **machine precision (max relative gap \(8.0\times10^{-16}\))**. In contrast, report's mode-blind global Gram is \(5.334379\) at \(C_A=3.8\) (\(3.85\times\) exact \(1.3858457453\)) and \(79.67848\) at \(C_A=3.73\) (\(55.8\times\) exact \(1.4289234927\)). On the path map mode-resolved Gram differs from exact by at most \(5.94\times10^{-5}\) relative (at \(C_A=48\), decreasing to \(1.3\times10^{-7}\) at \(C_A=1000\)).

4. **Cube frontier has a small near-threshold transition missed by report's grid (`NUMERICAL`).** The exact cube frontier is **not** flat at the corner all the way to \(\alpha_{\max}\): at \(C_A=3.73,3.735,3.74\) it is governed by the axial mode \((0,0,0,3)\) with values \(1.42892349,1.41155982,1.39487831\); at \(C_A=3.75\) and above it is flat at the corner \((0,0,4,4)\) value \(\beta_{\rm corner}=1.3858457453\). report started its grid at \(C_A=3.8\). Mode-resolved Gram tracks exact on both sides of the transition.

5. **2D/3D all-orbit verification of the mode-resolved Gram and sharpened cross bound (`NUMERICAL`).** On 18 all-orbit cases (2D moving \(n=2..8\) path/cube, 3D moving \(n=2,3\) path/cube; 152 frontiers):
   - mode-resolved Gram \(\ge\) exact always; max relative gap \(2.51\times10^{-2}\) (one 3D cube \(n=3,C_A=2\) frontier, where exact is at \((0,4,4)\) and per-\(K\) Gram at \((0,3,3)\)); typical gap \(\le10^{-3}\), and global mode-blind Gram can exceed mode-resolved Gram by up to \(9.13\times\) (2D up to \(1.39\times\)).
   - For the report coarse/fibre decomposition (\(T=\Phi=[[A,C],[C^*,D]]\), \(B_c=\Psi|_{H_c}\)):
     \(\alpha_D=\|D^{-1}\|\), \(\beta_0=\|A^{-1/2}B_cA^{-1/2}\|\), \(\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|\),
     the sharpened bound \(\delta^2\le\alpha_D\beta_0\kappa/(1-\kappa)^2\) (an earlier working report) has **0 violations** on 34 delta-extremal orbit rows and 18 all-orbit cases; the lower bound \(\delta^2\ge(c_0/\tau)\kappa\) (\(c_0=\lambda_{\min}(A^{-1/2}B_cA^{-1/2})\), \(\tau=\|\Phi\|\)) has 0 violations (max lower/\(\delta^2=0.9527\)). In \(d=2\) every nonzero-\(K\) block has \(\dim H_c=1\), so the report upper bound is an **exact equality** (ratio \(1\) to \(10^{-9}\)); in 3D path blocks (dim \(H_c=2\)) it has up to \(2\%\) slack (max ratio \(0.9804\) over all-orbit checks; \(0.9797\) at the delta-extremal orbit). Formula agreement: \(\alpha,\beta,\delta^2\) from the coarse/fibre decomposition match INTERP_NUM to \(1.6\times10^{-13}\), \(7.3\times10^{-15}\), \(3.9\times10^{-13}\).

6. **Scaling of the other conditional inputs (`NUMERICAL`; finite-range effective exponents only).** Beyond report's \(\delta\sim n^{-p}\) fits I fitted \(\alpha-1\), \(\beta-1\), \(\kappa\) and the report factors on the same 34 rows:
   - path-favoured (moving \(L=2n+4\), 2D): \(\delta\): \(p=1.010\pm0.021\), \(\delta^2\): \(p=2.021\pm0.043\), \(\alpha-1\): \(p=2.163\pm0.041\), \(\kappa\): \(p=0.907\pm0.083\).
   - cube (moving 2D): \(\delta\): \(p=1.552\pm0.036\), \(\delta^2\): \(p=3.104\pm0.072\), \(\alpha-1\): \(p=1.743\pm0.060\), \(\beta-1\): \(p=1.678\pm0.146\), \(\kappa\): \(p=3.033\pm0.069\).
   - 3D moving path (\(n=2..4\)): \(\delta\): \(p=0.946\pm0.041\), \(\delta^2\): \(p=1.892\pm0.082\), \(\kappa\): \(p=0.249\pm0.039\); 3D cube: \(\delta\): \(p=1.378\pm0.068\), \(\kappa\): \(p=2.562\pm0.151\).
   - **Path \(\beta-1\) is pre-asymptotic**: it rises from \(0.1515\) at \(n=2\) to \(0.2321\) at \(n=8\) (fit exponent \(-0.393\pm0.119\); \(n(\beta-1)\) rises \(0.303\to1.857\)), so no numerical evidence yet that \(\beta-1=O(1/n)\) for the path , although the measured range is compatible with a finite eventual ceiling \(K_1\approx2\). Cube \(\beta-1\) decreases cleanly (\(n(\beta-1):0.893\to0.308\)).
   - **\(\kappa\) is the slow factor on path, co-decays on cube**: path \(\kappa\) decays only \(\sim n^{-0.9}\) (2D) or \(\sim n^{-0.25}\) (3D, 3 points) while \(\delta^2\) decays \(n^{-1.9..-3.4}\); \(\beta_0\uparrow1\) and \(\alpha_D\downarrow1\) slowly. Cube \(\kappa\) decays \(\sim n^{-3.0}\), essentially matching \(\delta^2\sim n^{-3.1}\). Consequently the stronger coherence target \(\kappa\le K/n^2\) is compatible with the cube  but **not** with the path ; only \(\kappa\le K/n\) is supported there.

7. **What is still not proved for actual Wilson (`OPEN`).** All computations are first-chaos linearized SU(2)=lattice Maxwell alias blocks on small tori (the archived tree-level ), not nonlinear SU(2) Wilson; report shows first-chaos truncation is not an upper bound for higher chaos; the moving-\(L\) protocol is only a rough analogue of the dyadic RG tower (fixed-\(L\) exponents \(p=1.55\)-\(1.68\) are not tower exponents); at the smallest 4D torus \(\alpha_{\max}=47.19\) (path) and \(\beta_{\max}=1.689/1.386>1\), so a fixed \(C_A^0=O(1)\) step law fails at \(n=2\). No unconditional \(\delta_j^2=O(m/n)\), \(\kappa_j\le K_1/n\), or H2 for actual SU(2) Wilson is proved here. Connection to openings: §5.

---

## 1. Mode-resolved Gram lemma and exact rational checks

### 1.1 Lemma (`PROVED`)

Let \(H=\bigoplus_K H_K\) be an orthogonal decomposition with \(T=\bigoplus_K T_K\), \(T_A=\bigoplus_K T_{A,K}\), \(T_B=\bigoplus_K T_{B,K}\), where on each sector \(T_K\succ0\) and \(T_{A,K},T_{B,K}\succeq0\). Define
\[
\alpha_K=\|T_K^{-1/2}T_{A,K}T_K^{-1/2}\|,\quad
\beta_K=\|T_K^{-1/2}T_{B,K}T_K^{-1/2}\|,\quad
\delta_K^2=\|T_{A,K}^{1/2}T_K^{-1}T_{B,K}^{1/2}\|^2 .
\]
Then
\[
\frac1{C_A}T_A+\frac1{C_B}T_B\preceq T
\iff
\forall K:\ \frac1{C_A}T_{A,K}+\frac1{C_B}T_{B,K}\preceq T_K .
\]
For each sector, the exact threshold is \(C_B^{\min}(K;C_A)=\lambda_{\max}(T_{B,K}^{1/2}(T_K-C_A^{-1}T_{A,K})^{-1}T_{B,K}^{1/2})\) for \(C_A>\alpha_K\), and the scalar block criterion is
\[
(C_A-\alpha_K)(C_B-\beta_K)\ge\delta_K^2 \quad(\text{sufficient}),
\qquad\text{equivalently}\qquad
C_B\ge\beta_K+\frac{\delta_K^2}{C_A-\alpha_K}.
\]
Hence globally, for \(C_A>\max_K\alpha_K\),
\[
\max_K C_B^{\min}(K;C_A)
\ \le\
\underbrace{\max_K\Big(\beta_K+\frac{\delta_K^2}{C_A-\alpha_K}\Big)}_{\text{mode-resolved Gram}}
\ \le\
\underbrace{\beta_{\max}+\frac{\delta_{\max}^2}{C_A-\alpha_{\max}}}_{\text{mode-blind global Gram}} .
\]
The second inequality uses \(\beta_K\le\beta_{\max}\), \(\delta_K\le\delta_{\max}\), \(C_A-\alpha_K\ge C_A-\alpha_{\max}\); it is strict whenever maxima occur at different sectors, and the gap can be unbounded as \(C_A\downarrow\alpha_{\max}\) if \(\delta_{\max}\) comes from a sector with \(\alpha_K<\alpha_{\max}\) while the \(\alpha_{\max}\)-sector has \(\delta_K=0\).

In the alias block of report, \(T=\Phi\), \(T_A=V=I-M^*C_{c,\mathrm{tr}}^+M\) (orthogonal projection), \(T_B=\Psi=M^*C_{c,\mathrm{tr}}^+q_n^{A_c,g}C_{c,\mathrm{tr}}^+M\), and the sectors are the coarse momenta \(K\) (the block used by `block_invariants`). Thus \(\alpha_K,\beta_K,\delta_K\) are exactly the per-\(K\) quantities already computed in report; only their combination in the bound changes. (Per-sector scalar Gram is still only sufficient when \(\dim H_K\ge2\); report's rational \(4\times4\) certificate shows strictness can occur through multirank fibre vectors, and we observe it on non-extremal orbits, e.g. \(+13.3\%\) at \((0,0,2,2)\) for the 4D cube at \(C_A=3.73\); it is the **frontier** quantity that becomes sharp.)

### 1.2 Exact rational certificates (`PROVED`; `checks_exact.py`, `checks_exact.log`)

All arithmetic is exact `Fraction`:

- **Two scalar momentum blocks** with \(\Phi=1\), \((\alpha,\beta,\delta^2)=(8,1,8)\) and \((1,4,4)\) at \(C_A=16\):
  \[
  \text{exact}=\text{mode-resolved Gram}=\tfrac{64}{15},\qquad
  \text{mode-blind global Gram}=5,\qquad
  \text{triangle}=8,
  \]
  strict ordering; at \(C_A=24\) exact \(=\frac{96}{23}<\frac92=\) global Gram.
- **Orthogonal-range block** \(A=\mathrm{diag}(2,0)\), \(B=\mathrm{diag}(0,3)\): \(\delta^2=0\), \(\beta=3\), exact threshold = Gram \(=3\) for \(C_A>2\).
- **Multirank strictness inside one sector:** \(A=\mathrm{diag}(1,\frac12)\), \(B=\mathrm{diag}(\frac12,1)\), \(C_A=2\): exact \(\frac43<\) per-sector Gram \(\frac32<\) triangle \(2\) (report's rational example).
- **Unbounded mode-blind blow-up family:** sector 1 is the rank-split block \(\alpha=A_{\max}=10,\beta=0,\delta^2=0\) (the analogue of the cube's \(\alpha_{\max}\) mode \((0,0,0,4)\) where \(\delta\approx6.9\times10^{-9}\)); sector 2 is scalar \((\alpha,\beta,\delta^2)=(1,1,1)\). At \(C_A=11,10.01,10.001\):
  \[
  \text{exact}=\text{mode-resolved Gram}=1.10,\ 1.11099,\ 1.11111;\qquad
  \text{global Gram}=2,\ 101,\ 1001
  \]
  (ratios \(1.82\times,90.9\times,900.9\times\)). For the symmetric two-block family with ratio \(\to2\) see log.

---

## 2. Exhaustive 4D \(L=8,n=2\) scan (all 70 orbits, both maps)

Script `scan_4d_all.py` (checkpointed in `partial_4d_all_{path,cube}.json`; logs `scan_4d_all_{path,cube}.log`) evaluated all 70 coarse momentum orbits from report with the archived earlier working reports alias code and fine Green table. `analyze_4d_all.py` combines them into `summary_4d_all.json`, `table_4d_all_frontiers.csv`, `analyze_4d_all.log`.

### 2.1 Global invariants (all 70 orbits; `NUMERICAL`)

| map | \(\alpha_{\max}\) | \(\beta_{\max}\) | \(\delta_{\max}\) | \(\rho_{\rm glob}=\delta_{\max}/\sqrt{\alpha_{\max}\beta_{\max}}\) | local max \(\delta/\sqrt{\alpha_K\beta_K}\) |
|---|---:|---:|---:|---:|---:|
| path | 47.18606535 \((0,0,0,1)\) | 1.689354047 \((0,0,0,1)\) | 8.714914277 \((0,0,0,1)\) | 0.9761036 | 0.9761036 |
| cube | 3.726282189 \((0,0,0,4)\) | 1.385845745 \((0,0,4,4)\) | 0.5395157466 \((0,0,0,2)\) | 0.2374154 | 0.4202019 \((0,0,0,2)\) |

These are identical (to displayed digits) to report's candidate-set global table; the candidate-set caveat is removed. For the cube, the three extrema sit on three distinct orbits: \(\alpha\) at axial Nyquist \((0,0,0,4)\), \(\beta\) at full corner \((0,0,4,4)\), \(\delta\) at low axial \((0,0,0,2)\); \(\delta_{(0,0,0,4)}\approx6.91\times10^{-9}\), \(\delta_{(0,0,4,4)}\approx8.54\times10^{-9}\).

### 2.2 Frontier: exact vs mode-resolved Gram vs mode-blind global Gram (`NUMERICAL`)

Selected rows from `table_4d_all_frontiers.csv` (all values are maxima over all 70 orbits):

| map | \(C_A\) | exact \(\max_K C_B^{\min}\) (K) | mode-resolved Gram (K) | mode-blind global Gram | global/exact |
|---|---:|---:|---:|---:|---:|
| path | 48 | 94.99554432 \((0,0,0,1)\) | 95.00118303 \((0,0,0,1)\) | 95.00118303 | 1.00006 |
| path | 50 | 28.67837154 \((0,0,0,1)\) | 28.67993496 \((0,0,0,1)\) | 28.67993496 | 1.00005 |
| path | 100 | 3.12737548 \((0,0,0,1)\) | 3.12741639 \((0,0,0,1)\) | 3.12741639 | 1.00001 |
| path | 500 | 1.85708145 \((0,0,0,1)\) | 1.85708239 \((0,0,0,1)\) | 1.85708239 | 1.0000005 |
| path | 1000 | 1.76906480 \((0,0,0,1)\) | 1.76906502 \((0,0,0,1)\) | 1.76906502 | 1.0000001 |
| cube | 3.73 | 1.42892349 \((0,0,0,3)\) | 1.42892349 \((0,0,0,3)\) | 79.67848 | 55.76 |
| cube | 3.735 | 1.41155982 \((0,0,0,3)\) | 1.41155982 \((0,0,0,3)\) | 34.77464 | 24.64 |
| cube | 3.74 | 1.39487831 \((0,0,0,3)\) | 1.39487831 \((0,0,0,3)\) | 22.60477 | 16.21 |
| cube | 3.75 | 1.38584575 \((0,0,4,4)\) | 1.38584575 \((0,0,4,4)\) | 13.65836 | 9.86 |
| cube | 3.8 | 1.38584575 \((0,0,4,4)\) | 1.38584575 \((0,0,4,4)\) | 5.33438 | 3.85 |
| cube | 4 | 1.38584575 \((0,0,4,4)\) | 1.38584575 \((0,0,4,4)\) | 2.44927 | 1.77 |
| cube | 10 | 1.38584575 \((0,0,4,4)\) | 1.38584575 \((0,0,4,4)\) | 1.43224 | 1.033 |
| cube | 20 | 1.38584575 \((0,0,4,4)\) | 1.38584575 \((0,0,4,4)\) | 1.40373 | 1.013 |

Max relative (mode Gram − exact)/exact: cube \(8.0\times10^{-16}\), path \(5.94\times10^{-5}\) (at \(C_A=48\); this residual is the genuine multirank slack per sector noted by report, not mode mixing). Mode-blind global Gram is always \(\ge\) mode Gram (identity), and for the cube diverges as \(C_A\downarrow\alpha_{\max}=3.72628\ldots\) while exact and mode-resolved Gram rise gently to the \((0,0,0,3)\) branch \(1.4289,\ldots\) (transition bracketed in \([3.74,3.75]\)). Per-orbit strictness of per-sector Gram remains on non-extremal orbits: max relative gap \(13.3\%\) at \((0,0,2,2)\) for cube at \(C_A=3.73\), \(10.2\%\) at \(C_A=4\), and \(0.78\%\) at \((0,0,1,1)\) for path at \(C_A=48\).

**Bottom line for 4D:** report's statement that the cube Gram bound is "noticeably loose / not sharp" is true only for the mode-blind global formula. Applied per momentum sector-as the block-diagonal H2 structure requires-the scalar Gram bound is sharp on the 4D frontier for both maps (to numerical precision on the cube; to \(\le0.006\%\) on the path).

---

## 3. 2D/3D all-orbit verification and report coarse/fibre decomposition

### 3.1 All-orbit mode-resolved Gram check (`NUMERICAL`)

`analyze_scaling.py moving2` recomputed full-orbit scans for 2D moving \(L=2n+4\), \(n=2..8\), path/cube (14 cases); `moving3` completed 3D \(n=2,3\) path/cube (4 cases) before being stopped under host load (3D \(n=4\) and fixed-\(L\) all-orbit frontiers were not recomputed; report's stored fixed-\(L\)/3D-\(n=4\) global rows are used only for fits and the delta-extremal orbit checks). Results (`scaling_exploit.json`, verified in `verify_claims.log`):
- 152 \(C_A\) frontiers checked (relative \(1.25,1.5,2,4\times\alpha_{\max}\), and absolute \(C_A\in\{1.5,2,4,8,16,50\}\) where feasible).
- exact \(\le\) mode-resolved Gram always, 0 violations; max relative gap \(2.51\times10^{-2}\) (3D cube \(n=3\), absolute \(C_A=2\): exact \(1.15072\) at \((0,4,4)\), mode Gram \(1.17956\) at \((0,3,3)\)); next largest gaps \(6.2\times10^{-4}\) (3D cube \(n=3\) rel 1.25), \(2.8\times10^{-4}\), \(1.8\times10^{-4}\); 2D max \(1.84\times10^{-4}\).
- mode-blind global Gram exceeds mode-resolved Gram by up to \(9.13\times\) (3D cube \(n=3\), absolute \(C_A=2\): global \(10.775\) vs mode \(1.1796\)), \(1.39\times\) on 2D cube \(n=4\) absolute \(C_A=1.5\), \(1.22\times\) on 3D cube \(n=2\) rel 1.25; in 2D mostly \(1\)-\(1.2\times\) except near threshold.

### 3.2 report / report cross-bound on alias blocks (`NUMERICAL`)

For each block I formed the coarse/fibre splitting \(H_c=\ker V\) (rank \(r_c=d-1\) for \(K\ne0\); for cube \(K=0\), \(r_c=0\) and the block has \(\beta=\delta=0\); for 3D \(r_c=2\)) and \(H_v=\operatorname{ran}V\), decomposed \(T=\Phi=[[A,C],[C^*,D]]\), \(B_c=\Psi|_{H_c}\), and computed
\[
\alpha_D=\lambda_{\min}(D)^{-1},\quad
\beta_0=\lambda_{\max}(A^{-1/2}B_cA^{-1/2}),\quad
c_0=\lambda_{\min}(A^{-1/2}B_cA^{-1/2}),\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,\quad
\tau=\|\Phi\| .
\]
Checks (`cfg_dK_series.json`, `cfg_dK_series.csv`, `cfg_dK_series.log`, `scaling_exploit.json`):
- The coarse/fibre formulas reproduce INTERP_NUM's \(\alpha,\beta,\delta^2\) with max absolute errors \(1.6\times10^{-13}\), \(7.3\times10^{-15}\), \(3.9\times10^{-13}\) on 34 delta-extremal rows (and on all orbits of the 18 all-orbit cases); the projection \(V\) has eigenvalues \(0/1\) to \(2.9\times10^{-16}\).
- report sharpened bound \(\delta^2\le\alpha_D\beta_0\kappa/(1-\kappa)^2\): 0 violations; maximum ratio \(\delta^2/\text{bound}=1.000000\) exactly achieved in \(d=2\) because \(r_c=1\) makes all norm inequalities scalar identities. In 3D path, \(r_c=2\) gives ratio up to \(0.9797\) (2% slack); 3D cube delta-extremal orbits hit ratio 1 (commuting/aligned matrices).
- report lower bound \(\delta^2\ge(c_0/\tau)\kappa\): 0 violations; max ratio lower/\(\delta^2=0.9527\) (cube orbits where \(r_c=1\)), while path lower bound is loose (ratios \(0.001\)-\(0.57\)).
- report bound is not an identity in general (3D path slack; report's \(4\times4\) rational strict-gap certificate). It gives a rigorous reduction of \(\delta^2\) to \(\alpha_D\beta_0\kappa\) when \(\alpha_D,\beta_0\) are bounded and \(\kappa<1\), which is exactly what the data show: \(\alpha_D\downarrow1\), \(\beta_0\uparrow1\), \(\kappa\downarrow0\).

### 3.3 Scaling fits of the conditional inputs (`NUMERICAL`, finite-range OLS)

report's original fits are marked *; new fits use the same OLS on \(\log n\). Negative \(p\) for \(\beta-1\) means the quantity **increases** over the measured range (it is not a decay).

| protocol | d | map | \(\delta\): p | \(\delta^2\): p | \(\alpha-1\): p | \(\beta-1\): p | \(\kappa\): p |
|---|---:|---|---:|---:|---:|---:|---:|
| moving \(L=2n+4\) | 2 | path | 1.010±0.021* | 2.021±0.043 | 2.163±0.041 | −0.393±0.119 | 0.907±0.083 |
| moving \(L=2n+4\) | 2 | cube | 1.552±0.036* | 3.104±0.072 | 1.743±0.060 | 1.678±0.146 | 3.033±0.069 |
| moving \(L=2n+4\) | 3 | path | 0.946±0.041* | 1.892±0.082 | 2.270±0.057 | −1.641±0.602 | 0.249±0.039 |
| moving \(L=2n+4\) | 3 | cube | 1.378±0.068* | 2.755±0.136 | 1.943±0.046 | 2.011±0.492 | 2.562±0.151 |
| fixed \(L=20\) | 2 | path | 1.677±0.035* | 3.353±0.070 | 3.402±0.035 | −0.348±0.138 | 1.013±0.182 |
| fixed \(L=20\) | 2 | cube | 1.547±0.034* | 3.095±0.068 | 1.743±0.060 | 1.678±0.146 | 3.021±0.064 |

For the 3D rows \(\kappa\) is fitted from the four rows \(n=2,3,4\) of `cfg_dK_series.json`; \(\delta,\delta^2,\alpha-1,\beta-1\) use the 3-point report CSV. All fits are finite-range effective exponents with non-negligible drift; they are not asymptotic theorems.

Factor fits at the delta-extremal orbit (\(report\)-01 decomposition; same procedure, `cfg_dK_series.log`):

| protocol | d | map | \(\alpha_D\): p | \(\beta_0\): p | \(\kappa\): p | \(\delta^2\): p | max \(\delta^2/\text{report bound}\) |
|---|---:|---|---:|---:|---:|---:|---:|
| moving | 2 | path | 0.372±0.052 | −1.224±0.142 (\(\beta_0\uparrow1\)) | 0.907±0.083 | 2.021±0.043 | 1.0000 |
| moving | 2 | cube | 0.401±0.070 | −0.550±0.124 | 3.033±0.069 | 3.104±0.072 | 1.0000 |
| moving | 3 | path | 0.678±0.091 | −1.861±0.152 | 0.249±0.039 | 1.892±0.082 | 0.9797 |
| moving | 3 | cube | 0.781±0.121 | −1.040±0.192 | 2.562±0.151 | 2.755±0.136 | 1.0000 |
| fixed \(L=20\) | 2 | path | 0.328±0.046 | −2.426±0.218 | 1.013±0.182 | 3.353±0.070 | 1.0000 |
| fixed \(L=20\) | 2 | cube | 0.403±0.068 | −0.548±0.124 | 3.021±0.064 | 3.095±0.068 | 1.0000 |

Specific measured warnings for the H2 conditional hypotheses:
- \(\beta\) at the 4D \(n=2\) torus is **above 1** for both maps: \(1.6894\) (path, at \((0,0,0,1)\)) and \(1.3858\) (cube, at \((0,0,4,4)\)). At \(C_A=\infty\), \(C_B^{\min}\to\beta_{\max}>1\); for path, \(C_B^{\min}(C_A)\ge1.689\) for every admissible \(C_A\), and at \(C_A=50\) it is \(28.678\).
- In the 2D moving path  at \(n=8\), \(\beta_{\max}=1.2321\) at the same \(K=(0,1)\) as \(\alpha,\delta\); even \(C_A\to\infty\) leaves \(C_B^{\min}\to1.232\), while at \(C_A=2\) mode Gram gives \(1.232+0.4027/0.5821=1.924\). Thus \(\beta-1\) (not only \(\delta\)) can dominate \(C_B-1\) at large \(C_A\); proving \(\beta\le1+K_1/n\) (or \(\beta_0\le1+K_0/n\)) is an independent requirement, and for the path  it is not yet supported asymptotically.
- Conversely the cube  has \(\beta-1\approx0.308/n\) at \(n=8\) with clean \(p\approx1.68\), and \(\kappa\approx n^{-3}\), so the conditional package looks comfortable there.

---

## 4. Exploitable lemmas / obstructions extracted from INTERP_NUM

1. **Exact block algebra is momentum-local (`PROVED`).** Apply H2/Gram per \(K\) as in §1; record per-\(K\) invariants \((\alpha_K,\beta_K,\delta_K)\) and per-\(K\) exact thresholds rather than only global maxima. This removes a spurious \(3.85\times\) (and near-threshold unbounded) overestimate in the cube bound and preserves the path's \(0.006\%\) tightness.
2. **Mode-blind scalar Gram is an obstruction to any proof that fuses maxima across sectors (`COUNTEREXAMPLE`/`PROVED`).** §1.2 blow-up family; 4D cube at \(C_A=3.73\) has global Gram \(79.68\) vs exact \(1.429\). Any future proof using only scalar \((\alpha_{\max},\beta_{\max},\delta_{\max})\) for the tower must either work per sector or tolerate an arbitrarily large constant near \(C_A\downarrow\alpha_{\max}\).
3. **Cube exact frontier is piecewise: \((0,0,0,3)\) near threshold, corner \((0,0,4,4)\) for \(C_A\ge3.75\) (`NUMERICAL`).** The corner threshold is simply \(\beta_{\rm corner}=1.3858457453\) because \(\delta_{\rm corner}=0\); the low-axial \(\delta\)-max mode \((0,0,0,2)\) never controls the cube frontier (its exact values \(0.966,0.847,0.583\) at \(C_A=3.73,4,10\) are below corner). This corrects the flat-frontier picture for \(C_A\in(3.7263,3.745)\) and shows the role of the \(\alpha\)-margin window.
4. **Per-sector rank-one equality vs multirank strictness (`PROVED`/`NUMERICAL`).** Path frontier orbits and cube frontier orbits satisfy per-sector Gram = exact to high precision, while non-extremal multirank orbits show up to \(13\%\) per-sector slack; in 3D the global mode-resolved Gram can exceed exact by up to \(2.5\%\). So "Gram exact" is a frontier/orbit-dependent numerical fact, not a general identity (consistent with report).
5. **report bound is exact in \(d=2\) (`PROVED` for \(r_c=1\) + `NUMERICAL`).** With \(\dim H_c=1\), every inequality in \(\delta^2\le\alpha_D\beta_0\kappa/(1-\kappa)^2\) is an equality; in \(d\ge3\) \(r_c\ge2\) allows slack (3D path ≤2%). This is a clean sharpness benchmark for O9/O14/O15: any claimed universal slack must be dimension/rank-dependent; for \(r_c=1\) none exists.
6. **\(\kappa\) is not uniformly faster than \(n^{-1}\) on the path  (`NUMERICAL`).** Path \(\kappa\) exponents \(0.91\) (2D moving), \(1.01\) (2D fixed), \(0.25\) (3D \(n=2..4\)), versus \(\delta^2\) exponents \(1.9\)-\(3.4\). Thus \(\delta^2=O(m/n)\) can hold while \(\kappa\) barely decays at the observed rate; conversely the stronger coherence route \(\kappa\le K_1/n^2\) is not indicated by path data. Cube \(\kappa\sim n^{-3}\) does support the stronger route.
7. **Pre-asymptotic \(\beta-1\) on path (`NUMERICAL`).** \(\beta-1\) rises \(0.1515\to0.2321\) over \(n=2..8\) (fixed and moving 2D path), so extrapolating \(p\approx1\) from cube to path would be wrong; any proof of \(\beta\le1+K_1/n\) needs a separate mechanism. At 4D \(n=2\), \(\beta>1\) and \(\alpha_{\max}\gg1\) mean the UV starting rung is not described by the fixed-\(C_A^0\), \(\beta\approx1\) asymptotics; the conditional bootstrap can only start at sufficiently large \(n\).
8. **Fractional Stein interpolation remains non-additive (`QUOTE`, rechecked in report).** \(C_\theta/\beta^\theta\in[0.89,1.00]\) on tested blocks; it supplies no additive \(C_B\) control. Nothing in my recheck changes that; the operative tool is per-sector Gram plus a separate leakage (\(\kappa/\delta\)) estimate.

---

## 5. Connections to openings and other recent results

| opening / input | what report adds | status |
|---|---|---|
| **O15** cross-parameter interpolation \(\delta^2=O(m/n)\) (report, report) | Per-\(K\) Gram is the correct sharp scalar bound; global-mode fusion creates false looseness/blow-up. All-70 4D verification removes the candidate-set caveat. New fits: \(\delta\) \(p=1.01\) (2D path moving), \(0.95\) (3D path), \(1.55\)-\(1.68\) cube/fixed; \(\delta^2\) \(p=1.89\)-\(3.35\). Factor decomposition shows path \(\kappa\sim n^{-0.9..-0.25}\) dominates the slow decay while \(\alpha_D,\beta_0\to1\); cube \(\kappa\sim n^{-3}\). Hence P1/P2 should target **per-sector Gram + all-\(f\) \(\kappa\le K_1/n\) (or direct \(\delta^2\le mK_2/n\))**, not \(\kappa\le K/n^2\) universally; and separately control \(\beta-1\). Obstruction squad: mode-blind scalar fusion fails (rational blow-up; cube 55.8×), and fixed-\(L\) \(p=1.68\) is not a tower exponent. | `PROVED` lemma; `NUMERICAL`  evidence; actual-Wilson target `OPEN` |
| **O14** direct M2 without \(R_{\rm coh}\) | \(\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|\) is exactly the M2 leakage parameter; verified equivalence/inequalities on all tested orbits (0 violations). The measured \(\kappa\) scaling is channel-dependent (path slow, cube fast); \(d=2\) sharp equality gives an exact finite-dimensional benchmark for any claimed M2 mechanism. | `NUMERICAL` benchmark; `OPEN` for Wilson |
| **O9** dressed Schur/capacity with weighted coherence | Per-\(K\) decomposition is a free dressing of the scalar Gram bound by momentum sectors; the report \(\alpha_D,\beta_0,\kappa\) identity is exact for \(r_c=1\), and per-sector exact thresholds are available by generalized eigenvalues. Any capacity/Schur proof should be stated sector-wise; global scalar maxima lose up to \(55.8\times\) in the cube example. | `PROVED` algebra + `NUMERICAL` |
| **O12** higher-chaos exact truncation | All data are first-chaos (linearized Maxwell) alias blocks. report says first-chaos truncation is not an upper bound; no numerical conclusion here transfers to chaos-2+ or nonlinear Wilson. Exact chaos-2+ computation on this block family is the natural next test. | `OPEN`; warning recorded |
| **O16** intermediate non-Wilson tower classification | The alias-block tower is a non-Wilson  that passes \(\delta,\kappa\) decay and \(\alpha,\beta\to1\) trends at large \(n\), yet at its UV rung has \(\alpha_{\max}=47.19\), \(\beta=1.689\) (4D path) and \(\beta=1.386\) (cube), so a fixed \(C_A^0=O(1)\) step law fails at \(n=2\); it also shows channel dichotomy (path \(\kappa\) slow, cube \(\kappa\) fast). It does not satisfy the full conditional tower package uniformly. | `NUMERICAL` classification input |
| **O17** seam/offset Gram | Momentum sectors and seam offset classes are both orthogonal/invariant decompositions; the cube's \(55.8\times\) global-Gram overestimate is an explicit demonstration that scalar Gram invariants must not be fused across invariant classes. The analogous fix in position space is a per-offset-class seam Gram rather than global max \((\alpha,\beta,\delta)\). | transferable lesson (`PROVED` algebra) |
| **O22** gauge compression / torons | Blocks are in gauge-invariant transverse coordinates; gauge projection commutes with the per-\(K\) decomposition; zero-mode ranks drop (\(r_c=0\) for cube \(K=0\): trivial \(\beta=\delta=0\) block). The 4D extremal modes are UV/oscillatory (Nyquist/corner), while 2D large-\(L\) cube \(\delta\) moves to a low-momentum band-no claim on physical torons without a separate analysis. | context / `OPEN` |
| **O13** SDPI M1 BEE-1 | Exact per-sector frontiers (e.g. 4D cube flat \(1.3858457453\) for \(C_A\ge3.75\); path \(28.678\) at \(C_A=50\)) and the \(r_c=1\) sharpness provide finite-dimensional benchmarks for all-\(f\) operator optimization; no BEE-1 estimate follows. | benchmark |
| mass-gap route openings (O1-O8), O10-O11, O18-O21, O23-O30 | No direct theorem for mass-gap route or constructive/existence routes; the only bridge is through H2 inputs (O14/O15). `HOW_THEY_SOLVED_IT`/`NEXTGEN_OPENINGS_V2` were read for framing; no mass-gap/Wilson claim is made. | no direct impact |

---

## 6. Reproducibility, files, and limits

- `checks_exact.py` → `checks_exact.log`, `checks_exact_summary.json`: exact `Fraction` checks (§1.2), **all pass**.
- `scan_4d_all.py {path,cube}` → `partial_4d_all_{path,cube}.json`, `scan_4d_all_{path,cube}.log`: exhaustive 70-orbit 4D scan (wall times 1797 s path / 2504 s cube under heavy host load; checkpointed every orbit).
- `analyze_4d_all.py` → `summary_4d_all.json`, `table_4d_all_frontiers.csv`, `analyze_4d_all.log`: all-70 summary; consistency checks vs report and report.
- `analyze_scaling.py {moving2,moving3,fixed2}` → `scaling_exploit.json`: full-orbit 2D \(n=2..8\) and 3D \(n=2,3\) mode-resolved Gram and report checks (18 cases, 152 frontiers). (`moving3` completed \(n=2,3\); 3D \(n=4\) and fixed-\(L\) all-orbit frontiers were not recomputed under host load; their global rows from report are covered by `cfg_single_orbits.py` and the fits.)
- `fit_exploit.py` → `fits_scaling.json`, `fits_scaling.log`: OLS scaling fits on `scaling_exploit.json`.
- `cfg_single_orbits.py` → `cfg_dK_series.json`, `cfg_dK_series.csv`: block recomputation at the delta-extremal orbit for all 34 rows of report's `table_scaling_series.csv`; report decomposition and checks. `postprocess_cfg.py` → `cfg_postprocess.log`, `cfg_dK_series.log`.
- `verify_claims.py` → `verify_claims.log`, `verify_claims_summary.json`: master verification of all quantitative claims above; **ALL report VERIFICATION CHECKS PASS**.
- Copied read-only inputs for reproducibility: `maxwell_alias.py`, `linalg_herm.py`, `interp_lib.py`, `table_scaling_series.csv`, `rows_4d_invariants.json`, `table_4d_global.csv`, `explore_scaling.json`, `fixedL_scaling.json`.

**Accuracy and limits.** All 4D/2D/3D alias-block numbers are double precision (no interval certificate); exact rational checks cover the abstract algebra only. 4D scan values agree with report α/β to \(\le7.1\times10^{-13}\) and reproduce report globals; 34-row delta errors vs report are \(\le4.7\times10^{-8}\) (CSV rounding). "All 70 orbits" refers to the 70 coarse momentum orbits of the report scan at \(L=8,n=2,n'=4\); zero-momentum blocks are included (cube \(K=0\) trivial coarse rank). Model scope is exactly the first-chaos linearized SU(2) Maxwell alias block; it is **not** the nonlinear SU(2) Wilson tower, and no actual-Wilson H2, \(\delta_j^2=O(m/n)\), or mass-gap claim is made.

**Bottom line.** The exploitable core of INTERP_NUM is the per-momentum block structure: mode-resolved scalar Gram is sharp on the 4D frontier for both path and cube (the cube looseness was mode mixing), verified exhaustively over all 70 orbits. The numerical  supports \(\delta\gtrsim n^{-0.95}\), \(\alpha\to1\), and \(\delta^2=O(1/n)\) with room to spare, but exposes three caveats for the actual-Wilson target: path \(\beta-1\) is still pre-asymptotic and dominates \(C_B-1\) at large \(C_A\); path \(\kappa\) decays only \(\sim n^{-1}\) (so \(\kappa\le K/n^2\) is unsupported on that channel); and the 4D UV rung has \(\alpha_{\max}=47.2\), \(\beta>1\), far from the conditional H2 regime.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
