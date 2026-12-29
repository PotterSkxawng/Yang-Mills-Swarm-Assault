# Submission Queue Hygiene and Preflight Audit for the Bridge-Lemma Wave

## Integrator card

- **Exact claims / labels:** `PROVED` (exact finite queue-audit verdict; deterministic stdlib enumeration; non-mathematical support deliverable). Snapshot verdict at `2026-12-24T03:28:07.960838+00:00`: 707 submission directories = 706 manifest-bearing packages + 1 empty aborted directory; 439 canonical slot lineages; 132 duplicate slots containing 267 redundant packages (218 byte-identical duplicates and 49 superseded stale revisions); canonical dispositions 343 clean ready, 12 ready with non-blocking warnings, 10 needing manifest fixes, 74 blocked by the payload extension gate (all `.log` files, 84 occurrences), 0 malformed manifests; 12 canonical packages carry manifest metadata/timestamp/slug defects in total (10 primary + 2 also blocked by the extension gate).
- **Scope:** read-only audit of submission-queue metadata, manifest schema, identity, timestamps, payload SHA-256 integrity, allowed public destinations/extensions, duplicate lineage, and pre-existing destination collisions for the bridge-lemma wave inbox. It makes no mathematical claim about any queued report and no 4D SU(2) Wilson claim. Content-level sanitization, prose and link gates, and Lean checks are out of scope here (separate preflight lane).
- **Constants:** audit timestamp `2026-12-24T03:28:07.960838+00:00`; 707 directories; 706 manifests; 439 canonical slots; 132 duplicate slots; 267 redundant packages; 343/12/10/74/0 canonical dispositions; 84 disallowed-extension occurrences across 74 packages; 12 manifest-fix packages; 518 wave slot files; 0 cross-slot collisions; 0 destination collisions with 1,321 archived earlier-wave manifests.
- **Files:** `audit_queue.py` (reproducible pure-stdlib audit), `queue_report.json` (full machine register), `QUEUE_REPORT.md` (human register), `PREFLIGHT_CARDS.json` (707 machine preflight cards), `PREFLIGHT_CARDS.md` (human cards), `logs/audit_run.log` (digests and timestamp).
- **One-line public summary:** Read-only preflight of 707 bridge-lemma-wave submissions finds 439 canonical slots, 132 duplicate slots with 267 redundant packages, 74 payload-gate holds (disallowed `.log` extension), and 12 manifest-fix items, with zero cross-slot or archive destination collisions.
- **Opening exploited:** The bridge-lemma wave inbox held 329 unprocessed packages at the first inspection (20:23 UTC) and grew live to 707 directories by the final audit (03:28 UTC), while integration activity remained on the preceding wave (0 processed packages and 0 log entries for this wave). No current inventory existed of malformed manifests, duplicate or stale revisions, timestamp/slug defects, or destinations that fail the public extension whitelist.
- **Ledger item moved:** `C21-L8` (delivery of the counterexample/obstruction ledger and recommended kills to consumers; here the queue-delivery integrity register and integrator-ready preflight cards). Status change: queue state moved from unaudited live backlog to a line-locked, deterministic disposition register with named holds, skips, and clean-prepare order.

## 1. Opening exploited -> result -> ledger status change

- **Opening:** 329 unprocessed bridge-lemma-wave packages in the submission inbox at 20:23 UTC; the live queue then expanded to 707 directories during the audit window. The integrator was concurrently processing the preceding wave, so the audit could read everything without touching the queue.
- **Result:** every one of the 707 directories is classified into exactly one disposition (Table 1), with exact IDs, hashes, payloads, duplicate lineage, and recommended actions in the named register and per-package cards. The three highest-impact findings are: (i) 74 canonical packages are immediately blocked because they submit `.log` attachments that the public audit extension whitelist does not allow; (ii) 267 older duplicate/stale packages must be skipped, with 49 of them carrying genuinely different superseded payloads; (iii) 12 canonical packages carry manifest defects (unsanitized route-name or internal-label tokens injected into index/result rows, or timestamp/slug inconsistencies) that would fail the audit or indicate live editing.
- **Ledger status change:** `C21-L8` queue-delivery integrity: unaudited backlog -> line-locked register (`queue_report.json`, `QUEUE_REPORT.md`, `PREFLIGHT_CARDS.json`, `PREFLIGHT_CARDS.md`) delivered for integrator use. No theorem or mathematical label is asserted, and no inbox, repository, or history object was modified.

## 2. Audit method and acceptance rules

The audit script performs only reads of the submission inbox and the archived earlier-wave manifests, and writes only its own artifacts. It imports the public-audit and prose-audit regular-expression constants read-only, without invoking the integration helper or any history command.

Per directory, the checks are:

1. **Directory-name identity:** four `__` segments; parseable UTC timestamp; slug pattern; directory wave/slot compared with manifest `id`, `wave`, `slot`, and slot-wave prefix.
2. **Manifest schema:** JSON object; all ten required keys; string types; `theme` in `{principal, block, existence}`; `kind == report`; non-empty title, summary, and file list.
3. **Timestamp consistency:** declared `created` versus directory timestamp (tolerance 5 s); manifest file mtime versus `created` (tolerance 120 s); future check against audit clock; slug versus `slugify(title)`.
4. **Manifest metadata public-audit hygiene:** scan title, summary, and results note for em/en dashes, newlines/control characters, forbidden public-audit tokens, internal slot labels, email/secret patterns, and prose-audit buzzwords/placeholders in fields injected into curated result notes. The build step sanitizes submitted file contents but injects manifest title/summary/results-note strings into index and results files without sanitization, so these are real gate failures.
5. **Payload integrity and destination policy:** for every manifest file entry, recompute SHA-256 from bytes; check normalized safe relative path, curated destination prefix, allowed extension, allowed basename, disallowed directories, regular non-symlink payload, UTF-8 text, NUL bytes, 2 MB size cap, duplicate destinations, and unlisted payload files under `files/`. A SHA-256 mismatch is also checked for payload mtime after manifest mtime to expose in-place edits.
6. **Duplicate lineage:** group manifest-bearing packages by manifest slot; newest directory timestamp is canonical. Older packages are `DUPLICATE_EXACT` when their sorted `(dest, actual sha256)` payload set equals canonical, otherwise `SUPERSEDED_STALE`; the register records changed/added/removed files and metadata differences. Empty directories without a manifest are linked to the canonical package for the same slot when present.
7. **Cross-checks:** cross-slot destination, payload-hash, and title collisions; destination/title/id collisions against archived processed and rejected manifests; canonical slot existence in the wave registry and agent directories.

## 3. Findings

### Table 1. Disposition summary (snapshot 2026-12-24T03:28:07Z)

| Disposition | Count | Integrator action |
|---|---:|---|
| `READY_FOR_INTEGRATOR` | 343 | canonical; queue/manifest checks pass; safe to prepare |
| `READY_WITH_WARNINGS` | 12 | canonical; hard checks pass; non-blocking hygiene warnings; prepare after review |
| `NEEDS_MANIFEST_FIX` | 10 | canonical; manifest metadata/timestamp/slug defect; patch manifest before prepare or reject/resubmit |
| `BLOCKED_PAYLOAD_GATE` | 74 | canonical; payload gate failure (all `.log` extension); reject or resubmit |
| `MALFORMED_MANIFEST` | 0 | none found |
| `MALFORMED_EMPTY_DIR` | 1 | directory without manifest; reject |
| `DUPLICATE_EXACT` | 218 | older redundant package byte-identical to canonical; skip/reject |
| `SUPERSEDED_STALE` | 49 | older differing revision superseded by newer canonical in same slot; skip/reject |
| **Total** | **707** | |

### 3.1 Payload gate failures: 74 canonical packages, all `.log` extension

- 74 canonical packages contain 84 file entries with the `.log` extension under `research/` (including `research/checks/` and `research/data/`). The public audit extension whitelist allows `.md`, `.txt`, `.json`, `.toml`, `.lean`, `.py`, `.sh`, `.csv`, `.yml`, `.yaml`, `.cff` but not `.log`; the build step does not rename extensions. These packages fail the public audit gate as submitted and need logs renamed to an allowed text extension or removed/resubmitted.
- Current SHA-256 mismatches: 0 across all 706 manifest-bearing packages. However, one canonical package was observed to change mid-audit: at 20:23 UTC its manifest declared SHA-256 `182aef3a588ae1216ef8e2d233cb69f885be5017e23df7b17df132cfbef5a77c` while the payload hashed to `4c5ef45c090924add6f5f24a76fdf3114c1fbc8ac0c003de502ff6fa059a27d0`; by 03:28 UTC the manifest declared hash matched the payload, and its manifest mtime was about 5,628 s (94 min) after its declared creation time (payload mtime about 989 s after creation). It is therefore classified under timestamp anomaly in Section 3.3, and the event proves the inbox is mutable while being audited. Re-run the audit immediately before integration.

### 3.2 Duplicate and stale revisions: 132 duplicate slots, 267 redundant packages

- 132 slots have more than one manifest-bearing package; 267 packages are redundant: 218 `DUPLICATE_EXACT` (identical payload set to the canonical package; metadata may differ) and 49 `SUPERSEDED_STALE` (payload differs from canonical, generally an older revision; some canonical revisions add check scripts/logs or fix metadata). The largest duplicate group has 13 versions.
- One slot also has an empty aborted directory without a manifest before its valid canonical package (the single `MALFORMED_EMPTY_DIR`).
- No cross-slot duplicate destination paths, exact payload hashes, or identical titles were found. No destination collisions were found against archived earlier-wave packages.

### 3.3 Manifest metadata, timestamp, and slug defects: 12 canonical packages

- 11 canonical packages have unsanitized metadata strings that fail the public audit or prose audit when injected into index or results rows: 9 contain route-name tokens banned by the public audit in title/summary/results-note fields, and 2 contain internal slot labels in summary/results note. Two of these 11 are also in the `.log` payload-gate hold (thus 10 primary `NEEDS_MANIFEST_FIX` plus 2 combined-defect packages).
- 2 canonical packages have timestamp/slug anomalies: one has a manifest mtime ~94 minutes after its declared creation time (the live-edited package described in Section 3.1); the other has a slug that no longer matches its title, manifest mtime about 5.3 hours before its declared creation time, and an internal slot label in its results note.
- The named packages and exact field/token evidence are line-locked in `QUEUE_REPORT.md` Section 4 and in the corresponding entries of `PREFLIGHT_CARDS.json`.

### 3.4 Non-blocking hygiene warnings: 12 canonical packages

- 12 canonical packages pass all hard checks but carry warnings: internal slot/wave labels in destination paths or metadata (these paths are not auto-renamed by the build step and would expose internal labels in public filenames), and two summary fields containing a pipe character that the index generator auto-replaces with a slash. Warnings also appear on some payload-gated packages and are recorded in their cards.

## 4. Cross-checks

- Directory/manifest `id`, `wave`, and `slot` mismatches: 0 in an initial exploratory scan of all 745 inbox manifests; final-pass recheck of the audited wave: 0. One slug/title mismatch is reported in Section 3.3.
- Cross-slot destination collisions: 0; cross-slot exact payload-hash collisions: 0; cross-slot identical titles: 0.
- Destination collisions with archived earlier-wave processed/rejected packages: 0 by destination across 1,321 archived manifests scanned in the exploratory pass.
- Slot existence: 439/439 canonical slot IDs exist in the wave slot registry (518 slot files) and have matching agent directories; no wrong-wave or wrong-slot IDs.
- Integration state at audit time: 0 packages from this wave in processed storage and 0 matching entries in the integration log; the integrator was working on the preceding wave. Queue size grew from 329 directories at 20:23 UTC to 707 at 03:28 UTC, so the snapshot is time-stamped and the audit must be re-run before processing.

## 5. Reproducibility and artifact digests

Run `audit_queue.py` from the archive root:

```sh
python3 audit_queue.py
```

The script is pure Python standard library, read-only on the inbox, and deterministic for a fixed snapshot. Full log (`logs/audit_run.log`):

```text
audit_time_utc=2026-12-24T03:28:07.960838+00:00
sha256 PREFLIGHT_CARDS.json b2a3c1be2223e01ae15eaae1cb786eed345c6d2f20d67c58d6d7b69dce42b505
sha256 PREFLIGHT_CARDS.md 41a4a31e68afd7b54b4e27b1d29525f5216e20fc1c6334d11b2ca172557ed10c
sha256 QUEUE_REPORT.md 74b126767c8db4de3d99683434498a1ec9fe95c9553148feb9102672e4b7c80a
sha256 audit_queue.py e08ead89314e1b2f74d102da9bb0b884023d377f5e308afc1a5e09abf8ca4cf3
sha256 queue_report.json ddff92f0c44a8912af8d8d3540ec6a689e992999cc30c885a60b3375a503ea3f
```

## 6. Scope limits and non-claims

- This is a queue/manifest/preflight audit, not a mathematical verification of any queued report. No claim is made about correctness, scope labels, constants, or 4D SU(2) Wilson status of any queued result; those belong to the content and adversarial campaigns.
- Content sanitization, prose quality, relative-link checks, and Lean gates were not run here; those are the separate content-preflight lane.
- No package was edited, moved, deleted, or rejected; no repository history operation or integration-helper command was executed.
- The snapshot is time-stamped; because the queue is live-growing, rerun the audit immediately before integration and trust the re-run dispositions over this snapshot for packages added later.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
