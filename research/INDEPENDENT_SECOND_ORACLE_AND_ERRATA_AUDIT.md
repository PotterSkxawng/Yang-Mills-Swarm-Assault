# Independent Second-Oracle Verification and Errata Propagation Audit

**Snapshot (UTC):** 2026-12-24T10:13:18Z | **Public archive git HEAD:** `0851220114a145cc30ad59b6add3aafc526f81d1`

**Scope:** exact finite-rational, finite-group, and statement-fidelity layer only. Nothing in this note proves or refutes any actual 4D SU(2) Wilson theorem, continuum limit, mass gap, or Clay claim. All actual-Wilson targets remain `OPEN`.

## Summary card

- **Method (a genuinely different route: no inherited engine executed).**
  1. **Verifier-of-verifiers reconciliation:** every headline number of three seed certification reports (a clean-room rerun bundle, a scope-and-stale-constant audit, and a public statement-fidelity audit) was reconciled against that report's own JSON, manifest, bundle and log evidence.
  2. **From-definition second oracle:** all load-bearing exact constants were recomputed from their mathematical definitions with a fresh pure-integer `Fraction` implementation using Taylor and `atanh` series with analytic remainder bounds, entirely independent of the original code bases.
  3. **Pinned live propagation snapshot:** each known erratum was checked on the live public archive and candidate inbox at the snapshot above, with SHA-256 pinned file hashes.
- **Labels:** verified statements `PROVED` (exact rational/enumeration or deterministic static check); errata `COUNTEREXAMPLE` to printed values; actual-Wilson targets `OPEN`.
- **Checks:** second oracle **74 PASS / 0 FAIL**; seed reconciliation **75 PASS / 1 flagged bookkeeping discrepancy** (reported below as F1); live propagation checks **6 PASS / 0 FAIL**; clean-room bundle metadata **34 PASS / 0 FAIL**.

## 1. Verifier-of-verifiers reconciliation

### 1.1 Clean-room rerun bundle

The bundle certificate is internally consistent and matches the shipped files on disk:

| Item | Certified value | Reconciled result |
|---|---|---|
| Targets | 31 | 31, all `PASS`; 0 `FAIL` |
| Reproduced checks | 14,384 | exact sum of per-target `pass_count` (26 counted targets + 5 regex/log-gated targets without numeric counters) |
| Bundle files / bytes | 137 / 2,413,058 | 137/137 present, bytes match, SHA-256 matches manifest and `SHA256SUMS` (137/137) |
| Determinism | 30 twice-run + 1 single-run | 30 targets with 2 runs, 1 target with 1 run; stdout and output-artifact determinism flags 31/31 true |
| Companion logs | 29 | 29 present and 29 matched (2 targets have no companion log) |
| Tamper controls | 31/31 caught | 31/31 `caught` true; bundle-hash tamper detected; missing-dependency control detected |
| Report table vs JSON | 31 rows | 31/31 rows agree on pass/fail/slot/determinism/log/tamper/status; PASS column sums to 14,384 |

Pinned regenerated artifact hashes quoted by the certificate all match: `k210_cert.json` SHA-256 `e6fa24ebed5eac304bdb64cbd11b8858d67c74ae3b250f846266eaa46846006e` (4,113 bytes); `cert210.json` `50b3e098e85ec5ec615cf3101529aee833ba5c1eec26d9202255b4c371efeaee` (3,343 bytes); the 8,768-byte `certificates.json` `9c76c02d754044339f8933718829434fe44c14e55cfe1e4b253666783c2a578f`; and the regenerated 2,015,984-byte certificate `3d1428115a0f313cc1016496a792f47433a09cd52c93fddaab1b5c1922536de9` versus the shipped 2,015,990-byte artifact `81f0931e89373ee214fa996738dfef33896e26c5c93ee8b66a6f31e69107b483` (the benign representation drift already disclosed in the seed report).

One source-file drift was found since the snapshot: `external_research/HANDOFF.md` now hashes to `2bf4a253...` while the pinned copy staged in the immutable bundle is `2449c09bef7bb4f798a0d10fea380a1b48e74bf71a8e4c40f50583ebe6ef76b0`. All other 136 pinned sources are unchanged; the bundle copy itself remains intact and hash-verified.

### 1.2 Scope-and-stale-constant audit

Every headline count reconciles with its structured evidence: 2,230 inbox directories = 2,218 readable packages + 12 skipped; wave counts 203 + 706 + 651 + 658 = 2,218; 3,717 packaged files; 57,351,986 bytes (57.35 MB); 0 missing files and 0 hash mismatches; 40/40 internal constant checks pass; scope screen 309 flagged sentences (94 in the latest wave), 0 promotion regex hits, 0 confirmed overclaims; baseline stale screen 103 occurrences, 0 live; latest-wave stale screen 226 occurrences = 118 live + 108 acknowledged (slot counts 4 + 53 + 32 + 7 + 2 + 8 + 2), with 99 unique live records (independently recomputed as 99) and live-slot counts 79 / 17 / 22.

### 1.3 Statement-fidelity audit and finding F1

All headline numbers reconcile: 165 Lean source files (164 under the module tree in 68 groups plus 1 root file), 48,846 lines, 4,288 top-level declarations; code tokens 3 `sorry` (at the stated lines) and 3 `native_decide` (lines 20, 25, 31), with `admit`, custom `axiom`, `opaque`, `unsafe`, `implemented_by`, `extern` all zero; 2 unresolved bare imports; 917 Markdown files (893 research), 0 broken Markdown links, 0 broken inline living-doc paths, 527 broken inline research paths (426 + 92 + 8 + 1), 2,944 placeholder hits in 574 files; 199 slot-like tokens in 20 reports; 0 unhedged strong overclaim sentences, 426 hedged, 8 toy-plus-Wilson candidates all benign; 27/27 claim-registry entries found; module map 36 listed entries / 34 unique names with an earlier working report and an earlier working report duplicated, against 68 actual groups, 36 missing.

**Finding F1 (bookkeeping discrepancy, non-blocking):** the audit JSON field `formalization_module_map.listed_not_actual` is `[]`, but `set(listed_unique) - set(actual_groups)` equals `{Test.lean, W36Cavalry.lean}` (the two root-file names placed in table cells). The report prose already names these two entries as root-file names in table cells and correctly reports `missing_from_map = 36` as `actual_groups - listed_unique`; the headline numbers and every verdict are unaffected. The JSON field should be populated with those two names (or removed) in a future rerun.

## 2. From-definition second oracle (74 PASS / 0 FAIL)

Companion public testbed: `research/code/second_oracle_certificates.py` (pure Python standard library; exact `Fraction` arithmetic; deterministic; prints 74 PASS checks and exits 0).

### 2.1 Finite-group reverse separators and the Z5 row

Independent enumeration of ordered pairwise-commuting 4-tuples `N_G = |Hom(Z^4, G)|` from group multiplication reproduces every order and count: `Z2 16`, `Z3 81`, `Z4 256`, `Z5 625`, `Z8 4096`, `S3 126`, `D8 736`, `Q8 736`, `2T 5856`. Exact log enclosures reproduce `D = 15 ln(N_G/|G|)` to six displayed decimals for every row, and verify the pure-link exponent identity `16(-3V+3) - (-48V+3) = 45` for `V = 1, 8, 64`.

**Two errata in the `Z5` table row (line 155 of `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md`, SHA-256 `5ab0aab65350e9fe3acccd58ce76d57e0bd154b34882c7ecff91d4450fe5655b`):**
- `45 log 5 = 72.412725` is wrong; exact `45 ln 5 = 72.424706059535...` (the table value misses by 0.011981). All other `45 log N` rows round correctly: `Z2 31.191623`, `Z3 49.437553`, `Z4 62.383246`, `Z8 93.574869`.
- The companion column `-15 log 5 = -24.141575` is also wrong; exact `-15 ln 5 = -24.141568686512...` (the table value misses by 0.000006313). All other `-15 log N` rows round correctly: `-10.397208`, `-16.479184`, `-20.794415`, `-31.191623`.

### 2.2 Exact threshold roots (both functions, exact rational signs)

Using exact rational Taylor bounds for `exp` and `ln`, the signs of both threshold functions against `2/137` are certified without floating-point decisions:

| Rational `x` | `Phi_MAC` vs `2/137` | `Phi_*` vs `2/137` |
|---|---|---|
| `1/8192` | `<` | `<` |
| `9544/10^7` | `<` | not needed |
| `9545/10^7` | `>` | `<` |
| `271157/10^8` | `>` | `<` |
| `271158/10^8` | not needed | `>` |
| `1/1000` | `>` | `<` |

Hence the `Phi_MAC` root lies in `(0.0009544, 0.0009545)` (display `0.0009544279026589619...`) and the `Phi_*` root lies in `(0.00271157, 0.00271158)` (display `0.0027115718183142349...`); the two roots are distinct and ordered. This independently confirms the living-document symbol collision in which `x_crit = 2.711571818e-3` names the `Phi_*` root while the referee report reserves `x_crit = 9.544279e-4` for `Phi_MAC`.

### 2.3 Leading-order coherence constants

Exact rational algebra gives `L/beta_W^2(4) = 1/80`, `W/beta_W^2(4) = 3/224`, `W(6) = 65/9072`, `R_coh^(1)(4) = 120/7`. The stale values `7/576`, `5/384`, `65/9216` are all strictly different from the corrected values. Symbolic identities show `n^2 L - 5/16 = -(12n+15)/(16(n+1)(n+3)) < 0` and `n^2 W - 7/16 = -(28n+13)/(16(n+1)(n+3)) < 0`, so the stated limits `5/16` and `7/16` are approached from below. The supremum `sup_{n>=4 even} W/beta_W^2 = 3/224` is proved by the exact factorization `48 n^2(n+1)(n+3) - 224(7n^2+8) = 16(n-4)(3n^3 + 24n^2 + 7n + 28) >= 0` for `n >= 4` (and checked over even `n` up to 10,000), with `W(2) = 3/80 > 3/224`. The corrected cube-touch count `n^2(n+1)(n+3)` differs from the stale vertex-touching count `n^2(n+2)^2` by exactly `n^2` for every `n = 2..7` (corrected 60, 216, 560, 1200, 2268; stale 64, 225, 576, 1225, 2304).

### 2.4 Exact 1027/1028 pocket boundary

With `D(q) = 15 ln(q/(q-1))`, exact rational log enclosures of width about `1e-136` give:
- `D(1027) = 0.014612762967650799...`
- `D(1028) = 0.014598541298282804...`
- `2/137 = 0.014598540145985401...`
- `D(1029) = 0.014584347284087843...`

so `D(1027) > D(1028) > 2/137 > D(1029)` with the sharp margin `D(1028) - 2/137 = 1.152e-9 > 0` certified exactly.

### 2.5 Tuned-box dictionary, step rationals, finite arithmetic core

Exact enclosures: `delta = e^(1/8192) - 1 = 0.00012207776338377107650351...` and `a_* = ln(1/delta) = 9.010852311502157306090797...`, matching the quoted digits. Exact step rationals satisfy `b_0 = 17/72 < b_1 = 3624365/3258288 < b_2 = 1362750495/305166356` with gaps `0.876241449 > 7/8` and `3.353246180 > 3`; `93/20000 = 0.00465`. The integer identities of the public finite arithmetic core are true (12*(6*3*2^5)*6^12 = 15045919506432 > 3*5^17; `cubeFamily(4) = 20446719959719867318272 > 3*5^23`; `cubeFamily(k) > 3*5^(6k-1)` for k=5,6,7; degree-2 values; `12 = 2*(2*3)`).

### 2.6 Zero-coupling product-Haar margin erratum

For every `n = 2..20`, exact identities verify: `(1 + 1/n)^2 - (1 + 2/n) = 1/n^2` (the stale margin exceeds the corrected margin by exactly `1/n^2`; at `n=4`, corrected `3/2` vs stale `25/16`, difference `1/16`) and `n^2(n+1)^2 - n^3(n+2) = n^2` (stale anchor count exceeds corrected by `n^2`; at `n=4`, corrected 384 vs stale 400). The corrected value `1 + 2/n` with anchor count `n^3(n+2)` is the valid zero-coupling bound.

## 3. Live errata propagation snapshot (2026-12-24T10:13:18Z)

Archive at snapshot: 1,135 Markdown files (1,111 under research), 177 Lean files (175 under the module tree, 74 groups), 52,308 Lean lines, 1,084 commits. 12 of 17 snapshot-pinned key files from the earlier statement-fidelity audit remain byte-identical; `README.md`, `RESULTS.md`, `docs/FORMALIZATION.md`, `docs/ATTACK_MAP.md`, and `research/INDEX.md` have drifted as the archive grew.

At this snapshot the following errata are still live and unmitigated:
- **Axiom-policy contradiction (SF1):** `lean/earlier report.lean` (SHA-256 `6704c7bddbd3dda1b7f80a6b1f75fe7bd1c4b97206b76c81ea0f42df153962a0`) has `native_decide` proofs at code lines 20, 25, 31, while the living formalization guide still says source files avoid `native_decide`.
- **`sorry` placeholders (SF2):** code-level `sorry` remains at `lean/YM/ChallengeV02/YMChallengeV02.lean:625` (`5d3c63fe...`) and `lean/YM/report/Target.lean:57,75` (`126dd4c4...`), while the formalization guide still says sources avoid `sorry`.
- **Threshold symbol collision (SF3):** `README.md:126` (`7fbe97c8...`), `STATUS.md:35` (`3075c4ba...`), `RESULTS.md:10` (`04a1174c...`), `docs/GLOSSARY.md:35` (`c0231ead...`) still call `2.711571818e-3` by the symbol `x_crit`.
- **Stale module map and bare imports (SF4):** the formalization guide (SHA-256 `5b6f4784...`) states 175 Lean files across 74 groups while its module map still omits 42 current groups and still contains the two unresolved bare imports `FluxSplit` and `PinnedCore`.
- **Z5 table row (SF6):** `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` still prints `72.412725` and `-24.141575`; `ERRATA.md` (SHA-256 `8d00fbb5...`) contains no entry for `72.424706`/`72.412725`/`24.141568`.
- **Zero-coupling product-Haar margin:** `RESULTS.md:554` still prints the superseded `(1+1/n')^2` bound; the pattern occurs on 48 lines across 18 Markdown files at snapshot, while `ERRATA.md` contains no `1+2/n` entry. (Some occurrences are in reports discussing the correction; they are counted as pattern hits, not as independent false claims.)
- **Candidate inbox stale coherence packages:** all 118 live stale-coherence records from the earlier scope audit were relocated to the same package file and line (118/118) in packages for the three affected notes/scripts/registries.

## 4. Verdict boundary

- **What is certified:** the seed certification metadata is internally consistent (with one non-blocking JSON bookkeeping discrepancy F1 and one snapshot-bound source drift); all load-bearing exact constants listed above are independently reproduced from definitions by a second pure-`Fraction` oracle with 74/74 passing checks; every known erratum is exactly located and still live on the pinned public surface and candidate inbox.
- **What is not claimed:** no actual 4D SU(2) Wilson statement is proved, refuted, or promoted. Reproducibility, statement-fidelity, and errata findings are support-layer results only; actual-Wilson existence, continuum limit, mass gap, and Clay remain `OPEN`.
- **Recommended corrections:** (i) replace the Z5 row values by `72.424706` and `-24.1415687` and add an `ERRATA.md` entry; (ii) replace living-doc `x_crit = 2.711571818e-3` by `x_*` and record the threshold-function distinction; (iii) qualify or repair the formalization-guide policy sentences, module map, and bare imports; (iv) replace `RESULTS.md:554` by `1 + 2/n'` and add the zero-coupling erratum; (v) populate or remove the `listed_not_actual` JSON field in the statement-fidelity audit output; (vi) re-pin `external_research/HANDOFF.md` in any future bundle refresh.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
