# report - Reserve 10: UV-OS/Balaban print-lock closure, page-image verification, and β_B/κ_* fixes

**Slot:** report (Reserve 10, Opening 34/29 exploitation) · **Date:** 2026-12-23
**Read-only inputs:** Balaban CMP 119 scan `the working archive` (SHA-256 `c629e628…6ef1df`, 44 pp., ABBYY text layer + page images); OCR extracts `the working archive{cre,lfr2,rg1,rg2,pbg,uv3}.txt`; Smith TeX/Lean snapshot `the working archive`, `the working archive*.lean`; prior audits `research/{BALABAN_INPUT_VERIFY,UV_OS_PROOF,report,report,report}.md`, `the working archive`, `the working archive`.

**Labels:** `PROVED` = exact check/elementary proof here; `QUOTE` = source text/formula read with locator; `QUOTE (PAGE IMAGE)` = read directly from rendered publisher-PDF page image; `QUOTE (OCR)` = OCR extract only, no page image locally; `PROPOSED` = patch not applied; `OPEN`; `RED FLAG`.

---

## 0. Bottom line

1. **No 4D SU(2) Wilson mass-gap proof, existence closure, or top-tier/a candidate result is claimed.** `E` (Hyp. 10.16), `(I1)`, `(I2)`, all-field `E1`/Wightman, literal L10, Balaban Theorem 2, and the Clay problem remain `OPEN`. This is a primary-text / print-lock reserve report.
2. **New result - CRE print lock L8 is CLOSED at page-image level for the formulas `(2.6)`-`(2.9)`, `(2.44)`-`(2.46)` and the p.246/p.262 occurrences.** report left these `OPEN` because the OCR extract garbled the displayed formulas; report L8 repeats that limitation. A locally present 44-page publisher-PDF scan of Balaban, *Convergent renormalization expansions for lattice gauge theories*, Comm. Math. Phys. **119** (1988) 243-285 (`the working archive`) was rendered to page images (200 dpi): PDF pp. 4, 13, 14, 20, 21 = printed pp. 246, 255, 256, 262, 263. Direct reading verifies the exact printed formulas transcribed in §1, including the displayed `g_n^2 β'(n−m)` factors in `(2.6)`, the `(1+β_0)^{2}` and `L(1+β_0)` bounds in `(2.8)`/`(2.9)`, and `|R_k(U_k)| ≤ R_1 Σ_n |Γ_n| Σ_{j≤n} g_j^{κ_0} < R_1 Σ_n |Γ_n| g_n^{κ_0−6} < Σ_n |Γ_n|` plus `κ_0 ≥ 7` in `(2.46)`. `QUOTE (PAGE IMAGE)` + `PROVED` (hash/rendering checks).
3. **Residual L8:** LF2 CMP 122 pp. 355, 356, 389 and RG1 CMP 109 p. 259 (`(0.31)`) remain `QUOTE (OCR)` only; no local page-image PDF for them was found. The Smith Lean docstring's “read on the page images” remains an author `CLAIMED` statement for those pages. This is now the only source-verification residual of L8.
4. **Exact constants (`PROVED`).** With `D'>0`, `E>0`, `θ_B>0`, `κ_*>6`, put `R1(β)= (1+β)^2−1 = β(2+β)` and `R2(β)=1−(1+β)^{-2}=R1(β)/(1+β)^2`. The Smith `(4.28)` subsystem is feasible for some `γ>0` **iff `β_B>0`**: `β_B=0` makes both `R1=R2=0` and both comparison constraints impossible for `γ>0`; `β_B<0` makes both negative; every `β_B>0` has an explicit positive rational feasible `y=γ²` (closed-form `y ≤ min(R1/D', R2/(2E), y_θ)`, where `y²(y+C_κ)=θ_B` has a unique positive root `y_θ`; `R1,R2` strictly increasing in `β_B`). `β_B ∈ (0,1/7]` is a conservative reading of LF2 p. 389's parenthetical example `take β_0 = 1/7`, not an algebraic boundary. Exact rational witness at `A_L=3/2, E=1/100, D'=227/100, β_B=1/7, κ=8, θ_B=1, C_κ=32/9, γ=10^{-5}` passes all constraints and all `t=n−m=1..64` comparisons (`checks.py` §E).
5. **Printed `κ_0≥7` vs TeX `κ_*>6`.** Page image p. 263 and OCR both print `κ_0≥7`; Smith `sec03.tex:2674` currently says `κ_*>6`; Lean `BalabanB4.Statement`/`trajectory_v`/`B4C.body` already require `7 ≤ κs`. Minimal fix: set `κ_*≥7` (e.g. `κ_*=7` or `8`) in TeX (`proposed_patches/sec03_print_locks.diff`).
6. **Complete Lean `β_B` print-lock patch (`PROPOSED`).** The current snapshot has **14** nonpositive occurrences (`0 ≤ βB` ×13 and `0 ≤ c.βB` ×1) in **12** files, not just the 3 existential statements: `BalabanB4.lean:80`, `Extensive1.lean:339`, `UVStability.lean:71,179,262`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `Admission2.lean:369`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `Main10_1.lean:93`. `proposed_patches/lean_betaB_positive.diff` changes all 14 to `0 < βB`/`0 < c.βB`; a second scan of the patched output would contain zero nonpositive `βB` occurrences. Three already-positive sites remain (`Main10_1.lean:184,238`, `MGw_8.lean:123`). No Lean build was run; this is a static statement-lock patch. `PROPOSED`.
7. **Tex print-lock patch (`PROPOSED`).** `proposed_patches/sec03_print_locks.diff` implements: (L1) `(B4)` working-form sentence citing Remark 4.7 and `κ_*≥7`; (L2) `κ_*>6 → κ_*≥7` with CRE p.263 locator; (L4) `β_B∈(0,1/7]` fixed before `γ` and `(s03:eq:gammaUV)` included in the smallness list; (L3) LF2 p.356 `E_\pm` independence locator in Remark 4.7. Not applied to shared files.
8. **External credit / scope:** an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) is formal existence only (no unique infinite-volume limit, no mass gap); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, 396 Lean files, reuses Armstrong `balaban-lean` Apache-2.0) is not 4D pure YM; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) is strong-coupling area law/clustering only; Shoal issues #8/#11/#941 and Alpöge-Sussman (cite only, no licence) are context, not gap inputs. No new external input to `E/(H1)/(H2)/P`.

---

## 1. Page-image verification of CRE (CMP 119, 1988)

**Method (`PROVED` for the checks).** `pdftotext -layout` on `the working archive` produced `work/cre_layout.txt`; `pdftoppm -f N -l N -r 200 -png` produced page images under `work/`. Page headers confirm PDF page = printed page mapping: PDF p.4 → printed 246, p.13 → 255, p.14 → 256, p.20 → 262, p.21 → 263. PDF SHA-256 and PNG SHA-256s are recorded in `checks.py` and `checks.log`. The scan is an ABBYY FineReader PDF of CMP 119 (1988) 243-285 (Springer-Verlag); it is an actual publisher-article scan, not a re-OCR web extraction.

### 1.1 p.246 (`work/cre_p-04.png`) - `QUOTE (PAGE IMAGE)`
Two choices of positive constant `ε_0`:
- first: `ε_0 = g_0 p_0(g_0)`, `p_0(g_0)=A_0(\log g_0^{-2})^{p_0}`, `p_0 ≥ 5r`, `A_0` sufficiently large;
- second: obtained by replacing `g_0^{-1}` in the logarithmic factor `p(g_0)` by its upper bound from inequality `(0.33) [I]`, giving `ε_0 = g_0 A_0(\log γ_0^{-2})^{p_0}`, `γ_0^{-2}=γ^{-2}+β\log ε^{-1}`, `β,γ>0`.

Text: “The first choice is simpler … we assume here that `ε_0` is given by the first formula.” This confirms p.246 (not p.248) and that the second `(0.33)` use is non-adopted. `checks.py` page/snippet checks PASS.

### 1.2 p.255 (`work/cre_p-13.png`) - `QUOTE (PAGE IMAGE)`
Printed definitions `(2.4)` `ε_j=g_j A_0(\log g_j^{-2})^{p_0}=g_j p_0(g_j)`, `(2.5)` smallest `R_j=L^r` with `R_j≥(\log g_j^{-2})^r`, and the comparison display **printed as**
\[
g_n\le (1+g_n^2\beta'(n-m))^{1/2}g_m
 \le (1+g_n^2\beta')^{1/2}(n-m)^{1/2}g_m
 \le (1+\beta_0)(n-m)^{1/2}g_m,
\qquad g_m\le(1+\beta_0)g_n. \tag{2.6}
\]
Text: “where `n>m`, and `β_0>0` can be chosen arbitrarily small, if `g` is sufficiently small. The inequalities follow from the renormalization group equations `(0.20) [I]`, and from the properties of the `β`-functions.” Then `(2.7)`:
\[
(\log g_n^{-2})^p\le(1+\beta_0)(\log g_m^{-2})^p,\qquad
(\log g_m^{-2})^p\le(1+g_n^2\beta'(n-m))^{\beta_0}(\log g_n^{-2})^p
\le(1+\beta_0)(n-m)^{\beta_0}(\log g_n^{-2})^p .
\]
Here `p` is a positive integer (p.256 top). **Important correction to OCR-based descriptions:** the printed constant is `β'` in `(2.6)` and `(2.7)`, not Smith's `D'`. Smith's `D'=3A_L/2+2E` is a separate derived band upper bound; his Prop. 4.30 proof derives the same comparison directly from Lemma `s03:lem:band` (`u_m−u_n≤D'(n−m)`), so no identification of `β'` with `D'` is needed. `QUOTE (PAGE IMAGE)`.

### 1.3 p.256 (`work/cre_p-14.png`) - `QUOTE (PAGE IMAGE)`
With `p` a positive integer:
\[
\varepsilon_n\le(1+\beta_0)(n-m)^{1/2}\varepsilon_m,\qquad
\varepsilon_m\le(1+\beta_0)(1+g_n^2\beta'(n-m))^{\beta_0}\varepsilon_n
\le(1+\beta_0)^2(n-m)^{\beta_0}\varepsilon_n, \tag{2.8}
\]
\[
R_n\le L R_m,\qquad
R_m\le L(1+g_n^2\beta'(n-m))^{\beta_0}R_n
\le L(1+\beta_0)(n-m)^{\beta_0}R_n. \tag{2.9}
\]
(The second inequality of `(2.9)` has `L(1+\beta_0)`, not `L(1+\beta_0)^2`; the first inequality `R_n≤L R_m` explains the `L` factor.) `checks.py` confirms the `(2.8)`/`(2.9)` labels and prose on p.256.

### 1.4 p.262 (`work/cre_p-20.png`) - `QUOTE (PAGE IMAGE)`
Theorem 1: there exist constants such that if the sequence `{g_k}` determined by the recursive normalisation group (Callan-Symanzik) equations `(0.18),(0.20) [I]` satisfies the inequalities `(I.0.33)`, then the sequence `{ρ_k}` generated by `RT` from `ρ_0=exp[−(1/g_0^2)A−E]` satisfies all inductive assumptions. The plural “inequalities `(I.0.33)`” and the exact page location are confirmed. Literal `0.31` still occurs zero times in CRE; literal `0.33` occurs exactly twice (p.246, p.262), matching `checks.py`.

### 1.5 p.263 (`work/cre_p-21.png`) - `QUOTE (PAGE IMAGE)`
Theorem 2 is stated “Under the assumptions of Theorem 1” with constant `E_1` independent of `j,k,Ω,{Ω_j},{Λ_j},T`. The displays are:
\[
\Bigl|\sum_{X\in\mathbf D_j,\,X\subset\Lambda_j,\,X\cap\Omega\ne\emptyset}
 [\mathbf R^{(j)}(X,U_k)-\mathbf R^{(j)}(X,1)]\Bigr|
 \le R_1 g_j^{\kappa_0}\sum_{n=j}^{k}|\Gamma_n\cap\Omega|, \tag{2.44}
\]
\[
|\mathbf E_k(U_k)|\le E_1\sum_{n=1}^{k}|\Gamma_n|\sum_{j=1}^{n}(L^{j-n})^\beta
 <E_1(1-L^{-\beta})^{-1}\sum_{n=1}^{k}|\Gamma_n|, \tag{2.45}
\]
\[
|\mathbf R_k(U_k)|\le R_1\sum_{n=1}^{k}|\Gamma_n|\sum_{j=1}^{n}g_j^{\kappa_0}
 <R_1\sum_{n=1}^{k}|\Gamma_n|g_n^{\kappa_0-6}
 <\sum_{n=1}^{k}|\Gamma_n|, \tag{2.46}
\]
“for `κ_0≥7` and `g` sufficiently small.” This confirms: (i) the printed summation is `Σ_{j=1}^n g_j^{κ_0}` (Smith's `j≤n`, including `j=0`, is slightly stronger and harmless); (ii) the printed exponent threshold is `κ_0≥7`; (iii) the printed inequality has no explicit `θ_B` but absorbs the allowance into `R_1` and the smallness of `g`; Smith's `θ_B` is a valid sufficient formulation once `θ_B` is chosen above the implied constant. `QUOTE (PAGE IMAGE)` + exact line-by-line re-read.

---

## 2. Exact constants and `β_B` feasibility

### 2.1 `β_B` (printed `β_0`) - `PROVED`
For `β_B > 0` and `g>0`:
\[
R_1(\beta_B)=(1+\beta_B)^2-1=\beta_B(2+\beta_B),\qquad
R_2(\beta_B)=1-(1+\beta_B)^{-2}=\frac{R_1(\beta_B)}{(1+\beta_B)^2}.
\]
`R_1>0 ⇔ R_2>0 ⇔ β_B>0` for `β_B∈(-1,∞)`; at `β_B=0` both are zero and the first two conditions of Smith `(4.28)` (`D'γ²≤R_1`, `2Eγ²≤R_2`) fail for every `γ>0` when `D',E>0`. For `β_B>0`, all three `(4.28)` conditions are satisfiable: in `y=γ²>0` they are
\[
y\le R_1(\beta_B)/D',\qquad y\le R_2(\beta_B)/(2E),\qquad y^2(y+C_{\kappa_*})\le\theta_B,
\]
with `C_{\kappa_*}=2^{\kappa_*/2+1}/(A_L(\kappa_*-2))`; the third has a unique positive root `y_\theta` (monotone `y²(y+C)` for `y≥0`; if `C>0`), so `γ_max²(β_B)=min{R_1/D', R_2/(2E), y_\theta}` is positive and nondecreasing in `β_B`. Thus **`β_B>0` is necessary and sufficient; `1/7` is not a threshold** (LF2 p.389's parenthetical example only). Exact rational witness checks in `checks.py` §E: `A_L=3/2, E=1/100, D'=227/100, β_B=1/7, κ=8, θ_B=1, C_κ=32/9, γ=10^{-5}` satisfies all three inequalities and all `t=n−m=1..64` comparisons; `R_1(1/7)=15/49`, `R_2(1/7)=15/64`, `R_1(1/8)=17/64`, `R_2(1/8)=17/81`, `R_1(1/10)=21/100`, `R_2(1/10)=21/121` (`PROVED` exact `Fraction`).

**Sharpened sufficient conditions (carried from report, rechecked):** using the band lower bound `u_m−u_n ≥ ½A_L(n−m)−2E`, the second Smith condition can be replaced by `(2E−½A_L)^+ γ² ≤ R_2(β_B)`; along the selected trajectory `g_n²≤g_*²=(γ^{-2}+2E)^{-1}` replaces `γ²` in both comparison conditions. Exact earlier working reports rational checks reproduce (`checks.py` §E): `report (A_L=1,E=2,D'=11/2,β=3/10,γ=1/3)` Smith second fails `4/9 > 69/169` while sharp `7/18 ≤ 69/169`; `report (β=1/10,γ=1/5)` Smith first fails `11/50 > 21/100` while sharp `11/58 ≤ 21/100`. These are relaxations of sufficient conditions only; no open input is discharged.

### 2.2 `κ_*` - `PROVED` textual/constant fix
- Printed CRE p.263: `κ_0≥7`; printed `(2.44)-(2.46)` are the summations used in `(B4)`.
- Smith `sec03.tex:2674`: `κ_*>6`. The formula `C_ν=2^{ν/2+1}/(A_L(ν−2))` is finite for `ν>2` and positive for `ν>2`; Prop. 4.30 algebra works for any `κ_*>6`, but to match the printed theorem/Lean `7 ≤ κs` and avoid unnecessary discrepancy choose **`κ_*=7` (or `≥7`)** in TeX. `proposed_patches/sec03_print_locks.diff` does this.

### 2.3 `E_±` independence - `QUOTE (OCR)` with scope `PROVED`
LF2 CMP 122 II `lfr2.txt` p.356, immediately after `(0.1)` (line 34; header `356 T. Balaban` on line 32 and `Large Field Renormalization 357` on line 42): “with the constants `E_-, E_+` independent of `k, T_η, U_k`.” This matches Smith `(B4)` `sec03.tex:226-227` and Remark `s03:rem:B4` enlargement by torus-local constants. It is OCR-only (no local page image), so L8 remains `OPEN` for LF2 p.356; it is not a page-image verification. Scope: `(0.1)` is an extensive two-sided density bound `χ_k exp[−g_k^{-2}A(U_k)−E_-|T_η|] ≤ ρ_k ≤ exp[E_+|T_η|]`; it does **not** yield a normalized finite-size defect `D_N(h;S)≤2/137`, a `K`-decaying cutoff comparison, a volume-uniform `L^\infty` RG remainder, or mass gap. `RED FLAG` if cited as seed `E`.

---

## 3. Print-lock register (report L1-L9 updated by this slot)

| Lock | report status | report update |
|---|---|---|
| L1 `(B4)` literal `(0.31)` | LOCK | **LOCK still present**; proposed TeX patch adds working-form sentence (Remarks 4.7 + `κ_*≥7`) |
| L2 `κ_*>6` vs printed `κ_0≥7` | LOCK | **LOCK still present**; page-image confirms `κ_0≥7`; proposed TeX patch `\kappa_*≥7` |
| L3 Remark 4.7 locators / `E_\pm` | LOCK (doc) | **LOCK**; proposed TeX patch adds LF2 p.356 `E_\pm` sentence/locator (OCR caveat) |
| L4 `γ` before `β_B` / missing `(4.28)` in γ list | LOCK (formal) | **LOCK still present**; proposed TeX patch fixes order and includes `(s03:eq:gammaUV)` |
| L5 Lean existential `0 ≤ βB` | LOCK | **LOCK**: 14 occurrences in 12 files (not only 3); full diff proposed |
| L6 Lean downstream `0 ≤ βB` | NOTE | **upgraded to patch**: all 10 downstream hypothesis sites changed to `0 < βB`; 3 positive sites untouched |
| L7 `(B1)/(B2)/(B3)` carried | LOCK | unchanged; not re-audited here |
| L8 OCR-only `(2.6)-(2.9)`, `(0.31)` | OPEN | **CLOSED for CRE pp.246,255,256,262,263** (`QUOTE (PAGE IMAGE)`); **OPEN only for LF2 pp.355,356,389 and RG1 p.259 `(0.31)`** |
| L9 stale docs | OPEN | unchanged; see prior references |

No shared file, other slot, or `the public repository` file was edited. All patches are `.diff` proposals under `proposed_patches/`.

---

## 4. External audit / credits (unchanged context, no new gap input)

- **an external public claim October package:** `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), `submissions/openai-20261028/submission`; 9,477 Lean files. Assessment/README: Wightman QFT from 4D Wilson lattice for every simple compact `G`; **no unique infinite-volume limit and no mass gap**. It is not a source for Smith's `β_B`, Remark 4.7, `(I1)`, `(I2)`, `E`, E1/E4 or all-field Wightman; no files copied.
- **Goldstein-Guevara scalar QED3:** `marikgoldstein/qed3-mass-gap`, Apache-2.0, 3D abelian Higgs / scalar QED3, 396 Lean files (~194,300 lines), no `sorry`, standard axioms, reuses `scottnarmstrong/balaban-lean` (Apache-2.0, 28 files). Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0). Not 4D pure YM; no direct input.
- **bharathsrivats/fisher-lorentz-formalization:** Apache-2.0; strong-coupling Wilson area law/exponential clustering (`SU(N)`, `d≥2`, `4n|β_W|<1`), not weak-coupling gap.
- **Shoal:** `shoal/yang-mills-mass-gap`, issues #8 (V-2 isolated rerun), #11 (V-5 Alpöge-Sussman build; cite only, no licence), #941 (open request for page-image reading of Balaban LF2 p.355). Our CRE page-image work does not close Shoal #941 (LF2 pages remain OCR-only); no external files copied.
- **Alpöge-Sussman:** `ethanwsussman/Yang--Mills-LLM-experiment`, no licence file → cite only, do not copy. SU(2), subsequential, one observable, no mass gap.
- **earlier working reports:** full external survey and Opening-34 audit credited; this slot independently supersedes their CRE OCR caveat and expands the Lean lock patch.

---

## 5. Reproduction

```sh
cd [redacted]/yang-mills/the working archive
python3 checks.py > checks.log       # 52 PASS / 0 FAIL / 0 SKIP
python3 make_patches.py > make_patches.log   # writes proposed_patches/*.diff (read-only source)
```

Page renders were made from the existing scan (no download):

```sh
pdftotext -layout [redacted]/yang-mills/the working archive work/cre_layout.txt
pdftoppm -f 4 -l 4 -r 200 -png [redacted]/yang-mills/the working archive work/cre_p
# similarly -f 13, 14, 20, 21
```

## 6. Open / blockers

1. **LF2 pp.355, 356, 389 and RG1 p.259 page-image check** remains `OPEN`; OCR locators are ready (`checks.py` §B), but no local scan of CMP 122 / CMP 109 was found. Shoal #941 is the external route.
2. **Remark 4.7 reading** remains `PROOF SKETCH WITH GAPS` at source-reading level (no line-by-line audit of CRE Theorem 2 proof, LF1/LF2 proofs); `PROVED-CONDITIONAL` once granted.
3. **Lean patches are static only**; no Lean build was run and no shared file was patched. `Main10_1.exists_rgflow` / `MGw_8` keep redundant explicit positive hypotheses; optional cleanup.
4. **`(I1),(I2),E`, E1/E4/Wightman, literal L10, Balaban Theorem 2, mass gap** remain `OPEN`; no result here changes the Clay status.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
