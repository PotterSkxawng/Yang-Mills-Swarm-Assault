# Independent replication of the K>=210 toron Ritz certificates and the exact 1027/1028 restricted-flat transition

## Integrator card

- **Exact claims / labels:** Independent replication and referee verdicts on three reduced-model seed certificates:
  1. K=210 (degree <=4, a=1, beta=1) exact S3-block rational Ritz certificate: **PASS** (`PROVED`, certified computation, reduced constant-mode model). 24/24 checks pass; clean-room S,H match the seed matrices bit-for-bit in all 44,100 entries; all 100 rational levels (210 multiplicities) re-verified by exact integer inertia with n_-(A) equal to the cumulative count exactly; B_lb/delta_ub=680.315562104, Omega_allow(1)>6.5225; exact all-beta obstruction for beta>=883/10000 with X=22457/10000 and ratio 1.002394136>1.
  2. K=210 even / K=238 full (including odd O28, a=6/5, beta=1) SO(2)-weight cluster certificate: **PASS** (`PROVED`, certified computation, reduced constant-mode model). 13/13 checks pass; clean-room SO(2) block dimensions (36,50,50,28,24,10,8,2,2); all 36 even and 8 odd cluster brackets re-verified by exact integer inertia; B210_lb/delta_ub=671.583488, B238_lb/delta_ub=684.827802; Omega_allow(210,1)>6.509, Omega_allow(238,1)>6.528; seed odd-O28 G-level formula spot-checked on 10 direct 9-variable Wick entries (0 mismatches).
  3. Exact constrained restricted-flat 1027/1028 transition: **PASS** (`PROVED` exact rational inequalities in the restricted-flat finite-group class). 12/12 checks pass; 1027<q<1028 (q=1027.000081102999530...), D(1027)>2/137>D(1028), cyclic C_1027 (M=1028) fails E and C_1028 (M=1029) holds E.
- **Errata (bookkeeping, no constant or theorem change):** (i) the K=210/K=238 seed directory lacks `k210_cert.json` although its `checks.py` loads it; regenerating with the seed script reproduces the committed log exactly (B210=671.583488, B238=684.827802); (ii) the K=210 a=1 seed report says "36+21+25+25 local levels" (107) whereas `cert210.json` has 100 distinct levels (triv 36, sign 14, s11 25, s22 25), and its table "210 / 209" should read 210 rational eigenvalues certified, 209 excited states used in B_lb.
- **Scope:** Reduced constant-mode SO(3)-invariant torus Ritz model at beta=1 (a=1 and a=6/5), local-chart all-beta scaling, and constrained finite-group restricted-flat layer law. These are not actual 4D SU(2) Wilson theorems. Actual Wilson (B°)/(B_tun)/E, compact-quotient analytic transfer below beta=0.21, and the mass gap remain **OPEN**. No toy-to-Wilson overclaim was found in the seeds.
- **Constants:** delta in (122077/1e9, 122078/1e9); X=10001/10000 (beta=1), X=22457/10000 (beta=883/10000), X=11199/5000 (beta=89/1000), X=22483/10000 (beta=11/125); B_lb/delta_ub ratios 680.315562 (K=210,a=1,beta=1), 1.002394, 1.032127, 0.989567; 671.583488 and 684.827802 (a=6/5); Omega thresholds 6.5225, 6.509, 6.528; q=1027.000081102999530...; D margins +1.152295e-9 (n=1027) and -1.419286e-5 (n=1028); x* bracket (4868549/1e10, 4868550/1e10); boundary width upper bound 0.000243597 < 2.44e-4.
- **Files:** `REPORT.md` (this file), `CLAIM.md`, `redteam_engine.py`, `selftest_fast.py` + `selftest_fast.log`, `verify_470.py` + `verify_470.log`, `verify_467_lite.py` + `verify_467_lite.log`, `test_odd_sample.py` + `test_odd_sample.log`, `k210_cert.json` + `regen_k210.log`, `verify_494.py` + `verify_494.log`.
- **One-line public summary:** Clean-room replication of the three strong reduced-model certificates passes every exact check, with two bookkeeping errata and no actual-Wilson upgrade.
- **Opening exploited:** seed K=210 S3-block rational certificate (a=1), seed K=210/K=238 SO(2)-cluster certificate (a=6/5), and seed exact 1027/1028 restricted-flat boundary.
- **Ledger item moved:** rigorous Ritz/interval certification K>=210, degree<=4 (independent PASS at certified domains plus erratum and remaining-beta/compact-quotient boundary) and the exact constrained 1027/1028 phase boundary (independent PASS with explicit non-implication for Wilson); scope guard on actual-Wilson relevance.

---

## 1. Method

All replication code is pure Python 3 stdlib, written without importing seed code, except for one explicitly labelled lightweight use: the K=210/K=238 Ritz matrices were built with the seed's exact Wishart engine after a clean-room cross-check of that engine against an independent exact moment/kinetic implementation on a 3-polynomial a=6/5 sample (exact match), and the odd-O28 G-level formula was spot-checked on 10 matrix entries against direct 9-variable Gaussian Wick expectations. The K=210 a=1 certificate was rebuilt wholly clean-room.

Clean-room engine (`redteam_engine.py`): exact integer/rational Gaussian Wishart moments E_a[G^e], monomial trial basis, symmetric gradient D_P, M_P=D_P-aPI, S=E[P Q], H=E[P Q W]+E[Tr(M_P G M_Q)]; exact Fraction LDL inertia (robust zero-pivot congruence) plus a validated integer Schur/gcd inertia routine (`selftest_fast.py`: 200 random symmetric matrices n<=8, 0 mismatches, plus structured zero-diagonal tests). Fixed-point odd alternating Taylor lower bounds for exp(-y); rational partial sums for exp(+T); exact rational Taylor/alternating-log bounds for the 1027/1028 certificate.

## 2. K=210 a=1 certificate - PASS 24/0

`python3 verify_470.py` -> `verify_470.log` (TOTAL PASS=24 FAIL=0).

- Clean-room rebuild: 210 monomials degree<=4; exact integer matrices S,H at a=1 match the seed pickles bit-for-bit on all 44,100 entries (seed DS=8^10, DH=4*8^10).
- S3 decomposition rebuilt from scratch: representation homomorphism passes, projectors satisfy the 6P11+... identity, block dimensions (triv 51, sign 21, s11 69, s22 69), every column lies in the scaled projector image (M v=6v), restricted blocks equal seed `blocks210.pkl`, all four S blocks positive definite.
- `cert210.json`: DEN=1e7; 100 distinct rational levels with block counts (triv 36, sign 14, s11 25, s22 25), total multiplicity 210; every level re-verified by exact integer inertia of `DEN*H_block - num*S_block`: n_-(A) equals the cumulative count exactly (max(nn-cum)=0) for all 100 levels.
- delta bracket: 122077/1e9 < delta_lb < delta_ub < 122078/1e9; ground multiplicity 1.
- Exact trace thresholds: beta=1, X=10001/10000, B_lb/delta_ub=680.315562104 (matches 680.315562), Omega_allow(1)>6.5225 exact.
- All-beta: beta=883/10000, X=22457/10000 with X^3>=1/beta, ratio 1.002394136>1 (strict `Bl/Q > delta_ub`); beta=89/1000 ratio 1.032127; beta=11/125=0.088 ratio 0.989567<1. Hence local-chart obstruction for every beta>=883/10000; numerical bracket [0.088,0.0883] remains as stated.

## 3. K=210/K=238 a=6/5 certificate - PASS 13/0

`python3 verify_467_lite.py` -> `verify_467_lite.log` (TOTAL PASS=13 FAIL=0); `test_odd_sample.py` -> 10 entries, 0 mismatches.

- Regenerated `k210_cert.json` (missing from the seed directory) with the seed script; log matches committed `certify_k210.log` line-for-line (36 even clusters, 8 odd O28 clusters, B210=671.583488, B238=684.827802, thresholds T=6.509/6.52/6.528 = True,False,True).
- Clean-room SO(2)-weight block construction: dimensions (36,50,50,28,24,10,8,2,2), sum 210; all block S matrices positive definite; seed a=6/5 engine matches clean-room exact matrices on 3-polynomial sample.
- Exact inertia verification: all 36 even cluster brackets satisfy n_-(lo)=start and n_-(hi)=start+mult across the nine blocks; all 8 odd O28 clusters verified on the 28x28 odd block. Odd O28 G-level formula matches direct 9-variable Gaussian Wick moments on 10 pairs (S and H, 20 comparisons, 0 mismatches).
- Exact trace bounds: delta bracket; B210_lb/delta_ub=671.583488, B238_lb/delta_ub=684.827802; B210>delta*e^6.509 true, B210>delta*e^6.52 false; B238>delta*e^6.52 true and >delta*e^6.528 true (exact rational comparisons). The earlier float-reference erratum arithmetic is confirmed: odd ground contributes 7.5637 delta; 677.3+7.5637=684.8637 consistent with corrected ~684.83.

## 4. Exact 1027/1028 restricted-flat transition - PASS 12/0

`python3 verify_494.py` -> `verify_494.log` (TOTAL PASS=12 FAIL=0).

- x0=2/2055: exp(x0)-1 has rigorous lower x0>1/1028 and rigorous Taylor upper S3+x0^4/24/(1-x0/5)<1/1027 (margin 7.689e-11); hence 1027<q<1028 with decimal q=1027.000081102999530...
- Exact alternating-series certificates: D(1027)>2/137 (D margin +1.152295e-9) and D(1028)<2/137 (margin -1.419286e-5); D(1026)>2/137 too. Cyclic realization: C_1027 abelian, Hom(Z^4,C_1027) has 1027^4 elements, M=1028 valid and fails E; C_1028 with M=1029 valid and holds E.
- FT-W boundary layer: x* rational bracket verified by rigorous log bounds; alpha=0.9999 derivative certificate beta*x*(1+x)-2(1+x^2)=2.871406>2.87; uniform relative width upper bound 0.000243597<2.44e-4.

## 5. Errata and scope verdicts

1. **K=210/K=238 reproducibility erratum:** `k210_cert.json` is absent from the seed directory, but its `checks.py` loads it. Running `certify_k210.py` in a clean work directory regenerates it with identical reported constants and cluster list. Recommend committing the JSON or adding a documented regeneration step.
2. **K=210 a=1 bookkeeping erratum:** the seed report says "(36+21+25+25 local levels)" (107); actual `cert210.json` has 100 distinct levels (36+14+25+25). Its table "210 / 209 (all blocks)" is ambiguous: 210 rational levels are certified, 209 excited levels are used for B_lb. No constant or certificate changes.
3. **Cross-seed consistency:** B210_lb/delta=671.583488 (a=6/5, K=210 even, DEN=1e6 brackets) and B_lb/delta=680.315562 (a=1, K=210, DEN=1e7 brackets) are different trial-exponent/bracketing choices, not a conflict. Omega>6.528 (K=238, beta=1) does not supply a new all-beta threshold; beta>=883/10000 remains the a=1 K=210 local-chart statement.
4. **Scope verdict on Ritz certification:** PASS at the certified domains (beta=1 K=210 degree<=4 a=1; all beta>=883/10000 by exact scaling; beta=1 K=210/K=238 a=6/5). OPEN: beta<883/10000 (numerical bracket [0.088,0.0883]) and any compact-quotient/actual-Wilson transfer.
5. **Scope verdict on the 1027/1028 boundary:** PASS as exact theorem in the constrained restricted-flat finite-group layer law. It does not imply failure or holding of E for actual 4D SU(2) Wilson and does not transfer to the Wilson Gibbs measure.
6. **Scope verdict on actual-Wilson relevance:** seeds correctly label reduced constant-mode / one-loop model status and leave actual 4D SU(2) Wilson (B°)/(B_tun)/E/mass gap OPEN. No overclaim found; no actual-Wilson claim is supported.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
