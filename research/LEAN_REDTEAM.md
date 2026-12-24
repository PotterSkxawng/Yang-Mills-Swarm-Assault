# report - Adversarial red-team: kernel replay, statement fidelity, and a counterexample to the token-scanner CI gate

**Slot:** report (Campaign C23, Adversarial/Red-Team 1) · **Wave:** report · **Date:** 2026-12-23
**Scope:** read-only adversarial audit of the public Lean tree (`lean/`), public docs, the C23 Lean/CI artifacts, and the external-replay evidence snapshot. No `public repository` edits; all writes stayed in the campaign workspace. Nothing here proves or disproves an actual 4D SU(2) Wilson statement; Clay remains open.

## 0. Verdict

1. **Kernel replay confirmation (public rational core survives).** All 11 transitive-`Init`-only public modules compile from source under the pinned `leanprover/lean4:v4.37.0-rc2` with exit 0. Generated `#print axioms` audits cover **356 theorem/lemma declarations (354 unique names)**: every one depends only on `{propext, Classical.choice, Quot.sound}` or on no axioms; zero `sorryAx`, zero extra axioms. The public tree has exactly **101 files / 30,441 lines**, **3 code `sorry`s in 2 declared placeholder files** (`ChallengeV02/YMChallengeV02.lean:625`; `report/Target.lean:57,75`), and zero other banned constructs in code.
2. **Official audit coverage is incomplete.** In-tree axiom-audit scripts cover only **88 of those 356** theorems: `W37_377` covers all 38 of its theorems, an earlier working report embeds 22 unqualified `#print axioms`, `report/AxiomAudit.lean` covers 28 of 47 declarations and **fails to run** because of bare `import FluxSplit`/`import PinnedCore` (`unknown module prefix 'FluxSplit'`), even with `LEAN_PATH=.` from `lean/YM/report/`. The remaining **268** require the generated replay audit reported here.
3. **Counterexample to the token-scanner CI gate.** A 7-line Lean file using `open Lean in elab "oops" : term => ...` and a string-assembled `sorryAx` name compiles a proof of `False` (exit 0, `#print axioms bad` = `[sorryAx]`) while the report `verify_ci.py` scanner reports **0 findings** and the gate prints **`RESULT PASS`**. Line-anchored command patterns (`elab`, `macro`, `run_cmd`, `initialize`, `#eval`, line-start `run_tac`) and string blanking are bypassable; another six one-line bypasses scan clean. Static token scans cannot certify soundness; per-declaration kernel axiom audits must be mandatory.
4. **Statement-fidelity/errata confirmed (exact anchors below).** `W37_377` states the legacy `/16` threshold, not the sharp `/4` threshold (`n0=2,a=0`: `1/8` vs `1/2`, factor 4); an earlier working report's `DeltaPerp` uses unbounded `sSup` (a trivial-semigroup counterexample falsifies `(d)↔(e)`); an earlier working report's `CompactSimpleGroup` admits `PUnit`/`U(1)`; an earlier working report's `HasLimitBridge` is trivially inhabited; `docs/FORMALIZATION.md`'s avoid-`sorry` claim is false and its module map omits `W37_377`; `EXISTENCE_LEAN_AUDIT.md`'s D1/98-file text is stale (line 82 is already fixed and the module compiles; tree has 101 files); 108 occurrences of nonexistent `lean/YM/report/` or `YM.report.` paths remain across 14 public files; `CAVALRY_LEAN.md` cites 7 companion artifacts absent from the public tree.
5. **External replay evidence is not yet a completed byte-for-byte replay.** Upstream an external public claim commit `3456e5e7...` has `PublicTheory.lean` SHA-256 `94111ad2...`, but `verification/verified-sources.sha256:1` and `verification/joint-check.log` claim `3940e8dd...`; the ColinBundschu build log stops at `[137/146]` with no recorded `build rc` and no `colin_axioms.log` at snapshot; qed3/bharath have static logs only.

## 1. Certified kernel replay (public tree, Init-only closure)

Method (`replay_core.py`, pure stdlib): comment/string-aware import graph → transitive Mathlib-free closure; compile each module in dependency order with the pinned toolchain into a private build directory; generate `#print axioms` for every `theorem`/`lemma` and parse the reports.

| Module | theorems/lemmas | generated audit | official in-tree audit |
|---|---:|---:|---:|
| `YM.report.BlockAlgebra` | 11 | 11 standard | 0 |
| `YM.report.Test` | 2 | 2 standard | 0 |
| `YM.report.SDPIGram` | 63 | 63 standard | 0 |
| `YM.report.FluxSplit` | 37 | 37 standard | 20 |
| `YM.report.PinnedCore` | 10 | 10 standard | 8 |
| `YM.report.Counterexamples` | 22 | 22 axiom-free/standard | 22 |
| `YM.W36Cavalry` | 92 | 92 standard | 0 |
| `YM.report.SDPIGramUpgrades` | 55 | 55 standard | 0 |
| `YM.W37B2.TransferTower` | 26 | 26 standard | 0 |
| `YM.W37_377.Core` | 38 | 38 standard | 38 |
| **Total** | **356** | **356 standard (0 violations)** | **88** |

Notes:
- `YM.report.Counterexamples` uses only kernel `decide`; many theorems print no axioms. `YM.W36Cavalry` contains **104 declarations** (`92 theorem + 12 def`), matching `CAVALRY_LEAN.md`'s "104 declarations", but its cited `AxiomAudit.lean`, `checks.py`, `checks.log`, `lean_compile.log`, `lean_status.log`, `axiom_audit.log`, `W36Cavalry.olean` are all absent from the public tree (only `lean/YM/W36Cavalry.lean` and `research/CAVALRY_LEAN.md` ship).
- Other public modules import Mathlib; the Mathlib `.olean` cache is absent in this workspace (`import Mathlib` fails with `unknown module prefix 'Mathlib'`), so those files are static-audited only here and must not be called freshly kernel-replayed in this state.
- `YM.report/AxiomAudit.lean:1-2` fails as-is and even from `lean/YM/report` with `LEAN_PATH=.`; replacing the imports by `import YM.report.FluxSplit` / `import YM.report.PinnedCore` makes all 28 lines print `[propext, Classical.choice, Quot.sound]`. That still leaves 19 an earlier working report theorems unaudited by the in-tree script.

## 2. Counterexample to the token-scanner CI gate

`working archive/report/redteam_audit.py` writes and compiles this file with the pinned Lean toolchain; no banned token appears in source, yet it proves `False`:

```lean
import Lean

open Lean in elab "oops" : term => do
  let nm := Name.mkStr1 (String.mk ['s','o','r','r','y','A','x'])
  let ax := mkConst nm [Lean.Level.zero]
  return mkApp2 ax (mkConst ``False) (mkConst ``Bool.false)

theorem bad : False := oops
```

Results:
- `lean evasion.lean`: exit 0; `#print axioms bad` → `'bad' depends on axioms: [sorryAx]`.
- `verify_ci.scan_lean_text(evasion, ...)` → `[]` (zero findings).
- `python3 verify_ci.py --root <evasion-dir>` → `files=1 findings={} sorry_by_file={} RESULT PASS` (exit 0).
- Six further one-line evasions all return zero findings: `open Lean in run_cmd pure ()`; `theorem t : True := by run_tac pure ()`; `open Foo in elab ...`; `open Foo in macro ...`; `open Foo in initialize pure ()`; `attribute [implemented_by foo] bar`.

Root cause and required correction:
- Command regexes anchored with `^[ \t]*` miss commands preceded by `open ... in`, and tactic `run_tac` occurs inline after `by`; comments/strings strip the literal `sorryAx` while `elab`/metaprogramming can still construct it. Attribute syntax `attribute [implemented_by ...]` is not matched by the `@[...]` pattern.
- A static scanner is at best a hygiene screen. The CI gate must (i) reject `elab`/`macro`/`syntax`/`initialize`/`run_cmd`/`run_tac`/`#eval`/`implemented_by` anywhere in command positions (not just line-start), (ii) require a matching kernel `#print axioms` record for **every** theorem in every module, and (iii) fail closed on any source file with no replay/axiom log rather than returning PASS with `axiom_records=0`.

## 3. Statement-fidelity and public-doc findings (exact anchors)

### 3.1 `W37_377` is the legacy `/16` optimizer, not the sharp `/4` one
- `lean/YM/W37_377/Core.lean:27,358,418,477` and `research/W37_LEAN_GRAM_CORE.md:14,67` state `K1star n0 a = n0(1-a)^2/(16(1+a))` and call it the exact threshold; `K1star 2 0 = 1/8` (`Core.lean:681`).
- Sharp report value: `K_1^* = n0(1-a)^2/(4(1+a))`; at `(n0,a)=(2,0)`, `legacy=1/8`, `sharp=1/2`, `sharp = 4 * legacy`; at `K1=1/4` legacy fails while sharp holds.
- Correction: keep `W37_377` as a correct formalization of the legacy objective, mark its docstrings/table as legacy/superseded, and add a separate kernel-checked sharp-`/4` module (report/383/387/389 already produce such modules). Do not cite `W37_377` as the sharp closure.

### 3.2 `DeltaPerp` unbounded-`sSup` counterexample (an earlier working report)
- `lean/YM/report/SpectralCertificate.lean:173-175` defines `DeltaPerp S := sSup {m : ℝ | SpectralGapAt S m}` with no `BddAbove`/`WithTop`; `Theorem_10_18_statement` (lines 262-270) asserts `(Theorem1018d S m ↔ Theorem1018e S m)`.
- Counterexample: `E=ℝ`, `S.U t = id`, `S.omega = 1`. Then `Ω⊥={0}`, so `SpectralGapAt S m` holds for every `m>0`; `VacuumUnique S` holds; `Theorem1018d S m` is true for every `m>0`. But `{m | SpectralGapAt S m}=(0,∞)` is unbounded above, and Mathlib's `Real.sSup_of_not_bddAbove` (`mathlib/.../Real/Basic.lean:184`) gives `sSup = 0`; hence `Theorem1018e S m` is false for every `m>0`, so `(d)↔(e)` fails.
- Correction: use `WithTop ℝ`/`ENNReal` with `sSup` (or require `BddAbove`) and add the `Δ_⊥ = Δ` clause if claiming Smith Theorem 10.18 fidelity. No proved theorem is affected (the statement is a `def : Prop`).

### 3.3 `CompactSimpleGroup` admits `PUnit` and `U(1)` (an earlier working report)
- `lean/YM/report/Definitions.lean:98-111` has no `ConnectedSpace`, Lie, or simple-algebra field. `PUnit` with `N=1`, trivial `rep`, and the unit Haar measure satisfies every field (`rep_injective` is trivial on a subsingleton); `U(1)` with `N=1, rep z = z` also satisfies every field.
- Correction: add connected/simple Lie hypotheses and continuity/measurability of `rep`, or rename to `CompactGroupWithFaithfulRep`; do not cite the class as Clay-scope SU(2).

### 3.4 `HasLimitBridge` is trivially inhabited (an earlier working report)
- `lean/YM/report/Target.lean:29-30` plus `Endgame.lean:41-72`: `lat`/`latLim` are arbitrary unconstrained sequences. `H=ℂ`, `evolve t=1`, `Ω=1`, `Test=ℂ`, `ψ=id`, `lat=latLim=0` gives a `TuningLimitData` for every `T`; this is the inherited machine-checked witness H-1 of `research/LEAN_FIDELITY_AUDIT.md`.
- Correction: tie `lat`/`latLim` to `tuning.Zsys` and require nontriviality/faithfulness, or relabel `HasLimitBridge` as a trivially satisfiable abstract interface.

### 3.5 Public-doc errata
- `docs/FORMALIZATION.md:27`: "The source files avoid `sorry`…" is false as written: 3 code `sorry`s in 2 placeholder files (listed above). Qualify as in report P4.
- `docs/FORMALIZATION.md:7` and module map: actual census is **33 directories + 2 root modules** (`Test.lean`, `W36Cavalry.lean`) = 101 files, not "33 module groups"; the map omits `W37_377` (add legacy-`/16` row).
- `research/EXISTENCE_LEAN_AUDIT.md:16,71,101,160`: stale `98-file` count; D1 claims `lean/YM/report/BlockAlgebra.lean:82` fails with `rw [h0b] at h`, but the public file is `lean/YM/report/BlockAlgebra.lean`, line 82 already reads `rw [← h0b] at h`, and the module compiles exit 0 in the replay. Its D2 claim that `AxiomAudit.lean` "resolves only from `lean/YM/report` with `LEAN_PATH=.`" is also stale/false (path does not exist; report audit fails even from `lean/YM/report` with `LEAN_PATH=.`).
- `research/CAVALRY_LEAN.md`: companion artifacts `AxiomAudit.lean`, `axiom_audit.log`, `lean_compile.log`, `lean_status.log`, `checks.py`, `checks.log`, `W36Cavalry.olean` are absent from the public tree; the displayed `LEAN_PATH=. lake env lean AxiomAudit.lean` command cannot run. Generated replay above supplies the missing 92-theorem axiom audit for `W36Cavalry.lean`.
- Redaction/path mismatch: `lean/YM/report/` or `YM.report.` occurs **108 times across 14 public files** (e.g. `research/W37_LEAN_GRAM_CORE.md`, `research/EXISTENCE_LEAN_AUDIT.md`, `research/LEAN_FIDELITY_AUDIT.md`), but no `lean/YM/report/` path exists; actual modules are `YM.report`, `YM.report`, `YM.report`, etc. Add a redaction legend mapping each alias to its real module path (at minimum for `SDPIGram`, `SDPIGramUpgrades`, `FluxSplit`/`PinnedCore`, `BlockAlgebra`).

## 4. External-replay evidence snapshot (report artifacts, read-only)

- an external public claim (`repos/openai`, commit `3456e5e75cf8d4cd558955a5c7638fba2d68f464`): `PublicTheory.lean` actual SHA-256 `94111ad258b4218a263fcc0a7136446d5a6eff0e090809b72036fb3a7aecfff8`, whereas `verification/verified-sources.sha256:1` and `verification/joint-check.log:4-5` claim `3940e8dd960e2170d214e575819cfd0fab78aaf1d46f688c49ed0840aa003a55`. The 19-file verified-source manifest has therefore 1 mismatch; a byte-identical joint-check replay from the pinned commit is not established until the `PublicTheory.lean` version discrepancy is resolved.
- `ColinBundschu/mass-gap`: `colin_build.log` stops at `[137/146]` (no `build rc=` line, no `colin_axioms.log`) at snapshot `2026-12-23T11:49:33Z`; this is an in-progress build, not a completed replay.
- qed3-mass-gap / fisher-lorentz: static scan logs only (396 files / 194,254 lines; 41 files / 5,988 lines), no build/axiom replay logs. Any C23 claim of "replayed" external Lean should be split into static source audit vs completed kernel build; only the former exists for these at this snapshot.

## 5. What survives and what must change

- **Survives:** the public Init-only rational core is genuinely kernel-checked: 356/356 declarations use only standard axioms or none; 3 `sorry`s are exactly the declared placeholders; `W37_377/AxiomAudit.lean` passes 38/38 standard lines; the sharp `/4` modules and report rational cores compiled by other C23 roles are consistent with this audit (see their reports). No false proved theorem was found in the public tree.
- **Must change:** do not treat token-scan `RESULT PASS` as soundness evidence; require per-declaration kernel axiom coverage and fix the command/regex gaps. Apply the `W37_377` legacy-label patch, `DeltaPerp`/`CompactSimpleGroup`/`HasLimitBridge` interface fixes, `FORMALIZATION`/`EXISTENCE_LEAN_AUDIT`/`CAVALRY_LEAN` errata, and the `lean/YM/report` path legend; resolve the an external public claim `PublicTheory.lean` hash discrepancy and let the Colin build/axiom log complete before citing external replay.

## 6. Reproduce

Campaign workspace artifacts (pure stdlib; pinned Lean via `lean/lean-toolchain`):

```sh
python3 working archive/report/replay_core.py    # 11/11 modules, 356 theorems, 0 violations; writes replay_results.json/.log
python3 working archive/report/redteam_audit.py  # 28 PASS / 0 FAIL; writes redteam_audit.json/.log
```

`replay_core.py` compiles from `public repository/lean` into `working archive/report/work/replay_build/`; `redteam_audit.py` also compiles the CI-evasion counterexample and captures the external-replay snapshot.

---

**Labels:** `PROVED` - finite kernel replay results and exact rational anchors (356/356 standard axioms; legacy/sharp ratio `4`; census counts; hash comparisons). `COUNTEREXAMPLE` - token-scanner CI gate bypass proving `False` with zero findings; `W37_377` non-sharp `/16` witness `(n0=2,a=0,K1=1/4)`; `DeltaPerp` unbounded-`sSup` falsification of `(d)↔(e)`; `CompactSimpleGroup` degenerate `PUnit` model; trivially inhabited `HasLimitBridge`. `OPEN` - actual 4D SU(2) Wilson measure/mass-gap/existence claims, Mathlib-dependent public Lean replay in this workspace state, completed external kernel builds for Colin/qed3/bharath, and the an external public claim `PublicTheory.lean` hash-version discrepancy.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
