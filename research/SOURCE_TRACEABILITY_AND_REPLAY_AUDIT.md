# Source traceability, hash verification, and key-output replay audit of the completed-wave candidate queue

**Scope.** This report records a deterministic, read-only audit of completed-wave candidate packages queued for public archive inclusion. It matches each package's public report and companion files to its source workstream reports, scripts, and logs; verifies manifest digests; tests numeric headline summaries against source text; checks stated scope tokens; and replays key pure-standard-library verification scripts against their committed logs. It does not create or change any mathematical claim. No actual four-dimensional SU(2) Wilson theorem, continuum limit, mass gap, or Clay claim is promoted; all actual-Wilson targets remain `OPEN`.

## 1. Snapshot and headline verdicts

- Snapshot time: 2026-12-24T05:20:15Z. The completed-wave candidate queue held **704 package roots**: **703 readable manifests** and **1 malformed empty root** (no manifest and an empty files directory, zero files).
- **Manifest integrity: 1,256 / 1,256 packaged files matched their manifest SHA-256 (0 missing, 0 mismatches).** That is 710 Markdown report files plus 546 auxiliary files across the 703 readable manifests.
- **Source traceability: 667 / 710 Markdown files are byte-identical to a source report file** in the same workstream; the other 43 are edited public derivatives in 30 workstreams. Of the 546 companion files, 516 are byte-identical to source files; 30 are public-only release variants in 9 workstreams.
- **Numeric summary support: 311 / 311 manifests with numeric headline tokens in title or summary are supported** by source or package text after normalising comma separators, printed rounding, and `*10^-k` versus `e-k` notation; zero residuals remain.
- **Conflicting duplicates: 741 distinct destinations; 229 are claimed by more than one package root; 44 destinations carry more than one content variant across 33 workstreams.** These require per-destination keep/refresh/reject triage.
- **Key-output replay: 29 targets across 25 workstreams: 19 byte-exact stdout-versus-log matches, 6 passes under documented runtime/format normalisation, 2 passes after fixing misnamed package inputs, 2 as-shipped packaging defects, 0 unexpected failures.** One heavy script was not re-run within the per-script budget and is marked hash-verified only.

## 2. Static audit details

1. **Hash and file coverage.** All 703 readable manifests resolve to files on disk; no listed file is missing and no digest differs from the declared SHA-256. The single malformed root is a zero-file directory with no manifest and should be rejected or restored by its owner.
2. **Source traceability.** All 437 workstreams referenced by queued packages have a source report file; 428 have a committed log and 434 have a pure-standard-library Python check script (search depth two). The 43 edited Markdown reports span 41 package roots and 30 workstreams; 14 material-divergence rows in 10 workstreams have line overlap below 0.8 against the closest source report and have a source file newer than the package. The 30 public-only companion files come from 9 workstreams (18 distinct workstream/destination/byte families) and are mostly renamed public check scripts and logs.
3. **Conflicting variants.** The largest conflicts are: a toron certification destination with 5 roots and 4 content variants (17,400 bytes twice, 24,546 bytes, 35,259 bytes, and a 36,489-byte revision created at 00:26Z); an errata register with 2 roots and 2 variants across 4 destinations (full register 31,199 versus 35,980 bytes, versus a 58,193-byte source refreshed later); 6 roots with 2 variants on a full-space floor report; 7 roots with 2 variants on two helper files; and 4 roots with 3 variants on an external Lean audit. The full per-destination table with creation times, byte sizes, and SHA-256 values is in the machine register.
4. **Stale snapshot example.** One external-research synthesis package carries snapshot `2026-12-23 ~18:30 UTC` (15,690 bytes), whereas its source public synthesis is `2026-12-24 ~00:57 UTC` (39,195 bytes) and is newer than the package; line overlap is 0.054. It should be refreshed from source before archive inclusion.
5. **Missing input reads.** Four literal read-like file opens in packaged scripts refer to files not present next to the script, in exactly two packages: a consumer-contract check expecting `consumer_contract.json`, and a finite-torus verifier expecting `landscape_results.json`, `spectral_results.json`, and `audit_c25_results.json`. The remaining 68 literal opens found in packaged scripts are writer-side outputs created by the scripts themselves.
6. **Scope-token flags.** Four packaged reports contain no explicit `OPEN`/`open` token (three mathematical reports and one operations queue report); three packaged reports never mention Wilson (all operations/queue reports). These are review flags for the content gate, not findings that an actual-Wilson theorem is claimed proved.

## 3. Reproduced key outputs

Each script was run with Python 3 standard library only, `PYTHONHASHSEED=0`, a minimal environment, and an isolated working directory (or read-only in place for scripts that resolve repository-relative paths). Normalisation is limited to shell-wrapper lines (`EXIT=0`, date stamps), timing fields, unordered set print order, one dynamic landing-snapshot line, or one extra final summary line. Counts below are stdout PASS / FAIL counts.

| Claim area (workstream) | Script | Result | Counts | Match |
| --- | --- | --- | --- | --- |
| Principal-box transfer and trace chief (C01) | source `checks.py` | PASS | 21 / 0 | byte-exact |
| Principal-box consumer contract (C02) | source `checks.py` | PASS | 66 / 0 | byte-exact |
| Principal-box consumer contract package (C02) | packaged `C02_B2_checks.py` as shipped | DEFECT | - | fails opening `consumer_contract.json` |
| Principal-box consumer contract package + renamed input (C02) | packaged `C02_B2_checks.py` | PASS after fix | 66 / 0 | byte-exact |
| Centre-flux toron compact quotient (C03) | packaged `TORON_COMPACT_CENTRE_FLUX_CHECKS.py` | PASS | all checks passed | byte-exact |
| Weighted coherence and Lemma L (C05) | source `checks.py` | PASS | 270 / 0 | byte-exact |
| Coherence rigidity (C05) | packaged `COHERENCE_RIGIDITY_verify.py` | PASS | 87 / 0 | byte-exact |
| Coherence consumer scope (C05) | packaged `coherence_scope_checks.py` | PASS | 116 / 0 | byte-exact |
| SDPI Gram consumer bridge (C07) | source `checks.py` | PASS | 74 / 0 | byte-exact |
| SDPI consumer contract (C07) | source `consumer_contract.py` | PASS | 51 / 0 | byte-exact |
| Consumer DAG (C08) | source `checks.py` | PASS | 141 / 0 | byte-exact |
| Wilson consumer statements (C08) | packaged `wilson_consumer_statements_checks.py` | PASS | 95 / 0 | byte-exact |
| Consumer bridge (C09) | source `checks.py` | PASS (normalised) | 114 / 0 | extra final summary line |
| Consumer theorem boxes (C09) | source `consumer_cert.py` | PASS (normalised) | 22 / 22 line-lock | extra final summary line |
| Consumer scope audit (C09) | source `scope_audit.py` | PASS | 50 / 50 | byte-exact |
| Interface graph and cut-sets (C10) | source `wall_bridge.py` | PASS (normalised) | 126 / 0 | dynamic snapshot line |
| Constructive-RG consumer bridge (C10) | source `consumer_audit.py` | PASS | 68 / 0 | byte-exact |
| Existence scope bridge (C11) | source `scope_checks.py` | PASS | 37 / 0 | byte-exact |
| Pinned plaquette determinant (C11) | packaged determinant check script | PASS (normalised) | 32 / 0 | timing fields only |
| C12 consumer interface (C12) | source `checks.py` | PASS | 68 / 0 | byte-exact |
| Scope-typed consumer contract (C12) | source `checks.py` | PASS | 52 / 0 | byte-exact |
| UV-OS consumer bridge (C13) | source `bridge_certify.py` | PASS | 120 / 0 | byte-exact |
| E/mass-gap/H2 consumer contract (C13) | packaged `e_mass_gap_h2_consumer_contract.py` | PASS | 127 / 0 | byte-exact |
| C14 consumer DAG bridge (C14) | source `checks.py` | PASS (normalised) | 192 / 0 | set order only |
| C14 consumer theorem cards (C14) | source `checks.py` | PASS | 475 / 0 | byte-exact |
| C15 chief verdict (C15) | packaged chief-verdict check script | PASS (normalised) | 141 / 0 | wrapper date stamp only |
| Errata register (support) | packaged errata check script | PASS | 135 / 0 | byte-exact |
| Finite-torus testbed package (C19) | packaged finite-torus verifier as shipped | DEFECT | - | fails opening `landscape_results.json` |
| Finite-torus testbed package + renamed inputs (C19) | packaged finite-torus verifier | PASS after fix | 98 / 0 | byte-exact |
| Physical weight-6 channel check (C14) | packaged `physical_v6_channel_checks.py` | not re-run | author log 165.9 s rank phase | hashes verified only |

Totals: 19 byte-exact + 6 normalised passes + 2 passes after filename fixes + 2 as-shipped defects; zero unexpected failures. One heavy script remains not re-run within the 45-second per-script budget.

## 4. Two packaging defects and required fixes

1. **Consumer-contract check expects an input name that was changed by packaging.** The packaged check script opens `consumer_contract.json`, while the package ships the same JSON under the name `C02_B2_consumer_contract.json`. As shipped the script exits nonzero with FileNotFoundError; the source copy, and the packaged copy after renaming the input JSON to `consumer_contract.json`, reproduce the committed 66 PASS / 0 FAIL log byte-for-byte. Required fix: rename the packaged input or patch the script, then re-submit. No mathematical content changes.
2. **Finite-torus testbed verifier expects unprefixed inputs while packaging added prefixes.** The packaged verifier opens `landscape_results.json`, `spectral_results.json`, and `audit_c25_results.json`, while the package ships them as `AF_z2_landscape_results.json`, `AF_z2_spectral_results.json`, and `AF_c25_audit_results.json`. The packaged report also lists unprefixed script names while the scripts ship with an `AF_` prefix. As shipped the verifier exits nonzero with FileNotFoundError; copying the three JSON files to the expected names reproduces the source 98 PASS / 0 FAIL log byte-for-byte. Required fix: rename the three JSONs and align report script names, or patch the verifier, then re-submit. No mathematical content changes.

## 5. Recommended triage and scope

- Keep the newest coherent package variant per destination using the machine conflict register; where the newest package differs from a source updated later, refresh from source or request an owner update.
- Reject or ignore the malformed empty root, and treat older superseded revisions as duplicates rather than deleting archive history.
- Fix the two misnamed-input packages and refresh the stale external-synthesis snapshot; route the four missing-OPEN-token reports and three Wilson-free operations reports to the content gate for explicit scope wording.
- The audit certifies only hash, source-traceability, summary-token, scope-token, duplicate-variant, and script-replay facts. It closes no mathematical leaf and promotes no finite-lattice, testbed, or model-class result to an actual four-dimensional SU(2) Wilson statement; all such targets remain `OPEN`.

## 6. Reproduction

Pure standard-library Python 3.9.6 scripts: the static auditor writes a machine-readable register (counts, per-file hashes, source-twin classifications, conflict variants, scope flags, missing-input reads) plus a human table; the replay harness runs the 29 targets in isolated working directories and records script/log/stdout hashes, return codes, PASS/FAIL counts, and normalisation flags. Both scripts are read-only outside the audit slot directory, use no network or third-party packages, and make no changes to queued packages or the public archive. A companion self-check script verifies the frozen arithmetic and snapshot invariants and exits nonzero on any failure.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
