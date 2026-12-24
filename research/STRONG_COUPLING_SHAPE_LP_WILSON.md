# Strong-coupling application of shape-resolved LP thresholds to actual finite Wilson boxes

## Integrator card

- **Exact claims / labels:** (1) `PROVED` (actual finite 4D SU(2) Wilson, strong-coupling beta -> 0, any fixed rectangular spatial torus `L1 x L2 x L3` and fixed integer time depth `T >= 1`): the leading centre-sector data are governed by shortest homology cycles of length `sum_i L_i e_i`, giving exact rational limiting defect vectors by shape class (cubic S3; rectangular S2 with unique-short vs equal-short subshapes; generic all-distinct). (2) `PROVED`/exact-rational: application of the complete shape-resolved LP frontier (uniform `K_S` and multi-defect `tau_S(d)` from the 64-vertex fractional Fano cover catalogue) to those actual-Wilson strong-coupling vectors yields exact attainment ratios `R = lim p_flux/max_{k in S} d_k`, multi-defect efficiencies `eta = lim tau_S(d)/p_flux`, and exact slack/ceiling constants for every shape package and all 127 subsets. (3) `PROVED` sharpness/ceiling consequences: the cubic axial package (`K=3/2`) is asymptotically attained by actual finite cubic Wilson boxes (`R=3/2`, so no smaller constant replaces `3/2`); all other cubic uniform packages are strictly slack with exact ceilings (`3/4, 1/2, 1/2, 1/2`); S2 has no asymptotic attainment of `K=3/2` (max `R=1`, attained only by the `K=1` packages `O2+O3` / `O1+O2+O3` in the equal-short subshape, and never by `K=3/2`); generic boxes have `R=1/2` for every spanning subset (all uniformly slack, minimum factor `7/4` at all seven). (4) `ERRATUM`: the unfinished strong-coupling check log that applied the cubic formula `R=3/(2 max wt(k))` to S2 boxes is wrong for actual S2 boxes; exact witnesses are recorded below. (5) `NUMERICAL` (optional inherited small-beta `(1,1,1)` spectra): `p_flux/d_axial` rises to `1.463618` at `beta=0.05`, consistent with the `3/2` limit. Actual principal-box uniform-in-`N` dynamics remain `OPEN`.
- **Scope:** finite-N actual 4D SU(2) Wilson boxes in the strong-coupling limit `beta -> 0` at fixed finite spatial torus and fixed time depth; exact finite-N algebra and LP certificates. No continuum, no principal-box `beta_N -> infinity`, no mass-gap claim; no toy/finite-group result is presented as actual Wilson.
- **Constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765...e-4`; `L=log(1/delta)=9.010852311502157...`; threshold ladder `r_min < r_c < r_all < r13 < r23 < r1c < 1` with `r_min=(1-delta)/(1+delta)=0.999755874275555`, `r_1c=(3+delta)/(3(1+delta))=0.999918624759`, `r_23=(5+delta)/(5(1+delta))=0.999902349710`, `r_13=1/(1+delta)=0.999877937138`, `r_all=(7-delta)/(7(1+delta))=0.999860499586`. Strong-coupling ceiling constants: cubic uniform `R=(3/2,3/4,1/2,1/2,1/2)` for class packages `K1, K1+K2, K1+K3, K2+K3, all7`; S2 equal-short max `R=1`; generic all spanning `R=1/2`; exact efficiency distributions below.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=45 FAIL=0`, pure Python 3 stdlib, deterministic, self-contained; optional inherited small-beta CSV read-only). No seed-code import.
- **One-line public summary:** Exact strong-coupling asymptotics of actual finite SU(2) Wilson boxes turn the sharp shape-resolved LP thresholds into a complete shape-by-shape attainment/ceiling table: cubic one-axial `K=3/2` is asymptotically sharp, S2 and generic packages are strictly slack with exact rational ceilings, and a cubic-to-S2 formula in an unfinished log is corrected.
- **Opening exploited -> result -> ledger change:** inherited shape-resolved Walsh/LP algebra and the 64-vertex fractional Fano cover frontier (`K_S` and `tau_S`) plus the actual Wilson transfer-operator Bessel asymptotics -> derive the exact strong-coupling shape-resolved leading defect vectors and apply both the uniform and multi-defect LP frontiers to them, obtaining exact rational attainment/slack/ceiling theorems and an erratum -> ledger item C04-L3 moves from "finite-N LP tables proved, actual finite-box application OPEN" to "sharp shape-resolved LP thresholds applied to actual finite Wilson boxes in the strong-coupling regime with exact shape-specific sharpness/ceiling classification; principal-box dynamics remains OPEN".

---

## 1. Strong-coupling leading theorem for actual finite Wilson boxes

Let the spatial torus have `L_i` links (vertices) in direction `i`, `i=1,2,3`, and let `T >= 1` be the integer time depth. The actual 4D SU(2) Wilson transfer operator is the positive, centre-covariant operator `T_beta = D_beta^{1/2} K_beta D_beta^{1/2}`; on a `(1,1,1)` spatial torus the link-link diagonal eigenvalues are `prod_i c_{n_i}(beta)` with `c_n(beta)=2 I_{n+1}(beta)/beta ~ (beta/2)^n/(n+1)!`, and the centre sector is `e=(n_1 mod 2,n_2 mod 2,n_3 mod 2)`. On a general rectangular torus the centre flux `e in Z_2^3` is the homology class of the mod-2 support of odd link representation labels.

**Theorem 1 (strong-coupling leading sectors, `PROVED`).** Fix a finite rectangular spatial torus `(L_1,L_2,L_3)` and integer `T >= 1`. As `beta -> 0+`, for every `e in Z_2^3` the sector trace satisfies
`Z_e(beta) / Z_0(beta) = C_e(beta) * (c_1(beta)/c_0(beta))^{T * sum_i L_i e_i}` up to higher-order relative terms, with `C_e>0` and `C_e=C_{e'}` whenever a shape symmetry maps `e` to `e'`. Consequently the leading nonzero flux sectors are exactly the nonempty `e` minimizing the electric length `ell(e)=sum_i L_i e_i`, with equal weights on each shape-symmetry orbit of minimizers.

*Proof.* Expand the finite-lattice Wilson weight in SU(2) characters; absolute convergence for small `beta` gives a power series in `beta` with nonnegative rational coefficients. In sector `e`, the mod-2 support of odd representation labels is an Eulerian subgraph of the spatial torus graph whose `Z_2` homology class is `e` (the centre fusion rule at every vertex conserves parity). Every Eulerian subgraph of homology `e` has at least `sum_i L_i e_i` edges (each dual cut in direction `i` must be crossed an odd number of times when `e_i=1`, and each graph edge contributes to one direction). This lower bound is attained by the union of straight cycles of length `L_i` for each `e_i=1`, with representation label `n=1` on each loop link and `0` elsewhere, so the minimum total label cost is exactly `sum_i L_i e_i`. For time depth `T`, the leading eigenvalue in sector `e` scales as `beta^{ell(e)}`, so its `T`-th power scales as `beta^{T ell(e)}`; positivity and shape symmetry give the stated positive equal coefficients. The same statement follows from the operator bounds on `T_beta` used for the `(1,1,1)` tail theorem. Square.

Exact combinatorial verification in `checks.py` S3 enumerates the entire GF(2) cycle space of six small tori `(1,1,1),(2,1,1),(1,2,2),(2,1,2),(1,2,3),(2,2,2)` and confirms `min_edges(e)=L_1 e_1+L_2 e_2+L_3 e_3` for all eight sectors. S4 verifies the `(1,1,1)` parity minimal cost equals Hamming weight and the Bessel ratio `c_1/c_0 ~ beta/4` on a beta grid.

### 1.1 Shape classes and exact leading defect vectors

Normalize the total nonzero flux probability to `p_flux=1` (all `d_k` and `p_flux` are homogeneous, so ratios are unchanged). Let `d_k=2 sum_{e:k.e=1} p_e`. The minimizing sectors and resulting defect vectors are:

| shape class | side ordering | leading nonzero sectors | `p_e` on minimizers | exact `d_k` (as multiples of `p_flux`) |
|---|---|---|---|---|
| cubic S3 | `L1=L2=L3` | all weight-1 `e=1,2,4` | `1/3` each | weight 1: `2/3`; weight 2: `4/3`; weight 3: `2` |
| S2 unique-short | `L1 < L2=L3` (axis 1 unique) | `e=1` | `1` | `O1:2, O2:0, O3:2, O4:0, O5:2` |
| S2 equal-short | `L1 > L2=L3` (axis 1 unique) | `e=2, e=4` | `1/2` each | `O1:0, O2:1, O3:1, O4:2, O5:2` |
| generic | all `L_i` distinct, shortest direction 1 | `e=1` | `1` | `2` on `k in {1,3,5,7}` (k.e=1); `0` on `{2,4,6}` |

Here S2 orbits (axis 1 unique; swap coordinates 2,3) are `O1={1}, O2={2,4}, O3={3,5}, O4={6}, O5={7}`. Each vector satisfies the exact Walsh identity `(1/8) sum_k d_k = p_flux = 1`. The four vectors are verified in `checks.py` S1. Note that the S2 unique direction can be either shorter or longer than the equal pair: these are the two genuinely distinct S2 subshapes, and the FVC shapes `(2S,S,S)` and `(2S,2S,S)` realize the equal-short and unique-short subshapes respectively (after relabeling).

## 2. Applying the shape-resolved LP thresholds to actual Wilson data

For a spanning twist subset `S`, the uniform-defect LP constant `K_S = max {p_flux : d_k<=1 on S} = min {sum_k w_k : w in W_S}` is `3/2` (bases), `5/4` (line-containing 4-sets), `1` (4-caps, 5-sets, 6-sets), `7/8` (all seven); 35 non-spanning subsets are blind. The multi-defect frontier is `tau_S(d)= min {sum_k w_k d_k : w in W_S}` over the 64-vertex catalogue (1 uniform, 7 four-caps, 28 line-plus-point, 28 bases); `tau_S(d) >= p_flux` always, with equality iff the pointed cover is tight. Define for an actual strong-coupling sequence (`p_flux -> 0`, normalized here to 1):
`R_S(shape) = lim p_flux / max_{k in S} d_k` (uniform LP ratio; always `<= K_S`), and
`eta_S(shape) = lim tau_S(d) / p_flux >= 1` (multi-defect efficiency; `eta=1` tight, `eta>1` strict frontier slack).
All limiting values are exact rationals.

### 2.1 Cubic S3

| package | `K_S` | exact `R` | `slack_unif=K_S/R` | `eta=tau/p` |
|---|---:|---:|---:|---:|
| `K1` (all weight-1 twists) | `3/2` | `3/2` | `1` (attained) | `1` (tight) |
| `K1+K2` | `1` | `3/4` | `4/3` | `1` |
| `K1+K3` | `1` | `1/2` | `2` | `1` |
| `K2+K3` | `5/4` | `1/2` | `5/2` | `2` |
| all seven | `7/8` | `1/2` | `7/4` | `1` |

Thus the cubic one-axial threshold `K=3/2` is asymptotically **sharp in actual finite Wilson boxes**: `p_flux/d_axial -> 3/2`, so no constant `<3/2` can replace it uniformly along strong-coupling boxes. All other cubic uniform class packages are strictly slack asymptotically; the exact ceilings are `3/4, 1/2, 1/2, 1/2`. The all-seven multi-defect frontier is tight (`eta=1`) while the coarse uniform-max bound `7/8` is slack (`R=1/2`).

Across all 92 spanning subsets of the 7 twists, the cubic efficiency distribution is `eta in {1:28, 4/3:33, 5/3:21, 2:7, 7/3:3}`, and the uniform ratio distribution is `R in {3/2:1, 3/4:37, 1/2:54}` (determined by the maximum Hamming weight in `S`: only `S=K1` has max weight 1 and attains `3/2`).

### 2.2 Rectangular S2

The full 20-spanning orbit-union table is printed in `checks.log` S5 (the other 11 of the 31 orbit-unions are blind). Summary of exact strong-coupling behavior:

- **Unique-short S2 (`L1<L2=L3`):** every one of the 20 spanning orbit-unions has uniform ratio `R=1/2` (strictly below every `K_S in {7/8,...,3/2}`); the smallest slack is `7/4` at all seven. The multi-defect frontier is tight (`eta=1`) for 14 of the 20 spanning packages; the remaining six have `eta in {2,3}` (table in log). No `K=3/2` package attains its uniform constant (all spanning `R=1/2`).
- **Equal-short S2 (`L1>L2=L3`):** leading flux is the pair `{e=2,e=4}`. No spanning orbit-union attains `K=3/2`; the maximum uniform ratio is `R=1`, attained exactly by the `K=1` packages `O2+O3` and `O1+O2+O3` (there `R=1=K` and `eta=1`, so the uniform constant `K=1` is asymptotically attained by actual boxes). Packages containing both `O4`/`O5` or lacking enough defect weight fall to `R=1/2`; the `K=3/2` packages have `R=1` or `1/2` (strictly slack). Multi-defect tightness (`eta=1`) holds for 14 of 20 spanning packages; the exceptions have `eta in {3/2,2,5/2}` (`O1+O2+...` etc.; full table in log).

### 2.3 Generic (all sides distinct)

For every all-distinct box, shortest direction `e=1` alone leads. Every one of the 92 spanning subsets contains a twist with `k.e=1`, so `max_{k in S} d_k=2 p_flux` and `R=1/2`. Hence every uniform LP constant `K_S` is strictly slack asymptotically with `slack_unif=K_S/R=2K_S`, minimum `7/4` at all seven. The multi-defect frontier is tight (`eta=1`) for 60 of 92 spanning subsets, with distribution `eta in {1:60, 2:28, 3:4}`. For a basis `S` (28 subsets), `eta` equals the number of basis twists seeing the shortest direction (`1,2,3`), with distribution `{seeing=1:12, seeing=2:12, seeing=3:4}`; thus a generic basis is asymptotically frontier-tight iff exactly one basis twist has `k.e=1`. This gives a sharp quantitative answer to "apply the generic LP thresholds to actual boxes": no spanning subset attains its uniform `K_S`, and the multi-defect bound is tight only for those `S` supporting a cover vertex with minimal `1/2` weight on the seeing hyperplane.

## 3. Erratum to the unfinished strong-coupling check log

The earlier unfinished check log tested S2 minimal sets with the cubic formula `R=3/(2 max_{k in S} wt(k))` and reported values `(3/2, 1/2, 3/4, 1/2)`. That formula assumes the cubic weight-1-dominated ray with equal weight-1 probabilities and is not valid on S2 boxes. Exact evaluation with the S2 strong-coupling vectors for the four logged sets gives:

| set `S` | logged cubic-formula value | unique-short actual `R` / `eta` | equal-short actual `R` / `eta` |
|---|---:|---:|---:|
| `[1,2,4]` | `3/2` | `1/2` / `1` | `1` / `1` |
| `[1,2,7]` | `1/2` | `1/2` / `2` | `1/2` / `3/2` |
| `[4,5,6]` | `3/4` | `1/2` / `1` | `1/2` / `2` |
| `[5,6,7]` | `1/2` | `1/2` / `2` | `1/2` / `5/2` |

Moreover that log treated four size-3 S2 sets whereas the S2 orbit-union table has five inclusion-minimal bounded orbit pairs (`O1+O2`, `O1+O3`, `O2+O3`, `O2+O5`, `O3+O5`). The erratum is certified in `checks.py` S7; no corrected S2 claim from that log is inherited.

## 4. Reproducibility, checks, and optional empirical cross-check

`checks.py` is pure Python 3 stdlib, deterministic, no seed-code imports, no required file reads. It independently (i) certifies constants/threshold ladder with an exact rational `delta` bracket (`width ~1.5e-71`) and 100-digit Decimal; (ii) certifies Walsh identities on 200 rational trials, exact rational simplex LP (`lp_max`) for all 127 subsets, all-127 `K_S` distribution, and the four shape defect vectors; (iii) enumerates the complete 64-vertex Fano cover catalogue (1+7+28+28), verifies every covering constraint, and cross-checks `min over catalogue == primal LP` on all spanning subsets times all four shape vectors; (iv) exhaustively verifies minimal homology cycle lengths on six small tori; (v) verifies Bessel monotonicity/`c1/c0 ~ beta/4` and `(1,1,1)` parity minimal cost; (vi) computes all cubic/S2/generic attainment and multi-defect efficiency tables; (vii) verifies the S2-formula erratum; (viii) optionally reads inherited small-beta `(1,1,1)` spectra and logs `R=p_flux/d_axial` approaching `3/2` (`1.463618, 1.429364, 1.366653, 1.310833, 1.216674` at `beta=0.05,0.1,0.2,0.3,0.5`). Result: `PASS=45 FAIL=0` in `checks.log`.

Run: `python3 checks.py > checks.log 2>&1` from this report's directory.

## 5. Labels and scope verdict

- `PROVED` (actual finite 4D SU(2) Wilson, strong-coupling limit): Theorem 1 leading homology-cycle exponent and equal minimizer-orbit weights; exact rational strong-coupling defect vectors; exact shape-resolved attainment/ceiling/efficiency theorems for cubic S3, S2 unique-short and equal-short, generic; exact combinatorial/Bessel identities and LP certificates.
- `NUMERICAL` (optional, inherited stored data): small-beta `(1,1,1)` truncated spectra ratios approaching `3/2`; no interval-certified actual principal-box data claimed.
- `ERRATUM`: cubic `R=3/(2 max wt)` formula misapplied to S2 in the unfinished strong-coupling log; exact replacement table supplied.
- `OPEN`: actual principal-box `beta_N -> infinity`, `N -> infinity` values `z_N(s), r_{k,N}(s)`, sector gaps `E_{e,0}`, `(P_sec)`, `(B°)`, `(B_tun)`, Smith `E`, FVC closure, continuum mass gap. Strong-coupling `beta -> 0` at fixed finite torus is an exact actual-Wilson regime, not the principal-box continuum target; no overclaim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
