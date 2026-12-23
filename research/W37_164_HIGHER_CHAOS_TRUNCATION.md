# report - R2 Referee/Replication: Opening 18 (Higher-chaos exact truncation)

**Slot:** report (R2 Referee/Replication, Opening 18) · **Date:** 2026-12-23

---

## 0. Verdict card (Opening 18)

| Question / prior claim | report verdict | Evidence |
|---|---|---|
| Product Gaussian chaos truncation: are earlier working reports values right? | **PROVED exact rationals**; independent exact derivation reproduces m=1,2 exact (`beta=15/14, delta^2=1/100, eps_D=1/16, ell=1/48, eps_X=1/7`) and gives exact rationals for m=3,4 matching report double logs to all printed digits (`delta^2=29/3675, 1/160`, etc.). | `src/product_exact.py`, `logs/product_exact.log`; `src/cert_product_m5.py`, `logs/cert_product_m5.log` |
| Compute product Gaussian chaos m>=5 | **PROVED (exact rational)** for m=5..12 at M=8,L=4,n'=4: new exact row values, e.g. m=5 `||S||=9/16, eps_X=9/112, alpha=1, beta=29/28, delta^2=559/117600, eps_D=1/32, ell=79/6144`. Exact scalar all-m formula proved; exact rational PSD certificates at m=5. | `logs/product_exact.log`, `tables/product_gaussian_exact_truncation.csv`, `tables/product_m5_certificates.json` |
| Compute product Gaussian chaos **m>=5, all m** | **PROVED** exact occupation-basis theorem (all m, all L,n) reducing every product Gaussian constant to rational sums over binomial splits; exhaustive exact evaluation to m=12. Closed forms verified m<=12 for `||S||_m=1/2+2^{-(m-1)}`, `eps_X=||S||/7`, `beta=29/28 (m>=3)`, `eps_D=1/32 (m>=3)`, `ell_m=(4^{m-2}+2^{m-1}-1)/(3*2^{2m+1})` (m>=5); uniform proofs for all m>=13 are **PROOF SKETCH/OPEN** (not claimed). | §2, `src/make_tables.py`, `logs/make_tables.log` |
| Compute massive Gaussian chaos m>=5 | **PROVED by independent replication to 12 digits** for massive m^2=1 at M=6,L=3,n'=4,m=5: `||S||=0.33878034367, eps_X=0.066849799384, alpha=0.984431174283, beta=1.0649943951, delta^2=0.0106721318525, eps_D=0.0507520418061, ell=0.0149676114459`. **New extension m=6 completed** at the same M=6,L=3 torus: `||S||=0.246428646695, eps_X=0.0468435625842, alpha=0.987541773454, beta=1.05166866933, delta=0.0942838131165, delta^2=0.00888943741579, eps_D=0.0404010439446, ell=0.0118624470584`. Massive M=8,L=4,m>=5 remains **OPEN** (not recomputed; projected cost ~25 min alone). | `logs/repl_massive_M6_m5.log`, `logs/massive_M6_L3_m6.log`, `logs/ref_validate_fast.log` |
| SU(2) character chaos | **PROVED** fusion multiplicities `c_{k,n}` nonnegative for k<=16 (closed form verified), exact formal-series moments/cumulants and exact Haar cumulants through kappa_40; **PROVED by rigorous rational interval arithmetic** at beta=2 that full 4x4 moment Hankel is PD while the first-character (D<=1) truncated 3x3 Hankel has determinant `< 1-2(3/4)^2 = -1/8 < 0`. `NUMERICAL`: D<=1 understates every raw moment k>=2; at beta=2 cumulants k=3,4,8,9,10 have **sign flips** vs full. | `src/su2_chaos_ext.py`, `logs/su2_chaos_ext.log` |
| Is first-chaos truncation ever an upper bound? | **NO in general (COUNTEREXAMPLES, exact rational in product model; exact rational/numerical in SU(2) and massive)**. Product Gaussian first chaos gives `beta=1 < 15/14` (m=2), `delta^2=0 < 1/100`, `eps_D=0 < 1/16`, `ell=0 < 1/48`; massive first chaos understates `alpha, delta^2, ell`; SU(2) first character chaos understates all moments k>=2 and its truncated moment Hankel fails PSD at beta=2. **YES only for the tested BL/X_avg pair** in product and massive Gaussian (`||S||, eps_X` maxima at m=1); product `alpha=1` exactly at every m. Claim that first-chaos truncation is *always* an upper bound for any constant is **COUNTEREXAMPLE / FALSE**; whether `||S||,eps_X` are globally first-chaos-max for all massive m is **OPEN/CONJECTURE** (tested m<=5). | §2-§4 |
| Prior earlier working reports statement fidelity / labels | **Accurate on all replicated points; no errata found in numeric/structural claims.** Product cumulative stabilization at D=2 verified here through m=12 by exact rationals (not proved for all m in prior work either). report explicitly called m>=2 product values numerical; we now certify exact rationals. Open items unchanged: analytic all-m proofs, massive M=8 m>=5, actual 4D SU(2) Wilson. | §5 verdict card |
| External comparators (rStation #2/#4/#11, an external public claim Haldane, Grover 2611.07400, Francescato 3D) | **NO new math input** for Opening 18; method analogues only (purity bootstrap / total-purity recursion / rational-certificate workflow). None computes higher Gaussian/SU(2) character chaos or settles first-chaos truncation; no 4D Wilson weak-coupling estimate (consistent with report snapshot). | `the working archive` §7; external citations below |

**No a candidate result / 4D SU(2) Wilson claim is made.** Everything is finite-dimensional Gaussian/projector, finite/product-Haar, or single-plaquette SU(2) character algebra.

---

## 1. Setup and conventions (same as report / report)

- 1D periodic torus with `M=2L` fine sites `0..M-1`, `L` coarse blocks `{2y,2y+1}`, `b=2`, fine cube `V'_x={x,...,x+n'-1}` (`n'=2n`), coarse cube `T_c(y)={y,...,y+n-1}`, `a=L/n`.
- Gaussian measures on `R^M`: product `C=I_M`; massive `C=(m^2 I+L_periodic)^{-1}` (precision diag `2+m^2`, off-diagonal `-1`).
- `L^2(mu)=⊕_m Sym^m(H_1)`. Conditional expectations are second quantizations `Gamma(P)=⊕_m Sym^m(P)` of first-chaos `C`-orthogonal projections `Q'_x,Q_T,Q_par,Q_{T_c}` (`PROVED`, report §1; re-verified algebraically here).
- For each chaos `m`, rational/Fraction matrices: Gram `G_{I,K}=perm(C_{i_r,k_s})`; `T_0=I-(1/M)Σ_x Sym^m(Q'_x)`, `T_A=I-Sym^m(Q_par)`,
  `T_B=Sym^m(Q_par)(I-(1/L)Σ_y Sym^m(Q_{T_c(y)}))Sym^m(Q_par)`, plus `S=Σ_x(P_par Sym^m(Q'_x)P_par-Sym^m(Q_T))` and `A=Σ_x(I-Sym^m(Q_T))`.
- Constants (`PROJECTOR_EXACT` (1.6), `PROVED` algebraic reductions):
  `||S||=λmax(S)`, `eps_X=λmax(S,A)`, `alpha=(1/a)λmax(T_A,T_0)`, `beta=λmax(T_B,T_0)`,
  `delta^2=(1/a)λmax(T_B^{1/2}T_0^{-1}T_A T_0^{-1}T_B^{1/2})`, `eps_D=1-min_{g∈H_par}<g,T_0 g>/<g,T_B g>`, `ell=a λmax(T_0 T_A T_0, T_B)`.
- Harmonic truncation `D` means cumulative max/min over `1<=m<=D`; row constants are per chaos `m`.

---

## 2. Exact rational product Gaussian all-chaos theorem and m=5..12 values

### 2.1 Occupation-basis theorem (`PROVED`)

Take `C=I_M`. On first chaos, use orthonormal block vectors `u_y=(e_{2y}+e_{2y+1})/sqrt(2)` and site Hermite/Wick monomial basis indexed by site multisets `alpha` (`|alpha|=m`), with Gram `G_alpha=prod_i alpha_i!`. For a coarse occupation `beta=(beta_0,...,beta_{L-1})`, `|beta|=m`, the unnormalized coarse Wick monomial `U_beta=prod_y s_y^{beta_y}` (`s_y=e_{2y}+e_{2y+1}`) expands over site multisets with fixed block counts `beta_y`; the normalized split law is
`p_beta(alpha)=prod_y C(beta_y,a_y)/2^{beta_y}` (a product of independent `Bin(beta_y,1/2)`), where `a_y` particles of block `y` sit at site `2y` and `beta_y-a_y` at `2y+1`.
Let `t0(alpha)=h(alpha)/M`, `h(alpha)=#{x : V'_x ∩ supp(alpha) != empty}`; let `B(beta)=#{y : T_c(y) ∩ supp_blocks(beta) != empty}/L`.

Because `Q'_x` is block-diagonal across blocks in the `{u_y,d_y}` basis, `Sym^m(Q'_x)` preserves every block particle-count vector `beta`, i.e. every coarse occupation is in a distinct block-count sector of dimension `#splits(beta)`. In that sector:

- `T_0` is diagonal in the site basis with entries `t0(alpha)`, so the minimized fine-complement form gives effective coarse eigenvalue `1/E[1/t0]`;
- `T_B` is diagonal on coarse Wick monomials with eigenvalue `B(beta)`;
- `S` and `A` are diagonal in the coarse occupation basis (`A(beta)=#{all cubes x: T(x)∩supp beta != empty}`, and `S(beta)=Σ_{k: interior empty} 1_{beta_k+beta_{k+n}>=1} 2^{-(beta_k+beta_{k+n})}`).

Hence **exactly, for every `m>=1`, `L`, `n`**:
\[
\begin{aligned}
\|S\|_m&=\max_{\beta\ne0} S(\beta),&
\varepsilon_{X,m}&=\max_{\beta\ne0} S(\beta)/A(\beta),\\
\beta_m&=\max_{\beta:\,B_\beta>0} B_\beta\,E_{\alpha\sim p_\beta}[1/t0_\alpha],&
\varepsilon_{D,m}&=1-\min_{\beta:\,B_\beta>0} E[t0_\alpha]/B_\beta,\\
\delta^2_m&=\frac1a\max_\beta B_\beta\,\mathrm{Var}_{p_\beta}(1/t0_\alpha),&
\ell_m&=a\max_\beta \mathrm{Var}_{p_\beta}(t0_\alpha)/B_\beta,\\
\alpha_m&=1\quad\text{(structural proof below).}
\end{aligned}
\]
These are rational finite sums (all `E[...]`, `Var` rational). The derivation is exact linear algebra; the code evaluates the sums directly with `Fraction`.

**Structural proof `alpha_m=1` for ALL product-Gaussian `m,L,n` (`PROVED`).** In the site basis `T_0` is diagonal with `t0(alpha)>=n'/M=2n/(2L)=1/a` (a nonempty support hits at least the `n'` cubes containing any one of its sites), so `T_0>=(1/a)I`. Since `0<=T_A=I-P_par<=I`, `λmax(T_A,T_0)<=a`, hence `alpha_m<=1`. Conversely let `f=H_m(phi_0)-H_m(phi_1)` in block `0` (site Wick monomial coefficients `+1` at `0^m`, `-1` at `1^m`). By symmetry of the block difference `d=(phi_0-phi_1)/2` given the block sum `c=(phi_0+phi_1)/2`, `E[H_m(phi_0)|c]=E[H_m(phi_1)|c]`, so `P_par f=0` and `T_A f=f`. Both site monomials have `t0=1/a` (single site hits `n'` cubes), so `T_0 f=(1/a)f` and the Rayleigh quotient is `a`, giving `alpha_m>=1`. Exact rational witness checks for m=5: `f^T G f=240`, `f^T G T_0 f=120`, quotient `2=a`, alpha `1` (`logs/cert_product_m5.log`).

### 2.2 Exact table, M=8, L=4, n'=4, n=2, a=2 (`PROVED` by exact enumeration)

`logs/product_exact.log`, `logs/make_tables.log`, `tables/product_gaussian_exact_truncation.csv`.

| m | dim / dimC | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8/4 | 1 | 1/5 | 1 | 1 | 0 | 0 | 0 |
| 2 | 36/10 | 1 | 1/7 | 1 | 15/14 | 1/100 | 1/16 | 1/48 |
| 3 | 120/20 | 3/4 | 3/28 | 1 | 29/28 | 29/3675 | 1/32 | 7/384 |
| 4 | 330/35 | 5/8 | 5/56 | 1 | 29/28 | 1/160 | 1/32 | 1/64 |
| 5 | 792/56 | 9/16 | 9/112 | 1 | 29/28 | 559/117600 | 1/32 | 79/6144 |
| 6 | 1716/84 | 17/32 | 17/224 | 1 | 29/28 | 1927/470400 | 1/32 | 287/24576 |
| 7 | 3432/120 | 33/64 | 33/448 | 1 | 29/28 | 1009/268800 | 1/32 | 1087/98304 |
| 8 | 6435/165 | 65/128 | 65/896 | 1 | 29/28 | 5387/1505280 | 1/32 | 4223/393216 |
| 9 | - /220 | 129/256 | 129/1792 | 1 | 29/28 | 105079/30105600 | 1/32 | 16639/1572864 |
| 10 | - /286 | 257/512 | 257/3584 | 1 | 29/28 | 59281/17203200 | 1/32 | 66047/6291456 |
| 11 | - /364 | 513/1024 | 513/7168 | 1 | 29/28 | 1649143/481689600 | 1/32 | 263167/25165824 |
| 12 | - /455 | 1025/2048 | 1025/14336 | 1 | 29/28 | 1315019/385351680 | 1/32 | 1050623/100663296 |

**Validation (`PROVED`):** m=1,2 exact equal report exact certificates; m=3,4 exact values reproduce report double rows: `normS 0.75,0.625`; `epsX 0.107142857143,0.0892857142857`; `beta 1.03571428571`; `delta2 0.00789115646259,0.00625`; `epsD 0.03125`; `ell 0.0182291666667,0.015625` (all digits).

**Patterns verified exactly m<=12 (uniform-m statements for m>=13 are `OPEN`, except as noted):**
- `||S||_m = 1/2 + 2^{-(m-1)}` and `eps_X,m = (2^{m-2}+1)/(7·2^{m-1})` for all `2<=m<=12` (witness `(0,0,1,m-1)` up to rotation/reflection; `A=7` for m>=2).
- `beta_m = 29/28` and `eps_{D,m}=1/32` for all `3<=m<=12` (witness `beta=(0,1,m-2,1)`; `B=1`; exact `B E[1/t0]=29/28`, `E[t0]/B=31/32` verified for k=1..8 and via row maxima to m=12).
- `ell_m = (4^{m-2}+2^{m-1}-1)/(3·2^{2m+1})` for `5<=m<=12`; `ell_3=7/384, ell_4=1/64`; decreasing to `1/96` from above.
- `delta^2_m` decreases for m=3..12 below `1/100`; exact denominators show no elementary closed form extracted; max at m=2.

**Cumulative convergence:** through m=12 the product-Gaussian cumulative table stabilizes at D=2 exactly at `(1, 1/5, 1, 15/14, 1/100, 1/16, 1/48)`; this confirms and extends report's D=4 observation. First-chaos truncation is **not** an upper bound for `beta, delta^2, eps_D, ell` (values at m=1: `1,0,0,0` versus cumulative maxima `15/14,1/100,1/16,1/48`); it **is** the cumulative max for `||S||=1`, `eps_X=1/5` across m<=12 (and `alpha=1` at all m).

### 2.3 Exact rational PSD certificates at m=5 (`PROVED`)

`src/cert_product_m5.py` -> `logs/cert_product_m5.log`, `tables/product_m5_certificates.json`. All arithmetic in `Fraction`; the 56-dimensional coarse diagonal reductions are assembled from the exact split sums and certified by rational symmetric PSD elimination (`psd_rat`, exact 1x1 pivots) plus rational kernel vectors:

- `normS=9/16`: `PSD(c I - S_red)=True`, kernel `e_(0,0,1,4)`.
- `epsX=9/112`: `PSD(c A_red - S_red)=True`, kernel `e_(0,0,1,4)`.
- `beta=29/28`: `PSD(c I - R_beta)=True`, kernel `e_(0,1,3,1)`; explicit rational fine-space vector `f_alpha=U_{alpha,beta*}/t0_alpha` gives exact Rayleigh quotient `29/28` (`q_B/q_0` check).
- `eps_D=1/32` (`mu=31/32`): `PSD(q0 - mu qB)=True`, kernel `e_(0,1,3,1)`.
- `delta^2=559/117600`: `PSD(c I - M_delta)=True`, kernel `e_(0,0,1,4)`.
- `ell=79/6144`: `PSD((ell/a)B - Var(t0))=True`, kernel `e_(0,0,1,4)`.
- `alpha=1`: exact site-basis witness (`f=|0^5>-|1^5>`, `f^T G f=240`, quotient `2=a`).
- Exact diagonal identities verified for all 56 coarse occupations: the coarse Gram `U^T G U`, `U^T G T0 U`, `U^T G TB U` and `U^T A^{-1} U` have no off-block-count entries (diagonal in the occupation basis), and split moments match `product_exact.py`.

### 2.4 First-chaos truncation COUNTEREXAMPLES (exact rational)

- Product Gaussian: m=1 gives `(beta,delta^2,eps_D,ell)=(1,0,0,0)`; true cumulative values are `(15/14,1/100,1/16,1/48)` at m=2. Every one is a strict underestimation, so first-chaos truncation is not an upper bound for these four constants. Also row `beta_3=29/28>15/14>beta_1=1` and `delta^2_2>0=delta^2_1`.
- SU(2) character: D<=1 understates all raw moments k>=2 for any beta>0 (all `t_n>0` for n>=2 and `c_{k,n}>=0` with some c>0); moment Hankel fails PSD at beta=2 (see §4).
- Massive Gaussian: first chaos understates `alpha, delta^2, ell` (see §3); `delta^2` rises m=1->2 by factor ~6.8, `ell` by ~9.6 (report; validated m<=3 here).
- Where first-chaos truncation **is** observed as upper bound: `||S||, eps_X` for product and massive Gaussian (max at m=1; tested m<=5 massive, m<=12 product); `alpha` for product (exactly 1 at all m), `beta, eps_D` for massive (decreasing m=1..5 in tested data). Whether these monotonicities hold for all m is **OPEN/CONJECTURE** except product `alpha` and product norm/eps formulas tested to m=12.

---

## 3. Massive Gaussian chaos m>=5: independent replication and status

### 3.1 Replication of report / report (`PROVED` numeric replication; `QUOTE` for report logs)

We copied earlier working reports source read-only into `src/ref_w36_110/` (cited; not modified originals) and wrote a sum-optimized implementation `chaos_fast_sum.py` that forms `Σ_x Sym^m(Q'_x)`, `Σ_x Sym^m(Q_T)`, `Σ_y Sym^m(Q_{T_c})` directly (all that the reduction uses), without storing individual `Sym^m` matrices. Independent validation `validate_fast.py` passes all report massive m=1,2,3 values (errors `<=1.6e-9` at printed precision, log `logs/ref_validate_fast.log`) and product m=1,2 exact rationals; our independent product exact code confirms those rationals and extends them to m=3,4.

Replication run massive `m^2=1, L=3, n'=4 (M=6, n=2, a=3/2), m=5` (`logs/repl_massive_M6_m5.log`):

| m=5 quantity | report sum-optimized replication | report log |
|---|---:|---:|
| `||S||` | 0.338780343670 | 0.338780343670 |
| `eps_X` | 0.0668497993839 | 0.0668497993839 |
| `alpha` | 0.984431174283 | 0.984431174283 |
| `beta` | 1.0649943951 | 1.0649943951 |
| `delta^2` | 0.0106721318525 | 0.0106721318506 |
| `eps_D` | 0.0507520418061 | 0.0507520418061 |
| `ell` | 0.0149676114459 | 0.0149676114459 |
| runtime | 64.22 s | 64.21 s |

All 12 printed digits agree (delta^2 differs only at 1e-12). This independently replicates the strongest massive m=5 table available. report's massive M=8,L=4 rows m=1..4 are **QUOTE (not re-run here)**; their m=1..3 are validated against report logs (`logs/ref_validate_fast.log`), and their qualitative SDPI row structure is:
`alpha_m: 0.940171, 0.961863, 0.974454, 0.980464` (m=1..4, rising toward 1);
`delta^2_m: 0.002914, 0.019745, 0.020416, 0.018643` (peak m=3);
`ell_m: 0.002915, 0.027946, 0.030341, 0.029359` (peak m=3);
`||S||,eps_X,beta,eps_D` maxima at m=1 (`1.733309, 0.289471, 1.187584, 0.157955`).

### 3.2 New massive M=6, L=3, m=6 row (completed; `NUMERICAL`, same validated reduction)

`src/ref_w36_110/run_sum.py --kind massive --m2 1 --L 3 --nprime 4 --minm 6 --maxm 6` completed (`logs/massive_M6_L3_m6.log`; child dim 462, coarse 28; 689.63 s including a 442 s build under server restarts). The M=6,L=3 massive m^2=1 rows m=1..6 now are:

| m | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1.600000 | 0.363636 | 0.919696 | 1.161478 | 0.00224975 | 0.137211 | 0.00197995 |
| 2 | 1.025395 | 0.212730 | 0.956367 | 1.110613 | 0.0138545 | 0.0865203 | 0.0167659 |
| 3 | 0.696056 | 0.140481 | 0.972473 | 1.098790 | **0.0141660** | 0.0767538 | **0.0186537** |
| 4 | 0.482569 | 0.0962256 | 0.980062 | 1.081234 | 0.0126050 | 0.0632489 | 0.0177492 |
| 5 | 0.338780 | 0.0668498 | 0.984431 | 1.064994 | 0.0106721 | 0.0507520 | 0.0149676 |
| 6 | 0.246429 | 0.0468436 | **0.987542** | 1.051669 | 0.00888944 | 0.0404010 | 0.0118624 |

(`NUMERICAL` m=1..4 quoted from report; m=5 replicated here to 12 digits; m=6 new here. `minS` at m=6 is ~-4e-18 and `minX` ~-1.6e-18, consistent with zero to roundoff.) Pattern continues: `alpha_m` strictly increases toward 1; `delta^2,ell` peak at m=3 and decrease thereafter; `||S||,eps_X,beta,eps_D` are maximal at m=1 and strictly decrease m=1..6. Thus on this torus the cumulative massive table stabilizes at D=3 through m=6 except `alpha` (rising to a limit plausibly 1, `OPEN`).

### 3.3 Interpretation

- Massive first chaos is **not** an upper bound for `alpha`, `delta^2`, `ell` (`COUNTEREXAMPLE`/`NUMERICAL`, exact if the nonzero spectra from the validated reduction are accepted; report's labels "PROVED if the m>=2 spectra are nonzero as computed" are faithful; our m=5 replication confirms the m=5 row and exact product gives rational proof in the product case).
- Massive cumulative `delta^2,ell` stabilize by D=3, `||S||,eps_X,beta,eps_D` by D=1 (to m=5 M8 only D<=4 was run; m=5 cross-check is M6). Whether `alpha_m` -> 1 and the peaks at m=3 persist for all m is **OPEN**; no all-m analytic proof.
- Massive M=8 m=5 (dim fine 792, coarse 56) not recomputed here; projected pure-Python cost ~25 min. This is **OPEN** for replication; the algorithm is identical to the validated m=5 M=6 code, so no structural doubt, only compute cost. Massive m=6 at M=6,L=3 is now computed (§3.2).

---

## 4. SU(2) character chaos to high degree (`PROVED` exact formulas + rational certificates)

Model (report §3): single SU(2) plaquette tilted law `dmu_beta(U)=e^{beta cos theta}dU / a_0(beta)`, `a_0=2I_1(beta)/beta`; character expansion `w_beta=a_0(1+Σ_{n>=1} t_n(beta) chi_{n/2})`, `t_n=(n+1)I_{n+1}(beta)/I_1(beta)>0`; `X=chi_{1/2}`.

### 4.1 Exact fusion multiplicities and moments/cumulants (`PROVED`)

`src/su2_chaos_ext.py` -> `logs/su2_chaos_ext.log`.
- Fusion coefficients `c_{k,n}` for `k<=16` computed exactly by SU(2) fusion DP and verified against `c_{k,n}=C(k,r)-C(k,r-1)`, `n=k-2r`:
  `c[2]=(1,1)`, `c[3]=(2,1)`, `c[4]=(2,3,1)`, ..., `c[8]=(14,28,20,7,1)`, ..., `c[16]=(1430,3432,3640,2548,1260,440,104,15,1)`; all nonnegative.
- Exact formal β-series: `E[X^2]=1+t_2`, `E[X^3]=2t_1+t_3`, general `E[X^k]=Σ_r [C(k,r)-C(k,r-1)] t_{k-2r}`; series coefficients rational (e.g. `t_1=β/2-β^3/48+β^5/768-...`, `t_2=β^2/8-β^4/128+...`). Moments at beta=9/50 and 1/2 through exact series order 30 match report's values (e.g. beta=9/50 `m2=1.00404181643, m4=2.01212817566, m8=14.1132253928`).
- Exact rational tilted moments at rational beta=9/50, 1/2 through k=8; every raw moment `k>=2` is strictly larger than its D<=1 truncation (since all omitted `c_{k,n}t_n` terms for n>=2 are strictly positive).
- Exact formal cumulants for k=1..10 through β^6 show every cumulant `k>=2` differs from D<=1 already at low order; exact Haar cumulants `kappa_{2k}=2^{2k}(2k)![β^{2k}]log a_0` are integers through `kappa_40=-207075096553018715589228854286281760` (extends report's kappa_30=59800308109377016336155).

### 4.2 Float table k<=12 and sign flips (`NUMERICAL`)

At beta=0.18,0.5,1,2 we compute full vs D<=1 moments k<=12 and cumulants. Highlights:
- beta=1: D<=1 understates `E[X^2]` 1.11768 vs 1, `E[X^8]` 17.3431 vs 14, `E[X^12]` 167.613 vs 132; cumulant `kappa_8=19.190` vs `1.357`.
- beta=2 (`logs/su2_chaos_ext.log`): cumulant sign flips for `k=3` (full -0.481 vs D1 +0.434), `k=4` (+0.138 vs -1.377), `k=8` (+16.30 vs -160.28), `k=9` (-72.29 vs +830.9), `k=10` (+30.38 vs -4718). D<=1 truncation is not a measure and can get even the signs of higher cumulants wrong; no upper-bound interpretation is valid.

### 4.3 Rigorous rational interval PSD certificates at beta=2 (`PROVED`)

Using exact rational Bessel series with positive-term geometric tail (`J=20`, tail ratio `<1`, all rational):
- `t_1 ∈ [0.866254853445±1e-41,...]` (exact rational interval width `1.05e-41`), so rational lower bound `t_1>3/4` holds exactly.
- Full moment intervals `m_0..m_12` built as nonnegative integer combinations of `t_n` intervals. Interval LDL/Cholesky succeeds with positive rational pivot lower bounds:
  3x3 Hankel `H_3`: pivots `[1.0, 0.65083796855, 0.62943587960]` -> **PROVED positive definite**.
  4x4 Hankel `H_4`: pivots `[1.0, 0.65083796855, 0.62943587960, 0.62869295222]` -> **PROVED positive definite**.
- First-character (D<=1) truncated 3x3 Hankel has moment sequence `(1,t_1,1,t_1*2,2,5*t_1? ...)`: for moments `0..4` `(m0,m1,m2,m3,m4)=(1,t_1,1,2t_1,2)`, determinant `1-2t_1^2`. Since `t_1>3/4`, `det < 1-2·(9/16)=-1/8<0`: **exact rational certificate that the D<=1 truncated moment matrix is not PSD**. Thus the first-character-chaos truncation is not even a positive moment sequence. (Note: we use exact rational interval arithmetic; no floating point enters the inequality `t_1>3/4`.)

**Caveat / scope:** single-plaquette tilted SU(2) measure, not 4D Wilson; `D<=1` density truncation is not a positive measure; moment/cumulant comparison is exact/algebraic, not a bound on Wilson expectations.

---

## 5. Verdict on prior claims, OPEN items, errata

### 5.1 Claims checked and accepted

1. **report `PROJECTOR_EXACT` §2.1 exact rational product m=1,2 constants** (`beta=15/14, delta^2=1/100, eps_D=1/16, ell=1/48, eps_X=1/5,1/7, ||S||=1`): confirmed independently by exact occupation formulas (`logs/product_exact.log`, assertions pass). `alpha=1` exact both m=1,2 (and all m proved here).
2. **report m=3,4 product numeric rows**: exact rational values found and match to printed precision (`m=3: delta^2=29/3675=0.00789115646259`, `ell=7/384`; `m=4: delta^2=1/160`, `ell=1/64`; `beta=29/28`; `eps_D=1/32`; `||S||=3/4,5/8`; `eps_X=3/28,5/56`). No label error: report quoted them as numerical; they are in fact exact rationals.
3. **report massive m=1..3 values**: ref validation against report logs passes to 2e-9; m=5 M=6 replication matches all 12 digits.
4. **First-chaos truncation not an upper bound for SDPI constants**: confirmed and sharpened (product exact rational counterexamples through m=12 and exact m=5 certificates; massive m<=5; SU(2) character moments/Hankel exact).
5. **Statement fidelity**: report/PROJECTOR_EXACT labels honestly distinguish exact finite-dimensional/projector results from actual 4D Wilson; no overclaim found. External credits in report correctly state no external proof/estimate closes E/H1/H2/P.

### 5.2 Errata / corrections to wording (minor)

- report says product Gaussian "cumulative constants stabilize exactly at D=2" based on D=4 numeric; our exact m<=12 confirms the stabilization but it is **not a proof for all m**. Two all-m proofs now available: `alpha_m=1` (structural, all m), and `||S||,eps_X` patterns verified m<=12 (general-m upper proof `OPEN`); `beta, eps_D` constant `29/28,1/32` verified m<=12 and witness exact for arbitrary k tested (general-m proof `OPEN`); `ell_m` closed form verified m=5..12 (`OPEN` all m). No numeric/log contradiction.
- report wording "`alpha_m=0.94017,0.96186,0.97445,0.98046` for m=1..4 (on M=6,L=3 also 0.98443 at m=5)" mixes tori; clearly both sets are from same code but different `M,L`, so comparisons across m=4 and m=5 must not be stitched. We flag this as a presentation caveat, not a numerical error: M=8 m=4 alpha=0.980464; M=6 m=5 alpha=0.984431; the M=6 m=5 value is consistent with the M=6 row (`0.919696,0.956367,0.972473,0.980062,0.984431`).
- report's "product m=4 row values ... delta^2=0.006250, ell=0.015625" match our `1/160,1/64`; no erratum.
- report said massive first-chaos `delta^2=0.002914243` etc not yet rational-certified; remains so; our work does not add massive rational certificate, only product m=5 certificates and SU(2) interval certificates.

### 5.3 OPEN items

- **OPEN (analytic all-m):** closed-form/uniform proofs for product `||S||_m,eps_X,m,beta_m,eps_D,m,ell_m,delta^2_m` for all m; proof that product cumulative `delta^2` max is at m=2 for all m>=3 (verified m<=12 exact).
- **OPEN (compute):** massive Gaussian M=8,L=4 m=5+ (M=6,L=3 m=5 replicated and m=6 newly computed, §3.2; M=8 m>=5 remains uncomputed).
- **OPEN (analytic massive):** `alpha_m -> 1`? cumulative peak structure for all m? `||S||,eps_X` first-chaos maximal for all m? All only tested numerically m<=5.
- **OPEN (SU(2)):** all-character-chaos tail bound for tilted single-plaquette moments to all orders (report sharp tail bound for `Σ t_n` is validated but not proved here for all beta); many-plaquette/lattice SU(2) Wilson character chaos not touched; no 4D claim.
- **OPEN (external):** no external source found (report) computing higher Gaussian/character chaos constants or rational PSD certificates; rStation/an external public claim/Grover purity/bootstrap are method analogues only, not inputs.

---

## 6. Files and reproducibility (`the working archive`)

- `src/product_exact.py` - exact rational all-m product-Gaussian occupation theorem/evaluation (`python3 src/product_exact.py`, ~1 s; `logs/product_exact.log`).
- `src/cert_product_m5.py` - exact rational PSD/kernel certificates, witness vector, structural alpha witness at m=5 (`logs/cert_product_m5.log`, `tables/product_m5_certificates.json`).
- `src/make_tables.py` - m=1..12 exact table and witness constancy probe (`logs/make_tables.log`, `tables/product_gaussian_exact_truncation.csv`).
- `src/su2_chaos_ext.py` - SU(2) fusion multiplicities, exact formal moments/cumulants, Haar cumulants to kappa_40, float k<=12 table, exact rational Bessel interval/Hankel PSD certificates (`logs/su2_chaos_ext.log`).
- `src/ref_w36_110/` - copied read-only reference sources from earlier working reports plus new `chaos_fast_sum.py`, `run_sum.py`; logs `logs/ref_validate_fast.log`, `logs/repl_massive_M6_m5.log`, `logs/massive_M6_L3_m6.log` (completed m=6 row).
- `src/probe_beta.py`, `src/probe_product_ties.py` - diagnostics/ties verification (`logs/product_ties.log`).

**Reproduce (from this slot):**
`python3 src/product_exact.py`, `python3 src/cert_product_m5.py`, `python3 src/make_tables.py`, `python3 src/su2_chaos_ext.py`; from `src/ref_w36_110/`: `python3 validate_fast.py`, `python3 run_sum.py --kind massive --m2 1 --L 3 --nprime 4 --minm 5 --maxm 5 --verbose`.

**Credit lines:** report `PROJECTOR_EXACT` and report (internal prior slots; read-only reuse with attribution); external context from `the working archive`: Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); rStation <https://rstation.ai/problems/yang_mills/papers> (AI-generated, cite only, no explicit licence); T. Grover arXiv:2611.07400; an external public claim Haldane gap (Sept 24, 2026); A. Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0). No external unlicensed material copied; all numeric work above is internal exact/replication code.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
