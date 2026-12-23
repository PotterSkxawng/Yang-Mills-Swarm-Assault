# report - R1 Red-Team: Opening 34 (UV-OS transfer and Balaban print locks)

**Slot:** report (R1 Red-Team) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` = exact algebra/arithmetic or explicit finite text/logic check in `checks.py`; `QUOTE` = OCR/TeX/source phrase with locator (OCR caveat: publisher-PDF text extracts, not page-image verification); `PROVED-CONDITIONAL` = follows from explicitly named premises; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE`; `OPEN`; `RED FLAG`.

---

## 0. Verdict card (hostile audit)

1. **Opening 34 remains `OPEN`; no breakthrough result is claimed and no Clay/a breakthrough claim.** No analytic gap of Smith's existence/UV-OS chain is closed or refuted here: `E` (Hyp. 10.16 / mass gap), `(I1)`, `(I2)`, the Remark 4.7 line-by-line source reading, literal L10, and all-field/frame E1/Wightman remain `OPEN`. `checks.py` confirms 204 finite textual/exact-algebra assertions, not a 4D Wilson theorem.
2. **New red-team finding (Remark 4.7 wording error, `QUOTE`/`PROVED` text check):** Smith's Remark 4.7 says the literal two-sided bound `(0.31)` is “referred to at two places only” in CMP 119. A strict reading is false: **Theorem 2 (p. 263) and Corollary 3 (p. 264) are both stated “Under the assumptions of Theorem 1”, and the proof of Theorem 2 (Sect. 3, p. 264 ff.) runs under those same assumptions.** Thus the by-reference uses at Theorem 2, Corollary 3 and the proof of Theorem 2 must be included in the source-reading scope (alongside literal displays at Theorem 1 p. 262 and the non-adopted p. 246 alternative). This does not add a new analytic gap, but it corrects the locator sweep and the proposed Remark 4.7 patch (`L4`).
3. **New red-team finding (E± scope, `QUOTE`/`PROVED` text check):** CRE Corollary 3 (p. 264) gives `E±` “independent of `η` and `Γ`, but depending on `g_k`”. The stronger `E±` independence of `k`, `T_η`, `U_k` is **LF2 p. 356** (Theorem 1 and (0.1)), not CRE Corollary 3. Smith's B4 sentence is supported by LF2, not by CRE Cor 3. The `|T_η|` identification is corroborated at OCR level by RG1 p. 258: “the only dependence on `k` is through the volume `|T_η|` corresponding to the scale `η`” (`QUOTE`).
4. **New red-team finding (Lean snapshot, `PROVED` text check):** `BalabanB4.lean` comments claim “Sources, read on the page images:” and record `|T_η| = |T^{(k)}_1|` (claiming CMP 109 p. 258) - author-reported page-image reading, not independently verifiable from the deposited snapshot (no page images in it). Lean's `Hyp` already encodes the Remark 4.7 comparison/summation form (not literal (0.31)) and `7 ≤ κs` is already present; the remaining Lean structural locks are **`0 ≤ βB`** in `BalabanB4.Statement` (`BalabanB4.lean:80`), `Main10_1.B4C.body` (`Main10_1.lean:93`), `UVStability.lean:71,179,262`, `TrajectoryVI.lean:517`, with `Main10_1.lean:238` adding `0 < p.b4c.βB` separately. This corrects any reading that Lean still uses literal two-sided `(0.31)`.
5. **All previously flagged print locks remain unapplied in the current snapshot (L1-L6 below).** This slot delivers text-level patch files in `patches/` (not applied, not Lean-compiled) and a public-doc errata list; `make_patches.py` verified each target string occurs exactly once. Public `ERRATA.md` already notes `0 < β_B ≤ 1/7` and the non-load-bearing `(3.132)`, but public `research/UV_OS_RECONSTRUCTION.md` still has stale `p.248` and the old two-place-only description (`L7`).
6. **report..262 exact algebra/locators independently reproduced and one refinement checked.** `R1(1/7)=15/49`, `R2(1/7)=15/64`; exact admissible root `γ_c²=0.496761889593…` for `C_{κ}=32/9, θ_B=1` (sharper than the conservative fourth-root bound); `β_B>0` feasible for every `β_B∈(0,1/7]`, `β_B=0` impossible; conditions are sufficient but not sharp (report earlier working reports exact witnesses reproduced); window `n_0=8` counterexample to extending the lower-bound window reproduced (deficit `1/4` at `m=7`, equality at `m=8`). **Uniformity caveat (integrated from report):** `γ=O((log L)^{-1/2})`, `h_1 ≥ 4.9 c_G log L+2E`; there is no L-uniform `γ` or `h_1`, and Smith's order is fixed `L` then `γ` then `h,N,ℓ` (with `β_B` to be fixed before `γ`). No claim of volume/depth uniformity beyond Smith's stated fixed-`L` form is made.
7. **External audit (`FACT` metadata; no Lean replay):** local cached primary metadata independently parsed: an external public claim October tree pin `319ecd5274241200b27bb5b143a59133fd670ea6` has **9,477 `.lean` files / 9,508 blobs** under `submissions/openai-20261028/submission` (10,260 entries there; 10,600 tree entries; 9,564 `.lean` total); README states Wightman QFT from Wilson lattice for every simple compact group, **not** unique infinite-volume limit and **no mass gap**; Apache-2.0. Shoal #8 (V-2) separates real-Landrun isolation from macOS development mode and records second-party rerun; Shoal #11 (V-5) records Alpöge-Sussman build of 12,589 modules (~9 h 54 m), standard axioms `[propext, Classical.choice, Quot.sound]`, SU(2), one observable, subsequence, no mass gap; Alpöge-Sussman **no licence → cite only**. Goldstein-Guevara `qed3-mass-gap` tree: **396 `.lean` files including 28 `lean/Balaban/` files** (Apache-2.0; `balaban-lean` Apache-2.0); “no `sorry`, no hypotheses, standard axioms” is the README/author claim (not replayed here), and the result is 3D abelian Higgs/scalar QED3, **not pure 4D YM**. bharathsrivats `fisher-lorentz-formalization` is Apache-2.0 cached README: area law at strong coupling, zero `sorry`, axiom gate, **not the gap**. None supplies Smith's `E`, `(I1)`, `(I2)` or Remark 4.7 print check.

---

## 1. New red-team findings (detail + exact locators)

### 1.1 Remark 4.7 “two places only” is misleading: Theorem 2 and Corollary 3 inherit `(0.31)` by reference

- `QUOTE` (CRE = CMP 119 `cre.txt`): line 446/448, p. 262: “Theorem 1. There exist constants … if the sequence of coupling constants {g_k} … satisfies the inequalities … (1.0.33), then the sequence of densities {ρ_k} … satisfies all the inductive assumptions.” Literal `0.33` occurs exactly twice in the whole extract: line 56 (p. 246, non-adopted second `ε_0` choice) and line 448 (Theorem 1, p. 262); literal `0.31` count is **0** in CRE.
- `QUOTE`: line 456, p. 263: “Theorem 2. **Under the assumptions of Theorem 1** there exists a constant E_x independent of j,k,Ω,{Ω_j},{Λ_j},T …”. Line 510, p. 264: “Corollary 3 (Ultraviolet Stability). **Under the assumptions of Theorem 1** there exist constants E_−, E_+ independent of η and Γ, but depending on g_k …”. Line 514, p. 264: “3. The k+1-st Renormalization Transformation and the Proof of Theorem 2”.
- `PROVED` (finite text/position checks, `checks.py` §A): page-header markers place Theorem 1 between the p. 262 and p. 263 headers; Theorem 2, `(2.44)-(2.46)` and OCR `(2 46)`/`κo^7` between the p. 263 and p. 264 headers; Corollary 3 after the p. 264 header. Therefore Smith's `sec03.tex:562-565` phrase “referred to at two places only” is true only for **literal displays** (if one counts the p. 246 non-adopted alternative), not for the hypothesis itself: Theorem 2, Corollary 3 and the proof of Theorem 2 all use the assumptions of Theorem 1 by reference.
- **Red-team consequence:** The remaining source-reading gap is larger than “check the proof of Theorem 2 for lower-half uses”; it includes the statements of Theorem 2/Corollary 3 and the whole of Sect. 3 of CRE under the Theorem-1 assumption list. This is a wording/scope correction to Remark 4.7, not a refutation of its reading.
- **E± independence (`QUOTE`):** CRE Cor 3 has `E±` depending on `g_k`; LF2 p. 356 prints the sentence “with the constants `E_-, E_+` independent of `fe` [=k], `Tη`, `U k`” immediately after (0.1) between page markers 356 and 357. Smith's `(B4)` `E_\pm` clause cites `[Theorem~1 and (0.1)]{Bal89b}` - supported by LF2, not by CRE Cor 3. Also RG1 p. 258 (lines 244-246) says the only dependence on `k` is through the volume `|T_η|` corresponding to scale `η`; this corroborates the `T_η` reading at OCR level.
- **Action:** `patches/smith_sec03_locks.diff` modifies Remark 4.7 wording exactly for this; see `PATCHES.md` L4.

### 1.2 Lean snapshot: what is and is not still locked

- `PROVED` (text checks): `the working archive` lines 5-21 comment “Sources, read on the page images:”, record `|T_η| = |T^{(k)}_1|` with locator “CMP 109 (1987) p. 258”, and say the coupling exponent `κ*` is the `κ_0 ≥ 7` of CRE p. 263. Its `structure Hyp` (line 55) encodes comparisons `g_n ≤ (1+β_B)√(n−m) g_m`, `g_m ≤ (1+β_B)g_n` and summation `∑_{j≤n} g_j^{κ_s} ≤ θ_B g_n^{κ_s−6}` - i.e. **the Remark 4.7 form, not literal (0.31)**. `7 ≤ κs` is already in `BalabanB4.lean:80` and `Main10_1.lean:93`. The remaining structural lock is `0 ≤ βB`: present in `BalabanB4.lean:80`, `Main10_1.lean:93`, `UVStability.lean:71,179,262`, `TrajectoryVI.lean:517`; `Main10_1.lean:238` separately assumes `0 < p.b4c.βB`. `Main10_1.lean:29-30` itself notes `β_B=0` fails (s03:eq:gammaUV).
- **Author-reported page-image claim:** the comment says Smith read page images for the Balaban sources; prior audits correctly state *they themselves* did not view page images and the OCR displays are garbled. `checks.py` treats the comment as `QUOTE` (author claim), not independent page-image verification. No page images are present in the snapshot.
- **Action:** `patches/lean_betaB_lock.diff` flips `0 ≤ βB` to `0 < βB` in the four files (text-level only; **not compiled**; downstream calls may need `le_of_lt` or removal of the redundant separate hypothesis in `Main10_1`). `PATCHES.md` L6.

### 1.3 Public-repo stale locators/errata suggestions (read-only audit)

- `PROVED` (string checks): `the public repository/research/UV_OS_RECONSTRUCTION.md` still says (line 41, 175) “the literal (0.31) occurs only in a non-adopted alternative ε_0 on p.248 (Smith cites p.246)” and “page discrepancy p.246 vs 248”; our p. 246 bracket check plus report/257/261 fixes this: **p. 246, not p. 248**. Lines 14/41/175 also describe only the literal two-place sweep and miss CRE Theorem 2 / Corollary 3 by-reference inheritance; they say “no human print line-by-line verification” which remains true for this slot and should be kept.
- `research/UV_OS.md:10` says “59 text/locator + 37 algebra” while `:133` and `checks.log` say 59 + 36 = 95 (report P8); `:32` cites RG1 Theorem 2 as p. 260, should be **p. 259**. Public `ERRATA.md` line 37 already has β_B>0; no public errata note exists for the Lean `0 ≤ βB` lock or the Remark 4.7 by-reference point.
- These are **suggestions for the integrator**; no the public repository file was edited here.

---

## 2. Integrated verified findings (report..262) and independent replication

| Item | Status / locator | Independent report check |
|---|---|---|
| CRE `0.33` count 2, lines/bytes p. 246 & p. 262; `0.31` count 0 | `QUOTE`; p. 246 is the non-adopted second `ε_0`; first formula adopted | PASS (§A): counts, line numbers, header order p246 < sentence < p247 < p248 |
| CRE (2.6) p. 255, “`βo>0` can be chosen arbitrarily small”; (2.7)-(2.9) pp. 255-256; (2.44)-(2.46), `κo^7` p. 263 | `QUOTE` (OCR displays garbled; labels/prose legible) | PASS (§A): header brackets p255/p256/p263/p264 and position checks |
| CRE Theorem 2 p. 263; Corollary 3 p. 264; both under Theorem 1 assumptions; Cor 3 E± depend on g_k | **new** `QUOTE` | PASS (§A): positions and quoted phrase |
| LF2 (CMP 122 II): `0.31` once p. 355; Theorem 2 proof unpublished p. 355; E± independent of k,Tη,U_k p. 356; `take β0=1/7` p. 389 | `QUOTE` | PASS (§A): positions p356 < sentence < p357; p389 bracket; counts |
| RG1 (CMP 109): Theorem 2 SU(2) on **p. 259** (not 260); `(0.31)` once; proof deferred; T_η volume passage p. 258 | `QUOTE`; p. 260 is a stale locator in `research/UV_OS.md:32` | PASS (§A): header p259 < Theorem 2 < header p260; T_eta passage p258 |
| PBG (CMP 99): no Corollary 3.7; Cor 3.5/3.6/3.8 and Theorem 3.7 exist; Thm 3.12 covariant-Laplacian exception; `(3.132)` printed without proof; Thm 3.15 constants d,L only | `QUOTE`; `(3.132)` non-load-bearing after O1 reroute | PASS (§A): string counts/context checks |
| RG2 (CMP 116): Lemma 1 analytic `(U,J,B)` product, absolute constants; cites (63) and “absolute constant instead of E0” | `QUOTE`; OCR formulas (1.36)/(1.43) garbled; complex-`B` residual `(A1-C)` if strict print-only | PASS (§A) on present phrases; no formula-level claim |
| Exact `(4.28)` constants `R1=β(2+β)`, `R2=R1/(1+β)^2`; `β_B∈(0,1/7]` feasible; `β_B=0` fails; exact `γ_max*` root `t^2(t+C_κ)=θ_B`; witness `A_L=3/2,E=1/100,C1=1e-14,β=1/7,κ=8,θ=1,γ=1e-5` | `PROVED` exact rational; `C_κ=32/9`; `γ_c²=0.496761889593…` | PASS (§B): table 1/7…1e-6, identity grid, witness all conditions t=1..64, exact bisection root width <1e-12, feasible β grid |
| Sufficient conditions not sharp (report earlier working reports; `g_*²=1/h_1`; band lower bound `A_L/2·m−2E`) | `PROVED` exact witnesses | PASS (§B): report Smith second fails & sharp holds; report Smith first fails & sharp holds |
| Band-only `n_0` window witness report: `A=1,E=1,D'=7/2,γ=1/2,h=6,N=10,n0=8` | `PROVED` for band system; third bound fails m=1..7, equality m=8, deficit 1/4 at m=7 | PASS (§B): sequence `[9,…,6]`, band all pairs, exact fail/equality/deficit |
| L-threshold/uniformity report: `D'γ²≤15/49 ⇒ γ=O((log L)^-1/2)`, `h1≥(49/10)c_G log L+2E` | `PROVED` algebra; caveat recorded | integrated (`PROVED` algebra; no L-uniform γ claim) |
| UV-OS dependency edges: Thm 1.1 no E1/E4; E4 coord needs E only; E1 scalar needs E+(I2) via thm:euclidean(ii)→F3/Ward; Wightman scalar `D0/H0` needs E+(I2); all-field/frame E1 open | `PROVED-CONDITIONAL` on E, I2; premises `OPEN` | PASS (§C): TeX label/phrase checks in sec01, sec07, sec09, sec10; full proof not line-audited here beyond prior report |
| Print-lock state: B1 missing `Bal85v`; B2 over-broad cites+C^-1 clause; B4 literal two-sided (0.31); `κ_*>6` in TeX; γ-before-β_B; HD=0 wording; Lean `0 ≤ βB` | `PROVED` current snapshot has these; patches prepared | PASS (§C): all lock strings present exactly as expected; `make_patches.py` replacements unique |
| `β_B>0`/Remark 4.7 status | `PROVED-CONDITIONAL` on OCR printed sources (β_B>0) / **reading itself `PROOF SKETCH WITH GAPS` / source-reading `OPEN`** | Reaffirmed; no upgrade to page-image verification |

**OCR limits.** These are publisher-PDF OCR/markdown extracts (`cre.txt`, `lfr2.txt`, etc.), not page images; formulas `(2.6)-(2.9)`, `(0.31)`, `(2.44)-(2.46)` are OCR-garbled. Our checks verify labels, surrounding legible prose, occurrence counts, and page-header brackets only. A human page-image/line-by-line audit of CRE (including Theorem 2/Corollary 3/Sect. 3) and LF2 remains `OPEN`.

---

## 3. Print-lock patch package (delivered; not applied to shared files)

See `PATCHES.md` and `patches/*.diff` for full before/after text and caveats. Summary:

| Lock | File / locator | Repair in patch |
|---|---|---|
| L1 | `sec03.tex:136-138` B1 cites `Bal85b` only | add `Bal85v` (VAR, CMP 102, 277-309; RG1 ref [15]) |
| L2 | `sec03.tex:146-154` B2 blanket `3.1-3.12` + `Cor 3.5-3.8`; literal `C^{-1}` walk clause | narrow to Theorems 3.1-3.4, 3.7, 3.9-3.11 & Cor 3.5, 3.6, 3.8; note Thm 3.12 exception not used; route `C,C'` inverse decay to `s03:lem:ops(O1)` |
| L3 | `sec03.tex:213-218` B4 literal two-sided (0.31); `:606` γ before β_B; `:2672-2675` `κ_*>6` vs printed `κ₀≥7` | B4 in Remark 4.7 comparison/summation form; fix `0<β_B≤1/7`, `κ_*≥7`, `θ_B>0` before γ; `κ_*≥7` |
| L4 | `sec03.tex:559-566`, `:590-597` Remark 4.7 “two places only” and scope | literal vs by-reference occurrences (Thm 2 p.263, Cor 3 p.264, Sect. 3 proof); record LF2 p.356 E± independence; keep line-audit caveat |
| L5 | `sec03.tex:1247` `HD=0 at stationary backgrounds` | `at critical backgrounds with zero current` |
| L6 | `BalabanB4.lean:80`; `Main10_1.lean:93`; `UVStability.lean:71,179,262`; `TrajectoryVI.lean:517` `0 ≤ βB` | flip to `0 < βB`; **not Lean-compiled**; downstream elaboration may need `le_of_lt`/redundant-hypothesis cleanup |
| L7 | `research/UV_OS.md:10,32`; public `research/UV_OS_RECONSTRUCTION.md:14,41,175` | doc errata: p.260→259, p.248→246, add Thm2/Cor3 by-reference note; check count 36 algebra |

These lock fixes are formal/statement-level. Even with all applied and the OCR `β_B>0` and Remark 4.7 reading granted, `E`, `(I1)`, `(I2)`, all-field/frame E1, sharp-time fields and literal L10 remain `OPEN`.

---

## 4. External audit (integrating report; local cached metadata, no external Lean replay)

1. **an external public claim October package (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0).** `FACT` independently parsed from `the working archive` and `gh_ym_commit.json`: commit date 2026-11-25T14:43:55Z; tree 10,600 entries; `submissions/openai-20261028/submission` has 10,260 entries including **9,477 `.lean` files** and **9,508 blobs** (9,564 `.lean` total in tree). `QUOTE` (`ym_readme.md`): assessment says the submission constructs a relativistic QFT satisfying Wightman axioms as a scaling limit of four-dimensional Wilson lattice gauge theory for any simple compact group; “It does not prove that the infinite-volume limit is unique or that there is a mass gap.” `QUOTE` (README): “The recorded macOS verification mode does not provide Linux/Landrun isolation.” **Shoal #8 (V-2)** page saved: separates real Landrun isolation from Mac development mode, requires a second-party rerun on a separate machine, and states a rerun shows Lean accepts the formal statement, which alone does not say “Yang-Mills”; committee says neither unique infinite-volume limit nor mass gap. **Use:** existence comparison/statement-fidelity/verification protocol only; **no input to E/H1/H2/P or Remark 4.7**.
2. **Alpöge-Sussman (cite only; no licence; do not copy files).** Shoal #11 (V-5) saved page: SU(2) only; main theorem `YangMills.wilson_subsequence`; one observable (“the renormalized Lagrangian density”); subsequence; independent build of 12,589 modules ~9h54m; axioms `propext`, `Classical.choice`, `Quot.sound`; no mass gap. Existing 12,591 Lean files (report). **No bearing on E/I1/I2/Remark 4.7.**
3. **Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0).** Tree parsed: **441 entries, 396 `.lean` files, 28 `lean/Balaban/` files**; repo pushed 2026-12-22T23:23:48Z. README (`QUOTE`): 396 files, about 194,300 lines, no `sorry`, only axioms `propext`, `Classical.choice`, `Quot.sound`; proof without hypotheses; reuses 28 unchanged files of Scott Armstrong's `balaban-lean` (Apache-2.0). **Status:** “no sorry/no hypotheses/standard axioms” is README/author claim, not independently replayed by report (no Lean build or `#print axioms` audit here); 3D abelian Higgs / scalar QED3, not pure 4D YM; README itself asks “Is the theory actually scalar QED3? It is not shown”; does not claim uniqueness, gap size, scattering. **Use:** methodology/Lean infrastructure (Balaban block-average formalization in 3D Higgs window) only; no 4D gap input.
4. **Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0).** Repo metadata license Apache-2.0; description “Lean 4 formalization (in progress) of Balaban's low-temperature renormalization group for O(N) spin models”. The 28 files embedded unchanged in `qed3-mass-gap` are credited to Armstrong; no independent build here.
5. **bharathsrivats `fisher-lorentz-formalization` (Apache-2.0).** report lead triage cache: machine-checked Lean 4 Wilson area law for SU(N) and Fisher-Lorentz identities, axiom gate, zero `sorry`, `YMStatement`/`YMReview` prototype explicitly not the Clay problem. **Author/README claims, not replayed here; strong-coupling area law, not mass gap.**
6. **Context (report verified):** no new external estimate closes or directly bounds `E`, `(H1)`, `(H2)`, or `P`; all conditional reductions (Smith, One Cube, v4, da Silva, arhancanli, etc.) retain open inputs; 3D/2D results (Francescato, Aronow-Lopatto, Misumi, Piazza-Shen, Nissim, Shen) are not 4D proofs; rStation/AI-generated claims and full-claim flood are unverified. See `the working archive` §0-§8 and `external_research/HANDOFF.md` for full credit list.

---

## 5. Reproducibility

```sh
cd [redacted]/yang-mills/the working archive
python3 make_patches.py    # regenerates patches/ read-only from Smith snapshot
python3 checks.py > checks.log 2>&1   # 204 PASS / 0 FAIL, exit 0
```

`checks.py` is pure stdlib (hashlib/json/re/fractions). It reads only OCR extracts, Smith TeX/Lean, report cached raw metadata/triage, and the public repository docs read-only. It verifies: §A 60+ OCR page/header/count/quote checks; §B exact rational `R1/R2` table & identity, witness all conditions, bisection `γ_c` root, feasibility grid, `β_B=0` failure, earlier working reports sharp slacks, `n_0=8` band witness; §C TeX/Lean lock state and OS dependency phrases; §D external tree counts/licenses/Shoal quotes/README phrases and patch deliverables. `checks.log` is the actual run output.

**What checks do not prove:** OCR ≠ page images; text presence ≠ theorem truth; exact algebra ≠ actual Wilson estimate; patch text ≠ Lean compilation; external README claims ≠ independent replay.

---

## 6. OPEN / blockers

- `OPEN`: human page-image/line-by-line audit of CRE including Theorem 2, Corollary 3 and Sect. 3 proof, plus LF1/LF2; exact formula content of CRE (2.6)-(2.9), (0.31), (2.44)-(2.46), RG1 (0.31) (OCR garbled).
- `OPEN`: `E` (Hyp. 10.16 ⇔ positive mass gap), `(I1)`, `(I2)` (IB / residual-`R_ν` OPE with coincident subtractions), nonscalar/frame E1 extra `(SD)`/frame Ward/`(AN)`, all-field/sharp-time Wightman, literal L10 and its tail/coefficient inputs.
- `OPEN`: finite smallness conditions in Balaban Bal88b/Bal89b not written out by Smith; no L-uniform `γ`/`h_1` (fixed-`L` quantifier caveat); constants' uniformity in volume/depth/h is only as stated in Smith.
- `BLOCKER for patch application`: shared Smith TeX/Lean files treated read-only here; integrator/owner must review and apply `patches/*.diff`; Lean edits uncompiled, downstream proof terms may need `le_of_lt`/hypothesis cleanup.
- `NOT CLOSED / RED FLAG`: Clay problem remains unsolved; no breakthrough result is claimed; do not cite any external 3D or conditional reduction as 4D SU(2) Wilson proof.

---

## 7. Credits

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5), saved HTML in `the working archive`; verification protocol/mode separation/statement scope.
- **an external public claim**, 2026 Yang-Mills Lean construction package, archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (`submissions/openai-20261028/submission`), Apache-2.0; related `an external public claim-YM-20261028` at `3456e5e`.
- **L. Alpöge and E. Sussman**, `Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (no licence file; cite only; no files copied).
- **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap`, `paper/mass_gap_abelian_higgs_3d.pdf`, Hexagon `2611.00321v2`, `2611.00369v2` (Apache-2.0 / CC-BY-4.0); **S. Armstrong**, `scottnarmstrong/balaban-lean` (Apache-2.0, 28 files reused in qed3).
- **Bharath G. Srivats**, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; area law/Fisher-Lorentz Lean; not gap).
- **T. Bałaban**, CMP 119 (1988) 243-285, CMP 122 (1989) 355-392, CMP 109 (1987) 249-301, CMP 99 (1985) 389-434, CMP 116 (1989), CMP 102 (1987) 277-309 & 255-275; OCR extracts from `the working archive`; primary-page citations only, no copyrighted files copied.
- **A. T. Smith**, Zenodo `24094979` (2026-11-09, single version, CC-BY-4.0); TeX/Lean snapshot in `the working archive`; internal prior audits report, report, report..262.
- **KITP Yang-Mills Working Group** statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); **Clay Mathematics Institute** Yang-Mills page (Unsolved, accessed via report raw).
- Other external credit lines as in `the working archive` §7 and §8 (rStation, Francescato Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0, Misumi arXiv:2612.00849, Shen arXiv:2611.39042, Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, Yi Yu Zenodo 25530047, arhancanli, etc.); none used as 4D proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
