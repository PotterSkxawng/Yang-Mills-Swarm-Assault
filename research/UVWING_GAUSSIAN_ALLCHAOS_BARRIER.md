# report (X2 Adversarial/Red-Team) - Campaign C21: UV-wing `(GC*)/(CD-poly-W)` fine/fibre witness or barrier

**Slot:** report (X2) · **Campaign C21:** UV-wing `(GC*)/(CD-poly-W): fine/fibre witness or barrier` · **Date:** 2026-12-23
**Labels:** `PROVED` (exact theorem/proof or exact finite arithmetic under displayed hypotheses), `PROVED-CONDITIONAL` (on explicitly named quoted inputs), `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. External/prior-report citations are quoted as data.

---

## 0. Verdict

1. **Main new result (`PROVED`, complete proof in §2): bounded-spectrum Gaussian all-chaos resampling-Poincaré barrier.**
   Let `X` be a centered Gaussian vector on a finite torus (or any finite coordinate family) with covariance `C` satisfying
   \[
   m I\preceq C\preceq M I,\qquad 0<m\le M<\infty.
   \]
   For every cube side `1\le n\le L`, every cube family `V_x` of side `n`, and every real `f\in L^2(\mu)` (in particular every bounded real gauge-invariant `f`, with **no linearity, degree, locality, or chaos restriction**),
   \[
   E_n(f):=\frac1{n^4}\sum_{x\in\Lambda_L}\mathbb E_\mu\bigl[\operatorname{Var}_\mu(f\mid X_{V_x^c})\bigr]\ \ge\ \frac{m}{M}\,\operatorname{Var}_\mu(f).
   \tag{0.1}
   \]
   Equivalently the exact resampling-Poincaré constant satisfies `λ_n(μ)≥m/M`. Thus **no centered Gaussian field with uniformly bounded covariance condition number `M/m` - nonlinear, oscillatory, block/fibre, higher-chaos, or Gaussian random-environment - can witness `(GC*_1)` along any sequence**. This closes the uniform degree-2/all-chaos Gaussian barrier left `OPEN` in report §3.2/§8 and strictly extends the linear barrier of report Thm. B1 and the rank-one nonlinear barrier of report.

2. **Sharpness (`PROVED` algebra; exact table §2.3).** The constant `m/M` is sharp as a dimension-uniform constant: for `C=I+\varepsilon uu^T` (`u` uniform, `\varepsilon>0`, `m=1`, `M=1+\varepsilon`), the linear statistic `X_u` has exact ratio `1/(1+\varepsilon-\varepsilon/N)\to1/(1+\varepsilon)=m/M` as the number `N` of coordinates grows. At `m=M=\sigma^2` (product or scalar Gaussian) `(0.1)` gives `E_n(f)\ge\operatorname{Var}(f)`, recovering the sharp product-measure theorem of report/314 as the Gaussian special case.

3. **Gaussianity and `m>0` are essential (`COUNTEREXAMPLE` at theorem boundary, not Wilson).**
   - Uniform on the even-parity subset `{x\in\{\pm1\}^3:x_1x_2x_3=1\}` (4 states) has covariance `C=I_3` (`m=M=1`), but with singleton cubes `n=1` each coordinate is determined by the other two, so `E_1(X_1)=0` while `\operatorname{Var}(X_1)=1`: `λ_1=0`. Thus second-moment/covariance boundedness alone, without Gaussianity, does **not** imply `(0.1)`; the same obstruction applies to non-Gaussian random-environment measures.
   - The degenerate Gaussian `C=\begin{pmatrix}1&1\\1&1\end{pmatrix}` (`m=0`, `\rho=1`) gives `E_1(H_2(Z))=0<\operatorname{Var}(H_2(Z))=2`; the lower bound `m>0` in (0.1) cannot be dropped.

4. **Independent replication / referee verdict card (§4).** UV-wing arithmetic (`c_G`, slope, legality for even `k=12..60`, `\delta_k` identity) and cited threshold inequalities replicate exactly. report's quadratic Wick identity (`\operatorname{Var}(:X_0X_1:)=5/4`, one-site conditional variance `3/4`, ratio `6/5` at `\rho=1/2`) replicates exactly; report/314 product-measure lower bound `E_n≥\operatorname{Var}` replicates on exact finite product tests; report errata E1 (3-state RP `Var=1/3`, not `1`) and E2 (`d^2\le2k^A` fails at `(A,k,d)=(10,12,46340)`, while the repaired `d^{A+2}>2k^A` and bit-length condition hold) are confirmed. The report E4 scope caveat is confirmed: winding variance upper bounds do not by themselves decide the ratio-witness question. No new errata in the reproduced items.

5. **Actual 4D SU(2) Wilson status is unchanged: `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.** The theorem of §2 is a Gaussian-model barrier, not a Wilson theorem or a Wilson counterexample. The full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on the quoted v7 Cor. 166 plus `(GC*)`/`(CD-)` (and v7 is unreviewed/AI-generated per report; not used in §2). No a breakthrough claim.

---

## 1. Pinned setting and relation to the campaign target

Use the earlier working reports/earlier working reports/report UV-wing sequence for even `k\ge12`:
\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=b_kL_{0,k}=2^{3k/2},\quad n_k=b_kn_0\ (n_0\ge2),\quad d_k=\lfloor\sqrt{n_kL_k}\rfloor,
\]
with `c_G=11/(3\pi^2)`, `\delta_k=\beta_k-c_G\log L_k=2+0.613732289750\ldots\,k\to\infty`.

Recall (`QUOTE` report §1, report §2.1): for a fine torus and cube side `n`, with `P_x f=\mathbb E_\mu[f\mid\mathcal F_{V_x^c}]` and
\[
E_n(f)=\frac1{n^4}\sum_{x\in\Lambda_L}\mathbb E_\mu\bigl[(f-P_xf)^2\bigr],\qquad
\lambda_n(\mu)=\inf_{f\ \mathrm{nonconstant\ bounded\ gi}}\frac{E_n(f)}{\operatorname{Var}_\mu(f)},
\]
one has `BP_\mu(n,\varpi)\iff\lambda_n(\mu)\ge\varpi`, and `(GC*_1)\iff\lambda_{n_k}(\mu_k)\to0` (equivalently `BP-fail_1`, report Lemma 1.1).

The obstacle isolated by report/313/314 was that known Gaussian lower bounds covered only linear statistics, functions of one linear projection, or an unclosed degree-2 identity. Theorem 2.1 below closes the **entire Gaussian `L^2` sector** whenever the covariance spectrum is uniformly bounded above and below.

---

## 2. Main theorem: all-chaos resampling-Poincaré lower bound for bounded-spectrum Gaussians

### 2.1 Statement

**Theorem 2.1 (`PROVED`).** Let `\Lambda_L` be a finite torus of side `L` (`|\Lambda_L|=L^4`) and let `X=(X_i)_{i\in\Lambda_L}` be a centered Gaussian vector with covariance matrix `C` satisfying
\[
m I\preceq C\preceq M I,\qquad 0<m\le M<\infty.
\]
Let `1\le n\le L` and for each `x\in\Lambda_L` let `V_x` be the cube of side `n` anchored at `x`; define `E_n(f)=n^{-4}\sum_{x\in\Lambda_L}\mathbb E_\mu[\operatorname{Var}_\mu(f\mid X_{V_x^c})]`. Then for every real `f\in L^2(\mu)`,
\[
E_n(f)\ \ge\ \frac{m}{M}\,\operatorname{Var}_\mu(f).
\tag{2.1}
\]
In particular `\lambda_n(\mu)\ge m/M` on the full `L^2(\mu)` space, hence on the bounded gauge-invariant sector, for every `n,L`.

### 2.2 Complete proof

Let `\mathcal H=\overline{\operatorname{span}\{X_i\}}\subset L^2(\mu)` be the first Wiener chaos, with inner product `\langle U,V\rangle_\mu=\mathbb E[UV]`; the vectors `X_i` are linearly independent because `C\succ0`, and `\|\sum_i a_iX_i\|_\mu^2=a^T C a`.

**(a) First chaos.** Fix a vector `h=\sum_i a_i X_i\in\mathcal H`. For a cube `V=V_x`, write `X_V` and `X_{V^c}` for the corresponding coordinates. Gaussian conditioning gives
\[
\mathbb E[(h-P_xh)^2]=\operatorname{Var}(h\mid X_{V^c})=a_V^T K_Va_V,\qquad K_V:=\operatorname{Cov}(X_V\mid X_{V^c}).
\]
Let `A=C^{-1}` be the precision. The Schur-complement identity gives `K_V=(A_{VV})^{-1}`. Since `C\succeq mI` implies `A\preceq m^{-1}I`, we have `A_{VV}\preceq m^{-1}I_V`, hence
\[
K_V=(A_{VV})^{-1}\succeq m I_V.
\tag{2.2}
\]
Therefore
\[
E_n(h)=\frac1{n^4}\sum_x a_{V_x}^T K_{V_x}a_{V_x}\ \ge\ \frac{m}{n^4}\sum_x\|a_{V_x}\|^2
= m\sum_i a_i^2,
\tag{2.3}
\]
because every site `i\in\Lambda_L` lies in exactly `n^4` anchored cubes `V_x` (`n\le L`; torus wrap allowed). On the other hand
\[
\operatorname{Var}(h)=\|h\|_\mu^2=a^T C a\le M\sum_i a_i^2.
\tag{2.4}
\]
Combining (2.3)-(2.4) gives `E_n(h)\ge (m/M)\|h\|_\mu^2` for every `h\in\mathcal H`. Equivalently, on `\mathcal H`,
\[
Q_n:=\frac1{n^4}\sum_{x\in\Lambda_L}(I-P_x)\ \succeq\ \frac{m}{M}\,I_{\mathcal H}.
\tag{2.5}
\]
Put `\bar P:=L^{-4}\sum_{x\in\Lambda_L}P_x` (there are `L^4` anchors). Since `Q_n=(L^4/n^4)(I-\bar P)`, (2.5) is equivalent to
\[
\bar P\ \preceq\ \lambda I_{\mathcal H},\qquad
\lambda:=1-\frac{n^4}{L^4}\frac{m}{M}\in[0,1).
\tag{2.6}
\]

**(b) Tensor-power lemma on higher chaos.** For `d\ge1` let `\mathcal H^{\odot d}` be the symmetric `d`-th tensor power (the `d`-th Wiener chaos), with inner product inherited from `\mathcal H^{\otimes d}`. For any orthogonal projection `P` on `\mathcal H` and any `d\ge1`,
\[
P^{\otimes d}=P\otimes P^{\otimes(d-1)}\ \le\ P\otimes I^{\otimes(d-1)}
\tag{2.7}
\]
as operators on `\mathcal H^{\otimes d}`, because `0\le P^{\otimes(d-1)}\le I`. Let `h\in\mathcal H^{\odot d}` be a unit vector and let
\[
\rho_1:=\operatorname{Tr}_{2,\ldots,d}|h\rangle\langle h|
\tag{2.8}
\]
be its one-body reduced density matrix: `\rho_1\succeq0` and `\operatorname{Tr}\rho_1=1`. Then for every `x`,
\[
\langle h,P_x^{\otimes d}h\rangle
\le \langle h,(P_x\otimes I^{\otimes(d-1)})h\rangle
= \operatorname{Tr}(P_x\rho_1).
\tag{2.9}
\]
Averaging over `x` (and using `\bar P\preceq\lambda I`, `\rho_1\succeq0`) yields
\[
\frac1{L^4}\sum_x\langle h,P_x^{\otimes d}h\rangle
\le \operatorname{Tr}(\bar P\rho_1)
\le \lambda\operatorname{Tr}\rho_1
=\lambda.
\tag{2.10}
\]
Hence on `\mathcal H^{\odot d}`,
\[
\frac1{n^4}\sum_x\bigl(I-P_x^{\otimes d}\bigr)
=\frac{L^4}{n^4}\Bigl(I-\frac1{L^4}\sum_xP_x^{\otimes d}\Bigr)
\succeq \frac{L^4}{n^4}(1-\lambda)I
=\frac{m}{M}I.
\tag{2.11}
\]

**(c) Conditional expectation on chaos.** For jointly Gaussian variables, conditioned on `X_{V_x^c}`, the first-chaos orthogonal projection is `P_x`, and the `d`-th Wiener chaos projection is `P_x^{\otimes d}`: if `f_d=I_d(h)` is the `d`-th Wick chaos element associated with `h\in\mathcal H^{\odot d}`, then
\[
\mathbb E[f_d\mid X_{V_x^c}]=I_d(P_x^{\otimes d}h),\qquad
\operatorname{Var}_\mu(f_d)=d!\|h\|_{\mathcal H^{\otimes d}}^2
\]
(using the standard symmetric Wick normalization; the factor `d!` cancels in the ratio). Consequently, by (2.11),
\[
E_n(f_d)=\frac1{n^4}\sum_x\mathbb E\bigl[\operatorname{Var}(f_d\mid X_{V_x^c})\bigr]
=d!\,\Bigl\langle h,\frac1{n^4}\sum_x(I-P_x^{\otimes d})h\Bigr\rangle
\ge \frac{m}{M}\,d!\|h\|^2
=\frac{m}{M}\operatorname{Var}(f_d).
\tag{2.12}
\]

**(d) Assembly.** Every `f\in L^2(\mu)` has the orthogonal Wiener-chaos decomposition `f=\mathbb E f+\sum_{d\ge1}f_d`. Both `E_n` and `\operatorname{Var}` are sums over `d` because every conditional expectation `P_x` preserves chaos, so cross terms vanish. Applying (2.12) termwise gives
\[
E_n(f)=\sum_{d\ge1}E_n(f_d)\ \ge\ \frac{m}{M}\sum_{d\ge1}\operatorname{Var}(f_d)
=\frac{m}{M}\operatorname{Var}(f).
\]
This proves (2.1) for all `f\in L^2(\mu)`, hence for all bounded real gauge-invariant observables. `\square`

**Remark 2.1.** The proof covers all nonlinear, oscillatory, nonlocal, block/fibre, and arbitrary-chaos functions simultaneously; no boundedness, locality, or smoothness is used. The cube family may be replaced by any finite family of coordinate subsets with equal per-site multiplicity `n^4` and weights normalized so `(2.3)` holds; overlaps/wrapping are included as long as `1\le n\le L`.

### 2.3 Sharpness, product limit, and boundary counterexamples

**(i) Product/scalar limit (`PROVED`).** If `C=\sigma^2I` (`m=M=\sigma^2`), (2.1) reads `E_n(f)\ge\operatorname{Var}(f)`. For `\sigma^2=1` this is the exact Gaussian product-measure theorem of report/314; for general product measures it was proved by ANOVA/Efron-Stein there. Equality is attained by a single-coordinate function with singleton cubes (`n=1`), and `\lambda_n=1` on the full `L^2` space.

**(ii) Sharpness of `m/M` (`PROVED` algebra; exact checks).** Let `C=I_N+\varepsilon uu^T` with `\varepsilon>0`, `u=(1,\ldots,1)/\sqrt N`, so `\|u\|^2=1`, `m=1`, `M=1+\varepsilon`, and `m/M=1/(1+\varepsilon)`. Take singleton cubes (`n=1`, one coordinate per anchor) and the linear statistic `X_u=\sum_i u_iX_i`. Its variance is `u^TCu=1+\varepsilon`. The precision is `A=I_N-\frac{\varepsilon}{1+\varepsilon}uu^T`, so
\[
A_{ii}=1-\frac{\varepsilon}{(1+\varepsilon)N},\qquad
K_i=A_{ii}^{-1}=\frac{1+\varepsilon}{1+\varepsilon-\varepsilon/N}.
\]
Hence `E_1(X_u)=\sum_i u_i^2 K_i=N\cdot N^{-1}K_i=K_i` and
\[
\frac{E_1(X_u)}{\operatorname{Var}(X_u)}
=\frac1{1+\varepsilon-\varepsilon/N}\ \longrightarrow\ \frac1{1+\varepsilon}=\frac{m}{M}\qquad(N\to\infty).
\tag{2.13}
\]
At `\varepsilon=1` the exact ratios for `N=4,16,64,256` are `4/7, 16/31, 64/127, 256/511`, with exact excess `1/[2(2N-1)]` over `1/2` (verified in `checks.py` §3). Therefore the constant `m/M` in (2.1) cannot be improved as a dimension-uniform constant.

**(iii) Sharpness is not attained at fixed finite `N` (`NUMERICAL`/algebra).** For `N=2`, `C=\begin{pmatrix}1&\rho\\\rho&1\end{pmatrix}` (`m=1-|\rho|`, `M=1+|\rho|`), exact two-anchor computations at `\rho=1/2` (`m/M=1/3`) give ratios `3/4` for `X_0`, `1/2` for `X_0+X_1`, `6/5` for `:X_0X_1:`, `78/53` for `H_2(X_0)H_2(X_1)`, and `\ge1/2` over 18 exact test polynomials of degrees `1..4` (`checks.py` §1). At `\rho=0`, all ratios are `\ge1` with minimum exactly `1`.

**(iv) Non-Gaussian boundary counterexample (`COUNTEREXAMPLE`, exact finite enumeration).** Let `\Omega=\{\pm1\}^3_{\text{even}}=\{x:x_1x_2x_3=1\}` with uniform measure `\pi` (4 states), coordinates `X_i(x)=x_i`. Exact enumeration gives `\mathbb E X_i=0`, `\mathbb E X_iX_j=0` for `i\ne j`, `\mathbb E X_i^2=1`, hence covariance `C=I_3` (`m=M=1`). For singleton cubes on the 3 coordinate sites, conditioning on the other two coordinates determines the omitted coordinate uniquely (each outside fiber is a singleton). Thus for `f=X_1`, `\operatorname{Var}_\pi(f)=1` but `\mathbb E_\pi[\operatorname{Var}(f\mid X_{V_x^c})]=0` for all three anchors, so `E_1(f)=0` and `\lambda_1(\pi)=0`, contradicting (2.1) with `m/M=1`. Hence Gaussianity cannot be replaced by covariance bounds or pairwise independence; in particular non-Gaussian random-environment laws require a separate argument.

**(v) Degenerate Gaussian boundary (`m=0`, exact check).** For `C=\begin{pmatrix}1&1\\1&1\end{pmatrix}` (`X_0=X_1=Z` almost surely, so `m=0`, `M=2`) and `f=H_2(Z)=Z^2-1`, `\operatorname{Var}(f)=2` while `E_1(f)=0` (each singleton cube leaves no residual uncertainty). The hypothesis `m>0` in (2.1) is necessary.

---

## 3. Consequences for Campaign C21: what is killed, what survives

1. **All bounded-spectrum Gaussian witness classes are ruled out (`PROVED` via Theorem 2.1).** This includes:
   - linear/additive local modes (report Thm. B1; recovered here with the same constant `m/M` when `C=\sigma^2I+R`, `R\succeq0`, `\lambda_{\max}(R)\le M`),
   - nonlinear functions of one linear projection (report rank-one barrier; special case `d` fixed in a one-dimensional `\mathcal H`),
   - **every** quadratic Wick-square/degree-2 combination and every higher-chaos/nonlinear/nonlocal observable (previously left `OPEN` in report),
   - bounded-spectrum Gaussian oscillatory/block/fibre and Gaussian random-environment observables, and
   - any Gaussian tensor-network/free-field surrogate whose covariance condition number is uniformly bounded.

   In particular, if a Gaussian field has `m_k/M_k\ge c_0>0` uniformly along the UV-wing tori, then `\lambda_{n_k}(\mu_k)\ge c_0` and `(GC*_1)` via that Gaussian field is impossible.

2. **Necessary condition for Gaussian `(GC*_1)`.** Any Gaussian witness along the UV-wing must have spectral condition number diverging, `M_k/m_k\to\infty`. For the 4D lattice free Maxwell surrogate on side `L_k`, the Laplacian precision has smallest eigenvalue `\asymp L_k^{-2}` and largest eigenvalue `\asymp1`, so the covariance ratio is `M_k/m_k\asymp L_k^2\to\infty`; Theorem 2.1 gives only the decaying lower bound `m_k/M_k\asymp L_k^{-2}`, consistent with the nonconstructive free-Maxwell `(GC*_1)` (soft low-momentum mode, report §3.3). No contradiction exists, and the theorem explains quantitatively why the critical `\mu=L^{-2}` 1D toy in report admits explicit low-mode witnesses while fixed-mass Gaussian models do not.

3. **What survives for actual 4D SU(2) Wilson (`OPEN`).** Wilson is not Gaussian, so Theorem 2.1 does not directly apply. Parity-boundary counterexample §2.3(iv) proves that covariance/RP/product-like second moments alone cannot yield a Wilson barrier either; a Wilson proof (or witness) must use genuine non-Gaussian/holonomy structure (or soft spectral ratio growth). The surviving actual-Wilson targets remain: a genuinely fine/fibre bounded gauge-invariant `f_k` with `E_{n_k}(f_k)/\operatorname{Var}(f_k)\to0` outside shifted coarse-block pullbacks, or `(CD-subexp-subseq-W)` / near-vacuum RP spectral weight / `(SVG-W)`. All are `OPEN`. Averaged winding loops remain killed conditionally on quoted Cor. 166 (report/311/316/317); the report E4 ratio-witness loophole remains `OPEN` but unsupported.

---

## 4. Independent replication and referee verdict card

All checks are in `checks.py` / `checks.log` (pure Python 3 stdlib, exact `Fraction` arithmetic unless marked Decimal; 59 PASS / 0 FAIL). Verdict card for inherited Opening-35/C21 results and external inputs:

| Item | Label | Replication result / referee verdict |
|---|---|---|
| UV-wing sequence, `c_G=11/(3\pi^2)=0.371511006689...`, slope `0.613732289750...`, `\delta_k=2+k\cdot\text{slope}`, legality for even `k=12..60`, `\beta_{12}=14` | `PROVED`/`NUMERICAL` | **VERIFIED** exactly (`checks.py` §0): `\delta_k` identity to `<10^{-40}`, legal inequalities `2n_0+4\le L_0`, `L_0\le e^{2^k/(17k)}`, `3n_k-2\le d_k\le L_k/4` all hold. |
| Product-measure theorem `E_n(f)\ge\operatorname{Var}(f)` / `\lambda_n=1` at `\beta=0` (report Thm. A1, report Thm. 2.1) | `PROVED` | **VERIFIED** on finite Rademacher tests `(L,n)=(4,2),(6,2),(6,3)`: all Walsh-character weights `\ge1`, min exactly `1` at singletons; Gaussian product boundary `\rho=0` min ratio `1` over exact test polynomials. |
| report quadratic Wick identity and two-site ratios | `PROVED` | **VERIFIED** exactly at `\rho=1/2`: `\operatorname{Var}(:X_0X_1:)=5/4`, one-site `\mathbb E\operatorname{Var}(\cdot\mid X_1)=3/4`, `E_1=3/2`, ratio `6/5`. |
| report linear-Gaussian barrier / report rank-one nonlinear barrier | `PROVED` | **VERIFIED/SUPERSEDED**: both are special cases of Theorem 2.1 (`m/M` bound), with exact sharpness check §2.3(ii). |
| report E1: 3-state RP counterexample has `\operatorname{Var}=1/3`, not `1` | `ERRATUM` confirmed | **VERIFIED** algebraically: `u=(1,1,-2)/\sqrt6`, `v=(1,-1,0)/\sqrt2` orthonormal, mean-zero in `\mathbb R^3`; under uniform `\pi`, `\operatorname{Var}_\pi(f)=\|f\|_2^2/3=1/3` for test weights `w=1/3,1/2,2/5`. Rescaling `f'=\sqrt3f` restores `\operatorname{Var}=1`; conclusions unchanged. |
| report E2: rational-weight certificate old condition `d^2>2k^A` fails at `(A,B)=(10,20), k=12, d=46340`; repair `d^{A+2}>2k^A` | `ERRATUM`/repair confirmed | **VERIFIED** exact integers: `d^2\le2k^A` indeed, `d^{12}>2\cdot12^{10}` true, `d+1=46341\ge346=\text{bit\_length}(k^A d^B)` true. |
| report E4: loop variance upper bounds only refute variance-lower-bound witnesses, not `E'/Var` ratio witnesses | `OPEN` scope caveat confirmed | **VERIFIED** as stated; no new evidence for ratio witnesses. |
| earlier working reports/earlier working reports barrier and toy results cited (coarse oscillation, rank-one nonlinear, 2D Z2 finite witness, 4-state RP normalization) | `PROVED`/`NUMERICAL` quoted | **NOT RE-RUN** here except where independently checked above; no conflict with Theorem 2.1. 2D Z2 and non-Gaussian models are outside the Gaussian hypotheses. |
| External rStation strong-coupling windows `\beta_W<1/8`, `<9/56`, `<1/9` vs UV wing `\beta_k=k+2\ge14` | `CLAIMED` (AI-generated, unrefereed, cite-only; no licence) | **SCOPE/ARITHMETIC VERIFIED**: ordering `1/9<1/8<9/56`, ratios `14/(1/8)=112`, `14/(1/9)=126`, `14/(9/56)=784/9\approx87.111`; no overlap with UV wing, no weak-coupling input. Not imported as proof. |
| Actual Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` | **`OPEN`** | No Wilson proof or Wilson counterexample in this report; full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on quoted v7 Cor. 166 + `(GC*)`/`(CD-)`. |

**No new errata found in reproduced report items.** Independent replication confirmed the report corrections; our new theorem resolves the report `OPEN` all-chaos Gaussian item.

---

## 5. Consumer bridge / remaining `OPEN` items

1. **Consumer use of Theorem 2.1.** In any Gaussian comparison step (`(SVG-W)` or Gaussian/RG surrogate), the resampling-Poincaré bottom is bounded below by the covariance condition number `m/M`. Thus proving `(GC*_1)` through a Gaussian approximation requires tracking a divergent `M_k/m_k` (soft-mode condition); any approximation with uniform spectral bounds yields a positive BP constant and cannot prove `(GC*_1)`. This gives a sharp structural test for future `(SVG-W)` proposals and for Gaussian random-environment/tensor-network surrogates.
2. **Do not transfer to Wilson.** The parity counterexample and degenerate Gaussian boundary show that dropping Gaussianity or positive lower bound destroys (2.1). Actual SU(2) Wilson remains `OPEN`; its `(GC*_1)` witness or `(CD-poly-W)` lower bound must be proved from non-Gaussian lattice gauge structure (or a divergent-ratio Gaussian comparison with a Wilson-specific nondegeneracy/non-Gaussian correction).
3. **Open items:** (i) actual-Wilson fine/fibre witness or covariance lower bound; (ii) extension of barrier to non-Gaussian measures with bounded density/log-concavity beyond covariance; (iii) Wilson-specific `(SVG-W)` with quantitative relation between non-Gaussianity and possible spectral degeneracy; (iv) report E4 ratio-witness question for averaged winding loops.

---

## 6. Files and reproducibility

- `working archive/report/REPORT.md` - this report (public-safe candidate; submitted only via `release-process/submit_public.py --wave report --slot report`, integrator owns review/commit/push; `public repository` untouched).
- `working archive/report/checks.py` - pure Python 3 stdlib deterministic checks: §0 UV-wing arithmetic/thresholds, §1 exact bivariate Gaussian all-chaos tests and report identity, §2 exact projection tensor lemma tests, §3 rank-one sharpness table, §4 parity and degenerate-Gaussian boundary counterexamples, §5 report errata and product Rademacher checks. Exit 0, **59 PASS / 0 FAIL**.
- `working archive/report/checks.log` - captured output of the above.
- `working archive/report/explore_proj.py`, `explore_tensor.py` - exploratory scratch scripts (random projection sanity checks; not part of the certificate).

Reproduce: `cd working archive/report && python3 checks.py > checks.log 2>&1; echo $?` (expected `0`).

**Exact labels.** Theorem 2.1, its proof, sharpness formula, and exact arithmetic certificates: `PROVED`. Wilson/UV-wing conditional no-go: `PROVED-CONDITIONAL` on quoted v7 Cor. 166 plus `(GC*)`/`(CD-)`. Parity and degenerate-Gaussian boundary statements: `COUNTEREXAMPLE` (abstract/boundary models only, not actual 4D SU(2) Wilson). UV-wing legality/threshold tables: `NUMERICAL`/exact arithmetic as stated. Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(SVG-W)`: `OPEN`. Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
