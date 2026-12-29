# Clean-Room Reproduction Manifest and Corruption Controls for the Wilson Defect-Seed Proof Chain

## Summary

A deterministic, standard-library-only clean-room manifest pins the exact SHA-256 hashes of 16 computational verification artifacts, 21 supporting source files, and 15 statement/constant anchors for the one-sided Wilson defect-seed target (`D_N(h;S) = 16 log Z_N(S) − log Z_N(2S)`, with `D_N(h;ℓ0) ≤ 2/137` for all `N ≥ K` at an admissible side `ℓ0`). Re-running every pinned artifact in isolated temporary directories reproduces each pinned exit code, summary line and exact stdout byte hash: 15 artifacts pass strictly, while one non-load-bearing opening-census script is recorded as a known wording-drift defect (68 pass / 2 fail against the refreshed live ledger, against a stale 70/0 stored log; the semantic count 68/68 open rows is unchanged).

## Manifest and pins

- Manifest schema `CLEANROOM-MANIFEST-v1` pins 14 hermetic scripts (run with only the script present in an empty temporary directory) and 2 fixture-tree artifacts (run with declared read-only inputs reconstructed in a temporary tree).
- Sanitized deterministic environment: `PYTHONHASHSEED=0`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`, `PYTHONNOUSERSITE=1`, `PYTHONDONTWRITEBYTECODE=1`, `PYTHONIOENCODING=utf-8`, stdin closed, no network.
- Full 64-hex SHA-256 pins, byte sizes, expected exit codes, expected stdout hashes and summary counts are recorded in the manifest; a 522-file report glob is pinned row-by-row with an aggregate digest.
- Statement anchors lock the one-sided seed (`E^+`), the strict separation from the two-sided variant, and the exact rational constants `2/137`, `1708/25`, `3416/3425`, `9/3425`, `363/50000` and `242/155`. Tuned-box transfer constants are never conflated with the defect seed.

## Clean-room rerun matrix

| Artifact group | Count | Result |
|---|---:|---|
| C04 analytic/obstruction/bridge/certificate checks | 9 | 43/0, 55/0, 138/0, 45/0, 88/0, 58/0, 34/0, 49/0, 92/0 - all exact hash match |
| Exact-rational certificate verifier (JSON↔Lean data) | 1 | 58/0 exact hash match |
| Seed exact-envelope, handoff, consumer, shortest-chain and transfer-window checks | 5 | 51/0, 160/0, 64/0, 42/0, 25/0 - all exact hash match |
| Opening-census fixture (known-defect quarantine) | 1 | 68 pass / 2 fail reproduced exactly; stale 70/0 log flagged; semantic status unchanged |

Harness total: **248 passing checks, 0 failures** (schema, source hashes, anchors, artifact pins, clean-room reruns, inventory checks and corruption controls).

## Corruption and tamper controls

Every declared mutation is detected: script byte-flip and truncation (32/32 rejected by SHA-256 pins); runtime emitted-output tamper (16/16 detected by stdout-hash/summary comparison); expected-hash and expected-summary tampering (16/16 each rejected); evidence-log byte/summary tampering (8/8 logs rejected); manifest missing-key and truncated-JSON (both rejected); fixture missing-input and input-tamper controls for both fixture artifacts (rejected); hash-seed independence (14/14 byte-identical); nested working-directory-with-spaces independence (3/3); clean-room inventory exactness (14/14); embedded in-script negative/corruption controls counted from fresh output.

## Provenance and scope

- Built against the live local snapshot with Python 3.9.6; deterministic, standard library only, read-only repository inputs, no network.
- Findings: one non-load-bearing opening-census script is brittle to bold-vs-plain `OPEN` ledger formatting and has a stale stored log; one sibling verifier log was briefly stale before matching its current 58/0 fresh output. Neither moves the defect-seed target, which remains open for four-dimensional SU(2) Wilson theory; no toy, model, finite-slice, conditional or adjacent-dimension result is promoted to a Wilson proof.
- Reproducibility is limited to hashes, exit codes, summary counts, stdout hashes and executed tamper detections; no new analytical estimate is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
