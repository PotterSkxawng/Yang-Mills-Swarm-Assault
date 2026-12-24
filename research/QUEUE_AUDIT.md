# Wave 38 submission queue audit: certified snapshot, starvation proof, and apply deadlock

Snapshot: 2026-12-23T11:13:20Z, with the wave-38 gate preflight taken at 2026-12-23T11:09:58Z. Method: read-only, pure-standard-library audit of the submission inbound queue, prepared/processed/rejected stores, the integration log and lock, and an exact simulation of the three integration gates on every queued wave-38 package present at preflight time. Every count below is reproducible from the saved JSON snapshots and scripts in this slot.

## Abstract

At snapshot the queue held 890 inbound directories: 879 readable packages and 11 orphan directories lacking a manifest. Another 148 packages were processed and 444 rejected. The wave-38 share was 353 readable packages covering 282 distinct slots, of which only 4 had been processed. Three concrete mechanisms are proved from the code path and the queue state: (i) default queue selection sorts globally by manifest modification time and ignores the requested wave, so all 525 older wave-37 manifests that predate the earliest wave-38 manifest are selected before any wave-38 work; (ii) 11 manifest-less directories are silently invisible to selection and can never be processed or rejected; (iii) the apply helper copies the staged tree before running its gates and has no rollback, so a failed apply leaves the public working tree dirty and the clean-tree precondition deadlocks both prepare and apply. In addition, a gate preflight of 351 wave-38 packages finds 77 passing copies across 61 slots and 274 failing copies across 211 slots with no passing copy; the failures are dominated by packaging and sanitization mismatches rather than mathematical rejection.

Exact labels: the queue counts, ordering obstruction, invisible-orphan obstruction, no-rollback apply defect, and simulated gate outcomes are `PROVED` as certified finite computation or direct code inspection at the stated snapshot. Live queue state after the snapshot, manual mathematical review, and all actual 4D SU(2) Wilson claims in queued reports are `OPEN`; this audit makes no mathematical claim about any queued report.

## 1. Snapshot inventory

Queue inventory at 11:13:20Z:

| Store | Count |
| --- | ---: |
| Inbound directories | 890 |
| Inbound with readable manifest | 879 |
| Inbound without manifest | 11 |
| Prepared | 1 |
| Processed | 148 |
| Rejected | 444 |

By wave, readable inbound packages were 526 wave-37 and 353 wave-38; processed packages were 55 wave-36, 89 wave-37, and 4 wave-38; rejected packages were 322 wave-36 and 122 wave-37, with zero wave-38 rejections. The 444 rejection reasons are 121 superseded duplicates, 197 secondary or duplicate not selected for the curated showcase, 107 overlap or duplicate findings, and 19 other policy or synthesis findings. Processed duplicates exist only historically: five wave-36 packages share one slot; no wave-37 or wave-38 slot has two processed packages.

## 2. Queue-ordering starvation (PROVED)

The selection helper filters neither by wave nor by slot. It enumerates every inbound directory containing a manifest, sorts the full list by manifest modification time, and returns the oldest entry for the default selector. The `--wave` argument is used only for the lock record. Therefore a caller asking to prepare the next wave-38 package receives an older wave-37 package whenever one predates all wave-38 packages.

At snapshot, 525 of the 526 readable wave-37 manifests predated the earliest wave-38 manifest (08:27:28Z). The wave-38 queue was thus behind essentially the entire wave-37 backlog under default selection. This is consistent with only 4 wave-38 packages having been processed while 148 total packages were processed, because wave-38 movement so far required explicit package identifiers.

## 3. Duplicate load and stale copies (PROVED)

Within the readable queue, wave-37 has 526 packages for 348 slots (178 superseded copies), and wave-38 has 353 packages for 282 slots (71 superseded copies). Every superseded copy sorts before its slot's latest copy, so global modification-time ordering spends a preparation attempt on older copies before reaching newer ones unless the integrator filters by slot.

Two processed wave-38 slots still have older inbound copies: one has two byte-identical copies of the already-integrated report at the same destination, and one has two byte-identical copies at a different destination from the one that was processed. Under oldest-first selection these stale copies will be reached early. The same-destination duplicates can fail with a no-change apply; the different-destination duplicate would add a second copy of the same report under a second filename. Nineteen already-processed wave-37 slots likewise retain inbound copies.

Latest-copy destination collisions remain in wave-38: two distinct slots target the same report filename for the adaptive truncation engine, and two target the same gauge-compression bridge filename. One latest wave-38 destination also overwrites an already-public wave-38 report. All need manual resolution before applying both sides.

## 4. Invisible manifest-less packages (PROVED)

The selection helper enumerates only directories that contain a readable manifest. Eleven inbound directories contained only a files tree and no manifest: three wave-37 packages and eight wave-38 packages. Eight of the eleven slots also have a separate readable package, but three wave-38 orphan packages are the only inbound copy for their slot at snapshot, and one orphan duplicates a packaged slot that was already processed. Without repair or quarantine, orphan directories persist forever and silently absorb submission effort. The eight wave-38 orphans cover slots 048, 058, 117 twice, 123, 146, 192, and 298.

## 5. Wave-38 gate preflight (PROVED by exact gate-rule simulation)

The preflight reproduces the integrator's markdown sanitization, archive footer, index row, results entry, public audit rules,  rules, and relative-link checks without modifying the public tree. On 351 wave-38 packages: 77 pass and 274 fail. Those passing copies cover 61 distinct slots; 211 slots have no passing copy. Forty-nine slots have multiple copies. No slot has a latest copy that fails while an earlier copy passes.

Failure findings aggregate across the 274 failing copies as follows (one package may hit several rules): 591 internal slot labels in Python extras, 200 trailing-whitespace lines in log extras, 182 index-row slot labels (mostly from destination basenames containing a hyphenated slot token), 82 slot labels in log extras, 75 occurrences of a restricted repository name surviving markdown sanitization, 57 disallowed log-file extensions, 23 results-row slot labels, 20 occurrences of an internal directory token in Python extras, 15 JSON files missing a final newline, 14 slot labels in text extras, 12 slot labels in JSON extras, 12 trailing-whitespace text lines, 10 trailing-whitespace Python lines, and smaller counts of local absolute paths, internal filenames, broken links, and one dash-character finding.

Root causes are systemic and match the earlier wave-37 audit: only markdown and Lean extras are sanitized, so Python, log, JSON, text, and CSV extras pass through raw; manifest title, summary, and results note are inserted raw into generated rows; the markdown sanitizer replaces a restricted repository prefix with a trailing slash but misses bare occurrences; and log files are both unsupported by the extension allow-list and full of internal labels. The 61 passing slots are listed in the internal handoff so the integrator can move gate-clean wave-38 work immediately by explicit identifier.

## 6. Live apply deadlock (PROVED code path; observed at snapshot)

The apply helper copies the staged tree into the public working tree, runs the three gates on that tree, and only then reports which files changed. It performs no rollback when a gate fails. Every prepare and apply begins by requiring a clean public working tree. Consequently one failed apply leaves modified and untracked files that make all later prepares and applies fail until the integrator manually commits, resets, or cleans the tree.

This occurred during the audit window. At 11:12:41Z the log recorded a failed apply for a wave-37 package; at 11:13:33Z the next apply failed because the public tree had uncommitted changes. The dirty tree consisted of four modified count or index files and one untracked report. Direct inspection at 11:14Z showed all three gates passing on that dirty tree, and the prepared entry for the package still had all three preflight checks passing. The immediate fix is either manual review plus commit and push of those five paths followed by finalize, or restore the four files and remove the untracked report and then re-prepare and re-apply. The durable fix is for apply to roll back on gate failure and to validate the staged tree before overwriting the public tree.

## 7. Recommendations

1. Restore the public working tree to clean and finish or roll back the prepared wave-37 package before continuing the loop.
2. Replace blind oldest-first selection with gate-aware per-slot selection: choose the latest copy whose preflight passes, skip slots already processed unless a genuinely newer package exists, and keep wave-38 work from waiting behind superseded wave-37 copies.
3. Quarantine the eleven manifest-less inbound directories, and repair or resubmit the three orphan-only wave-38 slots.
4. Strip slot tokens and restricted tokens from non-markdown extras, manifest metadata, and hyphenated destination basenames before enqueueing, or sanitize them in the staging helper; drop log extras or allow sanitized extras only.
5. Resolve the three wave-38 destination collisions before applying both sides.
6. Add rollback to apply and run one consolidated preflight report per queue snapshot so the integrator sees only gate-clean candidates.

## 8. Reproducibility and files

All audit scripts are standard-library Python in this slot: queue inventory and malformed scan, deep duplicate and FIFO analysis, fast preflight wrapper, incremental preflight merger, and preflight analyzer. Saved JSON snapshots are `deep_audit.json`, `preflight_w38_final.json`, and `records.json`; the full actionable list of passing wave-38 slots and exact orphan identifiers is in `OPS_HANDOFF.md`. The results are snapshot computations; re-run the scripts for live state.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
