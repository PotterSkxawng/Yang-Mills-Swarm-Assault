# Independent Clean-Rerun Package for the Campaign C12 Computational Corpus

## Integrator card

- **Ledger item moved:** computational tests and certified checks (ledger item C12-L6) - from an OPEN / seed-only rerun state to a delivered, hash-pinned, single-command clean-rerun package covering the seed corpus, the chief adjudication suite, the campaign worker/referee/certification corpus, 15 campaign key suites, one predecessor suite, and the aggregate prior harness. Cross-walk evidence only for moving-CFN, scalar reduction, errata, and separators; other ledger items are untouched; no actual-Wilson item is discharged.
- **Exact claims and labels:**
  1. `PROVED` (reproducibility certificate; abstract/model-class arithmetic only): 42 manifest entries replayed cleanly in fresh empty sandboxes, with `2274` direct PASS / `0` FAIL and `92` aggregate prior-harness PASS / `0` FAIL (`2366` total manifest PASS lines), plus one accepted certificate verification. The harness reports `SUMMARY PASS=184 FAIL=0 DIRECT_PASS=2274 DIRECT_FAIL=0 AGGREGATE_PASS=92 AGGREGATE_FAIL=0 VERIFY_ACCEPTED=1` in `rerun.log`.
  2. `PROVED` (static purity and dependency audit): all pinned scripts are standard-library only except one declared local module (`verify_cert` for the two-step interval certificate); no network modules; write calls occur only in suites declaring sandbox writes; special calls are allowlisted (one seeded `__import__("random").Random(...)`, one `os.chdir(script_dir)` for the certificate generator, `subprocess.run` only inside the aggregate prior harness). Every file-reading suite stages exactly its declared read-only dependencies.
  3. `PROVED` (isolation and determinism): every suite runs in an empty temporary directory; sandbox file sets equal declared write sets; files declared equal to stdout match byte-for-byte; the generated interval certificate `certificates.json` matches its recorded certificate byte-for-byte (SHA-256 `79c54313ee2086225ec104525480256a4f29d8dd16d6cce6e68f918f0bad787a`) and passes `verify_cert.py` (`VERIFY PASS`); the four log-drift suites replay deterministically in two fresh sandboxes.
  4. `ERRATUM` (non-load-bearing recorded-log drift, four items): three historical recorded logs differ from current scripts only in presentation/tooling wrappers, and one recorded log embeds a workspace absolute path (details in §3). Every suite's pass/fail counts and numerical outputs agree with its recorded log; no check result changed.
  5. `OPEN` (actual 4D SU(2) Wilson): `(SI+)` / `(SI+)_{as}^{32}` / bounded moving coboundary, scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, `B_eff <= B_L` / `= B_L`, literal L10 / `(E1)`, transient centering, named Smith/Balaban readings, UV transfer, existence, and mass gap all remain OPEN. The package certifies replayability of abstract/model-class exact checks only.
- **Scope:** exact arithmetic, difference-equation identities, finite-dimensional/scalar model-class witnesses, threshold/barrier arithmetic, line-locked source checks, and DAG/bridge checks. No actual 4D SU(2) Wilson proof, counterexample, or continuum/mass-gap claim is added; no gauge-theory lattice computation is performed.
- **Constants (as replayed in the pinned suites; not newly derived by this lane):** `c_G = 11/(3 pi^2) = 0.3715110066885718...`, `c_* = 17/(3 pi^4) = 0.0581738994432112...`, `gamma_2 = c_*/c_G^2 = 51/121` exact, `B_L/A_L = 17/(11 pi^2)`, `A_L(3) = 0.408146557323525...`, `B_L(3) = 0.063910560808055...`, `A_L(13) = 0.952906917895741...`, `B_L(13) = 0.149213105997897...`, `c_* != 0.058` (difference `1.7390e-4`); barrier `h_min = 1467`; saturated block minimax `1` and envelope `4/h` vs fixed-`theta` Gaussian minimax `1/8` and envelope `1/(2h)`; sharpened `C_v` rational test `478/675 < 317/100`; canonical `M = 20 = 4*3+8` and fallback `M = 32 = 4*6+8`; `k_*(M=32,u_0=200,U_*=10)=0` (parameter-dependent). Exact values and all witness inputs are exercised inside the replayed suites.
- **Files (this package):** `CLAIM.md`, `MANIFEST.json`, `rerun.py`, `rerun.log`, `DEPENDENCIES.md`, `REPORT.md`.
- **One-line public summary:** A single hash-pinned command replays 42 campaign computation/check entries in fresh isolated sandboxes (2,366 manifest PASS lines, 0 FAIL) with static purity and dependency audits, reproducible artifacts, and four documented log-only drift notes, while every actual 4D Wilson target remains open.
- **Opening exploited:** The campaign's computational core had been rerun piecemeal (seed suites, chief adjudication suite, per-lane worker logs, and an ad hoc chief ledger), with no single frozen manifest pinning every script, report, recorded log, staged input dependency, side effect, and expected count, and no static/isolated audit of the full corpus.
- **Result -> ledger status change:** One runnable manifest + harness (`python3 rerun.py --root . --manifest MANIFEST.json --log rerun.log`, run from the package directory) verifies all pins, audits imports/file calls, replays all entries in fresh sandboxes, and checks artifacts/determinism -> C12-L6 reproducibility package delivered (`PROVED` as a clean-replay certificate within model/abstract scope); four non-load-bearing log-hygiene errata recorded; actual-Wilson status unchanged `OPEN`.

---

## 1. Method and package design

`MANIFEST.json` (schema `c12-clean-rerun-manifest-v2`) freezes 42 suite entries: six seed suites, the chief adjudication suite, 18 campaign worker/referee/certification/bridge/wildcard entries (including the two-step interval certificate), one aggregate prior harness, one predecessor suite, and 15 campaign key suites (including the campaign chief adjudication suite). Each entry pins the script, its claim report, its recorded log, every staged input dependency, auxiliary scripts, and step logs by SHA-256; declares expected PASS/FAIL counts, summary parser, interpreter flags, log-relation rule, static import/file-call/special-call audit, and expected sandbox writes. `DEPENDENCIES.md` lists every distinct pinned path with role and hash, the per-suite replay matrix, and the suite-to-ledger map; individual slot identifiers are intentionally omitted from this public report and retained in those package files.

`rerun.py` executes four layers:

1. **L0 pin integrity:** verifies schema, suite/expectation arithmetic, and every SHA-256 pin (scripts, reports, recorded logs, staged dependencies, auxiliary scripts, step logs).
2. **L1 static purity/dependency audit:** parses every pinned script (and auxiliary script) with `ast`; compares imports, file-call modes (`open:r/w`, `Path.read_text`) and special calls against manifest declarations; checks imports are in a standard-library allowlist (or declared local module), no network modules, write calls match declared writes, and file-reading suites stage exact read dependencies.
3. **L2 isolated replays:** copies only staged inputs into a fresh empty temporary directory, runs with `python3 -I -B` (fixed minimal environment, `PYTHONHASHSEED=0`, no `PYTHONPATH`) - except the two-step interval certificate which uses `-S -B -E` only to allow its sibling local import without site-packages - and checks return code 0, empty stderr, expected PASS/FAIL counts, recorded-log relation, stdout/artifact checks, exact sandbox write set, and determinism for drift suites in two fresh sandboxes. Independent sandboxes run in parallel, with retry on timeout under host load; the emitted log is deterministic in manifest order.
4. **L3 summary arithmetic:** checks replayed totals against manifest expectations and verifies the explicit OPEN scope declaration.

Exact command (from the package directory):

```
python3 rerun.py --root . --manifest MANIFEST.json --log rerun.log
```

## 2. Clean replay results

| Group | Entries | Checks / PASS | Log relation |
|---|---|---|---|
| Seed suites (constants, moving CFN, scalar classification, Abel, transient, forcing, thresholds) | 6 | 430 PASS (126+47+124+49+40+44), 0 FAIL | 6 exact byte-identical |
| Chief adjudication suite | 1 | 26 PASS, 0 FAIL | exact |
| Campaign worker / referee / bridge / certification / wildcard entries | 18 | 802 PASS, 0 FAIL (includes two-step certificate 21 PASS + 1 verification) | 15 exact, 3 drift notes |
| Predecessor suite | 1 | 23 PASS, 0 FAIL | exact |
| Campaign key suites (including chief suite) | 15 | 993 PASS, 0 FAIL | 14 exact, 1 path drift |
| **Direct suites subtotal** | **41** | **2274 PASS, 0 FAIL** | 38 exact, 3 drift entries + 1 path drift |
| Aggregate prior harness (18 integrity + 74 independent derivations; embeds the 430 seed replays) | 1 | 92 PASS, 0 FAIL | exact |
| **Manifest PASS-line total** | **42 entries** | **2366 PASS, 0 FAIL** + 1 certificate verification | 38 exact, 4 documented drift relations |

Harness log result: `SUMMARY PASS=184 FAIL=0 DIRECT_PASS=2274 DIRECT_FAIL=0 AGGREGATE_PASS=92 AGGREGATE_FAIL=0 VERIFY_ACCEPTED=1` (the 2,366 replayed PASS lines are verified from suite summaries/outputs inside sandboxes and are not re-counted in the 184 harness PASS lines). The aggregate prior harness re-verifies the six seed suites inside its own isolated replay; those 430 checks are not double-counted in the 2,366 manifest PASS-line total.

## 3. Recorded-log drift errata (non-load-bearing, all counts identical)

| Drift item | Recorded log vs clean stdout | Rerun verdict |
|---|---|---|
| 1 (worker check) | Current script stdout differs in exactly 3 label strings (old seed-report identifiers vs generic prior-work wording); all other lines identical; PASS=34 FAIL=0 both. | `ERRATUM` - stale recorded-log labels; numbers unchanged; clean stdout hash `9310823d5ebe39b8...`; deterministic across two sandboxes. |
| 2 (worker check) | Recorded log appends shell-wrapper line `EXIT=0` after `SUMMARY PASS=27 FAIL=0`; clean stdout equals the log without that line. | `NOTE` - wrapper artifact, not script output; PASS=27 FAIL=0; deterministic. |
| 3 (source-audit check) | Recorded log differs in column-padding whitespace on 8 PASS lines; whitespace-delimited token stream identical on every line; PASS=13 FAIL=0 and identical SUMMARY. | `NOTE` - whitespace-only drift; deterministic. |
| 4 (worker check) | Recorded line S4.0 embeds the workspace absolute path to `sec03.tex`; sandbox replay prints its own temporary absolute path. Exactly 1 path-only line differs; other 54 lines and PASS=55 FAIL=0 identical. | `NOTE` - machine-path artifact; normalized output deterministic across two sandboxes. |

All remaining 38 manifest entries have byte-identical stdout (SHA-256 match) to their recorded logs. No check failed or changed result; no load-bearing statement, constant, or theorem is affected by these four drift notes.

## 4. Sandbox writes, artifacts, and dependency inventory

- Exact writes: only declared suites create files: five check suites write `checks.log` equal to stdout; the two-step interval certificate writes `certificates.json` (byte-identical to the pinned recorded certificate) and `checks.log` equal to stdout, then its verifier prints `VERIFY PASS`; one bridge suite writes its own staged contracts JSON inside its sandbox (write-set verified); the aggregate prior harness writes `rerun.log` equal to stdout. All other entries leave the sandbox with exactly the staged inputs.
- Read dependencies: one bridge suite stages five pinned repo files (research notes + three seed reports); three source-audit/worker suites stage the pinned Smith `sec03.tex` (one also stages `smith.txt` and `CHECKSUMS.txt`); one bridge suite stages nine pinned static reports/logs; the aggregate prior harness reads only its own 19 pinned files from the repository and its staged manifest. Complete per-file SHA-256 pins, roles, per-suite import/file-call/special-call declarations, write sets, and suite-to-ledger map are in `DEPENDENCIES.md` and `MANIFEST.json`.
- Explicitly excluded at freeze (not replayed or claimed here): a live-directory audit script (reads live agent-directory listings/report snapshots, so not reproducible under a frozen hash manifest); a red-team checks script reading mutable campaign lane/ledger files and a task prompt; a Lean audit driver (requires external Lean 4 toolchain and writes Lean files); a public duplicate of one boundary-check suite; an in-progress interval-certification slot with no report; and a wildcard check whose recorded log contains 1 FAIL (58 PASS / 1 FAIL, not an accepted clean log). Their reports/logs remain cited by the campaign but are outside this clean-rerun certificate.
- Cross-check with the chief rerun ledger: the campaign's grand verified total (1597 PASS = 430 seeds + 26 chief + 23 predecessor + 45 campaign chief + 1073 accepted campaign entries) decomposes into 125 excluded live/Lean/mutable entries plus 948 accepted campaign entries included here; this package covers 1472 of those 1597 directly, adds 802 worker/referee/bridge/certification checks and one aggregate prior-harness entry (92 PASS), all re-verified from frozen pins and isolated sandboxes.

## 5. Ledger status change and limitations

- **C12-L6:** computational tests/certified checks - clean-rerun package delivered: one hash-pinned manifest, static purity/dependency audit, isolated deterministic replays of 42 entries (2274 direct + 92 aggregate PASS, 0 FAIL), exact dependency inventory and runnable command. `PROVED` as a reproducibility certificate within abstract/model-class scope.
- **Neighboring moving-CFN / scalar-reduction / errata / separator ledger items:** cross-walk computational evidence only; no theorem-standing upgrade is made here.
- **Remaining ledger items and all actual 4D SU(2) Wilson targets:** untouched and `OPEN`.
- **Limitations:** this package certifies arithmetic/replay reproducibility only. It does not re-derive every theorem, does not replace independent mathematical review, does not freeze mutable campaign ledgers, and does not supply any actual-Wilson input, gauge-theory determinant, continuum limit, existence theorem, or mass-gap proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
