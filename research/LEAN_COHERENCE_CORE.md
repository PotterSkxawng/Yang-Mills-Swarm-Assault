# report - P2 independent Lean core: sign-Gram coherence, Wilson V₂, RP common-mode counterexample, and public-tree kernel CI

**Slot:** report (Campaign C23, Proof/Breach 2) · **Work dir:** `working archive/report/`

---

## 0. Result summary

1. **New production Lean 4 core `CoherenceCore.lean`** (405 lines, pure `Init`/`Rat`, 34 theorems, imported only by `AxiomAudit.lean`): kernel-checks, with standard axioms only, the exact rational algebra behind the product-Gaussian sign-Gram coherence bound, the single-path Hermite sharpness ratio, the Wilson `V_2` leading-channel formula, and the reflection-positive all-to-all common-mode counterexample formula.
2. **Independent kernel axiom audit of the public Lean tree:** of 101 public `YM/**/*.lean` files, only **11** are Mathlib-free and independently kernel-checkable here (maximal Init-only closure = 10 modules, plus `report/Counterexamples` with no imports). All 11 compile (`rc=0`) under Lean `v4.37.0-rc2`; a Lean metaprogram walking the compiled environment checks **1,376 public constants** (10+1 modules) plus **115 constants** of our core, with **0 nonstandard axiom dependencies** (every constant uses only `propext`, `Classical.choice`, `Quot.sound`). The remaining 90 public files transitively import Mathlib (71 directly) and cannot be kernel-rechecked without the Mathlib cache.
3. **Certified statement-fidelity / CI defects found in the public tree (not edited):**
   - `docs/FORMALIZATION.md` says source files avoid `sorry`; stripped token scan finds exactly 3 code `sorry`s: `YM/ChallengeV02/YMChallengeV02.lean:625`, `YM/report/Target.lean:57,75`.
   - `OPEN_PROBLEMS.md:40` and `docs/GLOSSARY.md:67` still quote the retired raw target `R_coh ≤ C n'^2` (report E360-08 confirmed still present).
   - `YM/report/AxiomAudit.lean` imports `FluxSplit`, `PinnedCore` (short sibling names, not `YM.report.FluxSplit`, `YM.report.PinnedCore`), so it is not importable from the Lake root.
   - `YM/report/Test.lean` duplicates constants `YM.report.qform`, `YM.report.PSD2`, `psd2_iff`, ... from `YM/report/BlockAlgebra.lean`; importing both fails with `environment already contains 'YM.report.PSD2'`.
   - `research/W37_LEAN_GRAM_CORE.md` cites nonexistent paths `lean/YM/report/SDPIGram.lean` / namespace `YM.report`; public paths are `lean/YM/report/SDPIGram.lean`, `lean/YM/report/SDPIGramUpgrades.lean`, namespace `YM.report`.

---

## 1. Production Lean theorem chain (`CoherenceCore.lean`)

File: `working archive/report/CoherenceCore.lean` (namespace `YM.W38_377`, `import Init` only, exact `Rat` arithmetic). No Mathlib dependency; no `sorry`/`axiom`/`native_decide`. Kernel check command in `lean`:
`lake env lean ../working archive/report/CoherenceCore.lean` (exit 0).

### 1.1 Abstract sign-Gram coherence bound (Opening 13 core)

Finite sums: `sumN N k = Σ_{i<k} N i`, `sumSq N k = Σ_{i<k} (N i)^2`.

**Theorem `signGram_coherence_le`**
```
(DT DC M : Rat) (N : Nat → Rat) (k : Nat)
(hDC0 : 0 ≤ DC) (hDCDT : DC ≤ DT)
(hN0 : ∀ i, i < k → 0 ≤ N i)
(hNM : ∀ i, i < k → N i ≤ M)
⇒ DT * sumSq N k - DC * (sumN N k)^2 ≤ M * ((DT - DC) * sumN N k)
```

Proof (kernel-checked): put `S = Σ N_i`, `Q = Σ N_i²`. Two elementary bounds:
- `Q ≤ M S`: termwise `N_i² ≤ M N_i` from `0 ≤ N_i ≤ M` (induction over `k`);
- `Q ≤ S²`: the omitted cross terms `Σ_{i≠j} N_i N_j` are nonnegative (induction using `S_{k+1}² = S_k² + 2 S_k N_k + N_k²`).

Then the exact difference identity
`M (DT − DC) S − (DT Q − DC S²) = (DT − DC)(M S − Q) + DC (S² − Q) ≥ 0`
since `0 ≤ DC ≤ DT`, `M S − Q ≥ 0`, `S² − Q ≥ 0`. This is the finite linear-algebra heart of the product-Gaussian sign-Gram proof `⟨W_{A,σ},W_{A,σ'}⟩ = −D_C`, `‖W_{A,σ}‖² = D_T − D_C`, `N(A,σ) ≤ n'^3`: each block is `A`-orthogonal to every other block, and inside a block the weighted sign sum has quadratic value `D_T Q − D_C S² ≤ M(D_T − D_C)S`.

**Theorem `signGram_block_bound`** specializes to `DT = L·fac`, `DC = L²·fac` with `0 ≤ L ≤ 1`, `fac ≥ 0` (the product-Gaussian case `L = ∏ 2^{-α_e}`, `fac = α!`), using `L² ≤ L` for `0 ≤ L ≤ 1`.

### 1.2 Single-path Hermite sharpness ratio

`pow2 m = 2^m : Rat`, `hermRatio m = (pow2 m − 2)/(pow2 m − 1)`.
Kernel-checked: `hermRatio_two : hermRatio 2 = 2/3`; for `m ≥ 1`,
`hermRatio m = 1 − 1/(pow2 m − 1)`, `hermRatio m < 1`, and `hermRatio m < hermRatio (m+1)` (strictly increasing); chain `hermRatio 2 < hermRatio 3 < hermRatio 4 < 1`.
(Only the elementary rational monotonicity and `m=2` value are formalized; the classical analytic limit `→ 1` is not formalized and is not claimed as kernel-checked.)

### 1.3 Wilson `V_2` leading flat-face channel

`wilsonR2 n = n^2 (2 n^2 − 2 n + 1)/(2 n − 1)`. For `n ≥ 1`:
- `wilsonR2_deficit : n^3 − wilsonR2 n = n^2 (n − 1)/(2 n − 1)`;
- `wilsonR2_lt_cube : 1 < n ⇒ wilsonR2 n < n^3`;
- `wilsonR2_ratio : wilsonR2 n / n^3 = 1 − (n − 1)/(n(2n − 1))`;
- exact calibrations `wilsonR2 4 = 400/7`, ratio `25/28`; `wilsonR2 16 = 123136/31`, ratio `481/496`.

Thus `V_2` is strictly below `n'^3` and asymptotically saturates `C ≥ 1`; exact leading-order Wilson channel only.

### 1.4 Reflection-positive all-to-all common-mode Gaussian

Cleared-denominator definitions:
`rpDen N V = (3N − 2V)^2 (2N)`,
`rpNormW N V = V^2 (N−V)(3N−V)/rpDen`,
`rpNormSum N V M = M^2·3·V^2·(N−V)^2/rpDen`.

**Theorem `rp_coherence_eq`**: for `0 < N`, `0 < V`, `V < N`, `0 < M`,
```
rpNormSum N V M / (M * rpNormW N V) = 3 * M * (N - V) / (3 * N - V)
```
with supporting division-cancellation lemmas `rat_div_div_cancel`, `rat_mul_div_mul_cancel`, `rat_mul_div` (all rational, no analysis).

Corollaries: `rp_example_720_47` gives `720/47` at `(N,V,M)=(16,1,16)`; for the 4D block-cube instance `N=6^4=1296`, `V=2^4=16`, `M=N`, `n'=4`, `rp_4d_n4_exact` gives ratio `2430/121` and `rp_4d_n4_gt20` proves `2430/121 > 20`. This certifies explicitly that the reflection-positive common-mode Gaussian violates `R_coh ≤ C n'^3` at `C = 20` already on a minimal 4D block-cube instance; the formula `3M(N−V)/(3N−V)` grows as `Θ(n'^4)` on the family `L = n'+2`.

### 1.5 Axiom log for `CoherenceCore.lean`

`AxiomAudit.lean` contains `#print axioms` for all 34 theorems; `axiom_audit.log` (reproduced by `run_lean_audit.sh`) shows every theorem depends only on `[propext, Classical.choice, Quot.sound]`. The environment-wide metaprogram audit (`build/MetaAudit_all.lean`) walks all **115** constants of `CoherenceCore` and detects zero nonstandard axiom dependencies.

---

## 2. Independent public-tree kernel CI and axiom audit (`core_ci_audit.py`)

Pure Python 3 stdlib; read-only on `public repository`; compiles into `working archive/report/build/olean` only. Run:
`python3 working archive/report/core_ci_audit.py > working archive/report/ci_core_audit.log`.

Method:
1. Comment/string-aware stripping of every public `YM/**/*.lean`; scan for `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`.
2. Parse all `import` lines (including after doc comments), compute maximal Mathlib-free closure.
3. Bottom-up compile each core module with `lean -R public repository/lean -o build/olean/YM/....olean` under `LEAN_PATH=<olean>:<lake env LEAN_PATH>` (pinned `v4.37.0-rc2`).
4. Generate a Lean metaprogram importing all compiled modules, iterate `env.constants`, map each constant to its module with `env.getModuleIdxFor?`, call `collectAxioms`, flag anything outside `{propext, Classical.choice, Quot.sound}`.

Certified output (`build/core_ci_audit.json`, `ci_core_audit.log`):
- Public files: **101** across **33** module groups; `YM/Test.lean` = Mathlib sanity.
- Mathlib-direct files: **71**. Maximal Init-only closure: **10 modules** (`report.BlockAlgebra`, `report.Test`, `report.SDPIGram`, `report.FluxSplit`, `report.PinnedCore`, `W36Cavalry`, `report.SDPIGramUpgrades`, `W37B2.TransferTower`, `W37_377.Core`, `W37_377.AxiomAudit`); plus no-import `report.Counterexamples` compiled and audited. All 11 compile `rc=0` (total ~45 s).
- Banned-token scan: only `YM.ChallengeV02.YMChallengeV02` line 625 (`sorry`) and `YM.report.Target` lines 57, 75 (`sorry`); no banned tokens in the 11 compiled core modules.
- Meta-audit: public core modules 10+1 = 1,356 constants; `CoherenceCore` = 115; `report.Test` audited separately = 20. Total **1,491 constants, 0 bad axiom deps**; `MetaAudit_all.lean` and `MetaAudit_test.lean` both `rc=0`.
- Unresolved imports: `YM.report.AxiomAudit -> ['FluxSplit', 'PinnedCore']` (short names).
- Duplicate-constant collision: `YM.report.Test` duplicates `YM.report.BlockAlgebra` constants; combined import fails with `environment already contains 'YM.report.PSD2'`.
- Coverage caveat: **90 public files** transitively import Mathlib (71 directly); no Mathlib `.olean` is present in the current checkout (only 190 MB packages, 0 oleans), so those files were not kernel-checked in this run. No claim is made about their axiom status.

---

## 3. Statement-fidelity errata ledger (public candidates; read-only audit)

| ID | Location | Certified defect | Suggested public patch |
|---|---|---|---|
| E377-01 | `docs/FORMALIZATION.md:27` | Claims "source files avoid `sorry`"; stripped scan finds 3 `sorry`s (`ChallengeV02:625`, `report/Target:57,75`). | Replace by "No `sorry` outside the three declared placeholder targets in `ChallengeV02` and `report/Target`; all compiled Init-only cores are `sorry`-free." |
| E377-02 | `OPEN_PROBLEMS.md:40`, `docs/GLOSSARY.md:67` | Still quote retired raw `R_coh ≤ C n'^2`. | State `R_coh ≤ C n'^3` (sharp `C=1` in product-Gaussian non-Wilson testbed; actual Wilson and intermediate laws remain open). |
| E377-03 | `lean/YM/report/AxiomAudit.lean` imports | Imports `FluxSplit`, `PinnedCore` instead of module names. | Change to `import YM.report.FluxSplit`, `import YM.report.PinnedCore`. |
| E377-04 | `lean/YM/report/Test.lean` | Duplicate namespace constants with `report/BlockAlgebra.lean` (`qform`, `PSD2`, `psd2_iff`, ...); combined import fails. | Remove scratch `Test.lean` from library root or rename namespace/module and exclude from lib. |
| E377-05 | `research/W37_LEAN_GRAM_CORE.md` | Cites `lean/YM/report/SDPIGram.lean` and `YM.report` namespace; actual paths are `lean/YM/report/SDPIGram.lean` and `lean/YM/report/SDPIGramUpgrades.lean`, namespace `YM.report`. | Fix module paths/namespace in the narrative. |
| E377-06 | `docs/FORMALIZATION.md` / CI docs | Only 11/101 files are independently kernel-checkable in a fresh checkout without the Mathlib cache; CI should label coverage explicitly. | Add coverage note: 10 Init-only + 1 no-import core audited here; 90 files require pinned Mathlib cache. |

---

## 4. Red-team audit and limitations

- **Sign-Gram theorem**: checked edge cases `k=0` (trivial) and `N_i=0`; no division occurs in `signGram_coherence_le`; the identity proof does not assume `M ≥ 0` separately (it follows from `N_i ≥ 0`, `N_i ≤ M` when `k>0`; for `k=0` the inequality is `0 ≤ 0`). The specialization `L² ≤ L` requires `0 ≤ L ≤ 1`, proved explicitly.
- **Hermite ratio**: Lean checks rational monotonicity `hermRatio m < hermRatio (m+1)` and upper bound `<1`; it does not formalize limits or real analysis. No overclaim.
- **Wilson `V₂`**: formula is the leading-order flat-face channel only; strict `< n'^3` requires `n > 1`. No all-order or all-`g` Wilson assertion is formalized.
- **RP counterexample**: formula requires `0 < V < N`, `0 < N`, `0 < M`; at `V=0` both norms vanish, so that boundary is excluded. The model is nonlocal/all-to-all, not Wilson.
- **Mathlib-dependent public files** were not compiled or axiom-audited here; the 0-bad-axiom result is strictly about the 11 compiled core modules + our core. `ChallengeV02` and `report/Target` contain the three declared `sorry`s.
- **External replay** (Goldstein qed3, bharathsrivats area law, ColinBundschu, an external public claim package) is out of scope for this slot (support slot report); no external code was copied.

---

## 5. Consumer bridge

- **Opening 13 / block-averaging route R1:** `signGram_coherence_le` + `signGram_block_bound` are reusable whenever a coarse-gauge function decomposes into seam-orthogonal blocks with sign-Gram off-diagonals `-D_C ≤ 0` and cube multiplicities `N(A,σ) ≤ n'^3`. `hermRatio` formalizes the single-path sharpness sequence `(2^m−2)/(2^m−1)` (`m=2: 2/3`); `wilsonR2` pins `C ≥ 1` from the leading Wilson channel; `rp_coherence_eq` certifies the missing hypothesis (no cross-path common mode) in the RP Gaussian class.
- **Formalization / CI consumers:** `core_ci_audit.py` gives a reproducible, zero-Mathlib-olean CI gate for the 11 Init-only public modules and a metaprogram axiom scan that can be extended to all files once the Mathlib cache is built; `run_lean_audit.sh` gives a two-command kernel + `#print axioms` check for the new core.
- **Public submission:** `REPORT.md` as `research/LEAN_COHERENCE_SIGNGRAM_CORE.md`, plus `CoherenceCore.lean` and `AxiomAudit.lean` as public Lean extras, and `core_ci_audit.py` / audit logs as public-safe extras (integrator reviews and commits).

---

## 6. Files and reproduction

- `working archive/report/CoherenceCore.lean` - 405 lines, 34 kernel-checked theorems.
- `working archive/report/AxiomAudit.lean` - `#print axioms` for all 34 theorems (imports `YM.W38_377.CoherenceCore`).
- `working archive/report/run_lean_audit.sh`, `axiom_audit.log` - reproducible kernel + axiom log (34 lines, all standard axioms).
- `working archive/report/core_ci_audit.py`, `ci_core_audit.log`, `build/core_ci_audit.json` - public-tree CI + meta axiom audit.
- `working archive/report/build/MetaAudit_all.lean`, `build/MetaAudit_test.lean`, `build/olean/` - generated audit files and oleans.

Commands:
```sh
cd lean && lake env lean ../working archive/report/CoherenceCore.lean
working archive/report/run_lean_audit.sh > working archive/report/axiom_audit.log
python3 working archive/report/core_ci_audit.py > working archive/report/ci_core_audit.log
```

---

**Labels and scope (stated once).** `PROVED` (kernel-checked in Lean 4 with standard axioms): all 34 theorems of `CoherenceCore.lean` - abstract rational sign-Gram coherence bound, product-Gaussian specialization, Hermite ratio monotonicity/upper bound/`m=2` value, Wilson `V_2` exact rational identities and examples, RP common-mode formula and 4D `2430/121 > 20` instance - plus the compile and axiom certificates for 11 public Init-only core modules (1,491 constants audited, zero nonstandard axioms). `PROVED` textual/read-only: errata E377-01..06. `PROVED-CONDITIONAL` / non-Wilson model class: product-Gaussian and RP Gaussian statements; not actual 4D SU(2) Wilson. `OPEN`: actual 4D SU(2) Wilson all-`g`/all-order `R_coh ≤ C n'^3`, higher-order Wilson channels, and the 90 Mathlib-dependent public Lean files (not kernel-checked here). `NUMERICAL` / `COUNTEREXAMPLE`: none new beyond the exact Lean-checked RP model-class counterexample. No survey/skeleton; no Clay/4D Wilson proof claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
