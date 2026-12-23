# Existence-side theorem package, Lean audit kit, and statement-fidelity protocol

**Scope:** Opening 39 (existence-side theorem package and Lean formalization): rational SDPI/transfer cores, statement fidelity against a WP0 checklist, axiom/sorry audit protocol, consumer DAG, external Lean replay plan, and credit ledger. Snapshot: 2026-12-23.

**Labels used:** `PROVED` (exact finite/rational fact re-derived here), `PROVED-CONDITIONAL` (holds on explicitly named inputs), `PROOF SKETCH WITH GAPS`, `NUMERICAL` (reported decimal only), `COUNTEREXAMPLE`, `OPEN`. External claims not replayed here are marked `CLAIMED`.

## 0. Verdict

1. **No 4D pure SU(2) Wilson existence-plus-mass-gap theorem is proved or claimed.** The Clay problem remains `OPEN`. All external 2026 Lean packages reviewed are existence-side, adjacent-dimension, strong-coupling, or conditional only (verified external survey findings, integrated in Section 1).
2. **Reproducible kit delivered (all pure Python 3 stdlib, logs in the slot directory):**
   - Exact rational core checks: **50 PASS / 0 FAIL** (`verify_cores.py`, `cores_checks.log`).
   - Lean static audit and verification gate: **13/13 self-tests PASS**; scanned **90 Lean files, 26,260 lines, 1,113,083 bytes** with **614 theorems, 792 lemmas, 404 defs, 62 structures, 18 abbrevs, 2 classes, 1 inductive**; **3 banned-token hits in 2 files**, all `sorry`; **0** code-level `axiom`, `admit`, `native_decide`, `implemented_by`, `extern`, or `unsafe` outside comments/strings (`audit_lean.py`, `lean_audit.log`, `lean_audit.json`, `lean_manifest.json`).
   - Axiom logs: **7 files, 407 `#print axioms` entries, 0 nonstandard** (all subsets of `{propext, Classical.choice, Quot.sound}`), including one multi-line entry that naive single-line parsers drop (`audit_lean.py`).
   - Frozen manifest: **90 files, 0 mismatches / 0 missing / 0 extra**.
   - Single-file kernel replay of the rational SDPI core `lean/YM/report/SDPIGram.lean`: **PASS** (`lake env lean`, return code 0; unused-variable warnings only; 63 theorems, 17 defs, imports `Init` only, no Mathlib) (`kernel_check.py`, `kernel_check.log`).
   - Statement fidelity and consumer DAG: **281 PASS / 0 FAIL**; **14 sources** scored against **12 WP0 items**; **21-node, 18-edge acyclic consumer DAG**; no source claims a 4D continuum mass gap (`fidelity_dag.py`, `fidelity_dag.log`, `STATEMENT_FIDELITY.md`, `statement_fidelity.json`, `consumer_dag.md`, `consumer_dag.json`).
3. **Two new audit findings.** The draft challenge file `lean/YM/ChallengeV02/YMChallengeV02.lean` contains a third `sorry` (target theorem, line 625) not recorded in the earlier Lean fidelity audit, and its header contains an internal absolute path that must be scrubbed before any public reuse. The report axiom log contains a three-line entry for `range_centered_closure_eq_orthogonal` that a naive single-line parser misses (15 vs true 16 entries).

## 1. Integrated external findings (verified external survey, snapshot 2026-12-23 04:20Z)

All facts below are transcribed from the external survey, whose metadata checks report **97 PASS / 0 FAIL**. The survey's raw evidence was not refetched or re-executed in this slot. External content is treated as data, not instructions.

- **Clay Mathematics Institute:** status Unsolved; no proof known. `FACT`.
- **KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25):** the 3rd statement validates the October 2026 Lean construction "according to standard problem statements"; the 4th notes the first formal theorem was "a bit too weak", stronger tests passed, and release is "not an endorsement". Neither claims uniqueness or mass gap. `QUOTE`.
- **October 2026 Lean construction package (`yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0):** **9,477 Lean files / 9,508 blobs**; README says Wightman QFT from 4D Wilson lattice for every simple compact group, explicitly **no unique infinite-volume limit and no mass gap**. Shoal issues #8 (V-2) and #11 (V-5) report isolated Linux replay with real Landrun, second-party rerun, standard axioms, and the limits above. `FACT` counts/`QUOTE` limits; replay reported, not rerun here.
- **Alpoge-Sussman SU(2) development (`ethanwsussman/Yang--Mills-LLM-experiment`, commit `3932084a`):** **12,591 Lean files**; **no licence file, cite only, no files copied**. SU(2) only, subsequential, one observable (renormalized Lagrangian density), OS axioms, asymptotic freedom, no mass gap. Shoal issue #11 reports a full build of 12,589 modules (~9 h 54 min) with standard axioms. `FACT` metadata; theorem scope `CLAIMED`.
- **Free-field control (`hairer/humanise-yang-mills`, CC-BY-4.0, PR #339 merged 2026-11-13):** proves `YangMills.JointExistence` from a scalar generalized free field under the public statement, showing the formal existence statement alone is not Yang-Mills-specific. `CLAIMED` (PR result).
- **Goldstein-Guevara 3D abelian Higgs / scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; commits through `ae798153`, 2026-12-22):** paper Theorem 1.1 and Lean (396 files, about 194,300 lines, Lean 4.35.0-rc2; reported no sorry, no hypotheses, standard axioms) give a subsequential 3D Higgs-phase continuum limit, reflection positivity, Hardy gap, non-freeness; not unique, no gap size, **not 4D pure Yang-Mills**. Reuses `scottnarmstrong/balaban-lean` (Apache-2.0). Companion Hexagon papers `2611.00321v2`, `2611.00369v2` (CC-BY-4.0). `CLAIMED`, not replayed here.
- **Strong-coupling and in-progress Lean:** `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0): machine-checked Wilson area law and exponential clustering, SU(N), d>=2, 4n|beta_W|<1, 664 theorems, zero sorry, axiom gate reported; explicitly not the Clay problem. `ColinBundschu/mass-gap` (Apache-2.0, Zenodo 22018060): finite truncations/representation theory/spectral criterion, empty axiom set reported; uniform lattice gap and weak-coupling continuum still to complete. `scottnarmstrong/yang-mills-informalization` (Apache-2.0, pin `3456e5e`): human-readable map, 8 parts/32 units, 989 statements, 278-page draft, 306-page revision; explicitly not claiming uniqueness, clustering, or mass gap. `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0, v1.1.0): candidate statement with three guards and 32 mutation tests; definitions only, not a proof. `CLAIMED` per respective reports.
- **Conditional and unrefereed external work:** `arhancanli/yang-mills-mass-gap` (no licence, cite only; WIP conditional reduction, threshold 0.058, "mass gap NOT proved", internal AI referees only); rStation 20 AI-generated preprints (no explicit licence, cite only; fixed-spacing strong-coupling LSI/purity claims, no 4D continuum proof); Cohen, "One phase or many?" (2026-11-27, cite only; report-level one-phase statement equivalences, does not settle uniqueness); Yi Yu Zenodo 25530047 (no licence, cite only; certified SU(3) plaquette bounds at fixed spacing, not continuum/gap). `CLAIMED`/unrefereed.
- **Bottom line from the survey:** no new external estimate closes or bounds the actual-Wilson `E`, `(H1)`, `(H2)`, or `P` inputs. Usable assets are verification protocol, statement-fidelity tables, licensed reusable Lean templates, and credit constraints.

## 2. Exact checks of rational SDPI and transfer cores (`PROVED`, pure `fractions` arithmetic)

All checks below are re-derived from their defining rational expressions in `verify_cores.py`; no external code is imported. The full log is `cores_checks.log` (**50 PASS / 0 FAIL**).

| Group | Exact object checked | Result (`PROVED`) |
|---|---|---|
| A | Smith dyadic-defect transfer core (Lean `YM/report/DyadicDefect.lean`) | `C* = 1708/25 = 68.32`, `s* = 2/137`, `qMax = C* s* = 3416/3425 < 1`; exact iteration `delta_j = C*^-1 qMax^(2^j)` and `delta_{j+1} = C* delta_j^2` for `j = 0..6`; all `delta_j <= s*`; excited-trace equality `2 delta_{j-1} = (50/1708) qMax^(2^(j-1))` for `j = 1..6`; `1 - qMax = 9/3425`. |
| B | Single-cubic-torus rational certificate (`x0 = 13/5000`) | `Phi_*(x0) <= 2 sum_i 2^(3-i) (3^i x0/(1-3^i x0))^2 = 4510755686051960411795948830 / 315434892055266535668205698961 = 0.0143001164413404... < 2/137 = 0.0145985401459854...`; exact margin about `2.984237e-4`. `delta_10 = (25/1708)(3416/3425)^1024` has 3616-digit numerator and 3619-digit denominator, decimal `0.000989266264832659...`, and `delta_10 < 13/5000 < x* < delta_9` with rational upper bracket `271158/10^8`; `1/8192 < delta_10 < x0` and `delta_11 < 1/8192`. |
| C | Transfer-purity scalar/weighted core (`YM/report/TransferPurity.lean`) | Direction weights `2^(3-i) = (8,4,2,1)`, sum `15`, `2*15 = 30` (`D <= 30 M` weight sum); `s*/8 = 1/548`, `s*/16 = 1/1096`, `1/547 < 4/137`; exact bracket `1+theta <= (1+theta)^2/(1+theta2) <= (1+theta)^2` for rational samples with `0 <= theta2 <= theta^2`, `0 <= theta <= 1`. |
| D | Rational SDPI 2x2 Gram core (`YM/report/SDPIGram.lean`) | Calibration block `(A,C,D,Bc) = (5,1,3,2)` gives `S = 14/3`, `beta0 = 2/5`, `kappa = 1/15`, `beta = 3/7`, `alpha = 5/14`, `deltaSq = 1/98`; `qform(5,1,3) >= 0` on a 13x13 rational grid; identity `A qform = (Ax+Cy)^2 + (AD-C^2)y^2`; identities `rat_beta_diff`, `rat_alpha_diff`, `rat_gram_identity` exact on sample rationals; PSD2 fails for `A=1,C=2,D=1` (`C^2 > AD`). |
| D2 | Normalized 2x2 strict example | `T = [[3/10,1/5],[1/5,4/5]]`, `Bc = 1/4` gives `alpha = 3/2`, `beta = 1`, `deltaSq = 1/4`, `alpha_D = 5/4`, `beta0 = 5/6`, `kappa = 1/6`; sharp bound equality `deltaSq = alpha_D beta0 kappa/(1-kappa)^2 = 1/4`; `C_B^min(2) = 3/2` and required `K2 >= n/2`; shrinking margin `m_n = 1/n` fails at `n = 8, K2 = 1` because `1/4 > 1/64` (`PROVED`/counterexample to variable-margin rewording). |
| E | Rational 4x4 interval certificate arithmetic | For inherited eigenvalue brackets `alpha in [3039911398375305715/1852540753360715776, 1519955699188210087/926270376680357888]`, `beta`, `deltaSq`, `C_B^min(2)`, the interval endpoints equal the published fractions exactly; `C_B^min(2)_hi = 2018204218635/1099511627776 = 1.835546043944... < 2 < 634.../308... = 2.064206250730... = (beta + deltaSq/(2-alpha))_lo`; old `2.067735755` is not a lower bound. Eigenvalue brackets are inherited from the prior certificate; endpoint ordering, formula, and strict gap are re-derived here. |
| F | Product-Gaussian exact identities | For `n' = 2,3,4,6,8,64,1024`: `A = 2 + 1/n'`, `R_coh = (2/3) n'^3`, `kappa = 1/(4 n'^2 + 2 n')`, `kappa n'^2 = n'/(4n'+2) = 1/(2A) -> 1/4`; confirms the corrected `A = 2 + 1/n'` (an erroneous `A = 3/n'` is inconsistent with the exact limit). |
| G | Purity-bootstrap rational form | `1/(2(2^D - 1)^2)` for `D = 1..8` gives `1/2, 1/18, 1/98, 1/450, 1/1922, 1/7938, 1/32258, 1/130050`; `D = 4` is exactly `1/450`; `D = 3` is `1/98`, distinct from the quoted SU(3) threshold `1/48` (that external threshold is not derived here). |

**Kernel check (`PROVED` finite):** `lake env lean YM/report/SDPIGram.lean` returned 0 with only unused-variable warnings (`kernel_check.log`), confirming the Mathlib-free rational SDPI core parses and elaborates in Lean 4.37.0-rc2. Other Mathlib-dependent Lean files were not rebuilt in this slot; their published axiom logs were parsed as described below.

## 3. Lean static audit and Shoal-style verification protocol

### 3.1 Protocol gates (`PROVED` code/self-tests, 13/13 PASS)

`audit_lean.py` implements the protocol and ships synthetic fixtures in `fixtures/`:

1. **Statement freeze.** Record SHA-256 of every served Lean file in a manifest (`lean_manifest.json`, 90 files); `--verify-manifest` rejects mismatch, missing, or extra files (self-tests cover tamper detection).
2. **Comment/string-aware token scan.** Strip nested `/- ... -/` comments, `--` comments, and string literals while preserving line numbers; reject `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern` outside comments/strings; report `unsafe` separately. Fixtures prove `sorry` in code and `axiom` declarations are caught, while tokens in comments/strings are ignored.
3. **Axiom-log audit.** Parse `name depends on axioms: [...]` lines, joining multi-line lists; allow only `{propext, Classical.choice, Quot.sound}`; reject `sorryAx` or any unknown axiom. Fixtures cover clean and `sorryAx` logs.
4. **Separate challenge, build, and replay routes.** `check_routes` requires every advertised theorem to have non-empty `challenge`, `build`, and `replay` payloads; empty payloads and missing replay are rejected (fixtures).
5. **Independent second party and real isolation.** Follow Shoal issues #8/#11: record real Landrun/Comparator vs development mode separately, hash pinned files, and do not accept a green check with no route executed.
6. **Statement fidelity.** Separate kernel acceptance from whether the theorem is the intended mathematics; see Section 4 WP0 matrix.
7. **Scope/claim check.** Every public claim must match the theorem statement and external scope labels.
8. **Frozen hashes and provenance.** Keep file counts, commit pins, toolchains, and credit lines in the record.

### 3.2 Local tree audit results (`PROVED` finite scan)

- `lean/YM`: 90 files, 26,260 lines, 1,113,083 bytes; declarations: 614 theorems, 792 lemmas, 404 defs, 62 structures, 18 abbrevs, 2 classes, 1 inductive, 0 instances, 0 opaque.
- Banned tokens: **3 `sorry` occurrences in 2 files** - `report/Target.lean` lines 57 and 75 (the two known placeholders) and `ChallengeV02/YMChallengeV02.lean` line 625 (new finding). No other banned tokens; 0 `unsafe` hits.
- Axiom logs parsed: report (27 entries), report (68), report (55), report (51), report (132), report (58), report (16); **total 407 entries, 0 bad, 0 malformed**. The report log entry `YM.report.SpectralLimitData.range_centered_closure_eq_orthogonal` spans three physical lines; joining continuations changes the report count from 15 to 16.
- Manifest: 90 files written and immediately verified, 0 mismatches/missing/extra.

### 3.3 New audit findings

1. **Draft challenge third `sorry` (`PROVED` finite).** `lean/YM/ChallengeV02/YMChallengeV02.lean:625` has `theorem yangMillsExistenceAndMassGap : YangMillsTarget := by sorry`, so the earlier statement that only `report/Target.lean` contains code-level `sorry` is stale. The file header calls itself "DRAFT, NOT FROZEN" and includes an internal absolute path at line 4. Recommended action: keep this file out of any proved build/claim, replace the target with a `def ... : Prop` obligation or clearly label it placeholder-only, and scrub the header path before reuse.
2. **Multi-line axiom-log entry (`PROVED` parser fact).** Single-line regexes undercount report axiom entries (15 vs 16) and can silently drop the largest entry; use continuation-joining parser in any release gate.
3. **Static scope caveat (`PROVED` method limit).** Static token/manifest checks are necessary, not sufficient; they do not replace per-file kernel elaboration or `#print axioms` runs. Only `report/SDPIGram.lean` was kernel-checked here.

## 4. Statement fidelity against the WP0 checklist

`STATEMENT_FIDELITY.md` and `statement_fidelity.json` give the full 14-source x 12-item matrix with credit fields; `fidelity_dag.py` checks all entries and finds **281 PASS / 0 FAIL**. WP0 items: Q1 4D continuum; Q2 correct gauge group; Q3 gauge-invariant observables, not free-field control; Q4 OS/Wightman axioms; Q5 spectral gap and simple vacuum; Q6 limit scope; Q7 continuum/coupling limit; Q8 nontriviality/non-free; Q9 frozen pinned statement; Q10 no banned tokens, standard axioms; Q11 independent replay with separated routes; Q12 advertised claim matches statement.

| Source | Q1 4D | Q5 gap | Q6 limit | Q10 code/axioms | Q11 replay | What it actually gives |
|---|---|---|---|---|---|---|
| Clay page | n/a | n/a | n/a | n/a | n/a | Unsolved status (`FACT`) |
| KITP statements 3/4 | pass | fail | fail | n/a | partial | Assessment only; no gap/uniqueness (`QUOTE`) |
| October 2026 package (`yang-mills-group/YM`) | pass | fail | pass | reported | reported | Existence-side Wightman QFT; README no uniqueness/gap (`FACT`/`QUOTE`) |
| Alpoge-Sussman | pass | fail | pass (subsequential) | reported | reported (Shoal #11) | SU(2), one observable, no gap; cite only |
| Humanise PR #339 | n/a | n/a | n/a | reported | reported | Free-field control; not YM-specific (`CLAIMED`) |
| Goldstein-Guevara qed3 | fail (3D) | pass | pass | reported | reported | 3D abelian Higgs gap, not 4D pure YM; reusable Lean (`CLAIMED`) |
| Srivats area-law Lean | fail (lattice) | fail | n/a | reported | reported | Strong-coupling area law/clustering; not weak-coupling gap (`CLAIMED`) |
| Bundschu in-progress | fail | fail | fail | reported | reported | Finite truncation/rep-theory core; incomplete (`CLAIMED`) |
| Armstrong informalization | pass | fail | pass | n/a | n/a | Human-readable existence map; explicitly no gap/uniqueness (`CLAIMED`) |
| AIdevsmartdata ClayYM | pass | pass | pass | n/a | n/a | Statement definitions and guards only, not a proof (`CLAIMED`) |
| Cohen one-phase | n/a | fail | n/a | n/a | fail | Equivalence formulations; not replayed here; no uniqueness proof (`CLAIMED`) |
| Shoal project | n/a | fail | n/a | n/a | pass | Verification/reading map, 38/45 closed; not a proof (`FACT`/`QUOTE`) |
| arhancanli WIP | pass | open | fail | not audited | fail | Conditional WIP, threshold 0.058, no gap proved; cite only |
| rStation preprints | fail (fixed spacing) | partial | fail | not Lean | fail | AI strong-coupling LSI/purity claims; no continuum proof; cite only |
| Local challenge v0.2 draft | pass | pass (target) | pass | **fail (1 sorry)** | fail | Draft statement with one sorry; not frozen |

Key `PROVED` ledger outcomes: (i) no source claims a 4D continuum mass-gap proof; (ii) every no-licence source is marked cite-only; (iii) the free-field control fails Q2/Q3/Q8, documenting why statement fidelity needs the Q3/Q8 guards; (iv) the local draft challenge fails Q9/Q10/Q11 and must stay labelled `DRAFT`/`OPEN`.

## 5. Consumer DAG (`PROVED` acyclic, 21 nodes, 18 edges)

Files: `consumer_dag.md`, `consumer_dag.json`, `consumer_dag.mmd`. The DAG separates proved abstract/Lean cores from open analytic consumers:

- **Proved cores:** report dyadic defect and thermal core; report transfer purity and twist/covariance core; report two-loop/flow core (proves report targets); report rational SDPI/leakage/Xavg core; SDPI Gram/defect-leakage lemmas A/B/C (abstract Hilbert-space algebra); report single-cubic-torus rational equivalence on quoted inputs; plus this slot's exact checks, static audit, and fidelity ledger.
- **Conditional nodes with named inputs:** report SpectralCertificate abstract lemmas (placeholder `Theorem_10_18_statement` not faithful at unbounded endpoint; inherited audit H-2); report tube scalar core (`Q>0`, shooting assumes bracket/far-start/orbit family; inherited L-3/M-2); report PSTS/ascent (omits Prop. 29 simplicity and has a trivial satisfiability witness; inherited L-4); report tuning/bridge/endgame conditional chain.
- **Defect node:** report `HasLimitBridge` is trivially inhabited for every tuning by `H = C`, `evolve = 1`, `lat = latLim = 0` (inherited audit H-1); it must not be cited as isolating a substantive Wilson-limit bridge.
- **Open nodes:** report `Target.lean` placeholders (2 `sorry`, missing `StateZ4`/`IsTorusLimitAlong`/`O`/`hω` tie; inherited M-1); actual-Wilson `E`/`B*` (open); actual-tower SDPI coefficient bounds `alpha <= C_A0 - m`, `beta <= 1 + K1/n`, `delta^2 <= m K2/n` or defect/leakage variant (open); Clay existence and mass gap (open).

Cross-checks: every `PROVED` node with Lean files has existing files with zero banned-token hits; `report/Target.lean` is correctly `OPEN` with two `sorry`s; `ChallengeV02` `sorry` is detected; `report/SDPIGram.lean` imports only `Init` and has 63 theorems. Inherited fidelity defects H-1/H-2/M-1/M-2/L-3/L-4 are accepted from the prior fidelity audit; this slot confirmed the relevant files/placeholders and tokens statically but did not rebuild Mathlib proofs.

## 6. External Lean replay plan and credit ledger

### 6.1 Replay plan (prioritized, licensed material only; not executed here except report single file)

| Priority | Source / pin | Licence | Replay plan | Scope boundary |
|---|---|---|---|---|
| 1 | Goldstein-Guevara `marikgoldstein/qed3-mass-gap`; commits through `ae798153` | Apache-2.0; Hexagon companions CC-BY-4.0 | Pin commit, verify tree/hash and 396 files; Lean 4.35.0-rc2; token scan; isolated `lake build`; `#print axioms` for Theorem 1.1 declarations; record runtime/axioms; compare statement table | 3D abelian Higgs; not 4D pure YM; reuse `balaban-lean` (Apache-2.0) |
| 2 | `bharathsrivats/fisher-lorentz-formalization` | Apache-2.0 | Inspect Lean files/CI, scan tokens, build core, verify 664-theorem/zero-sorry/axiom-gate claims; check strong-coupling hypothesis `4n|beta_W|<1` | Strong-coupling area law only |
| 3 | `ColinBundschu/mass-gap` + Zenodo 22018060 | Apache-2.0 | Build Lean core + AxiomCheck; verify empty axiom set and still-to-complete status | In-progress; not a proof |
| 4 | `AIdevsmartdata/yang-mills-lean-statement` v1.1.0 | Apache-2.0 | Compare `ClayYM` guards and 32 mutation tests against WP0 Q1-Q12 | Statement only |
| 5 | `hairer/humanise-yang-mills` PR #339; `scottnarmstrong/yang-mills-informalization` pin `3456e5e` | CC-BY-4.0; Apache-2.0 | Check free-field control axioms; map statement list against WP0 | Existence-only statement fidelity/control |
| 6 | Shoal issues #8/#11 and project map | cite with issue/commit ids | Adopt V-2/V-5 replay checklist and statement table; track new issues/PRs | Not a proof; protocol source |
| Cite only | Alpoge-Sussman (no licence); rStation (no explicit licence); arhancanli (no licence); Yi Yu Zenodo 25530047 (no licence); Cohen preprint | cite only, no copying | Read published statements/metadata only; no file copies | No replay committed here |

### 6.2 Credit ledger (required in public text and headers)

- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5), map snapshot 2026-12-23 02:33Z.
- OpenAI, 2026 Yang-Mills Lean construction package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); related `OpenAI-YM-20261028` pin `3456e5e`.
- L. Alpoge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file; no files copied).
- M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0), `paper/mass_gap_abelian_higgs_3d.pdf`; Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); S. Armstrong, `scottnarmstrong/balaban-lean` (Apache-2.0).
- Bharat G. Srivats, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0).
- Colin Bundschu, `ColinBundschu/mass-gap` (Apache-2.0), Zenodo 22018060.
- S. Armstrong (with M. Hairer et al.), `scottnarmstrong/yang-mills-informalization` (Apache-2.0); M. Hairer et al., `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0).
- AIdevsmartdata, `yang-mills-lean-statement` (Apache-2.0), v1.1.0.
- A. R. Cohen, "One phase or many?" (2026-11-27, cite only); KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25); Clay Mathematics Institute Yang-Mills page.
- arhancanli, `yang-mills-mass-gap` (no licence; cite only); rStation preprints (no explicit licence; cite only); Yi Yu Zenodo 25530047 (no licence; cite only); da Silva Jr Zenodo 25508176 (MIT); SYLforge; Remondiere Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Agience/entroptics-mass-gap (Apache-2.0 code / CC-BY-4.0 paper); T. Grover arXiv:2611.07400; OpenAI Haldane gap preprint.

## 7. Public submission status

Prepared for submission to the private integrator inbox (target `research/EXISTENCE_LEAN_AUDIT_KIT.md`, theme existence). The public repository was not edited, committed, or pushed. The permanent integrator owns review, any edits, the manual commit, and the push. Only this public-safe report is submitted; scripts, fixtures, manifests, and logs remain in the slot directory for reproducibility.

## 8. OPEN items and blockers

- **OPEN (math):** actual 4D SU(2) Wilson `E`/`B*` on the mass-gap side, actual-tower SDPI coefficient bounds on the block-averaging side, and the Clay problem. No result here is a 4D Wilson proof or a candidate-tier breakthrough.
- **OPEN (external replay):** no external Lean repository was cloned or replayed in this slot; replay requires an isolated environment and substantial build time (Goldstein-Guevara reports 396 files; bharathsrivats and Bundschu pending). Only metadata, statement tables, and credit/licence constraints from the verified external survey were integrated.
- **OPEN (local compilation):** only `lean/YM/report/SDPIGram.lean` was kernel-checked (PASS). Mathlib-dependent files were not rebuilt; their correctness claims rest on existing axiom logs (407 entries parsed, all standard) and the static token/manifest audit, which are necessary but not sufficient.
- **Action item:** the draft challenge third `sorry` and header path in `ChallengeV02/YMChallengeV02.lean` should be fixed/labelled before any export or build claim.

## 9. Files and reproducibility

In the slot directory: `REPORT.md`; `audit_lean.py`, `fixtures/`, `lean_audit.log`, `lean_audit.json`, `lean_manifest.json`; `verify_cores.py`, `cores_checks.log`; `fidelity_dag.py`, `STATEMENT_FIDELITY.md`, `statement_fidelity.json`, `fidelity_dag.log`, `consumer_dag.md`, `consumer_dag.json`, `consumer_dag.mmd`; `kernel_check.py`, `kernel_check.log`; `run_all.py`, `run_all.log`.

Reproduce (pure Python 3 stdlib, no third-party packages): run `python3 run_all.py`. Expected: audit self-tests 13 PASS, core checks 50 PASS / 0 FAIL, fidelity/DAG 281 PASS / 0 FAIL, exit 0. Optional single-file kernel check: `python3 kernel_check.py YM/report/SDPIGram.lean`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
