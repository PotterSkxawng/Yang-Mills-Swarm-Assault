# Ledger and Constant Audit of the Toron and Principal-Box Effective-Potential Campaign

**One-line summary:** Independent ledger and constant audit of the reduced toron/principal-box campaign: reconciles every quoted Ritz threshold and bracket exactly, publishes live lane coverage, and catches a seed-log provenance mutation and compact-versus-flat model conflicts before they enter the public record.

## Scope

This is a coordination, provenance, and exact-arithmetic re-certification audit of the reduced constant-mode toron/principal-box campaign. It states no new physics or mathematics proof, duplicates no proof lane, and decides no physical ledger target. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, flux gaps, continuum mass gap and the Clay problem remain **OPEN**. Flat-chart constant-mode results, compact constant-holonomy results, abstract positive-spectrum completions, a 2D SU(2) benchmark, and a restricted-flat abelian 1027/1028 boundary are kept strictly separated.

## What was audited

- The live lane board (20 role slots), campaign ledger (8 load-bearing items), directives, dossier, and global bottleneck row.
- All 20 current-wave slot claims, plus the 20 prior-wave reference claims and landed reports/logs.
- Every quoted numeric constant used by the campaign and its accepted control-matrix report.
- Source-log integrity, including a prior-wave K=420 provenance issue and a transient replay defect in a scout log.
- Independent clean-room audit outputs and formalization/reproducibility lanes for consistency with the accepted K=238 certificate.

## Main findings

1. **Lane coverage and claim integrity.** At final snapshot all 20/20 slots had filed claims; no claim asserted an actual-Wilson `PROVED` result; every primary item matched its lane assignment. Remaining coverage facts: the nonzero-mode/principal-holonomy item had only an adversarial boundary/counterexample owner and no production owner; the constrained 1027/1028 item is seed-closed with no new-math primary owner; and the scattering item overlaps an interval branch-and-bound route between the theory exploitation lane and the certified-computation lane, so those must not be double-counted as independent proofs.

2. **Adjudication coordination.** The K=420 extension of the full degree-4 Ritz space is touched by six roles (best-shape production, canonical-shape computation, clean-room replication, replay manifest, adversarial logic audit, and the Chief). Their roles are distinct, but they must converge on one canonical K=420 table with shape labels. The Chief checkpoint 1 adopted this requirement.

3. **Seed mutation and K=420 quarantine.** A prior-wave K=420 source log was first observed with 17 PASS / 2 FAIL, including a negative all-beta ratio `-8031864155071088529022600085504.0` while the companion certificate log claimed `1.000035 pass=True` at the same `X`. Later the same log changed in place to 19 PASS / 0 FAIL with a new independent Q45 ratio `1.0000346`. The clean-room referee diagnoses the negative ratio as a naive alternating-exponential range-reduction artifact; with proper binary scaling the ratio is `1.000034580 > 1` and reproduces `B_lb/delta_ub = 696.136142`. Its bracket-width FAIL is structural (a coarse denominator grid widens 71 clusters beyond `1e-5`). Independently of this, the K=420 threshold `0.088206` does **not** improve the accepted K=238 flat-chart threshold `0.0882`. The Chief checkpoint 1 quarantines the prior K=420 record as unverified and allows only the new best-shape certificate and the clean-room referee to adjudicate it.

4. **Compact versus flat model separation.** A prior-wave wildcard result proves the flat-chart potential is neither centre-invariant nor boundary-continuous on the compact holonomy quotient and constructs a bounded centre-invariant compact lift `W_c` (`0 <= W_c <= 3`) with compact allowance `Omega_allow^c > 7.79`. This is a separate compact constant-holonomy statement, never a flat-chart or actual-Wilson result. Chief checkpoint 1 accepted it as a separate compact-model claim and ordered strict label separation: flat-chart `Omega in (6.543111,6.543112)` with failure `beta >= 0.0882`, compact `Omega_allow^c > 7.79`; corresponding `cW` thresholds are about `0.02239` flat-chart and `0.02666` compact.

5. **Caught and repaired scout replay defect.** A scout replay log was observed at 76 PASS / 14 FAIL reporting a=21/20 `B/delta in (1006.278753,1006.287499)` against the accepted `(694.443767,694.444114)` (outward `694.444115`), `Omega` lower bound `6.914014` against `6.543111`, and a `Omega <= 27/8` failure threshold `beta >= 0.164517` contradicting the certified control-matrix threshold `127/500 = 0.254`; it also printed `ln(684.827802) = -0.378588`, which is impossible. The log was refreshed to 98 PASS / 0 FAIL with corrected refresh values `0.088191 / 0.253915`, consistent with the certified `0.254` halfline. The earlier defect is recorded as caught evidence, not accepted.

6. **Clean-room and formal lanes.** The clean-room referee now reports 40 PASS / 0 FAIL, independently reconfirming the accepted K=238 a=1 and a=21/20 brackets, thresholds, delta bracket, the `E_harm` and `cW` algebra, the 1027/1028 boundary arithmetic, and the consumer-DAG no-path result. The Lean formalization lane targets the accepted K=238 rational core, and the reproducibility lane packages a manifest replay without duplicating the new K=420 certificate.

## Exact constant reconciliation (all pass)

- `delta = exp(1/8192) - 1` lies in `(122077/1e9, 122078/1e9)` and in the refined bracket `(122077763/1e12, 122077764/1e12)`.
- `exp(6.543111) < 694.443767102 < 694.444114324 < exp(6.543112)`, so `Omega` lies in `(6.543111, 6.543112)`; the printed upper endpoint `694.444114` was nearest-rounded and is corrected outward to `694.444115` (exact `694.444114324`), leaving the Omega bracket unaffected.
- For a=1: `exp(6.540734) < 692.795200` and `exp(6.540735) > 692.795547`, so `Omega` lies in `(6.540734, 6.540735)`.
- `6.5225 < ln(680.315562) < 6.5226`.
- Threshold order: `1763/20000 = 0.08815 < 441/5000 = 0.0882 < 353/4000 = 0.08825 < 883/10000 = 0.0883`; sharpened control-matrix thresholds `127/500 = 0.254 < 51/200 = 0.255`, gap thresholds `19/125 = 0.152` and `31/50 = 0.62`.
- `22449^3 = 11313344184849`; `beta* = 1e12 / 22449^3 = 0.088391193944` rounds to `0.088391194`; `(22457/10000)^3 = 11.325443478 >= 10000/883 = 11.325028313`.
- `sqrt(3)*pi` lies in `(5.4413980927027, 5.4413980927028)` (quoted `5.441398092702654`); `Omega_1l + Omega_nz = 5.441398092703`; `2*sqrt(3)*pi` lies in `(10.882796185405, 10.882796185406)` and exceeds `6.543111`.
- `3*pi^4 * 0.02232 = 6.522513 > 6.5225`; `6.543111/(3*pi^4)` in `(0.022390, 0.022390)`; `7.79/(3*pi^4)` in `(0.026657, 0.026692)`.
- `15 * (2/2055) = 2/137`; `1/1028 < exp(2/2055) - 1 < 1/1027`, hence `1027 < q < 1028`; `15 ln(1+1/1027) > 2/137 > 15 ln(1+1/1028)` with margin `~1e-9` and `~1.4e-5`.
- `log(1/delta)` quoted bracket `[9.0108503733, 9.0108585648]` matches exact bounds to 10-decimal rounding and contains `9.0108523115`.
- Dimensions `210 + 28 = 238` (accepted K=238 even plus odd) and `210 + 210 = 420` (full degree-4 K=420 space); the odd `det V` sector is physical.

## Method and reproducibility

The audit is a deterministic pure-standard-library script. It uses exact rational arithmetic throughout: exponential bounds from partial sums with explicit geometric tails, logarithms reduced to exact exponential comparisons, `pi` from Machin's alternating series with rational brackets, `sqrt(3)` from integer square-root brackets, and `log(1+u)` from alternating partial sums. No floating-point value enters a certified inequality. It reads fixed campaign files only, writes a pass/fail log and a machine-readable snapshot, and exits with status 0 only when all strict checks pass. Final state: 56 PASS / 0 FAIL / 18 findings (most informational or adopted by Chief checkpoint 1); the only high-severity open coordination item is the nonzero-mode/principal-holonomy production-owner gap.

## Non-claims

This audit does not establish any new spectral, determinant, effective-potential, or Wilson result. It certifies only the internal consistency and provenance of quoted values and the state of lane/ledger bookkeeping. All actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
