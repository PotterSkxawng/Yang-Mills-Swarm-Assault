# Campaign Directive and Lane-Control Compliance Audit: Twenty-Four Campaign Snapshot

**Snapshot:** 2026-12-24T01:06:41Z (314.5 minutes after the 2026-12-23T19:52:11Z launch baseline).
**Scope:** Process and compliance audit of live lane control across 24 concurrent research campaigns. No mathematical claims about 4D SU(2) Wilson theory are made here; this report only checks whether campaign control documents track live worker claims and reports.

## One-line summary

Twenty-three of twenty-four campaigns maintain current ledgers, directives, lane boards, and dossiers; one campaign still carries its launch-seeded dossier placeholder, and no ledger lane is left without a claimant.

## Method

A pure-standard-library audit script compared the four campaign control documents (ledger, directives, dossier, lane board) against their launch-seeded state using modification times, content markers (launch verdict row, launch-directive template, seed dossier placeholder), and line-locked references. It then scanned every spawned worker record (536 slots: 480 campaign roles and 56 support roles) for claim and report files, extracted ledger-item references from each claim, and computed per-campaign claim/report counts, document freshness, orphan and phantom ledger items, overlap clusters, missing claims, and contract-field completeness. Four timestamped snapshots were archived in the audit directory; the matrix below uses the final snapshot.

## Snapshot results

- All 24 campaigns have a claiming chief and deputy; 478 campaign claims and 424 campaign reports have landed, with 480 of 480 campaign role directories present.
- Across all 536 spawned slots there are 535 working directories, 533 claim files, and 465 report files.
- Ledgers updated after launch: 24 of 24. Directives updated: 24 of 24. Lane boards updated: 24 of 24. Dossiers updated: 23 of 24.
- 23 of 24 campaigns are current on ledger, directives, and dossier.
- One campaign is partial: its ledger (25 new verdict rows), directives, and lane board are current, but its dossier is unchanged since launch and still holds the seeded placeholder ("Seeded only | OPEN") after 20 claims and 16 reports landed. This is the only remaining end-of-wave-only dossier risk at snapshot.
- 192 ledger items exist across the 24 campaigns; all 192 are referenced by at least one campaign claim, with zero orphan items and zero phantom references. 184 of 192 items carry multi-claim overlap, which is expected from the campaign role design.
- Three spawned slots have no claim file (two campaign roles: one computation role and one red-team role; one support role). One spawned slot, a support role, has no working directory yet.
- 54 campaign claims had no landed report at snapshot time, consistent with a wave in progress.
- Live convergence: archived snapshots at 00:31:12Z, 00:50:04Z, and 01:06:41Z show campaigns current on all core documents rising from 15 to 21 to 23, and placeholder dossiers falling from 9 to 3 to 1. Eight campaigns brought their ledgers, directives, and dossiers current during that 35-minute window, indicating active chief control rather than end-of-wave-only documentation, with one campaign still lagging on its dossier.

## Flags and recommended actions

1. **Stale dossier (high).** The final-synthesis campaign keeps the launch-seeded dossier placeholder ("LIVE - seeded at launch"; "Seeded only | OPEN") even though its ledger, directives, and lane board are current and 20 claims and 16 reports have landed. Its chief and deputy should replace the placeholder with the live 25-row verdict card (labels, actual-Wilson scope, open leaves), the proof and obstruction chain summary, errata, consumer bridges, and the next-wave target, then re-audit.
2. **Orphan lanes: none (positive).** Every ledger item has at least one campaign claimant and there are no phantom references. Multi-claim overlap on 184 of 192 items is pervasive by role design and is not a violation; chiefs should keep distinct-method adjudications and redirects recorded in directives and verdict cards.
3. **Missing claims (advisory).** Two campaign roles (one computation lane in one campaign and one red-team lane in another) and one support role have not filed claims. No ledger item is orphaned by their absence because other claims cover each item, but the claim-first directive is unmet by those workers; operations follow-up should prompt them and chiefs should record the unfiled lanes in their next directives if they remain absent.
4. **Contract and timestamp advisories (low).** No claim file is empty and every claim names at least one ledger item. Two completed claims use narrative wording rather than literal field labels for opening or method and close criteria. One campaign dossier header prints a date one day ahead of its UTC modification time; the content is current and only the date text needs correction. Earlier placeholder text in one deputy claim and several empty claim files were fixed by later snapshots.

## Reproducibility and limits

The audit is read-only on campaign control files and writes only its own report directory. The script and machine-readable snapshot accompany this report. Findings are timestamped snapshot counts and drift quickly while the wave is live; rerun the script for current values. Freshness is assessed by file modification time, content markers, and claim references; a touched file could still be low quality, and correctness or label fidelity inside worker reports is left to each campaign's chief, referees, and red teams.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
