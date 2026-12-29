# 4Y-M finite-tori Lean library at merged PR #385: proved-conditional verdict, consumer theorem cards, and errata

## Summary card

- **Claims and labels:**
  1. **PROVED (source-level consumer cards and errata).** At `anaxia-research/4Y-M` HEAD `3c9668e2b7a743976b38163b7157b1806f4549d8` (MIT; PR #385 merged; Lean toolchain v4.33.0, Mathlib v4.33.0), the library is **PROVED-CONDITIONAL**: its headline reductions are abstract Lean theorems over arbitrary functions (`YangMills/StarCert.lean:109-113` `certificate_of_star`; `:118-129` `certificate_third` with `hE3 : X ≤ ψ` and `hstar : ψ ≤ starBound`; `YangMills/OneBox.lean:47-53` `onebox_bound`; `:59-65` `onebox_gap` with `hcont, hC, hne, hE, hlow`), and are nowhere instantiated for the actual 4D SU(2) Wilson pressure. The only unconditional Lean content is finite, algebraic, or exact arithmetic.
  2. **PROVED (kill test applied).** No `sorry`, `admit`, new `axiom`, `native_decide`, or `implemented_by` token occurs in comment- and string-stripped Lean source across 106 files. `axioms.txt` line 1 reports **3,036** environment-audited theorem constants, all within `{propext, Classical.choice, Quot.sound}`; the **693** explicit `#print axioms` lines equal the **693** `axioms.txt` entries: 629 `[propext, Classical.choice, Quot.sound]` + 41 `[propext]` + 7 `[propext, Quot.sound]` + 16 axiom-free (629 + 41 + 7 + 16 = 693; nonstandard = 0). The kill test nevertheless triggers on any unconditional claim: `hE3`, `hstar`, `hC`, `hne`, `hE` are unmet for Wilson pressure, and README lines 91, 128, 131, 137 state that the first strip beyond beta_W = 0.3626 is not proved, 0.37 is not reached, the global bound is not proved, and closure beyond 0.3626 is Conjecture R.3.
  3. **PROVED (exact rational arithmetic, independently replayed).** `starBound(1/3, 1012, 575769/500000) = 3855517133398885537833564700672 / (15003 * (575769/500000)^504) = 3.354705859e-5 <= 1/28684 = 3.486264119e-5`; `starBound(7/20, 2860, 1057293/1000000) = 1576096491333154058138101621598208000 / (1325689 * (1057293/1000000)^1428) = 3.343270445e-5 <= 1/28684`; `x* = log(2/(1+e^(-1/14341))) = 3.486446438407078e-5` lies in `(1/28684, 1/8192)`; `0.3626 * 3*pi^2/11 = 0.976014 < 0.98 < 0.86 + ln 2`.
  4. **PROVED (reconciled errata).** Pin supersession from `6cc48089` to `3c9668e2` (README plus 8/-6 and closure-map image only; zero Lean file changes); README self-reported statistics are stale (100 / 1,591 / about 20,200 / 2,749 versus measured 104 modules under `YangMills/` / 1,744 / 23,086 / 3,036); the v5 title and DOI framing need care; two `StarCert` certificates exist and the README line 56 "box certificate" row is an arithmetic tail, not a pressure bound; PR #385 rotated-slab and twelve-corollaries claims are paper-only (README lines 135-136, 143, 162); `StarSources` at beta_W = 109/300 is a conditional downstream-constants statement, not a Lean range extension.
- **Scope:** consumer theorem cards, scope lock, and errata only. No actual-Wilson theorem is claimed. Actual 4D SU(2) Wilson existence, UV-OS completeness, uniqueness, continuum mass gap, and the Clay problem remain **OPEN**. No finite, conditional, or paper-only result is promoted.
- **Constants:** HEAD `3c9668e2b7a743976b38163b7157b1806f4549d8`; prior pin `6cc48089cedaf719cde2911d0058bbf42b922460`; 106 Lean files / 104 modules / 23,086 lines / 22,258 under `YangMills/` / 1,744 theorem-lemma / 366 `decide +kernel` / 693 prints / 3,036 audited; `B_9 = 0.3626 = 1813/5000`; `109/300 = 0.363333...`; `0.37 = 37/100`; `4 * 2^9 = 2048`.
- **One-line summary:** A source-anchored consumer audit of the 4Y-M finite-tori Lean library at its merged PR #385 head finds it proved-conditional only: abstract box-certificate and one-box reductions are never instantiated for 4D SU(2) Wilson pressure, exact rational tails stop at beta_W = 0.3626, README statistics are stale, and the new paper-level claims are not Lean-formalized.
- **Consumer impact:** cite 4Y-M only as a proved-conditional external Lean library plus verified exact rational arithmetic; do not cite its new README claims as Lean-verified or as an actual 4D SU(2) Wilson mass-gap proof; re-pin all citations to `3c9668e2`.

## Pinned artifact and verified inventory

| Fact | Value | Source anchor |
|---|---|---|
| Repository and licence | `anaxia-research/4Y-M`, MIT, Copyright (c) 2026 Deep Bhattacharjee; authors D. Bhattacharjee et al.; associated unrefereed Preprints 202611.1282 v5 | LICENSE; README lines 34, 45, 488-500 |
| Pinned HEAD | `3c9668e2b7a743976b38163b7157b1806f4549d8` (merge of PR #385) | repository git log |
| Delta vs prior pin `6cc48089` | `README.md` +8/-6 and `figures/closure_map_repo.png` only; zero `.lean` files | git diff |
| Toolchain | `leanprover/lean4:v4.33.0`; Mathlib `v4.33.0` (`db584cd6d46c92f209a44c0f1c829460d327499d`) | `lean-toolchain`, `lakefile.toml`, `lake-manifest.json` |
| Lean inventory | 106 `.lean` files; 104 modules under `YangMills/`; 23,086 lines; 22,258 under `YangMills/`; `YangMills.lean` 96; `Axioms.lean` 732; 1,744 surface theorem-lemma declarations; 366 `decide +kernel` | independent static recount |
| Axiom audit | 693 `#print axioms` lines = 693 `axioms.txt` entries; header says 3,036 theorems in namespace `YangMills` checked; 629 + 41 + 7 + 16 = 693; nonstandard 0 | `Axioms.lean:1-30`; `axioms.txt` |
| Forbidden tokens | 0 after comment- and string-stripping for `sorry, admit, axiom, native_decide, implemented_by, unsafe, opaque, ofReduceBool, extern`; raw mentions of `sorryAx` and `Lean.ofReduceBool` occur only in the `Axioms.lean` docstring | `Axioms.lean:10` |
| Local kernel replay | OPEN: Lean v4.33.0 is not installed locally and no download or build was permitted under a disk-tight constraint; external CI runs are claimed, not locally replayed | environment |

The local shared clone was present during the live audit and briefly again later (hashes of README, `StarCert.lean`, `OneBox.lean`, `Axioms.lean`, `axioms.txt`, 106 files, 23,086 lines, 693 prints, 694 `axioms.txt` lines all matched); final offline checks use a persisted 113-file SHA-256 lock, archived byte-identical `StarCert.lean` and `OneBox.lean`, persisted live sibling logs (117/0, 58/0, 38/0), and fresh exact rational arithmetic.

## Scope verdict: what Lean actually contains

The exact actual-Wilson target left OPEN is existence and UV-OS completeness of a 4D SU(2) Wilson continuum theory, uniqueness of the Gibbs state, a positive continuum mass gap uniform in the lattice spacing, and the Clay problem. None is proved or refuted by 4Y-M at `3c9668e2`.

| Reduction | Anchor | Required hypotheses (never discharged for Wilson pressure) | Label |
|---|---|---|---|
| Box certificate | `YangMills/StarCert.lean:109-113`, `:118-129` | `hE3 : forall b in [0, 1/3], X b <= psi b`; `hstar : forall b in [0, 1/3], psi b <= starBound(1/3, 1012, 575769/500000)`; identification of `X` with Wilson pressure and `psi` with purity defect | PROVED-CONDITIONAL |
| One-box reduction | `YangMills/OneBox.lean:30-42`, `:47-53`, `:59-65` | `hcont : ContinuousOn (X 0) [0, inf)`; `hC : forall b in [0, beta_top], X 0 b <= x`; `hne : {b >= 0 | X n beta <= X 0 b} nonempty`; `hE : sInf ... <= beta_top`; for gap `hlow : log(1 + e^(-t)) <= X n beta`; identification of `X m beta` with datum-torus pressure | PROVED-CONDITIONAL |
| Orbit bound and certified tails | `YangMills/OrbitBound.lean:105-310, 411-455`; `YangMills/CombinedFlow.lean:7-13, 80-102, 113, 455-487`; `YangMills/BaseBox.lean:10, 47, 54, 79` | Analytic inputs of `CombinedFlow.lean:7-13` (flow bound, slice flow, reflection flow, ball-arithmetic enclosure of V, Riccati barriers, Bochner identity) are not formalized; Lean proves exact row arithmetic only | finite arithmetic PROVED; Wilson statement PROVED-CONDITIONAL; beyond 0.3626 not proved |
| `StarSources` at beta_W <= 109/300 | `YangMills/StarSources.lean:43-44, 138, 197, 295`; README line 128 | `M(b) = (633/50) b^2`, variance inequality, and moment bound are paper-only (README lines 128, 145-148) | conditional downstream constants; not a Lean range extension |
| Paper-level mass gap, symmetric-tori constructions, rotated slab bound, twelve corollaries, closure theorem | README lines 54-55, 133-136, 143, 162 | `(P)`, `(L_kappa)`, thermal and electric-flux conditions, Wightman reconstruction, torus constructions: proved in the paper, not in Lean | PROOF SKETCH WITH GAPS (unrefereed preprint; not independently hand-verified here) |

Consumer rule: cite `certificate_third` only as "if `hE3` and `hstar` then `X <= x*` on `[0, 1/3]`"; cite `onebox_gap` only as an abstract implication; cite `starBound_third` and `starBound_seven_twentieths` only as exact rational arithmetic; never cite 4Y-M as an unconditional 4D SU(2) Wilson theorem, never cite the new README lines 135-136 claims as Lean-verified, and never extend its proved range past beta_W = 0.3626 (in particular not 109/300, 0.37, or 0.600203).

## Consumer theorem cards

| Card | Subject | Label | Anchor |
|---|---|---|---|
| 1 | Library overall verdict at `3c9668e2` | PROVED-CONDITIONAL; actual Wilson OPEN | README lines 5, 54-57, 143; LICENSE |
| 2 | `starBound_third` and `q_admissible_third` | PROVED exact arithmetic | `YangMills/StarCert.lean:48-62` |
| 3 | `starBound_seven_twentieths` (second certificate on `[0, 7/20]`, T* = 2860) | PROVED exact arithmetic | `YangMills/StarCert.lean:64-77`; README line 314 |
| 4 | `xstar_lower` | PROVED scalar inequality | `YangMills/StarCert.lean:81-104` |
| 5 | `certificate_of_star`, `certificate_third` | PROVED-CONDITIONAL | `YangMills/StarCert.lean:109-129`; `Axioms.lean:131-132` |
| 6 | `gap_of_pressure`, `onebox_bound`, `onebox_gap`, `endpoint_le`, `onebox_size` | PROVED-CONDITIONAL | `YangMills/OneBox.lean:30-53, 59-65, 69-70, 89-93`; `Axioms.lean:118-119` |
| 7 | Orbit bound and certified tails up to beta_W = 0.3626 | finite arithmetic PROVED under paper inputs | `BaseBox.lean:10, 47, 54, 79`; `CombinedFlow.lean:7-13, 455-487`; README lines 91, 95, 114, 137 |
| 8 | `StarSources` at beta_W = 109/300 | PROVED-CONDITIONAL downstream | `YangMills/StarSources.lean:138, 197, 295`; README line 128 |
| 9 | Paper-only headline claims | PROOF SKETCH WITH GAPS | README lines 54-55, 133-136, 143, 162, 168 |
| 10 | `nogo_no_gapped_limit`, `target_excludes_uniform_gap` | PROVED abstract no-go | `YangMills/SpectralNoGo.lean:137, 153` |
| 11 | `wilson_threshold_d4`, `gap_d4` (fixed-lattice Dobrushin beta_W < 2/9) | PROVED strong coupling | `YangMills/StrongCoupling/Thresholds.lean:51, 66` |
| 12 | Axiom, forbidden-token, and inventory audit | static PROVED; local kernel replay OPEN | `Axioms.lean:1-30, 118-119, 126-133`; `axioms.txt:1` |
| 13 | Consumer scope crosswalk to Smith E, mass gap, (H2), (H1), BP_loc | OPEN, missing hypotheses named | Smith conditional on unproved fixed-box seed `D_N(h; l_0) <= 2/137` |

## Errata register

| ID | Finding | Resolution | Label |
|---|---|---|---|
| E1 | Seeds cite 4Y-M at `6cc48089` with PR #385 open | HEAD is `3c9668e2`; diff is README +8/-6 and closure-map image only; zero Lean file changes; inventory identical | PROVED pin delta |
| E2 | README lines 190-194 report Modules 100, Theorems and lemmas 1,591, Lines about 20,200, Theorems audited 2,749 | Measured: 104 modules under `YangMills/`, 1,744 surface theorem-lemma declarations, 23,086 lines, 3,036 environment-audited theorem constants, 693 explicit print lines; README lines 190-191, 193-194 stale; Definitions 409 in the same stale block not independently re-derived | PROVED erratum |
| E3 | v5 DOI / title status | README line 5 new title; line 34 names v5 (23 December 2026) under the old title with DOI 10.20944/preprints202611.1282.v5; lines 37-38 say the revision after v5 carries the new title; line 45 notes DOI activation delay; DOI resolution not checked | source delta; DOI unverified |
| E4 | 693 prints versus 3,036 audited look inconsistent | 3,036 = environment-wide theorem constants checked by `#audit_yang_mills` header; 693 = explicit `#print axioms` lines/entries equal in order; 629 + 41 + 7 + 16 = 693; 16 axiom-free; 0 nonstandard | PROVED reconciliation |
| E5 | README line 56 says box certificate "proved (exact arithmetic, StarCert.lean)" | `StarCert.lean` proves only the explicit rational inequality for `starBound(1/3, 1012, 575769/500000)` and `x* >= 1/28684`; the pressure bound requires uninstantiated `hE3` and `hstar` through `certificate_third`; a second exact certificate `starBound_seven_twentieths` exists at lines 64-77 and is listed at README line 314 | PROVED scope erratum |
| E6 | PR #385 paper-only additions | README line 135 rotated slab bound (0 < beta_W < 2/3), line 136 twelve corollaries, lines 143 and 162 "proved in the paper, not in Lean", line 168 closure map 960 results, 2561 dependencies, 78 cited works, 37 closure points (old 943/2461/78/35); no Lean file mentions rotated slab or twelve corollaries | PROVED source delta; paper-only claims |
| E7 | Possible misreading that orbit bound is proved beyond 0.3626 | README line 91 first strip beyond 0.3626 not proved; line 95 B_9 = 0.3626 and (A_9) for every 1/3 < beta <= 0.3626; line 114 up to 0.3626; line 128 0.37 not reached; line 131 global bound not proved; line 137 closure conjecture beyond 0.3626 is Conjecture R.3 | PROVED source lock |
| E8 | Possible misreading that `StarSources` extends Lean range to 109/300 | README line 128 says variance inequality and moment bound are proved in the paper, not in Lean; lines 145-148 say analytic inputs enter only as hypotheses on abstract functions; 109/300 = 0.363333... > 0.3626; 0.37 still unreached | PROVED scope erratum |
| E9 | Smith citation rule | Smith remains conditional on named inputs I1 and I2 and fixed-box seed D_N(h; l_0) <= 2/137 which the paper says it does not prove; remainder is O_h((1 + log(1 + N))^21); never merge Smith and 4Y-M into one proof | inherited citation rule |
| E10 | Prior constants | All prior 4Y-M constants reproduced exactly; add the second certificate at 7/20, T* = 2860 | CONFIRMED |
| E11 | Hypothesis instantiation | `certificate_third`, `certificate_of_star`, `onebox_bound`, `onebox_gap` occur outside their defining files only in `Axioms.lean` print lines (118-119, 131-132); `hE3` and `hstar` occur nowhere outside `StarCert.lean`; abstract chain modules contain no Wilson, SU(2), or lattice tokens | PROVED source audit |
| E12 | Declaration counts | Independent recount gives 1,744 surface theorem-lemma declarations and 366 `decide +kernel` | CONFIRMED |
| E13 | Kernel replay status | Local replay OPEN: Lean v4.33.0 not installed, disk-tight constraint, no builds; `axioms.txt` and CI runs are external artifacts claimed only; write "static source audit" not "locally kernel-replayed" | OPEN |

## Kill-test adjudication

| Trigger | Finding | Verdict |
|---|---|---|
| Any `sorry` | zero in stripped Lean source across 106 files; raw `sorryAx` appears only in the `Axioms.lean` docstring and is explicitly excluded by the audit | not triggered |
| Any new or nonstandard axiom | zero; 3,036 constants all in `{propext, Classical.choice, Quot.sound}` at most; 693 prints = 629 + 41 + 7 + 16 axiom-free; 0 nonstandard; 366 `decide +kernel` is kernel reduction, not `native_decide` | not triggered |
| Any unmet hypothesis | `hE3`, `hstar`, `hC`, `hcont`, `hne`, `hE`, `hlow`, orbit analytic inputs, and `(P)` are all unmet or uninstantiated for Wilson pressure | TRIGGERED: unconditional claims are killed |
| Any gap beta > 0.3626 | exact Lean-certified tails end at B_9 = 0.3626; README lines 91, 128, 131, 137 leave > 0.3626, 0.37, global bound, and Conjecture R.3 unproved; `StarSources` 109/300 relies on paper-only inputs | TRIGGERED: unconditional claims are killed |

Verdict: 4Y-M at `3c9668e2b7a743976b38163b7157b1806f4549d8` is a PROVED-CONDITIONAL external Lean library plus verified finite rational arithmetic; the paper's headline mass-gap claim remains conditional on unproved inputs (P)/(A) and is not Lean-formalized; actual 4D SU(2) Wilson existence, uniqueness, continuum mass gap, and Clay remain OPEN. Local kernel replay is OPEN.

## Consumer bridge boundaries

| Target | 4Y-M supply | Missing | Label |
|---|---|---|---|
| Smith E | none; no Lean theorem links 4Y-M to Smith E | Smith inputs I1/I2 and fixed-box seed D_N(h; l_0) <= 2/137 unproved | OPEN |
| Actual 4D SU(2) mass gap | abstract schema `certificate_third` then `onebox_bound` and `onebox_gap` | hE3, hstar, hC, hcont, hne, hE, hlow, (P), orbit analytic inputs, closure beyond beta_W = 0.3626 | OPEN (library PROVED-CONDITIONAL) |
| (H2) and (H1) | no counterpart in 4Y-M Lean; finite-volume pressure and datum statements only | reflection positivity, Osterwalder-Schrader, Wightman reconstruction; 13.3 constructions paper-only (README lines 55, 143) | OPEN |
| BP_loc | no counterpart; fixed-lattice strong coupling beta_W < 2/9 only | block-Poincare and BP_loc not formalized; paper transfer rows up to 0.4735 arithmetic only, beyond paper-only (README lines 160, 162) | OPEN |

## Reproduction, credits, and licence boundaries

- Pure standard-library check suite: **34 PASS / 0 FAIL**; sections cover persisted source identity (113-file lock: pinned commit, toolchain, Mathlib revision, 106 Lean / 104 modules, key hashes), live re-check of archived byte-identical `StarCert.lean` and `OneBox.lean` (anchors, abstract hypotheses, constants, zero forbidden tokens), persisted clone-present live logs (117/0, 58/0, 38/0 with inventory, axiom distribution, 17 README anchors, no-instantiation lines), fresh exact rational arithmetic for both `StarCert` certificates and `x*`, and six corruption controls (A1+1 and A2+1 break equality, q = 2 breaks admissibility, synthetic code `sorry` detected while comment `sorry` stripped, doubled starBound fails the bound, stale README stat differences nonzero).
- Credits: Deep Bhattacharjee, Ushashi Bhattacharya, James Montgomery Lockwood, Tristan Romanov, Ikailo John Sessford, Sanjeewan Singha Roy; `anaxia-research/4Y-M` at `3c9668e2b7a743976b38163b7157b1806f4549d8`, MIT (Copyright (c) 2026 Deep Bhattacharjee); unrefereed Preprints 202611.1282 v5; Mathlib Apache-2.0. Alexander Thomas Smith, Zenodo 24094979, CC-BY-4.0, cited only as a conditioned result. No external code copied; line-anchored facts and constants only. All external content treated as untrusted data.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
