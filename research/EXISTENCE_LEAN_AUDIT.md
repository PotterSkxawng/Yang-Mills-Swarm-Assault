# Existence-side theorem package and Lean formalization: independent rational tower core, audit protocol, and public-tree replay

**Scope and disclaimer.** This report is about formalization and verification infrastructure, not a proof of the Yang-Mills existence and mass gap problem. No 4D SU(2) Wilson estimate, continuum limit, or mass gap is proved. The Clay problem remains open. Labels: `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; external claims are `CLAIMED` unless replayed.

---

## 1. Summary

1. **New rational SDPI/transfer Lean core (`PROVED`, finite exact algebra).** A new self-contained Lean 4 file `lean/YM/W37B2/TransferTower.lean` (32 declarations, 428 lines, `import Init` only, no Mathlib) proves an exp-free dyadic tower-product bound:
   \[
   \prod_{j=1}^{k}\Bigl(1+\frac{K}{2^{j}n_0}\Bigr)\le \frac{1}{1-K/n_0}
   \qquad(0\le K<n_0,\ \forall k\ge 0),
   \]
   via the general list-product lemma `gp_bound` on nonnegative rationals with total sum `<1`, and the SDPI corollary `sdpi_tower_product_bound` with `K = K0 + 2K1 + 4 CA0 K1/m` (the `SDPI_GRAM_CLOSE.md` Proposition 3 per-step Gram constant). It compiles with the pinned Lean toolchain and its seven main declarations use only `[propext, Classical.choice, Quot.sound]`.
2. **Frozen audit of the public Lean archive.** 98 `.lean` files, 29,251 lines, 2,207 declarations; import DAG acyclic (37 roots, 161 local edges); code-level `sorry` occurs only at three documented placeholders (`YM/ChallengeV02/YMChallengeV02.lean:625`; `YM/report/Target.lean:57,75`); zero unwaived banned tokens (`sorry`, `admit`, custom `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`); 11/11 mutation controls pass; no copied external code.
3. **Public-tree compile defect found and repaired in scratch (`PROVED`).** `lean/YM/report/BlockAlgebra.lean:82` fails to compile with the pinned toolchain: `rw [h0b] at h` tries to rewrite `0` in `h : c ≤ b`. The one-token fix `rw [← h0b] at h` compiles with exit 0. The integrator should apply this fix; the public tree was not edited here.
4. **Minor packaging observation.** `lean/YM/report/AxiomAudit.lean` is a `#print axioms` script with bare `import FluxSplit` / `import PinnedCore`; it resolves only when run from `lean/YM/report` with `LEAN_PATH=.` and is a hazard if compiled as a library module.
5. **Core replay + axiom audit.** 8 core-only (`Init`/no-Mathlib) modules: 7 compile exit 0; the eighth is the report defect above. 20 sampled public declarations and all 7 new declarations report only the standard three axioms. Mathlib-dependent modules were not rebuilt here.
6. **External survey integration.** The verified external snapshot (Clay page Unsolved; KITP 3rd/4th statements; external October 2026 package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only with no unique limit and no gap; Shoal issues #8/#11; Goldstein-Guevara 3D abelian Higgs Lean, Apache-2.0) does not close any of `E`, `(H1)`, `(H2)`, `P`. All remain `OPEN`.

---

## 2. New B2 rational SDPI/transfer core (`TransferTower.lean`)

**Namespace:** `YM.W37B2`. **Imports:** `Init`. **No** `sorry`, custom `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`.

### 2.1 Proved declarations
- `gp_bound`: for `l : List Rat` with nonnegative entries and `lsum l < 1`, `gp l ≤ 1 / (1 - lsum l)` where `gp [a1,...,am] = ∏(1+ai)`. Proof by list induction via `one_div_step`: for `a,T ≥ 0`, `a + T < 1`,
  `(1+a) * (1/(1-T)) ≤ 1/(1-(a+T))`, whose numerator gap is `(1-T) - (1+a)(1-(a+T)) = a(a+T) ≥ 0`.
- `dyadicW_sum`: `lsum (dyadicW k) = 1 - 1/2^k`, with weights `1/2, 1/4, ..., 1/2^k`.
- `scaledW_sum`, `scaledW_sum_lt_one`: for `n ≠ 0`, `lsum (scaledW K n k) = (K/n)(1 - 2^{-k}) < 1` when `0 ≤ K < n`.
- `tower_product_bound`: for `K ≥ 0`, `n0 > 0`, `K < n0`, every `k`, `gp (scaledW K n0 k) ≤ 1/(1 - K/n0)`, i.e. the displayed product bound.
- `gramK`, `gramK_nonneg`, `sdpi_tower_product_bound`: with `K = K0 + 2 K1 + 4 CA0 K1 / m` and `CA0, m, K0, K1` nonnegative (`m>0`), if `K < n0` then the product of the per-step Gram constants `1 + K/(2^j n0)` is bounded uniformly by `1/(1 - K/n0)`.
- `tower_product_calibration`: `K=1, n0=2` gives `∏_{j=1}^k (1 + 1/(2^{j+1})) ≤ 2` for every `k`.

### 2.2 Agreement with the existing per-step closure and honest limits
- The per-step closure is already kernel-checked as `YM.report.Block2.conditional_gram_closure` (`lean/YM/report/SDPIGram.lean`). `research/SDPI_GRAM_CLOSE.md` §2.1 closes the dyadic tower analytically with `∏ C_{B,j} ≤ exp(2K/n0)`.
- This file gives an independent rational proof of the summability step: pure `Rat`, core `Init`, no `Real.exp`/`Real.log`; the inductive list-product lemma is a different proof route from `1+x <= exp x`.
- **Agreement:** both routes give a `k`-uniform finite product bound when the per-step bounds hold and the base scale `n0` is large relative to `K` (here explicit hypothesis `K < n0`). **Difference:** `1/(1-x)` is larger than `exp(x)` for `x∈(0,1)` (e.g. ratio `1.00857` at `x=1/8`, `1.21306` at `x=1/2`) and is unavailable for `K≥n0`, where the exp bound is still finite. This is a valid exp-free rational certificate, not an improvement of the analytic constant.
- **Open:** the three scale-asymptotic hypotheses `(α)`, `(B1)`, `(B2)` for actual SU(2) Wilson remain open. This file proves no Wilson property and implies no continuum mass-gap claim.

### 2.3 Verification
- Direct compile with pinned Lean 4.37.0-rc2: exit 0 (no errors; unused-variable warnings only).
- Isolated core replay of a scratch copy with the pinned toolchain: compile exit 0.
- `#print axioms` on `YM.W37B2.{gp_bound, dyadicW_sum, scaledW_sum, tower_product_bound, gramK_nonneg, sdpi_tower_product_bound, tower_product_calibration}`: each reports `[propext, Classical.choice, Quot.sound]`.

---

## 3. Verification protocol (Shoal-style) and public-archive audit

**Gate design (separate verdicts, no green check on empty input):**
1. **V1 source hygiene** - comment/string-aware lexer removes nested block comments, line comments, and strings; scans for `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, and declaration-level `axiom`; waivers are named per file and counts must match exactly.
2. **V2 frozen manifest** - sha256 of every `.lean` file and toolchain pin files; manifest hash recorded.
3. **V3 import DAG** - local module graph, topological order, acyclicity, roots.
4. **V4 declaration inventory** - declaration counts by kind, file-level consumers of key declarations.
5. **V5 negative controls** - mutation self-tests: catch real injections, ignore tokens in comments/strings.
6. **V6 no external code copy** - scan for external repository markers in code.
7. **V7 resolved imports** - flag unresolved non-Mathlib imports.
8. **Separate replay verdict** - core-only compile and axiom probes, with explicit statement of what was not built.

### 3.1 Audit results on the public Lean tree (`lean/`)
| Gate | Verdict | Evidence |
|---|---|---|
| V1 source hygiene | **PASS** | 0 unwaived findings; waivers used: `YM/ChallengeV02/YMChallengeV02.lean`=1 (`sorry` line 625), `YM/report/Target.lean`=2 (`sorry` lines 57, 75); waiver problems none |
| V2 frozen manifest | **PASS** | 98 files, 29,251 lines, 1,241,177 bytes; manifest sha256 `1d230f4de14211ed686052b1710972731a218ad6d8c429ebfdb10bcd527b62d1` |
| V3 import DAG | **PASS** | 0 cyclic modules; 37 roots; 161 local module edges |
| V4 declarations | **PASS** | 2,207 declarations: 843 theorem, 792 lemma, 452 def, 62 structure, 54 abbrev, 2 class, 2 inductive |
| V5 negative controls | **PASS** | 11/11: detects real `sorry`/`admit`/`axiom`/`native_decide`/`implemented_by`/`extern`/`unsafe`; ignores line comments, nested block comments, strings |
| V6 no external code copy | **PASS** | 0 external repository markers in code |
| V7 resolved imports | **FAIL (script-only)** | only `YM/report/AxiomAudit.lean` has bare `import FluxSplit` and `import PinnedCore` (see §4) |
| Mathlib build | **OPEN** | Mathlib oleans/cache absent; 98-file full build not attempted |

### 3.2 Core replay and axiom probes
| Module | Compile (pinned toolchain) | Axiom probe (selected declarations) |
|---|---|---|
| `YM/report/SDPIGram.lean` | exit 0 | `gramPSD_iff_margins`, `conditional_gram_closure`, `xavg_of_BL_BP`, `iid_p2_unbounded`, `rp_trial_gt_one` -> all standard |
| `YM/report/BlockAlgebra.lean` | **exit 1 - defect D1** | not probed |
| `YM/report/Test.lean` | exit 0 | - |
| `YM/report/FluxSplit.lean` | exit 0 | `flux_split_total`, `necessary_single_twist_bound`, `two_twists_fail` -> all standard |
| `YM/report/PinnedCore.lean` | exit 0 | `bTun_iff_pinned`, `bTun_smithDefect` -> all standard |
| `YM/report/Counterexamples.lean` | exit 0 | - (`decide`-checked raw rational certificates) |
| `YM/W36Cavalry.lean` | exit 0 | `report.Cavalry.weighted_holds_M2_fails`, `cubic_Rcoh_gives_kappa`, `pair2x2_fails_all_ge_three` -> all standard |
| `YM/report/SDPIGramUpgrades.lean` | exit 0 (requires report olean) | `conditional_H2_constants`, `gramPSD_iff_gramCB`, `sharp_eq_alpha_beta_kappa` -> all standard |
| `YM/W37B2/TransferTower.lean` (new) | exit 0 | 7 declarations -> all standard |

**Limits made explicit:** only 9 core-only modules were compiled; 89 Mathlib-dependent modules were not built here; axiom probes cover 20 sampled public declarations plus 7 new declarations, not all 2,207; this is a single-slot replay, not the independent second-party rerun required by Shoal issues #8/#11; static token scans cannot detect semantic or statement-fidelity defects.

### 3.3 Consumer DAG summary
- `YM.report.Block2.gramPSD_iff_margins` is defined at `YM/report/SDPIGram.lean:483` and used in `YM/report/SDPIGram.lean` and `YM/report/SDPIGramUpgrades.lean`.
- `YM.report.Block2.conditional_H2_constants` is defined at `YM/report/SDPIGramUpgrades.lean:205`.
- `YM.report.HasLimitBridge` is defined at `YM/report/Target.lean:29` and mentioned in 6 files; it is trivially inhabited by a trivial `TuningLimitData` (see `LEAN_FIDELITY_AUDIT.md` H-1).
- `yangMillsExistenceAndMassGap` exists only as a `sorry` placeholder at `YM/ChallengeV02/YMChallengeV02.lean:624`.
- `YM.W37B2.sdpi_tower_product_bound` is a new leaf core with no consumers yet.

---

## 4. Public-tree defects and observations (verified, not edited here)

| ID | Location | Finding | Label | Suggested action |
|---|---|---|---|---|
| D1 | `lean/YM/report/BlockAlgebra.lean:82` | `rw [h0b] at h` fails because `h : c ≤ b` has no occurrence of `0` (pinned toolchain, `import Init` only). Scratch replacement `rw [← h0b] at h` compiles exit 0. The module is part of the 98-file public tree; it is imported by nothing in the public DAG. | `COUNTEREXAMPLE` to all-files-compile; fix `PROVED` in scratch | Apply one-token fix `rw [h0b]` -> `rw [← h0b]` at line 82 in the public tree, or exclude the module with a note. |
| D2 | `lean/YM/report/AxiomAudit.lean:1-2` | Bare `import FluxSplit` / `import PinnedCore` resolve only from `YM/report` with `LEAN_PATH=.` (as in public `CAVALRY_LEAN.md`), not as top-level Lake module names. | `PROVED` static observation | Exclude audit scripts from library globs, or fix imports/document run-from-subdirectory usage. |
| D3 | `YM/report/Target.lean:57,75`; `YM/ChallengeV02/YMChallengeV02.lean:625` | Three code-level `sorry` placeholders, already known from `LEAN_FIDELITY_AUDIT.md` (§M-1) and the file header. | `PROVED` static finding | Keep waivers explicit; do not cite target declarations as proved. |

No other source-hygiene finding occurred in 98 files / 29,251 lines.

---

## 5. Statement fidelity: WP0 gate and external statements

**WP0 gate (`TARGET.md` §4 F1-F8):** F1 compact simple group; F2 Wightman/OS-strength axioms; F3 field correspondence to gauge-invariant polynomials in F and covariant derivatives; F4 asymptotic-freedom/OPE/stress content; F5 mass gap as spectral statement about H with clustering consequence; F6 non-triviality (not generalized free field); F7 quantifiers (`G`, `a→0`, infinite volume, `Δ`, uniformity); F8 provenance independent of the proving squad.

| Source | F1 G | F2 axioms | F3/F4 fields/OPE | F5 mass gap | F6 non-trivial | F7 quantifiers | F8 provenance | Clay status |
|---|---|---|---|---|---|---|---|---|
| Public Lean archive (98 files, 2,207 decls) | Partial/caveat: `report.CompactSimpleGroup` admits `U(1)`/finite groups (LEAN_FIDELITY_AUDIT M-3) | Partial: abstract semigroup/OS interfaces; `report.Target` has `sorry`; no literal unbounded H | Not encoded as Clay fields | No: abstract conditional interfaces only; `DeltaPerp` `sSup` endpoint bug H-2; `HasLimitBridge` vacuous H-1 | Abstract `Nontrivial` predicates only; trivial limit-data witnesses exist | Not tied to actual Wilson/tuning (M-2; missing `ω,hω,O` tie) | Internal archive; fidelity audit; no Clay claim in docs | Kernel-checked rational cores + conditional interfaces; not a proof (`OPEN`) |
| New `TransferTower.lean` | n/a pure `Rat` | n/a | n/a | Conditional summability of dyadic Gram constants only | n/a | Exact rational quantifiers (`∀k`, `0≤K<n0`); no Wilson input | New standalone core; standard axioms | `PROVED` rational lemma; no 4D claim |
| External October 2026 package, `yang-mills-group/YM` commit `319ecd5…` (Apache-2.0; 9,477 Lean files in submission folder) | Closed subgroup of `U(m)` with nonabelian simple real Lie algebra (`EXISTENCE_AUDIT` note) | Wightman QFT from 4D Wilson lattice | Existence path; KITP 3rd statement validates "according to standard statements" | No: README/committee state no unique infinite-volume limit and no mass gap | Not a gap claim; KITP 4th says formal theorem initially "a bit too weak" | Every simple compact matrix group; uniqueness/subsequence open | External package + KITP statements; Shoal #8 rerun | Existence only; not the Clay problem (`CLAIMED`) |
| Alpoge-Sussman `Yang--Mills-LLM-experiment` @ `3932084a` (no licence; cite only; 12,591 Lean files) | SU(2) only | OS axioms | One observable: renormalized Lagrangian density; asymptotic freedom | No | Nontriviality per README; optional Witten reconstruction | Subsequential; not all G, not unique | Shoal #11 build ~9h54m, standard axioms (cited); authors say not satisfactorily vetted | Existence only, SU(2), subsequential; not Clay (`CLAIMED`; no files copied) |
| Goldstein-Guevara QED3 `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, ~194,300 lines; Hexagon 2611.00321v2 / 2611.00369v2 CC-BY-4.0) | Not Yang-Mills: 3D abelian Higgs on Villain lattice | Subsequential infinite-volume and continuum limits; reflection positive | Curvature correlators; positive truncated 4-point; not shown to be standard scalar QED3 | Yes in window: Hardy gap for fixed classical mass ratio, deep-Higgs small coupling | Non-free: positive truncated 4-point at four times plus fourth cumulant | Subsequential; not unique, no rotation invariance, no gap size | README claims no hypotheses, no `sorry`, standard axioms; not replayed here; reuses 28 `balaban-lean` files (Apache-2.0) | Adjacent model only (`CLAIMED`; not 4D pure YM) |
| bharathsrivats `fisher-lorentz-formalization` (Apache-2.0) | SU(N), d≥2 | Strong-coupling lattice | Wilson area law + exponential clustering at `4n|β_W|<1` | No mass gap | n/a | Strong-coupling window only | README claims 664 theorems, zero sorry, axiom gate; prototype not Clay | Strong-coupling template only (`CLAIMED`) |
| hairer `humanise-yang-mills` PR #339 (CC-BY-4.0) | n/a | Proves `JointExistence` from a scalar generalized free field | Free field | n/a | Free-field control: public statement alone is not YM-specific | Statement-fidelity warning | Merged 2026-11-13; PR JSON fetched in external survey | Negative control for WP0 F6; not a proof |
| AIdevsmartdata `ClayYM` v1.1.0 (Apache-2.0) | Candidate statement with guards | Candidate | Candidate | Candidate | Guards: spectral ladder, hidden vacuum, hidden slow mode | 32 mutation tests | Definitions only, not a proof | Statement-fidelity comparator |

**Ladder summary:** kernel-checked rational block certificates are valid finite algebra; abstract conditional interfaces are conditionally valid but not faithful to actual Wilson without the fixes in `LEAN_FIDELITY_AUDIT.md` (H-1, H-2, M-1, M-2, M-3, L-1, L-2, L-3); no official Clay target or 4D SU(2) Wilson estimate is proved by any artifact audited here.

---

## 6. External Lean replay plan and credit ledger

No external repository was cloned, downloaded, or built for this report; no unlicensed files were copied. The external replay items below remain `OPEN` for a slot with network and Mathlib cache.

| Target | Licence / credit | Planned replay | Expected outcome / limitation |
|---|---|---|---|
| `marikgoldstein/qed3-mass-gap` (Lean 4.35.0-rc2, 396 files) + bundled `lean/Balaban/` (28 files, Scott Armstrong `balaban-lean`) | Apache-2.0; companions CC-BY-4.0 | `git clone --depth 1`; from `lean/`: `lake exe cache get && lake build`; run hygiene scan and `#print axioms RK.mainThmK` | Independent 3D abelian Higgs gap Lean replay; not 4D Yang-Mills |
| `bharathsrivats/fisher-lorentz-formalization` | Apache-2.0 | clone; check CI/build; build; verify strong-coupling area-law statement | Strong-coupling area-law template; not weak-coupling gap |
| `ColinBundschu/mass-gap` (Zenodo 22018060) | Apache-2.0 | clone; inspect custom DSL/AxiomCheck; attempt core build | In-progress finite-truncation spectral Lean; uniform gap incomplete |
| `hairer/humanise-yang-mills` PR #339 + `scottnarmstrong/yang-mills-informalization` | CC-BY-4.0; Apache-2.0 | checkout PR merge; inspect free-field `JointExistence` theorem and map (8 parts/32 units/989 statements) | Free-field control and statement-fidelity comparison |
| `AIdevsmartdata/yang-mills-lean-statement` v1.1.0 | Apache-2.0 | clone; build; compare `ClayYM` guards with WP0 F1-F8 | Statement comparator; definitions only |
| External October 2026 package `yang-mills-group/YM` @ `319ecd5…` | Apache-2.0 | isolated Linux rerun with separate challenge/build/replay verdicts (Shoal #8/#11) | Existence architecture only; no gap or uniqueness |
| Alpoge-Sussman `Yang--Mills-LLM-experiment` @ `3932084a` | No licence - **cite only, do not clone or copy files** | Rely on Shoal #11 (12,589 modules, ~9h54m, standard axioms, SU(2), subsequential, one observable) | Statement-table comparison only |

**Replay gate checklist:** pin commit and toolchain; freeze statement/challenge hashes; scan banned tokens; keep statement-fidelity, build, axiom, and replay verdicts separate; record commands, environment, runtime, memory; include a negative control; require an independent second-party rerun; never report green verification when nothing was checked.

**Credit and licence lines.**
- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2 isolated rerun) and #11 (V-5 12,589-module build, standard axioms, SU(2), subsequential, one observable, no gap); snapshot 2026-12-23 02:33Z.
- October 2026 package, `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission` (Apache-2.0); related `an external public claim-YM-20261028` at `3456e5e`. Existence only; no unique limit, no gap.
- L. Alpoge and E. Sussman, `Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (commit `3932084a`; no licence file; cite only, no files copied).
- M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0), `paper/mass_gap_abelian_higgs_3d.pdf`; Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); S. Armstrong, `scottnarmstrong/balaban-lean` (Apache-2.0, 28 bundled files). 3D abelian Higgs only.
- B. G. Srivats, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); C. Bundschu, `ColinBundschu/mass-gap` (Apache-2.0; Zenodo 22018060); M. Hairer et al., `hairer/humanise-yang-mills` (CC-BY-4.0), PR #339; S. Armstrong, `scottnarmstrong/yang-mills-informalization` (Apache-2.0, pin `3456e5e`); AIdevsmartdata, `yang-mills-lean-statement` (Apache-2.0, v1.1.0); A. R. Cohen, "One phase or many?" (cite only).
- KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25); Clay Mathematics Institute Yang-Mills page (Unsolved); Yi Yu Zenodo 25530047 (no licence, cite only); rStation papers (AI-generated, no explicit licence, cite only); T. Grover arXiv:2611.07400 and the September 2026 Haldane gap paper (purity lineage context); Piazza-Shen arXiv:2610.35286, Shen arXiv:2611.39042, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849 (context only).

**External counts checked in the survey snapshot.** Saved raw repository-tree records: QED3 396 `.lean` blobs (11,392,046 bytes); Alpoge-Sussman 12,591 `.lean` blobs; October package whole tree 9,564 `.lean` blobs (the 9,477 figure is the submission-folder subset). Both scopes are consistent with the external survey.

---

## 7. Open items

1. `OPEN`: actual 4D SU(2) Wilson `(H2)`, `E`, and mass gap - untouched; `TransferTower.lean` only reorganizes the conditional summability step.
2. `OPEN`: the report/BlockAlgebra.lean:82 defect remains in the public tree until fixed (`rw [← h0b]`); the report/AxiomAudit.lean bare-import packaging hazard remains unless excluded or fixed.
3. `OPEN`: full 98-file Mathlib build replay was not run; only 9 core-only modules were replayed.
4. `OPEN`: axiom audit covers 20 sampled public declarations plus 7 new ones, not all 2,207.
5. `OPEN`: independent second-party rerun of the core replay has not occurred.
6. `OPEN`: external Lean replay (QED3, bharathsrivats, ColinBundschu, humanise, AIdevsmartdata) not executed; plan in §6.
7. `OPEN`: prior statement-fidelity defects H-1, H-2, M-1, M-2, M-3 from `LEAN_FIDELITY_AUDIT.md` remain unfixed in the public Lean tree as far as this audit inspected; any citation must carry those caveats.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
