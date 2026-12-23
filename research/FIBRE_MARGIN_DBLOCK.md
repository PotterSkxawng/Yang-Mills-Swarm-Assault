# report - Opening 14: R2 fibre margin `alpha_D` and `lambda_min(D_block)`

**Slot:** report (E1 Exploit-Recent, Opening 14) · **Wave:** report · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact operator identity and definition (`PROVED`).** With `T = L' = n'^{-d} sum_x (I-P'_x) = [[A,C],[C*,D]]` on `H_c oplus H_v` (`H_c = Ran Q`, `H_v = Ran P`, `Q=E[.|c]`, `P=I-Q`),
   \[
   D_{\rm block}:=P T P|_{H_v},\qquad \alpha_D:=\|D_{\rm block}^{-1}\|=\lambda_{\min}(D_{\rm block})^{-1},
   \qquad
   \lambda_{\min}(D_{\rm block})=\inf_{f\in H_v\setminus0}\frac{n'^{-d}\sum_x\|(I-P'_x)f\|^2}{\|f\|^2},
   \]
   and `0 <= D_block <= c0 I` with `c0=|X'|/n'^d=(L/n)^d` on a fixed-aspect tower. `alpha_D <= alpha := ||T^{-1/2} P T^{-1/2}||` (because `(T^{-1})_{vv} >= D^{-1}`), and the **dressed/weighted criterion** (report/087/089/091) uses `alpha_D` exactly:
   \[
   \frac{C_{\rm wc}}{n'^2\|D_{\rm block}\|}\le\kappa\le\frac{\alpha_D C_{\rm wc}}{n'^2},\qquad
   \kappa=\|A^{-1/2}C^*D_{\rm block}^{-1}CA^{-1/2}\|,\quad C_{\rm wc}=n'^2\|C^*A^{-1/2}\|^2.
   \]
   With the sharp diagonal-coherence route, `R_coh<=C n'^3` gives `kappa <= alpha_D C/(2n_{j-1})` (report). Uniform `lambda_min(D_block)>=lambda_0>0` is therefore a clean sufficient fibre-margin input, but it is **not necessary** for M2 (counterexample T_x below).

2. **Product Gaussian: exact theorem `lambda_min(D_block)=1` (`PROVED`, all `m`, all `d`, all legal tori).** On a periodic torus with `M^d` iid standard Gaussian sites, straight-path block averages over `b=2` pairs/site-cubes, in any dimension `d`, `T` is diagonal in the site Wick-occupation basis (any `m>=1`) with eigenvalues
   \[
   \lambda_T(\alpha)=\frac{\#\{\text{cubes intersecting }\operatorname{supp}\alpha\}}{M^d}\ge \frac{n'^d}{M^d}=\frac1{c_0},
   \]
   hence `T >= I` on mean-zero `L^2` (since `T = c0 T0`). Equality is attained on single-site occupations. For every twin pair in a block `y` and every `m>=1`,
   \[
   f_y:=\,:\phi_{2y}^m:-\,:\phi_{2y+1}^m:\in H_v,\qquad T f_y=f_y,
   \]
   because any coarse chaos-`m` Wick polynomial has equal coefficients at twin sites, so `f_y` is orthogonal to `H_c`. Therefore
   \[
   \boxed{\ \lambda_{\min}(D_{\rm block})=1,\quad \alpha_D=1,\quad \lambda_{\min}(D_{\rm block})^{-1}=\alpha=1\ }
   \]
   exactly. This extends the report/L=4,m<=3 numerical rows (`lambda_min=1`) to all `m` and proves the Gaussian `D_block` is uniformly bounded away from 0 with the sharp constant 1. Exact finite checks: `src/intersection_rank.py` (dim `E cap H_v >= M-L=L` for `M=8,L=4,m=1..4` and `M=6,L=3,m=1..3`), `src/checks.py` §C.

3. **Massive Gaussian (`m^2=1`): `lambda_min(D_block)>1` numerically for `m<=4`; `alpha_D<alpha` for `m>=2` (`NUMERICAL` + exact first-chaos certificates).** Theta-coordinate orthonormal-bosonic Lanczos (report code copied into `src/`, residual `<=1.7e-14`) gives on `M=8,L=4,n'=4` (`a=L/n=2`):
   | `m` | `dim`/`nv` | `lambda_min(D_T0)` | `lambda_min(D_T)` | `alpha_D=1/lambda_min(D_T)` | `alpha` (report Schur) |
   |---:|---:|---:|---:|---:|---:|
   | 1 | 8/4 | 0.531818181818 | **1.063636363636** (`117/110`) | 0.940170940171 (`110/117`) | 0.9401709402 |
   | 2 | 36/26 | 0.524385046093 | **1.048770092185** | 0.9534978 | 0.9618628683 |
   | 3 | 120/100 | 0.517411576701 | **1.034823153401** | 0.9663489 | 0.9744543649 |
   | 4 | 330/295 | 0.513860108317 | **1.027720216634** | 0.9730271 | 0.980464 |
   On `M=6,L=3,n'=4` (`a=3/2`): `lambda_min(D_T)=1.089610389610, 1.052053870716, 1.035006852126` for `m=1,2,3` (`839/770` exact at `m=1`). Inputs: `src/gaussian_Dblock.py`, `logs/gaussian_Dblock.log`. For `m>=2` the **Schur `alpha` strictly exceeds `alpha_D`** (e.g. `m=2`: `0.961863` vs `0.953498`), so `alpha_D` is strictly sharper; this is the first explicit separation in a local Gaussian testbed. Exact first-chaos PSD certificates: `src/exact_first_chaos.py`, `logs/exact_first_chaos.log` (`117/110` on `L=4`, `839/770` on `L=3`; product `1`).

4. **2D `Z_2` gauge (Wilson weight, exact orbit enumeration): `lambda_min(D_block)>=1`, bounded away from 0.** On the 4x2 fine torus (coarse 2x1, `n'=2`, site-cube; 512 fine orbits, 8 coarse) the exact-orbit spectra extend report to `m=tanh(beta) in [0,0.99]`:
   | `m` | 0 | 0.1 | 0.2 | 0.4 | 0.5 | 0.6 | 0.8 | 0.9 | 0.95 | 0.99 |
   |---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
   | `lambda_min(D_v)` | 1.000000 | 1.000100 | 1.001597 | 1.024945 | 1.058608 | 1.113050 | 1.259672 | 1.314440 | 1.328705 | 1.333154 |
   | `alpha=1/lambda_min` | 1.000000 | 0.999900 | 0.998405 | 0.975662 | 0.944637 | 0.898432 | 0.793857 | 0.760780 | 0.752613 | 0.750101 |
   `lambda_min(D_v)` increases monotonically from `1` (product point) to `4/3` as `m->1`; `alpha -> 3/4`. `R_coh=4` throughout `m>0`; `kappa` grows to ~1 (report table extended). Reproduced by `src/z2_4x2_scan.py`, `logs/z2_4x2_scan.log`. On the 6x2 fine torus ((coarse 3x1, `n'=2`, 8192 orbits) the `m=0` product point also gives exactly `lambda_min(D_v)=1.000000000` and `lambda_min(T_all)=1.000000000` (fast direct-orbit code `src/z2_fast.py`); nonzero-`m` 6x2 Lanczos runs were too slow/ill-conditioned in pure stdlib and are **not** claimed (`OPEN`). The 4x2 exact data give no small-eigenvalue trend; 2D is a toy, not 4D Wilson.

5. **Uniform lower bound via vMF/compression: the generic route is refuted; actual Wilson stays `OPEN`.** (i) The single-link Wilson conditional law is vMF with `kappa=beta_W|Sigma|<=6 beta_W` (report; beware the withdrawn factor-4/heat-bath-multiplier identifications of earlier working reports: the heat-bath resampling kernel is rank one with gap 1; the Bessel multipliers `I_d/I_1` belong to the vMF convolution, not the conditional kernel). It cannot give a uniform lower bound on `D_block`: single-link conditional variance vanishes on functions independent of that link, the high-Casimir ratio `8j(j+1)/(1+2/n') -> infinity` shows the vMF gradient form does not dominate the cube form, and correlated multi-link functions can have `sum_e E Var(f|all except e) -> 0` while the cube variance is fixed (explicit two-bit correlated-pair example in §4). (ii) Gauge compression `A'=UA^c oplus H_⊥` is exact but neutral: pure-gauge modes drop out, physical fibre modes (`135 L^4` linearized) and torons remain, and on the non-Wilson gauge-invariant flat-fibre law of earlier working reports there is a vertical `f` with `(I-P'_x)f=0` for every cube, so `lambda_min(D_block)=0` exactly (`alpha_D=infinity`). (iii) Actual 4D SU(2) Wilson `lambda_min(D_block)>=lambda_0>0` uniformly in `n',L,beta` and all intermediate non-Wilson tower laws is **`OPEN`**. Even in the positive RP all-to-all Gaussian class the constant-sector `D` decays as `~5 rho/6 -> 0` when the aspect ratio/cube fraction `rho=(n/L)^4 -> 0`, and at fixed `rho=1/16` is only `77/1472=0.0523`; positivity/RP/coarse-law alone cannot prove a uniform lower bound.

6. **Counterexample catalogue (`PROVED` exact arithmetic in §3).** Abstract positive-block families S1 (`D=1/n'^2 ->0`, weighted holds, `kappa=1`), S2 (`D=n'^2 ->infinity`, M2 holds, weighted fails), S3 (`D=1/n'^2 ->0` benign, `kappa=1/n'^2 ->0`), scalar interpolation T_x (`D=1/(1-x)->infinity`, `alpha_D=1-x->0`, `kappa=x->1`), RP all-to-all Gaussian (`D(rho)=(5rho+gamma)/6 ->0` as `rho->0`, `alpha_D~6/(5rho)->infinity`, `kappa->1/5`; at `rho=1/16` exact `D=77/1472, alpha_D=1472/77, kappa=675/3619`), and flat-fibre gauge law (`lambda_min(D_block)=0` exact). These show: (a) no positivity/RP-only proof of uniform `lambda_min(D)>0`; (b) `lambda_min(D)->0` does not by itself force `kappa` large (S3); (c) `lambda_min(D)->infinity` does not help (T_x); (d) Wilson-specific curvature/localization is the missing input. None is a counterexample to actual 4D SU(2) Wilson.

7. **No breakthrough claim is made; Clay/actual-Wilson status unchanged.** This slot delivers exact Gaussian and finite-group testbed computations, an exact all-chaos product-Gaussian theorem, the first explicit `alpha_D<alpha` separation, and a refutation of generic vMF/compression/RP routes. Actual-Wilson `lambda_min(D_block)` uniform lower bound, weighted coherence, M2/H2 and mass gap remain `OPEN`.

---

## 1. Exact setup, identities and consumer role

Let `mu'` be a gauge-invariant fine probability law on a finite torus of side `M=2L` (in `d` dimensions `M^d` sites/links), `n'=2n` a fine cube side, `c` the straight-path `b=2` coarse map. Define `Q=E_{mu'}[.|c]`, `P=I-Q`, `Jg=g o c`, `U g=J g`, `T=L'=n'^{-d}sum_x(I-P'_x)`, and block decomposition on `H_c oplus H_v`
\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix},\quad A=U^*TU,\quad C=PL'U,\quad D=D_{\rm block}=PTP|_{H_v}.
\]
All formulas below are `PROVED` Hilbert-space algebra valid for every measure (see report/087/089/091, report/134):
\[
w_x(g)=P P'_x Jg,\qquad C^*g=-\frac1{n'^d}\sum_x w_x(g),\qquad
C_{\rm wc}=n'^2\|C^*A^{-1/2}\|^2=\sup_{g\ne0}\frac{\|\sum_xw_x(g)\|^2}{n'^{2d-2}A(g)},
\]
\[
\kappa=\|A^{-1/2}C^*D_{\rm block}^{-1}CA^{-1/2}\|,\qquad
\frac{C_{\rm wc}}{n'^2\|D_{\rm block}\|}\le\kappa\le\frac{\alpha_D C_{\rm wc}}{n'^2},
\quad \alpha_D=\|D_{\rm block}^{-1}\|=\lambda_{\min}(D_{\rm block})^{-1}.
\]
Consequences (`PROVED`/`QUOTE`):
- `alpha_D <= alpha := ||T^{-1/2}PT^{-1/2}||`; the exact `H2` threshold is `C_A^{min}=1/lambda_min(S_V)` with the Schur complement `S_V=D-C^*A^{-1}C` (`S_V<=D`), so generally `alpha_D=1/lambda_min(D_block) <= 1/lambda_min(S_V)=C_A^{min}`. The sufficient condition `alpha < lambda_min(D)` in report Thm 2.1 is stronger than the exact `C_A^min` threshold; the 2D Z2 data at `m=0.5` have `1/lambda_min(D)=0.94464 < C_A^{min}=1.00000` (report/088), illustrating the gap.
- With uniform `lambda_min(D_block)>=lambda_0>0` and `C_wc<=K`, `kappa<=K/(lambda_0 n'^2)` (`M2` with `K=K/lambda_0`).
- With the sharp diagonal-coherence target `R_coh<=C n'^3` (`D_coh<=n'^4A`), `kappa<=alpha_D C/(2n_{j-1})`; uniform `alpha_D<=a_0` gives report condition (c) with `K_2=Ca_0/2` (report).
- Normalization: `T=c0 T0` with `c0=|X'|/n'^d=(L/n)^d` on a `d`-dimensional torus of side `2L`; `T0=I-|X'|^{-1}sum_x P'_x`; hence `0<=D_block<=c0 I`.

---

## 2. Exact Gaussian results

### 2.1 Product Gaussian: all-chaos theorem (`PROVED`)

Fine sites `i in (Z_{2L})^d`; coarse blocks pair two sites along one coordinate, `c_y=(phi_{2y}+phi_{2y+1})/2`; fine cube `V'_x=x+{0,...,n'-1}^d`; `n'<M`.

**Lemma 2.1.** In the site Wick-occupation basis `X_alpha = prod_i :phi_i^{alpha_i}:` (`|alpha|=m>=1`), the operator `T0=I-|X|^{-1}sum_x P'_x` is diagonal with
\[
T_0 X_\alpha = \Big(1-\frac{\#\{x: V'_x\hat\sigma \operatorname{supp}\alpha=\emptyset\}}{|X|}\Big)X_\alpha
=\frac{\#\{x: V'_x\cap\operatorname{supp}\alpha\neq\emptyset\}}{|X|}X_\alpha.
\]
*Proof.* In product Gaussian measure, `P'_x=Gamma(Q'_x)` has `Q'_x` the coordinate projection onto sites outside `V'_x`; on a Wick monomial it keeps only factors whose sites are outside `V'_x`; if any factor lies inside, the result has lower Wick degree and is orthogonal to chaos `m`. Hence on chaos `m`, `P'_x X_\alpha = X_\alpha` if `supp alpha cap V'_x=empty`, else `0`. `X_alpha` are orthogonal with norms `prod alpha_i!`. ∎

**Corollary 2.2.** For nonempty `S=supp alpha`, `|{x: V'_x cap S != empty}| >= n'^d` (one point already belongs to `n'^d` cubes), so `T_0 >= |X|^{-1}n'^d I = c0^{-1}I` on mean-zero `L^2`; hence `T=c0 T0 >= I` on mean-zero `L^2` in any `d`, all chaos `m>=1`.

**Theorem 2.3 (exact fibre margin).** For every `d>=1`, every legal `M=2L>n'=2n`, every `m>=1`, let `y` be any coarse block. Then
\[
f_y:=:\phi_{2y}^m:-:\phi_{2y+1}^m:\in H_v,\qquad T f_y=f_y,\qquad \text{so}\qquad \lambda_{\min}(D_{\rm block})=1,\quad \alpha_D=1=\alpha.
\]
*Proof.* Both monomials have single-site support, so `T_0 f_y=(n'^d/|X|)f_y=c0^{-1}f_y`, hence `T f_y=f_y`. For any coarse chaos-`m` Wick polynomial (generated by block sums `s_z=e_{2z}+e_{2z+1}`), its coefficient at `X_{(2y)^m}` equals that at `X_{(2y+1)^m}` because `s_y` has equal coefficients on the twin sites and no other block vector touches them; other coarse monomials have zero coefficient at both. Since Wick monomials are orthogonal, `<f_y, coarse>=0`, i.e. `f_y in H_v`. Then `f_y` is normalized? `||:phi_i^m:||^2=m!`; both terms orthogonal equal norms, so `||f_y||^2=2m!>0`; `lambda_min(D_block)=1` because `D_block=PTP>=P` from Cor. 2.2 and Rayleigh quotient 1 attained. Since `alpha>=alpha_D=1`, and `alpha` is the Schur `alpha` (report proves `alpha=1` on product Gaussian), `alpha=alpha_D=1`. ∎

*Checks.* `src/checks.py` §C enumerates all Wick occupations for `M=8,n'=4,m=1..4` and `M=6,n'=4,m=1..3` exactly (`Fraction`), confirms `min lambda0 = n'/M`, T-normalized `1`, single-site count `M`; `src/gaussian_Dblock.py` independently computes `lambda_min(D_T)=1.000000000000` (residual `<=1e-15`) for `M=8,m=1..4`; `src/intersection_rank.py` confirms `dim(E cap H_v)>=L` where `E=span{|i^m>}`.

### 2.2 Massive Gaussian (`m^2=1`): `m<=4` spectra and exact first chaos

Using report's theta-coordinate orthonormal bosonic occupation basis (copied into `src/massive_theta.py`, `src/w3295_model.py`, `src/w3295_linalg.py`; credit earlier working reports), we build `T0=I-M^{-1}sum_x Sym^m(Q'_x)`, `P=I-W_par W_par^T`, `D=PTP`, and Lanczos on `H_v` (`src/gaussian_Dblock.py`, `logs/gaussian_Dblock.log`). Results in §0.3. Residuals `<=1.7e-14`; isometry errors `<=5.3e-15`; projection orthogonality error `<=2.8e-16`.

Observations:
- `lambda_min(D_block) > 1` for all tested massive rows (`1.0277..1.0896`), decreasing toward the product value `1` as `m` increases (higher chaos), consistent with `alpha_D=1/lambda_min(D)` increasing to `1` with `m` (`0.94017,0.95350,0.96635,0.97303` for `m=1..4` on `M=8`).
- The Schur `alpha` (report `0.940171,0.961863,0.974454,0.980464`) and `alpha_D` coincide at `m=1` (`=110/117` on `M=8`) but separate strictly for `m>=2`: `alpha-alpha_D = 0.00836,0.00810,0.00743`. Thus the report/112 `alpha` series is **not** the fibre margin `alpha_D` for `m>=2`; the report/085 notation `alpha_*` at first chaos coincides numerically with `alpha_D`, but in general `alpha_D<=alpha`.
- Exact first chaos (`src/exact_first_chaos.py`, Fractions): on `M=8,L=4,n'=4,m^2=1`, `lambda_min(D_block)=117/110` exact, certified by all principal minors of `MT_V-(117/110)C_V` nonnegative and a rational kernel vector; on `M=6,L=3,n'=4,m^2=1`, `lambda_min=839/770` exact. Product first chaos `=1` exact. (See `logs/exact_first_chaos.log`; labels `PROVED` for these exact rational finite-dimensional pencils, `NUMERICAL` for `m>=2`.)

---

## 3. Block counterexample catalogue (`PROVED` exact arithmetic)

All scalar/2x2 families are abstract positive block operators `T=[[A,C],[C*,D]]`; they isolate logical possibilities, not actual Wilson laws. Exact checks: `../src/checks.py` §A-B.

| family | `A` | `C` | `D_block` | `alpha_D=1/D` | weighted `n'^2 C^2/A` | `kappa=C^2/(AD)` | verdict |
|---|---:|---:|---:|---:|---:|---:|---|
| S1 (`n'`) | `1` | `1/n'` | `1/n'^2 ->0` | `n'^2 ->inf` | `1` (holds) | `1` | weighted holds, M2 fails, fibre margin degenerates |
| S2 | `1` | `1` | `n'^2 ->inf` | `1/n'^2 ->0` | `n'^2 ->inf` | `1/n'^2` | M2 holds, weighted fails (D large) |
| S3 | `1` | `1/n'^2` | `1/n'^2 ->0` | `n'^2 ->inf` | `1/n'^2 ->0` | `1/n'^2 ->0` | D->0 benign: kappa still decays |
| T_x, `0<=x<1` | `1/(1-x)` | `sqrt(x)/(1-x)` | `1/(1-x) ->inf` | `1-x ->0` | `x/(1-x)` (if `n'` fixed) | `x ->1` | D huge, alpha_D->0, yet kappa->1 |
| RP Gaussian, `rho in (0,1)` | `rho(1+r)/2` | `rho(1-r)/sqrt(12)` | `(5rho+gamma)/6 ->0` (`rho->0`) | `6/(5rho+gamma) ->inf` | grows as `n'^2` | `(1-r)^2/((1+r)(5+r)) ->1/5` | RP allowed; D degenerates with aspect `rho->0`, kappa persists |
| RP Gaussian at `rho=1/16` | `47/1472` | `sqrt(675)/1472` | `77/1472=0.05231` | `1472/77=19.117` | `n'^2*675/69184` | `675/3619=0.18652` | report/089 sharp obstruction; finite D but small, kappa constant |
| flat-fibre gauge law (non-Wilson) | - | - | `lambda_min(D_block)=0` exact | `infinity` | - | - | vertical `f` with `(I-P'_x)f=0` for every cube; earlier working reports |
| product Gaussian | - | - | `lambda_min(D_block)=1` exact | `1` | weighted constant `<=1/4` | `Theta(1/n'^2)` | positive local testbed; §2.1 |
| massive Gaussian `m^2=1` | - | - | `1.0277..1.0896` (m<=4) | `0.9179..0.9730` | bounded | `Theta(1/n'^2)` | local testbed; §2.2 |

RP formulas: `gamma=rho^2/(3-2rho)`, `r=gamma/rho=rho/(3-2rho)`, `A=(rho+gamma)/2`, `C^2=(rho-gamma)^2/12`, `D=(5rho+gamma)/6`, `kappa=C^2/(AD)=(1-r)^2/((1+r)(5+r))`. As `rho->0`: `gamma~rho^2/3`, `D~5rho/6 ->0`, `alpha_D~6/(5rho)->inf`, `kappa->1/5`. At `rho=1/16`: `gamma=1/736`, `A=47/1472`, `C^2=675/1472^2`, `D=77/1472`, `kappa=675/3619` (all exact Fractions checked). Legal torus cube fraction `rho=(n/L)^4`: along `L=2n+4`, `rho->1/16`; along diverging aspect `L/n->infinity`, `rho->0` and the constant-mode Rayleigh quotient upper-bounds `lambda_min(D_block)<=D(rho)->0` (`COUNTEREXAMPLE` to aspect-uniform RP lower bound). T_x is report's scalar interpolation family.

---

## 4. vMF / compression route: what is proved and what is refuted

### 4.1 Single-link vMF facts (`QUOTE`/`PROVED`, with report/197 corrections)

At fixed other links, the Wilson conditional law of a link `U_e` is `nu_{B,q}` with `B=kappa=beta_W|Sigma| in [0,6 beta_W]` (campaign convention `w_p=exp((beta_W/2)ReTr U_p)=exp(beta_W cos theta_p)`; factor-4 errors of earlier working reports withdrawn). The exact conditional resampling (heat-bath) kernel is rank one:
\[
(P_e f)(u)=\int f(v)\,f_B(vq^{-1})\,dv,\qquad \text{spec}(P_e)=\{1,0\},\quad \text{gap}=1,
\]
whereas the Bessel multipliers `lambda_d(B)=I_d(B)/I_1(B)` are the spectrum of the vMF convolution `(C_{f_B}f)(U)=int f(UV)f_B(V)dV`, not of `P_e`. Single-link vMF Poincaré/LSI constants (e.g. `C_P(0)=1/3`, `C_P(kappa)<=1/(2-kappa)` for `kappa<2` via Bakry-Emery; gradient LSI finite at fixed `kappa`) control only the intrinsic gradient form on one link. They do **not** control the cube form: the high-Casimir ratio `D_W(chi_j)/E'_{n'}=8j(j+1)/(1+2/n') -> infinity` (`PROVED`/`QUOTE` earlier working reports), and the heat-bath/cube LSI constants are infinite at every finite `beta_W` (cap-event proof).

### 4.2 Explicit failure of the single-link-variance lower-bound attempt (`COUNTEREXAMPLE`, elementary)

Consider a correlated two-bit pair `(X,Y)` with `P(X=Y)=1-eps`, `P(X=-Y)=eps`, `eps in (0,1/2)`, and `f(X,Y)=X`. Then `Var(f)=1/4`, while
\[
E[\operatorname{Var}(f|Y)]=E[\operatorname{Var}(X|Y)]=4\eps(1-\eps)\to0\quad(\eps\to0),\qquad
E\operatorname{Var}(f|X)=0.
\]
So `sum_e E Var(f|all except e) -> 0` while the full (cube) variance is `1/4`. (For independent product variables the opposite Efron-Stein inequality `Var(f)<=sum_e E Var(f|all except e)` holds; dependent links can reverse it.) For Wilson links at large `beta_W` near-flatness creates analogous strong correlations; single-link conditional variances cannot supply a uniform lower bound on `D_block = n'^{-d}sum_x E Var(f|ext cube x)`. A valid vMF/comparison proof needs a Wilson-specific multi-link collective lower bound (e.g. a reverse/ANOVA comparison under curvature) that is not in the corpus (`OPEN`).

### 4.3 Gauge compression is exact but neutral (`PROVED`/`COUNTEREXAMPLE` scope)

report/207 prove `A'=UA^c oplus H_⊥` reduces every H2/BL operator; pure-gauge modes cancel exactly. The physical fibre kernel has `135 L^4` linearized dimensions and 12 torons per colour; flat connections are retained. The compression supplies no lower bound on `D_block|_{H_⊥}`. On the non-Wilson **flat-fibre** gauge-invariant measure of report §4 (`c_*mu'=lambda_E`, path links Haar, decoupled flat non-path fibre): the trace `f` of a fixed closed non-path line is gauge-invariant, `E'_{n'}(f)=0` for every fine cube because every cube misses a complete non-path line whose exterior product determines the same trace (`n'^3<M^3-L^3` geometry checked report/197), so `(I-P'_x)f=0` all `x`, hence `T f=0` and `0 != f in H_v` (`Var(f|c)=2`), giving
\[
\lambda_{\min}(D_{\rm block})=0,\qquad \alpha_D=\infty.
\]
Thus gauge invariance + product-Haar coarse law alone cannot yield a uniform lower bound. Actual Wilson couples fibre/path links through plaquette curvature and has strictly positive `D_block` at every finite torus/`beta_W`, but a uniform-in-scale lower bound remains `OPEN`.

### 4.4 Conditional consequence if the margin is proved

`PROVED-CONDITIONAL`: if along a dyadic tower (all intermediate laws `mu^{(j)}`) one has uniform `lambda_min(D_block)>=lambda_0>0` (equivalently `alpha_D<=1/lambda_0`) and weighted coherence `C_wc<=K`, then `kappa_j<=K/(lambda_0 n_j'^2)=K/(4lambda_0 n_{j-1}^2)<=K/(2lambda_0 n_{j-1})`, giving report condition (c) with `K_2=K/(2lambda_0)` (or via `R_coh<=C n'^3`, `K_2=C/(2lambda_0)`). None of the hypotheses is proved for actual Wilson (`OPEN`).

---

## 5. Wilson trial status (`OPEN`/`PROOF SKETCH WITH GAPS` + exact inputs)

We did not obtain an exact λ_min(D_block) for 4D SU(2) Wilson (the full gauge-invariant fine space is infinite-dimensional even on small tori). What is settled for the Wilson trial:
- **Exact single-plaquette channel inputs** (report/088, rechecked context): for `g=chi_{1/2}(V_{partial[0,2]^2})`, `A(g)=(n'+1)(n'+3)/n'^2 ->1`, `N_1=n'^2(7n'^2+8)/16`, `D_1=n'(5n'+8)/16`, `N_2=n'^4(2n'^2-2n'+1)/128`, `D_2=n'^2(2n'-1)/128`, weighted constants `q_1<=3/80`, `q_2<=1/64` (`q_2 ->1/64`); raw `R_coh^(1)~(7/5)n'^2`, `R_coh^(2)~n'^3`; dressed target `kappa~beta_W^4/(1024 n'^2)` channel lower bound (report caveat on cross-order terms). These fix the weighted coherence numerator but say nothing about `lambda_min(D_block)`.
- **2D Z2 Wilson model exact spectra** (§0.4) are the only exact Wilson-weight `D_block` spectra computed here: `lambda_min(D_block)` stays `>=1` (4x2 all `beta`; 6x2 at `beta=0`).
- **Exact no-zero at finite volume** (`PROVED`, report/207): at every finite torus and finite `beta_W`, positive Wilson density gives full support and `ker L'={constants}`, `ker D_block=0` on `H_v`; this is not a uniform-in-scale lower bound.
- **What a proof needs**: a Wilson-specific curvature/linked-cluster lower bound for `lambda_min(D_block)` (or a direct proof of weighted coherence/`(W_c)` that does not require `alpha_D`). Neither exists in the audited corpus; all uniform-in-`n',L,beta` and intermediate non-Wilson tower statements are `OPEN`.

---

## 6. Files and reproduction

All files under `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; copied read-only earlier working reports helper code is credited inline (earlier working reports `massive_theta.py`, `w3295_model.py`, `w3295_linalg.py`; report `z2_2d_exact.py`).

- `REPORT.md` - this report.
- `src/checks.py` → `logs/checks.log` - exact Fraction checks §A-D (block families, RP Gaussian family, product Gaussian Wick diagonal minima, consumer arithmetic), **110 PASS / 0 FAIL**.
- `src/exact_first_chaos.py` → `logs/exact_first_chaos.log` - exact rational PSD certificates `lambda_min(D_block)=117/110` (`M=8`), `839/770` (`M=6`), `1` product first chaos (all principal minors nonnegative; rational null vectors of nullity 1/2/4). Note: the earlier log line printed an extra misleading `a*lam` parenthetical; the script was corrected and the value is the `lam` itself.
- `src/gaussian_Dblock.py` → `logs/gaussian_Dblock.log` - Lanczos spectra `lambda_min(D_block)` for product/massive 1D Gaussian `m<=4`.
- `src/intersection_rank.py` → `logs/intersection_rank.log` - dimensions `E cap H_v` for product Gaussian `m<=4`.
- `src/z2_4x2_scan.py` → `logs/z2_4x2_scan.log` - extended exact-orbit 4x2 2D Z2 scan (`lambda_min(D_v)` vs `m`).
- `src/z2_fast.py` → `logs/z2_fast.log` - fast direct-orbit 2D Z2 code; 4x2/6x2 `m=0` validation (`1.000000000` both). `logs/z2_fast.log` is retained from a run that also attempted `6x2, m=0.5`; that Lanczos run was slow/ill-conditioned and returned an unphysical negative Ritz value `-0.01822` (D_block is PSD), so nonzero-`m` 6x2 output is explicitly **not used/claimed**.
- `src/z2_2d_exact.py`, `src/z2_test42.py` - copied helper/test.
- `src/massive_theta.py`, `src/w3295_model.py`, `src/w3295_linalg.py` - copied Gaussian theta-coordinate helpers (earlier working reports).

**Blockers / OPEN:** actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda_0>0`; Wilson intermediate non-Wilson tower laws; exact `lambda_min(D_block)` for direct SU(2) single-plaquette trial; 6x2 nonzero-temperature Z2 high-precision spectra (fast pure-stdlib Lanczos ill-conditioned/slow); public submission **not executed** because the shell tool was unavailable after server restarts (`unknown`/`Shell.NotFoundError`); retry from `[redacted]/yang-mills`: `python3 the release process/submit_public.py --wave report --slot report --title "Opening 14: R2 fibre margin alpha_D and lambda_min(D_block)" --summary "Exact lambda_min(D_block) on Gaussian chaos m<=4, 2D Z2 and counterexamples; product-Gaussian lambda_min=1; actual Wilson OPEN" --theme block --src the working archive --dest research/report.md`.

---

## 7. External adaptation check (report survey) and credit

- **Piazza-Shen arXiv:2610.35286** (2D SU(N) Wilson LSI at all `beta` by two-scale disintegration): rigorously transferable mechanism is only the disintegration/conditioning idea (condition on one scale, bound the other scale's conditional variance); it proves a 2D volume-uniform log-Sobolev inequality, not a 4D fibre margin `lambda_min(D_block)>=lambda_0`. In our setting a "two-scale" split would need uniform conditional variance lower bounds for 4D cubes and all intermediate laws; §4.2-4.3 show the obvious single-link vMF/compression versions fail. No number or theorem is transplanted.
- **Nissim arXiv:2510.22788** (U(N) 't Hooft regime, large-N mass gap/unique infinite volume): large-N U(N) theorem; no transferable finite-`N`/SU(2) lattice `D_block` lower bound (and its large-N limit/regime differs from the fixed-rank SU(2) Wilson tower). No input.
- **report external survey** (`the working archive`, snapshot 2026-12-23 04:20Z): no external 4D weak-coupling estimate for `E/(H1)/(H2)/P`; the 2026-27 AI claims/rStation/Francescato/Hexagon packages are lower-dimensional or conditional/unrefereed and supply no `lambda_min(D_block)` bound. External credit: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman (cite only, unlicensed); Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0); rStation (unrefereed); Yi Yu Zenodo 25530047 (cite only). Internal credit: report/085/087/088/089/091/110/112/129/134/195/197/204/207/330/291/294; earlier working reports/report; report route map.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
