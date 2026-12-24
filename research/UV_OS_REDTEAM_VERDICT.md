# Campaign C18 X2 Adversarial/Red-Team: UV-OS, Balaban print lock, and formal `β_B` audit

**Role:** Campaign C18, X2 Adversarial/Red-Team 2 · **Date:** 2026-12-23
**Scope:** Independent replication/referee of the strongest UV-OS/Balaban print-lock results, source-page check, Lean statement-fidelity audit, and exact rational certificates. No shared files, other slots, or `the public repository` were edited.
**Repro:** `python3 checks.py > checks.log` → **49 PASS / 0 FAIL** (pure Python 3 stdlib, exact `Fraction` arithmetic; reads only local read-only inputs).

**Labels (canonical):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Overall status:** Actual 4D SU(2) Wilson existence + mass gap remains **`OPEN`**; Clay is unsolved. Nothing below closes or refutes an actual-Wilson analytic step or is breakthrough. The deliverables are an exact page-image erratum, a new exact theorem + counterexample on the Lean `β_B=0` branch, and a certified replication of the UV-transfer algebra.

---

## 0. Verdict card

| # | Finding | Label |
|---|---|---|
| V1 | **Page-image erratum to a prior report's transcription of CRE eq. (2.9).** Balaban, *Convergent Renormalization Expansions for Lattice Gauge Theories*, Comm. Math. Phys. **119** (1988), p. 256 prints `R_m ≤ L(1+g_n^2β'(n−m))^{β_0} R_n ≤ (L+1)(n−m)^{β_0} R_n`, **not** `L(1+β_0)(n−m)^{β_0} R_n`. A prior report's transcription of the rightmost factor as `L(1+β_0)` is wrong. All other checked page-image transcriptions in a prior report (`(2.6)`, `(2.7)`, `(2.8)`, `(2.44)-(2.46)`, p. 246/262/263) are independently confirmed. | `PROVED` (page-image reading; transcription erratum); no load-bearing change to Smith's chain, which only uses the first half `R_n≤L R_m`. |
| V2 | **New exact theorem: `β_B=0` collapse of Lean `BalabanB4.Hyp`.** With `β_B=0`, the adjacent comparisons force `g_0=…=g_k`; then the summation condition forces `(n+1)g_0^6≤θ_B`. Exact rational witness: `γ_B=1`, `β_B=0`, `θ_B=1`, `κ_s=7`, `g_j=1/2` satisfies all of `Hyp` for every `k≤63` and fails at `k=64` (`65/128>1/2`). Thus `Hyp` alone does **not** imply `β_B>0`; the Lean `0≤β_B` lock is logically real, not cosmetic. | `PROVED` / `COUNTEREXAMPLE` to "`Hyp` forces `β_B>0`". |
| V3 | **New exact vacuity theorem for Lean `trajectory_v` and `extensive_balaban`.** As currently stated with `∃ …, 0<γ_B ∧ 0≤β_B ∧ …`, choosing `β_B=0` makes the `Flow` antecedent `F.D'*F.γ^2 ≤ (1+β_B)^2−1 = 0` false for every `Flow` (because `F.D'=(3/2)A+2E>0`, `F.γ>0`). Hence the entire `∀ F, …` conclusion is vacuous. Both theorem statements are provable without their B4 hypothesis when `0≤β_B` is allowed. The patch to `0<β_B` is therefore necessary for non-vacuous content, not merely fidelity bookkeeping. | `PROVED` (source definitions + elementary algebra; Lean not compiled here). |
| V4 | **Residual gaps in the proposed Lean patch.** `proposed_patches/lean_betaB_positive.diff` changes all 14 `0≤β_B` sites to `0<β_B`, but (i) adds no upper bound `β_B≤1/7` anywhere (Smith TeX fixes `β_B∈(0,1/7]`; 1/7 is not an algebraic threshold), and (ii) leaves the separate hypothesis `hβB : 0 < p.b4c.βB` in `Main10_1.exists_rgflow`, which is not derivable from current `b4c_spec : … ∧ 0 ≤ c.βB` alone. After changing `B4C.body` to `0<`, that extra hypothesis becomes removable; the patch as submitted does not remove it or adapt callers. | `PROVED` (source/diff scan). |
| V5 | **Independent exact replication of UV-transfer algebra.** `R_1(β_B)=β_B(2+β_B)`, `R_2(β_B)=1−(1+β_B)^{−2}=R_1/(1+β_B)^2`; on `β_B∈(−1,∞)`, the `(4.28)` subsystem is feasible for some `γ>0` iff `β_B>0` (at `β_B=0` both constraints are `positive ≤ 0`). For `β_B>0`, exact feasible interval `0<γ^2≤min{R_1/D', R_2/(2E), y_θ}`, where `y_θ` is the unique positive root of `y^2(y+C_{κ_*})=θ_B`; nondecreasing in `β_B` and constant after the cubic cap. Sharp slack witnesses W_1/W_2 and the band-only `n_0=8` window counterexample reproduce exactly. | `PROVED` (exact `Fraction`). |
| V6 | **Remaining source/analytic locks unchanged.** Smith TeX `(B4)` still literally invokes two-sided `(0.31)`; TeX has `κ_*>6` vs printed CRE p. 263 `κ_0≥7`; `γ` is fixed before `β_B`; 14 Lean `0≤β_B` sites in 12 files (10 binders carrying `h1` in the same signature, 4 statement sites: `BalabanB4.Statement`, `trajectory_v`, `extensive_balaban`, `B4C.body`); 3 positive `0<β_B` sites. LF2 p. 356 `E_±` independence remains OCR-level (no page image locally). Remark 4.7 remains a source *reading*, not a printed theorem. | `PROVED` text/lock inventory; `PROOF SKETCH WITH GAPS` for Remark 4.7; `OPEN` for `E`, `(I1)`, `(I2)`, all-field/frame `E1`, sharp-time fields, literal L10. |

---

## 1. Page-image erratum: CRE p. 256, eq. (2.9)

**Source inspected.** Publisher scan of Comm. Math. Phys. **119** (1988) 243-285, PDF pp. 4, 13, 14, 20, 21 = printed pp. 246, 255, 256, 262, 263 (SHA-256 `c629e628…6ef1df` for the local scan; rendered p. 256 image SHA-256 `d3464bcb…d5263`). The printed eq. (2.9) on p. 256 reads

\[
R_n\le L R_m,\qquad
R_m\le L(1+g_n^2\beta'(n-m))^{\beta_0}R_n
\le (L+1)(n-m)^{\beta_0}R_n . \tag{2.9}
\]

The second inequality's final factor is visibly **`(L+1)`**, with no `β_0`. This corrects a prior report's report, which states that the second inequality has `L(1+β_0)`, "not `L(1+β_0)^2`". The OCR/layout text layer is garbled here and cannot decide the formula; the rendered page image does. The local crop used for the image reading is `work/cre_p-14_crop29.png` (SHA-256 `407d3873…ca20`, unaltered crop of the SHA-verified p. 256 render).

**Why `(L+1)` is natural.** From the second line of (2.7) with `p=r` and the definition (2.5) of `R_j` as the least power of `L` above `(\log g_j^{-2})^r`, one obtains
`R_m ≤ L(1+x)^{β_0}R_n` with `x=g_n^2β'(n-m)`. For `0<β_0≤1` and `x≥0`, `(1+x)^{β_0}≤1+β_0 x`, so `L(1+x)^{β_0}≤L(1+β_0 x)`. In the smallness regime `Lβ_0 x≤1` (consistent with the paper's prose "β_0>0 can be chosen arbitrarily small, if g is sufficiently small"), this is at most `L+1`; since `(n-m)^{β_0}≥1` for `n-m≥1`, the printed `(L+1)(n-m)^{β_0}` follows. A prior report's `L(1+β_0)` is not what was printed.

**Other page-image transcriptions audited.** The `β'` (not Smith's `D'`) in `(2.6)` and `(2.7)`, the `(2.8)` bounds, `(2.44)-(2.46)`, the p. 246 alternative-`ε_0` passage, and the p. 262 Theorem 1 / p. 263 Theorem 2 statements all match a prior report's transcription and are confirmed. **Impact:** none on Smith's chain: Smith uses the first inequality `R_n≤L R_j` of (2.9), not the disputed rightmost constant.

---

## 2. Exact `β_B=0` theorem and Lean statement vacuity

The relevant Lean definitions in the audited snapshot are:

- `BalabanB4.Hyp γB βB θB κs g` consists of `Adm γB g` (`∀i, 0<g_i≤γB`), the comparisons (2.6)
  `g_n ≤ (1+βB)√(n−m) g_m` and `g_m ≤ (1+βB)g_n` for `m<n`, and the summation
  `∑_{j≤n} g_j^{κs} ≤ θB g_n^{κs−6}`. **`Hyp` contains no `D'` and no `(4.28)` inequality `h1`.**
- `Flow` enforces `A>0`, `E≥0`, `γ>0`, and `D'=(3/2)A+2E`; hence `D'>0` and `D'γ^2>0`.
- `BalabanB4.Statement`, `UVStability.trajectory_v`, `Extensive1.extensive_balaban`, and `Main10_1.B4C.body` currently carry `0≤βB`/`0≤c.βB`.

### 2.1 Theorem (finite-depth collapse at `β_B=0`)

Let `γ_B>0`, `θ_B>0`, `β_B=0`, and suppose `Hyp γ_B 0 θ_B κs g` holds for a history `(g_0,…,g_k)`.

1. For every `m<k`, applying the comparisons to adjacent indices `(m,m+1)` gives
   `g_{m+1}≤g_m` and `g_m≤g_{m+1}`, so `g_0=…=g_k=:g>0`.
2. Substituting into the summation at index `n≤k` gives
   `(n+1)g^{κs} ≤ θ_B g^{κs−6}`, i.e. `(n+1)g^6 ≤ θ_B`.
3. Consequently, for fixed `g,θ_B`, `Hyp` with `β_B=0` holds only for `k ≤ ⌊θ_B/g^6⌋−1`; no single history with fixed `θ_B` can satisfy `Hyp` for all `k∈ℕ`.

**Exact rational witness (`PROVED`).** Take `γ_B=1`, `θ_B=1`, `κs=7`, `g_j=1/2`. Then:
- `0<1/2≤1`; comparisons hold because for `n−m≥1`, `1/2 ≤ √(n−m)/2` and `1/2≤1/2`;
- summation is `(n+1)/128 ≤ 1/2 ⇔ n+1≤64`;
- hence `Hyp` holds for every `k≤63` and **fails at `k=64`** (`65/128>1/2`; equality at `n=63`).

This is an exact counterexample to any claim that `Hyp` alone excludes `β_B=0`; the finite witness is fully compatible with `Hyp`, while uniform-in-depth summation excludes it.

### 2.2 Theorem (vacuity of the current `trajectory_v` / `extensive_balaban` statements)

In `UVStability.trajectory_v`, the existential begins `∃ …, 0<γ_B ∧ 0≤β_B ∧ 0<θ_B ∧ 7≤κ_s ∧ … ∧ ∀ F : Flow, … → F.D'*F.γ^2 ≤ (1+β_B)^2−1 → …`. In `Extensive1.extensive_balaban`, the same `0≤β_B` existential guards a `∀ F, …` conclusion by the same `h1`. If `β_B=0`, then `(1+β_B)^2−1=0`, whereas for every `Flow`, `F.D'>0` and `F.γ>0` give `F.D'*F.γ^2>0`. Thus `h1` is always false, the implication `h1 → …` is true for every `F`, and choosing `β_B=0` makes the whole existential true regardless of the B4 hypothesis. Hence, as currently written, both theorem statements are **trivially provable and assert no nontrivial UV-stability implication**.

For `BalabanB4.Statement` and `Main10_1.B4C.body`, `0≤β_B` is not vacuous in the same way because their `∀(ℓ',N,β,k), Hyp → ∃ density …` layer can be triggered at `k=0`; however, `β_B=0` is still not excluded there by `Hyp` (take `k=0`, `g_0=1/2`). In `exists_rgflow`, the separate `hβB : 0 < p.b4c.βB` is currently needed: `RGPoint.b4c_spec` supplies only `0≤c.βB`. Changing all four statement sites (and callers) to `0<β_B` is therefore necessary for a faithful non-vacuous formalization.

**Patch audit.** The prior report Lean diff removes all 14 `0≤β_B` occurrences (12 files; 10 binder sites already have `h1` in the same signature, 4 statement sites do not). It contains no `β_B≤1/7` constraint and does not remove `hβB` from `exists_rgflow`; those are explicit residual statement-fidelity items, not soundness errors.

---

## 3. Independent exact replication of the UV-transfer algebra

All checks use `Fraction` (`checks.log`, 49 PASS / 0 FAIL). For `β_B∈(−1,∞)`:

- `R_1(β_B)=β_B(β_B+2)>0 ⇔ β_B>0`, `R_2(β_B)=1−(1+β_B)^{−2}=R_1(β_B)/(1+β_B)^2>0 ⇔ β_B>0`.
- At `β_B=0`, both `R_1=R_2=0`; the first two `(4.28)` inequalities `D'γ^2≤R_1` and `2Eγ^2≤R_2` fail for every `γ>0` whenever `D'>0,E>0`.
- For each `β_B>0`, an explicit positive `γ` exists: in `y=γ^2`, the feasible set is
  `0<y≤y_max(β_B):=min{R_1(β_B)/D', R_2(β_B)/(2E), y_θ}`, with `y_θ>0` the unique positive root of `y^2(y+C_{κ_*})=θ_B` for `C_{κ_*}=2^{κ_*/2+1}/(A_L(κ_*−2))`. `y_max` is nondecreasing in `β_B` and becomes constant once the cubic cap is active.
- Exact table: `R_1(1/7)=15/49`, `R_2(1/7)=15/64`; `R_1(1/8)=17/64`, `R_2(1/8)=17/81`; `R_1(1/10)=21/100`, `R_2(1/10)=21/121`.
- Rational witness: `A_L=3/2`, `E=1/100`, `D'=227/100`, `β_B=1/7`, `κ_*=8`, `θ_B=1`, `C_{κ_*}=32/9`, `γ=10^{-5}` satisfies all three conditions. The exact `1/7` is a source-normalization choice from LF2 p. 389 (`take β_0=1/7`), not an algebraic boundary of (4.28).
- Sharpened conditions W_1/W_2 and the band-only window witness (`n_0=8`, `u=[9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6]`, failure for exactly `m=1..7`, equality at `m=8`, negative final increment `−3/2`) reproduce exactly. These relax sufficient conditions only and discharge no open analytic input.

---

## 4. Source, external, and OPEN verdicts

- **Print locks still present:** TeX `(B4)` literal two-sided `(0.31)` and absence of `β_B` from the displayed clause; TeX `κ_*>6` versus printed CRE p. 263 `κ_0≥7`; `γ` fixed before `β_B`; 14 Lean `0≤β_B` sites in 12 files (3 positive sites already exist); no Lean `β_B≤1/7`; `exists_rgflow` extra `hβB`.
- **Page-image residual:** CRE pp. 246, 255, 256, 262, 263 are verified at page-image level (with the eq. (2.9) erratum above). LF2 CMP 122 pp. 355, 356, 389 and RG1 CMP 109 p. 259 remain OCR-only; LF2 p. 356 supports `E_±` independent of `k,T_η,U_k`, but only as an extensive density bound, not a finite-size defect or gap.
- **Construction residual:** Remark 4.7 remains a reading (`PROOF SKETCH WITH GAPS` at source-reading level; `PROVED-CONDITIONAL` once granted). `E` (Hyp. 10.16), `(I1)`, `(I2)`, all-field/frame E1, sharp-time fields, literal L10/Balaban Theorem 2, and the actual 4D SU(2) Wilson mass gap remain **`OPEN`**.
- **External integration (credit):** the external public October 2026 package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) is formal existence/Wightman only, with no unique infinite-volume limit and no mass gap; Alpöge-Sussman (no licence → cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification protocol only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) is 3D abelian Higgs/scalar QED3, not 4D pure YM; S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0) and B. G. Srivats `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) are RG/strong-coupling templates, not weak-coupling 4D gap inputs. None supplies `E`, `(I1)`, `(I2)`, Remark 4.7, or a 4D Wilson mass gap. No unlicensed files were copied.
- **Final status:** actual 4D SU(2) Wilson/Clay **`OPEN`**; no breakthrough claim. Delivered: one source erratum, two exact formal-branch theorems/counterexamples, and a 49-check pure-stdlib replication package (`checks.py`, `checks.log`, `work/cre_p-14_crop29.png`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
