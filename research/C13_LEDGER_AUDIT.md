# Independent ledger audit of the UV-OS / Balaban-Smith constructive-continuum campaign

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` (exact file-state and claim-text audit, pure stdlib): at the audited snapshot all 20 campaign slots have a valid claim mapped to one of the eight load-bearing ledger items and consistent with the lane board, all eight items have primary claim coverage, all eight seed artifacts exist and are hashed, and 13/20 slots have a report (including this report). `PROVED`: the checker passes 10/10 integrity checks and 10/10 corruption-control self-tests. Findings: 5/8 ledger owner-slot rows still inconsistent with lane-board assignments; 9 stale lane-board status cells and stale ledger prose listing eight actually-present slots as unclaimed/absent (plus one reported slot as pending); an 11-entry overlap register includes three high-severity overlaps; four claim reference errata; eight claims missing an ownership field; four slots with unresolved sibling-log failures queued for adjudication; zero hard scope overclaims, zero soft wording flags, zero ownership leaks, and zero report-card failures. `OPEN`: actual 4D SU(2) Wilson existence, UV-OS continuum construction, and mass gap remain open and are not claimed here; mathematical results remain `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, or `OPEN` as labeled by their own lanes. |
| Scope | Campaign governance, exact file/claim/log auditing, and reproducibility of the checker only. No mathematical proof or actual 4D SU(2) Wilson statement is claimed. |
| Constants | Audited snapshot `2026-12-24T00:27:39Z`; claimed 20/20; unclaimed 0; reports 13/20; status files 0/20; primary item coverage 8/8; owner mismatch rows 5/8; overlap register 11 entries (3 high); top opening overlap 0.200 and top method overlap 0.160; claim field gaps 8; reference errata 4; stale lane-board cells 9; stale ledger-prose present slots 8; slots with unresolved log FAIL lines 4; hard overclaims 0; soft wording flags 0; ownership leaks 0; report-card failures 0; 8 seed SHA-256 hashes; 10/10 integrity pass; 10/10 controls pass. |
| Files | Pure-stdlib audit checker, full audit log, structured JSON snapshot, live lane-board table, claim file, and this public report in the reporting slot; campaign ledger and directive files were not edited. |
| One-line public summary | Independent live ledger audit of the UV-OS / Balaban-Smith constructive-continuum campaign: all slots validly claimed and all eight ledger items covered with zero hard scope overclaims, while five owner-column mismatches, nine stale lane-board cells, high-severity lane overlaps, claim errata, and unresolved sibling log failures are flagged for campaign action. |
| Opening exploited | The campaign launched with all eight ledger items open and no live register of claims, coverage, overlaps, stale owner slots, log failures, or scope erosion; the prior audit left a parser defect and unresolved duplicate/stall checks. Claims and reports landed during this audit pass, so the register was rerun incrementally to the final snapshot. |
| Ledger item moved | Cross-cutting ledger governance: lane state moved from launch seed to certified 20/20 claim coverage, 8/8 primary item coverage, an explicit remaining owner-column correction list, an overlap/errata/scope register, a stale-prose contradiction list, a log-failure adjudication queue, and a current lane board. No proof lane was duplicated. |

## 0. Opening -> result -> ledger change

The campaign ledger listed eight open items and twenty slots but had no live register of who claimed what, which items were covered, whether ledger owner cells matched the lane board, which lanes overlapped, whether campaign-board status text matched the filesystem, or whether any claim promoted a model or conditional result to an actual-Wilson statement. The prior audit also carried a parser traceback and unfinished duplicate/stall checks.

The checker parses the lane board, ledger, directives, dossier, global live ledger, all twenty slot cards, every sibling claim/status/report/log, and the prior-wave siblings for historical claim/status/report presence. It validates ledger IDs and lane assignments, role codes, required claim fields, ownership isolation, ledger-owner consistency, multi-claimant items, opening/method overlap, claim reference errata, stale lane-board/ledger prose versus actual files, unresolved log failures, and actual-Wilson overclaims; hashes eight seed artifacts; and runs ten corruption controls.

Result at the audited snapshot: 20/20 claimed, 0 unclaimed, 8/8 items covered, 13/20 reports, 0 status files; 5/8 owner rows inconsistent; 11 overlap-register entries (3 high); 8 claim field gaps; 4 claim errata; 9 stale lane-board cells; 8 actually-present slots listed as unclaimed/absent in ledger prose plus one reported slot listed pending; 4 slots with unresolved sibling-log failures; 0 hard overclaims; 0 ownership leaks; 0 report-card failures.

## 1. Method and reproducibility

The checker is pure Python 3 standard library (`datetime`, `hashlib`, `json`, `re`, `sys`, `pathlib`), deterministic, with no network access and no writes outside its own slot directory. It fixes the prior parser defect by tolerating inline status fields and multi-line fields, returning empty fields rather than raising on missing ones, and separating primary ledger items from parenthetical secondary/boundary contact statements.

Integrity checks (10/10 pass): eight ledger items present; twenty lane-board slots; twenty slot cards; chief files plus global live ledger; eight/eight seed artifacts hashed; valid claim item IDs; primary assignment matches lane board or flexible rules; all corruption controls pass; deputy claim schema complete; aggregate pass.

Corruption controls (10/10 pass): positive overclaim phrase flagged; negation disclaimer not flagged; invalid ledger item flagged; missing claim fields detected; foreign ownership path detected; synthetic assignment mismatch detected; primary parser strips parenthetical secondary item; role code parsed; synthetic owner mismatch detected; Jaccard bounds hold.

## 2. Coverage and lane state at snapshot

All 20 slots are validly claimed and all 8 ledger items have primary claim coverage. Twelve reports existed at the audited snapshot (including this report), all passing the report card: integrator card present, at least three required labels, actual-Wilson scope mention, `OPEN` explicitly stated, and no hard overclaim. Status files: 0/20 in both the current and prior waves; recommendation: adopt an append-only status convention or treat artifact/report mtimes as the live . Thin or pending lanes at snapshot include eight slots without a report and one claim-only print-lock slot.

## 3. Findings

### 3.1 Ledger owner-slot column vs lane board

Five of eight owner rows remain inconsistent after mid-wave updates: row 1 lists two wrong slots and omits one fixed owner; row 2 omits a fixed owner; row 3 lists one wrong slot; row 4 omits a fixed owner; row 8 lists one wrong slot. Rows 5, 6, and 7 now match. Recommended: correct the five remaining rows and clarify whether computation/red-team lanes are co-owners or whether the column is "proof lane only".

### 3.2 Campaign-board status contradictions

Nine lane-board status cells are stale: eight report slots as unclaimed/absent (or no artifact) although claim files and artifacts exist (three with reports), and one reports a slot as pending though its report exists. The ledger prose also lists eight actually-present slots as unclaimed/absent and one reported slot as pending. Recommended: resync the lane-board status column and ledger snapshot prose to actual files.

### 3.3 Overlap register

- **High:** two theory/computation claims open on the same named two-sided E-handoff opening (one claims the E-stability item, the other the UV-transfer item); partition theorem/consumer cards vs exact rational reconciliation table, share one constants table.
- **High:** two print-lock claims both plan fresh page-image reading of the same two papers and exact kappa/beta_B lock checks; designate one authoritative page-image reading and the other independent verification plus finite testbeds; share scan hashes.
- **High:** a computation claim opens on a proof claim's new eta-sharpened band and plans to audit the same DS1 witness-admissibility table and build a counterexample to uniform-eta sharpness; partition proof/errata vs computational counterexample/fixed point.
- **Medium:** shared trajectory-threshold lane; bridge/consumer graph vs constants sheet; Lean formalization statement fidelity against proof and rerun lanes; adversarial replication vs clean rerun package; DS1/DS2 algebra; alternating-step b_j/step-invariance; shared E-seed constants across three lanes.
- **Low:** three additional flexible source/DAG/OCR lanes with distinct roles needing acknowledgement.

### 3.4 Claim hygiene and reference contradictions

Eight claims lack an explicit ownership/prohibition field. One claim misclassifies three campaign siblings as "other campaigns" and mislabels residual page-image locks as a bridge item; another misdescribes two sibling lane roles; a scout claim's claim-time snapshot is stale (all 20 slots have claimed since). No missing actual-Wilson scope lines remain, and no invalid ledger IDs, role-code mismatches, assignment mismatches, or ownership leaks were found.

### 3.5 Unresolved sibling-log failures

Four sibling logs currently report failures and are queued for campaign adjudication: a witness-monotonicity failure with no summary line yet; a 111 pass / 2 fail certification (one source-reader page check and one enumeration count); a rerun-mismatch log; and a 20 pass / 5 fail rerun summary across 25 scripts (including two scripts exiting nonzero). Earlier audit passes saw transient failures in two other sibling logs that were updated or cleared during the audit. All other scanned sibling logs report zero failures.

### 3.6 Scope-erosion audit

Zero hard actual-Wilson overclaims across all claims and reports. An initial detector pass flagged one report line containing "unconditional actual-Wilson `OPEN`"; inspection showed an explicit scope disclaimer, so the detector now excludes post-match `OPEN`/`not claimed`/`remains` disclaimers. Zero soft wording flags, zero report-card failures, zero scope-review candidates. Public report hygiene passes with no slot identifiers, internal paths, internal ledger IDs, or tool/file names.

## 4. Ledger status change and directives

Governance status is certified at the snapshot; mathematical ledger statuses are unchanged and actual-Wilson targets remain `OPEN`. Recommended campaign actions: (1) resync the lane board status column and ledger snapshot prose to actual files and chase pending reports; (2) correct the five remaining owner-column rows; (3) issue the three high-overlap rulings and coordinate the medium-overlap pairs; (4) collect the eight ownership fields and fix claim reference errata; (5) adjudicate the four unresolved sibling-log failure queues and confirm rerun-suite status in pending reports; (6) keep the scope rule active and rerun the audit as reports land.

## 5. Credits and reproducibility

All code is pure Python standard library; no external source material was copied. The checker, audit log, JSON snapshot, lane-board table, and claim are reproducible from a clean run. Final labels: governance and file-state certifications `PROVED`; actual 4D SU(2) Wilson existence and mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
