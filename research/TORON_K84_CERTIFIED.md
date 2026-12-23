# report - Certified K=84 Ritz bounds for the constant-mode toron Hamiltonian, all-β≥0.094 exclusion, and V_nz extension decision

**Slot:** report (Campaign C01, Computation/Certification 3) · **Wave:** report
**Labels:** `PROVED` (exact integer/rational algebra, exact congruence + inertia certificates in the stated reduced model), `PROVED-CONDITIONAL` (transfer under the principal-holonomy reduction), `NUMERICAL` (decimal logs/reproductions), `COUNTEREXAMPLE` (reduced constant-mode model only), `OPEN` (actual 4D SU(2) Wilson). **No actual 4D SU(2) Wilson theorem and no breakthrough claim is made is made.**

---

## 0. Verdict at a glance

1. **Certified Ritz K=84 (`PROVED`, exact rational certificate in the local constant-mode model).** For
   \[
   \widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\qquad W(V)=\sum_{i<j}|v_i\times v_j|^2=\tfrac12[(\operatorname{Tr}G)^2-\operatorname{Tr}G^2],
   \]
   with \(V\in\mathbb R^{3\times3}\), \(G=VV^T\), use the full physical SO(3)-invariant monomial space of total degree \(\le3\) in the six entries of \(G\) (K=C(6+3,3)=84), and trial functions \(P(G)e^{-a\operatorname{Tr}G}\) at rational \(a=21/20\), \(\beta=1\). Exact integer Wishart moments and exact integer generalized Ritz matrices (reproducing report's K=28 values \(3.276627,5.010046^{(5)}\), \(B/\delta=434.9\), \(\Omega=6.0751\)) are transformed by an exact dyadic congruence \(Q_{\rm int}\in M_{84}(\mathbb Z)\) (DQ=\(2^{30}\)). Exact Gershgorin inertia of \(H-\mu S\) at rational \(\mu\in\frac1{10^6}\mathbb Z\) brackets **all 84 eigenvalues** in 18 clusters (Table 1) and certifies
   \[
   B_{84}=\sum_{j=1}^{83}e^{-\lambda_j}\ \ge\ 6.984987311354\times10^{-2},\qquad
   \frac{B_{84}}{\delta}\ \ge\ 572.175236,\qquad \log\!\frac{B_{84}}{\delta}\ \ge\ 6.349445 .
   \]
   Thus the certified allowance \(\Omega_{\rm allow}(84,1)=\log(B_{84}/\delta)\) rises from report's K=28 value \(6.0751\) to **6.3494** (numerical K=84: \(6.35945\); K=210 numerical from report: \(6.5096\), not certified here). The certified first-excited gap is \(\lambda_1\in(4.819944,4.839945)\) (mult 5), far below \(L=\log(1/\delta)=9.010852\).

2. **All \(\beta\ge47/500=0.094\) (`PROVED` exact rational scaling certificate, local chart).** With \(V=\beta^{-1/3}X\), \(\widehat H_{\rm cl}(\beta)=\beta^{-1/3}\widehat H_{\rm cl}(1)\); the trial family \(P(G_X)e^{-a_1\operatorname{Tr}G_X}\) at \(\beta=1\) maps to \(a(\beta)=a_1\beta^{2/3}\) with \(\lambda_j(\beta)=\beta^{-1/3}\lambda_j(1)\). Using the certified K=84 upper bounds \(\mu_j\) at \(\beta=1\) and exact rational alternating-Taylor lower bounds, \(B_{84}(\beta)/\delta>1\) is certified for every \(\beta\ge\beta_0\) at
   \[
   \beta_0=1/10:\ 1.38041;\quad 0.099:\ 1.33172;\quad 0.098:\ 1.28413;\quad 0.097:\ 1.23764;\quad
   0.096:\ 1.19224;\quad 0.095:\ 1.14791;\quad \mathbf{47/500=0.094:\ 1.10466}.
   \]
   Hence \(\widehat H_{\rm cl}\) alone violates the reduced \((B^\circ)\) criterion (\(B_K>\delta\)) for **every \(\beta\ge0.094\)**, improving the certified local-chart threshold from report's K=28 value \(0.102\). At \(\beta=1\) the margin is \(572\,\delta\). The compact-quotient cutoff at \(\beta\in[0.094,0.25)\) remains the inherited `PROOF SKETCH WITH GAPS`; at \(\beta\ge0.25\) the report compact-domain certificate is inherited.

3. **\(V_{nz}\) and SO(3) extensions decided at \(\beta=1\) (`PROVED` min-max + certified allowance).** For every bounded SO(3)-invariant added potential \(U\) on the constant-mode chart with dimensionless oscillation \(\Omega=\sup U-\inf U\),
   \[
   \theta(\widehat H_{\rm cl}+U)\ge e^{-\Omega}B_{84}>\delta\quad\text{whenever}\quad \Omega<6.349445.
   \]
   On the period-\(\pi\) adjoint/Weyl cell, the single-valued minimal-oscillation extension is the radial clipping
   \[
   \widetilde V_{nz}(V)=V_{nz}\!\left(\frac{\operatorname{clip}(|v_1|)}{2\pi},\frac{\operatorname{clip}(|v_2|)}{2\pi},\frac{\operatorname{clip}(|v_3|)}{2\pi}\right),\qquad
   V_{nz}(d)=U_{1\ell}(d)-2\pi\operatorname{dist}(d,\mathbb Z^3),
   \]
   with \(\operatorname{osc}(\widetilde V_{nz})=\pi\sqrt3-\Omega_{1\ell}=3.374903942\ldots\) (minimum over all admissible extensions). Since \(3.374904<6.349445\) (margin \(2.97454\) in \(\Omega\), factor \(e^{2.97454}>19.5\) in trace), **the canonical clipping extension, the periodic one-loop potential \(U_{1\ell}\) (osc \(2.066494\)), and every SO(3)-invariant extension with oscillation \(<6.349445\) fail to lift \((B^\circ)\) at \(\beta=1\)**. The doubled-chart \(10.882796\) is a non-single-valued chart artifact and is not an admissible extension oscillation. Extensions with oscillation \(\ge6.349445\), and the actual noncommuting-link one-loop determinant, remain `OPEN`.

4. **Chart gluing / compact quotient audit (`PROVED` for the reduced local chart; `OPEN` for actual Wilson).** The exact congruence certificate operates on \(\mathbb R^9/SO(3)\) in the flat chart with Gaussian trial functions; the compact quotient \(SU(2)^3/\text{conj}\) gluing requires a smooth cutoff around \(|v_i|\le\pi\). The period-\(\pi\) adjoint cell, Weyl identification \(d\sim-d\), and centre periodicity \(d\sim d+\mathbb Z^3\) are mutually consistent only with \(\operatorname{dist}(d,\mathbb Z^3)\); no chart-independent canonical SO(3) extension of \(V_{nz}\) exists beyond the min-oscillation choice, and our allowance covers every extension below \(6.349445\).

5. **Scope.** All new results are certified reduced constant-mode/holonomy-model statements. Transfer to actual 4D SU(2) Wilson is `PROVED-CONDITIONAL` on the standard principal-holonomy constant-mode reduction (with `PROOF SKETCH WITH GAPS` for full Wilson); actual nonperturbative \(V_{\rm eff}^{(s)}\), \((B^\circ)\), \((B_{\rm tun})\), \(E\), \(P\) remain **OPEN**. No external result supplies a 4D weak-coupling input.

---

## 1. Exact integer moment and Ritz construction (`PROVED` algebra)

For \(V\) with i.i.d. \(N(0,\sigma^2)\) entries, \(G=VV^T\) is real Wishart \(W_3(3,\sigma^2 I)\). Integer moments \(M(m)=\mathbb E_{\sigma^2=1}[\prod_v G_v^{m_v}]\) are computed by the exact column-assignment/Stein recursion (`full_ritz.py`, pure stdlib): for \(G_{ij}\) with \(i\ne j\), \(M=\sum_{l=1}^3\sum\) Stein terms, and for \(i=j\), \(3M(X)+\dots\); it agrees with brute-force \(V\)-Wick pairings on all tested monomials and with earlier working reports's exact engines. For rational \(a=p/q\) (q even), \(\beta=r/s\), the exact integer matrices \(S_{\rm int},H_{\rm int}\) and positive denominators \(D_S=(4p)^{D_{\max}}\), \(D_H=q^2(4p)^{D_{\max}}\) (β=1) satisfy \(S=S_{\rm int}/D_S\), \(H=H_{\rm int}/D_H\) with
\[
S_{ij}=\mathbb E[P_iP_j],\quad
T_{ij}=\mathbb E\!\left[4\operatorname{Tr}(M_iGM_j)\right]\ (M_i=S_{\partial P_i}-aP_iI),\quad
\operatorname{Pot}_{ij}=\mathbb E[P_iP_jW],
\quad H=\frac{T}{4\beta}+\beta\operatorname{Pot}.
\]
Basis: all 84 monomials of degree \(\le3\) in the six entries of \(G\), ordered by degree; K=84=C(6+3,3). The space is a subspace of SO(3)-invariant functions (functions of \(G\); odd pseudoscalar \(|V|=\det V\) states are omitted, so adding them only strengthens the lower bound). Reproduction check at K=28, a=11/10, β=1: eigenvalues \(3.276627,5.010046^{(5)},\ldots\), \(B/\delta=434.9\), \(\Omega=6.0751\), matching report exactly.

## 2. Certified congruence and Gershgorin inertia (`PROVED` finite exact certificate)

Files `save84.py`, `cert84.py`, `verify84.py`; logs `verify84.log` (authoritative, complete run) and `certify84.log`.

- Build exact \(S_{\rm int},H_{\rm int}\) at \(a=21/20,\beta=1\) (DS,DH positive integers); K=84.
- Float generalized eigen-decomposition of \(S^{-1/2}HS^{-1/2}\) by cyclic Jacobi with vectors (off-diagonal residual converged to \(4.4\times10^{-18}\)) gives \(Q_{\rm float}\) with \(Q_{\rm float}^T S Q_{\rm float}\approx I\), \(Q_{\rm float}^T H Q_{\rm float}\approx\) diag; round to dyadic integer \(Q_{\rm int}=\operatorname{round}(2^{30}Q_{\rm float})\).
- Exact congruence \(HC=Q_{\rm int}^T H_{\rm int}Q_{\rm int}\), \(SC=Q_{\rm int}^T S_{\rm int}Q_{\rm int}\) (integer arithmetic). Certified \(SC\succ0\) by Gershgorin diagonal dominance: every \(SC_{ii}-\sum_{j\ne i}|SC_{ij}|>0\) (minimum diagonal/radius ratio \(2.574\times10^7\)), hence \(Q_{\rm int}\) is invertible and Sylvester inertia is preserved. Also \(HC\succ0\) (`neg_count(0): (0,84)`).
- For rational \(\mu=n/10^6\), form \(M=10^6D_SH_{C}-nD_HS_{C}\). If every Gershgorin disk \([M_{ii}-r_i,M_{ii}+r_i]\), \(r_i=\sum_{j\ne i}|M_{ij}|\), excludes 0, then \(M\) has exactly \(\#\{M_{ii}<0\}\) negative eigenvalues (homotopy \(D+tE\) from diagonal). All 84 disks exclude 0 at every test \(\mu\) used; no floating point enters any sign decision.

**Table 1. Certified spectral intervals at \(a=21/20,\beta=1\) (K=84; cluster multiplicities).**

| cluster indices | multiplicity | certified interval for all eigenvalues in cluster |
|---|---:|---|
| 0 | 1 | \((3.264510,\ 3.284511)\) |
| 1-5 | 5 | \((4.819944,\ 4.839945)\) |
| 6 | 1 | \((5.247011,\ 5.267012)\) |
| 7-15 | 9 | \((6.581267,\ 6.601268)\) |
| 16-20 | 5 | \((6.811546,\ 6.831547)\) |
| 21 | 1 | \((7.016759,\ 7.036760)\) |
| 22-26 | 5 | \((7.941735,\ 7.961736)\) |
| 27 | 1 | \((8.018115,\ 8.038116)\) |
| 28-40 | 13 | \((8.563724,\ 8.583725)\) |
| 41-49 | 9 | \((8.984187,\ 9.004188)\) |
| 50-54 | 5 | \((9.172831,\ 9.192832)\) |
| 55 | 1 | \((9.528192,\ 9.548193)\) |
| 56-62 | 7 | \((10.264404,\ 10.284405)\) |
| 63-67 | 5 | \((10.903660,\ 10.923661)\) |
| 68-76 | 9 | \((11.229914,\ 11.249915)\) |
| 77 | 1 | \((12.189099,\ 12.209100)\) |
| 78-82 | 5 | \((12.748049,\ 12.768050)\) |
| 83 | 1 | \((14.248482,\ 14.268483)\) |

All intervals are exact rational-endpoint consequences of Gershgorin inertia counts (logged in `verify84.log`); multiplicities \(1,5,9,13\) reflect the spin decomposition of the G-degree≤3 SO(3)-invariant space.

**Certified trace lower bound.** Summing \(e^{-\mu}\) at the upper cluster endpoints with multiplicity, using exact rational alternating-Taylor lower bounds \(e^{-y}\ge\sum_{k=0}^{121}(-y)^k/k!\) (odd 121; integral remainder nonnegative) and the exact rational bracket for \(\delta=e^{1/8192}-1\) (`delta_lb < delta < delta_ub`, width \(<10^{-15}\)):
\[
B_{84}\ge 6.984987311354\times10^{-2},\qquad B_{84}/\delta_{\rm ub}\ge 572.175236,\qquad
\log(B_{84}/\delta_{\rm ub})\ge 6.349445.
\]
Exact comparisons certified in `verify84.log`: \(B_{84}>500\delta_{\rm ub}\), \(B_{84}>570\delta_{\rm ub}\), and ratio \(>e^{6.3}=544.572\).

## 3. All-β scaling certificate (`PROVED` local chart)

\(\widehat H_{\rm cl}(\beta)=-(4\beta)^{-1}\Delta_V+\beta W(V)\) with homogeneous \(W(cV)=c^4W(V)\) satisfies, under \(V=\beta^{-1/3}X\),
\[
\widehat H_{\rm cl}(\beta)=\beta^{-1/3}\left[-\tfrac14\Delta_X+W(X)\right]
=\beta^{-1/3}\widehat H_{\rm cl}(1),\qquad
\lambda_j(\beta;a_1\beta^{2/3})=\beta^{-1/3}\lambda_j(1;a_1).
\]
The scaling preserves the Gaussian trial family exactly. Let \(\mu_j\) be the certified upper endpoints from Table 1. For any rational \(\beta_0>0\), let \(X_0\in\mathbb Q\), \(X_0\ge\beta_0^{-1/3}\); then for every \(\beta\ge\beta_0\), \(\lambda_j(\beta)\le X_0\mu_j\) (since \(\lambda_j(\beta)=\beta^{-1/3}\lambda_j(1)\le\beta_0^{-1/3}\mu_j\le X_0\mu_j\); monotonicity in \(\beta\) follows). Exact Taylor lower bounds at \(X_0\mu_j\) give the ratios in §0.2, all \(>1\) down to \(\beta_0=47/500=0.094\), certifying failure of the reduced constant-mode \((B^\circ)\) criterion for every \(\beta\ge0.094\) (and in particular all \(\beta\ge0.21\)).

## 4. SO(3) extension of \(V_{nz}\), chart gluing, and consumer implications

- **Minimal extension (`PROVED` structure; oscillation values from prior Ewald/one-loop results).** On the period-\(\pi\) adjoint cell, \(V_{nz}(d)=U_{1\ell}(d)-2\pi\operatorname{dist}(d,\mathbb Z^3)\) has \(\operatorname{osc}=\pi\sqrt3-\Omega_{1\ell}=3.374903942\ldots\); \(\widetilde V_{nz}\) above is SO(3)-invariant, bounded, agrees with \(V_{nz}\) on commuting triples, and attains exactly that oscillation. Any extension agreeing on commuting triples has oscillation \(\ge3.374904\).
- **Decision at β=1.** Since the certified allowance is \(6.349445>3.374904\) (and even \(> \pi\sqrt3=5.441398\) and \(>2.066494\)), min-max gives failure of \((B^\circ)\) at \(\beta=1\) with the minimal extension and with every SO(3)-invariant bounded potential of oscillation \(<6.349445\). In particular the entire \(V_{nz}\) chart-minimum interpretation is settled on the failure side; no tuning of \(a\) or extension below \(6.349445\) can rescue a lift.
- **What remains open.** Non-commuting-link one-loop determinants / nonperturbative potentials with oscillation \(\ge6.349445\) (actual Wilson), and compact-quotient cutoff for \(\beta\in[0.094,0.25)\). Actual 4D SU(2) Wilson \((B^\circ)/(B_{\rm tun})/E\) remains `OPEN`.
- **Consumer bridge.** Replaces K=28 (allowance 6.0751, β≥0.102) and K=34 (allowance 4.377) reduced-model inputs for C01/C03/C05: any bounded invariant added potential must now have oscillation \(\ge6.349445\) at \(\beta=1\); the reduced pure constant-mode lift window is \(\beta<0.094\) (local chart). No change to the actual-Wilson `OPEN` status.

## 5. Reproducibility and files

Pure Python 3 stdlib (`math`, `fractions`, `pickle`, `itertools`, `functools`); no external downloads or unverified inputs.
- `full_ritz.py` - exact integer Wishart moment and Ritz matrix builder (K=28/84/210, even and odd).
- `eig_test.py` - Cholesky + Householder/QL eigensolver and K=28 reproduction.
- `save84.py` - builds/saves `k84_mats.pkl` (K=84, a=21/20, β=1; spectrum).
- `cert84.py` - cyclic Jacobi with vectors, dyadic rounding, exact integer congruence `k84_cong.pkl`; log `certify84.log`.
- `verify84.py` - Gershgorin inertia brackets, exact rational trace bound, all-β certificates; log `verify84.log` (complete run, `done time 371.17 s`).
Run: `python3 save84.py && python3 cert84.py && python3 verify84.py`.

**Labels summary.** `PROVED` - exact integer moment identities, exact integer congruence + Gershgorin inertia certificates of Table 1, certified \(B_{84}\) ratio \(572.175236\) and \(\Omega_{\rm allow}\ge6.349445\), exact scaling certificate for all \(\beta\ge47/500\), min-max exclusion for all bounded SO(3)-invariant potentials with oscillation \(<6.349445\) including the canonical \(V_{nz}\) clipping extension (in the stated reduced constant-mode model). `PROVED-CONDITIONAL` - transfer to actual principal SU(2) Wilson under the constant-mode holonomy reduction. `NUMERICAL` - decimal logs, K=210 values quoted as context. `COUNTEREXAMPLE` (reduced model) - constant-mode toron sector violates \((B^\circ)\) for all \(\beta\ge0.094\); canonical \(V_{nz}\) cannot lift at \(\beta=1\). `OPEN` - actual 4D SU(2) Wilson \((B^\circ),(B_{\rm tun}),E,P\), nonperturbative \(V_{\rm eff}^{(s)}\), noncommuting-link one-loop determinants with oscillation \(\ge6.349445\), compact cutoff \(\beta\in[0.094,0.25)\). **Clay problem: OPEN.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
