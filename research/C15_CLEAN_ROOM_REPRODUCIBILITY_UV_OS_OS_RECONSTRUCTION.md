# Clean-Room Reproducibility of Constructive UV-OS, OS Reconstruction and Mass-Gap Checker Suites: Deterministic Rerun Manifest, Exact Dependency Pins, Snapshot-Drift Isolation and Corruption Controls

## Summary

This study builds a self-contained, hash-pinned clean-room rerun manifest for the constructive UV-OS → Osterwalder-Schrader/Wightman reconstruction → mass-gap checker layer used in a 4D SU(2) Wilson gauge-theory research campaign. Seventeen pinned checker suites are re-executed from archived scripts in fresh isolated temporary directories with a minimal environment under `python3 -I`, twice per target, with SHA-256 pins, static AST hygiene auditing, companion-log matching, created-file discipline and a one-token tamper test per target. Sixteen targets pass cleanly: **16/16 targets, 2389/2389 checks, 0 failures, 16/16 tampers caught**, with byte-deterministic stdout, exit codes and created-file hashes. The seventeenth pinned target, a synthesis fixed-point and two-sided-class-extremum suite (70 checks, stored log 70/0), is shown to have a pure ledger-formatting snapshot drift: it reproduces deterministically at 68/70 with failures exactly in two literal-string metadata checks (A06, A07), and a temporary-only token normalization gives 70/0 with stdout byte-identical to the archived log. A deterministic corruption-control suite passes **28/28 groups and 806/806 assertions**. The study is reproducibility verification only: no actual 4D SU(2) Wilson existence, UV-OS, continuum-limit, mass-gap or Clay theorem is proved or claimed, and all such targets remain OPEN.

## 1. What was rerun, and how

Each target is an archived Python 3 checker script with its archived companion stdout log. The package records every script and log by SHA-256, together with the interpreter, tier, imported modules, file-I/O call sites and declared created files. Execution protocol:

- **Isolation.** Every run gets a fresh temporary directory and a minimal environment (`PATH`, `TZ=UTC`, `LC_ALL=C`, `LANG=C`), invoked through `python3 -I`. No third-party packages, no OS packages, no network.
- **Tiers.** Sealed targets are script-only with zero file I/O; static AST audit forbids `os`/`pathlib`/`glob`/`io` imports, `open`, write methods, network/process modules and `eval`/`exec`/`compile`/`__import__`/`input`/`breakpoint`. One data-pinned target stages two hash-pinned support files and imports one declared local module through an isolated `python3 -I -c` runpy launcher that prepends only its fresh temporary directory to `sys.path`. One sandbox-I/O target writes two declared files (`certificate.json`, `certify.log`) inside its fresh directory; file names and hashes are compared across runs. The drift-probe target uses an archived, hash-pinned support mirror.
- **Determinism.** Each clean target is executed twice in independent fresh directories; stdout, exit code and created-file hash maps must be identical, and stdout must match the pinned companion log.
- **Counts and tamper.** Summary `PASS`/`FAIL` counts must match the expected counts; one exact token in a temporary copy of each script (`PASS += 1` → `PASS += 0`, or the analogous counter increment) must cause failure, output divergence or count change.
- **Snapshot.** All pins are frozen at snapshot UTC `2026-12-24T16:08:02Z`.

## 2. Clean-room results (16 targets, 2389/2389 checks)

| Suite (neutral id) | Tier | Checks | Determinism | Log match | AST | Tamper | Label / scope |
|---|---|---:|---|---|---|---|---|
| abstract gap-repair core | sealed | 27/27 | yes | exact | clean | caught | PROVED abstract transfer/OS lemmas + COUNTEREXAMPLE finite-state family; Wilson hypotheses OPEN |
| consumer-contract v2 graph | sealed | 62/62 | yes | exact | clean | caught | PROVED consumer graph/constants; conditional bookkeeping only |
| two-state reversible OS family | sealed | 64/64 | yes | exact | clean | caught | PROVED finite-state model class + COUNTEREXAMPLE; exact mass gap 1 model only |
| DtN/Schur and multiplicity no-go | sealed | 692/692 | yes | exact | clean | caught | PROVED/COUNTEREXAMPLE finite-dimensional and solvable toys; not a Wilson impossibility theorem |
| finite-volume curvature bounds | sealed | 70/70 | yes | suffix marker `EXIT=0` | clean | caught | PROVED finite-volume actual Wilson curvature: Hessian floor 4, global −24β, CD for β<1/12, U* bottom −16β, CD fails β>1/8, bracket [1/12,1/8]; not continuum or gap |
| finite-torus single-link closure | sealed | 25/25 | yes | exact | clean | caught | PROVED/COUNTEREXAMPLE finite-volume actual Wilson local all-coupling no-go; local only |
| gap-transfer model checks | sealed | 26/26 | yes | exact | clean | caught | PROVED abstract reflection-positive transfer/free-scalar model class |
| independent gap referee | sealed | 17/17 | yes | exact | clean | caught | PROVED independent model-class referee |
| independent gap-repair referee | sealed | 18/18 | yes | exact | clean | caught | PROVED independent model-class referee |
| consumer-contract constants | sealed | 45/45 | yes | exact | clean | caught | PROVED exact rational consumer-contract constants and conditional implication bookkeeping |
| Schur-complement model checks | sealed | 66/66 | yes | exact | clean | caught | PROVED/COUNTEREXAMPLE finite-dimensional linear algebra and abstract block transfers |
| finite-data boundary checks | sealed | 116/116 | yes | exact | clean | caught | PROVED finite matrices, rational polynomials, single-plaquette loop moments |
| finite-rational model certificate | sealed | 141/141 | yes | exact | clean | caught | PROVED 2D and single-plaquette model class |
| model-class synthesis checks | sealed | 946/946 | yes | exact | clean | caught | PROVED finite algebra and certified decimal brackets |
| periodic 1⁴ Wilson cell series | data-pinned | 36/36 | yes | exact | clean | caught | PROVED finite-volume actual Wilson 1⁴ cell exact series and certified intervals; not larger boxes or continuum |
| local six-plaquette Wilson star kernel | sandbox-I/O | 38/38 | yes | exact | clean | caught | PROVED finite-volume local actual Wilson one-link marginal star kernel with L=4 combinatorics; local only |

Manifest overall line: `OVERALL: PASS targets=16/16 checks=2389/2389 fail=0 tampers_caught=16/16`.

Documented format variants (not suppressed): one companion log carries a trailing `EXIT=0` marker not emitted by its script and is accepted only through a declared suffix marker (tested by a control that rejects it without the marker); two scripts' printed `PASS` line counts differ from their check counters (39 printed lines for 25 checks in the single-link suite; zero `PASS `-prefixed lines for 946 checks in the synthesis suite), so for those two only the pinned summary counts and exact log bytes are enforced.

## 3. Seventeenth pinned target: exact snapshot-drift isolation

The synthesis fixed-point / two-sided-class-extremum suite (70 checks, archived log `SUMMARY PASS=70 FAIL=0`) depends on live-campaign ledgers. Its full support snapshot - 12 direct files plus 522 report files, 534 files total, each SHA-256-pinned, with aggregate report digest `fcf757fdd0fc408de0409564c293e276fce7d004cca87a06405994cd2d66c6bf` - was archived and replayed in a fresh isolated mirror.

- **Baseline:** deterministic 68 PASS / 2 FAIL, exit 1. The only failing lines are the two metadata checks asserting that all 24 G-rows of the current live board are OPEN and that the combined three-board row count is 68 with 68 OPEN rows (checks A06 and A07).
- **Cause:** the stored 70/0 log predates a ledger formatting refresh that changed the G-row status cell from `| OPEN |` to `| **OPEN** |`. Check A06 counts rows containing the literal `| OPEN |` and A07 aggregates that count into 68 total OPEN rows.
- **Proof of isolation:** normalizing only the staged temporary ledger copy (`| **OPEN** |` → `| OPEN |`) yields **70/0, exit 0, and stdout byte-identical to the archived log** (`stdout_equals_archived_log = True`). Every mathematical and schema check passes in both runs: the synthesis fixed-point no-go and Horn absorption tests, the exact two-sided class extremum with certified Bessel/interval bounds at β=1 and T=1,2,3, and the opening-ledger schema/public-scope checks (68 checks). The pinned script's tamper test is also caught.
- **Classification:** `SNAPSHOT-DRIFT-ISOLATED`; the two failures are formatting-sensitive ledger-string checks, not mathematics. Recommended upstream fix (not applied; pin preserved): normalize `*`/whitespace before testing the status cell.

**Combined accounting:** 17 pinned targets / 2459 checks = 16 clean-room PASS (2389/2389) + 1 snapshot-drift-isolated (70 checks, 68 pass, 2 formatting-sensitive failures with proved byte-identical normalized output).

## 4. Corruption controls (28/28 groups, 806/806 assertions)

A deterministic pure-stdlib suite exercises the package and the harness itself. All controls behave as required:

- **Per-target pin and seed controls (all 17):** one-byte script flip, one-byte log flip, log truncation, summary `FAIL=0 → FAIL=1` tamper, first `PASS → FAIL` tamper, forbidden-import injection, `eval` injection, tier-aware `open` injection (rejected in sealed/mirror tiers, allowed in data/sandbox tiers), sealed write injection, wrong script/log SHA-256 pin short-circuits before execution, aggregate report-snapshot tamper/drop, structural invariants (16+1 targets, 2389+70=2459 checks, pins and scope labels).
- **Harness execution controls (synthetic targets):** clean pass with byte-identical harness manifest/log on rerun; manifest schema and hashes; companion log with an extra line rejected; expected-PASS-count tamper rejected; behaviour-preserving tamper anchor makes the harness fail safe; nondeterministic `time.time_ns()` output rejected; same-stdout exit-code tamper rejected; undeclared created file in sandbox-I/O tier rejected; missing support file rejected; support hash mismatch rejected; sealed file write rejected by AST and created-file discipline; synthetic wrong-pin short-circuit; trailing-marker sensitivity; 574 real-package pin cross-checks (including all 534 archived snapshot files); independent AST audit clean on 17/17 archived scripts.

Final control line: `CONTROLS PASS groups_passed=28/28 groups_failed=0 checks_passed=806/806`.

## 5. Scope, caveats and limits

1. **No actual-Wilson theorem.** All suites are exact model-class, finite-state, finite-dimensional, finite-volume actual-Wilson local/curvature/series/star-kernel or consumer-contract checks. Actual 4D SU(2) Wilson existence, UV-OS, Osterwalder-Schrader/Wightman reconstruction, continuum limit, mass gap and the Clay statement remain OPEN. No finite or model-class result is promoted.
2. **Drift-isolated target.** The seventeenth target is deliberately not counted as a clean pass; its two failing metadata checks are isolated and proved to be ledger-formatting-only.
3. **Frozen snapshot.** Pins are frozen at the stated UTC snapshot; the archived support mirror makes the drift-probe result stable against later repository drift.
4. **Print-count and marker exceptions** are declared in the configuration and documented in the exact dependency list; no output is normalized or suppressed.
5. **No kernel-level formal audit** is claimed here; this study covers deterministic execution, pins, AST hygiene and corruption controls. A separate formal Lean/rational core is outside its scope.

## 6. Artifacts

The reproducibility package contains the harness, the machine-readable pin configuration, the generated run manifest and output log, the exact dependency list (runtime, per-target pins, support snapshot, AST-observed modules and I/O, reproduce commands), the snapshot-drift probe and its JSON/log, and the corruption-control suite and log. Together they permit independent re-execution of all sixteen clean targets and the isolated seventeenth target from the archived scripts and logs under the stated protocol.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
