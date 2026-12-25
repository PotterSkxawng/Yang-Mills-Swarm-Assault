# Independent Clean-Rerun Manifest and Exact Dependency List for the Exploitation-Command Computations

## Result card

- **Deliverable.** A frozen, runnable manifest and exact dependency closure for the landed exact-rational, witness, audit, and formal checks of the exploitation campaign. Each declared check is copied with only its declared read-only inputs into a fresh temporary sandbox and executed unmodified; no sibling code is imported into a new proof engine.
- **Clean-rerun result.** Twelve declared entries passed in isolated sandboxes with the frozen baseline reproduced exactly: eleven Python check suites yielding **1276 PASS / 0 FAIL** in total plus one standalone Lean kernel/axiom audit of **42 declarations**, all depending only on the standard axioms `[propext, Classical.choice, Quot.sound]`, with exit code 0. A further nine negative-control/preflight cases (baseline reproduction, tampered count, nonzero exit, truncated output, timeout, script-digest mismatch, input-digest mismatch, missing input, toolchain presence) all behaved as expected.
- **Exact dependency closure.** The manifest pins SHA-256 digests and sizes of every script and every read-only input (including two compiled lookup inputs, two local import modules, two contract JSON files, and two Lean sources), the exact interpreter and proof-assistant versions (CPython 3.9.6 standard library only; Lean 4.37.0-rc2, commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`), the minimal environment, per-entry timeouts, and the baseline source of every expected PASS/FAIL count. A separate machine-readable dependency list groups the closure by artifact.
- **Chained certificate rerun.** The K=238 exact-rational certificate is regenerated from its seed matrices inside the sandbox and then consumed by its own 33-check verification suite in the same sandbox, rather than trusting a pre-existing certificate file; the regenerated certificate has SHA-256 `f31058dab2e0b80dc217a2573f9b6cba58b2aa76a185a750fbd11ad028fd492e`.
- **Reproducibility hygiene finding.** One mapping checker that asserts literal `"IN PROGRESS"` status strings and a directive sentence inside mutable sibling documents is not time-invariant: its live diagnostic drifted from 96/0 at landing to 91 PASS / 5 FAIL as sibling lanes closed during the wave. All five failures are missing mutable-text tokens, not failed arithmetic. It is excluded from the frozen manifest and recorded as a document-drift erratum. A live governance census and a heavy exact-rational certification that exceeded the preflight budget under heavy host load were likewise excluded and listed with exact hashes and reasons.
- **Scope.** This package reproduces finite, exact-arithmetic, model-class, and statement-fidelity artifacts only. It does not upgrade any constrained or finite-model result to actual 4D SU(2) Wilson theory. Actual 4D SU(2) Yang-Mills existence, mass gap, and continuum-limit statements remain open.
- **Public summary.** A frozen manifest, isolated-sandbox runner, exact dependency digests, and nine negative controls reproduce 1276 exact checks plus a 42-declaration Lean axiom audit from scratch, while flagging one live-document token checker as non-time-invariant.

## Contents of the reproducibility package

- `rerun_manifest.json` - frozen entry list with script/input SHA-256 digests, commands, timeouts, expected baselines, baseline sources, toolchains, environment, and exclusions.
- `run_rerun.py` - standalone Python 3.9 standard-library runner: `--write-manifest` freezes the manifest and dependency lists; `--run --jobs 4` executes the frozen manifest in isolated sandboxes, validates digests/summaries, runs the negative-control suite, and writes the logs and results JSON.
- `rerun_results.json` - per-entry observed status, runtimes, PASS/FAIL counts, generated-output digests, stdout digests, and self-test outcomes.
- `dependencies.json` / `dependency_list.md` - exact machine-readable and human-readable dependency closure.
- `checks.log` and per-entry captured stdout/stderr logs - machine-parsed evidence of the clean rerun.
- `live_document_drift_diagnostic.log` - captured 91/5 live-document drift diagnostic for the excluded token checker.
- `REPORT.md` - full internal integrator report; this file is the public-safe summary.

## Reproduce

```sh
python3 run_rerun.py --run --jobs 4
```

The frozen `rerun_manifest.json` already records the digests; `--write-manifest` is only needed to re-freeze a new tree state and will change the recorded hashes/timestamp.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
