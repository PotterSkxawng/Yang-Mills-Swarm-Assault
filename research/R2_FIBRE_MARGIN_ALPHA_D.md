# report - B2 Breach-Independent: R2 fibre margin `alpha_D` and `lambda_min(D_block)`

**Slot:** report (Opening 14 / R2, role B2 Breach-Independent) · **Date:** 2026-12-23

---

## 0. Verdict at a glance

1. **Target status: `OPEN` for actual 4D SU(2) Wilson.** No uniform lower bound `lambda_min(D_block) >= lambda_0 > 0` (equivalently uniform upper bound `alpha_D = ||D_block^{-1}|| <= a_0`) is proved for actual Wilson along the dyadic tower, all legal tori and all intermediate laws, and none is refuted for local Wilson. The `(W_c)` consumer still needs this independent fibre margin (an earlier working report, an earlier working report). What is new here is exact finite-model data, an exact product-Gaussian theorem, a sharp Wilson `beta_W=0` bracket, an exact counterexample in the reflection-positive Gaussian class, and a proof that the single-link vMF route as stated loses a factor `n'^d` and cannot yield an `n'`-uniform lower bound.

2. **Exact product-Gaussian theorem (`PROVED`, all chaos `m >= 1`, 1D and d-dimensional product measure with cube blocking).**
   Let `T = n'^{-d} sum_x (I - P'_x)` with `P'_x` conditional expectation given exterior of cube `x`. In the iid product-Gaussian Wick basis, a nonconstant Wick monomial with site support `S` is an eigenfunction of `T` with eigenvalue
   \[
   \lambda_T(S)=N_{\rm touch}(S)/n'^d \ge 1,
   \]
   because each site belongs to exactly `n'^d` cube anchors, with equality iff `support(S)` is a single site. Hence `T >= I` on constants-perp, and `D_block = P T P|_{H_v} >= I`. For every chaos degree `m >= 1` (checked explicitly `m=1..4`), on each coarse block `{2e,2e+1}` the two single-site Wick monomials `\phi_{2e}^m, \phi_{2e+1}^m` both have `T`-eigenvalue `1`, while the coarse block variable `c_e=(phi_{2e}+phi_{2e+1})/\sqrt2` spans only one direction in chaos `m`; therefore `H_v` contains a nonzero `T=1` vector in every chaos `m >= 1`. Consequently
   \[
   \boxed{\ \lambda_{\min}(D_{\rm block})=1\quad\text{for the product Gaussian, every }m\ge1,\ L,\ n'.\ }
   \]
   (`lambda_min(A)>=1` globally, with `lambda_min(A)=1` attained in chaos `m=1`; for probability Gaussian per-chaos `m>=2`, `lambda_min(A)>1`, e.g. SDPI values `1.125, 1.1875, 1.21875` at `m=2,3,4`, `L=4,n'=4`.) This rules out product-Gaussian counterexamples and gives a sharp baseline constant `lambda_0 <= 1` (uniform lower bound cannot exceed `1` in the tested product class).

3. **Massive 1D Gaussian chaos `m<=4` (`L=4,n'=4,M=8,a=2,m^2=1`) - exact overlap target computed for the first time (`NUMERICAL`, m=1 exact rational).** We extracted `D_block` (not the Schur `alpha` of report) from the exact cached chaos operators:
   | `m` | `lambda_min(D_block)` (SDPI) | `alpha_D=1/lambda_min(D)` | report `alpha=||T^{-1/2}PT^{-1/2}||` | `lambda_min(A)` SDPI | `lambda_max(A)` SDPI |
   |---:|---:|---:|---:|---:|---:|
   | 1 | `1.0636363636 = 117/110` | `0.9401709402 = 110/117` | `0.9401709402` | `0.700000` | `1.063636` |
   | 2 | `1.0487700922` | `0.9534978233` | `0.9618628683` | `0.957970` | `1.743223` |
   | 3 | `1.0348231534` | `0.9663486913` | `0.9744543935` | `1.069688` | `1.878334` |
   | 4 | `1.0277202166` | `0.9730274678` | `0.9804630034` | `1.131130` | `1.996995` |
   **Correction/qualification:** report's `alpha=(1/a)/lambda_min(Schur S)` is `||T^{-1/2}PT^{-1/2}|| = lambda_max((T^{-1})_{VV})`, which is the Schur/Riesz `alpha`, NOT `alpha_D=1/lambda_min(D_block)`; because `S = D - C^*A^{-1}C <= D`, one has `alpha_D <= alpha` (strict at `m=2,3,4` here), and `lambda_min(D_block) >= 1/alpha`. All values satisfy `lambda_min(D_block) in [1.0277,1.0637] > 1`, `alpha_D in [0.9402,0.9730] <= 0.9805`, `lambda_min(A)>0`; no `n'`-uniform danger appears in this model.

4. **First-chaos Fourier reduction for 1D scalar Gaussian (`PROVED` reduction; `NUMERICAL` formula checks).** For a translation-invariant 1D scalar Gaussian with cube length `n'`, let `S=(A_cube)^{-1}` with `A_cube=tridiag(-1,2+m^2,-1)` and `R(k)=T(k)/C(k)`, `T(k)=(1/n')\sum_{a,b=0}^{n'-1}S_{a,b}\cos(k(a-b))`, `C(k)=1/(m^2+2-2\cos k)`. The coarse block subspace mixes Fourier modes `k` and `k+\pi`; the vertical complement contains one direction per pair and its Rayleigh quotient is
   \[
   Q(k)=\sin^2(k/2)\,R(k)+\cos^2(k/2)\,R(k+\pi),\qquad
   \lambda_{\min}(D_{\rm block})=\inf_k Q(k).
   \]
   Thus the low-momentum singularity `C(k)\to\infty` is multiplied by `\sin^2(k/2)` while `P\phi_k` is dominated by the `k+\pi` alias; **there is no `L\to\infty` or `m\to0` collapse** in this scalar first-chaos model. Exact/numeric: at `m^2=0`, `min Q=(n'+2)/(n'+1)` (`4/3,6/5,10/9,18/17` for `n'=2,4,8,16`; `n'=2` verified trigonometrically, general formula `NUMERICAL` on grids); at `m^2=1,n'=4`, `min Q=117/110=1.063636...` matching the exact massive `m=1` rational value. Massless regime gives `lambda_min(D_block)>1`, increasing as `n'` grows to `1`.

5. **2D `Z_2` gauge exact small-torus spectra (`NUMERICAL`, exact orbit enumeration/conditional expectations, site-cube `n'=2`, Wilson `prod_p(1+mU_p)`, `m=tanh beta`; independent rerun of report plus new `m` points).**
   | torus | `m` | `lambda_min(D_block)` | `alpha_D=1/lambda` | `R_coh` |
   |---|---:|---:|---:|---:|
   | `2x2` | 0 | `1.0000000000` | `1.0000000000` | 0 |
   | `4x2` | 0 | `1.0000000000` | `1.0000000000` | 0 |
   | `4x2` | 0.2 | `1.0015974400` | `0.9984051077` | 4 |
   | `4x2` | 0.5 | `1.0586080586` | `0.9446366782` | 4 |
   | `4x2` | -0.5 | `1.0586080586` | `0.9446366782` | 4 |
   | `4x2` | 0.8 | `1.2596723908` | `0.7938572023` | 4 |
   | `4x2` | -0.8 | `1.2596723908` | `0.7938572023` | 4 |
   | `4x2` | 0.95 | `1.3287047418` | `0.7526126524` | 4 |
   | `4x2` | -0.95 | `1.3287047418` | `0.7526126524` | 4 |
   | `4x2` | 0.99 | `1.3331538339` | `0.7501009820` | 4 |
   On these tori `1 <= lambda_min(D_block) <= 4/3`; `m` and `-m` agree numerically (expected `Z_2` gauge/link-sign symmetry); larger `6x2`/`8x2` exact-orbit runs were stopped (orbit `2^17`/`2^33` and raw enumeration infeasible in pure stdlib/time); no 2D counterexample found. 2D is confining/dual-Ising and cannot test 4D `n'^3` coherence, but the fibre margin stays `O(1)`.

6. **1D Ising ring (`NUMERICAL` matrix-free Lanczos on exact 2^M state space; block-sum coarse variable `c_y=sigma_{2y}+sigma_{2y+1}`).** `lambda_min(D_block)=1.0000000000` exactly at `beta=0` for all tested `(M,n')`, and increases with `beta`: `M=4,n'=2`: `1.1696,1.3027,1.3327,1.3333` at `beta=0.5,1,2,4`; `M=6,n'=2`: `1.2333,1.4049,1.4786,1.4850`; `M=8,n'=4`: `1.1155,1.2268,1.2233` at `beta=0.5,1,2`. No low-temperature decay; plain local ferromagnetic Ising with block-sum coarse variable also sits above `1`.

7. **Wilson exact `beta_W=0` bracket (`PROVED`, product Haar gauge theory).** At `beta_W=0` on any finite torus and any legal cube, the Peter-Weyl link-character tensor basis gives `T_0 >= I` on constants-perp (for every nonempty link support `S`, `lambda_T(S)=N_touch(S)/n'^4 >= 1`; equality on single-link supports). Since `H_v` is orthogonal to constants and `P` is orthogonal projection, `D_0 = P T_0 P|_{H_v} >= I`; hence `lambda_min(D_block)>=1` and `alpha_D<=1`. Conversely, the exact `V_2` odd-6 vertical vector `z_2=-(1/(16 n'^4))\sum_{i=L,R,B,T} m_i chi_{h_i}` is a linear combination of four orthogonal 6-link residual-loop characters, each an exact `T_0,D_0` eigenfunction with eigenvalue `c_h(n')=1+3/n'+1/n'^2` (an earlier working report/an earlier working report, rechecked); `P_0 chi_{h_i}=chi_{h_i}`, so `z_2` is an exact eigenvector of `D_0` in gauge-invariant `H_v`. Therefore
   \[
   \boxed{\ 1\le \lambda_{\min}(D_{\rm block})\le c_h(n')=1+\frac3{n'}+\frac1{n'^2}\longrightarrow1\ }
   \]
   at `beta_W=0` (for every `n'`; e.g. `c_h=1.8125,1.2656,1.1133` at `n'=4,8,16`). For the coarse single-plaquette trial, `A_0=1+4/n'+3/n'^2`, `N_2=n'^4(2n'^2-2n'+1)/128`, weighted `V_2` ratio `q_2=N_2/(n'^6 A_0)=(2n'^2-2n'+1)/(128(n'+1)(n'+3))<=1/64` (checks `checks.py §F`). For `beta_W != 0` on a fixed finite torus, `lambda_min(D_block)>0` follows from positivity of the finite Wilson density (`ker T_0={constants}`, `report/207`); no explicit uniform Wilson formula is proved.

8. **Exact reflection-positive Gaussian counterexample (`PROVED`/`COUNTEREXAMPLE` in nonlocal RP Gaussian class; upgrades abstract S1).** For the report dense reflection-positive Gaussian block/fibre law (`N` blocks, cube fraction `rho=V/N`, `gamma=rho^2/(3-2rho)`), the exact constant vertical block is `D=(5rho+gamma)/6` (with `A=(rho+gamma)/2`, `C=(-rho+gamma)/sqrt(12)`); at `rho=1/16`, `D=77/1472`, `alpha_D=1472/77`, `kappa=675/3619`, `K_leak=675/69184`. As `rho -> 0^+`, `gamma~rho^2/3` and
   \[
   \lambda_{\min}(D_{\rm block})\le D=(5\rho+\gamma)/6\to0,\qquad
   \alpha_D\ge 6/(5\rho+\gamma)\to\infty,
   \]
   so **`alpha_D` is not uniformly bounded on the reflection-positive Gaussian class and no positivity/RP/coarse-law-only lower bound exists** (locality/product structure is indispensable; report §4 / report §3). Abstract S1 (`A=1,C=1/n',D=1/n'^2`: weighted `=1`, `kappa=1`, `alpha_D=n'^2->\infty`) and S2 (`A=1,C=1,D=n'^2`: `kappa=1/n'^2`, weighted quotient `n'^2->\infty`) remain the minimal algebraic counterexamples; both checked in `checks.py §A`. For actual Wilson, no local counterexample was found (2D Z2/1D Ising/1D Gaussian all have `lambda_min>=1` in tested windows); whether local finite-range Gibbs can fail uniformly in `beta/L` is `OPEN`.

9. **vMF/compression lower-bound audit (`PROVED` inequality + negative loss; `OPEN` closure).**
   - *Compression:* `A'=U A^c \oplus H_\perp` is an exact reducing decomposition for `T,Q,P'_x` (`report/207`). Pure-gauge modes are absent from `H_v`; compression removes only the pure-gauge sector and supplies no numerical lower bound on the physical fibre sector (`H_\perp`, linearized `135 L^4` modes, physical torons). Under gauge compression `D_block` splits as a direct sum; a full-space lower bound implies the invariant one, but not conversely without controlling the pure-gauge summand.
   - *Single-link vMF/Glauber bound:* for any fine Gibbs law and any `f`, nested conditional expectations (`ext_x \subset F_{-e}` for every link `e` in cube `x`) give the pointwise-in-mean inequality `E Var(f|ext_x) >= E Var(f|F_{-e})`; averaging over `e` in the cube and summing over anchors yields
     \[
     \langle f,Tf\rangle = E'_n(f) \ge n'^{-d}\,\mathcal E_{\rm HB}(f),\qquad
     \mathcal E_{\rm HB}(f)=\sum_e E[\operatorname{Var}(f\mid \text{all links except }e)].
     \]
     On one-link modes of the product measure this is sharp with exact loss `n'^d` (`T`-energy `||f||^2` versus `n'^{-d}||f||^2`; `checks.py §G`), so even a uniform single-link vMF/Poincaré bound `\mathcal E_{\rm HB}(f) >= g||f||^2` would only give `lambda_min(D_block)>=g/n'^d -> 0` and cannot prove an `n'`-uniform margin. A valid vMF route would need a *block/multi-link* Poincaré inequality with an extra `n'^d` gain (`\mathcal E_{\rm cube}` directly), not supplied by single-link vMF. In addition, vMF concentration at weak coupling (`kappa_e ~ beta_W * |sum plaquettes|`) makes single-link constants degrade as `1/kappa`, and the global single-link Glauber spectral gap is not uniform (Dobrushin fails for `beta_W >= 8/3`; `STOCHLOC` barrier). Hence the vMF/compression route is **refuted as a uniform lower-bound proof as stated**; the exact missing input is a block-level Poincaré/variance lower bound on `H_v` (or the uniform fibre margin itself), `OPEN`.
   - *Quantifier check:* `lambda_min(D_block)>0` at each fixed finite torus/beta is `PROVED` (positive continuous Wilson density; `report/207`), but `inf_{L,n',beta,j} lambda_min(D_block)>=lambda_0>0` along the tower/intermediate non-Wilson laws is not proved; the `n'`-uniform target cannot have `lambda_0>1` (product Gaussian gives `<=1`, Wilson `beta_W=0` gives `<=1+3/n'+1/n'^2 ->1`), so `lambda_0=1` would be the maximal possible universal constant in the tested classes.

---

## 1. Setup and exact operator dictionary (`QUOTE`/`PROVED`)

For fine torus `Lambda_{2L}`, cube side `n'` (`n'=2n` dyadic), `P'_x=E[·|ext_x]`, conditional expectation given links outside cube `x`, and `Q=E[·|c]` coarse-block conditional expectation with `P=I-Q`:
\[
T=\frac1{n'^4}\sum_{x\in\Lambda_{2L}}(I-P'_x)
=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}
\quad\text{on }H_c\oplus H_v ,
\]
where `A=Q T Q`, `C=Q T P`, `C^*=P T Q`, `D_block=D=P T P|_{H_v}` and `H_v=(U H_c)^\perp`. Then
\[
\alpha_D:=\|D_{\rm block}^{-1}\|=\frac1{\lambda_{\min}(D_{\rm block})},\qquad
\kappa=\|A^{-1/2}C D_{\rm block}^{-1}C^*A^{-1/2}\|\le \alpha_D\,\frac{K_W}{n'^2},
\]
with weighted ratio `K_W=sup_g ||\sum_x w_x(g)||^2/(n'^6 A(g))` (an earlier working report, an earlier working report, an earlier working report, an earlier working report). The Schur/Riesz parameter `\alpha:=\|T^{-1/2}PT^{-1/2}\|=\lambda_{\max}((T^{-1})_{VV})=1/\lambda_{\min}(S)`, `S=D-C^*A^{-1}C`, satisfies `\alpha_D <= \alpha` (because `S <= D`). report's chaos table reports `\alpha`, not `\alpha_D`; our `massive_chaos_D.py` extracts `D_block` directly in the higher-chaos Fock basis and confirms the strict gap at `m=2,3,4`.

`D_block` is the vertical (fibre) energy form: for `f \in H_v`, `<f,D_block f>=<f,T f>=E'_n(f)`; `lambda_min(D_block)` is the optimal fibre-spectral constant, while `A` is the coarse pullback form. The consumer chain (an earlier working report, Cor. 102) needs `alpha_D` uniform along the dyadic tower and all intermediate non-Wilson laws; without it `(W)` is only a sufficient strengthening of M2 (an earlier working report S1/S2).

---

## 2. Exact testbed computations

### 2.1 Product Gaussian (all chaos; proof and finite checks)

Let fine sites carry iid standard Gaussian variables `\phi_x`, block `b=2` variables `c_e=(\phi_{2e}+\phi_{2e+1})/\sqrt2`, cubes `V_x={x,...,x+n'-1}` (1D; the support argument is dimension-independent for product cube blocking). In the orthogonal Wick basis `\{\phi_S\}` (or orthonormal occupation basis), `P'_x` kills any monomial whose support intersects `V_x` and fixes monomials supported outside `V_x`; therefore
\[
T\phi_S=\frac{N_{\rm touch}(S)}{n'^d}\phi_S,\qquad
N_{\rm touch}(S)=|\{x:V_x\cap S\neq\emptyset\}|.
\]
Every site belongs to `n'^d` anchors, so `N_touch(S) >= n'^d`, with equality iff `support(S)` is a single site. Hence `T>=I` on constants-perp and `D_block=P T P|_{H_v}>=I`. In every chaos `m>=1`, the subspace spanned by single-site monomials `\phi_{2e}^m,\phi_{2e+1}^m` per block is `T=1`; `Q` maps it into a one-dimensional coarse direction per block (the degree-`m` block variable), so its `Q`-orthogonal complement is a nonzero `T=1` subspace inside `H_v`. Thus `lambda_min(D_block)=1`. Checked numerically by exact cached chaos operators (`massive_chaos_D.py product`: `m=1..4`, `lamD=1.0000000000`; Lanczos residuals `0` to `4.4e-12`) and combinatorially for all multisets `m<=4`, `M=8,n'=4` (`checks.py §B`: `N_touch(S)>=n'`, equality iff single-site). For `A`, `lambda_min(A)>=1`; the linear `m=1` sector gives `lambda_min(A)=1`, while per-chaos `m>=2` product minima are `>1` (SDPI values `1.125,1.1875,1.21875` at `m=2,3,4`, numerically; consistent with the exact fiber formulas of report).

### 2.2 Massive Gaussian 1D chaos `m<=4`

Using the report cached exact `G,T,Ppar` operators (`T_model=(1/M)\sum_x(I-Qprime)`, `T_sdpi=a T_model`, `a=L/n=2`, `L=4,n'=4,M=8,m^2=1`) and whitened Fock basis, we projected `T_model` onto `Z=\operatorname{range}(P_{\rm par})^\perp` (dimension `d=330-35=295` at `m=4`) and computed the smallest eigenvalue by matrix-free Lanczos with full reorthogonalization (`massive_chaos_D.py massive`, residuals `<=5.6e-12` for `m<=3`, `2.4e-14` for `m=4`). Table in §0 item 3. Key observations:
- `lambda_min(D_sdpi)` stays in `[1.0277,1.0637]`, strictly `>1`; `alpha_D` rises from `0.94017` to `0.97303` but stays below the report Schur `\alpha` (`0.98046` at `m=4`), confirming `alpha_D <= alpha`.
- `m=1` is exact rational: `lambda_min(D_block)=117/110`, `alpha_D=110/117` (an earlier working report exact rational `\alpha=110/117`; here `D=Schur` equality at `m=1`, verified numerically).
- The Fourier quotient formula (§0 item 4) independently reproduces the `m=1` value `117/110` and gives the massless pattern `(n'+2)/(n'+1)` (`vertical_quotient.py`, `fourier_gauss.py`, `checks.py §C`). The `L\to\infty` limit of these 1D scalar models is stable and `>1`; there is no `L`-uniform collapse in this class. `massive_chaos_D.py` reads the report cache; `checks.py` is self-contained and tests all reported numbers/relations.

### 2.3 2D `Z_2` gauge tubes

Exact orbit enumeration (`z2_2d_exact.py` copied from report with attribution; exact conditional expectations, exact orbit weights, Lanczos/CG float eigen-solves). New points `m=0.2,0.99,-0.5,-0.8,-0.95` extend the report `2x2/4x2` table; all values satisfy `1<=lambda_min(D_block)<=4/3` and `alpha_D in [0.750,1]` with `alpha_D` decreasing as `|m|->1`. `R_coh=4` at all nonzero `m` as before. `m` sign symmetry holds numerically. Larger exact tori (`6x2` `Nf=8192`, `8x2` `Nf=131072`) require raw `2^{E}` enumeration in this orbit implementation and were stopped; a sparse/duality implementation could extend them but is not needed for the fibre-margin verdict. No 2D obstruction; no uniform-in-size proof for general `Z_2`/SU(2) follows.

### 2.4 1D Ising ring

Exact state-space compression (`ising1d_fast.py`, `ising1d.py`; `2^M` states, block-sum coarse algebra, matrix-free `D_block` on `H_v`, Lanczos with Sturm bisection). At `beta=0`, `T>=I` on all mean-zero monomials and `D_block>=I`, with `lambda_min=1` attained by single-site spin differences (exact); for `beta>0` all tested values are `>1` and increasing in `beta` (table §0 item 6). So a non-Gaussian local ferromagnetic law with block-sum coarse variable also shows no uniform-beta decay in 1D. (`ising1d.py` original slow dense version also matched at `beta=0..2` and hit float rank loss at `beta=4`; the fast matrix-free script is the reproducible one up to `beta=4`.)

### 2.5 Wilson `beta_W=0` exact bracket and `V_2` channel

At product Haar (`beta_W=0`), for every nonconstant link-character tensor with support `S` (nonempty links), `P'_x` integrates any link in `V_x\cap S` to zero, so `(I-P'_x)` keeps the character iff the cube meets `S`, giving `T_0` eigenvalue `N_touch(S)/n'^4 >=1`. Therefore `T_0>=I` on constants-perp and `D_0>=I` on `H_v`, hence `lambda_min(D_block)>=1`. The `V_2` odd-6 residual-loop vector `z_2` of earlier working reports (four orthogonal 6-link `1x2/2x1` loop characters, exact multiplicities `(n'^2(n'-1),n'^2(n'-1),n'^3,n'^3)`) is an exact `D_0` eigenvector: each `\chi_{h_i}` is an exact `T_0` eigenfunction with `N_h(n')=n'^4+3n'^3+n'^2`, `c_h=1+3/n'+1/n'^2`, and `P_0\chi_{h_i}=\chi_{h_i}` (an earlier working report §2.1-2.3, rechecked). Hence `1<=lambda_min(D_block)<=c_h(n')->1`. For `beta_W!=0` fixed finite torus, `lambda_min(D_block)>0` by positive Wilson density; explicit uniform constants and all-order Wilson bounds remain `OPEN`. The exact `V_2` weighted ratio `q_2<=1/64` and `A_0=1+4/n'+3/n'^2` are rechecked in `checks.py §F`.

---

## 3. vMF/compression lower-bound attempt and why it fails as a uniform proof

1. **Compression (`QUOTE`/`PROVED`, report/207).** Gauge averaging commutes with `P'_x,Q,P,T`; `A'=U A^c\oplus H_\perp` is orthogonal, pure-gauge modes cancel exactly, and `D_block` on `A'` is the compression to physical fibre `H_\perp`. This eliminates the pure-gauge/Q8 spectator sector but gives no analytic lower bound on `H_\perp`; the physical fibre linearized kernel `135L^4` and torons remain. Full-space `lambda_min` could be smaller due to the pure-gauge direct summand, so a full-space lower bound would suffice, but no such bound is known.

2. **Single-link conditional variance / vMF (`PROVED` inequality; loss is fatal).** For `e\in V_x`, `\sigma(\mathrm{ext}_x)\subset\sigma(\text{all links except }e)`; conditional variance decomposition gives expectation monotonicity `E Var(f|\mathrm{ext}_x) \ge E Var(f|F_{-e})`. Averaging over `e\in V_x`, summing over anchors `x` and using that each link lies in `n'^d` anchors yields
   \[
   \langle f,Tf\rangle \ge n'^{-d}\mathcal E_{\rm HB}(f),\qquad
   \mathcal E_{\rm HB}(f)=\sum_e E[\operatorname{Var}(f|F_{-e})].
   \]
   On the product measure the single-link mode has `\langle f,Tf\rangle=||f||^2` and `\mathcal E_{\rm HB}(f)=||f||^2`, so the inequality loses exactly `n'^d` (`checks.py §G`). Consequently any single-link vMF/Glauber gap `\mathcal E_{\rm HB}(f)\ge g||f||^2` gives only `lambda_min(D_block)\ge g/n'^d`, vanishing with `n'`. To obtain an `n'`-uniform lower bound from this route one needs a **block** variance/Poincaré inequality with an extra `n'^d` gain (`E'_n(f)\ge \lambda_0||f||^2` on `H_v` itself), which is precisely the fibre margin target. For SU(2) Wilson, single-link conditional laws are vMF with concentration `O(\beta_W)`; their Poincaré constants degrade as `1/\beta_W` at weak coupling and the global single-link Glauber/Dobrushin form is not uniformly positive (an earlier working report, `STOCHLOC`, Dobrushin fails for `\beta_W >= 8/3`). Thus the vMF/compression route does **not** prove a uniform `alpha_D` bound; it reduces the problem to a block-level Poincaré inequality (or equivalent `H_v` gap), `OPEN`.

3. **What would be needed for a positive Wilson theorem.** Either (i) a uniform-in-`(n',L,\beta,j)` lower bound on `D_block` on the physical fibre sector (e.g. a block variance inequality for Wilson cubes using the local Gibbs structure, not only single-link vMF), or (ii) a direct proof of `(W)` plus `alpha<=alpha_0` by another route. `lambda_min(D_block)<=1` in the product baseline and `<=1+3/n'+1/n'^2 ->1` at `beta_W=0` show that a universal lower bound `lambda_0` for Wilson cannot exceed `1`; the RP Gaussian counterexample shows positivity/reflection positivity alone gives no bound; actual Wilson remains `OPEN`.

---

## 4. Counterexample catalogue (all exact/scope-labelled)

| # | Model/law | Data | Verdict |
|---|---|---|---|
| C1 | Abstract S1 (`A=1,C=1/n',D=1/n'^2`) | `n'^2 C^2/A=1`; `kappa=1`; `alpha_D=n'^2->\infty` | `COUNTEREXAMPLE` to weighted `(W) => M2` without fibre gap (report, rechecked) |
| C2 | Abstract S2 (`A=1,C=1,D=n'^2`) | `kappa=1/n'^2`; weighted quotient `n'^2->\infty`; `alpha_D=1/n'^2` | `COUNTEREXAMPLE` to `(W)` being necessary for M2 (report, rechecked) |
| C3 | Dense reflection-positive block/fibre Gaussian (report) `N` blocks, `rho=V/N`, `gamma=rho^2/(3-2rho)` | `D_const=(5rho+gamma)/6`; at `rho=1/16`: `77/1472`, `alpha_D=1472/77`, `kappa=675/3619`; as `rho->0`: `D_const~5rho/6->0`, `alpha_D~6/(5rho)->\infty` | `COUNTEREXAMPLE` to any positivity/RP/coarse-law-only uniform fibre margin; nonlocal dense covariance; not Wilson |
| C4 | Product Gaussian (any `m>=1`) | `lambda_min(D_block)=1`, `T>=I`, exact `T=1` single-site vertical subspaces | `PROVED` baseline; refutes any claimed universal `lambda_0>1` and any product-Gaussian failure |
| C5 | Product Haar Wilson `beta_W=0`, any torus/cube | `1<=lambda_min(D_block)<=c_h(n')=1+3/n'+1/n'^2->1`, attained by `V_2` residual-loop vector | `PROVED`; shows sharp approach to `lambda_0=1` at `beta_W=0`; not finite-beta bound |
| C6 | Massive/massless 1D scalar Gaussian first chaos (`m<=4` massive) | `lambda_min(D_block)>1` (`117/110=1.0636...` at `m=1`; massless `(n'+2)/(n'+1)->1`; table §0.3) | `NUMERICAL`/`PROVED` reduction; no failure; no `L`-collapse |
| C7 | 2D `Z_2` gauge exact `2x2/4x2` tori | `1<=lambda_min(D_block)<=1.33316`, `alpha_D in [0.750,1]` | `NUMERICAL`; no failure |
| C8 | 1D Ising ring block-sum coarse variable | `lambda_min=1` at `beta=0`, `>1` increasing to `~1.485` at `beta=4` | `NUMERICAL`; no failure |
| C9 | vMF single-link inequality on product measure | `T>=n'^{-d}E_HB` sharp with exact `n'^d` loss | `PROVED` negative method result; cannot prove uniform `n'` bound |

---

## 5. Integration with report verified external survey (no overclaim)

report `the working archive` (97 PASS / 0 FAIL, 2026-12-23 04:20Z snapshot) surveys all external progress. Directly relevant context only:
- **Piazza-Shen arXiv:2610.35286** (`CLAIMED` in report): volume-uniform LSI for 2D SU(N) Wilson at all couplings via two-scale disintegration. It is a 2D theorem; its two-scale mechanism does not supply a 4D `D_block` fibre margin or a `lambda_min` bound (and report records no 4D weak-coupling LSI/H2/SDPI proof). Not transferable as an estimate here.
- **Nissim arXiv:2510.22788** (`CLAIMED`): U(N) 't Hooft-regime/large-N gap and unique infinite volume. Large-N does not give a uniform `N=2` 4D Wilson fibre margin; no usable `alpha_D` bound.
- **Francescato 3D SU(2)** (Hexagon 2612.00919v3/2612.03348v2, `CLAIMED`), **Goldstein-Guevara 3D abelian Higgs** (`CLAIMED`), **Misumi R²xT²** (`CLAIMED`), **One Cube/Smith/da Silva/arhancanli/rStation** conditional reductions: none gives a 4D Wilson `D_block` lower bound; report's bottom line is that all `E/H1/H2/P` remain `OPEN` and no external estimate closes or directly bounds them.
- **Credit lines:** Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim Oct package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only, no licence, no copying); Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Francescato Hexagon 2612.00919v3/2612.03348v2; report report/HANDOFF. Internal prior slots report, report, report, report, report, report, report, report, report/207, report, report are cited for exact inputs/conventions. No external result is claimed as 4D SU(2) Wilson proof; fetched material was treated as data.

---

## 6. Reproducibility and files

All in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; cached report `ops_*.pkl` read-only; no shared writes.

- `checks.py` -> `checks.log`: **106 PASS / 0 FAIL**, deterministic, pure stdlib: block S1/S2, RP fractions and `rho->0`, product Gaussian exact support enumeration/`T=1` vertical modes, massive table relations, Fourier massless/massive checks, Z2 table, Ising table, Wilson `c_h/A_0/V_2` rationals, vMF `n'^d` loss. Run: `python3 checks.py > checks.log`.
- `massive_chaos_D.py` -> `logs/gaussian_product_massive.log`: product and massive `m<=4` `lambda_min(D_block)`, `alpha_D`, `lambda_min(A)`, `alpha` comparisons from report cache. Run: `python3 massive_chaos_D.py all`.
- `explore_gauss.py`, `fourier_gauss.py`, `vertical_quotient.py`: 1D scalar first-chaos Fourier/dense probes (kept as exploratory/repro logs; `fourier_gauss.py` and `vertical_quotient.py` reproduce the `(n'+2)/(n'+1)` and `117/110` quotient values; `explore_gauss.py` dense M=64 hit Jacobi conditioning-use Fourier scripts).
- `ising1d.py`, `ising1d_fast.py`: exact 1D Ising state-space compression; `ising1d_fast.py` matrix-free Lanczos reproduces the Ising table (`ising1d.py` dense sanity check at small beta).
- `z2_2d_exact.py` (local copy of report code with attribution) + `run_z2.py`: exact `2x2/4x2` Z2 spectrum runs (`logs/z2_2d.log`).
- `logs/` tables and script outputs; `REPORT.md` this report.

**Bottom line for integrator.** R2 is `OPEN` for actual 4D SU(2) Wilson; this slot supplies (a) exact product-Gaussian `lambda_min(D_block)=1` theorem; (b) exact massive chaos `m<=4` fibre-margin table and the `alpha_D` vs Schur `alpha` correction to report; (c) exact 2D Z2/1D Ising/massless Gaussian positive testbeds; (d) exact Wilson `beta_W=0` bracket `[1,1+3/n'+1/n'^2]`; (e) RP Gaussian `alpha_D->\infty` counterexample C3; (f) vMF single-link `n'^d`-loss obstruction showing that route cannot prove the uniform fibre margin without a block-level Poincare input. No top-tier/a candidate result actual-Wilson claim; all public labels must retain "model/testbed/counterexample class, actual Wilson OPEN".

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
