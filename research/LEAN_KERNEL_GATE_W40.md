# Clean-room kernel gate of selected wave-39/wave-40 rational/algebraic Lean cores, with an independent all-127 flux/twist check

## Integrator card

- **Ledger item moved:** certification ledger item **L2** - kernel-check the strongest wave-39/wave-40 rational/algebraic cores in Lean with axiom/sorry/native_decide audit; secondary **L7** (expose unverifiable/heavy-bounded artifacts) and **L1** (inherited exact constants).
- **Exact claims and labels:**
  1. **`PROVED` (clean-room kernel, 22 of 23 selected cores):** fresh source-tree compilation with pinned Lean 4.37.0-rc2 (`commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea`), `import Init`/`Std` only, no trusted author `.olean` or author axiom log; **1,649 automatically generated `#print axioms` reports for 1,649 non-private top-level theorem/lemma/def/abbrev/instance declarations** across the 22 cores. **1,347** depend only on standard axioms `{propext, Classical.choice, Quot.sound}`, **302** depend on no axioms, **0** non-standard axioms, **0** missing reports, **0** code-level banned tokens or bad `set_option`s.
  2. **`PROVED` (alternative route, independent integer-scaled Lean check):** a standalone 236-line `import Init` file re-encodes the C04 all-127-subset flux/twist LP certificates at integer scale `SCALE = 8` and re-verifies them with a different checker from the reference `Rat` checker; kernel `decide +kernel` proves all 127 certificates verify, all masks 1..127 occur, and the exact table counts `28/28/35/1` plus `35` blind subsets. 21 declarations audited: 12 standard-axiom-only, 9 axiom-free, 0 bad; no import of the reference core or its certificate-data module.
  3. **`PROVED` (gate discrimination, six controls):** the gate rejects every adversarial/corruption control: char-literal-hidden custom `axiom` (both code scan and kernel audit catch it), `set_option debug.skipKernelTC true`, code-level `sorry`, `native_decide`, `partial def`/`#eval`, and a tampered certificate (`3/2` altered to `2`, rejected by kernel compilation exit 1).
  4. **`OPEN` / sharp obstruction (bounded compile timeout):** one selected heavy core - the C17 corrected-partial beta-series/Borel rational core (`earlier report.lean`, 366 lines, 75 requested declarations) - did not finish single-file compilation within the **45 s bounded gate budget** (`rc=124`); its axiom audit is withheld rather than inferred. This is a build-budget obstruction, not a counterexample to the core and not a soundness finding; it is referred to the bounded heavy Lean queue (`H1`, single exclusive slot) for a dedicated re-run.
  5. **Audit-coverage improvement (not a soundness defect):** for the C04 wave-40 flux/twist core, the author `Audit.lean` printed `#print axioms` for 28 names while the clean-room gate auto-audited all **59** top-level declarations (37 theorems + 22 defs across `Core.lean` and `CertData.lean`); all 59 passed with 56 standard-axiom and 3 axiom-free. Author audits of other cores likewise list only selected theorem names; the gate's per-declaration coverage closes that gap.
  6. **No production counterexample found:** none of the 22 compiled rational/algebraic cores uses `sorry`, custom `axiom`, `opaque`, `unsafe`, `implemented_by`, `extern`, `native_decide`, `partial`, `debug.skipKernelTC`, meta/macro/elab constructs, or an option outside the safe allowlist (`maxRecDepth`, `maxHeartbeats`, `linter.*`, `pp.*`, `exponentiation.threshold`). The one declared kernel-reduction use is the C04 wave-40 `certsOk_true : certsOk = true := by decide +kernel`, whose kernel axiom footprint is standard (`propext, Classical.choice, Quot.sound`) and which the alternative integer-scaled check independently reproduces.
- **Scope:** finite rational/algebraic and finite-combinatorial cores on the centre group `K = Z_2^3`, finite rational sequences/series coefficients, and exact rational constants. No result here proves an actual 4D `SU(2)` Wilson theorem; all actual-Wilson inputs, `H2`, mass gap, and Clay remain `OPEN`. The 22 passing cores were checked for statement scope against their headers/reports: all keep finite/algebraic scope; none promotes a toy/model result to an actual-Wilson claim.
- **Constants:** toolchain `Lean (version 4.37.0-rc2, arm64-apple-darwin24.6.0, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea)`; 23 selected cores across 13 campaigns: 22 PASS (1,649/1,649 declarations: 1,347 standard + 302 none, 0 bad), 1 bounded timeout; alternative check 21 declarations (12 standard + 9 none, 0 bad); `SCALE = 8`; C04 `K_S` table scaled by 8: `12 (3/2): 28`, `10 (5/4): 28`, `8 (1): 35`, `7 (7/8): 1`, blind `35`; total 127.
- **Files:** `research/LEAN_KERNEL_GATE_W40.md` (this report), `research/LEAN_KERNEL_GATE_W40_manifest.json` (public-safe per-core manifest with hashes, declaration counts, axiom totals, timeout note and control results), `lean/YM/AltFlux/FluxTwistAlt.lean` (standalone alternative-route Lean file).
- **One-line public summary:** A fresh hostile clean-room kernel gate recompiles 23 selected wave-39/wave-40 rational/algebraic Lean cores from source, kernel-audits 1,649 declarations with zero non-standard axioms, rejects six adversarial/corruption controls, and independently reproduces the all-127 flux/twist certificate in integer-scaled Lean, while one heavy series core exceeds the 45 s bounded compile budget and is referred to the heavy queue.
- **Opening exploited -> result -> ledger change:** The wave-38 clean-room gate certified 40 earlier candidate cores but left wave-39/wave-40 rational/algebraic cores resting on author logs; the wave-39 queue policy required bounded builds; the wave-40 C04 flux/twist core repaired an inherited unfinished lane. This lane built a fresh lexer-aware clean-room gate, compiled and audited every selected wave-39/wave-40 rational/algebraic core from source, and built an independent integer-scaled alternative verification of the strongest all-127 certificate table. **Ledger change:** L2 moves from trust in author reports/logs to an independent per-declaration kernel certificate for 22 of 23 selected cores (1,649 declarations, 0 bad axioms) plus an independent alternative check of the all-127 certificate and an explicit bounded-timeout obstruction for the C17 heavy series core; L7 records the heavy-core timeout and the author-audit coverage gap; L1 confirms the inherited `K_S` table counts `28/28/35/1`, blind `35`, and exact integer-scaled certificate data.

---

## 1. Method: hostile clean-room kernel gate

1. **Selection.** 23 wave-39/wave-40 rational/algebraic cores spanning campaigns C01, C02, C04, C07, C09, C10, C11, C12, C13, C14, C15, C16 and C17, chosen for claimed kernel-checked rational/algebraic content and completion (in-flight scratch/probe and Mathlib-dependent modules excluded). Every selected core was read-only and snapshotted by SHA-256 before copying.
2. **Lean-aware source scan.** The gate strips nested block comments (`/- ... -/`), line comments (`-- ...`), ordinary strings with escapes, raw strings `r"..."`, and character literals including `'"'` and escapes, preserving offsets/newlines; it then scans code-only text for banned tokens (`sorry`, `admit`, `axiom`, `opaque`, `unsafe`, `implemented_by`, `extern`, `native_decide`, `partial`, `macro`, `macro_rules`, `syntax`, `elab`, `run_cmd`, `run_elab`, `elaborate`, `initialize`, `builtin_initialize`, `#eval`, `skipKernelTC`, `Lean.ofReduceBool`, `trustCompiler`, and `constant` declarations) and bad `set_option` names (safe allowlist: `maxRecDepth`, `maxHeartbeats`, `exponentiation.threshold`, `linter.*`, `pp.*`).
3. **Fresh-tree source compilation.** Each candidate and its full local import closure (`YM.FluxTwist.CertData`, `YM.earlier report.CertData`, `YM.earlier report.SDPIFinite` + `YM.earlier report.Core`) were copied into a fresh empty tree with copy-hash verification; every module was compiled from source with `lean -o` (`LEAN_PATH` set to the fresh build directory). No author `.olean` or author axiom log was trusted or read for a verdict. So the 4-module C07 wave-39 closure and 5-module C07 wave-40 closure include their inherited local modules in the gate.
4. **Automatic per-declaration axiom audit.** After parsing namespace stacks, the gate generated `#print axioms <fully-qualified-name>` for every non-private top-level `theorem`/`lemma`/`def`/`abbrev`/`instance` in every closure module (including helper definitions and names omitted by author audits). Allowed set is exactly `{propext, Classical.choice, Quot.sound}`. Any `sorryAx`, local/native axiom, missing report, audit error, compile error, banned token or bad option fails the candidate.
5. **Bounds.** Runs were sequential (no concurrent Lean builds). Per-module default timeout was 120 s; the heavy C17 core was additionally tested with an explicit 45 s bound and failed by timeout (`rc=124`), not by a kernel error. All other 22 cores compiled well inside the default bound (largest: C04 wave-40 reference core 84.85 s total including its `decide +kernel` certificate check; C07 closure cores 29-31 s total).

## 2. Kernel-gate results (23 selected rational/algebraic cores)

| Core (campaign, wave) | Source module | Lines | Decl audits | Standard only | Axiom-free | Bad | Verdict |
|---|---|---:|---:|---:|---:|---:|---|
| C04 wave-40 flux/twist all-127 rational certificate core | `YM/FluxTwist/Core.lean` | 503 | 59 | 56 | 3 | 0 | PASS |
| C04 wave-39 flux/twist all-127 rational certificate core | `YM/earlier report/Core.lean` | 656 | 85 | 73 | 12 | 0 | PASS |
| C15 wave-39 constants/tower/threshold rational core | `earlier report.lean` | 158 | 39 | 38 | 1 | 0 | PASS |
| C15 wave-40 rational core | `earlier report.lean` | 232 | 30 | 29 | 1 | 0 | PASS |
| C12 wave-40 moving-CFN/coboundary rational core | `Core.lean` | 341 | 30 | 29 | 1 | 0 | PASS |
| C17 wave-39 corrected-partial series/Borel rational core | `earlier report.lean` | 366 | 75 requested | 0 | 0 | 0 | FAIL - 45 s compile timeout (`rc=124`), audit withheld |
| C07 wave-39 coherence signature/algebraic pack | `SigPack.lean` | 513 | 47 | 47 | 0 | 0 | PASS |
| C07 wave-40 coherence rational core | `CoherenceCore.lean` | 408 | 48 | 48 | 0 | 0 | PASS |
| C09 wave-39 polymer positivity rational core | `C09Core.lean` | 148 | 11 | 6 | 5 | 0 | PASS |
| C09 wave-40 polymer positivity rational core | `PolymerPositivityCore.lean` | 256 | 34 | 9 | 25 | 0 | PASS |
| C10 wave-39 constructive-RG rational core | `C10Core.lean` | 389 | 64 | 46 | 18 | 0 | PASS |
| C10 wave-40 constructive-RG rational core | `C10Core.lean` | 432 | 94 | 63 | 31 | 0 | PASS |
| C16 wave-39 rational/finite core | `W39C16_Core.lean` | 206 | 58 | 23 | 35 | 0 | PASS |
| C13 wave-40 rational core | `W40C13Core.lean` | 588 | 41 | 41 | 0 | 0 | PASS |
| C14 wave-40 rational core | `earlier report.lean` | 657 | 116 | 84 | 32 | 0 | PASS |
| C11 wave-39 finite/combinatorial rational core | `FormalCore.lean` | 183 | 31 | 0 | 31 | 0 | PASS |
| C11 wave-40 finite/combinatorial rational core | `FormalCore.lean` | 473 | 113 | 32 | 81 | 0 | PASS |
| C01 wave-40 transfer rational core | `earlier report.lean` | 591 | 67 | 62 | 5 | 0 | PASS |
| C02 wave-40 principal-box rational core | `earlier report.lean` | 751 | 87 | 78 | 9 | 0 | PASS |
| C07 wave-39 finite SDPI rational core (4-module closure) | `YM/earlier report/SDPIFinite.lean` | 620 | 226 | 225 | 1 | 0 | PASS |
| C07 wave-40 finite SDPI rational core (5-module closure) | `YM/earlier report/Core.lean` | 219 | 265 | 254 | 11 | 0 | PASS |
| C15 wave-39 H2 rational/algebraic core | `H2Core.lean` | 475 | 47 | 47 | 0 | 0 | PASS |
| C15 wave-40 phase-boundary rational core | `PhaseCoreW40.lean` | 480 | 57 | 57 | 0 | 0 | PASS |

**Pass-only totals:** 22 cores; **1,649/1,649 declarations reported**; **1,347 standard-axiom-only + 302 axiom-free = 1,649**; **0 non-standard**; 0 static banned tokens/bad options. Exact SHA-256 of every source module and its import closure, declaration kind counts, and per-core audit counts are in `research/LEAN_KERNEL_GATE_W40_manifest.json`.

**Bounded timeout obstruction (C17).** The C17 core contains a large kernel reduction (`set_option maxRecDepth 200000`, multiple `decide` table equalities). Its single-file compile exceeded the explicit 45 s bounded gate budget (`rc=124`), so no independent axiom verdict is issued. This is recorded as `OPEN` for that one core and routed to the exclusive heavy Lean queue; it does not invalidate the 22 independently passed cores and is not evidence of an unsound declaration. Author-reported compile logs exist, but this gate does not substitute author logs for a completed clean-room compile.

## 3. Alternative route: independent integer-scaled all-127 certificate check

The C04 flux/twist core is the strongest wave-40 rational/algebraic kernel certificate: it asserts that all 127 nonempty twist subsets `S ⊆ {1..7}` carry exact rational LP certificates (or a blind-sector witness) with `K_S ∈ {3/2, 5/4, 1, 7/8}`. To avoid merely restating the reference `Rat` checker, `lean/YM/AltFlux/FluxTwistAlt.lean`:

- imports only `Init` and has its own `ACert` structure, membership, dot-product, integer `sum8`, and checker functions;
- transcribes each rational `dual`, `primal`, and `K` value multiplied by `SCALE = 8` (verified denominator divides 8), using `Nat` arithmetic only;
- checks dual feasibility `8 ≤ 2 * Σ_{k∈S, k·e=1} Y_k` (`e ≠ 0`), dual support and objective equality `K_scaled = Σ_{k∈S} Y_k`, primal feasibility `2 * Σ_{e: k·e=1} X_e ≤ 8` (`k ∈ S`), primal objective equality `K_scaled = Σ_{e≠0} X_e`, blind witnesses (`orth ≠ 0`, `orth < 8`, `k·orth = 0` on `S`, zero `K`/`X`/`Y`), mask coverage 1..127, and exact counts `28/28/35/1` spanning plus `35` blind.

Lemma-free kernel reduction `decide +kernel` proves `altCertsOK_true`, `altMasksOK_true`, `altTableOK_true`, and `altCountsOK_true`; projection theorems `altList_verifies` and `altMask_exists` follow. The gate compiled the file from source and auto-audited all **21** declarations: **12** standard-axiom-only, **9** axiom-free, **0** non-standard axioms. Combined with the separately gate-audited weak-duality theorem of the reference C04 core, this independently confirms the all-127 certificate table at its computational heart. The integer encoding also supplies an exact independent cross-check of the inherited `K_S` counts `28/28/35/1`, blind `35`.

## 4. Adversarial and corruption controls

All six controls were rejected by the gate (expected: reject; observed: FAIL for all six):

| Control | Expected | Observed | Detection |
|---|---|---|---|
| Char-literal-hidden custom `axiom` | reject | FAIL | code scan sees `axiom` after `'"'`; kernel audit reports non-standard axioms on `bogus` and `hiddenFalse` |
| `set_option debug.skipKernelTC true` | reject | FAIL | banned token `skipKernelTC` + option outside safe allowlist |
| Code-level `sorry` | reject | FAIL | banned `sorry`; kernel audit reports `sorryAx` |
| `native_decide` proof | reject | FAIL | banned `native_decide`; kernel audit reports local `native_decide.ax_1_1` axiom |
| `partial def` + `#eval` | reject | FAIL | banned `partial` and `#eval` tokens |
| Tampered certificate (`3/2 → 2` in one `kval`) | reject | FAIL | source copy compiles `CertData` then kernel rejects the altered `Core` check (`rc=1`); no audit PASS |

These controls confirm that the gate is not a no-op and that its char-literal-aware lexer closes the known quote-desync trap.

## 5. Statement-fidelity and scope checks

- All 22 passing cores are finite rational/algebraic developments: headers and reports explicitly restrict them to finite algebra, finite sequences, exact rational constants, or finite-dimensional model-class certificates; none claims an actual 4D `SU(2)` Wilson value, Wilson mass gap, or existence theorem. All actual-Wilson targets remain `OPEN`.
- The C04 wave-40 `decide +kernel` occurrence is a kernel reduction of a closed `Bool` certificate check; its audited footprint is standard and the independent integer-scaled file reproduces the same certificate table without importing the reference module.
- Author audit coverage gaps were found only as coverage completeness (for example, 28 author `#print axioms` lines versus 59 auto-audited declarations for the C04 wave-40 core); the gate's per-declaration audit closes them and finds no additional bad axioms in the 22 passing cores.

## 6. Reproducibility and boundaries

- Toolchain pinned to Lean `4.37.0-rc2` (`97c12b4b3a30da846df0acb6ea9bedffa21428ea`); gate and all runs use pure Python 3 stdlib plus that binary; no network, no Mathlib, no author `.olean` trusted.
- The public manifest records SHA-256 hashes, line counts, declaration-kind counts, axiom totals and verdicts per core, the bounded C17 timeout note, and control outcomes. The standalone alternative file compiles from source with the same pinned binary and its declarations audit clean.
- **Boundary:** 22 of 23 selected cores independently kernel-gated; C17 heavy series core remains `OPEN` under the 45 s bounded budget pending an exclusive heavy-queue re-run. Actual 4D `SU(2)` Wilson / Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
