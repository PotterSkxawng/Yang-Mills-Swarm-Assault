# Ledger Integrity Audit for the Shortest Actual-Wilson Proof-Chain Campaign

**Theme:** principal · Wave report · Line-locked ledger, claim, and stale-handoff audit

## 1. Result summary

A deterministic, line-locked audit of the campaign ledger, lane board, live claim files, and the wave-39 claim/status corpus gives the following verdict.

1. **Owner-column conflict found and resolved.** The launch ledger aligned rows L1-L4 with the first four proof/computation lanes but assigned rows L5-L8 to the next four lanes, while the lane board assigns those four lanes to L1, L2, L3, and L4+L1. Four launch-row conflicts were confirmed and reported. The chief's final lane-control update resolves them: final ledger owners include the resolved core on 8/8 rows (L5 to the boundary-case lane, L6 to chief plus ledger audit, L7 and L8 to chief with consumer-card/wildcard inputs). No unresolved owner conflict remains.
2. **Live slot registry snapshot.** All 20 campaign slots have a `CLAIM.md`; 10 have filed a report; one has a separate `STATUS.md`. Overlaps by named item are substantial (11 claims name the shortest-DAG item, 10 name acyclicity, 9 name theorem cards, 4 name final synthesis), but declared methods are role-distinct (chief synthesis, proof-theoretic normal form, exact arithmetic certificate, alias bridge, hostile red team, clean-room replication, rerun, consumer scope cards, external register, boundary counterexamples). No duplicate proof thread is established from claim text.
3. **Wave-39 daily census.** The wave-39 corpus contains 447 agent directories, 447 `CLAIM.md` files, 10 `STATUS.md` files, 443 reports, 4 unfinished claims without reports, and no bare directories or reports without claims. A SHA-256 manifest of all 457 claim/status files is recorded for daily drift detection.
4. **Seed and citation integrity.** All 20 audited seed artifacts (reports, scripts, logs, and the exported dependency graph) are present; all six seed reports carry an Integrator card. 56 literal cited paths were checked; 5 are missing planned public research destinations or pending output names, with no missing source or seed artifact. A previously cited rerun script now exists.
5. **Line-locked handoff findings.** Eight findings are locked to exact source lines: contested rate excluded from the accepted graph; weaker safe torus-split constant and superseded normal-form exponent; dyadic-level erratum repaired at level 11; Wall-II route ceiling and feasible boundary; C14 refinement attached only at I2 with pending multiplicity not load-bearing; disjoint seed graph namespaces needing alias unification; historical version drift citing a superseded synthesis log (`PASS=72 FAIL=4` versus current `PASS=76 FAIL=0`, with a sibling rerun reporting `86/0`); and a threshold precision boundary where the published decimal root is an upper approximation with residual of order `1e-18`, while an earlier replay check passes only at `1e-15` tolerance.
6. **Stale final cursors.** Some chief-final text still says a lane is absent and lists six later-claimed slots as "no claim", and cites an obsolete intermediate audit count (`21/22 PASS; single fail contested-rate flag`). The final audit is 26 checks, 26 PASS, 0 FAIL; the contested rate is a PASS lock confirming exclusion. A refresh is proposed.

All actual 4D SU(2) Wilson inputs - the mass-gap defect, existence package, diagonal/local H2, density floor, subtraction, reconstruction, and Clay target - remain open. This is a paperwork/citation audit; no mathematical theorem or model-class result is promoted.

## 2. Ledger versus lane-board owner map

| Ledger row | Final owner lanes | Resolved core | Verdict |
|---|---|---|---|
| L1 | Chief + proof, arithmetic, referee, bridge, rerun lanes | same | aligned |
| L2 | Chief + proof, referee, wildcard lanes | same | aligned |
| L3 | Chief + theory lane | Chief + theory lane | aligned |
| L4 | Chief + red-team lane | Chief + red-team lane (text still says other lane absent) | aligned, stale cursor |
| L5 | Chief + boundary-case lane + consumer-card input | Chief + boundary-case lane | aligned |
| L6 | Chief + ledger audit | Chief + ledger audit | aligned |
| L7 | Chief + theory, scope-card, wildcard lanes | same | aligned |
| L8 | Chief + scope-card, wildcard lanes | same | aligned |

## 3. Wave-39 census and manifest

- 447 agent directories; 447 claims; 10 status files; 443 reports; 4 unfinished claims without reports; 0 bare directories; 0 reports without claims.
- 457 claim/status files hashed per-file and aggregated with SHA-256 for daily drift detection.
- 20/20 seed artifacts present; six seed Integrator cards present.
- 56 literal cited paths checked; 5 missing planned public research destinations / pending output names, no source artifact missing.

## 4. Line-locked handoff register

1. **Contested rate excluded.** The sign-character layered rate `1-m^4` is contested by an explicit numerical probe (`1/10 > 1/16`) and is not a premise anywhere in the exported dependency graph; the separator survives through independent rate-one statements. Consumers cite only rate-independent results.
2. **Torus-split rate and normal-form exponent.** The older `min(kappa_0/2, delta_0/16)` is stale; the row-sum value is `min(kappa_0/2, 3 delta_0/16)` with an `O(ell^8)` inside-ball polynomial. The `min(kappa_0, delta_0/4)` expression is a supremum variant, not a contradiction; consumers use the weaker value. `M=20` supersedes `M=32` under the row-sum bound.
3. **Wall-I dyadic erratum.** Exact rational comparison gives `delta_10^max = (25/1708)(3416/3425)^1024 = 9.8926626483e-4 > 1/8192 = 1.220703125e-4`; the repair is `delta_11^max = 6.6861e-5 < 1/8192`, and `x0 = 13/5000` lies in `[delta_11^max, x_*]`.
4. **Wall-II ceiling and H2 boundary.** `varpi = min(1/2, 1/C_A)/Gamma <= 1/2`, equality iff `C_A<=2` and `Gamma=1`; ceilings `8/(625 e^2 ell)` and `1/(32 e^2 ell)`, ratio `625/256`. The exact H2 feasible set is `C_A >= 1/lambda_perp`, `C_B >= lambda_max(S_H(1/C_A)^(-1/2) T_c S_H(1/C_A)^(-1/2))`; attainment in an abstract block-operator class is not an actual-Wilson theorem.
5. **C14 refinement and density floor.** The weighted C14 chain reaches only I2 via the channel bound, with no edge to Wall-I/Wall-II spectral gap. The exact actual first-order multiplicity (889) is pending adjudication and explicitly not load-bearing; the nonzero lower bound `>=3` suffices to force the sigma=1 scenario. The density-floor leaf stays open for actual Wilson; the fixed-truncation obstruction `kappa<m-4`, the sharp `kappa=1` uniformity threshold, and the all-moments and subsequence counterexamples are model-class results.
6. **Disjoint seed graphs.** The seed consumer graphs have 56, 37, 36 (extended to 37), 52, and 36 nodes with disjoint namespaces; shared constants `1708/25`, `3416/3425`, `2/137`, and `log(3425/3416)` agree across the five seed reports that state them. Alias unification belongs to the bridge/chief lanes.
7. **Version drift.** The chief synthesis log ends `PASS=76 FAIL=0 TOTAL=76` with 69 nodes topologically sorted, 8 gap bundles, 16 Clay bundles, 18 gap cuts, 29 Clay cuts, and 30 Wall-II cuts; two sibling claim files still contain historical `PASS=72 FAIL=4 TOTAL=76` text, and a rerun lane reports `86/0`. Treat 72/4 as history and cite the frozen current log hash.
8. **Threshold precision boundary.** The published decimal `x_* = 0.002711571818314235` is an upper approximation with residual of order `1.7e-18`; the current replay check passes only at `1e-15` tolerance. Use a certified rational enclosure of the root in theorem cards.

## 5. Proposed final refresh for the chief

- Refresh the ledger/lane-board text that calls a lane absent although it now has a claim and report, and the "no claim" list that six later-claimed lanes have since superseded (all 20 slots have claims at snapshot).
- Refresh the intermediate audit count to the final `26 PASS / 0 FAIL` (the contested rate is a PASS lock, not a failure).
- Freeze the designation and hash of the current synthesis log; retire historical `PASS=72 FAIL=4` citations.
- Require a rational enclosure for the Wall-I threshold root; require every slot either to file `STATUS.md` or to waive it explicitly.

## 6. Scope and reproducibility

The audit is pure Python 3 standard library, deterministic, read-only on sibling and campaign files, and writes only its own audit log, JSON summary, and wave-39 claim/status SHA-256 manifest. It checks 26 conditions with 26 passes and 0 failures. It does not edit the campaign ledger, lane board, directives, or public repository; refresh items are proposals for the chief. No actual-Wilson open leaf is closed or promoted.

## 7. Sources and credits

Wave-39 consumer-bridge, scope-contract, consumer-DAG, Borel/legal-torus, C14 bridge, and constant-adjudication reports are internal read-only inputs used with credit. No external files were copied and no network was used. The audit relies only on exact text parsing, SHA-256 hashing, and line-locked comparison of the existing campaign artifacts.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
