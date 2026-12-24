# Lean Credit/Axiom CI Gate and Wave-38 Snapshot Audit

Snapshot UTC: 2026-12-23T12:05:06Z

This report certifies a reproducible Lean and certificate CI gate and its point-in-time audit of campaign-authored Lean cores and certificate JSON. No actual 4D SU(2) Wilson existence or mass-gap theorem is claimed; all measure-side inputs remain open.

## 1. Gate and certified results

- **Static gate (`ci_gate.py`, self-test 8/8 PASS):** strips nested Lean comments and string literals while preserving line numbers; flags `sorry`, `admit`, custom `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, false no-`sorry` claims, absolute-path/session leaks, and malformed JSON certificates.
- **Inventory:** 129 in-scope `.lean` files (77 source, 49 scratch) and 198 JSON files (191 parsed, 1 malformed, 6 >2 MB skipped). Hard static defects: **1**; trust flags: **3**.
- **Fresh kernel replay (`lean_audit.py`, pinned Lean v4.37.0-rc2):** 5 dependency cores rebuilt (0 failed); 77 campaign source files compiled, **77 rc=0 / 0 rc=1**; 2899 declaration-level `#print axioms` entries: 307 axiom-free, 2589 standard-only (`[propext, Classical.choice, Quot.sound]`), **3 nonstandard** (0 `sorryAx`).
- **Log hygiene (`log_audit.py`):** 1113 logs scanned (82 Lean-related), 2 bad, 22 stale versus newer slot sources; fresh compile is authoritative over stale logs.

## 2. Concrete defects found at snapshot

- **Malformed/empty JSON artifact:** `data.json` (0-byte scratch data dump; not a valid certificate).
- **Nonstandard axiom:** `cubeFamily_k4` in `lean/earlier report.lean`: `['cubeFamily_k4._native.native_decide.ax_1_1']`
- **Nonstandard axiom:** `cubeFamily_k5_k7` in `lean/earlier report.lean`: `['cubeFamily_k5_k7._native.native_decide.ax_1_1']`
- **Nonstandard axiom:** `tripled_cube_counterexample_B` in `lean/earlier report.lean`: `['tripled_cube_counterexample_B._native.native_decide.ax_1_1']`
- **Path wording warning (not a secret leak):** `lean/C09Core.lean` contains private-directory wording; `earlier report.lean` contains private-directory wording.

Key interpretation: a failed tactic leaves a synthetic `sorryAx` in the declaration even when the header says no `sorry`; `native_decide` injects a named generated trust axiom even though the Lean source contains no `axiom` token. Both are rejected by the kernel-axiom gate unless explicitly disclosed and accepted.

## 3. Credit and licence ledger

- Public tree licence: MIT+NO CLAUDE (`LicenseRef-MITNC-1.0`), file sha256 prefix `49bca22c506829bd`.
- Internal inherited rational cores credited: `YM.report.SDPIGram`, `YM.report.SDPIGramUpgrades`, `YM.earlier report.Core`, `YM.report.CubicCore`, `YM.report.FluxSplit` (all public-tree or campaign rational cores; rebuilt locally).
- report-authored Lean cores are credited to their campaign authors in the workspace ledger (`credits_ledger.json` / `CREDITS_LEDGER.md`), covering 37 slots.
- External sources are read-only: an external public claim package and permissively licensed repos are credited with pins; no-licence repos (Alpoge-Sussman, arhancanli, rStation) are cite-only with no copied material. No external URL appears in report Lean sources.
- Credit/licence check: SUMMARY PASS=5 FAIL=0

## 4. Reproduction

Run the pure-stdlib tools from the campaign workspace with the pinned Lean toolchain:

```sh
python3 gate_selftest.py
python3 ci_gate.py
python3 credit_check.py
python3 log_audit.py
python3 lean_audit.py
```

The audit writes only inside its own workspace build directory. The snapshot is point-in-time while the wave is live; rerun before accepting a submission.

## 5. Limits

- Mathlib-dependent files are not replayed offline (no Mathlib olean cache); no in-scope campaign source file imported Mathlib at snapshot.
- Static checks cannot replace kernel compilation; the compile and axiom dump is the authoritative layer.
- A pending or failed proof core is a local formalization defect, not evidence for or against the actual 4D SU(2) Wilson mass gap.

**Labels:** `PROVED` (machine-checked gate self-test, fresh compile/axiom results, valid JSON certificates, licence/hash facts); `COUNTEREXAMPLE` (failing proof cores, synthetic `sorryAx`, native_decide trust axioms, malformed certificate where present); `OPEN` (actual 4D SU(2) Wilson existence/mass gap and offline Mathlib modules).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
