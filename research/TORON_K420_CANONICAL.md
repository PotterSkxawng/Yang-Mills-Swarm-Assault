# Exact canonical K=420 Ritz interval certificates for the constant-mode toron model

## Integrator card

- **Exact claim / label:** `PROVED` (certified exact computation, reduced flat-chart constant-mode model): the full SO(3)-invariant degree<=4 Ritz space K=420 = 210 even P(G)e^{-a Tr G} + 210 odd det(V)P(G)e^{-a Tr G} (deg P <= 4, G=VV^T) is certified at the canonical shapes a=1, a=21/20 and a=11/10 by exact two-sided rational inertia/Sylvester brackets for all 420 eigenvalues in 72 clusters (denominator 10^6, maximum cluster width 3e-6), exact two-sided beta=1 trace ratios and Omega_allow intervals, exact two-sided all-beta threshold brackets, and an exact rational sector table. Standalone certificate JSON files store all 18 exact integer block pencils per shape; an independent verifier rebuilds every shifted pencil from the stored matrices and checks all 144 split points per shape, with tamper tests.
- **Scope:** reduced constant-mode SO(3)-invariant toron Hamiltonian H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V), W=e_2(VV^T), local chart. Actual 4D SU(2) Wilson (B^o)/(B_tun)/E and the Clay mass gap remain `OPEN`.
- **Constants:** delta = exp(1/8192)-1 with 122077763/10^12 < delta < 122077764/10^12. a=1: B420(1)/delta in (695.968927792, 695.971015702), Omega_allow(1) in (6.545305015, 6.545308015), all-beta bracket [441/5000, 8821/100000] = [0.088200, 0.088210]. a=21/20: B420(1)/delta in (697.350851607, 697.352943662), Omega_allow(1) in (6.547288658, 6.547291658), all-beta bracket [4409/50000, 8819/100000] = [0.088180, 0.088190]; certified (B^o) failure for every beta >= 8819/100000 = 0.08819 (strictly below the prior K=238 value 0.0882), certified Ritz-criterion non-failure sheet for 0 < beta <= 4409/50000 = 0.08818. a=11/10: B420(1)/delta in (696.136142104, 696.138230516), Omega_allow(1) in (6.545545248, 6.545548248), all-beta bracket [441/5000, 8821/100000], reproducing the prior single-shape K=420 headline 696.136142 and confirming its threshold 0.088206 does not beat 0.0882.
- **Files:** `REPORT.md`, `cert_k420_canonical.py`, `cert.log` (30 PASS / 0 FAIL), `verify_certs.py`, `verify.log` (30 PASS / 0 FAIL), `cert_k420_a1.json` (0.30 MB), `cert_k420_a21_20.json` (0.52 MB), `cert_k420_a11_10.json` (0.46 MB), `summary.json`, `CLAIM.md`.
- **One-line public summary:** Exact canonical-shape K=420 rational inertia certificates for all 420 degree<=4 SO(3)-invariant constant-mode toron Ritz eigenvalues, with two-sided beta=1 and all-beta threshold brackets, certified sector table, and standalone exact-matrix certificates.
- **Opening exploited:** accepted prior-wave K=238 two-sided certificate (210 even + 28 odd, threshold 0.0882) and the flagged single-shape K=420 provisional certificate at a=11/10 (threshold 0.088206 > 0.0882); the prior-wave parity erratum that odd O210 states are physical; no canonical-shape K=420 two-sided table or standalone exact-matrix certificate existed.
- **Ledger item moved:** C03-L1 (rigorous Ritz/interval certification K >= 210, degree <= 4, all-beta, exact rational inertia/Sylvester certificates): canonical-shape full degree-4 K=420 table certified; best canonical certified failure threshold improves to beta >= 8819/100000 = 0.08819 at a=21/20; actual-Wilson transfer remains `OPEN`.

## 1. Main theorem (PROVED, certified exact computation, reduced constant-mode model)

Let G=VV^T and let the K=420 trial space consist of P(G)e^{-a Tr G} with P a polynomial of degree <= 4 in the six independent entries of G (even sector, dimension C(10,4)=210) and det(V)P(G)e^{-a Tr G} with deg P <= 4 (odd sector, dimension 210). These are all SO(3)-invariant polynomial-Gaussian states of G-degree <= 4 in both parities. Let lambda_j^(420)(beta;a) be the sorted generalized Ritz eigenvalues.

**Theorem 1.1 (exact two-sided K=420 interval certificate at a=1, 21/20, 11/10, beta=1).**
For each a in {1, 21/20, 11/10}, the 420 Ritz eigenvalues are partitioned into 72 multiplicity clusters occupying consecutive sorted indices [start_c, start_c+mult_c) and enclosed by exact rational intervals [lo_c, hi_c) with denominator 10^6, maximum width 3e-6, such that exact integer symmetric inertia gives n_-(H - lo_c S) = start_c and n_-(H - hi_c S) = start_c + mult_c for every cluster. Each shape has 144 distinct exact split points; parity totals are 210 even + 210 odd; the unique ground cluster has even multiplicity 1.

**Theorem 1.2 (exact beta=1 trace and added-potential allowance).**
With B_420(a) = sum over the 419 excited Ritz levels of exp(-lambda_j^(420)(1;a)) and Omega_allow(a) = log(B_420(a)/delta):

| a | B_420(1)/delta lower | B_420(1)/delta upper | Omega_allow(1) lower | Omega_allow(1) upper |
|---:|---:|---:|---:|---:|
| 1 | 695.968927792 | 695.971015702 | 6.545305015 | 6.545308015 |
| 21/20 | 697.350851607 | 697.352943662 | 6.547288658 | 6.547291658 |
| 11/10 | 696.136142104 | 696.138230516 | 6.545545248 | 6.545548248 |

By the inherited min-max comparison, any bounded SO(3)-invariant added potential with oscillation below 6.547288 cannot lift (B^o) at beta=1 in the reduced model at a=21/20.

**Theorem 1.3 (all-beta two-sided threshold bracket).**
Under V = beta^{-1/3} X, lambda_j^(420)(beta; a beta^{2/3}) = beta^{-1/3} lambda_j^(420)(1;a), and for rational X_+ with X_+^3 >= 1/beta one has sum_j exp(-X_+ hi_j) <= B_420(beta;a) <= theta(H_cl(beta)), monotone in beta; for X_- with X_-^3 <= 1/beta one has B_420(beta;a) <= sum_j exp(-X_- lo_j), also monotone. Exact checks yield:

| a | Ritz-criterion upper sheet (B_420 < delta) | certified (B^o) failure sheet (B_420 > delta) | float root beta_c |
|---:|---|---|---:|
| 1 | 0 < beta <= 441/5000 = 0.088200 (B_ub/delta_lb = 0.999682635) | beta >= 8821/100000 = 0.088210 (B_lb/delta_ub = 1.000072363) | 0.08820775 |
| 21/20 | 0 < beta <= 4409/50000 = 0.088180 (B_ub/delta_lb = 0.999966262) | beta >= 8819/100000 = 0.088190 (B_lb/delta_ub = 1.000356116) | 0.08818098 |
| 11/10 | 0 < beta <= 441/5000 = 0.088200 (B_ub/delta_lb = 0.999793527) | beta >= 8821/100000 = 0.088210 (B_lb/delta_ub = 1.000183284) | 0.08820510 |

At a=21/20 the full degree-4 K=420 certificate improves the certified failure threshold from the prior K=238 value 441/5000 = 0.0882 to 8819/100000 = 0.08819. The small-beta sheet is certified non-failure of the Ritz criterion B_420 < delta, not a proof that theta(H_cl) < delta. Arbitrary-shape global optimization beyond the canonical shapes is left to a separate lane; this work makes no best-shape claim.

**Theorem 1.4 (certified exact two-sided sector table).**
For each listed beta, exact X_lb = ceil grid / X_ub = floor grid give B_420(beta;a)/delta intervals:

| beta | a=1 interval | a=21/20 interval | a=11/10 interval |
|---:|---|---|---|
| 1/20 | (1.000820020e-01, 1.000877100e-01) | (1.001869248e-01, 1.001926389e-01) | (1.001013715e-01, 1.001070804e-01) |
| 1/10 | (1.579276829, 1.579365632) | (1.581091264, 1.581180173) | (1.579422472, 1.579511280) |
| 1/2 | (1.599290572e+02, 1.599384208e+02) | (1.601469222e+02, 1.601562998e+02) | (1.598651293e+02, 1.598744891e+02) |
| 1 | (6.959689278e+02, 6.959710157e+02) | (6.973508516e+02, 6.973529437e+02) | (6.961361421e+02, 6.961382305e+02) |
| 2 | (2.457840235e+03, 2.458003339e+03) | (2.467443626e+03, 2.467607742e+03) | (2.465789208e+03, 2.465953463e+03) |
| 10 | (2.533244051e+04, 2.533449122e+04) | (2.570740044e+04, 2.570949549e+04) | (2.591769473e+04, 2.591981948e+04) |
| 89/1000 | (1.033691522, 1.033749718) | (1.034858056, 1.034916320) | (1.033804868, 1.033863068) |
| 883/10000 | (1.003846699, 1.003903221) | (1.004978171, 1.005034759) | (1.003957895, 1.004014420) |

## 2. Exact certification protocol

- **Exact invariant space/block basis.** The 210 even monomials of degree <= 4 in the six entries of G are split by SO(2) subset SO(3) weights into blocks of dimensions (36, 50, 50, 28, 24, 10, 8, 2, 2), each parity totaling 210; exact Gaussian elimination over Q verifies the 210 selected polynomials are linearly independent and span the monomial space. The odd sector applies det(V) to the same 210-dimensional basis, giving 420 states in 18 blocks total.
- **Exact Wishart/Ritz pencils.** Integer numerator matrices S_int, H_int with rational entries S_int/DS, H_int/DH are built from exact Gaussian moments for rational a=p/q. Every block S is verified positive definite by exact integer inertia and every S,H is symmetric, so n_-(H - mu S) equals the exact number of generalized eigenvalues below mu.
- **Two-sided inertia/Sylvester brackets.** For each cluster and independent lower/upper endpoint mu = num/10^6, the integer symmetric pencil A = 10^6 DS H_int - num DH S_int is tested by fraction-free symmetric congruence with positive-gcd rescaling; the elimination computes the exact inertia (Sylvester law) and returns n_-(A) = start (lower) or start+mult (upper) with zero nullity. All 420 eigenvalues are bracketed in 72 clusters per shape; maximum bracket width is 3e-6 and no rational split hits an eigenvalue.
- **Exact exponential/delta bounds.** exp(-y) is bounded by odd 101-term (lower) and even 100-term (upper) rational Taylor partial sums after binary scaling y=2^k z with z<=1, using floor/ceiling integer division at Q=10^50; delta has exact rational bracket 122077763/10^12 < delta < 122077764/10^12. Omega bounds use exact atanh-series logarithm intervals.
- **Standalone exact-matrix certificates.** Each `cert_k420_*.json` stores all 18 exact integer S,H,DS,DH blocks, cluster endpoints, split counts, delta bracket, ratio bounds, all-beta bracket and sector rows. `verify_certs.py` does not import the moment engine: it rebuilds every shifted matrix from stored integers and rechecks every split-point inertia count (144 per shape), checks every stored S positive definite and symmetric, checks exact beta=1 ratio bounds by direct Fraction Taylor sums, cross-checks all small blocks against an independent Fraction LDL elimination, and rejects three tamper tests per shape. Result: 30 PASS / 0 FAIL.

## 3. Prior single-shape K=420 cross-check and adjudication

At a=11/10 the E1 run reproduces the prior provisional certificate: 72 clusters, B_lb/delta_ub = 696.136142 (exact two-sided bracket (696.136142104, 696.138230516)), Omega_allow in (6.545545248, 6.545548248), and float crossing 0.08820510. Its certified all-beta bracket is [441/5000, 8821/100000] = [0.088200, 0.088210], so the prior X=224647/100000 = 0.088206 orientation is consistent (smaller X gives larger sum; larger X gives smaller sum), but it does not improve the prior accepted K=238 threshold 0.0882. No arithmetic error was found in the stored prior certificate; the audit flag is confirmed as a priority/ceiling issue, not a sign error. The full degree-4 K=420 space adds 182 physical odd states beyond the 28 odd states of K=238; the canonical a=21/20 run certifies the improved threshold 0.08819.

## 4. Scope, consumer bridge, and remaining OPEN

- **Proved:** exact two-sided K=420 eigenvalue brackets at three canonical shapes; exact beta=1 trace/allowance intervals; exact all-beta threshold brackets; exact rational sector table; standalone matrix certificates verified without the generator.
- **Consumer constants:** improved canonical K=420 constants Omega_allow(1) > 6.547288 at a=21/20, closure of the K=238-to-K=420 odd-parity gap, and (B^o) failure for every beta >= 0.08819 in the reduced flat-chart model. These feed compact-quotient transfer, added-potential min-max budgets, and principal-box spectral bookkeeping.
- **OPEN:** arbitrary-shape global optimization beyond the canonical table (companion lane), compact-quotient analytic transfer below beta ~0.21, nonperturbative one-loop/nonzero-mode potentials, global V_nz sign, actual 4D SU(2) Wilson (B^o)/(B_tun)/E, flux sectors, and mass gap. No actual-Wilson statement is claimed.

## 5. Reproducibility and credits

Pure Python 3 stdlib, deterministic. From the work package directory:
- `python3 cert_k420_canonical.py > cert.log` (about 2.5 minutes; 30 PASS / 0 FAIL; writes `cert_k420_a1.json`, `cert_k420_a21_20.json`, `cert_k420_a11_10.json`, `summary.json`).
- `python3 verify_certs.py > verify.log` (30 PASS / 0 FAIL; standalone exact-matrix/tamper verification).

Internal lineage credited: exact Wishart/Ritz engine, SO(2) block basis, fraction-free symmetric inertia, and rational interval utilities from the prior-wave toron certification line, copied read-only into `lib/` and `blocks_lib.py`. No external unlicensed material was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
