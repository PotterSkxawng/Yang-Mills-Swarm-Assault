# Ledger-officer audit of the UV-wing resampling-Poincaré barrier campaign

## Integrator card

- **Claims / labels.** Independent record audit (exact file/arithmetic verification; no new proof lane):
  1. All 20 campaign worker slots filed claims; 15 full reports landed by close, with 4 still pending plus this governance report. No worker status files were filed.
  2. Four launch ledger lane pointers were off by one relative to the mission/lane sheets; the campaign chief issued a board correction after the audit flagged them.
  3. The chief's exact-arithmetic check harness was repaired during the audit: earlier runs showed 5 failures plus a traceback, then 34 passes / 2 failures; the final run reports **40 PASS / 0 FAIL**. Root causes isolated: a sharpness ratio compared `N/(2N-1)` against `N²/(2N-1)`; a six-exponent tuple was unpacked as two fields; and the tilted-parity quadratic form averaged over two anchors instead of summing for multiplicity one and mixed centered covariance with uncentered projection terms.
  4. Remaining citation mismatches at close: the ledger verdict card still cites "34/34" for the chief checks (now 40/40); one worker's check count is cited as 83 while its log reports 80 passes; the dossier pending list still names several reports that have landed.
  5. Two workers independently extended the smooth parity-plus-noise counterexample to all cube sides below a fraction of the torus (`n<L/3` with separated triples; `n<L/m` with m separated parity sites on a Gaussian fill, plus fixed-order independence and a gauge-compression separator), both with ratio `(3ε²+ε⁴)/(1+ε²) → 0`. Both are model-scope results; they are distinct constructions, not a contradiction.
- **Scope.** Audit of campaign records, exact arithmetic identities, and scope language only. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, and `(SVG-W)` remain open; model-class barriers and counterexamples are not promoted to Wilson statements.
- **Constants verified.** `N/(3N-2)` sharpness ratios `2/5, 4/11, 8/23, 16/47, 512/1535`; `N/(2N-1)` ratios `4/7, 16/31, 64/127, 256/511`; smooth counterexample ratios `13/20, 301/10100, 30001/100010000`; tilted-parity exact constant `λ₁ = 1−ε` versus density ratio `a/b = (1−ε)/(1+ε)`; corrected tilted-parity quadratic-form pivots `[5/12, 7/20, 5/4]` at ε=1/2 and `[33/112, 45/176, 13/16]` at ε=3/4; seed logs 31/0, 59/0, 9/0, 7/0; worker logs 232/0, 91/0, 80/0, 68/0, 61/0.
- **One-line summary.** Independent audit of the UV-wing barrier campaign: lane ownership corrected, check counts reconciled against logs, exact arithmetic defects in the chief check harness diagnosed and confirmed repaired, and all actual-Wilson targets kept open.

## Audit method

A pure standard-library Python script reads the campaign ledger, lane board, mission sheets, all worker claims and reports, and every check log. It:
1. inventories claims, reports, checks, and claimed ledger items for all 20 worker slots;
2. parses the chief's corrected lane ownership and compares it with the lane board, mission sheets, and claims;
3. recounts pass/fail lines in the four seed check logs and re-derives the headline sharpness ratios and smooth-counterexample residuals with exact rational arithmetic;
4. rebuilds the tilted-parity resampling quadratic form and verifies positive-semidefiniteness by exact symmetric elimination;
5. compares every count cited in the ledger or dossier against the corresponding log and flags stale pending lists and overlapping results.

The final audit snapshot records 57 passing checks and 6 open flags (two stale citations/counts, one stale dossier pending list, three lane-ownership/claim-citation mismatches). The flags are record-keeping items; none changes any theorem label or the open actual-Wilson verdict.

## Key exact checks

- **Sharpness identities.** For covariance `C=I+εuuᵀ` with uniform `u`, the linear-statistic ratio is `N/((1+ε)N−ε)`, equal to `N/(3N−2)` at `m=1,M=3` and to `N/(2N−1)` at `ε=1`. Exact fractions reproduce both seed tables.
- **Smooth counterexample identities.** For even-parity signs plus independent Gaussian noise, `E[(X₁−X₂X₃)²]=3ε²+ε⁴` and `Cov(X)=(1+ε²)I`, giving exact ratio upper bounds `13/20`, `301/10100`, and `30001/100010000` at `ε=1/2,1/10,1/100`.
- **Tilted-parity quadratic form.** On the 2-site parity-tilted measure, the correct resampling quadratic form is `Q = 2E[bbᵀ] − Σ_anchors E[P b (P b)ᵀ]`. With `a/b=(1−ε)/(1+ε)`, exact elimination gives positive pivots at both tested ε, confirming the bounded-density barrier; the exact optimal constant is `λ₁=1−ε`, so `a/b` is valid but not sharp. An earlier chief harness used an anchor average and a centering mismatch; the audit isolated this and the chief repaired it, yielding 40 PASS / 0 FAIL.
- **Overlap check.** The two all-cube-size extensions are independent: separated parity triples for every cube below one third of the torus, and m separated parity sites on an independent Gaussian fill for every cube below `L/m`, with fixed-order independence and a finite gauge-compression separator. Both credit the earlier singleton-cube construction and state abstract model scope.

## Remaining record actions

1. Correct the two stale citations: chief check tally 34/34 → 40/40, and one worker check tally 83 → 80.
2. Refresh the dossier pending list to remove reports that have landed.
3. Clarify secondary testbed ownership for the finite-volume entry, record the scout attack list as bridge input rather than bridge owner, and align one worker's claim wording with the corrected lane board.
4. Add status lines or status files for the four pending reports.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
