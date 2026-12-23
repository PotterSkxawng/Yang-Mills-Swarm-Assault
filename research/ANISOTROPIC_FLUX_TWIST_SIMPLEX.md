# report - Anisotropic flux/twist simplex theorem, free-rotor ordering, and certified 3+1D Z₂ transfer tables

**Role:** C04 E3 (Computation/Certification 3) · **Wave:** report · **Slot:** report
**Labels:** `PROVED` = exact algebra/proof here; `CERTIFIED` = exact rational matrices + exact Collatz-Wielandt brackets + 60-digit Decimal log brackets; `TOY` = finite 3+1D Z₂ gauge model; `OPEN` = actual 4D SU(2) Wilson principal-box data.

---

## 0. Verdict at a glance

1. **`PROVED` - Complete anisotropic Walsh-simplex theorem for finite-*N* actual 4D SU(2) Wilson on every rectangular torus (no cubic symmetry assumed).** The eight flux probabilities form the cut simplex \(p_e\ge0,\ \sum_e p_e=1,\ p_0\ge p_{\min}=(1+A_0)/(1+\delta)\) under \(z\le A_0\) and \(X_N\le c\). For any set \(S\subseteq\mathbb F_2^3\setminus\{0\}\) of twist masks constrained by \(d_k:=1-r_k\le\varepsilon\), the sharp flux budget is \(1-p_0\le K_S\varepsilon\), with \(K_S=\frac12\min\{\sum_{k\in S}y_k: y_k\ge0,\ \sum_{k\in S:k\cdot e=1}y_k\ge1\ \forall e\ne0\}\). All 127 nonempty subsets split into **9 \(\mathrm{GL}(3,2)\)-orbits** with exact \(K_S\in\{\infty,3/2,5/4,1,7/8\}\) (table §1). Consequently:
   - **two twists never suffice on any shape** (`K=∞`: a common-kernel flux sector is invisible);
   - **three coplanar twists also fail** (`|S|=3`, line orbit, `K=∞`); only three independent masks span;
   - anisotropy removes the cubic factor-3 flux-vacuum splitting: on a generic rectangular box the sharp unconditional bound is \(Z_e/Z_0\le(\delta-A_0)/(1+A_0)\) for each \(e\ne0\) (attained by a single-sector flux kernel), whereas cubic \(S_3\) isospectrality sharpens non-singlet orbits to \(\delta/3\).
   The cubic table of earlier working reports is recovered as three special orbits (`K=3/2,5/4,1,7/8`).

2. **`PROVED` - Anisotropic free-toron rotor ordering is shape-independent.** For the Weyl-orbit rotor with arbitrary \(x=(x_1,x_2,x_3)>0\), the exact sector traces are
   \(Z_0=\frac12(\prod_j\theta_3(4x_j)+1)\), \(Z_e=\frac12\prod_j S_j(e_j;x_j)\) (\(e\ne0\)), \(S(0)=\theta_3(4x)\), \(S(1)=\theta_3(x)-\theta_3(4x)\). Then for **all** shapes and all \(x_j>0\):
   (i) \(Z_0(x)>Z_e(x)\) strictly for every \(e\ne0\) (`p0>p_e` always; zero-flux is the unique trace-leading sector);
   (ii) among nonzero sectors the unique maximum is a single-flux sector \(e_j\) with largest \(g_j=S(1;x_j)/S(0;x_j)\) (ties only at equal coordinates), and no multi-flux sector can dominate;
   (iii) twisted ratios are strictly ordered by support inclusion: \(r_k>r_{k'}\) whenever \(\operatorname{supp}k\subsetneq\operatorname{supp}k'\). Hence \(r_{(1,1,1)}\) is always the smallest of the seven twisted ratios on every anisotropic shape.
   Certified rotor table at \(\beta_{\mathrm{eff}}=1\) for the four FVC tori \(T_0,T_1,T_2,T_3\) (§2).

3. **`CERTIFIED` (`TOY`) - Exact rational 3+1D Z₂ anisotropic transfer tables and finite-time flux-vacuum switching.** For spatial tori \(2\times1\times1\) and \(3\times1\times1\) at rational \(u=\tanh(\beta/2)\in\{1/10,1/5,1/2\}\), we build integer-scaled transfer blocks exactly, bracket every Perron root by exact rational Collatz-Wielandt inequalities, and compute \(\operatorname{Tr}T^n\) and all sector/twist data exactly for \(n=1,2,4,8,64\) (resp. \(1,2,4\)). All Fourier identities hold **exactly** in \(\mathbb Q\). For every tested shape/coupling the zero-flux Perron root strictly dominates all seven flux blocks (certified positive gap), **yet at finite time the trace is flux-dominated**: e.g. \(2\times1\times1,\ u=1/5\): \(p_0(1)=0.312319<1/2\) while \(p_0(8)=0.967547>1/2\); \(u=1/2\): \(p_0(1)=0.156226\), \(p_0(64)=0.696616\). This is a genuine time-dependent flux-vacuum switching window invisible to Perron-only data, with exact twist ratios showing strong anisotropy (e.g. \(r_{100}\gg r_{111}\)). All values are finite Z₂-gauge toy results, not 4D SU(2) Wilson.

4. **Status of actual 4D SU(2) Wilson:** `OPEN`. The simplex/LP theorem holds at every finite \(N\), every \(\beta\), every rectangular shape, but supplies no unconditional numerical twist/flux bound along the principal tuning; the Z₂/rotor computations are certified testbeds only.

---

## 1. Anisotropic Walsh-simplex theorem (`PROVED`)

### 1.1 Setup and exact simplex

On any finite rectangular spatial torus let \(Z_e=\operatorname{Tr}(\Pi_e R_{N,s}^{T_N})\ge0\), \(Z=\sum_eZ_e\), \(p_e=Z_e/Z\), \(z=Z_0-1\), \(r_k=\sum_e(-1)^{k\cdot e}p_e\). Then \(Z=(1+z)/p_0\), \(X_N=\log Z\), and for any \(A_0\in[0,\delta]\) with \(z\le A_0\):
\[
X_N\le c=\tfrac1{8192}
\iff p_0\ge p_{\min}:=\frac{1+A_0}{1+\delta}
\iff 1-p_0\le p_{\mathrm{allow}}:=\frac{\delta-A_0}{1+\delta},
\quad \delta=e^c-1.
\tag{1.1}
\]
The feasible flux vectors form the simplex \(\{p\ge0,\sum p=1,p_0\ge p_{\min}\}\), with 8 vertices: \(p=\delta_{e_0}\) and \(p=p_{\min}\delta_{e_0}+(1-p_{\min})\delta_e\) (\(e\ne0\)). Every linear functional of \((p_e)\) (hence every twist ratio, flux ratio, or subset bound) attains its sharp minimum/maximum at a vertex. This is the complete anisotropic replacement for cubic orbit LP.

### 1.2 Sharp twist-subset budget via fractional cover

For \(d_k:=1-r_k=2\sum_{e:k\cdot e=1}p_e\) and a nonempty set \(S\subseteq\mathbb F_2^3\setminus\{0\}\) of twist masks, impose \(d_k\le\varepsilon\) for all \(k\in S\). Then
\[
1-p_0\le K_S\varepsilon,\qquad
K_S=\frac12\min\Bigl\{\sum_{k\in S}y_k:\ y_k\ge0,\ \sum_{k\in S:\,k\cdot e=1}y_k\ge1\ \ \forall e\in\mathbb F_2^3\setminus\{0\}\Bigr\}.
\tag{1.2}
\]
If \(\operatorname{span}S\ne\mathbb F_2^3\), some \(e\ne0\) is orthogonal to all of \(S\); putting flux on that sector gives \(d_k=0\) with \(1-p_0\) arbitrary, so \(K_S=\infty\) (no total-flux/twist implication). If \(S\) spans, (1.2) is finite and exact by LP duality (`PROVED`; exact rational vertex enumeration in `checks.py`).

**Exact \(\mathrm{GL}(3,2)\)-orbit table (`PROVED`).** \(\mathrm{GL}(3,2)\) has order 168 and partition of the 127 nonempty subsets into 9 orbits (verified by enumeration in `checks.py`):

| \(|S|\) | orbit size | representative \(S\) | spanning? | \(K_S\) |
|---:|---:|---|---|---|
| 1 | 7 | \(\{1\}\) | no | \(\infty\) |
| 2 | 21 | \(\{1,2\}\) | no | \(\infty\) |
| 3 | 7 | \(\{1,2,3\}\) (line) | no | \(\infty\) |
| 3 | 28 | \(\{1,2,4\}\) (independent) | yes | \(3/2\) |
| 4 | 28 | \(\{1,2,3,4\}\) (comp. independent) | yes | \(5/4\) |
| 4 | 7 | \(\{2,3,4,5\}\) (comp. line) | yes | \(1\) |
| 5 | 21 | \(\{1,2,3,4,5\}\) | yes | \(1\) |
| 6 | 7 | \(\{1,2,3,4,5,6\}\) | yes | \(1\) |
| 7 | 1 | all seven | yes | \(7/8\) |

(Here masks \(1,2,4\) are the three axial twists; mask \(3=1+2\), etc.) Sharp sufficient threshold for any spanning \(S\):
\[
d_k\le\varepsilon_S(A_0):=\frac{\delta-A_0}{K_S(1+\delta)}\ \ \forall k\in S
\ \Longrightarrow\ r_k\ge1-\frac{\delta-A_0}{K_S(1+\delta)}\ \ \forall k\in S
\ \Longrightarrow\ X_N\le c.
\tag{1.3}
\]
At \(A_0=0\): single spanning triple \(r_k\ge1-\frac{2}{3}\frac{\delta}{1+\delta}=0.999837249517\); independent 4-set \(r\ge1-\frac{4}{5}\frac{\delta}{1+\delta}=0.999902349710\); all seven \(r\ge r_{\rm all}=(7-\delta)/(7(1+\delta))=0.999860499586\); single twist necessary \(r_k\ge r_{\min}=(1-\delta)/(1+\delta)=0.999755874276\) (from vertex \(p_0=p_{\min}\), all flux in one odd sector). Sharpness is in the positive centre-graded class: block-diagonal positive sector kernels realize every simplex vertex, and strict positivity is obtained by \(\eta\)-perturbation.

### 1.3 Anisotropy removes the cubic factor-3 flux-vacuum splitting

Without \(S_3\) isospectrality, (1.1) gives only, for each single \(e\ne0\),
\[
\frac{Z_e}{Z_0}=\frac{p_e}{p_0}\le\frac{\delta-A_0}{1+A_0},\qquad
-\log\frac{Z_e}{Z_0}\ge\log\frac{1+A_0}{\delta-A_0}\ \ (\ge L=9.0108523115\ \text{at }A_0=0).
\tag{1.4}
\]
The bound is sharp at the vertex \(p_e=p_{\rm allow}\). On a cubic box all three weight-1/weight-2 sectors share the same trace, yielding the stronger \(\delta/3\) and \(L+\log3\) of report; on a generic rectangular torus no such factor exists. This is the quantitative sense in which anisotropy weakens sector budgets: the cubic guarantee on non-singlet orbits is a symmetry artifact, while the shape-independent guarantees are (1.3)-(1.4). Also, pairs of twists and coplanar triples are provably blind (`K=∞`), extending the earlier working reports "one or two twists never suffice" statement to the anisotropy class.

---

## 2. Free-toron rotor on anisotropic tori (`PROVED` ordering + certified table)

With \(x_j=T L_j^2/(2\beta_{\rm eff}V)\) and Weyl-orbit labels, the reduced rotor traces (earlier working reports) are
\[
Z_0=\tfrac12\Bigl(\prod_j\theta_3(4x_j)+1\Bigr),\qquad
Z_e=\tfrac12\prod_j S_j(e_j;x_j)\ \ (e\ne0),\qquad
S_j(0;x)=\theta_3(4x),\ \ S_j(1;x)=\theta_3(x)-\theta_3(4x).
\tag{2.1}
\]
Put \(g_j:=S_j(1;x_j)/S_j(0;x_j)\in(0,1)\). Then \(Z_e=\frac12\Theta\prod_{j\in e}g_j\) with \(\Theta=\prod_j\theta_3(4x_j)>1\), while \(Z_0=\frac12(\Theta+1)>\frac12\Theta>Z_e\) for every \(e\ne0\). This proves (i). Since \(0<g_j<1\), \(\prod_{j\in e}g_j\) is strictly maximized over nonempty subsets by a single coordinate with largest \(g_j\), and strictly ordered by subset inclusion: this proves (ii) for traces. Twisted ratios are the Walsh transform \(r_k=\sum_e(-1)^{k\cdot e}p_e\); equivalently \(r_k=[1+\prod_j\Theta_{k_j}(x_j)]/[1+\prod_j\theta_3(x_j)]\) with \(\Theta_0=\theta_3(x_j)\) and \(\Theta_1=\theta_4(x_j)<\Theta_0\). Increasing the support of \(k\) replaces a factor \(\theta_3(x_j)\) in the numerator by the strictly smaller positive \(\theta_4(x_j)\) while leaving the denominator fixed; hence \(r_k\) strictly decreases under support inclusion. This proves (iii) for all shapes.

Certified values at \(\beta_{\rm eff}=1\) (`checks.log` §2; exact double-precision theta sums; identities verified to \(2.2\times10^{-16}\)):

| torus | \(x=(x_1,x_2,x_3)\) | \(X_{\rm rot}\) | \(p_0\) | \(p_{100}\) | \(p_{111}\) | \(r_{100}\) | \(r_{111}\) | \(4\min x\) | \(\min x\) |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| \(T_0\) | \((\frac12,\frac12,\frac12)\) | 2.125228 | 0.182385 | 0.119203 | 0.112538 | 0.073228 | 0.059706 | 2.000 | 0.500 |
| \(T_1\) | \((1,\frac14,\frac14)\) | 2.454259 | 0.182910 | 0.099362 | 0.099321 | 0.205270 | 0.042963 | 1.000 | 0.250 |
| \(T_2\) | \((\frac12,\frac12,\frac18)\) | 2.788069 | 0.155434 | 0.121129 | 0.117694 | 0.044711 | 0.030770 | 0.500 | 0.125 |
| \(T_3\) | \((\frac14,\frac14,\frac14)\) | 3.125589 | 0.144249 | 0.122268 | 0.122218 | 0.022057 | 0.021956 | 1.000 | 0.250 |

Thus zero-flux trace is always largest (`p0≈0.14-0.18` at weak coupling where all eight sectors approach equiprobability) and \(r_{111}\) is always the smallest twist, on every anisotropic shape; the naive "flux-vacuum switching" of the rotor can only occur in which single-flux sector is lightest (determined by \(g_j\)) and in finite-time competition, never in the stationary trace ordering.

---

## 3. Certified exact rational 3+1D Z₂ anisotropic transfer matrices (`CERTIFIED`, `TOY`)

### 3.1 Method

For spatial torus \(L_x\times L_y\times L_z\) and \(u=\tanh(\beta/2)=p/q\in\mathbb Q\), we rescale the report transfer construction by its common positive factor; the blocks become **integer matrices** \(M_h\) with
\[
M_{h,ij}=\sum_{c_k\in h} d( c_i\oplus c_k)\,k(c_k)\,d(c_k\oplus c_j),
\]
where \(d\) is the exact face-expansion numerator and \(k(c)=(2pq)^{|c|}(p^2+q^2)^{E-|c|}\) (`engine_z2.py`). Positive scalar rescaling cancels in normalized traces and ratios. Every Perron root is bracketed by exact rational Collatz-Wielandt inequalities
\(\min_i(Mv)_i/v_i\le\lambda_{\max}(M)\le\max_i(Mv)_i/v_i\) for a positive integer vector \(v\). Sector traces \(\operatorname{Tr}M_h^n\) are exact integers; all \(p_e(n),r_k(n)\) are exact rationals; \(X(n)=\log(\operatorname{Tr}M^n/\lambda_{\max}^n)\) is bracketed with 60-digit Decimal logarithms from the rational λ bracket. No floating-point eigen-solver or interval heuristic is used in the certificates.

### 3.2 Certified table (exact rationals stored in `checks.log`; samples)

| shape | \(u\) | \(n\) | \(p_0(n)\) | certified \(X(n)\) interval | \(r_{100}(n)\) | \(r_{111}(n)\) | Perron dominance |
|---|---:|---:|---:|---|---:|---:|---|
| \(2\times1\times1\) | 1/10 | 1 | 0.504485 | \([0.7493948646,0.7493948649]\) | 0.924535 | 0.185662 | certified |
| \(2\times1\times1\) | 1/10 | 8 | 0.999940 | \([5.9811\times10^{-5},5.9813\times10^{-5}]\) | \(1.000000\) | 0.999880 | certified |
| \(2\times1\times1\) | 1/5 | 1 | 0.312319 | \([1.3007980219,1.3007980221]\) | 0.742268 | 0.028962 | certified |
| \(2\times1\times1\) | 1/5 | 2 | 0.520424 | \([0.6631494193,0.6631494197]\) | 0.957171 | 0.201228 | certified |
| \(2\times1\times1\) | 1/5 | 8 | 0.967547 | \([0.0329911669,0.0329911685]\) | \(0.9999995\) | 0.935630 | certified |
| \(2\times1\times1\) | 1/2 | 1 | 0.156226 | \([1.8797870588,1.8797870588]\) | 0.219512 | \(3.3457\times10^{-5}\) | certified |
| \(2\times1\times1\) | 1/2 | 8 | 0.294665 | \([1.2219173968,1.2219173971]\) | 0.945246 | 0.009611 | certified |
| \(2\times1\times1\) | 1/2 | 64 | 0.696616 | \([0.3615211308,0.3615211330]\) | \(1.000000\) | 0.447923 | certified |
| \(3\times1\times1\) | 1/10 | 1 | 0.419235 | \([1.0780664897,1.0780664917]\) | 0.984590 | 0.088604 | certified |
| \(3\times1\times1\) | 1/5 | 1 | 0.279898 | \([1.7554313035,1.7554313038]\) | 0.892334 | 0.006878 | certified |
| \(3\times1\times1\) | 1/5 | 4 | 0.647898 | \([0.4349333775,0.4349333787]\) | \(0.999979\) | 0.371910 | certified |
| \(3\times1\times1\) | 1/2 | 1 | 0.165798 | \([1.8685787993,1.8685787994]\) | 0.322751 | \(6.07\times10^{-7}\) | certified |

All 24 shape/coupling/n rows have exact Walsh inversion and exact identity \(q=8/\sum_k r_k-1=(1-p_0)/p_0\); all blocks are exactly symmetric; Perron dominance is certified with explicit positive rational margins (e.g. \(2\times1\times1,u=1/2\): \(\lambda_0\in[5590175982.59,5590175982.78]>5450549251.68\ge\lambda_1\)).

### 3.3 Finite-time flux-vacuum switching

Perron dominance proves \(p_0(n)\to1\) as \(n\to\infty\) (vacuum after the infinite-time limit), but the approach can be non-monotone and extremely slow because the flux block roots sit within \(O(10^{-3})\) of the vacuum root. At \(u=1/5\), \(2\times1\times1\), \(p_0(1)=0.312<1/2\) (flux-dominated trace) and \(p_0(8)=0.968>1/2\) (returned to vacuum). At \(u=1/2\), \(p_0(1)=0.156\), \(p_0(8)=0.295\), \(p_0(64)=0.697\): a long-lived flux-dominated window even though the infinite-time vacuum is strictly zero-flux. Anisotropy controls which flux sectors dominate: \(r_{100}\) is much larger than \(r_{111}\), and spatial asymmetry splits the six non-axial twist ratios (e.g. \(3\times1\times1,u=1/5,n=1\): \(r_{100}=0.8923\), \(r_{010}=r_{001}\approx0.0878\), \(r_{110}=r_{101}\approx0.0878\), \(r_{111}=0.00688\)), matching the qualitative anisotropy seen in report's floating-point \(2\times2\times1\) table with independent exact arithmetic.

---

## 4. Red-team audit, discrepancies, consumer bridge, limits

- **Inherited constants rechecked:** \(\delta=e^{1/8192}-1=1.2207776338\times10^{-4}\), \(L=9.0108523115\), \(r_{\min}=0.999755874276\), \(r_{\rm all}=0.999860499586\), \(r_c=0.999837249517\), and cubic \(K_S=(3/2,1,1,5/4,7/8)\) all match earlier working reports. No discrepancy found in the cubic LP table.
- **Audit of shape claims:** report's "zero flux strictly cheapest at every \(x>0\)" is a cubic-formula statement; our anisotropic rotor theorem proves the stronger all-shape trace ordering \(Z_0>Z_e\), but corrects any reading that flux-vacuum ordering or the factor-3 splitting is shape-independent: the cubic factor-3 flux splitting is **not** valid on generic rectangular tori (sharp bound is \(\delta\), not \(\delta/3\)); the safe all-shape statements are (1.3)-(1.4).
- **Audit of report's 3+1D Z₂ benchmark:** its floating-point Fourier identities and anisotropy values are independently confirmed by exact rational arithmetic; our tables add certified Perron brackets, exact rational \(p_e,r_k\), and the finite-time switching window. report's `r100=r010≈1, r001≈0.34` at \(2\times2\times1,\beta=0.5,n=16\) is consistent with the anisotropy trend here.
- **Consumer bridge to C02/C03:** for any rectangular box the exact criterion \(X_N\le c\iff z+\varphi\le\delta\) and the simplex/LP table give shape-robust sector budgets; the \(K_S=\infty\) rows identify precisely which twist subsets are blind in anisotropic boxes (pairs/coplanar triples), so C02/C03 must use a spanning twist set (at least three independent masks) or flux-multiplicity data. The Z₂ exact engine gives a reproducible rational certificate template transferable to larger finite-group/shape tables.
- **Limits:** all Z₂ and rotor results are finite toy/reduced models; no actual 4D SU(2) Wilson principal-box value, no `(P_sec)`, no `(B°)`/`E` input, and no mass-gap claim is made. Actual Wilson flux/twist data remain **OPEN**.

**Reproduce:** `cd the working archive && python3 checks.py > checks.log` (expects `PASS=70, FAIL=0`, ~9 s).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
