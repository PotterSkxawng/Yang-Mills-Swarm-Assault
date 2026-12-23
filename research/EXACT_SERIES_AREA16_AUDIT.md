# Exact beta^16 coarse activity, area-16 amplitudes and spin-network reduction audit

**Slot:** report (S Scout) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No 4D Wilson/Mass-gap claim is made.

---

## 0. Verdict at a glance

1. **`PROVED` - the last open beta^16 coefficient of the coarse block-map activity is now settled exactly:**
   \[
   E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}
   \boxed{-\frac{3427667\,\beta^{16}}{11415217766400}}+O(\beta^{18}).
   \]
   The recomputation agrees with report's corrected coefficient; report's `OPEN` status for beta^16 is resolved. All-half alone gives `-4103867/11415217766400`; the two mixed-spin cost-16 families contribute `5/169869312` (10/81 x t1^4 t2^6 term) and `1/33554432 = 2^-25` (3/256 x t1^13 t3 term), sum = `+676200/11415217766400`.

2. **`PROVED` - independent exact spin-network reduction evaluator resolves the disputed higher-spin cost-16 amplitudes.**
   `spin_reduce.py` eliminates degree-2 links by exact SU(2) character orthogonality and evaluates remaining single-holonomy reduced networks in the SU(2) representation ring (no Gram/Weingarten, no Chebyshev expansion, no quaternion moments).
   - **Case A** (80 supports, area 10, pattern `rho_{1/2}^4 rho_1^6`, i.e. four half-integer faces and six spin-1 faces + boundary): reduced to two backtracking loops with twoj 1 and 2, factor `1/3888`, final `6/3888 = 1/648` per support; total `80/648 = 10/81`. This **confirms earlier working reports** and refutes report's `612010/531441`.
   - **Case B** (24 supports, area 14, pattern `rho_{1/2}^13 rho_{3/2}`): reduced to four loops on the same unit-square holonomy W, spins `(3/2,1/2,1/2,1/2)`, factor `1/2048`; `int chi_{3/2}(W) chi_{1/2}(W)^3 dW = 1` (multiplicity of trivial in `V_{3/2} x (V_{1/2})^3`); per support `1/2048`; total `24/2048 = 3/256`. This **confirms earlier working reports** and refutes report's `263/2304`.

3. **`PROVED` (finite exact) - full re-evaluation of all 433 all-half orbit representatives in `report/tables/orbit_amps_16_py.csv` with the new evaluator, plus exact orbit-table audit (`verify_orbits.py`).**
   - all 433 evaluated, 0 unsupported/errors; 64-element symmetry group tables: **0 orbit-size mismatches, 0 canonical-rep mismatches, 0 overlaps, sum orbit sizes 20413 = |union|, and union == `full_16.txt` (20413 distinct supports) exactly**, by area `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568}`. (The underlying `full_16.txt` enumeration is inherited from report; independent re-enumeration from scratch was not attempted.)
   - corrected distributions/sums through area 16:
     area 4: `1 x 1/8` = `1/8`; area 8: `16 x 1/128` = `1/8`; area 10: `16 x 1/512 + 80 x 1/128` = `21/32`; area 12: `308 x 1/2048` = `77/512`; area 14: `800 x 1/8192 + 2600 x 1/2048 + 24 x 1/1024` = `89/64`; area 16: `7160 x 1/32768 + 3136 x 1/8192 + 6272 x 1/2048` = `15007/4096`;
   - area-16 supports: 16568 in 339 symmetry orbits; total 433 orbit reps across areas 4..16; weighted total 20413 supports.
   - earlier working reports/report exact agreement on corrected all-half values. Mismatches vs report old table localised to 52 orbit reps (8 at area 12, 36 at area 14, 8 at area 16) as earlier working reports reported; the new evaluator is independent.

4. **Errata reconciliation (all `PROVED` exact where arithmetic):**
   - report `BL_SERIES`: area-12 `235/1536 -> 77/512`, area-14 `1651/1152 -> 89/64`, area-16 `137023/36864 -> 15007/4096`; beta^12/14/16 coefficients corrected as above; mixed amplitudes `612010/531441 -> 10/81`, `263/2304 -> 3/256`. Old beta^16 `-10111943129/24965081255116800` is wrong; the full corrected value is `-3427667/11415217766400` (report).
   - report: all-half and beta^12/14 values stand; its beta^16 `OPEN` caveat is now closed with the exact mixed-spin amplitudes above.
   - report: beta^16 corrected value and MC/exact mixed values stand; the present exact character-reduction proof is independent of the quaternion-moment/MC argument.
   - report evaluator defect/fix `sn_v3` is consistent with the orientation convention used here (we also require oriented signs at all links; all 433 all-half amplitudes reproduce corrected dyadic values). No negative actual-lattice fundamental activity found.

5. **Borel singularity / tolerance audit (`PROVED` algebra + `NUMERICAL` roots; log `logs_verify_kp_borel.txt`):**
   - all finite graph terms have nearest Borel singularity at t=2 (from the exact Bessel ratios); leading-log cumulative coefficient through area 14 + mixed cost 16 is `-688976/pi` (area<=14 `-666704/pi` plus mixed A `-11520/pi`, B `-10752/pi`), reproducing the earlier working reports baseline; **adding the corrected area-16 all-half amplitude sum `15007/4096` (16 odd faces, product `2^16`) gives a new cumulative cost<=16 leading-log coefficient `-8372560/pi`** (no cancellation; nearest singularity still exactly t=2).
   - KP roots with the full corrected beta^16 series: Bessel cost<=14 **1.217070194003**; Bessel cost<=16 all-half only **1.210651916718**; Bessel cost<=16 full corrected (including mixed A 10/81 and B 3/256) **1.210644708592**; beta-Taylor order 14 **1.206637410709**; beta-Taylor order 16 full **1.206712009652**. Root sequence still oscillates; all remain optimistic single-polymer scales, not convergence proofs.
   - report's Rouché certification of truncated `Z_k` zeros/poles (radius `1.6053-1.6512` in beta for M14; [2/2] positive poles 2.025-2.244) remains the certified tolerance baseline; no contradiction found. Corrected E_c1 Padé poles through beta14 (report) span |beta| ~1.2799-1.5683 (`NUMERICAL`), not a rigorous radius.

## 1. Exact method (new evaluator)

Given loops (cyclic link-sign lists) and integer `twoj=2j` labels, eliminate any link appearing exactly twice:
- two distinct loops `[l, T1]` and `[l^{-1}, T2]`: `int chi_j(U T1) chi_j(U^{-1} T2) dU = chi_j(T1 T2)/(2j+1)`;
- same loop `[l, T1, l^{-1}, T2]`: `int chi_j(U T1 U^{-1} T2) dU = chi_j(T1) chi_j(T2)/(2j+1)` (empty path has character dim `2j+1`).
Loops sharing a degree-2 link with unequal spins give zero. Remaining reduced networks for the coarse-activity supports are either backtracking loops (identity holonomy -> dim each) or powers/cyclic conjugates of one holonomy W; then `int prod_i chi_{j_i}(W) dW` is the multiplicity of spin 0 in `otimes_i V_{j_i}`. All arithmetic is exact `Fraction`; finite vertex-closure assertions verify every splice.

## 2. Files / reproducibility

- `[internal archive]` - this report.
- `[internal archive]` - exact reduction evaluator (pure stdlib).
- `[internal archive]` - single-square character-orthogonality checks, case A/B exact checks, all 433 all-half orbit reps (all PASS).
- `[internal archive]` - exact series/build through beta^16; compares report, report, report.
- `[internal archive]` - corrected KP roots + Borel leading-log check (log `logs_verify_kp_borel.txt`).
- `[internal archive]` - 64-symmetry orbit-size, disjointness, canonical-rep and `full_16.txt` coverage audit (log `logs_verify_orbits.txt`).
- `[internal archive]`, `test_reduce.py`, `test_cube.py`, `test_evaluators.py`, `rerun_mc.py`, `check_mc_label.py`, `test_mc_toy.py` - reduction development and MC/evaluator diagnostics.

## 3. OPEN / blockers

- All finite arithmetic through beta^16 is settled; actual-Wilson strong-coupling convergence remains limited by the fine-animal majorant (`beta <= 0.018268`); KP scale ~1.21 is an optimistic single-polymer scale, not convergence.
- No actual-Wilson theorem or mass-gap claim is made. Full beta^18+ amplitudes and independent area-16 support enumeration beyond the 433 orbit reps were not attempted here (`OPEN`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
