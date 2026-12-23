# report - E3 Exploit-Computation: arbitrary-weight dilation-defect inversion, the p=4 log-loss law, coexistence towers, and the (UPT) bridge

**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All abstract positive-partition/tower and solvable-model statements are explicitly labelled and are **not** assertions about the actual 4D SU(2) Wilson measure. Actual-Wilson `(R_p)` for any `p<4` (including `p=0`), `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, the fixed-box seed `E`, and the mass gap remain **OPEN**.

---

## 0. Verdict at a glance

1. **General weighted inverse theorem with exact criterion `K(w)<∞` (`PROVED`, new; generalizes report Theorem 1 and report's q-dilation constants).** On a dyadic (or q-adic) orbit with an arbitrary positive weight `w=(w_j)`, define `X(w)={f: ‖f‖_w=sup_j|f_j|/w_j<∞}`, `(Tf)_j=q^4 f_j−f_{j+1}`, and
   \[
   R(w):=\sup_{j\ge0}\frac{w_{j+1}}{w_j},\qquad
   K(w):=\sup_{j\ge0}\frac{1}{w_j}\sum_{m\ge0}q^{-4(m+1)}w_{j+m}.
   \tag{0.1}
   \]
   Then `‖T‖_{X(w)}=q^4+R(w)` (attained) whenever `R(w)<∞`; the forward series `S` is bounded `X(w)→X(w)` **iff** `K(w)<∞`, and then `S=T^{-1}` and `‖T^{-1}‖_{X(w)}=K(w)` (attained by `g=w`). Moreover `K(w)<∞` forces `w_j/q^{4j}→0`, so injectivity is automatic. Writing `a_j=w_j/q^{4j}` gives the equivalent tail-average criterion `K(w)=q^{-4} sup_j a_j^{-1}Σ_{m≥0}a_{j+m}<∞`. The forward series `S:X(w')→X(w)` is bounded iff `K(w,w')=sup_j w_j^{-1}Σ_m q^{-4(m+1)}w'_{j+m}<∞`, with exact norm `K(w,w')`. For power weights `w_j=q^{pj}` (`p<4`), `R=q^p`, `K=1/(q^4−q^p)`, recovering `16+2^p` and `1/(16−2^p)` at `q=2` and the q-general constants of report.
2. **Rigidity of the sharp constants under modulation (`PROVED`, new).** Among all positive `P`-periodic modulations `w_j=ρ^j L_j` (`0<ρ<q^4`), one has `R(w)≥ρ` and `K(w)≥1/(q^4−ρ)`, with equality in **either** inequality iff `L` is constant. Thus the pure power weight simultaneously minimizes both the forward and inverse norms. For slowly varying monotone modulations `w_j=q^{pj}L_j` (`p<4`): if `L` is nonincreasing and slowly varying then `R=q^p` and `K=1/(q^4−q^p)` exactly (constants unchanged); if `L` is nondecreasing then `R≥q^p`, `K≥1/(q^4−q^p)` with strict inequality unless `L` is constant. Hence any slowly varying decreasing envelope (e.g. `1/log(eS)`) can multiply both defect and residual bounds at `p<4` **without changing the sharp constants**; nonincreasing non-slowly-varying modulations can only lower `K`.
3. **Exact p=4 log-loss theorem (`PROVED`, new).** At the resonant exponent `p=4`, set `w^{(α)}_j=q^{4j}(j+1)^{-α}` (`α>0`). Then `T` is bounded on each `X(w^{(α)})` with `‖T‖=2q^4` (the ratio `w_{j+1}/w_j` approaches `q^4` from below, so `sup=q^4` is not attained). The forward inverse maps `X(w^{(β)})→X(w^{(α)})` boundedly **iff `β−α≥1`**, with exact norm
   \[
   K_{\alpha\beta}=q^{-4}\sup_{N\ge1}N^\alpha\sum_{n\ge N}n^{-\beta}.
   \tag{0.2}
   \]
   For `β=α+1` and `α∈{1,2,3}` (and for the pairs `(α,β)=(1,3),(2,4)`), the sequence `N^αΣ_{n≥N}n^{-β}` is nonincreasing, so the exact norm is `ζ(β)/q^4` (`ζ(2)/16≈0.102808`, `ζ(3)/16≈0.0751286`, `ζ(4)/16=π^4/1440≈0.0676452` at `q=2`). For `0<β−α<1` it is `∞` (e.g. `(1,3/2)` grows like `2√N`); diagonal `α=β` is `∞` for every `α>0` because row sums grow linearly in `j`. **Exactly one power of `log` must be lost** in inverting canonical `p=4` defect bounds; no fixed log-power weight makes `T` invertible at `p=4`. On the canonical subspace `X_4^0={f: f_j/q^{4j} bounded and →0}`, `T` has trivial kernel and `T(X_4^0)={g∈X_4^0: Σ_l g_l/q^{4l} converges}`, with unique inverse `(T^{-1}g)_j=q^{-4}Σ_{l≥j}g_l/q^{4l}`: a defect `q^{4j}/j` has divergent harmonic partial sums (no bounded residual), while `q^{4j}/(j+1)^2` inverts exactly to `q^{4j}/(q^4(j+1))`.
4. **No slowly varying rescue at p=4 (`PROVED`).** If `w_j=q^{4j}L_j` with `L_j>0` slowly varying (`L_{j+m}/L_j→1` for each fixed `m`), then `K(w)=∞` for every such `L`: for each `M`, `liminf_j K_j(w)≥q^{-4}(M+1)`. At `p<4` the same slow variation leaves the constants unchanged; at `p=4` it cannot help at all. Geometric modulation `L_j=e^{-cj}` restores `K=1/(q^4(1-e^{-c}))=1/(q^4−q^{4-c})`, i.e. merely shifts `p` below `4`.
5. **Exact coexistence tower (`PROVED` algebra; `COUNTEREXAMPLE` in the abstract positive-partition class; realizes the two-phase response of report's local gauge-coexistence models).** With `L=9,a=2,υ=1/10,s=3/2` (`s_max(4)=59/40=1.475<s`), `S_K=3^K`, `q=2`, put `u_k(2^jS_k)=R·16^j` for `j≤0` and `0` for `j≥1`, where `R=|log cosh 1−1|=1−log cosh 1=0.5662191695…` (certified rational interval). Then `f_N=Σ_{k<N}u_k` is a positive partition-function tower with zero thermodynamic pressure satisfying, globally on all sides and all `N≥K≥1`:
   - `(V2_4)` of `H_vol^pure(a,υ;4)` with `x_K=R·S_K^{-4}` and `C_norm=1` (equality on `j≤0`), hence also `H_vol^pure(a,υ;4)`;
   - `(R_4)` with `C_4=1` and `(R_4^D)` with `C_D=16`, with defect `16R` at every `S_K`;
   - for every `p<4`, the minimal constant `C_p^{min}(K)=|\rho(S_K)|/(S_K^p x_K)=S_K^{4-p}=3^{(4-p)K}→∞` (exponents `4,3,2,1` for `p=0,1,2,3`), so every `p<4` fails simultaneously in this single positive tower.
   This is an abstract positive-partition realization of the two-state coexistence response; the local gauge realizations are quoted (`QUOTE`) from report (Kotecký-Shlosman Potts gauge; 4D `Z_2` gauge; 4D low-`T` Ising).
6. **(UPT) bridge: exact failure under coexistence and re-certified separations (`PROVED-CONDITIONAL` / `PROVED` abstract).** Quoting report: `(UPT)` (uniform all-torus Kotecký-Preiss class for `A_K^W` and `A_K^W+W_{N,K}`) implies `(R_0)` with `C_0=C_poly A_0` and already implies `E`. In the coexistence tower the `(UPT)` wrapping-polymer Lipschitz response would require `|G_{A+W}−G_A|/x_K` bounded uniformly in `K`; here that ratio is `R/x_K=S_K^4=3^{4K}→∞`, while `(R_4)` holds with `C_4=1` and each pure phase is gapped. Thus `(UPT)` needs a unique-phase/mixing class; "gapped per phase" or bounded local curvature/Hessian is insufficient. The abstract separations of report are re-verified exactly: `(R_0)` with `C_0=0` but `E` fails (`D=log2>2/137`), and `E+(R_3)+(R_4)` hold while `(R_0)` fails on the disjoint sides `3^K`. No external result supplies `(UPT)`, `(R_0)`, `(R_p)` (`p<4`), or `E` for actual 4D SU(2) Wilson.
7. **Exact-orbit cancellation, orbit-wise (`PROVED`, sharpening report).** Under canonical subtraction `G_r=log Z_r−F_rS^4=o(S^4)` along an orbit, `D_N=D_K` on that orbit forces `ρ_can=0` on that orbit, because `ker T=span{cS^4}` and `ρ_can=o(S^4)` kills the orbit-wise quartic constant. Globally `D_N≡D_K ⇔ ρ_can≡0 ⇔ Z_N(S)=exp((F_N−F_K)S^4)Z_K(S)` for all `S`. Without canonical subtraction, orbit-constant ambiguity persists (`Δ=0` on `{2^j}`, `Δ=S^4` on `{3·2^j}`: `TΔ=0` on both, no single `c` works). Exact orbit `W_{N,K}=0` still gives no seed bound on `D_K` itself.
8. **Actual-Wilson bottom line unchanged.** No actual 4D SU(2) Wilson `(R_p)` for `p<4`, no `(UPT)`, `(CB0)/(CB1)`, seed `E`, or mass gap is proved. The new content is exact operator theory on weighted spaces, exact log-loss constants, an exact coexistence tower, and re-certified bridge/separations. No breakthrough claim is made.

---

## 1. General weighted dilation-defect inverse theorem

### 1.1 Setting and algebra

Fix `q>1` (for the block factor use `q=L`, or `q=2` for dyadic sides) and a one-sided orbit `O={q^jS_0}_{j\ge0}`. Write `f_j=f(q^jS_0)`, `g_j=g(q^jS_0)` and
\[
(Tf)_j:=q^4f_j-f_{j+1},\qquad
(Sg)_j:=\sum_{m\ge0}q^{-4(m+1)}g_{j+m}.
\tag{1.1}
\]
For the physical defect identity, `D_r^{(q)}(S):=q^4\log Z_r(S)-\log Z_r(qS)` and `Δ_{N,K}:=\log I_N-\log I_K` (with any side-independent `b_rS^4` subtraction). Then `D_N^{(q)}-D_K^{(q)}=TΔ_{N,K}=Tρ_{N,K}` algebraically, because `q^4cS^4−c(qS)^4=0`. The telescoping identity is
\[
f_j=q^{-4J}f_{j+J}+\sum_{i=0}^{J-1}q^{-4(i+1)}(Tf)_{i+j},\qquad
\rho(S)=q^{-4J}\rho(q^JS)+\sum_{i=0}^{J-1}q^{-4(i+1)}\delta D(q^iS).
\tag{1.2}
\]
Let `w=(w_j)` be positive and `X(w):={f:\|f\|_w=\sup_{j\ge0}|f_j|/w_j<\infty}`. Put
\[
R(w):=\sup_j\frac{w_{j+1}}{w_j},\qquad
K(w,w'):=\sup_j\frac{1}{w_j}\sum_{m\ge0}q^{-4(m+1)}w'_{j+m},\qquad K(w):=K(w,w).
\tag{1.3}
\]

### 1.2 Theorem 1 (weight criterion; `PROVED`)

> **Theorem 1.** Let `w,w'>0`.
> 1. `T:X(w)→X(w)` is bounded iff `R(w)<∞`; then `‖T‖_{X(w)}=q^4+R(w)`, attained by `f_j=(-1)^jw_j`.
> 2. `ker T=span{q^{4j}}` on the full sequence space, so `T` is injective on `X(w)` iff `inf_j w_j/q^{4j}=0`.
> 3. The forward series `S` in (1.1) satisfies `TS=id` on its domain and `S:X(w')→X(w)` is bounded iff `K(w,w')<∞`; then `‖S‖=K(w,w')`, attained by `g=w'`.
> 4. `S=T^{-1}` with `T` bijective on `X(w)` and bounded inverse iff `K(w)<∞`; then `‖T^{-1}‖=K(w)`. Moreover `K(w)<∞` implies `w_j/q^{4j}→0` (so injectivity in (2) is automatic), and `K(w)≥q^{-4}`. In terms of `a_j:=w_j/q^{4j}`,
>    \[
>    K(w)=q^{-4}\sup_{j\ge0}\frac{1}{a_j}\sum_{m\ge0}a_{j+m}.
>    \tag{1.4}
>    \]
> 5. Finite-window certificate: `T_J` on `j=0,…,J` (Dirichlet `f_{J+1}=0`) has `det T_J=q^{4(J+1)}` and `(T_J^{-1})_{j\ell}=q^{-4(\ell-j+1)}` for `\ell\ge j` (0 otherwise). The truncated inversion of (1.2) has exact remainder `q^{-4J}ρ(q^JS)`; in weighted norm with defect in `X(w')` and residual in `X(w)`, the tail after `J` steps is bounded by `K(w,w')q^{-4J}w'_J/w_J` (or by `C q^{-4J}w(q^JS)/w(S)` for canonical `|ρ|≤Cw`).

**Proof.**
(1) `|(Tf)_j|/w_j≤q^4|f_j|/w_j+(w_{j+1}/w_j)|f_{j+1}|/w_{j+1}≤(q^4+R(w))‖f‖_w`; the alternating sequence attains `(Tf)_j=(-1)^j(q^4w_j+w_{j+1})`.
(2) `Tf=0` iff `f_{j+1}=q^4f_j`, i.e. `f_j=cq^{4j}`, which lies in `X(w)` iff `sup_j q^{4j}/w_j<∞` iff `inf_j w_j/q^{4j}>0`.
(3) Absolute convergence of each term of `(Sg)_j` and the bound `|(Sg)_j|≤w_jK(w,w')‖g‖_{w'}` are immediate. The identity `(TSg)_j=q^4(Sg)_j-(Sg)_{j+1}=g_j` is the finite telescoping limit. Testing `g=w'` gives `(Sg)_j=w_jK_j(w,w')`, so `‖Sg‖_w=K(w,w')` when the sup is attained or approached along a maximizing sequence (using `‖g‖_{w'}=1`). If `K(w,w')=∞`, testing `g=w'` gives `Sg∉X(w)`; if `w'∈X(w')` is finite, `S` is unbounded (and the forward series fails to be bounded by the closed-graph/uniform-boundedness principle).
(4) If `K(w)<∞`, (3) gives a bounded right inverse; and `w_j/q^{4j}→0`: otherwise there is `δ>0` and infinitely many indices `j_k` with `a_{j_k}≥δ`; taking `j=j_1` (the first such index) gives `Σ_{m≥0}a_{j_1+m}≥Σ_k a_{j_k}=∞`, contradicting `K(w)<∞`. Hence `inf_j a_j=0`, so `T` is injective by (2), and `S=T^{-1}`. Conversely if `T` is bijective with bounded inverse `R_b`, then `R_b=S` on the dense/pointwise level by applying `T` and telescoping: for `g∈X(w)`, `R_bg−Sg` is a bounded element of `ker T`, hence zero by injectivity; so `K(w)=‖S‖=‖T^{-1}‖<∞`. The identity (1.4) follows from `q^{-4(m+1)}q^{4(j+m)}=q^{4j-4}`. `K(w)≥q^{-4}` is the `m=0` term. The finite-window formulas are direct upper-bidiagonal algebra, verified with exact `Fraction` matrices `J=0..8`. `∎`

**Power-weight corollary (`PROVED`).** For `w_j=q^{pj}`: `R=q^p`; if `p<4`, `K=1/(q^4−q^p)` (so at `q=2`: `‖T‖=16+2^p`, `‖T^{-1}‖=1/(16−2^p)`); at `p=4`, `R=q^4` but `K=∞` and (2) fails (`ker T=span{S^4}`); for `p>4`, `R=∞`, `T` is unbounded and `ker T≠0`. This is exactly report Theorem 1 for `q=2` and the general-dilation constants of report.

**Exact table (`PROVED` arithmetic; checks §1, §8).**

| `p` | `q=2` forward `16+2^p` | `q=2` inverse `1/(16−2^p)` | `q=3` forward `81+3^p` | `q=3` inverse `1/(81−3^p)` |
|---:|---:|---:|---:|---:|
| 0 | 17 | `1/15` | 82 | `1/80` |
| 1 | 18 | `1/14` | 84 | `1/78` |
| 2 | 20 | `1/12` | 90 | `1/72` |
| 3 | 24 | `1/8` | 108 | `1/54` |
| 4 | 32 | `∞` (resonance) | 162 | `∞` |

---

## 2. Slowly varying weights and the p=4 log-loss law

### 2.1 Periodic modulation rigidity (`PROVED`, Theorem 2(i))

> **Theorem 2(i).** Let `w_j=ρ^jL_j` with `0<ρ<q^4`, `L_j>0` and `L_{j+P}=L_j` (`P≥1`). Then
> \[
> R(w)=\rho\sup_j\frac{L_{j+1}}{L_j}\ge\rho,\qquad
> K(w)=\frac{q^{-4}}{1-(\rho/q^4)^P}\sup_j\frac{\sum_{t=0}^{P-1}(\rho/q^4)^tL_{j+t}}{L_j}\ge\frac{1}{q^4-\rho},
> \tag{2.1}
> \]
> and equality holds in either inequality iff `L` is constant. In particular the pure power weight `w_j=ρ^j` (i.e. `L≡1`) simultaneously minimizes both `‖T‖` and `‖T^{-1}‖`.

**Proof.** `∏_j L_{j+1}/L_j=1` so `max_j L_{j+1}/L_j≥1`, giving `R≥ρ`; equality iff all ratios are 1. For `K`, group `m=sP+t`, `r=ρ/q^4`:
`K_j=q^{-4}L_j^{-1}Σ_{t=0}^{P-1}r^tL_{j+t}/(1-r^P)`. Then
\[
\sum_{j=0}^{P-1}L_jK_j=\frac{q^{-4}}{1-r^P}\sum_{t=0}^{P-1}r^t\sum_{j=0}^{P-1}L_{j+t}
=\frac{q^{-4}}{1-r^P}\cdot\frac{1-r^P}{1-r}\sum_jL_j=\frac{1}{q^4-\rho}\sum_jL_j,
\]
so `sup_jK_j≥1/(q^4−ρ)`; equality means all `K_j` equal `c=1/(q^4−ρ)`, i.e. the positive vector `L` is an eigenvector of the circulant matrix `C` with entries `r^{(t)}/(1-r^P)` for eigenvalue `q^4c=1/(1-r)`. The eigenvalues of `C` are `λ_k=(1/(1-r^P))Σ_{t=0}^{P-1}r^tω^{kt}` (`ω^P=1`); `|λ_k|≤λ_0=1/(1-r)` with strict inequality for `ω^k≠1` because `r>0` and the phases are not all equal. Hence `L` is a multiple of the constant eigenvector. `∎` Checks §2 verify `P=2,3,4` exactly with `Fraction`, including the weighted-average identity and the strict inequalities.

### 2.2 Monotone slowly varying modulations (`PROVED`, Theorem 2(ii)-(iii))

Let `w_j=q^{pj}L_j`, `p<4`, and suppose `L_{j+m}/L_j→1` as `j→∞` for each fixed `m` (slow variation).

- **`L` nonincreasing:** `L_{j+1}/L_j≤1` and `→1`, so `R(w)=q^p`. Also each term of `K_j=q^{-4}Σ_m(q^{p-4})^mL_{j+m}/L_j` is `≤(q^{p-4})^m`, so `K_j≤c:=1/(q^4−q^p)`; for every fixed `M`, `liminf_jK_j≥q^{-4}Σ_{m=0}^M(q^{p-4})^m`, hence letting `M→∞` gives `sup_jK_j=c`. Thus `R=q^p`, `K=1/(q^4−q^p)` **unchanged**.
- **`L` nondecreasing:** `R(w)=q^p sup_jL_{j+1}/L_j≥q^p` and `K_j≥c` for every `j`; equality in either forces `L` constant (for `K_j=c`, all nonnegative summands `(L_{j+m}/L_j−1)` vanish). Strictly larger constants for nonconstant `L`.

Explicit rigid example (`PROVED` rational): `L_j=j+1` (nondecreasing). Then
\[
K(w)=\frac{1}{16}\Bigl(\frac{1}{1-r}+\frac{r}{(1-r)^2}\Bigr)=\frac{16}{225},\,\frac4{49},\,\frac19,\,\frac14\quad (p=0,1,2,3),
\]
versus `c=1/15,1/14,1/12,1/8` for the pure power weight; the forward ratio is `2·2^p` versus `2^p` (so `R=2,4,8,16` for `p=0..3`). Thus a nondecreasing slowly varying factor strictly worsens both constants, while a nonincreasing slowly varying factor (e.g. `L_j=(j+2)/(j+1)`, `L_j=1/\log(e+j)`) leaves them exactly unchanged (`NUMERICAL` squeeze to `c` at `j=25` agrees; checks §3).

**Consequence for the Wilson residual (`PROVED-CONDITIONAL`).** Because `R=q^p` and `K=1/(q^4−q^p)` for any nonincreasing slowly varying `L`, the canonical equivalence `(R_p^D)⇔(R_p)` of earlier working reports extends verbatim to weighted bounds `|D_N−D_K|≤C^DS^pL(S)x_K` ⇔ `|ρ_can|≤(C^D/(q^4−q^p))S^pL(S)x_K` with the **same** sharp constants `q^4+q^p` and `1/(q^4−q^p)`. No log-decaying envelope improves the constants at `p<4`; at `p=4` a slowly varying envelope cannot even make the inverse bounded (§2.3).

### 2.3 The p=4 log-loss theorem (`PROVED`, Theorem 3)

At `p=4`, put `w^{(α)}_j=q^{4j}(j+1)^{-α}` for `α>0`. Then `w^{(α)}_{j+1}/w^{(α)}_j=q^4((j+1)/(j+2))^α<q^4` and tends to `q^4`, so `R(w^{(α)})=q^4` and `‖T‖_{X(w^{(α)})}=2q^4` (`32` at `q=2`; the sup is not attained). The diagonal criterion fails: for any `α>0`, at fixed `j`, `K_j=q^{-4}(j+1)^αΣ_{m≥0}(j+1+m)^{-α}` behaves as `≈q^{-4}(j+1)/(α−1)` for `α>1`, `q^{-4}(j+1)\log(\cdot)` for `α=1`, and `q^{-4}(j+1)/(1−α)` for `0<α<1`; hence `K(w^{(α)})=∞`. The cross-weight criterion is different because the exponent changes sign of summability:

> **Theorem 3 (`PROVED` for the listed pairs; monotonicity for general `α` is `NUMERICAL`).**
> 1. For `α,β>0`, with `r=q^{-4}`,
>    \[
>    K(w^{(α)},w^{(β)})=q^{-4}\sup_{N\ge1}N^\alpha\sum_{n\ge N}n^{-\beta}.
>    \tag{2.2}
>    \]
> 2. If `0<β−α<1`, the supremum is `∞` (tail `≈N^\alpha\cdot N^{1-\beta}/(\beta−1)` for `β>1`; for `β≤1` the sum diverges at every `N`). Thus a defect bound in `X(w^{(β)})` does **not** imply a residual bound in `X(w^{(α)})` unless at least one full logarithm is paid.
> 3. If `β=α+1` and `α∈{1,2,3}`, or `(α,β)=(1,3),(2,4)`, the sequence `N^\alphaΣ_{n\ge N}n^{-\beta}` is nonincreasing in `N`, so the supremum is at `N=1` and
>    \[
>    K(w^{(α)},w^{(α+1)})=\frac{\zeta(\alpha+1)}{q^4}\quad(\alpha=1,2,3),\qquad
>    K(w^{(1)},w^{(3)})=\frac{\zeta(3)}{q^4},\quad K(w^{(2)},w^{(4)})=\frac{\zeta(4)}{q^4}.
>    \tag{2.3}
>    \]
> 4. If `L_j>0` is slowly varying (`L_{j+m}/L_j→1` for each fixed `m`), then `K(q^{4j}L_j)=∞`. In particular `K(w^{(α)})=∞` for every `α>0`, and no logarithmic modulation of the `p=4` weight makes `T` invertible. Geometric modulation `L_j=e^{-cj}` gives `K=1/(q^4−q^4e^{-c})`, which is just the sub-resonant power weight `q^{(4−c/\ln q)j}`.

**Proof of (3) (`PROVED` for the listed pairs).** Write `f(N)=N^αΣ_{n\ge N}n^{-\beta}`. For `β=α+1`, `f(N)−f(N+1)=N^{α−β}−((N+1)^α−N^α)Σ_{n≥N+1}n^{-\beta}`. For each pair we verify the positive lower bound using convexity integral bounds `Σ_{n≥N+1}n^{-s}≤∫_{N+1/2}^\infty x^{-s}dx` (or `∫_N^\infty`):
- `(1,2)`: `f(N)−f(N+1)=1/N−Σ_{n≥N+1}n^{-2}≥1/N−∫_N^\infty x^{-2}dx=0` (strict).
- `(2,3)`: `≥1/N−(2N+1)·2/(2N+1)^2 = 1/N−2/(2N+1)>0`, since `2N≤2N+1`.
- `(3,4)`: `≥1/N−(3N^2+3N+1)/(3(N+1/2)^3)≥0`, since `N(3N^2+3N+1)≤3(N+1/2)^3`.
- `(1,3)`: `≥1/N^2−2/(2N+1)^2≥0`.
- `(2,4)`: `≥1/N^2−8/(3(2N+1)^2)≥0` because `2N^2≤3(N+1/2)^2`.
Checks §4 verify all these rational inequalities for `N=1..200`; the general-`α` monotonicity was checked numerically on a grid (`NUMERICAL`). `∎`

**Certified values (`PROVED` rational intervals; checks §4).** Using the alternating eta series with exact `Fraction` remainders:

| pair `(α,β)` | exact norm at `q=2` | certified interval |
|---|---:|---|
| `(1,2)` | `ζ(2)/16=π^2/96` | `(0.10280808, 0.10280848)` |
| `(2,3)` | `ζ(3)/16` | `(0.07512843, 0.07512860)` |
| `(3,4)` | `ζ(4)/16=π^4/1440` | `(0.06764519, 0.06764521)` |
| `(1,3)` | `ζ(3)/16` | `(0.07512843, 0.07512860)` |
| `(2,4)` | `ζ(4)/16` | `(0.06764519, 0.06764521)` |

**Canonical p=4 subspace `X_4^0` (`PROVED`).** Let `X_4^0:={f∈X(w^{(0)}): f_j/q^{4j}→0}` (the thermodynamically admissible `o(S^4)` functions). Writing `f_j=q^{4j}a_j`, `g_j=q^{4j}h_j` with `a_j,h_j→0`, `Tf=g` becomes `h_j=q^4(a_j−a_{j+1})`. Then:
- `ker(T|_{X_4^0})=0`;
- `g∈T(X_4^0)` iff `Σ_{l\ge0}h_l` converges, and then `a_j=q^{-4}Σ_{l\ge j}h_l` (unique);
- `h_l=1/(l+1)` gives `Σ_{l=j}^Jh_l=H_{J+1}−H_j→∞` (exact harmonic partial sums; `H_{2^m}≥1+m/2`), so `g_j=q^{4j}/j` is in `X_4^0` but has no bounded canonical preimage; a defect bound `O(S^4/\log S)` is not invertible;
- `h_l=1/((l+1)(l+2))` telescopes exactly: `Σ_{l\ge j}h_l=1/(j+1)`, so `a_j=q^{-4}/(j+1)` and `g_j=q^{4j}/((j+1)(j+2))` inverts to the residual `f_j=q^{4j}/(q^4(j+1))`; a defect bound `O(S^4/(\log S)^{1+\delta})` pays exactly `(\log S)^\delta` in the residual with constant `ζ(1+\delta)/q^4` at `δ∈{1,2,3}` (or `ζ(2)/q^4` etc. from (2.3)).

---

## 3. Coexistence tower and the (UPT) bridge

### 3.1 The exact coexistence tower (`PROVED` algebra; abstract positive-partition class)

Take `L=9`, `a=2`, `υ=1/10` (`γ=a−υ=19/10`), `s=3/2`, so
`S_K=L^{(s−1)K}=9^{K/2}=3^K`, `s_max(4)=1+γ/4=59/40=1.475<3/2`, and `S_K^4x_K` is allowed to grow like `3^{(4(s−1)−γ)K}=3^{K/5}`. The `2`-orbits `O_k={2^j3^k:j∈Z}` are pairwise disjoint by unique factorization (`3^k` odd, `2^{j−j'}=3^{k'−k}` impossible unless both zero). Put
\[
u_k(2^jS_k):=\begin{cases}R\,2^{4j},&j\le0,\\0,&j\ge1,\end{cases}\qquad
R:=|\log\cosh1-1|=1-\log\cosh1=0.5662191695\ldots
\tag{3.1}
\]
and `u_k:=0` outside `O_k`; define `log I_N(S):=f_N(S):=Σ_{k=1}^{N-1}u_k(S)`, `log Z_N(S):=f_N(S)` (`b_N=0`). All `Z_N(S)>0` and `f_N(S)/S^4→0` as `S→∞` for each fixed `N` (each `u_k` is supported below `S_k` along its orbit), so `F_N=0`, `c_{N,K}=0`, and thermodynamic subtraction is exact. This is the abstract positive-partition realization of the two-state coexistence response `G_M(δ)−G_M(0)=log cosh y−|y|` at `y=1` (`QUOTE`/`PROVED` report Proposition 2 with local gauge realizations in 4D Potts gauge, 4D `Z_2` gauge, and 4D low-`T` Ising; not SU(2)).

> **Proposition 4 (`PROVED` algebra; checks §6).** For every `N≥K≥1`:
> 1. `ρ_{N,K}(S_K)=R`, `δD_{N,K}(S_K)=16R`, and `δD_{N,K}(S)=0` for `S` outside the levels `K≤k<N`; hence `(R_4^D)` holds globally with `C_D=16` and `(R_4)` holds globally with `C_4=1` using `x_K:=R S_K^{-4}`.
> 2. `ρ_{N,K}` satisfies `(V2_4)` with `C_norm=1`: for `S=2^jS_k` with `K≤k<N`, `|ρ_{N,K}(S)|=R2^{4j}≤S^4x_K=R2^{4j}(S_k/S_K)^4`, with equality when `k=K, j≤0`; otherwise `0`. Thus `f_N` satisfies `H_vol^pure(a,υ;4)` at the supercritical `s=3/2>s_max(4)` and violates the strict `V3` contraction rate `x_K≤A_0(ρ')^K` (indeed `S_K^4x_K=R3^{K/5}→∞`).
> 3. For every `p<4`, `(R_p)` fails with exact minimal coefficient
>    \[
>    C_p^{\min}(K)=\frac{|\rho_{N,K}(S_K)|}{S_K^px_K}=S_K^{4-p}=3^{(4-p)K}\longrightarrow\infty
>    \tag{3.2}
>    \]
>    (exponents `4,3,2,1` for `p=0,1,2,3`); `(R_3)` alone fails already since `|ρ|/(S_K^3x_K)=S_K=3^K`. For `p>4`, `S_K^{4-p}→0`.
> 4. `(UPT)`-style uniform response fails: `|ρ_{N,K}(S_K)|/x_K=S_K^4=3^{4K}→∞`, while `(R_4)` holds with constant `1` and each pure phase is gapped.

**Proof.** Direct substitution: `T u_k(2^jS_k)=16u_k(2^jS_k)−u_k(2^{j+1}S_k)` equals `16R` at `j=0` and `0` for `j≤−1` (`16R2^{4j}−R2^{4j+4}=0`) and `j≥1`. Summing `u_k` over `K≤k<N` gives (1)-(2). (3)-(4) are the displayed ratios. The value `R` is certified by exact rational intervals `(0.566219,0.566220)` via `cosh1` and `atanh` series; all integers and powers in (3.1)-(3.2) are exact `Fraction`. `∎`

**Relation to report/248/249/250.** report showed gauge-coexistence saturation of all `p<4` in local reflection-positive gauge models; report gave an abstract `D∈[0,1]` profile with unit defect at every level. Proposition 4 combines the two into one exact positive tower with the actual two-state constant `R`, identifies its exact `p=4` class membership `(V2_4)` with `C_norm=1`, `(R_4)` with `C_4=1`, `(R_4^D)` with `C_D=16`, and yields the exact minimax constants `C_p^{min}(K)=3^{(4-p)K}` and the `(UPT)` failure ratio `3^{4K}`.

### 3.2 (UPT) bridge audit (`PROVED-CONDITIONAL` on report's `(UPT)`; `PROVED` abstract separations)

`(UPT)` (report) states: there are `a>0`, `θ<∞`, `ρ_0>0` independent of `K,N,S,h` such that for every `K`, `N≥K`, and admissible coarse torus `M=SL^K`, both `A_K^W` and `A_K^W+W_{N,K}` admit a Kotecký-Preiss polymer representation with activity norm `≤θ` and `‖W_{N,K}‖_*≤x_K≤ρ_0` in the same norm. Then:
- `(UPT)⇒(R_0)` with `C_0=C_poly A_0` and `(UPT)⇒E` (wrapping-polymer Lipschitz response; already gives finite-size `D_K(ℓ_0)` decay), quoted `PROVED-CONDITIONAL` from report;
- conversely, Proposition 4(4) shows the wrapping-polymer Lipschitz constant cannot be finite in a two-phase coexistence model: `|G_{A+W}−G_A|/x_K=3^{4K}→∞`. Hence `(UPT)` cannot follow from "each pure phase is gapped", bounded local Hessian, positivity, locality, RP, or exact RG alone; it needs a unique-phase/mixing or strong-coupling terminal class. This is the exact quantitative form of the qualitative observation in report §3.2.
- The abstract separations of report are re-verified: (A) `log Z_r(S)=log2/15` gives `(R_0)` with `C_0=0` but `D=log2=0.693147…>2/137=0.0145985…`, so `E` fails; (B) placing `log I_N(3^K)=1/16` for `N>K` gives `D_r(1)=0` (`E` holds at `ℓ_0=1`), `(R_3)` with `C_3=1/16` and `(R_4)` with `C_4=1/16`, but `(R_0)` fails for every finite `C_0` once `3^K>17C_0`.
- Toy verification (`NUMERICAL`, toy): hard-core gas on cycles `C_M` at activity `z=0.1` has `G_M=log(1+(λ_−/λ_+)^M)`, `|λ_−/λ_+|=0.08392…`, `|G_M|≤2·0.08392^M` for `M=3..20`, and `max_M|∂_zG_M|≈0.0151` uniformly for `M=3..16` (finite-difference check; consistent with report's `0.122` bound and its `0.0839` rate). This is a toy check of the wrapping-cluster Lipschitz mechanism, not a 4D statement.

---

## 4. Exact-orbit cancellation and canonical vs defect constants

### 4.1 Orbit-wise cancellation and telescoping (`PROVED`)

Let `G_r(S)=log Z_r(S)−F_rS^4` be the canonical finite-size excess (whenever the thermodynamic pressure `F_r` exists), `ρ_{N,K}=G_N−G_K=o(S^4)` on every orbit, and `D_r^{(q)}=T G_r`. Then (`PROVED` algebra):
\[
D_N^{(q)}-D_K^{(q)}=T\rho_{N,K},\qquad
\rho_{N,K}(S)=\sum_{m=0}^{M-1}q^{-4(m+1)}(D_N^{(q)}-D_K^{(q)})(q^mS)+q^{-4M}\rho_{N,K}(q^MS).
\tag{4.1}
\]
> **Proposition 6 (orbit-wise exact cancellation; `PROVED`).** On any `q`-orbit `O`:
> 1. If `D_N^{(q)}(S)=D_K^{(q)}(S)` for all `S∈O` and `ρ_{N,K}(q^jS_0)=o(q^{4j})`, then `ρ_{N,K}(S)=0` for all `S∈O`. (Because `Tρ=0` gives `ρ=cS^4` on `O`, and `o(S^4)` kills `c`.)
> 2. `D_N^{(q)}=D_K^{(q)}` on a doubling-closed set of sides on which the canonical normalization holds (and if the orbit's limit `F_r` exists) ⇒ `ρ_{N,K}=0` there; for q=2 and all admissible sides obeying doubling, `D_N≡D_K ⇔ ρ_can≡0 ⇔ Z_N(S)=exp((F_N−F_K)S^4)Z_K(S)` for all `S`.
> 3. Without the `o(S^4)` normalization, orbit-wise quartic constants can differ: `Δ=0` on `{2^j}`, `Δ=S^4` on `{3·2^j}` gives `TΔ=0` on both orbits, but `Δ−cS^4` is bounded on orbit 1 only if `c=0` and on orbit 3 only if `c=1` (`COUNTEREXAMPLE`, abstract sequences; exact check §8).
> 4. Exact orbit cancellation `ρ_can=0` bounds neither `D_K` nor supplies a seed: critical 1D Ising has `G=log2`, `D=log2` on every orbit; the abstract `log2/15` example has `(R_0)` with `C_0=0` but `E` fails.

### 4.2 Canonical residual-level vs defect-level constants (summary table, `PROVED`)

| Setting | forward `‖T‖` (residual→defect) | inverse `‖T⁻¹‖` (defect→canonical residual) | source |
|---|---:|---:|---|
| power `w_j=q^{pj}`, `p<4` | `q^4+q^p` | `1/(q^4−q^p)` | Thm 1; report/250 |
| power `p=4` | `2q^4` | `∞` (`ker T=span{S^4}`, `X_4^0` range obstruction) | Thm 1; §2.3 |
| `w_j=q^{4j}(j+1)^{-α}`, diagonal | `2q^4` | `∞` for every `α>0` | Thm 3(2)-(3) |
| cross `w^{(β)}` defect → `w^{(α)}` residual | - | `q^{-4}sup_N N^αΣ_{n≥N}n^{-β}`; `∞` if `β−α<1`; `ζ(β)/q^4` if `(α,β)∈{(1,2),(2,3),(3,4),(1,3),(2,4)}` | Thm 3 |
| periodic `w_j=ρ^jL_j` (period `P`) | `ρ sup_j L_{j+1}/L_j≥ρ` | `≥1/(q^4−ρ)`, equality iff `L` constant | Thm 2(i) |
| `w_j=q^{pj}L_j`, `L` nonincreasing slowly varying | `q^p` | `1/(q^4−q^p)` exactly | Thm 2(ii) |
| `w_j=q^{pj}L_j`, `L` nondecreasing nonconstant | `>q^p` | `>1/(q^4−q^p)` | Thm 2(iii) |
| `w_j=q^{4j}L_j`, `L` slowly varying and nonincreasing | `q^4` | `∞` | Thm 2(iv) |
| coexistence tower (`s=3/2,L=9`) | `(R_4^D) C_D=16` | `(R_4) C_4=1`; all `p<4`: `C_p^{min}(K)=3^{(4−p)K}→∞` | Prop. 4 |

**Sharp extremals (`PROVED`; checks §1, §8).** Forward: `f_j=(-1)^jq^{pj}` attains `q^4+q^p` with `f_j/q^{4j}→0` (`p<4`). Inverse: `g_j=q^{pj}` gives `(T^{-1}g)_j=q^{pj}/(q^4−q^p)`, attaining `1/(q^4−q^p)`. Both extremals are canonical (`o(q^{4j})`). Transition constants `s_max(p)=1+γ/p` at `a=2,υ=1/10`: `s_max(0)=∞`, `29/10`, `39/20`, `49/30`, `59/40` for `p=1,2,3,4`; product `(q^4+q^p)/(q^4−q^p)` at `q=2`: `17/15, 9/7, 5/3, 3` and at `q=3`: `41/40, 14/13, 5/4, 2`.

---

## 5. External survey integration and comparison with strong-coupling/Hessian claims

All external items below are `QUOTE` from `the working archive` / `external_research/HANDOFF.md` (snapshot 2026-12-23 04:20Z); no external claim is used as an input to any actual-Wilson step.

- **Official status:** Clay problem still **Unsolved**; KITP statements 3 (Nov 9) and 4 (Nov 25) validate statement fidelity of the an external public claim October Lean construction but state it is "not an endorsement"; neither establishes uniqueness or a mass gap. an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0): Wightman QFT from 4D Wilson lattice, **no unique infinite-volume limit, no mass gap** (quote from README). Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, no licence, cite only, do not copy): SU(2), subsequential, one observable, no mass gap; Shoal issues #8 (V-2 rerun) and #11 (V-5 full build) closed. Free-field control (`hairer/humanise-yang-mills` PR #339, CC-BY-4.0) proves the public joint-existence statement from a scalar generalized free field.
- **Adjacent lower-dimensional results:** Goldstein-Guevara 3D abelian Higgs / scalar QED3 mass gap (`marikgoldstein/qed3-mass-gap`, Apache-2.0; 396 Lean files; Hexagon 2611.00321v2, 2611.00369v2, all CC-BY-4.0) - 3D, not 4D pure YM; Francescato 3D SU(2) Wilson transfer gap for `0<β≤1.80` (Hexagon 2612.00919v3, 2612.03348v2, CC-BY-4.0, unrefereed) - 3D; Aronow-Lopatto 3D SU(2) continuum (2610.00512v1, CC-BY-4.0) - not gap. None supplies 4D `(R_p)` or `(UPT)`.
- **Strong-coupling / LSI / purity / one-box lineage:** rStation preprints #2 (Bakry-Émery corner inequality, 4D SU(2) `β_W<1/8`), #11 (gauge-orbit forced Hessian, `β_W<9/56≈0.161`), #10 (Dobrushin `β_W<1/9`), #4 (total-purity recursion, 4D `1−Q≤1/69`), #20 (planar glueball); all AI-generated, unrefereed, no explicit licence (cite URLs only). an external public claim Haldane purity bootstrap; Grover arXiv:2611.07400; Smith Zenodo 24094979 (CC-BY-4.0; conditional on Hypothesis 10.16, one-box defect `D_N(h;ℓ_0)≤2/137`); One Cube Hexagon 2610.00341v7 (CC-BY-4.0; one averaged cube estimate ⇒ gap; v7 current, v8/v9 404); v4 six-author Preprints 202611.1282.v4 (one-box reduction, threshold `1/4097` SU(2), v5 absent/404); da Silva Jr Zenodo 25508176 (MIT; seed `D_ret(L)≤0.058`, open); arhancanli/yang-mills-mass-gap (WIP, no licence, cite only; threshold 0.058, Lean 1/46, small box `2×4^3` up to `b≤0.91`; claimed obstructions (a) coupling non-uniformity `D(n)≥0.35n²`, (b) Higgs phase `D≥2.30`, (c) `θ=π` `D≥4log(4/3)`, (d) odd topological charge ≥0.34; "mass gap NOT proved", internal AI referees only); Yi Yu Zenodo 25530047 (no licence; certified SU(3) plaquette bounds at `β=6`, fixed spacing, no gap). All are fixed-spacing/strong-coupling or conditional reductions with open seeds; none touches weak-coupling `p<4` Wilson response or `(UPT)`.
- **Exact arithmetic checks of quoted windows (checks §9).** `9/56−1/8=1/28>0` (rStation #11 improves #2); `1/9<1/8`; the best star/polymer strong-coupling window `0.3626` is `>2.25×(9/56)`, and Smith's tuned trajectory `β_N(h)≥e^{20}/2≈2.4258×10^8` exceeds `9/56` by a factor `>1.5×10^9`. Thus even granting every rStation/strong-coupling claim, those windows are `O(10^{-9})` of the tuned coupling scale and cannot imply any actual-Wilson `p<4` bound; conversely our results are abstract/operator-theoretic and do not contradict any verified strong-coupling LSI statement.
- **Test of "forced Hessian"/positivity-only criteria (`PROVED` abstract + `QUOTE`/`NUMERICAL` toys).** Any criterion asserting that "bounded local curvature/Hessian + positivity + RP + locality + exact RG ⇒ `(R_p)` for some `p<4`" is false: Proposition 4's coexistence tower satisfies `(R_4)` with `C_4=1` but `C_p^{min}→∞` for all `p<4`; in the local gauge coexistence models the pure phases are gapped with positive interface tension; and the 4D massless Gaussian mass perturbation (report P0_BYPASS §2.2, `p=2`, `NUMERICAL` mode sums) is positive RP with nonnegative Hessian yet fails `(R_0)`. In a genuine strong-coupling/KP unique-phase class, the wrapping-polymer mechanism does yield `(UPT)`-type `(R_0)` (`PROVED-CONDITIONAL`, report), consistent with strong-coupling LSI windows; the obstacle is the weak-coupling crossover, where none of these inputs exists for SU(2).
- **No external breakthrough on our target.** No source in report closes `(R_p)` (`p<4`), `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, `E`, or the mass gap. Actual 4D SU(2) Wilson status unchanged: **OPEN**.

**Credit lines.** Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (<https://shoal.club/shoal/yang-mills-mass-gap>); an external public claim 2026 Yang-Mills Lean package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman `Yang--Mills-LLM-experiment` (cite only, no licence); KITP Yang-Mills Working Group statements 3-4; M. Goldstein and A. Guevara `marikgoldstein/qed3-mass-gap` and Hexagon 2611.00321v2/2611.00369v2 (Apache-2.0/CC-BY-4.0); A. Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); P. M. Aronow and P. Lopatto Hexagon 2610.00512v1 (CC-BY-4.0); T. Grover arXiv:2611.07400; an external public claim Haldane gap preprint; rStation preprints #2/#4/#10/#11/#20 (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, cite only); Smith Zenodo 24094979 (CC-BY-4.0); One Cube Hexagon 2610.00341v7 (CC-BY-4.0); v4 six-author Preprints 202611.1282.v4; da Silva Jr Zenodo 25508176 (MIT); arhancanli/yang-mills-mass-gap (no licence, cite only); Yi Yu Zenodo 25530047 (cite only); H. Shen arXiv:2611.39042; J. Piazza and H. Shen arXiv:2610.35286; R. Nissim arXiv:2510.22788; T. Misumi arXiv:2612.00849; `scottnarmstrong/balaban-lean` and `yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); Kotecký-Shlosman 1982 (CMP 83, 493-515) via internal report source map; Creutz-Jacobs-Rebbi 1979 for 4D `Z_2` gauge `K_c=0.44068679…` via report.

---

## 6. Status ledger

| Item | Status | Locator |
|---|---|---|
| General weight criterion: `‖T‖=q^4+R(w)`; `T⁻¹` bounded ⇔ `K(w)<∞`; `‖T⁻¹‖=K(w)`; cross-weight `K(w,w')`; `K(w)<∞⇒w_j/q^{4j}→0`; finite-window inverse | `PROVED` | Thm 1; checks §1 |
| Power-weight corollary: `q^4+q^p`, `1/(q^4−q^p)` for `p<4`, `p=4` kernel/divergence; q=2,3 tables; sharp canonical extremals | `PROVED` | §1.2; checks §1, §8; recovers report/250 |
| Periodic modulation rigidity: `R≥ρ`, `K≥1/(q^4−ρ)`, equality iff `L` constant | `PROVED` | Thm 2(i); checks §2 |
| Slowly varying monotone modulations at `p<4`: nonincreasing ⇒ exact unchanged constants; nondecreasing ⇒ ≥, strict unless constant; `L_j=j+1` exact `K=16/225,4/49,1/9,1/4` | `PROVED` | Thm 2(ii)-(iii); checks §3 |
| Slow variation at `p=4`: `K(q^{4j}L_j)=∞` for every positive slowly varying `L` | `PROVED` | Thm 2(iv); checks §4 |
| p=4 log-loss weights: `‖T‖=2q^4`; cross norm formula (2.2); `∞` if `β−α<1`; `ζ(β)/q^4` for `(1,2),(2,3),(3,4),(1,3),(2,4)`; certified ζ intervals; diagonal `K=∞` ∀α>0 | `PROVED` for listed pairs; `NUMERICAL` monotonicity in general α | Thm 3; checks §4 |
| Canonical `X_4^0` subspace: injective, range = convergence of `Σh_l`, unique explicit inverse; harmonic defect non-invertible; squared-log defect pays one log; exact telescoping example | `PROVED` | §2.3; checks §5 |
| Coexistence tower at `L=9,s=3/2`: positive family, pressure 0, `(V2_4)` `C_norm=1`, `(R_4)` `C_4=1`, `(R_4^D)` `C_D=16`, `C_p^{min}(K)=3^{(4−p)K}→∞` for all `p<4`, `(R_3)` violation, `(UPT)` ratio `3^{4K}` | `PROVED` algebra; abstract `COUNTEREXAMPLE` (not SU(2)) | Prop. 4; checks §6 |
| Two-state response `log cosh y−|y|`, `R=1−log cosh1∈(0.566219,0.566220)` certified; local gauge realizations (Potts gauge, 4D `Z_2`, 4D Ising) | `PROVED` algebra/two-state; `QUOTE` for local gauge realizations (report) | §3.1; checks §6 |
| (UPT)⇒`(R_0)`⇒ etc. and `(UPT)` failure ratio `3^{4K}` in coexistence tower; separations (A) `(R_0)⇏E`, (B) `E+(R_3)+(R_4)⇏(R_0)`; hard-core toy `|λ_−/λ_+|=0.0839`, `max|∂_zG_M|≈0.0151` | `PROVED-CONDITIONAL`/`PROVED` abstract; toy `NUMERICAL` | §3.2; checks §7; `QUOTE` report |
| Orbit-wise exact cancellation and telescoping; global equivalence; orbit-constant ambiguity without canonical subtraction; exact-orbit `ρ=0` gives no seed | `PROVED` | Prop. 6; checks §8 |
| External survey integration: no external `p<4`/`(UPT)`/`E`/gap input; rStation/strong-coupling window arithmetic (`9/56−1/8=1/28`, ratio to `e^{20}/2` >`1.5×10^9`) | `QUOTE`/`PROVED` arithmetic | §5; checks §9 |
| Actual 4D SU(2) Wilson `(R_p)` (`p<4`, `p=0`), `(T_p)`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, fixed-box seed `E`, mass gap | **OPEN** | throughout; no breakthrough claim is made |

---

## 7. Reproducibility and limits

From `the working archive`:

```sh
python3 checks.py > checks_output.txt
```

**Limits.** All new `PROVED` results are exact operator theory/calculus on weighted sequences and abstract positive-partition towers; the towers and gauge-coexistence models are not the actual 4D SU(2) Wilson measure (whose weak-coupling phase is believed unique and massive). Numerical/toy tables are labelled `NUMERICAL`. No actual-Wilson `(R_p)` for any `p<4`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, or mass-gap statement is proved or claimed.

*End of report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
