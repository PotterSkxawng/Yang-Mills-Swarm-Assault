# Full degree-4 K=420 Ritz interval certificate at shape a=21/20 and certified all-beta threshold

## Summary card

- **Result (certified computation in the reduced constant-mode local-chart model):** exact two-sided rational interval brackets for all 420 Ritz eigenvalues of the full SO(3)-invariant degree<=4 trial space K=420 = 210 even P(G) + 210 odd det(V)P(G) at a=21/20, beta=1: 72 tight clusters with common denominator 10^7 and width <=10^-7, each endpoint certified by exact integer symmetric inertia; exact two-sided trace bounds B_420(1)/delta in (697.351845, 697.351916); exact Omega_allow^(420)(1) in (6.547290, 6.547291); exact all-beta failure threshold beta >= 10^15/11340125438148963 = 0.088182446..., strictly below 441/5000 = 0.0882, with certified Ritz-criterion upper sheet 0 < beta <= 10^12/11340579721563 = 0.088178914....
- **Scope:** reduced constant-mode SO(3)-invariant toron Hamiltonian H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V), W=e_2(VV^T), on a local flat chart. Actual 4D SU(2) Wilson (B^o)/(B_tun)/E, compact-quotient continuum, and the Clay mass gap remain open.
- **One-line summary:** Exact rational interval certificate for all 420 full-degree-4 parity-even/odd Ritz eigenvalues at a=21/20, yielding the all-beta threshold bracket [0.088178914, 0.088182446] and failure for every beta >= 0.088182446 < 0.0882.

## 1. Main theorem (certified computation, reduced constant-mode model)

Let G=VV^T, V in R^{3x3}. The full SO(3)-invariant polynomial trial space of G-degree <=4 and total V-degree <=11 is K=420 = {P(G) exp(-a Tr G): deg P <=4} (even, dimension C(10,4)=210) plus {det(V) P(G) exp(-a Tr G): deg P <=4} (odd, dimension 210). This is the complete degree<=4 SO(3)-invariant space in R[G] + det(V)R[G].

**Theorem 1.1 (two-sided K=420 interval certificate; a=21/20, beta=1).**
All 420 generalized Ritz eigenvalues are enclosed in 72 tight rational cluster intervals [lo_c, hi_c] with common denominator 10^7 and width <=10^-7. For every cluster c occupying sorted indices [start_c, start_c+mult_c), exact integer symmetric inertia satisfies
n_-(H - lo_c S) = start_c, n_-(H - hi_c S) = start_c + mult_c,
with S positive definite and H symmetric in each SO(2)-weight block. In particular:
- ground state (even, mult 1): lambda_0 in [8170929/2500000, 32683717/10000000] = [3.2683716, 3.2683717];
- first excited 5-fold cluster (even): lambda_1..lambda_5 in [3002871/625000, 48045937/10000000] = [4.8045936, 4.8045937];
- odd ground state (mult 1): cluster 6, mean 6.975809139;
- parity totals are exactly 210 even + 210 odd; 72 clusters cover indices 0..420.

**Theorem 1.2 (exact beta=1 trace and Omega_allow bounds).**
Using exact rational exponential lower bounds on cluster upper endpoints and upper bounds on cluster lower endpoints over the 419 excited states:
697.351845 < B_420(1)/delta < 697.351916,
specifically B_420_lb/delta_ub = 697.351845805 and B_420_ub/delta_lb = 697.351915540 (9dp), improving the prior provisional a=11/10 K=420 value 696.136142. Consequently
Omega_allow^(420)(1) = log(B_420(1)/delta) lies in (654729/100000, 6547291/1000000) = (6.547290, 6.547291), certified by exact rational log bounds; the prior K=238 a=21/20 value was in (6.543111, 6.543112).

**Theorem 1.3 (all-beta two-sided threshold certificate).**
For every beta>0 let B_420(beta;21/20) = sum_{j=1}^{419} exp(-beta^{-1/3} lambda_j^(420)(1;21/20)) (trial parameter a beta^{2/3} at beta). Then:
- **Failure:** for every beta >= beta_+ = 10^15/11340125438148963 = 0.088182446... (X_+ = 224667/100000, beta_+=1/X_+^3), exact lower bound gives B_420_lb(X_+)/delta_ub = 1.000061690 > 1, so theta(H_cl(beta)) >= B_420(beta) > delta; thus (B^o) fails in the reduced local-chart model for all beta >= 0.088182446. This strictly improves the prior best 441/5000 = 0.0882 by 1.755e-5.
- **Upper sheet:** for every 0 < beta <= beta_- = 10^12/11340579721563 = 0.088178914... (X_- = 22467/10000, beta_-=1/X_-^3), exact upper bound gives B_420_ub(X_-)/delta_lb = 0.999913217 < 1, so the K=420 Ritz criterion is non-failing (B_420<delta). This is not a proof that theta_cl<delta.
- **Bracket:** the K=420 Ritz-criterion crossing lies in [0.088178914, 0.088182446], width 3.53e-6; numerical root from certified bounds is 0.08818098. At the prior threshold beta=441/5000=0.0882, X=224653/100000 gives B_lb/delta_ub = 1.000755904 > 1.

## 2. Exact certification protocol

1. **Exact pencils:** the degree<=4 G-monomial space decomposes into SO(2)-weight blocks of dimensions (36,50,50,28,24,10,8,2,2), total 210 per parity. Exact Wishart moments build integer numerator matrices S/DS, H/DH at a=21/20, beta=1; every block is verified symmetric and S is verified positive definite by exact integer inertia.
2. **Fraction-free inertia and tight brackets:** float eigenvalues propose rational endpoints just below the smallest and just above the largest eigenvalue in each cluster; exact integer symmetric inertia then certifies n_-(H - lo S)=start and n_-(H - hi S)=start+mult with zero zero-pivots. Endpoints are adjusted by 10^-7 ticks until counts match; all 72 clusters have tight width 1e-7.
3. **Exact exponential bounds:** for rational y>0 reduce y=2^k z with 0<z<=1. For z<=1 the 101-term odd alternating Taylor partial sum is a lower bound and the 100-term even partial sum is an upper bound for exp(-z); squaring with directed floor (lower) / ceiling (upper) integer division at fixed Q=10^60 gives integers L,U with L/Q <= exp(-y) <= U/Q. The delta bracket uses the positive Taylor remainder for exp(1/8192)-1; both the certificate bracket and an independent 8-term bracket lie inside (122077763/10^12, 122077764/10^12).
4. **Trace bounds:** for excited cluster c with lambda in [lo_c,hi_c], exp(-lambda) > exp(-hi_c) >= L(hi_c)/Q and exp(-lambda) <= exp(-lo_c) <= U(lo_c)/Q. Summing over 419 excited states and dividing by delta_ub (lower) or delta_lb (upper) yields Theorem 1.2. Log bounds use exact rational atanh series bounds after argument reduction; the 10^-6 window is certified by exact comparisons ratio_lb > exp(654729/100000) and ratio_ub < exp(6547291/1000000).
5. **All-beta scaling and monotonicity:** under V=beta^{-1/3}X, H_cl(beta)=beta^{-1/3}H_cl(1), and the trial parameter a beta^{2/3} at beta maps to a at beta=1, so lambda_j^(K)(beta; a beta^{2/3}) = beta^{-1/3} lambda_j^(K)(1;a) exactly. Rayleigh-Ritz gives E_j(beta)<=lambda_j^(K)(beta;a beta^{2/3}). For beta>=beta_+=1/X_+^3 we have beta^{-1/3}<=X_+, hence exp(-beta^{-1/3}hi_j) >= exp(-X_+ hi_j), so theta>=B_420(beta)>=sum exp(-X_+ hi_j)>delta; one exact check at X_+ certifies all beta>=beta_+. For beta<=beta_-=1/X_-^3 we have beta^{-1/3}>=X_-, hence B_420(beta)<=sum exp(-X_- lo_j)<delta; one exact check at X_- certifies all 0<beta<=beta_-. Rational cube relations beta=1/X^3 are exact.

## 3. Independent verification and audit of prior records

- **Independent re-verification: 26 PASS / 0 FAIL (about 55s).** The checker rebuilds all 18 blocks from scratch, re-verifies symmetry and exact S positive-definiteness, re-runs exact inertia at every lo/hi endpoint of all 72 clusters, checks the fast integer inertia against an independent Fraction LDL^T on small blocks at 40 endpoints, recomputes all trace/threshold/Omega inequalities with an independent fixed-point scale Q=10^50 and different Taylor truncations (81/80 terms), and checks exact rational endpoint relations.
- **Prior K=238 a=21/20 certificate arithmetic:** independent recomputation from its published endpoints gives B238_lb/delta_ub = 694.443767, inside its reported (694.443767, 694.444114), and reproduces ratio>1 at beta=441/5000. Its 237 excited-state count and delta bracket are consistent.
- **Prior provisional K=420 a=11/10 flagged record diagnosed:** (i) the negative independent all-beta ratio reported by its validation script is a checker artifact: an unscaled 101-term alternating Taylor partial sum was used for y=X*h up to 71.605, where the partial sum is -9.80492e26; a properly binary-scaled lower bound is positive and gives ratio 1.000035. (ii) its "bracket widths <= 1e-5" failure is definitional: it stored contiguous partition intervals [prev_hi,hi) rather than tight per-cluster brackets, so widths include eigenvalue gaps (~1.5). The exact inertia counts remain valid but the intervals are loose. (iii) its threshold beta>=0.088206 does not beat 0.0882, and shape a=11/10 is suboptimal compared with a=21/20. The present K=420 a=21/20 certificate supersedes it with beta>=0.088182446 and the tight two-sided threshold bracket.

## 4. Scope and remaining open items

- **Certified:** tight exact K=420 eigenvalue intervals; two-sided beta=1 trace bounds; certified Omega_allow(420,1) interval; all-beta (B^o) failure beta>=0.088182446 and Ritz-criterion upper sheet beta<=0.088178914 in the reduced constant-mode local-chart model.
- **Open:** theta(H_cl)<delta below 0.088178914; compact-quotient analytic transfer; principal holonomy reduction; nonzero-mode determinants; actual 4D SU(2) Wilson (B^o)/(B_tun)/E; mass gap and Clay problem. Consumer theorems must retain all reduced-model scope restrictions.

## 5. Reproducibility

Pure Python 3 standard library, deterministic. From the work package directory: run `cert_k420_opt.py` (about 44s cluster certification + 32s exact certification) and then `verify_k420.py` (about 55s). The script supports `--reuse` to re-emit certificates from the saved clusters. Certified clusters and exact bounds are saved in the accompanying JSON artifacts. Internal engine lineage (exact Wishart/Ritz block builder, fraction-free integer inertia, rational interval utilities) is credited to prior toron-certification work in this workspace; no external unlicensed material was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
