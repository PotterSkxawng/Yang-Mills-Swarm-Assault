# report - Independent reproducibility rerun and exact K=84 Ritz certificate for the constant-mode toron model

**Slot:** report (Campaign C01, Formalization/Reproducibility 2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (finite algebra / exact rational inertia certificate), `PROVED-CONDITIONAL` (transfer on the stated reduced model), `NUMERICAL` (floating-point checks), `PROOF SKETCH WITH GAPS`, `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` - exact rational Sylvester-inertia certificate at K=84 (full G_{\le3} basis).** This closes the report open item "K=84 remains NUMERICAL": using all 84 monomials of total degree ≤3 in the six entries of \(G=VV^T\), at \(\beta=1,a=1\), exact rational elimination of \(H-\mu_j S\) proves
   \[
   \lambda_1<4.833763798,\qquad
   B_{84}:=\sum_{j=1}^{83}e^{-\lambda_j}\;\ge\;7.018043830718\times10^{-2}
   \;>\;574.883061\,\delta_{\rm ub}>\delta,
   \]
   hence \(\theta_{\rm cl}(1)\ge 574.88\,\delta\) and the added-potential allowance is
   \[
   \Omega_{\rm allow}(84)=\log(B_{84}/\delta)\;>\;6.354167 .
   \]
   This supersedes the certified K=28 values (report: \(B_{28}/\delta\ge434.90\), \(\Omega_{\rm allow}\ge6.0751\)) and matches report's floating K=84 value \(574.88\,\delta,6.3542\).
2. **`PROVED` - exact all-\(\beta\) consequence by scaling.** Under \(V=\beta^{-1/3}X\), \(\lambda_j(\beta;a(\beta))=\beta^{-1/3}\lambda_j(1;a_0)\) with \(a(\beta)=\beta^{2/3}a_0\). Exact rational Taylor lower bounds with \(a_0=1\) prove the local-chart constant-mode model fails \((B^\circ)\) for **every \(\beta\ge 19/200=0.095\)** (exact margin \(B_{\rm lb}/\delta_{\rm ub}=1.1626\)); at \(\beta=1\) the exact margin is \(574.883\). The K=28 certified frontier \(0.102\) is thereby improved to \(\le0.095\) in the local chart. The compact-quotient cutoff and actual Wilson remain as labelled below.
3. **`PROVED` (model arithmetic) - canonical \(V_{nz}\) extension lies strictly inside the K=84 allowance.** On the period-\(\pi\) adjoint cell \(d=\alpha/\pi\in[-1/2,1/2]^3\), \(V_{nz}=U_{1\ell}-2\pi|d|\) has \(V_{nz}(0)=0\), \(V_{nz}(\frac12,\frac12,\frac12)=2.066494150942-\sqrt3\pi=-3.374903941761\), and range \([-3.3749039418,0]\). The radial-distance extension \(\widetilde V_{nz}(V)=V_{nz}(d(V))\) of report/005 is bounded, \(SO(3)\)-invariant, agrees on commuting triples, and has the same oscillation \(3.374904<\sqrt3\pi=5.441398<6.354167\). Therefore adding \(\widetilde V_{nz}\) cannot lift; the certified trace lower bound is \(>19.6\,\delta\) (using \(\Omega<27/8\)) and the first-gap upper bound is \(\lambda_1+\Omega<4.833764+3.374904=8.208668<L=9.010852\). More generally any bounded \(SO(3)\)-invariant added potential with \(\operatorname{osc}U<6.354167\) fails at \(\beta=1\).
4. **Independent rerun of the campaign's key report checks (pure stdlib).** Fresh runs in this slot reproduce all archived assertions exactly:
   - `the working archive`: **32 PASS / 0 FAIL** (27.0 s);
   - `the working archive`: **42 PASS / 0 FAIL** (49.5 s);
   - `the working archive`: **48 PASS / 0 FAIL** (12.5 s);
   - independent `verify_campaign.py`: **22 PASS / 0 FAIL**.
   Our independent moment/Ritz implementation (Wishart/Stein recursion, exact integer pencil construction, independent generalized eigensolver) reproduces earlier working reports K=4, K=7, K=28 eigenvalues and the K=84 floating spectrum.
5. **Reproducibility and artifact audit.** Every script used here is deterministic, pure Python 3.9 stdlib (imports only `math, fractions, functools, time, sys, os, json`), reads no external/network files, and logs outputs. `manifest.json` lists commands, hashes, runtimes and exact dependencies. No third-party packages are required. No key artifact is missing for report/005/007; the missing C01 item is the **noncommuting one-loop determinant** (no code/log exists in the workspace; remains `OPEN`), and compact-quotient chart gluing/cutoff at \(\beta\in[0.095,0.21)\) remains `PROOF SKETCH WITH GAPS`.
6. **Actual 4D SU(2) Wilson status: `OPEN`.** Everything above is a finite-dimensional statement in the reduced constant-mode/local-chart model plus the exact continuum one-loop Gaussian holonomy potential in the reduced principal-box EFT. No actual-Wilson \((B^\circ)/(B_{\rm tun})/E\) theorem, no breakthrough claim is made, and no unconditional counterexample for 4D Wilson is made.

---

## 1. New exact K=84 Ritz certificate

### 1.1 Model and exact pencil

Let \(V\in\mathbb R^{3\times3}\), \(G=VV^T\), with six independent entries \((G_{00},G_{11},G_{22},G_{01},G_{02},G_{12})\). The \(SO(3)\)-invariant constant-mode model of earlier working reports is
\[
\widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\qquad
W(V)=\sum_{i<j}|v_i\times v_j|^2=\sum_{i<j}(G_{ii}G_{jj}-G_{ij}^2).
\tag{1.1}
\]
Use the 84-dimensional trial space
\[
F_\alpha(V)=G^\alpha e^{-a\operatorname{Tr}G},\qquad
|\alpha|\le 3,\quad \alpha\in\mathbb N^6,
\tag{1.2}
\]
(here \(\alpha\) is a multi-index of total degree ≤3 in the six entries of \(G\)). Under \(|F|^2\) weight \(e^{-2a\operatorname{Tr}G}\), \(G\) is Wishart with three degrees of freedom and scale \(\sigma^2=1/(4a)\). For rational \(a=p/q\) (\(q\) even), all matrix elements of \(S=\langle F_\alpha,F_\beta\rangle\), \(T\) (kinetic) and the potential \(W\) are exact integers after multiplying by \((4p)^{D_{\max}}\), \(D_{\max}=8\); no floating point enters the generalized pencil. With \(a=1\) (\(\beta=1\)) the float eigenvalues at \(d=2\) (K=28) and \(d=3\) (K=84) reproduce the archived tables; at K=84:
\[
\lambda_0=3.274349,\quad
\lambda_{1,\dots,5}=4.833764,\quad
\lambda_6=5.265760,\quad
\lambda_{7,\dots,11}=6.594499,\quad\dots,\quad
\lambda_{83}=15.159950 .
\tag{1.3}
\]

### 1.2 Exact certification

For each \(j=1,\dots,83\), a rational \(\mu_j=\mathrm{num}_j/10^9>\lambda_j\) is proposed from the floating eigenvalue and verified by exact rational symmetric Gaussian elimination (Sylvester inertia over \(\mathbb Q\)) of
\[
A_j = 10^9 D_S H_{\rm int} - \mathrm{num}_j D_H S_{\rm int}\quad\sim\quad H-\mu_j S,
\]
confirming \(n_-(A_j)\ge j+1\). Every inertia count in `certify_k84.log` needed zero retries. Alternating Taylor lower bounds (101 terms) with rational \(\delta\)-brackets give the exact sum
\[
\sum_{j=1}^{83}e^{-\mu_j}=7.018043830718\times10^{-2}
\;>\;574.883061\,\delta_{\rm ub},\qquad \delta_{\rm ub}<122078/10^9,
\tag{1.4}
\]
with \(\delta_{\rm ub}\) the upper bracket of \(e^{1/8192}-1\). Thus the inequality \(B_{84}>\delta\) and \(\Omega_{\rm allow}>6.354167\) are machine-independent rational certificates, not floating estimates.

### 1.3 Exact scaling and threshold

Put \(V=\beta^{-1/3}X\). Then \(\widehat H_{\rm cl}(\beta)=\beta^{-1/3}[-4^{-1}\Delta_X+W(X)]\), and \(P(G_V)e^{-a\operatorname{Tr}G_V}\) maps to \(P(G_X)e^{-a\beta^{-2/3}\operatorname{Tr}G_X}\). With \(a(\beta)=\beta^{2/3}\) the certified \(\mu_j\) bound yields, using \(X_\beta\ge\lceil(1/\beta)^{1/3}\rceil_{\rm 10^{-4}}\),
\[
\theta_{\rm cl}(\beta)\ge\sum_{j=1}^{83}e^{-X_\beta\mu_j}.
\]
Exact rational evaluation gives \(B_{\rm lb}/\delta_{\rm ub}=1.1626>1\) at \(\beta_0=19/200=0.095\) (and \(1.3985\) at \(0.10\), \(1.6625\) at \(0.105\)); hence failure of \((B^\circ)\) for every \(\beta\ge0.095\) in the local flat-chart model. At \(\beta=0.09\) the same certificate gives \(0.955<1\); the certified local threshold is bracketed in \((0.09,0.095]\).

### 1.4 Added potential and \(V_{nz}\) consequence

For any bounded \(SO(3)\)-invariant \(U\) on the constant-mode space, Courant-Fischer and min-max give (report (0.13), report §0.1)
\[
\theta(\widehat H_{\rm cl}+U)\ \ge\ e^{-\Omega} B_{84},\qquad \Omega:=\operatorname{osc}U,
\tag{1.5}
\]
so failure of \((B^\circ)\) is certified whenever \(\Omega<\log(B_{84}/\delta)\); at \(\beta=1\) this is \(\Omega<6.354167\). The canonical radial-distance extension of report/005 has \(\Omega=\operatorname{osc}V_{nz}=3.374904<\sqrt3\pi=5.441398\), giving a trace margin \(>19.6\) and first-gap bound \(<8.2087<9.010852\). This independently confirms and strengthens the \(V_{nz}\) no-lift conclusion at \(\beta=1\).

---

## 2. Independent rerun and reproducibility package

All files are in `[redacted]/yang-mills/the working archive`.

| file | purpose | status / result |
|---|---|---|
| `independent_cert.py` | independent exact Wishart/Stein moment engine, exponent-monomial Ritz builder, float generalized eigensolver, brute-Wick self-test | 28/28 brute moment checks; K=28 & K=84 values match archived |
| `certify_k84.py`, `certify_k84.log` | exact rational Sylvester-inertia certificates for K=84; exact rational B and all-\(\beta\) checks | 83/83 inertia PASS; \(B_{84}/\delta_{\rm ub}\ge574.883061\); \(\beta\ge0.095\) exact PASS; 84.6 s |
| `verify_campaign.py`, `verify_campaign.log` | independent constants/theta3, Ewald \(U_{1\ell}\), \(V_{nz}\), brute Wick, K=28/K=84 reproductions, log cross-check | 22 PASS / 0 FAIL |
| `rerun_w37_007.log` | fresh `python3 ../report/checks.py` | 32 PASS / 0 FAIL, 27.0 s |
| `rerun_w37_005.log` | fresh `python3 ../report/checks.py` | 42 PASS / 0 FAIL, 49.5 s |
| `rerun_w37_004.log` | fresh `python3 ../report/checks.py` | 48 PASS / 0 FAIL, 12.5 s |
| `run_all.sh`, `manifest.json` | one-command rerun and hashes/dependencies | see manifest |

**Dependencies.** Python 3.9.6 stdlib only (`math`, `fractions`, `functools`, `time`, `sys`, `os`, `json`); no third-party packages, no network, no reads outside this directory and the three cited report slots. Platform used: macOS Darwin 27.2.0 arm64. Runtimes: verify ~8 s, report reruns ~89 s total, K=84 certificate ~85 s.

**Missing artifacts / open items flagged.**
- No code, log, or formula artifact exists in the workspace for the **noncommuting one-loop determinant** on constant links (earlier working reports explicitly mark it `OPEN`); campaign C01's corresponding computation cannot be reproduced until an artifact exists.
- The **compact quotient / chart gluing** beyond the local chart (periodicized constant-link operator and cutoff bound at \(\beta\in[0.095,0.21)\)) has no certified script/artifact beyond the inherited cutoff estimate at \(\beta\ge0.21\) (`PROOF SKETCH WITH GAPS`).
- K=84 is now exact-certified; higher bases (e.g. degree-4 K=210) remain only floating/uncertified and are not claimed here.
- Actual 4D SU(2) Wilson \(V_{\rm eff}^{(s)}\), \((B^\circ)\), \((B_{\rm tun})\), \(E\) remain `OPEN`.

---

## 3. Labels

`PROVED`: exact rational K=84 Ritz inertia certificate and exact rational beta-scaling consequence in the local-chart constant-mode model; exact Ewald/theta3 arithmetic checks; moment identity verification. `PROVED-CONDITIONAL`: transfer of these reduced-model inequalities to the principal-box holonomy Hamiltonian under the stated constant-mode reduction. `NUMERICAL`: floating eigenvalues and Ewald/grid values (all independently recertified where load-bearing). `PROOF SKETCH WITH GAPS`: compact-quotient cutoff/chart gluing. `OPEN`: noncommuting one-loop determinant, actual 4D SU(2) Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
