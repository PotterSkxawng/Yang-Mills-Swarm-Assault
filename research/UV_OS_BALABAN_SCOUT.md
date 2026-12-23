# report - Scout: Opening 34 (UV-OS transfer and Balaban print locks)

**Slot:** report (S Scout, Opening 34) · **Wave:** report · **Date:** 2026-12-23
**Scope:** scout internal and external state for Balaban 1982/1984-88 primary-text locators, `β_B`, `(B4)`, Remark 4.7, OS `E1`/`E4` edges, `E_±` independence, and formal/print locks; integrate verified report external findings; propose top attacks. No shared files, `the public repository`, or other slots edited.
**Evidence:** `audit.py` → `audit.log` (pure Python 3 stdlib; **99 PASS / 0 FAIL**); `PRINT_LOCK_PATCHES.md` (proposed TeX/Lean edits, not applied). OCR extracts read from `the working archive` (`cre.txt`, `lfr2.txt`, `rg1.txt`, `rg2.txt`, `pbg.txt`); Smith TeX/Lean read from `the working archive`; external synthesis from `the working archive` + `PUBLIC_SURVEY.md` (snapshot 2026-12-23 04:20Z, their 97 checks).
**Labels:** `QUOTE` = OCR/TeX text with locator; `PROVED` = exact finite algebra/check here; `PROVED-CONDITIONAL` = follows from named premise/reading; `PROOF SKETCH WITH GAPS`; `FACT/CLAIMED` external = observed metadata/author claim in report snapshot; `OPEN` = not established here. OCR-only checks are not human page-image checks. Nothing below proves a new estimate for 4D SU(2) Wilson; Clay remains `OPEN`.

---

## 0. Bottom line

1. **State of Opening 34 is unchanged in substance: `OPEN`/conditional; formal print locks remain unfixed in the target TeX/Lean snapshots.** Fresh audit confirms every claimed Balaban locator at OCR level and re-proves the UV-transfer algebra; no new analytic gap or closure found (`PROVED` checks; source-reading remains `PROOF SKETCH WITH GAPS`).
2. **`E_±` independence is print-supported at OCR level, and this is not a new open point.** LF2 p. 356 (CMP 122 II) states `E_-, E_+ independent of k, T_η, U_k` immediately after (0.1) - stronger than CRE Cor. 3 p. 264 (`independent of η and Γ, but depending on g_k`). This supports Smith (B4)'s “`E_\pm` independent of `k`, the torus and the configuration” clause. Scope: density bound `e^{E_\pm|T|}` only; no finite-size defect, no volume-uniform `L^∞`/RG remainder, no mass-gap input. (Independently found in report/258/262; confirmed here.)
3. **`β_B` lock is a statement-lock, not an analytic obstruction.** `β_B > 0` is printed as prose (CRE p. 255: “`β_0>0` can be chosen arbitrarily small”; LF2 p. 389: parenthetical “take `β_0=1/7`”). Algebra is feasible for every `β_B>0` and fails at `β_B=0` (`PROVED`, exact fractions). But Smith `sec03.tex:213-215` Theorem 4.1(B4) still literally assumes the two-sided `(0.31)` while §4.6 uses `β_B∈(0,1/7]`; and Lean `BalabanB4.lean:80` + `Main10_1.lean:93` still state `0 ≤ βB`, despite `BalabanB4.Hyp` having been patched to (2.6) comparisons + summation. `PRINT_LOCK_PATCHES.md` gives exact replacement wording and the 13-occurrence/12-file Lean patch map.
4. **Formula-level print lock stays `OPEN`.** OCR verifies labels and prose for CRE (2.6)-(2.9) pp. 255-256, RG1 (0.31) p. 259, and LF2 p. 389, but the displayed formulas are garbled in the shared OCR; no page image/text-layer check was obtained here. Remark 4.7's own text calls its reading `not a printed statement`, so keep `PROOF SKETCH WITH GAPS` at line-audit level and `PROVED-CONDITIONAL` once the reading + `β_B∈(0,1/7]` are granted.
5. **OS `E1`/`E4` dependency edges re-checked in TeX.** `E1` assumes `Hypothesis 10.16` (`E`, mass gap) and routes via `thm:euclidean(ii)` (scalar sector; uses `thm:ward` which explicitly assumes input `(I2)`); `E4` uses `thm:mass-gap(iii)` for coordinate directions `e=±e_i`, using only translation invariance + `B_4` covariance beyond `E`; Wightman `Thm 11.5` is scalar `D_0` on `H_0` only and explicitly disclaims spatial-coincidence restrictions and sharp-time individual fields. Unconditional `E1`/`E4` remain `OPEN`.
6. **report external findings give no new input to `E/H1/H2/P` or these print locks.** Relevant templates only: Goldstein-Guevara 3D abelian Higgs `qed3-mass-gap` (Apache-2.0; 396 Lean files, ≈194,300 lines, reported no sorry/standard axioms/no hypotheses) reusing Armstrong `balaban-lean` (Apache-2.0; RG/block-average in progress), bharathsrivats `fisher-lorentz-formalization` (Apache-2.0; strong-coupling Wilson area law, not gap), an external public claim Oct package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; no uniqueness/mass gap), Shoal #8/#11 (protocol; free field satisfies frozen statement). All 3D/existence/comparator `CLAIMED`; not 4D proofs.

---

## 1. Primary-text locator table (fresh checks; `QUOTE` / OCR caveat)

Hashes (SHA-256, full in `audit.log`): CRE `54548a53…b13fe4`; LF2 `044e9ec6…101ae6`; RG1 `e9d52580…f6fbea`; RG2 `3145eee6…e61d2d`; PBG `2e892ac3…379378`. Page numbers reconstructed from running headers: markers found CRE 42, LF2 35, RG1 52, PBG 45 (monotone ranges verified).

| Item | Locator (recomputed) | OCR legibility | Status |
|---|---|---|---|
| CRE `β_0>0` arbitrary-small sentence | p. 255, offset 31667 | legible prose | `QUOTE`; supplies `β_B>0` existence |
| CRE (2.6) label/formula | p. 255, offset 31646 | label legible; formula garbled (`> β0)g n,(2.6)`) | `QUOTE` label/prose only; formula `OPEN` at page-image level |
| CRE (2.7)-(2.9) | pp. 255-256 | labels/positions verified; displays garbled | same |
| CRE (2.44), (2.45), (2.46) | all p. 263 | labels/prose verified; displays garbled | same |
| CRE literal `0.33` count | 2: pp. 246, 262 | legible | p. 246 non-adopted `ε_0`; p. 262 Thm 1 |
| CRE literal `0.31` count | 0 | - | citation label mismatch confirmed |
| CRE Cor. 3 `E_-, E_+` independent of `η, Γ`, depending on `g_k` | p. 264, offset 54012 | legible | `QUOTE` (weaker dependence kept) |
| LF2 Thm 2 proof “has not been published yet” | p. 355, offset 2168 | legible prose | `QUOTE`; second-order proof/ L10 stays `OPEN` |
| LF2 `E_-, E_+ independent of k, T_η, U_k` | p. 356, immediately after (0.1) | OCR `£ _ , E+ independent of fe, Tη, U k`; prose legible | `QUOTE` OCR; stronger than CRE Cor. 3; supports B4 clause |
| LF2 `0.31` count | 1, p. 355 | label legible | confirms citation-label mismatch |
| LF2 “take `β_0=1/7`” | p. 389 | legible prose, parenthetical example | `QUOTE`; not theorem/boundary |
| RG1 Thm 2 and (0.31) | **p. 259**, not 260 | Theorem prose legible; display garbled | `QUOTE`; locator nit confirmed |
| RG1 Thm 2 proof deferred | p. 259 | “A proof ... in a separate paper” | `QUOTE`; L10/Theorem 2 proof `OPEN` |
| PBG (3.116)/(3.117) | pp. 418/419 | labels present | `QUOTE` |
| PBG (3.132) “write only bounds” context | pp. 422-423 | legible context; no proof there | `QUOTE`; bypass via Smith Lem 4.22(O1); `(3.132)` non-load-bearing |
| PBG Thm 3.12 / Thm 3.15 / (3.187) | p. 423 / p. 432 | legible | `QUOTE`; Thm 3.12 has covariant-Laplacian exception; Thm 3.15 bound `B_0 e^{-δ_0|y-y'|}` |
| RG2 (1.34) analyticity domain | RG2 §1 | OCR `… x {B:\B\<ε ιgk-1 on Y}`: B-factor has no complex superscript; U-config space does | `QUOTE` OCR caveat; confirms residual `(A1-C)` for complex-B holomorphy; supports report note |
| Smith `sec03.tex` (B4) two-sided `(0.31)` | lines 213-218 | TeX legible | current formal defect |
| Smith Remark 4.7 self-description | lines 558-598; `This is a reading … not a printed statement` | TeX legible | reading confirmed |
| Smith §4.6 `β_B∈(0,\frac17]` | line 2673 | TeX legible | matches LF2 admissible example |
| Smith Prop. 4.30 conditions | lines 2679-2730 (`s03:eq:gammaUV`, `compare`, `oldR`, `031`) | TeX legible | algebra re-proved |
| Smith `β_B=0` failure sentence | lines 4006-4009 | TeX legible | first condition `D'γ^2≤0` impossible |

---

## 2. `β_B`, (B4), Remark 4.7, and exact algebra (`PROVED`)

**Exact checks (`audit.py`, 99 PASS total; UV-transfer subset all exact `Fraction`):**
- `R1(β)=(1+β)^2−1=2β+β^2`, `R2(β)=1−(1+β)^{-2}=R1/(1+β)^2`; both positive for `β∈{1/7,1/10,1/100,1/1000,1e−6}`.
- First comparison identity `(1+β)^2 t − (1+R1(β)t)=t−1≥0` for integer `t∈{1,2,3,7,25}`.
- Second comparison `(1+β)^2(1−R2(β))=1`, so `2Eγ^2≤R2(β)` implies `g_m≤(1+β)g_n`.
- Summation factor `g^κ+C g^{κ−2}=g^{κ−6}(g^6+C g^4)` checked for `κ=8,9`.
- Explicit strictly feasible rational `γ^2=min(1e−10, R1/(2D'), R2/(4E), θ/(4(1+C)))>0` for every tested `β` and sample `D'=3/2, E=1/4, C=1/5, θ=1/10`; so **`β_B=1/7` is not an algebraic boundary**, every `β_B>0` is feasible. At `β_B=0`, `R1=R2=0`, first condition `D'γ^2≤0` impossible for `D'>0, γ>0` (`PROVED`; grid check).
- Sharp window threshold `n_0=⌈8E/A_L⌉`: lower bound `½A_L m−2E≥¼A_L m` holds for `m≥n_0` and fails at `m=n_0−1` for three sample rational pairs (`PROVED`; confirms report sharp-window defect is `O(1)`, not growing).

**Interpretation (`PROVED-CONDITIONAL` on reading):** Smith Prop. 4.30 derives (2.6), summation, upper half of `(0.31)` every step, lower half on windows `≥n_0` from the band of Thm 4.8 and `β_B∈(0,1/7]`. Remark 4.7 is explicitly a reading of the CRE/LF1/LF2 proofs, not a printed sentence; OCR supports every stated locator and the `β_0>0`/`1/7`/`E_±` prose, but not the garbled displays. No line-by-line sweep of every CRE/LF1/LF2 estimate exists; residual `PROOF SKETCH WITH GAPS`.

**Formal lock status (new snapshot counts):** Lean `BalabanB4.Hyp` already uses comparisons `(2.6)` + summation (`comp`, `summ` fields), but `BalabanB4.Statement` line 80, `Main10_1.B4C.body` line 93 and mirrored existentials (`Extensive1.lean:339`, `UVStability.lean:262`) still assert `0 ≤ βB`; 13 textual `0 ≤ βB` occurrences across 12 files. Smith TeX (B4) still literal two-sided bound. Proposed patch in `PRINT_LOCK_PATCHES.md` (`0 < βB ∧ βB ≤ 1/7`, restate B4 via comparisons/summation/window; citations CRE p. 255, LF2 p. 389). This is bookkeeping/statement fidelity, not a new analytic hypothesis.

---

## 3. OS `E1`/`E4` and Wightman dependency edges (`QUOTE` + TeX checks)

- **Smith Theorem 1.1 (“Existence”)** block (`sec01.tex`, 6,223 chars) contains `(E2)` (reflection positivity), `(E3)` (symmetry), translation + `B_4` covariance, local fields/Hilbert space; it contains **no `(E1)` or `(E4)`** (`PROVED` text check).
- **`E1` scalar:** `sec10.tex:194-198` `(E1)` assumes `Hypothesis 10.16` (`E`) with rate `m>0`; routes to `thm:euclidean(ii)` on scalar sector `D_0`, which needs gap `F4` and `F3` Ward identity (`sec07.tex:2690-2691`, `thm:ward` explicitly assumes input `(I2)`) to get `K=0`/`SO(4)` covariance. So `E + (I2) ⇒ E1_scalar` (`PROVED-CONDITIONAL`); nonscalar/frame `E1` additionally needs unproved `(SD)`, frame Ward, frame `(AN)` (`OPEN`).
- **`E4`:** `sec10.tex:200-211` uses `thm:mass-gap(iii)` for coordinate direction `e=±e_i`; `sec09.tex:4803…` mass-gap statement says coordinate directions use only translation invariance and `B_4` covariance beyond `Hypothesis 10.16`. Thus `E ⇒ E4_coord(rate m)` (`PROVED-CONDITIONAL`); no `(I2)` needed. Non-coordinate directions/arbitrary words need `E1`/rotation covariance (`OPEN`).
- **Wightman reconstruction:** `sec10.tex:447-471` `Thm 11.5` assumes `Hypothesis 10.16` and reconstructs scalar `D_0` on `H_0`; `sec10.tex:582-583` explicitly: “neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields.” Standard all-field Wightman remains `OPEN`.
- **Net:** unconditionally `E1`, `E4`, all-field Wightman all remain `OPEN`; the only open analytic gateways are `E` (mass gap ⇔ Hyp. 10.16) and `(I2)` (plus extra frame assumptions). report confirms external packages do not supply them.

---

## 4. External findings integrated from report (snapshot 04:20Z; `FACT` counts / `CLAIMED` results)

| Source & credit | What report verified | Bearing on Opening 34 |
|---|---|---|
| **an external public claim Oct package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; `submissions/openai-20261028/submission`) | 9,477 Lean files / 9,508 blobs, 97.5 MB; Wightman QFT from 4D Wilson lattice for every simple compact G; README/committee: **no unique infinite-volume limit, no mass gap**; KITP 3rd/4th statements; Shoal free-field control shows public statement is satisfied by scalar generalized free field | Existence/statement-fidelity comparison only; not `E`, `(I2)`, Remark 4.7, all-field `E1/E4`; `RED FLAG` if cited as closure |
| **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0) | 3D abelian Higgs / scalar QED3: small-coupling Higgs window, subsequential continuum + reflection positivity + Hardy gap, non-free 4-pt; Lean 4.35.0-rc2, 396 files ≈194,300 lines, reported no sorry/standard axioms/no hypotheses; uses Balaban 1982, BIJ 1985, `balaban-lean` | 3D, not pure 4D YM; reusable block-average/OS→gap Lean architecture and non-free control; not a print-lock fix |
| **S. Armstrong `balaban-lean`** (Apache-2.0) | Reused by Goldstein-Guevara; O(N) spin-model RG in progress | Candidate formalization template for Balaban block-average lemmas; no 4D YM gap theorem |
| **bharathsrivats `fisher-lorentz-formalization`** (Apache-2.0) | Lean 4 machine-checked Wilson area law + exponential clustering, SU(N), all d≥2, `4n|β_W|<1`, 664 theorems, zero sorry, axiom gate; YMStatement/Review prototype explicitly not Clay | Strong-coupling only; reusable Lean templates; not weak-coupling gap / B4 / Remark 4.7 |
| **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); snapshot 02:33Z | Verification protocol: isolated Linux compose rerun + second-party rerun; mode separation (real Landrun vs dev); full Alpöge-Sussman build 12,589 modules ~9h54m, axioms `propext/Classical.choice/Quot.sound`, SU(2), one observable, subsequential, no mass gap; frozen statement satisfied by free field; never say “half solved”; `verify` green can check nothing | Consumer-chain/statement-fidelity protocol for any public claim here; **no gap input** |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, no copying) | 12,591 Lean files; SU(2), subsequential, one renormalized Lagrangian-density observable, OS axioms, AF, optional Witten reconstruction; authors say not vetted; promised stronger/all-group Lean not in commit | Statement comparison only; no `E/I2` input |
| **Smith** Zenodo `24094979` (CC-BY-4.0; updated 2026-12-04) | Conditional construction; gap on Hypothesis 10.16; `D_N(h;ℓ0)≤2/137` open; Lean companion | Matches our `OPEN` status; unrefereed external |
| **Other external items** (rStation #2/#4/#10/#11/#20, Francescato 3D SU(2), Grover arXiv:2611.07400, arhancanli, da Silva, One Cube, v4, Yi Yu, etc.) | As catalogued in report §§4-6: strong-coupling/finite-box/purity/conditional only; full-claim flood unverified | No new estimate for `E/H1/H2/P`; candidate cross-checks only |

**Bottom line from report:** no external development through 2026-12-23 04:20Z closes the Clay problem, proves a 4D pure-YM mass gap, or discharges any Balaban print lock; all external items above are `CLAIMED`/metadata until independently replayed (not done here).

---

## 5. Top three concrete attacks

1. **Formal statement-lock patch (cheap, closes formal defect).** Apply `PRINT_LOCK_PATCHES.md`: rewrite Smith `sec03.tex` Theorem 4.1(B4) to the comparisons (2.6)+(2.7)-(2.9)+summation plus `0<β_B≤1/7` (cite CRE p.255, LF2 p.389; keep Remark 4.7 “reading” caveat); change Lean `0 ≤ βB` → `0 < βB ∧ βB ≤ 1/7` in `BalabanB4.Statement`, `Main10_1.B4C.body`, `Extensive1.lean:339`, `UVStability.lean:262`, update tuple plumbing and rebuild. No new analytic content; removes mismatch between statement and Prop. 4.30.
2. **Page-image / publisher-text-layer line audit (only path to clear `OPEN` formula-level print lock).** Obtain human-readable images or PDF text layer of CRE p. 255 (2.6)-(2.9), RG1 p. 259 (0.31), LF2 p. 389, compare to Smith's `s03:eq:compare` and Prop. 4.30; sweep uses of the literal lower half of (0.31) in CRE/LF1/LF2 if resources allow. Until then keep Remark 4.7 `PROOF SKETCH WITH GAPS` and do not describe OCR as confirming formulas.
3. **Dependency-edge proof-mining for OS `E1`/`E4`/Wightman.** Treat the three edges separately: (a) `E ⇒ E4_coord` (only mass-gap seed `E` missing); (b) `E+(I2) ⇒ E1_scalar` (needs gap + Ward `(I2)`); (c) all-field `E1` + Wightman needs extra `(SD)`, frame Ward/AN, spatial-coincidence restrictions, sharp-time fields. Assign attacks to `(I2)`/`(I1)`/`E` and frame assumptions; do not accept external 3D/existence packages as closing these. Optionally audit `balaban-lean` for reusable formal pieces (block-average estimates/OS→gap) but keep 3D abelian-Higgs scope explicit.

---

## 6. Files, submission status, limitations

- `the working archive` (this report); `audit.py` (stdlib checker, 99 PASS/0 FAIL); `audit.log`; `PRINT_LOCK_PATCHES.md` (proposed TeX/Lean patches, not applied); `explore_ocr*.py` scratch locator helpers (non-load-bearing).
- Public submission: attempted via `the release process/submit_public.py --wave report --slot report` (private inbox only; `the public repository` untouched). Final status recorded below after command; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.
- **Limitations:** all Balaban primary checks are OCR text extracts, not human page images; no Lean rebuild performed; external results are from report snapshot, not independently replayed; exact algebra checks symbolic/rational model constants only; no quantitative `γ` for actual Smith constants.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
