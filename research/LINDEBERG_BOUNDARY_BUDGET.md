# report - Lindeberg/cumulant boundary budget: exact product-toy spectra, normalisation reconciliation, and first-variation localization

**Slot:** report (E1 Exploit-Recent, Opening 24) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No claim below is a proof of actual 4D SU(2) Wilson H2, (BC), (G0), or a mass gap; Clay status remains open.

---

## 0. Verdict at a glance

1. **`PROVED` - exact general-\(n,N,t\) mode theorem and normalisation reconciliation.** The product two-state diagonalisation of report (verified there only for \(n=2\)) is proved here for every \(n,N=2m,t\in(-1,1)\), and its exact relation to the v7 sum normalisation is identified: with average forms \(\bar B=(1/m)\sum_y,\bar C=(1/N)\sum_x\) of report and v7 forms \(B_n=(1/n)\sum_y,\ C_{2n}=(1/(2n))\sum_x\),
   \[
   B_n=\frac m n\bar B,\qquad C_{2n}=\frac m n\bar C,\qquad
   C_A^{\min,\mathrm{v7}}=\frac n m C_A^{\min,\mathrm{avg}},\qquad
   C_B^{\min,\mathrm{v7}}(C_A)=C_B^{\min,\mathrm{avg}}\!\Big(\frac m n C_A\Big).
   \tag{0.1}
   \]
   Consequences: the report ratio tables for \(C_B\) at fixed dimensionless \(r=C_A/C_A^{\min}\) are unchanged in v7; the absolute v7 \(C_A^{\min}\) is volume-independent in all tested cases (e.g. \(9/10\) for \(\tau=4/5\) at \(n=2,3,4\) and \(N=8,12,16\)), whereas report's average-normalised \(C_A^{\min}\) is proportional to \(N/(2n)\). Exact rational check: `checks.log` [2], 38 PASS / 0 FAIL.

2. **`PROVED` (exact finite enumeration) - new frontier phenomena at \(n=3,4\).** Extending the report tables beyond \(n=2\) gives:
   - **`PROVED`/`COUNTEREXAMPLE` to the naive "single-site or full-block" extremizer picture.** At \(n=2,N=8,\tau=1/5\), the extremal mode is a **cross-block nearest-neighbour pair** (two singly occupied adjacent blocks, \(k_1=2,k_2=0\)) with exact \(C_A^{\min}=84/125>3/5\) (single site) and \(>16/25\) (full block); at \(n=3,\tau=3/5\) it gives \(144/175>4/5\) (single site). Single-site dominates at \(\tau=15/17,4/5\) (and at \(n=2,\tau=3/5\)), while full-block beats single-site iff \(\tau<(2n-1)/(6n+1)\) (`PROVED` algebra); the full \(C_A^{\min}\) is the maximum over all exact unique signatures (197 signatures at \(N=16,n=2\)).
   - **`PROVED` exact table** for \(C_A^{\min}\) and \(C_B^{\min}(r C_A^{\min})\) at \(r=11/10,5/4,2\) with rational arithmetic: all \(n=2,3,4\), \(N=8,12,16\) (where legal \(N\ge2n+2\)), \(\tau=1,4/5,3/5,15/17,1/5\). Sample exact values: \(n=4,\tau=4/5\): \(C_A^{\min}=9/10\), \(C_B^{\min}=(11/10,288/341,288/365)\) for \(N=12,16\); \(n=4,\tau=3/5\): \(C_A^{\min}=64/75\), \(C_B^{\min}=(88/65,4/5,64/95)\).
   - **`PROVED` finite observation / correction of a report over-generalisation:** exact \(C_B^{\min}(rC_A^{\min})\) stabilises between \(N=12\) and \(N=16\) at \(n=2\) (all tested \(\tau\)) and at \(\tau=4/5,3/5,1/5\) for \(n=3,4\), but **differs** at \(\tau=15/17\) for \(n=3\) (\(2475/2839\) vs \(1980/2363\) at \(r=11/10\)) and \(n=4\) (\(7425/8177\) vs \(1320/1513\)). Thus "volume independence of \(C_B\)" is not universal beyond the \(n=2\) table. \(C_A^{\min}\) is identical between \(N=12\) and \(N=16\) in every tested \((n,\tau)\), while \(N=8\) can differ when \(n=N/2-1\) (periodic wrap; e.g. \(n=3,N=8,\tau=1/5\) gives \(468/625\) vs \(18/25\) at \(N=12,16\)), so the exact statement is \(N\)-stabilisation for \(N\ge2n+2\) at the tested sizes, not an all-\(N\) theorem. At \(\tau=1\) (product Haar/uniform), \(C_A^{\min}=C_B^{\min}=1\) for all \(N,n\) in v7 normalisation.

3. **`PROVED` - exact rational first variation under a block-local tilt.** In the 1D two-site block spin toy, for a single-block trial \(f\) and product block law \(p_\varepsilon(x_0,x_1)=(1+\varepsilon v(x_0,x_1))/4\) with \(\sum v=0\), the v7 defect is exactly
   \[
   D_n(f;\varepsilon)=\frac1{n'}\Big(\operatorname{Var}_\varepsilon(f)-\operatorname{Var}_\varepsilon(E_\varepsilon[f\mid x_0])-\operatorname{Var}_\varepsilon(E_\varepsilon[f\mid x_1])\Big),
   \qquad n'=2n,
   \tag{0.2}
   \]
   independent of torus size \(N\), and its derivative is an exact rational multiple of \(1/n'\). Dual-number rational arithmetic gives \(n'R_{1,1}=-8\) exactly for \(v=x_0+x_1+2x_0x_1\), \(f=x_0x_1+x_0+2x_1\) (with \(n'D(0)=1\)), reproduced by exact central difference at \(\varepsilon=10^{-3}\) (`checks.log` [3]). This upgrades the numerical report first-variation check to exact arithmetic and proves volume independence.

4. **`PROVED` exact local SU(2) cumulant coefficient and cumulant matching.** Exact 3D Wick contraction confirms \(E[S]=0\), \(\operatorname{Var}[S]=120\) for \(S=\sum_{a,b}H_{aabb}=\sum_a H_4(x_a)+2\sum_{a<b}(x_a^2-1)(x_b^2-1)\), giving
   \[
   D_{\rm plaq}=\frac12\Big(\frac{\kappa_4}{24}\Big)^2\operatorname{Var}[S]\,\Big(\frac{\kappa_4}{\sigma^4}\Big)^2+O(\beta^{-3})
   =\frac{5}{48}\Big(\frac{\kappa_4}{\sigma^4}\Big)^2+O(\beta^{-3})
   =\frac{5}{48\,\beta^2}+O(\beta^{-3}).
   \tag{0.3}
   \]
   In the product Bernoulli toy the single-site extremal mode gives exact ratio \(C_A^{\min}(\mu_t)/C_A^{\min}(\mu_0)=(1+\tau)/2=1/(2-\kappa_2)\) (where \(\kappa_2=1-t^2\)), depending only on the local second cumulant even though all higher cumulants change extensively in the global density ratio. Thus matching variance removes the leading split-constant cost in the single-site regime, and matching \(\kappa_4\) removes the leading \(O(\beta^{-2})\) single-plaquette relative-entropy mismatch; both are exact statements about the local toy/expansion, not 4D Wilson.

5. **`PROVED` arithmetic / `OPEN` for actual Wilson - boundary-only cannot rescue a global density-ratio budget.** For product perturbations the global transfer factor is \(\kappa_M^3=((1+\varepsilon)/(1-\varepsilon))^{3M}\) (exponential in block number), while the true defect change is volume-independent. Along \(\beta_j=c_{\rm tune}j\) (\(c_{\rm tune}=11\log2/(3\pi^2)\)), \(n_j=2^j n_0\), the exact 4D boundary fraction \(b_4(n_{j-1})=4/n_{j-1}+1/n_{j-1}^3\) gives \(\sum_jg_j^2b_4(n_{j-1})<\infty\) (partial sum at \(J=40\): \(45.141544\)), whereas the bulk/boundary global counts \(P_jD_{\rm plaq},B_jD_{\rm plaq}\) diverge (at \(j=20\): \(\sim5\times10^{23}\) and \(\sim2\times10^{18}\)); boundary-only reduces \(n_j^4\) to \(n_j^3\) but still diverges as \(2^{3j}/j^2\). Only the volume-normalised form/source budget \(|R_{1,1}|\le K\delta_{n_{j-1}}B_0\) is summable (`PROVED-CONDITIONAL` on the still-open actual-Wilson inputs \((G0),(P),(XS),(BC),(X)\)).

6. **`PROVED`/`OPEN` - operator \((BC_K)\) and \(G0\).** For actual Wilson, \((BC_K)\) with \(L\)-independent \(K\) is false in the strong-coupling window \(0\le\beta_W\le1/300\) via the explicit sparse bundle of report: \(\sum_x\|Q_xF_A\|^2\ge2k n'^3\|F_A\|^2\), \(k=(L/D_0)^4\to\infty\); the product-Haar \(K=2\) claim is likewise refuted by exact ANOVA union counting. The product-Haar baseline (\(\beta_W=0\)) does satisfy the product-measure form inequality with exact constants \(C_A^{\min}=C_B^{\min}=1\) in v7 normalisation, which is the exact toy \(G0\)-type baseline; for actual Wilson \((G0)\), \((BC)\) (both the source bound and operator form at bounded aspect ratio) remain `OPEN`. rStation paper #10 (Dobrushin estimates with bounded remainders, claimed \(\beta<1/9\)) is an unrefereed AI-generated external claim with no explicit licence; it is a comparator only and is not used as a proof input. The toy 1D Ising heat-bath influence \(\tanh\beta\) is strictly \(<1\) (e.g. \(0.110656\) at \(\beta=1/9\)) and shows why a finite-β Dobrushin contraction alone does not give a weak-coupling tower bound.

7. **No 4D Wilson/a breakthrough claim.** Actual 4D SU(2) Wilson \((H2)_{\rm diag}\), \((BC)\), \((G0)\), \((XS)\), \((P)\), \((BL)/(X_{\rm avg})\) along tuning remain `OPEN`.

---

## 1. Exact general mode theorem and normalisation reconciliation (`PROVED`)

Let \(N=2m\), \(\Omega_N=\{\pm1\}^N\), \(\mu_p=\otimes_i\nu_p\) with \(\nu_p(+1)=p\), \(\nu_p(-1)=q=1-p\), \(t=p-q=2p-1\), \(\tau=(1-t^2)/(1+t^2)\). Blocks are \(B_y=\{2y,2y+1\}\) on the ring \(y\in\mathbb Z_m\), coarse map \(c_y=X_{2y}X_{2y+1}\), fine cubes are \(n'=2n\) consecutive sites, coarse cubes are \(n\) consecutive blocks. In the orthonormal product basis
\[
\psi_S(X)=\prod_{i\in S}\frac{X_i-t}{\sqrt{1-t^2}},\qquad \| \psi_S\|^2=1,
\]
define \(k_1(S),k_2(S)\) = numbers of blocks with \(|S\cap B_y|=1,2\); \(T(S)\) = set of hit blocks; \(\gamma_S=\#\{x:W_x\cap S\ne\varnothing\}/N\); \(\rho_{T(S)}=\#\{y:Y_y\cap T(S)\ne\varnothing\}/m\).

**Theorem 1.1.** For every \(n\ge1\), \(N=2m\) with \(N\ge2n+2\), and every \(t\in(-1,1)\), all three average-normalised forms \(A,\bar B,\bar C\) of report are diagonal in the basis \(\{\psi_S\}\) with
\[
a_S=1-\lambda_S^2,\qquad b_S=\lambda_S^2\rho_{T(S)},\qquad c_S=\gamma_S,
\qquad
\lambda_S^2=\Big(\frac{1-\tau}{2}\Big)^{k_1(S)}\tau^{k_2(S)}.
\tag{1.1}
\]
**Proof.** On one block, \(c=X_1X_2\) satisfies \(c-t^2=ts(\psi_1+\psi_2)+s^2\psi_1\psi_2\), \(s=\sqrt{1-t^2}\). Hence the orthogonal projection \(Q\) onto \(\operatorname{span}\{1,c\}\) has \(\|Q\psi_1\|^2=\|Q\psi_2\|^2=t^2/(1+t^2)=(1-\tau)/2\) and \(\|Q\psi_1\psi_2\|^2=(1-t^2)/(1+t^2)=\tau\). Tensoring over blocks gives \(\|Q\psi_S\|^2=\lambda_S^2\) and \(a_S=1-\lambda_S^2\). The projection onto the exterior of a fine cube \(W_x\) is a coordinate-subset conditional expectation under a product measure, so \(\|(I-P_x)\psi_S\|^2=1\) iff \(W_x\cap S\ne\varnothing\); averaging gives \(c_S=\gamma_S\). For \(Q\psi_S\), which is a product of centered functions of \(c_y\) over \(T(S)\), conditioning on the coarse exterior of \(Y_y\) leaves the component iff \(Y_y\cap T(S)\ne\varnothing\); averaging gives \(b_S=\lambda_S^2\rho_{T(S)}\). ∎

**Exact brute-force verification.** report verified all 171 triples for \(n=2,N=4,6\). Here `checks.py` [1] additionally verifies 10 modes exactly for \(n=3,N=8,p=2/3\) and one \(n=2,N=6,p=3/4\) mode against direct conditional-expectation enumeration in `Fraction` arithmetic: all equal (`checks.log` lines 7-8).

**Normalisation reconciliation.** The report forms are averages over the torus, \(\bar B=(1/m)\sum_y\), \(\bar C=(1/N)\sum_x\); the v7 forms are sums divided by cube volume, \(B_n=(1/n)\sum_y\), \(C_{2n}=(1/(2n))\sum_x\). Since \(N=2m\), \(B_n=(m/n)\bar B\) and \(C_{2n}=(N/(2n))\bar C=(m/n)\bar C\). Therefore for every mode \(b^{\rm v7}=(m/n)b^{\rm avg}\), \(c^{\rm v7}=(m/n)c^{\rm avg}\), \(a\) unchanged. Hence
\[
C_A^{\min,\rm v7}=\frac n m C_A^{\min,\rm avg},\qquad
C_B^{\min,\rm v7}(C_A)=C_B^{\min,\rm avg}\!\Big(\frac m n C_A\Big).
\tag{1.2}
\]
In particular the dimensionless tables at fixed \(r=C_A/C_A^{\min}\) are identical in the two normalisations (checked exactly for \(N=16,n=2,\tau=4/5\): average and v7 \(C_B\) both \((11/10,144/193,144/205)\) for \(r=1.1,1.25,2\)), while the absolute v7 \(C_A^{\min}\) removes the extensive factor \(N/(2n)\).

---

## 2. Exact product-toy frontiers for \(n=2,3,4\) (`PROVED` finite rational arithmetic)

Using unique signatures \((k_1,k_2,\mathrm{hitf},\mathrm{hitc})\) (197 signatures at \(N=16,n=2\)), the exact v7 frontier is
\[
C_A^{\min}=\max_S\frac{1-\lambda_S^2}{\gamma_S},\qquad
C_B^{\min}(C_A)=\max_S\frac{\lambda_S^2\,\mathrm{hitc}_T/n}{\gamma_S-(1-\lambda_S^2)/C_A}.
\tag{2.1}
\]
All entries below are exact reduced fractions (`checks.log` [2]). Selected values (\(r=C_A/C_A^{\min}\)):

| \(n\) | \(\tau\) | \(N\) | \(C_A^{\min,\rm v7}\) | extremal \((k_1,k_2,\mathrm{hitf},\mathrm{hitc})\) | \(C_B^{\min}\) at \(r=1.1\) | at \(r=1.25\) | at \(r=2\) |
|---:|---:|---:|---:|---|---:|---:|---:|
| 2 | 4/5 | 12/16 | 9/10 | (1,0,4,2) | 11/10 | 144/193 | 144/205 |
| 3 | 4/5 | 12/16 | 9/10 | (1,0,6,3) | 11/10 | 72/89 | 72/95 |
| 4 | 4/5 | 12/16 | 9/10 | (1,0,8,4) | 11/10 | 288/341 | 288/365 |
| 2 | 3/5 | 12/16 | 4/5 | (1,0,4,2) | 11/5 | 1 | 3/5 |
| 3 | 3/5 | 12/16 | 144/175 | (2,0,7,4) | 198/115 | 9/10 | 432/665 |
| 4 | 3/5 | 12/16 | 64/75 | (2,0,9,5) | 88/65 | 4/5 | 64/95 |
| 2 | 15/17 | 12/16 | 16/17 | (1,0,4,2) | 66/85 | 300/391 | 240/323 |
| 3 | 15/17 | 12 | 16/17 | (1,0,6,3) | 2475/2839 | 1125/1309 | 225/272 |
| 3 | 15/17 | 16 | 16/17 | (1,0,6,3) | 1980/2363 | 225/272 | 720/901 |
| 2 | 1/5 | 12/16 | 84/125 | (2,0,5,3) | 308/145 | 7/5 | 112/155 |
| 3 | 1/5 | 12/16 | 18/25 | (2,0,7,4) | 352/175 | 6/5 | 24/35 |
| 4 | 1/5 | 12/16 | 56/75 | (2,0,9,5) | 88/45 | 28/25 | 224/335 |

Key exact findings:
- **Mode taxonomy/phase transitions.** Candidates (i) single fine site: \(C_A=(1+\tau)/2=1/(2-\kappa_2)\); (ii) full block (two adjacent occupied sites, \(k_2=1\)): \((1-\tau)\frac{2n}{2n+1}\); (iii) cross-block nearest-neighbour pair (\(k_1=2\)): \((1-((1-\tau)/2)^2)\frac{2n}{2n+1}\). Full block beats single iff \(\tau<(2n-1)/(6n+1)\) (`PROVED` algebra). Cross-block pair beats both in the low-\(\tau\)/larger-\(n\) region: exact counterexample \((n,N,\tau)=(2,8,1/5)\): \(C_A=84/125>3/5,16/25\), and \((3,12,3/5)\): \(144/175>4/5\). A scan over 184 \((n,N,\tau)\) cases refutes the simplistic max(single-site, full-block) formula in 84 cases (`checks.log` lines 82-86); the exact max over all signatures is always what (2.1) reports.
- **Stabilisation is partial.** \(C_A^{\min,\rm v7}\) is identical for \(N=12\) and \(N=16\) in all tested \((n,\tau)\); \(C_B^{\min}\) is identical at \(N=12,16\) for \(n=2\) (all tested \(\tau\)) and for \(\tau=4/5,3/5,1/5\) at \(n=3,4\), but differs at \(\tau=15/17\), \(n=3,4\) (table rows). The report statement that extremal sets are only one site/one full block is therefore special to \(n=2\) and the tested high-\(\tau\) values; at \(n=3,4\) cross-block pairs and support-shape effects enter.
- **Product Haar baseline.** At \(\tau=1\) (uniform/product Haar), \(C_A^{\min,\rm v7}=1\), \(C_B^{\min}=1\) for all tested \(N,n\); this is the exact toy \(G0\)-type baseline with constants independent of torus volume/aspect.

---

## 3. Exact first variation and cumulant matching (`PROVED`)

### 3.1 Block-local tilt in the 1D spin toy

For a single-block trial \(f\) in a product measure over two-site blocks, \(A+B_n=\operatorname{Var}(f)\) because \(Qf\) depends only on the single coarse site \(z_0\) and \(B_n(Qf)=\operatorname{Var}(Qf)\); the fine-cube sum has \((n'-1)\) full-container anchors and two cut anchors, giving exactly
\[
D_n(f)=\frac1{n'}\Big(\operatorname{Var}(f)-\operatorname{Var}(E[f\mid x_0])-\operatorname{Var}(E[f\mid x_1])\Big)
\tag{3.1}
\]
for every \(n'=2n\ge2\), every torus \(N\ge n'+2\), and **every block law** (not necessarily site-product inside the block). Under \(p_\varepsilon(x_0,x_1)=(1+\varepsilon v)/4\), \(\sum v=0\), the derivative \(R_{1,1}=D_n'(0)\) is a rational function of the 4-state law, independent of \(N\), and scales exactly as \(1/n'\). Dual-number rational arithmetic (`checks.log` [3]) gives for \(v=x_0+x_1+2x_0x_1\), \(f=x_0x_1+x_0+2x_1\):
\[
n'D_n(0)=1,\qquad n'R_{1,1}=-8,
\]
with exact central difference \((D(10^{-3})-D(-10^{-3}))/(2\cdot10^{-3})=-7999934/999999\); the \(O(\varepsilon^2)\) difference is explicit. This is an exact-arithmetic version of the numerical report first-variation check and confirms volume cancellation of bulk block cumulants.

### 3.2 SU(2) single-plaquette cumulant matching and product Bernoulli ratio

Exact Wick algebra in \(\mathbb R^3\) (`checks.log` [4]) gives \(E[S]=0\), \(\operatorname{Var}[S]=120\) for \(S=\sum_a H_4(x_a)+2\sum_{a<b}(x_a^2-1)(x_b^2-1)\), hence \(D_{\rm plaq}=\frac{5}{48}(\kappa_4/\sigma^4)^2+O(\beta^{-3})=\frac{5}{48\beta^2}+O(\beta^{-3})\). A 96-node Gauss-Legendre evaluation reproduces the weak-coupling trend: at \(\beta=10\), \(\sigma^2=0.4062306321\), \(\kappa_4/\sigma^4=0.1135095270\), \(\beta(\kappa_4/\sigma^4)=1.1350953\); at \(\beta=100\), \(0.0400663769,0.0101214929,1.0121493\). Matching \(\sigma^2\) removes the leading split-constant cost in the product Bernoulli toy (single-site exact ratio \((1+\tau)/2=1/(2-\kappa_2)\)); matching also \(\kappa_4\) makes the \(O(\beta^{-2})\) relative-entropy coefficient \((5/48)(\kappa_4/\sigma^4)^2\) vanish, leaving higher-cumulant terms. This is a local Gaussian/Edgeworth statement, not a theorem about compact SU(2) Wilson.

---

## 4. Boundary-only vs global density-ratio budgets; operator \((BC)\), \(G0\), and rStation comparator

1. **Global density-ratio route is non-summable even after boundary localization (`PROVED` arithmetic; `COUNTEREXAMPLE` to sharpness).** In the product Bernoulli toy \(\mu_t\) vs \(\mu_0\), \(\kappa=(p/q)^N\) and the global transfer bound is \(\kappa^3=(p/q)^{3N}\), while the true exact optimum changes by \((1+\tau)/2=1/(1+t^2)\), independent of volume (checked exactly for \(\tau=4/5,3/5,15/17,1/5\), \(N=8,12,16\)). For a boundary-layer-supported product perturbation with boundary site count \(B_n=N-(n-2)^4\), the global log-density oscillation is \(B_n\log(1+\varepsilon)\) (grows like \(n^3\) at fixed \(\varepsilon\)) whereas the normalised mean response is \((B_n/N)\varepsilon/(2+\varepsilon)\sim n^{-1}\) (`checks.log` [5]). Along tuning, \(b_4(n_{j-1})=4/n_{j-1}+1/n_{j-1}^3\) gives the summable normalised budget \(\sum_jg_j^2b_4(n_{j-1})\) (partial sum \(45.141544\) at \(J=40\); exact fractions \(b_4(4)=65/64\), \(b_4(8)=257/512\), \(b_4(16)=1025/4096\)), while global bulk \(P_jD_{\rm plaq}\) grows like \(16^j/j^2\) (\(\sim4.6\times10^{23}\) at \(j=20\)) and boundary global \(B_jD_{\rm plaq}\sim8^j/j^2\) still diverges. **Conclusion:** boundary-only does not rescue a global \(L^\infty\) density-ratio budget; it works only in the volume-normalised source/form budget \(|R_{1,1}|\le K\delta_{n_{j-1}}B_0(f_0)\) of report/H2_NONGAUSSIAN_RG, which is `OPEN` for actual Wilson.
2. **Summation criterion (`PROVED` arithmetic).** \(\sum_j n_j^{-q}(1+\log n_j)^p<\infty\) for \(q>0\) and any \(p\); the critical log-only family \((\log n_j)^{-r}\) diverges for \(r\le1\) even though \(d_\infty=0\); at \(n_j\) dyadic, \(\sum_jn_j^{-1}(1+\log n_j)^2=5.221933\). A bulk constant (\(\gamma=0\), patch coherent mode \(R_{\rm patch}>1\)) diverges geometrically.
3. **Operator \((BC_K)\).** For actual Wilson \(0\le\beta_W\le1/300\), report's sparse bundle \(A\) of \(k=(L/D_0)^4\) cut links gives \(\sum_x\|Q_xF_A\|^2\ge2k\,n'^3\|F_A\|^2\) (exact product \(\beta_W=0\): \(2k\), numerical values \(K\ge512,8192,131072\) for \(L=12,24,48,D_0=3\)), so no \(L\)-independent \(K\) exists; the product-Haar \(K=2\) claim is refuted by exact ANOVA union counting, and \(K\) must grow at least like \((L/n')^4\). At bounded aspect ratio \(L\le\Lambda_0n'\), the obstruction is finite and an aspect-ratio-dependent \((BC)\) remains `OPEN`. The product-Haar baseline itself has exact constants \(C_A^{\min}=C_B^{\min}=1\) (v7), the exact toy \(G0\) baseline.
4. **\(G0\) and actual Wilson.** report shows the printed \(B\)-step of the density-ratio transfer proof is false as an intermediate inequality (explicit 4-atom counterexample) and supplies a repaired piecewise transfer theorem; report catalogues circularities (assuming (BC) to derive it, swapping fixed-local cancellation for scale-dependent extremizers). The straight-path massless free Maxwell Gaussian has \(C_A^{\min}\sim L^2\) (no \(L\)-uniform \(C_A^0\)); the cube-average baseline removes the tree-level defect numerically but all-chaos \((G0)\) is `OPEN`. Under \((G0)+(P)+(XS)+(BC)+(X)\), report/H2_NONGAUSSIAN_RG Theorem 4.1 gives uniform \(C_A\) and summable \(C_B-1=O(\delta_{n_{j-1}})\), hence \( (H2)_{\rm diag}\); none of these actual-Wilson inputs is proved here.
5. **External comparator (rStation) - credit and warning.** rStation (<https://rstation.ai/problems/yang_mills/papers>) papers #2, #4, #10, #11 are AI-generated, unrefereed, with no explicit licence (cite only; do not copy). Paper #10 claims Dobrushin estimates with bounded remainders \(\beta<1/9\); #2/#11 claim 4D SU(2) LSI up to \(\beta_W<1/8\) and \(<9/56\); #4 claims total-purity recursion. These are fixed-spacing strong-coupling `CLAIMED` comparators, not proof inputs; their constants/thresholds are not verified here. The toy 1D Ising heat-bath influence \(\tanh\beta\) (values \(0.110656,0.197375,0.462117\) at \(\beta=1/9,0.2,0.5\)) confirms a Dobrushin contraction \(\tanh\beta<1\) is generic and far from giving a weak-coupling, volume-uniform tower bound. External survey report (Shoal issues #8/#11, an external public claim October package commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpoge-Sussman cite-only unlicensed; Goldstein-Guevara qed3-mass-gap Apache-2.0; Francescato 3D SU(2); Piazza-Shen 2D LSI all-coupling; etc.) finds no external 4D weak-coupling \((H2)\)/\((BC)\)/\((G0)\) input; all remain `OPEN`.

---

## 5. Consumer chain, scope, and open blockers

The only downstream consumer of an Opening-24 result is mass-gap routeI: \((H2)_{\rm diag}\) (and then v7 Cor. 102 diagonal BP) via the conditional theorem `(G0)+(P)+(XS)+(BC)+(X) ⇒ uniform C_A, C_B≤1+Kδ_{n_{j-1}} ⇒ summable tower` of report/H2_NONGAUSSIAN_RG, or via the `(BC_K)+(Loc) ⇒ (BL) ⇒ (X_avg)` branch at bounded aspect ratio. Opening 24 supplies exact toy/format identification, exact-testbed constants, and arithmetic obstructions, not a proof of any actual-Wilson hypothesis. Open blockers for actual 4D SU(2) Wilson: (i) prove \((G0)\) for an explicit all-chaos Gaussian baseline (straight-path free Maxwell fails uniform \(C_A\), cube-average is numerical only); (ii) prove \((BC)\) source bound \(|R_{1,1}^0(f_j)|\le K\delta_{n_{j-1}}B_0^j(f_j)\) uniformly over active frontier extremizers and intermediate non-Wilson laws at bounded aspect ratio (or an operator-valued boundary coherence theorem with degree/aspect control); (iii) prove \((XS)\) and \((P)\) uniform in chaos/scale; (iv) prove bounded-aspect \(L\le\Lambda_0 n'\) aspect-ratio constants (uniform-\(L\) \((BC_K)\) and absolute \((BL)\) are refuted/obstructed); (v) intermediate non-Wilson law control (patch latent counterexample \(R_{\rm patch}=1.0305626\), exact global alias \(R(1/16)=1472/1457\), U(1) Villain tower failure preclude generic arguments). None of these is proved for Wilson; no top-tier/a candidate result or Clay claim is made.

---

## 6. Files and reproducibility

All files are in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib, no third-party imports, no writes outside this slot.

- `REPORT.md` - this report.
- `checks.py` - sections [1]-[5]: exact general mode formula + sampled brute-force verification; exact v7 frontier tables/unique signatures; dual-number exact first variation; exact 3D Wick \(5/48\) + 96-node Gauss-Legendre diagnostic; boundary/global product-model and tuned sums; sparse-bundle and Dobrushin arithmetic. **38 PASS / 0 FAIL**.
- `checks.log` - recorded output of `python3 -u checks.py > checks.log 2>&1` (exit 0).
- `explore.py` / `explore.out` - exploratory scratch (superseded by checks.py; not used for claims).

Reproduce:
```sh
cd [redacted]/yang-mills/the working archive
python3 -u checks.py > checks.log 2>&1
tail -3 checks.log   # SUMMARY: 38 PASS / 0 FAIL
```
**Limits.** Exact rational results are finite product-toy identities and arithmetic; Gauss-Legendre values are double precision (not interval-certified); the SU(2) \(5/48\) coefficient is an exact local asymptotic coefficient; the product-toy \(n=2,3,4,N=8,12,16\) tables are finite exact enumerations, not asymptotic all-\(N\) theorems; no actual 4D SU(2) Wilson inequality is proved. Public submission prepared via `the release process/submit_public.py --wave report --slot report` only; the public repository is never edited directly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
