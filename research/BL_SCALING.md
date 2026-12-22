# BL_SCALING - `||Σ_x D_x||` scaling, boundary-layer constant `C_∂`, sharpness of `p=1`, and corrected/extended SU(2) linked-cluster series

**Work dir (all writes):** `[internal archive]`
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact `d`-dimensional iid block-average Gaussian (first chaos) - `PROVED`.** On a `d`-dimensional torus with fine iid `N(0,1)` sites, `b=2` block average over `2^d` sites and cubes of side `n'=2n` (large enough torus), on the linear subspace (first Hermite chaos)
   \[
   \|S\|_{\rm lin}=(n'+1)^d-n'^d,\qquad
   \varepsilon_X^{\rm lin}=1-\Big(\frac{n'}{n'+1}\Big)^d,
   \tag{0.1}
   \]
   where `S=Σ_x D_x`. Hence `C_∂^{lin}(n,d):=\|S\|_{\rm lin}/n'^{d-1}\to d` exactly (`d=1,2,3,4`: `C_∂=1,2,3,4`), and `n'ε_X^{lin}→d`: **`p=1` is sharp in every dimension**, with exact finite-`n'` constants in Tables §2.1 / `tables/iid_linear_exact.csv`. In particular `||S||_full≥(n'+1)^d-n'^d` always, and `ε_X^{full}≥1-(n'/(n'+1))^d`.

2. **Full `L²` product Gaussian in `d=1`: first-chaos certificate is not the full-space one, and uniform-in-`L` `(BL)` is FALSE for product Gaussian - `PROVED`.** Diagonalizing `S` in the product Hermite basis (exact, all chaos) gives:
   - For standard torus side `L=2n+4`: `||S||_full=9/4` at `n=2`, and `||S||_full=2` at `n=3,4,5,6` (exhaustive check over `2^L` binary degree patterns; higher degrees cannot improve); `ε_X^full=1/(2n+1)=1/(n'+1)` on these cases (exhaustive). Thus report's "`||ΣD_x||=1`" holds **on first chaos only**; the full-space constant on the standard torus is `2`, not `1`, while `ε_X` retains the same `1/(n'+1)`.
   - For general `L`, sparse degree-1 configurations with blocks spaced `n+1` apart give the exact lower bound
     \[
     \|S\|_{\rm full}\ \ge\ \Big\lfloor\frac{L}{n+1}\Big\rfloor
     \qquad\text{and}\qquad
     \varepsilon_X\ \ge\ \frac{1}{2n+1}\ \text{on that configuration}
     \tag{0.2}
     \]
     (`PROVED`). Hence **`(BL)` with a constant `C_∂` independent of the torus side `L` fails already for the `d=1` product Gaussian in full `L²`** (it grows at least `~L/n`). This is a `COUNTEREXAMPLE` to the literal uniform-in-`L` full-space `(BL)` statement (not to `(X_avg)`, whose ratio stays `1/(2n+1)` on the isolated-block family, nor to SU(2) Wilson). It shows any SU(2) `(BL)` proof must be genuinely nonlinear/compact (product Haar gauge has `D_x=0` at `β=0`, unlike the scalar block-average Gaussian).

3. **Massive periodic Gaussian testbeds in `d=1,2` - `NUMERICAL` (first chaos, double precision).**
   - `d=1`: `||S||` converges rapidly in `n` to an `n`-independent finite `C_∂(m²)`: `1.019705` (`m²=100`), `1.174234` (`10`), `1.83663` (`1`), `2.489642` (`0.1`), `2.725280` (`0.01`), `2.81793` (`10^{-4}`), `2.82455` (`10^{-8}`); `n'ε_X→||S||` for fixed `m²>0`; `n'^2ε_X→∞`, excluding `p=2`. The `m²→0` limit of `||S||` appears finite `≈2.83` (slowly varying), while `n'ε_X` convergence requires `n≫1/√m²`.
   - `d=2`: `||S||/n'` decreases with `n` toward a finite positive `C_∂(m²)` at fixed mass (e.g. `m²=10`: `2.640,2.525,2.468,2.434` for `n=2,3,4,5`; `m²=1`: `3.604,3.371,3.253,3.182`; `m²=0.1`: `4.074,3.769,3.609,3.580`), and `n'^2ε_X` grows linearly, again excluding `p=2`. This is the first numerical `d=2` test of the `n'^{d-1}` boundary exponent in the scalar Gaussian family. (At `m²=0.1` the `n=4→5` drop is small because the correlation length `m^{-1}≈3.2` is still comparable to the torus; see CSV.)

4. **SU(2) Wilson linked-cluster series: corrected and extended through `β¹⁴` - `PROVED` (exact enumeration/Fractions).** The published report series needs two corrections (torus-wrap link coordinates and missing non-minimal supports with attached closed 3-cubes) plus exact SU(2) fusion pruning (all higher-spin assignments vanish through `β¹⁴`). The corrected exact expansion of the coarse plaquette activity is
   \[
   \boxed{\ \mathbb E_{\mu'}[\chi_{1/2}(V_P)]
   =\frac{\beta^4}{128}-\frac{\beta^6}{768}
   +\frac{\beta^8}{1536}
   +\frac{509\,\beta^{10}}{1105920}
   -\frac{164737\,\beta^{12}}{849346560}
   +\frac{1542923\,\beta^{14}}{11890851840}
   +O(\beta^{16}).\ }
   \tag{0.3}
   \]
   Support counts by area are `1,16,96,308,3424` at areas `4,8,10,12,14` (all connected-to-boundary supports, including 60/1803 additional closed-cube-attached supports at areas 10/14); all-half amplitude sums are `1/8, 1/8, 21/32, 235/1536, 1651/1152` (Table §4). The optimistic single-plaquette KP root moves from `1.2824` (old truncated series) to `1.2062` (new truncated series, still only a truncated-series scale).

5. **`(BL)` status:** for actual 4D SU(2) Wilson at any `β_W>0`, the operator bound `||S||≤C_∂ n'^3` remains **OPEN** (`PROOF SKETCH WITH GAPS` from report; no new analytic proof here). What is now proved is: (i) exact `p=1` constants in all Gaussian testbeds; (ii) sharpness/obstructions; (iii) exact gauge (SU(2) Wilson) coarse-law series to `β¹⁴`; (iv) the first-chaos/full-space and `L`-uniformity caveats that any BL proof must respect.

---

## 1. Definitions and scaling frame

We use report's exact operator form (`QUOTE`/`PROVED` there):
\[
M_x=U^*P'_xU,\qquad D_x=M_x-P_{T(x)}\ge0,\qquad
S=\sum_{x\in X'}D_x,\qquad A=\sum_{x\in X'}(I-P_{T(x)}),
\tag{1.1}
\]
with `P_T` the coarse conditional expectation outside `T(x)` and `P'_x` the fine cube-exterior projection. `(X_avg)` is `S≤ε_X A`; `(BL)` is `||S||≤C_∂ n'^{d-1}` (`n'^3` in `d=4`); `(BP_f)` is `Σ(F)=n'^{-d}Σ_x||g_x||²≥ϖ Var(F)`. Then `(BL)+(BP_f)⇒ε_X≤C_∂/(ϖ n')` (`PROVED`, report Thm 2.1). Here `p=1` means `n'ε_X=O(1)`, i.e. `||S||/n'^{d-1}` bounded **and** `A` denominator `~n'^d`.

Two scaling diagnostics will be used in all testbeds:
- **Unnormalized boundary-layer norm:** `||S||/n'^{d-1}`; `(BL)` asks this to be bounded.
- **Normalized averaged constant:** `n'ε_X` (finite nonzero = sharp `p=1`; grows linearly = `p=2` failure).

---

## 2. Exact iid block-average Gaussian results

### 2.1 First chaos in `d` dimensions - `PROVED`

Fine sites are iid `N(0,1)` on a large torus, `c_y=2^{-d}Σ_{s∈block y}φ_s`, `Var(c_y)=2^{-d}`. Take a linear coarse function `F=Σ_y a_y c_y`. For a fine cube `V'_x` of side `n'=2n` with `T(x)` the blocks meeting `V'_x`:
- A block `y` belongs to `T(x)` for exactly `(n'+1)^d` translates `x` (in one coordinate: cube start `x_j∈[2y_j-n'+1,2y_j+1]`, `n'+1` choices). Hence
  \[
  \sum_x\|g_x\|^2_{\rm lin}=\Big(\sum_y a_y^2\Big)\operatorname{Var}(c_y)\,(n'+1)^d.
  \]
- A block cut by `∂V'_x` has `m` exterior sites out of `2^d`; under product measure
  `E[c_y|exterior]=(1/2^d)Σ_{ext}φ_s`, so the retained variance fraction is `m/2^d`. Summing over all cube translates gives (independent of `y`)
  \[
  \sum_{x}\langle F,D_xF\rangle
  =\Big(\sum_y a_y^2\Big)\operatorname{Var}(c_y)\,\big[(n'+1)^d-n'^d\big].
  \]
  (Direct check: `Σ_x m_{y,x}=2^d[(n'+1)^d-n'^d]`, divide by `2^d`.) Therefore
  \[
  \varepsilon_X^{\rm lin}=1-\Big(\frac{n'}{n'+1}\Big)^d,\qquad
  \|S\|_{\rm lin}=(n'+1)^d-n'^d,\qquad
  C_\partial^{\rm lin}(n,d)=\frac{(n'+1)^d-n'^d}{n'^{d-1}}
  \xrightarrow[n\to\infty]{}d.
  \tag{2.1}
  \]
  Note `C_∂^{lin}(n,d)>d` for finite `n'` and decreases to `d`.

Exact values (`tables/iid_linear_exact.csv`):

| `d` | `n'=4` `C_∂^{lin}` | `n'=8` | `n'=16` | `n'=32` | `n'=64` | limit |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 1 | 1 | **1** |
| 2 | 2.250000 | 2.125000 | 2.062500 | 2.031250 | 2.015625 | **2** |
| 3 | 3.812500 | 3.390625 | 3.191406 | 3.094727 | 3.047119 | **3** |
| 4 | 5.765625 | 4.814453 | 4.390869 | 4.191437 | 4.094730 | **4** |

`ε_X^{lin}` at `n'=4,8,16,32` for `d=4`: `369/625=0.5904`, `2465/6561=0.3757`, `17985/83521=0.2153`, `137345/1185921=0.1158`, `1073409/17850625=0.0601`; `n'ε_X^{lin}→4`. Direct numerical verification of (2.1) against the dense 1D/2D Gaussian code: `d=1,n=4,L=12` gives `ε=1/9`, `||S||=1`; `d=2,n=2,L=6` gives `ε=9/25`, `||S||=9` (to `1e-15`, `logs/gauss_nd_validate.log`).

**Consequence `p=1` sharpness (`PROVED`/`COUNTEREXAMPLE` to `p≥2`):** in a product (reflection-positive, uniform spectral gap `1`) Gaussian block model, `ε_X≥ε_X^{lin}=d/n'+O(n'^{-2})`; hence `ε_X=O(n'^{-(1+δ)})` is false for every `δ>0` in every dimension `d≥1`. This recovers report's 1D obstruction and extends it to `d=1..4` with exact constants `d`.

### 2.2 Full `L²` product Gaussian in `d=1` - Hermite diagonalization `PROVED`; finite checks

Fine iid `N(0,1)`, block `c_y=(φ_{2y}+φ_{2y+1})/2` (`Var=1/2`), standardize `u_y=√2 c_y~N(0,1)`. The coarse product measure is product Gaussian in `u_y`. Let `H_k(u_y)` be Hermite polynomials. For an odd cube `x=2k+1` cutting blocks `k` and `k+n` and containing blocks `k+1..k+n-1` fully:
- Given exterior fine spin of a cut block, `E[H_m(u)|φ_{out}]=(1/√2)^m H_m(φ_{out})`; averaging back given `u` multiplies by another `(1/√2)^m`, so `M_x` has eigenvalue `2^{-m}` on `H_m(u_cut)`.
- A fully-inside block has no exterior fine information, so `M_x` kills every nonzero Hermite degree on it.
- `(I-P_T)` removes the all-zero degree pattern on `T(x)`. Thus on the global product Hermite occupation basis `a=(a_y)_{y∈Z_L}` (`a_y∈Z_{\ge0}`),
  \[
  S\ \text{is diagonal with}\quad
  S(a)=\sum_{k=0}^{L-1}\mathbf 1_{\{a_{k+1}=\cdots=a_{k+n-1}=0\}}
  \mathbf 1_{\{a_k+a_{k+n}\ge1\}}\,2^{-(a_k+a_{k+n})}.
  \tag{2.2}
  \]
  (Even cubes have `D_x=0`.) Replacing any `a_y≥2` by `1` never decreases (2.2), so the maximum is attained on binary patterns `a_y∈{0,1}`.

For standard side `L=2n+4`, exhaustive over all `2^L` binary patterns gives (`logs/iid_exact.log`, `src/iid_exact.py`):
\[
\|S\|_{\rm full}=\begin{cases}9/4,&n=2,\\ 2,&n=3,4,5,6,\end{cases}
\qquad
\varepsilon_X^{\rm full}=\frac1{2n+1}=\frac1{n'+1}\quad(n=2,\dots,6).
\tag{2.3}
\]
For `n=3..6` the maximizer is two isolated occupied blocks at distance `n+1` apart (e.g. `{0,4}` at `n=3`); the same two-block configuration works for every `n≥2`, giving `||S||≥2` for all `n≥2` (for `n=2` the three-block configuration `{0,2,5}` gives `9/4`). For general `L`, `m=⌊L/(n+1)⌋` isolated blocks at `0,n+1,2(n+1),…` give `S=m` and `A=m(2n+1)`, proving
\[
\|S\|_{\rm full}\ge\Big\lfloor\frac{L}{n+1}\Big\rfloor,\qquad
\varepsilon_X\ \text{on that state}=\frac1{2n+1}.
\tag{2.4}
\]
**Therefore:** (i) report's `||ΣD_x||=1` in the iid 1D model is a first-chaos statement only; the full-space norm on `L=2n+4` is `2` for `n≥3` (`C_∂=2`, not `1`); (ii) `C_∂` is **not** uniform in the torus side `L` in full `L²` (it grows at least as `L/(3n)` for `L≥2n+4`), so the literal uniform-in-`L` `(BL)` formulation fails for product Gaussian; (iii) the sharp `p=1` averaged ratio `ε_X=1/(n'+1)` survives in full `L²` on the tested standard tori and on the isolated-block family for every `L` (`PROVED` for the family), consistent with report's `ε_X` exponent.

*Not claimed:* an all-`n,L` closed-form upper bound on full `||S||`; (2.3) is exhaustive for `n≤6` and the lower bounds (2.4) are proved for all `n,L`.

---

## 3. Massive periodic Gaussian testbeds (`NUMERICAL`, first chaos)

### 3.1 `d=1` free scalar: finite `C_∂(m²)`, `p=1` and no `p=2`

Fine precision `A=m²+2-S-S^T` on `2L` sites, block average `b=2`, cube `n'=2n`, standard side `L=2n+4`; exact dense first-chaos construction via Fourier covariance and Schur projections (`src/gauss_nd.py`, validated against report to `1e-8` at `m²=0.1,n=8`). Selected results (`tables/gauss1d_massive.csv`, `logs/gauss1d_scan.log`):

| `m²` | `n=8` `||S||` | `n=16` | `n=32` | `n=64` | `n=96/128` | `C_∂(m²)=lim ||S||` | `n'ε_X` at largest `n` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 100 | 1.01970491 | 1.01970491 | 1.01970491 | 1.01970491 | 1.01970491 | **1.019705** | 1.0143 |
| 10 | 1.17423360 | 1.17423360 | 1.17423360 | 1.17423360 | 1.17423360 | **1.174234** | 1.1634 |
| 1 | 1.836633 | 1.836633 | 1.836633 | 1.836633 | 1.836633 | **1.83663** | 1.8168 |
| 0.1 | 2.48846 | 2.48963 | 2.48964 | 2.48964 | 2.48964 | **2.489642** | 2.4490 |
| 0.01 | 2.71481 | 2.72385 | 2.72523 | 2.72528 | 2.72528 | **2.725280** | 2.6748 |
| `10^{-4}` | 2.77168 | 2.79762 | 2.81098 | 2.81671 | 2.81793 | **≈2.818** (slow) | 3.406 at n=96 |
| `10^{-8}` | 2.77240 | 2.79888 | 2.81324 | 2.82072 | 2.82455 (n=128) | **≈2.83** (slow) | 4.180 at n=128 |

Observations: for fixed `m²>0`, `||S||` is `n`-independent to `10^{-6}` once the torus exceeds the correlation length; `C_∂(m²)` is finite and increases monotonically as `m²↓0` (values above; apparent finite limit `≈2.83` in `d=1`). `n'ε_X` approaches `||S||` from below as `n→∞` for fixed `m²` (`n'ε_X=2.449` vs `C_∂=2.490` at `m²=0.1,n=96`; residual `O(1/n)`), and `n'^2ε_X` grows linearly (`m²=0.1`: `8.30,18.11,37.95,77.73` at `n=8,16,32,64`), so `p=1` and `p=2` fails. For tiny `m²` the torus `L=2n+4` is much smaller than the correlation length `m^{-1}`, so `n'ε_X` is still rising (`4.18` at `n=128` for `m²=10^{-8}`); this is a finite-torus/BP-constant effect, not evidence for `p>1` (indeed `||S||` itself converges to the finite `C_∂`).

### 3.2 `d=2` free scalar: first `d=2` check of `||S||~C_∂ n'`

Same construction in `2D` (`M=2L` torus, `L=2n+4`, base cubes `r∈{0,1}²`, coarse momentum Fourier reduction; `src/gauss_nd.py`). Results (`tables/gauss2d_massive.csv`, `logs/gauss2d_scan.log`):

| `m²` | `n=2` `||S||/n'` | `n=3` | `n=4` | `n=5` |
|---:|---:|---:|---:|---:|
| 10 | 2.63987 | 2.52548 | 2.46828 | 2.43397 |
| 1 | 3.60385 | 3.37105 | 3.25314 | 3.18249 |
| 0.1 | 4.07365 | 3.76894 | 3.60886 | 3.57962 |

Also (`m²=10`): `n'ε_X=2nε_X=1.585,1.773,1.883,1.954` (`n=2..5`), growing toward `~C_∂/ϖ`; `n'^2ε_X` grows roughly linearly (`6.34,10.64,15.06,...`), so no `p=2`. The ratio `||S||/n'` decreases in `n` toward a finite positive `C_∂(m²)` at fixed mass, supporting the `d=2` boundary exponent `n'^{d-1}=n'` and `p=1`; as `m²→∞` it approaches the exact iid `d=2` value `2` from above (at `m²=10,n=5` it is `2.434`). Method is double precision; not interval-certified; first chaos only (all-chaos caveat of `GAUSSIAN_H2` §2.4 remains, except the exact product-Gaussian full-space result in §2.2).

---

## 4. SU(2) gauge testbed: corrected + extended linked-cluster series to `β¹⁴`

### 4.1 What is being expanded (`PROVED` method)

Fine SU(2) Wilson measure on `Λ_{8}^4` (tested against `L=6`; no topological wrapping for support area `≤14`), straight-path `b=2` coarse plaquette loop `V_P`. With `1+Σ_{j>0}t_j(β)χ_j` on fine plaquettes,
\[
\mathbb E_{\mu'}[\chi_{1/2}(V_P)]
=\sum_{\substack{S:\,\partial S=V_P\\\text{link-connected to }V_P}}
\left(\int \chi_{1/2}(V_P)\prod_{p\in S}\psi_p\,d\mathrm{Haar}\right),
\tag{4.1}
\]
where `ψ_p=Σ_{j>0}t_jχ_j(U_p)` (disconnected closed components cancel against `Z`; components sharing a link with the boundary-carrying component do **not** cancel and must be included).

### 4.2 Three corrections to report - `PROVED` exact checks

1. **Torus-wrap coordinate bug.** `plaq_loop(base,mu,nu)` in report's local `coarse_integral.py` adds coordinates without reducing mod `L`; support plaquettes crossing the periodic cut (e.g. base coordinate `7`) produce link sites `8` instead of `0`, so they fail to cancel boundary links. We fixed this with `plaq_loop_mod` (`src/series_full.py`). Effect: all 16 area-8 supports lie in one 64-symmetry orbit and all have amplitude `1/128` (previously 8 were spuriously `0`); total area-8 amplitude sum is `16/128=1/8`, not `1/16`.
2. **Missing non-minimal connected-to-boundary supports.** A support `S` may contain a minimal boundary-carrying core `C` plus a closed zero-boundary attached piece `R` sharing links with `C` (so integral does not factorize). The only connected closed 2-cycles of area `≤10` on the 4D cubic lattice are the 6-face 3-cube and the 10-face two-cube box (toggle `S→S Δ cube`); iterating all cubes through links of all supports up to area 14 from the report boundary-only cores adds **60** supports at area 10 and **1803** at area 14 (area 12 unchanged).
   Full enumeration counts:
   | area | 4 | 8 | 10 | 12 | 14 |
   |---:|---:|---:|---:|---:|---:|
   | report DFS cores | 1 | 16 | 36 | 308 | 1621 |
   | **full (`PROVED`)** | **1** | **16** | **96** | **308** | **3424** |
   | orbits under 64 sym | 1 | 1 | 4 | 12 | 76 |
3. **Exact SU(2) fusion pruning.** At every fine link, the incident loops' spins (`twoj` of each plaquette in `S`, plus `1` for the boundary loop if the link lies on `V_P`) must admit a singlet; for SU(2) this is equivalent to `Σ twoj` even and `max twoj ≤ Σ others` (polygon inequality). Applying this to all assignments with `Σ twoj≤14` over all 3845 supports leaves **only the all-spin-`1/2` assignment** in every support. Thus all higher-spin terms (e.g. the claimed `t_{3/2}t_{1/2}^7`, `t_{3/2}` boundary corrections, `1/442368` at `β¹²`) vanish identically; the old positive `β¹⁰`/`β¹²` higher-spin contributions were artifacts. (Two independent exact evaluators `spinint_exact.eval_loops_spins` and `coarse_integral.eval_fundamental_loops` agree on every orbit representative; symmetry invariance of amplitudes checked on random orbit elements.)

### 4.3 Corrected exact series through `β¹⁴` - `PROVED`

All-half amplitude distributions by area (`tables/series_amp_summary.csv`):
| area | supports | amplitude distribution | sum of amplitudes |
|---:|---:|---|---:|
| 4 | 1 | `1/8` ×1 | `1/8` |
| 8 | 16 | `1/128` ×16 | `1/8` |
| 10 | 96 | `1/128` ×80, `1/512` ×16 | `21/32` |
| 12 | 308 | `1/2048` ×300, `5/6144` ×8 | `235/1536` |
| 14 | 3424 | `1/2048` ×2336, `1/8192` ×800, `11/18432` ×264, `43/27648` ×24 | `1651/1152` |

Since only all-half survives, `E_{c1}(β)=Σ_a A_a t_{1/2}(β)^a` with the sums above; expanding `t_{1/2}=(2I_2/I_1)` exactly gives (0.3):
\[
\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
+\frac{509}{1105920}\beta^{10}
-\frac{164737}{849346560}\beta^{12}
+\frac{1542923}{11890851840}\beta^{14}+O(\beta^{16}).
\]
Cross-checks: exact Fractions; `L=8` torus vs local support diameter `≤14` (no wrapping; smallest wrapping closed surface ≥16); two evaluators and 94 orbit checks agree (`logs/series_full_14.log`, `logs/series_amp_summary.log`, `tables/series_full_14.csv`). The `β⁴, β⁶` coefficients agree with report; `β⁸,β¹⁰,β¹²,β¹⁴` differ as explained above.

**KP ceiling update (`NUMERICAL`, truncated series):** evaluating the new `E_{c1}` at `w_1=1/(20e)` gives truncated root `β_W=1.2062` (old truncated series `1.2824`); this is only an optimistic single-polymer scale because cost≥16 terms are omitted at `β≈1.2`. For small `β`: `E_{c1}(0.2)=1.2418×10^{-5}`, `0.4:1.9514×10^{-4}`, `0.5:4.7089×10^{-4}`, `0.8:3.0097×10^{-3}`, `1.0:7.5575×10^{-3}`; higher than the old truncated values at `β≥0.8`.

**Relation to `(BL)`/SU(2) `||S||`:** the nonzero coarse activity at `β⁴` confirms the SU(2) coarse law is non-product for `β>0` (hence `D_x≠0`, `v7 Prop. 112`), but no quantitative lower bound on `||S||` for SU(2) follows from `E_{c1}` alone; we did not fabricate one. The SU(2) small-torus `||S||` computation is left as the main gap.

---

## 5. (BL) constant `C_∂` and `p=1` sharpness: summary of rigorous bounds

| model | dimension | `||S||` / `C_∂` | `ε_X` scaling | label |
|---|---:|---|---|---|
| iid block-average Gaussian, first chaos | any `d` | `||S||_lin=(n'+1)^d-n'^d`, `C_∂^{lin}(n)→d` exactly | `1-(n'/(n'+1))^d ~ d/n'`; `p=1` sharp, `p≥2` false | `PROVED` |
| iid block-average Gaussian, full `L²` | `d=1, L=2n+4` | `9/4` (`n=2`), `2` (`n=3..6`); `≥2` all `n`; `C_∂=2` on tested, not `1` | `1/(n'+1)` on tested / isolated family | `PROVED` (exhaustive `n≤6`; lower bound all `n`) |
| iid block-average Gaussian, full `L²`, general `L` | `d=1` | `≥⌊L/(n+1)⌋` (unbounded in `L`) ⇒ **uniform-in-`L` `(BL)` false** | isolated family ratio `1/(2n+1)` | `PROVED`/`COUNTEREXAMPLE` to uniform full-space `(BL)` |
| periodic massive Gaussian, first chaos | `d=1` | `C_∂(m²)` finite: `1.0197,1.1742,1.8366,2.4896,2.7253,2.818,2.825` for `m²=100,10,1,.1,.01,10^{-4},10^{-8}` | `n'ε→C_∂`, `n'^2ε→∞` | `NUMERICAL` |
| periodic massive Gaussian, first chaos | `d=2` | `||S||/n'` decreases to finite `C_∂(m²)` (`m²=10`: `2.640,2.525,2.468,2.434`; `m²=1`: `3.604,3.371,3.253,3.182`) | `p=1` consistent, `n'^2ε` grows | `NUMERICAL` |
| SU(2) Wilson coarse law | `4D` | exact `E_{c1}` through `β¹⁴`; `D_x≠0` for `β>0`; `C_∂` **open** | conditional on `(BL)` only | `PROVED` series; `(BL)` `PROOF SKETCH WITH GAPS` |

**Rigorous takeaways for `(BL)`:** (i) in reflection-positive Gaussian block models `p=1` is sharp in every dimension and `p=2` is impossible even with a uniform spectral gap; (ii) the unnormalized bound `||S||≤C_∂ n'^{d-1}` is stronger than `(X_avg)` and **cannot** be dropped to first chaos or asserted with an `L`-independent constant for full product-Gaussian `L²`; (iii) in all computable massive `d=1,2` testbeds the `n'^{d-1}` growth is confirmed numerically with finite positive `C_∂(m²)`; (iv) for SU(2) Wilson the exact gauge data (`E_{c1}`) is now corrected through `β¹⁴`, but the SU(2) `C_∂` theorem remains open.

---

## 6. Files and reproducibility (all in this directory, pure Python stdlib)

- `src/gauss_nd.py` - exact first-chaos Gaussian block-average construction in `d=1,2` (periodic precision `m²-Δ` or iid); computes `ε_X`, `||S||`, coarse Fourier modes. Validation in `logs/gauss_nd_validate.log`.
- `src/gauss_scans.py` - generates `tables/gauss1d_massive.csv`, `tables/gauss2d_massive.csv`, logs `logs/gauss1d_scan.log`, `logs/gauss2d_scan.log`.
- `src/iid_exact.py` - exact `d`-dim iid linear formulas (`tables/iid_linear_exact.csv`) and full-`L²` 1D Hermite binary checks (`logs/iid_exact.log`).
- `src/series_ext.py`, `src/enumerate_supports.py`, `src/build_full_supports.py` - support enumeration (incl. attached closed 3-cubes via symmetric-difference toggles) and symmetry group; `tables/supports_14.pkl`, `tables/supports_full_14.pkl`.
- `src/series_full.py`, `src/series_amp_summary.py`, `src/kp_root.py` - corrected exact series through `β¹⁴` (`tables/series_full_10/12/14.csv`, `tables/series_amp_summary.csv`, `logs/series_full_*.log`, `logs/kp_root.log`).
- `src/linalg.py`, `src/xavg_gauss1d_fast.py`, local copies of report spin-network/enumeration modules (`coarse_integral.py`, `coarse_enum_check.py`, `spinint_exact.py`, `su2_series_local.py`) - reused/adapted read-only; shared inputs untouched.

---

## 7. Bottom line

- **`p=1` is exact and sharp:** iid block-average Gaussian gives `ε_X^{lin}=1-(n'/(n'+1))^d` and `||S||_lin=(n'+1)^d-n'^d` (`C_∂^{lin}=d` exactly in the limit) for every `d=1..4`; `p≥2` is impossible in RP Gaussian block models. Massive `d=1,2` Gaussian numerics confirm finite `C_∂(m²)` with `||S||/n'^{d-1}` bounded and `n'^2ε_X→∞`.
- **New rigorous caveat:** in full `L²` the `d=1` product Gaussian has `||S||=2` on `L=2n+4` (`n≥3`), not `1` (report's value was first-chaos only), and `||S||≥⌊L/(n+1)⌋`; uniform-in-`L` full-space `(BL)` fails for product Gaussian. This does not refute `(X_avg)` or SU(2), but any `(BL)` proof must control nonlinear/compact gauge observables, not first chaos.
- **SU(2) gauge series corrected/extended:** exact `E_{c1}` through `β¹⁴` (with two identified bugs and exact SU(2) fusion pruning removing spurious higher-spin terms), support counts up to area 14 (`1,16,96,308,3424`), new optimistic KP truncated root `1.2062`. The actual 4D SU(2) Wilson `(BL)` constant `C_∂` remains open; no a candidate result claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
