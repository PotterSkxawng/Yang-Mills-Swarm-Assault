# report - B3 Breach Audit: UV-OS Transfer and Balaban Print Locks

**Slot:** report (Opening 34, role B3 Breach-Constructive/Adversarial) · **Date:** 2026-12-23
**Deliverables:** `REPORT.md`; `audit_breach.py` (pure Python 3 stdlib); `audit.log`; `patches/` (7 unified diffs); `work/` (patched copies, for inspection only).

**Labels:** `QUOTE` = source text with locator (OCR/text-extract level, not a human page-image check); `PROVED` = exact/elementary check here; `PROVED-CONDITIONAL` = from explicitly named premises/readings; `PROOF SKETCH WITH GAPS`; `COUNTEREXAMPLE`; `NUMERICAL`; `OPEN`; `RED FLAG`.

---

## 0. Verdict card

| Item | Breach-audit verdict | Evidence (in `audit.log`) |
|---|---|---|
| Primary OCR locator ledger (CRE CMP 119, LF1/LF2 CMP 122, RG1 CMP 109, RG2 CMP 116, PBG CMP 99) | **Reproduced independently**; no new occurrence of literal `(0.31)/(0.33)` outside the known two CRE pages. `QUOTE` | CRE `0.33` = 2 hits, lines 56/p.246 and 448/p.262; CRE `0.31` = 0; LF2 `0.31` = 1 (Thm 1 p.355), `0.33` = 0; LF1 = 0/0; RG1 `0.31` = 1 (p.259). `(2.6)` p.255, `(2.44)-(2.46)` p.263, LF2 `β0=1/7` p.389. |
| `β_B > 0` print lock | `PROVED-CONDITIONAL` on CRE p.255 + LF2 p.389 (OCR); **formal lock still unfixed** in Smith TeX/Lean. Patch drafted. | `sec03.tex:214-215` still assumes literal two-sided `(0.31)`; `sec03.tex:606` fixes `γ` before `sec03.tex:2673` defines `β_B∈(0,1/7]` and `κ_*>6`; Lean `BalabanB4.Statement:80`, `Main10_1.B4C.body:93`, `UVStability.trajectory_v:262`, `Extensive1:339` use `0 ≤ βB`; `exists_rgflow:238` and `MGw_8.RGIn:123` separately assume `0 < p.b4c.βB`. |
| **New adversarial finding: Lean lock is a real statement gap, not only cosmetic** | `PROVED` (exact toy model) that `∃β_B≥0 Statement(β_B)` does **not** imply `∃β_B>0 Statement(β_B)`. | `Hyp(b)` grows with `b`; `Statement(b)=∀histories∈Hyp(b),P` is decreasing in `b`. Toy `Hyp(b): g_0≤(1+b)g_1`, `0≤g_1≤1`, `P:g_0≤1`: `Statement(0)` true, `Statement(b)` false for every `b>0` (witness `g_1=1,g_0=1+b/2`). Exact rational checks for `b=1/7,1/1000,1/10^9`. |
| Remark 4.7 UV-transfer reading | `PROOF SKETCH WITH GAPS` at line-audit level (unchanged); exact property list matches Smith Prop. 4.30. No printed theorem. | `sec03.tex:558-598` says "not a printed statement", cites p.246/p.255/(2.46)/`n_0`, discusses missing lower half. OCR displays of `(2.6)` and `(2.46)` are garbled → exact formula/powers need page images; no new breach. |
| `E_±` independence lock | `QUOTE` p.356: `E_+,E_-` independent of `k,T_η,U_k`; **residual reading caveat**: sentence does not explicitly state independence of the coupling sequence/depth/history, which Smith/Lean `∀ histories` needs. | LF2 p.356 sentence verified (OCR `independent of fe, Tη, U k`); letters "sequence/history/depth" absent. CRE Cor. 3 instead says constants depend on `g_k` (p.263). |
| Print lock `κ_*≥7` | **New minor lock**: Smith `sec03.tex:2674` says `κ_*>6`; printed CRE p.263 says `(2.46)` for `κ_0≥7` (OCR `for κo^7`). Patch changes to `κ_*≥7`. | `audit.log` §A/§B; Lean already has `7 ≤ κs` in `BalabanB4.Statement`. |
| E1/E4 dependency edges | **Verified in TeX**; unconditionally `OPEN`; E1 scalar `PROVED-CONDITIONAL` on `E+(I2)`, E4 coordinate on `E`. | Thm 1.1 block (`sec01.tex:79-178`) has E0′,E2,E3, no E1/E4; OS Prop (`sec10.tex:103-151`) puts E1/E4 only after `Assume Hypothesis terminal`; E1 proof → `thm:euclidean(ii)` (`sec10:197`) → `thm:ward` needs `(I2)` (`sec07:2690`), `(SD)`/frame Ward/`(AN)` for frame lists (`sec08:998-1014`); E4 → `thm:mass-gap(iii)` coordinate (`sec10:204`); Wightman (`sec10:446-471`) scalar `D_0`/`H_0` only, explicitly disclaims spatial coincidences/sharp-time fields (`sec10:582-583`). |
| E1/E4 independence witnesses | `PROVED` / `NUMERICAL` illustrations rechecked. | Repaired B4-covariant Gaussian `C_m(t,x)=e^{-m(|t|+|x_1|+|x_2|+|x_3|)}` (report repair of report Lemma A): all 384 `B_4` elements preserve `S_1`; fails O(4) (`S_1(1,0,0,0)=1≠2=S_1(1/2,1/2,1/2,1/2)`) so E1 fails while E0/E2/E3/B4/gap/E4 hold. Massless scalar `1/(4π²|x|²)` has E1 but no exponential clustering (E4 fails). |
| Actual 4D SU(2) Wilson mass gap | **OPEN. No Clay/top-tier/a breakthrough claim.** | All missing inputs (`E`, `(I1)`, `(I2)`, source line-audit of Remark 4.7, all-field/frame E1, all-field Wightman) remain open. |

---

## 1. Independent primary-text audit (OCR/text-extract level)

`audit_breach.py` §A recomputes page brackets from running-head lines in the archived publisher-PDF OCR/text extracts (`the working archive`); hashes printed in `audit.log`. **These are OCR extracts, not human page images.** Conclusions:

- **CRE (CMP 119, `cre.txt`):** literal `0.33` occurs exactly twice, at line 56 (alternative `ε_0`, **p.246**, phrase "coming from the inequality (0.33)" followed by "The first choice is simpler" / not adopted) and line 448 (Theorem 1 hypothesis `(1.0.33)`, **p.262**); `0.31` occurs 0 times. `(2.6)` and the sentence "where n>m, and βo>0 can be chosen arbitrarily small, if g is sufficiently small" are on **p.255**; `(2.8),(2.9)` nearby pp.255-256. `(2.44)`, `(2.45)`, OCR `(2 46)` and "Similarly, taking … in (2.44), and summing" are on **p.263**; OCR text there has `for κo^7 and g sufficiently small`. Corollary 3 (p.263) says constants `E_-,E_+` are "independent of η and Γ, but depending on g_k".
- **LF2 (CMP 122 II, `lfr2.txt`):** literal `0.31` occurs once, inside Theorem 1's restatement (p.355); `0.33` zero times. Theorem 2's proof "has not been published yet" (p.355). Sentence on **p.356** after `(0.1)`: `with the constants £ _ , E+ independent of fe, Tη, U k` (OCR for `E_-,E_+ independent of k,T_η,U_k`). "take β0 = 1/7" on **p.389**, with OCR `-(l/4)`; exact arithmetic `1−2/(1+1/7)=−3/4` confirms `l` is OCR for `3`.
- **LF1 (CMP 122 I):** no `0.31`/`0.33`. **RG1 (CMP 109):** one `(0.31)` on **p.259**; Theorem 2 on p.259 has proof deferred to a separate paper ("not been published yet" per LF2).
- **Residual OCR caveat:** the displayed formulas `(2.6)`, `(2.7)-(2.9)`, `(2.44)-(2.46)` are garbled in OCR. The transcription `g_n ≤ (1+β_0)√(n−m)g_m`, `g_m ≤ (1+β_0)g_n` is readable in Smith's Lean docstring claimed "read on the page images" (`BalabanB4.lean:52-58`) and matches the prose + (2.7)-(2.9) consequences, but **cannot be re-derived from this OCR extract alone**. Label: `PROOF SKETCH WITH GAPS` pending page-image/line check; not a new defect.

---

## 2. Print locks and exact patch drafts (written only in this slot)

No shared files edited. Exact unified diffs are in `patches/`; patched copies in `work/`; `audit_breach.py` §F checks each anchor is unique, generates the diffs, and verifies the patched tokens. **Patches are static drafts, not Lean-compiled here** (only `lean_src` sources, no Lake project/toolchain manifest in the slot inputs; `lake`/`lean` binaries exist but the project is absent). They are proposed for review by the integrator/Smith.

1. **`patches/smith_sec03_B4.patch`** (Smith `paper_src/gen/sec03.tex`):
   - rewrites Theorem 4.1(B4) to fix `β_B∈(0,1/7]`, `κ_*≥7`, `θ_B>0` and assume the Remark 4.7 comparison (2.6)/summation (2.44)-(2.46) properties instead of literally assuming two-sided `(0.31)`;
   - adds p.356 locator to the `E_±` citation;
   - appends to Remark 4.7 the p.356 sentence, with the explicit caveat that history/sequence/depth dependence is a theorem-statement reading requiring a line check;
   - moves the definition of `β_B,κ_*,θ_B` before `Fix γ with` (quantifier order), and changes `κ_*>6` to `κ_*≥7`.
2. **`patches/lean_BalabanB4.patch`**, **`lean_Main10_1.patch`**, **`lean_UVStability.patch`**, **`lean_Extensive1.patch`**: change `0 ≤ βB`/`0 ≤ c.βB` to strict positivity at the five producer/restatement sites, and repair the two direct `hyp_of_flow` calls with `(le_of_lt hβB)` (`Main10_1.lean:178`, `UVStability.lean:280`).
3. **`patches/lean_Main10_1_full.patch`**, **`lean_MGw_8_full.patch`**: full lock-clean version - remove the separate `(hβB : 0 < p.b4c.βB)` hypothesis from `Main10_1.exists_rgflow`, remove the `hβB` field/argument from `MGw_8.RGIn`, and obtain positivity from `p.b4c_spec`. This makes the main Lean theorem depend on (B4) alone rather than on an extra named positive-`β_B` input.

### 2.1 Why the Lean `0 ≤ βB` is a genuine statement defect (`PROVED`)

Write `Hyp(b,g)` for the (B4) comparison/summation hypotheses with constant `b`, and `Statement(b)=∃consts…, 0≤b ∧ ∀g(Hyp(b,g)→Concl(g))` (same for `b>0`). Since `Hyp(b,g)` is monotone increasing in `b` (`(1+b)` on RHS of comparisons), the set `S(b)` of histories satisfying `Hyp(b)` increases with `b`; hence `Statement(b)=∀g∈S(b),Concl(g)` is **decreasing** in `b`. Consequently:
- `Statement(0)` implies `Statement(b')`? No - `b'>0` requires the conclusion on the larger set `S(b')`, so `Statement(0)` does **not** imply it.
- `∃b≥0 Statement(b)` is equivalent to `Statement(0)` (the easiest form), and is strictly weaker than `∃b>0 Statement(b)` in general. Exact toy model in `audit.log` §D: domain `0≤g_1≤1`, `Hyp(b):g_0≤(1+b)g_1`, `P:g_0≤1`; `Statement(0)` true, `Statement(b)` false for every `b>0` (history `g_1=1,g_0=1+b/2`).
- In Lean this is material: `Main10_1.exists_rgflow:238` and `MGw_8.RGIn:123` assume `0 < p.b4c.βB` separately because `B4C.body` only gives `0 ≤ c.βB`; the printed CRE p.255/LF2 p.389 supply positive `β_B` (with an explicit example `1/7`), so the fix is a formal statement-lock patch, not a new analytic hypothesis.
- Separately, abstract `Hyp(0)` is not empty: constant `g=1/10`, `θ_B=10` satisfies the summation condition for `n≤8` (`audit.log` §D). Smith's Prop 4.30 still cannot use `β_B=0` because `D'γ²≤0` is impossible for `γ>0`; both facts are consistent.

### 2.2 `E_±` independence residual (`PROOF SKETCH WITH GAPS`)

LF2 p.356 gives the torus/step/configuration independence missing from report (`independent of k,T_η,U_k`), discharging that residual at OCR level (report). **New adversarial caution:** the printed sentence does not literally say "independent of the coupling sequence / depth / `N` / `h`". Smith's `(B4)` and Lean `BalabanB4.Statement` quantify `∃E_-,E_+` once for the whole theorem (before `∀` admissible boxes, depths, bare couplings, histories), so the constants used must depend only on fixed data and `γ_B`, not on the coupling sequence. The natural theorem-level reading (the theorem assumes only `g_k∈]0,γ]`) gives this, and our Remark 4.7 patch records it explicitly, but the proof-level verification that no bound depends on the history is a remaining line-check item. This is not a new mathematical obstruction, only a sharper reading label than "discharged".

---

## 3. E1/E4 dependency edges and independence (`PROVED` checks; gaps `OPEN`)

**Dependency graph verified in Smith TeX:**
- `T1.1` existence block (`sec01.tex:79-178`): E0′ (linear growth), E2 (reflection positivity), E3 (symmetry), translations, `B_4` covariance, derivatives/contacts, Hilbert space, nontriviality; invokes Remark 4.7 reading; **no E1/E4**.
- `Prop. 11.2` (`sec10.tex:103-151`): E1 and E4 are stated only after `Assume Hypothesis 10.16` (`hyp:terminal`, rate `m>0`).
  - **E1 scalar (`PROVED-CONDITIONAL` on `E+(I2)`)**: E1 proof (`sec10:194-198`) uses `thm:euclidean(ii)`; its proof assumes Hypothesis terminal through `F4` (gap on scalar sector) and uses `F3`/finite contact to get the twisted identity → `spin-form` covariance (`sec08:981-1029`, proof `:1064-1105`), and `thm:ward` explicitly takes input `(I2)` (`sec07:2690-2691`). Restricted to scalar sector `D_0` and tests `S_{n,≠}` (non-coincident).
  - **E1 non-scalar/frame**: `thm:euclidean(iii)` needs extra `(SD)` on two-frame lists, Ward identity on frame lists, and `(AN)` on those lists (`sec08:998-1014`), all `OPEN`.
  - **E4 coordinate**: E4 proof (`sec10:200-211`) uses `thm:mass-gap(iii)` for spatial coordinate direction `e`; `thm:mass-gap` coordinate case needs only translation invariance and `B_4` covariance beyond `E` (per earlier working reports TeX audit). Does **not** need `(I2)`.
  - **Wightman**: `Thm 11.5` (`sec10.tex:446-471`) assumes Hypothesis terminal with rate `m>0`, reconstructs only scalar `D_0` on `H_0`; proof (`sec10:582-583`) explicitly says "This proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields."

**Independence witnesses (recomputed here):**
- **E4 does not imply E1** even with E0/E2/E3 + translation + `B_4` + gap + exponential clustering: `C_m(t,x)=e^{-m(|t|+|x_1|+|x_2|+|x_3|)}`, `m>0` (report's repair of report Lemma A; original anisotropic Gaussian failed `B_4` because it was only `B_3×time-sign` invariant). All 384 signed permutations preserve `S_1(v)=∑|v_i|`; positive-definite 4D Fourier product `∏2m/(m²+k_i²)`; reflection positivity by Cauchy kernel; gap `m`; coordinate clustering exact; `O(4)` fails because `S_1(1,0,0,0)=1≠2=S_1(1/2,1/2,1/2,1/2)` with equal Euclidean norm. `audit.log` §E verifies all finite checks.
- **E1 does not imply E4**: massless scalar two-point `C_0(x)=1/(4π²|x|²)` is `O(4)`-invariant (E1) but algebraic decay; `C_0(R e_i)/e^{-R}` increases from `R=2` and exceeds `10^6` by `R=32` (`NUMERICAL` illustration of exact polynomial-vs-exponential law). Thus clustering/E4 is independent.
- **Sharp-time fields / contacts** remain extra gaps as in report (not re-proved here).

---

## 4. External inputs and credits

- **Primary Balaban papers** (audited via publisher-PDF OCR extracts only): T. Balaban, CMP 99 (1985) PBG; CMP 102 (1985) UV3/VAR; CMP 109 (1987) RG1; CMP 116 (1988) RG2; CMP 119 (1988) CRE; CMP 122 I-II (1989) LF1/LF2. The submitted patch cites CRE p.255/p.263/p.2692 region and LF2 p.355-356/p.389.
- **Smith construction**: Smith, Zenodo `24094979` (2026, CC-BY-4.0) TeX sources and Lean companion `the working archive` were read read-only; no edits made. Claim status remains unrefereed; no new unconditional existence/gap theorem is claimed here.
- **an external public claim October package** (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0), **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not 4D YM), **Armstrong** `balaban-lean` / `yang-mills-informalization` (Apache-2.0), **Shoal** issues #8/#11, **Alpöge-Sussman** (cite only, unlicensed), **bharathsrivats** area-law Lean, **Yi Yu** Zenodo 25530047, **rStation**, **Misumi**, **Shen**, **Piazza-Shen**, **Nissim**, and others: for the current report window assessment see `the working archive` (97 PASS); none of those external results supplies the Bałaban print readings, `E`, `(I1)`, `(I2)`, or a 4D SU(2) Wilson gap proof. Credit is carried unchanged from report; no external files were copied here.
- **Internal predecessors credited:** report (primary OCR corpus and initial locator audit), report (UV-OS proofs/independence lemmas; Lemma A repaired by report), report (`UV_OS.md`), report/257/258/260/261/262. This slot adds the independent breach check, quantifier counterexample, LF2 history-independence caveat, `κ_*≥7` lock, and exact patch drafts.

---

## 5. Reproduction and limitations

```sh
cd [redacted]/yang-mills/the working archive
python3 audit_breach.py > audit.log 2>&1   # expected: 174 PASS, 0 FAIL, 7 NOTES
```

- **Limits:** OCR extracts, not page images; `(2.6)`/`(2.46)` displays garbled; no line-by-line proof audit of Balaban CRE/LF1/LF2; no Lean compilation of patches (no Lake project/pinned toolchain here); no audit of Smith §§5-11 in this slot beyond targeted E1/E4 dependency quotes. No actual-Wilson theorem or continuum/mass-gap result is proved; `E`, `(I1)`, `(I2)`, standard all-field E1/E4/Wightman, literal L10, and the Clay problem remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
