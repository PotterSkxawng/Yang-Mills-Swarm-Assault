# Hypothesis-minimality audit of the rational SDPI/transfer Lean core and WP0 statement-fidelity matrix

**Slot:** report · **Opening 39** · **Role:** B3 Breach-Constructive/Adversarial
**Status:** complete; 73 PASS / 0 FAIL (`logs/checks.log`); Lean extension compiles exit 0 with standard axioms; public submission prepared via `the release process/submit_public.py`.

**Scope / labelling:** This slot builds on report verified external survey (`[internal archive]`), report Lean statement-fidelity/axiom audit, `research/SHOAL_YM_AUDIT.md`, `research/report.md`, `TARGET.md` WP0 checklist, and canonical `lean/YM/report/SDPIGram.lean` + `lean/YM/ChallengeV02/YMChallengeV02.lean`. All claims below are `PROVED` (exact finite or Lean-kernel-checked), `PROVED-CONDITIONAL`, `NUMERICAL`/model-level, `COUNTEREXAMPLE`, or `OPEN` as labelled. Nothing here proves 4D SU(2) Wilson existence or a mass gap.

## 0. Headline results

1. **PROVED (machine-checked, Lean 4 core, standard axioms only):** 13 hypotheses of the rational SDPI Gram-closure theorem `conditional_gram_closure` reduce to **9 necessary hypotheses**. Four hypotheses are redundant: `hK1n` (implied by `hK0` + `hKn`), `hBc` (removable by sign split; new proof), `hCA0` and `hK1` (forced by remaining hypotheses; new proof). The resulting `conditional_gram_closure_min` compiles exit 0 with axioms exactly `[propext, Classical.choice, Quot.sound]`. `PROVED`.
2. **PROVED (machine-checked):** Lean's `unusedVariables` linter flags 8 hypotheses in `report/SDPIGram.lean` that are never referenced by proof terms (`rat_alpha_diff` `hA`; `beta_nonneg` `hD`; `contraction_single` `hm0`; `m2_leakage_bound_basic` `hW0`; `m2_leakage_bound_refined` `hρ`,`hW0`; `m2_conditional_coherence` `hR`; `xavg_of_BL_BP` `hnorm`). Deleting all 8 and recompiling yields 7 new weakened theorems with standard axioms only (`rat_alpha_diff'`, `beta_nonneg'`, `contraction_single'`, `m2_leakage_bound_basic'`, `m2_leakage_bound_refined'`, `m2_conditional_coherence'`, `xavg_of_BL_BP'`). `PROVED`.
3. **COUNTEREXAMPLE (exact rational witnesses, pure-stdlib Fraction):** each of the 9 remaining hypotheses of `conditional_gram_closure_min` is load-bearing: dropping any one allows an exact rational block/parameter assignment satisfying all remaining hypotheses and falsifying the Gram conclusion. Thus the 9-hypothesis form is minimal (within the rational scalar theorem). `COUNTEREXAMPLE` / `PROVED` (exact arithmetic).
4. **Statement-fidelity audit of `ChallengeV02` vs WP0 checklist:** Mathlib v4.37.0-rc2 `LieAlgebra.IsSimple` includes `non_abelian : ¬IsLieAbelian L` (source-checked), so `CompactSimpleGaugeAlgebra` excludes U(1)/abelian 1-D algebras; `HasMassGap` excludes the vacuum-only spectrum `{0}` via the `BddAbove` clause (toy-spectrum check). Remaining gaps: final target is `sorry`; AF/OPE/trace-anomaly content missing by the file's own comment; `EuclideanData`/`OSAxioms` are defined but `YangMillsTarget` never consumes them (Euclidean-OS and Wightman sides disconnected); `CompactSimpleGaugeAlgebra` has no concrete witness instance in the file (non-vacuity guard OPEN). Details in §3.
5. **Consumer DAG + verification protocol:** machine-readable 20-node consumer DAG (`consumer_dag.json`) with pure-stdlib acyclicity/closure checker; Shoal-style release gate (`checks.py`) for source hashes, banned tokens, compile log, axiom audit, counterexample witnesses, and public-claim gating. External claims are mapped to unmet obligations; **no external claim discharges mass gap / uniqueness / all-G existence**. `PROVED` graph checks; external claims `CLAIMED`.

## 1. Deliverables and reproduction

Files in `[internal archive]`:
- `REPORT.md` (this report)
- `weakened_append.lean` - appended extension to canonical `report/SDPIGram.lean`; contains 9 new/strengthened theorems + `#print axioms` lines
- `work/W32DWeakened.lean` - generated concatenation (canonical source + appendix), 1,390 lines
- `compile_lean.py` - rebuilds `work/W32DWeakened.lean` and invokes `lake env lean` from `lean/`, saving `logs/weakening_compile.log`
- `checks.py` - pure-stdlib exact audit (static Lean scan, axioms, Fraction shadow model, counterexample witnesses, WP0/toy-spectrum checks, consumer DAG check, protocol gate)
- `consumer_dag.json` - consumer/dependency DAG for existence-side package
- `necessity.py`, `explore.py` - exploratory exact rational search used to find witnesses (kept for reproducibility)
- `logs/` - compile, axiom, checks logs
- `external_lean_ledger.json` / `STATEMENT_FIDELITY.md` - external Lean replay feasibility and credit/licence ledger, WP0 matrix (see §4-§5)

## 2. Rational SDPI/transfer core: hypothesis-minimality result

### 2.1 Object and theorem
Canonical source: `lean/YM/report/SDPIGram.lean` (SHA-256 recorded by `checks.py`), core `Init` only, 81 declarations, 63 theorems; prior report audit found all 63 theorems standard-axiom. The Gram closure theorem lives in namespace `YM.report.Block2`:
`conditional_gram_closure` takes 13 hypotheses (`hD`, `hS`, `hBc`, `hCA0`, `hm`, `hK0`, `hK1`, `hn`, `hK1n`, `hKn`, `hα`, `hβ0`, `hκ`) and concludes `B.gramPSD Bc CA0 (1 + (K0 + 2*K1 + 4*CA0*K1/m)/n)`.

### 2.2 Machine-checked weakening (PROVED)
- `hK1n : 2*K1 ≤ n` is implied by `hK0 : 0 ≤ K0`, `hK1 : 0 ≤ K1`, `hKn : K0 + 2*K1 ≤ n`.
- `hBc : 0 ≤ Bc` is removable: if `Bc < 0`, then `CB > 0`, `B.A - Bc/CB > B.A > 0`, `B.D - 1/CA0 ≥ 0`, and `C² ≤ A(D - 1/CA0)` follows from `alpha ≤ CA0 - m < CA0`; positive-semidefiniteness then follows by `psd2_iff` without a margin split.
- `hCA0 : 0 < CA0` is forced by `B.alpha > 0`, `hm : 0 < m`, and `B.alpha ≤ CA0 - m`.
- `hK1 : 0 ≤ K1` is forced by `B.kappa ≥ 0`, `hn : 0 < n`, and `B.kappa ≤ K1/n` (otherwise `K1 < 0` gives `K1/n < 0 ≤ B.kappa`, contradiction).

These four deletions are formalized in `conditional_gram_closure'` (drops `hK1n`,`hBc`) and `conditional_gram_closure_min` (drops all four). Both compile in `work/W32DWeakened.lean` exit 0; `#print axioms` outputs `[propext, Classical.choice, Quot.sound]` for both (no `sorryAx`, no `Lean.ofReduceBool`). `PROVED`.

### 2.3 Exact rational necessity witnesses (COUNTEREXAMPLE)
All 9 remaining hypotheses of `conditional_gram_closure_min` are load-bearing; dropping any one admits an explicit rational counterexample (verified with `fractions.Fraction`; table produced by `checks.py`). Summary of witnesses (each tuple `(A,C,D; Bc; CA0,m,K0,K1,n)` satisfies every hypothesis except the named dropped one, and falsifies `gramPSD`):
- drop `hD`: `A=1,C=0,D=-1; Bc=0; CA0=1,m=1,K0=0,K1=0,n=1` → `MD = -1 - 1 < 0`.
- drop `hS`: `A=-1,C=0,D=1; Bc=0; CA0=3,m=1,K0=0,K1=0,n=1` → `A - Bc/CB = -1 < 0`.
- drop `hm`: `A=2,C=1,D=1; Bc=-6; CA0=4,m=-1,K0=0,K1=1,n=2` → `CB=-6`, `1 ≤ (1)(3/4)` false.
- drop `hK0`: `A=1,C=0,D=1; Bc=-2; CA0=2,m=1,K0=-2,K1=0,n=1` → `CB=-1`, `MA=-1<0`.
- drop `hn`: `A=1,C=19/20,D=1; Bc=1; ..., m=1000, K0=0,K1=-1,n=-1, CA0=alpha+m` → `CB=3+4*CA0/m`, `C² > MA*MD`.
- drop `hKn`: same block with `K0=0,K1=1,n=1` → same `CB`, `C² > MA*MD`.
- drop `hα`: `A=1,C=0,D=1/2; Bc=0; CA0=1,m=1,K0=0,K1=0,n=1` → `MD=-1/2<0`.
- drop `hβ0`: `A=1,C=0,D=1; Bc=2; CA0=3,m=1,K0=0,K1=0,n=1` → `MA=-1<0`.
- drop `hκ`: `A=2,C=1,D=1; Bc=2; CA0=4,m=1,K0=0,K1=0,n=1` → `MA=0`, `C²=1 > 0`.
Exact values and checks appear in `logs/checks.log` and `RESULTS` table in §6.

### 2.4 Unused-hypothesis deletions in other report theorems (PROVED)
Lean linter output on canonical `report/SDPIGram.lean` (before our appendix) reports 8 unused hypothesis binders; the appendix proves weakened restatements without them:
| canonical theorem | deleted unused hypothesis(es) | new theorem |
|---|---|---|
| `rat_alpha_diff` | `hA : A ≠ 0` | `rat_alpha_diff'` |
| `beta_nonneg` | `hD : 0 < B.D` | `beta_nonneg'` |
| `contraction_single` | `hm0 : 0 ≤ m` | `contraction_single'` |
| `m2_leakage_bound_basic` | `hW0 : 0 ≤ sumWx` | `m2_leakage_bound_basic'` |
| `m2_leakage_bound_refined` | `hρ : 0 ≤ rho2`, `hW0 : 0 ≤ sumWx` | `m2_leakage_bound_refined'` |
| `m2_conditional_coherence` | `hR : 0 ≤ Rcoh` | `m2_conditional_coherence'` |
| `xavg_of_BL_BP` | `hnorm : 0 ≤ normSq` | `xavg_of_BL_BP'` |

Caveat: linter-unused means the proof term never references the binder; the statements-without-hypothesis are also independently re-proved in the extension and kernel-checked. We did not prove minimality for these 7 (only for `conditional_gram_closure_min`).

## 3. Statement fidelity vs WP0 checklist (`ChallengeV02`, Mathlib v4.37.0-rc2)

| WP0 item | `ChallengeV02` status | Evidence / gap |
|---|---|---|
| 1. compact simple gauge group matches Lie theory | **PROVED partial** | `CompactSimpleGaugeAlgebra` = finite-dim + `LieAlgebra.IsSimple` + positive-definite ad-invariant symmetric form. Mathlib source `Mathlib/Algebra/Lie/Semisimple/Defs.lean:88-92` defines `IsSimple` with `non_abelian : ¬IsLieAbelian L`, excluding 1-D abelian/U(1). No concrete instance/witness of the class in the challenge (non-vacuity guard `OPEN`). |
| 2. axioms as strong as Wightman/OS | **PROVED partial** | Wightman structures explicitly encoded (Hilbert, Poincare rep, self-adjoint H/P, vacuum uniqueness, tempered fields, locality, covariance, cyclicity). `EuclideanData`/`OSAxioms` are defined but **never referenced** by `YangMillsTarget`; no OS reconstruction theorem/interface linking them to `WightmanTheory`. `OPEN`. |
| 3. field correspondence to gauge-invariant local polynomials | **PROVED partial** | `YMFieldContent` syntactically models invariant tensors × curvature jets with `labels_generated`, `realize_real`, `dimension_le`; quotient by Lie identities/EOM/renormalization mixing omitted (file comment). `OPEN` on physical quotient. |
| 4. short-distance AF / OPE / stress tensor | **OPEN** | Only `StressTensorData` (symmetry, Hermiticity, smeared `WardIdentity`, nonzero) encoded; file comment states AF, trace anomaly, OPE singularities not yet formalized. |
| 5. mass gap spectral statement + clustering | **PROVED partial** | `HasMassGap` literal resolvent-spectrum condition plus `BddAbove` admissible-gap clause; toy-spectrum check confirms vacuum-only `{0}` fails and `{0}∪{1}` passes; clustering consequence not derived in file. |
| 6. non-triviality (not generalized free field) | **PROVED partial** | `IsNontrivial` requires a centered real label with nonzero connected 4-point; Wick factorization of generalized free/free fields gives connected4=0; 1-D vacuum model cannot satisfy it because centered scalar field is zero. Formal Wick theorem not in file. |
| 7. quantifier discipline (G, a→0, volume, Δ) | **OPEN** | Universal `∀ 𝔤 [CompactSimpleGaugeAlgebra 𝔤]` present; no lattice spacing/infinite-volume quantifiers in `YangMillsTarget` (continuum object axiomatized directly). |
| 8. provenance / independent fidelity check | **OPEN partial** | Mathlib definitions sourced; `ChallengeV02` is draft (`DRAFT, NOT FROZEN`) with exactly 1 `sorry` at final target; report finding F1-type vacuity of `report` does not apply here because `IsNontrivial`/`StressTensorData` are non-vacuous constraints on the target (though no concrete model witness is proved). |

Toy-spectrum guard checks (model-level, exact rational Python): spectra `{0}` → `HasMassGap=false` (admissible-gap set all positive, unbounded); `{0,1}` → true; `{1/n:n≥1}` → false (no positive Δ); empty → false; `{0}∪[1,∞)` → true. `PROVED` for the model semantics of the definition; not a Lean proof of independence.

## 4. External Lean replay feasibility and credit/licence ledger

report's verified external survey is integrated; no raw external repository files were copied or downloaded in this slot.
- **Goldstein-Guevara `marikgoldstein/qed3-mass-gap`** (Apache-2.0; paper + Hexagon companions 2611.00321v2, 2611.00369v2 CC-BY-4.0): 3D abelian Higgs / scalar QED3, 396 Lean files ≈194,300 lines, no sorry, standard axioms, no hypotheses; **not 4D pure YM**. Full replay is not feasible here: requires Lean 4.35.0-rc2 + full dependency build (not locally provisioned; local workspace is Lean 4.37.0-rc2 with Mathlib oleans missing/190 MB `.lake`); report recorded metadata/README only. Status: `CLAIMED` external result; replay `OPEN` (deferred to report infra with licence retained). Reusable protocol: OS→Hamiltonian gap + truncated 4-point non-free test + `balaban-lean` reuse (S. Armstrong, Apache-2.0).
- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0): Lean 4 strong-coupling Wilson area law + exponential clustering, SU(N), d≥2, `4n|β_W|<1`, 664 theorems, zero sorry; explicitly not Clay. Not replayed locally; no weak-coupling input. `CLAIMED` external template.
- **ColinBundschu/mass-gap** (Apache-2.0): finite truncation/representation-theory Lean, empty axioms; uniform lattice gap/continuum incomplete. Not replayed; `CLAIMED`.
- **scottnarmstrong/yang-mills-informalization** (Apache-2.0) + **hairer/humanise-yang-mills** (CC-BY-4.0, PR #339): existence map; free-field control proves `YangMills.JointExistence` from scalar generalized free field under public statement (shows statement alone not YM-specific); PR #339 is a non-adequacy control, not a defect in upstream Lean. Integrated as consumer-DAG control node; `PROVED` external control per report/Shoal, not replayed here.
- **OpenAI October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission`, Apache-2.0: 9,477 Lean files; committee validates existence per standard statements, **no unique infinite-volume limit, no mass gap**; cite pin + Shoal issue #8. **Shoal** `shoal/yang-mills-mass-gap`, issues #8 (V-2 isolated rerun + second party) and #11 (V-5 Alpoge-Sussman full build 12,589 modules ~9h54m, standard axioms, SU(2), one observable, subsequential, no gap): protocol credit + statement comparison only.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file): **cite only, no file copying**.
- **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0): `ClayYM` statement guards (spectral ladder, hidden vacuum, hidden slow mode) as comparator; `CLAIMED` external, no proof.
- **rStation** (20 AI-generated preprints, no explicit licence; cite only): strong-coupling LSI/purity claims, not replayed, no 4D weak-coupling input.
- **Yi Yu Zenodo 25530047** (no licence; cite only): exact rational certificate + two checkers packaging model; not YM gap input.
- **arhancanli/yang-mills-mass-gap** (no licence; cite only), **da Silva Jr** Zenodo 25508176 (MIT), **SYLforge**, **Maloney** Zenodo 24628312 (CC-BY-4.0), **Rémondière** Zenodo 24287758 (CC-BY-4.0), **George** Zenodo 23227070 (CC-BY-4.0), **Agience/entroptics-mass-gap** (Apache-2.0/CC-BY-4.0): conditional reductions / lineages only; all have open inputs; none proves 4D YM gap.

Full credit lines and URLs in `external_lean_ledger.json` and §7.

## 5. Consumer DAG and Shoal-style verification protocol

`consumer_dag.json` formalizes the existence-side consumer chain: obligations (`G_ALL`, `WIGHTMAN_OS`, `FIELD_CONTENT`, `AF_OPE_ST`, `NONTRIVIAL`, `MASS_GAP`, `UNIQUE_VACUUM`, `EXISTENCE`, `LATTICE_WILSON`), internal proved assets (`W32D_SDPI` → `W37_WEAKENED` → `LEAN_AXIOM_AUDIT`), and external claims (`OPENAI_OCT_EXISTENCE`, `ALPOGE_SUBSEQ_EXISTENCE`, `HUMANISE_FREE_FIELD_CONTROL`, `CHALLENGE_V02`, `SELFREVIEW_*`). Edges are dependency prerequisite → consumer. `checks.py` verifies:
- DAG is acyclic, topological order exists, all node/edge references valid;
- no node with status `PROVED` claims `MASS_GAP` for 4D SU(2) Wilson;
- each external consumer's unmet prerequisites explicitly include the obligations it does not discharge (OpenAI: `MASS_GAP`, `UNIQUE_VACUUM`; Alpoge-Sussman: `MASS_GAP`, `UNIQUE_VACUUM`, `G_ALL`, plus one-observable/subsequence restrictions; humanise free-field control: satisfies public `JointExistence` statement while failing `NONTRIVIAL`, proving the adequacy gap; ChallengeV02: `AF_OPE_ST`, `WIGHTMAN_OS` reconstruction, `G_ALL` instance witness, `MASS_GAP` proof with `sorry`);
- final report gate forbids overclaiming: any "4D Wilson gap proved" token fails.

Verification protocol (Shoal-style checklist adopted): pin source commit/SHA-256; freeze challenge/target files; reject code-level `sorry`, `axiom`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`; compile with exact toolchain and record log; `#print axioms` must be subset of `{propext, Classical.choice, Quot.sound}`; keep `challenge`/`build`/`replay` separation; second-party replay required for public "verified" claim; independent statement-fidelity checklist separate from kernel pass. Our own gate runs on report + extension: source hash pinned, compile exit 0, 9 new theorems standard axioms, original source still has 1 draft `sorry` in ChallengeV02 and known report `Target` 2 `sorry`s (outside scope); extension introduces zero `sorry`/axioms.

## 6. Exact tables

### 6.1 Lean axiom audit (from `logs/weakening_compile.log`)
All 9 appended theorems print `depends on axioms: [propext, Classical.choice, Quot.sound]`; no `sorryAx`, no `Lean.ofReduceBool`. See log.

### 6.2 Counterexample witnesses for minimality
Generated and verified by `checks.py` (`73 PASS / 0 FAIL`, `logs/checks.log`). For each row the tuple `(A,C,D; Bc; CA0,m,K0,K1,n)` satisfies all eight other hypotheses of `conditional_gram_closure_min` exactly and makes `gramPSD` false:
| drop | A | C | D | Bc | CA0 | m | K0 | K1 | n |
|---|---|---|---|---|---|---|---|---|---|
| `hD` | 1 | 0 | -1 | 0 | 1 | 1 | 0 | 0 | 1 |
| `hS` | -1 | 0 | 1 | 0 | 3 | 1 | 0 | 0 | 1 |
| `hm` | 2 | 1 | 1 | -6 | 4 | -1 | 0 | 1 | 2 |
| `hK0` | 1 | 0 | 1 | -2 | 2 | 1 | -2 | 0 | 1 |
| `hn` | 1 | 19/20 | 1 | 1 | 400/39+1000 | 1000 | 0 | -1 | -1 |
| `hKn` | 1 | 19/20 | 1 | 1 | 400/39+1000 | 1000 | 0 | 1 | 1 |
| `hα` | 1 | 0 | 1/2 | 0 | 1 | 1 | 0 | 0 | 1 |
| `hβ0` | 1 | 0 | 1 | 2 | 3 | 1 | 0 | 0 | 1 |
| `hκ` | 2 | 1 | 1 | 2 | 4 | 1 | 0 | 0 | 1 |

### 6.3 Reproduce
```sh
cd [internal archive]
python3 compile_lean.py   # exit 0; writes logs/weakening_compile.log
python3 checks.py         # 73 PASS / 0 FAIL; writes logs/checks.log
```
Frozen canonical report SHA-256 and weakened-file SHA-256 are logged as `INFO` lines in `logs/checks.log`. Our shadow rational mirror additionally agrees on 1,856 grid cases for `gramPSD_iff_margins` and 244 random sat instances of `conditional_gram_closure` (plus boundary/concrete calibration identities).

## 7. Credits and required attribution

- Shoal, `shoal/yang-mills-mass-gap`, https://shoal.club/shoal/yang-mills-mass-gap, issues #8 (V-2) and #11 (V-5) - verification protocol and statement comparison only.
- OpenAI, 2026 Yang-Mills Lean construction package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, `submissions/openai-20261028/submission` (Apache-2.0).
- L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`, https://github.com/ethanwsussman/Yang--Mills-LLM-experiment (cite only; no licence; do not copy files).
- M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap`, `paper/mass_gap_abelian_higgs_3d.pdf`, Hexagon `2611.00321v2`, `2611.00369v2` (Apache-2.0 / CC-BY-4.0); S. Armstrong, `scottnarmstrong/balaban-lean` and `scottnarmstrong/yang-mills-informalization` (Apache-2.0); M. Hairer et al., `hairer/humanise-yang-mills` (CC-BY-4.0), PR #339 free-field control.
- B. G. Srivats, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); C. Bundschu, `ColinBundschu/mass-gap` (Apache-2.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0).
- KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); Clay Mathematics Institute official problem statement (Jaffe-Witten).
- rStation AI-generated preprints (no explicit licence; cite only); Yi Yu Zenodo 25530047 (cite only); arhancanli/yang-mills-mass-gap (cite only); da Silva Jr Zenodo 25508176 (MIT); SYLforge; Maloney Zenodo 24628312 (CC-BY-4.0); Rémondière Zenodo 24287758 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Agience/entroptics-mass-gap (Apache-2.0 / CC-BY-4.0); A. Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Grover arXiv:2611.07400; OpenAI Haldane gap preprint (Sept 24, 2026).
- Internal: report external survey, report statement/axiom audit, report/291/294/320, `research/SHOAL_YM_AUDIT.md`, `TARGET.md` WP0 gate.

## 8. Status ledger / OPEN items

- **PROVED:** 9 new/strengthened Lean theorems in `work/W32DWeakened.lean` standard axioms (including `conditional_gram_closure_min` dropping 4 redundant hypotheses); 8 unused-hypothesis deletions; exact rational minimality witnesses for all 9 remaining hypotheses; Mathlib `LieAlgebra.IsSimple` non-abelian source check; toy-spectrum check of `HasMassGap` predicate semantics; consumer DAG acyclicity/closure checks.
- **OPEN:** external Lean replay of Goldstein-Guevara qed3 (needs Lean 4.35.0-rc2 build), bharathsrivats area-law, ColinBundschu; `ChallengeV02` missing OS-Wightman bridge, AF/OPE/stress tensor short-distance formalization, concrete `CompactSimpleGaugeAlgebra` witness; full minimality of the 7 other weakened report theorems; all actual 4D SU(2) Wilson `E`, `(H2)`, `P`, mass gap remain OPEN; no external estimate changes them.
- **Blockers:** Mathlib oleans absent locally (cannot rebuild `ChallengeV02` or Mathlib-dependent modules); no licensed external repo download attempted; server restarts interrupted some shell runs (work persisted).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
