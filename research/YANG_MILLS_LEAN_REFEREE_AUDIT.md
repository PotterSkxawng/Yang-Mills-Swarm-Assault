# report - R2 Referee/Replication: Existence-side theorem package and Lean formalization (Opening 39)

**Slot:** report · **Role:** R2 Referee/Replication · **Wave:** report · **Date:** 2026-12-23

---

## 0. Verdict card

| Item | Verdict | Evidence |
|---|---|---|
| Actual 4D SU(2) Wilson mass gap / Clay | **OPEN** | No report result closes `E`, `(H2)_diag`, `BP_loc`, `P`, or an existence-side step unconditionally; report verified survey confirms no external 4D weak-coupling proof |
| Rational SDPI/Gram core `the public repository/lean/YM/report/SDPIGram.lean` | **PROVED (kernel, scalar rational algebra)** | Recompiled here with `import Init` only; all theorems print standard axioms `[propext, Classical.choice, Quot.sound]` (see `lean_audit_summary.json`, `work_lean/`) |
| Hilbert split / principal-box Lean (an earlier working report, an earlier working report, an earlier working report) | **PROOF PENDING (source-only, cannot compile here)** | Mathlib oleans absent in `lean/.lake`; never-compiled debt from report persists; no public claim should list them as machine-checked |
| Public `the public repository/lean/YM` snapshot vs private `lean/YM` | **DIVERGENT (provenance finding)** | Public tree contains 8 newer report modules (an earlier working report, an earlier working report, an earlier working report, an earlier working report, `W36Cavalry`) and a different an earlier working report hash than private working tree; see §2 |
| Statement fidelity vs WP0 checklist | **OPEN (not met)** | `ChallengeV02` is a draft with one intentional target `sorry`; WP0 F1-F8 partial; prior defects H-1 (`HasLimitBridge` vacuous), H-2 (`DeltaPerp` sSup false at unbounded endpoint), M-1 (`report/Target` not §3.5), M-3 (`CompactSimpleGroup` admits U(1)/finite groups), F1 (`report.ExistsTheoremAData` trivially inhabited) persist in source |
| Consumer DAG | **VERIFIED PRESENCE; axiom coverage partial** | 17-node DAG (earlier working reports/earlier working reports/report + report slot drafts); every cited declaration resolves in the scanned tree; axiom logs cover only some nodes explicitly (see `audit_report.md`) |
| New report rational cores an earlier working report, an earlier working report, an earlier working report | **PROVED (slot-local, rational algebra; not canonical)** | Each compiles per its own log and independent replay where completed; exact scope is scalar rational arithmetic only; report `TransferTower.lean` had compile errors in its log as of replay |
| External Lean replay | **CLAIMED / PARTIAL source audit** | bharathsrivats clone audited statically here (Apache-2.0, toolchain v4.33.0); qed3-mass-gap / balaban-lean / ColinBundschu / humanise replayed only from fetched metadata (toolchain mismatch, no Mathlib cache, disk/CPU limits) - full build replay `OPEN` |
| Verification protocol | **DELIVERED** | Shoal-style stage protocol (§7) + reproducible pure-stdlib audit (`audit.py`), no green-check-without-statement-fidelity |

---

## 1. Scope and method

Opening 39 asks for the existence-side theorem package and Lean formalization: rational SDPI/transfer cores, statement fidelity against the WP0 checklist, axiom/sorry audit protocol, consumer DAG, Shoal-style verification protocol, and licensed external Lean replay.

Method in this slot (independent replication, not a restatement of siblings):

1. **Static full-tree audit** of private `lean/YM` and public `the public repository/lean/YM` (read-only): comment/string-stripped forbidden-token scan (`sorry`, `admit`, declaration `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`), declaration/import manifest with SHA-256, import-graph cycle check, exact comparison of private vs public trees (`audit.py` → `audit_summary.json`, `audit_report.md`, `audit.log`).
2. **Axiom-log aggregation**: parse every persisted `#print axioms` log in `research/` and relevant slot logs, check every reported set is a subset of `{propext, Classical.choice, Quot.sound}`, and map declarations to evidence.
3. **Independent kernel replay** of standalone (`import Init`) cores using the pinned toolchain binary directly (`leanprover/lean4:v4.37.0-rc2` at `~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean`), appending `#print axioms` for every theorem/lemma (`lean_audit.py` → `lean_audit_summary.json`, `work_lean/`).
4. **Statement-fidelity referee check** against the WP0 checklist (`TARGET.md` F1-F8, draft `ChallengeV02`, WP2 spec) read directly from Lean source and reports; integrates report's clause-by-clause external comparison and prior report-D/report audits, re-checking each decisive Lean location.
5. **Consumer-DAG validation**: machine-checked declaration presence + axiom-log status for each claim node.
6. **External audit**: use frozen earlier working reports metadata and the local report bharathsrivats clone (read-only) for source-level forbidden-token/statement audit; record what was actually run vs claimed, with license/credit ledger.

Artifacts: `audit.py`, `audit.log`, `audit_summary.json`, `audit_report.md`, `lean_audit.py`, `lean_audit_summary.json`, `work_lean/`, this `REPORT.md`.

---

## 2. Lean tree audit (`audit.py` output; snapshot 2026-12-23T07:09Z)

- **Public `the public repository/lean/YM` (the public snapshot):** **98 files, 29,251 lines, 2,207 declarations** (kinds: 843 theorem, 792 lemma, 452 def, 62 structure, 54 abbrev, 2 class, 2 inductive). Code-level forbidden tokens (comments/strings stripped): exactly **3 `sorry`** - 2 in `report/Target.lean`, 1 in `ChallengeV02/YMChallengeV02.lean` - and **0** `admit`, declaration `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`. Import cycles: NONE; unresolved `YM.*` imports: NONE; 18 `set_option` lines (linters/pp/heartbeats, see `audit_summary.json`).
- **Private `lean/YM` working tree:** **90 files, 26,170 lines, 1,893 declarations**; same 3 expected `sorry`s; no other forbidden tokens.
- **Tree divergence (`PROVED` by hash/content comparison):**
  - `only_public`: 8 report modules absent from private `lean/YM`: `report/BlockAlgebra.lean`, `report/Test.lean`, `report/{AxiomAudit,FluxSplit,PinnedCore}.lean`, an earlier working report-era `report/Counterexamples.lean`, `W36Cavalry.lean`, `report/SDPIGramUpgrades.lean`.
  - 72 common files have different raw SHA-256. Almost all is **public sanitization**: internal IDs replaced (an earlier working report→`report-01`, an earlier working report→`report-02`, etc.), unicode punctuation normalized, and the `report/SDPIGram.lean` header fixed from `# YM.report.BlockAlgebra` to `# YM.report.BlockAlgebra`.
  - After stripping comments/strings, 30 files still differ; after collapsing whitespace only **4 files differ in code**: `report/Constants.lean`, `report/Main.lean`, `report/SplitTheorem.lean`, `report/PinnedBox.lean`. Diffs show **proof-body patches in the public repository** (e.g. `nlinarith`/`positivity` replacements) relative to private `lean/YM`. These 4 patched modules are still **not compiled here** (Mathlib oleans absent); `report/PinnedBox.lean` also remains proof-pending.
  - **Implication:** any inventory must state which tree it audited. Public-facing claims should cite the 98-file public snapshot; private `lean/YM` lacks the 8 new report modules and the 4 public proof patches.
- **Axiom-log aggregation (final run):** **45 log files**, **1,441 `#print axioms` declaration-lines**, **894 distinct declarations**; every canonical/proved-log axiom set is a subset of `{propext, Classical.choice, Quot.sound}` -> **non-standard canonical sets: NONE**. Five excluded mentions live in non-canonical material: `research/OTHER_LEADS_AUDIT.md` (3 external `CoreLean.WilsonLoop.*` declarations with `sorryAx`), `the working archive` (intentional `probe_ok` probe), `the working archive` (test fixture). No canonical source declaration depends on `sorryAx`. Final audit invariants: `INVARIANT_FAILS=0` (`audit.log`).
- **report slot-local Lean drafts (12 `.lean` files parsed; not canonical):** report `RationalSDPITransfer.lean` 591 lines, 36 theorems/lemmas, 52 decls, zero forbidden tokens; report `W37Core.lean` 358 lines, 16 theorems/lemmas, 20 decls; report `lean/YM/W37_377/Core.lean` 722 lines, 38 theorems/lemmas, 44 decls; report `TransferTower.lean` 400 lines, 24 thms, **compile failed in its own `lean_check.log`** (errors at lines 89, 95, 121, 139, 224, 241, 317, 324, 330) and not verified; report `work/W32DWeakened.lean` 1,391 lines, 72 thms/90 decls is a draft copy, not canonical; report `w32d_axioms.lean` is a copy of report with axiom prints.

---

## 3. Statement fidelity vs WP0 checklist (referee verdict)

### 3.1 Internal target and existence-side statements

1. **WP0 target (`TARGET.md` F1-F8) is OPEN and self-contradictory in one line.** `TARGET.md` line 122 still says "No Lean challenge exists yet", stale against `lean/YM/ChallengeV02/YMChallengeV02.lean` (draft, not frozen, one intentional `sorry` at `yangMillsExistenceAndMassGap`). `PROVED` textual (independently read; agrees report E4).
2. **F1 (gauge group): partial.** `ChallengeV02` encodes compact simple **Lie algebra** (`LieAlgebra.IsSimple` + positive-definite ad-invariant form); no global compact group, centre quotient, or `su(2)`/`su(3)` instances. Worse, the published conditional interface `report/Definitions.lean::CompactSimpleGroup` lacks connected/Lie/simple fields and is inhabited by `U(1)` and finite abelian groups (prior M-3; still present). **Do not cite report results as Clay-scope "compact simple" results.**
3. **F2 (OS/Wightman): partial.** `ChallengeV02` has Wightman-like fields + separate partial `OSAxioms` not conjoined with `YangMillsTarget`; no OS↔Wightman reconstruction bridge, no stress-tensor tie. WP2 consumer `HasSpectralGapAndSimpleZero` is a positive self-adjoint contraction-semigroup statement on a Hilbert space; equivalent to a literal spectral gap mathematically (standard spectral theorem) but the Lean generator/literal-spectrum bridge is **OPEN** (C3 in report).
4. **F3-F4 (field content, AF/OPE/stress): partial/absent.** Syntactic `GaugeInvariantLocalPolynomial` without quotient by Bianchi/EOM/total derivatives/renormalization; AF/OPE/trace anomaly explicitly deferred to v0.4. External comparisons: an external public claim Nov T3 has leading AF/OPE/Ward; Alpöge-Sussman has AF for one observable; no coupling dictionary between an external public claim `2b0`, Alpöge `3π²/11`, and Smith's arbitrary `c_G` (`OPEN`).
5. **F5 (mass gap): literal statement present; clustering bridge absent.** `HasMassGap` is literal `realSpectrum` of `H`; no `HasMassGap → HasClustering` theorem in `ChallengeV02`. `HasMassGapWitness` in `report/Definitions.lean`, `report/LimitChain.lean`, `report/CovarianceToGap.lean` omits `v ∈ Ω⊥` from its type (prior L-1/F5; proofs derive it internally).
6. **F6 (non-triviality): present syntactically (`connected4 ≠ 0`), uncalibrated.** Excludes free/GFF by Wick factorization mathematically, but no formal calibration against a free-field/GFF model. WP2 `Nontrivial := ∃ v ∉ ℂΩ` only rules out Hilbert collapse, strictly weaker than non-freeness.
7. **F7-F8 (quantifiers, provenance): OPEN.** `∀ 𝔤` over Lie algebras, `∃` theory/gap, no lattice/continuum quantifiers, unfrozen statement hash, one `sorry`; verification protocol not yet enforced in CI.

### 3.2 Known internal fidelity defects - independent status recheck

| ID | Location | Status in current trees | Impact |
|---|---|---|---|
| H-1 | `report/Endgame.lean` `TuningLimitData`; `report/Target.lean::HasLimitBridge` | **Still present; vacuity confirmed machine-checked** (`report/LimitInstances.lean::hasLimitBridge_of_tuning`; trivial 1-D datum). Repaired predicates exist in `report/LimitBridge.lean` (`ConcreteLimitBridge`) and `report/PhysicalBridge.lean` (`HasPhysicalLimitBridge`, cube `side≥3`, time `≥3`, positive witnesses) | Do not cite `HasLimitBridge` as the open analytic bridge; use report predicate for defensible fidelity |
| H-2 | `report/SpectralCertificate.lean::DeltaPerp` + `Theorem_10_18_statement` | **Still present** (plain `def : Prop`; `sSup` on unbounded set returns 0; vacuum-only `E=ℝ, S=id` counterexample makes `(d)` true and `(e)` false). No proved theorem unsound | Fix with `WithTop ℝ`/`BddAbove`/nontriviality; do not call it full Smith Theorem 10.18 |
| M-1 | `report/Target.lean` placeholders | **Still present; 2 code `sorry`**; lacks `ω,hω,O` tie; not exact §3.5 | Do not cite as exact WP2 main theorem |
| M-2 | `report/FlowMonotone.lean::shooting_from_oneStepH4` | **Still present in wording**; theorem still takes tube/far-start/bracket hypotheses and fixed scalar `T` | Reword "unconditional from (H4)" |
| M-3 | `report/Definitions.lean::CompactSimpleGroup` | **Still present**; admits U(1)/finite groups; no continuity of `rep` | Rename/add simplicity fields before Clay-scope citation |
| F1 | `report/Target.lean::ExistsTheoremAData` | **Still present**; trivially satisfiable by 1-D vacuum model (`H=ℂ`, `evolve=id`, `twoPt=f*star g`, `vac=star f`, `B=0`) | Not the open analytic bridge; add nontriviality/concrete tie or relabel |
| F2 | an earlier working report, an earlier working report, an earlier working report | **Still never compiled** in private tree (Mathlib oleans absent; `.lake` 190 MB, no `Mathlib.olean`); report pre-edit type mismatch replaced but unverified | Label `PROOF PENDING` in public summaries |
| F3 | an earlier working report, an earlier working report axiom logs | **Persisted log gap** persists (reports only). report's public scan also did not produce `#print axioms` for these | Re-run when Mathlib restored |
| F6 | `report/Definitions.lean::IsRealValued := True` | **Still present**; vacuous hypothesis in `BP`/`BPloc` | Remove/relabel |
| F7 | an earlier working report audit coverage | report report says 28 declarations, persisted log has 27 (off-by-one); report scan counts 27 `#print axioms` lines | Minor accounting fix |

All listed defects are **statement-fidelity / placeholder / provenance** findings, not kernel soundness of proved declarations. No prior proved theorem was found false; no adopted non-standard axiom was found.

### 3.3 External statements (integrated, credited; not re-derived)

report's clause-by-clause matrix (M1-M12, C1-C6) is consistent with the primary snapshots in `the working archive`: **no external statement is equivalent to the Jaffe-Witten/Clay target.** an external public claim Oct/Nov (commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) prove Wightman reconstruction from Wilson lattice in their hierarchy, subsequential, no uniqueness/no mass gap; free-field control satisfies public target (humanise PR #339). Alpöge-Sussman (no licence, cite only) prove subsequential SU(2), one observable, AF and OS for that observable, no gap. Cohen one-phase equivalences are inside an external public claim's hierarchy and do not settle U1/U2. rStation #2/#4/#11 (AI-generated, no explicit licence found) prove fixed-spacing strong-coupling lattice gaps/LSI with windows `β_W<1/8`, `<9/56`, purity thresholds; no continuum. Shoal issues #8 (V-2 isolated rerun + second party) and #11 (V-5 Alpöge 12,589 modules ~9h54m, standard axioms, subsequential, one observable) are verification/statement-template references, not proofs. We must not call Shoal's frozen statement a WP0 target (free-field satisfied).

---

## 4. Consumer DAG (verified)

`audit.py` checks each claim node's cited declarations against the scanned public tree and the aggregated axiom logs; full table is in `audit_report.md` §"Consumer DAG verification". Summary of edges:

- **D1** `psd2_iff`, `gramPSD_iff_margins` → rational 2×2 PSD ↔ Gram-margin criterion. Kernel-checked, all-63-theorem audit of report (standard axioms).
- **D2** `conditional_gram_closure` → fixed-margin scalar Gram closure `C_B = 1 + (K0+2K1+4 CA0 K1/m)/n`. Kernel-checked rational conditional.
- **D3** `calibration_family`, `calibration_gram` → exact `(A,C,D,Bc)=(5,1,3,2)`: `S=14/3, α=5/14, β0=2/5, κ=1/15, β=3/7, δ²=1/98`. Kernel-checked.
- **D4** `m2_leakage_bound_basic`, `m2_leakage_bound_refined`, `m2_conditional_coherence` → scalar leakage `α·‖C*g‖²/A ≤ α·R_coh/n'^4`, conditional `R_coh≤C n'^2` ⇒ `≤ α C/n'^2`. Kernel-checked; **note report kills raw `R_coh≤C n'^2`; surviving target is `R_coh≤C n'^3` + fibre margin.**
- **D5** `xavg_of_BL_BP` (rational) and report `BL_BPf_implies_XAvg` (Hilbert, Mathlib, **proof pending**) → `(BL)+(BP_f) ⇒ (X_avg)` with `ε_X = C_∂/(ϖ n')`.
- **D6** `iid_first_chaos_epsilon`, `iid_p2_unbounded` → exact `ε_X=1/(n'+1)` and no uniform `p≥2` bound. Kernel-checked.
- **D7** `rp_kappa_1_16`, `rp_trial_gt_one` → RP Gaussian `κ=675/3619`; BULK trial `1472/1457>1`. Kernel-checked.
- **D8-D10** report `avgSplit_core`, `h2_split_of_F_Xavg_D`, `xavg_iff_Sq`, `tower_bp_of_dyadic_sqrt`, `dyadic_prod_tendsto_linear` → abstract Hilbert split + dyadic tower bounds. Source-complete, no forbidden tokens, **proof pending (Mathlib)**.
- **D11** report `conditional_H2_p1`, `dyadic_product_K1` → conditional Hilbert split. `OperatorCore` compiled pre-loss only; rest **proof pending**.
- **D12-D13** report `bTun_iff_Xcont_lt`, `bTun_iff_sectors_lt`, `bTun_iff_pinned`, `finite_spectral_identity`, `finite_BPrime_threshold_iff` → principal-box equivalence `(B_tun) ↔ ∃s X_cont(s)<1/8192` conditional on `PrincipalConvergence`. **Proof pending**.
- **D14** report `E_iff_twoTime`, `FVC_fullGap_sufficient` → FVC spectral criterion/sharp constants over abstract finite spectra; pre-loss compile, 27 capstone axiom prints standard.
- **D15-D17** report slot-local rational cores: report `dyadic_prod_bound`, `threshold_equiv`, `chiSq_contraction`; report `rprod_le_inv`, `geom_prod_bound`, `budget_slope_nonpos_of_K1_le_star`; report `gram_tower_margin_closure`, `opt_boundary_dominates` (imports report draft). **Slot-local, not canonical; exact scope rational algebra; consumer of D2/report only conditionally.**

DAG acyclicity and declaration presence: **17/17 nodes present** in `audit.py`; public Lean import graph acyclic with no unresolved `YM.*` imports; **axiom evidence:** D1-D7, D14-D17 logged standard; D8-D13 no persisted axiom log and `proof pending` (Mathlib); D15/D16/D17 slot-local cores carry standard-axiom logs from their own slots (independent replay in §5). Full table: `audit_report.md` §Consumer DAG.

**Erratum within report consumer (independently confirmed by report `boundary_formula_diff`):** printed boundary formula `K0 + 2K1 + 4 K1(1+a)/(1-a)` differs from exact `K(1-a) = K0 + 2K1 + 8K1/(1-a)` by `4K1`; at `a=0`, exact value is `K0+10K1`, not `K0+6K1` (prior report referee erratum). report and report prove the corrected identity in Lean rational arithmetic; use corrected value.

---

## 5. Independent kernel replay results

Using the pinned toolchain binary directly (`~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean`, version v4.37.0-rc2; `/opt/homebrew/bin/lean` is an elan shim with no default toolchain and `lake env lean` stalled under load), on copies under `the working archive` (shared `lean/` untouched):

| Target (source snapshot) | SHA-256 (first 16) | Lines | Thms/lemmas | Compile | `#print axioms` | Verdict |
|---|---|---:|---:|---|---|---|
| `lean/YM/report/SDPIGram.lean` (private; `import Init`) | `63a587f4a8d16400` | 1,146 | 63 | exit 0 (232 s, `Init` only) | 60/63 auto-parsed + 3 primed names confirmed standard in raw log (`rat_div_mul_right_comm'`, `rat_div_eq_iff_mul_right'`, `rat_div_eq_div_iff'`); **63/63** `[propext, Classical.choice, Quot.sound]` | **PASS (PROVED rational algebra)**; agrees report's independent 63/63 audit (`SDPIGramAudit.log`) |
| `the working archive` (current 591-line version) | `27d88ceb54bf081b` | 591 | 36 | exit 0 (70 s) | **36/36** `[propext, Classical.choice, Quot.sound]`; 0 bad, 0 missing | **PASS** (slot-local rational dyadic/margin/two-state SDPI core) |
| `the working archive` (current 358-line version) | `a19e193f6abf27cd` | 358 | 16 | exit 0 (74 s) | **16/16** `[propext, Classical.choice, Quot.sound]`; 0 bad, 0 missing | **PASS** (slot-local rational tower/boundary-slope core) |
| `the working archive` | `0a3687e8a4bf4ec4` | 722 | 38 | own slot log exit 0; **not independently recompiled here** (needs report draft olean chain) | own `axiom_audit.log`: 38/38 standard | **CLAIMED by slot log; static scan clean; independent replay OPEN** |
| `the working archive` | `0b7fcb1f32c77d62` | 400 | 24 | own `lean_check.log`: compile errors (9 reported) | none | **NOT VERIFIED (compile fail)** |
| `the working archive` | `7139d593cc60a414` | 1,391 | 72 | not compiled here | none | draft copy; **not canonical** |

- `checks_ref.py` pure-stdlib independent exact checks: **55 PASS / 0 FAIL** (`checks_ref.log`). Includes exact rational re-derivations: calibration `(A,C,D,Bc)=(5,1,3,2)` gives `S=14/3, β0=2/5, κ=1/15, β=3/7, α=5/14, δ²=1/98` and Gram margin `(1-α)(2-β)-δ²=1`; Gram determinant identity on extra rational blocks; `Kof` boundary exact minus printed = `4K1` (examples `K1=1/8,a=0`: exact `5/4` vs printed `3/4`, diff `1/2`; `K1=1/3,a=1/4`: `47/9` vs `35/9`, diff `4/3`; `K1=7/5,a=1/2`: `136/5` vs `108/5`, diff `28/5`); `K1*` slope `1/2` at `(n0,a)=(2,0),(5,1/3),(7,4/5)`; dyadic `J=4, r=1/8` exact `328185/262144` and bounds for `r=1/8,1/3,3/10`; RP `r=1/46, κ=675/3619, trial=1472/1457>1`; iid `n²/(n+1)=n-1+1/(n+1)` and unbounded `p=2`; Smith `C_*·(2/137)=3416/3425` and `q^2048<1/100`; text anchors for H-1/H-2/M-3/F-1, exact 3 `sorry` counts, tree divergence (98/90/8-only-public/4 proof-patched), report header fix, qed3 396 lean + Apache-2.0, bharath commit matches tree + zero forbidden tokens + 41 files/5,988 lines, Alpöge licence None + 12,591 lean.

**Note on replay scope:** report/349/350 are `import Init` only, so no Mathlib cache is needed. an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report require Mathlib oleans (absent), so their replay remains OPEN. The automated `lean_audit.py` and `audit.py` are rerunnable; `audit.py` regenerates `audit_summary.json` and `audit_report.md`; `lean_audit.py` recompiles targets (delete `work_lean/` or omit `W353_REUSE`).

---

## 6. External Lean audit, replay plan, credit ledger

Metadata snapshot (via report fetched trees/metadata, verified against report raw; full table in `audit_report.md`):

| Repo | License | Pinned state | Lean files | Toolchain | Our status |
|---|---|---|---|---:|---|---|
| `marikgoldstein/qed3-mass-gap` | Apache-2.0 | earlier working reports fetched; pushed 2026-12-22T23:23:48Z | 396 `.lean`, ~194k lines | Lean 4.35.0-rc2 (per report) | **CLAIMED** external 3D abelian-Higgs/scalar-QED3 mass gap (subsequential; not 4D pure YM); metadata/source README read, full build **not replayed** (toolchain 4.35.0-rc2 not installed; 12.4 MB repo; no Mathlib cache). Plan: install isolated toolchain in a temp dir, `lake build`, `#print axioms` principled gate, AST forbidden-token scan, statement table for `main` theorem; credit Goldstein-Guevara + reused `scottnarmstrong/balaban-lean` (Apache-2.0) |
| `bharathsrivats/fisher-lorentz-formalization` | Apache-2.0 | clone commit `43ed001196379b1a9421e77cdb03144209210a5a` (report audit copy; tree SHA matches) | statically 41 `.lean`, 5,988 lines, 472 decls, 302 theorem/lemma (README claims 664 theorems incl. aux) | leanprover/lean4:v4.33.0 | **Source-audited here:** forbidden tokens NONE; aggregate tree sha256 `a1b3a193…`; 28/41 files import Mathlib; strong-coupling Wilson area law + exponential clustering (SU(N), d≥2, `4n|β_W|<1`), **no reflection positivity/transfer gap, no continuum, no mass gap**. Full `lake build` not run (Mathlib v4.33.0 cache absent, toolchain mismatch); CI/README claim protected by axiom gate; credit Bharat G. Srivats |
| `ColinBundschu/mass-gap` | Apache-2.0 | report metadata, pushed 2026-09-26 | 289 `.lean` in tree | lakefile 404 in raw | Metadata only; in-progress, author says not publication-ready; not replayed |
| `hairer/humanise-yang-mills` | CC-BY-4.0 | repo pushed 2026-12-02; PR #339 merged Nov 13 2026 | 9,580 `.lean` in tree (includes vendored material) | lakefile 404 in raw | Metadata/PR data read; free-field satisfies public statement (`jointExistence_of_freeField`); no gap; credit |
| `scottnarmstrong/yang-mills-informalization`, `balaban-lean` | Apache-2.0 | report metadata, pushed 2026-11-17 / 2026-10-22 | 0 (informalization tree has map files only) / 3,715 `.lean` | n/a | Citation/reuse plan only; balaban-lean (reused by qed3) not replayed |
| `AIdevsmartdata/yang-mills-lean-statement` | Apache-2.0 | report raw | statement only | n/a | Statement/guard comparison only; not a proof |
| `an external public claim` `yang-mills-group/YM` | Apache-2.0 | commit `319ecd5274241200b27bb5b143a59133fd670ea6` | 9,477 Lean files | Lean 4.32.0, Mathlib `81a5d257` | Existence/Wightman-from-Wilson architecture, no uniqueness/no gap; not replayed |
| Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` | **none** | commit `3932084a` | 12,591 `.lean` | Lean 4.33.1 | **Cite only; no files copied.** Shoal #11 build ~9h54m, standard axioms, SU(2) only, subsequential, one observable, no gap |
| rStation #2/#4/#11/#20 | no explicit licence found | rstation.ai pages | `verify.py` scripts (not Lean) | n/a | Cite only; `verify.py` 44-check claim **not replayed**; AI-generated unrefereed strong-coupling/conditional claims only |
| Shoal `shoal/yang-mills-mass-gap` | public project | snapshot 2026-12-23 02:33Z, issues #8/#11 | - | - | Verification protocol + V-2/V-5 reruns; not a proof; V-8 open; credit URL + issue numbers |

**Independent static/fidelity checks (this slot):** `checks_ref.py` verifies qed3 tree has 396 `.lean` and Apache-2.0 metadata; read `the working archive` directly and confirmed `def GoalK (κ : ℝ) : Prop` (line 39), `theorem mainThmK : ∀ κ : ℝ, 0 < κ → GoalK κ` (line 55, no extra hypotheses in type; proof term calls `PaperLean.mainThmU`), plus `mainThmK_couplings`, `mainThmK_sharp`, `mainThmK_NT`; report's statement reading of `Gap` in `lean/GGAP/Goal/Gap.lean` matches the 3D scalar-QED3 scope (subsequential, deep Higgs phase, not 4D pure YM). For bharath clone: commit matches report tree SHA `43ed0011…`, LICENSE Apache-2.0, zero forbidden tokens in 41 files/5,988 lines/472 declarations; **source-fidelity note (`NUMERICAL`):** static parse finds **302 theorem/lemma declarations** (315 raw `theorem|lemma` word occurrences incl. docs), whereas README says "664 theorems at this commit, the auxiliary lemmas included"; the 664 figure is not reproduced by static count (build/section count unverified). Tree metadata cones: `ColinBundschu/mass-gap` 289 `.lean`, `hairer/humanise-yang-mills` 9,580 `.lean` (preserved upstream), `scottnarmstrong/balaban-lean` 3,715 `.lean`, `scottnarmstrong/yang-mills-informalization` map-only. report independently cloned/pinned these and reports a further static tokenizer audit (726 Lean files, zero forbidden tokens) and a running ColinBundschu local build; those are report's observations, not re-run here.

**Replay verdict:** full external Lean builds are **OPEN/queued**, not done in this slot. What was actually done here: metadata/tree verification against raw JSON; local static source scan of the bharathsrivats clone; direct statement reading of qed3 `PaperKappa.lean`; exact anchor checks in `checks_ref.py`. What was not done here: `lake build` / kernel `#print axioms` replay of qed3 (requires Lean 4.35.0-rc2 + Mathlib rev `0653561…`, no CI), bharathsrivats (needs Lean 4.33.0 + Mathlib cache; external CI CLAIMED), ColinBundschu (report build only), humanise, an external public claim (Mathlib 4.32.0), Alpöge-Sussman (cite only). Do not report queued replay as completed. No external files were copied into this slot.

---

## 7. Shoal-style verification protocol (for our Lean releases)

Adopted from Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) (credit: Shoal, URL in §6) and adapted to our pin/disk constraints:

1. **Freeze and hash:** record git commit/worktree state and SHA-256 of every `.lean` file, `lean-toolchain`, `lakefile.toml`; freeze target statement files separately from proof modules; reject changes to frozen targets during verification.
2. **Separate gates:** (a) *statement fidelity* read against WP0 (`TARGET.md` F1-F8) and intended math object; (b) *source scan* after comment/string stripping for `sorry`, `admit`, declaration `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`; (c) *kernel build* of the pinned toolchain from a clean cache; (d) *axiom audit* `#print axioms` for every theorem/lemma, each set ⊆ `{propext, Classical.choice, Quot.sound}`; (e) *consumer DAG* check that every public claim maps to an existing proved declaration with axiom evidence; (f) *second-party rerun* on a separate machine/cache for strong claims.
3. **Never equate "verify is green" with "proves the target":** `ChallengeV02` has one intentional target `sorry`; report `HasLimitBridge` and report `ExistsTheoremAData` are trivially inhabited; report `Theorem_10_18_statement` is false as stated at the unbounded endpoint. Green builds of conditional/interface modules must carry scope labels.
4. **Label discipline:** each node gets one of `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, plus `CLAIMED` for external author claims; public summaries must state the scanned tree (private vs the public repository) and whether Mathlib oleans existed at compile time.
5. **Banned-token gate + statement freeze are automatable**; this slot's `audit.py` implements stages 1(b), (d-aggregate), (e) and tree-divergence reporting, pure Python stdlib, read-only outside slot.

---

## 8. OPEN items, errata, recommendations

**OPEN (formal):**
- Build `HasSpectralGapAndSimpleZero` ↔ `ChallengeV02.HasMassGap` bridge and `HasMassGap → HasClustering`; calibrate `IsNontrivial` against free/GFF; add `su(2)`/`su(3)` instances and global compact simple group; add AF/OPE/trace-anomaly fields (v0.4).
- Restore Mathlib oleans then compile + axiom-audit an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report; persist logs; re-run earlier working reports slot-local cores after landing in canonical tree.
- Decide whether earlier working reports/earlier working reports modules (the public repository only) should be copied into private `lean/YM`; freeze one canonical public Lean tree and hash it.
- Replay external Lean: qed3-mass-gap (4.35.0-rc2), bharathsrivats (4.33.0), ColinBundschu, Cohen one-phase (4.32.0), humanise PR #339; verify rStation `verify.py` claims (cite only).
- Actual 4D SU(2) Wilson `E`, `(B_*)`, `(H2)_diag`, `BP_loc`, `R_coh≤C n'^3`, mass gap: all **OPEN**; Clay **OPEN**.

**Errata/recommendations for integrator (do not edit the public repository here):**
1. `OPEN_PROBLEMS.md` item 8 still asks raw `R_coh≤C n'^2` (dead; use `n'^3` + fibre margin `α_D`); item 19 says windows stop near 0.36 / G2-rest unproved at 0.4-0.5, contradicting `STATUS.md` conditional hybrid 0.539; `docs/FORMALIZATION.md` says source avoids `sorry` without qualifying `ChallengeV02`'s one intentional target `sorry`; `TARGET.md` line 122 stale "No Lean challenge exists yet" (agrees report E1-E4).
2. report boundary formula erratum (`4K1` difference; exact `K(1-a)=K0+2K1+8K1/(1-a)`), already proved in earlier working reports.
3. report `TransferTower.lean` currently fails to compile; do not cite as verified until fixed and replayed.
4. Distinguish `the public repository/lean/YM` (98 files) vs private `lean/YM` (90 files, stale report) in all report public summaries; report hashes/provenance.

---

## 9. Files, submission status, credits

**Files (all in `the working archive`):**
- `REPORT.md` (this referee verdict)
- `audit.py`, `audit.log`, `audit_summary.json`, `audit_report.md` - full-tree static/axiom/DAG/external audit (pure stdlib)
- `lean_audit.py`, `lean_audit_summary.json`, `lean_audit.log`, `work_lean/` - independent kernel + `#print axioms` replay
- `checks_ref.py`, `checks_ref.log`, `checks_ref.stdout` - independent exact rational/textual anchor checks (55 PASS / 0 FAIL)
- Public submission via `the release process/submit_public.py --wave report --slot report --theme existence --dest research/YANG_MILLS_LEAN_REFEREE_AUDIT.md` (private inbox only; integrator owns review/commit/push; `the public repository` never edited by this slot)

**Credits/licences:** Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5); an external public claim 2026 Yang-Mills Lean package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; also `an external public claim-YM-20261028` commit `3456e5e7`, `an external public claim-informal-20261115`); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` commit `3932084a` (no licence; cite only, no files copied); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + `scottnarmstrong/balaban-lean` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, Bharat G. Srivats); `ColinBundschu/mass-gap` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0, PR #339); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0); Cohen "One phase or many?" DOI `10.5281/zenodo.24614275` v1 CC-BY-4.0, `OtherMindset/congress-lean` commit `601d864…`; rStation AI-generated papers #2/#4/#11/#20, no explicit licence found, cite only, verify.py not replayed; Yi Yu Zenodo 25530047 (certified SU(3) plaquette bounds, not replayed); report external survey, report statement-fidelity, report external metadata, report bharathsrivats clone (read-only), earlier working reports-D prior audits; report/350/377 sibling cores (slot-local, credited in §4/§5).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
