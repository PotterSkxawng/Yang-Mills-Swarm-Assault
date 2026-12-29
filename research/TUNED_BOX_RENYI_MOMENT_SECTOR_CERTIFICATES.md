# Integrator card

- **Public title:** Finite-moment non-identifiability, a sharp sector-purity sandwich, and certified Renyi-order curves for the tuned-box multiplicity-gap criterion.
- **One-line public summary:** Exact rational Thue-Morse moment-matching pairs show that no fixed finite collection of Renyi power sums plus q_T and rank decides the tuned-box criterion, a sharp sector-purity sandwich and exact no-uniform-margin witness are certified, and directed-rounding interval computations on the exact 2D SU(2) post-AF and 0+1D single-plaquette boxes locate the purity/Renyi certificate crossovers strictly before the exact crossover.
- **Claims and labels:**
  1. `PROVED` (exact rational algebra): for every k >= 1 the Thue-Morse partition of {0,...,2^{k+1}-1} yields, after normalisation and a common strictly positive rational shift, two full-support rational probability vectors with identical power sums P_1,...,P_k (hence identical integer Renyi entropies H_2,...,H_k) but different maxima, hence different effective multiplicities M_eff. Scaling to a common leading weight b_1=q_T produces positive transfer spectra with identical q_T and identical P_1,...,P_k, support bound 2^{k+1}, and opposite tuned-box status `B°`. Explicit certified pairs are given for k=2,3,4 (support bounds 8,16,32).
  2. `PROVED` (Newton identities): if the number of positive excited weights is at most R, then power sums P_1,...,P_R determine the multiset of weights and hence M_eff and `B°` exactly. Together with claim 1 this isolates the exact information boundary: finite moment data of order k cannot universally decide the criterion for support > k, while order R always suffices at support <= R.
  3. `PROVED` (exact spectral algebra): sector-purity sandwich. Decomposing the excited transfer spectrum into sectors e with leading excited weights b_{1,e} and sector purities R_{2,e}, one has exactly
     `sum_e b_{1,e} sqrt(R_{2,e}) <= theta <= sum_e b_{1,e} R_{2,e}`.
     The upper bound is attained with equality by equal weights within each sector; the lower bound is sharp (one weight per sector, or in the many-state limit). In q_T form, `delta sum_e sqrt(R_{2,e}) e^{-(q_{T,e}-a_*)} <= theta <= delta sum_e R_{2,e} e^{-(q_{T,e}-a_*)}`.
  4. `PROVED` + exact rational `COUNTEREXAMPLE` (no uniform margin): for every m>0 there are finitely many sectors, each with sector edge gap q_{T,e} >= a_*+m and bounded per-sector purity, whose total excited trace exceeds delta. Explicit certified witness: 4 sectors, each with two equal excited weights 1/62500, has q_T = log 62500 > a_*+2 in every sector yet theta = 8/62500 > delta. Hence no uniform fixed-margin criterion can hold without a uniform bound on sector/multiplicity count; the exact sufficient condition is the sector budget `sum_e R_{2,e} e^{-(q_{T,e}-a_*)} <= 1`.
  5. `PROVED` (certified outward-rounded interval computation, 2D SU(2) post-AF tuned boxes at x=a_*): exact-criterion margin `d_B-a_*` is positive at N=2237 and negative at N=2238 under a corrected rigorous Bessel tail majorant, reproducing the exact sign flip. The Renyi/purity certificate `q_T - H_alpha >= a_*` crosses strictly earlier: certified adjacent sign flips alpha=2 at N=1581/1582, alpha=3 at N=1826/1827, alpha=5 at N=2001/2002. At N=1582, 1827, 2002 the exact criterion is certified to PASS while the corresponding Renyi alpha certificate is certified to FAIL. All small-N direct and asymptotic enclosures overlap at N=6,8.
  6. `PROVED` (certified interval computation, 0+1D single-plaquette box): at t=6.92, beta=200 both the exact criterion and Renyi alpha=2,3,5 certificates are certified to PASS; at beta=400 all are certified to FAIL; M_eff is certified in (4, 4.0001).
  7. `PROVED` (exact rational PSD/Sylvester/Sturm): the k=2 moment-witness diagonal transfer operator (vacuum plus 8 strictly positive excited weights) is PSD and I-T is PSD by exact principal minors, with exact characteristic polynomial and Sturm count 6 distinct real roots (vacuum 1 plus 5 distinct excited values; some shifted coordinates coincide at the common shift c). Newton polynomials for rational spectra of support 3 and 4 are reconstructed exactly and certified by Sturm to have 3 and 4 positive roots in (0,1); the degree-2 Newton polynomial built from the k=2 witness data does not vanish on the 8-atom spectrum.
  8. `PROVED` (audit + corruption suite): the inherited tail ratio base `beta/(beta+2(M+3))` used in the prior tuned-box interval engine is not an upper bound on `r_{m+1}/r_m` (at beta=100, m=10 the actual ratio interval lies in [0.89107994, 0.89107994], above 0.79365079); the valid Amos-derived bound `beta/(beta+nu)` is certified and used in every new computation here. All prior reported signs check out under the corrected bound. Main check run: 56 PASS / 0 FAIL; corruption suite: 25/25 injected mutations rejected, 0 escapes.
- **Scope:** exact finite-dimensional rational/spectral algebra, outward-rounded interval arithmetic on the exact 2D SU(2) Wilson post-asymptotic-freedom box and the 0+1D single-plaquette Wilson convolution box, and abstract positive-transfer spectra/sectors. **Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, `(P)_s`, Smith `E`, and the mass gap remain `OPEN`; no benchmark, testbed, or abstract-spectrum result is upgraded to a 4D Wilson theorem.**
- **Constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=log(1/delta)=9.010852311502157306090797...`; corrected ratio bound `I_{n+1}/I_n < beta/(n+sqrt(n^2+beta^2)) <= beta/(beta+n)`; 2D exact crossover `N=2237` PASS / `2238` FAIL; Renyi-2 crossover `1581/1582`; Renyi-3 `1826/1827`; Renyi-5 `2001/2002`; 0+1D `t=6.92`: beta=200 PASS / beta=400 FAIL; 4-sector witness `theta=8/62500`, `q_T>a_*+2`; moment witnesses k=2,3,4 with support 8,16,32.
- **Files:** `REPORT.md` (this report), `w51_checks.py` and `w51_checks.log` (56 PASS / 0 FAIL), `corruption_tests.py` and `corruption.log` (25 PASS / 0 FAIL), `moment_core.py` (exact rational Thue-Morse/Newton machinery), `sector_core.py` (exact sector-purity sandwich), `w51box.py` (corrected-tail certified interval Renyi engine), inherited read-only engines `certlib.py`, `psd_sturm.py`, `asym2d.py` credited below. Pure Python 3 standard library, deterministic, no network.
- **Opening exploited:** the certified outward-rounded tuned-box engine, exact spectral-purity feasible region and rational opposite-status witnesses, the Renyi-order duality and quantifier obstruction for fixed finite orders, the sharp sector-resolved convex certificate, and the two-sided Wilson compression/PSD/Sturm toolkit of the prior wave.
- **Ledger item moved:** `C01-L6` (Renyi/purity sandwiches, multiplicity/sector-resolved certificates, no uniform margin criterion) gains a sharp finite-moment non-identifiability theorem with exact rational witnesses and an exact order-R sufficiency boundary, a sharp sector-purity sandwich with exact no-uniform-margin witness and sector-budget criterion; `C01-L2` gains certified interval Renyi/order curves on the exact 2D SU(2) post-AF and 0+1D tuned boxes showing quantitatively that purity/Renyi-2/3/5 certificates fail well inside the exact PASS region, plus a corrected valid Bessel tail majorant. Actual-Wilson C01-L2 remains `OPEN`.

---

# Finite-moment non-identifiability, sector-purity sandwich, and certified Renyi curves

## 1. Setup and exact tuned-box dictionary

For a positive normalized transfer spectrum `1=r_0 >= r_1 >= ...` and box time `T`, put `b_j=r_j^T`, `S=theta_T=sum_{j>=1} b_j`, `b_1=max_j b_j`, `q_T=-log b_1`, `M_eff=S/b_1`, `p_j=b_j/S`, `d_B=-log S=q_T-log M_eff`, and `delta=e^c-1`, `a_*=log(1/delta)`. The exact finite-box equivalence is

```
X_T=log(1+S) <= c=1/8192   <=>   S <= delta   <=>   d_B=q_T-log M_eff >= a_*.
```

The purity invariant of the normalized excited distribution is `R_2=1/sum_j p_j^2=S^2/sum_j b_j^2`, and the sector-resolved version uses `R_{2,e}` per sector. For `alpha>1`, `H_alpha(p)=(1/(1-alpha)) log(sum_j p_j^alpha)` and the Renyi-order certificate is `q_T - H_alpha(p) >= a_*`; it is equivalent to `d_B >= a_* + (1/(alpha-1)) log(M_eff/A_alpha)` with `A_alpha=sum_j (b_j/b_1)^alpha`, so every finite order is strictly lossy relative to `d_B`.

## 2. Finite-moment non-identifiability theorem (`PROVED`)

**Theorem 2.1 (Thue-Morse moment pairs).** Fix an integer `k>=1`, put `N=2^{k+1}`, and partition `{0,...,N-1}` by parity of binary digit sum: `A={n: popcount(n) even}`, `B={n: popcount(n) odd}`. Then:

1. `sum_{n in A} n^j = sum_{n in B} n^j` for every `j=0,1,...,k` (Prouhet-Thue-Morse).
2. After normalising `S_0=sum_{n in A} n = sum_{n in B} n`, choosing any rational `c>0`, and setting `p^A_n=(x^A_n+c)/(1+Nc)`, `p^B_n=(x^B_n+c)/(1+Nc)` where `x^A_n=n/S_0` for `n in A` and 0 otherwise (similarly `x^B`), both `p^A,p^B` are strictly positive rational probability vectors on all `N` coordinates with identical power sums `P_j=sum_i p_i^j` for `j=1,...,k`, hence identical integer Renyi entropies `H_2,...,H_k`, but different maxima:
   `max_n p^A_n != max_n p^B_n` because before shifting the maxima are `(N-1)/S_0` and `(N-2)/S_0` in some order, and the common affine rescaling preserves their inequality.
3. Consequently `M_A=1/max p^A != M_B=1/max p^B`. Choosing a common rational leading weight `b_1` with `delta/M_high < b_1 < delta/M_low` (where `M_low=min(M_A,M_B)`, `M_high=max(...)`) and excited weights `b^A_j=b_1 p^A_j/max p^A` (similarly B), the two positive rational transfer spectra have identical `q_T=-log b_1` and identical `P_1,...,P_k`, support bound `N`, and opposite certified `B°` status: one has `S=b_1 M_low<delta`, the other `S=b_1 M_high>delta`.

*Proof.* Part 1 is the standard Thue-Morse generating-function identity `prod_{j=0}^{k}(1-z^{2^j}) = sum_{n=0}^{N-1} (-1)^{popcount(n)} z^n`, which has a zero of order `k+1` at `z=1`; applying `(z d/dz)^j` at `z=1` gives equality of the `j`-th power sums for `j<=k`. Part 2 is the binomial shift identity `sum_i (x_i+c)^j = sum_{l=0}^j binom(j,l) c^{j-l} P_l(x)` combined with equality of `P_l` for `l=0,...,k` (including `P_0=N` on the common N-coordinate vector) and the common denominator `(1+Nc)^j`. Part 3 is immediate from `S=b_1 M_eff` and the exact delta bracket. QED.

**Certified instances (`w51_checks.py` §2).** For `k=2` (`N=8`, sum 14, shift `c=1/(100*8*14)`): `M_pass=11208/4801=2.001071...`, `M_fail=3736/1867=2.334514...`, common `b_1=6.100536847e-05`, total traces `S_pass=1.220760882e-04 < delta_lo` and `S_fail=1.424178650e-04 > delta_hi`, with identical `P_1,P_2`. For `k=3` (`N=16`, sum 60): `M_pass=96016/24001=4.000500...`, `M_fail=96016/22401=4.286237...`, common `b_1=3.051478441e-05`, `S_pass=1.220743944e-04`, `S_fail=1.307936048e-04`, identical `P_1,P_2,P_3` (identical `H_2,H_3`). For `k=4` (`N=32`, sum 248): `M_pass=793632/96001=8.000242...`, `M_fail=264544/33067=8.266914...`, common `b_1=1.525925474e-05`, `S_pass=1.220777296e-04`, `S_fail=1.261469449e-04`, identical `P_1,...,P_4`. Every equality and inequality is exact `Fraction` arithmetic; opposite status is certified against the exact rational brackets of `delta`.

**Theorem 2.2 (Newton sufficiency at order R, `PROVED`).** If the excited distribution has at most `R` positive atoms, then `P_1,...,P_R` determine the multiset of atoms via Newton's identities `m e_m = sum_{i=1}^m (-1)^{i-1} e_{m-i} P_i`, hence determine the polynomial `prod_i (t-p_i)`, its largest root `p_max`, and `M_eff=1/p_max`. Therefore the tuned-box criterion is a function of `(q_T,P_1,...,P_R,R)` whenever the active support is at most `R`.

Theorem 2.1 shows order `R` cannot be lowered uniformly: for every `k`, the Thue-Morse pair with `N=2^{k+1}>k` has identical `P_1,...,P_k` and opposite status. For `k=2`, the degree-2 Newton polynomial reconstructed from `P_1,P_2` has zero roots in `(0,1)` and does not vanish on the 8-atom witness spectrum.

## 3. Sector-purity sandwich and no uniform margin (`PROVED`)

**Theorem 3.1 (sector-purity sandwich).** Let the excited transfer spectrum split into sectors `e` with positive weights `b_{e,j}`, leading weights `b_{1,e}=max_j b_{e,j}`, sector traces `theta_e=sum_j b_{e,j}`, sector effective multiplicities `M_e=theta_e/b_{1,e}`, and sector purities `R_{2,e}=theta_e^2/sum_j b_{e,j}^2`. Then `sqrt(R_{2,e}) <= M_e <= R_{2,e}`, and summing over sectors gives exactly

```
sum_e b_{1,e} sqrt(R_{2,e}) <= theta <= sum_e b_{1,e} R_{2,e}.
```

*Proof.* For `y_j=b_{e,j}/b_{1,e} in (0,1]` with `max y_j=1`, `R_2=M_e^2/A_2` with `A_2=sum y_j^2`. Since `y_j^2<=y_j`, `A_2<=M_e`, so `R_2>=M_e`. Since `y_j<=1`, `A_2=sum y_j^2<=sum y_j=M_e<=M_e^2` (as `M_e>=1`), so `R_2=M_e^2/A_2<=M_e^2`, i.e. `M_e>=sqrt(R_2)`. Multiplying by `b_{1,e}>0` and summing yields the display. The upper inequality is attained with equality whenever all active `y_j=1` in every sector (equal excited weights within each sector). The lower inequality is attained exactly when each sector has a single excited state (`R_2=M_e=1`). QED.

In terms of sector edge exponents `q_{T,e}=-T log r_{1,e}` and `g_e=q_{T,e}-a_*`, `b_{1,e}=delta e^{-g_e}`, so the exact pass certificate is `sum_e R_{2,e} e^{-g_e} <= 1` and the exact fail certificate is `sum_e sqrt(R_{2,e}) e^{-g_e} > 1`.

**Theorem 3.2 (no uniform margin; `PROVED`, exact rational `COUNTEREXAMPLE`).** For every `m>0` there exist finitely many sectors, each with sector edge gap `q_{T,e} >= a_*+m` and per-sector multiplicity uniform (`M_e=2`, `R_{2,e}=2`), such that `theta>delta`. Indeed take `S` sectors, each with two equal excited weights `b_e=e^{-(a_*+m)}`. Then each sector has `q_{T,e}=a_*+m`, `R_{2,e}=2`, and `theta=2S e^{-(a_*+m)}=2S delta e^{-m}>delta` whenever `S>e^m/2`. Hence no uniform fixed-margin criterion can decide `B°` without a uniform bound on the number of sectors or on `sum_e R_{2,e}`; the sharp sufficient edge-margin form is `m >= log(sum_e R_{2,e})`.

**Exact rational witnesses (`w51_checks.py` §4).**
- Upper-bound sharpness and entry: two sectors with two equal weights `b=1/100000` each have `theta=4e-5<delta`, equal to the upper bound `sum R_2 b`. Four sectors with two equal weights `1/62500` each have `theta=8/62500=1.28e-4>delta_hi`; each sector has `q_T=log 62500 > a_*+2` (certified by exact Fraction logarithm brackets, `q_lo ~ 11.042921836 > 11.010852312`), and `theta` equals the upper bound exactly; `8>e^2` is certified.
- Multi-sector purity no-decision pair: two sectors with common leading weight `b=1/30720` and purity `R_2=2` each. The passing sector distribution `(2/3,1/6,1/6)` has `M=3/2`, the failing distribution `(1/2,1/2)` has `M=2`. Total traces are `3/30720=9.7656e-5<delta_lo` (pass) and `4/30720=1.3021e-4>delta_hi` (fail). The sector sandwich gives `9.2071e-5 < delta < 1.3021e-4`, so the same sector data `(b_{1,e},R_{2,e},q_e)` straddle the boundary.
- The inherited single-sector bandwidth check `log(M_max/M_min)=log(4/3)=0.287682 > m_*=0.228473` at `(R=3,R_2=2)` is re-certified.

## 4. Certified Renyi-order curves on the exact 2D SU(2) tuned boxes

**Box and engine.** At `x=a_*`, `s=3`, `T=Ns`, `P=2T^2`, `beta=3T^2/x`, the 2D SU(2) Wilson transfer eigenvalues are `r_m(beta)^P` with `r_m=I_{m+1}(beta)/I_1(beta)` of multiplicity one. We compute certified outward-rounded Decimal intervals for `q_T=-P log r_1`, `M_eff=1+sum_{m>=2} y_m` with `y_m=(r_m/r_1)^P`, `A_alpha=1+sum_{m>=2} y_m^alpha`, and both the exact margin `d_B-a_*` and the Renyi margins `q_T-H_alpha-a_*`. Small `N<=4` use exact positive Bessel series; `N>=6` (`beta>=100`) use the rigorous high-beta Bessel integral expansion of the inherited `asym2d.py`. Direct and asymptotic exact-margin intervals overlap at `N=6,8`.

**Corrected tail majorant (erratum to inherited interval engine).** The inherited tuned-box engines used `rho=beta/(beta+2(M+3))` as an upper bound for the Bessel ratio `r_{m+1}/r_m`. This is not an upper bound: at `beta=100, m=10`, certified enclosures give `I_{12}/I_{11} in [0.89107994, 0.89107994]`, strictly above `100/(100+26)=0.79365079`. We use instead the valid Amos bound `I_{n+1}(beta)/I_n(beta) < beta/(n+sqrt(n^2+beta^2)) <= beta/(beta+n)` (certified at five `(beta,nu)` pairs). Re-running all reported 2D signs with this valid bound reproduces the `N=2237` PASS / `N=2238` FAIL crossover and the small-`N` positive margins; the omitted tail terms are far below every margin.

**Certified table (margins `q_T-H_alpha-a_*`; alpha=2,3,5).**

| N | exact margin | alpha=2 | alpha=3 | alpha=5 |
|---:|---:|---:|---:|---:|
| 1 | +1.185534e+00 | +1.185534e+00 | +1.185534e+00 | +1.185534e+00 |
| 4 | +9.443317e-02 | +9.443292e-02 | +9.443304e-02 | +9.443311e-02 |
| 32 | +1.468198e-03 | +1.467899e-03 | +1.468049e-03 | +1.468123e-03 |
| 1000 | +1.203201e-06 | +9.027831e-07 | +1.052992e-06 | +1.128097e-06 |
| 1581 | +3.011347e-07 | +7.159916e-10 | +1.509253e-07 | +2.260300e-07 |
| 1582 | +3.003744e-07 | -4.426626e-11 | +1.501650e-07 | +2.252697e-07 |
| 1826 | +1.505395e-07 | -1.498793e-07 | +3.300535e-10 | +7.543477e-08 |
| 1827 | +1.500460e-07 | -1.503728e-07 | -1.634717e-10 | +7.494125e-08 |
| 2001 | +7.511038e-08 | -2.253084e-07 | -7.509908e-08 | +5.648525e-12 |
| 2002 | +7.473532e-08 | -2.256835e-07 | -7.547414e-08 | -3.694122e-10 |
| 2237 | +5.444381e-11 | -3.003644e-07 | -1.501550e-07 | -7.505029e-08 |
| 2238 | -2.140159e-10 | -3.006329e-07 | -1.504235e-07 | -7.531875e-08 |

All entries are certified intervals whose signs are strict; the table prints interval midpoints. Consecutive certified sign flips: exact criterion at `N=2237/2238`, Renyi alpha=2 at `N=1581/1582`, alpha=3 at `N=1826/1827`, alpha=5 at `N=2001/2002`. In particular, at `N=1582,1827,2002` the exact criterion is certified to PASS while the corresponding Renyi certificate is certified to FAIL: finite-order purity/Renyi data are not merely lossy at the boundary, they can be non-conclusive on a wide certified block of exact-PASS boxes. As a diagnostic check of the order-selection bound, at `N=1581` the certified margin `eta` and `M_eff` give `alpha_suff=1+log(M_eff)/eta <= 1.997623 < 2`, consistent with alpha=2 passing there. The table is a certified statement about the exact 2D SU(2) Wilson benchmark, not 4D Wilson.

## 5. Certified Renyi curves on the 0+1D single-plaquette tuned box

For the 0+1D single-plaquette Wilson convolution box (eigenvalues `r_m^T` with multiplicity `(m+1)^2`, `T=t beta`), the corrected-tail engine certifies at `t=6.92`:

| beta | exact margin | alpha=2 | alpha=3 | alpha=5 | M_eff |
|---:|---:|---:|---:|---:|---:|
| 200 | +8.835204e-03 | +8.835138e-03 | +8.835171e-03 | +8.835188e-03 | 4.000000264 |
| 400 | -4.163692e-03 | -4.163760e-03 | -4.163726e-03 | -4.163709e-03 | 4.000000270 |

All signs are certified strictly positive at beta=200 and strictly negative at beta=400, and `M_eff in (4,4.0001)`. Here the four leading equal weights in shell `m=1` make the finite-order loss tiny (`~6.6e-8`), in contrast to the 2D box where the leading shell is simple and the loss is comparable to the exact margin.

## 6. Exact PSD/Sylvester/Sturm certificates

- The k=2 moment witness diagonal transfer operator `T=diag(1, b_1,...,b_8)` (vacuum plus 8 strictly positive excited weights) is PSD and `I-T` is PSD by exact rational diagonal principal-minor checks; its characteristic polynomial factors exactly by construction and Sturm's theorem counts 6 distinct real roots (vacuum 1 and 5 distinct excited values in `(0,1)`; some shifted coordinates coincide at the common shift value `c`), verified exactly with Fractions.
- Newton reconstruction: for rational spectra `(1/2,1/3,1/6)` (support 3) and `(1/2,1/4,3/20,1/10)` (support 4), Newton identities reproduce the elementary symmetric functions exactly, the reconstructed polynomial equals the exact characteristic polynomial, vanishes at every atom, and Sturm counts 3 and 4 roots in `(0,1)`.
- The inherited two-sided compression control `K=[[4/5,2/5],[2/5,1/5]]` passes exact PSD and `I-K` PSD via all principal minors.
- For the k=2 moment witness, the degree-2 Newton polynomial built from `P_1,P_2` has 0 positive roots in `(0,1)` and vanishes on none of the 8 atoms, certifying that two moments do not encode an 8-atom spectrum.

## 7. Corruption tests

`corruption_tests.py` runs 25 clean/corrupt pairs and rejects every injected mutation (`corruption.log`: `TESTS=25 PASS=25 FAIL=0 ALL_PASS=True`). Covered mutations: shifted delta endpoint, stale 12-digit `a_*`, swapped delta bounds; unnormalised perturbed, renormalised moment-breaking, swapped equal-max, wrong-scale `b_1`, and wrong-order moment pairs; unnormalised and over-support Newton data and a Sturm polynomial with a root outside `(0,1)`; sector-sandwich theta above upper bound, negative sector weight, inflated `R_2`, weaker uniform margin and too-large `b`; 2D pass box with corrupted negative exact or Renyi-2 margin; exact-pass/Renyi-fail box with flipped Renyi sign; 2D fail box with corrupted positive exact margin; 0+1D pass box with corrupted negative margin; PSD negative minor, asymmetric perturbation and `I-K` eigenvalue above 1; Sturm count mismatch. Every verifier recomputes conditions from exact Fractions or interval endpoints and trusts no stored label.

## 8. Reproducibility

```
python3 w51_checks.py        # 56 PASS / 0 FAIL; log in w51_checks.log; exit 0
python3 corruption_tests.py  # 25 PASS / 0 FAIL; log in corruption.log; exit 0
```

Pure Python 3 standard library (`fractions`, `decimal`, `math`, `itertools`), deterministic, no file reads, no network. Inherited read-only engines: `certlib.py`, `psd_sturm.py` from `the working archive/earlier report/` and `asym2d.py` from `the working archive/earlier report/` (same author chain; pure stdlib), used with the corrected tail majorant implemented in `w51box.py`. All printed decimal values are diagnostics; every sign certificate is strict interval or exact rational.

## 9. Scope verdict and ledger change

`C01-L6` is moved from abstract finite-order Renyi/purity identities to a sharp finite-moment information boundary: exact Thue-Morse rational pairs defeat every fixed finite power-sum/Renyi dataset (support bound `2^{k+1}`), Newton order `R` is sufficient for support `<=R`, the sector-purity sandwich is exact and sharp, and a concrete rational 4-sector witness defeats any uniform fixed-margin criterion without a sector-count bound. `C01-L2` gains certified Renyi-order curves on the exact 2D SU(2) post-AF and 0+1D tuned boxes showing the alpha=2,3,5 certificates fail strictly earlier than the exact criterion, together with a corrected valid Bessel tail majorant. Actual 4D SU(2) Wilson `(B_tun)/(B°)`, `q_T-log M_eff >= a_*` along a principal/post-AF sequence, `(P)_s`, Smith `E`, and the mass gap remain **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
