# Adversarial Clean-Room Audit of Accepted Finite-Volume Proof Cores: 11/12 Byte-Identical Replays, One Timing-Token Non-Determinism, and Three Integrity Holes in the Accepted Clean-Room Harness

## Integrator card

- **Exact claims and labels:**
  1. **Clean-room replay of 12 accepted finite-volume cores - `PROVED` (finite/exact computation).** Each core was copied into a fresh directory and run twice under isolated environments (`PYTHONHASHSEED` 0 vs 424242, `LC_ALL` C vs en_US.UTF-8, `TZ` UTC vs Pacific/Auckland). **11/12** reproduce stdout **byte-for-byte** against committed logs across both runs; side artifacts also match byte-for-byte for the identifiability catalogue (`checks.log`, `witness_catalogue.json`) and the exact-interval audit (`certificates.json`). The 12th, the exact-interval audit, prints 138 PASS / 0 FAIL and byte-identical `certificates.json`, but its summary line embeds elapsed seconds (`=== SUMMARY: 138 PASS / 0 FAIL (3.5s) ===`), so raw stdout/log hashes differ between runs; after normalizing only that timing token the hash is `8695e134…`, matching the downstream manifest expectation. No mathematical FAIL occurred in any core.
  2. **`COUNTEREXAMPLE` to the accepted clean-room harness integrity controls.** Corrupting one byte of the committed multi-defect seed log in place, of another committed seed log, or of the committed clean-room log leaves the harness exiting **0 with `REPRO SUMMARY: PASS=27 FAIL=0`** even though the on-disk file no longer matches its manifest SHA-256. Root cause: the positive loop checks only that each committed log file exists (`logp.exists()`), never its hash; negative control 3a flips an in-memory bytearray rather than checking on-disk drift; control 3d is an in-memory tautology that never invokes the harness.
  3. **`COUNTEREXAMPLE` to the documented standalone clean-room copy.** Copying the clean-room package directory alone and running the documented one-command entry point fails (exit 1, `FileNotFoundError`) at the first seed because the harness resolves seed scripts at fixed paths two levels above the package. The documented claim "from a clean copy of this package directory `bash run_all.sh`" is false unless the surrounding seed tree is also present.
  4. **Coverage verdict - `PROVED` (inventory).** The accepted clean-room manifest pins six seed scripts plus its own independent checker. **11 of the 12 accepted finite-volume cores replayed here are absent** from that manifest (including the 49-PASS multi-defect frontier, the 43-PASS identifiability catalogue, four twist-LP/audit scripts, the exact-interval audit, and the consumer bridge audit). The claim "reruns every seed computation script" is therefore not a manifest for **all** accepted proof cores.
  5. **Controls that do work - `PROVED`.** Pristine harness: exit 0, `PASS=27 FAIL=0`, stdout byte-identical to committed `repro_run.log`, identical under both environments and under Python 3.12.15. Mutating a manifest log hash, appending a benign comment to the independent checker, or appending a benign comment to a seed script are each detected: exit 1, `PASS=26 FAIL=1`. The independent checker's output hash matches the manifest under Python 3.9.6, 3.12.15 and 3.13.18.
  6. **Stale seed warning - `PROVED` erratum.** The adversarial audit report's snapshot warning that the multi-defect script returns 0 vertices and crashes is stale: the current multi-defect script reproduces **49 PASS / 0 FAIL** and its committed log byte-for-byte.
- **Scope:** finite-`N` rational/LP/interval/reduced-model computation cores only. No actual 4D SU(2) Wilson value, gap, twisted ratio, sector convergence, or continuum theorem is claimed; all actual-Wilson targets remain `OPEN`.
- **Constants verified:** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765e-4`; `r_3 = 0.999918624759`; `r_23 = 0.999902349710`; `r_13 = 0.999877937138`; `r_all = 0.999860499586`; `r_min = 0.999755874276`; 64 fractional-cover vertices in 4 orbits; `K_S` multiset `3/2 (28), 5/4 (28), 1 (35), 7/8 (1), infinity (35)`; clean-room checks `63/63`; harness checks `27/27`; exact-interval audit `138 PASS / 0 FAIL`; multi-defect frontier `49 PASS / 0 FAIL`; identifiability catalogue `43 PASS / 0 FAIL`.
- **Files:** `redteam_runner.py` (three-phase runner), `CLEANROOM_MANIFEST.json` (all source/log SHA-256 pins, rerun comparisons, coverage map), `phase1_results.json`, `phase2_results.json`, `phase3_results.json`, `make_outputs.py`, `redteam_run.log`.
- **One-line public summary:** Independent isolated replay reproduces all 12 accepted finite proof cores (one only after normalizing a printed elapsed-time token), while adversarial boundary tests expose three on-disk log-integrity holes, a false standalone-copy claim, and an 11-of-12 coverage gap in the accepted clean-room harness.
- **Opening exploited:** the absence of a hostile audit of clean-room manifests - whether corruption controls actually fail on on-disk drift, whether claimed isolation is real, whether outputs are deterministic under changed environments, and whether manifests cover all accepted cores rather than one package's seed subset.
- **Ledger item moved:** **C23-L5** (clean-room reproducibility manifests for all accepted proof cores) moves from `OPEN` to **audited: 12-core independent manifest supplied; accepted harness has certified counterexamples; full closure requires fixing the three holes and packaging the remaining cores**. Supporting moves: **C23-L7** (exposed non-deterministic timing artifact, missing manifest coverage, false standalone claim) and **C23-L1** (independent exact replay of constants/checks).

---

## 1. Method

For each accepted finite-volume core we (i) recorded SHA-256 hashes of the script and committed log/artifacts, (ii) copied the script and its exact dependency closure into a fresh isolated directory, (iii) ran it twice under two sanitized environments, (iv) compared stdout and generated files byte-for-byte against committed logs, and (v) repeated the same discipline against the accepted clean-room package under adversarial mutations. All originals were read-only; all sandboxes and logs live under this lane only. Pure Python 3 standard library, no network, no repository edits.

Reproduction from the workspace root:

```sh
python3 redteam_runner.py phase1   # inventory + two isolated reruns of all 12 cores
python3 redteam_runner.py phase2   # pristine + 7 adversarial tests on the clean-room package
python3 redteam_runner.py phase3   # 24 corruption controls on this lane's pins
python3 make_outputs.py            # rebuild CLEANROOM_MANIFEST.json and redteam_run.log
```

## 2. Phase 1 - Independent clean-room replay (12 cores)

| Accepted core (descriptive) | rc (run1/run2) | stdout deterministic across env? | comparison with committed artifacts | verdict |
|---|---:|---|---|---|
| Multi-defect fractional-cover frontier (`multidefect.py`, 49 PASS) | 0/0 | yes | stdout BYTE_EQUAL to `multidefect.log` | PASS |
| Identifiability catalogue (`checks.py`, 43 PASS) | 0/0 | yes | stdout BYTE_EQUAL to `run.out`; produced `checks.log` and `witness_catalogue.json` BYTE_EQUAL | PASS |
| Twist-LP audit (`audit_lp.py`) | 0/0 | yes | stdout BYTE_EQUAL | PASS |
| Numeric theta/root audit (`audit_numeric.py`) | 0/0 | yes | stdout BYTE_EQUAL | PASS |
| Multi-defect adversarial audit (`multid_audit.py`) | 0/0 | yes | stdout BYTE_EQUAL | PASS |
| Symmetric-slice audit (`sym_slice_audit.py`) | 0/0 | yes | stdout BYTE_EQUAL | PASS |
| Orbit-gap and fixed-z erratum checks (`checks.py`, 66 PASS) | 0/0 | yes | stdout BYTE_EQUAL | PASS |
| Cubic positive-kernel witness checks (`checks.py`, 30 PASS) | 0/0 | yes | stdout BYTE_EQUAL | PASS |
| Parametric cover bridge checks (`bridge_checks.py`) | 0/0 | yes | stdout BYTE_EQUAL | PASS |
| Consumer theorem-card audit (`bridge_audit.py`) | 0/0 | yes | stdout BYTE_EQUAL | PASS |
| Exact dyadic interval audit (`audit.py` + `certlib.py`, 138 PASS) | 0/0 | **no** (summary timing token only) | stdout/log DIFFER only at summary line; `certificates.json` BYTE_EQUAL | PASS with timing normalization |
| Independent clean-room checker (`cleanroom_checks.py`, 63 PASS) | 0/0 | yes | stdout BYTE_EQUAL to `cleanroom_checks.log` | PASS |

**Timing non-determinism detail.** `audit.py:772` formats the summary as `'=== SUMMARY: %d PASS / %d FAIL (%.1fs) ==='` using `time.time() - t0` (`audit.py:326`). Two fresh runs produced `(3.5s)` and `(5.1s)`; the committed stdout has `(4.5s)` and the committed `audit.log` has `(24.7s)`. Apart from this token the outputs are identical, `certificates.json` hash is byte-identical (`9c76c02d…`), and normalizing `\([0-9.]+s\)` yields `8695e1345c6814769530e5310c5f01e6ad7e0733d5deba5f0540ba4cb30db34f`, exactly the expected normalized hash in the downstream packaging manifest. Any manifest that pins raw stdout bytes of this audit will spuriously fail.

**Coverage.** Only one of the 12 cores above appears in the accepted clean-room manifest (the independent clean-room checker itself; its six seed entries are separate earlier seed scripts). The other 11 accepted cores have no manifest entry, no pinned hash in that package, and no clean-room harness.

## 3. Phase 2 - Adversarial boundary tests on the accepted clean-room package

Sandbox copies of the package plus its six pinned seed scripts were created under this lane; the harness was run with sanitized environments.

| Test | Mutation / condition | rc | summary | finding |
|---|---|---:|---|---|
| Pristine (env 1, 3.9.6) | none | 0 | PASS=27 FAIL=0 | stdout byte-identical to committed `repro_run.log` |
| Pristine (env 2) | different hash seed/locale/TZ | 0 | PASS=27 FAIL=0 | stdout byte-identical to env 1; environment-independent |
| Alt Python 3.12.15 | full harness under Homebrew 3.12 | 0 | PASS=27 FAIL=0 | stdout byte-identical to committed; 3.13.18 also matches clean-room hash |
| **A1** committed seed log tamper | flip byte at index `len/3` of first seed log | **0** | **PASS=27 FAIL=0** | **HOLE:** on-disk log mismatch from manifest undetected |
| **A7** other seed log tamper | flip middle byte of a non-control seed log | **0** | **PASS=27 FAIL=0** | **HOLE:** committed log integrity never checked |
| **A2** clean-room log tamper | flip middle byte of `cleanroom_checks.log` | **0** | **PASS=27 FAIL=0** | **HOLE:** `cleanroom_checks.log` never hashed in positive checks |
| **A3** standalone copy | copy only package directory, run harness | 1 | first seed `FAIL seed source/log present …` then `FileNotFoundError` | **HOLE:** documented standalone-copy claim false |
| A4 manifest log-hash mutation | flip one hex digit of clean-room `log_sha256` in manifest | 1 | PASS=26 FAIL=1 | detected: `FAIL cleanroom log hash …` |
| A5 independent checker source tamper | append benign comment | 1 | PASS=26 FAIL=1 | detected: `FAIL cleanroom source hash …` |
| A6 seed source tamper | append benign comment to a seed | 1 | PASS=26 FAIL=1 | detected: `FAIL seed source/log present …` |

**Edge-case note.** The harness's negative control 3a reads the first committed seed log, flips its middle byte *in memory*, and checks the result against the manifest. If an attacker corrupts that exact middle byte on disk, control 3a flips it back to the original digest and fails (exit 1) - but this is accidental restoration, not detection of on-disk drift: corrupting any other byte of that log, or any byte of another seed log or the clean-room log, passes with 27/27.

### 3.1 Root-cause line locks in the accepted clean-room package

- `repro_harness.py:99-117`: seed loop computes `ok_src = src.exists() and sha256_file(src) == ...` and `ok_logp = logp.exists()`; it never hashes the committed log file. It compares rerun stdout to the manifest hash only.
- `repro_harness.py:120-126`: negative control 3a flips bytes of a log read from disk into an in-memory `bytearray`, then calls `digest_ok` on that bytearray; it never corrupts the file or checks the harness's positive-path behavior on a tampered log.
- `repro_harness.py:156-161`: negative control 3d constructs `man2` in memory, flips a hash string, compares it to the original `cr["log_sha256"]`, and reports `not ok_mut`. No harness logic runs; the control is a tautology.
- `manifest.json:98-103`: declares negative controls "tampered committed log byte must fail SHA-256 comparison" and "mutated manifest log hash must fail consistency comparison". Contrast: `dependencies.md:50-56` and `REPORT.md:55-58` restate the stronger claim "a one-byte tampered committed log fails SHA-256 verification".
- `dependencies.md:45-46` and `REPORT.md:60`: instruct running `bash run_all.sh` "from a clean copy of this package directory"; `repro_harness.py:18` sets `ROOT = PKG.parents[1]` and looks for seed scripts under `ROOT/the working archive/...`, so a package-only copy cannot run (confirmed A3).
- `run_all.sh:4`: invokes unpinned `python3`; `repro_harness.py` has no `sys.version_info` assertion despite `manifest.json:5-6` pinning `tested_python: 3.9.6` / `python_min: 3.9`. (Empirically 3.12.15 passes identically; 3.13.18 matches the clean-room hash.)
- `repro_harness.py:107-110`: only the independent checker's stderr is tested for emptiness (`err.strip()`); seed-script stderr is not checked for warnings.

## 4. Phase 3 - Corruption controls on this lane's independent manifest

- Source-byte flip control: **12/12** corrupted copies rejected (recorded hash mismatch); output-hash flip control: **12/12** rejected.
- Every original script/log hash is pinned in `CLEANROOM_MANIFEST.json`; rerun stdout hashes, side-artifact hashes, environment sensitivity, and timing-normalization note are recorded per core.

## 5. Errata and fixes requested

1. **Accepted clean-room harness (required before relying on its 27/27 claim):** hash the committed seed logs and clean-room log in the positive checks (or compare rerun stdout to on-disk log bytes as well as manifest), add a real on-disk tamper control that exercises the harness, and replace the in-memory control 3d with a harness-run control.
2. **Documentation:** either bundle seed sources inside the package or state that the original seed tree at `ROOT/the working archive/...` is required; remove the "clean copy of this package directory" instruction.
3. **Versioning:** assert `sys.version_info >= (3, 9)` in `run_all.sh`/harness or pin the interpreter; document that 3.12.15/3.13.18 pass identically.
4. **Timing normalization:** for the exact-interval audit, normalize the `(N.Ns)` elapsed-time token before pinning stdout/log hashes (the downstream packaging manifest already does this); do not treat raw-byte mismatch at line 162 as a failed check.
5. **Stale warning:** mark the snapshot warning in the adversarial audit report (multi-defect script "0 vertices", crashes in Section 5) as historical; the current multi-defect script returns 64 vertices, 49 PASS / 0 FAIL, and is byte-identical to its committed log.
6. **Coverage:** extend the manifest to the 11 currently unmanifested accepted cores (this lane's `CLEANROOM_MANIFEST.json` supplies the pins and replay verdicts needed to do so).

## 6. Consumer notes

- For the clean-room packaging lane: use the normalized hash for the exact-interval audit (`8695e134…`); raw committed logs differ by timing token and cannot be pinned raw. The packaged manifest's timing normalizer handles this correctly.
- For the certification verdict: finite-volume exact cores are reproducible (11/12 byte-exact; 12th normalized + certificates byte-exact), but the accepted package's "27/27 corruption controls" wording must be corrected because on-disk log integrity is not tested; actual 4D SU(2) Wilson claims remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
