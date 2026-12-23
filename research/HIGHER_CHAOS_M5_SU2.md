# report - B3 Breach-Constructive/Adversarial: Opening 18 (Higher-chaos exact truncation)

**Slot:** report (Opening 18, B3 Breach-Constructive/Adversarial). **Date:** 2026-12-23.

---

## 0. Verdict at a glance

1. **Exact rational product-Gaussian chaos extended to `m>=5` (`PROVED`, exact Fractions, independent implementation of report Theorem 1).** At `L=4,n=2,a=2`:
   - `m=5`: `||S||=9/16`, `eps_X=9/112`, `alpha=1`, `beta=29/28`, `delta^2=559/117600`, `eps_D=1/32`, `ell=79/6144`.
   - `m=6`: `||S||=17/32`, `eps_X=17/224`, `beta=29/28`, `delta^2=1927/470400`, `eps_D=1/32`, `ell=287/24576`.
   - `m=7`: `||S||=33/64`, `eps_X=33/448`, `beta=29/28`, `delta^2=1009/268800`, `eps_D=1/32`, `ell=1087/98304`.
   - `m=8`: `||S||=65/128`, `eps_X=65/896`, `beta=29/28`, `delta^2=5387/1505280`, `eps_D=1/32`, `ell=4223/393216`.
   At the legal-window torus `L=8,n=2,a=4`, `m=5`: `||S||=2`, `eps_X=1/7`, `alpha=1`, `beta=883/840`, `delta^2=559/117600`, `eps_D=3/64`, `ell=5/256` (all exact rationals; full `m=1..5` table in §2).
2. **Exact rational PSD/SOS certificates produced (`PROVED`, exact Fractions; `src/certificates.py`, `logs/certificates.log`).**
   - Sector-pencil rational PSD upper certificates `G(beta T0 - T_B) >= 0` with 1-dimensional kernels for the `beta`-attaining sectors at `m=2..7` (e.g. `m=5` sector `(0,1,3,1)`, dim 16, `beta=29/28`; `m=6` dim 20; `m=7` dim 24).
   - Exact rational sum-of-squares variance certificates `delta^2=(t_B/a)Σ P_kP_l(1/t0(k)-1/t0(l))^2` and `ell=(a/t_B)Σ P_kP_l(t0(k)-t0(l))^2` at `m=5` (`559/117600`, `79/6144`, exact terms checked).
   - Closed the report residual `delta^2` PSD gap at product `m=2`: in the product block-degree sector basis the coarse pencil is diagonal (`10` rank-one sectors), with exact rational residuals `1/50 - a*delta^2(ms) >= 0` all nonnegative and zero at the three single-block sectors (`delta^2=1/100`). This is an exact sector-basis rational PSD certificate.
   - Exact rational lower bound for massive `alpha_m` from the single-site Wick-power test vector (report Thm 3.1): at `m=10`, `alpha_10 >= 23019386626868185554100487713918922473/23810291208795735616990474506231349248 = 0.966783078166... > 110/117 = alpha_1`; `m=20` gives `0.9988966...`, so `sup_m alpha_m >= 1` is exact rational arithmetic (`PROVED` lower bound; whether finite `m` exceeds `1` remains `OPEN`).
3. **Massive Gaussian `m=5` recomputed independently (`NUMERICAL`, double precision, new whitened real-Fourier/block-symmetry implementation).** At `L=4, m^2=1, dim 792, r=56`:
   `||S||=1.041559299144`, `eps_X=0.148597071570`, `alpha=0.984188866878`, `beta=1.091278514147`, `delta^2=0.016579594770`, `eps_D=0.072863385581`, `ell=0.027597777038`.
   All seven values match report's independent `m=5` run to all 12 printed digits; the new pipeline reproduces report/118/111 `m=1..4` anchors to `<=1e-12` and Lanczos checkpoints are identical from iteration 40 through 160. No interval certification is claimed.
4. **First-chaos truncation as upper bound: settled (`PROVED` quantifier + exact rational counterexamples; `NUMERICAL` continuation to `m=5`).**
   - In any Gaussian model the Wiener chaoses are orthogonal reducing subspaces (`E[·|σ(V)]=Γ(Q)`), so every constant is exactly `c_all = sup_{m>=1} c_m`, and every finite truncation `c_<=D = max_{m<=D} c_m` is a **lower bound**. First-chaos truncation can be an upper bound only when a separate all-chaos argument proves `c_1 = sup_m c_m`; it is never automatically so.
   - Exact cases where first-chaos *is* valid: product Gaussian `eps_X = 1/(2n+1)` for `L>=n+1` (attained already at `m=1`; exact all-chaos theorem report, confirmed `m=1..8`); product Gaussian `alpha=1` (attained at every `m>=1`, report); product `||S||=1` at `L=4,n=2` (below legal window, full-space value 1). At `m^2=1,L=4`, first chaos is the observed maximum of `||S||,eps_X,beta,eps_D` through `m=5` (`NUMERICAL`, not an all-chaos proof).
   - First-chaos truncation is **false as a general upper bound** with exact rational counterexamples: product `L=4` `m=1` gives `(beta,delta^2,eps_D,ell)=(1,0,0,0)` while `m=2` gives `(15/14,1/100,1/16,1/48)`; product legal-window `L=8` has `m=1 ||S||=1` while exact `m=3 ||S||=9/4`; massive `m^2=1` exact rational `m=2` witnesses exceed certified `m=1` PSD upper bounds for `alpha` (×1.023), `delta^2` (×6.78), `ell` (×9.59), and `m=5` has `alpha_5=0.98419 > 0.94017`, `delta^2_5=0.01658 > 0.002914` (×5.69), `ell_5=0.02760 > 0.002915` (×9.47); `alpha` cannot have first-chaos upper bound `110/117` by the exact rational `m=10` lower witness above.
   - At other masses (`m^2=0.01,100` etc.), `beta` and `eps_D` also peak at `m=2` (exact rational/float tables earlier working reports); massive legal-window `L=8,m=2` has `||S||=3.33544 > 1.82939` (report `NUMERICAL`).
5. **SU(2) character chaos (`PROVED` exact rational finite-group/character identities for scalar product-Haar toy; actual 4D Wilson `OPEN`).**
   - Generalized report's two-link ANOVA to `m` links averaged to one coarse link: for class characters and product-Haar on `G^m`, `E[∏_{r=1}^m χ_{i_r}(U_r) | W=U_1...U_m] = δ_{i_1=...=i_m} χ_i(W)/(i+1)^{m-1}`. Exact rational coarse Gram matrix (diagonal in spin) `diag(1/(i+1)^{2(m-1)})` is PSD with explicit rational square-root factors; sums checked for `m=2..6`, `P=12` (`logs/certificates.log`). This is the non-Abelian degree-`m` character-chaos analogue; higher character chaos is almost entirely fibre (coarse fractions decay fast).
   - Single-plaquette SU(2) Wilson character weights `t_n=(n+1)I_{n+1}/I_1>0`, `p_n=t_n^2>0`; exact rational formal series recomputed (`p_1=b^2/4-b^4/48+...`, `p_2=b^4/64-...`, new `p_3=b^6/2304-b^8/15360+...`). First-character truncation `1+p_1` is a strict lower bound for `1+Σ_{n>=1}p_n=a_0(2b)/a_0(b)^2`, hence never an upper bound for `b>0`; no `beta`-uniform fixed-spin truncation exists (report). These are single-plaquette/scalar statements, not gauge-invariant 4D Wilson estimates.

---

## 1. Exact Gaussian chaos quantifier and what "first-chaos upper bound" means

Let `μ` be a centred Gaussian measure on `R^M`, `L²(μ)=⊕_{m>=0} Sym^m(H_1)` the orthogonal Wiener chaos decomposition. For any subspace `V⊂H_1`, `E[·|σ(V)]=Γ(P_V)=⊕_m Sym^m(P_V)`. Hence each Riesz operator `T,T_A,T_B` and each `S,A` preserves every `Sym^m(H_1)`; every constant is a supremum over chaos degrees (report, report):

`c_all = sup_{m>=1} c_m`, `c_<=D = max_{1<=m<=D} c_m <= c_all` for `c ∈ {||S||,eps_X,alpha,beta,delta^2,eps_D,ell}`.

Consequences:
- A finite-chaos computation is **always a lower bound**, never a proven upper bound, unless one proves the supremum is attained at that degree.
- "First-chaos truncation is an upper bound" is true for a given model/constant iff `c_1 >= c_m` for all `m>=2` (equivalently `c_1 = c_all`). This can happen and is sometimes provable exactly (see §4), but it is a theorem about that constant, not a truncation principle.
- There is no cross-chaos additive cancellation: higher chaos can only raise the cumulative maximum or leave it unchanged. Observed decreases of `c_m` in `m` (e.g. massive `delta^2` after `m=3`) are intra-sector decay, not cancellation restoring a first-chaos bound.

## 2. Exact product-Gaussian chaos `m>=5` and rational certificates (`PROVED`)

### 2.1 Method
For product Gaussian `C=I_M` (`M=2L` sites, blocks `{2y,2y+1}`, fine cube length `n'=2n`, `a=L/n`), the `m`-th chaos splits into block-degree sectors `ms=(m_0,...,m_{L-1})`, `Σm_y=m`. Within sector `ms`, each block has `k_y∈{0,...,m_y}` quanta on fine site `2y` and `m_y-k_y` on `2y+1`, with product-binomial weight `P_ms(k)=∏_y C(m_y,k_y)2^{-m_y}`. Let `C(k)` be the number of length-`2n` fine cube starts meeting an occupied site, `t0(k)=C(k)/M`, `B(ms)` the number of length-`n` coarse windows meeting `supp(ms)`, `tB=B(ms)/L`. Then (report Theorem 1; re-derived in `src/exact_product_all.py`):
`beta(ms)=tB E[1/t0]`, `delta^2(ms)=(tB/a)Var(1/t0)`, `eps_D(ms)=1-E[t0]/tB`, `ell(ms)=(a/tB)Var(t0)`,
`||S||(ms),eps_X(ms)` diagonal from the binary-gap formulas (report (1.2)-(1.3)), and `alpha(ms)<=1` with equality in every single-block sector `(m,0,...,0)`.

All arithmetic is exact `Fraction` over finitely many site occupations. No floating point enters §2.

### 2.2 Exact rational `m=1..8` table at `L=4,n=2,a=2`

| m | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---|---|---:|---|---|---|---|
| 1 | `1` | `1/5` | `1` | `1` | `0` | `0` | `0` |
| 2 | `1` | `1/7` | `1` | `15/14` | `1/100` | `1/16` | `1/48` |
| 3 | `3/4` | `3/28` | `1` | `29/28` | `29/3675` | `1/32` | `7/384` |
| 4 | `5/8` | `5/56` | `1` | `29/28` | `1/160` | `1/32` | `1/64` |
| **5** | **`9/16`** | **`9/112`** | **`1`** | **`29/28`** | **`559/117600`** | **`1/32`** | **`79/6144`** |
| **6** | **`17/32`** | **`17/224`** | **`1`** | **`29/28`** | **`1927/470400`** | **`1/32`** | **`287/24576`** |
| **7** | **`33/64`** | **`33/448`** | **`1`** | **`29/28`** | **`1009/268800`** | **`1/32`** | **`1087/98304`** |
| **8** | **`65/128`** | **`65/896`** | **`1`** | **`29/28`** | **`5387/1505280`** | **`1/32`** | **`4223/393216`** |

Attaining sectors (`m=5`): `||S||,eps_X,delta^2,ell` at `(0,0,1,4)`; `beta,eps_D` at `(0,1,3,1)`; `alpha` at `(5,0,0,0)`.
Product per-chaos formulas/trends: `||S||_m=1/2+2^{-(m-1)}`, `eps_X,m=||S||_m/7` (exact occupation formula, earlier working reports, matched through `m=8`); `beta=29/28` and `eps_D=1/32` plateau from `m=3` through `m=8` (at `L=4`); `delta^2_m` and `ell_m` strictly decrease for `m>=3`.

### 2.3 Exact rational `m=1..5` table at legal-window `L=8,n=2,a=4`

| m | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---|---|---:|---|---|---|---|
| 1 | `1` | `1/5` | `1` | `1` | `0` | `0` | `0` |
| 2 | `2` | `1/5` | `1` | `29/28` | `1/100` | `1/32` | `1/48` |
| 3 | **`9/4`** | `1/6` | `1` | `23/22` | `29/3675` | `1/24` | `7/384` |
| 4 | `2` | `7/48` | `1` | **`299/280`** | `1/160` | **`1/16`** | `1/48` |
| **5** | `2` | `1/7` | `1` | `883/840` | `559/117600` | `3/64` | `5/256` |

Exact full-space `||S||` maximum formula (report): `floor(L/(n+1)) + (1/4 if L mod (n+1)=n)`; at `L=8,n=2` this is `2+1/4=9/4` attained at `m=3`, strictly above first-chaos `1`. This is an exact rational legal-window counterexample to first-chaos upper bound for `BL`.

### 2.4 Rational PSD/SOS certificates (`src/certificates.py`, `logs/certificates.log`)
- **Beta sector PSD upper certificates.** For selected attaining sectors at `L=4,n=2,m=2..7` (`m=5`: `(0,1,3,1)` dim 16; `m=6`: `(0,1,4,1)` dim 20; `m=7`: `(0,1,5,1)` dim 24), exact rational matrices `T0,T_B` in the non-orthonormal block basis with diagonal Gram `G_diag` satisfy: exact rational inverse gives `beta=29/28` (or `15/14` at `m=2`), `G_diag(beta T0 - T_B)` is PSD by exact symmetric-pivot test, and `ker(beta T0-T_B)` has dimension 1. Logged PASS for all six sectors and exact equality with `exact_product_all` maxima.
- **SOS variance certificates.** For each sector, `delta^2(ms)=(t_B/a)Σ_{k<l}P(k)P(l)(1/t0(k)-1/t0(l))^2` and `ell(ms)=(a/t_B)Σ_{k<l}P(k)P(l)(t0(k)-t0(l))^2`; every summand is an exact rational square times positive rational weights (a rational PSD Gram/rank-one SOS). Checked exact for `m=5` sector `(0,0,1,4)` (`delta^2=559/117600` over 29 non-zero pair terms, `ell=79/6144` over 29 terms) and anchor sectors `(0,0,0,2) delta^2=1/100`, `(0,0,1,1) ell=1/48`.
- **report residual closure (`product m=2 delta^2=1/100`).** In the sector basis the coarse pencil (`r=10`) is diagonal with 10 rank-one blocks. Exact rational residuals `1/50 - a*delta^2(ms)` are `0,1/7350,0,73/4900,1/7350,0,1/7350,73/4900,1/7350,0` (all `>=0`), with zero at the single-block sectors `(0,0,0,2),(0,0,2,0),(2,0,0,0)`; this is an exact rational sector-basis PSD upper certificate with kernel. (report's full-kernel check is thereby complemented by explicit PSD residuals.)
- **Alpha exact all-chaos value.** Product Gaussian `alpha(ms)<=1` for all sectors because `T0` is diagonal in site-occupation basis with eigenvalues `t0(k)=C(k)/M >= n/L`, and `alpha=(1/a)/λ_*` with `λ_* >= n/L`. Single-block sector `(m,0,...,0)` has two equal-weight states `k=0,m` with `t0=n/L` and difference vector orthogonal to the coarse vector, giving `λ_*=n/L`, equality `alpha=1`. Checked at every `m=1..8` exact (`exact_product_all.py`).

## 3. Massive Gaussian `m=5` independent recomputation (`NUMERICAL`)

### 3.1 Method (`src/massive_m5_whitened.py`)
Covariance `C=(m^2 I+L_periodic)^{-1}` is circulant; we pass to the real orthonormal Fourier basis where `C` is diagonal, whiten `Z=C^{-1/2}X` so the normalized Hermite/Wick Gram is `G=I`. The site translation is block diagonal in the line/plane Fourier groups (`k=0,k=M/2` lines and `(c_k,s_k)` planes); `Sym^m(R)` splits into 126 degree-pattern blocks (max block size 18 at `m=5`). Only `Sym^m(Q'_0)` is built densely once (`17.8s`); the other 7 fine-cube projectors are obtained by exact blockwise conjugation under `Sym^m(R)^x` and summed into `T`. `T_B`, `S`, `A` are evaluated on the `r=C(L+m-1,m)=56` coarse range using coarse-coordinate projectors; full `T` is used only for Cholesky solves and `alpha` (Lanczos on `T^{-1/2}T_A T^{-1/2}`).

Validation: `m=1..4` reproduce report/118/111 anchors to `<=1e-12` (e.g. `m=4` massive `alpha=0.980464154317`, `beta=1.102542379718`, `delta^2=0.018643284848`, `eps_D=0.080248945811`, `ell=0.029358895295`; `||S||=1.156087850460`, `eps_X=0.165076688701`). `m=5` output matches report's independent implementation to all 12 printed digits.

### 3.2 Massive `m^2=1` table `L=4,n'=4,n=2,a=2` (`NUMERICAL`)

| m | dim | r | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8 | 4 | 1.7333087965 | 0.2894707726 | 0.9401709402 | 1.1875843455 | 2.9142428e-3 | 0.1579545455 | 2.9147727e-3 |
| 2 | 36 | 10 | 1.4232103321 | 0.2066578528 | 0.9618628683 | 1.1620279188 | 1.9745011e-2 | 0.1335991511 | 2.7945734e-2 |
| 3 | 120 | 20 | 1.2765888902 | 0.1825302167 | 0.9744543649 | 1.1260570592 | 2.0416049e-2 | 0.0993077635 | 3.0341453e-2 |
| 4 | 330 | 35 | 1.1560878505 | 0.1650766887 | 0.9804641543 | 1.1025423797 | 1.8643285e-2 | 0.0802489458 | 2.9358895e-2 |
| **5** | **792** | **56** | **1.0415592991** | **0.1485970716** | **0.9841888669** | **1.0912785141** | **1.6579595e-2** | **0.0728633856** | **2.7597777e-2** |

Lanczos checkpoints at `k=40,60,80,100,120,140,160` were identical (`1.968377733756`, so `alpha=0.984188866878`), and runtime `663s` total. `m=5` massive confirms: `alpha_5 > alpha_4 > ... > alpha_1`, approaching the exact lower bound `1`; `delta^2,ell` peak at `m=3` (`7.00x`, `10.41x` first chaos) and decay through `m=5` while remaining `5.69x`, `9.47x` above first chaos; `beta,eps_D,||S||,eps_X` monotonically decrease for `m=1..5` at `m^2=1` (first chaos is their observed maximum at this mass, not proven all-chaos). At other masses (`m^2=0.01,100`), `beta` and `eps_D` can peak at `m=2` (`NUMERICAL`, report/117). All `m>=2` entries are double precision, not interval-certified; no `m>=6` massive run.

## 4. First-chaos truncation: complete verdict

**Proposition (`PROVED`).** For Gaussian models, `c_all=sup_m c_m`; every `c_<=D` is a lower bound. Hence:
1. `c_1` is an upper bound on `c_all` iff `c_1 = sup_m c_m`; there is no model-independent upper-bound theorem.
2. In product Gaussian: `alpha=1` and `eps_X=1/(2n+1)` (`L>=n+1`) are exact all-chaos constants already attained at `m=1` (first-chaos *is* a valid upper bound, indeed equality). `||S||` at `L=4,n=2` is `1` (`m=1`), a sub-legal-window coincidence. In the legal window `L=8,n=2`, exact `||S||_3=9/4 > ||S||_1=1`, so first-chaos fails for BL. `beta,eps_D` plateau above their `m=1` value `1` (`29/28`, `1/32` at `L=4`; `299/280`, `1/16` at `L=8`); `delta^2,ell` have exact maxima at `m=2` (`1/100,1/48` at `n=2`; report) while first chaos is identically `0`. Thus for every SDPI constant in product Gaussian except `alpha`, first-chaos truncation is **not** an upper bound (exact rational counterexamples).
3. In massive Gaussian `m^2=1,L=4`: first chaos is **not** an upper bound for `alpha`, `delta^2`, `ell` - exact rational `m=2` witnesses exceed certified `m=1` PSD uppers (report: `alpha`: `1.92372572 > 220/117`; `a*delta^2`: `0.0394900 > 58284863/10^{10}`; `a*ell`: `0.01397287 > 7286933/5e9`), our `m=5` gives further numerical growth for `alpha` and `delta^2,ell` above first chaos, and the exact rational single-site lower bound at `m=10` proves `alpha_10 > 110/117 = alpha_1` with `sup_m alpha_m >= 1`. At `m^2=1` first chaos is the observed maximum through `m=5` for `beta,eps_D,||S||,eps_X` (NOT a proof for all `m`); at other masses `beta,eps_D` fail too, and legal-window `L=8` massive `||S||_2=3.33544>||S||_1=1.82939` (`NUMERICAL`, report) fails BL first-chaos.
4. SU(2) character truncation: first-character truncation of the single-plaquette density is a strict lower bound on the L² weight for every `b>0` (`p_n>0`), never an upper bound; in the product-Haar `m`-link toy the coarse character Gram is PSD diagonal `diag(1/(i+1)^{2(m-1)})`, so truncating character degree drops nonnegative terms and gives lower, not upper, coarse variances/weights.

**Bottom line:** first-chaos truncation is *sometimes* a valid upper bound only where an all-chaos theorem places the supremum at `m=1` (product `eps_X` and `alpha`; sub-legal `L=4` `||S||`); as a generic shortcut it is false, with exact rational counterexamples in both product and massive Gaussian models and at legal scale.

## 5. SU(2) character chaos (`PROVED` scalar/product-Haar toy; actual 4D Wilson `OPEN`)

### 5.1 `m`-link product-Haar character ANOVA and rational PSD Gram
For `U_1,...,U_m` i.i.d. Haar on `SU(2)`, `W=U_1...U_m`, and class characters `χ_i=χ_{i/2}` (`∫χ_iχ_j=δ_ij`), convolution of central functions gives `χ_i*χ_j = δ_ij χ_i/(i+1)`. Iterating:
`E[∏_{r=1}^m χ_{i_r}(U_r) | W] = δ_{i_1=...=i_m} χ_i(W)/(i+1)^{m-1}`.
Therefore on the finite span of such products up to spin `i<=P`, the coarse Gram/ANOVA matrix is exactly diagonal rational `M_{ii}=1/(i+1)^{2(m-1)}=B_{ii}^2` with `B_{ii}=1/(i+1)^{m-1}` (explicit rational PSD factorisation). `logs/certificates.log` checks exact rational PSD (`B_{ii}^2=M_{ii}>=0`) for `m=2..6`, `P=12`; traces `0.5708938,0.0821881,0.0173426,0.0040774,0.0009946` and coarse fractions decay with `m`. For `m=2` this reduces to report's ANOVA `E[χ_i(U)χ_i(V)|UV]=χ_i(UV)/(i+1)`, fibre variance `1-1/(i+1)^2` (`3/4,8/9,15/16,24/25,35/36,...` rational).

### 5.2 Single-plaquette character weights and formal rational series
With `w_b(U)=e^{b cosθ}=∑_{n>=0}a_n(b)χ_{n/2}(θ)`, normalized weights `t_n=(n+1)I_{n+1}(b)/I_1(b)=a_n/a_0>0`, `p_n=t_n^2>0`. Exact rational formal-series division (`src/certificates.py` §7) gives:
`p_1(b)=b^2/4 - b^4/48 + b^6/576 - 13b^8/92160 + 11b^{10}/983040 + ...`,
`p_2(b)=b^4/64 - b^6/512 + 47b^8/245760 - 5b^{10}/294912 + 587b^{12}/412876800 + ...`,
`p_3(b)=b^6/2304 - b^8/15360 + 77b^{10}/11059200 - 241b^{12}/371589120 + 667b^{14}/11890851840 + ...`.
Since `p_n>0` for every `n>=1` and `b>0`, `1+p_1 < 1+∑_{n>=1}p_n = a_0(2b)/a_0(b)^2` strictly; first-character truncation is always a strict lower bound on total L² weight. report further proves `t_n(b)->n+1` as `b->∞`, total weight `~sqrt(π)/4 b^{3/2}`, so no `b`-uniform fixed-spin truncation exists. Actual 4D SU(2) Wilson gauge-invariant character-chaos bounds remain `OPEN`; this scalar/product-Haar ANOVA is not a Wilson `(H2)` estimate.

## 6. Reconciliation with prior reports / errata

- **report residual gap** (`product m=2 delta^2=1/100` missing rational PSD upper): closed via sector-diagonal exact rational PSD residuals (§2.4); report kernel check remains valid.
- **Public `HIGHER_CHAOS_TRUNCATION.md` claim** that first chaos is worst for `||S||,eps_X` "in every tested Gaussian run through `m=4`": valid only at `L=4`. report proves full-space product `||S||` grows with `L` (`L=8,n=2: 9/4` attained at `m=3`), report gives massive `L=8,m=2` `||S||_2=3.335>1.829`, and our exact `L=8` table confirms `m=1..5`. `eps_X` remains best-behaved (`product exact 1/(2n+1)`), but `||S||` fails first-chaos in the legal window.
- **report `D=2` product stabilization:** holds for `L=4,n=2` through `m=8` (exact table), but is an `L=4` artifact: at `L=8`, `beta` max is at `m=4` (`299/280`), `eps_D` max at `m=4` (`1/16`), `||S||` max at `m=3` (`9/4`); `delta^2,ell` still max at `m=2` on checked degrees.
- **report `m=5` massive values:** independently reproduced to 12 digits by our new whitened Fourier/block-symmetry implementation; no discrepancy.

## 7. Files, reproducibility, attribution

All code/logs/tables in `the working archive`; pure Python 3 stdlib.
- `src/exact_product_all.py` - exact rational product Gaussian sector evaluator (report Theorem 1); `logs/exact_product_L4_m8.log`, `logs/exact_product_L8_m5.log`.
- `src/exact_product_sector.py`, `src/indep_core.py`, `src/eig.py` - copied read-only from report (for sector PSD certificates).
- `src/certificates.py` - exact rational PSD/SOS certificates, alpha lower bound, SU(2) ANOVA/Bessel series; `logs/certificates.log`.
- `src/massive_m5_whitened.py` - new whitened real-Fourier/block-symmetry massive Gaussian evaluator; `logs/massive_m4_whitened.log`, `logs/massive_m5_whitened.log`, `logs/massive_L4_m1-4_recheck.log`.
- `src_w3295/` - copied read-only from report projector-exact (model, linalg, constants, exact_ops) for attribution/optional exact checks.
- `tables/product_exact_L4_m1-8.csv`, `tables/product_exact_L8_m1-5.csv`, `tables/massive_L4_m1-5.csv`.
Reproduce: from `the working archive`: `python3 src/certificates.py`; `python3 src/massive_m5_whitened.py 5 4 1.0 160` (long, ~11 min; m=1..4 fast validation).

Attribution: report `PROJECTOR_EXACT` exact projector model; report/115/116/117/118 higher-chaos framework, exact anchors, product sector formulas and first-chaos counterexamples; report massive `m=5` table, SU(2) ANOVA/single-plaquette tail and alpha lower-bound theorem; earlier working reports/report SU(2) character framework and strong-coupling series; report external survey (credit lines as in README/HANDOFF). No unlicensed material copied into public output; all external claims quoted/credited per report.

## 8. OPEN items / blockers

1. Actual 4D SU(2) Wilson all-chaos / all-character-degree upper bounds remain `OPEN`; everything here is 1D Gaussian toy, scalar product-Haar toy, or finite single-plaquette character series.
2. Massive Gaussian `m>=6` not computed; Lanczos/float results are not interval-certified. Whether `alpha_m<=1` for all finite `m` in massive Gaussian remains `OPEN` (though `sup_m alpha_m>=1` exact).
3. Product `delta^2,ell` global `m=2` extremality beyond checked degrees (`L=4 m<=8`, `L=8 m<=5`) is `NUMERICAL`/`OPEN` for all `m`; `beta` extremal pattern classification remains `NUMERICAL` beyond grid (report).
4. Full rational PSD certificates for massive `m>=2` (beyond exact `m=1` uppers and rational witnesses) are `OPEN`; exact dense rational `m=5` matrices are infeasible in pure stdlib at dim 792.
5. Gauge-invariant SU(2) character-chaos Gram matrices for actual Wilson block averaging at `beta_W>0` (beyond earlier working reports trials) are `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
