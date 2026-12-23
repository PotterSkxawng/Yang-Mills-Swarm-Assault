# report - Certified Computation 2: exact rational PSD / spectral / interval certificates for higher-chaos, Gram-margin, fibre-margin, and toron/free-rotor checks

**Slot:** report (support, Certified Computation 2) · **Wave:** report · **Workdir:** `the working archive`
**Snapshot:** 2026-12-23 (IST)
**Deliverables:** this report; `checks.py` → `logs/checks.log` (**98 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` assertions); `src/certkit.py` (exact certificate engine); reproducible scripts in `src/`; JSON logs in `logs/`; CSV tables in `tables/`.
**Labels used strictly:** `PROVED` (finite exact rational identities/inertia/interval certificates checked here), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` statement below is a finite-dimensional exact theorem about the stated Gaussian/finite matrices/transcendental enclosures; **nothing here is a 4D SU(2) Wilson theorem** (see §7).

---

## 0. Verdict at a glance

1. **`PROVED` - exact rational certificate engine `src/certkit.py` (pure stdlib).** Exact `Fraction` matrices, symmetric inertia with 1×1/2×2 pivoting, exact PSD/PD/kernel tests, and certified generalized-eigenvalue brackets: a lower bound is an explicit rational Rayleigh quotient `vᵀAv / vᵀBv`; the upper bound is one exact PSD test `hi·B − A ⪰ 0` (and dually for minima). Also exact rational interval arithmetic `IV` with verified `π`, `exp`, `log`, `sqrt` enclosures. All core self-tests PASS (`checks.log` §A).
2. **`PROVED` - higher-chaos certified spectral data (new upgrades of report/113).**
   - **Massive Gaussian `m²=1, L=4, n'=4`, chaos `m=1`:** all seven constants re-certified exactly by kernel + PSD: `BL=23547/13585`, `eps_X=7849/27115`, `alpha=110/117`, `beta=880/741`, `delta²=4125/1415462`, `eps_D=139/880`, `ell=513/176000`.
   - **Massive Gaussian `m²=1, L=4, n'=4`, chaos `m=2` (dim 36, coarse dim 10, exact rational matrices):** all seven constants now have **certified exact rational brackets** of width ≤ `2×10⁻¹²` (explicit rational witness vectors + exact PSD tests), upgrading report/113's float table and partial witness lower bounds: `BL∈[1.4232103320577956,1.4232103320587956]`, `eps_X∈[0.2066578527830103,0.2066578527840103]`, `alpha∈[0.9618628683051260,0.9618628683056260]`, `beta∈[1.1620279187671345,1.1620279187681345]`, `eps_D∈[0.1335991510636004,0.1335991510646004]`, `ell∈[0.0279457342958183,0.0279457342978183]`, `delta²∈[0.0197450113257850,0.0197450113262850]` (exact endpoints in `tables/higher_chaos_certified.csv`/JSON). The brackets lie in the report/113 printed digits (certified 2×10⁻⁶ box in `checks.py`).
   - **Certified first-chaos failure (`PROVED` strict interval comparisons):** at `m=2`, `alpha₂ > 110/117` (`0.9618628… > 0.9401709…`), `delta²₂ > 6·delta²₁`, `ell₂ > 9.5·ell₁`, while `beta₂ < beta₁`, `eps_D₂ < eps_D₁`, `BL₂ < BL₁`, `eps_X₂ < eps_X₁`, and `alpha₂ < 1`. Thus first-chaos truncation is rigorously not an upper bound for `alpha, delta², ell` in this massive model (exact witness comparison in report upgraded to certified brackets).
   - **Reduced torus `L=2, n'=2, m²=1`:** `m=1` all seven exact (`BL=3/2, eps_X=3/5, alpha=8/9, beta=4/3, delta²=0, eps_D=1/4, ell=0`); `m=2,3,4,5` all seven constants have certified exact rational brackets of width ≤ `2×10⁻¹²` (dims 10, 20, 35, 56). Certified strict finite-range structure: `delta²` peaks strictly at `m=3` over `m=2,4,5` (and `m=1` exact 0); `ell` peaks strictly at `m=4` over `m=2,3,5` (and `m=1` exact 0); `alpha` strictly increases over `m=2..5` and `<1`; `beta, eps_D, BL, eps_X` strictly decrease. Moreover `BL(m) = (9/8)(3/4)^{m−2}` is **certified exact** for `m=2,3,4,5` (`9/8, 27/32, 81/128, 243/512`) by exact kernel + PSD. (Finite-range certification, not an all-`m` theorem.)
3. **`PROVED` - Gram-margin / tower optimization certificates (report Theorem 2).** Exact algebraic proof of the optimizer plus exact rational interval enclosures for **11 parameter rows** (`tables/gram_margin_certified.csv`). Highlights: threshold `K₁* = n₀(1−a)²/[16(1+a)]` exact (`1/8` at `n₀=2,a=0`), boundary `m*=1−a, u*=2` exact for `K₁≤K₁*` (with `K₁=0` row exact), root certification `p(lo)≤0≤p(hi)` for `p(m)=m²−cm−c(1+a)` on every interior row, 6 exact threshold-continuity checks `p(1−a)=0` at `K₁=K₁*`, and sensitivity `K(m)=10,14,46,406,4006` at `m=1,1/2,1/10,1/100,1/1000`. Headline `K₀=0,K₁=1,n₀=2,a=0`: `m*=2+2√2` and `u*=3+2√2` (brackets), `ψ∈[0.0001857378478117,0.0001857378478118]`, `m_*^imp∈[0.0000007855276325,0.0000007855276326]`; `K₁=1/4` row `m*=(1+√5)/2`; `n₀=4` row `m*=1+√3`.
4. **`PROVED` - fibre-margin exact/interval ledger and repaired 4×4 certificate.**
   - **`H2_CROSS_BOUND` 4×4 strict-gap example** independently certified with exact rational brackets (`tables/fibre_margin_4x4_certified.csv`): `alpha∈[1.64094171362275,1.64094171362375]`, `beta∈[1.51425545001971,1.51425545002071]`, `delta²∈[0.19746439209562,0.19746439209662]`, `alpha_D=‖D⁻¹‖∈[1.63473009417836,1.63473009417936]`, `λ_min(D)∈[0.61172177814527,0.61172177814627]`, `beta_0∈[1.37017202537232,1.37017202537332]`, `kappa∈[0.09525300604073,0.09525300604173]`, `C_B^min(2)∈[1.83554604394358,1.83554604394458]<2`. Gram bound `β+δ²/(2−α)∈[2.06420625073220,2.06420625073752]>2`; hence strict gap `C_B^min(2)<2<β+δ²/(2−α)` certified. Block identities `(T⁻¹)_ff=(D−C* A⁻¹C)⁻¹`, `(T⁻¹)_cc=S₀⁻¹`, `T>0`, `I−T⪰0`, `S_a>0`, `2S_a−B_c>0` verified exactly. Sharpened bound `delta² ≤ alpha_D beta_0 kappa/(1−kappa)²` certified (`rhs∈[0.26064268848322,0.26064268848689]`).
   - **report erratum independently confirmed:** report inequalities `alpha≤693240/421219`, `beta≥5174/3421`, `delta²≥453682205760/2306530797493` are true, but `1/(2−alpha)` is increasing in `alpha`, so the claimed lower bound `412794956616986/199636223159659 = 2.067735754983…` exceeds the true Gram upper `2.06420625073752`; invalid direction, conclusion survives with the valid lower bound.
   - **Exact scalar-corridor rows** (`tables/fibre_margin_scalar_exact.csv`): normalized 2×2 `alpha=3/2, beta=1, delta²=1/4, alpha_D=5/4, beta_0=5/6, kappa=1/6, C_B^min(2)=3/2`; scalar family `T_x` for `s=1/3,3/5,4/5,12/13` (`alpha=beta=1, alpha_D=beta_0=1−x, kappa=delta²=x`, exact sharpened equality, old bound strictly larger; 16/16 `C_B^min(C_A)=1+x/(C_A−1)` checks); RP Gaussian `rho=1/16`: `alpha=47/2, beta=77/62, delta²=675/124, alpha_D=1472/77, beta_0=1472/1457, kappa=675/3619`, sharpened equality and old bound strictly larger.
5. **`PROVED` - toron algebraic constants and free-rotor threshold (`x*`) in exact rational intervals (independent of Decimal/erfc Ewald).** `sqrt(3)π∈[5.441398092702653551782234772926, 5.441398092702653551782234772927]`, `2sqrt(3)π∈[10.882796185405307103564469545852, 10.882796185405307103564469545853]`, `π/ln2∈[4.53236014182719380962, 4.53236014182719380963]`, `δ=e^{1/8192}−1∈[0.000122077763383771076503519670, 0.000122077763383771076503519671]`, `a*=ln(1/δ)∈[9.010852311502157306090797389675, 9.010852311502157306090797389676]`. With report convention `theta_3(x)=Σ_{n∈Z}e^{−x n²}`, `theta_free(x)=(theta_3(x)³−1)/2`, the unique root `x*` of `theta_free(x*)=δ` is certified in an interval of width ≤`10⁻³⁸` containing `10.1095459776195302111422…`; endpoint sign certificates `theta_free(lo)>δ`, `theta_free(hi)<δ` are re-verified independently in `checks.py` (`theta_free_iv` recomputation). `1/(4x*)∈[0.0247291026276994965218,0.0247291026276994965219]`, `1/x*∈[0.0989164105107979860875,0.0989164105107979860876]`. The naive target `1/8192` gives `x_naive∈[10.109607008430349117263986,…]`, certified `x_naive − x* ≥ 6.1030811×10⁻⁵`, confirming report's caveat. (Ω_1l Ewald value not re-derived here; see §7.)

**Bottom line:** all finite exact certificates verify (`98 PASS / 0 FAIL`); actual 4D SU(2) Wilson constants remain `OPEN`.

---

## 1. Exact certificate engine (`src/certkit.py`)

`certkit.py` is pure stdlib (`fractions.Fraction`, `math`). Its core primitives:

- **Symmetric inertia `inertia(A)`:** exact symmetric elimination. If a nonzero diagonal pivot exists, a 1×1 pivot removes it (counting `+`/`−`); if all remaining diagonal entries vanish and an off-diagonal `a≠0` exists, the 2×2 hyperbolic block `[[0,a],[a,0]]` (one positive + one negative eigenvalue) is eliminated by its Schur complement. Congruence preserves inertia; returns `(n₊, n₋, n₀)`. PSD ⇔ `n₋=0`; PD ⇔ `n₋=n₀=0`. Random-matrix cross-checks against float Jacobi (display only) PASS 30/30 in `src/selftest_certkit.py`.
- **Certified generalized-eigenvalue brackets:** for symmetric rational `(A,B)` with `B≻0` (exact inertia check),
  - `cert_max(A,B,tol)` takes a float top eigenvector hint, rounds it to an exact rational vector `v`, computes the exact Rayleigh quotient `lo = vᵀAv/vᵀBv` (a theorem-level lower bound on `λ_max`), and certifies `hi = lo + tol` by the exact PSD test `hi·B − A ⪰ 0` (so `λ_max ≤ hi`). Retries with widening delta if needed.
  - `cert_min(A,B,tol)` is dual: exact Rayleigh quotient is an upper bound; exact PSD test `A − lo·B ⪰ 0` is a lower bound.
  - `cert_exact_max/min(A,B,λ)`: exact rational eigenvalue certificate via nontrivial `kernel(λB−A)` plus PSD.
  - Every certificate log records `lo`, `hi`, exact width, witness dimension, exact inertia counts/booleans; `checks.py` verifies them. No floating point enters any assertion; floats only propose hint vectors.
- **Exact rational interval arithmetic `IV(lo,hi)`:** outward-rounded `+ − × ÷`, integer powers, `sqrt_q` via `math.isqrt` scaling, `pi_interval` via Machin `16 atan(1/5) − 4 atan(1/239)` with alternating-series bounds, `exp_q` via positive Taylor series with geometric tail, `log_q` via `z=(r−1)/(r+1)` atanh series plus range reduction and explicit tail bounds. Tested against 50-60-digit π, e, ln 2, √3 prefixes in `checks.py` §A. (For the toron script, fixed-precision outward rounding keeps Fraction denominators bounded; all rounding is provably outward.)

**Proof of the bracketing principle (`PROVED`):** for symmetric `A,B` and `B≻0`, `hi·B−A⪰0` is equivalent to `wᵀAw ≤ hi wᵀBw` for all `w`, i.e. all generalized eigenvalues are `≤ hi`; for any `v`, `lo = vᵀAv/vᵀBv` is an attainable Rayleigh quotient `≤ λ_max`. Dual for min. Exact equality holds when `λB−A` has a nonzero kernel and is PSD (simple or multi multiplicity; kernel_dim recorded).

---

## 2. Higher-chaos certified constants (`src/higher_chaos_cert.py`, `src/extra_exact.py`)

**Model and pencils (`PROVED` exact).** We use the 1D torus Gaussian block-averaging model of report (`TorusModel`: `M=2L` fine sites, `L` blocks, block average `(φ_{2y}+φ_{2y+1})/2`, product covariance `C=I` or massive precision `2+m²` on diagonal and `−1` on periodic nearest neighbours), with chaos-`m` Wick occupation basis and Gram matrix `G`, conditional projection operators `Q′_x, Q_T(x), Q_par, Q_Tc(y)` constructed exactly as in report; read-only copies of `w3295_model.py`, `w3295_linalg.py`, `w3295_exact_ops.py` live in `src/` with provenance. `a=L/n`, `n'=2n`, `M=2L`. On chaos `m` the pencils used are:
- `BL = λ_max(S_c, G_c)` and `eps_X = λ_max(S_c, A_c)`, where `S_c=UᵀG·Sfull·U`, `A_c=UᵀG·Afull·U`, `G_c=UᵀG·U`;
- `alpha = λ_max(G T_A, G T_0)/a`, `beta = λ_max(G T_B, G T_0)`;
- `eps_D = 1 − λ_min(T_c, B_c)`, `ell = a·λ_max(UᵀTᵀG(I−P_par)TU, B_c)`;
- `delta² = (1/a)·λ_max(N_q, D_q)` with `N_q=UᵀG(T_0⁻¹T_A T_0⁻¹)U`, `D_q=G_c B_c⁻¹ G_c`.
Structural exact checks in every run confirm symmetry of the symmetric pencils, `G≻0`, `G T_0≻0`, `B_c≻0`, `D_q≻0`, and `A_c−S_c⪰0` (`meta.checks` all True; recorded in `tables/exact_chaos_certified.csv`/JSON). Note `T_A,T_B` themselves are not Euclidean-symmetric; they are `G`-self-adjoint, and all eigenvalue pencils use the `G`-symmetrized forms `G T_A`, `G T_B`, `G T_0` (or coarse symmetric restrictions).

**Tables (all `PROVED` exact finite certificates).**
- `m=1` massive `L=4,n'=4,m²=1`: seven exact rational values as in §0.2 (`logs/cert_exact_massive_M8_m1.log`, `logs/cert_exact_massive_M8_m1.json`); kernel dims 1 for BL, epsX, alpha, beta, epsD and 2 for delta², ell.
- `m=1` reduced `L=2,n'=2,m²=1`: seven exact rational values (`logs/cert_exact_massive_M4_m1.log`).
- Product `L=2,n'=2` `m=2,3,4`: all seven exact rationals (`logs/cert_exact_product_L2_m234.log`) - independent reproduces report §3.2 (e.g. `m=2`: `1/2,1/6,1,7/6,1/36,1/8,1/16`; `m=4`: `1/8,1/24,1,25/24,7/576,1/32,7/256`).
- Reduced massive `L=2,n'=2` `BL`: exact `9/8, 27/32, 81/128, 243/512` for `m=2,3,4,5` (`logs/cert_exact_BL_massive_M4.log`); `kernel_dim=1`, PSD true.
- Certified brackets (`width≤2×10⁻¹²`): massive `L=4` `m=1,2`; reduced `L=2` `m=2,3,4,5` (`logs/cert_brackets_massive_*.log`, `tables/higher_chaos_certified.csv`, 42 rows). The exact Fraction endpoints are stored in the JSON logs; their decimal displays are in the CSV and reproduced in §0.2.

**Certified strict comparisons (`PROVED` exact Fraction comparisons in `checks.py` §C):**
- `M8` massive (`L=4,n'=4,m²=1`): `alpha₂ > 110/117`; `delta²₂ > 6·(4125/1415462)`; `ell₂ > (19/2)·(513/176000)`; `beta₂ < 880/741`; `eps_D₂ < 139/880`; `BL₂ < 23547/13585`; `eps_X₂ < 7849/27115`; `alpha₂ < 1`.
- `M4` reduced massive (`L=2,n'=2,m²=1`): `delta²` strictly maximal at `m=3` among `m=2,3,4,5`; `ell` strictly maximal at `m=4`; `alpha` strictly increasing; `beta, eps_D, BL, eps_X` strictly decreasing (`m=2..5`); `alpha₅<1`.
- Agreement with report/113 printed values is checked in a `2×10⁻⁶` box (`checks.py` C4); the certified brackets are 13+ digits and refine them.

**Scope caveat:** `m≥3` massive `L=4` and `m≥5` product/reduced beyond the listed dims are not matrix-certified here; `NUMERICAL` report claims for those remain non-certified. The finite-range peak certifications are not all-`m` theorems.

---

## 3. Gram-margin certificates (`src/gram_margin_cert.py`)

**Algebra (`PROVED`).** With `K₀,K₁,n₀,a≥0` rational, `u=1+a+m`, `K(m)=K₀+2K₁+4K₁u/m`, `ψ(m)=min(1/2,1/u)·exp(−2K(m)/n₀)`, domain `m>0`:
- For `a<1`, on `(0,1−a]` `ψ` is increasing in `m`, so the maximum there is at `m=1−a`.
- For `m≥max(0,1−a)` (`u≥2`), `−log ψ = log u + 2K(m)/n₀` and its `m`-derivative has numerator `p(m)=m²−c m−c(1+a)` over `u m²`, where `c=8K₁(1+a)/n₀>0`. `p(0)<0`, `p→∞`, so `p` has a unique positive root `ms=(c+√(c²+4c(1+a)))/2`, with `p<0` on `(0,ms)` and `p>0` on `(ms,∞)`. Hence the minimizer of `−log ψ` is `m*=max(1−a,ms)` for `a<1` and `m*=ms` for `a≥1`; `p(1−a)≥0` iff `ms≤1−a` iff `K₁≤K₁*=n₀(1−a)²/[16(1+a)]`. At `K₁=K₁*`, `c=(1−a)²/2` and `p(1−a)=0` exactly (so `ms=1−a`, `u*=2`). For `K₁=0`, `ms=0` and `m*=1−a,u*=2` for `a<1`; for `a≥1` the supremum is approached as `m→0+` and not attained.
This proves the report optimizer algebra with explicit signs and removes float reliance.

**Certified intervals (`PROVED`).** `gram_margin_cert.py` computes exact rational `c,D`, `sqrt_q(D)` enclosure, certifies the positive-root bracket by exact `p(lo)≤0≤p(hi)`, evaluates `K(m*)` in exact interval arithmetic, and evaluates `log`/`exp` with outward-rounded exact `Fraction` intervals; `m_*^imp=ψ/(16 e² n₀)` uses exact `exp(2)` interval. Output `tables/gram_margin_certified.csv` (11 rows) and `logs/cert_gram_margin.json`; `checks.py` §D checks all rows, root signs, exact threshold identities, and special exact formula checks:
- `K₀=0,K₁=1/8,n₀=2,a=0`: boundary `m*=1,u*=2`, `ψ∈[0.1432523984300950,0.1432523984300951]`.
- `K₀=0,K₁=1/4,n₀=2,a=0`: `m*=(1+√5)/2` bracket, `ψ∈[0.0459382287187726,0.0459382287187727]`.
- `K₀=0,K₁=1,n₀=2,a=0`: `m*=2+2√2`, `u*=3+2√2`, `ψ∈[0.0001857378478117,0.0001857378478118]`, `m_*^imp∈[0.0000007855276325,0.0000007855276326]`; matches report's `u*≈5.83`, `ψ≈1.86×10⁻⁴`.
- `K₀=1,K₁=1,n₀=2,a=0`: `ψ∈[0.0000683291356573,0.0000683291356574]`.
- Threshold-continuity table `p(1−a)=0` exact for `(n₀,a)=(2,0),(4,0),(8,0),(16,0),(2,1/2),(4,1/4)`; sensitivity `K(m)=K₀+2K₁+4(1+a+m)K₁/m` = `10,14,46,406,4006` at `m=1,1/2,1/10,1/100,1/1000` (`a=0,K₀=0,K₁=1`).

---

## 4. Fibre-margin ledger and repaired 4×4 certificate (`src/fibre_cert.py`)

**Exact algebra (`PROVED`).** For symmetric `T=[[A,C],[C*,D]]≻0` (coarse first, `p+q` split) and `B_c≻0`, define `S₀=A−C D⁻¹C*≻0`, `alpha=λ_max((T⁻¹)_ff)=λ_max((D−C* A⁻¹C)⁻¹)`, `beta=λ_max(S₀⁻¹B_c)`, `alpha_D=‖D⁻¹‖=1/λ_min(D)`, `beta_0=λ_max(A⁻¹B_c)`, `kappa=λ_max(A⁻¹C D⁻¹C*)`, `delta²=λ_max(D⁻¹C*S₀⁻¹B_cS₀⁻¹CD⁻¹)`, and `C_B^min(C_A)=λ_max(S_a⁻¹B_c)` with `S_a=A−C(D−aI)⁻¹C*`, `a=1/C_A`. All quantities in the ledger are exact rational brackets from `certkit` (or exact scalar fractions).

**4×4 certificate (`PROVED`).** Input `T` (entries `23/40,3/20,1/10,−3/40;3/20,27/40,−1/8,3/40;1/10,−1/8,29/40,−1/10;−3/40,3/40,−1/10,7/10`) and `B_c=diag(3/5,7/10)` from `H2_CROSS_BOUND (2.1)`/report §D. Results as in §0.4, exact endpoints in `tables/fibre_margin_4x4_certified.csv` (e.g. `alpha` exact bracket endpoints `1336367860721471324830320/814390815729303153794539` and `1336367860722285715646049303153794539/814390815729303153794539000000000000`, width `10⁻¹²`). `checks.py` §E confirms all structural PSD tests, both block-inverse identities exactly, strict gap, the report erratum (inputs true, claimed lower `412794956616986/199636223159659` exceeds true Gram upper), and the sharpened-bound certificate. Scalar rows and 16 `C_B^min(C_A)` checks are exact (`tables/fibre_margin_scalar_exact.csv`), including RP `rho=1/16` exact `C_B^min(C_A)` formula checks; the `C_B^min(2)` value for RP is listed only as an algebraic scalar formula check because `D−1/2` is not an admissible fibre shift there.

---

## 5. Toron / free-rotor exact rational certificates (`src/toron_cert.py`)

All enclosures are exact `Fraction` intervals with outward decimal rounding (`DIG=60`); uses no `Decimal`, no `erfc`, and no report code. Values/reproduction in `logs/cert_toron.json`, `tables/toron_constants_certified.csv`.
- `pi∈[floor,ceil]` from Machin formula with rational alternating-series tail bounds; `sqrt3` via `math.isqrt` rational scaling; `sqrt3pi`, `2sqrt3pi`, `ln2`, `pi/ln2` exact intervals as in §0.5.
- `delta=e^{1/8192}−1` via exact range-reduced Taylor with geometric tail; `a*=ln(1/delta)` via atanh series; `ln(3/delta)` included.
- `theta_3(x)=Σ_{n∈Z}e^{−x n²}` (`x>0`), with tail bound `2e^{−xN(N+1)}/(1−e^{−xN})`; `theta_free(x)=(theta_3(x)³−1)/2`. At `x` in the root search, terms evaluated by exact outward-rounded range-reduced `exp`; tail and all arithmetic certified.
- `x*`: unique solution of `theta_free(x*)=delta` on `(10,11)` (decreasing `theta_free`). Bisection with interval sign decisions yields a rational bracket of width `<10⁻³⁸`; endpoint certificates `theta_free(lo)>delta` and `theta_free(hi)<delta` are stored and independently re-evaluated by `checks.py` using `toron_cert.theta_free_iv(lo/hi)` (PASS F10). Results: `x*` interval contains `10.1095459776195302111422…` and lies inside report's `[10.10954597761953021114, 10.10954597761953021115]`; `beta_eff^{all,*}=1/(4x*)`, `beta_eff^{0,*}=1/x*` intervals lie inside report's quoted intervals.
- Naive target `1/8192` root `x_naive∈[10.109607008430349117263986,…]`; certified `x_naive−x*≥0.000061030811`, confirming the report correction.
- **Note on Weyl-cell constants:** `sqrt(3)pi=5.441398…` (correct period-`π` Weyl-cell oscillation) and `2sqrt(3)pi=10.882796…` (report's double-counted harmonic benchmark) are distinct; both certified. `pi/ln2=4.532360…` certified.

---

## 6. Reproducibility and files

All code is pure Python 3 stdlib; all writes are under `the working archive`. From `[redacted]/yang-mills/the working archive`:
```sh
python3 checks.py > logs/checks.log                       # 98 PASS / 0 FAIL
python3 src/selftest_certkit.py                           # 7 PASS / 0 FAIL
python3 src/higher_chaos_cert.py exact_m1
python3 src/higher_chaos_cert.py exact_M4_m1
python3 src/higher_chaos_cert.py exact_p2
python3 src/higher_chaos_cert.py bracket_m1
python3 src/higher_chaos_cert.py bracket_M8_m2
python3 src/higher_chaos_cert.py bracket_M4_m234
python3 src/higher_chaos_cert.py bracket_M4_m5
python3 src/extra_exact.py 2 3 4 5
python3 src/gram_margin_cert.py
python3 src/fibre_cert.py
python3 src/toron_cert.py
python3 src/make_tables.py
```
Observed runtimes (pure Python, single core host): exact jobs <1 s; bracket M8 m=2 ≈10 s (alpha/beta 36×36 inertia), bracket M4 m=2..4 ≈10 s, M4 m=5 ≈37 s; `extra_exact` m=5 exact BL ≈52 s; `toron_cert` ≈few seconds (127 bisection iterations × 5-term theta); `checks.py` ≈ few seconds. All logs/tables are deterministic.

| file | purpose |
|---|---|
| `REPORT.md` | this report |
| `checks.py` → `logs/checks.log` | master exact verification (98 PASS, 0 FAIL) |
| `src/certkit.py` | exact Fraction matrix/inertia/PSD/eigenbracket + interval engine |
| `src/selftest_certkit.py` → `logs/selftest.log` | certkit self-tests (7 PASS) |
| `src/higher_chaos_cert.py` | higher-chaos exact & bracket certificates (tasks in §6) |
| `src/extra_exact.py` | exact BL certificates reduced torus `m=2..5` |
| `src/gram_margin_cert.py` | report Gram-margin interval certificates |
| `src/fibre_cert.py` | fibre-margin ledger + 4×4 repaired certificate + erratum check |
| `src/toron_cert.py` | exact rational toron algebraic constants + free-rotor threshold `x*` |
| `src/make_tables.py` | builds `tables/*.csv` from `logs/*.json` |
| `src/w3295_model.py`, `src/w3295_linalg.py`, `src/w3295_exact_ops.py` | read-only copies of report rational chaos builder (provenance via report) |
| `logs/cert_exact_massive_M8_m1.{log,json}`, `logs/cert_exact_massive_M4_m1.{log,json}`, `logs/cert_exact_product_L2_m234.{log,json}`, `logs/cert_exact_BL_massive_M4.{log}` + m5 JSON | higher-chaos exact certificates |
| `logs/cert_brackets_massive_M8_m1.{log,json}`, `_M8_m2`, `_M4_m234`, `_M4_m5` | higher-chaos certified brackets |
| `logs/cert_gram_margin.{log,json}`, `logs/cert_fibre_margin.{log,json}`, `logs/cert_toron.{log,json}` | Gram / fibre / toron certificates |
| `tables/exact_chaos_certified.csv`, `higher_chaos_certified.csv`, `gram_margin_certified.csv`, `fibre_margin_4x4_certified.csv`, `fibre_margin_scalar_exact.csv`, `toron_constants_certified.csv` | machine-readable result tables |

---

## 7. Scope, credits, blockers / OPEN

- **No actual-Wilson claim.** Every certificate here is finite-dimensional exact rational algebra (Gaussian block-averaging testbed of report; abstract finite matrices of `H2_CROSS_BOUND`; scalar Gram-margin optimization; exact transcendental enclosures). Actual 4D SU(2) Wilson constants (`E`, `(H1)`, `(H2)`, `(B°)`, SDPI/Gram/fibre margins) remain `OPEN`; no breakthrough result is claimed.
- **Inputs credited (internal):** report rational chaos builder (`PROJECTOR_EXACT.md`; files copied read-only via report), earlier working reports higher-chaos tables and `PROJECTOR_EXACT` conventions, earlier working reports repaired 4×4 certificate and erratum, report Gram-margin optimizer and `SDPI_GRAM_CLOSE` conventions, report toron/free-rotor constants and conventions (for external interval comparison only; no code copied). External context: report verified survey finds no external 4D weak-coupling input; no unlicensed external material was copied or used. All shared/public files untouched.
- **OPEN / blockers:** (i) massive `L=4` chaos `m≥3` brackets and product `L=4` `m=4` exact direct matrix certificates not attempted (dim 120/330 exact matrix cost); only report/113 `NUMERICAL` data there. (ii) All-`m` peak/stabilization statements remain `OPEN`/`CONJECTURE`; our strict peaks are certified only for the listed finite ranges. (iii) Full independent Ewald re-derivation of Ω_1l and Ω_crit table was not performed; our toron work certifies algebraic constants and the free-rotor threshold `x*` and compares to report's certified intervals. (iv) Actual Wilson remains `OPEN`. Shell-tool server restarts interrupted interactive runs; all computations were completed in background jobs and verified from logs (`98 PASS / 0 FAIL`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
