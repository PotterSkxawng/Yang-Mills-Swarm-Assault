# Block-adaptive Gaussian-width exact K=420 Ritz interval certificate for the constant-mode toron model

## Integrator card

- **Exact claims / labels:** `PROVED` (certified computation, reduced flat-chart constant-mode local-chart model): exact two-sided rational inertia/Sylvester interval brackets for all 420 generalized Ritz eigenvalues of the full SO(3)-invariant degree<=4 trial space K=420 = 210 even P(G) + 210 odd det(V)P(G), using independent rational Gaussian widths per parity/SO(2)-weight block (18 rational widths); exact two-sided trace ratios B_420^ad(1)/delta in (697.639572590785, 697.639642603051); exact Omega_allow^(420,ad)(1) in (6.547702, 6.547703); exact all-beta failure threshold beta >= 1000000000000000000/11341200595182647021 = 0.0881740863... (X_+ = 2246741/1000000, exact ratio 1.000002527) and Ritz-criterion upper sheet 0 < beta <= 125000000000000000/1417651967340593811 = 0.0881739686... (X_- = 1123371/500000, exact ratio 0.999997795), bracket width 1.18e-7.
- **Scope:** reduced constant-mode SO(3)-invariant toron Hamiltonian H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V), W = e_2(V V^T), local flat chart. Actual 4D SU(2) Wilson (B^o)/(B_tun)/E, principal-box continuum, compact-quotient transfer, and the Clay mass gap remain `OPEN`.
- **Constants:** delta = exp(1/8192)-1 with 122077763/10^12 < delta < 122077764/10^12; B_420^ad(1)/delta = [697.639572590785633, 697.639642603050788] (15 dp); Omega_allow in (3273851/500000, 6547703/1000000) = (6.547702, 6.547703); failure X_+ = 2246741/10^6, beta_+ = 10^18/11341200595182647021 = 0.08817408629777394, B_lb(X_+)/delta_ub = 1.000002527163; next grid X = 1123371/500000 gives 0.999997570669; upper sheet X_- = 1123371/500000, beta_- = 125000000000000000/1417651967340593811 = 0.08817396856189633, B_ub(X_-)/delta_lb = 0.999997795343; bracket width 1.177e-7.
- **Artifacts:** `cert_adaptive.py`, `verify_adaptive.py`, `widths_adaptive.json`, `clusters_k420_adaptive.json`, `cert_k420_adaptive.json`, `cert_adaptive.log` (155-cluster certification + emission), `verify_adaptive.log`, plus width-scan logs `scan_blocks.py`, `scan_allblocks.py`, `scan_blocks_even.log`, `scan_blocks_odd.log`, `refine_blocks.py`, `refine_even.log`, `refine_odd.log`, `scan_parity.py`, `scan_even.log`, `scan_odd.log`, and read-only internal lineage library `lib/{engine,inertia_fast,certlib}.py`, `blocks_lib.py`.
- **One-line public summary:** Per-block adaptive Gaussian widths sharpen the exact rational K=420 Ritz interval certificate of the constant-mode toron model, raising the certified allowance lower bound to Omega > 6.547702 and lowering the certified all-beta (B^o)-failure threshold to beta >= 0.0881740863 with a 1.18e-7-wide two-sided threshold bracket.
- **Opening exploited:** inherited single-width K=420 exact certificate at a=21/20 (72 tight rational clusters, B_420/delta in (697.351845805, 697.351915540), Omega_allow in (6.547290, 6.547291), failure beta >= 0.088182446, upper sheet beta <= 0.088178914, bracket width 3.53e-6); inherited K=238 two-sided certificate; the observation that the even and odd polynomial sectors, and further the nine SO(2) weight blocks per parity, are exactly orthogonal for both S and H, so their Gaussian widths can be chosen independently without leaving the 420-dimensional degree<=4 Ritz family.
- **Ledger item moved:** C03-L1 rigorous Ritz/interval certification K >= 210 (degree <= 4) across all beta sectors with exact rational inertia/Sylvester certificates: adds the exact block-adaptive K=420 two-sided all-beta certificate, moves the certified flat-chart failure threshold from 0.088182446 to 0.0881740863 (improvement 8.36e-6), moves the certified Omega_allow lower bound from 6.547290 to 6.547702, and shrinks the two-sided threshold bracket from width 3.53e-6 to 1.18e-7. Actual-Wilson transfer remains `OPEN`.

## 1. Main theorem (PROVED, certified computation, reduced constant-mode model)

Let G = V V^T, V in R^{3x3}. The complete SO(3)-invariant degree<=4 polynomial Ritz space is K = 420 = {P(G) exp(-a Tr G): deg P <= 4} (even, dimension C(10,4)=210) plus {det(V) P(G) exp(-a Tr G): deg P <= 4} (odd, dimension 210). Decompose R[G]_{<=4} under a maximal-torus SO(2) subset SO(3) into weight blocks m = 0,1,...,8 of dimensions (36,50,50,28,24,10,8,2,2), summing to 210.

Choose rational widths a_{s,m} > 0 for each parity s in {even,odd} and each weight m, and define

  W_{s,m} = span{ P_m(G) exp(-a_{s,m} Tr G) : P_m of G-degree <= 4 and SO(2)-weight m },   W = direct sum_{s,m} W_{s,m},  dim W = 210 + 210 = 420.

**Theorem 1.1 (block-adaptive Ritz space).** W is a legitimate 420-dimensional Rayleigh-Ritz trial subspace for H_cl(beta), and its generalized pencils S, H are block diagonal across the 18 (parity, SO(2)-weight) blocks.

*Proof.* SO(2) commutes with H_cl(beta), with Tr G, and with parity V -> -V. For f in W_{s,m} and g in W_{s',m'} with (s,m) != (s',m'), the product f g has nonzero SO(2) weight unless m = m' and opposite parity unless s = s', so both <f,g>_S = integral f g exp(-2a...) over V and <f, H_cl g> vanish. Each W_{s,m} has the stated polynomial dimension; the inherited block-span audit gives dimensions (36,50,50,28,24,10,8,2,2) and rank 210 over Q per parity. QED.

**Theorem 1.2 (exact two-sided K=420 interval certificate; adaptive widths).**
All 420 generalized Ritz eigenvalues of the block-adaptive K=420 space are enclosed by 155 exact rational cluster intervals [lo_c, hi_c] with common denominator 10^7 and width at most 6e-7 (154 clusters at width 1e-7, one 5-fold cluster at 6e-7). For every cluster c occupying sorted indices [start_c, start_c+mult_c), exact integer symmetric inertia gives

  n_-(H - lo_c S) = start_c,   n_-(H - hi_c S) = start_c + mult_c,

with S positive definite and H symmetric in each of the 18 blocks. In particular:
- unique global ground state (even_m0, mult 1): lambda_0 in [32685337/10000000, 16342669/5000000] = [3.2685337, 3.2685338] (this adaptive space optimizes the excited trace, not the ground energy; the inherited a=21/20 space gives the sharper ground upper bound 3.2683717);
- first excited cluster (even_m1 + even_m2, mult 4): [48045011/10000000, 12011253/2500000] = [4.8045011, 4.8045012];
- next cluster (even_m0, mult 1): [48047751/10000000, 6005969/1250000] = [4.8047751, 4.8047752];
- 155 clusters partition indices 0..420; 154 clusters have width 1e-7 and the 5-fold cluster at indices [139,144) has width 6e-7 (max width 6e-7).

**Theorem 1.3 (exact beta=1 trace and Omega_allow bounds).**
Using exact rational exponential lower bounds on cluster upper endpoints and exact upper bounds on cluster lower endpoints over the 419 excited states:

  697.639572590785633 <= B_420^ad(1)/delta <= 697.639642603050788,

i.e. B_lb/delta_ub = 697.639572590785633 and B_ub/delta_lb = 697.639642603050788. Consequently

  Omega_allow^(420,ad)(1) = log(B_420^ad(1)/delta) lies in (3273851/500000, 6547703/1000000) = (6.547702, 6.547703),

certified by exact rational comparisons rl > exp_upper(3273851/500000) and ru < exp_lower(6547703/1000000). This moves the inherited K=420 a=21/20 interval (6.547290, 6.547291) up by about 4.12e-4.

**Theorem 1.4 (all-beta two-sided threshold certificate).**
For every beta > 0 let B_420^ad(beta) = sum_{j=1}^{419} exp(-beta^{-1/3} lambda_j^(420,ad)(1)), using trial widths a_{s,m} beta^{2/3} at beta. Then:
- **Failure:** for every beta >= beta_+ = 10^18/11341200595182647021 = 0.08817408629777394 (X_+ = 2246741/1000000, beta_+ = 1/X_+^3), exact lower bound gives B_420^ad_lb(X_+)/delta_ub = 1.000002527163 > 1; hence theta(H_cl(beta)) >= B_420^ad(beta) > delta, so (B^o) fails in the reduced local-chart model for every beta >= 0.0881740863. The next grid point X = 1123371/500000 gives ratio 0.999997570669 <= 1, so X_+ is the maximal passing grid point at resolution 10^-6 in X.
- **Upper sheet:** for every 0 < beta <= beta_- = 125000000000000000/1417651967340593811 = 0.08817396856189633 (X_- = 1123371/500000, beta_- = 1/X_-^3), exact upper bound gives B_420^ad_ub(X_-)/delta_lb = 0.999997795343 < 1, so the K=420 adaptive Ritz criterion is non-failing (B_420^ad < delta). The previous grid point X = 2246741/1000000 gives ratio 1.000002751838 >= 1. This is **not** a proof that theta(H_cl) < delta.
- **Bracket:** the K=420 adaptive Ritz-criterion crossing lies in [0.0881739686, 0.0881740863], width 1.18e-7. The inherited single-width K=420 certificate had bracket [0.088178914, 0.088182446], width 3.53e-6; both endpoints moved down, the failure threshold strictly improving by 8.36e-6.

## 2. Width selection and exact certification protocol

1. **Width scan (float proposals only).** Each block (s,m) was scanned independently at the crossing scale X_0 = 224667/100000 ≈ 2.24667, maximizing S_{s,m}(a) = sum_j exp(-X_0 lambda_j(a)) with the global ground eigenvalue excluded in the even_m0 block. Coarse rational grids p/20 and refined p/100 around each maximum gave the widths in `widths_adaptive.json`:
   - even: m=0 -> 102/100; m=1,2 -> 108/100; m=3,4 -> 106/100; m=5,6 -> 109/100; m=7,8 -> 110/100;
   - odd: m=0 -> 137/100; m=1,2 -> 129/100; m=3..8 -> 130/100.
   The tiny blocks (odd m>=3 contribute at most 4e-11 each, under 2e-6 of B) are immaterial to the threshold; their refined optima (m=3,4 at 133/100, m=7,8 at the upper scan edge) change B by less than 1e-9 relative.
2. **Exact pencils.** For each of the 18 blocks, the exact Wishart-moment engine builds integer numerator matrices S/DS and H/DH at the rational width p/q from exact moments E[prod G_ij] (internal lineage credited in Section 5). Every block is verified symmetric and S is verified positive definite by exact integer inertia (0 negative, n positive, 0 zero).
3. **Exact rational clusters.** Floats only propose split points. Global clusters are formed from float eigenvalues (tolerance 1e-6). For a rational endpoint mu = num/10^7, the exact integer matrix A(mu) = 10^7 DS H - num DH S is built per block and its symmetric inertia is computed by fraction-free congruence elimination (`inertia_fast`, validated against independent Fraction LDL^T and fraction-free Bareiss references). Endpoints are tightened until the sum of negative counts equals the cluster start and end indices. All 155 clusters and 310 endpoints certify with zero zero-pivots; 154 cluster brackets have width 1e-7, and the single 5-fold cluster at indices [139,144) has width 6e-7 (maximum width 6e-7).
4. **Exact exponential and log bounds.** For rational y > 0, reduce y = 2^k z with 0 < z <= 1; the 101-term odd alternating Taylor partial sum is a lower bound and the 100-term even partial sum an upper bound for exp(-z); repeated squaring uses directed floor/ceiling integer division at fixed Q = 10^60. The delta bracket follows from the positive Taylor remainder of exp(1/8192)-1. Log comparisons use exact rational atanh-series bounds and exact exp positive-series comparisons.
5. **All-beta scaling and monotonicity.** Under V = beta^{-1/3} X, H_cl(beta) = beta^{-1/3} H_cl(1), and trial widths a_{s,m} beta^{2/3} at beta map to a_{s,m} at beta=1, so lambda_j^(420,ad)(beta; a beta^{2/3}) = beta^{-1/3} lambda_j^(420,ad)(1; a) exactly. Rayleigh-Ritz gives E_j(beta) <= lambda_j^(420,ad)(beta). Since B_420^ad(beta) = sum exp(-beta^{-1/3} lambda_j(1)) is nondecreasing in beta (positive lambda_j), one exact rational check at beta_+ certifies failure for all beta >= beta_+; symmetrically one exact check at beta_- certifies B_420^ad < delta for all 0 < beta <= beta_-.

## 3. Exact certified table and comparison with inherited certificate

| K=420 certificate | single width a=21/20 (inherited) | block-adaptive (this report) |
|---|---:|---:|
| widths | one rational a=21/20 | 18 rational block widths |
| clusters | 72 | 155 |
| max cluster width | 1e-7 | 6e-7 (154 clusters at 1e-7) |
| B_lb/delta_ub | 697.351845805 | 697.639572590785633 |
| B_ub/delta_lb | 697.351915540 | 697.639642603050788 |
| Omega_allow(1) | (6.547290, 6.547291) | (6.547702, 6.547703) |
| failure beta >= | 0.088182446 | 0.0881740863 |
| Ritz upper sheet beta <= | 0.088178914 | 0.0881739686 |
| bracket width | 3.53e-6 | 1.18e-7 |

Failure threshold improvement: 8.36e-6 (about 0.0095% relative); B_420(1)/delta lower bound improvement: +0.28773 (about 0.0413%). All numbers are reduced-flat-chart constant-mode model constants only; they do not transfer to actual 4D SU(2) Wilson statements without the missing analytic/nonzero-mode hypotheses.

## 4. Verification and inherited-claim audit

- **Independent verification (`verify_adaptive.log`):** rebuilds all 18 exact pencils from `widths_adaptive.json` from scratch, re-verifies symmetry and exact S positive definiteness, validates `inertia_fast` against independent `inertia_frac` and `inertia_bareiss` on random symmetric matrices (including zero-diagonal pivots), re-runs exact integer inertia at every one of the 310 cluster endpoints, checks the global cluster partition 0..420 and max width, recomputes all trace ratios with an independently written fixed-point exp routine at Q=10^50 with different truncations (81/80 terms), checks exact outward dominance of stored rational bounds, certifies Omega by exact exp comparisons, and independently certifies both all-beta inequalities and the exact cube relations beta = 1/X^3. PASS/FAIL summary is in `verify_adaptive.log` (34 PASS / 0 FAIL).
- **Inherited K=420 a=21/20 arithmetic audit:** from the stored inherited cluster JSON alone, the excited-state sum reproduces B_lb/delta_ub = 697.351845805 and the exact endpoint fractions 1e15/11340125438148963 = 0.088182446... and 1e12/11340579721563 = 0.088178914.... No inherited constant used here is misrounded; the inherited outward-rounding erratum on K=238 a=21/20 is unrelated to the K=420 constants used in this comparison.
- **Ground-state note:** the adaptive space gives lambda_0 in [3.2685337, 3.2685338], which is a valid but looser ground-state Ritz upper bound than the inherited 3.2683717; this is expected because the widths are chosen to maximize the excited trace B at the crossing scale. The bound B excludes lambda_0 and uses only lambda_1..lambda_419, all certified by exact inertia.

## 5. Scope, consumer bridge, remaining OPEN

- **Proved:** exact two-sided K=420 block-adaptive Ritz eigenvalue brackets; two-sided beta=1 trace ratio bounds; certified Omega_allow^(420,ad)(1) in (6.547702, 6.547703); certified all-beta (B^o) failure beta >= 0.0881740863 and Ritz-criterion upper sheet beta <= 0.0881739686 in the reduced constant-mode local-chart model.
- **Not proved:** theta(H_cl) < delta below beta_-; compact-quotient analytic transfer; principal holonomy reduction; nonperturbative one-loop/nonzero-mode potentials; actual 4D SU(2) Wilson (B^o)/(B_tun)/E; flux/twist sectors; mass gap/Clay. Consumer theorems must list the reduced-model scope and the omitted hypotheses explicitly.
- **Remaining C03-L1 targets:** compact-quotient analytic transfer, true small-beta theta_cl upper bound, actual-Wilson relevance.

## 6. Reproducibility and credits

Pure Python 3 standard library, deterministic. From the work-package directory:
- `python3 cert_adaptive.py > cert_adaptive.log 2>&1` rebuilds all 18 exact pencils, certifies 155 clusters and emits `cert_k420_adaptive.json` (about 10 minutes); `python3 cert_adaptive.py --reuse` re-emits the constants from `clusters_k420_adaptive.json`.
- `python3 verify_adaptive.py > verify_adaptive.log 2>&1` runs the independent verification pass.
- Width scan logs are reproduced by `python3 scan_allblocks.py even 20 12 14 ... 40`, `python3 scan_allblocks.py odd 20 12 14 ... 40`, and `python3 refine_blocks.py {even,odd}`.

Internal lineage credited: exact Wishart/Ritz engine, fraction-free symmetric inertia and rational interval utilities from the prior-wave toron certification line, copied read-only into the work package library. No external unlicensed material was used. External context: Clay CMI status unsolved; no external 4D weak-coupling holonomy input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
