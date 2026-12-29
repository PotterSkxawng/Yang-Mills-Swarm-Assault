# Clean-Room Reproduction Manifest, Dependency Pins and Corruption Controls for the Wilson Defect-Seed Chain

## Summary

A deterministic, standard-library-only clean-room manifest pins the exact SHA-256 hashes of 24 computational verification artifacts, 22 read-only source files, 38 statement/constant anchors, 14 evidence logs and 5 hash-only excluded artifacts for the one-sided Wilson defect-seed target `E^+`: along the exact-shooting SU(2) Wilson sequence, `D_N(h;S) = 16 log Z_N(S) − log Z_N(2S)`, and there exist an admissible side `ℓ0 ∈ 2M_Bℕ` and `K ≥ 1` such that `D_N(h;ℓ0) ≤ 2/137` for all `N ≥ K`. Every pinned artifact is re-run in a fresh, tiny temporary directory under a sanitized environment and deleted immediately after the run; each reproduces its pinned exit code, summary line, file inventory and exact stdout byte hash. Two fixture-tree artifacts are reproduced with their declared read-only inputs. Five excluded artifacts (one heavy certificate, three repository-reading scripts and one inherited known-defect census script) are hash-pinned but never copied or executed by this harness.

An independent hermetic exact-rational core (81/0 checks, pure `fractions.Fraction` and outward-rounded rational intervals, 20 embedded corruption controls) reproduces the finite rational content of the chain: the printed Wall-I constants `C* = 1708/25`, `s* = 2/137`, `q = 3416/3425`, `1 − q = 9/3425`, the dyadic repair `(25/1708)q^1024 > 1/8192 > (25/1708)q^2048`, the exact bracket `0.002631195 < log(3425/3416) < 0.002631196`, the tuned-box rational envelope `Ψ(13/5000) = 4510755686051960411795948830/315434892055266535668205698961 < 2/137`, the root bracket `271157/10^8 < x* < 271158/10^8`, the corrected class-extremum table (gauge exponent `0.0100609331δ`, tight product upper `0.0203985015δ`, full-space upper `0.0467963399δ`, all below `δ = e^{1/8192} − 1` at `T = 2, 3`; `T = 1` low-sector exponent `e^{−6}Q_1 = 0.002815929 > δ`), the exact `K_* = mI + (M−m)P_0` attainment identity on rational spectra, and one-sided versus two-sided and subsequence versus eventual quantifier witnesses. None of this proves or refutes `E^+` for actual four-dimensional SU(2) Wilson measures; that target remains open.

## Manifest and pins

- Manifest schema `CLEANROOM-MANIFEST-v1`; manifest SHA-256 `1ff5b826e2dc46cc0acb408c6ad9b55f5b52e5b81e0ebb819f46bef253333d7f`, 42,231 bytes.
- 22 Tier-A hermetic scripts (the script alone is copied into an empty temporary directory) and 2 Tier-B fixture artifacts (script plus declared read-only inputs at the same relative paths).
- Sanitized deterministic environment: `PYTHONHASHSEED=0`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`, `PYTHONNOUSERSITE=1`, `PYTHONDONTWRITEBYTECODE=1`, `PYTHONIOENCODING=utf-8`, stdin `/dev/null`, no network, 180 s timeout.
- Full 64-hex SHA-256 values, byte sizes, expected exit codes, stdout hashes, summary counts and file inventories are recorded in the manifest.
- Mutable campaign governance files are anchor-checked rather than hash-pinned; immutable seed, certificate and sibling evidence files are hash-pinned and anchor-checked.
- Clean-room copies are tiny: maximum staged fixture 42,787 bytes, total staged across the whole rerun under 0.6 MiB, hard cap 2 MiB per fixture; each fixture is deleted immediately and deletion is verified, with zero leftover temporary directories.

## Clean-room rerun matrix

| Group | Artifacts | Fresh result |
|---|---:|---|
| Independent exact-rational core (this work) | 1 | 81/0 exact hash match |
| Direct-proof, kill-test, alternative-route and wildcard checks | 5 | 51/0, 102/0, 50/0, 58/0, 39/0 - all exact hash match |
| Exact-interval certificates, rational verifier and adversarial audits | 6 | 97/0, 103/0, 85/0, 88/0, 34/0, 38/0 - all exact hash match |
| Earlier-wave canonical certificates, bridge, multiplicity and seed checks | 12 | 88/0, 92/0, 34/0, 43/0, 138/0, 23/0, 92/0, 51/0, 160/0, 42/0, 25/0, 58/0 - all exact hash match |

(Counts are the fresh clean-room summary lines; every artifact exits 0 with zero failures. Full per-artifact rows and hashes are in the manifest and the campaign report.)

Harness total: **52 passing checks, 0 failures** (exit 0). All 24 pinned artifacts matched their pins byte-for-byte; all 14 pinned evidence logs matched their SHA-256, byte count and summary.

## Corruption and tamper controls

Every declared mutation is detected:
- script byte-flip and half-truncation rejected by SHA-256/byte pins for all 24 artifacts;
- runtime emitted-output tamper (`PASS` → `PAST` in the script copy) detected by stdout-hash/summary comparison wherever applicable;
- expected stdout SHA-256 and expected summary-count tampering rejected for all 24 artifacts;
- evidence-log byte flip and summary rewrite rejected for all 14 pinned logs;
- manifest missing-key, truncated-JSON and bad-schema copies rejected;
- Tier-B missing declared input and Tier-B input tamper rejected for both fixture artifacts;
- hash-seed independence (3/3 byte-identical), nested working-directory-with-spaces independence (3/3 byte-identical);
- clean-room temporary inventory deterministic and every fixture deleted (24/24);
- embedded in-script corruption controls counted from fresh output (20 in the independent core, plus sibling embedded controls: 159 control lines);
- source-pin SHA tamper and anchor-needle tamper rejected;
- fixture size cap respected and zero leftover temporary directories.

## Errata and provenance

1. **Superseded class-extremum decimals (non-load-bearing for the class no-go).** The frozen opening ledger quotes the earlier full-space `(2n+1)^2` overcount values `A_2 = 0.14033δ`, `A_3 = 5.346e-5δ`. The exact SU(2) Peter-Weyl single-link block dimension is `(n+1)^2`, giving the smaller canonical values `e^{−12}G_2 = 0.0100609331δ`, tight product upper `0.0203985015δ`, full-space upper `0.0467963399δ`. Since `(2n+1)^2 ≥ (n+1)^2`, the as-printed table is a conservative upper bound; the class-infimum conclusion `< c` at `T ≥ 2` survives and sharpens. The frozen ledger is not edited; the campaign's canonical adjudication adopts the corrected values.
2. **Notation collision.** `s*` denotes both the printed Wall-I seed `D_* = s_* = 2/137 = 0.01459854…` and the tuned-box root constant `s_tun = e^{x_*} − 1 = 0.0027152514…`; the manifest pins them separately (`s_tun < D_*`).
3. **Inherited known-defect quarantine.** The earlier opening-census script returns 68 pass / 2 fail against the refreshed live ledger because two checks match a literal `| OPEN |` while one row uses `**OPEN**`; its stored 70/0 log is stale. The semantic count (68/68 open rows) is unchanged. It is hash-pinned and quarantined, not rerun as clean.
4. **Live-drift check.** One intermediate harness pass failed only on evidence-log and excluded-artifact pins because sibling files were updated between manifest build and verification while those lanes were still live; after the lanes were finalized the manifest was rebuilt and the clean pass above was recorded. The pins therefore do real work: any change to a pinned script, fixture, source or log flips verification to failure until re-pinned.
5. **Scope.** Built against a live local snapshot with Python 3.9.6; deterministic, standard library only, read-only inputs, no network. Reproducibility is limited to hashes, exit codes, summary counts, stdout hashes and executed tamper detections. No new analytical estimate is claimed, no toy/model-class/finite-slice/conditional/adjacent-dimension result is promoted, and the actual Wilson defect-seed target remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
