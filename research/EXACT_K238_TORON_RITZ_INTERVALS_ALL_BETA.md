# Exact K=238 Ritz interval certificate across all beta sectors for the constant-mode toron model

## Integrator card

- **Exact claim / label:** `PROVED` (certified computation, reduced constant-mode local-chart model): exact two-sided rational inertia/Sylvester interval brackets for all 238 Ritz eigenvalues of the K=238 space (210 even monomials in G=VV^T of degree <=4 plus 28 odd det(V)G_{<=2} states) at a=1 and a=21/20; exact two-sided rational bracket on the K=238 Ritz-criterion crossing B_238(beta)=delta over all beta>0; improved certified Omega_allow(1) > 6.543111 (a=21/20) and certified (B^o) failure for every beta >= 441/5000 = 0.0882 (a=21/20), improving the inherited 0.0883.
- **Scope:** reduced constant-mode SO(3)-invariant toron Hamiltonian H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V), W=e_2(VV^T), local chart. Actual 4D SU(2) Wilson (B^o)/(B_tun)/E and the Clay mass gap remain `OPEN`.
- **Constants:** delta = exp(1/8192)-1 with exact rational bracket 122077763/10^12 < delta < 122077764/10^12 (width < 1.22e-36); at a=1, B_238(1)/delta in (692.795200, 692.795547), Omega_allow(1) in (6.540734, 6.540735), all-beta threshold bracket [441/5000, 353/4000] = [0.088200, 0.088250]; at a=21/20, B_238(1)/delta in (694.443767, 694.444114), Omega_allow(1) in (6.543111, 6.543112), threshold bracket [1763/20000, 441/5000] = [0.088150, 0.088200].
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (37 PASS / 0 FAIL), `audit_blocks.py`, `k210_calc.py`, `cert238_a1.json`, `cert238_a21_20.json`, `cert238_a6_5.json`, `summary.json`, plus exploratory `scan_a.py`/`scan_fine.py`/`plan_roots.py` logs.
- **One-line public summary:** Exact rational interval certificates for all 238 degree-4-plus-odd Ritz eigenvalues of the constant-mode toron model, with a two-sided all-beta threshold bracket and improved certified failure threshold beta >= 0.0882.
- **Opening exploited:** prior-wave K=84 exact scaling and min-max certificate, K=210 even a=1 upper-bound certificate (beta >= 0.0883), and K=238 a=6/5 cluster certificate (not previously transferred to all beta, lacking odd sector at a=1 and lacking a certified non-failure sheet).
- **Ledger item moved:** rigorous Ritz/interval certification K >= 210 (degree <= 4) across all beta sectors with exact rational inertia/Sylvester certificates: `OPEN` -> `PROVED` (certified computation, reduced model); actual-Wilson transfer remains `OPEN`.

## 1. Main theorem (PROVED, certified computation, reduced constant-mode model)

Let G=VV^T, V in R^{3x3}. Trial states are P(G) exp(-a Tr G) with P a polynomial in the six entries of G of degree <=4 (even sector, dimension C(10,4)=210) and det(V) P(G) exp(-a Tr G) with deg P <=2 (odd sector, dimension C(8,2)=28). Together these are all SO(3)-invariant polynomial states of V-degree <=8 (K=238). Let lambda_j^(K)(beta;a) denote the generalized Ritz eigenvalues, sorted increasingly.

**Theorem 1.1 (exact two-sided K=238 interval certificate; a=1 and a=21/20, beta=1).**
For each a in {1, 21/20}, the 238 Ritz eigenvalues are enclosed by 44 exact rational cluster intervals [lo_c, hi_c) with common denominator 10^7: for every cluster c occupying sorted indices [start_c, start_c+mult_c), exact integer symmetric inertia satisfies n_-(H - lo_c S)=start_c and n_-(H - hi_c S)=start_c+mult_c. In particular at a=1:
- ground state: lambda_0 in [3.2686683, 3.2686688);
- first excited 5-fold cluster: lambda_1,...,lambda_5 in [4.8049665, 4.8049670);
- the remaining 232 eigenvalues are bracketed by the 42 other clusters (36 even SO(2)-weight blocks covering 0..210 and 8 odd clusters covering 0..28);
- certified trace ratios: B_238(1)/delta in (692.795200, 692.795547), hence Omega_allow^(238)(1) = log(B_238(1)/delta) lies in (6.540734, 6.540735);
- the even-only K=210 sub-trace reproduces the prior certified value and the K=84 nested value (see Section 3).

At a=21/20 the same certificate gives B_238(1)/delta in (694.443767, 694.444114) and Omega_allow^(238)(1) in (6.543111, 6.543112).

**Theorem 1.2 (all-beta two-sided threshold certificate).**
For every beta>0 define the Ritz lower-bound functional B_238(beta; a) = sum_{j=1}^{237} exp(-beta^{-1/3} lambda_j^{(238)}(1; a)) (using the scaled trial parameter a beta^{2/3} at beta). Then:
- **a=1:** B_238(beta;1) < delta for every 0 < beta <= 441/5000 = 0.0882 (certified upper bound B_ub/delta_lb = 0.999542056 < 1), and theta(H_cl(beta)) >= B_238(beta;1) > delta, i.e. (B^o) fails in the local constant-mode model, for every beta >= 353/4000 = 0.08825 (certified lower bound B_lb/delta_ub = 1.001623745 > 1).
- **a=21/20:** B_238(beta;21/20) < delta for every 0 < beta <= 1763/20000 = 0.08815 (certified B_ub/delta_lb = 0.998607192 < 1), and (B^o) fails for every beta >= 441/5000 = 0.0882 (certified B_lb/delta_ub = 1.000637414 > 1).
Thus the crossing of the K=238 Ritz criterion is bracketed by [0.08815, 0.08820] at a=21/20 and by [0.08820, 0.08825] at a=1 (width 5e-5), with numerical root beta_c = 0.0881838 (a=21/20) and 0.0882110 (a=1). The certified (B^o)-failure threshold 0.0882 strictly improves the inherited 0.0883.

**Corollary 1.3 (added-potential allowance, inheriting the min-max comparison).**
Any bounded SO(3)-invariant added potential U with dimensionless oscillation Omega < 6.543111 cannot lift (B^o) at beta=1 in the reduced model. This covers the one-loop range 2.066494, the minimal noncommuting/V_nz extension oscillation 3.374904, and sqrt(3) pi = 5.441398.

**Sample sectors (a=1, exact two-sided ratios B_238(beta)/delta):**

| beta | lower bound | upper bound |
|---:|---:|---:|
| 1/20 | 1.000768e-01 | 1.000819e-01 |
| 1/10 | 1.579017 | 1.579098 |
| 1/2 | 1.596485e+02 | 1.596574e+02 |
| 2 | 2.431599e+03 | 2.431754e+03 |
| 10 | 2.414957e+04 | 2.415144e+04 |

The small-beta side is certified non-failure of the K=238 Ritz criterion (B_238 < delta), not a proof that theta(H_cl) < delta; the large-beta side certifies theta(H_cl) > delta via theta >= B_238.

## 2. Exact certification protocol

### 2.1 Exact matrices and SO(2) block basis
- The exact Wishart-moment engine computes integer numerator matrices S_int, H_int with rational entries S_int/DS, H_int/DH for the trial basis at rational a=p/q and beta=1 (internal lineage credited in Section 5; pure Python stdlib, no floating point in any certified inequality).
- The 210-dimensional even space is block-decomposed by SO(2) subset SO(3) weights into blocks of dimensions (36,50,50,28,24,10,8,2,2). `audit_blocks.py` verifies over Q that the 210 selected polynomials are linearly independent (rank 210 in the 210 monomial columns), all have degree <=4, and hence span the full K=210 space. The odd space det(V)G_{<=2} has dimension 28.
- Every block S is verified positive definite by exact integer inertia; H and S are verified symmetric. Hence n_-(H_scaled - mu S_scaled) = #{j: lambda_j < mu} is exact.

### 2.2 Exact rational interval bracketing
For each cluster of numerically close eigenvalues (separation tolerance 2e-5) we evaluate the exact integer matrix A(mu) = 10^7 DS H_int - num DH S_int and compute its symmetric inertia by fraction-free congruence elimination with positive-gcd rescaling (`inertia_fast`, validated against an independent Fraction LDL^T reference on 60 random symmetric matrices and zero-diagonal pivot cases). Endpoints are widened until n_-(A(lo_c)) = start_c and n_-(A(hi_c)) = start_c + mult_c, which certifies lo_c <= lambda_j < hi_c for all mult_c eigenvalues in the cluster. All 238 eigenvalues at a=1, a=21/20 and a=6/5 are certified in 44 clusters (36 even + 8 odd).

### 2.3 Exact rational exponential bounds
For rational y>0, exp(-y) is bounded below by the odd 101-term alternating Taylor partial sum after binary scaling y=2^k z, z<=1, and bounded above by the even 100-term partial sum; squaring uses floor (lower) or ceiling (upper) integer division at fixed Q=10^50. This yields integers L,U with L/Q <= exp(-y) <= U/Q. The delta bracket uses the exact rational Taylor remainder for exp(1/8192)-1 with width < 1.22e-36.

### 2.4 Exact scaling and monotonicity proof (all beta)
Under V = beta^{-1/3} X, H_cl(beta) = beta^{-1/3} H_cl(1) and the trial space with parameter a beta^{2/3} at beta maps to parameter a at beta=1, so lambda_j^(K)(beta; a beta^{2/3}) = beta^{-1/3} lambda_j^(K)(1;a) exactly. Rayleigh-Ritz gives E_j(beta) <= lambda_j^(K)(beta; a beta^{2/3}) for j=1,...,K-1. For X_+ with X_+^3 >= 1/beta one has X_+ >= beta^{-1/3}, hence sum_j exp(-X_+ hi_j) <= B_238(beta;a) <= theta(H_cl(beta)); this is monotone increasing in beta for positive hi_j, so one exact check at beta_+ certifies all beta >= beta_+. Symmetrically, for X_- with X_-^3 <= 1/beta, B_238(beta;a) <= sum_j exp(-X_- lo_j) is monotone increasing in beta, so one exact check at beta_- certifies B_238(beta;a) < delta for all 0 < beta <= beta_-. Rational cube-root ceilings/floors are verified exactly by integer cube comparisons.

## 3. Inherited-claim audit and errata

- **Nested K=84 (a=1):** reproduced B_84^lb/delta_ub = 574.882941 (printed prior value 574.883) and lambda_1 = 4.8337638 (printed 4.833764); Ritz monotonicity K=84 >= K=238 holds.
- **Prior K=210 even a=1:** all key float eigenvalues match (lambda_0 = 3.268668550, lambda_1 = 4.804966735, lambda_max = 22.51182078). The prior exact beta=1 ratio 680.315562 is valid but conservative: it evaluated X = 10001/10000 even though X=1 is valid at beta=1, understating the certifiable X=1 value by about 0.4 (0.06%). Our exact X=1 two-sided K=210 even-only bracket is 680.711433 < B_210/delta < 680.711773, with Omega_allow^(210)(1) in (6.523138, 6.523139), improving the prior printed 680.315562 and Omega > 6.5225 without any change of basis. No certificate direction is wrong.
- **Prior K=238 a=6/5:** reproduced independent certified K=238 B_lb/delta_ub = 684.829187 (prior 684.827802, diff 1.4e-3 from tighter 3e-7 cluster brackets vs 5e-6) and K=210 even-only 671.584847 (prior 671.583488, same diff). No error found.
- **Parameter scan (NUMERICAL):** a in {1/4, 1/3, 1/2, 2/3, 3/4, 4/5, 1, 6/5, 3/2, 2} and fine grid {7/8, 9/10, 19/20, 1, 21/20, 11/10, 9/8, 7/6} at beta=1; best certified candidate a=21/20 gives beta_c = 0.0881838; a=1 gives 0.0882110. The gain from tuning a is small (2.7e-5); no dramatic threshold reduction exists within this one-parameter Gaussian family.

## 4. Scope, consumer bridge, remaining OPEN

- **Proved:** exact two-sided K=238 Ritz eigenvalue intervals; exact all-beta threshold bracket; certified Omega_allow lower and upper bounds; exact local-chart (B^o) failure for all beta >= 0.0882 (a=21/20) and non-failure of the Ritz criterion for beta <= 0.08815.
- **Transfer:** these constants feed the compact-quotient transfer budget (global V_nz sign/analytic transfer), the added-potential min-max allowance, and the principal-box spectral bookkeeping. They do not by themselves prove compact-quotient transfer below beta ~0.21, nor any actual 4D SU(2) Wilson statement.
- **OPEN:** compact-quotient analytic transfer; nonperturbative one-loop/nonzero-mode potentials; actual 4D SU(2) Wilson (B^o)/(B_tun)/E, flux/twist sectors, mass gap, Clay.

## 5. Reproducibility and credits

From the work package directory: `python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic, 37 PASS / 0 FAIL; three parameter certificates take about 2 minutes); `python3 audit_blocks.py` verifies the 210-dimensional block span over Q. Certified intervals are saved in `cert238_a1.json`, `cert238_a21_20.json`, `cert238_a6_5.json`; `summary.json` records headline ratios and brackets.

Internal lineage credited: exact Wishart-moment/Ritz engine, fraction-free symmetric inertia and rational interval utilities from the prior-wave toron certification line (earlier K=84, K=210 and K=238 cluster certificates), copied read-only into `lib/`. No external unlicensed material was used. External context: Clay CMI status unsolved; no external 4D weak-coupling holonomy input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
