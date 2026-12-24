# UV-OS transfer red-team: sharp band-comparison criterion, counterexample to a claimed `g_*`-sharpening, and Balaban/Smith source locks

**Role:** Campaign C18 adversarial/red-team 1 (X1).
**Scope:** hostile audit of Smith §4 UV-transfer algebra, Balaban large-field inputs, Lean/Smith statement fidelity, and UV-OS E1/E4 transfer. No actual 4D Wilson existence/gap theorem is claimed here.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE` (exact band-compatible model, not an actual Wilson trajectory unless stated), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `OPEN`; source facts flagged `QUOTE`/`FACT`.

## 0. Verdict card

| # | Claim tested | Result | Label |
|---:|---|---|---|
| 1 | Smith Prop. 4.30 comparison step for arbitrary admitted histories | Sharp iff band criterion: `(C1) D'γ²≤(1+β_B)²−1` and `(C2) (2E−½A_L)_+γ²≤(1+β_B)²−1`, where `D'=3A_L/2+2E`. | `PROVED` |
| 2 | "Sharpened" first condition using `g_*²=1/h₁` (prior wave W_2: `β=1/10,γ=1/5,h₁=29,g_*²=1/29`) | **False uniformly:** valid 3-step band history `(u₀,u₁,u₂)=(31,51/2,29)` has `h=h₁=29`, all `u_j≥γ⁻²=25`, satisfies all Lemma 4.5 band inequalities, yet `u₀/u₁=62/51>121/100=(1+β)²`, so comparison fails although `D'g_*²=11/58≤21/100`. | `COUNTEREXAMPLE` |
| 3 | Prior wave W_1 (`β=3/10,γ=1/3`: `7/18≤69/169` vs Smith `4/9>69/169`) | W_1's condition is a valid sufficient condition but **not sharp**: `R₂<R₁`, so `7/18≤R₂` implies the sharp `(C2)`. The true sharp threshold uses `R₁=69/100`; even Smith's original `4/9≤69/100` holds, so W_1's "Smith fails" is only Smith's loose proof condition, not a failure of the comparison on any band history. | `PROVED` |
| 4 | Terminal-uniform first condition (`h≥h₁`) | Sharp bound `u_j≥γ⁻²+δ`, `δ=min(A_L/2,2E)`; sharp first condition `D'γ²/(1+δγ²)≤R₁`. For W_2 parameters `δ=1/2`, `11/51>21/100`. W_2's `g_*²=1/h₁` is valid only when `A_L/2≥2E` at `h=h₁`. | `PROVED` |
| 5 | `β_B` positivity lock | `β_B=0` makes `D'γ²≤0` impossible (`D'>0`); every `β_B∈(0,1/7]` admits rational `γ>0`. Smith Thm 4.1(B4) omits `0<β_B≤1/7`; Lean `BalabanB4.Statement:80` has `0≤βB` while `Main10_1.exists_rgflow:238` and `MGw_8.RGIn:123` carry `0<p.b4c.βB` as a separate bundle field. | `PROVED` formal lock |
| 6 | `κ_*` exponent lock | Smith TeX `sec03.tex:2674` says `κ_*>6`; CRE p.263 prints `κ₀≥7`; Lean `BalabanB4.Statement:80` already has `7≤κs`. Lean/TeX mismatch; patch TeX to `κ_*≥7` (e.g. 8). | `PROVED` formal lock |
| 7 | `E_±` independence (LF2 p.356) | OCR confirms `E_−,E_+ independent of k,T_η,U_k` after `(0.1)`; scope is ONLY the extensive density bound `χ_k exp[−g_k⁻²A(U_k)−E_−|T_η|]≤ρ_k≤exp(E_+|T_η|)`. No finite-size defect/gap: at `S=2,h=e20` endpoint comparison exceeds `1/(1096S⁴)` by `1.702×10¹³`; absolute `D_N≥512e20S⁴≈3.98×10¹²`. | `PROVED` arithmetic / `QUOTE` |
| 8 | UV-OS transfer chain | Conditional only: `E⇒E4_coord`; `E+(I2)⇒E1_scalar(D₀,S_{n,≠})`; `E+(I2)⇒` scalar Wightman on `H₀`. Nonscalar/frame E1 adds `(SD)`, frame-list Ward, `(AN)`; sharp-time fields/contacts/uniqueness `OPEN`. No circularity found; `(I1),(I2),E` `OPEN`. | `PROVED-CONDITIONAL`; unconditional `OPEN` |
| 9 | Actual 4D SU(2) Wilson existence/mass gap | Not proved here; no audited external artifact supplies `(I1),(I2),E`, Remark 4.7 line audit, or the mass-gap seed. | `OPEN` |

## 1. Sharp band-comparison theorem (`PROVED`)

Let `A_L>0`, `E>0`, `D'=3A_L/2+2E`, `β>0`, `R₁=(1+β)²−1=β(2+β)`, `R₂=1−(1+β)⁻²`. Consider sequences `(u_0,…,u_N)` satisfying Smith Lemma 4.5 and admission:
`(B)  A_L(n−k)/2−2E ≤ u_k−u_n ≤ 3A_L(n−k)/2+2E (0≤k≤n≤N); |u_{k+1}−u_k|≤D'; u_j≥γ⁻²; g_j:=u_j^{-1/2}.`

**Theorem 1.** For every sequence satisfying `(B)` and `0≤m<n≤N`, the comparisons `g_n≤(1+β)(n−m)^{1/2}g_m` and `g_m≤(1+β)g_n` hold iff `(C1) D'γ²≤R₁` and `(C2) max(2E−A_L/2,0)γ²≤R₁`.

**Proof.** Put `t=n−m≥1`. First inequality: `u_m/u_n≤1+[(3A_L/2)t+2E]γ²`. The bound `1+Δ_max(t)γ²≤(1+β)²t` is linear in `t`; at `t=1` it is `(C1)`, and if `(C1)` holds then for `t≥1` the RHS−LHS equals `t[1+R₁−(3A_L/2)γ²−2Eγ²]+2Eγ²(t−1)≥t+2Eγ²(t−1)>0`. Necessity: if `D'γ²>R₁`, `u_1=γ⁻²,u_0=u_1+D'` is band-admissible and violates the first comparison at `(0,1)`. Second inequality: `u_m−u_n≥A_Lt/2−2E≥−ε`, `ε=max(2E−A_L/2,0)`; since also `u_m≥γ⁻²`, `u_n/u_m=1+(u_n−u_m)/u_m≤1+εγ²`, and `1+εγ²≤(1+β)²` is `(C2)`. Conversely if `εγ²>R₁`, `u_n=γ⁻²+ε,u_m=γ⁻²` attains the band lower edge and violates the second comparison. (Smith's `2Eγ²≤R₂` with `R₂=1−(1+β)⁻²` is sufficient because `R₂<R₁`, but strictly weaker.) ∎

`checks.py` verifies both polynomials and the equivalence over 144 exact rational points (`β∈{1/7,1/10,3/10}`, `A_L∈{1/2,1,3/2,11/5}`, `E∈{1/4,1,2}`, four `γ²`), plus necessity witnesses.

### 1.1 Counterexample to W_2's `g_*`-sharpened first condition (`COUNTEREXAMPLE`)

Take `A_L=1,E=2,D'=11/2,β=1/10,γ=1/5,h₁=γ⁻²+2E=29,R₁=21/100`. W_2 replaces Smith's `D'γ²=11/50>21/100` by `D'(1/h₁)=11/58≤21/100`. Consider depth `N=2` history
`(u₀,u₁,u₂)=(31,51/2,29), h:=u₂=29=h₁.`
All `u_j≥25`; increments are `11/2` and `7/2≤D'`; all Lemma 4.5 band inequalities hold (`u₀−u₁=11/2` exact upper `t=1`; `u₁−u₂=−7/2` exact lower; `u₀−u₂=2∈[−3,7]`; and `u_j≥½(u_n+A_L(n−j))`). Yet at `(0,1)`: `g_1/g_0=sqrt(62/51)>11/10=1+β` because `62/51>121/100`. Thus the comparison fails while the claimed sharpened condition holds.

**Correct terminal-uniform refinement (`PROVED`):** for a trajectory with terminal `u_N=h≥h₁`, Lemma 4.5 gives `u_n≥γ⁻²+δ` for all `n≤N`, `δ=min(A_L/2,2E)`; the sharp first condition becomes `D'γ²/(1+δγ²)≤R₁`. At W_2 parameters `δ=1/2`, LHS `=11/51>21/100`, still impossible, and the witness attains `u_1=γ⁻²+A_L/2`, `u_0=u_1+D'`. W_2's `1/h₁` is valid only when `δ=2E` (`A_L/2≥2E`) and `h=h₁`.

**W_1 adjudicated (`PROVED`):** at `A_L=1,E=2,β=3/10,γ=1/3`, Smith's sufficient condition fails (`2Eγ²=4/9>69/169=R₂`), but W_1's replacement `7/18≤R₂` is only *sufficient*, not sharp. The true sharp threshold is `(C2)` with `R₁=69/100`: both W_1 (`7/18≤69/100`) and even Smith's original `4/9≤69/100` hold. Thus the exact comparison is valid at W_1 parameters for every band history; W_1 documents slack in Smith's proof, not a sharp boundary. The sharpness of `R₁` is witnessed instead by `u_m=γ⁻²,u_n=γ⁻²+ε`.

Correction summary: prior-wave W_2 (`g_*`-sharpened first condition) is false; prior-wave W_1 is valid but not sharp; the exact band criterion is Theorem 1 with `R₁` in both conditions.

## 2. Source-lock audit (`QUOTE`/`FACT`/`PROVED`)

- **Primary OCR:** `cre.txt` lines 274-284: `(2.6)` display followed by “where `n>m`, and `β₀>0` can be chosen arbitrarily small, if `g` is sufficiently small”; `(2.7)-(2.9)` at pp.255-256; line 486 summation `(2.46)` “for `κ₀≥7`”; `0.33` occurs exactly twice (p.246 non-adopted `ε₀` and Thm 1 p.262), `0.31` zero times. `lfr2.txt` line 28: Thm 1 assumes `g_k∈]0,γ]`, “proof of Theorem 2 … has not been published yet”; line 34: bound `(0.1)` with constants `E_−,E_+` independent of `k,T_η,U_k`; line 763: `β₀=1/7` example. These confirm prior locators at OCR level; no page-image audit is claimed.
- **Smith TeX:** `sec03.tex:213-218` B4 still literally assumes two-sided `(0.31)` and omits `0<β_B≤1/7`; `2673` fixes `β_B∈(0,1/7]`; `2674` `κ_*>6`; `558-598` Remark 4.7 explicitly “a reading … not a printed statement” (590-591); `4006-4008` notes `β_B=0` makes `D'γ²≤0` fail. Patch: replace B4 by Remark 4.7 properties with `0<β_B≤1/7` fixed before `γ`; `κ_*≥7`; cite `Bal85v` for B1; narrow B2/drop unprinted `(3.132)` via Lemma 4.22(O1). No new analytic gap in Prop 4.30 under Smith's conditions; Theorem 1 gives exact slack only in `(C2)`.
- **Lean:** `BalabanB4.lean:80` has `∃… 0≤βB… 7≤κs…` (so Lean already uses `κs≥7`, unlike TeX `κ_*>6`); `0≤βB` recurs in `UVStability`, `Extensive1`, `Main10_1`, `Admission2`, `GEOx_5/6/8`, `GEOy_3`, `RUNx_1`, `TLw_2`, `TrajectoryVI`. **New nuance:** `Main10_1.exists_rgflow:238` assumes `hβB : 0 < p.b4c.βB`, and `MGw_8.RGIn:123` bundles `hβB : 0 < p.b4c.βB` as an input field; `gamma_small` assumes `0<βB`. Thus the Lean main path carries positivity as an extra source-input field rather than deriving it from `Statement`; patch `Statement`/`Hyp` with `0<βB∧βB≤1/7` or document `RGIn.hβB` explicitly. `Em,Ep` are existential outside box/depth/step/coupling quantifiers, consistent with LF2.
- **`E_±` scope:** with displayed constants, `2max(E_+,E_−+c_Ah)·1096·S⁴=2(1+e20)·17536≈1.702×10¹³` at `S=2,h=e20`, and `D_N≥512e20·16≈3.98×10¹²≫2/137`. `(B4)` alone yields no fixed-box defect/gap seed.

## 3. UV-OS dependency audit (`PROVED-CONDITIONAL`; premises `OPEN`)

From Smith `sec01`, `sec08:950-1137`, `sec09:333-512,816-1015`, `sec10:103-151,194-211,446-471`:
1. Theorem 1.1 gives `(E0′),(E2),(E3)`, translations, `B4` covariance, local fields, scalar short-distance law, Hilbert space/Hamiltonian, nontriviality; **no E1 and no E4**.
2. E4: `sec10:200-211` → `Thm 10.88(iii)` coordinate case; `sec09:4803-4845` says this uses only `E` (Hyp 10.16), translation, `B4`. So `E⇒E4_coord`.
3. E1: `sec10:194-198` → `thm:euclidean(ii)`; `sec08:1070-1105` uses `F4` gap (`E`) for `(AN)` on scalar lists, and `F3`/stress Ward (`Thm 8.46`, assumes `(I2)=IB`) for canonical contact `K=0`, then `spin-form` gives `SO(4)`. So `E+(I2)⇒E1_scalar(D₀,S_{n,≠})`.
4. Nonscalar/frame E1: `thm:euclidean(iii)` needs extra `(SD)` on two-frame lists, frame-list Ward identity, and `(AN)` on one-frame-plus-scalar lists; `OPEN`.
5. Wightman/contacts/sharp time: Thm 11.5 gives scalar `D₀` distributions on `H₀` under `E+(I2)`, explicitly no spatial-coincidence restriction and no sharp-time operator fields; all-field Wightman/contacts `OPEN`.
6. Noncircularity: `(I1)` only in OPE; `(I2)` only Ward/F3 via `(FT)`; `E` in E4 and scalar E1 via `F4/(AN)`; none derived from the others. Averaged UV estimate + tower still does not give `(I1)`; residual `R_ν`-frame OPE with exact `d_C≤5` coincident subtraction is missing for `(I2)`.
7. Unconditional status: `(I1),(I2),E` (equiv. mass gap/seed `D_N≤2/137`), Remark 4.7 line audit, all-field E1/Wightman/contacts are `OPEN`. Audited external artifacts (the external public package existence-only package; Alpöge-Sussman cite-only; Goldstein-Guevara 3D abelian Higgs; Armstrong `balaban-lean` O(N) with two registered `sorry` roots; bharathsrivats strong-coupling area law) close none.

## 4. Reproducibility

`python3 checks.py` (pure stdlib, deterministic, reads no files) → `checks.log`: **17 PASS / 0 FAIL**, covering constants, identities, 144-point equivalence of `(C1),(C2)`, W_2 full band counterexample, terminal refinement, W_1 sharp-threshold adjudication, `E±` arithmetic.

**Sources/credits:** T. Bałaban CMP 109 (1987), 119 (1988), 122 (1989) (publisher-PDF OCR extracts read locally); Smith TeX/Lean audit snapshot; no files copied, no `the public repository` edits.

**Final labels:** Theorem 1, W_2 counterexample/W_1 survival, terminal refinement: `PROVED`/`COUNTEREXAMPLE` (finite exact band algebra, not actual Wilson). Print locks/`E±` scope: `PROVED` formal/arithmetic, `QUOTE` OCR; Remark 4.7 line audit `PROOF SKETCH WITH GAPS`. UV-OS transfer: `PROVED-CONDITIONAL` on open `(I1),(I2),E`; actual 4D SU(2) Wilson existence/mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
