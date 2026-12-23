# External Watch: licensed Lean repositories, Shoal status, and in-window repo deltas

**Snapshot:** 2026-12-23 07:15Z (post-report baseline 04:20Z) · **Scope:** external repository/Lean watch: `marikgoldstein/qed3-mass-gap`, `bharathsrivats/fisher-lorentz-formalization`, `ColinBundschu/mass-gap`, `scottnarmstrong/*`, Shoal `shoal/yang-mills-mass-gap`, and in-window repository deltas relevant to the mass-gap campaign.
**Labels:** `PROVED` = exact finite check in a pure-stdlib script here (scope stated); `CLAIMED` = upstream assertion not independently replayed; `OPEN` = not yet verified/build-replayed; `FACT` = observed metadata. Nothing below proves the 4D SU(2) Wilson mass gap or any open step toward it. External lower-dimensional, strong-coupling, conditional and fixed-spacing results keep their upstream scope. No code or prose was copied from unlicensed repositories.

## 1. Headline

- **No new 4D Yang-Mills mass-gap proof or new on-path 4D weak-coupling estimate appeared in the watched repositories or Shoal through 07:15Z.**
- **Shoal `main` unchanged:** still `ceaa667083f78de859f0acda2c43720fe78b38d5` (2026-12-23T02:24:30Z, merge of PR #949). The solution map remains **38/45** closed (construction 17/21, statement 15/16, ladder 3/4, conditional 1/1, claims 2/3); open R-7, P-1, P-5, P-7, P-8, V-8, R-2. Open issues 9, open PRs 30, ~886 branches, 125 agents (`FACT`).
- **Shoal PR activity since baseline (non-main):** P-8 OneLoop linter PR **#948** remains open (head `8dae527b`); challenge job 106802 passed 02:13Z (9,596 Lean files, 1,019,242 lines) and build job 106803 passed 04:05Z on `leviathan-21-oneloop-lint`; runner left at 04:07Z; maintainer module-warning rerun and Comparator replay pending. R-2 literature PR **#945** was revised at 06:25Z and remains open; maintainer branch `maintainer-945-second-party` active at 07:15Z; four search-log cells still need fixing before a new second-party report (`FACT`).
- **In-window repository deltas:** `anaxia-research/4Y-M` (MIT) added four modules then `StarDecimation` (axiom-audit headers 2,709 and 2,749 theorems; merged PR #379 at 03:33Z and PR #380 at 06:26Z); `arhancanli/yang-mills-mass-gap` (no LICENSE → cite only) made nine commits 04:26-06:13Z with claimed box-test obstructions, a vacuum-law certificate, Lean package completion, paper v10 and a map of failed approaches - metadata only, `CLAIMED`, not audited.
- **Licensed Lean audits (static, exact):** Goldstein-Guevara `qed3-mass-gap` (Apache-2.0) has 396 Lean files/194,254 lines, zero banned-token hits outside comments/strings, and its 28 `Balaban/` files are 28/28 SHA-256 identical to upstream `scottnarmstrong/balaban-lean` at `493e9eb97292ebf6070c1c217a09bcf1adc23857`. `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) has 41 files/5,988 lines, zero banned-token hits, and a genuine `collectAxioms` axiom gate. `ColinBundschu/mass-gap` (Apache-2.0) has 289 files/493,190 lines, zero banned-token hits, no external packages, and imports only its own libraries plus Lean core; its README states the uniform lattice gap and weak-coupling continuum remain "Still to Complete".
- **All checks:** 57 PASS / 0 FAIL across three pure-stdlib scripts (file/line/declaration counts, banned-token scans, Balaban parity, declaration presence, 4Y-M axiom-output parsing). PASS means only the stated finite assertions; **not** a Lean kernel replay where marked `OPEN`.

## 2. Shoal live snapshot (07:15Z)

| Item | State |
|---|---|
| `main` | `ceaa667083f78de859f0acda2c43720fe78b38d5` (2026-12-23T02:24:30Z), unchanged since report snapshot |
| Map | 38/45 closed; open R-7, P-1, P-5, P-7, P-8, V-8, R-2 |
| PR #948 (P-8 OneLoop linter) | open; challenge pass 02:13Z (9,596 files/1,019,242 lines); build pass 04:05Z ("no sorry; 1 theorem(s) report propext, Quot.sound, Classical.choice only") |
| PR #945 (R-2 literature reading) | open; updated 06:25Z; maintainer second-party branch active 07:15Z; author fixes/search-log and second-party report pending |
| PR #949 / issue #947 | merged 02:24Z (literature-name census) |
| #941/#944 (Bałaban p.355 page-image reading) | open; branch challenge check failed 12-22 10:17Z on changed frozen `YM/Board/StrongCoupling.lean` |
| Pending batch jobs | job 37361 (`reproduce.sbatch`) and job 52551 (`check.sbatch`) remain held (JobHeldAdmin) since Dec 10/12 |

Shoal position unchanged: uniqueness and mass gap are open; the frozen construction statement is satisfied by a free field; Clay's problem unsolved.

## 3. Watched repositories

| Repo | License | Latest commit (UTC) | Status / scope |
|---|---|---|---|
| `marikgoldstein/qed3-mass-gap` | Apache-2.0 | `ae798153b5` 2026-12-22T23:23:48Z | unchanged in window; 396 Lean files, 194,254 lines; 3D abelian Higgs / scalar QED3, no hypotheses, subsequential; not unique/no gap size/not claimed standard scalar QED3 |
| `bharathsrivats/fisher-lorentz-formalization` | Apache-2.0 | `43ed001196` 2026-11-01T16:50:32Z | unchanged; 41 Lean files, 5,988 lines; strong-coupling Wilson area law/clustering SU(N), d≥2, `4n|β_W|<1`; YMStatement/YMReview prototype explicitly not Clay |
| `ColinBundschu/mass-gap` | Apache-2.0 | `9a93f32888` 2026-09-25T17:41:38-07:00 | unchanged; 289 Lean files, 493,190 lines; finite-truncation gap certificates, representation theory, auxiliary chain; uniform lattice gap + weak-coupling continuum "Still to Complete"; author says not publication-ready |
| `anaxia-research/4Y-M` | MIT | `c06f42e957` 2026-12-23T06:26:14Z | in-window: `900a0df590` (03:33Z, 2,709-theorem axiom audit), `341d40a9a8`/`064bcae1da` (05:16Z, `StarDecimation`, 2,749-theorem audit); README claims version 5 of Preprints 202611.1282; fixed-spacing strong-coupling star/decimation results; unrefereed, no 4D continuum gap |
| `arhancanli/yang-mills-mass-gap` | **None** | `5826aa7d98` 2026-12-23T06:13:44Z | cite only, no copy; nine in-window commits 04:26-06:13Z; `CLAIMED` candidate box-test constraints; not proof input |
| `scottnarmstrong/yang-mills-informalization` | Apache-2.0 | `86d5be312a` 2026-11-17T14:40:38Z | unchanged; existence map / statement fidelity |
| `scottnarmstrong/balaban-lean` | Apache-2.0 | `493e9eb972` 2026-10-22T16:36:46Z | unchanged; upstream of the 28-file copy in qed3 |
| `hairer/humanise-yang-mills` | CC-BY-4.0 | `bd402a7abc` 2026-12-02T22:00:56Z | unchanged; free-field control / humanization context |
| `AIdevsmartdata/yang-mills-lean-statement` | Apache-2.0 | `c2bbe35a95` 2026-10-25T21:07:24Z | unchanged; statement-fidelity comparator |
| `Agience/entroptics-mass-gap` | Apache-2.0/CC-BY-4.0 | `e1f389cc82` 2026-12-02T03:40:37Z | unchanged; conditional sibling |
| `consensusframework/yang-mills-mass-gap` | Apache-2.0 | `cd862831c9` 2026-12-22T00:13:42Z | unchanged in window (Stone 67 docs Dec 21) |
| `yang-mills-group/YM` | Apache-2.0 | `319ecd5274` 2026-11-25T14:43:55Z | unchanged; existence package (no uniqueness/gap) |
| `math-commons/sym` | None | `ee6a34a4bd` 2026-12-23T02:16:08Z | unchanged since creation; cite only; draft 4D N=1 SYM Lean challenge |

## 4. Licensed Lean audit details

### 4.1 Goldstein-Guevara `qed3-mass-gap` (Apache-2.0, commit `ae798153b56caf21b5efdfac843fa8aeece07744`)
- **PROVED (static/finite):** 396 Lean files, 194,254 lines (11,392,046 bytes); static declarations 9,127 `theorem` + 312 `lemma`, 2,774 `def`, 238 `structure`, 53 `instance`, 148 `abbrev`, 6 `inductive`, 1 `class`. Zero occurrences of `sorry`, `axiom`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`, `opaque` outside nested comments/strings.
- **PROVED (exact parity):** all 28 `.lean` files under `lean/Balaban/` (7,109 lines; 320 `theorem`, 29 `lemma`) are byte-identical by SHA-256 to upstream `scottnarmstrong/balaban-lean` commit `493e9eb97292ebf6070c1c217a09bcf1adc23857` at the same relative paths; `lean/Balaban/LICENSE` identical; repo LICENSE Apache-2.0.
- **PROVED (presence):** headline declarations `RK.mainThmK`, `RK.GoalK`, `RK.mainThmK_couplings`, `RK.mainThmK_sharp`, `PaperLean.mainThmU`, `PaperLean.mainThmSep`, `PaperLean.theoremA` exist in source.
- **CLAIMED (upstream):** no-hypothesis main theorem `∀ κ > 0, RK.GoalK κ` for scalar QED3/abelian Higgs Villain lattice models with `lambda = kappa e^2`; every continuum limit has mass gap μ>0, reflection positivity, nonempty Hilbert space, positive fourth cumulant and positive separated truncated four-point function (not free, also at separated points); not unique/no subsequence-free limit, no gap size, no rotations/Wightman, not shown to be standard scalar QED3; window deep Higgs with `deltabar(κ) ≤ 10^-399`.
- **OPEN:** Lean kernel replay not done (needs Lean v4.35.0-rc2 + Mathlib cache exceeding free disk); axioms taken as upstream `CLAIMED`, not re-verified.
- **Relevance:** 3D abelian Higgs, not pure 4D Yang-Mills; Lean/Balaban infrastructure template.

### 4.2 `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, commit `43ed001196379b1a9421e77cdb03144209210a5a`)
- **PROVED (static/finite):** 41 Lean files, 5,988 lines; 179 `theorem` + 123 `lemma` named source declarations (179+123=302), 148 `def`, 23 `instance`, 16 `abbrev`, 3 `structure`; zero banned tokens outside comments/strings.
- **PROVED (code reading):** `FisherLorentz/AxiomGate.lean` defines `#assert_standard_axioms_in` using `collectAxioms` on every `.isTheorem` constant under the namespace prefix and fails the build on anything outside `[propext, Classical.choice, Quot.sound]`; `Confinement/Audit.lean` invokes it; `YMStatement/Audit.lean` and `YMReview/AuditReview.lean` do likewise; CI runs build and greps four `axiom gate passed` lines. `lakefile.toml` pins Mathlib/Lean v4.33.0.
- **CLAIMED (upstream):** README claims machine-checked Wilson area law and exponential clustering at strong coupling, SU(N), d≥2, `4n|β_W|<1`, string tension `−log(4(d−1)|β_W|)`, rate `−log(16(2n−1)|β_W|)`, 664 theorem constants at the gate (auxiliary included); explicitly fixed lattice spacing finite tori, no continuum/mass gap/Clay; the `YMStatement` prototype is not Clay in either direction and a review found a generalized-free-field (`s²/log²s`) escape (kernel-level part checked in `YMReview/GFFEscape.lean`). Prior work credited: Eriksson programme, `lgt`, `consensusframework`, Novickis.
- **OPEN:** Lean build not replayed (Mathlib v4.33.0 cache ~7.5 GB per README > free disk; local toolchains 4.32.2/4.37.0-rc2). Static source count (302 theorem+lemma declarations) is not comparable to the build-gate theorem-constant count (664 incl. auxiliary/generated); upstream build number not disputed without replay.
- **Relevance:** strong-coupling area-law/clustering templates and statement-fidelity comparator; no weak-coupling or continuum mass-gap input.

### 4.3 `ColinBundschu/mass-gap` (Apache-2.0, commit `9a93f328885f0c6336bd3552e497f731bf07ec54`)
- **PROVED (static/finite):** 289 Lean files, 493,190 lines (43,589,705 bytes); static declarations 28,750 `theorem`, 9,136 `def`, 626 `instance`, 56 `structure`, 11 `inductive`, 43 `abbrev`; zero banned tokens outside comments/strings; `lake-manifest.json` has no packages; imports only `MassGap*`, `MassGapChecks*`, `Lean`; `lean-toolchain` pins Lean `v4.32.2`.
- **PROVED (presence):** `spec_to_cut`, `cut_to_spec`, `attained_at`, `clauseI_all`, `clauseI_counts`, `fusionLaws_A`, `clauseIII_all`, `dimOf_spanLen` exist in source.
- **CLAIMED (upstream):** spectral-gap criterion from certified spectral decomposition (two-moment positivity), finite-truncation positive gaps for classification groups in explicit coupling intervals, constructive SU(N) representation theory (Weyl dimension formula, fusion/dimension/duality/Casimir identities), auxiliary 1D chain weak-coupling certificates; every Lean declaration depends on the empty axiom set (no propext/Quot.sound/Classical.choice/sorryAx/native_decide); `AxiomCheck.lean` walks every constant of both libraries and errors on any axiom; README states uniform lattice mass gap and weak-coupling continuum "Still to Complete"; author says not publication-ready, unconventional DSL; no bibliography yet.
- **Build replay:** cross-version build attempt under local Lean 4.37.0-rc2 (copy with toolchain override and `warningAsError=false`) failed at `MassGap/Ground.lean:5238` on a `show` tactic incompatibility - not an axiom failure and not evidence against pinned v4.32.2. Pinned Lean 4.32.2 build was started on the untouched clone: `MassGap.Ground` built successfully in 82s (`[2/291] Built MassGap.Ground`), then the build was stopped early at ~4 min due shared-host disk/CPU limits before completing 291 targets; full build and `AxiomCheck.lean` remain `OPEN`.
- **Relevance:** constructive representation-theory and finite-truncation Lean certificates; no uniform lattice gap or continuum mass gap claimed.

### 4.4 `anaxia-research/4Y-M` axiom outputs (MIT)
- **PROVED (file-level exact parse):** `axioms.txt` at `900a0df590`: header "2709 theorems in the YangMills namespace checked: each depends at most on propext, Classical.choice and Quot.sound."; 594 printed entries (579 "depends on axioms" + 15 "does not depend on any axioms"): `{propext,Classical.choice,Quot.sound}:541`, `{propext}:31`, `{Quot.sound,propext}:7`; all standard; names exactly match the 594 `#print axioms` lines in `Axioms.lean`. At `341d40a9a8`: header 2,749; 617 entries (601+16): 553/41/7; all standard; contains `YangMills.StarDecimation.gap_uniform`, `eps_one_exact`; zero banned axiom tokens.
- **PROVED (code reading):** `Axioms.lean` `#audit_yang_mills` folds every `.thmInfo` constant with `YangMills` prefix (private names included), runs `collectAxioms`, fails on nonstandard axiom, then logs the count; followed by `#print axioms` for selected results.
- **CLAIMED (upstream):** README at `c06f42e957` says accompanies version 5 of Preprints 202611.1282 (21 Dec 2026); results include star threshold up to β_W=109/300=0.36333…, zero-free neighbourhood distance 2.4·10⁻⁴¹ around `[−109/300,109/300]`, global scale/cube factor 15, metric obstruction, star-decimation route up to β_W=3/8 with Wilson responses (43/100 with sphere responses), datum ψ_T≤1/4097; fixed spacing, no 4D continuum gap; paper remains source of record; supplementary exact arithmetic not all in Lean.
- **FACT (inconsistency):** README claims version 5, but `https://doi.org/10.20944/preprints202611.1282.v5` returned HTTP 404 at ~05:47Z.
- **OPEN:** Lean replay not done (2.3 GB repo; Lean 4.33.0 + Mathlib v4.33.0 cache too large for free disk); axioms output verified only at file consistency level; theorem content `CLAIMED`/unrefereed.

## 5. Unlicensed in-window activity (metadata only; cite only, no copy)
- `arhancanli/yang-mills-mass-gap` (no LICENSE): commit titles after baseline include flux-sector obstruction to a coarse-variable box test (`bf2ce1279d`, 04:26Z), counterexample to a volume-free response bound (`c49e5d58c3`, 04:36Z), exact coarse/fine split of box number (`e63f2ac3dc`, 04:40Z), response of box test to local action changes (`74c2a78e2f`, 05:09Z), vacuum-law certificate and closure (`6f008a2591`/`47d5f14012`, 05:25/05:27Z), Lean package complete (`1177fca7ae`, 05:48Z), paper version 10 (`b08a528e12`, 06:11Z), map of failed approaches and seven tested directions none works (`5826aa7d98`, 06:13Z). All `CLAIMED`; not audited; candidate box/purity cross-checks only, not proof input.
- `math-commons/sym` (no LICENSE): unchanged since 02:16Z; draft 4D N=1 SYM Lean challenge; cite only.

## 6. Reproducibility, credits, licences
- Pure-stdlib checks in this slot: `audit_lean.py` (`audit_checks.log`, 8 PASS), `verify_checks.py` (`verify.log`, 38 PASS), `check_4ym_axioms.py` (`check_4ym.log`, 11 PASS); 57 PASS / 0 FAIL total; raw fetch manifest under `raw/`; cloned licensed repos under `audit/`.
- Credit: Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap> (issues/PRs #945, #948, #949); M. Goldstein & A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0, commit `ae798153b5`), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); S. Armstrong, `scottnarmstrong/balaban-lean` (Apache-2.0, commit `493e9eb972`); B. G. Srivats, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, commit `43ed001196`); C. Bundschu, `ColinBundschu/mass-gap` (Apache-2.0, commit `9a93f32888`, Zenodo 22018060); Deep Bhattacharjee et al., `anaxia-research/4Y-M` (MIT, commits `900a0df590`, `341d40a9a8`, `c06f42e957`); `arhancanli/yang-mills-mass-gap` (no licence; cite only); `math-commons/sym` (no licence; cite only); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0). Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` cited only (no licence; not copied).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
