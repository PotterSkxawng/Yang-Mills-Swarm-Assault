# report - E1 Exploit-Recent, Opening 19: R8 fixed-margin cross/leakage and interpolation delta

**Slot:** report (E1 Exploit-Recent, Opening 19 / R8) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`, `ERRATUM`. Every `PROVED` statement below is either exact finite-dimensional operator algebra or exact rational arithmetic replayed in `check_all.py` / `verify_4x4.py`; no claim is made about actual 4D SU(2) Wilson measures.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson target remains `OPEN`.** No unconditional all-`f` bound `δ_j² ≤ mK_2/n_{j-1}` for the actual block-averaged Wilson tower at weak coupling (or for the non-Wilson intermediate laws `mu^{(j)}`) is proved or refuted here. The exact/conditional/obstruction theory is sharpened and certified below. (`OPEN`)
2. **New exact block inequality (`PROVED`).** For `T=[[A,C],[C*,D]]≻0` with `S=A-CD^{-1}C*≻0`, `κ=‖A^{-1/2}CD^{-1}C*A^{-1/2}‖<1`:
   \[
   (T^{-1})_{vv}=D^{-1}+D^{-1}C^*S^{-1}CD^{-1},\qquad \delta^2\le\beta(\alpha-1/a)\ (0<T\le aI),
   \]
   \[
   \boxed{\ \alpha\ \le\ \frac{\alpha_D}{1-\kappa}\ }
   \quad\Longleftrightarrow\quad
   \alpha(1-\kappa)\le\alpha_D\le\alpha .
   \tag{0.1}
   \]
   Consequences: `α_D ≥ max(1/a, α(1−κ))`, `β0 ≥ β(1−κ)`, `0≤α−α_D≤κα`, `0≤β−β0≤κβ`, and the sharp lower bounds on leakage
   \[
   \kappa\ \ge\ \max\!\Big(1-\frac{\alpha_D}{\alpha},\ 1-\frac{\beta_0}{\beta}\Big).
   \tag{0.2}
   \]
   Equality in (0.1) holds for scalar/rank-one blocks and the RP Gaussian constant sector; strict inequality is attained by an explicit rational 4×4 block (`α(1−κ)=4/3<4=α_D`). Proved in §2; verified on 52 seeded numerical random blocks (`NUMERICAL`, 0 violations) and exact rational examples (`PROVED`).
3. **Sharpened cross/leakage bound lattice (`PROVED`), with exact separating block.** Let
   `B_137 = α_D β κ/(1−κ)`, `B_33 = α_D β0 κ/(1−κ)²`, `B_29 = α β κ/(1−κ)`, `B_fib = β(α−1/a)`.
   report's bound dominates both older bounds globally:
   \[
   \delta^2\le B_{137}\le \min(B_{33},B_{29}),
   \qquad
   \delta^2\le\min\!\big(B_{\rm fib},B_{137}\big).
   \tag{0.3}
   \]
   Both branches of the min are needed: on scalar blocks `B_fib ≥ B_137 = δ²` (with equality iff `D=aI`), while the explicit 4×4 rational block of §3 (`0<T≤I`, `T_c≤T`) has
   `α=20/3, α_D=4, β=1, β0=1/5, κ=4/5, δ²=16/3`,
   \[
   \delta^2=\frac{16}{3}<\frac{17}{3}=B_{\rm fib}<16=B_{137}=B_{33}<\frac{80}{3}=B_{29}.
   \]
   The same block is a `COUNTEREXAMPLE` to the tempting scalar-identity bound `δ²≤β(α−α_D)`: here `β(α−α_D)=8/3<16/3=δ²`, showing the floor `1/a` cannot be replaced by `α_D` in general.
4. **Repaired exact 4×4 strict-gap certificate (`PROVED`, exact rational).** For the report 4×4 pair, `α,β,δ²,C_B^{min}(2)` are exact quadratic surds with rational characteristic polynomials; certified:
   \[
   \alpha\in[1.640941713622,1.640941713624],\quad
   \beta\in[1.514255450018,1.514255450020],\quad
   \delta^2\in[0.197464392095,0.197464392096],
   \]
   \[
   C_B^{\min}(2)\in[1.835546043943,1.835546043945]<2,\qquad
   \beta+\frac{\delta^2}{2-\alpha}\in[2.064206250731,2.064206250732].
   \]
   A tiny exact rational lower certificate is
   \[
   \alpha\ge\frac{2051}{1250},\qquad \beta\ge\frac{6057}{4000},\qquad \delta^2\ge\frac{9873}{50000},
   \qquad
   \beta+\frac{\delta^2}{2-\alpha}\ge\frac{3706893}{1796000}=2.063971603563\ldots>2,
   \]
   with exact rational witnesses `v=(1,1)`, `w=(13,−12)`, `z=(−15,17)`. The old report displayed value `412794956616986/199636223159659 = 2.067735754983…` is above the true upper bound (invalid direction), while the strict-gap conclusion survives and the report repaired bound `973010003330674/472311916536031 = 2.060100474…>2` is valid. Two independent exact-Fraction checkers (`verify_4x4.py`) pass and reject 12/12 corruption mutations.
5. **Scalar extremal classification and sharp supremum (`PROVED` algebra).** For scalar blocks `T=[[A,C],[C,D]]≻0`, `T_c=diag(B,0)`, `q=C²/(AD)`, exact identities are
   `α=1/[D(1−q)], α_D=1/D, β=B/[A(1−q)], β0=B/A, κ=q, δ²=qαβ=α(β−β0)=β(α−α_D)=α_Dβ0κ/(1−κ)²`.
   Feasibility of `0<T≤aI`, `0≤B≤1` at given `α,β>0,q∈[0,1)` holds iff `q<1−1/(αa)`. Hence for fixed `α>1/a`, `β>0`,
   \[
   \sup\{\delta^2\}=\beta\Big(\alpha-\frac1a\Big),
   \]
   approached (not attained for `α>1/a`) as `q↑1−1/(αa)`, `A↓0`, `D→a`; the fibre-excess bound is dimension-free sharp. All earlier working reports identities are exact on scalar blocks, and the phase thresholds `p>θ` (summability) vs `p≥θ+1` (canonical shape) are rechecked.
6. **Fixed-`C_A^0` quantifier audit and improved conditional consumer (`PROVED` algebra / `PROVED-CONDITIONAL` theorem).** With fixed `C_A^0>1`, an `α`-margin `α_j≤C_A^0−m` for a fixed `m>0`, `β_j≤1+K_1/n_{j-1}`, and `κ_j≤K_0/n_{j-1}≤κ_0<1` at every tower step (including intermediate laws), one has
   \[
   \delta_j^2\le\frac{mK_2}{n_{j-1}},\qquad
   K_2=\frac{C_A^0(1+K_1/n_0)K_0}{m(1-\kappa_0)},
   \tag{0.4}
   \]
   without separate `α_D,β0` hypotheses (since `α_D≤α≤C_A^0`), and `C_{B,j}≤1+(K_1+K_2)/n_{j-1}`, `∏ C_{B,i}≤exp(2(K_1+K_2)/n_0)`. The factor `m` in `δ²≤mK2/n` with fixed `m>0` and `K2=K2(m)` is bookkeeping: for fixed `m` it is equivalent to `sup_j n_{j-1}δ_j²<∞` (`K2=Cδ/m`); `C_A^0>1` can always be enlarged to make a fixed margin from a uniform `α` bound, whereas the special choice `C_A^0=1` with `α_j→1` forces the stronger `O(1/n²)` shape. Families II/III/IV of report (missing `β0`, `B_c≥c0A`, `α_D` hypotheses in the standalone equivalence) are verified exactly.
7. **Interpolation delta rechecked (`PROVED` exact).** On the scalar `T_x` family, `α=β=1`, `α_D=β0=κ=δ²=x`, `C_B^{min}(2)=1+x` can approach `2` while the fractional Stein constant is `C_θ=½[(1−s)^θ+(1+s)^θ]≤1=β^θ` (`x=s²`), with `C_{1/2}²=(1+√(1−x))/2` (`9/10` at `x=9/25`, `4/5` at `x=16/25`). No endpoint/fractional/inhomogeneous-Stein data can replace the cross/leakage input.
8. **No breakthrough claim is made.** The remaining gap for Opening 19 is an actual Wilson-specific all-`f` estimate on `κ_j`/`δ_j²` (or an unconditionally proved equivalent route) uniformly along the tower and intermediate laws; all such inputs are `OPEN`.

---

## 1. Exact setup and notation (`QUOTE`/pinned from report, report, report, report/138/141/145)

At one block step, in coarse-first ordering `H^c⊕H^v`, let `T=T* = [[A,C],[C*,D]]≻0`, `S:=A−CD^{-1}C*≻0`, `B_c:=T_c|_{H^c}≥0` (so `T_c=U T_c U*`), and
\[
\alpha=\|(T^{-1})_{vv}\|,\quad \alpha_D=\|D^{-1}\|,\quad
\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,\quad \beta_0=\|A^{-1/2}B_cA^{-1/2}\|,
\]
\[
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1,\qquad
\delta^2=\|PT^{-1}T_c^{1/2}\|^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2 .
\]
Standard identities: `(T^{-1})_{vv}=D^{-1}+Q^*Q` with `Q:=S^{-1/2}CD^{-1}`; `Q^*=D^{-1}C^*S^{-1/2}`; `δ²=‖Q^* S^{-1/2}B_c^{1/2}‖²`; `(T^{-1})_{cc}=S^{-1}`; `D^{-1}≤α_D I`; and for the actual cube form `0<T≤aI` with `a=(L/n)^d`, not `T≤I` when `a>1` (`QUOTE` report audit note; repeated in §6).

All statements below are measure-agnostic finite-dimensional Hilbert-space algebra (`PROVED`), except where a claim is explicitly a counterexample or labeled conditional. Actual-Wilson applicability is always conditional on the listed measure-side estimates.

---

## 2. Inequality lattice for `α,α_D,β,β0,κ,δ²` (`PROVED`)

### 2.1 Lemma 1: the fibre constant is bounded by `α_D/(1−κ)` (`PROVED`, new)

Assume `A,D,S≻0`, `κ<1`. Since `S=A^{1/2}(I-H)A^{1/2}` with `H:=A^{-1/2}CD^{-1}C^*A^{-1/2}⪰0` and `‖H‖=κ`, we have `S⪰(1−κ)A`, hence `S^{-1}⪯(1−κ)^{-1}A^{-1}`. Therefore
\[
Q^*Q=D^{-1}C^*S^{-1}CD^{-1}
\preceq \frac{1}{1-\kappa}D^{-1}C^*A^{-1}CD^{-1}.
\]
Put `K:=D^{-1/2}C^*A^{-1/2}`. Then `‖K‖²=κ` and `KK^*=D^{-1/2}C^*A^{-1}CD^{-1/2}⪯κI`. Conjugating by `D^{-1/2}` gives `D^{-1}C^*A^{-1}CD^{-1}⪯κD^{-1}`, so
\[
Q^*Q\preceq \frac{\kappa}{1-\kappa}D^{-1},\qquad
(T^{-1})_{vv}=D^{-1}+Q^*Q\preceq \Big(1+\frac{\kappa}{1-\kappa}\Big)D^{-1}=\frac{D^{-1}}{1-\kappa}\preceq\frac{\alpha_D}{1-\kappa}I .
\]
Taking norms: `α≤α_D/(1−κ)`, equivalently `α(1−κ)≤α_D`. Since `α_D≤α` is standard (`(T^{-1})_{vv}⪰D^{-1}`), (0.1) follows. ∎

**Remarks and sharpness.** (i) `β≤β0/(1−κ)` (earlier working reports) similarly rearranges to `β0≥β(1−κ)`, and `β0≤β`; hence `0≤α−α_D≤ακ`, `0≤β−β0≤βκ` and `κ≥max(1−α_D/α, 1−β0/β)` (`PROVED`). (ii) Equality in every step holds for every scalar/rank-one block (`§5` identities give `α_D=α(1−κ)`), for the RP Gaussian constant sector (`α=47/2, α_D=1472/77, κ=675/3619`: `α(1−κ)=1472/77=α_D`), and for any block whose top `D^{-1}` eigenvector saturates both Loewner inequalities. (iii) Strict inequality is attained by the rational 4×4 block of §3: `α(1−κ)=(20/3)(1/5)=4/3<4=α_D`. (iv) The lemma is consistent with all random-block random trials of report/138/143/144; `check_all.py §F` rechecks it on 52 seeded blocks (`max α(1−κ)/α_D = 1.000000000000`, 0 violations, `NUMERICAL`).

**Consequence for the `L²`-normalization remark.** If `T≤aI`, then `D^{-1}≥a^{-1}I`, hence `α_D≥a^{-1}` and (0.1) gives `α≤α_D/(1−κ)` with the floor `α_D≥max(a^{-1},α(1−κ))`. In particular statements using `α≥1` are valid only when `a=1`; for the actual cube form at aspect `L/n>2`, `a=(L/n)^4>16` and only `α≥1/a` is universal (`QUOTE` report; verified scaling covariance in `check_all.py §E`).

### 2.2 Theorem 2: sharpened cross/leakage bounds and dominance (`PROVED`)

Assume `0<T≤aI` (some `a>0`) and `T_c=UT_cU*≥0`. Then:

1. **Fibre-excess bound (report, re-derived).** `α=‖D^{-1}+Q^*Q‖≥a^{-1}+‖Q‖²`, and `δ²=‖Q^*Z‖²≤‖Q‖²‖Z‖²=β‖Q‖²` with `Z=S^{-1/2}B_c^{1/2}`. Hence
   \[
   \delta^2\le \beta\|Q\|^2\le \beta\Big(\alpha-\frac1a\Big).
   \]
   Equality `α=a^{-1}+‖Q‖²` holds iff the top eigenvector of `Q^*Q` lies in `ker(D^{-1}−a^{-1}I)`; `δ²=β‖Q‖²` requires alignment of `Z` and `Q`. For scalar blocks the second inequality is exact iff `D=a` (then `T≤aI` forces `C=0` if `D=a` and `A>0`, so the nonzero-`δ` supremum is approached, not attained; §5).
2. **report bound.** `δ²≤B_{137}:=α_Dβκ/(1−κ)`. Proof is report Thm 1: `δ²=‖B_c^{1/2}S^{-1}CD^{-2}C^*S^{-1}B_c^{1/2}‖≤α_D‖B_c^{1/2}S^{-1}(A−S)S^{-1}B_c^{1/2}‖` and `A−S=CD^{-1}C^*⪯κA⪯κ(1−κ)^{-1}S`.
3. **Global dominance of `B_{137}` over old bounds.**
   - `B_{33}=α_Dβ0κ/(1−κ)²≥B_{137}` because `β0≥β(1−κ)` (equivalently `β≤β0/(1−κ)`).
   - `B_{29}=αβκ/(1−κ)≥B_{137}` because `α_D≤α`.
   Thus `δ²≤B_{137}≤min(B_{33},B_{29})`; the earlier working reports non-comparability (report BUG 1) is resolved in favor of `B_{137}`. Equality with `B_{33}` when `β=β0/(1−κ)`, with `B_{29}` when `α_D=α` (e.g. scalar/RP).
4. **Combined sharpened form.** `δ²≤β min(α−1/a, α_D κ/(1−κ))`. Both branches can be strictly smaller than the other: scalar boundary blocks have `B_{137}=δ²<B_fib` when `D<a`; the rational 4×4 block below has `B_fib<B_{137}`. Each branch is sharp in its regime (scalar class for `B_{137}`, scalar sup theorem for `B_fib`), so the min is not improvable from the listed invariants alone (`PROVED` algebra / `COUNTEREXAMPLE` to scalar-identity misuse).
5. **False proposed refinement killed (`COUNTEREXAMPLE`).** `δ²≤β(α−α_D)` is not a general inequality: in the §3 block `β(α−α_D)=8/3<16/3=δ²`; the scalar identity `δ²=β(α−α_D)` uses `D^{-1}` aligned with `Q^*Q`, not true in general.

### 2.3 Lemma 3: interpolation blindness rechecked (`PROVED`)

For the coarse-first scalar family `T_x=(1−x)^{-1}[[1,s],[s,1]]` (`s²=x∈(0,1)`), `B_c=1`:
`α=β=1`, `α_D=β0=κ=δ²=x`, `C_B^{min}(2)=1+x`, and (earlier working reports) the fractional Stein constant is `C_θ=½[(1−s)^θ+(1+s)^θ]`; at `θ=1/2`, `C_{1/2}²=(1+√(1−x))/2≤1`, with exact values `9/10` (`x=9/25`) and `4/5` (`x=16/25`). All identities and exact midpoint checks are replayed in `check_all.py §G`. Since `C_B^{min}(2)=1+x` can approach `2` while `β^θ=1` for every `θ∈(0,1]`, endpoint/fractional interpolation cannot imply `δ²=O(m/n)` without a separate cross/leakage bound (`PROVED` / `COUNTEREXAMPLE` to interpolation-only route; earlier working reports).

---

## 3. Exact rational 4×4 block separating the two sharp bounds (`PROVED` / `COUNTEREXAMPLE`)

Take the direct sum of two scalar channels (coarse indices `0,1`; vertical indices `2,3`):
- channel A: `A=1/2`, `C=0`, `D=1/4`, `B_c=1/27`;
- channel B: `A=5/27`, `C=1/3`, `D=3/4`, `B_c=1/27`.

Then
\[
T=\begin{pmatrix}
1/2&0&0&0\\
0&5/27&0&1/3\\
0&0&1/4&0\\
0&1/3&0&3/4
\end{pmatrix},\qquad
B_c=\begin{pmatrix}1/27&0\\0&1/27\end{pmatrix},\qquad
T_c=\begin{pmatrix}B_c&0\\0&0\end{pmatrix}.
\]
Exact check (`check_all.py §B`):
`T=T^*`, `T≻0`, `I−T≻0` (so `0<T≤I`), `0≤T_c≤T` (channel B saturates the rank-one Schur condition `(A−B)D−C²=0`), and
\[
\alpha=\max(4,20/3)=20/3,\quad \alpha_D=\max(4,4/3)=4,\quad
\beta=\max(2/27,1)=1,
\]
\[
\beta_0=\max(2/27,1/5)=1/5,\quad \kappa=\max(0,4/5)=4/5,\quad
\delta^2=\max(0,16/3)=16/3 .
\]
Channel formulas: channel B has `κ=4/5`, `α=1/[D(1−κ)]=1/([3/4][1/5])=20/3`, `δ²=βακ=1·(20/3)(4/5)=16/3`, `β0=B/A=(1/27)/(5/27)=1/5`, `α_D=1/D=4/3`; channel A has `κ=0`, `α=α_D=4`, `δ²=0`, `β=2/27`, `β0=2/27`. Maximizing each invariant over the two orthogonal channels gives the aggregate values quoted above. Consequently
\[
B_{137}=\frac{\alpha_D\beta\kappa}{1-\kappa}=\frac{4\cdot1\cdot(4/5)}{1/5}=16,\quad
B_{33}=\frac{4\cdot(1/5)\cdot(4/5)}{(1/5)^2}=16,\quad
B_{29}=\frac{(20/3)\cdot1\cdot(4/5)}{1/5}=\frac{80}{3},
\]
\[
B_{\rm fib}=\beta(\alpha-1)=\frac{17}{3},\qquad
\frac{16}{3}=\delta^2<\frac{17}{3}=B_{\rm fib}<16=B_{137}=B_{33}<\frac{80}{3}=B_{29},
\]
and `β(α−α_D)=8/3<16/3=δ²`, `α(1−κ)=4/3<4=α_D` (strict equality failure in Lemma 1). This is a `COUNTEREXAMPLE` to both `δ²≤β(α−α_D)` and any claim that report always beats the fibre-excess bound; `B_fib/B_{137}=17/48`. It is a finite-dimensional rational block satisfying the natural operator constraints, **not** a lattice Wilson measure and not a counterexample to actual SU(2) Wilson (`COUNTEREXAMPLE` scope).

---

## 4. Repaired exact 4×4 strict-gap certificate (`PROVED` exact rational)

### 4.1 Exact quadratic-surd values

Example `T,B_c` from report `(2.1)` / report §4 (`T` symmetric `4×4`, `B_c=diag(3/5,7/10)`, `C_A=2`, `a=1/2`). Exact `Fraction` algebra (`check_all.py §C`, `verify_4x4.py`) gives:

| quantity | exact characteristic polynomial `x²−tr x+det=0` | certified interval | decimal |
|---|---|---|---:|
| `α` | `tr=1261600/421219`, `det=936000/421219` | `[820470856811/500000000000, 205117714203/125000000000]` | `1.640941713623` |
| `β` | `tr=991084/421219`, `det=534912/421219` | `[757127725009/500000000000, 75712772501/50000000000]` | `1.514255450019` |
| `δ²` | `tr=35084213120/177425445961`, `det=9676800/177425445961` | `[39492878419/200000000000, 6170762253/31250000000]` | `0.197464392096` |
| `C_B^{min}(2)` | `tr=65324/24419`, `det=37632/24419` | `[1835546043943/1000000000000, 367109208789/200000000000]` | `1.835546043944` |
| `β+δ²/(2−α)` | (derived) | `[46323147444623862397173/22441142898500000000000, 18529258977968210645689/8976457159450000000000]` | `2.064206250732` |

Structural exact values: `det T=421219/2560000`, `det(I−T)=12979/2560000`, `det S_0=421219/1273600`, `R_perp=(T^{-1})_{vv}=(1/421219)[[632880,60360],[60360,628720]]`, `det S_a=24419/89600` at `a=1/2`, and `2S_a−B_c=[[503/1120,67/160],[67/160,81/160]]` with positive diagonal and `det=233/4480>0` (`S_a≻0`, `2S_a−B_c≻0`), which certifies `C_B^{min}(2)<2` independently of the Gram lower bound. All intervals are exact rational isolating intervals for the larger root (`lambda_plus_between` exact predicate), and all are consistent with report's interval certificate (`check_all.py §C`).

### 4.2 Small rational lower certificate and erratum correction

The valid direction for the Gram lower bound is `β≥β_lo`, `δ²≥δ_lo`, and `α≤α_hi` (so `2−α ≥ 2−α_hi`, denominator lower bound). Using the exact rational Rayleigh witnesses:
- `v=(1,1)` on `R_perp`: `v^T R_perp v/v^T v = 691160/421219 = 1.6408567… ≥ 2051/1250`;
- `w=(13,−12)`: `w^T B_c w/w^T S_0 w = 6438048/4251631 = 1.5142537… ≥ 6057/4000`;
- `z=(−15,17)`: `z^T M z/z^T B_c^{-1} z = 38643834228160/195700266894983 = 0.197464392058… ≥ 9873/50000`,

we obtain the exact small certificate
\[
\alpha\ge\frac{2051}{1250},\quad \beta\ge\frac{6057}{4000},\quad \delta^2\ge\frac{9873}{50000},
\]
\[
\beta+\frac{\delta^2}{2-\alpha}\ \ge\ \frac{6057}{4000}+\frac{9873/50000}{2-2051/1250}
=\frac{3706893}{1796000}=2.063971603563\ldots>2 .
\]
This is much simpler than report's large-Fraction interval and agrees with report's repaired lower bound `973010003330674/472311916536031=2.060100474…>2` (the two are different valid lower bounds; our interval bracket near the exact value is `2.064206250731-2.064206250732`). The old report displayed number `412794956616986/199636223159659=2.067735754983…` exceeds the true upper bound `2.064206250732…` because it inserted an upper bound `α≤α_max` into the increasing function `δ²/(2−α)` (invalid direction; `ERRATUM` to `H2_CROSS_BOUND §2`, already flagged by earlier working reports; conclusion `C_B^{min}(2)<2<β+δ²/(2−α)` survives).

### 4.3 Two independent checkers and corruption tests

`verify_4x4.py` checks `cert_4x4.json` by two paths:
- Checker A: block Schur/adjugate identities, exact quadratic trace/det, exact `lambda_plus_between` predicates, exact Rayleigh witnesses, exact PD tests for `T`, `I−T`, `S_0`, `S_a`, `2S_a−B_c`.
- Checker B: full `4×4` exact Gauss-Jordan inverse `T^{-1}`, direct block extraction (`Tinv_vv`, `Tinv_cc=S_0^{-1}`), independent matrix products for `β,δ²,C_B^{min}(2)`, exact bisection interval for `α`, and direct `2S_a−B_c` PD test.
- Corruption tests: 12/12 mutated certificates rejected (changed `T`/`B_c` entries, nonsymmetric `T`, altered trace/det, shifted interval, too-high lower, bad Rayleigh witness, altered `gram_lower`, altered Sylvester matrix, `C_B^{min}` interval high). Output `logs/verify_4x4.log`: `SUMMARY: ALL CERTIFICATE CHECKS PASSED (12 corruption mutations rejected)`.

---

## 5. Scalar extremal classification and sharp supremum (`PROVED` algebra; numerical protocol notes `NUMERICAL`)

### 5.1 Exact scalar identities and feasibility

For scalar `T=[[A,C],[C,D]]≻0`, `T_c=diag(B,0)` (`A,D>0`, `B≥0`), set `q:=C²/(AD)∈[0,1)`, `Δ:=AD−C²=AD(1−q)`. Direct inversion gives
\[
\alpha=\frac{A}{\Delta}=\frac1{D(1-q)},\qquad
\alpha_D=\frac1D,\qquad
\beta=\frac{BD}{\Delta}=\frac{B}{A(1-q)},\qquad
\beta_0=\frac BA,\qquad
\kappa=q,\qquad
\delta^2=\frac{BC^2}{\Delta^2}=q\alpha\beta .
\]
Therefore
\[
\delta^2=\alpha(\beta-\beta_0)=\beta(\alpha-\alpha_D)=\alpha\beta\kappa
=\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}=\frac{\alpha_D\beta\kappa}{1-\kappa} .
\tag{5.1}
\]
Note `β=β0/(1−κ)`, `α=α_D/(1−κ)`, so (5.1) saturates Lemma 1, report, report and the scalar identity `δ²=β(α−α_D)`; report gives `αβκ/(1−κ)=δ²/(1−κ)≥δ²` (equal iff `κ=0`).

**Feasibility lemma (`PROVED`, cf. report Lemma 1.1).** Fix `α>0`, `β>0`, `q∈[0,1)`, `a>0`. There exist scalar `A,C,D,B>0` with `0<T≤aI`, `0≤B≤1` and these invariants **iff** `q<1−1/(αa)` (in particular `αa>1`). Necessity: `D=1/[α(1−q)]≤λ_max(T)≤a`, strict because `D=a` with `A,C>0` violates `T≤aI`; suff: take `D=1/[α(1−q)]<a`, `C=√(qAD)`, choose `A>0` small enough that `(a−A)(a−D)≥qAD` and `B=βA(1−q)≤1`. Adding the natural domination `T_c≤T` in the scalar class is equivalent to `B≤A(1−q)` i.e. `β≤1` (then `B=βA(1−q)≤A(1−q)` and `0≤T_c≤T`), and feasibility is `q<1−1/(αa)`, `0<β≤1`.

**Boundary equality.** `D=a` is impossible with `A,C>0` under `T≤aI` (`(a−A)(a−D)=0<C²`), so the fibre-excess bound `β(α−1/a)` is strict on every scalar block with `q>0`; equality `δ²=β(α−1/a)` would require `D=a` (`α_D=1/a`), i.e. only the trivial `q=0, δ=0` case. The scalar identity `δ²=β(α−α_D)` holds for every scalar block (all `D`), but is `COUNTEREXAMPLE` in general non-scalar blocks (§3).

### 5.2 Sharp scalar supremum theorem (`PROVED`, new packaging of report boundary)

Fix `a>0`, `α>1/a`, `β>0`. Over all scalar blocks with `0<T≤aI`, `0≤B≤1` and these `(α,β)`,
\[
\sup\delta^2=\beta\Big(\alpha-\frac1a\Big).
\]
Proof: upper bound is the fibre-excess inequality; lower bound is approached by `q_k↑1−1/(αa)`, `D_k=1/[α(1−q_k)]↑a`, `A_k↓0` chosen by the feasibility lemma; then `δ²=q_kαβ→αβ(1−1/(αa))=β(α−1/a)`. Not attained for `α>1/a` (strict `q<` bound). The same supremum holds with `T_c≤T` for `0<β≤1`. For `a=1`, `α=3/2`, `β=1`, `sup=1/2=α−1`, twice the report normalized `2×2` value `1/4`; exact rational boundary points include `δ²=3/10` (`d=5/6,ρ=1/5`), `δ²=17/38` (`d=19/20,ρ=17/57`), repaired from report; `tables/scalar_sup_sequence.csv` lists `q_k=1/3−1/(3k)` with explicit feasible `A_k`.

**Counterexample families verified exactly (`COUNTEREXAMPLE` to scalar/endpoint-only routes).**
- report fixed-margin block `α=9/10, β=1, δ²=2/5, T≤3I` requires `C_B^{min}(1)=5`, `K_2^{min}=4n`.
- Shrinking margin `α_n=n/(n+1), β=1, q=4/9, δ_n²=4n/[9(n+1)]`, `m_n=1/(n+1)`, `K_2^{min}=4n²/9`; `C_B^{min}(1)=1+4n/9`; dyadic product diverges.
- Phase law `q_n=θ n^{-p}`: `δ_n²~θ n^{-p}`, `δ_n²/(m_n/n)~θ n^{2-p}`; canonical shape holds iff `p≥2`, summability iff `p>1`, with `1<p<2` a genuine summability-only window (`PROVED` algebra, report/142 rechecked).
- report natural-margin family `T_N` verified at `N=16`: `α=N/(N+1)=16/17`, `m=1/17`; `y=N^{-2}` gives `δ²/…` canonical `K_2^* = Nδ²/m <1`, while `y=N^{-1}` gives `δ²/m=N/(N+2)→1` (non-summable excess `→1`); thresholds `p>1` vs `p≥2` rechecked (`check_all.py §E`).

`NUMERICAL` caveat: report/139 local 1D Gaussian testbeds and report fixed-aspect Maxwell altar tables are finite-dimensional linearized/toy proxies; we import their qualitative conclusion (locality generally yields faster `n^{-2}` scaling in those proxies) only as `NUMERICAL`, never as 4D Wilson proofs.

---

## 6. Fixed-`C_A^0` quantifier audit and conditional consumer (`PROVED` audit; `PROVED-CONDITIONAL` theorem)

### 6.1 Formal quantifier statement

At a dyadic tower step `j`, coarse side `n=n_{j-1}`, fine `n'=2n`, fixed aspect ratio `L_j/n_j=L_0/n_0`, let `α_j,α_{D,j},β_j,β_{0,j},κ_j,δ_j²` be the actual step-law parameters. The target (T*) of earlier working reports is:

> There exist fixed constants `C_A^0>1`, `m>0`, `K_1,K_2<∞`, independent of step `j`, scale `n`, torus size `L_j`, and tower depth `k` (but `K_1,K_2` may depend on the fixed margin `m` and fixed coupling window), such that at **every** step `j=1..k` of the actual tower (including non-Wilson intermediate laws `μ^{(j)}`):
> \[
> \alpha_j\le C_A^0-m,\qquad \beta_j\le1+\frac{K_1}{n_{j-1}},\qquad \delta_j^2\le\frac{mK_2}{n_{j-1}} .
> \tag{T*}
> \]

Quantifier audit points (all `PROVED` algebra, reconciling report/143/145):

1. **The factor `m` is bookkeeping once `m>0` is fixed.** For a fixed `m>0`, existence of `K_2<∞` with `δ_j²≤mK2/n` for all `j` is equivalent to `sup_j n_{j-1}δ_j²<∞` (take `K2=(1/m)sup_j nδ²`). Conversely if it holds for one fixed `m0`, it holds for every `m>0` with `K2(m)=m0K2(m0)/m`, so "for every fixed `m>0` there is `K2(m)<∞`" is equivalent to `δ_j²=O(1/n)` with constants independent of `j`; the `1/m` blow-up is only relevant if one lets `m_j→0` with `j`.
2. **`C_A^0>1` and a fixed margin are automatic from a uniform `α` bound (at the cost of a larger fixed `C_A^0`), but `C_A^0=1` is a different, stronger target.** If `sup_j α_j=:A_0<∞`, choosing any fixed `C_A^0>max(1,A_0)` gives fixed margin `m=C_A^0−A_0>0`; choosing `C_A^0=1` is allowed only when `A_0<1` (then `m=1−A_0>0`) or when `α_j≤1−c/n` (shrinking margin `m_j~c/n`). At strong-coupling natural baseline `α_j=n/(n+1)→1`, `C_A^0=1` forces the stricter `O(1/n²)` canonical shape (`m_jK2/n~K2/n²`), whereas any fixed `C_A^0>1` (e.g. `C_A^0=2`) has fixed `m≥1` and only needs `δ_j²=O(1/n)` for summability. The final gap constant depends on `C_A^0` via `min(ϖ0,1/C_A^0)`, so `C_A^0` must be uniform, not arbitrarily large with scale; `C_A^0=2` is fine for positivity.
3. **`T≤I` vs `T≤aI` normalization.** For the actual cube-form Riesz operator `T=(|Λ'|/n'^d)(I−K')`, `0<T≤aI` with `a=(L/n)^d`; at legal `L/n>2`, `a>16` in 4D, so `T≤I` is false and the universal floor is `α≥1/a`, not `α≥1`. Under `(T,T_c)→c(T,T_c)`, `(α,α_D,δ²)` scale as `1/c`, while `(β,β0,κ)` are invariant; all norm-dependent statements must use `a` (report audit note; rechecked `check_all.py §E`).
4. **Standalone equivalence needs extra hypotheses.** `δ²=O(m/n) ⇔ κ=O(m/n)` requires `B_c≥c0A`, `τ≤τ0`, `κ≤κ0<1`, and bounded `α_D,β0`; report Families II/III/IV (verified exactly in `check_all.py §E`) show failure without each: with `B_c≥c0A`, `κ=1/n`, bounded `β` but unbounded `α_D=2n` (Family IV: `δ_n²=2n²/(n−1)²→2`); with `α_D` bounded but unbounded `β0=n` (Family II: `δ²=2n²/(n−1)²→2`); without `B_c≥c0A` (Family III: `B_c/A=1/n→0`, `κ=1/4` yet `δ²=8/(9n)=O(1/n)`). In the consumer chain, `α≤C_A^0` and `β≤1+O(1/n)` imply `α_D≤α≤C_A^0`, `β0≤β≤2` automatically, so the bootstrap implication survives.

### 6.2 Improved explicit conditional corollary using the sharpened bound (`PROVED-CONDITIONAL`)

**Corollary (`PROVED-CONDITIONAL` on its displayed measure-side inputs).** Suppose at every step `j=1..k` of the fixed-aspect dyadic tower, with fixed `C_A^0>1`, `m>0`, `K_1,K_0<∞`, and `κ0:=K0/n0<1`,
\[
\alpha_j\le C_A^0-m,\qquad \beta_j\le1+\frac{K_1}{n_{j-1}},\qquad \kappa_j\le\frac{K_0}{n_{j-1}} .
\tag{6.1}
\]
Then with
\[
K_2:=\frac{C_A^0(1+K_1/n_0)K_0}{m(1-\kappa_0)},
\tag{6.2}
\]
one has `δ_j²≤mK2/n_{j-1}`, `C_{B,j}≤β_j+δ_j²/m≤1+(K_1+K_2)/n_{j-1}`, and `∏_{i=j}^k C_{B,i}≤exp(2(K_1+K_2)/n_0)<∞`.

*Proof.* Since `α_{D,j}≤α_j≤C_A^0` (standard `(T^{-1})_{vv}⪰D^{-1}`), `κ_j≤K0/n_{j-1}≤κ0<1`, and `β_j≤1+K1/n_{j-1}≤1+K1/n0`, report (`δ²≤α_Dβκ/(1−κ)`) gives
`δ_j²≤C_A^0(1+K1/n0)(K0/n_{j-1})/(1−κ0)=mK2/n_{j-1}`. Gram `C_{B,j}≤β_j+δ_j²/(C_A^0−α_j)=β_j+δ_j²/m` and `1/n_{j-1}` dyadic sum `∑_{j≥1}1/n_{j-1}=2/n0` finish. ∎

Compared with earlier working reports formulas `K2=a0b0K1/[m(1−κ0)²]` or `a0b1K0/[m(1−κ0)]`, (6.2) removes the separate `α_D≤a0`, `β0≤b0` hypotheses (using `α_D≤α≤C_A^0` and the β-form of report) and replaces `(1−κ0)²` by `(1−κ0)`. Example checked in `check_all.py §E`: `C_A^0=2,m=1,K1=1,K0=1,κ0=1/2,n0=2` gives `K2=6`, `K=K1+K2=7`, `∏≤exp(7)`. **The three inputs in (6.1) are not proved for actual SU(2) Wilson at weak coupling or for intermediate non-Wilson laws (`OPEN`); hence the corollary is conditional only.** The exact target for a future proof remains an all-`f` bound `κ_j≤K_1/n_{j-1}` (or directly `δ_j²≤mK_2/n_{j-1}`) with uniform constants for every intermediate law.

### 6.3 Public-record edit recommendations (for the integrator; not applied here)

1. `research/H2_CROSS_BOUND.md §5`: replace "with `0≤T_j,T_{c,j}≤I`" by the actual cube-form normalization `0<T_j≤a_j I`, `a_j=(L_j/n_j)^d` (for legal fixed aspect `a>16` in 4D); state the floor `α_j≥1/a_j` and scale covariance `(α,α_D,δ²)→/(c)` under `(T,T_c)→c(T,T_c)`.
2. `research/H2_CROSS.md (1.4)`/"sharpens report": drop the false chain `κ/(1−κ)²≤κ/(1−κ)`; cite report as the valid sharpened bound `δ²≤α_Dβκ/(1−κ)≤min(B_33,B_29)`; add `α_D,β0` bounded hypotheses to the standalone equivalence (report BUG 2).
3. `research/H2_CROSS_BOUND.md §2`: replace the invalid `2.067735755` certificate by the interval/small rational certificate of §4 above (`C_B^{min}(2)∈[1.835546043943,1.835546043945]<2<2.064206250731`), or report's `2.060100474`.
4. `research/OPEN_PROBLEMS.md` items 8-9 and `STATUS/RESULTS`: state `(T*)` with fixed `C_A^0>1`, fixed `m>0`, `K1,K2` uniform in `j,L0,n,k` (and `K2∝1/m`), quantify over intermediate `μ^{(j)}`, and add the new Lemma 1 `α≤α_D/(1−κ)` and direct-sum counterexample to `δ²≤β(α−α_D)` / naive scalar-equality extrapolation. Do not cite `SDPI_DELTA_SCALING §6` trial lower bounds as Gram closure; do not claim actual-Wilson `(H2)`.

---

## 7. External adaptation and credits (no external result is a new 4D Wilson input)

- **report survey** (`the working archive`, snapshot 2026-12-23 04:20Z) is the source for the external landscape; it finds no verified 4D weak-coupling `E/H1/H2/P` input (`FACT/ASSESSMENT` there). We use its summary only.
- **rStation** (<https://rstation.ai/problems/yang_mills/papers>; AI-generated, no explicit licence, cite only): #2 corner inequality `|Hess Σ ReTr U_p|≤4d` ⇒ 4D SU(2) `β_W<1/8` LSI/uniqueness/clustering; #11 gauge-orbit forced Hessian `K_inv=N/2+N/(2d−1)−4dN|β|` ⇒ `β_W<9/56`; #4 purity recursion (`1−Q≤1/69`, gap `≥1.658/β0` at `1/450`); #10 Dobrushin `β<1/9`; #19 one-site Kogut-Susskind. These are fixed-spacing strong-coupling/LSI results (`CLAIMED`, unrefereed) and provide **no** input to `δ²` cross/leakage at weak coupling; we did not use their constants in any proof. Credit as external calibration only.
- **Yi Yu**, Zenodo `25530047` (created 2026-12-22T19:17:53Z; no licence listed → cite only, no copying): certified SU(3) plaquette bounds at `β=6` (`0.262983≤P≤0.721948`; narrower `0.428520≤P≤0.638572` under RP/loop equations) with exact rational certificates and two independent checkers. We adopt that verification packaging style (not the data or files) for `cert_4x4.json` + `verify_4x4.py` (two exact-Fraction checkers + 12 corruption tests). Not a YM gap input.
- Other external/foundation sources per report: Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> (issues #8 V-2 and #11 V-5); an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (no licence, cite only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` / Hexagon `2611.00321v2`,`2611.00369v2` (Apache-2.0/CC-BY-4.0; 3D abelian Higgs, not 4D); Francescato Hexagon `2612.00919v3`,`2612.03348v2` (CC-BY-4.0; 3D); Armstrong `scottnarmstrong/balaban-lean` and `yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0); Grover arXiv:2611.07400; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; rStation URLs; arhancanli/yang-mills-mass-gap (no licence, cite only); Smith Zenodo 24094979; One Cube Hexagon `2610.00341v7`; v4 Preprints `10.20944/preprints202611.1282.v4`; da Silva Jr Zenodo 25508176 (MIT); Maloney Zenodo 24628312; Rémondière Zenodo 24287758; George Zenodo 23227070. Full lead-list credit table is in `the working archive §8`; no unlicensed files were copied.

---

## 8. Files, reproducibility, and logs

All writes confined to `[redacted]/yang-mills/the working archive` (plus the normal private-inbox public submission via `submit_public.py`; no `the public repository` edits).

| File | Role |
|---|---|
| `REPORT.md` | This report |
| `ym_exact.py` | Pure-stdlib exact `Fraction` matrix/inverse/determinant/Sylvester/quadratic-surd utilities |
| `cert_4x4.json` | Repaired 4×4 certificate: exact rational input, exact trace/det/isolating intervals, small rational lower certificate, Sylvester matrix |
| `verify_4x4.py` | Two independent exact checkers (block adjugate/quadratic vs full inverse/bisection) + 12 corruption tests |
| `check_all.py` | 212 exact/numeric checks (§A inequalities/dominance/RP, §B direct-sum 4×4 block, §C 4×4 certificate intervals, §D scalar extremals/sup sequence/boundary, §E quantifier/consumer/Families II-IV/natural-margin/scaling, §F seeded numerical random blocks, §G fractional Stein profile) |
| `logs/verify_4x4.log` | Certificate run: `ALL CERTIFICATE CHECKS PASSED (12 corruption mutations rejected)` |
| `logs/checks.log` | Master run: `SUMMARY PASS=212 FAIL=0`; 52 random blocks, 0 violations (`NUMERICAL` section F) |
| `tables/scalar_sup_sequence.csv` | Explicit feasible scalar sequence approaching `sup δ²=1/2` at `α=3/2,a=1,β=1` |
| `tables/bounds_comparison.csv` | Exact bounds on report 2×2, RP Gaussian, and direct-sum 4×4 block |
| `tables/cert_4x4_intervals.csv` | Exact trace/det and isolating intervals for the repaired 4×4 certificate |
| `tables/quantifier_arithmetic.csv` | Consumer constants/product and shrinking-margin failure data |
| `tables/random_block_checks.csv` | Seeded numerical random-block max ratios (0 violations) |

Commands (from `the working archive`):
```sh
python3 verify_4x4.py
python3 check_all.py
```

---

## 9. Open items / blockers (honest boundary)

1. **Actual 4D SU(2) Wilson `δ_j²≤mK_2/n_{j-1}` at weak coupling and for intermediate laws `μ^{(j)}`:** `OPEN`. What is needed is an all-`f`, all-order bound for the actual block-averaged tower, e.g.
   - `κ_j≤K_1/n_{j-1}` (or directly `δ_j²≤mK_2/n_{j-1}`) uniformly in `n`, `L_j`, `β` along tuning, plus `α_j≤C_A^0−m`, `β_j≤1+K_1/n_{j-1}`; and the same for every non-Wilson intermediate law;
   - or `R_coh≤C n'^3` plus `(X)` with `ρ≤ρ0<1` (the `R_coh≤C n'^2` route is obstructed at order `β_W²`, `R_coh^{(2,odd6)}~n'^3`; report/145), still `PROOF SKETCH WITH GAPS`/`OPEN` at all-`g` strong coupling;
   - or `α_j−1/a_j≤K_1m/n_{j-1}` (fibre-excess route) / `η_{−,j}+ε_j≤K_1m/n_{j-1}` (defect-excess route), both `OPEN` for Wilson;
   - or a direct dressed Schur/Green-estimate control of the flat-face leakage mode.
2. **Strong-coupling top step:** exact trial coefficients `7/256,1/256` are exact trial-vector lower bounds (report; arithmetic replayed report/142/144/145); the matching all-`f` operator-norm upper bound remains `PROOF SKETCH WITH GAPS`, and v7/rigorous strong-coupling certificates give only scale-independent `κ=O(β_W²)` (no `1/n` decay). `OPEN`.
3. **External weak-coupling input:** none found (an earlier working report survey): rStation/Francescato/Goldstein-Guevara are strong-coupling or lower-dimensional; no usable `E/H1/H2/P` input. `OPEN`.
4. **Actual-Wilson counterexample:** none constructed; all obstructions here (scalar family, RP Gaussian, 4×4 direct sum, Families II-IV) are finite-dimensional abstract/block-law counterexamples to **universal scalar/positivity/interpolation routes**, not to local SU(2) Wilson. Whether actual Wilson `δ_j²=O(m/n)` holds is `OPEN` and consistent with all known trial/numerical evidence (`NUMERICAL` proxies show `p>1` or `p≈2` in cube mode; fixed-aspect 2D path  is marginal at `p_δ²≈1.39`, report).
5. **Public submission:** submitted to the private inbox via `the release process/submit_public.py --wave report --slot report --theme block` with this `REPORT.md` as primary source (see final reply for exact status/title/dest); repository integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review, manual commit, and push. No `the public repository` edits performed.

---

## 10. Bottom line

Opening 19's target `δ_j²≤mK_2/n_{j-1}` with fixed `C_A^0>1` margin remains an actual-Wilson `OPEN` estimate. This slot contributes: a new exact operator inequality `α(1−κ)≤α_D` (and `κ≥max(1−α_D/α,1−β0/β)`); the global dominance `δ²≤B_{137}≤min(B_{33},B_{29})` and combined min bound `δ²≤min(B_fib,B_137)` with an exact rational 4×4 block separating the branches and killing `δ²≤β(α−α_D)`; a fully repaired, closed-form quadratic-surd 4×4 strict-gap certificate with a small rational `>2` proof, two independent checkers, and 12/12 corruption rejection; the exact scalar supremum theorem `sup δ²=β(α−1/a)` and feasibility classification; an improved explicit conditional consumer corollary `K_2=C_A^0(1+K_1/n_0)K_0/[m(1−κ_0)]`; and a quantifier/normalization audit. All no-top-tier/no-a candidate result caveats apply; actual 4D SU(2) Wilson convergence/gap remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
