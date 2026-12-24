# Independent Audit of the Alternate-Framework Seed Certificates and Campaign Ledger

**Scope:** documentary and computational audit of the exact seed certificates and active lanes in the alternate-framework moonshot campaign. No new theorem about four-dimensional SU(2) Wilson lattice gauge theory is claimed; existence, mass gap, continuum limit, and the Clay problem remain open. All audited results are exact model-class or finite/single-plaquette results.

## Integrator card

- **Claims verified.** Five seed certificates were rerun from scratch with pure Python 3 standard library: 141/0, 12701/0, 30/0, 24/0, and 84/0 PASS/FAIL, matching the official logs line for line (after trimming trailing spaces in one log). Exact inherited constants were independently recomputed: the explicit positive 4x4 transfer-matrix pair has entry minima `1848/28561 = 0.064703616820...` and `233316/830297 = 0.281003062759...`; the reflection-positive Gaussian leakage formula at `rho=1/16, a=1` gives exactly `675/3619 = 0.186516...`, exceeding `1/71` by `13.24x` and exceeding `1/(2n'^2)` for every `n>=2`.
- **Documentary erratum 1 (mathematics unaffected).** The C25 transfer/SDPI seed report says its `checks.py` independently verifies the leakage fraction `675/3619`. The script contains no such check: no occurrence of `675`, `3619`, `leak`, `rho`, or `1/16`; its final section checks only adjacent-pair constants. The fraction is correct, as recomputed here and confirmed independently by two red-team lanes, but it is not certified by that script. Reports should not cite `checks.py` for it.
- **Documentary erratum 2 (propagation gap).** The accepted dimension correction for the Thue-Morse transfer-matrix theorem (`m=K+1`, each matrix has dimension `2^(m-1)=2^K`, not `2^m` or `2^(K+1)`) has not propagated to all documents. One completed boundary report still says dimension `2^(K+1)` and "16 to 4" at `K=3`; the correct statement is `2^3=8` to 4. One in-progress claim also repeats `2^(K+1)`, while its report correctly uses sizes 8 and 16.
- **Lane overlap flagged.** A claim filed after the mid-wave audit duplicates the C19-L5 transfer-matrix positive-realization target already claimed and certified by another lane (strictly positive rational symmetric pairs at K=3, 8x8, and K=4, 16x16), and is superseded on minimal dimension at K=3 by a certified 4x4 pair with spectra `{45,23,19,1}` versus `{43,31,9,5}`. The overlapping lane's distinct contribution is its all-K Cayley positivity proof; its explicit K=3/K=4 witness targets should be dropped or redirected with citations.
- **Stale notes.** Two worker claims retain outdated statements about lane-board rows that were already corrected by the Chief. One report/claim pair has been updated during the audit; current claim counts and log totals are recorded in the audit script.
- **Snapshot.** 20/20 campaign slots have a claim; 15 have a report, all with an Integrator card in the first 15 lines; no slot has a STATUS file; every present certificate log ends with zero failures; all report text keeps the actual 4D SU(2) Wilson targets open.
- **Files:** audit script `ledger_audit.py` and log `ledger_audit.log` (103 PASS / 0 FAIL), seed rerun logs, and the lane-board addendum.
- **Opening exploited:** the seeded C25 exact model-class certificates (trace-only transfer-matrix non-identifiability, 2D exact-RG non-closure, finite loop-moment counterexample, single-plaquette dynamics, spin-network seam obstruction, all-N exponential closure no-go, product-Gaussian coherence and compressed-SDPI bounds) and all sibling claims/reports available at 2026-12-23T19:09Z.
- **Ledger change:** the seed adjudication registers two documentary errata, the transfer-matrix lane records an overlap/redirect note and the new positive K=3/K=4 witnesses, and the lane board carries a refreshed claim/report snapshot. No actual-Wilson status changes.

## Method and reproducibility

`ledger_audit.py` is deterministic pure Python 3 standard library (fractions, pathlib, random). It reads committed repository text only, uses no network, writes nothing, and prints `SUMMARY PASS=103 FAIL=0`. Checks are of two kinds: positive checks (certificate counts, constants, ledger alignment) and confirmed-defect checks whose PASS means the exact documentary discrepancy was found at the quoted lines. Seed rerun outputs and the audit log are included with the submission.

## Final status

Seed certificate reruns and documentary audit facts are proved exactly/deterministically; the two errata are documentary (no mathematical constant changes); the lane overlap is flagged with a redirect proposal. Actual 4D SU(2) Wilson existence, mass gap, continuum limit, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
