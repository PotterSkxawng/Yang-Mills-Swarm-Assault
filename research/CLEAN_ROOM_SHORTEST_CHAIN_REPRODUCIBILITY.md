# Clean-Room Rerun Manifest, Dependency Closure and Corruption Controls for the Canonical Shortest Actual-Wilson Proof Chain

## Summary card

- **Claims and labels.**
  1. **Clean-room rerun certificate (`PROVED`, finite reproducibility scope only).** Six load-bearing check suites supporting the canonical shortest actual-Wilson proof chain and consumer DAG were copied byte-identically into isolated clean-room directories and executed twice from fresh copies with a minimal environment and working directory inside the clean room. Four self-contained suites reproduced **115/0, 114/0, 60/0 and 42/0** checks (zero file reads, standard library only); a referee-replication suite reproduced **149/0** inside a dependency-closure sandbox; and an opening-ledger stress-test suite reproduced **70/0** against a frozen reconstructed snapshot and **68/2** against the live ledger (the two live failures are a format-only snapshot-drift erratum; all 24 rows remain OPEN). Semantic pinned-pass aggregate: **550 PASS / 0 FAIL** across six suites; live rerun: **548 PASS / 2 FAIL**, both snapshot-dependent. All six primary committed artifacts regenerate byte-exactly; run1 == run2 for every suite.
  2. **Exact dependency list and static AST audit (`PROVED`).** Each self-contained suite has exactly one runtime input (its byte-identical script) plus the Python 3.9.6 standard library; static AST audit confirms zero read-mode file calls and zero network imports. Two external-read suites are executed in dependency-closure sandboxes with every read input pinned by SHA-256 at its repository-relative path: 2 closure files for the referee replication and 528 for the opening-ledger stress-test (520 report snapshots plus 8 ledger/campaign/slot inputs). The complete hashes are recorded in a deterministic manifest and rendered dependency list. A live-snapshot reconciliation script is excluded after static audit as non-hermetic (it reads dozens of live sibling artifacts and embeds a wall-clock timestamp).
  3. **Snapshot-drift erratum (non-semantic).** The opening-ledger stress-test checks for the literal token `| OPEN |` on the 24 report global bottleneck rows. The live ledger has since reformatted those status cells as `| **OPEN** |`, so the live rerun is **68 PASS / 2 FAIL** (two snapshot-dependent checks only) versus the committed **70/0**. A frozen reconstructed fixture restoring only that token on the 24 rows reproduces the committed log byte-exactly at **70 PASS / 0 FAIL** in two fresh sandboxes. The snapshot-dependent checks are marked separately; this is a reproducibility erratum, not a mathematical failure. Two further non-semantic prose-vs-log drifts are recorded: a reconciliation log was later extended from 118 to 156 checks and a referee log from 148 to 149 checks.
  4. **Corruption controls (`PROVED`, 55 PASS / 0 FAIL).** Tamper detection: 36/36 tampered script copies, 42/42 tampered committed-log copies and 3,180/3,180 tampered closure-file copies detected by SHA-256 mismatch, with manifest self-pins verified. Environment controls: all four core suites are invariant under hash-seed sweeps, working-directory relocation and stripped environments. Semantic mutation controls: **23/23** targeted graph-rule, expected-count and constant mutations of checker copies are killed by the checkers (`FAIL>0` or nonzero exit). Input-corruption controls: **7/7** corrupted sandbox inputs (ledger rows, campaign JSON, report card, public token, exported cut set) are killed. Pin audit: all 19 inherited manifest pins verify, and all seven current committed logs match canonical volumes (115, 114, 60, 42, 149, 70, 156; zero failures).
  5. **Ledger relevance.** Delivers the reproducibility core for the canonical shortest actual-Wilson chain and consumer DAG: runnable manifest, exact dependency closure, pinned-vs-live snapshot separation, and corruption controls. No actual 4D SU(2) Wilson target is closed or promoted.
- **Scope.** Exact finite reproducibility, static dependency audit, hash/tamper/mutation/input-corruption controls, and snapshot-drift errata only. This is not an actual 4D SU(2) Wilson theorem; every actual-Wilson target (existence, UV-OS, clustering/hypothesis input, diagonal H2/H1/locality, mass gap, continuum, Clay) remains `OPEN`.
- **Constants and hashes.** Python 3.9.6 (CPython), darwin arm64. Harness SHA-256 `6c8528da5b7955c30968803b205157b1251b65258a8a3c95f087807fb1e2bc8c`; dependency renderer `844e5d37e3a645019fdbd988808f3ec5307a94c160c228d50fff19b2ccafe83d`; corruption harness `2666276aa9675cb1fbcc89c5229ee2d3e02aea2452d85016324ca029ae8e7f65`; manifest `cd8824d0551b2580675cbb2784f55cb09d85d58a834bc39c930a4d438ce8e01c`; rerun transcript `891d91b667e6fc7eeeefaa875a94464b33d4e354516f9ef2aa2815f4022cdd47`; dependency list `b8fd22f6a3889bfe9ba5756679c235a5ef2de94dd0b17b777bde6e5aba974871`; corruption transcript `7e652628ff006303274dab00921c7c4d36f8563639003d4f7c6bba8954b2a910`; corruption manifest `a6cf41651730642d12e6cac3253e077b8b378edfd9fcb97bc608c6af35272a39`; pinned ledger fixture `7eda262d682616cf4a5823dfa75a24e8435904eefaf77d441d540b91987ac226`; live ledger `7ca5f366d9d99c2cf0115aeed46a13c841405c4e124e17dcd600ce8f918ec064`. Totals: 6/6 suites, 6 byte-exact primary artifacts, 1 snapshot-drift erratum, live 548/2, pinned 70/0, controls 55/0, mutations 23/23, input corruptions 7/7.
- **Files.** Claim, report, public report, clean-room harness, dependency renderer, corruption-control harness, manifest, dependency list, rerun transcript, corruption transcript, corruption manifest, pin audit, pinned ledger fixture, and submission log.
- **One-line summary.** An independent clean-room rerun and deterministic SHA-256 manifest reproduce the canonical shortest actual-Wilson proof-chain and consumer-DAG check suites byte-exactly (six suites, 550 semantic checks, zero failures), pin the exact dependency closure, pass 55 corruption controls, and isolate one non-semantic snapshot-format drift as a reproducibility erratum.

---

## 1. Clean-room protocol and checks

1. Each suite script is copied byte-identically into two isolated clean-room directories, with source/copy SHA-256 equality verified before execution.
2. Runs use a working directory inside the clean room and a minimal environment (`PYTHONHASHSEED=0`, no bytecode writes, no user site, C locale, home and temporary directory inside the run directory). Stdout, stderr, exit code and generated files are captured as bytes.
3. Determinism compares semantic stdout (path-dependent final runner lines and one trailing-newline convention normalized), stderr, generated-file hashes and exit codes across the two runs.
4. A static AST audit records every import and every file-read/write call with line, target and mode. Self-contained suites require zero read calls, standard-library-only imports and no network modules.
5. External-read suites execute in dependency-closure sandboxes containing byte-identical copies of every read input at repository-relative paths; every closure file is SHA-256 pinned.
6. The opening-ledger stress-test runs under live inputs, under a frozen reconstructed pinned snapshot, and under input-corruption variants. The manifest and rerun transcript contain no timestamps or durations; elapsed times are printed to stdout only.
7. Corruption controls run in a scratch directory that is removed at exit and write deterministic transcripts plus a live-fact pin audit.

## 2. Final clean-room results

| Suite | Kind | Expected | Run1 | Run2 | Exit | Deterministic | Primary committed match | Closure files | Status |
|---|---|---:|---:|---:|---:|---|---|---:|---|
| Canonical proof-chain certificate | self-contained | 115/0 | 115/0 | 115/0 | 0/0 | yes | exact generated log | 0 | **PASS** |
| Scope-enforced consumer contract | self-contained | 114/0 | 114/0 | 114/0 | 0/0 | yes | exact stdout log | 0 | **PASS** |
| Canonical graph structural checks | self-contained | 60/0 | 60/0 | 60/0 | 0/0 | yes | exact generated log | 0 | **PASS** |
| Graph-repair certificate | self-contained | 42/0 | 42/0 | 42/0 | 0/0 | yes | exact stdout log | 0 | **PASS** |
| Independent referee replication | dependency closure | 149/0 | 149/0 | 149/0 | 0/0 | yes | exact generated log | 2 | **PASS** |
| Opening-ledger stress-test | dependency closure | 70/0 pinned | 68/2 live | 68/2 live | 1/1 | yes | pinned stdout exact; live drift A06,A07 | 528 | **PASS_WITH_SNAPSHOT_DRIFT** |

- Supplemental stdout comparisons are normalized only for path-dependent runner tails and one extra trailing newline; both normalize to the primary committed logs.
- Raw stdout for the proof-chain and referee suites contains the absolute clean-room script path in its final line, so raw hashes differ across run directories while semantic stdout and the generated logs are byte-identical. This explained the two non-determinism flags in an earlier interrupted run; both are now correctly classified as deterministic semantic output.

## 3. Snapshot-drift erratum and pinned-vs-live separation

- The live report global ledger uses bold `| **OPEN** |` status cells; the opening-ledger stress-test checks the literal token `| OPEN |`. The committed log is therefore 70/0 while the live rerun is 68/2, failing only the two snapshot-dependent checks (A06, A07). All 24 rows remain OPEN.
- A frozen reconstructed fixture, differing only in restoring `| OPEN |` on the 24 rows (24 substitutions), was pinned by SHA-256. Two fresh isolated sandboxes using it reproduce the committed log **byte-exactly at 70/0**.
- Snapshot-dependent checks are marked separately in the manifest; the suite is classified PASS_WITH_SNAPSHOT_DRIFT and the drift is recorded as a non-semantic reproducibility erratum, not a failure.
- Two additional non-semantic prose-vs-log drifts are recorded: one reconciliation log was extended from 118 to 156 checks, and one referee log from 148 to 149 checks, after the prose summary was written. Conclusions are unchanged.

## 4. Dependency closure and exclusions

- Four self-contained suites: one runtime input script each plus the Python standard library; zero reads; zero network imports; one write call in the proof-chain suite and one in the graph suite.
- Referee replication closure: 2 pinned files (a legacy consumer-DAG JSON and a proof-chain log).
- Opening-ledger stress-test closure: 528 pinned files (520 report snapshots plus 8 ledger/campaign/slot inputs).
- One live-snapshot reconciliation script is statically audited and excluded from clean-room replay because it reads dozens of live sibling artifacts and embeds a wall-clock timestamp.
- An inherited reproducibility manifest from the preceding wave (six seed suites, 738/0 checks, 5 byte-exact, 1 set-order erratum) has all 19 script/report/artifact pins verified against current files.

## 5. Corruption controls (55 PASS / 0 FAIL)

- **T - tamper detection:** 36/36 script mutations, 42/42 committed-artifact mutations and 3,180/3,180 closure-file mutations detected by SHA-256 mismatch; all original pins match; manifest self-pin and harness pin match.
- **E - environment invariants:** all four core suites invariant under six additional hash seeds, working-directory relocation, and stripped environment.
- **M - semantic mutation killing:** 23/23 mutations (graph-rule premises, expected bundle/cut counts, constants such as `1708/25→1709/25`, `363→364`, and a dyadic-threshold rescale) produce failures in their checker.
- **I - input-corruption killing:** 7/7 sandbox corruptions detected (dropped campaign from ledger JSON; closed ledger row; the public repositoryrt slot token; removed report card; extra exported bundle leaf and dropped exported cut in a consumer DAG; live-ledger drift consistency 68/2).
- **Adjudication of earlier control failures:** four initial control failures were test-harness defects, not checker gaps: a byte-swap generator swapped identical adjacent bytes in 11 report files (fixed to swap distinct bytes); one dyadic mutation still satisfied the inequality (strengthened); one DAG open-leaf deletion left the independent certificate unchanged (replaced with a dropped exported cut, which is killed); and a first-match log regex captured an embedded snapshot summary rather than the final summary (fixed to last match). All now pass; no seed checker was modified.

## 6. Verdict and scope

The canonical shortest actual-Wilson proof-chain and consumer-DAG check suites are clean-room reproducible from a deterministic SHA-256 manifest with exact dependency closure and 55/55 corruption controls. Labels: `PROVED` for finite reproducibility, dependency closure and corruption controls; `ERRATUM` (non-semantic) for the snapshot-format drift; `OPEN` for every actual 4D SU(2) Wilson target. No physics or mathematical claim beyond finite reproducibility is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
