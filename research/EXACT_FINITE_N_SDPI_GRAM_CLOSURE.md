# report - P3 Breach: Exact Finite-n SDPI Gram Closure, Sharp q-Digamma Optimizer, and Sharp No-Margin Theorem

**Slot:** report (Campaign C12, Proof/Breach 3) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (exact operator/algebra/analytic proof under displayed hypotheses), `PROVED-CONDITIONAL` (consumer chain on named open inputs), `NUMERICAL` (certified Decimal intervals/logs), `COUNTEREXAMPLE` (explicit rational scalar-block families), `OPEN` (actual 4D SU(2) Wilson inputs).

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** Every result below is exact Hilbert-space block algebra, exact finite-dimensional scalar-block saturation, or a conditional Cor. 102 consumer theorem. The Wilson inputs `(M1)` `β_0≤1+K_0/n`, `(M2)` `κ≤K_1/n` (or `K_1/n²`), `(M3)` `α≤C_A^0−m`, `(M4)` level/torus/tuning uniformity on intermediate non-Wilson tower laws remain unproved. No Clay/top-tier/a breakthrough claim.
2. **Exact finite-n replacement for the report leading-exponent optimizer (`PROVED`, `NUMERICAL` tables).** For a dyadic tower with coarse sides `n_m=2^m n_0`, the exact sharp per-level closure `C_B^*(n)=(1+K_0/n)(1+rK_1/(n−K_1))` (`r=u/m`, `u=1+a+m`) gives the exact product
   \[
   \Gamma_{\rm ex}=\prod_{m=0}^{\infty}\Bigl(1+\frac{K_0}{2^m n_0}\Bigr)\Bigl(1+\frac{rK_1}{2^m n_0-K_1}\Bigr)
   =P(K_0/n_0)\,Q(m;K_1),
   \]
   with exact Cor. 102 constant `ϖ_ex(m)=min(1/2,1/u)/Γ_ex`. The report objective `exp(−2(K_0+rK_1)/n_0)` is a first-order surrogate, not the finite-n optimum and not a uniform bound (exact `ϖ` can be slightly below or above it).
3. **Exact boundary/interior threshold (`PROVED`).** Boundary `m=1−a` is optimal iff `K_1≤K_1^{*,ex}(n_0,a):=((1−a)n_0/(1+a))\,y_*(a)`, where `y_*(a)>0` is the unique root of
   \[
   y\,S(y)=\frac{1-a}{2},\qquad S(y):=\sum_{m=0}^{\infty}\frac{1}{2^m+y}\qquad(0\le a<1).
   \]
   Since `S(y)<2`, `y_*(a)>(1−a)/4` and `K_1^{*,ex}>K_1^{*,lead}=n_0(1−a)^2/[4(1+a)]` strictly. At `n_0=2,a=0`: `K_1^{*,ex}=0.59417379456…` vs leading `0.5` (ratio `1.188347589…`); certified exact values: `a=0.5` ratio `1.08851587`, `a=0.9` ratio `1.01686681`. For `m>1−a` the exact objective has a unique interior stationary point `m^*` solving `H(m)=1` with `H` strictly decreasing (explicit q-digamma series below); global maximizer is `m^*`. No boundary regime for `a≥1`.
4. **Sharp `C_A^0=1` no-margin theorem (`PROVED`).** If `α≤1−c/n` (`0<c<n`), `β_0≤1+K_0/n`, `κ≤K_1/n²` (`n²>K_1`), then Gram holds sharply with `C_B=1+K_{\rm no}(n)/n`,
   \[
   K_{\rm no}(n)=\frac{K_0+\dfrac{K_1}{n}+\Bigl(1+\dfrac{K_0}{n}\Bigr)\Bigl(1-\dfrac{c}{n}\Bigr)\dfrac{K_1}{c}}{1-\dfrac{K_1}{n^2}}
   \ \xrightarrow[n\to\infty]{}\ K_0+\frac{K_1}{c}.
   \]
   This is **attained exactly at every `n`** by a scalar `2×2` block with `α=1−c/n`, `β_0=1+K_0/n`, `κ=K_1/n²` (explicit rational family below), improving the lossy old bound `K>K_0+4K_1/c` by a factor 4 on the leakage term. Exact dyadic product: `Γ_no=∏_{m≥0}(1+K_no(2^m n_0)/(2^m n_0))`, `ϖ_no=1/(2Γ_no)`. At the ideal `c=1,K_0=0,K_1=1,n_0=2` boundary benchmark, `K_no(n)=n²/(n²−1)`, `Γ_no≈2.689914`, `ϖ_no≈0.185880`, versus fixed-margin exact `ϖ_ex≈0.063246` at the same `(K_1,n_0)` (factor `2.94×`). Caveat: `c=1` is not attainable on actual Wilson for any finite `n` because the single-plaquette lower bound `α≥n/(n+1)+O(β_W^2)>1−1/n`; feasible `c<1` is the open regime.
5. **Adversarial counterexamples (`COUNTEREXAMPLE`, exact rational).** (i) Vanishing margin: with `α_n=u−1/n²`, `β_0=1+K_0/n`, `κ=K_1/n²`, scalar blocks exist for every `n` with `C_B^{\min}(n)→1+uK_1>1`; no `C_B=1+K/n` can satisfy Gram for large `n`. Thus a uniform `m>0` or quantitative `c/n` gap is necessary, not cosmetic. (ii) Scalar-block saturation proves no universal bound from `(α,β_0,κ)` can beat `C_B^*(n)` per level; hence `Γ_ex` and `K_no(n)` are exact sharp consumers in their classes. (iii) `c≥1` conflicts with product-Haar lower bound `α≥n/(n+1)` (strictly for every finite `n`), so `c<1` is necessary.
6. **Consumer ceiling theorem with exact rational certificate (`PROVED`).** Literal Cor. 102 with `ϖ_0≤1/2` has maximum possible output gap `8/(625e²ℓ)=0.0017322915…/ℓ`, strictly below the Smith direct-chain constant `log(3425/3416)/ℓ=0.0026311957…/ℓ` (`1.518910×`), proved by exact rational bounds `8/(625(2.7182818)^2)<61407/23338112<log(3425/3416)`; matching it needs `ϖ_req=0.759455…>1/2`, impossible. The repaired `A'/B2` constant `1/(16e²ℓ)` has ideal max `1/(32e²ℓ)=0.0042292273…/ℓ>log(3425/3416)/ℓ`, needs `ϖ≥0.311073…<1/2`, but the exact optimized `K_1=1,n_0=2` value `0.063246` is below it.
7. **Checks:** `checks.py` → `checks.log`, **84 PASS / 0 FAIL**, pure Python 3 stdlib (`Fraction`/`Decimal`), deterministic, reads no files. Exact theorem identities checked in `Fraction`; infinite products/series evaluated with explicit geometric tail bounds (`Decimal` 80 digits; rational bracket certificates for `y_*(0)`).

---

## 1. Setup and inherited sharp lemma

Use the SDPI block setup of `SDPI_GRAM_CLOSE`/report: positive `T=[[A,C],[C*,D]]` on `H_c⊕H_v`, `S=A−CD^{-1}C^*`, `T_A=diag(0,I)`, `T_B=diag(B_c,0)`, and
\[
\alpha=\|T^{-1/2}T_AT^{-1/2}\|,\quad
\beta=\|T^{-1/2}T_BT^{-1/2}\|,\quad
\beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,\quad
\delta^2=\|T_AT^{-1}T_B^{1/2}\|^2.
\]
**Lemma A (report, sharp block lemma, `PROVED`; re-verified on exact rational blocks).** For every such block, `β=β_0/(1−κ)` and `δ^2≤αβκ`. The exact Gram criterion is `C_A>α` and `C_B≥β+δ^2/(C_A−α)`.
**Scalar saturation (`PROVED`, §S1 of checks).** On scalar `2×2` blocks, with `A=1`, `D=1/[α(1−κ)]`, `C^2=κD`, `B=β_0`, one has exactly `β=β_0/(1−κ)`, `δ^2=αβκ`, and
\[
C_B^{\min}(\alpha,\beta_0,\kappa;u)=\beta+\frac{\delta^2}{u-\alpha}
=\frac{\beta_0}{1-\kappa}\Bigl(1+\frac{\alpha\kappa}{u-\alpha}\Bigr).
\]
Consequently, under `α≤u−m` (`m>0`), `β_0≤1+K_0/n`, `κ≤K_1/n` (`n>K_1`), the report per-level closure
\[
C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr),\qquad r:=\frac{u}{m}>1,
\]
is **attained with equality** by the scalar block with `α=u−m`, `β_0=1+K_0/n`, `κ=K_1/n`; hence it cannot be improved by any bound depending only on `(α,β_0,κ,u,m)`.

---

## 2. Theorem 1 - exact finite-n optimizer

Let `u_0=1+a`, `u=u_0+m` (`m>0`), `r=u/m=1+u_0/m`, dyadic coarse sides `n_m=2^m n_0`, and assume `K_1<n_0` (otherwise delete/absorb levels with `2^m n_0≤K_1`; the product below starts at the first `m` with `2^m n_0>K_1`). Suppose at every level the hypotheses of report hold with constants `m,K_0,K_1` independent of level. Then `C_{B,m}≤C_B^*(n_m)`, `Γ_k=∏_{m=0}^{k-1}C_{B,m}≤Γ_{\rm ex}`, where
\[
P(x):=\prod_{m=0}^{\infty}\Bigl(1+\frac{x}{2^m}\Bigr),\qquad
Q(m;K_1):=\prod_{m=0}^{\infty}\Bigl(1+\frac{rK_1}{2^m n_0-K_1}\Bigr),
\]
and Cor. 102 applies with `C_A:=u`, `Γ:=Γ_ex`, giving `BP(n_k,ϖ_ex)` and gap constants
\[
\varpi_{\rm ex}(m)=\frac{\min(1/2,1/u)}{P(K_0/n_0)\,Q(m;K_1)},\qquad
m_*= \frac{16\varpi_{\rm ex}}{625e^2\ell}\quad(\text{or repaired } \varpi_{\rm ex}/(16e^2\ell)).
\]
These products converge absolutely (`P` factors `O(2^{-m})`, `Q` factors `O(2^{-m})`), and `Γ_ex` is the exact sharp infinite product, replacing the exponential surrogate `exp(−2(K_0+rK_1)/n_0)`.

**Optimization over `m` (`PROVED`).** Put `S(y)=Σ_{m≥0}(2^m+y)^{-1}` and `y=u_0K_1/[(1−a)n_0]`.
- For `m<1−a` (`a<1`), `min=1/2` and `L(m):=\log\varpi_{\rm ex}(m)` is strictly increasing, so no interior max below `m=1−a`.
- For `m>1−a` (or all `m>0` if `a≥1`), `u>2` and
  \[
  \frac{dL}{dm}=-\frac1{u}+\sum_{m\ge0}\frac{u_0K_1}{m\,(m2^m n_0+u_0K_1)}=:\frac{H(m)-1}{u},
  \]
  where `H` is strictly decreasing from `∞` to `0` (each summand has negative logarithmic derivative). Hence there is a unique interior root `m^*` solving `H(m^*)=1`; it is the unique global maximizer unless `m^*≤1−a`, in which case the kink `m=1−a` is optimal.
- Right derivative at the kink `m=1−a` equals `−1/2+(1/(1−a))\,yS(y)`. Thus boundary `m=1−a` is optimal iff `a<1` and `yS(y)≤(1−a)/2`. Since `yS(y)` increases from `0` to `∞`, this is `K_1≤K_1^{*,ex}` with the root of Theorem 2. At `K_1=0`, `H≡0`, `L` decreases for `m>1−a`; boundary `m=1−a` (or `m→0^+` if `a≥1`) is optimal.

**Exact finite-n certified table** (`S3`; `Φ_ex` interval width `<10^{-40}`):

| `K_0` | `K_1` | `n_0` | `a` | regime | `m^*` | exact `ϖ_ex` | report leading surrogate |
|---:|---:|---:|---:|---|---:|---:|---:|
| 0 | 0.1 | 2 | 0 | boundary | 1 | `0.4093263383` | `0.4093653765` |
| 0 | 0.5 | 2 | 0 | boundary | 1 | `0.1816863120` | `0.1839397206` |
| 0 | 1 | 2 | 0 | interior | `1.4000636250` | `0.0632457319` | `0.0757393348` |
| 1 | 1 | 2 | 0 | interior | `1.4000636250` | `0.0265266793` | `0.0278629442` |
| 0 | 1 | 4 | 0 | boundary | 1 | `0.1816863120` | `0.1839397206` |
| 0 | 0.1 | 2 | 0.5 | interior | `0.5276657672` | `0.3394598458` | `0.3360329439` |

The leading surrogate is neither a universal upper nor lower bound on the exact value (it is optimistic at `a=0,K_1=0.1` and pessimistic at `a=0.5,K_1=0.1`). report's rigorous lower bound is valid but loose: at `K_1=1,n_0=2,a=0` the exact sharp value `0.0632457` is `2.456×` its certified `0.025754`.

---

## 3. Theorem 2 - exact q-digamma boundary threshold

For `0≤a<1`, boundary `m=1−a` is optimal iff
\[
y_*(a)\,S(y_*(a))=\frac{1-a}{2},\qquad
K_1^{*,ex}(n_0,a)=\frac{(1-a)n_0}{1+a}\,y_*(a).
\]
`S` is strictly decreasing (`S(0)=2`, `S(y)→0`) and `yS(y)` strictly increasing, so `y_*(a)` is unique. Because `S(y)<2` for `y>0`,
\[
y_*(a)>\frac{1-a}{4},\qquad
K_1^{*,ex}(n_0,a)>\frac{n_0(1-a)^2}{4(1+a)}=K_1^{*,lead}.
\]
Exact certified values (`S2`):
- `y_*(0)=0.29708689728187595…`, rational bracket `[0.2970868972479366, 0.29708689730614424]` verified by exact Fraction sums with geometric tails; `K_1^{*,ex}(2,0)=0.5941737945637519…` (`1.188347589×` leading `0.5`).
- `a=0.5: y_*=0.13606448379499710…`, `K_1^{*,ex}/n_0=0.04535482793…`, ratio `1.08851587`.
- `a=0.9: y_*=0.02542167025742173…`, `K_1^{*,ex}/n_0=0.001337982645…`, ratio `1.01686681`.
- For `a≥1`, `(1−a)/2≤0` has no root and no boundary regime exists (consistent with report).
- As `a↑1`, `y_*(a)~(1−a)/4`, so exact and leading thresholds agree asymptotically; for every fixed `a<1` the 19%-2% correction persists at all `n_0` because at threshold `K_1/n_0` is finite.

---

## 4. Theorem 3 - sharp `C_A^0=1` no-margin closure

**Theorem.** Fix `0<c<n`, `K_0,K_1≥0` with `K_1<n²`, and assume at one step (coarse side `n`, fine side `2n`)
\[
\alpha\le1-\frac{c}{n},\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n^2}.
\]
Then the split inequality `S(2n,n;1,C_B)` holds with `C_A^0=1` and
\[
C_B=1+\frac{K_{\rm no}(n)}{n},\qquad
K_{\rm no}(n):=\frac{K_0+\dfrac{K_1}{n}+\Bigl(1+\dfrac{K_0}{n}\Bigr)\Bigl(1-\dfrac{c}{n}\Bigr)\dfrac{K_1}{c}}{1-\dfrac{K_1}{n^2}}.
\]
**Proof.** By Lemma A, `C_B^{\min}=β+δ²/(1−α)=β_0[1+ακ/(1−α)]/(1−κ)`. Since `β_0−1≤K_0/n`, `κ≤K_1/n²`, and `α/(1−α)=α/(1−α)≤(1−c/n)/(c/n)` (increasing in `α`),
\[
C_B^{\min}-1=\frac{\beta_0-1+\kappa+\beta_0\alpha\kappa/(1-\alpha)}{1-\kappa}
\le \frac{K_0/n+K_1/n^2+(1+K_0/n)(1-c/n)K_1/(c n)}{1-K_1/n^2}
=\frac{K_{\rm no}(n)}{n}.\ \square
\]
**Exact saturation (`PROVED`).** For rational `n,c,K_0,K_1` with `0<c<n`, `K_1<n²`, set `A=1`, `α=1−c/n`, `κ=K_1/n²`, `D=1/[α(1−κ)]`, `C²=κD`, `B=1+K_0/n`. Then `α,β_0,κ` equal their bounds exactly and `C_B^{\min}=1+K_{\rm no}(n)/n` exactly (verified in `Fraction`, `S5`). Hence `K_{\rm no}(n)` is the exact sharp per-level consumer constant in the scalar hypothesis class.
**Tower and Cor. 102.** Along `n_m=2^m n_0` (with `n_0²>K_1`; else drop early levels), `C_{B,m}≤1+K_no(n_m)/n_m`, exact product `Γ_no=∏_{m≥0}(1+K_no(n_m)/n_m)`, `Γ_no≤exp(2(K_0+K_1/c)/n_0+O(n_0^{-2}))`; since `C_A^0=1`, `min(1/2,1/C_A^0)=1/2`, so `ϖ_no=1/(2Γ_no)`. Limit `n(1−C_A\ldots)` gives threshold
\[
K_\infty=K_0+\frac{K_1}{c},
\]
sharp over scalar blocks (improves `SDPI_GRAM_CLOSE` Prop. 4's `K_0+4K_1/c` by `≈4×` on the leakage term). Example (`S5`): ideal `c=1,n_0=2,K_0=0,K_1=1` gives `K_no(n)=n²/(n²−1)`, `Γ_no≈2.689914`, `ϖ_no≈0.185880`; fixed-margin exact `ϖ_ex≈0.063246` (`2.94×` smaller). **Obstruction:** `c=1` (and any `c≥1`) is incompatible with product-Haar/Wilson lower bound `α≥n/(n+1)+β_W²/[16(n+1)²]>1−1/n`; viable `c<1` remains `OPEN` for actual Wilson.

---

## 5. Counterexamples, sharpness, and audit

1. **Vanishing margin fails (`COUNTEREXAMPLE`, exact rational).** Fix `u>0,K_0,K_1≥0`; for `n→∞` set `α_n=u−1/n²`, `β_0=1+K_0/n`, `κ=K_1/n²` and use the scalar block `A=1`, `D=1/[α_n(1−κ)]`, `C²=κD`, `B=β_0`. Then `C_B^{\min}(n)=β+δ²/(u−α_n)→1+uK_1` (for `u=2,K_1=1`: `3.0202,3.0002,3.000002` at `n=10,100,1000`). Thus no `C_B=1+K/n` works for large `n`; strict `α<u` without uniform margin or a quantitative `c/n` gap is insufficient. Taking `u=1` gives the same failure for the no-margin branch with only `α<1` (limit `1+K_1`).
2. **`c≥1` impossible.** At product Haar/Wilson `β=0`, the single-fine-plaquette trial gives `α≥n/(n+1)=1−1/(n+1)>1−1/n` for every finite `n`; hence `α≤1−c/n` fails whenever `c≥1`. This does not contradict Theorem 3, which is conditional on a quantitative upper bound.
3. **Scalar saturation/no-improvement.** Theorems 1 and 3 are exact for all consumers of the scalar invariants `(α,β_0,κ)`; any sharper constants require structure beyond these norms (e.g. mode correlations, non-scalar block geometry, or Wilson-specific cancellation).
4. **Audit of inherited constants.** (a) report's `K_1^*=n_0(1−a)^2/[4(1+a)]` is exact only for the leading-exponent surrogate, not for the exact finite-n product; the exact threshold is larger by `1.18835×` at `a=0`. (b) report's certified product bound (4.6) is valid; exact product supersedes it and is `2.456×` larger in `ϖ` at the key row `K_1=1,n_0=2`. (c) report's `n^{-1}`/`n^{-2}` optimizers likewise optimize exponential surrogates; their exact finite-n versions are obtained from Theorem 1 by replacing `exp(2K(m)/n_0)` with the exact product. (d) `SDPI_GRAM_CLOSE` Prop. 4's `4K_1/c` constant is sharpened to `K_1/c` by Theorem 3. (e) report's operator lemma `δ^2≤αβκ` and exact identity `β=β_0/(1−κ)` are independently re-verified in `Fraction` on scalar/rational blocks.

---

## 6. Consumer ceiling theorem (Cor. 102 vs Smith direct chain)

Let `ℓ=n_0a_0` and `ϖ_0≤1/2`. Literal v7 Cor. 102 yields `ϖ=min(ϖ_0,1/C_A)/Γ≤1/2` for every `C_A>0,Γ≥1`, hence
\[
m_*^{\rm Cor102}=\frac{16\varpi}{625e^2\ell}\le\frac{8}{625e^2\ell}.
\]
**Proposition (`PROVED`, exact rational certificate in `S7`).**
\[
\frac{8}{625e^2}<\frac{61407}{23338112}=\frac{9}{3416}-\frac12\Bigl(\frac{9}{3416}\Bigr)^2<\log\frac{3425}{3416}.
\]
Here `e>27182818/10^7` is proved by the rational partial sum `Σ_{k=0}^{17}1/k!`, and `log(1+x)>x−x²/2` for `x=9/3416`. Numerically `8/(625e^2)=0.0017322916<0.0026311958=log(3425/3416)`, ratio `1.518910×`; matching Smith needs `ϖ_req=625e^2\log(3425/3416)/16=0.759455>1/2`, impossible. The repaired `A'/B2` constant gives ideal max `1/(32e^2\ell)=0.0042292276/\ell>0.0026311958/\ell`, requiring `ϖ≥0.311073<1/2`; exact `k=1,n_0=2` optimized `ϖ_ex=0.063246` is still below `0.311073`. Thus reaching the Smith direct-chain constant requires either much smaller `K_0,K_1` (near `0.311`) or the repaired consumer constant, not literal Cor. 102.

---

## 7. Exact `K_0` factor and general towers

The exact product separates: `Γ_ex(m)=P(K_0/n_0)\,Q(m;K_1)`, so the exact optimal `m^*` is independent of `K_0`; `K_0` enters only through `P(x)=∏_{m≥0}(1+x2^{-m})`, not through `e^{−2K_0/n_0}`. `P` obeys `P(x)=(1+x)P(x/2)`; as `x→0`, `logP(x)=2x−(2/3)x²+O(x³)`; as `x→∞`, `logP(x)=(\log x)^2/(2\log2)+O(\log x)` (verified numerically at `x=10^5`: `103.80013` vs `95.6128`). Hence the exact `K_0` budget is `K_0^{\max}=n_0P^{-1}(R)` (stretched-exponential in `\log R`), larger than the leading `n_0\log R/2`: for `R=10,100,10000`, exact `K_0/n_0=1.644302,4.507574,15.685865` vs leading `1.151293,2.302585,4.605170` (`1.428×,1.958×,3.406×`). This removes the linear-exponential pessimism of the leading surrogate for large `K_0`.

For any increasing tower `n_0<n_1<…` with all `n_{m-1}>K_1`, the exact fixed-margin product is `∏_{m≥0}(1+K_0/n_m)(1+rK_1/(n_m−K_1))`; the dyadic case is the q-Pochhammer/digamma form above. Polynomial towers (`n_m~m^q`) have exact product with convergence threshold unchanged (`p q>1` from report), but their exact finite-n constants are the corresponding products, not the exponential-σ surrogate.

---

## 8. Reproducibility and source/credit notes

- `checks.py` → `checks.log`: **84 PASS / 0 FAIL**; pure Python 3 stdlib. Sections: `S1` exact scalar `2×2` identities/saturation; `S2` exact threshold `y_*(a)` with rational bracket certificate; `S3` exact finite-n optimizer table and monotonicity/root brackets; `S4` exact vs leading objective and functional equation/asymptotic `P`; `S5` sharp no-margin theorem, exact rational saturation, limit and product; `S6` vanishing-margin and `c≥1` counterexamples; `S7` exact rational Cor. 102 ceiling certificate; `S8` stretched-exponential `K_0` budget and tail bounds.
- Run: `cd the working archive && python3 checks.py > checks.log 2>&1`.
- Internal sources used read-only: report (sharp Gram lemma/closure/optimizer), report (R9 scout, general towers, Cor. 102 target comparison), report (higher-chaos SDPI), report (H3 adjudication), report/306/291/320, `SDPI_GRAM_CLOSE`, `SDPI_GRAM_VERDICT`, `CORE_REDERIVATION` (Cor. 102/Thm. 100-101), `CUBE_AUDIT`; external credit state per report (no external 4D weak-coupling estimate used): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 Yang-Mills Lean package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman cite-only (no licence); KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area-law only); no unlicensed material copied.
- Public candidate submitted via `the release process/submit_public.py --wave report --slot report`; this report is public-safe and does not claim actual 4D SU(2) Wilson results.

---

## 9. Exact labels

- `PROVED`: Lemma A restatement; scalar-block exact identities and saturation; Theorems 1-3 proofs, exact product formulas, monotonicity/uniqueness, exact finite-n boundary threshold equation; sharp no-margin constant and limit; Cor. 102 ceiling inequality with exact rational certificate; `K_0` functional equation/asymptotic bounds.
- `NUMERICAL`: certified Decimal values in tables (`S2`/`S3`/`S4`/`S8`), interval widths `<10^{-40}`; rational bracket certificates supplied for `y_*(0)` and ceiling inequality.
- `COUNTEREXAMPLE`: vanishing-margin scalar block family (`C_B^{\min}→1+uK_1`); `c≥1` incompatibility with product-Haar lower bound; scalar saturation shows no sharper invariant-only bound exists.
- `OPEN`: actual 4D SU(2) Wilson `(M1)`-`(M4)`, quantitative `α≤1−c/n` with feasible `c<1`, all intermediate-law uniformity, `(H2)_diag`, `BP_loc`, and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
