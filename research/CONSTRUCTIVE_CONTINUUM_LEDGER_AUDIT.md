# Independent ledger audit of the UV-OS / Balaban-Smith constructive-continuum campaign

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` (exact file-state and claim-text audit, pure stdlib): at the snapshot, 20/20 campaign slots have a valid claim mapped to one of the eight load-bearing ledger items and consistent with the corrected lane board; all eight items are covered; all five seed artifacts exist and are hashed. `PROVED`: the checker passes 8/8 structural integrity checks and 8/8 corruption-control self-tests. Findings: 18/20 reports present at snapshot, 0 hard actual-Wilson overclaims, 1 conditional-wording flag, 1 method-overlap pair above threshold, 4 additional primary claimants needing chief acknowledgement, 3 stale cross-references, 3 claims missing an ownership field, 1 stale lane-note, and 0 status files. |
| Scope | Campaign governance and exact file/claim-state audit only. No mathematical theorem or actual 4D SU(2) Wilson statement is claimed here; actual 4D SU(2) Wilson existence and mass gap remain `OPEN`. |
| Constants | Snapshot `2026-12-23T20:38:06Z`; claimed 20/20; reports 18/20; status files 0/20; unclaimed slots 0; ledger items with zero claim mentions 0; hard overclaims 0; soft wording flags 1; cross-reference mismatches 3; missing claim fields 3; stale notes 1; ledger-owner mismatches 0; stale lane-board status cells 0 (10 corrected by the audit); ownership leaks 0; report-card failures 0; top method-text Jaccard `0.172`; 5 seed SHA-256 hashes recorded; 8/8 checks pass; 8/8 controls pass. |
| Files | Pure-stdlib audit checker, full audit log, structured JSON snapshot, live lane-board table, and public report in this slot; the campaign lane board's live-status column was updated and an audit summary appended. Chief-owned verdict/ledger/directive files were not edited. |
| One-line public summary | Independent live ledger audit of the UV-OS / Balaban-Smith constructive-continuum campaign: every slot validly claimed, every ledger item covered, zero hard scope overclaims, with one overlap pair and four additional multi-claimant items flagged for coordination. |
| Opening exploited | The launch ledger listed 20 slots and eight load-bearing items but had no live register of claims, coverage, overlaps, or scope erosion; only three worker claims existed at first scan and no status/report files existed. A mid-wave lane-board correction and live ledger update created the follow-up consistency-audit target. |
| Ledger item moved | Cross-cutting ledger governance: lane state moved from launch seed to certified 20/20 claim coverage, 8/8 item coverage, documented overlap/multi-claimant/scope registers, and a current lane board with actionable chief directives. No proof lane duplicated. |

## 0. Opening -> result -> ledger change

The campaign began with a seeded ledger and lane board but no live claim/stall/overlap/scope register. At first scan only three worker slots had written claims, none had status or report files, and the chief/deputy slots were unclaimed. At the audit snapshot all 20 slots had claimed and 18 had reports, but several lane-board live-status cells were stale, which the audit corrected, and the chief's live ledger update had already removed launch-stale owner-slot mismatches.

The deterministic checker parses the ledger, lane board, all 20 slot cards, and every claim/status/report; validates claim items against ledger IDs and corrected assignments; classifies multi-claimant items against chief rulings; detects method-text overlap, stale cross-references, missing claim fields, ownership leaks, and scope erosion; hashes five seed artifacts; and runs eight corruption controls. Result: 20/20 claimed, 8/8 items covered, 18 reports, 0 hard overclaims, 1 wording flag, 1 overlap pair, 4 new claimants needing acknowledgement, and 7 claim-hygiene items.

## 1. Method and reproducibility

The checker is pure Python 3 standard library (`datetime`, `hashlib`, `json`, `re`, `sys`, `pathlib`), deterministic, with no network access and no writes outside its own slot directory. It separates primary claimed items from secondary/supporting mentions and strips explicit "no claim" disclaimers. Method-text overlap uses lowercased token sets with a fixed stopword list and Jaccard similarity. Scope detection distinguishes hard overclaim patterns from soft ambiguous wording, with negation-aware context.

Integrity checks (8/8 pass): eight ledger items present; twenty slots on the lane board; twenty slot cards present; chief files present; five/five seed artifacts hashed; claim item IDs valid; claim assignments match corrected lanes or flexible/chief/deputy rules; all corruption controls pass.

Corruption controls (8/8 pass): a positive overclaim phrase is flagged; a scope disclaimer is not flagged; an invalid ledger item is flagged; missing claim fields are detected; a foreign owned-write directory is detected; cross-reference parsing returns the expected pair; a synthetic assignment mismatch is detected; Jaccard bounds hold.

## 2. Coverage and lane state at snapshot

All 20 slots are validly claimed; zero ledger items lack a claim mention. Reports present 18/20; pending reports correspond to the step-invariance line-lock lane and the Lean formalization lane. Zero status files exist in the campaign; recommendation: adopt an append-only status convention or treat artifact/report mtimes as the live status .

Ten stale lane-board live-status cells (marked unclaimed/not spawned despite claims) were corrected from the audit snapshot, reported slots were updated, and an audit summary was appended to the lane board. Re-running the audit sees zero stale lane-board cells and zero ledger-owner mismatches.

## 3. Findings

- **Overlap pair:** the top method-text similarity is Jaccard 0.172 between the two slots computing the exact Smith Lemma 10.75 / Proposition 10.76 optimum `C_opt` and maximal seed threshold `s_opt` (assigned to two different ledger items). Shared tokens include admissible, certificate, certify, compute, deterministic, gap-rate, increasing, lower, strictly, tuple. Recommendation: require cross-report and one authoritative certificate while keeping ledger attribution distinct.
- **New multi-claimant items:** four items gained primary claimants beyond the mid-wave ruling: the model-separator item adds a reflection-positivity-constrained extensive-only model lane; the step-invariance item adds a Lean formalization lane; the print-lock item adds a Lean-lock boundary lane; and the source/DAG/OCR item adds an external-scout credit-mapping lane. All four appear method-distinct on inspection but require chief acknowledgement or redirection.
- **Claim hygiene:** three claims lack an ownership/prohibition field; three consumer pointer mismatches cite an obsolete lane designation; one claim has a stale note about a lane-board mismatch that has since been resolved.
- **Scope audit:** zero hard overclaims across all claims and reports. One soft wording flag: a report sentence says the deposited TeX snapshot "establishes the existence/OS core" (paraphrased) while the same report's integrator card labels the core conditional and explicitly states no unconditional 4D SU(2) Wilson existence/mass gap claim. Recommendation: insert "conditional on the printed inputs" in that sentence. All other report cards pass with explicit conditional/`OPEN` qualifiers.

## 4. Ledger status change and directives

Governance status is certified at the snapshot; actual-Wilson items remain `OPEN` and no mathematical claim is promoted by this audit. Recommended chief actions: acknowledge/redirect the four new claimants; coordinate the overlapping `C_opt` certificates and the two bridge deliverables; request the three claim-field fixes, three pointer fixes, and one stale-note fix; adopt a lightweight status convention; keep the hard scope rule active.

## 5. Credits / reproducibility

All code is pure Python standard library. No external source material was copied. The checker, log, JSON snapshot, lane-board table, and claim are reproducible from a clean run of the pure-stdlib script. Final labels: file-state/governance certifications `PROVED`; soft wording flag noted; actual 4D SU(2) Wilson existence and mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
