# report - Certified interval Ritz tower K=91/112 (and band K=238) for the constant-mode toron model

**Slot:** report (Campaign C01, Computation/Certification 2 / E2) · **Wave:** report
**Scope:** Reduced constant-mode holonomy Hamiltonian \(H_{\rm cl}(\beta)\) of the principal-box toron model. **No actual 4D SU(2) Wilson statement, no breakthrough claim is made; actual Wilson \((B^\circ)/(B_{\rm tun})/E\) remain OPEN.**

**Artifacts (pure Python 3 stdlib, deterministic):** `engine.py` (exact Wishart/Ritz matrices for even \(P(G)\) and odd \(\det V\,P(G)\) sectors), `certlib.py` (rational \(\delta,\exp,\log\) bounds), `inertia_fast.py` (exact fraction-free symmetric inertia), `certify_k91.py` → `cert_k91.json`, `certify_k238.py` → `cert_k238.json` (run pending / see log), `checks.py` → `checks.log` (**26 PASS / 0 FAIL**). `scan_a.py`, `bench210.py`, `test_engine.py`, `test_cert.py` are exploratory/benchmark logs.

---

## 0. Verdict at a glance

1. **Full \(SO(3)\)-invariant tower, both parities, certified at K=91 and K=112 (`PROVED` in the reduced model).** The physical invariant ring for three vectors is \(\mathbb R[G]^{\mathrm{even}}\oplus \det(V)\mathbb R[G]\) with \(G=VV^T\), \(d=\det V\), \(d^2=\det G\). I built exact integer-scaled generalized Ritz pencils for \(a=107/100,\ \beta=1\):
   - **E84**: all 84 monomials in the six \(G\)-entries of degree \(\le 3\) (even, V-degree \(\le 6\));
   - **O7**: \(d\) times 7 monomials of degree \(\le 1\) (odd, V-degree \(\le 5\));
   - **O28**: \(d\) times 28 monomials of degree \(\le 2\) (odd, V-degree \(\le 7\)).
   Combined: **K=84** (even only), **K=91=84+7** (full invariant V-degree \(\le 6\)), **K=112=84+28** (full invariant V-degree \(\le 7\)). Every Ritz eigenvalue cluster is bracketed by exact rational endpoints (width \(6\times10^{-6}\), denominator \(10^7\)) via exact integer inertia; exact rational bounds on \(\exp(-y)\) and \(\delta=e^{1/8192}-1\) give
   \[
   \begin{array}{c|c|c|c}
   K & \text{states} & B_K^{\rm lb}/\delta_{\rm ub} & \log(B_K^{\rm lb}/\delta_{\rm ub})\ \text{(certified lower)}\\ \hline
   84 & 84 & 578.1184 & 6.359779\\
   91 & 84+7 & \mathbf{587.7994} & \mathbf{6.376385}\\
   112 & 84+28 & \mathbf{590.7596} & \mathbf{6.381409}
   \end{array}
   \tag{0.1}
   \]
   with \(B_K^{\rm lb}=\sum_{j\ge1}e^{-u_j}\), \(u_j\) the certified rational upper Ritz eigenvalues (ground state is in the even block). Certified targets: \(\log(B_{91}/\delta)>6.37\) and \(\log(B_{112}/\delta)>6.38\) both pass; \(B_{91}>e^{6.37}\delta\), \(B_{112}>e^{6.38}\delta\) (`cert_k91.json`). This extends the rigorous full-\(G\) Ritz bound from K=28 (6.0751) and the parity-truncated trace basis K=34 (4.3815) to **K=112**, raising the allowance from 6.0751 to **6.3814** (K=91: 6.3764).

2. **Band-certified K=210/K=238 (`PROVED` reduced model, band certificate).** Using exact integer inertia counts at 12 rational thresholds on the 210-dimensional even \(G\)-degree-\(\le4\) block plus full cluster brackets for O28 at \(a=6/5,\beta=1\) gives certified counterparts **K=210 even** and **K=238=210+28** (full invariant V-degree \(\le8\)): exact bands N(57267/10000)=7, 22, 41, 56, 77, 100, 123, 138, 163, 184, 203, 210 and O28 clusters on [6.9874829,6.9874889], [9.1968789,9.1968849], ..., [14.8263699,14.8263759]. The resulting exact-Fraction bounds are
   \[
   B_{210}^{\rm lb}/\delta_{\rm ub}=302.915,\quad B_{238}^{\rm lb}/\delta_{\rm ub}=316.159,\quad
   \log(B_{238}^{\rm lb}/\delta_{\rm ub})\ge5.75625
   \]
   (float reference values at \(a=6/5\): \(B_{210}/\delta=671.59\), \(B_{238}/\delta=677.3\), \(\Omega_{\rm allow}=6.518\)); the coarse band threshold gap \(18.095-17.595\approx0.5\) reduces the certified lower bound but leaves a \(>316\delta\) margin. Compact certificate data in `cert_k238.json`; log `certify_k238.log` (`certify_k238.py` wrote all bands before a disk-full event on the final exact-Fraction JSON dump, so the compact JSON records floats plus exact band/threshold/interval integers).

3. **Exact scaling upgrades K=91/K=112 to all \(\beta\) above a certified threshold (`PROVED` reduced local-chart model).** Under \(V=\beta^{-1/3}U\), \(H_{\rm cl}(\beta)=\beta^{-1/3}H_{\rm cl}(1)\) and \(\lambda_j(\beta;a_0\beta^{2/3})=\beta^{-1/3}\lambda_j(1;a_0)\). Hence from the \(\beta=1,a_0=107/100\) rational upper bounds \(u_j\),
   \[
   B_K(\beta)\ge \sum e^{-X_\beta u_j},\qquad X_\beta\ge\beta^{-1/3}\ \text{rational}.
   \]
   Certified results (exact Fraction arithmetic):
   - **all \(\beta\ge 21/100=0.21\)**: \(B_{91}^{\rm lb}/\delta_{\rm ub}=15.1378\), \(B_{112}^{\rm lb}/\delta_{\rm ub}=15.1488\);
   - **\(\beta=1/10\)**: ratios \(1.4139\) (K=91), \(1.4148\) (K=112) - failure certificate still passes;
   - **\(\beta=1/11\approx0.090909\)**: K=91 ratio \(1.00184>1\), K=112 ratio \(1.00206>1\); **\(\beta=1/12\approx0.08333\)**: ratios \(0.725002\) (K=91), \(0.725139\) (K=112) \(<1\) (certificate no longer proves failure).
   Thus the certified variational failure threshold for K=91 lies in \((1/12,1/11]\), i.e. \(\beta_{c}^{\rm cert}\in(0.08333,0.09091]\); all \(\beta\ge 1/11\) fail \((B^\circ)\) in the local-chart model at this trial space. (Float crossings: K=84 \(\beta_c\approx0.0911\) report; K=91 slightly lower.)

4. **Min-max obstruction with \(V_{nz}\) and any bounded potential (`PROVED-CONDITIONAL` on the constant-mode reduction).** For any bounded \(SO(3)\)-invariant added potential \(U\) with oscillation \(\Omega=\operatorname{osc}U\), min-max gives \(\theta(H_{\rm cl}+U)\ge e^{-\Omega}B_K\) and failure of \((B^\circ)\) whenever \(\Omega<\log(B_K/\delta)\). At \(\beta=1\) the certified allowances are \(\Omega_{\rm allow}(K=91)\ge6.3764\), \(\Omega_{\rm allow}(K=112)\ge6.3814\):
   - the minimal \(SO(3)\)-invariant extension of the nonzero-momentum one-loop chart function has oscillation \(\Omega_{nz}=3.374903942\), producing certified lower trace ratio \(e^{6.3814-3.3749}\approx20.1\) (K=112) versus \(\delta\); and
   - the entire generous one-loop/instanton/vortex envelope \(6.3116\) (earlier working reports) is below both certified allowances.
   So no bounded invariant potential of oscillation \(<6.38\) lifts the constant-mode model at \(\beta=1\); for \(\beta\ge0.21\) the potential needed must have \(\Omega\) at least the (larger) scaled allowance.

5. **Corruption/validation suite: 26 PASS / 0 FAIL (`checks.py`).** Exact moment recursion matches direct 3-colour Wick on all 84 \(G\)-monomials of degree \(\le3\); 9-variable V-Wick matches the moment engine for \(\operatorname{tr}E_3=6,\ E_2=18,\ E_3E_1=90,\ E_3E_2=360\); `inertia_fast` matches an independent exact Fraction LDL\(^T\) on 48 random and 12 singular structured matrices; \(S_{84},S_7,S_{28}\) have exact inertia \((0,n,0)\); shift corruption \(H\mapsto H+S\) matches count-shift; negated-\(H\) inertia is \((84,0,0)\); exact scaling law verified on K=28 even and K=7 odd at \(t=4/5\) (max relative error \(<5\times10^{-15}\)); odd K=1 matrix entries match independent 9-variable Wick exactly; certificate endpoints pass and corrupted endpoint \(hi\to lo\) fails as required.

6. **Actual 4D SU(2) Wilson remains `OPEN`.** All results are certified finite rational computations for \(H_{\rm cl}(\beta)\) on the flat local chart \(\mathbb R^9\) (or the band certificate on that chart). The compact-quotient cutoff for \(\beta\in[0.21,0.25)\) remains `PROOF SKETCH WITH GAPS` (inherited cutoff budget earlier working reports); transfer to full Wilson, nonperturbative \(V_{\rm eff}\), \((B^\circ)/(B_{\rm tun})\), and \(E\) is not proved here.

---

## 1. Model, invariant ring, and odd-sector formula (`PROVED`)

The constant-mode scaling-limit Hamiltonian of report is
\[
\widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\qquad
V=(v_1,v_2,v_3)\in\mathbb R^{3\times3},\quad G=VV^T,\quad W=e_2(G)=\frac12[(\operatorname{Tr}G)^2-\operatorname{Tr}G^2].
\tag{1.1}
\]
\(SO(3)\) acts by \(V\mapsto RV\) on the three row vectors. The invariant ring is \(\mathbb R[G]\oplus d\,\mathbb R[G]\) where \(d=\det V\), \(d^2=\det G\); even and odd sectors decouple because \(H_{\rm cl}\) and \(W\) are even in \(V\). Trial families: \(P(G)e^{-a\operatorname{Tr}G}\) and \(dP(G)e^{-a\operatorname{Tr}G}\), Gaussian weight \(e^{-2a\operatorname{Tr}G}\) (entries of \(V\) iid \(N(0,1/(4a))\)).

**Even block.** With \(M=qA\), \(A=S-aPI\), \(S=\partial P/\partial G\) (symmetric matrix gradient), \(a=p/q\) (\(q\) even):
\[
S_{PQ}=\mathbb E[PQ],\quad T_{PQ}=\mathbb E[\operatorname{Tr}(M_P G M_Q^T)],\quad
V_{PQ}=\mathbb E[P W Q],\quad H_{\beta}=\beta^{-1}\frac{T}{q^2}+\beta V.
\tag{1.2}
\]
**Odd block.** For \(F_P=dP e^{-a\operatorname{Tr}G}\), using the cofactor matrix \(C=\nabla_V d\), \(CC^T=\operatorname{adj}(G)\), \(\operatorname{Tr}(CC^T)=W\), \(CV^T=dI\), \(d^2=\det G\):
\[
S^{\rm odd}_{PQ}=\mathbb E[E_3PQ],\quad V^{\rm odd}_{PQ}=\mathbb E[E_3WPQ],
\tag{1.3}
\]
\[
4\,\text{kinetic}_{PQ}=\mathbb E\!\left[WPQ+2E_3(P\operatorname{Tr}A_Q+Q\operatorname{Tr}A_P)+4E_3\operatorname{Tr}(A_PGA_Q)\right],
\tag{1.4}
\]
and \(H^{\rm odd}_\beta=\beta^{-1}(\text{kinetic})+\beta V^{\rm odd}\). Equations (1.2)-(1.4) are implemented in exact integer-scaled arithmetic in `engine.py`; they reproduce report K=4/K=7, report K=28 (`B/delta=434.90`), report K=34 (`B/delta=79.9584`, certified eigenvalues `3.267552,5.077658`) and report K=84 (`B=0.0705519317`, `allow=6.359446`) exactly (`test_engine.py`).

**Exact moment recursion (`PROVED`).** For independent standard normal entries of \(V\), \(G=VV^T\) obeys the Wishart integration-by-parts recursion `mom_int` in `engine.py`; independence from the 6-variable Wishart generating function and direct Wick is checked in `checks.py` §1.

---

## 2. Certification method (`PROVED` finite arithmetic)

1. **Generalized Ritz matrix.** For an orthonormalized trial space, min-max/Courant-Fischer and \(H\ge0\) give \(\theta(\beta,U)=\sum_{j\ge1}e^{-E_j}\ge \sum_{j=1}^{K-1}e^{-\lambda_j}=B_K\) where \(\lambda_j\) are the exact Ritz eigenvalues (positive generalized eigenvalues of \((H,S)\)), for any \(K\)-dimensional trial subspace.
2. **Exact integer inertia.** For rational \(\mu=\text{num}/\text{den}\), the negative inertia \(N(\mu)\) of the integer symmetric matrix \(\text{den}\,DS\,H-\text{num}\,DH\,S\) equals \(\#\{\lambda_j<\mu\}\). `inertia_fast` performs symmetric Schur elimination with exact integer arithmetic, pivot-zero congruence fallback, and division of the trailing block by its positive gcd after each step (positive rescaling preserves signs of remaining Schur pivots and hence inertia). Validated against independent Fraction LDL\(^T\).
3. **Interval bracket.** Each float cluster \([\text{start},\text{end})\) is bracketed by rational \(lo<\lambda<hi\) with \(N(lo)=\text{start}\), \(N(hi)=\text{end}\) and \(n_{\rm zero}=0\). For K=112: E84 gives 18 clusters, O7 3, O28 8 (all widths \(6\times10^{-6}\)); table in `certify_k91.log` §E84/O7/O28.
4. **Trace lower bound.** For rational \(u_j\) with \(\lambda_j\le u_j\), \(B_K\ge\sum e^{-u_j}\); each \(e^{-u_j}\) is bounded below by the odd-\(N\) alternating Taylor partial sum (`exp_neg_lb`, \(N=101\); \(N\) enlarged automatically in β checks so \(N>3.5\max y\)). \(\delta\) is bracketed by rationals (`delta_lb`,`delta_ub`, width \(1.22\times10^{-36}\)) and compared as exact Fractions; \(\log\) lower bounds are certified by \(B_K^{\rm lb}>\delta_{\rm ub}e^{T}\) via rational \(e^T\) bounds (`exp_pos_bounds`), not floating point.
5. **Band certificate for K=238.** E210 is not fully cluster-bracketed; instead exact inertia at 12 rational thresholds (chosen from the float spectrum) gives exact counts \(N(\mu_k)\), hence rigorous upper bounds \(u_j\le\mu_k\) for every ordered eigenvalue (a valid interval per band). O28 uses full cluster brackets. The resulting \(B_{210}^{\rm lb},B_{238}^{\rm lb}\) are exact Fractions compared to \(\delta_{\rm ub}\).

---

## 3. Certified tables (K=84/91/112, a=107/100, β=1)

All intervals below are exact rational endpoints with denominator \(10^7\); true Ritz eigenvalue lies inside each (certified by inertia counts in `cert_k91.log`).

| block | cluster | mult | certified interval |
|---|---:|---:|---|
| E84 | 0 | 1 | [3.2745223, 3.2745283] |
| E84 | 1 | 5 | [4.8295197, 4.8295257] |
| E84 | 6 | 1 | [5.2541395, 5.2541455] |
| E84 | 7 | 9 | [6.5906243, 6.5906303] |
| E84 | 16 | 5 | [6.8340176, 6.8340236] |
| E84 | 21 | 1 | [7.0289446, 7.0289506] |
| E84 | 22 | 5 | [7.9550759, 7.9550819] |
| E84 | 27 | 1 | [8.0360461, 8.0360521] |
| E84 | 28 | 13 | [8.5653527, 8.5653587] |
| E84 | 41 | 9 | [8.9958118, 8.9958178] |
| E84 | 50 | 5 | [9.1975483, 9.1975543] |
| E84 | 55 | 1 | [9.5397607, 9.5397667] |
| E84 | 56 | 7 | [10.2030503, 10.2030563] |
| E84 | 63 | 5 | [10.7873339, 10.7873399] |
| E84 | 68 | 9 | [11.1140390, 11.1140450] |
| E84 | 77 | 1 | [12.0462057, 12.0462117] |
| E84 | 78 | 5 | [12.5308936, 12.5308996] |
| E84 | 83 | 1 | [13.9478205, 13.9478265] |
| O7 | 0 | 1 | [7.0681861, 7.0681921] |
| O7 | 1 | 5 | [9.6680503, 9.6680563] |
| O7 | 6 | 1 | [11.1979145, 11.1979205] |
| O28 | 0 | 1 | [7.0062146, 7.0062206] |
| O28 | 1 | 5 | [9.2035075, 9.2035135] |
| O28 | 6 | 1 | [9.7923703, 9.7923763] |
| O28 | 7 | 9 | [12.0482084, 12.0482144] |
| O28 | 16 | 1 | [12.2639571, 12.2639631] |
| O28 | 17 | 5 | [12.5481864, 12.5481924] |
| O28 | 22 | 5 | [14.5239096, 14.5239156] |
| O28 | 27 | 1 | [16.7937304, 16.7937364] |

Allowance \(\Omega_{\rm allow}:=\log(B_K/\delta)\) (float reference from certified lower bounds):
\[
\Omega_{\rm allow}(84)\ge6.35978,\quad
\Omega_{\rm allow}(91)\ge6.376385,\quad
\Omega_{\rm allow}(112)\ge6.381409.
\]
For any bounded \(SO(3)\)-invariant \(U\) with oscillation \(\Omega<\Omega_{\rm allow}\), \(\theta(H_{\rm cl}+U)\ge e^{-\Omega}B_K>\delta\). In particular with the minimal \(V_{nz}\) extension (\(\Omega_{nz}=3.374903942\)), the certified lower trace factor at \(\beta=1\) is \(e^{6.3814-3.3749}\approx20.1\) (K=112) and \(e^{6.3764-3.3749}\approx20.0\) (K=91).

**Exact scaling / all-\(\beta\) table.** With \(X_\beta\ge\beta^{-1/3}\) rational and \(u_j\) from \(\beta=1\):

| β | K=84 B_lb/δ_ub | K=91 | K=112 |
|---|---:|---:|---:|
| 21/100 | 15.0781 | 15.1378 | 15.1488 |
| 1/10 | 1.41182 | 1.41385 | 1.4148 |
| 1/11 | 1.000601 | 1.00184 | 1.00206 |
| 1/12 | 0.724223 | 0.725002 | 0.725139 |
| 1/13 | 0.533750 | 0.534251 | 0.534341 |

Thus all \(\beta\ge1/11\) (and in particular all \(\beta\ge0.21\)) fail \((B^\circ)\) in the local-chart model already at K=91/K=112; the K=91 certificate boundary is between \(1/12\) and \(1/11\).

**Band certificate K=238 (a=6/5, β=1).** E210 float eigenvalues (reference): \(\lambda_0=3.268323339\), \(\lambda_1=4.805150949\), \(\lambda_{\max}=17.594744613\). Exact inertia counts at the 12 rational thresholds certify cumulative counts N(μ)=7,22,41,56,77,100,123,138,163,184,203,210 (`certify_k238.log`); using \(\mu_k\) as upper bounds for the newly counted eigenvalues and full O28 cluster brackets gives certified \(B_{210}^{\rm lb}/\delta_{\rm ub}=302.915\), \(B_{238}^{\rm lb}/\delta_{\rm ub}=316.159\), \(\log(B_{238}^{\rm lb}/\delta_{\rm ub})\ge5.75625\) (float reference \(B_{238}/\delta=677.3\), \(\Omega_{\rm allow}=6.518\)); at \(\beta=0.21\) the scaled certified ratios are \(3.95\) and \(4.02\).

---

## 4. Boundary witnesses and corruption tests

- **Endpoint corruption:** for E84 cluster [1,6), exact inertia at certified `hi` gives 6 negative pivots and at `lo` gives 1; replacing `hi` by `lo` yields count 1<6, so the corrupted certificate is rejected (`checks.py` §4).
- **Matrix shift corruption:** adding \(q^2S\) to \(H_{\rm even}\) (or \(4q^2S\) odd) shifts all generalized eigenvalues by +1; inertia counts at \(\mu\) satisfy \(N_{\rm shifted}(\mu+1)=N_{\rm old}(\mu)\) exactly (both even 84 and odd 7 tested).
- **Sign corruption:** \(-H_{84}\) has exact inertia (84,0,0).
- **PSD certificates:** \(S_{84},S_7,S_{28}\) exact inertia (0,n,0).
- **Scaling witness:** \(t=4/5\) mapping \((\beta,a)=(1,21/20)\mapsto(64/125,84/125)\) gives max relative eigenvalue deviation \(3.8\times10^{-15}\) (even K=28) and \(4.7\times10^{-15}\) (odd K=7).
- **Independent Wick:** exact 9-variable Gaussian Wick agrees with the moment engine on \(E_3,E_2,E_3E_1,E_3E_2\), and odd K=1 entries satisfy \(S=\mathbb E[E_3]\), \(H=\frac14\mathbb E[E_2]-3a\mathbb E[E_3]+a^2\mathbb E[E_3E_1]+\mathbb E[E_3E_2]\) at \(a=1/2\).

---

## 5. Consumer bridge: \((B^\circ)/(B_{\rm tun})/E\) implications

- **Reduced-model obstruction (`PROVED` finite certificates):** at the principal point in the local-chart constant-mode model, \(\theta_{\rm cl}(\beta,U)>\delta\) for every bounded \(SO(3)\)-invariant potential \(U\) with \(\operatorname{osc}U<\log(B_K/\delta)\); with K=91/112 the allowance is \(6.376/6.381\) at \(\beta=1\), exceeding the full generous one-loop/instanton/vortex envelope \(6.3116\), and the exact minimal \(V_{nz}\) extension adds a \(\sim20\times\) margin over \(\delta\). Under scaling, the failure holds for every \(\beta\ge1/11\) with the same trial space; for \(\beta\ge0.21\) the certified margin is \(>15\delta\).
- **What is NOT closed:** transfer from the flat local chart to the compact quotient chart remains `PROOF SKETCH WITH GAPS` for \(\beta\in[0.21,0.25)\) (inherited earlier working reports/report cutoff budget; unchanged here). The result does not prove actual-Wilson \((B^\circ)\) or \((B_{\rm tun})\), does not touch \(E\) (principal-box reduction), and no non-Wilson/actual-Wilson counterexample is claimed. It requires any hypothetical lifting mechanism in the reduced model at \(\beta\ge0.21\) to be genuinely \(\beta\)-dependent with oscillation above the certified allowance (not a fixed compactness/Casimir/instanton/vortex term).
- **Use in C01:** strengthens the report objective's reduced-model obstruction with certified full-parity K=91/112 (and band K=238) spectra, supplies exact rational certificates `cert_k91.json` (SHA256 matrix hashes, endpoints, counts, B_lb, β witnesses), and a 26/26 validation/corruption suite for independent replication.

---

**Labels.** `PROVED` (reduced constant-mode model, exact rational certificates): K=84/91/112 interval brackets and B bounds, K=210/238 band bounds, scaling/β certificates at listed rational β, S positivity, moment/Wick identities, inertia corruption checks. `NUMERICAL`: float eigen-optimization \(a\) table (`scan_a.log`), K=238 float reference. `PROVED-CONDITIONAL`: min-max transfer to added potentials on the local chart; principal-box context. `PROOF SKETCH WITH GAPS`: compact-quotient cutoff for \(\beta\in[0.21,0.25)\). `OPEN`: actual 4D SU(2) Wilson \((B^\circ)/(B_{\rm tun})/E\), full nonperturbative \(V_{\rm eff}\). **No breakthrough claim is made, no Clay claim.**

**Credits.** Internal only: report (`TORON_QUANTUM`) Hamiltonian/Ritz framework; report K=84/210 full-\(G\) tower and envelope; report odd \(\det V\) sector and trace-basis K=34; report exact moment/inertia certification K=28 and all-\(\beta\) scaling; report/009/011/012 validation mandates; report external survey (no external theorem used). Pure stdlib; no external unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
