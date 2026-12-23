# report - Exact H2-only failure with zero BL/X_avg, pinning-vs-Dobrushin thresholds, and mass-gap routeI testbed separators

**Wave/role:** report (Campaign C13, Proof/Breach 4 synthesis) · **Date:** 2026-12-23.
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` marks inherited results. All new results are exact 1D/2D model-class theorems or exact finite rational certificates; **actual 4D SU(2) Wilson `(BL)`, p=1 `(X_avg)`, uniform `(H2)` and mass gap remain `OPEN`.**

---

## 0. Summary

1. **New exact separation (`PROVED`): `(H2)` fibre pinning can fail arbitrarily while `(BL)` and `(X_avg)` hold with constant zero.** In the 1D alternating-ladder cyclic Ising row toy (visible even rows `τ`, hidden odd rows `σ`, coarse variables `c=τ`, fine cube side `n'=2k`, hidden-only coupling `J_v=0`), the fine law is `μ_J=Unif(τ)⊗π_J(σ)` with `π_J` nearest-neighbour cyclic Ising at coupling `J≥0`, `λ=e^{2J}`. Every cube boundary operator vanishes: `D_x=M_x−P_T=0` for all cube translates `x`; hence `S=Σ_xD_x=0`, so `‖S‖=0` gives `(BL)` with `C_∂=0` and `(X_avg)` with `ε_X=0`. Yet for `f_0(σ)=Σ_jσ_j∈ker E[·|τ]`,
   `Var(f_0)/E'_{2k}(f_0)=k²/(L D_k(λ))`, `D_k(λ)=(k+1)−λ[(λ+1)^{k+1}−(λ−1)^{k+1}]/[(λ+1)^{k+1}+(λ−1)^{k+1}]>0`,
   so `C_A^{min}≥k²/(L D_k(λ))→∞` along growing coupling (e.g. `L_j=2k_j+4`, `J_j=k_j`: lower bound `~(3/2)e^{4k}/k²→∞`). Zero boundary leakage does not bound the fibre constant.
2. **Exact pinning-vs-Dobrushin / conditional-independence table (`PROVED`/`QUOTE`).** At `J=0` hidden coordinates are conditionally independent given visible and `C_A^{min}=k/L=n'/M` (sharp). For every `J>0` conditional independence fails (`E[σ_jσ_{j+1}]=tanh J≠0`), yet pinning stays finite at every finite `J`; at fixed `J`, `sup_{L,k}k/D_k(J)<∞`. The single-site Dobrushin contraction threshold on the hidden chain is `J_D=atanh(1/2)=0.549306…` (`λ=3`, `2tanh J_D=1`); at this threshold the exact ratios `C_A^{min}L` for `k=1..6` are `5,6,153/23,22/3,1625/201,258/29` (ratios to `J=0`: `5,3,51/23,11/6,325/201,43/29`), smooth and finite: Dobrushin is sufficient, not necessary; divergence is driven by `J` growing with scale/tower, not a finite-`J` transition. Both conditional independence and Dobrushin are sufficient-but-not-necessary fragments.
3. **mass-gap routeI testbed table (`PROVED`/`QUOTE`, with OPEN cells named).** In 1D product-block Ising and exact certified 2D Z2 gauge tubes, `(BL)` fails (`‖S‖~L`, `‖S‖=2L_xε_X`) while normalized p=1 `(X_avg)` is `L`-uniform (`ε_X≤1`; tube `ε_X=u⁴/(1+u⁴+u⁸)≤2/(3n')`, exact at `L_x=4,6,8`, `u=1/2`); in the hidden-only ladder both hold with zero while `C_A^{min}` diverges; product-block laws have full-`L²` p=1 `(X_avg)` and product-baseline `(H2)` `C_A=C_B=1` while `(BL)` can fail. Uniform-in-`L` interacting 1D Ising `(H2)` and the all-`L_x` tube formula remain `OPEN`.
4. **Direct `(LD)+(SC)` synthesis.** `(LD)+(SC)⇒(X_avg)` with `B_dir=C_L²q²C_sec/(1−ρ)` is exact algebra, but `(LD)` fails for every fixed `ρ<1` in the constrained hidden-fibre Gaussian (exact deepest layer ratio `(3/(4V))ρ^{-(V−2)}→∞`) and `(SC)` fails in a hidden-block product counterexample `C_sec=n'=2n`. Neither is a blanket product/finite-range consequence; actual-Wilson `(LD),(SC),(X_avg),(BL)` remain `OPEN`.
5. **Exact checks:** pure-stdlib `Fraction` script, **133 PASS / 0 FAIL**: exact `D_k(λ)>0` (`k≤12`, rational `λ`); exact trial ratios `Var/E'=k²/(L D_k)` at `L=3,4,5`, `k=1..L−2`, `λ=2,3`; exact `D_x=0` on all coarse characters/cubes (`L=3,4`); exact threshold table at `λ=3`; exact polynomial leading coefficient `λ²D_k(λ)→k(k+1)(k+2)/3` (`k≤12`); exact 1D Ising F-mode enumeration at `L=4,n=1,t=1/2`.

---

## 1. Model and two lemmas

**Row toy:** `L≥4`, `M=2L` cyclic rows; visible even rows `τ_0..τ_{L−1}` (coarse variables), hidden odd rows `σ_0..σ_{L−1}`. Cube side `n'=2k`; `E'_{n'}(f)=(M/n'^2)Σ_{x=0}^{M−1}E Var(f|outside n' consecutive rows)`. Coarse cube side `n=k`. `V=ker E[·|c]`, `C_A^{min}=sup_{0≠f∈V}Var(f)/E'_{n'}(f)`, `S=Σ_xD_x`, `D_x=M_x−P_T≥0`, `A=Σ_x(I−P_T)`; `(BL)` in `d=1` is `‖S‖≤C_∂`, `(X_avg)` is `S≤ε_XA`. Hidden-only law: `μ_J=Unif(τ)⊗π_J(σ)`, `π_J(σ)∝exp(JΣ_{j∈Z_L}σ_jσ_{j+1})`, rational weights `λ^{#aligned}`, `λ=e^{2J}`.

**Lemma 1 (`PROVED`, zero boundary leakage).** For every cube `x` and coarse `F(τ)`, `g_x=F−P_TF` depends on `τ` inside `T(x)`; the fine exterior reveals exactly `τ_{T(x)^c}` plus hidden spins outside, and `σ` is independent of `τ`, so `P'_x(g_x∘c)=E[g_x|τ_{T^c}]=0`. Thus `D_x=M_x−P_T=0`, `S=0`, `‖S‖=0`, `(X_avg)` holds with `ε_X=0`, `(BL)` with `C_∂=0`. ∎

**Lemma 2 (`PROVED` lower bound).** On `L²(π_J)`, `P_j=E[·|σ_{T_j^c}]`, `G=Σ_j(P_j−I)`. Each hidden block `T_j` appears in two cube translates (even/odd `x`), so `E'_{2k}(f)=(L/k²)Σ_j E Var(f|σ_{T_j^c})=(L/k²)⟨f,(−G)f⟩` for hidden functions. For `f_0=Σ_iσ_i`, transfer-matrix block means give `(−G)f_0=D_k(λ)f_0` with the formula above; positivity from `D_k=k−Σ_{r=1}^k m_r`, `m_r=(t^r+t^{k+1−r})/(1+t^{k+1})∈[0,1)`, `t=tanh J`. Hence `f_0∈V` and
`Var(f_0)/E'_{2k}(f_0)=k²/(L D_k(λ))≤C_A^{min}`. ∎

**Corollary (`PROVED`).** `λ²D_k(λ)→k(k+1)(k+2)/3`, so `D_k(e^{2J})~[k(k+1)(k+2)/3]e^{−4J}` and `C_k(J,L)~3k e^{4J}/[L(k+1)(k+2)]`. Taking `L_j=2k_j+4`, `J_j=k_j` gives `C_A^{min}→∞` while `‖S‖=ε_X=0`. ∎

**Exact finite instances** (`Var/E'=k²/(L D_k)`, all exact rationals): `(L,k,λ)=(4,1,2): 5/8`, `(4,2,2): 7/8`, `(4,1,3): 5/4`, `(4,2,3): 3/2`, `(5,1,2): 1/2`, `(5,2,2): 7/10`, `(5,3,2): 123/140`; exact `D_x=0` certificates pass for `(3,1,2),(4,1,2),(4,2,2),(4,1,3)`.

---

## 2. Pinning vs Dobrushin and conditional independence

- Conditional independence given visible implies `C_A^{min}≤n'/M=k/L` (sharp at `J=0`); it fails for every `J>0` since hidden neighbours correlate (`tanh J≠0`), yet pinning is finite for every finite `J`. Sufficient, not necessary.
- Single-site Dobrushin row sum on hidden chain is `2tanh J<1 ↔ J<J_D=atanh(1/2)`, `λ=3`. Exact values at `λ=3`:

| `k` | `D_k(3)` | `C_A^{min}L` | ratio to `J=0` (`R=k/D_k`) |
|---:|---|---:|---:|
| 1 | 1/5 | 5 | 5 |
| 2 | 2/3 | 6 | 3 |
| 3 | 23/17 | 153/23 | 51/23 |
| 4 | 24/11 | 22/3 | 11/6 |
| 5 | 201/65 | 1625/201 | 325/201 |
| 6 | 174/43 | 258/29 | 43/29 |

At fixed `J` (`λ>1`), `D_k→k+1−λ` so `k/D_k→1` and pinning is uniform in `L,k`; at `J→∞` fixed `k,L`, `C_k~[3k/(L(k+1)(k+2))]e^{4J}→∞`. Dobrushin fails at `J>J_D` while pinning remains finite: Dobrushin is conservative, and the real obstruction is coupling growth with scale/tower (cf. `k=1` threshold `J>(1/4)log L`). All are toy statements, not actual Wilson.

---

## 3. Low-D mass-gap routeI testbed separation table

| model | `(BL)` | `p=1 (X_avg)` | uniform `(H2)` fibre | status |
|---|---|---|---|---|
| 1D product-block Ising (`c_y=σ_{2y}σ_{2y+1}`, `β>0`) | fails all `L`: `⟨F,S_LF⟩=L(q_n(t)+o(1))`, `q_n>0` | holds `L`-uniform: `ε_X≤1`, mode ratio `→q_n/a_n∈(0,∞)` | `OPEN` uniform-in-`L`; finite `M=8` data tame (`1.12295617,1.00569938` at `β=0.1`) | BL/Xavg `PROVED`; H2 `OPEN` |
| 2D Z2 gauge tube (`L_x×2`, `n'=2`, `u=tanhβ`) | fails (`L_x=4,6`, `L_x=8,u=1/2` exact): `ε_X=u⁴/(1+u⁴+u⁸)`, `‖S‖=2L_xε_X→∞` | holds `L_x,u`-uniform: `n'ε_X=2u⁴/(1+u⁴+u⁸)≤2/3` | `OPEN`; all-`L_x` formula `OPEN` | certified cases `PROVED` |
| 1D hidden-only alternating-ladder Ising (`J_v=J_p=0`) | holds with zero: `D_x=0∀x`, `‖S‖=0` | holds with zero: `S=0`, `ε_X=0` | fails along growing `J`: `C_A^{min}≥k²/(L D_k(J))→∞` (e.g. `J_j=k_j,L_j=2k_j+4`) | **new `PROVED`** |
| Product-block independent laws (any `d`) | can fail (sparse high-degree blocks) | holds full-`L²`: `ε_X≤1−((n'−1)/(n'+1))^d` | product baseline `C_A=C_B=1` at `n'=2n` | Xavg `PROVED`; H2 `QUOTE` |

Bounded-aspect no-bypass remains: `p=1 (X_avg)⇒(BL)` with `C_∂≤(2+8/n')^d B≤256B` on minimal 4D tori (`16λ⁴` general aspect). On growing aspect BL fails while normalized Xavg stays bounded; hidden-only ladder has both zero while H2 diverges; sparse product laws have H2/Xavg but BL fail. So `(BL)`, `(X_avg)`, `(H2)` fibre are logically independent targets.

---

## 4. Direct `(LD)+(SC)` status and audit notes

- Exact algebra: `(LD)` (depth `ρ^r` operator bounds `C_Lqρ^r`) `+` `(SC)` (`C_sec/n'`) `⇒` `(X_avg)` with `B_dir=C_L²q²C_sec/(1−ρ)`.
- Exact obstructions: constrained hidden-fibre Gaussian deepest layer `(3/(4V))ρ^{-(V−2)}→∞` for every fixed `ρ<1` (`(LD)` fails; `ρ_V=1−c/V` sends `1/(1−ρ_V)→∞`); hidden-block product law has `C_sec=n'` (`(SC)` fails). Surviving d=1 product-measure theorem: single-link extremal `C_sec(A)≤n'M_e/T` all aspects; all-`d` collinear chains.
- Audit: report's phrase "`V` consists exactly of mean-zero functions of `σ`" is imprecise when `τ` is nontrivial (`V=ker E[·|τ]` also has `τ`-dependent hidden-mean-zero functions); our no-go only uses explicit `f_0(σ)=Σσ_j`, so unaffected. Equality `C_A^{min}=k²/(L D_k)` is inherited as hidden-sector/full-space numerical match (`QUOTE`), while our lower bound is `PROVED`. `k=1` reproduces `D_1(λ)=2/(λ²+1)` and `(e^{4J}+1)/(2L)` of report. Code uses normalized `λ`-weights directly, avoiding the old report `J_code=2J_true` convention. No stale coherence constants used; all actual-Wilson inputs remain `OPEN`, no a Clay-level result/a breakthrough claim.

**Consumer takeaway:** zero boundary leakage (`D_x=0`) does not imply NC1 fibre pinning; conditional independence and Dobrushin are sufficient fragments only; a Wilson `(H2)_diag` proof must prove `Var(f|c)≤C_A E'_{n'}(f)` for all `f` uniformly over the tower (including growing `β_k` up to `k+2`) plus NC2 summable `C_B` separately.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
