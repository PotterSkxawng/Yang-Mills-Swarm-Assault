# report - B1 Breach-Direct, Opening 19: R8 fixed-margin cross/leakage and interpolation delta

**Slot:** report (B1 Breach-Direct, Opening 19) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`, `ERRATUM`.

---

## 0. Verdict at a glance

1. **Sharp master cross-parameter bound (`PROVED`, new).** In the exact block setting of earlier working reports/earlier working reports, let
   \[
   T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}\succ0,\qquad
   S:=A-CD^{-1}C^*\succ0,\qquad
   B_c\succeq0 \text{ on }H_\parallel,
   \]
   and
   \[
   \alpha:=\|(T^{-1})_{\perp\perp}\|=\|D^{-1}+D^{-1}C^*S^{-1}CD^{-1}\|,\quad
   \beta:=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,\quad
   \delta^2:=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2,
   \]
   \[
   \alpha_D:=\|D^{-1}\|,\quad \beta_0:=\|A^{-1/2}B_cA^{-1/2}\|,\quad
   \kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|.
   \]
   Then
   \[
   \boxed{\ \delta^2\ \le\ \alpha\,\beta\,\kappa\ } \tag{0.1}
   \]
   (Theorem 1, §2). This is **strictly sharper** than all prior valid upper bounds and dominates them:
   \[
   \alpha\beta\kappa\ \le\ \min\!\left\{
   \frac{\alpha\beta\kappa}{1-\kappa}\ (\text{report}),\
   \frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}\ (\text{report}),\
   \frac{\alpha_D\beta\kappa}{1-\kappa}\ (\text{report}),\
   \beta\Bigl(\alpha-\frac1a\Bigr)\ (\text{report fibre-excess, }T\preceq aI),\
   \frac{\alpha_D\beta_0(\eta_-+\varepsilon)(1+\varepsilon)}{(1-\eta_-)^2}\ (\text{report defect-excess})
   \right\}.
   \]
   It is **exact (equality)** for every scalar/rank-one block and for aligned direct sums, so no dimension-free improvement in the invariants `(α,β,κ)` is possible. The proof is a short operator identity: `α = ‖D^{-1/2}(I-K)^{-1}D^{-1/2}‖` with `K := D^{-1/2}C^*A^{-1}CD^{-1/2}`, `‖K‖=κ`, combined with `(I-K)^{-1}K ≼ κ(I-K)^{-1}` and the factorization `δ² = ‖B_c^{1/2}S^{-1/2}·S^{-1/2}CD^{-1}‖²`.

2. **Elementary corollaries and scalar extremal classification (`PROVED`).** From the same identity:
   \[
   \alpha\le\frac{\alpha_D}{1-\kappa},\qquad
   \alpha\ge\frac{1}{a(1-\kappa)}\quad(T\preceq aI),\qquad
   \kappa\le 1-\frac{1}{\alpha a}\quad(T\preceq aI).
   \]
   For scalar blocks `T=[[A0,C0],[C0,D0]]>0`, `T_c=diag(e,0)` one has exactly
   `α=A0/Δ, β=eD0/Δ, κ=C0²/(A0D0), α_D=α(1−κ), β0=β(1−κ), δ²=αβκ` with `Δ=A0D0−C0²`. Under `0<T≼aI`, `0≤e≤1`, the exact scalar feasibility region is `α(1−κ)≥1/a` (strict for `κ>0`; forced `κ=0` at equality), `β>0` arbitrary; hence `sup δ² = β(α−1/a)` (and for `a=1`: `sup δ²=β(α−1)`), approached as `D0↑a, e→0`, matching and explaining report's boundary family. This proves the report fibre-excess bound is itself just the scalar-maximized version of (0.1).

3. **Fixed-margin theorem and quantifier audit (`PROVED-CONDITIONAL`).** With fixed `C_A^0>1`, fixed margin `m:=C_A^0−α>0`, and tower step `n_{j-1}=n`, the target
   \[
   \delta_j^2\le \frac{m\,K_2}{n_{j-1}} \tag{T*}
   \]
   is now implied by the **sharpened, α_D-free** conditional hypotheses
   \[
   \alpha_j\le C_A^0-m,\qquad \beta_j\le 1+\frac{K_1}{n},\qquad \kappa_j\le\frac{K_0}{n},
   \]
   giving `δ_j² ≤ (C_A^0−m)(1+K_1/n)K_0/n`; the requested form (T*) holds with
   `K_2 = (C_A^0−m)(1+K_1/n)K_0/m` (or `(C_A^0−m)(1+K_1)K_0/m` uniformly in `n≥1`). Consequently `C_B^{min}(C_A^0) ≤ β + δ²/m`, `C_{B,j} ≤ 1+K/n`, and the dyadic product is bounded by `exp(2K/n_0)`. No `α_D` bound is needed (report required `α_D≤a_0`). The quantifier audit confirms: `m>0` is **fixed** with `C_A^0>1`; `K_2=K_2(m)` grows like `1/m`; shrinking `m_j→0` (e.g. `C_A^0=1`, `m_n≈1/n`) makes the statement strictly stronger (it demands `κ=O(1/n²)` at strong coupling if `α=1−O(1/n)` and `β=O(1)`); `C_A^0=1` cannot be imported from the fixed-margin corollary. **Actual 4D SU(2) Wilson (top weak-coupling step and all intermediate non-Wilson tower laws) remains `OPEN`: no all-`f` bounds on `κ`, the `α`-margin, or `β` are proved.**

4. **Repaired 4×4 certificates (`PROVED`, exact rational).**
   - **New ultra-clean strict-gap 4×4 certificate (§4.1).** With `T` the block-diagonal direct sum of channels `[[1/2,1/4],[1/4,4/5]]` and `[[1/2,0],[0,4/5]]`, and `B_c=diag(27/64,4/5)` (all entries rational, `0<T<I`, `0<B_c<I` strictly), exact arithmetic gives
     \[
     \alpha=\frac{40}{27},\quad \beta=\frac85,\quad \kappa=\frac5{32},\quad \delta^2=\frac{25}{108},\quad
     C_B^{\min}(2)=\frac85=1.6<2<\frac{573}{280}=2.046428\ldots=\beta+\frac{\delta^2}{2-\alpha}.
     \]
     This gives a fully rational Sylvester-verified witness that scalar Gram is sufficient but not exact.
   - **Independent audit of the report 4×4 example (§4.2).** Exact arithmetic reproduces `R=(T^{-1})_{\perp\perp}` exactly and brackets `α∈[1.6409417136227,1.6409417136228]`, `β∈[1.5142554500196,1.5142554500198]`, `δ²∈[0.1974643920955,0.1974643920958]`, `C_B^{min}(2)∈[1.8355460439435,1.8355460439437]<2`, true Gram bound `β+δ²/(2−α)=2.064206250732…>2`. report's claimed lower bound `2.067735755` is confirmed invalid (its upper bound on α was placed in a denominator), and the strict-gap conclusion survives. report's exact CSV intervals bracket all four quadratics (independently checked by exact polynomial sign tests). report's simple Rayleigh repair is valid in decimal (`2.0601004744>2`) but its printed exact fraction has a numerator typo: the correct value is `973010003330674/472311916536031`; the printed numerator `28386170258612` equals the correct numerator minus `2×denominator` (i.e. the fractional part only). `ERRATUM` to report display; no effect on the inequality.

5. **Checks and reproducibility.** `checks.py` (pure Python stdlib, exact `Fraction`) passes **59/59** assertions (`checks.log`), covering the new theorem equalities/dominations, the clean 4×4 certificate, the earlier working reports/report audit, scalar extremal identities, resolvent identity, quantifier/C_B arithmetic, and 120 exact random direct-sum multi-channel families. Floating random-block explorations (`explore1.py`, `explore2.py`, `explore3.py`) gave **0 violations** of (0.1) and of the domination inequalities in 1500-8000 trials (`NUMERICAL`, not proofs).

---

## 1. Setup and exact block identities

Let `H = H_∥ ⊕ H_⊥` be finite-dimensional (the bounded-operator version is identical under standard domain conditions), `T = [[A,C],[C*,D]] ≻ 0`, `B_c ⪰ 0` supported on `H_∥`, `S := A − C D^{-1} C^* ≻ 0`. This is exactly the pinned setting of `H2_INTERPOLATION` (report), `H2_CROSS` (report), `H2_CROSS_BOUND` (report) and report.

The standard definitions are
\[
\alpha=\|(T^{-1})_{\perp\perp}\|,\quad
\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,\quad
\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2,
\]
\[
\alpha_D=\|D^{-1}\|,\quad \beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|.
\]
Exact facts (`PROVED`): `δ² = ‖B_c^{1/2}S^{-1}CD^{-1}‖²` (take adjoints); `S≻0 ⇔ κ<1`; `α_D≤α`, `β_0≤β`, `β≤β_0/(1−κ)`; and the block inverse gives
\[
(T^{-1})_{\perp\perp}=D^{-1}+D^{-1}C^*S^{-1}CD^{-1}.
\]
We also use the standard nonzero-spectrum identity: for operators `XY` and `YX` on Hilbert spaces, `spect(XY)\setminus\{0\}=spect(YX)\setminus\{0\}`, hence `‖XY‖=‖YX‖`.

---

## 2. New sharp master bound (`PROVED`)

### 2.1 Theorem 1 (sharp cross-parameter bound)

**Theorem 1.** For every block `T≻0`, `B_c⪰0` as above,
\[
\boxed{\ \delta^2\ \le\ \alpha\,\beta\,\kappa\ } \tag{2.1}
\]
and the constant `1` is sharp; equality holds for every scalar/rank-one block and every direct sum of scalar blocks aligned on the maximizing direction.

**Proof.** Put
\[
K:=D^{-1/2}C^*A^{-1}CD^{-1/2}\succeq0,\qquad
H:=A^{-1/2}CD^{-1}C^*A^{-1/2}\succeq0,\qquad
X:=A^{-1/2}CD^{-1/2}.
\]
Then `H=XX^*`, `K=X^*X`, so `‖K‖=‖H‖=κ` by the nonzero-spectrum identity, and `K≼κI` with `κ<1` (since `S≻0`).

**Step 1 (Schur identity for α).** The bottom-right block formula for `T^{-1}` gives
\[
(T^{-1})_{\perp\perp}=(D-C^*A^{-1}C)^{-1}
 =\bigl(D^{1/2}(I-K)D^{1/2}\bigr)^{-1}
 =D^{-1/2}(I-K)^{-1}D^{-1/2}.
\]
Hence
\[
\alpha=\|(T^{-1})_{\perp\perp}\|
      =\|D^{-1/2}(I-K)^{-1}D^{-1/2}\|. \tag{2.2}
\]

**Step 2 (factorization of the leakage operator).** Since `S=A^{1/2}(I-H)A^{1/2}` and `C=A^{1/2}XD^{1/2}`, `C^*=D^{1/2}X^*A^{1/2}`, we have
\[
D^{-1}C^*S^{-1}CD^{-1}
 =D^{-1/2}\,X^*(I-XX^*)^{-1}X\,D^{-1/2}.
\]
Using `X^*(I-XX^*)^{-1}=(I-X^*X)^{-1}X^*` (verify by multiplying on the right by `I-XX^*` and on the left by `I-X^*X`) and `X^*X=K`,
\[
D^{-1}C^*S^{-1}CD^{-1}
 =D^{-1/2}(I-K)^{-1}K\,D^{-1/2}. \tag{2.3}
\]

**Step 3 (κ-bound).** Since `0≤K≤κI` and `(I-K)^{-1}≥0` commutes with `K` (both are functions of `K`),
\[
(I-K)^{-1}K\ \le\ \kappa\,(I-K)^{-1}
\]
in Loewner order. Congruence by `D^{-1/2}` preserves the order:
\[
0\ \preceq\ D^{-1}C^*S^{-1}CD^{-1}
 =D^{-1/2}(I-K)^{-1}KD^{-1/2}
 \preceq\ \kappa\,D^{-1/2}(I-K)^{-1}D^{-1/2}.
\]
Taking norms and using (2.2),
\[
\bigl\|D^{-1}C^*S^{-1}CD^{-1}\bigr\|\le\kappa\,\alpha. \tag{2.4}
\]

**Step 4 (factor δ²).** By the adjoint identity `δ²=‖B_c^{1/2}S^{-1}CD^{-1}‖²` and submultiplicativity,
\[
\delta^2
 =\bigl\|B_c^{1/2}S^{-1/2}\cdot S^{-1/2}CD^{-1}\bigr\|^2
 \le \bigl\|B_c^{1/2}S^{-1/2}\bigr\|^2\,\bigl\|S^{-1/2}CD^{-1}\bigr\|^2
 =\beta\,\bigl\|D^{-1}C^*S^{-1}CD^{-1}\bigr\|.
\]
Here `‖B_c^{1/2}S^{-1/2}‖²=‖S^{-1/2}B_cS^{-1/2}‖=‖B_c^{1/2}S^{-1}B_c^{1/2}‖=β`, and `‖S^{-1/2}CD^{-1}‖²=‖D^{-1}C^*S^{-1}CD^{-1}‖`. Combining with (2.4) gives `δ²≤αβκ`. ∎

**Equality.** For scalar `A,D>0, C∈R, B_c=e≥0`, `K=c²/(ad)=κ` is scalar, so `(I-K)^{-1}K=κ(I-K)^{-1}` exactly, and all inequalities are equalities: `δ²=αβκ`. Direct sums of scalar channels where `B_c^{1/2}S^{-1/2}` and `S^{-1/2}CD^{-1}` align give equality as well (e.g. the report block example). Higher-dimensional blocks can be strict (e.g. the clean 4×4 example §4.1 has `δ²=25/108<10/27=αβκ` because the maxima for `β` and `δ²` occur in different channels). Since scalar blocks realize arbitrary `α,β>0` and `κ∈(0,1)` (choose `D=1/[α(1-κ)]`, `A,C` with `c²=κAD`, `e=βA(1-κ)`), the inequality is the exact dimension-free bound in `(α,β,κ)`.

### 2.2 Domination of every previous bound (`PROVED`)

From `K≼κI` and `D^{-1}≼α_D I`:
- `α=‖D^{-1/2}(I-K)^{-1}D^{-1/2}‖ ≤ α_D‖(I-K)^{-1}‖ = α_D/(1-κ)`. Hence
  \[
  \alpha\beta\kappa\le \frac{\alpha_D\beta\kappa}{1-\kappa}\quad(\text{report}),\qquad
  \alpha\beta\kappa\le\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}\quad(\text{report})
  \]
  (using `β≤β_0/(1−κ)`), and `αβκ≤αβκ/(1−κ)` (report).
- If `T≼aI` (`a>0`, e.g. the geometric `a=(L/n)^d`), then `D≼aI` gives `D^{-1/2}≽a^{-1/2}I`, so
  \[
  \alpha\ge a^{-1}\|(I-K)^{-1}\|=\frac{1}{a(1-\kappa)}
  \quad\Longrightarrow\quad
  \kappa\le 1-\frac{1}{\alpha a}.
  \]
  Therefore `δ² ≤ αβκ ≤ αβ(1−1/(αa)) = β(α−1/a)`, the report fibre-excess bound.
- For report Theorem 2, let `η_-:=max(0,1−λ_min(A^{-1/2}B_cA^{-1/2}))`, `ε:=max(0,β−1)`. report proved `κ≤(η_-+ε)/(1+ε)` and `1−κ≥(1−η_-)/(1+ε)`. Combining `αβκ≤α_Dβ_0κ/(1−κ)²` with these gives
  \[
  \delta^2\le\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}
  \le\frac{\alpha_D\beta_0(\eta_-+\varepsilon)(1+\varepsilon)}{(1-\eta_-)^2}.
  \]

Thus (2.1) is the single master bound; all previous valid bounds are its corollaries and can be strictly larger on higher-dimensional blocks (report's block example: new `36/25` vs report `324/125` vs report `2916/625`; report's example: new=report `20/33` vs report `4/5`).

---

## 3. Fixed-margin interpolation inequality and target `delta^2 <= m K2 / n`

### 3.1 Sharpened fixed-margin conditional theorem (`PROVED-CONDITIONAL`)

Let the consumer fix `C_A^0>1` and `m:=C_A^0−α>0`. At a dyadic tower step with coarse side `n=n_{j-1}` and fine side `n'=2n`, suppose
\[
\alpha\le C_A^0-m,\qquad
\beta\le 1+\frac{K_1}{n},\qquad
\kappa\le\frac{K_0}{n}. \tag{3.1}
\]
Then by Theorem 1,
\[
\delta^2\le\alpha\beta\kappa
 \le (C_A^0-m)\Bigl(1+\frac{K_1}{n}\Bigr)\frac{K_0}{n}
 =:\frac{m\,\widetilde K_2(n)}{n}, \tag{3.2}
\]
where `\widetilde K_2(n):=(C_A^0−m)(1+K_1/n)K_0/m`. In particular the target `δ²≤mK_2/n` holds with `K_2:=(C_A^0−m)(1+K_1)K_0/m` for all `n≥1` (uniform in step and torus), and `K_2=O(1/m)`.

The resolvent/Gram step of report then gives
\[
C_B^{\min}(C_A^0)
 \le \beta+\frac{\delta^2}{C_A^0-\alpha}
 \le \beta+\frac{\delta^2}{m}
 \le 1+\frac1n\Bigl(K_1+(C_A^0-m)\Bigl(1+\frac{K_1}{n}\Bigr)\frac{K_0}{m}\Bigr), \tag{3.3}
\]
so `C_{B,j}≤1+K/n` and the dyadic product is `≤exp(2K/n_0)<∞` (`PROVED` algebra). Compared with report Corollary 2, the `α_D≤a_0` hypothesis and the `(1−κ_0)^{-1}` loss are both removed; only `α≤C_A^0−m` (already the fixed-margin hypothesis), `β≤1+K_1/n`, and `κ≤K_0/n` remain.

**Actual-Wilson status (`OPEN`).** For actual 4D SU(2) Wilson at the top strong-coupling step earlier working reports give only the exact **trial lower bound** `δ_trial²=7β_W²/(256n⁴)+β_W⁴/(256n²)+…` and a rigorous v7 certificate `κ=O(β_W²)` independent of `n` (so `δ²=O(β_W²)` with no `n`-decay). No all-`f` upper bound `κ_j≤K_0/n` or `α`-margin or `β` bound is proved at weak coupling or for intermediate non-Wilson tower laws; hence (T*) for actual Wilson remains `OPEN` (consistent with report/142/143). No actual-Wilson counterexample is constructed.

### 3.2 Quantifier audit (`PROVED` audit arithmetic)

- `m=C_A^0−α` is **fixed**; `C_A^0>1` and `m>0` are independent of `j,n,L_0`. `K_2=K_2(m)` grows as `1/m`; the target `δ²≤mK_2/n` is equivalent to `sup_j n_{j-1}δ_j²<∞` with `K_2=C/m`, not a constant independent of `m`.
- If `m_j→0`, e.g. `C_A^0=1` with `α_j≈1−1/(n_j+1)`, the statement `δ_j²≤m_jK_2/n_j` becomes strictly stronger (`O(1/n²)` at fixed `β_W`). The report 2×2 pair with `α=3/2,β=1,δ²=1/4` gives: fixed margin `m=1/2, C_A^0=2`, `K_2=1` succeeds at `n=2` (`1/4≤1/4`) and fails for all `n≥3` (`1/4>1/(2n)`); the same `δ²=1/4` also violates `m_nK_2/n` for `m_n=1/5,n=5` (`1/4>1/25`). At `C_A^0=1` the fixed-margin corollary is not applicable; the stronger pair `α≤1−c/n` and `κ=O(1/n²)` (or directly `δ²≤m_nK_2/n`) is required, and report's scale thresholds `p>1` (summability) vs `p≥2` (canonical `O(m/n)` shape) apply.
- The new bound (2.1) gives the clean sharp reading of the fixed-margin budget: with `m=C_A^0−α`, `δ²≤(C_A^0−m)βκ`, so the fixed-margin target is exactly (up to the `β` and `(C_A^0−m)` factors) a quantitative `κ=O(m/n)` leakage bound.

---

## 4. Repaired 4×4 certificates

### 4.1 New clean exact rational strict-gap 4×4 certificate (`PROVED`)

Take coarse space `H_∥=R²` (ordered channels 1,2), fibre `H_⊥=R²` (ordered channels 1,2):
\[
T=\begin{pmatrix}
1/2&0&1/4&0\\
0&1/2&0&0\\
1/4&0&4/5&0\\
0&0&0&4/5
\end{pmatrix},
\qquad
B_c=\begin{pmatrix}27/64&0\\0&4/5\end{pmatrix}.
\]
This is the direct sum of scalar channels `(A_1,C_1,D_1,e_1)=(1/2,1/4,4/5,27/64)` and `(A_2,C_2,D_2,e_2)=(1/2,0,4/5,4/5)`. Exact `Fraction` Sylvester minors give `0<T<I` and `0<B_c<I` strictly. Exact channel invariants:
\[
\begin{array}{c|ccccc}
 & \alpha & \beta & \kappa & \delta^2 & C_B^{\min}(2)\\ \hline
1 & 40/27 & 1 & 5/32 & 25/108 & (27/64)/(7/24)=81/56\\
2 & 5/4 & 8/5 & 0 & 0 & (4/5)/(1/2)=8/5
\end{array}
\]
so combined `α=40/27`, `β=8/5`, `κ=5/32`, `δ²=25/108`. At `C_A=2` (`a=1/2`), `S_a=diag(S_{a,1},S_{a,2})` with `S_{a,1}=1/2−(1/16)/(4/5−1/2)=7/24`, `S_{a,2}=1/2`; hence
\[
C_B^{\min}(2)=\max\{81/56,\,8/5\}=\frac85=1.6<2,
\]
while
\[
\beta+\frac{\delta^2}{2-\alpha}=\frac85+\frac{25/108}{2-40/27}
=\frac85+\frac{25}{56}=\frac{573}{280}=2.046428\ldots>2.
\]
Exact direct check: `S_a−B_c/2=diag(31/384,1/10)≻0`. This gives a compact, fully exact rational strict-gap certificate (`C_B^{min}(2)<2<Gram`) avoiding decimal/quadratic-root interval arithmetic. The combined master bound is `αβκ=10/27>25/108=δ²` (strict because `β` and `δ²` maximize in different channels), while equality holds on channel 1 itself.

### 4.2 Independent audit of the report 4×4 certificate and earlier working reports repairs (`PROVED`)

For the report matrix `T` (eq. (2.1) of `H2_CROSS_BOUND`) and `B_c=diag(3/5,7/10)`, exact `Fraction` arithmetic in `checks.py §C` confirms:
- `T=T^*`, `0<T<I` (Sylvester minors);
- exact bottom-right inverse block
  \[
  R=(T^{-1})_{\perp\perp}=\frac1{421219}\begin{pmatrix}632880&60360\\60360&628720\end{pmatrix};
  \]
- Rayleigh vector `(1,1)` gives exact lower bound `α≥691160/421219=1.640856…`;
- exact 2×2 quadratic-root interval arithmetic (rational `isqrt` brackets, 40 digits) gives
  \[
  \alpha\in[1.6409417136227,1.6409417136228],\quad
  \beta\in[1.5142554500196,1.5142554500198],
  \]
  \[
  \delta^2\in[0.1974643920955,0.1974643920958],\quad
  C_B^{\min}(2)\in[1.8355460439435,1.8355460439437]<2,
  \]
  and `β+δ²/(2−α)∈[2.0642062507320,2.0642062507324]`. Direct exact `S_a−B_c/2≻0` independently proves `C_B^{min}(2)<2`.
- The report claimed lower bound `412794956616986/199636223159659=2.06773575498…` is strictly above our certified upper bound `2.0642062507324`, confirming the invalid α-upper-bound direction; the strict-gap conclusion itself survives.
- report's exact CSV endpoints (`../report/table_4x4_intervals.csv`) are independently verified by exact polynomial sign tests to bracket all four quadratic eigenvalues `(α,β,δ²,C_B^{min}(2))` and to contain our Gram interval.
- report's simple Rayleigh repair: with `b_lo=5174/3421`, `d_lo=453682205760/2306530797493`, `a_lo=691160/421219`,
  \[
  b_{\rm lo}+\frac{d_{\rm lo}}{2-a_{\rm lo}}
  =\frac{973010003330674}{472311916536031}
  =2.0601004744\ldots>2.
  \]
  `ERRATUM` (minor display only): report prints numerator `28386170258612` with denominator `472311916536031`, which equals `0.060100…`, not `2.0601…`; indeed `973010003330674−2·472311916536031=28386170258612`. The inequality `2.0601>2` is correct; the displayed fraction is missing the integer part `2`.

---

## 5. Scalar extremal classification and feasibility (`PROVED`)

For a scalar block `T=[[A0,C0],[C0,D0]]≻0` (`Δ:=A0D0−C0²>0`, `q:=C0²/(A0D0)∈[0,1)`) and `T_c=diag(e,0)`, `e≥0`:
\[
\alpha=\frac{A_0}{\Delta},\quad
\beta=\frac{eD_0}{\Delta},\quad
\delta^2=\frac{eC_0^2}{\Delta^2}=\alpha\beta q,\quad
\alpha_D=\frac1{D_0},\quad
\beta_0=\frac e{A_0}.
\]
Exact consequences:
\[
q=\kappa,\qquad \alpha_D=\alpha(1-\kappa),\qquad \beta_0=\beta(1-\kappa),\qquad \delta^2=\alpha\beta\kappa=\beta(\alpha-\alpha_D).
\]
**Feasibility under `0<T≼aI`, `0≤e≤1`.** Given `α,β>0`, `κ∈[0,1)`:
- `D0=1/[α(1−κ)]≤a` requires `α(1−κ)≥1/a`.
- If `κ>0` and `α(1−κ)=1/a`, then `D0=a`, and `(a−A0)(a−D0)≥C0²=κA0a>0` is impossible; hence strict inequality `α(1−κ)>1/a` is necessary and sufficient.
- Given strict inequality, choose `e=βA0(1−κ)>0` small (so `e≤1`, `A0≤a` and `(a−A0)(a−D0)≥κA0D0` hold by continuity as `A0→0`); then all conditions hold and `C0=√(κA0D0)`.
Thus the feasible scalar region is exactly `{α>0, β>0, 0≤κ<1−1/(αa)}` (for `a=1`: `α>1` and `0≤κ<1−1/α`; at `κ=0` any `α≥1/a`). Consequently
\[
\sup_{0<T\preceq aI,\ 0\le e\le1}\delta^2
 =\sup_{\kappa<1-1/(\alpha a)}\alpha\beta\kappa
 =\beta\Bigl(\alpha-\frac1a\Bigr)
 =\alpha\beta\Bigl(1-\frac1{\alpha a}\Bigr),
\]
approached as `κ↑1−1/(αa)` (e.g. the report boundary family (4.3) with `d↑1` at `a=1`; at `a=1,α=3/2,β=1` the supremum is `1/2`, twice report's `1/4`). This shows: (i) the fibre-excess bound `δ²≤β(α−1/a)` is sharp; (ii) the master bound `δ²≤αβκ` is the same sharp statement before maximizing over `κ`; (iii) no endpoint-only theorem can beat `β(α−1/a)` without an independent quantitative bound on `κ` (consistent with report's sublinear scaling failure).

For higher-dimensional blocks, the same bounds hold without dimension restriction; scalar blocks saturate the constants, so scalar extremals classify the sharp abstract constants (though non-scalar blocks can have strict inequalities as in §4.1).

---

## 6. Relation to Opening 19, report results, and external sources

- **What is new in this report.** (i) The sharp master inequality `δ²≤αβκ` and its domination of all previous bounds, with the short exact identity proof; (ii) its corollary `κ≤1−1/(αa)`, `α≤α_D/(1−κ)`, and the exact scalar feasibility/supremum classification; (iii) the α_D-free fixed-margin conditional theorem and updated `K_2`; (iv) the clean rational 4×4 strict-gap certificate and independent exact verification of earlier working reports/report certificates (plus the minor report display erratum).
- **What remains `OPEN` / blockers.** For actual 4D SU(2) Wilson (and non-Wilson intermediate tower laws): prove uniform all-`f` bounds `κ_j≤K_0/n_{j-1}` (or directly `δ_j²≤mK_2/n_{j-1}`), `α_j≤C_A^0−m` with fixed `m>0,C_A^0>1`, `β_j≤1+K_1/n_{j-1}`, and `n`-uniform `α_D`/`β_0` bounds as needed; the top strong-coupling all-`f` upper bound `δ²=O(β_W²/n⁴+β_W⁴/n²)` is still `PROOF SKETCH WITH GAPS` (earlier working reports), and v7 gives no `n`-decay. No actual-Wilson counterexample is known. mass-gap routeI only; no mass gap/existence claim.
- **External sources (comparators only, no external theorem used):**
  - report global survey (`the working archive`, snapshot 2026-12-23): rStation papers (AI-generated preprints, `https://rstation.ai/problems/yang_mills/papers`, no explicit licence, cite only) supply claimed fixed-spacing strong-coupling LSI/Dobrushin/corner-inequality comparators (e.g. #2 corner Hessian bound `|Hess Σ ReTr U_p|≤4d`, #11 forced Hessian `β_W<9/56`); these are `CLAIMED`, unrefereed, not used as hypotheses here. Yi Yu, Zenodo `25530047` (created 2026-12-22, no licence, cite only) supplies the exact-rational-certificate + independent-checker style; our `Fraction`/rational-interval certificates follow that packaging style only.
  - Standard credits from README (context, not inputs): Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed, not copied); Goldstein-Guevara `qed3-mass-gap` (Apache-2.0); rStation, Yi Yu as above. No external code or text was copied.
- **Internal credit.** report (`H2_INTERPOLATION`), report (`H2_CROSS`), report (`H2_CROSS_BOUND`), report (`SDPI_DELTA_SCALING`), report/138/139/140/141/142/143 (Opening 16 platoon), report survey. The master bound, scalar classification, new 4×4 certificate and audits are original to this slot.

---

## 7. Reproducibility (all files in `the working archive`)

| file | role |
|---|---|
| `REPORT.md` | this report |
| `checks.py` | pure-stdlib exact `Fraction` checks, **59 PASS / 0 FAIL**; writes `checks.log` |
| `checks.log`, `checks_run.log` | captured output (`SUMMARY PASS=59 FAIL=0`) |
| `verify4x4.py`, `verify4x4.log` | independent exact arithmetic audit of report 4×4 example |
| `matlib.py`, `explore1.py`, `explore2.py`, `explore3.py` | exploratory float random-block testbed (`NUMERICAL`; 0 violations of `δ²≤αβκ` and domination) |
| `search4x4.py` | search script for small rational 4×4 strict-gap examples (background; superseded by hand-built example in §4.1) |

Run:
```sh
python3 checks.py
```
Requires only Python 3 standard library (`fractions`, `math`, `random`, `os`, `csv`). Every `PROVED` claim in this report is exact algebra or verified by `checks.py`; floating exploratory runs are labelled `NUMERICAL` and are not used as proof.

**Bottom line.** The sharp Hilbert-space cross/leakage bound `δ²≤αβκ` (`PROVED`, equality in scalar blocks) dominates every previous cross-parameter inequality and simplifies the fixed-margin conditional theorem to `κ=O(1/n)` without `α_D`; scalar extremals are classified exactly; the 4×4 strict-gap certificate is repaired with a clean all-rational example and independent exact verification of the earlier working reports numbers. The actual 4D SU(2) Wilson fixed-margin target `δ_j²≤mK_2/n_{j-1}` remains `OPEN` because the all-`f` Wilson/intermediate-law `κ` (or `δ²`) bound is still missing.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
