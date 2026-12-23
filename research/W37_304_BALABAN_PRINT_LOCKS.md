# UV-OS transfer and Balaban print locks: primary-text locator audit and exact β_B bounds (report)

**Status:** audit / statement-lock report. Nothing here proves a 4D SU(2) Wilson mass gap or resolves the Clay problem. All dependence edges below are conditional; `E` (Smith Hypothesis 10.16), `(I1)`, `(I2)`, all-field E1/Wightman, and literal L10 remain **OPEN**.

**Primary inputs audited (read-only):** publisher-PDF OCR text extracts of Bałaban, *Comm. Math. Phys.* **98** (1985), **99** (1985), **102** (1985), **109** (1987), **116** (1988), **119** (1988), **122** I-II (1989); A. T. Smith, Zenodo `24094979` (DOI `10.5281/zenodo.24094979`, 9 Nov 2026), source snapshot `sec01/sec03/sec07/sec08/sec09/sec10.tex` and Lean companion `lean_src/Existence/*.lean`; external survey and Shoal issue snapshots. The 1982 Bałaban paper was not locally available and is not claimed audited here.

**Labels:** `QUOTE` = preserved in the cited OCR extract or TeX/Lean file (OCR extract is not a human page-image check); `PROVED` = exact algebra/arithmetic or elementary logic checked here; `PROVED-CONDITIONAL` = from explicitly named inputs/readings; `PROOF SKETCH WITH GAPS`; `OPEN`; `CLAIMED` = author assertion; `RED FLAG`.

---

## 1. Bottom line

1. **Exact occurrence/page re-audit passes at OCR-extract level.** In CMP **119** (`cre.txt`): literal `0.33` occurs **exactly twice**, on **p.246** (non-adopted second `ε0` choice) and **p.262** (Theorem 1 hypothesis `(1.0.33)`); literal `0.31` occurs **0 times**. `(2.6)` and “βo>0 can be chosen arbitrarily small, if g is sufficiently small” are on **p.255**; `(2.44)`, OCR `(2 46)` and “for κo^7 and g sufficiently small” are on **p.263**; Theorem 2 “Under the assumptions of Theorem 1” is on **p.263**. In CMP **122 II** (`lfr2.txt`): Theorem 1, “has not been published yet” and literal `0.31` are on **p.355**; “with the constants £ _ , E+ independent of fe, Tη, U k” (`E_-,E_+` independent of `k,T_η,U_k`) is on **p.356**; “take β0 = 1/7” is on **p.389**. CMP **122 I** has neither `0.31` nor `0.33`.
2. **The `β_B>0` and `(B4)` statement locks remain unapplied in the current Smith TeX/Lean snapshot.** Theorem 4.1(B4) (`sec03.tex:213-228`) still literally assumes the two-sided bound `(0.31)` and does not state `β_B`; §4.6 (`sec03.tex:2673`) uses `β_B∈(0,1/7]`; the exponent is still `κ_*>6` (`sec03.tex:2674`) whereas printed CMP 119 p.263 says `κ0≥7`. In Lean, `BalabanB4.lean:80` (`Statement`), `UVStability.lean:262` (`trajectory_v`) and `Extensive1.lean:339` (`extensive_balaban`) still assert `0 ≤ βB` existentially; no file in `lean_src/Existence` states `βB ≤ 1/7`. Downstream lemmas carry `hβB : 0 ≤ βB` (13 occurrences of `0 ≤ βB` in 11 files: 3 existential + 10 hypotheses); `Main10_1.lean:184,238` and `MGw_8.lean:123` add `0 < βB` separately.
3. **`E_±` independence is primary-text-supported at OCR level** by CMP 122 II p.356 and is cited by Smith's (B4) for “`E_\pm$ independent of $k$, the torus and the configuration” (`sec03.tex:226-227`, citing CMP 122 II Theorem 1 and (0.1)). Smith's `BalabanB4.lean:5-16` docstring states the sources were “read on the page images” and records CMP 122 p.355 (0.1), CMP 109 p.258, CMP 119 pp.255-256, p.246 and p.263 with `κ0≥7` (`CLAIMED` as to page images; not independently image-checked here). **Scope (`PROVED`):** (0.1) is an extensive density bound `χ_k exp[−g_k^{-2}A(U_k)−E_-|T_η|] ≤ ρ_k ≤ exp[E_+|T_η|]`; it gives no finite-size defect `D_N≤2/137`, no endpoint comparison, no volume-uniform `L∞`/RG remainder, and no gap. Earlier statements that E± torus-independence is unverified are superseded.
4. **E1/E4 dependency edges re-verified:** `E ⇒ E4` (coordinate directions, rate `m>0`, **no (I2)**); `E + (I2) ⇒ E1` scalar (`D_0`, noncoincident tests `S_{n,≠}`), via `F3` (stress-tensor Ward identity, `thm:ward`, which assumes input `(I2)`); nonscalar/frame E1 needs additional `(SD)` two-frame, Ward on frame lists and `(AN)` on frame lists (`OPEN`); Wightman Theorem 11.5 is scalar `D_0` on `H_0` only, conditional on `E+(I2)`, with no sharp-time fields or restriction across spatial coincidences.
5. **External context:** the an external public claim October package (`yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; 9,477 Lean files) gives formal per-component existence/OS fragments with **no unique infinite-volume limit and no mass gap**; it uses its own RG and supplies none of Smith's `β_B`, Remark 4.7, `(I1)`, `(I2)`, `E`, E1/E4/Wightman inputs. Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs; 396 Lean files, no `sorry`, standard axioms; reuses `scottnarmstrong/balaban-lean`, Apache-2.0) is not 4D pure YM. `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) is strong-coupling area law/exponential clustering, not a weak-coupling gap. Shoal issue #941 is an open external route requesting a page-image reading of CMP 122 II printed p.355 (PR #944 awaiting/failing checks in the snapshot); our OCR independently brackets that sentence at p.355 and the `E±` sentence at p.356, but this is OCR, not a human page-image check.

---

## 2. Primary-text locator table (OCR extracts, page-header bracketed)

| Paper / extract | Item | Page | Label |
|---|---|---|---|
| CMP 119 (`cre.txt`) | second (non-adopted) `ε0` uses `(0.33) [I]`; first choice adopted | **246** | `QUOTE` (confirms p.246, not p.248) |
| CMP 119 | Theorem 1 hypothesis `(1.0.33)` | **262** | `QUOTE` (literal `0.33` #2) |
| CMP 119 | literal `0.31` | **0 occurrences** | `QUOTE` count |
| CMP 119 | `(2.6)`, “βo>0 can be chosen arbitrarily small, if g is sufficiently small” | **255** | `QUOTE` (OCR garbles displayed LHS) |
| CMP 119 | `(2.7)`, `(2.8)`, `(2.9)` contexts | **255-256** | `QUOTE` locators only |
| CMP 119 | `(2.44)`, OCR `(2 46)`, “for κo^7 and g sufficiently small” | **263** | `QUOTE` (literal `(2.46)` OCR-garbled) |
| CMP 119 | Theorem 2 “Under the assumptions of Theorem 1” | **263** | `QUOTE` |
| CMP 122 II (`lfr2.txt`) | Theorem 1 hypothesis (interval `]0,γ]`, sufficiently small positive γ; OCR renders γ as `y`), “has not been published yet”, literal `0.31` | **355** | `QUOTE` |
| CMP 122 II | (0.1) density bound `χ_k exp[-g_k^{-2}A(U_k)-E_-|T_η|] ≤ ρ_k ≤ exp[E_+|T_η|]` | **355** | OCR-garbled display; constants sentence p.356 |
| CMP 122 II | `E_-,E_+` independent of `k,T_η,U_k` | **356** | `QUOTE` |
| CMP 122 II | “take β0 = 1/7” | **389** | `QUOTE` |
| CMP 122 I (`lfr1.txt`) | `0.31` / `0.33` | **0 / 0** | `QUOTE` count |
| CMP 109 (`rg1.txt`) | Theorem 2 + `(0.31)` + separate-paper sentence | 259 | `QUOTE` |
| CMP 109 p.258 | `|T_η|=|T^{(k)}_1|` notation (recorded in Smith Lean docstring) | 258 | `CLAIMED` |
| CMP 116 (`rg2.txt`) | formula (63) reference and uniform `½E0` | 21 | prior locator kept |
| CMP 99 (`pbg.txt`) | `(3.132)` printed without proof; Thm 3.12 Δ-Laplacian exception | 422 / 423 | `QUOTE`; (3.132) non-load-bearing via Smith Lemma 4.22(O1) |
| CMP 102 (`uv3.txt`) | “generalized random walks” after (63) | 272 | prior locator kept |

**Limits:** page headers are `NNN T. Balaban` on even pages and `Convergent Renormalization Expansions for Lattice Gauge Theories NNN` / `Large Field Renormalization NNN` on odd pages. OCR drops some headers in CMP 122 II (gaps between 375→377 and 382→384) but not at pp.355-356 or 389-390. Displayed equations `(2.6)`-`(2.9)` and `(2.46)` are OCR-garbled; only legible sentences and label occurrences are verified. No human page-image audit is claimed.

---

## 3. Exact `β_B` / `γ` algebra (`PROVED`)

With `u_k=g_k^{-2}`, `D'=1.5 A_L+2E>0`, `κ≥7`, `θ_B>0`, `β_B>0`, put `R1=β_B(2+β_B)=(1+β_B)^2−1` and `R2=1−(1+β_B)^{-2}=R1/(1+β_B)^2`. Exact values: `β_B=1/7 → R1=15/49, R2=15/64`; `1/8 → 17/64, 17/81`; `1/10 → 21/100, 21/121`; `1/100 → 201/10000, 201/10201`; `1/1000 → 2001/1000000, 2001000/1002001`; `10^{-6} → 2000001/10^{12}, 2000001/1000002000001`. Both positive iff `β_B>0`; at `β_B=0` both vanish and `D'γ²≤0` has no `γ>0` solution (Smith's own proof, `sec03.tex:4003-4010`). The exact admissible interval for `γ` (fixed other constants) is `(0,γ_max*]`, with `γ_max*` the minimum of `e^{-10}, γ_B, 1/(2√E), √(R1/D'), √(R2/(2E)), γ_c, γ_C, γ_*`, where `γ_c²` is the unique positive root of `t²(t+C_κ)=θ_B`, `C_κ=2^{κ/2+1}/(A_L(κ−2))`, and `γ_C` enforces `C_1γ²(1+\log(1/γ))^{20}≤A_L/2`. Exact rational witness re-verified: `A_L=3/2, c_G=1/2, log L=3, E=1/100, D'=227/100, β_B=1/7, κ=8, θ_B=1, C1=10^{-14}, γ=10^{-5}` (`C_κ=32/9`); all comparisons hold exactly for every `t=n−m∈{1,…,64}`, and the power-sum identity `g^κ+C_κ g^{κ−2}=(g²+C_κ)g^{κ−2}` holds identically. The printed chain `(2.6)` matches with the explicit intermediate step `1+D'g_n²t ≤ (1+D'g_n²)t ≤ (1+β_B)²t` (difference RHS−LHS `= t−1≥0`).

**Quantifier/order lock:** `γ` is chosen in §3.2 before `β_B` is fixed in §4.6; fixing `β_B=1/7` (admissible by CMP 122 II p.389) or fixing `β_B` before `γ` and including (4.28) in the smallness list repairs this. At fixed `β_B`, `D'γ²≤R1` gives `γ=O((\log L)^{-1/2})` (no all-`L` uniform `γ`).

---

## 4. E1/E4 dependency edges (verified in current TeX)

```
E := Hypothesis 10.16 (terminal clustering/mass gap; equivalent to Δ_⊥>0, thm:rate sec09)
E -> thm:mass-gap(iii) -> E4 coordinate e=±e_i, rate m>0          [no (I2)]
E + (I2) -> F3 = thm:ward canonical contact K=0 -> thm:euclidean(ii) -> E1 scalar D0 on S_{n,≠}
E + (I2) + E1 + E0'/E2/E3 -> Wightman Thm 11.5 on H0 (scalar D0 only)
E + (I2) + (SD two-frame) + Ward(frame lists) + (AN)(frame lists) -> E1 nonscalar/frame [assumptions OPEN]
```
Locators: `sec10.tex:104` Proposition 11.2 (items use labels `(E\arabic*)`; statements of E1/E4 in proof `sec10.tex:194-211`); E1 proof uses `Theorem~\ref{thm:euclidean}(ii)`; E4 proof uses `Theorem~\ref{thm:mass-gap}(iii), for the coordinate direction e`; `sec08.tex:981` `thm:euclidean` assumes Hypothesis terminal for (ii)-(iv) and says it enters only through `F4`; proof `sec08.tex:1096` uses `F3` and `s08:annulus`; `F3` (`sec08.tex:958-964`) is the stress tensor of `thm:ward`; `thm:ward` (`sec07.tex:2690-2696`) assumes input `(I2)`/increment-birth bound; nonscalar case (`sec08.tex:998-1005`) assumes `(SD)` for two frame insertions, contact `K` in the frame slot and `(AN)` on frame+scalar lists (`OPEN`); Ward is stated only for scalar-sector lists. Wightman `sec10.tex:447-471`; scope caveat `:581-583` (“neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields”).

---

## 5. Print-lock register and proposed fixes

| # | Lock (current snapshot) | Evidence | Minimal fix |
|---|---|---|---|
| L1 | `(B4)` literal two-sided `(0.31)`, no `β_B>0` | `sec03.tex:213-228`; `sec01.tex:81-84` says used via Remark 4.7 | Restate B4 hypothesis in Remark 4.7 form: comparisons (2.6) with `β_B∈(0,1/7]`, consequences (2.7)-(2.9), summation; cite CMP 119 p.255 and CMP 122 II p.389 |
| L2 | `κ_*>6` vs printed `κ0≥7` | `sec03.tex:2674`; CMP 119 p.263 | Set `κ_*=7` (or 8); Lean already requires `7 ≤ κs` |
| L3 | Remark 4.7 lacks explicit `β0>0`/`β0=1/7`/CMP 122 II p.356 `E±` locators | `sec03.tex:558-598` | Add locators and keep “not a printed statement” honesty |
| L4 | `γ` fixed before `β_B`; (4.28) not in §3.2 γ-list | `sec03.tex:606-616`, `:2673`, `:2681-2687` | Fix `β_B=1/7` (or before `γ`); include (4.28); record `γ=O((log L)^{-1/2})` |
| L5 | Lean existential `0 ≤ βB` in three statements; no `βB ≤ 1/7` | `BalabanB4.lean:80`, `UVStability.lean:262`, `Extensive1.lean:339` | Change the three conjuncts to `0 < βB` (preserves tuple arity); optional `≤1/7` |
| L6 | Downstream `0 ≤ βB` style inconsistency | 13 occurrences in 11 files; 3 separate `0 < βB` in `Main10_1`/`MGw_8` | No soundness bug where `h1` present (`h1`+`γ>0`+`D'>0` forces `β_B>0`); propagate `0<βB` after L5 |
| L7 | `(B1)` missing `Bal85v`; `(B2)` range/`C^{-1}` walk clause/Thm 3.12 exception; `(B3)(b)` packaging; `HD=0` wording | `sec03.tex:136-154,168-190,1247` | Apply report P1-P10; bypass `(3.132)` via Smith Lemma 4.22(O1) |
| L8 | OCR-only formula content; no human page-image check; Shoal #941 open | OCR extracts; Shoal issue #941 snapshot | Page-image checklist: CMP 119 pp.246,255-256,262-263; CMP 122 II pp.355-356,389 |
| L9 | Stale shared docs (p.260→p.259; 37→36 algebra count; E± note) | `research/UV_OS.md`, `research/BALABAN_BRIDGE.md` | Fix locators/counts; add E± p.356 sentence + scope caveat |

No shared files were edited; proposed patches are in the private slot. None of this changes any open input: `E`, `(I1)`, `(I2)`, all-field/frame E1 and contacts, all-field Wightman, literal L10 remain `OPEN`; Clay problem `OPEN`.

---

## 6. Credits

- T. Bałaban, CMP **98** (1985) 17-51; **99** (1985) 75-102, 389-434; **102** (1985) 255-275, 277-309; **109** (1987) 249-301; **116** (1988) 1-22; **119** (1988) 243-285; **122** (1989) 175-202, 355-392.
- A. T. Smith, Zenodo `24094979`, DOI `10.5281/zenodo.24094979` (CC-BY-4.0), “Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean”.
- an external public claim, 2026 Yang-Mills Lean construction package, `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (`submissions/openai-20261028/submission`; Apache-2.0). Shoal, `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8, #11, #941. L. Alpöge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only; do not copy).
- M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); S. Armstrong, `scottnarmstrong/balaban-lean` and `yang-mills-informalization` (Apache-2.0); B. G. Srivats, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); Hairer et al., `hairer/humanise-yang-mills` (CC-BY-4.0).
- report global external survey and prior earlier working reports/report..262 audits (internal campaign records) for locator reconciliation.

**Reproduce:** in the private slot, `python3 checks.py > checks.log` (pure Python 3 stdlib, 94 checks: 93 facts + exact algebra; read-only inputs).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
