# report - Opening 21: Higher-chaos SDPI exact blocks, product-Hermite blocks, chaos 2+ defect, and non-Gaussian RP leakage

**Slot:** report (B3 Breach-Constructive/Adversarial) · **Wave:** report · **Date:** 2026-12-23
**Scope warning:** every mathematical statement below concerns **finite-dimensional product-Gaussian block channels / product-Hermite occupation fibers** or an explicit **non-Gaussian block/fibre toy law**. Nothing here is a theorem or counterexample for the actual 4D SU(2) Wilson measure, the actual Wilson `(H2)`/SDPI coefficients, or the Clay mass gap; all actual-Wilson targets remain `OPEN`.

**Labels:** `PROVED` (finite algebra/arithmetic or stated toy theorem), `PROOF SKETCH WITH GAPS`, `NUMERICAL` (exact-`Fraction` finite computations are labelled exact; floating limits are numerical), `COUNTEREXAMPLE` (to a stated toy/universal bound), `OPEN`.

---

## 0. Verdict at a glance

1. **Exact product-Hermite block theorem (`PROVED`).** For the iid product Gaussian on the `b=2` torus `(Z_{2L})^d` with block average `c_y=B^{-1}\sum_{x\in B_y}\phi_x`, `B=2^d`, and any chaos degree `m\ge1`, the three SDPI quadratic forms `(A,E,B)` are exactly block-diagonal across coarse Wick-occupation fibers `F_\beta` (`\beta\in\mathbb N^{\Lambda_L}`, `|\beta|=m`). On each fiber, in the orthonormal fine Wick basis `|\alpha\rangle`:
   \[
   E=\operatorname{diag}(w_\alpha),\qquad A=I-|v_\beta\rangle\langle v_\beta|,\qquad B=w_c(\beta)\,|v_\beta\rangle\langle v_\beta|,
   \]
   with weights `p_\alpha=v_{\beta,\alpha}^2=B^{-m}\prod_y\beta_y!/\prod_x\alpha_x!`, `w_\alpha=c_0\lambda_\alpha=\#\{\text{fine }n'\text{-cubes touching }\operatorname{supp}\alpha\}/(n')^d`, and `w_c=c_0\lambda^c=\#\{\text{coarse }n\text{-cubes touching }\operatorname{supp}\beta\}/n^d`, `c_0=(L/n)^d`, `n'=2n`. All six SDPI/Gram quantities are therefore **exact rational moments** of `w`:
   \[
   \alpha_\beta=\|D_w^{-1/2}(I-vv^T)D_w^{-1/2}\|,\quad
   \beta_\beta=w_c\,\mathbb E_p[w^{-1}],\quad
   \delta_\beta^2=w_c\,\mathrm{Var}_p(w^{-1}),
   \]
   \[
   \varepsilon_{D,\beta}=1-\frac{\mathbb E_p[w]}{w_c},\quad
   \ell_\beta=\frac{\mathrm{Var}_p(w)}{w_c},\quad
   \boxed{\ \kappa_\beta=1-\frac{1}{\mathbb E_p[w]\,\mathbb E_p[w^{-1}]}\ }.
   \]
   Global **`\alpha=1` for every chaos degree `m\ge1`** (`PROVED`: `w_\alpha\ge1`, and single-block fibers contain `B\ge2` states with `w=1` whose vertical combinations attain `1`).

2. **Exact scalar SDPI threshold per fiber (`PROVED`), and Gram comparison.** Since `H_c\cap F_\beta` is one-dimensional, the sharp `(C_A,C_B)` frontier is scalar and closed-form:
   \[
   C_B^{*,\beta}(C_A)=\frac{w_c\,C_A\,q_\beta(C_A)}{C_A+q_\beta(C_A)},\qquad q_\beta(C_A):=\sum_{\alpha\in F_\beta}\frac{p_\alpha}{w_\alpha-C_A^{-1}},\qquad C_A>\alpha_\beta .
   \]
   The earlier working reports mode-resolved Gram bound `C_B\ge\beta_\beta+\delta_\beta^2/(C_A-\alpha_\beta)` is valid per fiber but is only **sufficient** (slack up to ~`3.5\times10^{-3}` relative in the tested `d=1` rows); the compact formula above is exact. The mode-resolved Gram is strictly better than the mode-blind global Gram; in `d=4,n=2,L=8` at `C_A=1.05`, exact `C_B^*=1.0247138543`, mode-resolved Gram `1.0248162019` (`1.0001\times`), mode-blind Gram `1.2145401853` (`1.185\times` exact). Exact rational certificates: `d=4,n=2,L=8`, `C_A=2`, `C_B^*=1139332/1113073`; `d=1,n=2,L=8`, `C_A=2`, `C_B^*=28/27`.

3. **Chaos-2 exact blocks in general dimension `d=1,2,3,4` (`PROVED` exact rational moments; `NUMERICAL`/leading-term proof sketch for asymptotic suprema).** Chaos `m=2` has only two fiber types: Type I (one coarse block of degree 2) and Type II (two degree-1 blocks at torus displacement `\Delta`). Exact rational tables were computed for `d=1..4`, `n=2..10`, legal and `L=4n` tori. Selected exact values (`d=4,n=3,L=12`):
   - worst `\beta`: `\Delta=(3,0,0,0)`, `\beta=547426491/538180984\approx1.017179178`, `\varepsilon_D=1331/82944`;
   - worst `\delta^2,\ell,\kappa`: Type I (`\Delta` absent), `\delta^2\approx0.006962400`, `\ell=29525/1769472\approx0.016685768`.
   Leading expansions (`PROVED` for the named families by explicit binomial/multinomial sums; global maximization over `\Delta` is a finite exact scan plus a `PROOF SKETCH` for all `n`):
   - Type I (`all degree 2 in one block`): `\beta=1-\frac{d}{4n}+O(n^{-2})`, `\delta^2=\ell=\kappa=\frac{d}{16n^2}+O(n^{-3})`.
   - Type II at adjacent blocks `\Delta=e_1`: `\beta=1+\frac{1-d}{4n}+O(n^{-2})`, and `\delta^2=\ell=\kappa=\frac{d+1}{16n^2}+O(n^{-3})` (exact `d=1` identity `\kappa=1/[8(n+1)^2-1]`).
   - Type II at separated blocks `\Delta=n e_1`: worst `\beta` and `\varepsilon_D`, with `\beta=1+\frac1{16n}+O(d/n^2)`, `\varepsilon_D=\frac1{16n}+O(d/n^2)` (exact `d=1` rationals `\beta=(16n-3)/(16n-4)`, `\varepsilon_D=1/(16n)`); `\kappa=3/(256n^2)+O(n^{-3})`.
   Hence in the product Gaussian chaos-2 block the **compressed M2/SDPI coefficient scales as `\kappa\asymp (d+1)/(16n^2)`**, sharp finite-scan constant `(d+1)/16` for `d=1,2,3,4` (e.g. `5/16` in `d=4`). A universal `\kappa\le K/n^2` bound is supported here at chaos 2; the exact all-`\Delta` asymptotic supremum is `PROOF SKETCH WITH GAPS` (all exact finite scans and named-family expansions are proved).

4. **Chaos `2+` defect is strictly larger than chaos 2 and peaks at finite chaos (`PROVED` exact `d=1` tables for `m\le5`).** In `d=1` on the legal dyadic-aspect torus `L=4n`, exact all-fiber enumeration gives (`m=1` trivial `\beta=1,\delta^2=\varepsilon_D=\ell=\kappa=0`):
   - `n=2,L=8`: `\max\beta=(299/280)=1.067857143` at `m=4` (ring of four degree-1 blocks spaced by `n=2`), `K:=n(\max\beta-1)=0.135714`; chaos 2 gives only `29/28`, `K=0.071429`.
   - `n=3,L=12`: `m=4` `\beta=2113/2024`, `K=0.131917`; `m=2` `K=0.068182`.
   - `n=4,L=16`: `m=4` `\beta=3841/3720`, `K=0.130108`; `m=2` `K=0.066667`.
   The ring configuration's leading order is `\beta=1+1/(8n)+O(n^{-2})` (`K\to1/8`), twice the chaos-2 `\Delta=n` value `K\to1/16` (`PROOF SKETCH` from the exact `d=1` tables and explicit four-gap expansion). For `m=5` `K` drops again (`0.1024` at `n=2`, `0.0993` at `n=3`), so first chaos is not an upper bound and the worst defect is at finite chaos (`m=4=\lceil L/n\rceil` for `L=4n`). In `d=1` the maximum tested compressed `\kappa` remains at `m=2` (`\kappa\le1/8n^2` observed; higher-`m` values decrease), so the all-chaos `\beta` defect constant `1/8` exceeds the chaos-2 `\beta` constant `1/16` while `\kappa` stays `O(1/n^2)`.

5. **Non-Gaussian reflection-positive leakage (`PROVED` toy theorem; `COUNTEREXAMPLE` to universal/RP compressed SDPI bounds).** Take the report block/fibre Gaussian model `x=\varepsilon+\eta N^{-1/2}1` (`\varepsilon_i,\eta` iid `N(0,1)`, so `\operatorname{Cov}=I+(1/N)J`) and form the **scale mixture**
   \[
   x_i=\sigma\big(\varepsilon_i+\eta/\sqrt N\big),\qquad \sigma^2\sim\tfrac12\delta_1+\tfrac12\delta_4\ \text{independent of }(\varepsilon,\eta).
   \]
   This law is non-Gaussian (kurtosis factor `\mathbb E\sigma^4/(\mathbb E\sigma^2)^2=34/25\ne1`) and **reflection-positive**: conditional on `(\sigma,\eta)`, site variables are independent and identically distributed across the two reflection halves, so `\mathbb E[f\,\theta f\mid\sigma,\eta]=(\mathbb E[f\mid\sigma,\eta])^2\ge0`. Because all covariance blocks scale by `\sigma^2`, Gaussian regression coefficients and the coarse projection `\Pi` are independent of `\sigma^2`, while every linear-form Dirichlet matrix scales by `\mathbb E\sigma^2`; hence `\kappa` on the linear span is exactly the Gaussian constant-mode value
   \[
   \kappa=\frac{(1-r)^2}{(1+r)(5+r)},\quad r=\frac{\rho}{3-2\rho},\qquad
   \rho=\tfrac1{16}\Longrightarrow \kappa=\frac{675}{3619}\approx0.186516,
   \]
   independent of `n`. Thus **no universal positivity/RP/non-Gaussian compressed SDPI theorem `\kappa=O(1/n^2)` holds**; Gaussianity is not the source of the report obstruction. This is a block/fibre toy law, not SU(2) Wilson.

6. **Compressed SDPI verdict.** `OPEN` for actual 4D SU(2) Wilson. For the product-Gaussian block channel, the compressed bound `\kappa\le K/n^2` holds at chaos 2 with asymptotic constant `(d+1)/16` (`PROVED` finite exact + leading expansion; all-`\Delta` asymptotic supremum `PROOF SKETCH`) and is numerically consistent with all-`m` bound `K\le1/8` in `d=1`; for non-Gaussian RP block/fibre laws it is **refuted** (`\kappa=675/3619` persistent).

---

## 1. Setup and exact product-Hermite block theorem

Let `\Lambda_M=(\mathbb Z/M\mathbb Z)^d`, `M=2L`, `\Lambda_L=(\mathbb Z/L\mathbb Z)^d`. Fine variables `\phi_x` iid `N(0,1)`; block `B_y` of `B=2^d` sites; `c_y=B^{-1}\sum_{x\in B_y}\phi_x`; `u_y=\sqrt B\,c_y` iid `N(0,1)`. Cubes: fine side `n'=2n`, coarse side `n`, with `L\ge 2n+4` for legality (all exact tables tested legal tori and `L=4n`; formulas are torus-exact whenever `n'\le M/2`, `n\le L/2`). Set `c_0=(L/n)^d`.

Orthonormal fine Wick basis `|\alpha\rangle=\prod_x \mathrm{He}_{\alpha_x}(\phi_x)/\sqrt{\alpha_x!}` (`|\alpha|=m`), coarse `|\beta\rangle_c=\prod_y\mathrm{He}_{\beta_y}(u_y)/\sqrt{\beta_y!}`. Expanding block sums gives
\[
|\beta\rangle_c=\sum_{\alpha\in F_\beta}v_{\beta,\alpha}|\alpha\rangle,\qquad
v_{\beta,\alpha}^2=p_\alpha=B^{-m}\frac{\prod_y\beta_y!}{\prod_x\alpha_x!},\qquad F_\beta=\{\alpha:\textstyle\sum_{x\in B_y}\alpha_x=\beta_y\ \forall y\}.
\]
Because the fine and coarse measures are product Gaussian, conditional expectations `\Gamma(P)` are tensor powers and act diagonally in the Wick basis: `\Gamma(Q'_x)|\alpha\rangle=0` iff `\operatorname{supp}\alpha\cap V_x\ne\varnothing`; the same for coarse cubes. Therefore the SDPI forms of v7 Def. 99 (normalised as in `SDPI_H2.md` §1.1) are
\[
E(f)=\sum_\alpha w_\alpha|c_\alpha|^2,\qquad A(f)=\sum_\alpha|c_\alpha|^2-\Big|\sum_\alpha v_{\beta,\alpha}c_\alpha\Big|^2,\qquad B(f)=w_c(\beta)\Big|\sum_\alpha v_{\beta,\alpha}c_\alpha\Big|^2,
\]
with `w_\alpha` and `w_c` as in §0. This proves the block theorem and all six formula identities in §0 (define `p_\alpha=v^2`; `\beta_\beta=w_c\langle v,D_w^{-1}v\rangle`, `\delta_\beta^2=w_c\|P_{v^\perp}D_w^{-1}v\|^2=w_c\mathrm{Var}_p(w^{-1})`, `\ell_\beta=w_c^{-1}\|P_{v^\perp}D_w v\|^2=\mathrm{Var}_p(w)/w_c`).

**Exact scalar threshold.** In fiber `F_\beta`, with `D_w=\operatorname{diag}(w)`, the SDPI inequality is `C_A^{-1}(I-vv^T)+C_B^{-1}w_cvv^T\preceq D_w`. Subtracting `C_A^{-1}(I-vv^T)` gives `D_w-C_A^{-1}I+C_A^{-1}vv^T\succ0` iff `C_A>\alpha_\beta`; Sherman-Morrison on this diagonal-plus-rank-one matrix gives `v^T(D_w-C_A^{-1}I+C_A^{-1}vv^T)^{-1}v=C_Aq_\beta/(C_A+q_\beta)`, `q_\beta=\sum_\alpha p_\alpha/(w_\alpha-C_A^{-1})`; requiring the `B` term to fit yields `C_B\ge C_B^{*,\beta}(C_A)=w_cC_Aq_\beta/(C_A+q_\beta)`. Taking the maximum over `\beta` gives the exact all-chaos product-Gaussian frontier. The report Gram bound is the sufficient scalar inequality with `\alpha_\beta,\beta_\beta,\delta_\beta^2`.

**`\alpha=1`.** `w_\alpha=\#\{\text{fine cubes touching supp }\alpha\}/(n')^d\ge1` always, so `\alpha_\beta\le1`. For every `m\ge1` choose a fiber concentrated in one block; there are `B` states with all fine degree at one site, each `w=1`; their span has dimension `B\ge2` and contains a unit vector orthogonal to `v_\beta`, so `\alpha_\beta=1`. Hence global `\alpha=1`.

---

## 2. Exact rational tables and Gram comparison

All numbers below are exact `Fraction` values unless marked `float`. Scripts: `src/product_hermite.py`, `src/explore2.py`, `src/fast2.py`, `src/exact_gram.py`; logs `logs/checks.log` (51 PASS), `logs/exact_gram.log`, `logs/scan_d4_n2_L8.log`, `logs/scan_d4_n3_L12.log`, `logs/asymptotics.log`.

### 2.1 Validation against report (`d=1,L=4,n=2`, exact)

| fiber | `\beta` | `\delta^2` | `\varepsilon_D` | `\ell` | `\kappa` |
|---|---:|---:|---:|---:|---:|
| Type I `(0,0,0,2)` | `9/10` | `1/100` | `-1/8` | `1/64` | `1/81` |
| Type II `\Delta=1` | `71/70` | `73/7350` | `0` | `1/48` | `1/71` |
| Type II `\Delta=2` | `15/14` | `1/392` | `1/16` | `1/128` | `1/225` |
| global max (report) | `15/14` | `1/100` | `1/16` | `1/48` | `1/71` (new) |

Reproduces report product-Gaussian exact chaos-2 constants `(15/14,1/100,1/16,1/48)` and adds exact `\kappa=1/71` at `\Delta=1` (also `\alpha=1`).

### 2.2 Chaos-2 global maxima, exact scans (`L=4n`, values independent of `L` for legal `L\ge 4n`)

| `d` | `n` | `\max\beta` | `\max\delta^2` | `\max\varepsilon_D` | `\max\ell` | `\max\kappa` |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2 | `15/14` = 1.0714286 | 0.0100000 | 1/16 = .0625 | 1/48 = .0208333 | 1/71 = .0140845 |
| 1 | 4 | 61/60 = 1.0166667 | 0.00410162 | 1/64 | 1/160 | 1/199 |
| 2 | 2 | 837/812 = 1.0307882 | 0.0121503 | 7/256 | 0.0241699 | 0.0167329 |
| 2 | 4 | 7373/7260 = 1.0155647 | 0.00457189 | 15/1024 | 0.00727539 | 0.00556317 |
| 3 | 2 | 14171/13804 = 1.0265865 | 0.0113221 | 49/2048 | 0.0280418 | 0.0173080 |
| 3 | 3 | 27783/27269 = 1.0188492 | 0.00735409 | 121/6912 | 0.0148316 | 0.0102652 |
| 4 | 2 | 3424437/3347470 = 1.0229926 | 0.00957738 | 343/16384 | 0.0289201 | 0.0161411 |
| 4 | 3 | 547426491/538180984 = 1.0171792 | 0.00696240 | 1331/82944 | 0.0166858 | 0.0105718 |

Worst-`\beta` displacement is `\Delta=(n,0,\dots,0)`; worst `\delta^2,\ell,\kappa` is Type I for the small `d=2..4` rows but Type II `\Delta=e_1` asymptotically (`(d+1)/(16n^2)` vs Type I `d/(16n^2)`).

### 2.3 Exact threshold vs mode-resolved Gram vs mode-blind Gram (`d=4,n=2,L=8`, exact `C_B^*`)

| `C_A` | exact `C_B^*` | mode-res Gram | mode-blind Gram | blind/exact | argmax fiber |
|---:|---:|---:|---:|---:|---|
| 1.05 | 1.0247138543 | 1.0248162019 | 1.2145401853 | 1.1852 | `\Delta=(2,0,0,0)`, `\alpha=4/7` |
| 1.10 | 1.0245592323 | 1.0246436979 | 1.1187663868 | 1.0919 | same |
| 1.50 | 1.0239042984 | 1.0239324507 | 1.0421473481 | 1.0178 | same |
| 2.00 | 1139332/1113073 = 1.0235914446 | 1.0236034989 | 1.0325699683 | 1.0088 | same |
| 10.0 | 383286495524/374638026181 = 1.0230848679 | 1.0230851506 | 1.0240567417 | 1.00095 | same |

For `d=1,n=2,L=8` at `C_A=1.05`: exact `1.0443526171`, mode-res Gram `1.0480369778` (ratio `1.00353`), mode-blind `1.2357142857` (ratio `1.1832`). The tiny relative `<10^{-5}` numerical negatives in some Gram/exact comparisons in `logs/exact_gram.log` are rounding of the float `\alpha_\beta` root; the exact threshold formula is rational and unaffected.

---

## 3. Chaos-2 exact leading laws and compressed `\kappa`

Write `w=w_\alpha`, `w_c=w_c(\beta)`. Exact first-order expansions in `1/n` (for fixed `d`, `w_c` and fine offsets finite):

- **Type I** (one block degree 2): fine ordered pair displacement within the `2^d`-block has Hamming distance `k\sim\mathrm{Bin}(d,1/2)`; `w=1+k/(2n)+O(n^{-2})`, `w_c=1`. Hence
  `\beta=\mathbb E[w^{-1}]=1-\frac{d}{4n}+O(n^{-2})`, `\delta^2=\mathrm{Var}(w^{-1})=\frac{d}{16n^2}+O(n^{-3})`, `\ell=\mathrm{Var}(w)=\frac{d}{16n^2}+O(n^{-3})`, `\kappa=1-\frac{1}{\mathbb Ew\,\mathbb E[w^{-1}]}=\frac{d}{16n^2}+O(n^{-3})`.
- **Type II at `\Delta=e_1`** (adjacent blocks): coarse `w_c=1+1/n`; along `e_1` the fine displacement `2+t-s\in\{1,2,3\}` has mean `2` and variance `1/2`, while the other `d-1` coordinates contribute mean `1/2` and variance `1/4`; total `K=\sum|\delta_i|` has mean `(d+3)/2`, variance `(d+1)/4`. With `w=1+K/(2n)+O(n^{-2})`:
  `\beta=1+\frac{1-d}{4n}+O(n^{-2})`, and `\delta^2,\ell,\kappa=\frac{d+1}{16n^2}+O(n^{-3})`. For `d=1` the exact finite-`n` identity is `\kappa=1/[8(n+1)^2-1]`.
- **Type II at `\Delta=n e_1`** (separated blocks): `w_c=2`; fine overlap occurs only when the two offsets satisfy `s_1=1,t_1=0` (prob `1/4`), with overlap `1/n'` times the other-coordinate factor `G=\prod_{i>1}(1-|t_i-s_i|/n')`; `\mathbb E[G]=1-\frac{d-1}{4n}+O(n^{-2})`. This gives `\beta=1+\frac{1}{16n}+O(d/n^2)`, `\varepsilon_D=\frac{1}{16n}+O(d/n^2)`, `\delta^2=\frac{3}{512n^2}+O(n^{-3})`, `\kappa=\frac{3}{256n^2}+O(n^{-3})`. For `d=1` exact finite-`n`: `\beta=(16n-3)/(16n-4)`, `\varepsilon_D=1/(16n)`.
- **Type I `d=1` exact finite `n`:** `\beta=(4n+1)/(4n+2)`, `\ell=1/(16n^2)` (checked `n=2..8`).

**Global chaos-2 conclusion (finite exact scans + leading laws).** For `d=1,2,3,4` exhaustive sign/permutation-reduced displacement scans at `n=2..80` (Type I and all `\Delta` classes) attain
\[
\max_\beta \beta = 1+\frac{1}{16n}+O(d/n^2)\quad\text{at }\Delta=n e_1,\qquad
\max_\beta\{\delta^2,\ell,\kappa\}=\frac{d+1}{16n^2}+O(n^{-3})\quad\text{at }\Delta=e_1 .
\]
The global statement over all `\Delta,n,d` is a `PROOF SKETCH WITH GAPS` (all finite-`n` exact rational scans and named-family expansions are proved); in particular the compressed M2/SDPI target `\kappa\le K/n^2` has sharp chaos-2 constant `K=(d+1)/16` in this Gaussian testbed (`5/16` in `d=4`), not `d/16`.

---

## 4. Chaos `2+` defect (`d=1`, exact all-fiber enumeration)

Script `src/d1_chaos.py` enumerates all weak compositions `\beta` of `m` into `L` coarse blocks and all fine occupations, using exact `Fraction` moments. Key results for `L=4n`:

| `n,L` | `m` | `\max\beta` (exact) | `K=n(\max\beta-1)` | argmax pattern (blocks with `\beta_y=1`) | `\max\kappa` |
|---:|---:|---:|---:|---|---:|
| 2, 8 | 2 | 29/28 = 1.035714286 | 0.0714286 | `(2)` displaced blocks, gap `n=2` | 0.0140845 |
| 2, 8 | 3 | 23/22 = 1.045454545 | 0.0909091 | positions `3,5,7` (gaps `2,2,4`) | 0.0117647 |
| 2, 8 | 4 | **299/280 = 1.067857143** | **0.1357143** | ring `1,3,5,7` (all gaps `n=2`) | 0.0097259 |
| 2, 8 | 5 | 883/840 = 1.051190476 | 0.1023810 | - | 0.0078740 |
| 3, 12 | 2 | 45/44 = 1.022727273 | 0.0681818 | separated blocks gap `3` | 0.0078740 |
| 3, 12 | 4 | **2113/2024 = 1.043972332** | **0.1319170** | ring `2,5,8,11` (all gaps `3`) | 0.0055494 |
| 4, 16 | 2 | 61/60 = 1.016666667 | 0.0666667 | separated blocks gap `4` | 0.0050251 |
| 4, 16 | 4 | **3841/3720 = 1.032526882** | **0.1301075** | ring `3,7,11,15` (all gaps `4`) | 0.0035856 |

The `m=4` ring has `\beta=1+1/(8n)+O(n^{-2})` (`K\to1/8`), while chaos 2 has `K\to1/16` at `\beta`-maximizing `\Delta=n`; `m=5` is smaller. This proves (`PROVED` exact for listed `n,m`; `PROOF SKETCH` for all-`n` `K\to1/8`) that first-chaos truncation is not an upper bound and that the all-chaos `\beta` defect is carried by finite chaos `m=4`, not by chaos 2. The compressed `\kappa` remains largest at `m=2` in all tested cases and is `O(1/n^2)` throughout (`m\le5`); whether `\sup_m n^2\kappa_m\le1/8` for all `m` in `d=1` / `\le5/16` in `d=4` is `OPEN` (numerically supported in `d=1`).

---

## 5. Non-Gaussian reflection-positive leakage

Let `\varepsilon_1,\dots,\varepsilon_{2N},\eta` iid `N(0,1)`, and `\sigma` independent with `P(\sigma^2=1)=P(\sigma^2=4)=1/2` (any non-degenerate positive law works). Set
\[
x_i=\sigma(\varepsilon_i+\eta/\sqrt N),\qquad i=1,\dots,2N.
\]
- **Non-Gaussian:** `\mathbb E[x_i x_j]=\mathbb E\sigma^2(\delta_{ij}+1/N)`, fourth cumulant `\propto \mathrm{Var}(\sigma^2)>0`; kurtosis factor `34/25\ne1`.
- **Reflection positivity (`PROVED`):** for any reflection `\theta` pairing the two halves `A,\theta A` (variable types paired), conditional on `(\sigma,\eta)` the `x_i` are independent and identically distributed across the two halves; hence for every half-space function `f`,
  \[
  \mathbb E[f\,\theta f]=\mathbb E_{\sigma,\eta}\big[(\mathbb E[f\mid\sigma,\eta])^2\big]\ge0 .
  \]
- **Persistent leakage (`PROVED` conditional on the Gaussian regression algebra):** for each fixed `\sigma^2` the Gaussian block/fibre model is report §3; all covariance blocks scale by `\sigma^2`, so conditional expectations `\mathbb E[x_i\mid x_{\text{out}}]` and `\mathbb E[d\mid c]` have regression matrices independent of `\sigma^2`. Averaging the Dirichlet quadratic forms over `\sigma^2` multiplies every linear-form matrix by the common scalar `\mathbb E\sigma^2`; the coarse projection `\Pi` is unchanged on the linear span. Therefore `\kappa` on the full `2N`-dimensional linear subspace is exactly the report Gaussian value; on the constant coarse/fibre sector with `\rho=V/N=1/16`:
  \[
  A=\frac{\rho+\gamma}{2},\quad C^2=\frac{(-\rho+\gamma)^2}{12},\quad D=\frac{5\rho+\gamma}{6},\quad \gamma=\frac{\rho^2}{3-2\rho},\quad
  \kappa=\frac{C^2}{AD}=\frac{675}{3619}\approx0.1865156120 .
  \]
  This is independent of `n` (and of `N` when `\rho` fixed). Since `\kappa` is a supremum over all coarse functions, the full nonlinear `\kappa\ge675/3619`.
- **Consequence (`COUNTEREXAMPLE`):** the compressed bound `\kappa\le K/n^2` fails for every fixed `K` on a non-Gaussian, reflection-positive, positive-definite block/fibre law; the report obstruction is not a Gaussian artifact. It remains a toy block/fibre law, not a 4D SU(2) Wilson measure (whose `\kappa\le K/n^2` is `OPEN`).

---

## 6. State/observable definitions and Cohen one-phase hierarchy (context, no input)

Throughout we use the v7/SDPI_H2 finite-torus state definitions: probability measure `\mu'` on fine fields, coarse map `c`, conditional-expectation operator `C`, cube Dirichlet forms `E'_{n'}`, `E_n^c`, and the split inequality `S(n',n;C_A,C_B)` on mean-zero `L^2_0(\mu')`. This is purely a finite-torus block/observable formulation; no thermodynamic state, phase, or infinite-volume limit is involved. The external survey report (2026-12-23 snapshot) records Cohen's "One phase or many?" (A. R. Cohen, 2026-11-27) Lean equivalences inside the an external public claim hierarchy: one phase `\leftrightarrow` lattice-limit clustering `\leftrightarrow` unique heat-invariant vector `\leftrightarrow` character space at most one point, with phase differences only via condensates; it does not prove uniqueness or a gap. Nothing in our file computation uses or implies those equivalences; they are only the correct vocabulary for distinguishing single-torus product-Gaussian block identities (ours) from infinite-volume phase/state statements (out of scope, `OPEN`). No external theorem or code was downloaded or copied for this report; external credits are those summarized in report and listed below.

---

## 7. What is proved, what is not, and OPEN items

**Proved here (finite/toy):**
1. Exact product-Hermite fiber block theorem and the six exact SDPI formulas (`PROVED`).
2. Global `\alpha=1` for every chaos degree `m\ge1` (`PROVED`).
3. Exact scalar SDPI threshold `C_B^{*,\beta}(C_A)=w_cC_Aq/(C_A+q)` (`PROVED`); exact rational certificates in `checks.py`.
4. Exact chaos-2 rational tables `d=1..4`, validation of report, exact `d=1` finite-`n` identities (`PROVED` exact arithmetic).
5. Named-family asymptotic laws for Type I, `\Delta=e_1`, `\Delta=n e_1` (`PROVED` expansion algebra via binomial sums; global-`\Delta` maxima `PROOF SKETCH WITH GAPS` beyond exact finite scans).
6. `d=1` exact all-chaos tables `m\le5`, including `m=4` ring `\max\beta`, `K\to1/8` (`PROVED` exact table; all-`n` limit `PROOF SKETCH`).
7. Non-Gaussian reflection-positive scale-mixture toy with `\kappa\ge675/3619` (`PROVED` model theorem; `COUNTEREXAMPLE` to universal compressed SDPI).

**Open / not claimed:**
- Actual 4D SU(2) Wilson `(H2)`, SDPI constants, `\kappa\le K/n^2`, higher-chaos SU(2) character cumulants: all `OPEN`.
- Global all-`n` proof that `\Delta=e_1` and `\Delta=n e_1` are the exact chaos-2 maximizers for all `d` and all legal aspect ratios: `PROOF SKETCH WITH GAPS` (exhaustive exact scans `n\le80`, `d\le4` agree).
- All-chaos `d=4` tables `m\ge3`: not computed (`OPEN`); `d=1` all-chaos `\kappa\le1/(8n^2)` for all `m` is numerically supported (`OPEN` proof).
- Whether any non-Gaussian RP testbed also defeats actual Wilson-specific cancellation: `OPEN` (our scale-mixture is noncompact block/fibre, not gauge-invariant Wilson).

---

## 8. Files, reproducibility, checks

- `REPORT.md` - this report.
- `src/product_hermite.py` - exact product-Hermite fiber enumeration and moments (sanity `d=1`).
- `src/explore2.py` - chaos-2 Type I / Type II fiber moments and `\beta,\delta^2,\varepsilon_D,\ell,\kappa` (`Fraction`).
- `src/fast2.py` - exhaustive sign/permutation-reduced chaos-2 displacement scan.
- `src/asymptotics2.py`, `src/kappa_asym.py` - Type I / `\Delta=e_1` / `\Delta=n e_1` asymptotics.
- `src/d1_chaos.py` - exact all-chaos `d=1` enumeration (`m\le5`).
- `src/exact_gram.py` - exact rational fiber threshold `C_B^*` vs mode-resolved/mode-blind Gram.
- `src/gram_blocks.py`, `src/verify_gram.py` - preliminary Gram and Schur checks (the negative `<10^{-5}` row is float `\alpha` root rounding; exact thresholds in `exact_gram.py` are authoritative).
- `src/rp_nongauss.py` - exact rational non-Gaussian RP scale-mixture `\kappa=675/3619` checks.
- `src/checks.py` - 51 exact `Fraction` assertions, **51 PASS / 0 FAIL** (`logs/checks.log`).
- `logs/` - `checks.log`, `exact_gram.log`, `asymptotics.log`, `rp_nongauss.log`, `scan_d4_n2_L8.log`, `scan_d4_n3_L12.log`, `scan_d1_n4_L16.log`.

Reproduce from `the working archive`:
```sh
python3 src/checks.py
python3 src/exact_gram.py
python3 src/rp_nongauss.py
python3 src/fast2.py 20     # d=4 n=2 L=8 chaos-2 exact scan
python3 src/d1_chaos.py     # exact d=1 all-chaos m<=5 table
```

**Internal inputs read (read-only):** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `research/SDPI_H2.md`, `research/SDPI_GRAM_CLOSE.md`, `research/GAUSSIAN_ALLCHAOS_H2.md`, `research/M2_LEAKAGE_PROOF.md`, `research/M2_RP.md`, `the working archive`, `the working archive`, `the working archive` (abstract only used for additive straight-path context), `external_research/HANDOFF.md` via report summary.

**External credits (as in report survey; no files copied):** Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim 2026 Yang-Mills Lean package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence); KITP Yang-Mills Working Group statements 3-4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); Cohen, “One phase or many?” (2026-11-27, cite only); rStation AI preprints (cite URLs, no explicit licence); arhancanli/yang-mills-mass-gap (no licence, cite only); Yi Yu Zenodo 25530047 (cite only); da Silva Jr Zenodo 25508176 (MIT); Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Grover arXiv:2611.07400; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; bharathsrivats/fisher-lorentz-formalization (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); scottnarmstrong/yang-mills-informalization (Apache-2.0); hairer/humanise-yang-mills (CC-BY-4.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0).

**Bottom line.** Mode-resolved exact product-Hermite blocks reduce the entire product-Gaussian SDPI/Gram problem to one scalar rational inequality per coarse occupation fiber; the sharp mode-resolved Gram is exact only through the closed-form threshold `w_cC_Aq/(C_A+q)`, while mode-blind Gram can lose ~18%. Chaos 2 gives exact compressed-`\kappa` scale `(d+1)/(16n^2)` (`5/16` in `d=4`), but chaos `2+` is not bounded by chaos 2: the `d=1` `m=4` ring gives `\beta-1\sim1/(8n)`, twice chaos 2. Finally, a non-Gaussian reflection-positive scale-mixture preserves persistent `\kappa=675/3619`, refuting any universal RP compressed SDPI bound. Actual 4D SU(2) Wilson remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
