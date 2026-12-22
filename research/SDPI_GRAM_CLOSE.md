# SDPI_GRAM_CLOSE - all-`f` `β`/`δ` bounds and the SU(2) Gram criterion

**Work dir (all writes):** `[internal archive]`
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Actual diagonal `(H2)` is NOT closed by report, and the Gram test in report §6 is logically misdirected.** `PROVED` (elementary order/direction check).
   The trial values `R_A`, `R_B` are **lower** bounds on `α,β` (variational suprema), and report's exact `V_1,V_2` give a **lower** bound on `δ²`. The Gram inequality needs **upper** bounds on `α,β,δ²` (or lower bounds on the complementary margins `C_A^0−α`, `C_B−β`). Checking `δ_trial² ≤ (C_A^0−R_A)(K/n)` compares two upper bounds of the product's two factors with a lower bound of `δ²`; it is only a compatibility check, not a proof. `checks.py §C` gives a tiny admissible counterexample to the inference.

2. **Exact block reduction (`PROVED`).** Write `T=[[A,C],[C*,D]]`, `S=A−CD⁻¹C*`, `B_c=T_B|_{H_c}`, and impose three all-`f` bounds:
   \[
   \text{(B1)}\quad \beta_0:=\|A^{-1/2}B_cA^{-1/2}\|\le1+K_0/n,
   \qquad
   \text{(B2)}\quad \kappa:=\|A^{-1/2}C D^{-1}C^*A^{-1/2}\|\le K_1/n\ \text{(or }K_1/n^2\text{)} .
   \]
   Then
   \[
   \beta\le \frac{\beta_0}{1-\kappa},\qquad
   \delta^2\le \frac{\alpha\beta\kappa}{1-\kappa}
   \quad(\le \tfrac{\alpha\beta_0\kappa}{(1-\kappa)^2}).
   \tag{0.1}
   \]
   Hence **(B1)+(B2)+fixed α-margin** close Gram: if `α≤C_A^0−m` (`m>0`), `β_0≤1+K_0/n`, `κ≤K_1/n`, choose
   `C_B=1+K/n`, `K=K_0+2K_1+4C_A^0K_1/m`; then `S(n',n;C_A^0,C_B)` holds and the dyadic product is `≤exp(2K/n_0)`. `PROVED-CONDITIONAL` (`checks.py §E`, §A-B).

3. **What the all-f reduction still needs - and does not get from report.**
   - **(B1) is open for all coarse `g`.** No all-`f` bound with `1/n` decay is proved. v7 Thm. 120/H2_INTERMEDIATE give only scale-independent `β≤1+O(β_W)` (top Wilson step). report's single-plaquette cancellation does not control arbitrary products/superpositions or the vertical Schur gain.
   - **(B2) is open for all `g` and all vertical `h`.** report's `V_1,V_2` bound `δ²` from below for one trial vector `g=χ_{1/2}` (coarse plaquette), not the operator norm. The v7/H2_INTERMEDIATE `(X),(D)` constants have `R_{n'}\asymp n'^4`, giving only `κ=O(β_W²)` independent of `n`; the needed coherence is `R_eff=O(n'^2)` (plus support-localized exterior bounds).
   - **Fixed margin `C_A^0=1+m`:** the `α` side is available at the top Wilson step from v7/H2_INTERMEDIATE (`α≤1+O(β_W)`; choose `m>cβ_W`). Taking `C_A^0=1` additionally needs a **quantitative upper** `α≤1−c/n` (or better); currently `α(0)∈[n/(n+1),1]` only (`QUOTE`/trial lower + `QUOTE` Prop. 103(i) upper), and v7 gives `+O(β_W)`, useless at `C_A^0=1`.
   - **Intermediate tower laws:** even top-step all-f bounds would not iterate along the actual tower (`μ^{(j)}` non-Wilson, `QUOTE` Remark 123); along `β_k→∞` no strong-coupling expansion applies. **Verdict: no unconditional diagonal `(H2)`; only the conditional reduction (0.1) plus the exact missing bounds in §4.**

4. **Single-plaquette vs full coarse-function gap: single-plaquette is NOT extremal even for `β` (`PROVED` at formal order `β_W²`, `PROOF SKETCH` for remainder/covering).**
   Take `F=∏_{Q∈𝒬}χ_{1/2}(V_Q)` over a periodic dense cover of coarse plaquettes such that every coarse cube (hence every fine cube) touches at least one loop. At product Haar the static gap `E'−E^c` vanishes (unlike the single plaquette, where it is `3/(4n²)`). The `O(β_W²)` fine exterior term survives with positive sign:
   \[
   \frac{E^c(F)}{E'(F\circ c)}
   \ge 1+\beta_W^2\,\frac{T_2(n)}{b_c(n)}+O(\beta_W^4),
   \qquad
   T_2=\frac{5n+4}{64n^3},\quad b_c=1+\frac2n,
   \qquad
   \beta\ \ge\ 1+\beta_W^2\,\frac{5n+4}{64n^2(n+2)}+O(\beta_W^4).
   \tag{0.2}
   \]
   For example `n=2`: single-plaquette `R_B=1−3/35+(2/175)β_W²+…<1` for strong coupling, while (0.2) gives `1+(7/512)β_W²+…>1`. Thus report's "no positive `O(β_W²)` excess in any gauge-invariant trial" is corrected: the excess exists for nonlocal products, but its scaling `O(β_W²/n²)` is still **summable** and does not destroy the large-`n` Gram budget. Exact counts and table: `checks.py §D`, `checks.log`.

---

## 1. Exact operator setup and block identities (`PROVED`)

Use the report setup (`QUOTE`): `A(f)=μ'(Var(f|c))`, `B(f)=E^c_n(Cf)`, `E(f)=E'_{n'}(f)` on mean-zero `L²_0(μ')`; Riesz operators
`T` for `E`, `T_A=I−Π` for `A`, `T_B` for `B` (supported on `H_c`). Let `H_c⊕H_v` be the orthogonal decomposition and
\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix},\qquad
S:=A-CD^{-1}C^*\succ0,\qquad
B_c:=T_B|_{H_c}\ \text{(identified on }L^2(\nu)\text{)} .
\]
All inverses below exist in the strong-coupling/product regime where `T>0`.

**Lemma 1 (`PROVED`, exact block formulas).**
\[
\alpha=\|T^{-1/2}T_AT^{-1/2}\|,\qquad
\beta=\|T^{-1/2}T_BT^{-1/2}\|=\lambda_{\max}(B_c,S),
\]
\[
\delta^2=\|T_AT^{-1}T_B^{1/2}\|^2
=\lambda_{\max}\!\left(B_c^{1/2}S^{-1}CD^{-2}C^*S^{-1}B_c^{1/2}\right).
\]
Moreover `T−T_A/C_A>0` iff `C_A>α`; in particular `α` is **not** simply `1/λ_min(D)` (the exact condition includes the Schur term `D−C^*A^{-1}C`; correction (C4) of report is consistent). Only the weaker implication `D≥α^{-1}I` (hence `D^{-1}≤αI`) is needed below.

*Proof.* Invert the `2×2` block `T` (Schur complement `S`); for `T_B=diag(B_c,0)` the lower-left block of `T^{-1}T_B^{1/2}` is `−D^{-1}C^*S^{-1}B_c^{1/2}`, and `T_A` selects it. For `β`, use `T_B≤β T`; taking the Schur complement of `T−T_B/β` in the lower-right block gives `B_c≤β(A−CD^{-1}C^*)`, equivalent to `β≥λ_max(B_c,S)` (and equality by extremal characterization). ∎

**Lemma 2 (`PROVED`, reduction bounds).** Let `A≻0`, `B_c≥0`, `β_0:=λ_max(B_c,A)`, and
\[
\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1 .
\]
Then `β≤β_0/(1−κ)` and `δ²≤αβκ/(1−κ)`.

*Proof.* Put `K=CD^{-1}C^*`. Then `K≤κA`, so `S=A−K≥(1−κ)A`, hence `A≤S/(1−κ)` and `S^{-1}AS^{-1}≤(1−κ)^{-1}S^{-1}`. Thus `B_c≤β_0A≤β_0/(1−κ)S`, giving `β≤β_0/(1−κ)`. Also `D^{-1}≤αI` (from `λ_min(D)≥α^{-1}`) implies `CD^{-2}C^*≤αK`, so
`δ²≤αλ_max(B_c^{1/2}S^{-1}KS^{-1}B_c^{1/2})≤α·(κ/(1−κ))·λ_max(B_c^{1/2}S^{-1}B_c^{1/2})=αβκ/(1−κ)`. ∎

`checks.py §A-B` verifies Lemma 1-2 exactly in a `2×2` (`H_c` dim 1, `H_v` dim 1) Fraction family and on random `4×4` PSD blocks. Note `β_0` is the **coarse-only** ratio `sup_{g∈H_c}E^c(g)/E'(Jg)`; the true `β` may be larger by the vertical Schur gain (captured by `κ`).

**Defect/leakage dictionary.** At product Haar `S(1,1)` holds (`QUOTE` v7 Prop. 103(i)), so `E'(Jg)≥E^c(g)` on `H_c` and `δ=0` (`QUOTE` report §3.3). report's pointwise claim `E^c(g)≥E'(Jg)` is false in dyadic geometry; the correct direction and the fact that `β(0)=1` as a **supremum over large supports**, not a pointwise value, are recorded in `SDPI_SU2_COEFFS.md` and report (C1).

---

## 2. Conditional Gram closure (`PROVED-CONDITIONAL`)

### 2.1 Fixed margin `C_A^0=1+m`, `m>0`

**Proposition 3 (`PROVED-CONDITIONAL`).** Assume at a dyadic step `n'=2n`:
\[
\text{(α)}\ \alpha\le C_A^0-m,\quad
\text{(B1)}\ \beta_0\le1+\frac{K_0}{n},\quad
\text{(B2)}\ \kappa\le\frac{K_1}{n},
\]
with `m,K_0,K_1` independent of `n,L` (for the class of measures considered). Put
\[
C_B=1+\frac{K}{n},\qquad K:=K_0+2K_1+\frac{4C_A^0K_1}{m}.
\]
Then for all `n≥max(4,2K_1)` (and `β≤2`, `α≤C_A^0`), `S(n',n;C_A^0,C_B)` holds. Along `n_j=2^j n_0`,
\[
\prod_{j=1}^{k}C_{B,j}\le\exp\!\Big(\frac{2K}{n_0}\Big)<\infty .
\]
*Proof.* `κ≤K_1/n≤1/2` gives `β≤(1+K_0/n)/(1−K_1/n)≤1+(K_0+2K_1)/n≤2` (for large `n`) and `δ²≤αβκ/(1−κ)≤C_A^0·2·(K_1/n)/(1/2)=4C_A^0K_1/n`. Then `C_B−β≥(K−K_0−2K_1)/n=4C_A^0K_1/(mn)` and `(C_A^0−α)(C_B−β)≥m·4C_A^0K_1/(mn)=4C_A^0K_1/n≥δ²`. Gram (report Lemma B) applies. The product bound is `∏(1+K/(2^j n_0))≤exp(2K/n_0)`. ∎

**Availability of (α) at the top Wilson step (`PROVED`/`QUOTE`).** v7 Thm. 120 gives `α≤C_A=1+O(β_W)` uniformly in `n` (with explicit constants in `H2_CHARACTERS` §1.2; refined `C_A=1+6√2β_W+…` in `H2_INTERMEDIATE` §5). Thus for fixed `m>0` and sufficiently small `β_W`, `α≤1+m−m/2` holds. This is enough for Proposition 3; no `1/n` decay is needed on the `α` side once a fixed margin is allowed.

### 2.2 `C_A^0=1` (no fixed margin)

**Proposition 4 (`PROVED-CONDITIONAL`, stronger form).** If instead
\[
\alpha\le1-\frac{c}{n},\qquad
\beta_0\le1+\frac{K_0}{n},\qquad
\kappa\le\frac{K_1}{n^2},
\]
and `C_B=1+K/n`, then for large `n`, `(1−α)(C_B−β)≥(c/n)((K−K_0−O(K_1/n))/n)`. This dominates `δ²≤αβκ/(1−κ)≤4K_1/n²` as soon as `K>K_0+4K_1/c`. At fixed small `β_W`, the leading `δ²` term is `β_W^4/(256n²)` plus `7β_W²/(256n⁴)`, so asymptotically `K>K_0+β_W^4/256` (at finite `n` the positive `β_0−1` term `5β_W²/(64n²)` subtracts `5β_W²/(64n)` from the available `K`; see `checks.py §D`).
**Obstruction:** the `α≤1−c/n` upper bound is not proved; v7 gives `α≤1+O(β_W)` and `α(0)` is only bracketed `n/(n+1)≤α(0)≤1`. Moreover the uniform-margin form of the report Corollary cannot be used with `C_A^0=1` because `α→1`.

---

## 3. Single-plaquette trial vs full coarse function

### 3.1 What the trial actually establishes (`QUOTE`/`PROVED`)

- Single fine plaquette: `α ≥ R_A(n,β_W)=n/(n+1)+β_W²/[16(n+1)²]+O(β_W⁴)` (lower bound on `α`).
- Single coarse plaquette: `β ≥ R_B(n,β_W)=1−3/[(2n+1)(2n+3)]+β_W²(n+2)(5n+4)/[4(2n+1)²(2n+3)²]+O(β_W⁴)`.
  This is **below 1** for `β_W<√(48/5)≈3.098`; it is a lower bound on `β`.
- report's `V_1,V_2`: `T_cv g=β_WV_1+β_W²V_2+…` for `g=χ_{1/2}(coarse plaquette)`, with
  `‖V_1‖²=(7n²+2)/(256n⁶)` and `‖V_2‖²=(2n−1)²/(1024n⁴)+O(n^{-3})`. This evaluates `δ²` on one `g` and normalized test vector, i.e. a **lower** bound
  `δ²≥(1+O(1/n))(7β_W²/(256n⁴)+β_W⁴/(256n²))` (modulo the unproved `T_0^{-1}=1+O(1/n)` prefactor); it is not an upper bound on the operator norm over all `g∈H_c`.

`checks.py §C` makes the direction gap explicit with exact rationals: upper trial margins `L=0.2,U=0.1` satisfy `δ_trial²=0.015≤L·U=0.02`, while an admissible point `(β=1.07,C_B=1.08)` has product `0.001<δ_trial²`. Hence `table_gram.csv` in report is a budget-compatibility table, not a Gram proof.

### 3.2 Full coarse-function correction: dense-cover product gives `β>1` at order `β_W²/n²` (`PROVED` at order `β²`; `PROOF SKETCH` for uniform remainder)

Let `n'=2n`, `b_c=1+2/n`, `λ=(2n+1)(2n+3)/(4n²)=1+2/n+3/(4n²)`, and take
`F=∏_{Q∈𝒬}χ_{1/2}(V_Q)` where `𝒬` is a set of coarse plaquettes on a large torus such that every coarse cube contains/touches a link of at least one `Q`, with the `O(n²)` `Q_1`-active cube neighborhoods of distinct loops treated as disjoint or with `o(1/n²)` multiplicity (a periodic grid of spacing `n` in all four directions gives such a cover for `L` a large multiple; exact tiling/disjointness is the `PROOF SKETCH` part).
- **Static gap vanishes:** every coarse cube `y` touches support, so at `β_W=0` `P_y^cF=0`; every fine cube `x` touches support (v7 Prop. 103 step 3), so `P'_xF=0`. Hence `E^c_0=c_0‖F‖²`, `E'_0=c_0‖F‖²` with `c_0=(L/n)^4`; ratio exactly 1.
- **Order `β_W²`:** coarse-law protection gives `μ^c` no `O(β_W²)` density and `E^c(F)=c_0‖F‖²(1+O(β_W⁴))`; the fine cube exterior term turns on:
  for one loop, `T'=(n')^{-4}∑_x‖P'_x(χ_Q∘c)‖²=β_W²T_2+O(β_W⁴)` with exact `T_2=[16n(n+1)+4n²]/[16(2n)^4]=(5n+4)/(64n³)` (report counts `S_{Q1},S_{Q2}`, rechecked in `checks.py §D`). If `#𝒬` loops cover all `L⁴` coarse cubes, incidence counting gives `#𝒬≥L⁴/N_touch^c=L⁴/(n⁴+2n³)`, so `#𝒬/c_0≥1/b_c`. Therefore
  \[
  \frac{E^c(F)}{E'(F∘c)}
  =\frac{c_0\|F\|^2}{c_0\|F\|^2-\#\mathcal Q\,\beta_W^2T_2+O(\beta_W^4)}
  \ge 1+\beta_W^2\frac{T_2}{b_c}+O(\beta_W^4)
  =1+\beta_W^2\frac{5n+4}{64n^2(n+2)}+O(\beta_W^4).
  \]
  This is positive (e.g. `n=2`: coefficient `7/512≈0.01367`), while single-plaquette `R_B−1≈−3/(4n²)+O(β_W²)≈−0.0857` at `n=2`. `checks.py §D` prints exact `Fraction` values and the sign table at `β_W=0.1`.
- **Scope/caveat.** This corrects the trial-family statement of report but **not** the summability conclusion: the new positive term is `O(β_W²/n²)`, not scale-independent. The `O(β_W⁴)` remainder is not rigorously controlled uniformly in torus volume/support; if a positive `O(β_W⁴)` constant survived from dense supports, it would violate `C_B=1+K/n` for all large `n`. We do not claim that; we isolate the all-f bound in §4.

**Other gaps hidden by a single plaquette:** (i) superpositions of overlapping loops/products can have cross terms in `‖T_cv g‖²` and in `E^c`; (ii) large rectangles have relative static gap `3/(4n²)/E^c→0`, so their `O(β^4)` relative terms are not controlled by a fixed-support `T_4=O(1/n)`; (iii) non-coarse `f=g+h` contributes to `β` through the Schur complement (vertical optimization), absent from `E^c/E'` trials; (iv) `δ` is an operator norm over all `g∈H_c`, not one loop.

---

## 4. Exact missing bounds (isolation)

Let `P_T^c` be the coarse conditional expectation given coarse links outside `T(x')`, `Jg=g∘c`, and define the exterior-information vector (`w_x` of v7 Prop. 109(ii))
\[
w_x(g):=\Pi_{F_{x'}}(Jg)-J\,P_{T(x')}^cg,\qquad
v_x(g):=(I-\Pi)w_x(g).
\]
Then (v7 Prop. 109(ii), `PROVED` algebra)
\[
E'(Jg)=E^c(g)+O(g)-\frac1{n'^4}\sum_{x'}\|w_x(g)\|^2,
\qquad
O(g):=\frac1{n'^4}\sum_{x'}\|g-P_Tg\|^2-E^c(g)\ge0,
\]
and the cross operator is
\[
T_{vc}g=(I-\Pi)TJg=-\frac1{n'^4}\sum_{x'}v_x(g).
\]
Consequently (B1), (B2) are equivalent to the following **exact missing all-`f` estimates**:

- **(M1) all-`f` coarse defect / `β_0` bound.** There exist `K_0<∞` independent of `n,L,β_W≤β_0` such that for every coarse gauge-invariant `g`
  \[
  E^c(g)-E'(Jg)\le \frac{K_0}{n}E^c(g)
  \quad\Longleftrightarrow\quad
  \beta_0=\sup_{g\in H_c}\frac{E^c(g)}{E'(Jg)}\le1+\frac{K_0}{n}.
  \tag{M1}
  \]
  Equivalently, using the displayed identity, it suffices to bound `(n')^{-4}∑||w_x(g)||²−O(g)` by `(K_0/n)E^c(g)` uniformly. What is known: `(M1)` holds with `K_0=0` at `β_W=0` (`QUOTE` Prop. 103(i)); single loops give `O(β_W²/n²)` relative (report); dense covers give the positive `O(β_W²/n²)` term (0.2); v7 gives only `O(β_W)` (scale-independent), and report's `T_4=O(1/n)` is a single-plaquette absolute count, not a uniform bound on `(n')^{-4}∑||w_x(g)||²−O(g)`.

- **(M2) all-`f` leakage/angle bound.** There exist `K_1<∞` (target `κ≤K_1/n²`, or `K_1/n` for Proposition 3 only) such that
  \[
  \kappa=\left\|A^{-1/2}T_{cv}T_{vv}^{-1}T_{vc}A^{-1/2}\right\|
  \le\frac{K_1}{n^2}
  \quad\Big(\text{or } \ell_D:=\|B_c^{-1/2}T_{cv}T_{vv}^{-1}T_{vc}B_c^{-1/2}\|\le \tfrac{K_1}{n^2}\text{ if }A\asymp B_c;\ \text{SDPI\_H2's unweighted }\ell\ge\ell_D/\alpha\Big).
  \tag{M2}
  \]
  In `w_x` terms, a sufficient pair is
  \[
  \sum_{x'}\|w_x(g)\|^2\le \Big(\frac{c\beta_W^2}{n'^2}+\frac{c'\beta_W^4}{n'^?}\Big)\sum_{x'}\|g-P_Tg\|^2,\qquad
  \Big\|\sum_{x'}v_x(g)\Big\|^2\le R_{\rm eff}\sum_{x'}\|v_x(g)\|^2
  \tag{M2'}
  \]
  with `R_eff=O(n'^2)` and `n'^{-8}R_eff∑||w||² ≲ (β_W²/n⁴+β_W⁴/n²)E^c`. report's `V_1` trial shows the first term saturates the `n'^2` coherence (not `n'^4`); `V_2` requires a separate coherence estimate. The v7/H2_INTERMEDIATE `(D)` constant is `R_{n'}=(2n'+3)^4+…=O(n'^4)`, giving only `κ=O(β_W²)` independent of `n`; `(X)` gives `ρ_ref²=O(β_W²)` per cube. Thus `(M2)` is a genuine improvement of `(D)` by `n'^2`, not a corollary of quoted v7 bounds.

- **(M3) α upper bound.** For fixed-margin Proposition 3, v7/H2_INTERMEDIATE `α≤1+O(β_W)` suffices after choosing `C_A^0=1+m` with `m≫β_W`. For `C_A^0=1`, one needs the quantitative upper bound
  \[
  \alpha\le1-\frac{c}{n}
  \tag{M3}
  \]
  for all coarse `g`, which is not proved. The trial `R_A=n/(n+1)+…` is a lower bound; even `α(0)` is only in `[n/(n+1),1]`, and v7's bound has the wrong sign (`+O β_W`).

- **(M4) Tower/tuning.** `(M1)-(M3)` for the actual intermediate laws `μ^{(j)}` (`0<j<k`), uniformly in torus size, are not implied by any top-step Wilson estimate (`QUOTE` v7 Remark 123). Along the continuum tuning `β_k→∞` the strong-coupling expansions used for `α,β,δ` have zero radius beyond the crossover; no bounds exist (open, not a counterexample to `(H2)`).

**Defect-leakage variant.** Replacing `(B1),(B2)` by `ε_D≤K_0/n`, `ℓ≤K_1/n²` would work if `B_c≳A` (so `A`- and `B`-norms are comparable) and `α≤C_A^0−m`; Lemma C of report then gives `C_B≤1/(1−K_0/n−αC_A^0K_1/(mn²))≤1+O(1/n)`. No all-`f` scale-asymptotic `ε_D` or `ℓ` estimate is proved either; at `β_W=0` both vanish, and report (C5) notes `ε_D` need not be pointwise positive.

---

## 5. What can honestly be claimed at strong coupling

1. **`β_W=0` product-Haar baseline (`PROVED`/`QUOTE`):** `S(n',n;1,1)` holds; `α≤1`, `β=1`, `δ=ε_D=ℓ=0`; any `C_A^0>1` and `C_B>1` (e.g. `1+K/n`) satisfy the Gram criterion, and `S(1,1)` holds directly at the boundary.
2. **Top Wilson step at small `β_W>0` (`QUOTE`/`PROVED` via v7 Thm. 114/120 + refined counts):** `S(n',n;C_A,C_B)` holds for a single step with `C_A,C_B=1+O(β_W)` (e.g. `<1.39` at `β_W=0.01,n'≥8`); both are uniform in `n`, so repeated along a tower the product grows like `(1+cβ_W)^k` and violates `C_B≤1+K/n` once `n≳K/(cβ_W)`. This proves actual `(H2)` at one scale, **not** diagonal `(H2)` with summable product.
3. **Conditional closure (`PROVED-CONDITIONAL`):** if `(M1)-(M3)` hold (or Proposition 3 hypotheses), then actual diagonal `(H2)` with `C_{A,j}≤C_A^0=1+m`, `C_{B,j}≤1+K/n_{j-1}`, `Γ≤exp(2K/n_0)` follows; `checks.py §E` verifies constants.
4. **No closure unconditionally:** `(M1)` at order `β_W⁴` for all coarse functions, `(M2)` as an operator norm, `(M3)` at `C_A^0=1`, and all intermediate-tower/tuning bounds remain open. This is the exact gap between report's trial calculations and a diagonal `(H2)` proof.

---

## 6. Files

All in `[internal archive]`; pure Python stdlib.
- `checks.py` - exact Fraction `2×2` block identities (Lemma 1-2), random `4×4` block checks, logical-direction counterexample, exact dense-cover/single-plaquette counts and sign table, conditional Gram budget checks.
- `checks.log` - run output (`python3 checks.py`, all pass).
- `SDPI_GRAM_CLOSE.md` - this report.

**Bottom line.** The all-`f` `β` upper bound and `δ` operator norm are not proved by report's single-plaquette calculation; the Gram criterion is valid abstractly but needs all-`f` `(M1)` `β_0≤1+K_0/n`, `(M2)` leakage `κ≤K_1/n²`, and `(M3)` `α` upper bound. A full coarse-function dense-cover trial removes the static gap and gives a genuine positive `β−1=β_W²(5n+4)/(64n²(n+2))+…` (still summable), showing single-plaquette was not extremal. With fixed margin `C_A^0=1+m` and `(M1)-(M2)`, the Gram closure is `PROVED-CONDITIONAL`; unconditionally, diagonal `(H2)` remains open, and the exact missing bounds are `(M1)-(M4)` above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
