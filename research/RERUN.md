# report (C23 F2): Independent rerun package for the Lean rational core, axiom audit, and external replay fidelity

**Scope.** Formalization/reproducibility role for Campaign C23. Deliverable is a clean, read-only, pure-stdlib rerun of the campaign's key computational cores: (i) a static audit of the public Lean tree, (ii) an exact rational/polynomial re-derivation of the report `SDPIGram` core, (iii) independent Lean-4 kernel/axiom checks of seven Init-only public core files, and (iv) a read-only audit of the external Lean replay artifacts. All writes stay inside `working archive/report/`; `public repository/` is never modified.

## Result summary

- **Public Lean tree audit (read-only).** 101 `.lean` files, 30,441 lines. After stripping nested comments and string literals, the tree has exactly **3 `sorry` occurrences in 2 files** (`ChallengeV02/YMChallengeV02.lean` 1; `report/Target.lean` 2), **0 `admit`**, **0 `axiom` declarations**, **0 `native_decide`**, **0 `unsafe`**, **0 `opaque`** in code. `report/SDPIGram.lean` imports only `Init`, has no Mathlib dependency, and its 16 checked interface theorems/definitions are present; SHA-256 `4d197777bb381a027f750a88c566918a4f3ae7a314a0d070789f44fe4345ccc7`.
- **Exact rational core certification (`verify_core.py`).** 16/16 checks pass using only Python 3 stdlib (`fractions.Fraction` plus a tiny multivariate polynomial ring over `Fraction`). Symbolically certified cleared polynomial identities: `deltaSq = alpha * beta * kappa`, `beta = beta0 / (1 - kappa)`, and the Gram margin-determinant identity (cleared by `det^2 * CA * CB` with `det = A*D - C^2`). Exact evaluations: calibration family `(S,beta0,kappa,beta,alpha,deltaSq) = (14/3, 2/5, 1/15, 3/7, 5/14, 1/98)`; boundary counts `2n^3(n-1)-n^3(n-2)=n^4` and `2(...)=2n^3`; iid first-chaos `eps=1/(n+1)`, `n^2 eps = n-1+1/(n+1)`, witness `n=B+2`; reflection-positive values `rpR(1/16)=1/46`, `rpKappa(1/16)=675/3619`, `rpTrial(1/16)=1472/1457>1`, block positivity, and 250 sampled PSD forms + 14 exact feasible conditional-closure instances.
- **Independent Lean kernel/axiom check (`kernel_check.py`).** Copies each public source into `working archive/report/work/`, appends `#print axioms`, and runs `lake env lean` with the pinned toolchain from the read-only workspace. **7/7 files PASS**: `report/SDPIGram.lean`, `report/Counterexamples.lean`, `W36Cavalry.lean`, `W37B2/TransferTower.lean`, `report/BlockAlgebra.lean`, `report/FluxSplit.lean`, `report/PinnedCore.lean`. Every reported theorem depends only on Lean-standard `{propext, Classical.choice, Quot.sound}` or on **no axioms**; no `sorryAx`, no custom axiom.
- **Corruption test (`test_corruption.py`).** Baseline copy accepted (`ALL_PASS`); replacing the exact calibration value `1/98` by `1/99` in a temporary copy is rejected (`FAIL calibration_family_exact`, nonzero exit). The verifier is not a no-op.
- **External replay fidelity audit (`replay_audit.py`, read-only).** an external public claim sources check log: 9507 `OK` lines, 0 non-OK. QED3 static audit: commit `ae798153b56caf21b5efdfac843fa8aeece07744`, 396 Lean files, `sorryAx=0`, `axiom_decl=0`, license present. Toolchain pins match: `leanprover/lean4:v4.37.0-rc2` in both workspace and public repository. **Flagged missing/incomplete artifacts:** ColinBundschu replay log stops at index **137/146**, has no recorded `build rc=...`, and `colin_axioms.log` is absent; `bharath` and `qed3` repositories have no top-level build/axiom logs.

## Rerun manifest and dependencies

- Entrypoint: `python3 working archive/report/run_manifest.py` (or `--skip-kernel` for a fast static-only pass).
- Manifest: `working archive/report/manifest.json` records step argv/return codes/wall times, artifact SHA-256 hashes, Python 3.9.6, and the aggregate public-Lean-tree hash `f138c9195447a48cfe587760b582fb721b2431c59d2e3c58df51ac2a3481974f`. Log: `working archive/report/run.log`.
- Exact dependencies: **Python 3 stdlib only** (`json`, `os`, `re`, `hashlib`, `subprocess`, `fractions`, `random`, `tempfile`, `shutil`, `platform`, `time`, `datetime`). No network. Optional kernel step requires the pinned `lake env lean` toolchain (`leanprover/lean4:v4.37.0-rc2`) already provisioned in the shared workspace; **Mathlib is not required** by any of the seven checked files (`import Init` only).
- Reproduced artifacts: `lean_audit.{json,log}`, `verify_core.{json,log}`, `kernel_check.{json,log}`, `replay_audit.{json,log}`, `test_corruption.log`, `manifest.json`, `run.log`. Latest full run: all five step return codes zero, kernel step 111s.

## Red-team audit

1. The scanner strips nested block comments, line comments, and strings; raw grep over the public tree overcounts `sorry`/`axiom` prose, so the code-only count is the certified one.
2. `#print axioms` output was parsed strictly: anything outside `{propext, Classical.choice, Quot.sound}` or any `sorryAx` would fail; probe names were verified present (an initial typo `twoTwists_fail` versus actual `two_twists_fail` was caught and fixed, after which the file PASSes).
3. Polynomial identities were cleared and checked symbolically, not merely sampled; sampling is used only for the PSD and conditional-closure test suites where exact rational feasible instances are enumerated deterministically.
4. Replay audit is read-only and does not overwrite sibling evidence; incomplete replays are reported as flags, not as passes.
5. Public-safe extras available: `docs/rerun_W38_390/lean_audit.py`, `verify_core.py`, `test_corruption.py`, `kernel_check.py`, `replay_audit.py`, `run_manifest.py`.

## Consumer bridge

`run_manifest.py` is the single CI command; a nonzero exit means a static audit failure, exact-identity failure, corruption-test failure, or kernel/axiom failure. The manifest's SHA-256 map makes every published output tamper-evident, and the flags list is directly consumable by the verification CI gate. The seven `Init`-only kernel checks are safe to rerun without Mathlib; only the optional external-replay audit reads sibling artifacts.

## Labels

- `PROVED`: exact finite rational/polynomial identities in `verify_core.py` (including the cleared Gram-margin determinant identity, Schur identities, calibration family, boundary counts, iid identities, reflection-positive `1/16` values), and the Lean kernel axiom results for the seven checked Init-only files (standard axioms only or none).
- `COUNTEREXAMPLE`: corruption test (tampered `1/98 -> 1/99` rejected).
- `OPEN`: no 4D SU(2) Wilson mass-gap claim is made here; external replays flagged above (ColinBundschu 137/146 + missing axiom log; bharath/qed3 build logs absent) remain incomplete artifacts.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
