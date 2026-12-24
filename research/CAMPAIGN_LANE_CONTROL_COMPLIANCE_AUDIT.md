# Campaign Lane-Control Compliance Audit: Live Ledger, Directive, and Dossier Freshness

**Snapshot:** 2026-12-23T20:46:03Z (178.8 minutes after the 17:47:13Z launch baseline).
**Scope:** Process and compliance audit of live lane control across 20 concurrent research campaigns. No mathematical claims about 4D SU(2) Wilson theory are made here; this report only checks whether campaign control documents track live worker claims and reports.

## One-line summary

Nineteen of twenty campaigns maintain current ledgers, directives, lane boards, and dossiers; one campaign still carries its launch-seeded dossier placeholder, and one ledger lane has no claiming worker.

## Method

A pure-standard-library audit script compared the four campaign control documents (ledger, directives, dossier, lane board) against their launch-seeded state using modification times, content markers (launch verdict row, launch-directive heading, seed dossier placeholder), and line-locked references. It then scanned all 400 campaign worker records and 48 support records for claim and report files, extracted ledger-item references from each claim, and computed per-campaign claim/report counts, orphan and phantom ledger items, overlap clusters, and missing claims. The full machine-readable snapshot and run log accompany this report.

## Snapshot results

- 400 of 400 campaign slots have a claim file; 345 have a landed report; all 20 campaigns have a claiming chief and deputy.
- Ledgers updated after launch: 20 of 20. Directives updated: 20 of 20. Lane boards updated: 20 of 20. Dossiers updated: 19 of 20.
- 19 of 20 campaigns are current on all four control documents.
- 160 ledger items exist across the 20 campaigns; 158 are referenced by at least one campaign claim, and 159 including support claims. One item has no claimant anywhere in the wave.
- Zero phantom ledger references and zero missing campaign claims were found.
- 55 of 400 claims had no landed report at snapshot time, consistent with a wave in progress.
- An earlier snapshot this session showed three campaigns with launch-only dossiers; two were brought current within the next 90 minutes. This indicates active chief control rather than end-of-wave-only documentation in those two campaigns.

## Flags and recommended actions

1. **Stale dossier (high).** One adversarial proof/refutation campaign still has its launch-seeded dossier placeholder ("Seeded only; no accepted claim yet") even though its ledger was updated after launch and 20 claims and 12 reports have landed. Its chief should replace the placeholder with the live verdict card (labels, actual-Wilson scope, open leaves) and mirror the ledger verdict rows.
2. **Fully orphaned lane (high).** In the separators/compression campaign, the UV-wing lane (Gaussian/non-Gaussian witness versus sharp no-go) is named in the ledger and in chief directives as a redirected assignment, but no campaign claim or support claim references it; the redirected worker's claim still names a different primary item. The chief should enforce the redirect in that claim or reassign the lane, then record the owner and close criterion in the verdict card.
3. **Campaign-orphan, support-covered (informational).** The exploitation campaign's triage/consolidation item is referenced by no campaign-worker claim, but 14 support claims carry that work. Its chief-owned documents are now current, so no action is needed beyond acknowledging the credit in the verdict card.
4. **Advisory.** Multi-claim overlap on individual ledger items is pervasive by role design (exploitation leads, proof/breach, computation, red-team, formalization, consumer, and wildcard roles all map onto shared ledger items). This is not counted as a violation, but chiefs should keep distinct-method adjudications and redirects recorded in directives and verdict cards.

## Reproducibility and limits

The audit is read-only on campaign control files and writes only its own report directory. Findings are snapshot counts; they do not evaluate proof correctness or label fidelity inside worker reports, which remain the job of adversarial referees and computation auditors. Freshness is assessed by file modification time and content markers; a touched file could still be low quality, and that judgement is left to each campaign's chief and red team.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
