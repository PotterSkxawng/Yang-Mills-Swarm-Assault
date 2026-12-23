# report - E2 Exploit-Bridge: Opening 16 (Direct `X_avg` via `(LD)+(SC)`)

**Slot:** report (E2 Exploit-Bridge, Opening 16 / NEXTGEN O16). **Date:** 2026-12-23.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CORRECTION`, `OPEN`, `QUOTE`, `CLAIMED`.
**Scope warning.** No statement below is an unconditional 4D SU(2) Wilson `(LD)`, `(SC)`, `(X_avg)`, `(BL)`, `H2`, mass-gap, or continuum proof. Actual Wilson `(LD)` and `(SC)` remain `OPEN`. rStation #2/#11 are AI-generated, unrefereed, no explicit licence, and are used only as `CLAIMED` finite/fixed-spacing comparators.

---

## 0. Verdict at a glance

| # | Finding | Label | What it moves / why it matters |
|---:|---|---|---|
| 1 | **Hidden-island counterexample on legal v7 tori** `L=2n+4`: two disjoint cube-blocks of coarse links `B_0,B_1` carry independent shared Rademachers; `F=Z_0+Z_1`. In the exact base-in-cube geometry, `Q_0=Q_1` gives `lambda=1` and `C_sec=n'=2n` for every `n>=2`, every `rho<1`. Exact counts: `Q_0=Q_1=2^{d+1}` for `d>=2` and `6` for `d=1` (verified `d=1,2,3,4`, including `d=4,n=2`: `Q_0=Q_1=32`). | `COUNTEREXAMPLE` (coarse-law class), `PROVED` containment counts | Upgrades report's hidden block law (on `L=2n`) to the actual legal minimal torus and actual v7 link geometry. Shows `(SC)` cannot be proved from "non-product Gibbs" alone; any Wilson proof must quantitatively use exterior-visibility/short-correlation mixing. |
| 2 | **Long-correlation Gaussian `(SC)` correction.** For `Q=m^2 I+Delta_cycle` on `Z_N` with `F=sum c_i`, aligned cube length `V`, exact dense/Fraction calculations and a fast precision-conditioning evaluator agree. At `m^2=1/V^2`, `N=2V`, `rho=1/2`: `C_sec(V)=7.124821, 11.297219, 15.489857, 18.598869, 20.465667, 21.479949, 22.007494, 22.276388, 22.412119` for `V=4,...,1024` and `22.4803` at `V=2048`; it **saturates** near a finite limit (~22.5), it does not grow like `sqrt(V)`. For `m^2=V^{-p}`, `p=1,1.5` it decreases after a finite-`V` peak; `p>=2` approaches a finite massless- limit `~23.67` at `rho=1/2`. Exact aspect independence in `N>V` (dense-checked `N/V=1.5,2,2.5`; fast to `N/V=8`). | `CORRECTION` to report §3.2 (`NUMERICAL` extrapolation); exact values `PROVED`/`NUMERICAL` | report's finite values (`V=4,8`) are correct, but its "`~3.3 sqrt(V)`, no `n'`-uniform `(SC)` constant in the long-correlation regime" reading is refuted by its own model at larger `V`. Genuine `(SC)` blow-up is the hidden-island mechanism (#1), not ordinary 1D local-Gaussian long correlation. |
| 3 | **Sector-visibility conditional-product lemma.** If a latent variable `Z` is measurable from the coarse exterior `sigma(c_{E\T(x)})` for every cube `x`, and conditionally on `Z` the coarse links are independent product, then `(SC)` holds with the product constant (same `C_sec`), for every coarse `F`. | `PROVED` | Transferable bridge lemma: identifies precisely what the hidden island violates; separates "visible sector" (safe, product-like) from "hidden island" (unsafe, `C_sec=n'`). |
| 4 | **Product covering / aspect constants.** Exact single-link `C_sec^{(1)}(n',d,rho)=n'M_e/T` with `T=(n'+1)n'^{d-1}`, `G_r=(n'-2r-1)(n'-2r)^{d-1}`; limit `2(d+1-rho)/(1-rho)` (`d=4`: `18, 42, 82` at `rho=1/2,4/5,9/10`), independent of torus aspect for legal tori. Single-link max verified exhaustively `d=1` (`L=8,12`), exhaustively `d=2` (`L=3,n=2`, all `262143` subsets), all `52,326` pairs `d=4` (`L=3,n=2`), and `4000` random `d=4` subsets; per-layer union density `N_{A,r}/N_A>=G_r/T` holds in all tested cases. No counterexample found; `d=4` all-subset proof remains `OPEN`. | finite `PROVED` / `NUMERICAL`; `d=4` singleton-max `OPEN` | Settles aspect/rho constant budget: `C_sec>=18` (`rho=1/2,d=4`), confirming report's factor-4.5 correction to report and giving exact `B_dir^min` values (#5). |
| 5 | **Bridge constant budget `(LD)+(SC) => X_avg => H2`.** `B_dir=C_L^2 q^2 C_sec/(1-rho)`; `X_avg p=1` implies `(BL)` on minimal tori with `C_partial<=B_dir(2+8/n')^4<=256 B_dir` (limit `16 B_dir`); direct H2 constants `E=400 sqrt(B_dir/varpi)`, `K=B_dir+2E`, `N_0=ceil((B_dir+2E)^2)`, `C_B<=1+K/sqrt(n')`, dyadic product `<=exp((2+sqrt2)K/sqrt(N_1))`. Exact lower-bound table: `B_dir^min=2916/121, 17010/121, 11664/49, 7560` for the four standard scenarios. | `PROVED` algebra / `PROVED-CONDITIONAL` on `(LD),(SC)` | Supplies the missing `X_avg` input of report's conditional H2 chain; no `(BL)` norm input is used; does not cross mass-gap route to `E`. |
| 6 | **rStation #2/#11 finite comparator checks.** Exact SU(2) conversion `beta_W=4 beta`: corner threshold `beta<1/(8d)` -> `beta_W<1/8`; forced-Hessian `K_inv=9/7-32 beta` -> `beta_W<9/56`; `9/56 in [5/32,47/250]`; the 4x4 circulant `D` first row/eigenvalues reproduced at 60 angle samples; `V=-I` SU(2) Hessian largest eigenvalue `8`; staggered pi-flux identity exact. | `CLAIMED` external testbeds; finite arithmetic `PROVED`/`NUMERICAL` | Fixed-spacing strong-coupling LSI/Dobrushin windows `beta_W<1/8, 9/56` are far below tuned/crossover coupling and supply neither `(LD)` nor `(SC)` for Wilson; they do not move mass-gap routeI at weak coupling. |

**Bottom line:** Opening 16's actual-Wilson wall is unchanged (`(LD)` depth-localized all-order operator estimate and `(SC)` short-correlation/exterior-visibility mixing for the actual blocked Wilson law are both `OPEN`). The bridge deliverables are: a legal-torus hidden-island counterexample with maximal `lambda=1`; a corrected long-correlation phase diagram showing its `(SC)` constant is bounded; a visible-sector conditional-product lemma explaining the boundary; exact product/aspect constants and lower bounds; and the exact downstream constant budget.

---

## 1. Objects and layer algebra (recap, `PROVED`)

Use the notation of `research/XAVG_DIRECT.md` (report) and report: fine law `mu'`, coarse law `mu^c=c_*mu'`, `P'_x` fine cube-exterior conditional expectation, `P_T=P^{\mu^c}_{T(x)}`, `g_x=(I-P_T)F`, `D_x=M_x-P_T=(I-P_T)M_x(I-P_T)>=0`, `S=sum_x D_x`, `A=sum_x(I-P_T)`. `(X_avg)` with `p=1` is `S<=(B/n')A` on mean-zero coarse functions. The nested filters `P_{x,r}=E_{\mu^c}[. | sigma(c_e: e notin T_x^{>=r+1})]`, `Delta_{x,r}=P_{x,r}-P_{x,r-1}` give the orthogonal layer decomposition `g_x=sum_r Delta_{x,r}F`, `||g_x||^2=sum_r||Delta_{x,r}F||^2`. If
```
(LD)  ||P'_x(h o c)|| <= C_L q rho^r ||h||  for all h in Ran Delta_{x,r},
(SC)  sum_x sum_r rho^r ||Delta_{x,r}F||^2 <= (C_sec/n') sum_x ||g_x||^2  for all real F,
```
then `S <= (B_dir/n') A` with `B_dir=C_L^2 q^2 C_sec/(1-rho)` (`PROVED` algebra in earlier working reports; independently the layer orthogonality on an exact rational binary-product model in report).

**Status inherited and unchanged:** for actual SU(2) Wilson, only the single-coarse-link core `q xi^{D-1}` of `(LD)` is proved (v7 Lemma 117 / BL_WILSON Lemma 3.3); the all-layer `(LD)` on `Ran Delta_{x,r}` is `PROOF SKETCH WITH GAPS`. `(SC)` for short-correlation Wilson is `OPEN`. At `beta_W=0`, `D_x=0` and `(X_avg)` holds with `epsilon_X=0` (`PROVED`, v7 Lemma 108(ii)).

---

## 2. New exact results

### 2.1 Hidden-island counterexample on legal v7 tori (`COUNTEREXAMPLE`; containment counts `PROVED`)

**Construction.** Let `n>=2`, legal minimal coarse side `L=2n+4`, fine side `M=2L=4n+8`, cube side `n'=2n`, base-in-cube geometry (coarse path bases `z_0=2u`, `z_1=z_0+e_mu` for `u in Z_L^d`, axis `mu in {0,...,d-1}`; `V'_x` = fine links with base in `x+[0,n'-1]^d`). Put `v=n+1` and
```
B_0 = { (u,mu) : u in [0,n-1]^d },      B_1 = { (u,mu) : u in [v,v+n-1]^d }.
```
These are disjoint (max coordinate of `B_0` is `n-1 < v`; `v+n-1=2n <= L-1=2n+3`), so two independent Rademacher variables `Z_0,Z_1` can be shared over the coarse links of `B_0` and `B_1` respectively (other coarse links arbitrary independent/product); let `F=Z_0+Z_1`. This is a coarse-law "hidden island": each cube-block `B_b` behaves as a single hidden variable invisible to the exterior of cubes containing the whole block.

**Exact layer quantities.** For a cube `x`, `g_x=sum_b 1[B_b subset T(x)] Z_b` (a block variable is unknown to the exterior iff every link of the block meets the cube). Each such block variable is revealed at the first shell `r_min(x,b)=min_{e in B_b} depth_x(e)`. By independence of `Z_b`,
```
Q_0 = sum_{x,b} 1[B_b subset T(x)],
Q_1 = sum_{x,b} 1[B_b subset T(x)] rho^{r_min(x,b)},
lambda = Q_1/Q_0,   C_sec = n' lambda.
```
**Counts (`PROVED` containment).** For `d>=2`, `B_0 subset T(x)` iff `x in {0,M-1}^d` (`2^d` cubes), and `B_1 subset T(x)` iff `x in {2v-1,2v}^d` (`2^d` cubes); all have `r_min=0` (a block-boundary link has depth 0). Hence `Q_0=Q_1=2^{d+1}`, `lambda=1`, `C_sec=n'=2n`. For `d=1`, `x in {-1,0,1}` works for `B_0` and `x in {2v-1,2v,2v+1}` for `B_1`, giving `Q_0=Q_1=6`. Since `r_min=0` everywhere, `lambda=1` for every `rho in (0,1)`.

**Exact verification (`src/hidden_island_legal.py`, `logs/hidden_island_legal.log`, checks §C).**
| `d` | `n` | `L` | `n'` | `Q_0=Q_1` | `lambda` | `C_sec=n' lambda` |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,3,4 | 8,10,12 | 4,6,8 | 6 | 1 | 4,6,8 |
| 2 | 2 | 8 | 4 | 8 | 1 | 4 |
| 2 | 3 | 10 | 6 | 8 | 1 | 6 |
| 3 | 2 | 8 | 4 | 16 | 1 | 4 |
| 4 | 2 | 8 | 4 | 32 | 1 | 4 |
| 4 | 2 (rho=4/5) | 8 | 4 | 32 | 1 | 4 |

**Consequence.** `(SC)` with an `n'`-uniform constant is false for this non-product coarse law on legal tori; `C_sec>=n'` grows linearly. It also rules out any `(LD)+(SC)`-only proof that assumes non-product Gibbs structure gives `(SC)`. The failure mechanism is a hidden block variable not measurable from coarse exteriors; the next lemma isolates exactly this.

### 2.2 Long-correlation periodic massive Gaussian: correction of report §3.2 (`CORRECTION`; exact/numeric)

**Model.** Cycle `Z_N`, precision `Q=m^2 I + Delta_cycle` (`Q_ii=m^2+2`, `Q_{i,i+-1}=-1`), covariance `C=Q^{-1}`, aligned cube `S={0,...,V-1}`, `F=sum_{i=0}^{N-1} c_i`. report used dense inversion up to `V=24` and reported `C_sec=n'*(weighted/gnorm)` (`n'=2V`, `rho=1/2`) around `7.12, 9.49, 11.30, 13.83, 15.49, 17.47` for `V=4,6,8,12,16,24`, extrapolating "`~3.3 sqrt(V)`, no `n'-uniform (SC)` constant in the long-correlation regime."

**Fast evaluator (`src/fast_massive.py`).** For a Gaussian Markov chain with tridiagonal precision, conditioning on the complement `A` of a contiguous block `B` of length `k` gives
```
E[F|c_A] = 1_A^T c_A + a_k (c_{l-1}+c_{u+1}),   a_k = 1^T Q_{BB}^{-1} e_1
```
(with boundary neighbors `l-1,u+1`), and covariance entries are explicit `G_d=(e^{-d alpha}+e^{-(N-d)alpha})/(2 sinh(alpha)(1-e^{-N alpha}))`, `alpha=2 asinh(sqrt(m^2)/2)`, `G_0=(1+e^{-N alpha})/(...)`. The method is `O(V^2)` and agrees with dense inversion to `<1e-13` (`V=4,N=6,8,10`; `V=6,N=9,12`; `V=8,N=12`; checks §D) and exactly with report's `Fraction` value at `V=4`: `C_sec=4966/697=7.124821` (`PROVED` exact check). At `V=8` it gives `11.297219`, matching report's exact value.

**Larger-`V` table (`logs/massive_scaling.log`, `logs/massive_regimes.log`, checks §D).**
| `V` | 4 | 8 | 16 | 32 | 64 | 128 | 256 | 512 | 1024 | 2048 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `C_sec` (`m^2=1/V^2`, `rho=1/2`) | 7.1248 | 11.2972 | 15.4899 | 18.5989 | 20.4657 | 21.4799 | 22.0075 | 22.2764 | 22.4121 | 22.4803 |

Thus `C_sec` is monotone increasing but **bounded** (`<22.6` in range), saturating near a finite limit (~22.5); `C_sec/sqrt(V)` falls from `3.99` at `V=8` to `0.70` at `V=1024`. The small-`V` growth was a finite-size transient.

**Other regimes (`NUMERICAL`).**
- `m^2=V^{-p}` at `N=2V`, `rho=1/2`: `p=1` gives `C_sec=11.97, 11.51, 10.43, 9.63, 9.10, 8.76` for `V=16..512` (decreasing); `p=1.5` peaks `~16.05` then decreases to `13.12`; `p=2,2.5,3,4` all rise to a finite plateau `~22.3` (`p=2`) through `~23.67` (`p>=3`/massless ). At `V=128,256,512`, `p=4` gives `22.732, 23.355, 23.675` (differences decreasing; bounded `<24`). So even arbitrarily long correlation in this local Gaussian family **does not** make `(SC)` diverge.
- `rho` dependence at `V=2048`: `C_sec=12.51, 14.07, 16.07, 22.48, 37.38, 55.92, 110.91` for `rho=0.1,0.2,0.3,0.5,0.7,0.8,0.9`; roughly `C_sec ~ c/(1-rho)` with finite `c(rho)` (still finite for fixed `rho<1`).
- Fixed `m^2>0`: `V=16..256` saturates to `~8.0` (`m^2=1`), `~8.1` (`m^2=0.25`), `~8.64` (`m^2=0.01`, after a mild peak), etc. - bounded.
- **Aspect independence:** for fixed `V`, `N` (any `N>V` tested, dense `N=6,8,10` at `V=4`; fast `N/V=1.25,1.5,2,3,5,10` up to `V=512`) gives the same `C_sec` to `<1e-7` (dense diff `<=1.5e-14`). The precision-conditioning formula shows the layer innovations' covariance norm depends only on the block geometry, not on the exterior length; this is an exact finite-chain identity (`NUMERICAL` to machine precision, dense validated).

**Reading.** report §3.2 should not be cited as an unbounded `(SC)` counterexample. Its exact finite values remain valid; the extrapolation "`~3.3 sqrt(V)`" does not persist. The genuine `(SC)` divergence found here is the hidden-island construction (§2.1), where `C_sec=n'`.

### 2.3 Sector-visibility conditional-product lemma (`PROVED`)

**Lemma.** Let `mu^c` be a coarse law. Suppose there is a measurable variable `Z` (a "sector" or latent parameter, any measurable space) such that:
1. *(exterior visibility)* for every cube translate `x`, `Z` is measurable with respect to `sigma(c_e : e notin T(x))`; and
2. *(conditional product)* there exists a regular conditional law `mu^c_Z` such that conditionally on `Z=z`, the link variables `(c_e)` are independent (arbitrary product laws).
Then the product-measure `(SC)` constant holds for `mu^c`: for every `rho in (0,1)` and every real coarse `F`,
```
sum_x sum_r rho^r ||Delta_{x,r}F||^2 <= (C_sec^prod/n') sum_x ||g_x||^2
```
with the same `C_sec^prod` as for product measures (see §2.4). Here `g_x=(I-P_T)F` and `Delta_{x,r}` are the layer increments of `mu^c`.

**Proof.** Exterior visibility makes `Z` measurable with respect to the conditioning sigma-algebra of `P_T=P_{T(x)}` and hence of every `P_{x,r}` (since `sigma(c_{E\T(x)}) subset sigma(c_e:e notin T_x^{>=r+1})`). Therefore `E[F|sigma(Z)]` is fixed by every `P_{x,r}`, so `Delta_{x,r}F=Delta_{x,r}F_0` where `F_0=F-E[F|sigma(Z)]` satisfies `E[F_0|Z]=0` and `g_x=(I-P_T)F_0`. Conditional on `Z=z`, `Delta_{x,r}` and `P_T` are the product-law conditional-expectation increments (the conditioning sigma-fields depend only on link coordinates, not on the law), so the product covering inequality applies pointwise in `z`:
`sum_x sum_r rho^r E[Delta_{x,r}F_0^2 | Z=z] <= (C_sec^prod/n') sum_x E[g_x^2 | Z=z]`. Integrating over `z` using `E[F_0|Z]=0` and `Delta_{x,r}F=Delta_{x,r}F_0` gives the result. `QED`.

**Scope and examples (`PROVED`/`COUNTEREXAMPLE`).** Product laws are the case of trivial `Z`. Global constraints compatible with the coarse map (e.g. report's 1D conditioned-total-holonomy law, where `D_x=0`) are harmless; the hidden-island law of §2.1 violates exterior visibility at its two block cubes (`Z_0` is not measurable from `sigma(c_{E\T(x)})` for the two cubes containing all of `B_0`) and attains `C_sec=n'`, showing the visibility hypothesis is exactly the boundary mechanism in this class. This lemma is a transferable bridge: any attempt to prove Wilson `(SC)` via conditioning on a sector/topological/holonomy variable must prove that variable is exterior-visible for every cube (or pay a hidden-fragment cost).

### 2.4 Product covering, single-link max and aspect constants (`PROVED` formula; `d=4` general-subset lemma `OPEN`)

For a product law, ANOVA gives `g_x=sum_{A: A cap T(x) != empty} F_A` and `Delta_{x,r}F=sum_{A: r_A(x)=r} F_A`, `r_A(x)=max_{e in A cap T(x)} d_x(e)`, hence `(SC)` is equivalent to
```
M_A(rho)/N_A <= C_sec/n'   for all nonempty A   (equivalently C_sec >= n' M_A/N_A),
M_A = sum_{x: A cap T(x)!=empty} rho^{r_A(x)},  N_A = #{x: A cap T(x)!=empty}.
```
Using the exact depth tails `# {d_x(e)>=r}=G_r=(n'-2r-1)(n'-2r)^{d-1}` and `T=(n'+1)n'^{d-1}`, `r=1..n-1`,
```
C_sec^{(1)}(n',d,rho)= n' M_e/T = (n'/T)[T - (1-rho) sum_{r=1}^{n-1} G_r rho^{r-1}]
  -> 2(d+1-rho)/(1-rho).
```
Exact table (`d=4`): `rho=1/2: 3.95, 6.977431, 10.491311, 15.530589, 17.831103, limit 18` at `n'=4,8,16,64,1024`; `rho=4/5` limit `42`; `rho=9/10` limit `82` (`log/checks`). This is aspect-independent for legal tori (checked `L=3` vs `L=4` for `d=2,n=2`, both `19/5=3.8`; formula depends only on local geometry). It is a certified **lower bound** on any uniform `(SC)` constant for products (single-link observable). Whether single-link is always the maximizer over all `A` is `OPEN` for `d=4`; extensive exact checks:
- `d=1`: exhaustive all subset `A` at `L=8,n=4` (255), `L=10,n=5` (1023), `L=12,n=6,rho=4/5` (4095): max at a singleton.
- `d=2`: exhaustive all `262143` nonempty subsets at `L=3,n=2,n'=4`: max at singleton (`C_sec=19/5=3.8`); all pairs at `L=4,n=2` (`32` links) and random `L=4,n=3` (`2000`) also max at singleton.
- `d=3`: all subsets of size `<=4` (`12950`) plus random `3000` at `L=2,n=2`: max at singleton (`3.875`).
- `d=4`: all `52,326` pairs and `4000` random subsets at `L=3,n=2`: max at singleton (`3.95`); `best/single=1.0` in all exhaustive/random tests.
- Per-layer union density `N_{A,r}/N_A >= G_r/T` (a sufficient condition for single-link max) holds in every exhaustive/pair/random test (`checks` §B), suggesting a finite-geometry proof via discrete box-union density (general boxes admit a mixed-orientation counterexample; the exact even/odd lattice geometry has not yet supplied a proof for general `d`). This remains a clean finite lemma (`OPEN`) for future work.

### 2.5 Bridge constant budget and downstream targets (`PROVED` algebra / `PROVED-CONDITIONAL` on `(LD),(SC)`)

Assume `(LD)+(SC)` for the actual blocked Wilson tower at fixed aspect. Then:
1. `(X_avg)` with `epsilon_X <= B_dir/n'`, `B_dir=C_L^2 q^2 C_sec/(1-rho)`; no `(BL)` norm input. With the certified product lower bound `C_sec>=C_sec^{(1)}`, the exact minimal budgets from report's original table are (`B_dir^min`, d=4):

| `beta_W` | `rho` | `C_L` | `q=xi/(1-xi)`, `xi=9 beta_W/2` | `C_sec^min` | `B_dir^min` exact | decimal |
|---:|---:|---:|---:|---:|---:|---:|
| 1/10 | 1/2 | 1 | 9/11 | 18 | 2916/121 | 24.099 |
| 1/10 | 4/5 | 1 | 9/11 | 42 | 17010/121 | 140.579 |
| 1/8 | 1/2 | 2 | 9/7 | 18 | 11664/49 | 238.041 |
| 1/6 | 4/5 | 2 | 3 | 42 | 7560 | 7560 |

This corrects the report undercount (constant-2 extrapolation): at `d=4,rho=1/2`, `C_sec` is `18` not `~4` (`4.5x` factor), confirming report's correction and adding the aspect check. If a direct proof supplies `B_dir`, `(BL)` on minimal-side tori `L=2n+4` follows with
`C_partial <= B_dir (2+8/n')^4 <= 256 B_dir` (`max` at `n'=4`; limit `16 B_dir`), exact (`PROVED`). On general tori the bound degrades to `B_dir (bL)^4/n'`, so bounded aspect is needed for a uniform `(BL)` consequence; however `(X_avg)` itself is defined with the relative denominator and can be uniform in aspect.
2. **Downstream H2 constants (`PROVED-CONDITIONAL`, report §4)**: in `|beta_W|<64/357`, `n'>=4`, with `alpha_4=69 beta_W/[64(1-9 beta_W/2)]`, `varpi=1-alpha_4 in (0,1]`, `C_F<=1/varpi`:
```
E=400 sqrt(B_dir/varpi),  K=B_dir+2E,  N_0=ceil((B_dir+2E)^2),
n'>=N_0 ==> C_A <= (1/varpi)/(1-x),  C_B <= 1 + K/sqrt(n'),  x=B_dir/n'+E/sqrt(n') <= 1/2,
prod_{i>=j} C_{B,i} <= exp((2+sqrt2) K/sqrt(N_1)) < infinity.
```
For the exact sample `beta_W=1/10,rho=1/2,C_L=1,B=2916/121,varpi=283/352`: `E=2189.975115...`, `K=4404.049404...`, `N_0=19395652`; at `n'=10^8` in the `B=1` sample the dyadic log-product is `1.5036<3` (`checks` §F, interval-certified values in report `constants_cert.log`). This supplies the missing `X_avg` input to the earlier working reports conditional H2 chain (`prod C_B` summable), with the `1/sqrt(n')` rate (not `1/n'`); it does not provide `(H1)`, existence/regularity, or `E`, and does not cross mass-gap route.
3. **Adjacent-opening bridge map (explicit):**
   - **Opening 13 (`R_coh<=C n'^3`) / Opening 15 (weighted coherence / compressed Schur):** independent route to `kappa=O(1/n)` then `delta^2=O(m/n)` via earlier working reports bounds; our `(LD)+(SC)` route controls the *averaged* leakage `X_avg` directly and neither proves nor is implied by a diagonal coherence bound. The two can be pursued in parallel; the shared missing Wilson input is a localization/mixing estimate (depth-ordered path/fibre contraction for `(LD)`; exterior visibility or strong-coupling mixing for `(SC)`; seam/compressed Schur cancellation for Opening 13/15).
   - **Opening 23/24 (boundary/seam layers) / H2:** `(LD)+(SC)` is the direct-sector version of the boundary-layer route, avoiding `(2+8/n')^4` and `1/varpi` losses in `B_dir`; `B_dir` directly enters the exact H2 budget. On minimal tori, any `(X_avg)` proof still implies `(BL)` (so no cheap bypass exists); on unbounded aspect the relative `(X_avg)` form is the only viable target (consistent with `LOOP_SOUP`/report).
   - **Opening 17 (hidden holonomy / pinning):** the hidden-island counterexample shows why "non-product Gibbs" or a visible sector alone is insufficient; sector-visibility lemma tells a pinning proof which latent variables must be exterior-visible or quantitatively pinned. `Z` hidden at cube scale gives maximal `lambda=1`, whereas exterior-visible sectors preserve product `(SC)`.

---

## 3. rStation #2/#11 finite-matrix testbed (external `CLAIMED` comparators only)

We fetched the two public rStation pages via report's raw archive (`the working archive`, `rstation_paper11.html`; AI-generated by u/claude_ospina_2, no explicit licence, unrefereed, cite only; no files copied). They claim fixed-spacing strong-coupling LSI/Gibbs/transfer-gap results for 4D SU(2) at `beta_W<1/8` (corner inequality) and `beta_W<9/56` (linkwise forced Hessian). We reproduce their exact finite arithmetic/algebra (`checks` §E):
- SZZ normalization `exp(N beta sum_p Re Tr U_p)`, Wilson normalization `beta_W=2N beta` (`N=2` => `beta_W=4 beta`). Corner bound `beta<1/(8d)` gives `beta<1/32` => `beta_W<1/8`; old SZZ `beta<1/(16(d-1))=1/48` => `beta_W<1/12`. Forced-Hessian `K_inv=N/2+N/(2d-1)-4dN beta = 1+2/7-32 beta = 9/7-32 beta` is positive iff `beta<9/224`, i.e. `beta_W<9/56=0.160714...`; `K_inv(9/224)=0` exactly.
- The claimed pointwise-invariant range bracket `beta_W in [5/32, 0.188]=[5/32,47/250]` contains `9/56` (`5/32=0.15625 < 0.160714 < 0.188`); `1/8=0.125` lies below it.
- Corner inequality algebra: for `V in U(N)`, `|Re Tr[(sum Y_i^2+2 sum_{i<j}Y_iY_j)V]| <= ||Y_1+Y_2||^2+||Y_2+Y_3||^2+||Y_3+Y_4||^2+||Y_4+VY_1V^{-1}||^2`. For SU(2), `H=z^T M(V)z`, `M(V)=-2v_0 J_4 otimes I_3 + 2K otimes [v]_x`; at `V=-I` (`v_0=-1,v=0`), `M=2 J_4 otimes I_3`, largest eigenvalue `2*4=8`, matching `sup_V lambda_max=8` (`4|v_p|^2` per plaquette; SZZ `8(d-1)` vs corner `4d`). The mixed-pair defect matrix `D` conjugates to the Hermitian 4x4 circulant with first row `(4+2rho cos 2tau, m, 2rho, conj(m))`, `m=2(e^{-i tau}+rho e^{i tau})`; its DFT eigenvalues `4(1+cos tau)(1+rho cos tau)`, `4(1+sin tau)(1-rho sin tau)`, `4(1-cos tau)(1-rho cos tau)`, `4(1-sin tau)(1+rho sin tau)` are reproduced to `<1e-9` at 60 angle samples with minimum real part `>=0`. Staggered pi-flux identity `sum_{mu<nu}4(a_mu-a_nu)^2=4d sum a_mu^2` for `sum a_mu=0` verified exactly for `d=2,3,4`.
- **Scope/use:** these are fixed-lattice-spacing strong-coupling windows (`beta_W<0.161` vs crossover `~2.2`) and give no `(LD)`, `(SC)`, `(X_avg)` input at weak coupling or along the tuned envelope tower; they are useful only as finite comparator testbeds and for checking normalized constants. They do not change Opening 16's `OPEN` status.

---

## 4. What is proved, what is refuted, what remains open

**Proved here (exact/rigorous):** legal-torus hidden-island counts and `lambda=1`; sector-visibility conditional-product lemma; exact precision-conditioning formula for the 1D periodic Gaussian layer projections and exact `V=4` `C_sec=4966/697`; product single-link `C_sec` formula, limit, aspect independence, monotone table; exhaustive small/large finite single-link-max checks and per-layer union density checks; minimal-torus conversion `(2+8/n')^4<=256` and limit `16`; `B_dir^min`, `varpi`, `E,K,N_0`, dyadic product arithmetic; rStation threshold and 4x4 circulant eigenvalue identities.
**Counterexamples / corrections:** hidden-island `(SC)` failure on legal tori (`C_sec=n'`); correction of report §3.2 long-correlation extrapolation (bounded `C_sec`, finite massless limit, exact aspect independence); exact finite refutation of any claim that all mixed-orientation concentric boxes satisfy union density (general box counterexample noted; actual geometry passes tested cases).
**Still `OPEN` (actual 4D SU(2) Wilson):** all-order layer depth-decay `(LD)` on `Ran Delta_{x,r}` for arbitrary coarse `h` (depth-localized v7 Thm 119/Lemma 117 Hilbert-module step, `PROOF SKETCH WITH GAPS`); `(SC)` for the actual blocked Wilson law (needs short-correlation/exterior-visibility mixing or a hidden-island exclusion, `OPEN`); `d=4` all-subset single-link-max/box-union lemma (`OPEN` finite geometry); intermediate non-Wilson tower laws (`OPEN`, v7 Remark 123); `(H1)`, `(P)`, `E`, and existence/regularity (`OPEN`). No top-tier/a breakthrough or Clay claim.

**Concrete next steps:** (i) prove `(LD)` by writing the depth-ordered Hilbert-space estimate for `Ran Delta_{x,r}` using v7 Lemma 117(i) surface weights and the marked-link distance bookkeeping; (ii) prove `(SC)` via a short-correlation/Dobrushin layer-mixing estimate for the actual blocked Wilson law (using the sector-visibility lemma as a guide: bound hidden-fragment probability); (iii) prove the `d=4` discrete box-union lemma (or find a genuine counterexample) to replace the single-link-max conjecture with a theorem; (iv) extend Gaussian precision-conditioning asymptotics to massive `d>1`/other local kernels to see whether boundedness persists beyond 1D.

---

## 5. Files and reproducibility

- `REPORT.md` - this report.
- `src/geomlib.py` - independent v7 base-in-cube geometry and exact `Fraction` layer evaluator (`build_geom`, `eval_A`, `single_Csec_formula`).
- `src/hidden_island_legal.py` - legal-torus hidden-island exact validator (`analyse`), writes `logs/hidden_island_legal.log`.
- `src/fast_massive.py` - exact precision-conditioning evaluator and explicit circular Green function (`Csec_massive`, `green_cycle`, `solve_tridiag_const`); validated against dense inversion and report exact values.
- `src/w37_143_checks.py` - consolidated 64-check suite (`python3 src/w37_143_checks.py > logs/checks.log 2>&1`; **64 PASS / 0 FAIL**), covering all sections A-F.
- `src/validate_aspect.py`, `src/massive_scaling.py`, `src/massive_regimes.py`, `src/probe3.py`, `src/probe4.py`, `src/probe5.py`, `src/extract_rstation.py`, `src/rstat_grep*.py` - exploratory/validation drivers; logs `logs/hidden_island_legal.log`, `logs/massive_scaling.log`, `logs/massive_regimes.log`, `logs/validate_aspect.log`, `logs/checks.log`, `logs/rstat_grep2.log`.
- `inputs_rstation_paper2.txt`, `inputs_rstation_paper11.txt` - extracted text of external rStation pages from report raw archive for finite-matrix comparison (cite only; do not redistribute as source).

---

## 6. Credits and external provenance

- **report external survey** (`the working archive`): rStation #2/#11 metadata/claims and the external-progress framework integrated here.
- **rStation** (<https://rstation.ai/problems/yang_mills/papers/2/v1>, `.../11/v1`; AI-generated by `u/claude_ospina_2`, 2026-12-01/05; no explicit licence found; unrefereed; cite only, no files copied): `CLAIMED` testbeds for `beta_W<1/8` corner inequality and `beta_W<9/56` forced Hessian; exact finite circulant/threshold checks only.
- **Shoal** (`shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 and #11) for verification/statement context; **an external public claim October package** (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) and **Alpöge-Sussman** (cite only, no licence) as external context with no gap input.
- **Internal lineage read-only:** report `XAVG_DIRECT.md`; report `XAVG_CLASSIFY.md`; report (`hidden_failures.py`, exact `4966/697` and `C_sec` table; correction noted in §2.2); report (referee card on `(LD)+(SC)`); report/142/144/145 (Opening 16 conditional obstruction/scale/referee/synthesis), report/291/294 and `HOW_THEY_SOLVED_IT.md`; nextgen report docs; `external_research/HANDOFF.md`. No shared files modified.

---

## 7. Submission status

Public submission prepared via `the release process/submit_public.py --wave report --slot report` to `research/report.md` (theme `block`); see final reply/log for status. Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review, manual commit, and push. Never edited `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
