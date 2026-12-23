# report - Product-Gaussian coherence Gram: exact cross-`A` obstruction, `T`-decomposition, and certified pair/multi-edge audit

**Wave/slot:** report (Campaign C10, product-Gaussian coherence and sharp constant) · **Theme:** block
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

## 0. Bottom line

1. **The product-Gaussian "sharp `C=1` PROVED" adjudication in report/360/432 has a proof gap.** The sign-Gram proof of report/117 assumes `A`-seam orthogonality `⟨W_{A,σ},W_{A',σ'}⟩=0` for `A≠A'`. It is false: for the two-edge Hermite monomial `He_1(c_e)He_1(c_f)` (`α=(1,1)`), `⟨W_{e,+},W_{ef,++}⟩=1/8≠0`. report/363 identified this correctly; report/360/432 missed it. Hence product-Gaussian sharp `C_*` is `OPEN` in `[1,2]` (`C=1` unproved; `C=2` and `10/9` remain refuted).
2. **Exact general cross-`A` Gram formula (`PROVED`).** For support `S`, masses `m_e≥1`, `λ_e=2^{-m_e/2}`, `L_A=∏_{e∈A}λ_e²`, `α!=∏_{e∈S}m_e!`,
   \[
   \langle W_{A,\sigma},W_{B,\tau}\rangle
   =\alpha!L_AL_B\Big(\frac{\mathbf1_{\sigma=\tau\text{ on }A\cap B}}{L_{A\cap B}}-1\Big)
   =\alpha!\big(\mathbf1_{\rm compat}L_{A\cup B}-L_AL_B\big).
   \]
   Disjoint cut sets are orthogonal; compatible overlapping cuts are strictly positive (`1/8` example); incompatible overlapping cuts are negative (`-1/8`).
3. **Exact orthogonal `T`-decomposition (`PROVED`) and obstruction to a per-`T` repair.** With `h_{e,σ}=λ_eHe_{m_e}(u_{e,σ})-λ_e²He_{m_e}(c_e)` and `B_e=He_{m_e}(c_e)`,
   \[
   W_{A,\sigma}=\sum_{\varnothing\ne T\subseteq A}\Big(\prod_{e\in A\setminus T}L_e\Big)\Big(\prod_{f\in S\setminus A}B_f\Big)\prod_{e\in T}h_{e,\sigma_e},
   \]
   and distinct `T` are orthogonal. A single `T`-block can exceed `n'^3`: for the transverse pair `α=(1,1)`, `T={e,f}`, `n'=6`, `R_T=2(n'-2)n'^2=288=(4/3)n'^3`, while the total is `(4/21)n'^3`. Thus neither fixed-`A` nor fixed-`T` sign-Gram yields `C=1`; the needed bound is genuinely cross-`T`.
4. **Exact pair/star identities and certified search (`PROVED` identities / `NUMERICAL` search).**
   - `He_m(c_e)`: `R_coh/n'^3=(2^m-2)/(2^m-1)↗1`; hence `C≥1`.
   - transverse parallel pair `m=1`: `R_coh/n'^3=2(n'-2)^2/[n'(3n'+10)]` = `1/11,4/21,9/34` at `n'=4,6,8`, limit `2/3`.
   - collinear pair: `R_coh=n'^3` exactly (hence `C≥1` attained).
   - four-edge star from one vertex: exact `R/n'^3=1044495/1049536, 3976709/3982392, 67076111/67116544` at `n'=4,6,8` (all `<1`, increasing toward 1).
   - Exhaustive pair enumeration (all directions/displacements, masses `1,2`) found max ratio exactly `1.0` (collinear) in `3888` configs at `n'=4` and `26000` at `n'=6`; `324` pair tests with masses `≤6` gave max `1.0`; `7000` random multi-edge (`P=3,4`) trials gave zero ratios `>1` (best `1.0`/`0.92857`). No product-Gaussian counterexample to `R_coh≤n'^3` was found.
5. **Wilson/M2 transport (`PROVED-CONDITIONAL`).** Wilson `V_2`: `R_coh^{(2)}/n'^3=1-(n'-1)/[n'(2n'-1)]↑1` from below, forcing only `C≥1`. Since `C^*g=-n'^{-4}Σ_xw_x(g)` and `D_coh(g)≤n'^4A(g)`,
   \[
   R_{\rm coh}\le Cn'^3,\ \alpha_D=\|D_{\rm block}^{-1}\|\le a_0
   \ \Longrightarrow\ \kappa\le\alpha_D C/n'=O(1/n').
   \]
   This is one full power of `n'` short of M2's `κ≤K/n'^2`: R_coh plus a uniform fibre margin alone cannot close M2. Weighted coherence `C_{wc}=n'^2Λ` has target `C_{wc}≤K ⇔ Λ≤K/n'^2` and needs the weighted/fibre input; the fibre-factor sandwich remains `c_0^{-1}κ_A≤τ^{-1}κ_A≤κ≤α_Dκ_A≤ακ_A`.
6. **Top three attacks for C10.** (A1) Decide product-Gaussian `C_*=1` vs `>1`: search `P≥5`/larger `n'` and prove the global cross-`T` inequality `Σ_TN_T≤n'^3Σ_TD_T` (not termwise; termwise counterexample above). (A2) Actual Wilson: compute `β_W^4`/higher channels for all coarse `g`, test cross-cut positive terms against `n'^3`, and close common-mode elimination/pathwise independence. (A3) Prove fibre margin `α_D` and weighted `(W)`/M2 equivalence; otherwise the sharp transport cost is only `κ≤α_DC/n'`.

## 1. Exact evidence

- General Gram formula derived from Gaussian Hermite identities `E[He_m(u_σ)He_m(c)]=2^{-m/2}m!`, `E[He_m(u_+)He_m(u_-)]=0`; direct polynomial Wick evaluation in exact rational arithmetic confirms all 18 inner products for `α=(1,1)` and the value `1/8`. For `A=B`, formulas recover `||W_{A,σ}||²=α!L_A(1-L_A)` and `⟨W_{A,σ},W_{A,σ'}⟩=-α!L_A²` (`σ≠σ'`).
- `T`-block formula: `K_T(σ,σ')=∏_{e∈T}(1_{σ_e=σ'_e}-L_e)/(1-L_e)`, `m_T(σ)²≤n'^3d_T(σ)`; transverse pair `n'=6` has `R_T=288` vs `n'^3=216`, total `R=288/7`.
- Exact Fraction checks `21 PASS / 0 FAIL` (attached `report.py`): cross-`A` inner products, norms, `T`-block excess, pair formulas, star-4 exact values, single-edge limit.
- Search scripts/logs in the slot: exact count/DP implementations (`coh_core.py`, `coh_fast.py`), C exhaustive pair search (`search_coh.c`, `eval_coh`), random multi-edge search (`rand_search.py`); logs record all maxima and zero ratios above `1`.

## 2. Status ledger

| Claim | Label |
|---|---|
| `A`-seam orthogonality false; `⟨W_{e,+},W_{ef,++}⟩=1/8` | `COUNTEREXAMPLE` / `PROVED` |
| General cross-`A` Gram formula; norms/signs | `PROVED` |
| Orthogonal `T`-decomposition; `m_T²≤n'^3d_T` | `PROVED` |
| Fixed-`T` bound fails: `R_T=(4/3)n'^3` at `n'=6` | `PROVED` / `COUNTEREXAMPLE` |
| Product-Gaussian sharp `C_*` | `OPEN` in `[1,2]`; `C=1` `PROOF SKETCH WITH GAPS`; `C=2`/`10/9` refuted |
| Pair/star identities and exhaustive/random search `≤1` | `PROVED` identities / `NUMERICAL` certified search |
| Wilson `V_2` `C≥1`; `R_coh≤Cn'^3,α_D≤a_0⇒κ≤α_DC/n'` | `PROVED-CONDITIONAL` / `PROVED` algebra |
| Actual 4D SU(2) Wilson all-`g`/all-order coherence, `α_D`, M2, `(SO)/(CM)` | `OPEN` |

**Credits/context.** Internal report reports consulted: report, 115, 116, 117, 356, 360, 363, 368, 376, 432. External context only (no external 4D input, no files copied): Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI); Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, unrefereed); October 2026 Yang-Mills Lean package (Apache-2.0); Shoal issues #8/#11. All actual 4D SU(2) Wilson targets remain `OPEN`; no Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
