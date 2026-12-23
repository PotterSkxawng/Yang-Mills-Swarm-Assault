# report - Opening 28 (B3 Breach-Constructive/Adversarial): O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds

**Slot:** report · **Role:** B3 Breach-Constructive/Adversarial · **Opening 28** · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Bottom line

1. **No counterexample to actual `(LOC2*)` or `(O4c)` was found; the print-only derivation remains `OPEN` at the existing four named readings `(W),(H),(A),(TL)` plus `(B5')`.** `(LOC2*)⇒(O4c)` remains `PROVED-CONDITIONAL` on those readings; the 23-pairing/oriented-463 count, connectedness, tree-union inequality and its nonempty-`F` prerequisite all check exactly (`PROVED` by exact enumeration in `w37_249_checks.py`; `PROVED-CONDITIONAL` for the resulting implication). Complex-`B` holomorphy is printed at the RG2 Lemma 1/2 level (as audited in report) and is not obstructed; no new independent print-copy audit was made here (`OPEN` for print-only line-by-line discharge).

2. **Sharp centered Cauchy-min lemma (`PROVED`).** The report Cauchy-min lemma was stated as
   `|∂₁∂₂ f(A)| ≤ (M/r) exp(−(δ/2)T({b₁,b₂}∪F))` on the smaller `r`-polydisc. I prove the sharp centered form: if `f` is holomorphic on the `2r`-polydisc centered at `A*` and `|∂_{b_j}f| ≤ M e^{−δ a_j}` there with `a_j=T({b_j}∪F)`, then at `A*`
   ```
   |∂₁∂₂ f(A*)| ≤ (M/(2r)) exp(−δ max(a₁,a₂)) ≤ (M/(2r)) exp(−(δ/2)T({b₁,b₂}∪F)).
   ```
   The factor `2` in the constant and the exponential loss when `a₁≠a₂` are both sharp: `f=cζ₁ζ₂` attains them (`COUNTEREXAMPLE` to improving either the constant `M/(2r)` or the exponent `max(a₁,a₂)`). For repeated `b₁=b₂`, `f=cζ²` attains `M/(2r)`. The worst-case halving `δ/2` is attained only when `a₁=a₂=U/2` (e.g. `F` a single bond and `b₁,b₂` equidistant on opposite sides); if `T(F)=t>0` with both branches attached at a common point at distances `d₁,d₂`, the loss is `min(d₁,d₂)` and the ratio `U/max=(t+d₁+d₂)/(t+max(d₁,d₂))<2` (`PROVED`).

3. **`F=∅` is genuinely excluded and all base factors have nonempty `F` (`PROVED` / `COUNTEREXAMPLE`).** For `F=∅`, `T({b₁}∪F)=T({b₂}∪F)=0` while `T({b₁,b₂}∪F)=dist(b₁,b₂)>0`, and `f=cζ₁ζ₂` violates the exponential Cauchy-min bound (exact violation factor `16` at `q=1/2,d=10`). All base factors `a_i,q_ij,v_ijk,r_ijkl,C_ij` have `|F|=1,2,3,4,2` and `W_{A,1},W_{A,2}` have no degree-0 term, so the actual implication never meets `F=∅` (`PROVED`).

4. **New linear-in-`N_b` expectation/row-sum theorem under `(LOC2*)` (`PROVED` algebra/Wick; `PROVED-CONDITIONAL` on the `(LOC2*)` row sums).** With `D=d_G N_b` combined fluctuation components and coefficient/covariance row sums `≤A₀`:
   ```
   |z₂(A)| = |E_A[W_{A,2}+½W_{A,1}²]| ≤ 15 A₀⁵ D   on the complex polydisc D_{r₀/2},
   |F₂(A)| ≤ 30 A₀⁵ d_G N_b,
   ```
   replacing the `K₂^F N_b³` complex-polydisc bound of O4AB §4.1. This exponent `N_b¹` is sharp in the row-sum class: `q_{ii}(A)=A₀φ(A_i)`, `φ(t)=t`, `C_A=δ`, `W_{A,1}=0` satisfies full `(LOC2*)` (`p=0,1,2`) and gives `F₂(A)=A₀Σ_iA_i`, hence `F₂=D/2` at `A_i=1/2` (while its mixed kernel vanishes) (`PROVED`).

5. **`N_b³` expectation vs pointwise extremal is now classified exactly (`PROVED` + `COUNTEREXAMPLE`).**
   - *Unconstrained holomorphic ball* `|W_U(z)|≤a'N_b` on `‖z‖₂≤ε₁` (no row sums): the pointwise `N_b` bound at O4AB line 82 is false (`COUNTEREXAMPLE`), the corrected exponent `N_b^{3/2}` (report) is sharp, attained by the constant-direction linear holomorphic `W_U(z)=cΣz` with `c=a'N_b/(ε₁√D)`, giving `|W_1(B)|=a'N_b√D\,Ξ/ε₁` at `B(b)=Ξ` (`PROVED` exact).
   - *Row-sum `(LOC2*)` class*: pointwise over `|B(b)|≤Ξ`, `|W_{A,1}(B)|≤A₀ D(Ξ+Ξ³)`, sharp linear `D` via `a_i=A₀` (degree 1) or `v_{ijk}=A₀/D²` (degree 3) with aligned constant `B`; and real-Gaussian `E_A|W_{A,1}|² ≤ 25 A₀⁵D`, sharp linear via `a_i=A₀,C_A=δ` (`E(a·B)²=A₀²D`). Thus the true sharp `N_b` exponent in the actual `(LOC2*)` class is `1` both pointwise (with `D=d_G N_b`) and in `E|W_1|²`; `N_b³` in O4AB §4.1 and `N_b^{3/2}` from the unconstrained ball both come from discarding coefficient row sums (`PROVED`).

6. **Consequence: O4b+ remainder improved from `N_b⁶g⁴` to `N_b³g⁴`, and O4c log exponent from `log³²` to `log²⁰` (`PROVED-CONDITIONAL` on `(LOC2*)` + B3(a,b) + O4AB cutoff/tail estimates).** Under `(LOC2*)`, `E_A|Q₄|≤C N_b³` (terms `W₄, W₁W₃` at `N_b³`; `W₂²,W₁²W₂,W₁⁴` at `≤N_b²`), hence on the two-bond real square
   ```
   |Z_T−1|, |e_T| = O(N_b g²),    |e_T(g,A)−e_T(g,0)−g²F₂(A)| ≤ K₄' N_b³ g⁴.
   ```
   All `j≥6` terms satisfy `N_b^{6+j/2}g^j ≤ N_b³g⁴·g^{(7j−35)/8}` on `N_b≤g^{−1/8}`; the two-constants ratio is `≤C g^{−4}`, so `Λ=O(log(1/g))`. Summing `Σ_{|x|≤R}|x|²=O(R⁶)` with `R=O(log1/g)` gives `log` powers `12+2+6=20` instead of `24+2+6=32` (`PROVED` arithmetic). Any finite exponent suffices for the pinning lemma, so this sharpens constants/logs but does not close any open input.

7. **Torus split and boundary-term audit (`PROVED-CONDITIONAL` on `(L2*)`,`(L3*)`; no gap found).** The `ℓ/4` good/bad split, winding suppression `≥ℓ/2`, ball count `(2⌊ℓ/4⌋+1)^{24}≤ℓ^{24}`, attachment sum `Σ_{Z⁴}e^{−δ|z|}=((1+q)/(1−q))⁴` (`81` at `q=1/2`, `21.9276…` at `δ=1`), maxima at `24/κ` and `48/κ`, and the six-leg polynomial power are all checked (`NUMERICAL`/`PROVED` arithmetic). A sharpened `p=1` torus-difference bound combines `min(2C_He^{−δ_Hd}, A_Te^{−κ_Tℓ}) ≤ √(2C_HA_T)e^{−κ_Tℓ/2}e^{−δ_Hd/2}`, changing only constants (`κ_T→κ_T/2`, `δ₁→min(κ_B/2,δ_H/2)`) (`PROVED` elementary; line audit `PROOF SKETCH WITH GAPS`).

8. **Not claimed / blocked (`OPEN`):** unconditional `(O4c)` from literal printed B1-B5; complex-`B`/lift holomorphy line-by-line from print; `c₂=c_*log L` or `c₂≤B_L` for actual Wilson RG; history independence; `B_eff=B_L`; Smith `E`; v4 `(P)`; `(I1)/(I2)`; mass gap. No a breakthrough claim. All finite models are abstract/Wick testbeds, not 4D SU(2) Wilson evidence.

---

## 1. Inputs, external comparators, and the current Opening 28 chain

### 1.1 Chain status carried in

- `(O4c)` definition: `Π^{(T),2}_{μν}(x)=∂_{B^a_μ(0)}∂_{B^a_ν(x)}F₂^{(T)}|₀` with `F₂=z₂(A)−z₂(0)`, `z₂=E_A[W_{A,2}+½W_{A,1}²]`; `(O4c)` asks uniform existence, exponential decay `C₅^{(2)}e^{−δ₁^{(2)}|x|}`, finite second moment, and exponential torus comparison (`PROVED-CONDITIONAL` formulation in `research/O4AC_PROOF.md` §3, used as data).
- `(LOC2*)⇒(O4c)` is `PROVED-CONDITIONAL` on the four named local readings `(W),(H),(A),(TL)` plus `(B5')`/Lemma 5.19 for inherited activities (`research/report.md` Proposition 1/§5; report Theorems A/B; report audit; status not changed here).
- Print-only derivation of `(LOC2*)` from literal printed Smith/Balaban items remains `OPEN` at those four reading points (`PROVED-CONDITIONAL` if the readings are granted; `PROOF SKETCH WITH GAPS` at literal line level). No new mathematical counterexample to `(LOC2*)` or `(O4c)` was found (`OPEN` for refutation).

### 1.2 Complex-`B` holomorphy: printed vs derived

- `PROVED-CONDITIONAL` (on the report audit, used as data): RG2 Lemma 1 (`rg2.txt:190`, (1.34)) and Lemma 2 (`rg2.txt:226`, (1.42)) print joint analyticity of `V'_k(Y,U,J,B)` and `V_k(Y,U,J,B)` on complex domain `{|B|<ε₁ g_k^{-1} on Y}`; hence joint holomorphy in complex `B` (and `(U,J)`) is printed at lemma level. Caveat: those are OCR extracts, not a page-image print audit (`PROOF SKETCH WITH GAPS` for a fresh print-copy discharge).
- `COUNTEREXAMPLE` (textual, report audit, carried as data): `research/O4AB_PROOF.md` cites an absent note `the working archive` for a `C₁→2C₁` sharpening; the factor `2` is absorbable into `a'`. I did not repeat the workspace-absence search; this is an audited textual defect, not a mathematical refutation. Recommended repair path: replace by direct `rg2.txt:190,226` locators plus “absorb `2` into `a'`” (`OPEN` as an edit to shared files; this slot cannot edit shared files).
- Derived complex-`A` holomorphy of `U_A`, `C_A`, and base factors is exactly part of `(LOC2*)` `(L1*)` / readings `(W),(H),(A),(TL)` (`PROVED-CONDITIONAL`); no independent derivation from literal printed B1-B5 is supplied here (`OPEN`).

### 1.3 External comparators (audited from report; no proof input)

- **an external public claim October package:** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission`, Apache-2.0; report verifies 9,477 Lean files / 9,508 blobs, Wightman-from-Wilson existence for simple compact `G`, and the README limit: **no unique infinite-volume limit and no mass gap**. It supplies no `(LOC2*)`, complex-`B`, or `(O4c)` estimate (`OPEN` for any such derivation from that package).
- **Alpöge-Sussman:** `ethanwsussman/Yang--Mills-LLM-experiment` (push 2026-11-21, commit `3932084a`), **no licence file → cite only, do not copy files**; SU(2), one observable, subsequential, no gap (report / Shoal #11). No `(LOC2*)` input (`OPEN`).
- **Shoal:** `https://shoal.club/shoal/yang-mills-mass-gap`, issues #8 (V-2 rerun/mode separation) and #11 (V-5 Alpöge-Sussman build/axioms); verification/statement-fidelity only, no proof input (`PROVED-CONDITIONAL` use as protocol comparator; `OPEN` as gap input).
- **Armstrong informalization:** `scottnarmstrong/yang-mills-informalization` (Apache-2.0): 8 parts / 32 units / 989 key statements, 3rd draft 278 pp, 306-pp Gunaratnam revision with estimates still to supply, explicitly not claiming uniqueness/clustering/gap (report). **humanise:** `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0) proves the public `JointExistence` statement from a scalar generalized free field (“free-field control”), confirming the statement alone is not YM-specific (report). **Cohen, “One phase or many?”** (2026-11-27): claimed Lean equivalences one phase ↔ clustering ↔ unique heat-invariant vector ↔ character-space singleton, not uniqueness/gap. All are comparators only; none supplies an estimate toward `(LOC2*)`/`(O4c)` (`OPEN`).
- **Credit:** an external public claim (Apache-2.0; preserve LICENSE/NOTICE), L. Alpöge and E. Sussman (cite only, no licence), Shoal (#8, #11), KITP working group statements 3/4 as recorded in report, S. Armstrong (Apache-2.0), M. Hairer et al. (CC-BY-4.0), A. R. Cohen. External claims are `CLAIMED` externally; here they are used only as comparators, not premises.

---

## 2. Sharp centered Cauchy-min lemma and extremals

### 2.1 Definitions and statement

For a finite set `S` of lattice bonds, `T(S)` is the number of edges of a smallest connected tree spanning `S`, with `T(∅)=0`, `T({p})=0`. Fix a nonempty fluctuation-index tuple `F` (or its set of bond positions) and two background bonds `b₁,b₂` (possibly equal), with
`a_j := T({b_j}∪F)`, `U := T({b₁,b₂}∪F)`.

**Lemma 1 (sharp centered Cauchy-min; `PROVED`).** Let `f` be holomorphic in the background variables on the polydisc centered at `A*` where only `b₁,b₂` vary, with `|A(b_j)−A*(b_j)|<2r` (`j=1,2`; other background variables fixed). Suppose for `j=1,2` and every `A` in that `2r`-polydisc,
```
|∂_{A(b_j)} f(A)| ≤ M exp(−δ a_j),        M>0, δ>0.
```
Then at `A*`:
```
|∂_{A(b₁)}∂_{A(b₂)} f(A*)| ≤ (M/(2r)) exp(−δ max(a₁,a₂)) ≤ (M/(2r)) exp(−(δ/2)U).
```
If `b₁=b₂`, the same one-variable argument gives `|∂²_{A(b)}f(A*)| ≤ (M/(2r))exp(−δ a₁)`.

**Proof (`PROVED`).** For `b₁≠b₂`, fix `A*(b₁)` and all other background variables, and set `g(ζ):=∂_{A(b₁)}f(A* with A(b₂)=A*(b₂)+ζ)`. Then `g` is holomorphic on `|ζ|<2r` and bounded there by `M e^{−δ a₁}`. The Schwarz lemma at `ζ=0` (equivalently the optimal Cauchy estimate on the full `2r`-disc) gives
`|∂_{A(b₂)}∂_{A(b₁)}f(A*)|=|g'(0)|≤M e^{−δ a₁}/(2r)`.
Interchanging `b₁,b₂` gives the same with `a₂`, hence the minimum is `M e^{−δ max(a₁,a₂)}/(2r)`. Since `F≠∅`, the union of a tree spanning `{b₁}∪F` and one spanning `{b₂}∪F` is connected (both contain `F`) and spans `{b₁,b₂}∪F`, so `U≤a₁+a₂≤2max(a₁,a₂)`, giving `exp(−δmax)≤exp(−δU/2)`. For `b₁=b₂`, apply the one-variable Schwarz lemma to `∂_{A(b)}f` on the `2r`-disc. ∎

**Comparison with report Lemma 1 (`PROVED`).** report used Cauchy on a circle of radius `r` inside the `2r`-polydisc, giving constant `M/r` and exponent `(a₁+a₂)/2` (then relaxed to `U/2`). Lemma 1 improves the constant by the factor `2` and keeps the sharper exponent `max(a₁,a₂) ≤ U`; the step `U≤2max` is needed only in the worst case `a₁≈a₂≈U/2`. The original report bound remains valid (`M/r e^{−δU/2} ≥ M/(2r)e^{−δmax}`), so all downstream constants survive; only constants/exponents sharpen (`PROVED`).

**Eccentric Schwarz-Pick refinement (`PROVED`).** If the outer polydisc is centered at `A*`, radius `2r`, but the evaluation point `A` satisfies `|A(b₂)−A*(b₂)|<r`, then the Schwarz-Pick derivative bound for `g:D(0,2r)→C`, `|g|≤M e^{−δ a₁}`, gives `|g'(ζ)|≤(M e^{−δ a₁}/(2r))/(1−|ζ|²/(4r²))`; since `|ζ|<r`, the factor is `<4/3`, giving the uniform improvement `2M/(3r)` instead of `M/r` (`PROVED`). The Blaschke extremal `g(w)=M_0(w−r)/(4r²−rw)` attains `2M_0/(3r)` at `w=r` (exact rational boundary-modulus check in `w37_249_checks.py` B3; `PROVED`).

### 2.2 Sharpness: exact extremals

- **Distinct `b₁,b₂` at tree distances `a₁,a₂` (`COUNTEREXAMPLE` to any sharper universal bound; `PROVED` attainment).** Take `f(A)=cζ₁ζ₂`, `ζ_j=A(b_j)−A*(b_j)`. Then `∂_{b_j}f=cζ_{other}` has modulus `≤|c|2r` on the `2r`-polydisc. Choosing `|c|=M e^{−δmax(a₁,a₂)}/(2r)` satisfies both first-derivative bounds and gives `|∂₁∂₂f(A*)|=|c|=M e^{−δmax}/(2r)`. Thus neither the constant `M/(2r)` nor the exponent `max(a₁,a₂)` can be improved universally in Lemma 1.
- **Worst-case `δ/2` (`PROVED` sharp).** On a line with `F` a single bond at the origin (or any `T(F)=0` singleton), `b₁` at distance `d` on one side and `b₂` at distance `d` on the other, `a₁=a₂=d`, `U=2d`, `max=U/2=d`; the extremal has `|c|=M e^{−δd}/(2r)`, so the exponent `δ/2` is attained exactly (up to the exact constant `M/(2r)`).
- **Repeated `b₁=b₂` (`PROVED` sharp).** `f=cζ²` with `|c|=M e^{−δa}/(4r)` satisfies `|f'|=|2cζ|≤M e^{−δa}` on `|ζ|<2r` and attains `f''(0)=2c=M e^{−δa}/(2r)`.
- **`T(F)>0` (`PROVED` strict ratio).** If `F` spans a tree of length `t>0` and `b₁,b₂` attach to a common point of that tree at distances `d₁,d₂`, then `a_j=t+d_j` and `U=t+d₁+d₂`, so `U/max=(t+d₁+d₂)/(t+max(d₁,d₂))=1+min(d₁,d₂)/(t+max(d₁,d₂))<2`, and the exact loss `U−max=min(d₁,d₂)` is strictly less than `U/2`. Example `t=4,d₁=d₂=6`: `U=16,max=10,ratio=8/5`, loss `6<8` (`PROVED`; `table_cauchy_min_extremals.csv`).
- **Exact check table** (`w37_249_checks.py` B1-B4; `table_cauchy_min_extremals.csv`): for `M=3,r=1/2,q=1/2`, old report bound / Lemma 1 bound ranges from `2` at `a=b=4` to `8` at `(a,b)=(6,2)`; the extremal is attained in every row; `F=∅` gives violation factor `16` (`COUNTEREXAMPLE`).

### 2.3 `F=∅` and all actual base factors (`PROVED` / `COUNTEREXAMPLE`)

If `F=∅`, then `T({b₁}∪F)=T({b₂}∪F)=0` while `T({b₁,b₂}∪F)=dist(b₁,b₂)=d>0`, so `T≤a₁+a₂` and `max≥U/2` fail. The holomorphic `f=cζ₁ζ₂` with `|c|=M/(2r)` (allowed since both single-derivative bounds are just `M`) has mixed derivative `M/(2r)`, whereas the claimed exponential Cauchy-min bound is `(M/r)q^{d/2}`; at `q=1/2,d=10` the claimed bound is violated by factor `16` (`COUNTEREXAMPLE` in the abstract class). In the actual Wick expansion, every base factor is `C_{ij}` (`|F|=2`), `a_i` (`1`), `q_ij` (`2`), `v_ijk` (`3`), or `r_ijkl` (`4`), and `W_{A,1}` has `B`-degrees `1,3`, `W_{A,2}` degrees `2,4` (no degree-0 term because `W_U(0)=0`, `V_U` starts at order `3`) (`PROVED`). Hence no actual base factor has `F=∅`; the union-of-trees step is safe.

### 2.4 Tree-inequality checks (`PROVED` exhaustive finite + analytic)

- For every labelled tree on `n=3,4,5` vertices (all Prüfer trees, `49,597` triples `(F,b₁,b₂)` with `F≠∅`, `|F|≤2`), `max(a₁,a₂)≤U≤a₁+a₂≤2max(a₁,a₂)` (`PROVED` by exhaustive check B5; `w37_249_checks.py`).
- Sharpness/equality: a path tiling of `[0,x]` by factor trees gives `Σ_j T(B_j∪F_j)=T({0,x}∪F)`; report recorded path-tiling attainment, and B6 checks a path example `(a,b,U)=(4,4,5)` with `F` spanning 3 edges (`PROVED` exact arithmetic).

---

## 3. Exact 23 pairings, 463 differentiated monomials, connectedness (`PROVED`)

Write `W_{A,1}=a_iB_i+v_{ijk}B_iB_jB_k`, `W_{A,2}=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l` (symmetric tensors; colour/bond indices combined). Exact perfect matching enumeration in `w37_249_checks.py` §A gives:

| channel in `z₂` | base factors `s` | pairings | ordered `D₀D_x` monomials `s²` each | total |
|---|---:|---:|---:|---:|
| `qC` (`q_ij C_ij`) | 2 | 1 | 4 | 4 |
| `rCC` (`r_ijkl C_ij C_kl`, 3 pairings) | 3 | 3 | 9 | 27 |
| `aaC` (`½a_i a_j C_ij`) | 3 | 1 | 9 | 9 |
| `avCC` (`a,v,2C`) | 4 | 3 | 16 | 48 |
| `vvCCC` (`½v v,3C`) | 5 | 15 | 25 | 375 |
| **total** | | **23** | | **463** |

- Pairing counts: `1+3+1+3+15=23` (`PROVED` by matching enumeration).
- Connectedness of every factor graph: `qC` 1/1, `rCC` 3/3, `aaC` 1/1, `avCC` 3/3 (all one cross edge), `vvCCC` 15/15 with exactly `9` one-cross and `6` three-cross matchings (`PROVED` by exact matching/cross-edge enumeration; matches earlier working reports).
- Exact differentiated monomial count is `1·4+3·9+1·9+3·16+15·25=463`, sharper than the valid crude bounds `23·25=575≤1024` (`PROVED`). Max base factors `5`; max fluctuation legs `6` (`vvCCC`); exact `463` feeds only the constant `C₅^{(2)}`, not any exponent (`PROVED`).
- Union-of-factor-trees: every factor graph connected through shared fluctuation legs, so `Σ_j T(B_j∪F_j)≥T({0,x}∪F)`; with up to 6 fluctuation legs and 4D attachment sum `Σ_y e^{−δdist(y,T)}≤|T|C_δ`, summing gives `(1+|x|)^6 e^{−δ₀'|x|}` (or crude `(1+|x|)^{24}` from six 4D sums); `C₅^{(2)}` depends only `A₀,δ₀,d_G`; hence `Π^{(2)}` exponential decay and finite second moment (`PROVED-CONDITIONAL` on `(L2*)`; matches report §4.2).

---

## 4. `N_b` extremals: linear row-sum/expectation theorem, pointwise comparison, improved O4b+

### 4.1 Theorem 2 (linear complex-polydisc bound under `(LOC2*)`; `PROVED` Wick algebra)

Let `D=d_G N_b` be the number of combined fluctuation components `(bond,colour)`. Assume on `D_{r₀/2}` the covariance `C_A` is symmetric with `sup_i Σ_j |C_{ij}|≤A₀` and the coefficient tensors satisfy (all symmetric in fluctuation indices, `A₀≥1`)
```
sup_i|a_i|≤A₀,  sup_iΣ_j|q_ij|≤A₀,  sup_iΣ_{j,k}|v_ijk|≤A₀,  sup_iΣ_{j,k,l}|r_ijkl|≤A₀.
```
These are exactly the `(L1*)` row-sum clauses of `(LOC2*)`. Then for every `A∈D_{r₀/2}` (where `z₂` is the finite Wick polynomial in `C_A`),
```
|z₂(A)| ≤ 15 A₀⁵ D = 15 A₀⁵ d_G N_b,       |F₂(A)| ≤ 30 A₀⁵ d_G N_b.
```
**Proof (`PROVED`).** Absolute Wick bounds, using `|C_{ij}|≤A₀` and column sums `≤A₀` (symmetry):
- `qC: Σ_{ij}|q_{ij}||C_{ij}| ≤ Σ_i(Σ_j|q_{ij}|)\sup_j|C_{ij}| ≤ D A₀²`.
- `rCC`: each of 3 pairings `≤ Σ_i(Σ_{jkl}|r_{ijkl}|)\sup_{j}|C_{ij}|\sup_{k,l}|C_{kl}| ≤ D A₀³`; total `3D A₀³`.
- `aaC`: `½Σ_{ij}|a_i||a_j||C_{ij}| ≤ ½ A₀ (D A₀) A₀ = ½D A₀³`.
- `avCC`: `E[av]=3Σ a_i v_{jkl}C_{ij}C_{kl}`; one pairing bound `Σ_j(Σ_i|a_i||C_{ij}|)(Σ_{kl}|v_{jkl}||C_{kl}|) ≤ Σ_j A₀²·A₀² = D A₀⁴`; total `3D A₀⁴`.
- `vvCCC`: each of 15 pairings has at least one cross covariance edge between the two odd-degree tensors; bounding that entry by `Σ_{i,l}|C_{il}|≤D A₀`, the other two covariance entries by `A₀²`, and the two remaining-leg sums at fixed cross legs by `A₀²`, gives per pairing `≤D A₀⁵`; with factor `½`, total `(15/2)D A₀⁵`.
Summing coefficients `1+3+½+3+15/2=15` gives `|z₂(A)|≤15 A₀⁵D` (`A₀≥1` absorbs lower powers). `F₂=z₂(A)−z₂(0)` doubles the constant. ∎

**Sharpness (`PROVED` in abstract `(LOC2*)` class).** Take `C_A=δ_{ij}`, `W_{A,1}=0`, `W_{A,2}=Σ_i q_{ii}(A)B_i²` with `q_{ii}(A)=A₀A_{b(i)}` (one background bond `A_b` per coarse site; colors share it), `φ(t)=t` on `|A_b|≤1=A₀`. Then:
- `p=0`: `|q_{ii}|=|A_{b(i)}|≤1=A₀` with `T(F)=0` for `F=(i,i)`;
- `p=1`: `∂_{A_b}q_{ii}=A₀δ_{b,b(i)}`, and `1≤e^{−δdist(b,b(i))}` (equality at `b=b(i)`, `0` otherwise), for any `δ>0`;
- `p=2`: zero;
- covariance row sum `1≤A₀`; holomorphy on the unit polydisc.
Thus `(LOC2*)` holds with uniform constants. At `A_b=1/2` for all `b`, `z₂(A)=D/2`, `F₂(A)=D/2`, linear in `D=d_G N_b`; its mixed derivatives `∂_{A_b}∂_{A_x}F₂=0` for `b≠x`, so `(O4c)` kernel vanishes identically. Hence the `N_b¹` complex-polydisc growth is sharp even under full `(LOC2*)` (`PROVED`; checks D2-D3). This is the constructive edge case showing the old `K₂^F N_b³` complex-polydisc bound cannot be replaced by `O(N_b^0)` without extra input.

### 4.2 Pointwise extremal classification (`PROVED` exact; `COUNTEREXAMPLE` to O4AB line 82)

1. **Unconstrained holomorphic class (`|W_U(z)|≤a'N_b` for `‖z‖₂≤ε₁`, no row-sum assumption).** The O4AB displayed claim `|W^{cal}_{A,n}|≤C₀N_b(Ξ^n+Ξ^{n+2})` (“absorbing `‖B‖≤√(d_G N_b)Ξ` into `N_b`”) is false for fixed `n` (`COUNTEREXAMPLE`, also report): for `n=1`, take `W_U(z)=cΣ_{b,α}z_{b,α}` with `c=a'N_b/(ε₁√D)`; by Cauchy-Schwarz `|W_U(z)|≤|c|√D‖z‖₂≤a'N_b` on `‖z‖₂≤ε₁`, while at `B(b)=Ξ` on all `D` components,
   `|W^{cal}_{A,1}(B)|=|c|DΞ=a'N_b√DΞ/ε₁=a'√(d_G)N_b^{3/2}Ξ/ε₁`
   (`PROVED` exact; check D4 with `D=N_b=100`: `1000Ξ` vs claimed `100Ξ`, ratio `√D=10`). Thus `N_b^{3/2}` is the exact pointwise exponent in the unconstrained holomorphic-ball class (constant `a'√(d_G)/ε₁`), not `N_b`.
2. **Row-sum `(LOC2*)` class pointwise.** Over `|B(b)|≤Ξ`, `|a_iB_i|≤A₀DΞ` and `|v_{ijk}B_iB_jB_k|≤A₀DΞ³`, so `|W_{A,1}(B)|≤A₀D(Ξ+Ξ³)`. Both linear terms are sharp: `a_i=A₀` all `i` with `B_i=Ξ` gives `A₀DΞ`; `v_{ijk}=A₀/D²` all triples (row sum `A₀`) with `B_i=Ξ` gives `A₀DΞ³` (`PROVED`; check D5). No `N_b^{3/2}` appears once coefficient row sums are used; the pointwise bound is linear in `D=d_G N_b`.
3. **Real-Gaussian expectation (`LOC2*` row-sum class).** With `C_A` positive real and `|C_{ij}|≤A₀`:
   - `E|W_1|²`: `a² ≤D A₀³`; cross `2E[av]≤6D A₀⁴`; `vv` `≤15D A₀⁵`; total `≤22A₀⁵D` (safe bound `25A₀⁵D`). Sharp linear: `a_i=A₀`, `C=δ`, `E(a·B)²=A₀²D` (`PROVED`; check D6).
   - `E|W_2|²≤C A₀⁶D²` (q² and r² absolute pairings; not `N_b³`), so `‖W_2‖₂=O(N_b)` (`PROVED`).
   - Crude norm bounds from B3(b) give `|W_{A,3}|≤C(‖B‖⁵+N_b‖B‖³)`, `|W_{A,4}|≤C(‖B‖⁶+N_b‖B‖⁴)`, hence `‖W_3‖₂=O(N_b^{5/2})`, `E|W_4|=O(N_b³)` using real Gaussian moments `E‖B‖^{2p}≤C_p N_b^p` (`PROVED`).
   Thus the old `N_b³` in O4AB §4.1 comes from the unconstrained pointwise `|W_1|~N_b‖B‖` squared against `E‖B‖²~N_b`; under `(LOC2*)` row sums it drops to `N_b¹`, while the report `N_b^{3/2}` is the exact unconstrained-ball pointwise exponent (`PROVED`; `table_nb_exponents.csv`).

### 4.3 Improved `(O4b+)` and O4c log exponent (`PROVED-CONDITIONAL` on `(LOC2*)` + B3(a,b) + O4AB cutoff/tail)

Let `f(g)=e^{gW_1+g²W_2+...}=Σ g^jQ_j`; the `g⁴` coefficient is `Q_4=W_4+W_1W_3+½W_2²+½W_1²W_2+(1/24)W_1⁴` (`PROVED` Taylor coefficient). Under `(LOC2*)` row sums for `W_1,W_2`, on the two-bond real square `A∈(−r₀/2,r₀/2)²`:

- `E|W_4|≤C(N_b³+N_b·N_b²)≤2C N_b³` (`PROVED`).
- `E|W_1W_3|≤‖W_1‖₂‖W_3‖₂≤C N_b^{1/2}·C' N_b^{5/2}=CC' N_b³` (`PROVED`).
- `E|W_2²|≤‖W_2‖₂²≤C N_b²`; `E|W_1²W_2|≤‖W_1²‖₂‖W_2‖₂=‖W_1‖₄²‖W_2‖₂≤C·N_b·N_b=N_b²` by Gaussian hypercontractivity for the degree-`≤3` mean-zero chaos `W_1` (`‖W_1‖₄≤3^{3/2}‖W_1‖₂`); `E|W_1⁴|≤81‖W_1‖₂⁴≤C N_b²` (`PROVED`; standard Bonami-Nelson/Gaussian hypercontractivity cited).
- Hence `E|Q_4|≤C_Q N_b³` (max exponents: `W_4:3`, `W_1W_3:3`, `W_2²:2`, `W_1²W_2:2`, `W_1⁴:2`; check D7).

The O4AB §4.2 cutoff/tail estimates (Gaussian concentration `μ_A(𝒯₂^c)≤2d_GN_b exp(−g^{−1/7}/(2d_GΓ))` and `E e^{a‖B‖²}≤C₀^{G N_b}`) still give, for `g` sufficiently small and `N_b≤g^{−1/8}`,
```
|Z_T(g,A)−1−g²z₂(A)| ≤ K_Z' N_b³ g⁴ + O(g⁴N_b³)  =: K_Z' N_b³ g⁴
```
because the `j=4` term is `O(N_b³g⁴)`, all `j≥6` terms obey
`N_b^{6+j/2}g^j / (N_b³g⁴) = N_b^{3+j/2}g^{j−4} ≤ g^{(7j−35)/8}` (using `N_b≤g^{−1/8}`; at `j=6` exponent `7/8>0`, increasing in `j`; check D7), and the tail is `≤Cg⁴N_b³` for small `g` (the exponential `e^{−cg^{−1/7}}` beats `(C₀^G)^{N_b}N_b^M g^{−M}` for any fixed `M`). Theorem 2 gives `|z₂|≤15A₀⁵d_GN_b`, so `|Z_T−1|≤C_1N_bg²+C_2N_b³g⁴≤C_3N_bg²` (since `N_b²g²≤g^{2−1/4}=g^{7/4}≤1`; check D8). Then the log expansion with `|u|=|Z_T−1|≤C_3N_bg²≤½` yields
```
|e_T(g,A)−g²z₂(A)| ≤ K_Z'N_b³g⁴ + ½(C_3N_bg²)² + 2(C_3N_bg²)³ ≤ K_4'' N_b³ g⁴
```
(using `N_b²≤N_b³`, `g²≤1`); subtracting at `A=0` and using `F₂=z₂(A)−z₂(0)`:
```
|e_T(g,A)−e_T(g,0)−g²F₂(A)| ≤ K₄' N_b³ g⁴,     |e_T(g,A)| ≤ C_4 N_b g²
```
(`PROVED-CONDITIONAL` on `(LOC2*)` row sums + B3(a,b) + the quoted O4AB cutoff/tail inequalities; constants explicit in principle, not optimized). This replaces O4AB's `K_ZN_b⁶g⁴` (and Smith Lemma 4.13's `N_b³g²` on the two-bond slice) by `N_b³g⁴`/`N_bg²`.

**Downstream O4c log exponent (`PROVED-CONDITIONAL`).** In the O4a two-constants step, `|F_g|,|ℓ̃|≤2M₀=O(N_b)` and `g²|F₂|≤Cg²N_b`, so `M_*=O(N_b)`; real-square `ε=K₄'N_b³g⁴`; hence `Λ=log(M_*/ε)≤C+4log(1/g)` (ratio `M_*/ε=O(N_b^{-2}g^{-4})≤O(g^{-4})` since `N_b≥1`), and Lemma 4.14 gives
`|Π^{(T)}_{μν}(g;x)−Π^{(T),Z}_{μν}(x)−g²Π^{(T),2}_{μν}(x)| ≤ C_6 N_b³ g⁴ log²(1/g)` (instead of `N_b⁶`).
In the O4AC §5 summation over `|x|≤R(g)=O(log1/g)`, `Σ|x|²=O(R⁶)=O(log⁶)`, and `N_b³≤Cℓ³log¹²(1/g)`; hence the error is `O(g⁴ log^{12+2+6})=O(g⁴ log²⁰)` instead of `O(g⁴ log³²)`. The qualitative `O(u^{-2}log^M)` pinning form is unchanged; any finite `M` works (`PROVED` exponent arithmetic C8/D8; `PROVED-CONDITIONAL` on `(LOC2*)` and O4a/O4b machinery). No improvement of `c₂`, `B_eff`, or Smith `E` is implied (`OPEN`).

---

## 5. Torus split, boundary terms, winding, attachment sums (`PROVED-CONDITIONAL` / `NUMERICAL` arithmetic audit)

Fix a differentiated term in `Π^{(T),2}_{μν}(x)` with `|x|∞≤ℓ/4`; there are at most `6` internal fluctuation legs.

1. **Good region `F⊂B∞(0,ℓ/4)`.** All arguments of every base factor lie in the `ℓ/4` ball (external `{0,x}` are in the ball by assumption; `|x|∞≤ℓ/4` allowed). Each factor differs from its infinite-volume lift by `≤A₀e^{−κ₀ℓ}` by `(L3*)`; values are bounded by `A₀` (`τ≥0`). Telescoping the product of at most `5` factors gives error `≤5A₀⁴·A₀e^{−κ₀ℓ}` per configuration. The number of internal index choices is at most `(2⌊ℓ/4⌋+1)^{24}≤ℓ^{24}` (`≤ℓ^{24/2^24}` actually; check C2). Good total `≤C_gℓ^{24}e^{−κ₀ℓ}`.
2. **Bad region `F⊄B∞(0,ℓ/4)`.** Pick `y∈F` outside; on `T_ℓ` its torus distance from `0` is `>ℓ/4` (for integer even `ℓ`, `≥⌊ℓ/4⌋+1`; check C6). The union of factor trees is connected through shared fluctuation indices (Section 3) and contains `{0,x}∪F`; since `s≤5` factors each spanning tree lengths, `Σ_jT(B_j∪F_j)≥T_T({0,x}∪F)≥dist_T(0,y)≥ℓ/4`, so at least one factor contributes `≥ℓ/(4s)≥ℓ/20`; `(L2*)` on `T_ℓ` bounds the monomial by `A₀⁵e^{−δ₀'ℓ/20}` (`δ₀'` absorbs `1/s`; earlier working reports write `e^{−δ₀cℓ/4}`, same form). Counting `≤Cℓ^{24}` torus configurations and summing the infinite-volume outside-ball tail geometrically (each outside point attaches to the anchored tree with factor `(1+|x|)^5e^{−δ'ℓ/4}`) gives a bad total `≤C_bℓ^{24}e^{−κ_bℓ}` for some `κ_b>0`.
3. **Combine.** `|Π^{T}_μν(x)−Π^{∞}_μν(x)|≤C_V^{(2)}e^{−κ_V^{(2)}ℓ}` with `κ_V^{(2)}=½min(κ₀,κ_b)` after absorbing `sup_{ℓ≥ℓ₀}ℓ^{24}e^{−κ_1ℓ/2}`; maxima of `ℓ^{24}e^{−κℓ}` at `ℓ=24/κ` and of `ℓ^{24}e^{−κℓ/2}` at `ℓ=48/κ` are finite (`PROVED`/exact integer grid check C3). Cauchy convergence gives the infinite-volume limit (`PROVED-CONDITIONAL` on `(L2*)`,`(L3*)`; no boundary gap found; recovers report §5.3/report §4.3).
4. **Winding.** A walk on `T_ℓ` from `i` to `j` in the `ℓ/4` ball that winds in coordinate `μ` has length `≥ℓ−|i_μ−j_μ|≥ℓ/2`; its weight is `≤A_Σρ^{ℓ/2}`. Checked exactly on 1D tori `ℓ=4,8,12,16` for all ball endpoint pairs: minimal winding length is `ℓ/2` at boundary antipodes, never below (`PROVED` exhaustive 1D; check C1).
5. **Attachment sum.** `Σ_{z∈Z⁴}e^{−δ|z|₁}=((1+q)/(1−q))^4` with `q=e^{−δ}`; at `q=1/2` exactly `81`; at `δ=1`, `(1+2/(e−1))^4=21.927626627…` (`NUMERICAL` sum matches to `1e−9`; check C4). Six extra legs give at most `(1+|x|)^6`, much smaller than crude `ℓ^{24}` (`PROVED`; check C5).
6. **`p=1` torus-difference refinement (`PROVED` elementary implication).** For `d=dist(b,Y)`, individual first-variation bounds give `|∂_bU^T−∂_bU^∞|≤|∂_bU^T|+|∂_bU^∞|≤2C_He^{−δ_Hd}`, while torus-locality gives `≤A_Te^{−κ_Tℓ}`; for nonnegative `α,β`, `min(α,β)≤√(αβ)`, hence
   `|∂_bU^T−∂_bU^∞|≤√(2C_HA_T)e^{−κ_Tℓ/2}e^{−δ_Hd/2}`.
   Then summing localized activities gives the `(L3*)` `p=1` difference with `κ_T→κ_T/2` and tree decay `δ₁=min(κ_B/2,δ_H/2)`; applying sharp Lemma 1 to the torus difference gives `p=2` difference with the same `κ_T/2` and exponent `max(a₁,a₂)`, which is more than enough for `(L3*)` (`≤A₀e^{−κ₀ℓ}` after suppressing the tree factor `≤1`). This only adjusts constants (`PROVED` once individual `(H1)` and `(TL0)` hold; line-by-line derivation from printed PBG remains `PROOF SKETCH WITH GAPS`).

**Torus-split verdict:** no gap found in the `ℓ/4` split, boundary handling, winding or attachment arithmetic; report §5.3's explicit split does repair the earlier report implicit assumption that internal fluctuation indices stay inside the ball (`PROVED-CONDITIONAL` on `(L2*)`,`(L3*)`).

---

## 6. Claim ledger, blockers, and non-claims

| Item | Status | Basis / residual input |
|---|---|---|
| 23 pairings `1+3+1+3+15`, all connected; `9+6` vv split; 463 exact ordered monomials; `463≤575≤1024` | **`PROVED`** | exact enumeration; `w37_249_checks.py` §A; table_wick_counts.csv |
| Sharp centered Cauchy-min: constant `M/(2r)`, exponent `max(a₁,a₂)≤U`; eccentric `2M/(3r)`; Schwarz-Pick/Blaschke sharpness | **`PROVED`** | Lemma 1; exact extremals B1-B3; table_cauchy_min_extremals.csv |
| `δ/2` worst-case sharp only at `a₁=a₂=U/2`; `T(F)>0` strict ratio; `F=∅` breaks exponential bound | **`PROVED`** (`COUNTEREXAMPLE` to improvements / to `F=∅` lemma) | §2.2-2.3; B1-B6 |
| `(LOC2*)⇒(O4c)` with exponential decay, second moment, torus comparison | **`PROVED-CONDITIONAL`** on `(W),(H),(A),(TL)`+`(B5')` | report Prop.1/§5, report Thm A/B, report; combinatorics rechecked |
| Literal print-only derivation of `(LOC2*)` from B1-B5 | **`OPEN`** at four named readings; **`PROOF SKETCH WITH GAPS`** at line level | complex holomorphy printed at RG2 lemma level (OCR caveat); dangling `BP_RG2_COMPLEX_B.md` citation `RED FLAG`/textual `COUNTEREXAMPLE` carried from report |
| Linear row-sum complex bound `|z₂|≤15A₀⁵D`, `|F₂|≤30A₀⁵d_GN_b`; sharp linear family satisfying LOC2* | **`PROVED`** algebra/Wick (conditional on LOC2* row sums for application) | Theorem 2 §4.1; random exact checks D1; D2-D3 |
| Unconstrained holomorphic pointwise `N_b^{3/2}` sharp; O4AB line 82 `N_b` claim false | **`PROVED`** / **`COUNTEREXAMPLE`** | exact extremal D4; report erratum confirmed with explicit extremal |
| Row-sum class pointwise linear `A₀D(Ξ+Ξ³)` sharp; `E|W_1|²≤25A₀⁵D` sharp linear; `E|W_2|²=O(D²)` | **`PROVED`** | §4.2; D5-D6 |
| Improved O4b+: `|Z−1|,|e_T|=O(N_bg²)`; residual `K₄'N_b³g⁴`; O4c log exponent `32→20` | **`PROVED-CONDITIONAL`** on LOC2* row sums + B3(a,b) + O4AB cutoff/tail | §4.3; D7-D8; constants not optimized |
| Torus split `ℓ/4` good/bad, winding `≥ℓ/2`, attachment `81`/`21.9276`, maxima `24/κ`,`48/κ`, six-leg power | **`PROVED`** arithmetic / **`NUMERICAL`** sums / **`PROVED-CONDITIONAL`** implication | §5; C1-C8; no gap found |
| `p=1` torus difference `min/sqrt` refinement (`κ_T/2`, `δ_H/2`) | **`PROVED`** from `(H1)`/`(TL0)`; line audit **`PROOF SKETCH WITH GAPS`** | §5 item 6; C7 |
| `c₂=c_*log L`, `c₂≤B_L`, history/step independence, `B_eff=B_L`, Smith `E`, v4 `(P)`, `(I1)/(I2)`, literal L10 | **`OPEN`** | untouched; earlier working reports/report obstructions stand; no new input |
| Actual 4D SU(2) Wilson `(O4c)` unconditional / mass gap / a candidate result | **`OPEN`** | no a breakthrough claim |

**Blockers / next work.** (i) Discharge or refute the four named local readings `(W),(H),(A),(TL)` + `(B5')` from literal printed Balaban/Smith items; complex-`B` holomorphy is printed in RG2 but the `C_1→2C_1` citation is dangling and the complex lift/activity uniformity remains a reading. (ii) Validate the sharpened Lemma 1 constants in the written report chain (optional cleanup; all downstream bounds remain valid). (iii) If one wants the `log¹²` exponent instead of `log²⁰`, one needs row-sum/localization bounds for `W_3,W_4` as well (currently only crude B3(b) norm bounds are assumed; `OPEN`). (iv) `c₂` identification/history remains a separate scheme-dependent input.

**Limits (`COUNTEREXAMPLE` scope).** All extremals, Gaussian families, random Wick checks and exponent tables are finite-dimensional/abstract algebra tests of the implication structure; none is a 4D SU(2) Wilson counterexample or evidence for a mass gap. External comparator statements are drawn from report as audited data; no external theorem supplies `(LOC2*)` or `(O4c)`.

---

## 7. Reproducibility

From `[redacted]/yang-mills/the working archive` (pure Python 3 stdlib; no network/external reads):
```
python3 w37_249_checks.py
```
Regenerates `w37_249_checks_output.txt` (**SUMMARY PASS=52 FAIL=0 TOTAL=52**) and the three CSV tables:
- `table_wick_counts.csv` - channels, base factors, pairings, 463 monomials;
- `table_cauchy_min_extremals.csv` - `(a,b,T,max)`, sharp vs old bound and ratio;
- `table_nb_exponents.csv` - sharp `N_b` exponents, old bounds, status.

Coverage: §A exact matching/connectedness/cross-edge/463/F nonempty/`F=∅` counterexample; §B sharp Cauchy-min extremals/Blaschke/eccentric constant/exhaustive labelled trees `n=3..5` (`49,597` triples); §C winding BFS, ball count, maxima, attachment sums, boundary distance, min/sqrt; §D random exact `Fraction` Wick evaluations, linear sharp LOC2* family, unconstrained `N_b^{3/2}` extremal, row-sum pointwise/expectation extremals, O4b+ exponent bookkeeping. All finite checks are exact `Fraction`/integer arithmetic except the labelled float sums/displays.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
