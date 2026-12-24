# earlier report (Campaign C25 / P1): Sharp finite-n all-chaos compressed-SDPI theorem via an exact cyclic-chain variance bootstrap

**Wave:** report · **Slot:** earlier report · **Role:** C25 Proof/Breach 1 (moonshot alternate frameworks)
**Method chosen:** exact transfer-chain / block-factorization bootstrap for the Wall-II block-averaging covariance problem (an independent finite-state proof from scratch, not a new survey).

---

## 0. Result at a glance

1. **Main theorem (`PROVED`, exact model class).** In the 1D product-Gaussian block-averaging testbed with fine torus `M=2L`, blocks `{2y,2y+1}`, coarse cube size `n≥2`, fine cube size `n'=2n`, and legal torus `L≥2n`, every chaos order `m≥1` and every Wick-occupation fiber `β` (`|β|=m`) has exact compressed-SDPI constant
   \[
   \kappa_\beta=1-\frac{1}{E_p[C]\,E_p[1/C]},\qquad C=\#\{x\in\mathbb Z_{2L} : V_x\cap \operatorname{supp}\alpha\neq\varnothing\},
   \]
   and satisfies the **sharp finite-\(n\) bound**
   \[
   \boxed{\ \kappa_\beta\le \frac{1}{8(n+1)^2-1}=\frac{1}{2(n'+2)^2-1}.\ }
   \]
   Equality holds iff `m=2` and the two quanta occupy two adjacent blocks (one each), up to translation; hence
   \[
   \sup_{m,\beta}\kappa_\beta=\frac{1}{8(n+1)^2-1},\qquad
   n'^2\sup_{m,\beta}\kappa_\beta=\frac{4n^2}{8(n+1)^2-1}\longrightarrow\frac12 .
   \]
   This closes the earlier report all-chaos extremum conjecture, the residual Lemma L of earlier report, and the finite-\(n\) sharp constant left `OPEN` after earlier report's leading \(1/(2n'^2)\) theorem. (earlier report's legal window \(L\ge 2n+4\) is a subset of the present \(L\ge 2n\).)

2. **Complete proof structure (`PROVED` here).** The proof has four short independent lemmas: (i) exact support-chain telescoping identities
   \[
   C=2L-X\quad\text{(cyclic residual)},\qquad
   C=2n+2D+b_r-a_1-X\quad\text{(path residual)},
   \]
   with \(X\) the number of adjacent `L->R` state transitions on capped gaps; (ii) variance bounds `Var(X)≤3e/16` and `Var(T−X)≤1/2+3e/16` (or `≤1/2` for a two-block path) from a finite-state cycle; (iii) the convexity identity `E[C]E[1/C] ≤ 1+Var(C)/c_min²`; (iv) three elementary rational inequalities checked for all `n≥2`, `r≥2`, `e≥1`. Single-cluster and deterministic-cut components are then combined using the exact subadditivity `P(X+Y)≤max(P(X),P(Y))`.

3. **Certified computation (`PROVED` finite exact arithmetic).** `the working archive report/checks.py` (pure Python 3 stdlib, deterministic `Fraction`, reads no files) gives **`checks.log`: 12701 PASS / 0 FAIL**. It includes exhaustive exact sector enumeration for `(n,L)=(2,8),(3,6),(2,6),(2,4),(2,5)` with `m≤4` (max `P=71/70` at `n=2` and `127/126` at `n=3`, attained only at adjacent single-quantum pairs), all single-quantum support subsets for `L≤8` at `n=2` and `L=6,7` at `n=3`, exact `B`-state checks, cyclic/path formula checks, variance-bound checks, and adjacent-formula checks `n=2..11`.

4. **Exact obstruction to direct 4D-Wilson extrapolation (`COUNTEREXAMPLE` for the general RP class; actual Wilson `OPEN`).** The sharp 1D constant is special to product-site independence and the 1D support cycle: the reflection-positive generalized Gaussian family (earlier report/earlier report) has persistent leakage
   \[
   \kappa(\rho,a)=\frac{a^2(1-\rho)^2(1+2a)}
   {(1+a(2-\rho))(1+a(2-\rho)+2a^2(1-\rho))},\qquad
   \kappa(1/16,1)=\frac{675}{3619}=0.186516\ldots,
   \]
   which exceeds the sharp `n=2` value `1/71=0.014085` by `13.24x` and exceeds even the leading `1/(2n'^2)` bound for every `n≥2`. Thus no argument using only reflection positivity, Gaussianity, and block averaging can supply the 1D sharp constant; actual 4D SU(2) Wilson SDPI/coherence constants remain `OPEN`.

5. **Consumer bridge.** The exact finite-\(n\) value improves the certified 1D benchmark used in C10/C12/C14 SDPI arithmetic: at `n'=4` the bound improves from `1/32` to `1/71` (ratio `32/71`), at `n'=6` from `1/72` to `1/127`, at `n'=8` from `1/128` to `1/199`, and asymptotically gives the exact `K_1=1/2` leading constant with the exact finite-size correction `1/[2(n'+2)^2−1]`. It closes the sharp finite-`n` branch of the Wall-II Gaussian SDPI dictionary, but gives no actual Wilson estimate.

---

## 1. Setup and self-contained reduction

Fix fine cycle length `M=2L`, blocks `B_y={2y,2y+1}`, `y∈Z_L`, fine cube side `n'=2n` (`n≥2`), and legality `2n≤L` (the earlier report window `L≥2n+4` is contained in this). Let `φ_x` be iid standard Gaussians, coarse variables `c_y=(φ_{2y}+φ_{2y+1})/2`, and let `V_x` be the radius-`n'` cube-average starting at `x∈Z_M`. In the orthonormal Wick basis `|α>` (`α` a fine multi-index with `|α|=m`), the exact rank-one reduction of earlier report/earlier report/earlier report gives
\[
\Gamma(P'_x)|α>=w(α)|α>,\qquad w(α)=\frac{C(α)}{M},
\]
where `C(α)=#\{x:V_x\cap\operatorname{supp}α\ne\emptyset\}`. For a coarse fiber `β` (block degrees `β_y`, `Σβ_y=m`), the occupied sites are chosen independently within each block: a block with `β_y≥1` contributes state
\[
L=(0,0)\ \text{with prob } q_y,\qquad
R=(1,1)\ \text{with prob } q_y,\qquad
B=(0,1)\ \text{with prob } 1-2q_y,\qquad q_y=2^{-β_y}\in(0,\tfrac12],
\]
where `a_y` is the minimal occupied offset (`1` iff state `R`), `b_y` the maximal occupied offset (`0` iff state `L`), `B_y=1_{\{state=B\}}`. The pointwise identity
\[
b_y=a_y+B_y\qquad\text{and}\qquad a_y,b_y\in\{0,1\}
\]
is the algebraic content of the three block states. The compressed-SDPI coefficient is (earlier report/earlier report)
\[
\kappa_\beta=1-\frac{1}{E_p[w]\,E_p[1/w]}
=1-\frac{1}{E_p[C]\,E_p[1/C]}.
\]
Write
\[
P_n:=\frac{8(n+1)^2-1}{8(n+1)^2-2}=1+\frac{1}{8(n+1)^2-2},\qquad
\kappa_{\max}:=\frac{1}{8(n+1)^2-1}=1-\frac1{P_n}.
\]
The target inequality is `P:=E[C]E[1/C] ≤ P_n`.

Let support blocks be `y_1<...<y_r` cyclically; let `δ_j=y_{j+1}−y_j` (cyclic, `j∈Z_r`) be support gaps, `D=Σδ_j`. For any nonempty occupied site set `S` with `|S|≥2` and consecutive site gaps `d_i`,
\[
C=\sum_i \min(d_i,2n).
\]
Within a support block in state `B` the internal site gap is `1` (contributes `1`); between consecutive support blocks the site gap is `2δ_j+a_{j+1}−b_j`.

### 1.1 Single block (`r=1`)

Here `C=2n` with probability `2^{1−β}` (state `L` or `R`) and `C=2n+1` with probability `1−2^{1−β}` (state `B`). Hence
\[
P-1=\frac{p(1-p)}{2n(2n+1)}\le\frac{1}{8n(2n+1)}
<\frac{1}{8(n+1)^2-2}=P_n-1\qquad(n\ge2).
\]
(The first inequality is earlier report §2; the last is elementary: `8(n+1)^2−2 < 8n(2n+1)` for `n≥2`.)

### 1.2 Single cluster with no internal gap `δ_j=n` (e.g. all `δ_j≤n−1`)

If `r≥2` and every internal `δ_j≤n−1`, no internal site gap reaches `2n`, so with `d=y_r−y_1=Σ_{j=1}^{r−1}δ_j≥1`, `A=2n+2d≥2n+2`, `a=a_1∈{0,1}`, `b=b_r∈{0,1}` independent (`a~Bern(q_L)`, `1−b~Bern(q_R)` with `q_L,q_R≤1/2`), one has `C=A+b−a`. Set `p=(1−q_L)(1−q_R)`, `t=q_Lq_R`, `u=p+t`, `v=t−p=q_L+q_R−1≤0`. The exact algebra of earlier report §2 gives
\[
P-1=\frac{N}{A(A^2-1)},\qquad N=A(u-v^2)+v(1-u),
\]
with `v(1−u)≤0`, `u−v^2≤1/2`; hence `N≤A/2` and
\[
P-1\le\frac{1}{2(A^2-1)}\le\frac{1}{2((2n+2)^2-1)}=\frac{1}{8(n+1)^2-2}=P_n-1.
\]
(We rechecked every identity exactly.)

---

## 2. Residual support-chain identities (`PROVED`)

After cutting at any gap `δ_j≥n+1` (whose site gap `2δ_j+a_{j+1}−b_j≥2n+1` is capped to exactly `2n` for every state), every remaining component is a path or cycle with all internal gaps `δ_j≤n`. If a component has no internal gap equal to `n`, it is covered by §1.2 (for a path component the cut gap contributes exactly `2n`, and the internal span is `2d+b_r−a_1`). It remains to treat components containing at least one **capped** internal gap `δ_j=n`.

For `δ_j=n`: `min(2n+a_{j+1}−b_j,2n)=2n+a_{j+1}−b_j−1_{\{state_j=L,\ state_{j+1}=R\}}`. Indeed the cap loses `1` exactly when `b_j=0` (`state_j=L`) and `a_{j+1}=1` (`state_{j+1}=R`); all other cases have uncapped gap `≤2n` or already equal `2n`. Set
\[
I_j=\mathbf 1_{\{state_j=L,\ state_{j+1}=R\}},\qquad X=\sum_{j\in E_n}I_j,\quad e=|E_n|\ge1,
\]
where `E_n={j:δ_j=n}`.

### 2.1 Cyclic component (`no deterministic cut`)

Use every gap `δ_j`, cyclic `j∈Z_r`. Summing the uncapped internal and `B` contributions,
\[
\sum_{j=1}^r(2δ_j+a_{j+1}−b_j)+\sum_{j=1}^r B_j
=2L+\sum_{j=1}^r(a_{j+1}−a_j)=2L
\]
by `b_j=a_j+B_j`. Subtracting the caps gives the exact identity
\[
\boxed{\ C=2L-X\quad(\text{cyclic residual; no gap }>n\ \text{since deterministic cuts are absent}).\ }
\]
Since `C∈[2L−e,2L]`, we have `c_min:=2L−e`.

### 2.2 Path component (`after deterministic cuts`)

Let a component have `r≥2` blocks with internal gaps `δ_1,...,δ_{r−1}≤n` and one following cut gap contributing the deterministic `2n`. Let `D=Σ_{j=1}^{r−1}δ_j`, `a=a_1`, `b=b_r`. The same telescoping with `b_j=a_j+B_j` gives
\[
\boxed{\ C=2n+2D+(b_r-a_1)-X=:2n+2D+T-X,\qquad T=b_r-a_1\in\{-1,0,1\}. \ }
\]
The component `C` lies in `[c_min,∞)` with
\[
c_{\min}:=2n+2D-1-e.
\]
Its block states are independent; `X` only uses internal edges `E_n`.

---

## 3. Variance lemmas (`PROVED`)

### 3.1 Cycle/indicator variance

For each edge `j∈E_n`, `I_j` is a Bernoulli indicator with probability `p_j=q_j q_{j+1}≤1/4`, so `Var(I_j)=p_j(1-p_j)≤3/16`. If two edges share a block (adjacent on a cycle, including the two-block cyclic case), the events `I_j=1` and `I_k=1` are mutually exclusive (the shared block would have to be both `L` and `R`), hence their covariance is `−p_jp_k≤0`. Non-adjacent edges use disjoint independent blocks, hence covariance `0`. Therefore
\[
\boxed{\ \operatorname{Var}(X)\le \frac{3e}{16}\ }
\]
for the cyclic residual, and likewise for any set of internal edges of a path (same proof, with no wrap edge).

### 3.2 Path boundary variance

Write `T=b_r−a_1`, where `a_1=1_{\{state_1=R\}}` and `b_r=1_{\{state_r\ne L\}}`; these depend on independent blocks (`r≥2`). Thus
\[
\operatorname{Var}(T)=q_1(1-q_1)+q_r(1-q_r)\le\frac14+\frac14=\frac12.
\]
For `r≥3`, `T` depends only on blocks `1,r`, while `I_j` depends on blocks `j,j+1`; only `j=1` and `j=r−1` can correlate with `T`. Directly
\[
\operatorname{Cov}(T,I_1)=q_1^2q_2\ge0,\qquad
\operatorname{Cov}(T,I_{r-1})=q_{r-1}q_r^2\ge0
\]
(and all other covariances vanish). Hence `Cov(T,X)≥0` and
\[
\boxed{\ \operatorname{Var}(T-X)=\operatorname{Var}(T)+\operatorname{Var}(X)-2\operatorname{Cov}(T,X)
\le\frac12+\frac{3e}{16}\qquad(r\ge3).\ }
\]
For `r=2` (necessarily `e=1`), one has the exact two-block expression. Let `q_1,q_2≤1/2`. Then
\[
\operatorname{Var}(T-X)
=q_1(1-q_1)+q_2(1-q_2)+q_1q_2\bigl(1-q_1q_2-2(q_1+q_2)\bigr).
\]
Put `s=q_1+q_2`. If `s≥1/2`, the bracket is `≤1−2s≤0`, so `Var≤q_1(1−q_1)+q_2(1−q_2)≤1/2`. If `s<1/2`, the bracket is `≤1`, so using `q_1^2+q_2^2≥s^2/2` and `q_1q_2≤s^2/4`,
\[
\operatorname{Var}(T-X)\le s-\frac{s^2}{2}+\frac{s^2}{4}
=s-\frac{s^2}{4}\le\frac7{16}<\frac12.
\]
Thus in all cases
\[
\boxed{\ \operatorname{Var}(T-X)\le V(r):=
\begin{cases}
\frac12,&r=2,\\[2pt]
\frac12+\frac{3e}{16},&r\ge3.
\end{cases}\ }
\]

---

## 4. Convexity and closing the scalar inequalities (`PROVED`)

For any positive random variable `C` with `μ=E[C]>0` and lower bound `C≥c>0`, the exact Taylor identity is
\[
\frac1C=\frac1μ-\frac{C-μ}{μ^2}+\frac{(C-μ)^2}{Cμ^2}.
\]
Taking expectations,
\[
P=E[C]E[1/C]=1+E\!\left[\frac{(C-μ)^2}{Cμ}\right]
\le 1+\frac{\operatorname{Var}(C)}{c\,μ}\le 1+\frac{\operatorname{Var}(C)}{c^2}.
\tag{4.1}
\]
Thus `P−1≤Var(C)/c_min²`.

### 4.1 Cyclic residual

Here `c_min=2L−e`, `Var(C)=Var(X)≤3e/16`.
- If `e=1`: legality `L≥2n` gives `c_min≥4n−1`, so
  \[
  P-1\le\frac{3}{16(4n-1)^2}\le\frac{1}{8(n+1)^2-2}
  \iff 3(8n^2+16n+6)\le16(4n-1)^2,
  \]
  i.e. `232n²−176n−2≥0`, true for all `n≥2`.
- If `e≥2`: `L=Σδ_j≥en`, so `c_min≥e(2n−1)` and
  \[
  P-1\le\frac{3e/16}{e^2(2n-1)^2}=\frac{3}{16e(2n-1)^2}
  \le\frac{3}{32(2n-1)^2}\le\frac{1}{8(n+1)^2-2},
  \]
  the last inequality being `104n²−176n+14≥0` for `n≥2` (positive at `n=2`, increasing thereafter).

### 4.2 Path residual

Here `c_min=2n+2D−1−e`, `Var(C)≤V(r)`. Since each of the `r−1` internal gaps is `n` on `e` edges and at least `1` otherwise,
\[
D\ge en+(r-1-e),\qquad\text{also }D\ge n.
\]
- **`r=2,e=1`**: `c_min≥2n+2n−1−1=4n−2`, `V=1/2`; hence
  \[
  P-1\le\frac{1/2}{(4n-2)^2}\le\frac{1}{8(n+1)^2-2}
  \iff 8n^2+16n+6\le 2(4n-2)^2
  \iff 12n^2-24n+1\ge0,
  \]
  true for `n≥2`.
- **`r≥3,e=1`**: `D≥n+r−2`, so `c_min≥4n+2r−6≥4n`, `V≤11/16`; hence
  \[
  P-1\le\frac{11}{256n^2}\le\frac{1}{8(n+1)^2-2}
  \iff 168n^2-176n-66\ge0,
  \]
  true for `n≥2`.
- **`r≥3,e≥2`**: `D≥en`, so `c_min≥(e+1)(2n−1)`, `V=(8+3e)/16`; hence
  \[
  P-1\le\frac{8+3e}{16(e+1)^2(2n-1)^2}
  \le\frac{1}{8(2n-1)^2}\le\frac{1}{8(n+1)^2-2},
  \]
  where `(8+3e)/(16(e+1)^2)≤1/8` for all `e≥2` (equiv. `(2e−3)(e+2)≥0`), and the final inequality is `12n²−24n+1≥0` for `n≥2`.

Therefore every path residual component has `P≤P_n`.

### 4.3 Deterministic cuts and ending the proof

Cut a general sector at every support gap `δ_j≥n+1`. Since such a gap contributes deterministically `2n`, `C` decomposes into a sum of independent positive component variables `C_1+...+C_k` (one cut gap assigned to each component; each component uses its own blocks and one following cut gap). For independent positive `X,Y`, the pointwise inequality
\[
\frac1{x+y}\le\frac1{μ_X+μ_Y}\left(\frac{μ_X}{x}+\frac{μ_Y}{y}\right)
\]
gives `P(X+Y)≤max(P(X),P(Y))` (earlier report §3), hence iterating yields `P≤max P(C_j)`. Each component is single-block (§1.1), no-cap single-cluster (§1.2), or residual (§4.1 or §4.2), all `≤P_n`. For sectors without deterministic cuts, the whole cycle is residual (§2.1/§4.1) or single-cluster/no-cap (§1.2). This proves `P≤P_n` for every `m,β,n≥2,L≥2n`.

### 4.4 Sharpness

Take `m=2` on two adjacent blocks, each with `β=1`, and all other blocks empty. The sector has `r=2`, internal gap `1`, and one cut gap `≥n+1` (`L≥2n≥4`). Here `C=2n+2+b−a` with `a,b` independent Bernoulli(`1/2`), so
\[
C=2n+1,2n+2,2n+3\quad\text{with probabilities }\tfrac14,\tfrac12,\tfrac14;
\]
\[
E[C]=2n+2,\quad E[1/C]=\frac14\frac1{2n+1}+\frac12\frac1{2n+2}+\frac14\frac1{2n+3},
\]
and direct algebra gives `P=1+1/[2((2n+2)^2−1)]=P_n`, i.e. `κ=1/[8(n+1)^2−1]`. Exact checks `n=2..11` confirm this and confirm strict optimality in enumeration. This proves the main theorem.

---

## 5. Certified computation

`the working archive report/checks.py` (`checks.log`: **12701 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction`, deterministic, no file reads) independently checks:
- all rational scalar inequalities in §4 for `n=2..60`, `r=2..11`, `e<r`;
- exhaustive direct-definition coverage enumeration of every sector with `m≤4` at `(n,L)=(2,8),(3,6),(2,6),(2,4),(2,5)`: totals 494, 209, 209, 69, 125 sectors; maxima exactly `71/70` (`n=2`) and `127/126` (`n=3`) = `P_n`, attained only at adjacent single-quantum pairs (`argmax` counts `L`);
- all single-quantum support patterns (`β_y∈{0,1}`) for `n=2, L=4..8` and `n=3, L=6,7` (all `2^L−1` nonempty supports): maxima exactly `P_n`;
- exact `B`-state multiplicity checks (`m_y≥2`), cyclic and path formula checks (`C=2L−X` and `C=2n+2D+T−X`), and 243 independent variance-bound checks on cycles/paths;
- adjacent-pair exact formulas and strict dominance over earlier report's `1+1/(2n'^2)` leading bound for `n=2..11`;
- exact verification of the RP Gaussian leakage fraction `675/3619`.

---

## 6. Obstruction for the 4D Wilson consumer and consumer bridge

1. **What is proved here is a 1D product-Gaussian theorem (`PROVED` model class).** The proof uses (a) independence of the fine sites inside each block and across blocks, and (b) the cycle support-gap decomposition. Neither holds for the actual 4D SU(2) Wilson block law. In particular the generalized reflection-positive Gaussian family (quoted earlier report; exact fraction rechecked here) has persistent leakage `κ(1/16,1)=675/3619`, which is larger than the sharp 1D bound `1/71` at `n=2` (and than `1/(2n'^2)=1/32` for every `n≥2`). This is a `COUNTEREXAMPLE` to any claim that reflection positivity plus product block structure alone yields the 1D sharp constant; it is not a counterexample to any actual Wilson inequality.
2. **Exact consumer constants.** The sharp bound is `κ≤1/[2(n'+2)^2−1]` (with `n'=2n`), improving earlier report's certified leading bound `1/(2n'^2)` by the exact factor `2n'^2/[2(n'+2)^2−1]` (`32/71` at `n'=4`, `72/127` at `n'=6`, `128/199` at `n'=8`). The leading constant `n'^2κ→1/2` and the exact finite-`n` extremum `κ=1/[2(n'+2)^2−1]` at `m=2` adjacent single-quantum blocks are now both exact. This feeds the C10/C12/C14 SDPI/Gram dictionary without any change to actual-Wilson `OPEN` status.
3. **Credit / inherited inputs.** The reduction `κ=1−1/(E C E(1/C))`, the single-cluster algebra (§1.2), subadditivity, and the residual Lemma L formulation are from earlier report/earlier report; the leading all-chaos bound `1/(2n'^2)` is earlier report; the RP leakage formula is earlier report/earlier report. This report supplies the missing residual proof (cyclic and path components), the exact finite-`n` theorem, the exact checks, and the counterexample audit. No external downloads or unlicensed material were used.

---

**Labels.** `PROVED`: main theorem and all lemmas for the 1D product-Gaussian block testbed (`n≥2`, `L≥2n`, all `m`, all fibers); `PROVED` finite rational certificates (`12701 PASS / 0 FAIL`). `COUNTEREXAMPLE`: reflection-positive generalized Gaussian leakage `675/3619` violates the 1D sharp constant and leading bound outside the product-Gaussian class. `OPEN`: actual 4D SU(2) Wilson SDPI/coherence constants, `(H2)`, `(BL)`, and the Clay mass gap. No top-tier/a candidate result or actual-Wilson claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
