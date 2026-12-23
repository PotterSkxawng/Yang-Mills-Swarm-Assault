# report - Sharp product-Gaussian `(X_avg)` constants and block conditional-independence pinning

**Slot:** report (C13 E1 Computation/Certification) · **Wave:** report
**Scope labels:** `PROVED` (exact theorem below), `NUMERICAL`/exact finite check, `OPEN` (indicated items), `COUNTEREXAMPLE` (quoted low-D classes only). **No actual 4D SU(2) Wilson theorem is claimed:** `(H2)_diag`, `(BL)`, and direct `p=1` `(X_avg)` for actual Wilson remain `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` - sharp product-Gaussian `(X_avg)` at first block scale `n'=2`, all dimensions `d≥1`, all tori `L≥2`.** In the iid block-average Gaussian model (degree-1 Hermite occupation `O`), for every nonempty `O⊂Z_L^d`
   \[
   \frac{S(O)}{A(O)}\le \rho_d(2):=1-\Big(\frac{2}{3}\Big)^d=\frac{3^d-2^d}{3^d},
   \qquad\text{in particular }d=4:\ \rho_4(2)=\frac{65}{81}.
   \]
   Proof is an exact slice-induction on the weighted union `U=O+\{-1,0,1\}^d` (§1). This proves the sharp Gaussian constant at `n'=2` in **4D** for every `L`, improving report's proved product-block bound `1-((n'-1)/(n'+1))^4=80/81` at `n'=2` to the sharp `65/81` (the open report sharp conjecture in this case).
2. **`PROVED` - sharp `(X_avg)` in `d=1` for every even `n'=2n`, all `L>n`.** `S(O)/A(O)≤1/(n'+1)=1-(n'/(n'+1))`, attained by a single block. This closes the `d=1` sharp constant (report's `1-((n'-1)/(n'+1))=2/(n'+1)` is weaker there).
3. **Exact finite certification (`cert_gauss.py` → `cert_gauss.log`, 416 PASS / 0 FAIL).** Exhaustive exact-integer enumeration over all nonempty block subsets certifies the sharp constant for `n'=2` at `(d,L)=(1,2),(1,3),(1,4),(2,2),(2,3),(2,4),(3,2),(4,2)` (including all `2^16-1` subsets for `d=4,L=2` and `d=2,L=4`: max `65/81`, `5/9`, attained), and general small tori `(d,L,n')=(2,2,3),(2,3,3),(2,3,4),(3,2,3),(1,4,4)` (max `7/16,7/16,9/25,37/64,1/5` = `rho_d(n')`, attained only by single blocks except noted equivalences). The remaining general-`d`, `n'≥4` sharp conjecture stays `OPEN`; its sufficient max-tent union inequality is stated and numerically probed without violation (§2).
4. **`PROVED` - block conditional-independence pinning bound.** If hidden variables are conditionally independent in blocks given the visible variables (not necessarily site-wise), the report ANOVA argument must count cubes *fully containing* a block. For block `B`, `N_B=#{x:B⊂I_x}`, one gets `C_A^min≤n'^2/(M min_B N_B)` in the row toy. For `q`-row hidden blocks, `N_B=max(n'-q+1,0)`, giving `R=(M/n')C_A^min≤n'/(n'-q+1)` when `q≤n'` and vacuity when `q>n'`. This explains report's `q=2,n'=2` value `R=1.20<2` and its unbounded `q=11` / single-visible-spin behavior; site-wise (`q=1`) recovers `R≤1` (§3).
5. **Audit of inherited constants.** `65/81<80/81` (report product-block vs sharp Gaussian at `4D,n'=2`); `rho_4(2)=65/81`, `rho_3(2)=19/27`, `rho_2(2)=5/9`; `n'rho_4(n')=3.7060` at `n'=32`, increasing to `4` (exact checks §2). report's `q=2` block scan is not an erratum (it lies inside the new block bound); its `rank`/`BL` results are untouched. Actual 4D SU(2) Wilson remains `OPEN`.

---

## 1. Sharp product-Gaussian theorem at `n'=2` (`PROVED`)

### 1.1 Model and exact Gaussian-ratio functional

Fine torus `Z_{2L}^d`, `L≥2`, coarse torus `Z_L^d`; block `B_y={2y+ε:ε∈{0,1}^d}`. For a fine cube of side `n'=2n` based at `x∈Z_{2L}^d`, let `T_x` be the set of blocks meeting the cube, `F_x⊂T_x` those fully contained in it, and for `y∈T_x\F_x` let `r(y,x)` be the number of coordinates in which the cube contains exactly one of the two cells of `B_y` (so `B_y` is cut in `r` coordinates). For a nonempty occupation set `O⊂Z_L^d` the degree-1 Hermite eigenvalue functionals are (earlier working reports; exact)
\[
A(O)=\#\{x:T_x\cap O\neq\emptyset\},\qquad
S(O)=\sum_{\substack{x:T_x\cap O\neq\emptyset\\ F_x\cap O=\emptyset}}
\prod_{y\in O\cap T_x}\bigl(1-2^{-r(y,x)}\bigr).
\tag{1.1}
\]
The sharp attenuation conjecture is `S(O)/A(O)≤rho_d(n')=1-(n'/(n'+1))^d` for all `d,L,n'`; the product-block bound is `N_S/A` (`S` replaced by the unweighted indicator, report), giving the weaker `1-((n'-1)/(n'+1))^d`.

### 1.2 Structure at `n'=2`

Here a cube based at `x` of side 2 covers sites `{x_j,x_j+1}` per coordinate. For a block `B_y={2y_j,2y_j+1}` in coordinate `j`:
- if `x_j=2b` is even, the only block touched in that coordinate is `y_j=b`, and it is full in that coordinate;
- if `x_j=2b+1` is odd, the blocks `y_j=b` and `y_j=b+1` are touched, each cut in that coordinate.

Hence, writing `k(x)=#{j:x_j` odd`}`, every touched block at `x` is cut in exactly `k(x)` coordinates, and a block is fully contained iff `x=2y` (`k=0`). Put
\[
A_y=\prod_{j=1}^d\{2y_j-1,2y_j,2y_j+1\}\subset\mathbb Z_{2L}^d,\qquad
U=\bigcup_{y\in O}A_y,\qquad P=\{2y:y\in O\}\subset U .
\]
Then `A(O)=|U|`. On `U\P`, `k(x)≥1`, `m_x:=|O\cap T_x|≥1`, and the term in `S` is `(1-2^{-k(x)})^{m_x}≤1-2^{-k(x)}`. Define `p(x)=2^{-k(x)}` on `Z_{2L}^d` (`p=1` on even points). Since `p=1` on `P` and `S` vanishes on `P`,
\[
S(O)\le \sum_{x\in U\setminus P}(1-p(x))=|U|-\sum_{x\in U}p(x).
\tag{1.2}
\]

### 1.3 Weighted union lemma (`PROVED`)

**Lemma 1.1.** *Let `L≥2`, `d≥1`, `P⊂(2\mathbb Z_{2L})^d` nonempty, `U=P+\{-1,0,1\}^d` (coordinates mod `2L`), and `p(x)=2^{-k(x)}` with `k(x)` the number of odd coordinates of `x`. Then*
\[
\sum_{x\in U}p(x)\ \ge\ \Bigl(\frac{2}{3}\Bigr)^d\,|U|.
\tag{1.3}
\]

*Proof by induction on `d`.* For `d=1`: even points of `U` are exactly `P`, and the odd points `O_1=U\setminus P` satisfy `|O_1|≤2|P|` (each has at most two even neighbours). Thus `sum_U p=|P|+|O_1|/2≥|P|+|O_1|/2` and `|P|+|O_1|/2≥(2/3)(|P|+|O_1|)⇔|P|≥|O_1|/2`, true.

Assume `d≥1` and the lemma in dimension `d`. For `x=(x',i)` write `U_i={x'∈Z_{2L}^d:(x',i)∈U}`, `P_i={y':(y',i)∈P}`, and `c_i=1` if `i` is even, `1/2` if `i` is odd. Since `P` is supported on even last coordinates, `U_i` is a union of translates of `{-1,0,1}^d` around even points (`U_i=(P_{i-1}∪P_i∪P_{i+1})+\{-1,0,1\}^d` with `P_j=∅` for odd `j`); by induction in dimension `d`,
\[
\sum_{x'\in U_i}p_d(x')\ge(2/3)^d|U_i|.
\]
Summing over `i` with weights `c_i` gives
\[
\sum_{x\in U}p(x)=\sum_i c_i\sum_{x'\in U_i}p_d(x')\ge(2/3)^d\sum_i c_i|U_i|.
\]
For odd `i`, `U_i=U_{i-1}∪U_{i+1}` where `U_{i-1},U_{i+1}` are the slices at the adjacent even indices, so `|U_i|≤|U_{i-1}|+|U_{i+1}|`. Summing over all odd indices on the even cycle `Z_{2L}` (`L` terms) gives `Σ_{i odd}|U_i|≤2Σ_{i even}|U_i|`. Therefore `Σ_i c_i|U_i|=Σ_{even}|U_i|+½Σ_{odd}|U_i|≥(2/3)(Σ_{even}|U_i|+Σ_{odd}|U_i|)=(2/3)|U|`. This proves (1.3), hence dimension `d+1`. ∎

**Theorem 1.1 (`PROVED`).** *For every `d≥1`, `L≥2` and nonempty `O⊂Z_L^d`, at `n'=2`*
\[
\frac{S(O)}{A(O)}\le1-\Bigl(\frac{2}{3}\Bigr)^d=\rho_d(2).
\tag{1.4}
\]
*Equality holds for every single block `|O|=1` (and for some disjoint unions; exhaustive counts in §2).*

*Proof.* Combine (1.2) and (1.3): `S(O)≤|U|(1-(2/3)^d)=A(O)ρ_d(2)`. For `O={y}`, `|U|=3^d`, `|P|=1`, and every `x∈U\P` has `m_x=1`; hence `S=3^d-2^d` and equality holds. ∎

**Corollary 1.2 (full-`L²` Gaussian `(X_avg)` at the first scale in every dimension).** On the product iid Gaussian block-average model in `d` dimensions with `n'=2`, the sharp normalized exterior-information constant is `ε_X=ρ_d(2)=1-(2/3)^d` (report ANOVA reduction transfers the degree-1 supremum to full `L²`), e.g. `d=4: ε_X=65/81` at every `L≥2`; `n'ε_X=130/81<2` and `n'ε_X→4` only along larger `n'`.

---

## 2. Sharp `d=1` theorem for all `n'` and exact certifications

**Theorem 2.1 (`PROVED`, `d=1`, all even `n'=2n`).** *Let `L>n` and `O⊂Z_L` nonempty. Then `S(O)/A(O)≤1/(n'+1)=1-(n'/(n'+1))`, attained by every single block.*

*Proof.* In one dimension, for each block `y` let `I_y={x:V_x` fully contains `B_y}` (an interval of `w=n'-1=2n-1` cube starts) and `A_y=I_y+\{-1,0,1\}` (interval of `w+2=n'+1` starts; the two boundary starts are cut in one coordinate). Put `U_I=∪_y I_y`, `U_A=∪_y A_y=U_I+\{-1,0,1\}`. Then `A(O)=|U_A|`; on `U_A\U_I` every touched block is cut (`r=1`) and contributes `1/2`, so `S(O)≤(1/2)|U_A\U_I|`. Components of `U_I` are intervals of length `≥w`, so thickening increases length by at most `2` per component: `|U_A|≤(|U_I|/w+2?)` precisely `|U_A|≤|U_I|+2c≤|U_I|(1+2/w)=((w+2)/w)|U_I|`. Hence `S/A≤½(1-|U_I|/|U_A|)≤½(1-w/(w+2))=1/(w+2)=1/(n'+1)`. Single block has `S=1` (two cut cubes each weight `1/2`) and `A=n'+1`. ∎

**Exact certification (`cert_gauss.py`, pure Python 3 stdlib, exact integer/Fraction arithmetic; `cert_gauss.log` = 416 PASS / 0 FAIL).**
- **`n'=2` exhaustive all-subsets checks** (integer scaling denominator `2^{dL^d}`; max compared exactly to `rho_d(2)`):

| `d` | `L` | subsets | exact max `S/A` | maximizers | all single blocks? |
|---:|---:|---:|---|---:|---|
| 1 | 2,3,4 | 3,7,15 | `1/3` | 2,3,6 | no at L=4 (separated pairs) |
| 2 | 2,3,4 | 15,511,65535 | `5/9` | 4,9,132 | no at L=4 |
| 3 | 2 | 255 | `19/27` | 8 | yes |
| 4 | 2 | 65535 | **`65/81`** | 16 | yes |

- **General small exhaustive checks** (same exact evaluator): `(d,L,n')=(2,2,3)` max `7/16`; `(2,3,3)` `7/16`; `(2,3,4)` `9/25`; `(3,2,3)` `37/64`; `(1,4,4)` `1/5`; all equal `rho_d(n')` and attained only by single blocks. (`n'=3` rows are algebraic diagnostics outside the even-`n'` tower; `n'=4` row is legal `L=n'+?` geometry.)
- **Lemma/slice checks:** exact `sum_U p≥(2/3)^d|U|` and `2Σ_even|U_i|≥Σ_odd|U_i|` on random subsets for `d=1,2,3`, `L=2,3`; single-block equality `sum_p=(2/3)^d|U|` exact; `d=1` exhaustive rows `(L,n')=(2,2),(3,4),(4,2),(4,4),(5,2),(5,4)` all pass.
- **Constants audit:** `rho_4(2)=65/81=0.8024691358` vs report product-block `80/81=0.9876543210`; `rho_3(2)=19/27`, `rho_2(2)=5/9`; `n'rho_4(n')` at `n'=2,4,8,16,32` = `1.6049, 2.0480, 2.6529, 3.1365, 3.7060`, increasing to `4` (exact).

**Remaining `OPEN` target and reduction.** For general `n'=2n` and `d≥2`, the sharp inequality follows from the **max-tent union inequality**: with full-cube boxes `I_y` of side `w=n'-1` and tents `φ_y(x)=Π_j φ_{1-D}(x_j;I_{y,j})` (`1` on `I_y`, `1/2` at distance one, `0` outside), `U_A=U_I+\{-1,0,1\}^d`, `p(x)=max_{y∈O}φ_y(x)`, one needs `Σ_{U_A}p≥((w+1)/(w+2))^d|U_A|` (then `S≤Σ(1-p)` because `Π(1-a_i)≤1-max a_i`). Random/local tests for `(d,w)=(2,2),(2,3),(3,1),(3,2)` found no violation (minimum ratio `1`, attained by single blocks); proof for general `w≥2,d≥2` is `OPEN`. This gives an exact route to the full earlier working reports sharp `d/n'` constant.

---

## 3. Block conditional-independence pinning bound (`PROVED`)

report Theorem 1 (site-wise conditional independence given visible variables `V`) proves `C_A^min≤n'/M` (`R≤1`) in the row toy because each single hidden coordinate lies in `n'` cube intervals. report §3.4 reports numerically that hidden conditional blocks of `q>1` sites can violate `R≤1` (`M=12,n'=2,J=4`: `q=2,3,5,11` gives `R=1.20,1.68,3.91,7.42`). Here is the exact block theorem explaining this.

**Theorem 3.1 (`PROVED`).** *Let hidden coordinates be partitioned into blocks `(H_{B_i})_{i=1}^m` that are conditionally independent given `V`. For a cube family `{I_x}` let `N_B=#{x:B⊂I_x}`. Then for every `f` with `E[f|V]=0` and every block-wise Hoeffding component `g_A` (`A⊆{1..m}`, `E[g_A|V,H_{A^c}]=0`), conditioning on `V` and hidden coordinates outside cube `x` observes no coordinate of any block `B∈A` with `B⊂I_x`; hence*
\[
\sum_x E\,\mathrm{Var}\bigl(f\mid V,H_{I_x^c}\bigr)\ \ge\ \sum_{A\neq\emptyset} N_A\,\|g_A\|^2,\qquad N_A:=\#\{x:\exists B\in A,\ B\subset I_x\}\ \ge\ \min_i N_{B_i}.
\]
*Consequently, in the row-toy normalization `E'_{n'}(f)=(M/n'^2)\sum_x E\,\mathrm{Var}(f\mid\text{outside cube }x)$,*
\[
C_A^{\min}\le\frac{n'^2}{M\,\min_i N_{B_i}},\qquad
R:=\frac{M}{n'}C_A^{\min}\le\frac{n'^2}{\min_i N_{B_i}}.
\tag{3.1}
\]
*For hidden blocks consisting of `q` consecutive rows of an `M`-cycle with cubes of `n'` consecutive rows (`q≤n'`), `N_B=n'-q+1` (no wrap), so `R≤n'/(n'-q+1)`, reducing to `R≤1` at `q=1`; if `q>n'`, `N_B=0` and the bound is vacuous.*

*Proof.* Fix `V=v`. Under conditional independence of blocks, the block-wise ANOVA decomposition `f=Σ_A g_A` is orthogonal, and for cube `x`, `Var(f|H_{I_x^c})` contains the terms `|g_A|²` for which some `B∈A` is fully unobserved (`B⊂I_x`), since independence and `E[g_A|V,H_{A\setminus B}]=0` give `E[g_A|H_{I_x^c}]=0` and `Var(g_A|H_{I_x^c})=E[g_A²|H_{I_x^c}]`; averaging over `V` and the observed blocks yields `≥||g_A||²`. Summing over `x` gives `N_A`. The finite-count formulas follow by counting intervals of `n'` consecutive rows containing a fixed `q`-row block: starts `x∈{b-q+1,...,b+n'-q}`, `n'-q+1` values if `q≤n'`. ∎

**Consistency check with report.** For `q=2,n'=2`: bound `R≤2`, observed `R=1.20<2`; for `q=3>n'=2`: `N_B=0`, bound vacuous, observed `R=1.68`; for `q=11` single visible spin `N_B=0`, observed growth with `M`; for `q=2,n'=3`: bound `R≤3/2`, observed `R=0.923<1.5`. No inherited numeric table is contradicted. Actual Wilson's hidden links percolate (report/PINNING_CONDITIONAL_INDEPENDENCE), so this toy theorem is not a Wilson pinning input.

---

## 4. Labels, scope, and files

- **`PROVED`:** Theorems 1.1 (`n'=2` sharp product-Gaussian `(X_avg)`, all `d,L`), 2.1 (`d=1` all `n'` sharp), 3.1 (block conditional-independence pinning bound); exact exhaustive checks and constants in §2.
- **`OPEN`:** sharp product-Gaussian constant for `n'≥4,d≥2` (max-tent union inequality; numerically probed only); actual 4D SU(2) Wilson `(H2)`, `(BL)`, `p=1` `(X_avg)`, weak-coupling `(F),(BP_f),(D)`; all Wilson pinning/fibre constants. These toy Gaussian/pinning theorems are not actual-Wilson results.
- **Files (all in this slot):** `REPORT.md`; `cert_gauss.py` → `cert_gauss.log` (416 PASS / 0 FAIL; reproducible `python3 the working archive`); `explore_gauss.py`/`explore_gauss.log`, `explore_tent.py`/`explore_tent.log` exploratory local-search diagnostics (not proof credit).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
