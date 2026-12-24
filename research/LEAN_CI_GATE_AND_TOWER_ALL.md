# report - All-K dyadic Gram-tower closure (Lean 4) and Lean-aware CI / statement-fidelity gate

**Scope and attribution.** Self-contained work on the public Lean tree only; no external files copied. External Lean context is cited from the public handoff snapshot (2026-12-23) and flagged below as not replayed here. Nothing in this report is a proof about the actual 4D SU(2) Wilson measure; all measure-side inputs remain open.

---

## 1. Result A - new kernel-checked Lean theorem (closes a recorded open Lean-polish item)

The public `research/W37_LEAN_GRAM_CORE.md` §2.2/§5 records an explicitly open Lean-polish item: its Gram tower closure used only the small-`K` dyadic product bound `2(K₁+K₂) < n₀`, while the shifted general bound `dyadic_tower_prod_le_all` was left unglued. The new pure-core file `lean/YM/W38_391/TowerAll.lean` (94 lines; imports `YM.W37_377.Core` only; no Mathlib, no `sorry`, no `axiom`, no `native_decide`) closes it.

New declarations in namespace `YM.W38_391`:

| Declaration | Exact content |
|---|---|
| `gram_tower_margin_closure_all` | For blocks `B : Nat → Block2` with `0<D_j`, `0<S_j`, `0≤Bc`, `n₀>0`, `m>0`, `K₁,K₂≥0`, per-step margins `α_j ≤ CA0−m`, `β_j ≤ 1+K₁/(n₀2^j)`, `δ_j² ≤ mK₂/(n₀2^j)`, and any shift `M`, `J` with `2(K₁+K₂) < n₀2^M`, `M ≤ J`: every step satisfies `(B j).gramPSD` at `C_B,j = 1+(K₁+K₂)/(n₀2^j)`, and `∏_{j<J} C_B,j ≤ (1+(K₁+K₂)/n₀)^M · (n₀2^M)/(n₀2^M − 2(K₁+K₂))`. Removes the `2K<n₀` restriction. |
| `tower_product_bound_all` | Same shifted bound for arbitrary nonnegative sequences `CB` dominated by `1+K/(n₀2^j)` (tower-form corollary). |
| `gram_tower_margin_closure_all_shift_zero` | Compatibility: for `2(K₁+K₂)<n₀`, recovers the original sharp `n₀/(n₀−2(K₁+K₂))` bound of `YM.W37_377.gram_tower_margin_closure`. |
| `example_shift_bound_value` | Exact rational calibration `(1+1/2)·(2·2/(2·2−2)) = 3` at `n₀=2`, `K=1`, `M=1`. |

Verification (private build dir, pinned toolchain `leanprover--lean4---v4.37.0-rc2`):
- `TowerAll.lean` compiles exit 0 with zero errors (linter warnings only).
- `AxiomAudit.lean` compiles exit 0; all four declarations print `depends on axioms: [propext, Classical.choice, Quot.sound]`; no `sorryAx`.
- Provenance hashes (sha256 prefix): `TowerAll.lean 0b3629d3d8fa2c7df8d6`, `AxiomAudit.lean 51d7ac403c4973deff45`.

---

## 2. Result B - Lean-aware CI gate and certified public-tree audit

`research/code/W38_391_ci_gate.py` (pure stdlib) lexes Lean 4 properly (nested `/- -/`, `--`, strings/chars), scans code-level tokens, resolves imports, checks public-doc `lean/.../*.lean` path references, and can compile the transitive Mathlib-free tree from scratch in a private directory. Run on the public tree (`--json ci_gate.json`; logs: `ci_gate_strict.log`, `build_core.log`):

1. **Inventory:** 101 `.lean` files, 30,542 lines.
2. **Exact code-level hygiene:** exactly **3** code-level `sorry` occurrences, all declared placeholders: `YM/report/Target.lean:57`, `:75`, and `YM/ChallengeV02/YMChallengeV02.lean:625`. Zero code-level `axiom` declarations, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`. A naive grep reported 94 `sorry` hits; 91 are comments/docstrings - the Lean-aware gate removes this false-positive noise.
3. **From-scratch offline kernel check:** 30 files are directly Mathlib-free; the transitive Mathlib-free, import-resolved closure is **11 modules**, and all 11 compile with exit 0 from a fresh build directory (`build_core.log`): `YM/report/{BlockAlgebra,Test}`, `YM/report/SDPIGram`, `YM/report/{FluxSplit,PinnedCore}`, `YM/report/Counterexamples`, `YM/W36Cavalry`, `YM/report/SDPIGramUpgrades`, `YM/W37B2/TransferTower`, `YM/W37_377/{AxiomAudit,Core}`. The remaining 90 files import Mathlib (no Mathlib oleans are present locally), so they cannot be kernel-checked in this environment without a pinned Mathlib build.
4. **CI failure - broken import:** `YM/report/AxiomAudit.lean` imports `FluxSplit` and `PinnedCore` without the `YM.report.` module prefix; these are unresolved imports (the only unresolved ones in the tree). Under Lake's root-relative module resolution this file cannot be built as written.
5. **CI failure - statement-fidelity / doc-path drift:** public docs contain 57 `lean/.../*.lean` path references; **45 are broken**, all pointing to the nonexistent `lean/YM/report/...` directory in 9 documents: `EXISTENCE_LEAN_AUDIT.md` (5), `EXISTENCE_LEAN_AUDIT_KIT.md` (2), `EXISTENCE_LEAN_HYPOTHESIS_MINIMALITY.md` (2), `LEAN_FIDELITY_AUDIT.md` (21), `PRINCIPAL_FLUX_LEAN.md` (3), `SDPIGRAM_LEAN.md` (3), `SDPIGRAM_LEAN_UPGRADES.md` (1), `W37_LEAN_GRAM_CORE.md` (2), `WILSON_PSTS_AUDIT.md` (6). Examples: `W37_LEAN_GRAM_CORE.md` cites `lean/YM/report/SDPIGramUpgrades.lean` and `YM.report.SDPIGramUpgrades`, while the actual module is `lean/YM/report/SDPIGramUpgrades.lean`, import `YM.report.SDPIGramUpgrades`; `PRINCIPAL_FLUX_LEAN.md` cites `lean/YM/report/PinnedBox.lean` and `lean/YM/report/MAC.lean`, while the files are `lean/YM/report/PinnedBox.lean` and `lean/YM/report/MAC.lean`. A consumer following these docs cannot locate the modules.
6. **Gate verdict:** `ci_gate.py --strict` exits 1 with `unresolved=1 broken_docs=45 unexpected_banned=0` - the hygiene core passes; the import and doc-path defects fail. `--build-core` reports 11 built, 0 failed.
7. `checks.py` replays all numerical claims against the JSON/logs: 15/15 PASS (`checks.log`).

---

## 3. External Lean literature state map (context only; not replayed here)

From the 2026-12-23 public handoff snapshot (primary URLs/commits listed there): an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files, Wightman QFT from Wilson lattice, explicitly not unique infinite volume and no mass gap); Shoal map 38/45 closed with `#8`/`#11` verifying isolated reruns/axioms; Alpöge-Sussman `Yang--Mills-LLM-experiment` (no license; 12,591 `.lean` files; cite-only, not copied); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; claimed 664 theorems, zero sorry, strong-coupling Wilson area law, not mass gap); `marikgoldstein/qed3-mass-gap` (Apache-2.0; claimed 396 files, 3D abelian-Higgs gap, not pure YM); `ColinBundschu/mass-gap` (Apache-2.0, in progress; uniform lattice gap/weak-coupling continuum incomplete); `hairer/humanise-yang-mills` (CC-BY-4.0; free-field control, not a YM-specific statement); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0 candidate statement, explicitly not a proof). None is a 4D SU(2) Wilson mass-gap proof. Their CI hygiene pattern (axiom gate, no-sorry, isolated rerun) is the model implemented in `ci_gate.py`; no external source was copied and no external claim is asserted as established.

---

## 4. Top three concrete attacks

1. **Wire the gate into integration.** Run `ci_gate.py --strict` as a pre-merge check with the allowlist fixed to the three declared placeholder `sorry` lines; clear the two CI failures first: fix `YM/report/AxiomAudit.lean` to import `YM.report.FluxSplit` and `YM.report.PinnedCore`, and repair the 45 stale `lean/YM/report/...` doc paths (or publish a path-redirect table). This is a small, fully specified edit set with exact locations in `ci_gate.json`.
2. **Expand offline kernel coverage.** Only 11/101 public Lean modules are mathematically self-contained enough to compile from scratch here. Either ship a pinned Mathlib olean cache with the verification image, or refactor the highest-value statement-fidelity modules (an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report) onto the pure-core `Rat`/finite-dimensional style, so axiom audits do not depend on unavailable dependencies.
3. **Close the statement-fidelity loop in CI.** Tie each `research/*.md` claim about theorem counts, file paths, module names, and placeholder `sorry` locations to a machine-readable manifest checked by `ci_gate.py`; replace the three placeholder targets with explicitly labelled conditional statements (or keep them visibly marked as non-proofs in the public index), so documentation cannot drift from the kernel.

---

## 5. Reproduction

```sh
# from the directory containing ci_gate.py, checks.py, TowerAll.lean, AxiomAudit.lean and logs
python3 ci_gate.py --json ci_gate.json
python3 ci_gate.py --build-core --json ci_gate_build.json   # 11/11 exit 0
python3 ci_gate.py --strict                                 # exits 1 until the 1 import + 45 doc-path defects are fixed
python3 checks.py                                           # ALL CHECKS PASSED (15/15)
# Lean replay: compile YM/report/SDPIGram, YM/report/SDPIGramUpgrades, YM/W37_377/Core,
# then YM/W38_391/TowerAll with LEAN_PATH=. using toolchain v4.37.0-rc2, then AxiomAudit.lean.
```

---

## 6. Labels

- **PROVED:** `YM.W38_391.gram_tower_margin_closure_all`, `tower_product_bound_all`, `gram_tower_margin_closure_all_shift_zero`, `example_shift_bound_value` - kernel-checked in Lean 4.37.0-rc2, standard axioms only, zero `sorry`.
- **PROVED (certified computation/audit):** all counts and defects in §2, reproducible by `ci_gate.py` and `checks.py`.
- **COUNTEREXAMPLE (CI/statement-fidelity defects):** unresolved imports in `YM/report/AxiomAudit.lean`; 45 broken public-doc Lean paths.
- **OPEN:** all actual 4D SU(2) Wilson measure/continuum/mass-gap targets; Mathlib-dependent 90 public Lean files are not kernel-checked in this offline environment.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
