# report - R2 Referee/Replication - Opening 28 (O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds)

**Slot:** report (R2 Referee/Replication) · **Date:** 2026-12-23

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `RED FLAG`. Every actual-4D-Wilson statement is conditional on the named printed/reading inputs; no a candidate result or mass-gap claim.

---

## 0. Verdict card

| Target item | Verdict | Exact basis / residual |
|---|---|---|
| Printed complex-`B` holomorphy in RG2 | **`QUOTE` (OCR) + `PROVED-CONDITIONAL`** | `rg2.txt:190` (Lemma 1: `V'_k` “defined and analytic on the space … × {B: \|B\|<ε₁ g_k^{-1} on Y}”, (1.34)) and `rg2.txt:226` (Lemma 2: `V_k` “defined and analytic on the space (1.34)”); bounds (1.36)/(1.42)/(1.43). Secondary `BP_RG2_COMPLEX_B.md` is **absent** (`RED FLAG` citation only; its extra `C₁→2C₁` is absorbable into `a'`). No page-image print-copy audit. |
| Derived `(A1-C)` / `(O4a)` / `(O4b+)` holomorphy chain | **`PROVED-CONDITIONAL`** | `O4AB_PROOF.md` §2-§4 from printed RG2 Lemmas 1-2 (OCR reading) + B5 packaging; no counterexample. If the complex-`B` reading or B3(b) packaging is refused, `(A1-C)` is the single exact unmet hypothesis. |
| `(LOC2*) ⇒ (O4c)` (23 pairings, tree sum, torus split) | **`PROVED-CONDITIONAL`** on `(LOC2*)`; algebraic core **`PROVED`** | report §5 repaired by report Defects 1-3 (rate, radius, `ℓ/4→ℓ/3`) and this audit; no counterexample. Conditional on `(W),(H),(A),(TL)`/`(B5′)` as in report. Literal print-only derivation **`OPEN`** at those readings. |
| 23 pairings / exact `463` product-rule monomials | **`PROVED`** | Independent enumeration: `1+3+1+3+15=23`; all 23 connected (`vvCCC` 9 one-cross + 6 three-cross); `D₀D_x` product-rule count `4+27+9+48+375=463≤575≤1024` (for `x≠0`; diagonal `x=0` gives 282). report's `437` is an undercount (`s=2` used for `aaC`/`avCC`) - see E1. |
| Order-`g⁴` cumulant enumeration (report §3 support) | **`PROVED`** (replicated) | 34 ordered monomials (20 distinct multisets), 16,470 matchings = 14,914 connected + 1,556 disconnected; `V₃⁴` 10,395/9,720/675; `a₁⁴` 3/0/3; max 2 components, 12 slots; weighted disconnected `=½Z₂,wick²=225/2` exactly. |
| Cauchy-min lemma and `δ/2` extremal | **`PROVED`** (lemma and exponent sharpness) | Tree inequality `T₁₂≤a+b≤2max` verified exhaustively on `3×3` grid for 729 triples and 2,916 four-terminal configurations (0 violations); needs `F≠∅` (fails at `F=∅`, harmless since all base factors have nonempty fluctuation indices). Extremal `c·z·w` shows `δ→δ/2` is sharp and holomorphy is essential (`f_ε=√(ε²+x²)−ε` has `|f_ε'|<1`, `f_ε''(0)=1/ε→∞`). Constant `1/r` has a factor-2 radius-convention slack - see E3. |
| Tree localization / slow-coordinate counterexample | **`PROVED`** (abstract Gaussian class) | `χ_p=∏(1+|p_ν|)^{-2}`, `‖χ‖₁=(π²/3−1)^4=27.494251…`, `χ_{(n,0,0,0)}=(1+n)^{-2}` beats `e^{-0.3n}` at `n=100`; `(L1_T)`-only fails tree localization, so `(L2_T)` is substantive. report's `338.6693` norm is an index-shift bug - see E6. |
| Torus split (`ℓ/4` good/bad, `ℓ^{24}`, maxima) | **`PROVED`** (arithmetic) after wording repairs | Outside-ball representative has torus distance `≥ℓ/4` from 0; maxima `ℓ^{24}e^{-ℓ}` at `ℓ=24`, `ℓ^{24}e^{-ℓ/2}` at `ℓ=48`; `ℓ^4e^{-ℓ/2}` at `ℓ=16` is 21.9849<32. report (4.5) attachment derivation has an inequality-direction gap repaired by hull/range counting - see E4; bad `Z⁴` “finite count” wording repaired by geometric tail - see E5. |
| O4c/O4AB/O4AC constants | **`PROVED`** (exact rational intervals) | `c_G=11/(3π²)=0.371511006688571828…`, `c_*=17/(3π⁴)=0.058173899443211232…`, `γ₂=51/121`; `c_G²γ₂=c_*`, `c_Gγ₂=17/11`; `A_L=c_G log L`, `B_L=c_* log L` (`B_L(3)=0.063910560808054764…`, `B_L(13)=0.149213105997896701…`) with `B_L/A_L=17/(11π²)`; `K₂=576eK₁/r₀²`; exponent identities `67/112,83/112,65/16,471/112,469/112,39/8≥4`; `K₂^z` formula exact. |
| `N_b` pointwise vs expectation (`O4AB_PROOF.md:22,82`) | **`COUNTEREXAMPLE`** to displayed pointwise bound; expectation `N_b³` **`PROVED`** | `\|W_{A,n}\|≤C₀N_b(Ξ^n+Ξ^{n+2})` is false for fixed `n` at `B(b)=Ξ` all bonds: actual `∼a'ε₁^{-1}√d_G N_b^{3/2}Ξ`; correct pointwise form `C₀'N_b^{1+n/2}(Ξ^n+Ξ^{n+2})`. End-to-end `|z₂|≤K₂^zN_b³`, `|F₂|≤K₂^F N_b³` derived from Gaussian moments survives. |
| `(O4c)` unconditional from literal printed B1-B5; `c₂^∞=B_L`; history independence; mass gap | **`OPEN`** | Unchanged. Named readings `(W),(H),(A),(TL)`, `(B5′)` added-family clause, full nonlinear `(TL0)`, complex-`A` uniform `(W),(H)`, and `(A1-C)` complex-`B` reading remain load-bearing. `c₂^∞=B_L`, history-uniform `c₂≤B_L`, actual `(LIN)` contraction, and 4D mass gap are not proved or disproved here. |

**Bottom line:** independent replication **passes 84/84 checks**; no counterexample to the actual conditional chain `(A1-C)+B5′+(W,H,A,TL) ⇒ (LOC2*) ⇒ (O4c)` was found, but the arithmetic/combinatorial core is sound and several printed/derived statements need the errata below. The unconditional 4D Wilson target remains `OPEN`.

---

## 1. Independent replication details (script § references)

### 1.1 Complex-B holomorphy: printed vs derived (`§1`)

- `QUOTE` `the working archive:186-194` (Lemma 1): `V'_k(Y,U,J,B)` is “defined and analytic on the space … × {B: |B|<ε₁ g_k^{-1} on Y}” (1.34), with bound (1.36) and constants `C₁,C₂,q`; `QUOTE` `:222-232` (Lemma 2): `V_k(Y,U,J,B)` is “defined and analytic on the space (1.34)”, decomposes as (1.42) into quadratic form (1.43) plus `V''_k` obeying (1.36). Thus the printed OCR text already states joint holomorphy in complex `B` on the ball (1.34); this is more than “only real coupling”. Caveat: OCR extract, no page-image audit; (1.36) bound is garbled in OCR.
- `QUOTE` `sec03.tex:229-251` (B5): activities are “gauge invariant, holomorphic on the complex domains”; `sec03.tex:168-186` (B3(b)): `V_U,W_U` “holomorphic and independent of g” with `|V_U|≤½a||z||²`, `|W_U|≤a'N_b`. `sec03.tex:161-167` (B3(a)): complex-domain analyticity and summability `Σ_{X∋□}e^{-κ'd_j(X)}≤c_Σ` for `κ'≥κ/2`.
- **Citation defect (`RED FLAG`, confirmed).** `research/O4AB_PROOF.md:8,22,44,86,199` cites `the working archive` (lines `#BH.1-1`, `#BH.6-5-2b`); `find` confirms the file and the `records/` tree are absent. `the working archive:29` prints `SKIP missing BP_RG2` yet `:85` prints `ALL CHECKS PASS`; `o4ab_checks.py:60` treats missing optional files as skip, not failure. Repair: drop/replace the citation with `rg2.txt:190,226` and absorb the missing constant factor 2 into `a'` (`O4AB_PROOF.md:74` already allows `2B_*G`); make the checker fail (or explicitly mark conditional) when the cited artifact is absent.
- **Printed vs derived classification.** Printed: RG2 Lemmas 1-2 analyticity on (1.34) and bounds; Smith B5 complex-domain holomorphy; Smith Lemma 4.22(O1) covariance holomorphy/kernel decay. Derived readings: (i) applying RG2 at complex `(U_A,J_A)` with `U_A∈𝔅` and uniform constants (B3(b) packaging); (ii) extracting `(U,z)` joint holomorphy of `V_U,W_U`; (iii) optional `C₁→2C₁` bound from the missing secondary note. Verdict: `(A1-C)` is **`PROVED-CONDITIONAL`** on printed RG2 (OCR) + packaging; if the reading is refused it is the single exact unmet hypothesis; no counterexample.
- Caution on labels: report item 1 says “conditional on the unrefereed secondary complex-B reconstruction”; report item 1 and report §2.1 already note printed RG2 supplies the analyticity. **Reconciled verdict:** analyticity is printed (OCR); the missing note supplies only a constant (absorbable); packaging from B3(b) is still a derived reading. Both “PROVED-CONDITIONAL” labels agree once the reading is named; “requires the missing note for analyticity” would overstate the gap.

### 1.2 Wick pairings, connectivity, exact 463 (`§3`)

Exact perfect-matching enumeration (labeled slots, no symmetry shortcuts):

| Channel | Pairings | Base factors `s` | Pairing graph | `D₀D_x` terms `s²` |
|---|---:|---:|---|---:|
| `qC` | 1 | 2 | single vertex connected | 4 |
| `rCC` | 3 | 3 | single vertex connected | 27 |
| `aaC` | 1 | 3 | connected via cross covariance | 9 |
| `avCC` | 3 | 4 | all 3 connected (1 cross edge) | 48 |
| `vvCCC` | 15 | 5 | 9 one-cross + 6 three-cross, all connected | 375 |
| **Total** | **23** | max 5 | 23/23 connected | **463** |

- `D₀D_x=∂_{A(0)}∂_{A(x)}|₀` has `s²` ordered assignments of the two derivatives to the `s` base factors for `x≠0`; `463` is the exact count of ordered product-rule assignments (not necessarily algebraically distinct after identical-factor symmetry, but a valid upper bound). For `x=0`, `D₀²` gives `s(s+1)/2`: `3+18+6+30+225=282<463`.
- `max base factors =5`, `max covariance factors=3`, `max internal fluctuation indices=6`, `463≤575≤1024`.
- **E1 (`RED FLAG`, minor combinatorics; report also flags).** `the working archive` §0 item 2, §3 item 1, §9 item 3 still print `437 =1·2²+3·3²+1·2²+3·3²+15·5²`; it uses `s=2` for `aaC` (actual 3) and `avCC` (actual 4), undercounting by `(9−4)+3(16−9)=5+21=26`; exact `437+26=463`. report's main `g⁴`/`a=0` conclusions do not depend on this count. report/224/225 and this audit have 463; report final report needs erratum.
- `PROVED` (independent replication of report §3): expanding `Z₄=W₄+W₁W₃+½W₂²+½W₁²W₂+W₁⁴/24` with `W₁=a₁+V₃`, `W₂=Q₂+R₄`, `W₃=A₃+V₅`, `W₄=Q₄+R₆` gives **34 ordered monomials / 20 distinct multisets**; exact perfect matchings **16,470** = **14,914 connected** + **1,556 disconnected**; max 2 components; max 12 slots; `V₃⁴` 10,395 total = 9,720 connected + 675 disconnected; `a₁⁴` 3 = 0+3; weighted `Σ coeff·matchings`: disconnected `=225/2=½(15)²=½ Z₂,wick²`, connected `=1386`. This validates the report §3 combinatorial certificate and its cumulant-cancellation count (not its 437 line).

### 1.3 Tree localization, Cauchy-min extremals, holomorphy necessity (`§5`)

- **Tree inequality (`PROVED`).** For `T(S)` the minimum edge count of a connected subgraph spanning `S`, `T({b₁,b₂}∪F)≤T({b₁}∪F)+T({b₂}∪F)≤2max` holds when `F≠∅` (union of the two spanning trees is connected and spans the union). Exact Dreyfus-Wagner Steiner DP on the `3×3` grid checked all 729 triples (`F` singleton) and all 2,916 four-terminal configs (`|F|=2`): **0 violations**; equality `a=b=1,T₁₂=2` at `F=(1,1)`, `b₁=(1,0)`, `b₂=(1,2)` (289 equality triples).
- **`F=∅` boundary (`PROVED` failure, harmless).** `b₁=(0,0),b₂=(2,2)`: `T₁₂=4>2max(0,0)=0`. Every base factor has nonempty fluctuation index set (covariance has 2; homogeneous vertex degree ≥1; in Wick terms every factor has ≥1 leg), so no application has `F=∅`. earlier working reports already note this; qualify Lemma 1 with `F≠∅`.
- **Cauchy-min lemma (`PROVED`).** If `f` is holomorphic on the bidisc `|A(b)|<2r` and `|∂_{A(b_j)}f|≤M e^{-δT({b_j}∪F)}` there (`j=1,2`), Cauchy in `A(b₂)` on a circle of radius `r` gives `(M/r)e^{-δmax(T₁,T₂)}≤(M/r)e^{-(δ/2)T₁₂}` on `|A|<r`. No second variation of `U_A` is used.
- **E3 (`RED FLAG`, sharpness wording; constant factor 2).** Exponent halving `δ→δ/2` is sharp: on the abstract holomorphic class `f(z,w)=c zw` has `f_{zw}(0)=c`; under the lemma's hypothesis radius `2r` its first-derivative bound is `M 2^{-D}` (with `T₁=T₂=D`, `T₁₂=2D`), forcing `c≤M 2^{-D}/(2r)`, and this `c=(M/(2r))2^{-D}` is attained. The lemma's printed constant `M/r` is therefore loose by exactly factor 2 at the center; the exact optimal constant at `A=0` with `2r`-hypothesis is `M/(2r)` (pointwise `M/(2r−|A|)`), as report §2.2 already noted. report's extremal `f=(M/r)2^{-D}zw=3/8·zw` with `|z|,|w|≤1/2` satisfies the first-derivative bound on radius `r=1/2` but violates it on the lemma's hypothesis radius `2r=1` (`|f_z|=3/8>3/16`); it attains `(M/r)2^{-D}` only if the lemma is restated with hypothesis radius `r`, not `2r`. The `δ`-rate violation factor is `2^{T/2}=16` with `2r`-normalized constants (`2^{T/2-1}=8` against printed `M/r` constants); exponential sharpness stands, exact attainment of `(M/r)` under report's `2r→r` convention is an erratum. With `b₁=b₂`, one-variable Cauchy gives `(M/r)e^{-δT({b}∪F)}` (no halving).
- **Holomorphy necessity (`PROVED`).** `f_ε(x)=√(ε²+x²)−ε` is real analytic on `R`, `f_ε'(x)=x/√(ε²+x²)`, `|f_ε'|<1` uniformly, `f_ε''(0)=1/ε→∞`: real-analyticity plus uniform first-derivative bound cannot substitute for a fixed complex polydisc. Hence the complex-`B`/`(A1-C)` holomorphy leg is load-bearing for the Cauchy-min step.
- **Slow-coordinate counterexample (`COUNTEREXAMPLE` in abstract Gaussian class).** `χ_p=∏_{ν=1}^4(1+|p_ν|)^{-2}` has `‖χ‖₁=(1+2(ζ(2)−1))^4=(π²/3−1)^4=27.494251033…`; `χ_{(n,0,0,0)}=(1+n)^{-2}` beats `e^{-0.3n}` at `n=100`; `q_{ii}(A)=exp(Σ_pχ_pA_p)`, `C=δ`, `W₁=0` satisfies `(L1_T)` on `|A|≤0.1` (row bound `e^{2.7494}=15.63`) but `∂₀∂_xF₂=χ_x` is non-exponential and violates `(L2_T)` at distant fluctuation index. `(L1_T)` alone cannot imply `(O4c)`.

### 1.4 Torus split and attachment-sum repair (`§6`)

- **Torus geometry (`PROVED`).** On `T_ℓ`, choose representative `|y_ν|≤ℓ/2`; if `|y|_∞>ℓ/4` then some coordinate has `|y_ν|∈(ℓ/4,ℓ/2]`, so torus distance `d_T(0,y)=Σ_ν min(|y_ν|,ℓ−|y_ν|)≥ℓ/4`. Since `τ_T({0,x}∪F)≥τ_T({0,y})≥d_T(0,y)`, the bad-ball bound `e^{-δ₀c_τℓ/4}` follows. report's phrase “every representative of y has torus distance ≥ℓ/4 from 0” means “every representative has torus distance (minimum over reps) ≥ℓ/4”; minor wording.
- **Counts/maxima (`PROVED`).** At most 6 fluctuation coordinates in `O(ℓ⁴)` each gives `O(ℓ^{24})`; maxima over integer `ℓ≥1`: `ℓ^{24}e^{-ℓ}` at `ℓ=24` (`≈5.035×10^{22}`), `ℓ^{24}e^{-ℓ/2}` at `ℓ=48` (`≈8.447×10^{29}`); `ℓ^4e^{-ℓ/2}` on `[16,∞)` decreases from `21.9849<32`. Combined `κ₁=min(κ₀,δ′), κ_V^{(2)}=κ₁/2` absorbs `sup_{ℓ≥ℓ₀}ℓ^{24}e^{-κ₁ℓ/2}`; consistent.
- **E4 (`RED FLAG` proof-gap in report (4.4)-(4.5); conclusion survives).** report argues “each additional point `y` contributes `≤Σ_y e^{-δ₀ dist(y,T)}≤|T|C_δ`; applying at most 6 times gives `(1+|x|)^6`”. For a fixed tree `T` spanning `{0,x}`, attaching `y` at cost `dist(y,T)` gives `τ(S∪{y})≤τ(S)+dist(y,T)`, hence a *lower* bound on `e^{-δτ(new)}` (the exponentially small attached weight), not an upper bound on the sum over `y`. Counterexample to the per-point bound: `S={(0,0),(L,L)}` on `Z²`, `δ=1`: points `y` in the box `[0,L]²` have `τ(S∪{y})−τ(S)=0` although `dist(y,T_fixed)` is large; exact `Σ_y e^{-(τ(S∪{y})−τ(S))}=[(L+1)+2/(e−1)]²`. At `L=50` this is `2721.1>|T|C_δ≈473` (ratio 5.75), growing like `L²`. **Repair (`PROVED`):** for any finite terminal set in `Z⁴`, `τ(S)≥Σ_ν(range_ν)` (each coordinate range is bounded by total variation along edges); for `S={0,x}∪F` this gives `τ≥τ({0,x})+max_i dist_1(y_i,B(0,x))`. Hence `Σ_F e^{-δ₀τ}≤C(1+|x|)^{24}e^{-δ₀|x|_1}`; absorbing `(1+|x|)^{18}e^{-(δ₀−δ₀′)|x|}` into `C₆` (with `δ₀′<δ₀`) gives the stated `(4.5)` with `(1+|x|)^6e^{-δ₀′|x|}`; report §5.2 already uses the transparent crude `p₀≤24` and absorbs it into `C₅^{(2)}`. Conclusion `(O4c)` unaffected; the derivation sentence needs replacement.
- **E5 (`RED FLAG` wording in report §4.3 bad-ball sum; result unchanged).** “Summing over at most `Cℓ^{24}` choices of `F` on the torus and on `Z⁴`” is literally wrong on `Z⁴` (infinitely many outside-ball `F`), though the sum converges: on `Z⁴` bound one outside point by the geometric tail `Σ_{|y|_∞>ℓ/4}e^{-δ₀|y|}≤C e^{-cℓ}` and attach the ≤5 remaining points by the repaired convolution/range bound. On the torus the finite `Cℓ^{24}` count is valid. Result `C_V^{(2)}e^{-κ_V^{(2)}ℓ}` unchanged.
- Note Smith's own Lemma 4.11 proof (`sec03.tex:961-987`) uses good domains of diameter ≤`ℓ/8` within distance `ℓ/8` of `{0,x}`, bad domains `d≥ℓ/(8M)−1` or distance `>ℓ/8`, good contribution `Cℓ^4e^{-δ₀ℓ/2}`, and `κ_V=min{δ₀/4,κ/(16M),δ₁/8}`. report's `ℓ/4` split is cruder (valid) but not the sharp printed pattern; no conflict.

### 1.5 O4c/O4AB constants and defects (`§2, §7, §8`)

- **Exact rational interval certificates (`PROVED`).** Using Machin `π=16 atan(1/5)−4 atan(1/239)` and `log L=k log2+2 atanh t` with exact `Fraction` alternating/tail bounds (widths `<10^{-100}`):
  - `c_G=11/(3π²)∈[0.371511006688571828…,0.371511006688571829…]`;
  - `c_*=17/(3π⁴)∈[0.058173899443211232…,0.058173899443211233…]`;
  - `γ₂=51/121`; exact identities `(11/3)²γ₂=17/3`, `(11/3)γ₂=17/11`, i.e. `c_G²γ₂=c_*`, `c_Gγ₂=17/11`;
  - `A_L=c_G log L`, `B_L=c_* log L` for `L=2..13,16,32,64`; `B_L/A_L=17/(11π²)`; `A_L(3)=0.408146557323525304…`, `B_L(3)=0.063910560808054764…`, `B_L(13)=0.149213105997896701…` (matches audited values; earlier working reports agree).
- **O4a/O4AB arithmetic (`PROVED`).** `32(3√2)²=576`, `K₂=576eK₁/r₀²`; exponents: `1−3·15/112=67/112`, `1−1/8−15/112=83/112`, `5−7·15/112=65/16`, `5−1/8−5·15/112=471/112`, `7·67/112=469/112`, `15·6/16−3/4=39/8`; all truncation exponents `≥4`; `1/7−1/8=1/56>0`; `N_b³g²≤g^{13/8}`, `N_b⁶g⁴≤g^{13/4}`, `N_b⁹g⁶≤g^{39/8}`; `R=log^6`, moment sum `log^6`, `Λ²` gives `4·6+2+6=32` (`a=6`) and `0+2+6=8` (`a=0`).
- **E7 (report Defect 1 confirmed; repair exact).** report §4.1 invokes B3(a) at `κ'=κ_B/2=(1−2δ)κ/2<κ/2` (guaranteed range is `κ'≥κ/2`). Repair: split `e^{-κ_Bd}=e^{-(κ/2)d}e^{-(κ_B−κ/2)d}` requiring `δ<1/4`; then `δ₀=(½−2δ)κ>0`. Checked `δ=0.1→gap=0.3κ>0`; `δ=0.3→κ_B=0.4κ<κ/2`, naive split violates. Constants enlarged/rate reduced, no obstruction.
- **E8 (report Defect 2 confirmed + factor-2 text slip).** p=1 bounds hold on `D_{r₀/2}`; Cauchy-min with hypothesis `2r` yields p=2 on `D_r` for `2r≤r₀/2`, so best `r=r₀/4` gives `D_{r₀/4}`, not `D_{r₀/2}`. report §4.4 writes “choose `r=r₀/8`; … on `D_{r₀/4}`”; with `r=r₀/8`, `2r=r₀/4` and conclusion is on `D_{r₀/8}` (a factor-2 radius slip), although `D_{r₀/4}` is valid using `r=r₀/4`. Harmless: any positive radius suffices; shrink `r₀` by 2 once in the definition of paired domains.
- **E9 (report Defect 3 confirmed).** `(LOC5c)` is stated for `Y⊂B_∞(0,ℓ/4)` but §3.3 applies it to `Y⊂B_∞(0,ℓ/3)`. Repair: state `(LOC5c)` on `cℓ`-small domains with `c<1/3` (or use Smith Lemma 4.11 torus locality directly on `ℓ/3`-small domains with adjusted constant). Constants only.
- **`K₂^z` formula (`PROVED`).** Exact expansion of `E_A[W₂+½W₁²]` using `E∥B∥²≤d_GC_CN_b`, `E∥B∥⁴≤3(d_GC_C)²N_b²`, `E∥B∥⁶≤15(d_GC_C)³N_b³` gives `K₂^z=ε₁^{-2}[(3/2)a(d_GC_C)²+a'd_GC_C+(15/8)a²(d_GC_C)³+(a'^2/2)d_GC_C+(3/2)aa'(d_GC_C)²]`, `K₂^F=2K₂^z`; sample `(a,a',ε₁,d_G,C_C)=(1,1,1/2,3,2)` gives `K₂^z=2088>0`, and exact term decomposition matches. `z₂` expectation bound is `N_b³` because `W₁²` terms have `E∥B∥⁶∼N_b³` and `N_b²E∥B∥²∼N_b³`.
- **E2 (`COUNTEREXAMPLE` to displayed pointwise O4AB bound).** `O4AB_PROOF.md:22,82` claims `|W_{A,n}|≤C₀N_b(Ξ^n+Ξ^{n+2})` with `C₀=2max_{n≤4}(c_n^V+c_n^W)` “using `∥B∥≤√(d_GN_b)Ξ`, absorbed into `N_b` for `N_b≥1`”. This is false for fixed `n`: on `B(b)=Ξ` for all `N_b` bonds, `∥B∥=√(d_GN_b)Ξ`, and `|W^{cal}_{A,1}|=a'ε₁^{-1}N_b∥B∥=a'ε₁^{-1}√d_G N_b^{3/2}Ξ`. Sample `a=a'=ε₁=1,d_G=3,N_b=100,Ξ=1`: actual `1732.05`, claimed `C₀N_b=300` (`C₀=3`), ratio 5.77. Correct pointwise bound: `|W_{A,n}|≤C₀'N_b^{1+n/2}(Ξ^n+Ξ^{n+2})` with `C₀'=max_n max(c_n^Vd_G^{1+n/2},c_n^Wd_G^{n/2})`; `n=1..4` exponents `3/2,2,5/2,3`. report's factor `√(d_GN_b)/2` corresponds to `C₀=2a'ε₁^{-1}`; with O4AB's `C₀=2max_{n≤4}(c_n^V+c_n^W)` the ratio lower bound is `√(d_GN_b)·(a'ε₁^{-1})/max_n(c_n^V+c_n^W)` (sample `ε₁=1`: 5.77<8.66; for `ε₁<1` the `n=4` term can make `C₀` larger, delaying but not preventing failure), still unbounded like `√N_b` for any fixed data. **Downstream survives:** §4.1's `|z₂|≤K₂^zN_b³`, `|F₂|≤K₂^FN_b³` and §4.2's `N_b^{3/2}` tail line use Gaussian moments/`∥B∥` directly, not the false pointwise line; `O4a/O4b+` end-to-end bounds are unchanged.

### 1.6 Errata numeric spot checks (`§9`)

- **E6 (`RED FLAG` numeric in report only).** `the working archive:346-351` computes `(1+2ζ(2))^4=338.6693` instead of `(1+2(ζ(2)−1))^4=(π²/3−1)^4=27.494251`; output line 11 prints `||chi||_1~=2889 finite 338.6693`. The label `2889` and value `338.6693` are both wrong; correct norm `27.494251` (as earlier working reports use). Conclusion “χ∈ℓ¹(Z⁴) with non-exponential tail” unchanged (only finiteness needed).
- **Consistency:** earlier working reports `27.494251` match; earlier working reports exact interval constants match this audit; report checks for Defects 1-3, 463, `5/4`, `C′` etc. replicate (not re-imported).

---

## 2. Reproducibility

From `[redacted]/yang-mills/the working archive`:

```sh
python3 w37_254_checks.py    # pure stdlib; read-only outside slot
```

`w37_254_checks_output.txt`: **`SUMMARY PASS=84 FAIL=0 TOTAL=84`**. Sections: (1) source locators/errata presence; (2) exact rational constants/interval log/pi; (3) Wick/463/437/connectivity; (4) `g⁴` ordered enumeration/cumulant weighted identity; (5) Steiner/tree exhaustive checks/Cauchy-min extremals/real-analytic counterexample; (6) torus split maxima/report attachment counterexample; (7) N_b pointwise/expectation/K₂^z/exponents; (8) Defects arithmetic/radius; (9) chi norm/index shift; (10) external comparator local-snapshot checks. All finite arithmetic/combinatorics checks are not 4D gauge-theory evidence.

---

## 3. External comparator audit (no bearing on O4c/LOC2)

From `the working archive` local snapshot (no new fetch; report survey `ses_d5f1dca3affewLXmpfuU4Clcn5` credited):

- **an external public claim October package (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; `submissions/openai-20261028/submission`).** Local tree parse: `submission/` has **9,477 `.lean` / 9,508 blobs** (matching report's count, which is scoped to `submission/`); the whole repo tree has **9,564 `.lean` / 9,789 blobs** (10,600 entries). README quote verified: “It does not prove that the infinite-volume limit is unique or that there is a mass gap.” `FACT`/`QUOTE`; existence-only comparator, no input to `(O4c)`.
- **Armstrong `scottnarmstrong/yang-mills-informalization` (Apache-2.0; snapshot HTML).** Contains “989 key statements”, “All 32 are published”, “eight parts”, third-draft 278 pp; explicit “Not claimed: uniqueness or subsequence-independence of the infinite-volume limit, clustering of the full limit, a mass gap, or agreement with perturbation theory to all orders.” `FACT` from local snapshot; statement-fidelity comparator only.
- **`hairer/humanise-yang-mills` PR #339 (CC-BY-4.0; local JSON).** Title “G01 M4: JointExistence from a generalized free field, complete Lean proof”, merged `2026-11-13T23:34:56Z`; free-field control shows public `JointExistence` statement alone is not YM-specific. No input to `(O4c)`.
- **Cohen, “One phase or many?” (local text snapshot).** Equivalence `SinglePhase ⇔ Clusters(lattice limit) ⇔ UniqueHeat ⇔ |X|≤1` (line 142) and phase/condensate discussion verified in local text; unrefereed comparator, not a gap input.
- **Credit/licences:** an external public claim package Apache-2.0 (cite pin + Shoal issue #8); Shoal `shoal/yang-mills-mass-gap`, issues #8/#11; Alpöge-Sussman repo cite-only (no licence file; no copying); humanise CC-BY-4.0; Armstrong informalization Apache-2.0; Cohen cite-only; report survey credit. None of these closes `(O4c)`, `(LOC2*)`, `c₂`, or the mass gap.

---

## 4. OPEN items / recommended errata actions (integrator; no shared edits made)

1. **[P1 correctness of status] `O4AB_PROOF.md:8,22,44,86,199`**: remove dangling `BP_RG2_COMPLEX_B.md` citation; replace with `rg2.txt:190,226` + absorbable factor 2; make report checker fail/mark-conditional on missing cited artifacts (currently `SKIP` then `ALL CHECKS PASS`).
2. **[P1 displayed bound] `O4AB_PROOF.md:22,82`**: replace `C₀N_b(Ξ^n+Ξ^{n+2})` with `C₀'N_b^{1+n/2}(Ξ^n+Ξ^{n+2})` (or restrict scope to expectation bounds); downstream `z₂/F₂` `N_b³` statements unchanged.
3. **[P1 errata] report §0 item 2/§3/§9**: correct `437→463` (aaC/avCC `s` undercount); non-load-bearing for its main results.
4. **[P2 proof repair] report §4.1/§4.4**: state `δ<1/4` rate split `e^{-κ_Bd}=e^{-(κ/2)d}e^{-(κ_B−κ/2)d}`; harmonize `(L2*)` domain to `D_{r₀/4}` (or shrink `r₀` by 2) and fix `r=r₀/8` → `r=r₀/4` statement.
5. **[P2 proof repair] report §3.3/§4.2/§4.3**: `(LOC5c)` `ℓ/4` vs `ℓ/3`; replace `(4.4)-(4.5)` per-point attachment derivation by range/hull bound `(1+|x|)^{24}` absorbed into `C₆/C₅^{(2)}`; on `Z⁴` bad-ball sum use geometric tail not finite `ℓ^{24}` count; qualify torus “every representative” wording.
6. **[P2 labels] report §0 item 2 / §2**: clarify Cauchy-min extremal attains `(M/(2r))e^{-δT/2}` under the lemma's `2r` hypothesis (factor-2 constant slack; `(M/r)` only with `r`-hypothesis); exponent `δ/2` sharpness stands. report `check_redteam.py`/output line 11: correct `‖χ‖₁` to `27.494251` and label.
7. **Unresolved actual-Wilson `OPEN` items (unchanged):** `(A1-C)` complex-`B`/B3(b) packaging reading and OCR page-image check; `(W),(H),(A),(TL)` and `(B5′)`/Lemma 5.19 added-family reading; unconditional `(O4c)` from literal printed B1-B5; `c₂^∞=B_L`/history-uniform `c₂≤B_L`; actual `(LIN)` contraction; `(O4c)` does not imply uniform `c₂` (Gaussian counterexamples persist); 4D mass gap/a candidate result `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
