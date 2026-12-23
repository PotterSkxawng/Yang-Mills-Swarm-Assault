# Opening 14 (R2): fibre margin `alpha_D = ||D_block^{-1}||` and `lambda_min(D_block)`

**Slot:** report · **Role:** R2 Referee/Replication (Opening 14) · **Date:** 2026-12-23

**Labels:** `PROVED` (exact finite-dimensional algebra / exact model theorem, with proof), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL` (float dense computation, residuals reported), `COUNTEREXAMPLE` (explicit exact model), `OPEN`. **No statement here is an actual 4D weak-coupling SU(2) Wilson theorem or a top-tier/a breakthrough claim.**

---

## 0. Verdict card

1. **Actual 4D SU(2) Wilson uniform fibre margin remains `OPEN`.** No proof and no counterexample of
   \[
   \lambda_{\min}(D_{\rm block}) \ge \lambda_0 > 0
   \quad\Longleftrightarrow\quad
   \alpha_D := \|D_{\rm block}^{-1}\| \le a_0 < \infty
   \]
   uniformly in `(n', L, beta_W)` and along intermediate dyadic-tower laws was found. All new exact computations below are for Gaussian, 2D Z2, and product/Wilson-trial model sectors; they do not close the actual-Wilson step.

2. **Exact product-Gaussian theorem (`PROVED`).** In the scalar product-Gaussian block-average model in any dimension `d`, canonical normalization
   \[
   T = \frac1{n'^d}\sum_{x\in\Lambda_{\rm fine}}(I-P'_x) = a\,T_0,\qquad a=\frac{M}{n'}=\frac{L}{n}
   \ \text{(1D)},\quad T_0=\frac1M\sum_x(I-P'_x),
   \]
   `T` is diagonal in the site Wick/Hermite product basis with eigenvalue `N_hit(S)/n'^d >= 1` on every nonconstant monomial of support `S`. Hence `T >= I` on mean-zero functions, `D_block = P T P >= I` on `H_v`, and first-chaos fibre differences `d_{y,a}` (block site differences orthogonal to the block average) satisfy `T d = d`, `Qd = 0`, so
   \[
   \boxed{\ \lambda_{\min}(D_{\rm block}) = 1,\qquad \alpha_D = 1\ }
   \]
   **exactly**, independent of `n'`, `L`, `d` and chaos truncation. Also `lambda_min(A) = 1` exactly (attained at first chaos); on fixed chaos `m>=2`, `lambda_min(A)>1` in the `L=4` rows (`9/8, 19/16, 39/32` for `m=2,3,4`). Verified numerically through chaos `m<=4` (matrix-free Lanczos, residuals `<= 4e-11`).

3. **Wilson `beta_W=0` gauge-invariant baseline (`PROVED`).** For product-Haar compact gauge theory (SU(2) or Z2) on a legal torus (no short wrap), in the **base-site cube convention** (see §1.3), any nonzero gauge-invariant function has support containing a closed loop; the smallest support is a unit plaquette (4 links, 2x2 base sites). Counting cube starts gives
   \[
   T|_{A'_{0}} \succeq \Big(1+\frac1{n'}\Big)^2 I,\qquad
   \boxed{\ \lambda_{\min}\big(D_{\rm block}^{\rm gi}\big)\ge \Big(1+\frac1{n'}\Big)^2>1\ }
   \quad(\beta_W=0).
   \]
   Equality is attained by an **all-fibre unit plaquette** orbit sum (all four links non-path, so `Qh=0`; construction and exact check in §2.4 and `src/exact_checks.py §F`). Thus `alpha_D <= (1+1/n')^{-2}<1` on the gauge-invariant slice at `beta_W=0`. For the coarse single-plaquette trial `g=chi_{1/2}(partial[0,2]^2)` the exact count is `N_touch=n'^2(n'+1)(n'+3)`, `A_0(g)=1+4/n'+3/n'^2` (independently re-enumerated for `n'=4..12`), matching report/135.

4. **Massive 1D Gaussian, chaos `m<=4` (`NUMERICAL`, dense exact-basis computation).** `lambda_min(D_block)>1` in every tested row: e.g. `L=4, m^2=1`: `1.063636, 1.048770, 1.034823, 1.027720` for `m=1..4`; `m^2=0.25`: `1.133834, 1.108687, 1.090022, 1.076955`; `m^2=0.1`: `1.166941, 1.145301, 1.128667, 1.115577`. No uniform `beta`-independent counterexample appears here; the trend is monotone decreasing toward a value `>1`. In contrast `lambda_min(A)` can be `<1` (`0.70` at `m^2=1,m=1`; `0.198` at `m^2=0.1,m=1`).

5. **2D Z2 gauge 4x2 -> 2x1, `n'=2` exact toy (`NUMERICAL`, exact enumeration + dense algebra; report geometry replicated).** With `m=tanh beta`:
   - `lambda_min(D_block) = 1.0000, 1.0016, 1.0586, 1.2597, 1.3144, 1.3287, 1.3332` at `m=0,0.2,0.5,0.8,0.9,0.95,0.99` - **increasing in coupling toward `4/3`**, uniformly `>=1`.
   - `lambda_min(A) = 1.0000, 0.9952, 0.8242, 0.2210, 0.0567, 0.0139, 0.000538` at the same `m` - **decreasing to `0` as `m->1`**.
   Thus a positive/uniform fibre margin `lambda_min(D_block)>0` does **not** imply the coarse margin `A(g)>=epsilon_parallel ||g||^2` (`lambda_min(A)>=epsilon_parallel`). The R2 card's parenthetical equivalence between `lambda_min(D_block)>=lambda_0` and `A(g)>=epsilon_parallel||g||^2` is **false in general** (they are different blocks/operators); see §1.2 and §4.

6. **vMF / compression verdict: no uniform lower bound obtained; generic mechanisms obstructed.**
   - Gauge compression `A' = U A^c ⊕ H_perp` is exact but neutral for quantitative estimates (report/207). At `beta=0` on the gauge-invariant slice it actually raises the minimal `T`-eigenvalue from full-space `1` (single-link characters) to `(1+1/n')^2` (unit loops); pure-gauge/non-invariant modes are removed, not the physical fibre problem at `beta_W>0`.
   - Single-link vMF concentration cannot provide a uniform block fibre gap: the heat-bath kernel is rank-one/spectral multipliers are not heat-bath gaps (report/197); the radial variance `Var_{p_kappa}(x0)` decreases from `1/4` at `kappa=0` to `O(1/|kappa|)` at large concentration (numeric check, `§G`); `kappa=beta_W r` with `|r|<=6` is unbounded at weak coupling.
   - Exact 2x2 averaged-projection counterexample (`§C`): each `I-P_i` has spectrum `{0,1}`, yet `I-(P_1+P_2)/2` has `lambda_min=(1-cos theta)/2 -> 0` along rational angles. Block Poincare / averaged projection gaps do not tensorize from single-link estimates.
   The actual weak-coupling Wilson fibre margin remains `OPEN`.

7. **Block counterexample catalogue (`PROVED` exact algebra, §4).** S1 (`A=1,C=1/n',D=1/n'^2`: weighted/metric `1`, `R_coh=O(1)`, `kappa=1`, `lambda_min(D)=n'^{-2}->0`) shows `(W)` or `R_coh<=C n'^3` does not give M2 without a fibre margin; S2 (`A=1,C=1,D=n'^2`: M2 holds, weighted fails); exponent family; RP Gaussian constant sector (`kappa=675/3619` persistent, equality `delta^2=675/124` in the sharpened bound); Z2 `lambda_min(A)->0`; product-Gaussian `lambda_min(D)=1`; vMF/projection family.

8. **External comparators (fidelity review, §5).** Piazza-Shen arXiv:2610.35286 is 2D SU(N) volume-uniform LSI for all beta via two-scale disintegration; Nissim arXiv:2510.22788 is U(N) 't Hooft-regime mass gap, uniqueness and large-N. Neither proves or directly bounds 4D finite-N `lambda_min(D_block)`; only methodological analogies are transferable (`CLAIMED` external results, not re-proved here).

---

## 1. Definitions, conventions and normalization

### 1.1 Block decomposition (`QUOTE`/standard; report/087/089/133, H2_CROSS)

For a fine gauge-invariant (or scalar) probability law `mu'`, coarse lift `U F=F∘c`, `Q=UU^*=E[mu'][·|c]`, `P=I-Q`, and fine-cube exterior conditional expectations `P'_x=E[mu'][·|outer fine cube V'_x]`,
\[
T=\frac{1}{n'^4}\sum_{x\in X'}(I-P'_x),\qquad
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\quad\text{on }H_c\oplus H_v,
\]
with `H_c=Q L^2_0(mu')`, `H_v=P L^2_0(mu')`, `D_block:=D=P T P|_{H_v}`, `A=U^*TU` on coarse mean-zero functions, `C=QTP`. Then
\[
\alpha_D:=\|D_{\rm block}^{-1}\|=\lambda_{\min}(D_{\rm block})^{-1},\qquad
\kappa=\|A^{-1/2}C D^{-1}C^*A^{-1/2}\|\le \alpha_D\,\|A^{-1/2}C^*\|^2.
\]
Note `alpha_D <= alpha:=||(T^{-1})_{vv}||` (H2_CROSS), and exact Schur threshold is `C_A^{min}=1/lambda_min(S_V)` with `S_V=D-C^*A^{-1}C`, **not** `1/lambda_min(D)` (report §1.1). report's table header `C_A^min=1/lambda_min(D)` should be read as `alpha_D` (notation erratum in §5).

### 1.2 Two different margins

- Fibre margin: `alpha_D=1/lambda_min(D_block)` (R2 target).
- Coarse margin: `lambda_min(A)=inf_{g in H_c} A(g)/||g||^2`, equivalently `A(g)>=epsilon_parallel ||g||^2`.

They are distinct: `D_block` acts on vertical functions, `A` on coarse functions. In `d=1` Gaussian tests, `L=4, m^2=1, m=1` gives `lambda_min(D)=1.0636>1` while `lambda_min(A)=0.70<1`; in the 2D Z2 toy `lambda_min(D)>=1` uniformly up to `m=.99` while `lambda_min(A)->0`. The R2 card's wording `lambda_min(D_block)>=lambda_0 (equivalently A(g)>=epsilon_parallel ||g||^2)` is therefore not an equivalence; both must be tracked separately.

### 1.3 Cube convention and normalization caveat (`PROVED` counting; scope flag)

All coordinate counts and `N_touch` formulas below use the **base-site cube convention** of report/135 and the earlier working reports Gaussian scalar models: a cube `V'_x` has side `n'` base sites per axis; a fine link belongs to cube `V'_x` when its base site lies in `V'_x`; a fine scalar site belongs to cube `V'_x` when in the block. Then:
- each fine site/link lies in exactly `n'^4` cube starts among the `M^4` torus starts (`M=2L` fine side), so `T=I-(1/M)Σ...` normalization has `c_0=|X'|/n'^4=(M/n')^4=(L/n)^4`;
- for the single coarse-plaquette trial, `N_touch=n'^2(n'+1)(n'+3)` and `A_0=1+4/n'+3/n'^2` (exact, `§2.4`);
- canonical normalization uses `T=(1/n'^4)Σ_x(I-P'_x)` (report/133/135). earlier working reports use the averaged `T_0=(1/M)Σ_x(I-P'_x)`; on 1D `T=(M/n')T_0=aT_0` with `a=L/n`. We report canonical values unless marked `T_0`.

**Convention discrepancy found (`OPEN` for adjudication):** `research/XAVG_RP.md` §1.1 (line 168) states a fine link belongs to `V'_x` for `n'^3(n'-1)` translates (implying the stricter both-endpoints-inside-link convention), whereas report/135's exact `A_0, N_touch` counts and the product-baseline claim `lambda_min(L')=1` (`SCHUR_CAPACITY_H2` §0 item 3) require the base-site convention (`n'^4` translates per link). In the link-interior convention the product-Haar single-link `T`-eigenvalue is `1-1/n'<1`, changing the `beta=0` full-space bound by `O(1/n')` and the gauge-invariant minimal-loop count by lower-order terms. This is a convention/quantifier issue, not claimed as a mathematical error in either source; all new `beta=0` Wilson statements here are proved in the base-site convention and should be re-counted if v7 fixes another convention.

---

## 2. Exact computations

### 2.1 Product Gaussian: exact `lambda_min(D_block)=lambda_min(A)=1` (`PROVED`)

Let `d>=1`, fine sites `Lambda_f` of side `M`, cube side `n'` with `2<=n'<=M-1`, fine `phi_s ~ N(0,1)` i.i.d., coarse blocks of side 2 with block averages `c_y=2^{-d/2}Σ_{s in block y}phi_s` (any nonzero block normalization gives the same coarse sigma-field `Q`). Let `H_a(phi)=∏_s H_{a_s}(phi_s)` be the product probabilists' Hermite basis (`|a|=m` chaos). For a cube `V'_x={x,...,x+n'-1}^d`,
\[
P'_x H_a = \begin{cases}H_a,&S(a)\cap V'_x=\emptyset,\\ 0,&S(a)\cap V'_x\ne\emptyset,\end{cases}
\qquad\text{(mean-zero when support hits cube).}
\]
Hence, with `N_hit(S)=#{x in Lambda_f : V'_x\cap S\ne\emptyset}`,
\[
T H_a = \frac{N_{\rm hit}(S(a))}{n'^d}\,H_a .
\]
For `S(a)` nonempty pick `s in S(a)`; the `n'^d` cube starts containing `s` all intersect `S(a)`, so `N_hit(S(a))>=n'^d`, eigenvalue `>=1`. For `a=0` (constant), `T1=0`. Therefore `T>=I` on the orthogonal complement of constants.

For `f in H_v` (`Pf=f`, `Qf=0`, mean-zero) `langle f,D_block f rangle = langle f,PTP f rangle = langle f,T f rangle >= ||f||^2`, so `D_block>=I` on `H_v`. For the first-chaos fibre difference in one block, e.g. `f=phi_{s_1}-phi_{s_2}` for two distinct sites `s_1,s_2` of the same block (sum of coefficients zero ⇒ `Qf=0`, `Pf=f`), each `phi_s` has single-site support and `T phi_s=phi_s` (single-site `N_hit=n'^d`), so `T f=f` and `D_block f=f`. Thus `lambda_min(D_block)=1` exactly. `alpha_D=1`. The proof is independent of `n',L,d` and of chaos truncation, since chaos 1 is always included.

For `A`: `T>=I` on all mean-zero functions gives `A=U^*TU>=I`; the coarse linear function `c_y` is a linear combination of single-site `phi_s` (each `T`-eigenvalue 1), hence `T(c_y)=c_y` and `A c_y=c_y`; thus `lambda_min(A)=1` exactly across all chaos; inside a fixed chaos `m>=2` the minimum is strictly `>1` in the tested `L=4` rows (`9/8, 19/16, 39/32` for `m=2,3,4`). This is consistent with report's product-Gaussian second-chaos block `D=diag(s,1)` (`s=1+1/(2n')`), whose `lambda_min` is `1`, and with report's `alpha=1` at all chaos.

**Exact subset check:** `src/exact_checks.py §D` enumerates all nonempty supports on 1D `M=8,n'=4` and confirms minimum cube-hit count `4=n'`, attained exactly on the `M=8` single-site supports; all multi-site supports have count `>4`.

### 2.2 Massive Gaussian, chaos `m<=4` (`NUMERICAL`)

Model: 1D torus `M=2L`, precision `A=m^2 I + L_periodic` (`diag 2+m^2`, off-diag `-1`), covariance `G=A^{-1}`; coarse block averages `c_y=(phi_{2y}+phi_{2y+1})/2`; cube side `n'=2n`; exact Gaussian Wiener-chaos projectors `Sym^m(Q'_x)`, `Sym^m(Q_par)` in theta coordinates (an earlier working report/an earlier working report machinery copied read-only into `src/`, credit noted). Canonical `lambda_min(D_block)=a lambda_min(T_0-vertical)` with `a=M/n'=L/n`. Matrix-free Lanczos with explicit vertical projection; residuals printed (`<=4e-11`).

`logs/gaussian_lamD_fast.log` (all `n'=4`; `L=4 ⇒ M=8,a=2`; `L=8 ⇒ M=16,a=4`):

| model | `m^2` | `L` | `m=1 lminD` | `m=2 lminD` | `m=3 lminD` | `m=4 lminD` | `lminD` of `A`: `m=1..4` |
|---|---:|---:|---:|---:|---:|---:|---:|
| product | 0 | 4 | 1.000000 | 1.000000 | 1.000000 | 1.000000 | 1.000, 1.125, 1.1875, 1.21875 |
| massive | 1.0 | 4 | 1.063636 | 1.048770 | 1.034823 | 1.027720 | 0.700, 0.958, 1.070, 1.131 |
| massive | 0.25 | 4 | 1.133834 | 1.108687 | 1.090022 | 1.076955 | 0.379, 0.643, 0.823, 0.942 |
| massive | 0.10 | 4 | 1.166941 | 1.145301 | 1.128667 | 1.115577 | 0.198, 0.368, 0.511, 0.632 |
| product | 0 | 8 | 1.000000 | 1.000000 | - | - | 1.000, 1.125 |
| massive | 1.0 | 8 | 1.063636 | 1.049030 | - | - | 0.700, 0.9625 |
| massive | 0.10 | 8 | 1.166873 | 1.140146 | - | - | 0.198, 0.3805 |

(Coefficient truncation: only `m<=4` for `L=4`, `m<=2` for `L=8` was run; the dense `L=4,m=4` `dimN=330` rows use 70 Lanczos iterations and are accurate to residual `<=4e-11`, not interval-certified. At `L=8` `m=2` the maxima are `lmaxD=2.269612` (`m^2=1`) and `2.410906` (`m^2=0.1`), below `c_0=M/n'=4`.)

Observations (`NUMERICAL`): for fixed `m^2, L`, `lambda_min(D_block)` decreases with chaos depth `m` but stays strictly `>1` in all tested rows (`>=1.0277` minimum). At `m=1` the `m^2=1` rows coincide for `L=4,8` to printed precision (`1.063636`), and `m^2=0.1` agrees to `7e-5` (`1.166941` vs `1.166873`). `lambda_max(D_block)` equals `c_0=M/n'=a` (`2` at `L=4`) on chaos `m>=2` and is bounded by `c_0` as required. No fixed-`m` or mass-dependent breakdown of `lambda_min(D_block)>0` appears; a uniform-in-`m,m^2,n,L` lower bound is not claimed.

### 2.3 2D Z2 gauge tube (`NUMERICAL`, exact enumeration + dense algebra)

Model and code: report `z2_gauge_block.py` copied and extended to print `lambda_min(A)` (`src/z2_gauge_block.py`); fine torus `4x2` (16 links), coarse `2x1`, `n'=2`, straight path `b=2`, base-site cubes (4 distinct cube link sets of 8 links, each counted twice among 8 starts), weight `∏_{plaquettes}(1+m sigma_p)` with `m=tanh beta`; 512 gauge orbits, 8 coarse orbits; exact rational/float weights, conditional projections built from exact sums over `2^16` raw configs; dense `504x504` `D_block`, `7x7` coarse `A`. Sanity checks `||T 1||<=3e-15`, projection/idempotence `<=2e-15`, `C^*` identity `<=4e-14`.

`logs/z2_lamD.log` and `logs/z2_lamD_high.log`:

| `m=tanh beta` | `lambda_min(D_block)` | `lambda_max(A)` | `lambda_min(A)` | `kappa` | `R_coh` |
|---:|---:|---:|---:|---:|---:|
| 0.00 | 1.0000 | 2.000000 | 1.000000 | 0 | 0 |
| 0.20 | 1.0016 | 2.000000 | 0.995208 | 0.001595 | 4 |
| 0.50 | 1.0586 | 2.000000 | 0.824176 | 0.055363 | 4 |
| 0.80 | 1.2597 | 2.000000 | 0.220983 | 0.206143 | 4 |
| 0.90 | 1.3144 | 2.000000 | 0.056680 | 0.239220 | 4 |
| 0.95 | 1.3287 | 2.000000 | 0.013886 | 0.247387 | 4 |
| 0.99 | 1.3332 | 2.000000 | 0.000538 | 0.249899 | 4 |

The first four `lambda_min(D_block)` values and `kappa, R_coh` reproduce report's log to all printed digits. New findings: `lambda_min(D_block)` increases monotonically in `m` toward `4/3` (numerical limit), while `lambda_min(A)` decreases toward `0` (consistent with `A` being the coarse cube energy, which degenerates as the flat/zero-plaquette support concentrates at `m->1`). `m=1.0` was not run because the code's exterior pattern table has zero-weight rows at the full-flat limit; `m=0.99` suffices to show the trend. This is a toy/sub-legal torus (fine side 4, cube side 2 wraps), not 4D Wilson.

### 2.4 Wilson `beta_W=0` product-Haar gauge-invariant exact counts and margin (`PROVED`)

Consider compact gauge group `G` (SU(2) or Z2), fine links i.i.d. Haar, straight-path `b=2` block map, base-site cube `V'_x` of side `n'` (`M=2L` fine side, legal torus no short wrap). In the product Peter-Weyl basis of link matrix coefficients, `T` is diagonal on products of link matrix coefficients supported on a link set `S`, with eigenvalue `N_hit(S)/n'^4`, where `N_hit(S)` is the number of cube starts whose base-site block meets `S` (each fixed link belongs to `n'^4` cube starts). `T` commutes with gauge transformations, so it preserves the gauge-invariant subspace `A'`.

Any nonzero gauge-invariant function has a nonzero gauge-orbit average of some nonempty product of link matrix coefficients; gauge invariance requires consistent index contraction at each vertex (trivial representation at each site), so the support `S` cannot be a single link or an open path: its image is a closed walk/Eulerian subgraph; the smallest support is a unit plaquette (4 links based at a 2x2 square of sites, e.g. `(0,0),(1,0),(1,1),(0,1)` in a coordinate plane with all other coordinates fixed). For a unit plaquette with base sites forming a 2x2 block:
- in each of the two plane axes, a cube interval `[x,x+n'-1]` hits two adjacent sites for `n'+1` values of `x` (union of `n'` starts for each site with `n'-1` overlap);
- in each of the `d-2` transverse axes, `n'` values;
so `N_hit = (n'+1)^2 (n')^{d-2}`; in `d=4`, `N_hit=(n'+1)^2 n'^2`, and `N_hit/n'^4=(1+1/n')^2`. Thus every nonzero gauge-invariant nonconstant function has `T>= (1+1/n')^2`, so
\[
T|_{A'_0}\succeq (1+1/n')^2 I,\qquad
D_{\rm block}^{\rm gi}=PTP|_{H_v^{\rm gi}}\succeq (1+1/n')^2 I
\]
since for `f in H_v^{\rm gi}` `langle f,D f rangle=langle f,T f rangle`. Hence `lambda_min(D_block^{gi}) >= (1+1/n')^2 >1` at `beta_W=0`.

**Sharpness via all-fibre plaquette (`PROVED`/checked):** take the unit square in the `x-y` plane with vertices `(1,1),(2,1),(2,2),(1,2)` at `z=w=1`; its four links are the `x`-links based at `(1,1,1,1)` and `(1,2,1,1)`, and the `y`-links based at `(2,1,1,1)` and `(1,1,1,1)`. Each has at least one odd coordinate among the "other" coordinates of its path-link predicate, so none is a straight-path link (`src/exact_checks.py §F` checks all four). Let `h` be the gauge-invariant orbit sum of the unit-plaquette character supported on these four fibre links. At `beta_W=0` fine links are independent Haar; coarse fields are products along path links, disjoint from these fibre links, hence `Qh=E[h|coarse]=E h=0`; thus `h in H_v^{gi}`. `T h=(1+1/n')^2 h` since its support is that unit plaquette. Therefore `D_block h=P T P h=P T h=(1+1/n')^2 h`, giving equality:
\[
\lambda_{\min}(D_{\rm block}^{\rm gi})=(1+1/n')^2 \quad(\beta_W=0,\ \text{base-site cube, legal torus}).
\]
So `alpha_D=(1+1/n')^{-2}<1` at `beta_W=0`; the uniform gauge-invariant margin at `beta_W=0` is strictly better than the full-space `lambda_min(T)=1` (single-link characters are not gauge invariant and are removed by compression).

**Coarse single-plaquette trial at `beta_W=0`:** for `g=chi_{1/2}(partial[0,2]^2)` the 8 fine links have 7 distinct base sites `{(0,0),(1,0),(2,0),(2,1),(1,2),(0,2),(0,1)}` in the `3x3` planar box (report §6). Exact enumeration (`src/exact_checks.py §E`, `n'=4,6,8,10,12`) confirms planar hits `(n'+2)^2-1=(n'+1)(n'+3)`, so
\[
N_{\rm touch}=n'^2(n'+1)(n'+3),\qquad A_0=\frac{N_{\rm touch}}{n'^4}=1+\frac4{n'}+\frac3{n'^2},
\]
matching report/135 and refuting report's erroneous `n'^3(n'+4)`/`1+4/n'` formula (already flagged in report). For `beta_W>0` these are only the `beta_W=0` leading geometry constants; no `beta_W>0` bound on `lambda_min(D_block)` is obtained here.

### 2.5 Exact rational check suite

`src/exact_checks.py` → `logs/exact_checks.log` (**67 PASS / 0 FAIL**, pure stdlib). Coverage:
- §A scalar block families S1/S2 and exponent family;
- §B RP Gaussian constant sector (`kappa=675/3619`, `alpha_D=1472/77`, `beta0=1472/1457`, `S=2/77`, direct `delta^2=E C^2/(S^2D^2)=675/124`, sharpened RHS `=675/124`, `kappa_A=675/69184`);
- §C averaged-projection rational-angle counterexample (`lambda_min=1/5,1/17,1/101,1/10001 -> 0`; exact rational P1,P2 example);
- §D product Gaussian subset cube-hit counts;
- §E Wilson unit-plaquette and coarse-plaquette trial counts for `n'=4..12`;
- §F all-fibre unit plaquette existence/path-link predicate;
- §G vMF radial variance decay (`Var=1/4` at `kappa=0`, decreasing to `5.94e-4` at `kappa=50`; numeric Simpson).

(`convention note`: `logs/gaussian_lamD.log` is the earlier dense-Jacobi run up to `L=4,m=3` and matches the fast table; `logs/gaussian_lamD_fast.log` is the full corrected run.)

---

## 3. vMF / compression lower bound: what works and what fails

### 3.1 Gauge compression (`QUOTE`/`PROVED`; report/207)
For gauge-invariant fine law and equivariant block map, `Q=UU^*`, `T`, `A`, `C`, `D` commute with gauge averaging, and the exact H2 constants live on the gauge-invariant algebra `A'=U A^c ⊕ H_perp`. Pure-gauge modes are absent by definition of H2; compression is an exact identity, not a gain or loss for the inequality on `A'`. Full-space `L^2` extension is stronger (Q8 toy counterexample in report). For the **fibre margin alone**, full-space vs gauge-invariant differ at `beta_W=0`: full-space `lambda_min(T)=1` (single-link characters) while gauge-invariant `lambda_min(T|A')=(1+1/n')^2>1` (our §2.4). This is a genuine gain for `alpha_D` restricted to the relevant gauge-invariant slice at `beta_W=0`; it does not create a bound at `beta_W>0` because physical fibre/curvature modes remain.

### 3.2 Single-link vMF estimates do not give a block fibre margin
For SU(2) Wilson the conditional law of a single fine link given all other links is von Mises-Fisher `p_kappa(U) ∝ exp(kappa x_0(U))`, `x_0=1/2 Tr U`, `kappa=beta_W r`, `|r|<=6` in the v7 convention (`|kappa|<=6|beta_W|`; report corrects a factor-4 normalization in earlier reports). On `SU(2)` class angles `theta`, Haar is `(2/pi) sin^2 theta dtheta`, `x_0=cos theta`; exact/Simpson moments:
- `kappa=0`: `E[x_0]=0`, `Var(x_0)=1/4`;
- `kappa=0.5,5,10,20,50`: `Var(x_0)=0.2424, 0.05094, 0.01411, 0.003649, 0.000594` (strictly decreasing).
So at weak coupling (`beta_W` large, `kappa` large) the single-link law concentrates; its intrinsic variance/Poincaré constants are not uniformly bounded below. At `kappa` bounded, the one-link heat-bath kernel is rank-one with multipliers `I_d/I_1` that are not the Markov heat-bath spectrum (report/197), and block Poincaré does not tensorize. Exact `2x2` averaged-projection counterexample (`§C`): `P_1,P_2` rank-one projections with lines at angles `+-theta/2`; each `I-P_i` has spectrum `{0,1}` (gap 1), while
\[
I-\frac{P_1+P_2}{2}\ \text{has}\ \lambda_{\min}=\frac{1-\cos\theta}{2}=\frac{q^2}{p^2+q^2}\to0
\]
along rational Pythagorean angles (`cos theta=(p^2-q^2)/(p^2+q^2)`; values `1/5,1/17,1/101,1/10001` for `(p,q)=(2,1),(4,1),(10,1),(100,1)`). Therefore an averaged family of projections/conditional expectations can have arbitrarily small `lambda_min` even when every individual projection has unit gap. `T = n'^{-d}Σ_x(I-P'_x)` is exactly such an average, and `D_block=PTP` adds compression; single-link vMF gap does not imply a uniform block fibre margin. A proof of uniform Wilson `lambda_min(D_block)>=lambda_0` must control the block exterior conditional variance (a genuinely multi-link/SSOR-type estimate), not single-link concentration; this is `OPEN`.

### 3.3 What a uniform bound would require
At `beta_W=0` we have exact `lambda_min(D_block^{gi})=(1+1/n')^2` (`>1`, tending to 1 as `n'->infty`), so any uniform `lambda_0>0` for Wilson must be proved at finite `beta_W` by a deformation/contraction or direct block covariance estimate. The exact `2x2` averaged-projection example (`§3.2`) shows a single-link/vMF gap cannot supply it. Massive rows also show `lambda_min(D)>1` but `lambda_min(A)<1`, so Schur-inverse `alpha` and `alpha_D` cannot be identified and a proof of `lambda_min(D)` alone does not supply `lambda_min(A)>=epsilon_parallel` needed for the R2-card wording. `OPEN`.

---

## 4. Block counterexamples catalogue (`PROVED` exact algebra; `COUNTEREXAMPLE`)

All scalar families are exact finite-dimensional PSD blocks `T=[[A,C],[C,D]]` with `A,D>0`; `kappa=C^2/(AD)`, weighted/metric `n'^2 C^2/A`; R_coh for a one-channel family `w` is `||sum w||^2/||w||^2=O(1)`. They are not claimed to be actual Wilson measures; they isolate logical implications.

| # | family (`A`,`C`,`D`) | `kappa` | `n'^2 C^2/A` (`W` metric) | `R_coh` status | `lambda_min(D)` | verdict |
|---:|---|---:|---:|---|---:|---|
| S1 | `1, 1/n', 1/n'^2` | `1` | `1` (`K=1`, W holds) | `O(1)<=C n'^3` | `n'^{-2}->0` | refutes M2 from `(W)` or `R_coh<=C n'^3` without fibre margin; `alpha_D=n'^2->infty` with `kappa=1` persists |
| S2 | `1, 1, n'^2` | `n'^{-2}` | `n'^2` (W fails) | - | `n'^2` | M2 holds, weighted target non-necessary without upper `D` bound |
| exp | `1, n'^{-a}, n'^{-d}` | `n'^{d-2a}` | `n'^{2-2a}` | `O(1)` | `n'^{-d}` | W holds iff `a>=1`; M2 iff `d<=2a-2`; boundary `a=1,d=2` gives `kappa=1,D->0` |
| RP | RP Gaussian constant sector: `A=47/1472`, `D=77/1472`, `C^2=675/1472^2`, `B_c=1/31` | `675/3619` persistent | `n'^2 C^2/A` grows (scalar `C_wc` fails) | `R_coh=N/16` grows | `77/1472` on constant sector | no universal positivity/RP/Gibbs block-law bound; `alpha_D=1472/77` finite yet `kappa` persists; equality `delta^2=675/124` in sharpened `H2_CROSS` bound |
| Z2-A | 2D Z2 4x2 toy (`m->1`) | `kappa->1/4` | - | `R_coh=4` | `D>=1` (`->4/3`) | `lambda_min(D)>0` while `lambda_min(A)->0`; margins separate |
| massive | 1D massive Gaussian `L=4` | `kappa` numeric | W passes tested | - | `D>1` all `m<=4` | `lambda_min(A)<1` (`0.70` at `m^2=1,m=1`); no equivalence with R2 parenthetical |
| PG | product Gaussian all `d,n',L,m` | `kappa<=...` | `W` etc | `R_coh=(2/3)n'^3` at `m=2` | `D=1` exact | positive exact baseline; `alpha_D=1` uniform; also shows raw `R_coh<=C n'^2` fails (`QUOTE` report) |
| vMF | averaged rank-one projections `P_1,P_2` | - | - | - | `lambda_min(I-(P1+P2)/2)=(1-cos theta)/2->0` | single-link/block gap 1 does not imply averaged/block fibre gap |

Exact Fraction checks (`src/exact_checks.py §A,B,C`) reproduce all entries. Note S1 is the requested legal-tower-style abstract counterexample: `(W)` holds with `K=1` and `R_coh=O(1)` while `kappa=1` persists solely because `alpha_D=n'^2->infty`; it demonstrates that `(W)` or `R_coh<=C n'^3` alone cannot imply M2 without a uniform fibre margin. It is an abstract scalar block, not a tensor-product Gibbs measure; existence of a local, non-Wilson, legal-tower Gibbs family with this behavior remains `OPEN` (the RP Gaussian is nonlocal/all-to-all; local Gaussian tests have `lambda_min(D)>=1`).

---

## 5. Replication, referee verdict and fidelity checks

### 5.1 Internal replication (what was independently re-derived)
- **Direct-M2 algebra (`PROVED`, report/135):** `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||<=alpha_D ||A^{-1/2}C^*||^2`; `C^*g=-n'^{-4}Σw_x(g)`; S1/S2 family values and rank-one behavior match report exactly.
- **RP Gaussian (`PROVED` exact Fraction, earlier working reports/135):** `kappa=675/3619`, `alpha_D=1472/77`, `kappa_A=675/69184`, `S=A-C^2/D=2/77`, `beta0=1472/1457`, `delta^2=E C^2/(S^2 D^2)=675/124`, and the sharpened bound (H2_CROSS (1.3)) is an equality (`675/124`). This independently confirms the H2_CROSS equality claim and report §0.6 formula `kappa=f(rho)` at `rho=1/16`.
- **Wilson single-plaquette geometry (`PROVED` exact enumeration):** `N_touch=n'^2(n'+1)(n'+3)`, `A_0=1+4/n'+3/n'^2` for `n'=4..12` (`exact_checks §E`), confirming report/135 and the earlier correction of report.
- **2D Z2 toy (`NUMERICAL`):** first four `lambda_min(D_block), kappa, R_coh` rows reproduce report log; new `lambda_min(A)` data added.
- **Product Gaussian chaos `m=2,3,4` and massive `m<=4`:** our `lambda_min(D_block)` values match the `D`-block entries implicit in earlier working reports tables (`A=D=1+1/(2n')` product second-chaos `D=diag(s,1)` has min1; massive `A=0.70` at `L=4,m^2=1,m=1` matches `1/lminD`? report's `C_A^min=0.94` was `alpha_D`, not `A`; our `lambda_min(A)=0.70` is the coarse-block eigenvalue-no conflict once notation fixed).

### 5.2 Errata / scope notes found
1. **report table header / report clarification:** `C_A^min` is the exact Schur threshold `1/lambda_min(S_V)`, not `1/lambda_min(D_block)`. At Z2 `m=0.5`, `alpha_D=1/lambda_min(D)=0.9446` while exact `C_A^min=1`. Readers should interpret report's `C_A^min=1/lambda_min(D)` as `alpha_D` (or a sufficient denominator bound). No numerical conclusion of report changes.
2. **R2 card parenthetical:** `lambda_min(D_block)>=lambda_0` is not equivalent to `A(g)>=epsilon_parallel ||g||^2`; counterexamples: Z2 toy (`D>=1`, `lambda_min(A)->0`) and massive `L=4,m^2=1,m=1` (`D=1.0636`, `A=0.70`). Any consumer must list both margins separately.
3. **Cube-convention inconsistency (`OPEN` adjudication):** `XAVG_RP` §1.1 line 168 count `n'^3(n'-1)` ("both endpoints in cube") vs base-site count `n'^4` required by report/135 `A_0,N_touch` and `SCHUR_CAPACITY_H2` product baseline `lambda_min(L')=1`. Our exact `beta=0` Wilson bound `(1+1/n')^2` is proved in the base-site convention; under the link-interior convention single-link eigenvalues become `1-1/n'` and the `beta=0` lower bound changes by `O(1/n')` terms. This is a quantifier/convention gap in the literature, not an identified false theorem.
4. **report normalization (quoted):** vMF parameter is `kappa=beta_W|Σ|<=6 beta_W` (`|Σ|` number of plaquettes touching link =6 in 4D), not the factor-4-inflated convention; our vMF `Var` table uses the corrected `SU(2)` Haar measure.
5. **report errata confirmed:** `N_touch=n'^3(n'+4)`, `A_0=1+4/n'` are wrong; correct formulas are `n'^2(n'+1)(n'+3)`, `1+4/n'+3/n'^2` (report's own correction stands). No new numerical error was found in report's 2D Z2 or product/massive tables.

### 5.3 External comparators: fidelity review (`CLAIMED` external; not re-proved here)
- **Piazza-Shen, arXiv:2610.35286** (Jack Piazza, Hao Shen; 2026-10-26; fetched in `the working archive`): proves a **volume-uniform log-Sobolev inequality for 2D SU(N) Wilson at all couplings** via a two-scale disintegration. **Statement fidelity:** this is dimension `2`, all-beta, entropy/LSI, not a 4D cube-average `H2` or a uniform `lambda_min(D_block)` bound. **Transferable mechanism:** the two-scale decomposition of conditional expectations (coarse scale + fibre/flux scale) is conceptually parallel to the coarse/fibre block splitting here; it suggests trying to bound block conditional variances scale-by-scale. **Not transferable:** 2D LSI constants do not control 4D `1/n'^4` cube counting, boundary-layer leakage `D_x` of `M2_SHELL`/`BL_BOUND`, or the 4D `(L/n)^4` normalization; no quantitative `alpha_D` bound in 4D follows. Label `CLAIMED` external; no independent replay attempted in this slot.
- **Nissim, arXiv:2510.22788** (2025-10-26; fetched in `the working archive`): **U(N) lattice Yang-Mills in the 't Hooft regime**, mass gap, unique infinite-volume limit and **large-N** results via a `U(1) x SU(N)` random-environment decomposition. **Statement fidelity:** large-`N`/weak-coupling `'t Hooft` limit, not fixed-`N` (particularly SU(2)) 4D lattice all-`beta` or dyadic-tower uniformity. **Transferable mechanism:** the split into `U(1)` determinant/centre and `SU(N)` adjoint degrees is a possible model for handling centre/toron modes and coarse/fibre decoupling; it does not supply a finite-`N` lower bound `lambda_min(D_block)>=lambda_0`. Label `CLAIMED` external; no transfer of estimates is claimed.
- **Other external material consulted only through report:** Alpöge-Sussman (existence, no gap, no licence; cite only), an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only), Shoal issues #8/#11 (statement fidelity), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law, not weak-coupling fibre margin), `hairer/humanise-yang-mills` (CC-BY-4.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not pure YM), rStation AI preprints (unrefereed, no explicit licence; cite only), arhancanli WIP (no licence; conditional, not mass gap). None gives a verified estimate for 4D SU(2) `lambda_min(D_block)` or `alpha_D`; all remain `OPEN` inputs.

**Verdict:** the strongest verified statements relevant to Opening 14 are the exact `beta=0`/product-Gaussian margins (`lambda_min(D_block)=1`, gauge-invariant Wilson `(1+1/n')^2`) and the exact negative block obstructions; no verified external result closes the 4D weak-coupling uniform fibre margin. Any claim that `lambda_min(D_block)>=lambda_0` follows from positivity/RP, single-link vMF gap, or gauge compression alone is **refuted** by the exact counterexamples in §4/§3.2.

---

## 6. OPEN items and blockers

1. **Actual 4D SU(2) Wilson, weak coupling / along tuning:** prove or refute uniform `lambda_min(D_block)>=lambda_0>0` (`alpha_D<=a_0`) at any `beta_W>0` (especially weak coupling and intermediate non-Wilson tower laws). Current status `OPEN`; only `beta_W=0` exact margin and small-`beta` no counterexample.
2. **Uniform coarse margin:** `lambda_min(A)>=epsilon_parallel>0` (or justified relative version) - fails in Z2 toy as `m->1`; no implication from fibre margin. Needs separate proof; `OPEN`.
3. **Wilson `beta_W>0` single-plaquette/V2 trial:** perturbative expansion of `D_block` on the trial sector (not computed here); `PROOF SKETCH WITH GAPS`/`OPEN`.
4. **Cube convention:** reconcile base-site `n'^4` vs link-interior `n'^3(n'-1)` counts (XAVG_RP vs report/135/SCHUR_CAPACITY); re-express `beta=0` bounds in whichever convention v7 fixes; `OPEN` adjudication.
5. **Block vMF/SSOR covariance bound:** replace single-link vMF with a block exterior conditional-variance estimate; averaged-projection counterexample shows a genuine multi-link/geometry inequality is needed; `OPEN`.
6. **Local non-Wilson legal-tower family with `(W)`/`R_coh<=C n'^3` and `alpha_D->infty`:** S1 is abstract scalar; RP Gaussian is nonlocal/all-to-all; local finite-range witness `OPEN` (product/massive Gaussian and 2D Z2 toys all have `lambda_min(D)>=1`).
7. **RP Gaussian full `D_block` spectrum:** we checked constant sector (`D=77/1472`); full operator spectra on nonzero Fourier modes not computed; `NUMERICAL` gap only.
8. **No breakthrough claim is made; Clay status unchanged (`OPEN`).**

---

## 7. Files and reproduction

All under `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this referee verdict card + results.
- `src/exact_checks.py` → `logs/exact_checks.log` (**67 PASS / 0 FAIL**; pure stdlib; `python3 src/exact_checks.py`).
- `src/gaussian_lamD.py` - dense Jacobi version for small `m` (`logs/gaussian_lamD.log`, `logs/gaussian_lamD_partial_l4_m123.log`); `src/gaussian_lamD_fast.py` → `logs/gaussian_lamD_fast.log` - matrix-free Lanczos version for full `m<=4` table (reuses read-only copies `src/w3295_model.py`, `src/w3295_linalg.py`, `src/massive_theta.py` credited to earlier working reports).
- `src/z2_gauge_block.py` → `logs/z2_lamD.log`, `logs/z2_lamD_high.log` - extended report 2D Z2 `4x2->2x1` block operator with `lambda_min(A)` (an earlier working report geometry/code credited).
- `src/debug_fast.py` - Lanczos/apply operator consistency check (diagnostic only).
- `tables/` - reserved for CSV exports (`gaussian_lamD_fast.log`, `z2_lamD*.log` contain the tables above).

**Bottom line.** Opening 14's actual-Wilson uniform fibre margin remains `OPEN`; the decisive new facts are exact product-Gaussian `lambda_min(D_block)=1` (`alpha_D=1`), exact Wilson `beta_W=0` gauge-invariant `lambda_min(D_block)=(1+1/n')^2`, massive-Gaussian `m<=4` and 2D Z2 evidence `>=1`, the separation of `lambda_min(D_block)` from `lambda_min(A)` (Z2 `A->0`, massive `A<1`), and exact counterexamples showing single-link vMF/compression or positivity/RP alone cannot prove a uniform margin. External comparators Piazza-Shen/Nissim are 2D/all-coupling-LSI and large-N/large-beta respectively; neither transfers a 4D finite-N bound.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
