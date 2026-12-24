# report - Adversarial verification CI, public-doc errata, and boundary certificates

**Slot:** report (Campaign C23, X3 adversarial/red-team 3)
**Inputs used:** earlier working reports assignment and README; earlier working reports/report synthesis ledgers; `research/LEAN_FIDELITY_AUDIT.md`, `research/LEAN_REPORT.md`, `research/SMITH_LEAN_AUDIT.md`, `research/OPENAI_STATEMENT_FIDELITY.md`; report external-replay raw clones and audit JSON; existing report Init-only Lean cores.

---

## 0. Bottom line

1. **CI gate built and run** (`verify_ci.py`, pure stdlib): a comment/string-aware Lean lexer (nested block comments, docstrings, raw strings) plus declaration policy, exact placeholder allowlist, kernel axiom-log gate, public-doc fidelity checks, and replay-availability reporting. Adversarial selftest **16/16 PASS**; a naive raw regex produces **17 false-positive hits on one benign file** and **1 false negative** (`decide +native`).
2. **Public Lean tree is policy-clean apart from 3 declared placeholder `sorry`s**: 101 files / 33 module directories; code-level `sorry` only in `YM/report/Target.lean` (2: lines 57, 75) and `YM/ChallengeV02/YMChallengeV02.lean` (1: line 625); zero code-level custom `axiom`, `opaque`, `unsafe`, `partial`, `native_decide`, `implemented_by`, `extern`, `run_cmd`, `run_tac`, `elab`, `macro`, `syntax`, `initialize`, `skipKernelTC`, `sorryAx`, `ofReduceBool`, `trustCompiler`, `addDecl`, or `#eval`.
3. **Two concrete public-doc statement-fidelity errata found**: `docs/FORMALIZATION.md:27` claims source files avoid `sorry` while shipping 3 declared placeholder `sorry`s; the module-map table omits module group `W37_377`. File count (101) and module-group count (33) in that doc, and the README file count, match. CI gate currently exits **FAIL** on those two doc defects only.
4. **Kernel replay completed for 5 report Init-only cores**: all 5 compile exit 0 with zero warnings/errors; **108 theorems**, **123 axiom lines** (91 unique fully qualified names) all depend only on `{propext, Classical.choice, Quot.sound}` or `{propext}`; 0 nonstandard axioms. New boundary file compiles exit 0 with 4 theorems, standard axioms only.
5. **Replay-availability obstruction (exact)**: the shared `.lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean` is absent; `import Mathlib` fails with `unknown module prefix 'Mathlib'`. `.lake` is 190 MiB and free disk is ~2.8 GiB. Currently only `import Init` modules can be kernel-replayed here; public Mathlib-dependent modules are static-audited only and must not be cited as freshly kernel-replayed in this workspace state.
6. **Kernel-checked boundary counterexamples**: report's positivity hypotheses `0 < CA, 0 < CB` cannot be weakened to `0 ≤ CA, 0 ≤ CB` (Lean `Rat` has `x / 0 = 0`, so the two sharp witnesses satisfy a zero denominator for free); report's strict upper bracket `hi < 3/20` in the finite-jet straddle cannot be relaxed to `hi ≤ 3/20`. The original stated theorems remain true; these are sharp failure modes for attempted weakenings.
7. **Independent external static replay** over report local cloned repos: `marikgoldstein/qed3-mass-gap` (head `ae798153…`, Apache-2.0, 396 files) clean; `bharathsrivats/fisher-lorentz-formalization` (head `43ed0011…`, Apache-2.0, 41 files) clean except a documented axiom-gate `elab`; `ColinBundschu/mass-gap` (head `9a93f328…`, Apache-2.0, 289 files) clean except an `#eval` axiom audit; upstream `balaban-lean` (3715 files) has exactly 2 documented frozen-anchor `by sorry` placeholders (`Frozen/Roots/*`), and qed3's 28 vendored Balaban files (all SHA-matched, excluding `Frozen/Roots`) contain none.

---

## 1. CI verification gate (`verify_ci.py`)

### 1.1 Lexer and policy

The lexer blanks, preserving newlines for exact line numbers:

- `--` line comments;
- nested `/- ... -/` block comments (including `/-!` and `/--` docstrings);
- `"..."` strings with backslash escapes;
- raw strings `r"..."` / `r#"..."#`;
- character literals `'x'`/`'\n'` (without misreading identifier primes `x'`).

On code-only text the gate checks: `sorry` (allowlisted only in declared placeholder files), `admit`, declaration-level `axiom`/`opaque`/`unsafe`/`partial`, `native_decide`, `decide +native`, `@[implemented_by]`, `@[extern]`, `run_cmd`, `run_tac`, `elab`, `macro`/`macro_rules`/`syntax`, `initialize`/`builtin_initialize`, `debug.skipKernelTC`, `sorryAx`, `ofReduceBool`, `trustCompiler`, `addDecl`/`Environment.add`, and `#eval`.

Axiom-log gate: parses quoted `'NAME' depends on axioms: [...]` / `'NAME' does not depend on any axioms` lines and fails on any axiom outside `{propext, Classical.choice, Quot.sound}`.

### 1.2 Adversarial selftest (`selftest.log`)

16 synthetic cases, all PASS: benign comments/docstrings/strings/identifier `sorry_free`/nested comments (0 findings; naive regex 17 hits), and one case each for `sorry`, `admit`, `axiom`, `opaque`, `unsafe`, `partial`, `native_decide`, `decide +native` (naive regex 0 hits = false negative), `implemented_by`+`extern`, `macro`+`sorry`, nested-comment sorry escape, `elab`, `skipKernelTC`, `run_cmd`, explicit `sorryAx`.

This directly fixes the existing false alarm in `working archive/report/lean_audit.txt`, where `W38C16_RationalCore.lean` was reported `banned=1` (`OUR_FILES_CLEAN=False`) solely because line 13's docstring contains the phrase `no \`sorry\``. The lexer-aware result is clean.

### 1.3 Public tree scan (`public_scan.log`)

```text
files=101 findings={'sorry': 3}
sorry_by_file={'YM/ChallengeV02/YMChallengeV02.lean': 1, 'YM/report/Target.lean': 2}
mathlib_replay=UNAVAILABLE (Mathlib.olean missing)
DOC-OK docs/FORMALIZATION.md file count 101 matches
DOC-OK docs/FORMALIZATION.md module-group count 33 matches
DOC-OK README.md file count 101 matches
DOC-FAIL docs/FORMALIZATION.md says source files avoid `sorry`
DOC-FAIL docs/FORMALIZATION.md module map omits module groups: W37_377
RESULT FAIL (2)
```

The workspace `lean/` scan (90 files, `lean_scan.log`) has the same 3 placeholder `sorry`s and 0 other banned constructs. The 101-vs-90 difference is exactly the public additions (`report/BlockAlgebra.lean`, `report/Test.lean`, `report/*`, `report/*`, `W36Cavalry.lean`, `report/*`, `W37B2/TransferTower.lean`, `W37_377/*`).

The gate is read-only and accepts `--root`, `--public`, `--axiom-log`, `--selftest`, `--json-out`; run from the repo root:

```sh
python3 working archive/report/verify_ci.py --selftest --root "" --quiet
python3 working archive/report/verify_ci.py --root public repository/lean --public
python3 working archive/report/verify_ci.py --root working archive/report/replay \
  --axiom-log working archive/report/replay/axiom_audit_all.log \
  --axiom-log working archive/report/boundary_axioms.log
```

---

## 2. Public-doc statement-fidelity errata

| # | Location | Claim | Finding | Minimal correction |
|---|---|---|---|---|
| D-1 | `docs/FORMALIZATION.md:27` | "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." | False as written: 3 code-level placeholder `sorry`s ship in `YM/report/Target.lean:57,75` and `YM/ChallengeV02/YMChallengeV02.lean:625`. `axiom` and `native_decide` claims are true. | State "except the three declared placeholder `sorry`s in `YM/report/Target.lean` (2) and `YM/ChallengeV02/YMChallengeV02.lean` (1)"; or link an explicit placeholder allowlist. |
| D-2 | `docs/FORMALIZATION.md` module map | Module table covers module groups | `W37_377` directory (present with `Core.lean`, `AxiomAudit.lean`) is omitted from the table. `W37B2` is present; all other 32 directories appear. | Add a `W37_377` row under rational/dyadic cores. |

Supporting checks that pass: `docs/FORMALIZATION.md:7` "101 Lean source files across 33 module groups" matches actual 101 files / 33 directories; `README.md` badge/diagram/table file count 101 matches. Internal report README's "98 files" is stale versus current public 101 and should not be copied to public docs. The prior fidelity audit (`research/LEAN_FIDELITY_AUDIT.md`) reports the report 2-sorry placeholder and report vacuity/interface caveats; those caveats remain applicable and are not superseded by this survey.

---

## 3. Kernel replay of report Init-only cores and replay availability

`replay_cores.py` copies five report cores into `working archive/report/replay/`, appends `#print axioms` for every top-level theorem/lemma (namespace-qualified), compiles with `lake env lean` (Lean 4.37.0-rc2), and saves logs.

| Core (source slot) | sha256 (source) | Theorems replayed | Axiom lines | Exit | Warnings/Errors |
|---|---|---:|---:|---:|---:|
| `W38C16_RationalCore.lean` (report) | `9e1f36f4…c36` | 28 | 28 | 0 | 0/0 |
| `W38C16_HarmonicCore.lean` (report) | `a8bcb284…788` | 10 | 10 | 0 | 0/0 |
| `FibreCore.lean` (report) | `235c4e8c…8e1` | 26 | 34 | 0 | 0/0 |
| `GaugeCompressionCore.lean` (report) | `57ab9236…93b8` | 29 | 36 | 0 | 0/0 |
| `TruncationCore.lean` (report) | `077a9945…5531` | 15 | 15 | 0 | 0/0 |
| **Total** | | **108** | **123** | **all 0** | **0/0** |

Gate over the replay tree plus `axiom_audit_all.log`: `files=7 findings={} axiom_records=127 axiom_bad=0 RESULT PASS`. Of the 123 report core axiom lines, 105 report dependencies (103 `[propext, Classical.choice, Quot.sound]`; 2 `[propext]`) and 18 report `does not depend on any axioms` (duplicates arise where source files already contained `#print axioms`); **zero** mention `sorryAx` or `Lean.ofReduceBool`. Combined with the 4 boundary theorems (§4), 127 records all satisfy the standard-axiom policy.

**Replay-availability obstruction.** `lean/.lake/packages/mathlib/.lake/build/lib/lean` is absent; a fresh `import Mathlib` test file fails:

```text
error: unknown module prefix 'Mathlib'
No directory 'Mathlib' or file 'Mathlib.olean' in the search path entries: ...
```

Consequences: (i) `Mathlib`-dependent public modules (earlier working reports/earlier working reports-report etc.) cannot be kernel-replayed in the current workspace; static policy + prior logs remain the only evidence for them; (ii) the report-D `SatisfiabilityWitness.lean` (Mathlib-dependent) cannot be re-run here without restoring the pinned cache; (iii) CI must report static-only vs replayable modules separately. Do not fetch/build Mathlib casually: `.lake` is 190 MiB and free disk is ~2.8 GiB.

---

## 4. Kernel-checked adversarial boundary certificates

New public-safe file `working archive/report/W38_386_Boundary.lean` (namespace `YM.W38_386`, `import Init` only; submitted as `lean/YM/W38_386/Boundary.lean`; sha256 `f0f797d7…9fbb`) compiles exit 0 and prints standard axioms for 4 theorems (`boundary_axioms.log`).

### 4.1 report zero-denominator boundary (`COUNTEREXAMPLE` to weakened nonnegativity)

The report definitions (mirrored exactly in `W38_386_Boundary.lean`, attributed to `working archive/report/GaugeCompressionCore.lean` lines 124-145/223-240) include:

```lean
def modeOK (m : Mode) (CA CB : Rat) : Prop := m.p / CA + m.t / CB ≤ m.e
```

With `Dsharp` whose `modes = [⟨1,1,0⟩, ⟨2,0,2⟩]`:

- **`diag_frontier_zero_denominator_fails`**: `DiagHolds Dsharp 1 0 ∧ ¬ (1 ≤ 1 ∧ 1 ≤ 0)`.
- **`modeB_at_zero_CB`**: `modeOK ⟨2,0,2⟩ 1 0` is true because `(2 : Rat) / 0 = 0`.
- **`modeA_at_zero_CA`**: `modeOK ⟨1,1,0⟩ 0 1` is true because `(1 : Rat) / 0 = 0`.

Thus `diag_frontier_11`'s hypotheses `0 < CA` and `0 < CB` are load-bearing: replacing them by `0 ≤ CA, 0 ≤ CB` makes the frontier equivalence **false** at `(CA, CB) = (1, 0)` (and `(0, 1)`). The stated theorem with strict positivity is unaffected. This is a genuine Lean `Rat` division-by-zero boundary failure and should be recorded in the consumer spec for any report rational mode frontier.

### 4.2 report finite-jet bracket boundary

- **`finite_jet_straddle_boundary_sharp`**: there exist `BL, lo, hi : Rat` with `149/1000 < lo`, `lo ≤ BL`, `BL ≤ hi`, `¬ (hi < 3/20)`, and `¬ (149/1000 < BL ∧ BL < 3/20)`. Witness: `lo = BL = hi = 3/20`. Therefore the strict upper bound `hi < 3/20` in report's `finite_jet_straddle` cannot be relaxed to `hi ≤ 3/20` without retaining a strict lower/upper conclusion condition.

All four boundary theorems depend only on `{propext, Classical.choice, Quot.sound}`.

---

## 5. External replay fidelity (static, read-only; credit and licences)

Local clones under `working archive/report/raw/` were scanned with our lexer independently of report's raw-regex audit. No external file was copied into the public report or Lean files.

| External repo (URL, head commit) | Licence | Files (lines from report audit) | Our independent code-level scan | Verdict |
|---|---|---:|---|---|
| `https://github.com/marikgoldstein/qed3-mass-gap.git` @ `ae798153b56caf21b5efdfac843fa8aeece07744` (2026-12-22) | Apache-2.0 | 396 (194,254) | 0 banned constructs; 0 `sorry`; 0 `native_decide`/`axiom`/`unsafe`/`skipKernelTC` | `PASS` (static; 3D abelian-Higgs companion, not 4D pure YM; not kernel-built here) |
| `https://github.com/bharathsrivats/fisher-lorentz-formalization` @ `43ed001196379b1a9421e77cdb0314420910a5a` (2026-11-01) | Apache-2.0 | 41 (5,988) | 0 `sorry`/`admit`/`axiom`/`opaque`/`unsafe`/`native_decide`/`implemented_by`/`extern`/`skipKernelTC`; 1 custom `elab` at `FisherLorentz/AxiomGate.lean:34` | `PASS` with documented exception: that `elab` is the `#assert_standard_axioms_in` gate using `collectAxioms`, not a proof shortcut; a strict CI must allowlist this audit elaborator |
| `https://github.com/ColinBundschu/mass-gap` @ `9a93f328885f0c6336bd3552e497f731bf07ec54` (2026-09-25) | Apache-2.0 | 289 (493,190) | 0 code-level `sorry`/`admit`/`axiom`/`opaque`/`unsafe`/`native_decide`/`implemented_by`/`extern`/`skipKernelTC`; 1 `#eval` at `lean/AxiomCheck.lean:28` | `PASS` static; the `#eval` is the whole-tree `collectAxioms` audit; README says manuscript/in-progress; not a 4D YM proof |
| `https://github.com/scottnarmstrong/balaban-lean` (local upstream clone) | Apache-2.0 | 3,715 | 2 code-level `by sorry` frozen anchors: `Balaban/Frozen/Roots/LogPartitionMultiscale.lean:73` and `LowTemperatureCorrelations.lean:65`; 6 `macro`/`syntax` declarations in witness/RootFInputs files | Upstream README explicitly documents exactly these two registered main-theorem placeholders; the 28 Balaban modules vendored by qed3 are all SHA-matched to upstream and exclude `Frozen/Roots`, so qed3's clean scan is consistent (`working archive/report/balaban_compare.json`: 28/28 exact SHA matches) |

Additional external context: the an external public claim `yang-mills-group/YM` package (`319ecd5274241200b27bb5b143a59133fd670ea6`) was not re-fetched or rebuilt here; prior `research/OPENAI_STATEMENT_FIDELITY.md` and `research/SMITH_LEAN_AUDIT.md` remain the statement-fidelity authorities (bespoke formal targets, no mass gap; no Clay claim). External kernel builds were not attempted because of the missing Mathlib oleans and toolchain mismatch (qed3 pins Lean 4.35.0-rc2 vs workspace 4.37.0-rc2); only static claims are made for them.

---

## 6. Consumer bridge and integration actions

1. **Public docs (integrator action, no `public repository` edit by this slot):** apply D-1 and D-2 in `docs/FORMALIZATION.md`; then the CI gate's doc layer should be all DOC-OK.
2. **CI gate:** include `research/verify_lean_ci.py` in the verification workflow; mandatory `--public` mode on the public tree, plus `--axiom-log` collection for every replay log. CI must fail on any undeclared `sorry`, any nonstandard axiom, or doc claims contradicting the actual placeholder allowlist; it should separately report Mathlib replay availability.
3. **report cores:** the 5 Init-only report cores are clean and kernel-replayable; keep them `import Init`-only to preserve fast replay under tight disk. The report false `banned=1` should be marked resolved.
4. **Boundary conditions:** any extension of report's `modeOK` frontier must keep strict `0 < CA, 0 < CB` (or change `Rat` division/definition to handle zero), and any tightening of report's finite-jet bracket must keep `hi < 3/20` strict.
5. **External replay:** cite qed3/fisher/colin as static-audited with their heads/licences above; do not describe them as 4D Yang-Mills proofs (qed3 is 3D abelian-Higgs; fisher is Wilson area law/strong coupling; colin is in-progress). Re-run kernel builds only after restoring pinned Mathlib cache and matching toolchains.

---

## Labels (exact ledger)

- **PROVED** - kernel-checked finite arithmetic/rational certificates in the 5 report Init cores (108 theorems, 123 axiom lines, standard axioms only) and the 4 boundary theorems in `W38_386_Boundary.lean`; CI lexer/policy selftest 16/16.
- **COUNTEREXAMPLE** - (i) weakened nonnegativity version of report `diag_frontier_11` fails at zero denominator; (ii) relaxed strict upper bracket version of report `finite_jet_straddle` fails at equality `hi = BL = 3/20`; (iii) public-doc claims D-1/D-2 are contradicted by the shipped tree.
- **OPEN** - kernel replay of Mathlib-dependent public Lean modules (currently blocked by missing `Mathlib.olean`); independent kernel builds of external repos; actual 4D SU(2) Wilson existence/mass gap (not addressed by this slot).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
