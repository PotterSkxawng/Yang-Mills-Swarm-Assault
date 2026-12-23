# report - E3 Exploit-Computation: Higher-chaos exact truncation (Opening 18)

**Slot:** report · **Role:** E3 Exploit-Computation · **Date:** 2026-12-23
**Scope:** massive/product Gaussian chaos `m>=5`; SU(2) character chaos; rational PSD certificates; first-chaos failure quantification; tail monotonicity/boundedness.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Bottom line

1. **Exact answer to the upper-bound question: first-chaos truncation is NOT an upper bound, in either Gaussian or SU(2) character chaos** (`COUNTEREXAMPLE`, `PROVED` rational certificates). In Gaussian Wiener chaos every constant is an all-`f` supremum over chaoses; first-chaos and finite-chaos truncations are lower bounds. Here this is extended from `m<=4` (report) to an **explicit exact rational chaos-5 counterexample** in the massive Gaussian block model (`L=4, n=2, n'=4, m^2=1`):
   - exact rational PSD certificate at `m=1`: `(220/117) G T - G T_A` is PSD, so `alpha_1 <= 110/117 = 0.94017094...`;
   - exact rational chaos-5 witness `f = :X_0^5: - :X_1^5: - :X_2^5: + :X_3^5: + :X_4^5: - :X_5^5: - :X_6^5: + :X_7^5:` has
     \[
     \frac{\langle f,T_A f\rangle_G}{\langle f,Tf\rangle_G}
       =\frac{2565679673635925}{1350665820441216}=1.899566595\ldots>\frac{220}{117},
     \qquad \alpha_5\ge\frac{2565679673635925}{2701331640882432}=0.949783298\ldots>\frac{110}{117}.
     \]
     (A sharper 20-component rational witness gives ratio `1.943485373...`, `alpha >= 0.971742687...`.)
2. **Exact `m=5` computation completed for both Gaussian models** (`NUMERICAL`; `m=1,2` match exact rational/high-precision values; `m=3,4` reproduce report):
   - Massive `L=4` `m=5`: `alpha=0.9841849240`, `beta=1.0912785141`, `delta^2=1.65795948e-2`, `eps_D=0.0728633857`, `ell=2.75977771e-2`, `||S||=1.0415592991`, `eps_X=0.1485970716`.
   - Product `L=4` `m=5`: `alpha=1`, `beta=29/28=1.0357142857`, `delta^2=4.75340136e-3`, `eps_D=1/32=0.03125`, `ell=1.28580729e-2`, `||S||=9/16=0.5625`, `eps_X=9/112=0.0803571429`.
3. **First-chaos failure quantification (`NUMERICAL` + exact rational witnesses):** massive `alpha_m` increases strictly over `m=1..5`: `0.940171, 0.961863, 0.974454, 0.980464, 0.984185` (toward `1`; the all-chaos supremum is `OPEN`). Massive `delta^2` peaks at `m=3` (`0.020416`) and is still `5.69x` its first-chaos value at `m=5`; `ell` peaks at `m=3` (`0.0303415`) and is `9.47x` its first-chaos value at `m=5`. In product Gaussian all SDPI constants are maximized at `m=2` (or are constant `alpha=1`) and values through `m=5` confirm stabilization; `||S||`, `eps_X` decrease monotonically in both models through `m=5`.
4. **Nuance - first-chaos can happen to be the worst tested chaos for some observables/models (`NUMERICAL`):** in the massive `L=4` model `beta`, `eps_D`, `||S||`, `eps_X` are largest at `m=1` (`beta=1.187584`, `eps_D=0.157955`, `||S||=1.733309`, `eps_X=0.289471`); in product Gaussian `beta,delta^2,eps_D,ell` are largest at `m=2` with first-chaos values `(1,0,0,0)`. Thus a first-chaos value is never a proof of an all-chaos upper bound, and is not an upper bound whenever any higher chaos exceeds it; it can coincide with the maximum only as a model-specific fact requiring an all-chaos proof (`OPEN` in general).
5. **SU(2) character chaos computed exactly (`PROVED` finite character algebra + rigorous rational interval certificates):** exact Clebsch-Gordan/ballot tables for `X^m = chi_1^m` through `m=24`; Haar moments `E[X^{2n}]=Catalan(n)` and exact rational LDL PSD certificate for the `7x7` Catalan Hankel matrix (degrees `0..24`); rigorous rational enclosures of single-plaquette SU(2) Wilson character coefficients `t_k(beta)=(k+1)I_{k+1}(beta)/I_1(beta)` via positive Bessel series at `beta=1, 11/5, 4`; `7x7` moment Hankel interval-LDL PSD certificates certified at all three couplings; exact rational **strict positive lower bounds** on the first-character truncation gap `mu_m - mu_m^{<=1} > 0` for all `m=2..12` at all three `beta` (e.g. `beta=11/5`, `m=4` gap `>=1.4422`, `m=6 >=4.4138`, `m=12 >=150.56`). Because all character multiplicities are nonnegative and `t_k>0`, first-character truncation is a strict lower bound on moments, never an upper bound.
6. **Scope:** all results are finite-dimensional Gaussian block-model or finite SU(2) character-algebra computations. **No actual 4D SU(2) Wilson all-chaos upper bound or mass-gap proof is obtained; all actual-Wilson inputs remain `OPEN`.**

---

## 1. Exact Gaussian chaos quantifier and rational certificates

### 1.1 Exact `sup_m` structure (`PROVED`, inherited from earlier working reports and re-used)

For a centred Gaussian model with `C` (`I` product; `(m^2 I + L_periodic)^{-1}` massive on the `M=2L=8` fine torus), chaos-`m` Wick monomials `w_I` (`I` multisets of `m` sites) have Gram `G[I,K]=sum_sigma prod_r C[I_r,K_{sigma(r)}]`. Every conditional expectation block-averaging operator is `Gamma(Q)=oplus_m Sym^m(Q)`; all Riesz operators `T, T_A, T_B, S, A` are block-diagonal in chaos degree. Hence for every coefficient `c in {||S||, eps_X, alpha, beta, delta^2, eps_D, ell}`
\[
c_{\rm all}=\sup_{m\ge1} c_m,\qquad c_{\le D}:=\max_{1\le m\le D}c_m\le c_{\rm all}.
\tag{1.1}
\]
First-chaos is therefore never an upper bound unless every higher chaos is `<=` it; any exact witness with `c_m>c_1` refutes first-chaos upper-bound claims.

### 1.2 `m=1` exact rational PSD upper certificate (`PROVED`, `logs/certificates.log`)

For massive `L=4, n=2, m^2=1`, exact rational `G,T,T_A` from earlier working reports exact builders (copied read-only to `src_w3295/`):
\[
\frac{220}{117}\,G T - G T_A \succeq 0
\quad\Longleftrightarrow\quad
\alpha_0^{(1)}=\lambda_{\max}(T_A,T)\le\frac{220}{117},
\qquad \alpha^{(1)}=\frac{\alpha_0^{(1)}}{a}\le\frac{110}{117}=0.940170940\ldots
\]
checked exactly by rational symmetric-pivoting PSD test (`psd_rat=True`). This certificate is independent of any eigensolver.

### 1.3 `m=5` exact rational lower witnesses (`PROVED`/`COUNTEREXAMPLE`, `src/certificates.py`, `tables/m5_exact_witness.json`)

The top Ritz vector of the `m=5` generalized problem (`alpha0=1.968369847992`, `alpha=0.984184923996`) is dominated by eight single-site fifth Wick powers, each of magnitude `~0.36-0.38`. Rounding those eight coefficients to `+-3/8` and rescaling gives the compact rational witness
\[
f_A = :X_0^5: - :X_1^5: - :X_2^5: + :X_3^5: + :X_4^5: - :X_5^5: - :X_6^5: + :X_7^5: .
\]
Exact sparse `Fraction` evaluation (`src/exact_sparse.py`) using integer Gram permanents `105^5 G[I,K] in Z` and exact coarse-spatial projection `P_par` via fraction-free Bareiss solve on the 56-dim coarse Gram gives:
- `||f_A||_G^2 = 11980352/694575`,
- `<f_A,T_A f_A>_G = 91033441/5556600`,
- `<f_A,T f_A>_G = 18759247506128/2175094411875`,
- exact ratio `2565679673635925/1350665820441216 = 1.899566595087... > 220/117`, i.e. `alpha_5 >= 2565679673635925/2701331640882432 = 0.949783298 > 110/117`.

A 20-component denominator-10 witness `f_B` gives `<f_B,T_A f_B>/<f_B,T f_B> = 1354693102955010603125/697043117289563160576 = 1.943485373219...`, `alpha_5 >= 0.9717426866 > 110/117`. Both inequalities are exact `Fraction` comparisons, not floating point. This proves:
**COROLLARY (`PROVED`):** in the massive Gaussian block model first-chaos truncation fails as an upper bound for `alpha` at chaos `m=5`; combined with report exact `m=2` rational witnesses, first-chaos fails for `alpha,beta,delta^2,eps_D,ell` in Gaussian testbeds.

---

## 2. Chaos `m=5` numerical values and truncation tails

### 2.1 Method (`src/chaos_pipeline.py`)

`m=5` has fine dimension `N=C(12,5)=792`, coarse dimension `r=C(8,5)=56`. Full dense `792x792` rational matrices are avoided by using the rank-56 projection structure: `P'_x=Sym^5(Q'_x)` has image exactly supported on the 4-site complement of cube `x`; `P_par` has image the 56 coarse block monomials. `S0` (union of complement monomial spaces) has dimension `d=280`; `T^{-1}U` and the B-metric `T^{-1}T_A` Lanczos are solved exactly (float) through the `d x d` Woodbury system `(I-K_S)^{-1}` (residual `T V-U` `<= 9e-15`). All seven coarse matrices (`M,N,Tr,Br,S,A`) use the same formulas as report `fast_constants.py`, validated at `m=1,2` against exact/dense values to `<1e-12`. `m=5` runtimes: massive `285.5s`, product `231.5s` (`logs/massive_m5.log`, `logs/product_m5.log`).

### 2.2 Table all chaos `m=1..5` (`L=4, n=2, n'=4`; `m<=4` from report reproduced here; `m=5` new; `NUMERICAL`)

| model | `m` | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| massive | 1 | 1.733309 | 0.289471 | 0.940171 | 1.187584 | 2.91424e-3 | 0.157955 | 2.91477e-3 |
| massive | 2 | 1.423210 | 0.206658 | 0.961863 | 1.162028 | 1.97450e-2 | 0.133599 | 2.79457e-2 |
| massive | 3 | 1.276589 | 0.182530 | 0.974454 | 1.126057 | 2.04160e-2 | 0.0993078 | 3.03415e-2 |
| massive | 4 | 1.156088 | 0.165077 | 0.980464 | 1.102542 | 1.86433e-2 | 0.0802489 | 2.93589e-2 |
| **massive** | **5** | **1.041559** | **0.148597** | **0.984185** | **1.091279** | **1.65796e-2** | **0.0728634** | **2.75978e-2** |
| product | 1 | 1 | 0.2 | 1 | 1 | 0 | 0 | 0 |
| product | 2 | 1 | 0.142857 | 1 | 1.071429 | 1.00000e-2 | 0.0625 | 2.08333e-2 |
| product | 3 | 0.75 | 0.107143 | 1 | 1.035714 | 7.89116e-3 | 0.03125 | 1.82292e-2 |
| product | 4 | 0.625 | 0.0892857 | 1 | 1.035714 | 6.25000e-3 | 0.03125 | 1.56250e-2 |
| **product** | **5** | **0.5625** | **0.0803571** | **1** | **1.035714** | **4.75340e-3** | **0.03125** | **1.28581e-2** |

Product `m=5` values equal `9/16`, `9/112`, `29/28`, `1/32` to displayed precision (`NUMERICAL` identification; `alpha=1` is exact at every chaos in product Gaussian per report sector theorem context). Full table: `tables/chaos_m5_summary.csv`.

### 2.3 Tail monotonicity / boundedness summary

- **Massive `alpha_m`** strictly increases `0.940171 -> 0.961863 -> 0.974454 -> 0.980464 -> 0.984185`; gap `1-alpha_m` shrinks by factor `3.78x` from `m=1` to `m=5`. Whether `sup_m alpha_m=1` or `<1` is `OPEN`; convergence to `1` would make the natural `C_A^0=1` Gram margin zero in the all-chaos limit.
- **Massive `delta^2_m`, `ell_m`** increase through `m=3` (`7.00x`, `10.41x` first-chaos), then decrease slightly at `m=4,5` while remaining `5.69x`, `9.47x` first-chaos; bounded below `m=3` peak numerically.
- **Massive `beta_m`, `eps_D,m`, `||S||_m`, `eps_X,m`** decrease monotonically `m=1..5`; first chaos is the largest tested chaos for these four in this model.
- **Product Gaussian** all SDPI constants peak at `m=2` and are constant/decreasing for `m=3..5`; `||S||,eps_X` decrease strictly; all finite through `m=5`. All-`m` saturation is `OPEN`/conjectural beyond tested chaos.

---

## 3. SU(2) character chaos (exact finite character algebra + rational interval certificates)

This is the finite SU(2) character-algebra testbed, not a 4D Wilson all-chaos theorem.

### 3.1 Exact Clebsch-Gordan powers (`PROVED`, `src/su2_character_chaos.py`)

Label irreps by integer `k=2j>=0` (`chi_k`, dimension `k+1`). Product `chi_a chi_b = sum_{r=|a-b|, step 2}^{a+b} chi_r`. Exact integer recursion gives `X^m=chi_1^m` with ballot multiplicities `M[m][k]=C(m,r)-C(m,r-1)` at `k=m-2r`; verified exhaustively for `m<=24`:
\[
X^5=\chi_5+4\chi_3+5\chi_1,\quad
X^6=\chi_6+5\chi_4+9\chi_2+5\chi_0,\quad
X^{12}=\chi_{12}+11\chi_{10}+54\chi_8+154\chi_6+275\chi_4+297\chi_2+132\chi_0
\]
(full rows `m=0..24` in `tables/su2_character_chaos.json`, log `logs/su2_character_chaos.log`).

### 3.2 Haar moments and Catalan Hankel PSD certificate (`PROVED`)

Under Haar measure `E[chi_k]=delta_{k0}`, so `E[X^m]=M[m][0]`: `E[X^{2n}]=Catalan(n)` (`1,1,2,5,14,42,132,...`) and `E[X^{odd}]=0` verified through `m=24`. The even-moment `7x7` Hankel matrix `C_{a,b}=E[X^{2(a+b)}]=Catalan(a+b)` (`a,b=0..6`, degrees through `24`) has exact rational LDL pivots
\[
1,\ 1,\ 9,\ \frac{623}{9},\ \frac{480297}{623},\ \frac{2754580660841}{299225031},\ \frac{93757368285040194574067797}{824239483632148711071}
\]
(all positive rationals; exact `LDL` certified). So the Catalan Hankel form is positive definite with an exact rational PSD certificate.

### 3.3 Single-plaquette SU(2) Wilson character coefficients and moment Hankel certificates

For the central single-plaquette heat-kernel measure `d nu_beta(U) ∝ exp((beta/2) chi_1(U)) dU`, standard SU(2) character expansion gives `t_k(beta)=(k+1) I_{k+1}(beta)/I_1(beta)>0` (`t_0=1`), and moments `mu_m=E[X^m]=sum_k M[m][k] t_k(beta)`.

**Rigorous enclosures (`PROVED` arithmetic):** using the positive series `I_n(beta)=sum_{r>=0}(beta/2)^{2r+n}/(r!(r+n)!)`, rational partial sums plus exact geometric tail bound (ratio `rho=(beta/2)^2/((R+1)(R+n+1))`, `R=18`) produce exact rational intervals `[t_k^-,t_k^+]` with widths `<=1e-22` at `beta=1`, `<=4e-32` at `beta=11/5`, `<=3e-23` at `beta=4`. (e.g. `beta=11/5`: `t_1=0.928958050541...`, `t_2=0.466478043980...`, `t_3=0.161632304792...`, `t_4=0.042771112121...`, `t_6=0.001642853446...`).

**Interval-LDL rational PSD certificates:** using fixed-point integer interval arithmetic (`SCALE=10^12`, outward rounding) on the `7x7` moment Hankel matrices `H_{a,b}=mu_{a+b}` gives certified strictly positive pivots at all three couplings (`tables/su2_character_chaos.json`, log):
- `beta=1`: pivots lower bounds `1, 0.886903, 0.884725, 0.884707, 0.884707, 0.884707, 0.884707` (all interval lower endpoints `>0`);
- `beta=11/5`: pivots `1, 0.603515, 0.575874, 0.574711, 0.574685, 0.574684, 0.574684`;
- `beta=4`: pivots `1, 0.293753, 0.215564, 0.205758, 0.204969, 0.204930, 0.204908`.
Each pivot is reported as an exact scaled-integer interval `[lo,hi]` with `lo>0`; hence the true rational/enclosing Hankel matrices are positive definite.

**First-character truncation gap (`PROVED` strict positivity):** truncating `X^m` at character label `k<=1` drops only nonnegative multiplicity positive-`t_k` terms for `k>=2`, so
\[
\mu_m-\mu_m^{\le1}=\sum_{k\ge2}M[m][k]t_k(\beta)>0
\]
with exact rational lower bounds computed from the `t_k^-` enclosures, e.g. at `beta=11/5`:
`m=2: >=0.466478`, `m=3: >=0.161632`, `m=4: >=1.442205`, `m=5: >=0.655681`, `m=6: >=4.413801`, `m=8: >=13.928342`, `m=10: >=45.248668`, `m=12: >=150.560900`; all `m=2..12` gaps positive at `beta=1,11/5,4` (full exact fractions in JSON/log). Thus in SU(2) character chaos, first-character truncation is a strict lower bound, never an upper bound.

---

## 4. External survey integration (report)

Read `the working archive` and `PUBLIC_SURVEY.md` (snapshot 2026-12-23 04:25Z). Relevant verified findings integrated:
- **No external development closes or directly bounds the campaign's 4D weak-coupling `E,(H1),(H2),P` inputs.** All external 4D weak-coupling/purity objects remain `CLAIMED`/unrefereed or conditional: an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) is existence-only, no uniqueness/gap; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, no files copied) is SU(2), subsequential, one observable, no gap; Shoal `shoal/yang-mills-mass-gap` issues #8/#11 are verification/statement-fidelity, not a gap proof; KITP 3rd/4th statements do not endorse a gap theorem.
- **Purity-bootstrap method analogues** (an external public claim "The periodic spin-one Haldane gap" 2026-09-24; T. Grover arXiv:2611.07400; rStation papers #2/#4/#11 `<https://rstation.ai/problems/yang_mills/papers>` AI-generated, no explicit licence, cite only; Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2`, CC-BY-4.0; arhancanli WIP no licence cite only; Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` Apache-2.0 + Hexagon `2611.00321v2`/`2611.00369v2`) are not 4D all-chaos bounds. They motivate the finite-system truncation/tail quantifier but supply no input here; our exact rational PSD certificates are self-contained (`src_w3295` copied read-only from internal earlier working reports).
- Exact rational certificate packaging follows the workflow style of Yi Yu Zenodo 25530047 (no licence, cite only) and Shoal checks, without using their numbers.

**Credit lines:** Internal predecessors report (higher-chaos `m<=4`, exact `m=1,2` rational certificates, `fast_constants` formulas) and report (`PROJECTOR_EXACT` exact builders), report (`GAUSSIAN_4D_ALLCHAOS` product sector context). External: CMI; KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25); Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge & E. Sussman `Yang--Mills-LLM-experiment` (cite only, unlicensed); M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); S. Armstrong `balaban-lean` and `yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); A. Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); T. Grover arXiv:2611.07400; an external public claim Haldane gap preprint (openai/math); rStation papers #2/#4/#11 (AI-generated, cite only); arhancanli/yang-mills-mass-gap (no licence, cite only); Yi Yu Zenodo 25530047 (no licence, cite only); H. Shen arXiv:2611.39042; J. Piazza & H. Shen arXiv:2610.35286; R. Nissim arXiv:2510.22788; T. Misumi arXiv:2612.00849. No unlicensed files were copied.

---

## 5. Consumer chain and scope guard

- **What this changes:** exact all-chaos bookkeeping: any consumer using first-chaos `alpha,beta,delta^2,eps_D,ell` as an upper bound is invalid; in massive `L=4` the first-chaos `alpha` is exceeded by an exact rational chaos-5 vector, and higher chaos `delta^2,ell` is `5.7-10.4x` larger; in SU(2) character moments first-character truncation is strictly below the true moment by exact rational lower bounds at `m>=2`.
- **What this does not change:** actual 4D SU(2) Wilson `(H2)`/`(BL)`/`(X_avg)`/mass gap remains `OPEN`. The Gaussian and SU(2) character models are finite-dimensional testbeds; no actual-Wilson all-`f` upper bound is proved or refuted here. Product Gaussian `C_A=1` at every `m` and compact-group pinning/curvature remain outside Gaussian conclusions.
- **Circularity:** massive Gaussian `m^2=1` is a gapped surrogate; its constants (e.g. `alpha_m` rising toward 1) are not tower-law or 4D Wilson estimates. SU(2) single-plaquette character chaos does not control loop-degree/support sums in the 4D Wilson polymer expansion at crossover.

---

## 6. Open problems / next steps

1. **OPEN:** determine whether `sup_{m>=1} alpha_m = 1` or `<1` for massive/product Gaussian block models; our `m=5` value `0.984185` and exact witness `0.971743` show slow approach; a proof of `<1` would give a uniform positive all-chaos Gram margin, while `=1` kills the `C_A^0=1` Gram criterion in the all-chaos limit.
2. **OPEN:** all-`m` product-Gaussian SDPI saturation at `m=2` (observed through `m=5` at `L=4`: `beta<=15/14`, `delta^2<=1/100`, `eps_D<=1/16`, `ell<=1/48`, `alpha=1`); prove or find a higher-chaos outlier.
3. **OPEN:** compute `m=6,7` massive/product (`N=1716/3432`, `d=448/672`) - `m=6` setup is feasible with the `S0` Woodbury pipeline but roughly `>10x` the `m=5` runtime in pure stdlib; not run here.
4. **OPEN (Wilson):** all-`f`/all-character-degree upper bounds at 4D Wilson weak coupling/crossover remain open; SU(2) character cumulant/loop-support tail uniform in spin and loop degree is missing. The SU(2) PSD/Hankel certificates here are finite-plaquette testbeds only.
5. **OPEN:** whether the massive `beta,eps_D,BL,eps_X` observed monotone decrease from `m=1` persists to all `m` (numerical through `m=5`; no theorem).

---

## 7. Files, reproducibility, and verification

All paths under `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; `src_w3295/` read-only copy of earlier working reports exact builders.

- `src/chaos_pipeline.py` - sparse rank-56 `m>=5` pipeline; `python3 src/chaos_pipeline.py {massive|product} 5 4` reproduces `logs/massive_m5.log` / `logs/product_m5.log` (runtime ~4-5 min); `--alpha-only` saves top Ritz vector `logs/alpha_vec_massive_m5.json`.
- `src/exact_sparse.py` - exact rational sparse Wick Gram/PSD quadratic forms (`P=105C` integer permanents, Bareiss coarse solve).
- `src/certificates.py` → `logs/certificates.log`, `tables/m5_exact_witness.json` - `m=1` PSD upper cert + exact `m=5` rational witnesses A/B (runtime ~3s).
- `src/su2_character_chaos.py` → `logs/su2_character_chaos.log`, `tables/su2_character_chaos.json` - exact SU(2) CG powers through `m=24`, Catalan Hankel exact LDL, rigorous Bessel intervals and interval-LDL Hankel certificates at `beta=1,11/5,4`, first-character gaps (runtime ~1s).
- `src/checks.py` → `logs/checks.log` - **70 PASS / 0 FAIL** auditing exact fractions, witnesses, log values, trends, SU(2) JSON certificates, files.
- `tables/chaos_m5_summary.csv` - full `m=1..5` table; `tables/su2_character_chaos.json`, `tables/m5_exact_witness.json`; `logs/` raw logs.
- Public submission prepared through `the release process/submit_public.py --wave report --slot report` to the private inbox; repo integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.

**Final verdict:** exact rational chaos-5 witnesses (`alpha` massive) and SU(2) character moment/gap certificates settle the Opening-18 upper-bound question negatively (first-chaos truncation is not an upper bound); `m=5` massive/product constants are computed with reproducible logs and tail trends; actual 4D SU(2) Wilson all-chaos bounds remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
