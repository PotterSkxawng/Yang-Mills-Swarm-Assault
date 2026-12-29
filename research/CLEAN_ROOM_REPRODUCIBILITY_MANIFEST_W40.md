# Clean-Room Reproducibility Manifest for Certification and Statement-Fidelity Checks (report)

**Snapshot:** 2026-12-24T01:19:18Z. **Runtime:** CPython 3.9.6, standard library only, no network. **Scope:** reproducibility and tooling audit of finite exact computations and static checks; **no actual four-dimensional SU(2) Wilson existence, continuum or mass-gap theorem is claimed**. Actual Wilson/Clay targets remain **OPEN**.

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (clean-room reproducibility bundle): a snapshot-pinned runnable manifest, immutable input mirror and independent runner reproduce **5/5 runnable checks** from two fresh copies each with sanitized environments and verified SHA-256 hashes before/after copying. Manifest SHA-256 `77e5dad618312e257167672816f5d6a5f8ab33ca52b34a2e909dcd4d4048989d`; snapshot 1,112 files / 22,168,538 bytes (tree SHA-256 `130e953804659a3b886a1e253e2f2a8a6e673c0aaa3cb5ad522e3216584806d1`); public-tree content bundle 1,038 files / 20,637,285 bytes excluding VCS metadata (tree SHA-256 `49d3e345053539e3fca94300f50175b5e0a62e79ea9b588aacd80bf9c1d30ebb`, per-file hashes listed in `dependencies_public_repo.tsv`).
  2. `PROVED` (exact/tooling reruns): (a) certified 138-check interval replication audit - **138 PASS / 0 FAIL**, exit 0, 32 exact dyadic brackets, output certificates reproduce the pinned SHA-256; raw output differs only in elapsed-time field (normalized); (b) statement-fidelity obstruction verification - **28 PASS / 0 FAIL**, exit 0, exact reference match; (c) public-tree statement-fidelity audit - deterministic **7 PASS / 7 FAIL** findings after normalizing only the snapshot timestamp; (d) scout witness replay on the pinned snapshot - deterministic **43 PASS / 1 FAIL**, exit 1; (e) Lean-gate manifest preflight - deterministic artifact-state verdict.
  3. `PROVED` / `ERRATUM` (exposed stale or broken artifacts): (a) the prior 40-core Lean-gate manifest is not rerunnable as delivered - preflight finds 41 listed entries (40 candidates + 1 extra), 40 present, 1 listed extra source missing, 38 candidate hashes matching and 2 stale candidate hashes (SharpCore and ThresholdCore); (b) scout check A3 is a stale anchor on the current snapshot - it expects `"126 public"` in a prior CI report that now says `"128 public .lean files"`, so the archived 44/0 result is not reproducible and the current pinned run is 43 PASS / 1 FAIL; (c) the statement-fidelity audit report states 6 PASS / 8 FAIL in prose, while both its own archived log and fresh script output contain **7 PASS / 7 FAIL** (report count erratum).
  4. `OPEN` (bounded out): the full 40-core Lean kernel gate and the gate trust-boundary exploit replay require the pinned `leanprover/lean4:v4.37.0-rc2` toolchain and heavy compilation; they were not re-executed in this pure-stdlib bundle and are recorded as declared dependencies/skip. All actual 4D SU(2) Wilson targets remain `OPEN`.
- **Scope:** immutable snapshot UTC 2026-12-24T01:19:18Z; finite exact arithmetic, static/source audits and reproducibility tooling only. A manifest preflight is not a kernel axiom audit.
- **Constants / hashes:** manifest SHA-256 `77e5dad618312e257167672816f5d6a5f8ab33ca52b34a2e909dcd4d4048989d`; public-tree content bundle SHA-256 `49d3e345053539e3fca94300f50175b5e0a62e79ea9b588aacd80bf9c1d30ebb`; exact per-input hashes and sizes in the machine-readable manifest and public-tree dependency list; `certificates.json` pinned SHA-256 `9c76c02d754044339f8933718829434fe44c14e55cfe1e4b253666783c2a578f`.
- **Files:** report plus machine-readable manifest, exact public-tree dependency list, deterministic clean-room runner, manifest builder, Lean-gate preflight checker and two-run evidence logs/report (available in the submission package).
- **One-line public summary:** A snapshot-pinned clean-room bundle deterministically reproduces five exact/tooling checks - including the 138-check certified interval audit - while exposing a broken Lean-gate manifest, two stale candidate hashes, a stale scout anchor and a report count erratum.
- **Opening exploited:** the accepted certified interval audit and 40-core Lean-gate certificate are cited as certification baselines but lacked a self-contained clean-room rerun manifest with immutable pinned inputs, exact dependency list and two-run evidence; sibling checks produced new scripts without clean-room replay.
- **Ledger effect:** reproducibility-manifest lane moves from absent to executed hash-complete bundle for the pure-stdlib checks (heavy Lean gate explicitly declared/skipped); stale/missing/non-deterministic artifacts are named with exact witnesses. No actual-Wilson target changes.

## Clean-room design

- The manifest pins every declared input, public-tree file and reference log by SHA-256/size in an immutable mirror; the runner reads only that mirror, copies only declared files into a fresh temporary tree per run, verifies hashes before and after copy, runs two independent fresh copies with sanitized environment, and removes the temporary tree.
- Pinning is essential: during this audit the live public tree changed from 1,313 to 1,349 to 1,088 files across snapshot builds (1,038 content files after excluding VCS `.git/` metadata), and one verification script/log was regenerated upstream (27 PASS / 1 FAIL -> 28 PASS / 0 FAIL). A clean rerun must cite an immutable snapshot hash.
- Only explicitly declared volatile fields are normalized: elapsed seconds in the 138-check summary line, and the snapshot timestamp line in the statement-fidelity audit. Raw output is byte-identical across runs for the obstruction verification, scout replay and preflight.

## Results at the pinned snapshot

| Check | Result | Notes |
|---|---|---|
| Certified interval replication audit | **PASS** - 138 PASS / 0 FAIL, exit 0 | 32 exact dyadic brackets; certificate file SHA-256 matches pinned value; normalized deterministic; ~3 s/run |
| Statement-fidelity obstruction verification | **PASS** - 28 PASS / 0 FAIL, exit 0 | byte-identical output and archived reference match; ~0.3 s/run |
| Public-tree statement-fidelity audit | **deterministic findings** - 7 PASS / 7 FAIL | timestamp-normalized deterministic; archived log differs in mutable doc counts (794/795 vs 804/805); report prose miscounts 6/8 (erratum) |
| Scout witness replay | **reproduced defect** - 43 PASS / 1 FAIL, exit 1 | anchor A3 expects `"126 public"` but current report says `"128 public .lean files"`; archived 44/0 log is stale |
| Lean-gate manifest preflight | **PASS (state audit)** - 40 present / 1 missing, 38 hash match / 2 stale | missing listed extra module source; stale SharpCore and ThresholdCore hashes; no Lean invoked |
| 40-core Lean kernel gate | **declared not rerun** | requires pinned `leanprover/lean4:v4.37.0-rc2` and heavy compilation; dependency recorded |

## Exact dependency summary

- **Runtime:** CPython 3.9.6 (declared minimum 3.9), standard library only, no network, no third-party packages. The only local module dependency is the exact-interval engine `certlib.py` (declared per check in the manifest import audit).
- **Direct inputs and bundles:** every direct input path, byte size and SHA-256 is in the manifest; all 1,038 public-tree content files are listed with size/SHA-256 in `dependencies_public_repo.tsv`; reference logs are pinned alongside inputs. The immutable snapshot holds 1,112 files.
- **Declared heavy dependency (not invoked):** pinned Lean toolchain `leanprover/lean4:v4.37.0-rc2` for the 40-core gate; the manifest records the exact command, inputs and skip reason. The preflight independently confirms the delivered gate manifest has one missing extra source and two stale candidate hashes.
- **Commands:** `python3 build_manifest.py` rebuilds manifest/snapshot; `python3 clean_rerun.py --manifest manifest.json --report rerun_report.json --log rerun.log --runs 2` runs the two fresh-copy reproductions (5 PASS / 0 FAIL / 1 SKIP, exit 0).
- **Limits:** all claims are finite exact arithmetic, static/source checks or tooling reproducibility. No actual 4D SU(2) Wilson theorem is proved or refuted; Clay remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
