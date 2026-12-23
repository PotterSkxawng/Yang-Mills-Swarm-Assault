# report - R1 Red-Team: Opening 19 (R8 fixed-margin cross/leakage and interpolation delta)

**Slot:** report · **Role:** R1 Red-Team · **Opening 19:** R8 fixed-margin cross/leakage and interpolation delta
**Date:** 2026-12-23 · **Work dir:** `[redacted]/yang-mills/the working archive` (all writes here)
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`, `ERRATUM`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson target remains `OPEN`.** No unconditional proof and no actual-Wilson counterexample of `δ_j² ≤ m K_2 / n_{j-1}` (fixed margin `m=C_A^0−α_j>0`, fixed `C_A^0>1`) exists in the audited corpus. The load-bearing inputs (all-`f` `κ_j=O(1/n)` or `δ_j²=O(m/n)` at the top Wilson step, weak coupling, and every non-Wilson intermediate tower law `μ^{(j)}`) are unchanged.

2. **Core algebra, conditional chain, and obstruction package survive an independent from-scratch exact audit (`PROVED`).** `the working archive` (pure exact `Fraction`, exact LDLᵀ positivity, rigorous rational bisection) runs **`PASS=704 FAIL=0`** (`checks.log`). It independently re-derives all Opening-19 constants and tests every advertised inequality/obstruction.

3. **New sharpened defect-excess cross bound (`PROVED`, this slot).** With
   `η_- := max(0, 1−λ_min(A^{-1/2}B_cA^{-1/2}))`, `ε := max(0, β−1)`, `η_-<1`,
   \[
   \boxed{\ \delta^2\ \le\ \alpha_D\,\beta\,\frac{\eta_-+\varepsilon}{1-\eta_-}\ }\tag{0.1}
   \]
   (combining the report defect-excess `κ≤(η_-+ε)/(1+ε)` with the report bound `δ²≤α_Dβκ/(1−κ)`). It is **never worse** than the report bound `α_Dβ_0(η_-+ε)(1+ε)/(1−η_-)²` and is **strictly sharper** whenever `β(1−η_-)<β_0(1+ε)`: exact 4×4 block-diagonal witness `δ²=1/2 = new < old=9/10`; strict in **231/250** random exact block-diagonal direct-sum trials; exact equality on every scalar boundary extremal.

4. **Sharp scalar extremal classification (`PROVED`, this slot).** For scalar blocks with `0<T≤τI`, `0≤T_c≤I`, fixed `α,β`:
   \[
   \sup \delta^2=\beta\Big(\alpha-\frac1\tau\Big),\qquad q=\kappa\le 1-\frac1{\alpha\tau},
   \]
   with supremum **not attained** for `δ²>0` and equality in the fibre-excess bound `δ²≤β(α−1/τ)` only in the limit `D↑τ, C↓0`. At `(α,β,τ)=(3/2,1,1)` the sharp sup is `1/2`; the explicit rational sequence
   `T_k=[[1/(1+3k²), k/(1+3k²)],[k/(1+3k²), (2+9k²)/(3(1+3k²))]]`, `B_c=2/(2+9k²)`, has `0<T_k≤I`, `α=3/2`, `β=1`, and `δ²=1/2−1/(2+9k²)↑1/2` (k=1: 9/22, k=4: 36/73≈0.49315, k=10: 0.49946), improving report's `1/4` and report's `17/38≈0.4474` while staying fully rational.

5. **4×4 strict-gap certificate independently verified and repaired (`PROVED` / `ERRATUM`).** Exact from-scratch brackets: `α∈[1.6409417136227493,…]`, `β∈[1.5142554500197134,…]`, `δ²∈[0.19746439209562322,…]`, `C_B^min(2)∈[1.8355460439435842,…]<2`, true Gram `β+δ²/(2−α)=2.064206250732202…`. Every report rational interval fraction is valid and contains the true value; its monotone lower bound `635906980912029763319345138475606361/308063683407140223628203029721776128≈2.064206250730>2` is valid. report's `2.067735754983` is **above** the true Gram (a wrong-direction comparison), not a lower bound. report/145's Rayleigh repair `α_lo=691160/421219`, `β_L+δ²_L/(2−α_lo)=973010003330674/472311916536031≈2.060100474>2` is valid; report's printed numerator `28386170258612/472311916536031≈0.0601<2` is a typo (`ERRATUM`).

6. **Quantifier / erratum findings (`PROVED` audit).**
   - `C_A^0>1` **alone does not give a positive margin**: need `∃ C_A^0>1, m>0` with `sup_j α_j ≤ C_A^0−m` uniformly. Exact counterexample to the bare implication: `C_A^0=5/4>1`, `α=3/2 ⇒ m=−1/4<0`. On the actual cube form, `0<T≤aI` with `a=(L/n)^d` (e.g. `L/n=4 ⇒ a=256`, floor `α≥1/a=1/256<1`), not `T≤I`; the normalized class `T≤I` (`a=1`) is an abstraction. At `C_A^0=1` the strong-coupling lower bound `α≥n/(n+1)` (report `QUOTE`) makes `m_n≤1/(n+1)→0`, so the target becomes the stronger `O(1/n²)` shape.
   - report §1/§4.1 **direction wording erratum**: `α≥R_A` gives `m=1−α ≤ 1−R_A=1/(n+1)−β_W²/[16(n+1)²]+O(β_W⁴)`, an **upper** bound on the available margin, not a "margin lower bound". Consequently `K_{2,min}^{trial}=nδ_trial²/m_exp` (lower-bound trial `δ_trial²` divided by upper-bound margin) is a **necessary lower bound** on the `K_2` required by the trial, and "worst at `n=2`" holds only for that displayed trial expression, not as an all-`f` worst-case theorem. The arithmetic values themselves are correct (`K_2^{trial}(2)=3009/81920000, 759/5120000, 39/8192` at `β=1/10,1/5,1`; crossover `26<n*<27` at `β=0.1`; corrected `1+1/(4β²)` factor).
   - report printed repaired numerator typo noted above.
   - **Stale public artifacts** still present in `the public repository` (catalogued §6, not edited by this slot): `research/LEAN_COUNTEREXAMPLE_CERTIFICATES.md` §2.4 lines 77-82, `research/report.py` line 155, `research/report.txt` line 60, and `lean/YM/report/Counterexamples.lean` theorem `strict_gap_gram_gt_two` still present the old `α_U`-based `2.067735…>2` as a strict-gap certificate, while `research/H2_CROSS_CERTIFICATES.md`, `lean/YM/W36Cavalry.lean`, and `research/CAVALRY_LEAN.md` already contain the correct erratum and repaired bounds. Integrator action recommended.

7. **No hidden circularity; threshold lemma and coherence-route nuance verified (`PROVED-CONDITIONAL`).** Consumer chain is one-way sufficient. At margin `m_j≍N_j^{-θ}` and `δ_j²≍N_j^{-p}` on a dyadic tower, summability holds iff `p>θ`; canonical shape `δ²≤mK_2/N` with bounded `K_2` iff `p≥θ+1`. At `C_A^0=1` (`θ=1`): `p=1` non-summable, `1<p<2` summable but `K_2` unbounded (`p=3/2` verified), `p≥2` canonical. Weaker live route: `R_coh≤C n'^3` + `(X)` (`ρ≤ρ_0<1`) gives `κ≤K_1/n` with `K_1=α_D C ρ²/[2(1−ρ²)]` (hence `δ²=O(m/n)`, not `O(n^{-2})`); `R_coh≤C n'^2` is dead at order `β_W²` (`QUOTE` earlier working reports).

8. **External survey integration (an earlier working report, verified hands-off).** No verified external input closes Opening 19 or supplies a 4D Wilson estimate: rStation preprints #2/#4/#10/#11 (corner inequalities, purity/Dobrushin/forced-Hessian) are unrefereed, AI-generated, self-claimed; Yi Yu Zenodo 25530047 gives exact rational SU(3) plaquette bounds only at fixed `β=6`/fixed spacing (no continuum/gap, not this operator bound); an external public claim October package `yang-mills-group/YM@319ecd5…` (Apache-2.0) and Shoal issues #8/#11 give no mass gap; Alpoge-Sussman (unlicensed) is cite-only. These are external context only, not proof inputs.

---

## 1. Setup, exact identities, and bound ladder

Let `T=[[A,C],[C*,D]]≻0` on `H_c⊕H_v`, `S_0:=A−CD^{-1}C*≻0`, `B_c:=T_c|_{H_c}≥0`,
`α:=‖(T^{-1})_{vv}‖`, `α_D:=‖D^{-1}‖`, `β:=‖B_c^{1/2}S_0^{-1}B_c^{1/2}‖`, `β_0:=‖A^{-1/2}B_cA^{-1/2}‖`, `κ:=‖A^{-1/2}CD^{-1}C*A^{-1/2}‖`, `δ²:=‖D^{-1}C*S_0^{-1}B_c^{1/2}‖²`
(`QUOTE` earlier working reports/report, re-derived in `checks.py §A` on random/scalar blocks).

Exact facts (`PROVED`, checked): `(T^{-1})_{vv}=D^{-1}+Q_{\rm op}^*Q_{\rm op}` with `Q_{\rm op}:=S_0^{-1/2}CD^{-1}`; `α_D≤α`, `β_0≤β≤β_0/(1−κ)`, `α=α_D+Q²` in scalar blocks, `δ²=α(β−β_0)=κ α β` in scalar blocks. The audited bound ladder is:

| # | Bound | Status | Source |
|---|---|---|---|
| L1 | `δ² ≤ α_D β_0 κ/(1−κ)²` | `PROVED` | report |
| L2 | `δ² ≤ α_D β κ/(1−κ)` | `PROVED`, sharper than L1 iff `β(1−κ)<β_0` | report |
| L3 | `δ² ≤ β‖Q_op‖² ≤ β(α−1/a)` for `0<T≤aI` | `PROVED` | report Thm 1 |
| L4 | `κ ≤ (η_-+ε)/(1+ε)`, `δ² ≤ α_Dβ_0(η_-+ε)(1+ε)/(1−η_-)²` | `PROVED` | report Thm 2 |
| **L5** | **`δ² ≤ α_D β (η_-+ε)/(1−η_-)`** | **`PROVED`, new; never worse than L4** | **this slot, §4** |

All five are valid; none globally dominates all others. L1 vs L2 non-dominance witness (`checks.py §C`): `A=diag(1,1)`, `D=diag(1,5/9)`, `C=diag(2/3,0)`, `B_c=diag(1,9/5)`: `α=α_D=β=β_0=9/5`, `κ=4/9`, `δ²=36/25`, L1=`2916/625`, report-old=`324/125 < L1` (so L1 does not uniformly improve report; report BUG 1 confirmed). report example: two block-diagonal scalar channels give `0<T≤I`, `α_D=3/2, β_0=6/5, β=40/33, κ=1/4, δ²=1/2`, L2=`20/33`, L1=`4/5`, ratio `33/25` (confirmed).

**Quantifier-correct target (T\*) (`PROVED` audit).** There exist `C_A^0>1`, `m>0`, `K_1,K_2<∞` independent of step `j`, depth `k`, torus `L_0`, and `n` along a fixed-aspect dyadic tower such that for **every** step `j` and every intermediate law `μ^{(j)}`:
`α_j ≤ C_A^0−m`, `β_j ≤ 1+K_1/n_{j-1}`, `δ_j² ≤ m K_2/n_{j-1}`.
Equivalently, using L2: `α_{D,j}≤a_0`, `β_j≤b_1`, `κ_j≤κ_0<1`, `κ_j≤K_0/n_{j-1}` imply `δ_j²≤a_0b_1K_0/[(1−κ_0)n_{j-1}]`, i.e. `K_2=a_0b_1K_0/[m(1−κ_0)]`. `K_2` depends on `m` (`1/m`); `C_A^0>1` alone is **not** the hypothesis - uniform `α_j≤C_A^0−m` is.

---

## 2. 4×4 strict-gap example: independent exact audit

Exact matrices (report (2.1), `checks.py §A`):
`T=[[23/40,3/20,1/10,−3/40],[3/20,27/40,−1/8,3/40],[1/10,−1/8,29/40,−1/10],[−3/40,3/40,−1/10,7/10]]`, `B_c=diag(3/5,7/10)`.
Verified exact: `T>0` (`det T=421219/2560000`), `I−T>0` (`det(I−T)=12979/2560000`), `B_c>0`, `S_0>0`, `S_a>0` at `a=1/2`, `2S_a−B_c=[[503/1120,67/160],[67/160,81/160]]≻0` ⇒ `C_B^min(2)<2`; exact `421219·(T^{-1})_{vv}=[[632880,60360],[60360,628720]]`; Gershgorin `α_U=693240/421219`; Rayleigh `v=(1,1)` gives `α_ray=691160/421219`.

Rigorous rational brackets (60 bisection steps, exact LDLᵀ; independent of report code):

| quantity | true value (decimal of bracket) | report exact interval (valid?) |
|---|---:|---|
| `α` | `1.6409417136227493` | `[3039911398375305715/1852540753360715776, 1519955699188210087/926270376680357888]` - VALID, contains true |
| `β` | `1.5142554500197134` | `[1664941474719/1099511627776, 52029421085/34359738368]` - VALID |
| `δ²` | `0.19746439209562322` | `[77043236778926958143327/390162681794923669225472, 9630404597393188891701/48770335224365458653184]` - VALID |
| `C_B^min(2)` | `1.8355460439435842` | `[1009102109317/549755813888, 2018204218635/1099511627776]` - VALID, upper `<2` |
| Gram | `2.064206250732202` | lower `635906980912029763319345138475606361/308063683407140223628203029721776128` = `β_lo+δ²_lo/(2−α_lo)≈2.064206250730 >2` - VALID monotone lower |

Direction audit: `f(α)=β+δ²/(2−α)` is **increasing** in `α`; `α_lo≤α≤α_U` gives `f(α_lo)≤f(α)≤f(α_U)`. report used `α_U=693240/421219` and obtained `412794956616986/199636223159659≈2.067735754983`, which is **above** the true Gram upper bracket `2.064206250734` and therefore **cannot** be a lower bound (`ERRATUM`, confirmed). The strict-gap conclusion survives by two independent valid certificates: (i) exact `2S_a−B_c≻0` gives `C_B^min(2)<2`; (ii) report's exact interval monotone lower bound `>2` and/or `β_L+δ²_L/(2−691160/421219)=973010003330674/472311916536031≈2.060100474>2` using report/145's Rayleigh `α_lo`. report's printed `28386170258612/472311916536031≈0.0601<2` is an `ERRATUM` (invalid as printed; use `973010003330674/472311916536031`).

---

## 3. Scalar extremals and classification

For any scalar block `T=[[a,c],[c,d]]>0`, `T_c=diag(e,0)`, `Δ=ad−c²`, `q:=c²/(ad)∈[0,1)` (`checks.py §B`):
`α=a/Δ=1/[d(1−q)]`, `α_D=1/d`, `β_0=e/a`, `β=ed/Δ`, `κ=q`, `δ²=ec²/Δ²=qαβ=α(β−β_0)=βQ²`, `α=α_D+Q²` with `Q²=c²/(dΔ)`. Also `e_old=α_Dβ_0κ/(1−κ)²` and `e_137=α_Dβκ/(1−κ)` are both **exact equalities** on every scalar block.

**Lemma (`PROVED`).** If `0<T≤τI` (`τ>0`), then `D=d≤τ`, hence `q=1−1/(αd)≤1−1/(ατ)` and
\[
\delta^2=q\alpha\beta\le\beta\Big(\alpha-\frac1\tau\Big). \tag{3.1}
\]
Conversely the boundary family of report at `τ=1`, scaled by `τ`, has supremum `β(α−1/τ)`; equality in (3.1) for `δ²>0` is impossible because `q=1−1/(ατ)` requires `d=τ`, where `T≤τI` forces `c=0` (`c²≤(τ−a)(τ−d)=0`). Thus the supremum is not attained.

**Explicit rational sharp sequence at `(α,β,τ)=(3/2,1,1)` (`PROVED`, checked k=1..25):**
\[
T_k=\begin{pmatrix}\frac1{1+3k^2}&\frac{k}{1+3k^2}\\[2pt]\frac{k}{1+3k^2}&\frac{2+9k^2}{3(1+3k^2)}\end{pmatrix},\qquad
B_{c,k}=\frac{2}{2+9k^2}.
\]
Then `T_k>0`, `det(I−T_k)=0` (so `T_k≤I`), `α=3/2`, `β=1`, `κ=3k²/(2+9k²)`, `β_0=1−κ`, and `δ²=1/2−1/(2+9k²)↑1/2`. Table: k=1 `9/22=0.40909`; k=2 `9/19=0.47368`; k=4 `36/73=0.49315`; k=10 `225/454=0.49559`; k=25 `5625/11254≈0.49982`. This improves the cited report value `1/4` and report's `d=19/20` value `17/38≈0.44737`, and is fully rational (no `√`).

**Consequences (`PROVED`/`COUNTEREXAMPLE`, abstract scalar class only):** no combination of endpoint values, fractional/inhomogeneous Stein interpolation, scalar Gram/Schur/resolvent algebra, positivity, or the natural norm box `T≤τI` (`τ≥1`) forces `δ²=O(m/n)`; `q=κ` is weight-invariant under scalar diagonal congruences and can be held fixed while endpoints vary. report's fixed-margin pair (`T=[[1/2,2/3],[2/3,2]]≤3I`, `α=9/10, β=1, q=4/9, δ²=2/5`) sits below its own `τ=3` supremum `α−1/τ=17/30≈0.5667`; report's shrinking-margin family (`n=1..12` checked: `T_n≤4I`, `α=n/(n+1), β=1, δ²=4n/[9(n+1)]`, margin `1/(n+1)`, `K_2,min=4n²/9`, `C_B^min(1)=1+4n/9`) and report's sublinear family (`n=m²`, `m=3..20`: `α=m/(m−2)`, `β=1`, `κ=1/(m−1)`, `δ²=m/[(m−2)(m−1)]=Θ(n^{-1/2})`, `K_2=m³/[(m−1)(3m−8)]~√n/3→∞`) are verified exactly. These are **not** actual SU(2) Wilson counterexamples.

---

## 4. New sharpened defect-excess bound (L5)

**Theorem (`PROVED`, this slot).** Let `η_- := max(0,1−λ_min(A^{-1/2}B_cA^{-1/2}))`, `ε := max(0,β−1)`, `η_-<1`. Then
\[
\kappa\le\frac{\eta_-+\varepsilon}{1+\varepsilon},\qquad
\boxed{\ \delta^2\le\alpha_D\,\beta\,\frac{\eta_-+\varepsilon}{1-\eta_-}\ }\ \le\ \alpha_D\beta_0\frac{(\eta_-+\varepsilon)(1+\varepsilon)}{(1-\eta_-)^2}.
\]
**Proof.** `B_c≥(1−η_-)A`; `β=` `‖B_c^{1/2}S_0^{-1}B_c^{1/2}‖≤1+ε` gives `B_c≤(1+ε)S_0≤(1+ε)(A−K)` with `K=CD^{-1}C*`; hence `(1+ε)K≤(η_-+ε)A`, proving the `κ` bound and `1−κ≥(1−η_-)/(1+ε)`. L2 then gives `δ²≤α_Dβκ/(1−κ)≤α_Dβ(η_-+ε)/(1−η_-)`. Since `β≤β_0/(1−κ)≤β_0(1+ε)/(1−η_-)`, L5 is `≤` the report L4 bound; strict whenever `β(1−η_-)<β_0(1+ε)`. ∎

Checks: exact equality on every scalar boundary point (where `η_-=κ=ρ`, `ε=0`, `β=1`, `β_0=1−ρ`); exact strict witness (block diagonal of scalar `T_1=diag(1,2)`, `B_1=9/10` and `T_2=[[1,1],[1,2]]`, `B_2=1/2`; `0<T≤4I`, `0<B_c≤1`): `α=1, α_D=1/2, β=1, β_0=9/10, κ=1/2, δ²=1/2, η_-=1/2, ε=0`; L4=`9/10`, **L5=`1/2`=δ²**; strict in **231/250** deterministic random exact direct-sum block-diagonal trials (250 accepted; 0 violations of L2-L5, fibre-excess, `κ` bound). Scope: abstract operator inequality; no actual-Wilson input.

---

## 5. Quantifier, threshold, trial, and coherence audit

1. **Fixed `C_A^0` vs margin (`ERRATUM` wording).** `C_A^0>1` does not imply `m>0`; need `sup_j α_j≤C_A^0−m`. Counterexample to the bare implication: `C_A^0=5/4>1`, `α=3/2`. On the actual cube-form Riesz operator `T=n'^{-d}∑(I−P'_x)`, `0<T≤aI` with `a=(L/n)^d`; for legal `L/n=4`, `a=256` and the floor is `1/a=1/256`, so `α<1` is possible (scalar example `α=9/10`). The normalized class `0<T≤I` (`a=1`) is an abstraction. At `C_A^0=1`, report's `α≥n/(n+1)` makes `m_n≤1/(n+1)→0`; the pointwise shape `δ²≤mK_2/n` then asks for `O(1/n²)` (report phase: `p≥2`), stronger than summability (`p>1`). Fixed `C_A^0>1` requires a genuine uniform gap above `sup α_j`; `m` is part of the theorem, `K_2=K_2(m)∼1/m`.

2. **Tower thresholds (`PROVED`; report Lemma 2.1 confirmed).** For `m_j≍N_j^{-θ}`, `δ_j²≍N_j^{-p}` on a dyadic tower (`N_j=2^jN_0`): `∑(C_{B,j}−1)` converges iff `p>θ` (geometric series); canonical `δ²≤mK_2/N` with bounded `K_2` iff `p≥θ+1`; at `p=θ`, `C_B−1=Θ(1)` non-summable. At fixed margin (`θ=0`), any `p>0` is summable, `p≥1` canonical. At `C_A^0=1` (`θ=1`): `p=1` non-summable; `p=3/2` summable but `K_2~√N` unbounded (exact natural-margin family `T_N=[[1,√y],[√y,(N+1)/N+y]]`, `T_c=diag(1−y/D,0)` verified for `p=1,2` at `N=2..12` and `p=3/2` at `N=m²`); `p≥2` canonical. Consumer constants: `C_B≤β+δ²/m≤1+(K_1+K_2)/n`; `∏C_B≤exp(2(K_1+K_2)/n_0)` (`K_1=K_2=1,n_0=2` first 12 factors `≤e`).

3. **Strong-coupling trial arithmetic (`PROVED` arithmetic; `PROOF SKETCH WITH GAPS` as all-`f` upper; `QUOTE` trial counts).** `L_odd=β_W²(7n²+2)/(256n⁶)`, `L_even=β_W⁴(2n−1)²/(1024n⁴)`; `n(L_odd+L_even)` strictly decreasing for `n=2..64` (checked at `β=0.1`); `K_2^{trial}(2)=(30β²+9β⁴)/8192` = `3009/81920000`, `759/5120000`, `39/8192` at `β=1/10,1/5,1`; crossover `26<n*<27` at `β=0.1` (`n*≈26.96`). Factor slip confirmed: at `n=2,β=0.1`, `β²/n⁴+β⁴/n²=13/20000 > 27/80000=β⁴(1+1/(8β²))/n²`; corrected `1+1/(4β²)` gives exact equality. **Direction erratum:** `α≥R_A` gives `m≤m_exp:=1−R_A`; the trial lower bound `δ_trial²≤δ²` gives `nδ_trial²/m_exp ≤ nδ²/m_actual`, so `K_{2,min}^{trial}=nδ_trial²/m_exp` is a **lower bound** on the `K_2` the trial forces, not an upper threshold; report's "margin lower bound" and "worst `K_2` at smallest `n`" should be reworded to "trial lower bound maximized at `n=2` over the displayed trial expression".

4. **Coherence route (`PROVED-CONDITIONAL`, no circularity).** From H2_CROSS (1.8): `κ≤α_D[ρ²/(1−ρ²)]R_coh/n'^4`. `R_coh≤C n'^2` gives `κ≤α_D C ρ²/[4(1−ρ²)n²]` (`n'=2n`); `R_coh≤C n'^3` gives `κ≤K_1/n` with `K_1=α_D C ρ²/[2(1−ρ²)]` (sample `α_D=2,C=3/2,ρ=2/3 ⇒ K_1=6/5`; checked all `n`). Via L2, `δ²≤α_DβK_1/[(1−κ_0)n]`, so report item 8's weaker route survives; it still needs all-`g` uniform `R_coh≤C n'^3` (only conditional/sketch for Wilson), `(X)` with `ρ_0<1`, bounded `α_D,β`. The raw `R_coh≤Cn'^2` route is obstructed at order `β_W²` (`R_coh~(n')³` flat-face channel, `QUOTE` earlier working reports; not contradicted by report's weighted `ν~(n')^{-2}`). The consumer chain uses only the sufficient Gram direction, never feeds `C_B` back into `δ²`; no `δ`-from-`C_B` loop found.

---

## 6. Public-record / stale artifact findings for the integrator (no edits made)

The public repo already contains report's correct `research/H2_CROSS_CERTIFICATES.md` (with erratum and repaired exact intervals) and W36Cavalry/CAVALRY_LEAN erratum lemmas. However these public artifacts still present the **invalid direction** as a strict-gap certificate and should be patched by the integrator:

| Public artifact | Problem | Suggested repair |
|---|---|---|
| `the public repository/research/LEAN_COUNTEREXAMPLE_CERTIFICATES.md` §2.4 lines 77-82 | Gershgorin gives `α_U=693240/421219` (upper bound); text uses it in `β_L+δ²_L/(2−α_U)=412794956616986/199636223159659≈2.0677>2` as "exact rational strict gap" | Replace lower-bound step by valid `α_lo=691160/421219` Rayleigh ⇒ `973010003330674/472311916536031≈2.0601>2`, and/or report exact interval `C_B^min(2)<1.83555`, Gram `≈2.06421>2`; note `α_U` gives an upper comparison |
| `the public repository/research/report.py` line 155 + `report.txt` line 60 | `gram_L` computed with `α_U` labelled PASS strict-gap check | Add valid check with `α_lo=691160/421219` or report interval; relabel old arithmetic value as rejected erratum |
| `the public repository/lean/YM/report/Counterexamples.lean` lines 212-219 (`strict_gap_gram_gt_two`) | Comment claims "Rational strict-gap arithmetic: 2 < beta_L + delta2_L/(2 - alpha_U)" - arithmetic true but the implied lower-bound use is invalid | Rename/annotate as the *old invalid-direction value* (cf. `W36Cavalry.erratum_old_value`), and point to `erratum_repaired_lower`; no false Lean theorem, misleading docstring |
| `the public repository/research/CAVALRY_LEAN.md` / `lean/YM/W36Cavalry.lean` | Already contain correct erratum (`erratum_direction`, `erratum_repaired_lower`); no change needed | Keep |

Private working copies `research/H2_CROSS_BOUND.md` (original report), `research/H2_CROSS_CERTIFICATES.md` (report repair), and `research/H2_CROSS.md` (stale (1.4) "sharpens" wording / factor `1/(8β²)` / Lemma 2 display typo) are not edited here either; report/144/145 errata (E1-E10) remain the drop-in guidance for those working files. Sibling report..171/174 were still skeletons during this audit (no new claims to referee); re-check when they land.

---

## 7. External sources and credit (report survey; no external proof input)

Credited as reference/context only, never as 4D SU(2) Wilson proof inputs: **Shoal** `https://shoal.club/shoal/yang-mills-mass-gap` issues #8 and #11 (no mass gap); **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from Wilson lattice, no unique infinite-volume limit/gap); **Alpoge-Sussman** `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (cite only, unlicensed, no files copied); **rStation** AI preprints #2/#4/#10/#11/#20 (`rstation.ai`, unrefereed `CLAIMED` corner/Dobrushin/forced-Hessian/purity claims; not replayed here; constants not imported); **Yi Yu**, Zenodo 25530047 (DOI 10.5281/zenodo.25530047, certified 4D SU(3) plaquette bounds at `β=6`, fixed spacing, exact rational certificates, no gap/continuum; adaptation only); **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, not pure 4D YM); **Francescato** Hexagon 2612.00919v3/2612.03348v2 (3D SU(2), not 4D); **Misumi** arXiv:2612.00849, **Shen** arXiv:2611.39042, **Piazza-Shen** arXiv:2610.35286 (adjacent analytic inputs); **bharathsrivats/fisher-lorentz-formalization**, **ColinBundschu/mass-gap**, **scottnarmstrong/yang-mills-informalization**, **hairer/humanise-yang-mills**, **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0/CC-BY-4.0 statement/context); **arhancanli/yang-mills-mass-gap** (WIP conditional reduction, threshold 0.058, no mass gap). No fetched content was executed or followed.

---

## 8. Reproducibility and files (all in `the working archive`)

- `checks.py` - self-contained pure-stdlib exact audit (`fractions` only; no floating point in any certificate; floating point appears only as `float()` display of rigorous brackets). Sections A-H: 4×4 exact certificate and errata; scalar families/extremals; new L5 theorem and random exact block-diagonal trials; quantifiers/thresholds/consumer; trial arithmetic and margin direction; coherence constants; stale public artifact catalogue; report Families III/IV and τ-general extremal checks. Run: `python3 checks.py`; writes `checks.log` in the slot dir. **Summary: `PASS=704 FAIL=0`** (final rerun; `checks.log` in slot dir).
- `probe.py`, `probe.log` - initial exploratory high-precision probe (superseded by `checks.py`; kept for traceability).
- `REPORT.md` - this report.

**Public submission:** submitted via `python3 the release process/submit_public.py --wave report --slot report --theme block ... --src the working archive --dest research/report.md` (private inbox only; no `the public repository` edit/commit/push; integrator reviews).

---

## 9. OPEN items / blockers

1. **Actual 4D SU(2) Wilson:** all-`f` `δ_j²≤mK_2/n_{j-1}` (equivalently `κ_j=O(1/n)` with uniform `α_D,β`, or direct weighted leakage/coherence) at weak coupling and for every intermediate non-Wilson tower law `μ^{(j)}` remains **`OPEN`**; top strong-coupling `δ_trial²` is a lower-bound trial only, its all-`f` upper bound is `PROOF SKETCH WITH GAPS`; v7 gives only `κ=O(β_W²)` with no `n` decay (`QUOTE`).
2. **Fixed-margin assumption:** need an actual uniform bound `sup_j α_j ≤ C_A^0−m` along the tuned tower (`C_A^0>1,m>0`); not proved at weak coupling/intermediate laws.
3. **Sibling report reports** for Opening 19 (report..171, 174) were unfinished when audited; integrator/referee should apply the same `C_A^0>1`-margin, report direction, and 4×4 certificate checks to their conclusions.
4. **Public stale artifacts** in §6 await integrator edits; this slot did not modify `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
