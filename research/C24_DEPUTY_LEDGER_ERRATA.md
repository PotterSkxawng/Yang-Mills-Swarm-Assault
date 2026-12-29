# Campaign C24 Deputy Ledger, Lane Census, and Errata Register

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (line-locked coordination/ledger verdict; not a mathematical theorem):** the launch campaign ledger owner-slot column misassigned lanes 469, 470, 471, 472 to rows `C24-L5`..`C24-L8` instead of the lane-board assignments (lane 469 = E1 -> `C24-L1`; lane 470 = E2 -> `C24-L2`; lane 471 = E3 -> `C24-L3`; lane 472 = X1 -> `C24-L4` + `C24-L1`). The Chief repaired the ledger during the wave: ledger line 21 records the launch assignment and the ratified crosswalk (`C24-L5` -> lane 474 + lane 479 support; `C24-L6` -> lane 479 support + lanes 463/464; `C24-L7` -> lanes 475 + 476; `C24-L8` -> lane 478), and the current owner rows 12-19 pass the union owner-lane/claim alignment check with zero misalignments. The Deputy did not edit the Chief-owned ledger.
  2. **`OPEN` / `RESOLVED-NONE` (unclaimed-lane audit):** at the 00:04 UTC census lane 480 (High-Risk Wildcard H1) had no claim; during the wave lane 480 filed a claim, artifact and report. At the latest snapshot all 20 of 20 lane rows have `CLAIM.md`; no lane is unclaimed. No result is inferred from this coordination fact.
  3. **`ERRATUM` (seed, freshness, and inherited display):** the seed-named opening-ledger report (cited at C24 ledger line 25) is absent; its directory contains only a claim, claims index and census scripts, so the live ledger, census board and claims index are substituted. The Chief refreshed the live ledger verdict card and cites the Deputy register E-01..E-08; the dossier file (line 13) still says "Seeded only" and needs the wave-close refresh. Inherited report constant/currency watchlist (weighted-coherence constant, strong-coupling beta, kernel-rate supremum, moving-CFN M=20 vs M=32, weight-6 sigma/kappa contradiction, even-spin +1/16384) is carried forward for the errata lanes to adjudicate. External-interval display erratum: exact upper endpoint `0.721947090308...` vs printed `0.721948...` (display-only; lower endpoint `0.262983054244...` and width `0.458964036064...` unchanged; exact scope remains fixed SU(3), not SU(2)/continuum/gap).
  4. **`PASS` (limited scope/label audit):** deterministic scope scan over all 20 claimed campaign lane files and 8 filed reports (coordination, theory/errata, card compiler, red-team, external credit/licence, consumer cards, external scout, wildcard) finds zero unguarded actual-Wilson promotions. All actual 4D SU(2) Wilson targets remain `OPEN`; this report proves no mathematical theorem and promotes no sibling claim.
  5. **`OPEN` (live reconciliation flags from the Chief lane status, recorded as E-09/E-10):** the filed consumer-card report (lane 476) still carries the retracted full-space ceiling and the refuted `127/128` rate; patch its public cards before integration using the red-team, quartic, and 1+2/n corrections, and resubmit. The external credit/licence artifact in lane 474 duplicates the canonical external scout report (lane 479, 105/105 checks, 23 rows); reconcile to the single canonical scout report. Neither flag promotes or refutes a mathematical result; both require correction before verdict freeze.
- **Scope:** coordination and line-locked ledger verdict only, snapshot 2026-12-24T00:13 UTC (global snapshot: 467 claims, 184 reports; campaign snapshot: 20 claims, 8 filed reports, 8 partial-artifact lanes, 0 missing lanes). No proof, certificate, theorem card, external-scan duplicate or actual-Wilson theorem is produced here. All actual-Wilson statuses remain `OPEN`.
- **Constants (verified counts):** 8 ledger rows `C24-L1`..`C24-L8`; 20 lane-board rows 461-480; 0 owner-lane misalignments at snapshot (4 launch mismatches resolved by Chief repair line 21); 20/20 lane rows claimed (lane 480 claimed during wave); 8 filed campaign reports; 8 partial-artifact lanes (461, 464, 465, 468, 469, 470, 471, 477); claim-file mentions per ledger item: L1 = 13, L2 = 11, L3 = 7, L4 = 11, L5 = 5, L6 = 4, L7 = 8, L8 = 5 slots; 4 seed paths accounted (3 present, 1 absent); sibling scout artifact 105/105 checks PASS, 23 credit/licence rows; 0 scope alerts; audit checks 22/22 PASS including public-clean scan.
- **Files:** `REPORT.md` (this public card), `audit_ledger.py` (pure-stdlib deterministic census), `census.json`, `checks.log`, `ERRATA.md`, `CLAIM.md`; the campaign lane board carries the Deputy status log and the Chief live lane status.
- **One-line public summary:** An independent ledger-officer census of Campaign C24 confirms the corrected owner-slot crosswalk, full lane coverage, a missing seed report, the still-stale dossier file and inherited errata, with zero actual-Wilson overclaims and every actual 4D SU(2) Wilson target left OPEN.
- **Opening exploited:** at the wave transition the campaign ledger/lane board were at their launch snapshot (no claim-status log, no errata register), the launch owner rows `C24-L5`..`C24-L8` contradicted the lane board, the named opening-ledger seed report did not exist, and no independent ledger-officer census existed to freeze claim status, overlaps, contradictions and scope before the verdict closed. During the audit the Chief repaired the ledger crosswalk and refreshed the live verdict card; this report records both the launch error and the post-repair verified state.
- **Ledger item moved:** **C24-L4** (maintain the report errata register and reconcile conflicting claims) `OPEN` -> **MOVED (snapshot)**: register E-01..E-10 with file+line citations and adjudications, Chief adjudications E-C24-09..E-C24-16 in the live ledger/dossier, E-01 resolved by Chief repair, E-03 partial (dossier refresh pending), E-09/E-10 live correction flags recorded. Co-moving **C24-L1** (claim/artifact status column feeding the merged table) and **C24-L8** (lane/queue/lessons handoff) `OPEN` -> snapshot status table and lane-board handoff delivered. Actual-Wilson rows remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger status change

**Opening.** The campaign ledger (`C24-L1`..`C24-L8`, all `OPEN`), lane board (rows 461-480), directives and dossier were seeded at launch. The launch ledger misassigned lanes 469-472 to rows L5-L8; the opening-ledger seed report did not exist; three sibling claims independently noticed fragments of the mismatch (X1, X2, X3). By the wave transition all 20 lanes had claims or were appearing, and multiple reports/artifacts were landing, but no independent reproducible ledger-officer census or errata register existed.

**Result.**
1. Built deterministic pure-stdlib auditor `audit_ledger.py` (standard library only, isolated-mode runnable) parsing the campaign ledger, lane board, directives, dossier, all 20 campaign lane directories, all claim/report files and the four seed paths.
2. Snapshot census: 20/20 lane rows claimed; 0 missing; 8 filed reports (lanes 462, 463, 467, 472, 474, 476, 479, 480); 8 partial-artifact lanes without reports (461, 464, 465, 468, 469, 470, 471, 477); global 467 claims / 184 reports.
3. Owner-slot reconciliation: launch ledger rows `C24-L5`..`C24-L8` misassigned lanes 469-472; Chief repair note at ledger line 21 records the launch assignment and ratified crosswalk; current owner rows 12-19 pass the union owner-lane/claim alignment check (0 misalignments). Erratum E-01 recorded as resolved by Chief repair.
4. Errata register E-01..E-10 written to `ERRATA.md`: resolved owner-slot mismatch; missing seed report; partially fixed freshness (ledger refreshed, dossier file still seed at line 13); unclaimed-lane audit resolved-none; crowded/overlapping ledger mentions with distinct methods; scope/label PASS; inherited report constant/currency watchlist; inherited external interval display erratum; live correction flags E-09 (stale consumer-card constants in lane 476) and E-10 (duplicate external credit ledger in lane 474).
5. Scope scan: 0 actual-Wilson promotion alerts across 20 claims and 8 reports; all actual 4D SU(2) Wilson statuses remain `OPEN`; the scout report is external credit/licence synthesis only.
6. Appended dated Deputy status log to the campaign lane board (`LANES.md`) after the Chief live lane status, with census counts, corrections, resolved/unresolved errata and action items for the Chief.

**Ledger status change.** `C24-L4`: `OPEN` -> `MOVED (snapshot)` (errata register E-01..E-10, reconciliations, deterministic checks; Chief cites register in ledger line 21 and live verdict card). `C24-L1`: claim/artifact status column delivered at snapshot; merged table lives in the Chief dossier. `C24-L8`: lane/queue/lessons handoff snapshot delivered. No actual 4D SU(2) Wilson target moves; all remain `OPEN`.

---

## 2. Errata and reconciliation register (summary; full line-locked cites in `ERRATA.md`)

| ID | Severity | Status | Finding | Adjudication / action |
|---|---|---|---|---|
| E-01 | HIGH | RESOLVED (Chief repair) | Launch ledger owner-slot column misassigned lanes 469-472 to `C24-L5`..`C24-L8`; lane board assigns those lanes to L1/L2/L3/L4+L1 | Chief repair note (ledger line 21) records launch assignment and ratified crosswalk: L5 -> 474 (+479 support), L6 -> 479 support (+463/464), L7 -> 475+476, L8 -> 478; current alignment check passes; Deputy did not edit Chief-owned ledger |
| E-02 | HIGH | CONFIRMED | Seed-named opening-ledger report absent (directory has claim, claims index, extract/refresh scripts only) | Substitute live ledger, census board and claims index; no claim rests solely on absent report |
| E-03 | MEDIUM | PARTIAL | Chief refreshed the live ledger verdict card and cites Deputy register; dossier file line 13 remains "Seeded only"; Deputy lane-board log present | Chief refreshes dossier file from filed reports; live ledger already tracks all 24 actual-Wilson targets OPEN; no claim promoted |
| E-04 | HIGH | RESOLVED (none unclaimed) | At 00:04 UTC lane 480 (H1 wildcard) had no claim; lane 480 then filed claim, artifact and report; all 20/20 lanes claimed at latest snapshot | No unclaimed lane remains; no result inferred from this coordination fact |
| E-05 | MEDIUM | OPEN | Every ledger item is mentioned by >=3 sibling claims (L1:13, L2:11, L3:7, L4:11, L5:5, L6:4, L7:8, L8:5); methods declared distinct | Read lanes by declared role (proof/table/certification/red-team/consumer/formalization), not token count; priority overlaps on L1 (465+469), L4 (468+472 plus cross-checks), L3 (467+471+476) for Chief adjudication; no duplicate accepted result exists |
| E-06 | LOW | PASS | Scope scan over 20 campaign claims and 7 filed reports: 0 actual-Wilson promotion alerts; filed reports are coordination/external/red-team/card reports only | Keep labels as claimed; actual 4D SU(2) Wilson OPEN; no filed report is a 4D SU(2) theorem |
| E-07 | MEDIUM | INHERITED | report constant/currency conflicts still need propagation: C05 `K_W^*=2`; C09 `beta_W=55615/100000`; C11 `min(kappa_0,delta_0/4)`; C12 M=20 vs M=32; C14 weight-6 `sigma=0,kappa<2` contradiction; C17 `+1/16384` | Carry forward to report errata lanes; not independently re-adjudicated here; consumers must cite authoritative values |
| E-08 | LOW | CONFIRMED | External interval display erratum: exact upper endpoint `0.721947090308...` vs printed `0.721948...`; width `0.458964036064...` unchanged | Display-only correction; scope remains fixed SU(3), not SU(2)/continuum/gap; external scout report carries this as credit/licence synthesis only |
| E-09 | HIGH | OPEN | Chief live-lane red flag: the filed consumer-card report (lane 476) still contains the retracted full-space ceiling and the refuted `127/128`/`beta_{n'}` rate | Patch its public cards before integration using the red-team fixes, quartic correction, and 1+2/n correction; resubmit corrected card pack; not accepted as-is; no actual-Wilson promotion |
| E-10 | MEDIUM | OPEN | Duplicate external credit/licence ledgers in lane 474 artifact and lane 479 report | Reconcile to the single canonical scout report (lane 479, 105/105 checks PASS, 23 rows); lane 474 cross-references it; no external artifact promoted to a 4D SU(2) result |

---

## 3. Lane census at snapshot (2026-12-24T00:13 UTC)

| Slot | Role (short) | Status | Claim-declared ledger mentions |
|---|---|---|---|
| 461 | Campaign Chief | partial artifacts | L1-L8 |
| 462 | Deputy Chief / Ledger Officer | report filed | L1, L4, L8 |
| 463 | Exploitation Lead - Theory | report filed | L1, L4, L6, L7 |
| 464 | Exploitation Lead - Computation | partial artifacts | L1, L2, L3, L4 |
| 465 | Proof/Breach 1 | partial artifacts | L1 |
| 466 | Proof/Breach 2 | claimed | L2 |
| 467 | Proof/Breach 3 | report filed | L3 |
| 468 | Proof/Breach 4 | partial artifacts | L4 |
| 469 | Computation/Certification 1 | partial artifacts | L1, L5 |
| 470 | Computation/Certification 2 | partial artifacts | L1, L2, L4 |
| 471 | Computation/Certification 3 | partial artifacts | L3, L7 |
| 472 | Adversarial/Red-Team 1 | report filed | L1, L4, L7, L8 |
| 473 | Adversarial/Red-Team 2 | claimed | L1, L2, L4, L5, L7, L8 |
| 474 | Adversarial/Red-Team 3 | report filed | L1, L2, L5 |
| 475 | Bridge/Consumer 1 | claimed | L1, L2, L3, L7 |
| 476 | Bridge/Consumer 2 | report filed | L2, L3, L4, L7 |
| 477 | Formalization/Reproducibility 1 | partial artifacts | L1, L2, L4 |
| 478 | Formalization/Reproducibility 2 | claimed | L1, L2, L4, L8 |
| 479 | Scout/External | report filed | L5, L6 |
| 480 | High-Risk Wildcard | report filed | L2, L3, L6, L7 |

All 20 lane-board rows exist (461-480); claim/report counts are snapshot facts and do not promote any claim. "Partial artifacts" means files exist without a filed report/Integrator card.

---

## 4. Scope, label, and public-safety audit

- All actual 4D SU(2) Wilson targets remain `OPEN`; no theorem, constant, or scope promotion is made by this report.
- The seven-label contract (`PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`) is recorded as the census vocabulary. This coordination verdict uses `PROVED` only for line-locked ledger facts and explicitly marks itself non-mathematical; all sibling claims are recorded as claimed or reported, never promoted.
- Deterministic scope scan found 0 unguarded actual-Wilson promotion sentences across all 20 campaign claim files and 8 filed report files at snapshot.
- Public-safety checks: this report contains no slot identifiers, no absolute or private archive paths, no inbox paths, and no internal tool labels; the deterministic check is logged in `checks.log`.

---

## 5. Reproduce and handoff

- Pure-stdlib isolated rerun: execute `python3 -I -S -B` on the auditor file from the campaign workspace root. It regenerates `census.json`, `checks.log` and `ERRATA.md` and exits 0 iff all checks pass; no network, no third-party packages, no writes outside the campaign slot and the Deputy status log already present on the lane board.
- Snapshot checks: 22/22 PASS (including `report_public_clean`); sibling scout artifact 105/105 PASS; deterministic counts listed in the Integrator card.
- **Handoff to report / Chief:** (i) keep the ledger owner-slot crosswalk repaired per E-01; (ii) refresh the dossier file from filed reports per E-03; (iii) note the unclaimed-lane audit is resolved-none at latest snapshot (lane 480 filed); (iv) adjudicate crowded primary overlaps on C24-L1, C24-L3, C24-L4; (v) propagate inherited constant/currency errata E-07 and external display erratum E-08 via the errata lanes; (vi) enforce E-09 consumer-card patch and E-10 single canonical credit/licence ledger before verdict freeze; (vii) never cite this coordination report as a mathematical result or as closing any actual-Wilson bottleneck.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
