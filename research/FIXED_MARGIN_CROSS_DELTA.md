# report - B3 Breach-Constructive/Adversarial, Opening 19: R8 fixed-margin cross/leakage and interpolation delta

**Slot:** report · **Role:** B3 Breach-Constructive/Adversarial · **Wave:** report · **Date:** 2026-12-23 IST
**Target:** prove `δ_j² ≤ m K₂ / n_{j−1}` with fixed `C_A^0>1` margin `m=C_A^0−α_j>0`; repair 4×4 certificates; sharpen cross/leakage bounds and scalar extremals; audit fixed-`C_A^0` quantifiers.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson target remains `OPEN`.** For actual SU(2) Wilson block towers (and for every non-Wilson intermediate law) no unconditional proof of `δ_j² ≤ m K₂/n_{j−1}` with fixed `C_A^0>1`, `m=C_A^0−α_j>0`, or of its equivalent leakage input, is obtained; no actual-Wilson counterexample is constructed. No breakthrough claim is made.
2. **New sharper fibre-excess bound (`PROVED`).** In the exact abstract block setting of earlier working reports/report/138, with `Q:=S^{-1/2}CD^{-1}` and the exact identity `(T^{-1})_{vv}=D^{-1}+Q^*Q`,
   \[
   \boxed{\ \delta^2\le \beta\bigl(\alpha-\|D\|^{-1}\bigr)\ }
   \tag{0.1}
   \]
   for every positive block `T=[[A,C],[C*,D]]>0`. Since `0<T≤aI` implies `‖D‖≤a`, this is **never worse and is strictly sharper** than report's `δ²≤β(α−a^{-1})` whenever `‖D‖<a` (factor-2 slack already on the report normalized 2×2 pair with `a=1`: `β(α−1)=1/2` vs `δ²=1/4=β(α−5/4)`). It is **exactly saturated by every scalar block** because then `D^{-1}=‖D‖^{-1}`.
3. **Unified two-floor bound (`PROVED`).** Both floors bound the same `‖Q*Q‖`:
   \[
   \boxed{\ \|Q^*Q\|\le \min\!\Bigl\{\alpha-\|D\|^{-1},\ \frac{\alpha_D\kappa}{1-\kappa}\Bigr\},
   \qquad \delta^2\le \beta\,\|Q^*Q\|
   \le \beta\min\!\Bigl\{\alpha-\|D\|^{-1},\ \frac{\alpha_D\kappa}{1-\kappa}\Bigr\}.\ }
   \tag{0.2}
   \]
   The second branch is exactly the report sharpened cross bound `δ²≤α_Dβκ/(1−κ)`. The two branches are independent: the 4×4 strict-gap block has D-exact branch lower `≈0.623` and cross branch lower `≈0.260`, both strictly above `δ²≈0.1975`, while the scalar family saturates both.
4. **Fixed-margin Gram sandwich (`PROVED`).** For `a=1/C_A<1/α`, `S_a=A−C(D−aI)^{-1}C^*>0`,
   \[
   \boxed{\ \max\!\Bigl\{\beta,\ \frac{\delta^2}{C_A}\Bigr\}\ \le\ C_B^{\min}(C_A)
   := \lambda_{\max}\!\bigl(B_c^{1/2}S_a^{-1}B_c^{1/2}\bigr)\ \le\ \beta+\frac{\delta^2}{C_A-\alpha}\ }
   \tag{0.3}
   \]
   (upper bound from report resolvent identity; lower bound from monotonicity of `S_a^{-1}` in `a`). With fixed margin `m=C_A^0−α`, the upper bound is `β+δ²/m`.
5. **4×4 certificate repaired independently with a small hand-checkable rational certificate (`PROVED` exact).** Using only the two rational test vectors `v=(1,1)` and `x=(1,−1)`:
   \[
   \alpha_{\rm lo}=\frac{691160}{421219},\qquad
   \beta_{\rm lo}=\frac{5174}{3421},\qquad
   \delta^2_{\rm lo}=\frac{17046720}{86507947},
   \]
   exact arithmetic gives
   \[
   \beta_{\rm lo}+\frac{\delta^2_{\rm lo}}{2-\alpha_{\rm lo}}
   =\frac{15379166139719594}{7461628172439331}\approx 2.061100578>2.
   \]
   Independently, exact interval bisection gives
   `α≈1.640941713623`, `β≈1.514255450019`, `δ²≈0.197464392095`, true Gram bound `≈2.064206250732`, and `C_B^min(2)≈1.835546043944<2` (also certified by exact positivity of `2S_a−B_c`, two independent determinant/PD checkers). The conclusion `C_B^min(2)<2<β+δ²/(2−α)` survives; the invalid `≈2.067736` lower bound in report is strictly above the true value and cannot be a lower bound (`ERRATUM`, already noted in report/145; now also gives a compact certificate).
6. **Scalar extremal classification (`PROVED`).** Every scalar block (`dim H_c=dim H_v=1`) with `q:=C²/(AD)∈[0,1)` satisfies
   \[
   \alpha=\frac{\alpha_D}{1-q},\quad \beta=\frac{\beta_0}{1-q},\quad
   \kappa=q,\quad \delta^2=q\alpha\beta
   =\frac{\alpha_D\beta\kappa}{1-\kappa}
   =\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}
   =\beta(\alpha-\alpha_D)
   \]
   (and equalities also in the report bound and D-exact (0.1)); under `T≤τI` the scalar region is exactly `q<1−1/(ατ)` for `q>0` (plus the trivial diagonal boundary `q=0, τ=1/α`), with explicit `A`-interval. Thus scalar blocks are exact extremizers of both cross and fibre-excess bounds, and scalar endpoint data alone cannot yield tower decay without `q=κ→0` or `α−α_D→0`.
7. **Fixed-margin quantifier audit (`PROVED` audit / `PROVED-CONDITIONAL` closure).** With `C_A^0>1`, `m=C_A^0−α_j>0` fixed, `K₂` must be uniform in step `j`, torus `L_j`, coarse side `n_{j−1}`, and tower depth, and may depend on `m` (typically like `1/m`). Under `β_j≤1+K_1/n_{j−1}` and `δ_j²≤mK₂/n_{j−1}` one gets `C_{B,j}≤1+(K_1+K₂)/n_{j−1}` and `∏_{j≤k}C_{B,j}≤exp(2(K_1+K₂)/n_0)`. If `C_A^0=1` so the natural margin shrinks (`α_j≈n/(n+1)`), the canonical shape asks a stronger rate (`p≥2` vs summability `p>1`). Public `OPEN_PROBLEMS.md` #9 still omits fixed `C_A^0>1`/`m`; public #8 and `docs/GLOSSARY.md` still quote the refuted raw `R_coh≤C n'^2` target instead of the weighted target or the live `R_coh≤C n'^3+(X)` route. Recommended edits in §5.
8. **External cross-checks.** rStation #2 (AI-generated, unrefereed, no explicit licence; cite only) 4×4 circulant formulas independently checked (`120` random angle pairs: first-row conjugacy max error `1.56e-15`; trace-power eigenvalue check max error `4.37e-11`; exact charpoly identity `t(t−2)²(t−4−4c)` for five rational `c`); random SU(2) corner inequality samples pass with worst `|H|/rhs=0.716`; untwisted negative control fails (`1.022>1`). Threshold arithmetic `1/8=(3/2)(1/12)` verified. Yi Yu Zenodo 25530047 certificate style (cite only, no licence) adopted via exact `Fraction` arithmetic and two independent determinant/PD checkers; no external result is imported as a 4D YM input.

---

## 1. Setup and exact algebra

Let `H=H_c⊕H_v` be finite-dimensional, `T=[[A,C],[C*,D]]>0`, `S:=A−CD^{-1}C*>0`, `B_c≥0` on `H_c`. Following earlier working reports/earlier working reports/138:
```
α   = ‖(T⁻¹)_{vv}‖,          α_D = ‖D⁻¹‖,
β   = ‖B_c^{1/2} S⁻¹ B_c^{1/2}‖,
β_0 = ‖A^{-1/2} B_c A^{-1/2}‖,
κ   = ‖A^{-1/2} C D⁻¹ C* A^{-1/2}‖ < 1,
δ²  = ‖D⁻¹ C* S⁻¹ B_c^{1/2}‖²
    = ‖B_c^{1/2} S⁻¹ C D⁻² C* S⁻¹ B_c^{1/2}‖.
```
Set `Q:=S^{-1/2} C D^{-1}`. Exact facts (`PROVED`; report, report, report; rechecked in `checks.py` §A):
\[
Q^*Q=D^{-1}C^*S^{-1}CD^{-1}=(T^{-1})_{vv}-D^{-1},\qquad
(T^{-1})_{vv}=D^{-1}+Q^*Q,
\]
\[
\delta^2=\bigl\|B_c^{1/2}S^{-1/2}(QQ^*)S^{-1/2}B_c^{1/2}\bigr\|
\le \|B_c^{1/2}S^{-1/2}\|^2\|QQ^*\|
=\beta\,\|Q^*Q\|.
\tag{1.1}
\]
Also `D^{-1}≥λ_min(D^{-1})I=‖D‖^{-1}I`, and `(T^{-1})_{vv}≤αI`, hence
`Q^*Q=(T^{-1})_{vv}−D^{-1}≤(α−‖D‖^{-1})I`, which proves (0.1):
\[
\delta^2\le \beta\bigl(\alpha-\|D\|^{-1}\bigr).
\tag{1.2}
\]
For any `a` with `T≤aI`, `‖D‖≤‖T‖≤a`, so `‖D‖^{-1}≥a^{-1}` and
`β(α−‖D‖^{-1})≤β(α−a^{-1})`, recovering report as a corollary and showing strict improvement when `‖D‖<a` and `β(α−a^{-1})` is active.

**Cross/leakage branch.** Put `P:=D^{-1/2}C^*A^{-1/2}` (so `P^*P=K:=A^{-1/2}CD^{-1}C^*A^{-1/2}`, `‖K‖=κ`, `S=A^{1/2}(I−K)A^{1/2}`). Then
\[
Q^*Q=D^{-1/2}\,P(I-P^*P)^{-1}P^*\,D^{-1/2}
\]
and `P(I−P^*P)^{-1}P^*=(I−PP^*)^{-1}PP^*` has norm `κ/(1−κ)`. Thus `‖Q^*Q‖≤α_Dκ/(1−κ)` and `δ²≤α_Dβκ/(1−κ)`, reproving report's sharp cross bound. Combining with (1.2) proves (0.2).

**Fibre-excess vs cross-leakage comparison.** Both branches are sharp separately:
- Every scalar block has `Q^*Q` scalar and `D^{-1}=‖D‖^{-1}`, so (1.2) is exact; also `β=β_0/(1−κ)` gives exact equality in the cross branch.
- The normalized report pair `T=[[3/10,1/5],[1/5,4/5]]`, `B_c=1/4` has `α=3/2`, `β=1`, `δ²=1/4`, `‖D‖=4/5`: (1.2) gives `1·(3/2−5/4)=1/4` (tight), while report with `a=1` gives `1·(3/2−1)=1/2` (factor 2 slack), and the cross branch gives `(5/4)(1)(1/6)/(5/6)=1/4` (tight).
- The 4×4 strict-gap block below has `α≈1.64094`, `‖D‖≈0.81328`, `β≈1.51426`, `δ²≈0.19746`, `α_D≈1.63473`, `κ≈0.09525`: conservative rational interval bounds give D-exact branch `≈0.623 > δ²` and cross branch `≈0.260 > δ²`, so both are strictly slack and the min is the cross branch; neither branch dominates universally.
- Random exact rational blocks (17 blocks, shapes `1+1, 2+1, 2+2, 3+2`; `checks.py` §A3) satisfy (0.1), (0.2), report and the Gram resolution bound with no violations; `‖D‖<‖T‖` in 16/17 (strict floor improvement available).

---

## 2. 4×4 strict-gap certificate: repair and compact independent proof

**Data** (report (2.1), exact rationals):
\[
T_{4}=\begin{pmatrix}
23/40&3/20&1/10&-3/40\\
3/20&27/40&-1/8&3/40\\
1/10&-1/8&29/40&-1/10\\
-3/40&3/40&-1/10&7/10
\end{pmatrix},\qquad
B_c=\begin{pmatrix}3/5&0\\0&7/10\end{pmatrix},
\]
`A=T[1:2,1:2]`, `C=T[1:2,3:4]`, `D=T[3:4,3:4]`. Exact `Fraction` checks (`checks.py` §B) certify `T₄>0`, `I−T₄>0`, `B_c>0`, `S₀>0`, `S_a>0` at `a=1/2`, and `2S_a−B_c>0`, so `C_B^min(2)<2` (two independent determinant/PD checkers, Gaussian elimination and recursive Laplace expansion).

**Exact rational lower certificate for the true Gram bound**:
\[
R_\perp=(T^{-1})_{vv}=(D-C^*A^{-1}C)^{-1}=\frac1{421219}
\begin{pmatrix}632880&60360\\60360&628720\end{pmatrix}.
\]
The Rayleigh vector `v=(1,1)` gives `α≥α_lo=v^*R_\perp v/v^*v=691160/421219≈1.6408566565`. With `x=(1,−1)` and `S_0=A−CD^{-1}C^*`:
\[
\beta\ge\beta_{\rm lo}:=\frac{x^*B_cx}{x^*S_0x}=\frac{5174}{3421}\approx1.5124232681,
\]
\[
\delta^2=\max_{x\ne0}\frac{x^*(CD^{-2}C^*)x}{x^*(S_0B_c^{-1}S_0)x}
\ge\delta^2_{\rm lo}:=\frac{x^*(CD^{-2}C^*)x}{x^*(S_0B_c^{-1}S_0)x}
=\frac{17046720}{86507947}\approx0.1970538036.
\]
Since `f(α,β,δ²)=β+δ²/(2−α)` is strictly increasing in `α,β,δ²` on `α<2`, exact monotonicity gives
\[
\beta+\frac{\delta^2}{2-\alpha}\ \ge\
\frac{5174}{3421}+\frac{17046720/86507947}{2-691160/421219}
=\frac{15379166139719594}{7461628172439331}\approx2.061100578>2.
\tag{2.1}
\]
Combined with `2S_a−B_c>0 ⇔ C_B^min(2)<2`, this is a short hand-verifiable rigorous proof of the strict gap.

**True values and erratum.** Exact rational bisection on `tI−A` / `tS−B` (`checks.py` §A2/B) gives
`α∈[1.64094171362274,1.64094171362276]`, `β∈[1.51425545001971,1.51425545001972]`, `δ²∈[0.197464392095618,0.197464392095626]`, `C_B^min(2)∈[1.83554604394358,1.83554604394359]`, and true Gram `β+δ²/(2−α)=2.064206250730..734` (matching report's exact intervals to all quoted digits). report's displayed lower bound `412794956616986/199636223159659≈2.067735755` is **larger** than the true value `2.064206251`, hence cannot be a lower bound; the defect is direction: `α≤α_max` gives `1/(2−α)≤1/(2−α_max)`, opposite to what a lower bound on `f` requires. Its premises `α≤693240/421219≈1.645795`, `β≥5174/3421`, `δ²≥453682205760/2306530797493` are true; only the inference is invalid. The strict-gap conclusion survives via (2.1) and the exact PD check. `ERRATUM` for report/H2_CROSS_BOUND §2; repair already reflected in public `research/H2_CROSS_CERTIFICATES.md`, independently reconfirmed here.

---

## 3. Scalar extremal classification and fixed-margin sandwich

### 3.1 Scalar blocks (`PROVED`)

For `dim H_c=dim H_v=1`, write `T=[[A,C],[C,D]]>0`, `B_c=B>0`, `Δ=AD−C²>0`, `q=C²/(AD)∈[0,1)`. Exact algebra gives
\[
\alpha=\frac{A}{\Delta}=\frac{1}{D(1-q)}=\frac{\alpha_D}{1-q},\qquad
\beta=\frac{BD}{\Delta}=\frac{B}{A(1-q)}=\frac{\beta_0}{1-q},
\]
\[
\kappa=q,\qquad
\delta^2=\frac{BC^2}{\Delta^2}=q\alpha\beta
=\frac{\alpha_D\beta\kappa}{1-\kappa}
=\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}
=\beta(\alpha-\alpha_D)
=\beta\bigl(\alpha-\|D\|^{-1}\bigr).
\]
Thus **every scalar block saturates** (0.1), the report bound, the earlier working reports bound, and the report bound; the scalar class realizes the worst case of all these inequalities. Under `T≤τI`, a scalar block with given `(α,q)` has `D=1/[α(1−q)]` and exists iff (`q>0`) `q<1−1/(ατ)`; then any
`0<A≤A_max:=τ(τ−D)/[τ−D(1−q)]` works (and `C=√(qAD)`), with `0<B=βA(1−q)≤b` if a `B_c` bound `b` is imposed. For `q=0`, `C=0`, `D=1/α≤τ` (boundary `D=τ` allowed). For fixed `α,β>0`, `δ²=αβq` increases in `q` up to `q_max=1−1/(ατ)`, giving the sharp scalar ceiling `δ²≤αβ(1−1/(ατ))=β(α−τ^{-1})`. This explains why scalar endpoint data (fixed `α,β,q>0` independent of `n`) cannot give `δ²=O(m/n)`: the target fails for all `n>mK₂/δ²`, and `K₂*(n)=nδ²/m` grows linearly. `COUNTEREXAMPLE` to abstract scalar/endpoint routes, not to actual Wilson.

### 3.2 Fixed-margin resolvent sandwich (`PROVED`)

For `C_A>α`, `a=1/C_A<1/α`, report's resolvent identity gives
\[
S_a^{-1}=S_0^{-1}+a\,S_0^{-1}CD^{-1}(I-aR_\perp)^{-1}D^{-1}C^*S_0^{-1},\qquad R_\perp=(T^{-1})_{vv},
\tag{3.1}
\]
with `0≤aR_\perp≤(α/C_A)I<I` and `(I−aR_\perp)^{-1}≤(1−α/C_A)^{-1}I`. Weighting by `B_c^{1/2}` yields the upper bound in (0.3):
`C_B^min(C_A)≤β+[a/(1−aα)]δ²=β+δ²/(C_A−α)`. Because `(I−aR_\perp)^{-1}≥I` and both summands in (3.1) are positive semidefinite, weighting gives
`C_B^min(C_A)≥max{β,aδ²}=max{β,δ²/C_A}`, proving the lower bound. Equality in the upper bound occurs whenever `dim H_v=1` (in particular every scalar block) or `R_\perp=αI` on the extremal fibre vector; in the report pair at `C_A=2`, `β=1`, `δ²=1/4`, `C_A−α=1/2`: `C_B^min(2)=3/2` equals `β+δ²/m` with `m=1/2`, while the lower bound is `max{1,1/8}=1`. The sandwich quantifies that the upper resolvent bound can be strictly loose (`1` vs `3/2`) even when the exact threshold is known only from below; it does not prove the target.

### 3.3 Optimality of the Gram upper bound at fixed margin (`PROVED`)

For any fixed `C_A^0>1`, `m∈(0,C_A^0−1)`, set `α=C_A^0−m>1`. For any `β>0` and any `0<δ²<αβ(1−1/α)` (equivalently `q=δ²/(αβ)<1−1/α`), §3.1 constructs a scalar block with `T≤I` and these `(α,β,δ²)`; for it
\[
C_B^{\min}(C_A^0)=\beta+\frac{\delta^2}{C_A^0-\alpha}=\beta+\frac{\delta^2}{m}
\]
exactly, and `δ²≤mK₂/n` fails for all `n>mK₂/δ²` (e.g. report at `C_A^0=2`, `m=1/2`, `δ²=1/4`, `K₂=1` fails for every `n≥3`). Hence no universal improving of the `β+δ²/m` Gram bound using only fixed-margin endpoint data is possible in abstract blocks.

---

## 4. Fixed-margin target: conditional closure, new route, quantifier audit

### 4.1 Correct statement (`PROVED` quantifier audit)

Let `n_j=2^j n_0`, `n'=2n`, `j=1..k`, fixed aspect `L_j/n_j=L_0/n_0`. The target is:

> **(T*)** There exist fixed constants `C_A^0>1`, `m>0`, and `K₂<∞` (independent of `j,L_j,n_{j−1},k`; allowed to depend on `C_A^0,m`) such that at every step
> `α_j≤C_A^0−m` and `δ_j²≤mK₂/n_{j−1}`.

`PROVED-CONDITIONAL` closure (earlier working reports): if also `β_j≤1+K₁/n_{j−1}` uniformly, then at every step
\[
C_{B,j}^{\min}(C_A^0)\le \beta_j+\frac{\delta_j^2}{C_A^0-\alpha_j}
\le 1+\frac{K_1+K_2}{n_{j-1}},\qquad
\prod_{j=1}^k C_{B,j}^{\min}\le \prod_{j=1}^k\Bigl(1+\frac{K_1+K_2}{n_{j-1}}\Bigr)
\le \exp\!\Bigl(\frac{2(K_1+K_2)}{n_0}\Bigr)<\infty.
\tag{4.1}
\]
Here `1/(C_A^0−α_j)≤1/m` because of the uniform margin, and `K₂` may grow like `1/m`; if `m` is fixed this dependence is harmless and (0.3)/(2.1) cannot remove it in abstract blocks. Conversely, if `C_A^0=1`, the natural margin `m_j=C_A^0−α_j` shrinks; with `m_j≥cN_j^{-θ}`, `δ_j²≤CN_j^{-p}` (report threshold lemma), summability holds iff `p>θ` and the canonical shape `δ²≤m_jK₂/N_j` iff `p≥θ+1`. At `θ=0` (fixed margin) any `p>0` is summable and `p≥1` gives the canonical shape; at `C_A^0=1` (`θ=1`) summability needs `p>1` while the canonical shape needs `p≥2`, leaving a nonempty `1<p<2` window where summability holds but pointwise `δ²≤m_jK₂/N_j` fails. The factor `m` is a normalization only when `m>0` is fixed (`δ²≤mK₂/n ⇔ δ²≤(mK₂)/n`); it is not equivalent to summability without fixed margin.

### 4.2 New fibre-excess route and known leakage route (`PROVED-CONDITIONAL`)

- **New D-exact fibre-excess route.** If for every step `β_j≤B<∞` and `α_j−‖D_j‖^{-1}≤mK'_2/n_{j−1}` (with fixed `m>0`; note this assumes `α_j` above the exact floor `‖D_j‖^{-1}`), then (0.1) gives `δ_j²≤m(BK'_2)/n_{j−1}`, so **(T*)** holds with `K₂=BK'_2`. Replacing `‖D_j‖−1` by an upper bound `a_j^{-1}` (from `T_j≤a_jI`) gives report's route and is weaker whenever `‖D_j‖<a_j`.
- **Leakage/cross route.** If `α_{D,j}≤a_0`, `β_j≤b_1`, `κ_j≤κ_0<1`, and `κ_j≤K_0/n_{j−1}`, then (0.2) gives `δ_j²≤a_0b_1K_0/[(1−κ_0)n_{j−1}]=mK₂/n_{j−1}` with `K₂=a_0b_1K_0/[m(1−κ_0)]`. Equivalently, the live coherence template `(X)` with contraction `ρ≤ρ_0<1` and `R_coh≤C n'^3` gives `κ_j≤α_{D,j}Cρ_0^2/[2(1−ρ_0^2)n_{j−1}]` (report §1.3/§6), hence `K₂` after multiplying by `b_1/[m(1−κ_0)]`; for `R_coh≤Cn'^2` one gets the stronger `κ=O(n'^{-2})`. All hypotheses for actual SU(2) Wilson and non-Wilson intermediate laws remain `OPEN`; the top strong-coupling Wilson statement is only a trial lower bound (`PROOF SKETCH WITH GAPS`; report §1.4).

### 4.3 Public-document audit and recommended edits (`PROVED` audit)

| Public file/line | Current text | Issue | Recommended edit |
|---|---|---|---|
| `OPEN_PROBLEMS.md` #9 (`L42-43`) | "Prove `δ_j² = O(m / n_{j-1})` for the actual block tower." | `m` undefined; no fixed `C_A^0>1`, no uniformity statement; could be misread as shrinking-margin `C_A^0=1` claim. | State: "For fixed `C_A^0>1`, fixed `m>0`, and `K₂` uniform in `j,L_j,n_{j−1},k`, prove `α_j≤C_A^0−m` and `δ_j²≤mK₂/n_{j−1}` for the actual tower (equivalently the all-`f` leakage bound `κ_j≤K_1/n_{j−1}` with bounded `α_D,β`). `K₂` may depend on `m` like `1/m`; at `C_A^0=1` the canonical shape needs rate `p≥2` while summability only needs `p>1`." |
| `OPEN_PROBLEMS.md` #8 (`L39-41`) | "`R_coh ≤ C n'^2` (codimension-2 patch cancellation)" | Raw `n'^2` target is refuted in product-Gaussian (`(2/3)n'^3`) and Wilson `V_2` (`n'^3−½n'^2+…`); only weighted/`n'^3` routes survive known channels. | Replace by "all-`f` weighted coherence `C_wc≤K` (equivalently dressed `n'^2‖D^{-1/2}ZA^{-1/2}‖²≤K` plus uniform fibre gap), or the weaker live sufficient target `R_coh≤C n'^3` together with `(X)` contraction `ρ<1`, which yields `κ=O(1/n)` and hence fixed-margin `(T*)`." Reference report/145, `DRESSED_WEIGHTED_COHERENCE`, `M2_COHERENCE`. |
| `docs/GLOSSARY.md` (`L65-68`) | "diagonal coherence `R_coh <= C n'^2`" | Same stale target. | Update to weighted coherence or `n'^3+(X)` with fixed-margin caveat. |
| `research/BLOCK_POINCARE_TRANSPORT.md` (`L193`) | "`δ²=O(1/n)` with `α≤C_A^0−m`" | Already correct fixed margin; keep. | No change; pointer to (T*) optional. |
| `research/H2_CROSS_CERTIFICATES.md` §4 | repaired 4×4 certificate | Already correct; add compact vector certificate (2.1) optional. | Optional pointer to this report. |

No edits made to any public file; submitted only via `the release process/submit_public.py`.

---

## 5. External cross-checks and credit

- **rStation #2** (AI-generated/UNREFEREED, no explicit licence found on pages; cite URL only, no copying): `<https://rstation.ai/problems/yang_mills/papers>` paper 2 "A sharp Bakry-Émery threshold for lattice Yang-Mills: a corner inequality, the 4D SU(2) lattice mass gap for β_Wilson < 1/8, and explicit purity certificates" (01 Dec 2026, v1; archived text `the working archive`). We independently checked the algebraic core used in its corner inequality: (i) exact charpoly of `2I+A_{C4}+cJ` equals `t(t−2)^2(t−4−4c)` for rational `c∈{−1,−1/2,0,3/4,1}`; (ii) for random `(φ_a,φ_b)` (120 pairs, plus 8 special), the hermitian off-diagonal 4×4 matrix `D` is conjugated by `P=diag(1,κ,κ²,κ³)`, `κ=e^{−iτ}`, to the Hermitian circulant with first row `(4+2ρcos2τ, m, 2ρ, m̄)`, `m=2(e^{−iτ}+ρe^{iτ})`, `τ=(φ_b−φ_a)/4`, `ρ=cos((φ_a+φ_b)/2)`, max error `1.56e-15`; (iii) the four displayed eigenvalues match traces of powers `k=1..4` to `4.37e-11` (no numpy used in `checks.py`; a separate run with numpy if present would compare eigenvalues directly); (iv) `40` random SU(2) corner-inequality samples have worst `|H|/rhs=0.716≤1`, while the untwisted negative control (`σ₄=Y₄+Y₁` instead of `Y₄+VY₁V^{-1}`) fails on a random sample with ratio `1.022>1`, confirming the holonomy term is essential; (v) threshold arithmetic: raw SZZ `1/(16(d−1))=1/48` and rStation `1/(8d)=1/32` become `1/12` and `1/8` at `d=4` under the SU(2) Wilson normalization quoted by rStation (`β_W=4β` factor), ratio `3/2`. Scope: these are checks of external finite-dimensional claims only; rStation is unrefereed and not a 4D weak-coupling/H2 input (per report REPORT §0/§4.2, §5.1).
- **Yi Yu, Zenodo 25530047** (created 2026-12-22T19:17:53Z; no licence listed -> cite only, no code or files copied): certified fixed-spacing 4D SU(3) plaquette bounds at `β=6` via exact rational certificates and two checkers; no continuum/gap claim. We follow its certificate+independent-checker style using only Python stdlib `fractions.Fraction`, with two independent exact determinant/PD checkers (Gaussian elimination and Laplace expansion); no external data reused.
- **Internal inputs** credited and used as data: report REPORT/HANDOFF (external survey, 97 checks), report (sharpened cross bound, path/cube channel matching), report (fibre-excess/defect-excess), report (scalar parameterization/feasibility), report (exact intervals/repaired 4×4 certificate), report (quantifier/consumer/circularity audit), report (tower scale-threshold dichotomy), report/144 (red-team/referee), report (synthesis). All labels retained as in those sources; actual-Wilson claims remain `OPEN`.
- **Credit/context only** per README/report: Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification protocol, no gap); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, no gap); Alpoge-Sussman repo (no licence, cite only); other external results listed in report REPORT; none used as 4D YM proof input.

---

## 6. Reproducible checks, files, and public submission

All in `the working archive`; pure Python 3 stdlib:
- `REPORT.md` - this report.
- `checks.py` → `checks.log` - `python3 checks.py`: **82 PASS / 0 FAIL** (exact `Fraction` arithmetic in §§A-E; §F numerical complex sanity for rStation formulas/random SU(2) corners, clearly labelled `NUMERICAL`). Sections: A exact identities/new bound/report and 4×4 interval checks + random rational blocks; B repaired 4×4 certificate (simple vector lower bound `2.061100578>2`, two checkers, strict gap, erratum witness); C scalar identities/feasibility/extremizers; D fixed-margin sandwich and quantifier checks; E ordering witness and rStation exact charpoly/threshold checks; F circulant conjugacy/eigenvalue trace checks, corner inequality random samples, untwisted negative control.
- `mathlib.py` - exact rational matrix algebra, exact PD test (Sylvester via Gaussian determinant), exact eigenvalue/generalized eigenvalue rational bisection (no floating point enters positivity/eigenvalue brackets).
- `certificate_check.py` - compact public-safe standalone exact checker for the repaired 4×4 certificate and report sharpening witness (stdlib only; submitted with the report).
- `rstation_check.py`, `cert4x4_explore.py`, `extract*.py`, `dump_links.py` - exploratory local scripts (not needed for reproduction; `cert4x4_explore.py` prints interval brackets and test-vector search; `rstation_check.py` standalone circulant check).
- Public submission: attempted via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/FIXED_MARGIN_CROSS_DELTA.md --extra the working archive:research/report.py --results-note "..."` (private inbox submission; integrator review/push pending; no direct the public repository edit).

---

## 7. OPEN items / blockers

1. **Actual 4D SU(2) Wilson target (T*) remains `OPEN`:** prove for actual tower steps `α_j≤C_A^0−m` (fixed margin), `β_j≤1+K_1/n`, and either `κ_j≤K_0/n` (with bounded `α_D,β,κ<1`) or `α_j−‖D_j‖^{-1}≤mK'_2/n` (with `β` bounded), uniformly in volume, step, coupling/tuning, and for all non-Wilson intermediate laws. Our bounds reduce the target to these Wilson-specific all-`f` leakage/fibre-excess inputs; they do not supply them.
2. **All-`f` top strong-coupling upper bound** matching the report trial `δ_trial²=(7/256)β_W²/n⁴+(1/256)β_W⁴/n²+…` remains `PROOF SKETCH WITH GAPS`; weak coupling, tuned `β_k→∞`, and intermediate non-Wilson laws remain `OPEN`.
3. **D-exact floor route** requires lower bounds on `‖D‖`/upper bounds on fibre Poincaré constant along the tower; current v7 gives only scale-independent `α≤1+O(β_W)` (not `O(1/n)` above floor) and no uniform fibre margin along the tuned tower.
4. **Public edits** in §4.3 require integrator action (we did not edit shared/public files); if the integrator accepts this report, consider applying #8/#9/GLOSSARY corrections and adding (0.1)/(0.2)/(0.3) + compact 4×4 certificate to the public record.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
