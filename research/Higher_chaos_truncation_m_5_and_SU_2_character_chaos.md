# report - E2 Exploit-Bridge: Opening 18 (Higher-chaos exact truncation)

**Slot:** report (E2 Exploit-Bridge, Opening 18) · **Wave:** report · **Date:** 2026-12-23
**Read-only inputs:** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `NEXTGEN_OPENINGS_V2.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive` reports and source, `the working archive`, `research/PROJECTOR_EXACT.md`, `research/H2_CHARACTERS.md`, `research/HAAR_CUMULANTS.md`, `research/GAUSSIAN_ALLCHAOS_H2.md`.
**Labels:** `PROVED` (exact finite algebra/rational certificate or elementary proof), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL` (double precision, not interval-certified), `COUNTEREXAMPLE`, `OPEN`.
**Scope warning:** every result below is an exact/numerical statement about finite-dimensional 1D Gaussian block-averaging testbeds or finite SU(2) character/plaquette algebra. **No actual 4D SU(2) Wilson theorem, no `(H2)`/SDPI closure, and no continuum mass-gap claim is made.**

---

## 0. Verdict at a glance

1. **Massive Gaussian m=5 computed (`NUMERICAL`, validated pipeline):** on the minimal complete torus `M=8,L=4,n'=4,n=2,a=2,m²=1`, chaos `m=5` has dimension `792`, coarse dimension `56`, and
   `||S||=1.0415592991`, `eps_X=0.1485970716`, `alpha=0.9841888669`, `beta=1.0912785141`, `delta²=0.0165795948`, `eps_D=0.0728633856`, `ell=0.0275977770`.
   Thus `alpha_m` continues rising (`0.94017 -> 0.96186 -> 0.97445 -> 0.98046 -> 0.98419`), `delta²` and `ell` confirm the `m=3` peak (`0.020416`, `0.030341`) and decay at `m=5`, while `||S||`, `eps_X`, `beta`, `eps_D` remain maximal at `m=1`. Residuals `<=1e-13` (`logs/massive_L4_m5.log`).
2. **Massive mass-depth non-uniformity at m=5 (`NUMERICAL`):** on `L=3` (`M=6`), at `m²=0.1` and `m²=0.01` the constants `alpha`, `delta²`, `ell` are **still increasing from m=4 to m=5** (e.g. at `m²=0.1`: `alpha 0.90006 -> 0.91114`, `delta² 0.010588 -> 0.012616`, `ell 0.015169 -> 0.017992`). No fixed chaos depth `D=5` is uniform in mass in this testbed.
3. **Product Gaussian m=5,6 exact rational values and rational PSD certificates (`PROVED`):**
   - `L=4,n=2`: exact per-chaos values at `m=5,6`; cumulative maxima over `m<=6` remain the `D=2` values `(||S||,eps_X,alpha,beta,delta²,eps_D,ell)=(1,1/5,1,15/14,1/100,1/16,1/48)`.
   - legal window `L=8,n=2` (`L>=2n+4`): exact `m=5,6` values below; cumulative maxima over `m<=6`: `||S||=9/4` (m=3), `eps_X=1/5` (m=1/2), `alpha=1`, `beta=299/280` (m=4), `delta²=1/100` (m=2), `eps_D=1/16` (m=4), `ell=1/48` (m=2,4). First-chaos truncation fails for `||S||, beta, delta², eps_D, ell` in the legal window.
   - For each argmax sector we give an exact rational block-sector PSD certificate: `G(beta T0 - TB) >= 0` with a rational kernel vector, exact coarse-line `eps_D` equality, and exact rational rank-one `delta²`, `ell` certificates (`src/site_sector_all.py`, `src/product_m5_certs.py`).
   - Closed the residual gap flagged by report: product `L=4,m=2` `delta²=1/100` now has an exact rational sector decomposition/PSD upper certificate (`src/product_m2_gap.py`, all 10 compositions scanned).
4. **SU(2) character chaos m>=5 (`PROVED` formulas + exact rational interval certificates):**
   - Exact fusion multiplicities `X^k = sum_n c_{k,n} chi_{n/2}` for `k<=12` (`X=chi_{1/2}`), all nonnegative integers; exact moment formula `E_beta[X^k]=sum_n c_{k,n} t_n(beta)` with `t_n=(n+1)I_{n+1}/I_1`, `t_0=1`.
   - **First-character-chaos truncation is never an upper bound for moments `E_beta[X^k]`, k>=2, beta>0:** every omitted character degree `n>=2` enters with a nonnegative fusion coefficient and `t_n(beta)>0`. At `beta=1/2` we give rigorous exact rational lower bounds for the deficits (e.g. `E[X^2]` misses `t_2 >= 0.0307697`; `E[X^12]` misses `>= 9.1825`; details in §4).
   - Exact Haar moment Hankel matrices `N=1..6` have integer entries and exact rational `PSD=True` certificates (Catalan moments).
   - Product-Haar SU(2) two-link block-channel ANOVA fractions are exact rational for spin-character degrees `i=1..10`: coarse fraction `1/(i+1)^2`, fibre variance `(i+1)^2-1/(i+1)^2`; at `i=5..10` (character degree `m>=5`) coarse fractions are `1/36,1/49,1/64,1/81,1/100,1/121`, vanishing as `1/i^2`.
5. **Settling "is first-chaos truncation ever an upper bound?" (`PROVED` structural answer + exact/NUMERICAL data):**
   - Because chaos sectors are orthogonal, a finite truncation `max_{m<=D}` is always a **lower bound** on the all-chaos supremum; it can never be an upper bound unless the supremum is attained by chaos `<=D`. First-chaos truncation is **not** a general upper bound: exact rational counterexamples exist already at `m=2` (product Gaussian `beta=15/14>1`, `delta²=1/100>0`, `eps_D=1/16>0`, `ell=1/48>0`) and at `m>=5` in the legal window (`||S||=9/4>1` at `m=3`, `beta=299/280>1` at `m=4`) and in massive (`alpha=0.984189>0.940171` at `m=5`; `delta²` peak `7.00x`, `ell` peak `10.41x` first-chaos values) and in SU(2) character moments (`t_2>0` etc.).
   - It **does** happen to attain the running maximum for selected constants in special finite models through tested degrees: product `L=4` `||S||,eps_X,alpha` (with exact all-chaos formulas for `||S||_m`, `eps_X,m` and `alpha=1`); legal `L=8` `eps_X,alpha` through `m=6`; massive `L=4` `||S||,eps_X,beta,eps_D` through `m=5` (`NUMERICAL`, no all-m proof). It never upper-bounds the full SDPI/BL constant list in any tested model; and massive `alpha` all-chaos supremum is `>=1` (report theorem), strictly above first chaos.
6. **Bridge/transferable lemma:** any downstream proof using finite chaos truncation (e.g. R8/R9 Gram margins, Opening 21 higher-chaos SDPI blocks, Opening 13/14/15 coherence/fibre estimates) must use a **uniform-in-chaos tail bound** or take `sup_m`; first-chaos estimates cannot feed tower summability. In the Gaussian testbeds the correction budget is quantified below (product exact constants; massive factors `7.00x`/`10.41x` for `delta²`/`ell` at `L=4,m²=1`; mass-depth grows as mass decreases).

---

## 1. Setup and provenance

We use the earlier working reports..118 1D Gaussian block-averaging testbed: fine torus `M=2L` sites `phi_0..phi_{M-1}`, `L` coarse blocks `{2y,2y+1}`, block averages `c_y=(phi_{2y}+phi_{2y+1})/2`, fine cube `V_x` length `n'=2n`, coarse cube length `n`, `a=L/n`. Wiener chaos `L²(mu)=⊕_m Sym^m(H_1)` with the Wick/Fock basis; on chaos `m` the operators (`T_0=I-(1/M)Σ_x Sym^m(Q'_x)`, `T_A=I-Sym^m(Q_parallel)`, `T_B=Sym^m(Q_parallel)(I-(1/L)Σ_y Sym^m(Q_{T_c(y)}))Sym^m(Q_parallel)`, `G_m`, `S`, `A`) and constants `(||S||, eps_X, alpha, beta, delta², eps_D, ell)` are exactly as in `research/PROJECTOR_EXACT.md` §1.3 and report §1. Every operator preserves chaos degree, so constants are `sup_m`.

**Code reuse (read-only copies in `src/`, credited):**
- report `w3295_model.py`, `w3295_linalg.py`, `w3295_exact_ops.py`, `massive_theta.py`, `product_allchaos.py`, `product_witnesses.py` (built on report `model.py` conventions).
- report `indep_core.py`, `product_sectors.py`, `exact_product_sector.py`.
- report `model.py`, `linalg.py`, `exact_ops.py`, `constants.py`, `fastsdpi.py`, `exact_cert.py`, `haar_tail.py`, `wilson_series.py`, `product_fullspace.py`.
- report `su2_character_chaos.py`, `product_haar_chaos.py`.
**New report files:** `src/run_massive_m.py`, `src/find_best.py`, `src/site_sector_all.py`, `src/exact_sector_all.py`, `src/product_m5_certs.py`, `src/product_m2_gap.py`, `src/su2_character_chaos_m5.py`.

---

## 2. Massive Gaussian chaos m=5 and mass depth

### 2.1 `L=4, M=8, n'=4, n=2, m²=1, m=5` (`NUMERICAL`)

Run `python3 src/run_massive_m.py 5 1.0 4` (`logs/massive_L4_m5.log`), `dim=792`, `dimc=56`, `t=364.6s`; checks: `iso_err=7.55e-15`, `proj_err=2.22e-16`, `res_T0=4.16e-16`, `comp_err=1.33e-15`, `lanc_res=9.42e-14` (`140` Lanczos iters).

| `m` | dim | `||S||` | `eps_X` | `alpha` | `beta` | `delta²` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 (report) | 8 | 1.7333088 | 0.2894708 | 0.9401709 | 1.1875843 | 0.0029142 | 0.1579545 | 0.0029148 |
| 2 (report) | 36 | 1.4232103 | 0.2066579 | 0.9618629 | 1.1620279 | 0.0197450 | 0.1335992 | 0.0279457 |
| 3 (report) | 120 | 1.2765889 | 0.1825302 | 0.9744544 | 1.1260571 | **0.0204161** | 0.0993078 | **0.0303415** |
| 4 (report) | 330 | 1.1560879 | 0.1650767 | 0.9804642 | 1.1025424 | 0.0186433 | 0.0802489 | 0.0293589 |
| **5 (new)** | **792** | **1.0415593** | **0.1485971** | **0.9841889** | **1.0912785** | **0.0165796** | **0.0728634** | **0.0275978** |

Cumulative maxima `m<=5` (argmax chaos): `||S||=1.7333088 (1)`, `eps_X=0.2894708 (1)`, `alpha=0.9841889 (5)`, `beta=1.1875843 (1)`, `delta²=0.0204161 (3)`, `eps_D=0.1579545 (1)`, `ell=0.0303415 (3)`.
**`NUMERICAL` conclusions:** `delta², ell` peak at `m=3`; `alpha` rises monotonically toward 1 (still strictly below 1 at `m=5`); `beta, eps_D, ||S||, eps_X` decrease monotonically from `m=1`. No blow-up appears at `m=5`; the high-chaos tail decays after its peak except `alpha` (which tends to the boundary 1).

### 2.2 Mass scan `L=3, M=6, n'=4, n=2` at `m=4,5` (`NUMERICAL`, non-legal torus)

`logs/massive_L3_massscan.log` (`src/run_massive_m.py m m2 3`):

| `m²` | m | `||S||` | `eps_X` | `alpha` | `beta` | `delta²` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5 (report) | - | - | 0.98443 | - | - | - | - |
| 0.1 | 4 | 1.7632922 | 0.4218392 | 0.9000616 | 1.1383613 | 0.0105877 | 0.1145582 | 0.0151686 |
| 0.1 | **5** | 1.5660611 | 0.3600216 | **0.9111385** | 1.1205778 | **0.0126163** | 0.0966504 | **0.0179916** |
| 0.01 | 4 | 2.8109720 | 0.8817450 | 0.8440604 | 1.2387281 | 0.0090388 | 0.1922430 | 0.0131909 |
| 0.01 | **5** | 2.7661005 | 0.8558073 | **0.8467845** | 1.2351087 | **0.0090590** | 0.1897106 | **0.0132065** |

At both `m²=0.1` and `m²=0.01`, `alpha, delta², ell` increase from `m=4` to `m=5`; `||S||, eps_X, beta, eps_D` decrease. This extends report's `m<=4` mass scan and shows **no fixed chaos depth `D=5` uniform in mass** in this testbed (`NUMERICAL`).

---

## 3. Product Gaussian exact all-chaos m=5,6 and rational PSD certificates

### 3.1 Exact per-chaos maxima (`PROVED`, exact Fraction arithmetic)

`logs/product_m5_certs.log` (from `src/product_m5_certs.py`; fiber formulas from `src/product_allchaos.py`, independently re-derived in `src/site_sector_all.py`):

**`L=4, M=8, n=2, n'=4, a=2`:**

| m | `||S||` | `eps_X` | `alpha` | `beta` | `delta²` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 9/16 | 9/112 | 1 | 29/28 | 559/117600 | 1/32 | 79/6144 |
| 6 | 17/32 | 17/224 | 1 | 29/28 | 1927/470400 | 1/32 | 287/24576 |

Cumulative `m<=6`: `||S||=1`, `eps_X=1/5`, `alpha=1`, `beta=15/14`, `delta²=1/100`, `eps_D=1/16`, `ell=1/48` (stabilized at `D=2`; matches report's all-m exact formulas for `L=4`, `||S||_m=1/2+2^{-(m-1)}`, `eps_X,m=||S||_m/7` for `m>=2`).

**`L=8, M=16, n=2, n'=4, a=4` (v7-legal window `L=2n+4`):**

| m | `||S||` | `eps_X` | `alpha` | `beta` | `delta²` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 2 | 1/7 | 1 | 883/840 | 559/117600 | 3/64 | 5/256 |
| 6 | 2 | 1/7 | 1 | 353/336 | 1927/470400 | 3/64 | 7/384 |

Cumulative `m<=6`: `||S||=9/4 (m=3)`, `eps_X=1/5 (m=1,2)`, `alpha=1`, `beta=299/280 (m=4)`, `delta²=1/100 (m=2)`, `eps_D=1/16 (m=4)`, `ell=1/48 (m=2,4)`.
Argmax sectors: m5 `beta=883/840` at `(0,1,0,1,1,0,1,1)`; `delta²=559/117600` at `(0,0,0,0,0,0,1,4)`; `eps_D=3/64` at `(0,1,0,1,0,1,0,2)`; `ell=5/256` at `(0,0,1,1,0,0,1,2)`; m6 `beta=353/336` at `(0,1,0,1,0,1,2,1)`, `delta²=1927/470400` at `(0,0,0,0,0,0,1,5)`, `eps_D=3/64` at same beta sector, `ell=7/384` at `(0,0,1,1,0,0,2,2)`. `||S||`/`eps_X` patterns at m5,m6 are `(0,0,1,0,0,1,2,1)` and `(0,0,1,0,0,1,3,1)` with `(S,A)=(2,14)`.

### 3.2 Rational PSD certificates (`PROVED`, exact rational matrices)

For every argmax sector above (`src/product_m5_certs.py` / `src/site_sector_all.py`):
- Build the exact rational block-sector matrices in site Wick basis (`Gram` diagonal `g_alpha=prod alpha_i!`, `T0` diagonal `lambda0(alpha)=1-c(alpha)/M`, coarse vector `v_c` with coefficients `prod_y C(ns_y,r_y)/2^{ns_y}`, `P_par=v_c v_c^T G/(v_c^T G v_c)`, `T_B=lambda_B P_par`, `T_A=I-P_par`).
- `beta`: exact rational `G(beta T0 - TB)` tested `PSD=True` with rational kernel dimension 1 via `indep_core.rpsd`/`rnull_basis`.
- `eps_D`: exact coarse-line scalar equality `T0(v_c) = (1-eps_D) TB(v_c)` verified in rational arithmetic (`mu=1-eps_D`).
- `delta²`: sector coarse rank is 1; exact rational rank-one identity `delta² = lambda_B/a * (E_p[1/λ0²]-E_p[1/λ0]²)` with `p_alpha ∝ g_alpha v_{c,alpha}²` verified equal to the stated fraction (e.g. `559/117600`, `1927/470400`).
- `ell`: exact rational rank-one identity `ell = a * Var_p(λ0)/λ_B` verified equal to the stated fraction.
- `alpha=1`: exact PSD proof from `src/product_allchaos.py` (`a lambda0 - 1 >= 0` in every fiber and zero diagonal witness with non-coarse directions; `PROVED` for all m, `L=4` and `L=8` with `a>=2`).
- `||S||`, `eps_X`: exact diagonal occupation values from `src/product_fullspace.py` (`S_A_occupation`), exact Fraction maxima over all compositions of `m`.
All asserts passed; matrix dimensions `D<=32` (sector `(0,1,0,1,1,0,1,1)` D=32).

### 3.3 Closed report residual `delta²` gap (`PROVED`)

`src/product_m2_gap.py` / `logs/product_m2_gap.log`: all 10 compositions of `m=2` into `L=4` scanned in exact rational arithmetic; maxima `beta=15/14` `(0,1,0,1)`, `delta²=1/100` `(0,0,0,2)`, `eps_D=1/16` `(0,1,0,1)`, `ell=1/48` `(0,0,1,1)`; sector `(0,0,0,2)` dim 3 rank 1 exact `delta²=1/100`; every other sector `<=1/100`. This supplies the exact rational sector-decomposition PSD upper certificate that report §0.1/§5 flagged as missing for product `m=2` `delta²`.

---

## 4. SU(2) character chaos m>=5 (`PROVED` formulas + exact rational certificates)

`src/su2_character_chaos_m5.py` / `logs/su2_character_chaos_m5.log`. Conventions: `X=chi_{1/2}=2cos theta`, characters `chi_{n/2}(U)` (`n=0,1,2,...`), Haar-orthonormal; Wilson density `w_beta/a0 = 1+sum_{n>=1} t_n(beta) chi_{n/2}`, `t_n=(n+1)I_{n+1}/I_1` (`t_0=1`), all `t_n>0` for `beta>0`.

### 4.1 Exact character fusion and moments

Fusion recursion `chi_{1/2} chi_{n/2}=chi_{(n-1)/2}+chi_{(n+1)/2}` (`n>=1`), `chi_{1/2}chi_0=chi_{1/2}` gives exact nonnegative integer coefficients `c_{k,n}` in `X^k = sum_n c_{k,n} chi_{n/2}`:
`k=2: (0,1),(2,1)`; `k=3: (1,2),(3,1)`; `k=4: (0,2),(2,3),(4,1)`; `k=5: (1,5),(3,4),(5,1)`; `k=6: (0,5),(2,9),(4,5),(6,1)`; `k=7: (1,14),(3,14),(5,6),(7,1)`; `k=8: (0,14),(2,28),(4,20),(6,7),(8,1)`; `k=9: (1,42),(3,48),(5,27),(7,8),(9,1)`; `k=10: (0,42),(2,90),(4,75),(6,35),(8,9),(10,1)`; `k=11: (1,132),(3,165),(5,110),(7,44),(9,10),(11,1)`; `k=12: (0,132),(2,297),(4,275),(6,154),(8,54),(10,11),(12,1)`.
Exact moment formula `PROVED`: `E_beta[X^k] = sum_{n=0}^k c_{k,n} t_n(beta)` (because `E_beta[chi_{n/2}]=t_n`). Check: `E[X^2]=1+t_2`, `E[X^4]=2+3t_2+t_4`, etc., matching report.
Exact rational character-spin density series (`t_n = beta^n sum_r T_{n,r} beta^{2r}`): `t_1: [1/2,-1/48,1/768,-1/11520,13/2211840]`, `t_2: [1/8,-1/128,1/1920,-13/368640,11/4587520]`, `t_3: [1/48,-1/640,1/9216,-23/3096576,251/495452160]`, `t_4: [1/384,-1/4608,1/64512,-53/49545216,2609/35672555520]`, `t_5: [1/3840,-1/43008,1/589824,-5/42467328,137/16986931200]`, `t_6..t_8` in log.

### 4.2 First-character-chaos failure (exact rational interval certificates)

Truncating at first character chaos keeps only `n<=1` in the density; since `t_n(beta)>0` for `beta>0` and all `c_{k,n}>=0`, every omitted `n>=2` term strictly increases `E_beta[X^k]` whenever `c_{k,n}>0`. For `k>=2`, `c_{k,n}>0` for some even/odd `n>=2`; hence **first-character-chaos truncation is never an upper bound for `E_beta[X^k]` (`k>=2`, `beta>0`)** (`PROVED` from positivity of Bessel series). Quantitatively, using positive Bessel series partial sums plus geometric tail bounds at `beta=1/2` (exact Fractions):
- `t_1 in [0.2474358566, 0.2474358566]`, `t_2 in [0.0307697213, 0.0307697213]`, `t_3=0.0025561720`, `t_4=0.0001594291`, `t_5=7.9596e-6`, `t_6=3.313e-7`, `t_7=1.18e-8`, `t_8=3.7e-10` (exact rational brackets in log).
- First-chaos deficit lower bounds (exact rationals in log): `E[X^2]: 0.0307697` (`t_2`), `E[X^4]: 0.0924686` (`3t_2+t_4`), `E[X^6]: 0.277725`, `E[X^8]: 0.864743`, `E[X^10]: 2.78124`, `E[X^12]: 9.18250`; odd `k=5,7,9,11` higher-character (`n>=2`) deficits `0.010233, 0.035834, 0.122911, 0.422644`.
These are rigorous finite rational certificates (no floating point used in the bounds).

### 4.3 Rational PSD certificates for Haar Hankel moment matrices

Haar moments `m_k=E_Haar[X^k]=c_{k,0}`: `1,0,1,0,2,0,5,0,14,0,42,0,132` (Catalan even, 0 odd). Exact integer Hankel matrices `H_N=(m_{i+j})_{0<=i,j<=N}` for `N=1..6` (sizes `2..7`) all pass exact rational PSD (`indep_core.rpsd=True`); diagonals `[1,1,2,5,14,42,132]`. This is an exact rational PSD certificate for the SU(2) Haar moment sequence (first-chaos truncation of `X^2,X^4,...` is not involved in this PSD statement; it certifies the full moment sequence, not a truncated measure).

### 4.4 Product-Haar SU(2) spin-character chaos ANOVA (`PROVED` rational formulas, extending report to i=10)

For `(U,V)~Haar_{SU(2)^2}`, `W=UV`, conditional expectation `Pi_1`: for characters `chi_i` (index `i`, spin `i/2`, dimension `d=i+1`), `Pi_1(chi_i(U)chi_j(V)) = delta_ij chi_i(W)/d`. In the diagonal Peter-Weyl sector dimension `d^4`, coarse rank `d^2`, coarse fraction `1/d^2`, fibre variance `A=1-1/d^2`:
i=1: 1/4, 3/4; i=2: 1/9, 8/9; i=3: 1/16, 15/16; i=4: 1/25, 24/25; **i=5: 1/36, 35/36; i=6: 1/49, 48/49; i=7: 1/64, 63/64; i=8: 1/81, 80/81; i=9: 1/100, 99/100; i=10: 1/121, 120/121**. For character degree `m>=5` (spins i/2 with i>=5), the coarse fraction is tiny (`<=1/36`), so higher SU(2) spin chaos is overwhelmingly fibre; complement variance strictly positive rational; exact PSD projection complement is scalar `d^2(d^2-1)` copies? (The diagonal sector orthogonal projection has spectrum `{1 (rank d^2), 0 (rank d^4-d^2)}`; the fibre variance `A` is exact rational and positive.) This is product-Haar (not Wilson) and scalar link-variable, consistent with report §4.

---

## 5. Is first-chaos truncation ever an upper bound?

**Structural lemma (`PROVED`).** For any model where the quadratic forms defining constants are direct sums over chaos sectors `m>=1`, `X = sup_{m>=1} X_m`, and the truncated constant is `X^{<=D}=max_{1<=m<=D} X_m <= X`. Therefore no finite-chaos truncation is an upper bound on `X` unless `X_D` (or earlier) already equals the supremum; in particular "first-chaos truncation upper-bounds the all-chaos constant" is false whenever some `X_m > X_1`.

**Exact/NUMERICAL counterexamples to first-chaos as upper bound:**
- Product Gaussian `L=4,m=2` (exact rational): `(beta,delta²,eps_D,ell)` first chaos `(1,0,0,0)` vs `m=2` `(15/14,1/100,1/16,1/48)`; all strictly larger.
- Product legal window `L=8,m<=6` (exact rational): `||S||`: 1 at m=1 vs 9/4 at m=3; `beta`: 1 vs 299/280 at m=4; `delta²`: 0 vs 1/100; `eps_D`: 0 vs 1/16; `ell`: 0 vs 1/48.
- Massive `L=4,m²=1,m<=5` (`NUMERICAL`): `alpha` 0.94017 -> 0.98419 (and all-chaos supremum `>=1` by report's theorem, `PROVED`, so first chaos fails globally); `delta²` 0.002914 -> peak 0.020416 (`7.00x`); `ell` 0.002915 -> peak 0.030341 (`10.41x`). `delta²,ell` peak at m=3 and decay at m=5.
- SU(2) single-plaquette character chaos (`PROVED`): first-character truncation (`n<=1`) misses all `n>=2`; exact rational positive deficit lower bounds for all `E_beta[X^k]`, `k>=2` at `beta=1/2`.

**Where first-chaos happens to attain the running maximum (through tested degree):**
- Product `L=4`: `||S||` (1 at m=1; exact decay for m>=2), `eps_X` (1/5 at m=1), `alpha=1` all m (`PROVED`).
- Product `L=8,m<=6`: `eps_X=1/5` at m=1,2; `alpha=1`; all other five constants violate first-chaos maximality by `m<=4` (exact).
- Massive `L=4,m²=1,m<=5`: `||S||` (1.7333 at m=1), `eps_X` (0.28947 at m=1), `beta` (1.18758 at m=1), `eps_D` (0.15795 at m=1) (`NUMERICAL`, not all-m proof). Massive `alpha` fails; `delta²,ell` fail.
Thus the settled answer: **first-chaos truncation is not an upper bound as a general principle (exact counterexamples in all three families); it only coincides with the attained all-chaos maximum for a proper subset of observables in special models, and never upper-bounds the full SDPI/BL constant list.**

---

## 6. Bridge to adjacent openings and external method analogues

**Transferable lemma (chaos-tail budget):** In any proof using chaos-truncated constants, the truncation is a lower bound; a tower-product summability argument `prod_j C_{B,j}` requires a **uniform-in-m** bound (or an explicit tail majorant), not a first-chaos estimate. The exact product-Gaussian sector formulas and rational PSD certificates give a reproducible benchmark (any proposed uniform-in-chaos inequality must reproduce `1,1/5,1,15/14,1/100,1/16,1/48` at `L=4`, and `9/4,1/5,1,299/280,1/100,1/16,1/48` cumulative at legal `L=8`). For massive models, first-chaos `delta²`/`ell` budgets are off by factors up to `7.0x`/`10.4x` at `L=4,m²=1` and peak depth moves outward as mass decreases (`NUMERICAL` at `m=5`), so any fixed-depth truncation uniform in mass fails. This moves Opening 19/20 (fixed-margin cross/leakage and optimized Gram margin) and Opening 21 (higher-chaos SDPI exact blocks) by supplying exact rational benchmark values and the explicit warning that `C_A^0>1` / all-chaos margin is unavoidable in Gaussian testbeds; it does **not** close any actual Wilson step. For Wilson/SU(2), the character-chaos fusion/moment/Hankel/ANOVA rational certificates are finite-plaquette/product-Haar inputs only; strong-coupling character tails and multi-plaquette summation remain `OPEN`.

**External method analogues (no transfer; cited per report/README):** an external public claim Haldane purity-bootstrap/gap and Grover arXiv:2611.07400 (finite-system purity criterion; method analogue only), rStation #4 total-purity recursion (AI-generated, unrefereed, claimed; no licence found, cite only), an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, no licence, no copying), Shoal `shoal/yang-mills-mass-gap` issues #8/#11, rStation papers #2/#4/#10/#11/#20 (cite URLs, unrefereed). None of these supplies a 4D weak-coupling chaos/character tail estimate; exact rational PSD certificates above are our own finite certificates only.

---

## 7. Files, reproducibility, and logs

All under `the working archive` (pure Python 3 stdlib, Fraction exact arithmetic where stated):
- `src/run_massive_m.py` - driver for massive `ThetaModel` chaos `m`; `logs/massive_L4_m5.log`, `logs/massive_L3_massscan.log`.
- `src/site_sector_all.py` - independent exact rational site-Wick block-sector builder; sanity `logs` via command output.
- `src/product_m5_certs.py` - exact scan/certificates product `L=4,8`, `m=5,6`; `logs/product_m5_certs.log`.
- `src/product_m2_gap.py` - exact `L=4,m=2` delta² PSD gap closure; `logs/product_m2_gap.log`.
- `src/su2_character_chaos_m5.py` - SU(2) fusion/moment/Taylor/Bessel interval/Hankel PSD/ANOVA certificates; `logs/su2_character_chaos_m5.log`.
- Copied read-only prior machinery in `src/` (`massive_theta.py`, `product_allchaos.py`, `product_fullspace.py`, `indep_core.py`, `exact_product_sector.py`, `exact_cert.py`, `haar_tail.py`, etc.) as credited in §1; new scripts import them without modifying originals.
- `src/find_best.py`, `src/exact_sector_all.py` - auxiliary exact sector scans (early formula checks; `exact_sector_all.py` retained as diagnostic, its delta² factor was corrected in `site_sector_all.py`/`product_m5_certs.py`).
**Reproduce:** from `the working archive`: `python3 src/product_m2_gap.py`, `python3 src/su2_character_chaos_m5.py`, `python3 src/product_m5_certs.py`; massive `m=5` `python3 src/run_massive_m.py 5 1.0 4` (~6 min). `product_m5_certs.py`/`su2_character_chaos_m5.py` take seconds to a minute.

## 8. Open / blockers

- **OPEN:** actual 4D SU(2) Wilson all-chaos/all-character-degree `(H2)`, SDPI, `(BL)`, `(X_avg)` bounds and mass gap; no external proof found in report.
- **OPEN:** uniform-in-mass/all-chaos proof for massive Gaussian `alpha<=1` and finite peak depth (only `m<=5` numerics here; report proves `lim alpha_m=1` lower bound), and exact rational certificates for massive `m=5` (dim 792 rational PSD would require structured/sector reduction not available for non-product covariance; we supply `NUMERICAL` for massive m=5 and exact rational certificates for product m=5,6 sectors plus SU(2) character finite matrices).
- **OPEN:** SU(2) Wilson character chaos beyond single-plaquette/product-Haar (multi-plaquette interacting Wilson measure, gauge-invariant block-channel all-chaos tail); no actual-Wilson transfer.
- **Dependency note:** external claims (rStation, Haldane/Grover analogues) are unverified method context only; no raw copies or unlicensed files used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
