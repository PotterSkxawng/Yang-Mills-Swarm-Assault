# Certified Ritz K=10-28 and exact beta>=0.21 exclusion in the constant-mode toron model

**Slot:** report (E1 Exploit-Recent, Opening 1) · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]` only.
**Labels:** `PROVED` (finite algebra / exact rational certificate / proved operator identity), `PROVED-CONDITIONAL` (transfer on stated reduction), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (reduced model only), `ERRATUM`/`DISPUTE-ADJUDICATED`, `OPEN`. **No actual 4D SU(2) Wilson theorem or a breakthrough claim is made; actual Wilson remains `OPEN`.**

---

## 0. Verdict at a glance

1. **Certified Ritz K=10-20 and K=28 (`PROVED` in the local-chart constant-mode model).** I rebuilt the exact Wishart moment engine in integer arithmetic and assembled exact rational generalized Ritz pencils for the full physical basis of all monomials of total degree ≤2 in the six entries of \(G=VV^T\) (K=7,28), with nested prefixes K=10-20. Eigenvalue **upper** bounds were certified by exact rational Sylvester inertia (`Fraction` LDL\(^T\)) of \(H-\mu S\) at rational \(\mu\) above each floating eigenvalue; exponential lower bounds use rational alternating Taylor sums; \(\delta\) is bracketed exactly by rationals (`122077/1e9 < δ_lb < δ_ub < 122078/1e9`, width \(<10^{-25}\)). Results at \(\beta=1\) (`checks.log` §2):
   - **K=10, a=1.1:** certified \(\lambda_1<5.081600722\), \(B_{10}\ge3.555958\times10^{-2}=291.29\,\delta\), \(\Omega_{\rm allow}\ge5.6743\).
   - **K=18/20, a=1.1:** \(\lambda_1<5.010045927\); K=20 gives \(B_{20}\ge4.522072\times10^{-2}=370.43\,\delta\), \(\Omega_{\rm allow}\ge5.9147\).
   - **K=28, a=1.1 (B-optimal):** \(B_{28}\ge5.309180\times10^{-2}=434.90\,\delta\), \(\Omega_{\rm allow}\ge6.0751\), \(\lambda_1<5.010046\).
   - **K=20, optimized a=1.05:** \(B_{20}\ge4.525360\times10^{-2}=370.69\,\delta\), \(\Omega_{\rm allow}\ge5.9154\).
   - **K=28, optimized threshold a=1:** \(B_{28}\ge5.249103\times10^{-2}=429.98\,\delta\), \(\Omega_{\rm allow}\ge6.0637\).
   Thus every bounded \(SO(3)\)-invariant added potential \(U\) on the constant-mode space with \(\operatorname{osc}U<\Omega_{\rm allow}(K,1)\) still fails \((B^\circ)\) at \(\beta=1\) (min-max, report eq. (0.13)); with K≥10 the allowance is rigorously **5.67-6.08**, replacing the old K=4/7 values 3.7281/3.9682.

2. **Exact \(\beta\)-scaling upgrades one \(\beta=1\) certificate to ALL \(\beta\ge\beta_c\) (`PROVED` operator identity on the local chart).** Under \(V=\beta^{-1/3}X\),
   \[
   \widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V)
   =\beta^{-1/3}\Bigl[-\frac14\Delta_X+W(X)\Bigr],
   \tag{0.1}
   \]
   and the trial family \(P(G_V)e^{-a\operatorname{Tr}G_V}\) maps exactly to \(P(G_X)e^{-a\beta^{-2/3}\operatorname{Tr}G_X}\). Hence with \(a(\beta)=\beta^{2/3}a_0\),
   \(\lambda_j(\beta;a(\beta))=(\beta^{-1/3})\lambda_j(1;a_0)\), and \(B_K(\beta)=\sum_{j=1}^{K-1}e^{-\beta^{-1/3}\lambda_j(1)}\) is increasing in \(\beta\).
   Exact rational checks in `checks.log` §2 prove:
   - **K=10, a(β)=1.1 β^{2/3}: \((B^\circ)\) fails for every \(\beta\ge0.21\)** (exact lower bound \(B_{\rm lb}/\delta_{\rm ub}=8.2555\) at \(\beta=0.21\)); by subspace inclusion the same holds for every K=10,…,28 prefix.
   - **K=20, a=1.05:** failure for every **\(\beta\ge0.105\)** (margin 1.0187).
   - **K=28, a=1:** failure for every **\(\beta\ge0.102\)** (margin 1.0270), strengthening the K=28 local-chart threshold from report's \(0.10125\) (numeric) to a rigorous \(\le0.102\).
   Therefore **the constant-mode Hamiltonian already fails \((B^\circ)\) for all \(\beta\ge0.21\)** in the local-chart model (and down to \(\beta\ge0.102\) at K=28). The compact-quotient cutoff transfer at \(\beta\in[0.102,0.25)\) remains `PROOF SKETCH WITH GAPS` (same status as report §3.4 / report §3.1); report's compact tail budget was checked at \(\beta\ge0.21\) and is inherited (`PROOF SKETCH WITH GAPS`).

3. **V_nz chart oscillation resolved (`PROVED` arithmetic + `NUMERICAL` Ewald/grid; chart-dependence identified).** On the **fundamental period-\(\pi\) adjoint cell** \(d=\alpha/\pi\in[-1/2,1/2]^3\),
   \[
   V_{nz}(d)=U_{1\ell}(d)-2\pi|d|,\qquad
   V_{nz}(\tfrac12,\tfrac12,\tfrac12)=2.066494150942-\sqrt3\pi=-3.374903941761,
   \tag{0.2}
   \]
   and \(V_{nz}(0)=0\). A \(9^3\) Ewald grid gives range \([-3.37490394,0]\), so the **fixed-cell chart oscillation is \(3.3749039418=\sqrt3\pi-\Omega_{1\ell}\)**. This is report F5's number and is below both old allowances \(3.7281\) (K=4) and \(3.9682\) (K=7) - but only by \(0.35/0.59\), and report correctly labelled the extension to 9D `PROOF SKETCH WITH GAPS`.
   **Chart dependence (`ERRATUM`/clarification):** on the doubled SU(2) chart \(d\in[-1,1]^3\), the same formula at \(d=(1,1,1)\) gives \(U_{1\ell}=0\) and \(V_{nz}=-2\sqrt3\pi=-10.882796185405\), range \([-10.882796,0]\). Thus the "chart oscillation" of \(V_{nz}\) is **not a chart-independent invariant**: it is 3.374904 on the fundamental adjoint cell and 10.882796 on the doubled chart (report §3.2's \(-10.8828\) is the doubled-chart corner, not the fundamental-cell value; earlier working reports's factor-2 adjudication applies here too). Neither number is an oscillation of a canonical \(SO(3)\)-invariant potential on the 9D constant-mode space; any extension requires a choice and a range bound.
   **Resolution of the near-threshold comparison:** the newly certified K=10-28 allowances **5.6743-6.0751 exceed \(\sqrt3\pi=5.441398\)** (and \(3.374904\) by factors 1.68-1.80), so the entire corrected-cell \(V_{nz}\) range, and even the full one-loop oscillation \(\Omega_{1\ell}=2.066494\), are strictly inside the certified allowance for every K≥10. The old near-threshold debate (0.35/0.59 margin; which chart) is superseded. For a rigorous 9D extension, the min-max theorem guarantees failure whenever the chosen bounded invariant extension has \(\operatorname{osc}U<5.6743\) (K=10) or \(<6.0751\) (K=28); the unidentified noncommuting-\(V\) part of the nonzero-momentum determinant remains `OPEN`.

4. **Compactifications and adjudications reconciled (`DISPUTE-ADJUDICATED` / `QUOTE`).**
   - **report / report / report uphold the period-\(\pi\) Voronoi cell** of radius \(\sqrt3\pi/2\): corrected harmonic zero-point oscillation \(\sqrt3\pi=5.441398\) (not \(2\sqrt3\pi=10.882796\), report's doubled-cell artifact); corrected crossings \(0.053345\) (all) and \(0.213381\) (zero-flux) (not \(0.462289/1.849156\)). report's variational obstruction itself is independent of the harmonic crossing narrative.
   - **report F5 threshold typos:** correct free-rotor thresholds \(0.0247291026/0.0989164105\) (not \(0.0247289533/0.0989158134\), which solve \(\theta_{\rm free}=c\) instead of \(\delta\)); shift \(1.49\times10^{-7}/5.97\times10^{-7}\). Our constants section checks the ratio 4 and the ordering; our certified bounds do not use the typo values.
   - **report F3/F4 (factor-7 flux gap, \(\delta_{10}\), D01) and F1/F6:** no dependence in this slot; we use the corrected \(\Omega_{\rm crit}=12.091537\), \(\Omega_{\rm crit}^0=9.837231\), \(\Omega_{1\ell}=2.066494151\), \(L=\log(1/\delta)=9.0108523\), and note report's FVC-vs-\(X\) distinction and report's withdrawn \(\log(7/t_i)\) claim are not used.
   - **report glueball ratio erratum (report/036):** non-load-bearing for all results here (we use no glueball envelope).

5. **External integration (report verified survey).** report's snapshot (2026-12-23 04:20Z) found **no external proof of 4D Yang-Mills existence with mass gap** and no external weak-coupling seed for one-box/purity/\(\mathrm{osc}\) bounds: Clay still "Unsolved"; KITP statements 3-4 validate existence statement fidelity but report no uniqueness/gap; OpenAI Oct package `yang-mills-group/YM@319ecd5` (Apache-2.0) has existence only; Alpöge-Sussman is subsequential SU(2) existence, cite-only (no licence); Shoal issues #8/#11 are verification/statement-fidelity, not gap; Goldstein-Guevara 3D abelian Higgs (Apache-2.0, 2026-12-22) and Francescato 3D SU(2) are lower-dimensional; rStation/arhancanli/One Cube/Smith/da Silva conditional reductions all leave open inputs. One-box/purity statements (OpenAI Haldane, Grover arXiv:2611.07400, rStation #4/#11) are treated **only as analogies**; none supplies a finite-box constant-mode theorem or changes our finite-dimensional Ritz computation. No unverified external result is used as an input.

---

## 1. Exact moment engine and certified matrix pencils (`PROVED`)

Let \(V\in\mathbb R^{3\times3}\), \(G=VV^T\) with independent entries indexed by \(VARS=((0,0),(1,1),(2,2),(0,1),(0,2),(1,2))\). Under \(|F|^2\propto e^{-2a\operatorname{Tr}G}\), \(G\) is a \(3\times3\) Wishart matrix with 3 degrees of freedom and scale \(\sigma^2=1/(4a)\). The integer recursion (`mom_int`, verified 0/32 mismatches against brute-force column-color/component Wick expansion for all degree ≤2 monomials and selected degree 3-4) gives \(\mathbb E[\prod G]\in\mathbb Z\cdot\sigma^{2\deg}\).

For rational \(a=p/q\) (\(q\) even) and \(\beta=r/s\), `build_exact` forms integer polynomial matrices
\[
N_i = q S_{P_i} - p P_i I,\qquad
S_{ij}^{\rm int},\ T_{ij}^{\rm int},\ P_{ij}^{\rm int}
\]
using the exact moment scaling \((4p)^{D_{\max}}\) (`Dmax=2*deg_poly+2`), and returns exact integer symmetric \(S_{\rm int},H_{\rm int}\) and positive denominators \(D_S,D_H\) with \(S=S_{\rm int}/D_S\), \(H=H_{\rm int}/D_H\). At \(\beta=1\): \(H_{\rm int}=T_{\rm int}+q^2P_{\rm int}\), \(D_H=q^2(4p)^{D_{\max}}\). Reproductions:
- invariant K=4 at \(a=1.2\): \((3.2809,5.4550,7.3615,8.6887)\);
- invariant K=7 at \(a=1.2\): \((3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116)\), \(B/\delta=52.89\), \(\Omega=3.9682\);
- full \(G_{\le2}\) K=28 at \(a=1.1\): \(\lambda_0=3.27663,\lambda_1=5.01005\), \(B/\delta=434.90\), \(\Omega=6.0751\), matching report's printed values;
- exact scaling check: K=28 at \((\beta=1/8,a=1/4)\) has eigenvalues exactly \(2\times\) those at \((\beta=1,a=1)\) (max relative difference \(0.00\)).

**Certification method (`PROVED`).** For each prefix K and each \(j=1,\dots,K-1\), floating generalized eigenvalues suggest a rational \(\mu_j={\rm num}/10^9\). Exact rational Sylvester inertia of the integer matrix
\(A=\text{den}\,D_S H_{\rm int}-\text{num}\,D_H S_{\rm int}\) (congruent to \(H-\mu_j S\)) gives \(n_-(\mu_j)\ge j+1\), proving \(\lambda_j(H,S)<\mu_j\). Then
\(\theta_{\rm cl}(\beta)\ge\sum_{j=1}^{K-1}e^{-\lambda_j}\ge\sum_{j=1}^{K-1}e^{-\mu_j}\).
For rational \(\beta\)-tests, the exact rational lower bound \(e^{-y}\ge\sum_{n=0}^{101}(-y)^n/n!\) (odd truncation; integral-remainder sign) with rational \(X\ge\beta^{-1/3}\) gives \(\sum e^{-\mu_j X}>\delta_{\rm ub}\), proving failure for all \(\beta'\ge\beta\). No floating-point number enters any inequality certificate; floats only propose \(\mu_j\), which inertia verifies.

### 1.1 Certified table (\(\beta=1\), \(a=11/10\) unless noted)

| K | \(\lambda_1<\mu_1\) | \(B_K\ge\sum e^{-\mu_j}\) | \(B_K/\delta\ge\) | \(\Omega_{\rm allow}\ge\) |
|---:|---:|---:|---:|---:|
| 7 | 5.124586778 | \(3.283250\times10^{-2}\) | 268.95 | 5.5945 |
| 8 | 5.095142671 | \(3.374151\times10^{-2}\) | 276.39 | 5.6218 |
| 9 | 5.081600722 | \(3.465054\times10^{-2}\) | 283.84 | 5.6484 |
| 10 | 5.081600722 | \(3.555958\times10^{-2}\) | 291.29 | 5.6743 |
| 11 | 5.053802033 | \(3.682000\times10^{-2}\) | 301.61 | 5.7091 |
| 12 | 5.043668420 | \(3.808630\times10^{-2}\) | 311.98 | 5.7430 |
| 13 | 5.043668420 | \(3.935863\times10^{-2}\) | 322.41 | 5.7758 |
| 14 | 5.020593069 | \(4.013367\times10^{-2}\) | 328.75 | 5.7953 |
| 15 | 5.010045927 | \(4.090243\times10^{-2}\) | 335.05 | 5.8143 |
| 16 | 5.010045927 | \(4.189279\times10^{-2}\) | 343.16 | 5.8382 |
| 17 | 5.010045927 | \(4.288314\times10^{-2}\) | 351.28 | 5.8616 |
| 18 | 5.010045927 | \(4.344621\times10^{-2}\) | 355.89 | 5.8746 |
| 19 | 5.010045927 | \(4.420929\times10^{-2}\) | 362.14 | 5.8920 |
| 20 | 5.010045927 | \(4.522072\times10^{-2}\) | 370.43 | 5.9147 |
| 28 | 5.010045927 | \(5.309180\times10^{-2}\) | 434.90 | 6.0751 |
| 20, a=1.05 | 5.011338647 | \(4.525360\times10^{-2}\) | 370.69 | 5.9154 |
| 28, a=1 | 5.011561897 | \(5.249103\times10^{-2}\) | 429.98 | 6.0637 |

The first-gap bound \(E_1-E_0\le\lambda_1<5.0116< L=9.01085\) is certified for K≥15.

### 1.2 Shape-parameter optimization (`NUMERICAL` scans + certified points)

Grid scans \(a=0.60,\dots,1.80\) on K=28 give:
- **B at β=1 maximized near a=1.10** (a=1.05: 5.30372e-2, a=1.10: 5.30918e-2, a=1.15: 5.27062e-2).
- **Threshold \(\beta_c\) minimized near a=1.00** (numeric root from certified eigen approximations: \(a=1.00\to0.101254\), \(a=1.05\to0.101300\), \(a=1.10\to0.101368\); compare report's 0.10125 at a≈0.22·β^{2/3}; our exact scaling shows this is a=1 at β=1).
- For prefixes: K=10 optimum a=1.10 (numeric β_c=0.10934); K=15 a=1.05 (β_c=0.10603); K=20 a=1.05 (β_c=0.10446). Certified exact all-\(\beta\) checks are at 0.21 (K=10), 0.105 (K=20,a=1.05), 0.102 (K=28,a=1).

---

## 2. Constant-mode failure for all β≥0.21 (`PROVED` local chart; conditional compact)

The exact scaling identity (0.1) is a unitary equivalence on \(L^2(\mathbb R^9)\) (and on a Dirichlet box / smooth cutoff model). For any \(\beta_0>0\), the K=10 certificate at \(a_0=1.1\) gives, for all \(\beta\ge\beta_0\),
\[
\theta_{\rm cl}(\beta)\ \ge\ \sum_{j=1}^{9}e^{-\beta^{-1/3}\lambda_j(1;a_0)}
\ \ge\ \sum_{j=1}^{9}e^{-X_0\mu_j},\qquad X_0\ge\beta_0^{-1/3}.
\]
At \(\beta_0=0.21\) (\(X=2103/1250\)) the exact rational sum exceeds \(\delta_{\rm ub}\) by factor 8.2555. Hence **\((B^\circ)\) fails for every \(\beta\ge0.21\) in the local-chart constant-mode model**, independent of the old K=4 certificate at \(\beta=0.21\) and of the \(a\)-dependent threshold tables. Stronger exact certificates: K=20 \(a=1.05\) all \(\beta\ge0.105\) (1.0187 margin); K=28 \(a=1\) all \(\beta\ge0.102\) (1.0270 margin). At \(\beta\to\infty\) the scaled bound grows toward \(\log((K-1)/\delta)\); at \(\beta\downarrow0\) it expires (consistent with the known small-\(\beta\) lift window). The compact quotient transfer at \(\beta\in[0.102,0.21)\) is not proved here: it remains `PROOF SKETCH WITH GAPS`; at \(\beta\ge0.21\) report's cutoff tail budget (tail 0.0351, crude kinetic cost 0.2615 vs margin 2.39 at \(a=0.35,\beta=0.21\)) is inherited. Actual 4D SU(2) Wilson \((B^\circ)\), \(E\), \(S1_5\), and nonperturbative \(V_{\rm eff}^{(s)}\) remain **OPEN**.

---

## 3. V_nz chart oscillation versus K=4/K=7 allowance; extension question

- Ewald evaluation (`U1loop`, earlier working reports formula independently recoded; max table error \(4.3\times10^{-10}\)) gives \(U_{1\ell}(\tfrac12,\tfrac12,\tfrac12)=2.066494150942\), \(U_{1\ell}=0\), \(\Omega_{\rm crit}(1)=12.091537311\), \(\Omega_{\rm crit}^0(1)=9.837230643\).
- On the **fundamental period-\(\pi\) adjoint cell** \(d\in[-1/2,1/2]^3\): \(V_{nz}=U_{1\ell}-2\pi|d|\) has \(V_{nz}(0)=0\), \(V_{nz}(\text{corner})=2.066494150942-\sqrt3\pi=-3.374903941761\); \(9^3\) grid min at corner, max 0; chart oscillation \(3.3749039418\). Verify `PASS`.
- On the **doubled SU(2) chart** \(d\in[-1,1]^3\): \(U_{1\ell}(1,1,1)=0\) (periodicity), \(2\pi|d|=2\sqrt3\pi=10.882796185405\), so \(V_{nz}(1,1,1)=-10.882796185405\), range \([-10.882796,0]\). Thus the same expression has chart oscillation **10.882796** on the doubled chart. This is a `COUNTEREXAMPLE` to treating "the chart oscillation of V_nz" as a canonical invariant.
- **Resolution of the near-threshold comparison:** report F5 compared 3.374904 with 3.7281 (K=4) and 3.9682 (K=7); that comparison is on the correct fixed adjoint cell and the inequality direction is right, but the margin was small and the 9D extension was unproved. Our certified K=10-28 allowances 5.6743-6.0751 exceed both 3.374904 and even \(\sqrt3\pi=5.441398\), and also exceed the full one-loop oscillation 2.066494; the discrepancy with report §3.2's −10.88 is exactly the doubled-chart corner outside the fundamental adjoint cell. Consequently: (i) the old "V_nz near-threshold vs allowance" tension is resolved in favour of failure with a 1.68-1.80 margin in the corrected-cell chart; (ii) the doubled-chart 10.8828 is not a physical gauge-invariant one-loop oscillation; (iii) for a rigorous 9D \(SO(3)\)-invariant extension \(U\), the min-max theorem gives failure for every bounded \(U\) with \(\operatorname{osc}U<5.6743\) (K=10) / \(<6.0751\) (K=28), and no canonical extension with a larger oscillation is identified. The noncommuting-\(V\) nonzero-momentum potential remains `OPEN`.

---

## 4. Adjudications (report / report / report) and integration

| Item | Adjudication here | Label |
|---|---|---|
| report vs report on report factor 2 | **report/036/321 upheld:** fundamental adjoint Voronoi cell radius \(\sqrt3\pi/2\); corrected zero-point oscillation \(\sqrt3\pi=5.441398\); crossings 0.053345 (all) / 0.213381 (zero-flux); \(2\sqrt3\pi=10.882796\) and 0.462289/1.849156 are doubled-cell artifacts. Our V_nz fixed-cell 3.374904 vs doubled 10.882796 is the same factor-2 geometry. | `DISPUTE-ADJUDICATED`, `ERRATUM` |
| report F5 free-rotor roots | Correct \(0.0247291026/0.0989164105\); old \(0.0247289533/0.0989158134\) solve \(\theta=c\); verified ratio 4 and shift. No effect on our certificates (we never use them). | `ERRATUM` |
| report F3/F4/F1/F6 | Not used here; corrected constants \(\Omega_{\rm crit}=12.091537\), \(\Omega_{\rm crit}^0=9.837231\), \(\Omega_{1\ell}=2.066494151\), \(L=9.0108523\) confirmed. Factor-7 flux gap/FVC-vs-\(X\)/UCA unchanged. | `QUOTE` |
| report/09 variational bound vs corrected cell | report's K=7 variant and old \(\beta\ge0.21\) K=4 certificate remain valid local-chart statements; our K=10-28 certified Ritz + exact scaling tighten to \(\beta\ge0.102\) (local chart) and prove all \(\beta\ge0.21\) with exact rational arithmetic. Compact quotient remains `PROOF SKETCH WITH GAPS`. | `PROVED`, `PROVED-CONDITIONAL` |
| report external survey | No external 4D proof/gap input; one-box/purity statements (OpenAI Haldane Sep 24; Grover arXiv:2611.07400; rStation #4/#11; Shoal #8/#11; KITP 3/4; OpenAI `yang-mills-group/YM@319ecd5` Apache-2.0; Goldstein-Guevara 3D abelian Higgs Apache-2.0; Francescato 3D SU(2) Hexagon; Alpöge-Sussman cite-only no licence) are context/analogy only. No external estimate changes this slot's finite-dimensional theorem. | `QUOTE`/`FACT` from report, no math input |

**Credit note:** internal inputs are campaign reports (report `TORON_QUANTUM`, report/006/007/008/009/010/033/035/036/037/320/321/331/350); external credit follows report §7 exactly (Shoal issues #8/#11; OpenAI Oct package `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Alpöge-Sussman cite-only no licence; KITP statements; Grover arXiv:2611.07400; OpenAI Haldane; rStation unrefereed; Goldstein-Guevara / `balaban-lean` Apache-2.0; Francescato CC-BY-4.0; Clay). No unlicensed material copied.

---

## 5. Reproducibility and files

```sh
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log      # 32 PASS / 0 FAIL, exit 0
```
`checks.py` is pure Python 3 stdlib (`math`, `fractions`, `functools`, `itertools`), deterministic, reads no files. It contains: rational \(\delta\) brackets; Ewald one-loop table and \(V_{nz}\) chart/grid audit; integer Wishart moment recursion vs brute Wick; exact Ritz build and earlier working reports reproductions; exact scaling-law matrix check; exact rational Sylvester-inertia certification K=7-20 and K=28; exact rational all-\(\beta\) checks; adjudication arithmetic. Auxiliary scripts (`proto.py`, `progress.py`, `search_a.py`, `inv_progress.py`, `opt_a.py`, `cert_test.py`) and logs record the \(a\)-scans and invariant-basis comparisons.

**Open/blockers:** (i) actual 4D SU(2) Wilson \((B^\circ)/(B_{\rm tun})/E\), nonperturbative \(V_{\rm eff}^{(s)}\), and the 9D noncommuting extension of nonzero-momentum one-loop potentials are **OPEN**; (ii) compact-quotient cutoff control below \(\beta\approx0.21\) is `PROOF SKETCH WITH GAPS`; (iii) K=28 inertia is certified, K=84/210 remain `NUMERICAL` (report/350) and are not re-certified here; (iv) no external 4D gap progress was found by report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
