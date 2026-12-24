# earlier report - All-chaos product-Gaussian compressed SDPI extremum: proof of Lemma L and closure of the earlier report residual gap

**Slot:** earlier report (Exploitation Reserve, Campaign C14/C15 hot target). **Wave:** report.
**Labels:** `PROVED` (exact 1D product-Gaussian testbed theorem), `COUNTEREXAMPLE`/`ERRATUM` (none new; inherited caveats retained), `OPEN` (actual 4D SU(2) Wilson targets).

**Scope.** Every new theorem below is an exact statement about the 1D product-Gaussian block-averaging testbed of earlier report/earlier report/earlier report/earlier report (fine cycle `M=2L`, blocks `{2y,2y+1}`, coarse cube `n>=2`, fine cube `n'=2n`, legal `L>=2n`). **No actual 4D SU(2) Wilson `(H2)`/SDPI/M2/coherence/existence/mass-gap statement is proved or refuted; all remain `OPEN`.**

---

## 0. Verdict at a glance

1. **New theorem (`PROVED`, closes earlier report Lemma L and the earlier report all-chaos conjecture).** In the 1D product-Gaussian block model with `n>=2` and `L>=2n`, for every chaos degree `m>=1` and every block-degree sector `beta=(beta_0,...,beta_{L-1})`, `sum beta_y=m`:
   \[
   K_\beta:=\mathbb E[C]\mathbb E[1/C]\ \le\ P_n:=\frac{8(n+1)^2-1}{8(n+1)^2-2}
   =1+\frac{1}{2((2n+2)^2-1)},
   \]
   hence the compressed SDPI coefficient
   \[
   \boxed{\ \kappa_\beta=1-\frac{1}{\mathbb E[C]\mathbb E[1/C]}\ \le\ \frac{1}{8(n+1)^2-1}\ }
   \]
   for every `m` and every sector, with equality iff `m=2` and `beta` is two adjacent degree-1 blocks (`beta=(0,...,0,1,1,0,...)` up to cyclic translation/reflection, `q_L=q_R=1/2`). This proves the exact all-chaos supremum `sup_{m,L,beta} kappa(beta)=1/[8(n+1)^2-1]` (`1/71,1/127,1/199,1/287` at `n=2,3,4,5`), previously `PROVED` only on single-cluster/deterministic-cut sectors and `PROOF SKETCH WITH GAPS` on the coupled `delta=n` chains (earlier report §4; earlier report/234 finite/partial).
2. **Residual Lemma L is proved in two subcases (`PROVED`).**
   - **Cyclic coupled chains** (no block gap `>=n+1`, at least one gap `=n`): the exact cyclic-gap identity gives `C=M-Z`, where `Z` counts `delta=n` edges with block state `(b_j,a_{j+1})=(0,1)`. Then `Var(Z)<=3k/16` (`k=#c=n` gaps) and `K-1<=3/[64n(2n-1)]<1/[2((2n+2)^2-1)]`.
   - **Open runs inside deterministic cuts** (`delta>=n+1` edges, earlier report §3): cuts contribute deterministic `2n` each; maximal runs are independent. For a run of span `d` with `k>=1` internal `delta=n` edges, `C_run=2n+2d+Y-Z` with `Y=b_last-a_first`, `Z` the same edge count; `Var(Y-Z)<=1/2+3k/16`, `C_run>=(2n+2d)-k-1` (or `4n-1` in the extremal `k=1,r=2` case), `E C_run>=2n+2d-k/4`, and the resulting ratio is strictly below `P_n-1`. The explicit rational inequalities for `n>=2`, `k>=1` are checked exactly (`checks.py` C1-C5).
3. **Complete case closure (`PROVED`).** Every support decomposes into (i) deterministic-cut runs with no internal `delta=n` edge - the earlier report single-cluster theorem (`P<=P_n`, equality only adjacent single-quantum blocks, `d=1`, `q_L=q_R=1/2`); (ii) open runs with an internal `delta=n` edge - new strict bound above; (iii) cyclic coupled chains - new strict bound above; (iv) deterministic `C=M` when all gaps are `<=n-1` (`K=1`). Subadditivity `P(X+Y)<=max(P(X),P(Y))` (earlier report §3) glues independent runs; equality analysis gives the unique adjacent-pair extremizer.
4. **Exact certificates (`checks.py` -> `checks.log`: 29 PASS / 0 FAIL).** Pure Python 3 stdlib, deterministic `Fraction` arithmetic: exhaustive exact fibre enumeration on `(n,L)=(2,4)`, `(2,5)`, `(3,6)` (255/322/664 sectors; maxima `71/70`, `71/70`, `127/126`, unique at adjacent pair); exact cyclic gap formula (500 random states); coupled-chain identity `C=M-Z` (263 random state assignments); open-run identity `C_run=2n+2d+b_last-a_first-Z` (500 random); exact rational inequality certificates C1-C5 for `n<200` / `n,k<60`; sharpness `K_adj=P_n` for `n=2..10`.
5. **Consumer bridge and unchanged actual-Wilson status.** In the product-Gaussian testbed this gives the sharp all-chaos constant `K_1=1/8` in `n^2 kappa` normalization and exact equality case for C14/C10/C12 SDPI-Gram testbed baselines; it does **not** transfer to 4D SU(2) Wilson. Actual Wilson `R_coh<=C n'^3`, uniform fibre margin, `(H2)`, M2, SDPI M1/M2, existence, mass gap, Clay remain `OPEN`.

---

## 1. Setup and inherited theorem (earlier report, earlier report)

Fine cycle `Z_M`, `M=2L`, iid standard Gaussian sites; blocks `{2y,2y+1}`, `y in Z_L`; coarse cube length `n>=2`, fine cube length `n'=2n`, legal window `L>=2n` (`a=L/n>=2`). On a chaos sector `beta=(beta_y)` with `sum beta_y=m>=1`, independently in each block `y`:
\[
k_y\sim\mathrm{Bin}(\beta_y,1/2),\qquad q_y:=2^{-m_y}\in(0,1/2],\qquad m_y=\beta_y.
\]
The occupied fine-site support `S(k)` has `C(k)=#{x in Z_M: V_x^{(n')} meet S(k) != empty}`, and the exact compressed SDPI coefficient is (earlier report, earlier report §1)
\[
t_0=\frac{C}{M},\qquad K_\beta=\mathbb E[C]\mathbb E[1/C],\qquad \kappa_\beta=1-\frac{1}{K_\beta}.
\]
A support block with multiplicity `m_y>=1` has state `(a_y,b_y)` in `{(0,0),(0,1),(1,1)}` giving the min/max occupied offset in `{2y,2y+1}`, with independent-across-blocks law
\[
\Pr(0,0)=q_y,\qquad \Pr(0,1)=1-2q_y,\qquad \Pr(1,1)=q_y,
\]
so `Pr(a_y=1)=q_y`, `Pr(b_y=0)=q_y`, including `q_y=1/2` (only `(0,0)` or `(1,1)`). Support blocks `y_1<...<y_r` cyclic have gaps `delta_j=y_{j+1}-y_j>=1` (`sum delta_j=L`); block-to-block site gap is `D_j=2 delta_j+a_{j+1}-b_j`, and a state `(0,1)` contributes an internal gap `1`.

**Inherited earlier report theorem (`PROVED`, used as black box with independent audit here).** For one cluster between deterministic gaps (`delta>=n+1`), `C=2n+2d+b_R-a_L` with `d=y_R-y_L`, and the exact algebra of earlier report §2 gives
\[
K-1\le \frac{1}{2((2n+2)^2-1)},\tag{1}
\]
with equality iff `d=1`, `q_L=q_R=1/2`, i.e. two adjacent single-quantum blocks. Single-block runs satisfy `K-1<=1/[8n(2n+1)]<(1)`. For independent positive `X,Y`,
\[
\mathbb E[X+Y]\,\mathbb E\!\left[\frac1{X+Y}\right]\le \max\bigl(\mathbb E X\,\mathbb E[1/X],\,\mathbb E Y\,\mathbb E[1/Y]\bigr),\tag{2}
\]
from `1/(x+y)<=(\mu_X/x+\mu_Y/y)/(\mu_X+\mu_Y)`.

---

## 2. New proof of Lemma L (all remaining cases)

Let `C=C(S)`. In 1D over the cycle `Z_M` with cyclic gaps between consecutive occupied fine sites `d_i` (`sum d_i=M`),
\[
C=\sum_i \min(d_i,2n)\qquad(|S|\ge2),\qquad C=2n\quad(|S|=1).\tag{3}
\]
For `r>=2` support blocks, separating the `r` block-to-block gaps `D_j=2 delta_j+a_{j+1}-b_j` from the internal `(0,1)` gaps (each contributing `1`),
\[
\sum_{j=1}^r D_j+\#\{j:(a_j,b_j)=(0,1)\}
=2L+\sum_j(a_j-b_j+\mathbf 1_{(0,1)})=M,\tag{4}
\]
because `a-b+1_{(0,1)}=0` on all three states.

### 2.1 Gap truncation and cuts

For `delta_j<=n-1`, `D_j<=2n-1` is never capped. For `delta_j=n`, `D_j=2n+a_{j+1}-b_j`, and
\[
\min(D_j,2n)=D_j-\mathbf 1_{\{a_{j+1}=1,b_j=0\}}.
\]
For `delta_j>=n+1`, `D_j>=2n+1`, so `\min(D_j,2n)=2n` deterministically. Cutting at all `delta>=n+1` edges writes
\[
C=\sum_{i=1}^c C_i,\qquad C_i=2n+R_i,\tag{5}
\]
where `c` is the number of cut edges/runs and `R_i` is the sum of internal `\min(D,2n)` plus internal `(0,1)` gaps of run `i`. The `C_i` depend on disjoint block sets and are independent. Each run is one of: single block; `r>=2` with no internal `delta=n`; or `r>=2` with `k>=1` internal `delta=n` edges.

### 2.2 Cyclic coupled chain (`c=0`, all `delta_j<=n`, some `delta_j=n`)

Let `k=#\{j:delta_j=n\}` (`k>=1`), and `Z=\sum_j \mathbf 1_{\{delta_j=n,a_{j+1}=1,b_j=0\}}`. Equations (3)-(4) give the exact identity
\[
C=M-Z.\tag{6}
\]
Each indicator is `I_j = 1{(block j)=L,(block j+1)=R}`, with `p_j=q_jq_{j+1}<=1/4`; adjacent indicators are mutually exclusive, nonadjacent ones independent (`r=2, k=2` still mutually exclusive). Hence
\[
\operatorname{Var}(Z)\le\sum_{j\in E}p_j(1-p_j)\le k\cdot\frac{3}{16},\qquad Z\le k,\qquad \mathbb E Z\le k/4.\tag{7}
\]
Since `C=M-Z>=M-k` and `\mu=\mathbb E C=M-\mathbb E Z>=M-k`, using
`K-1=\mathbb E[(C-\mu)^2/(C\mu)]` we get
\[
K-1\le \frac{\operatorname{Var}(Z)}{M(M-k)}\le \frac{3k/16}{M(M-k)}.
\]
With `k<=L/n` (from `sum delta=L` and each `delta=n`) and `L>=2n`, `M=2L`, `M-k>=2L-L/n=L(2-1/n)`:
\[
K-1\le \frac{3}{32 n L(2-1/n)}\le \frac{3}{64 n(2n-1)}<\frac{1}{2((2n+2)^2-1)}.\tag{8}
\]
The last strict inequality is `24n^2+48n+18 < 128n^2-64n` for `n>=2` (exact check C1). If `k=0`, all `delta<=n-1`, so `C=M` and `K=1`.

### 2.3 Open run with internal `delta=n` edges (`r>=2`, `k>=1`)

Let `d=y_R-y_L>=n`, `Y=b_R-a_L in [-1,1]`, and `Z` count the `k` internal `delta=n` edges with `a_{j+1}=1,b_j=0`. The exact open-run identity is
\[
C_i=2n+R_i=2n+2d+Y-Z=:A+Y-Z,\qquad A:=2n+2d.\tag{9}
\]
Here `Y` depends only on the two extreme blocks, `Y=b_R-a_L`, `Var(Y)=q_L(1-q_L)+q_R(1-q_R)<=1/2`, `\mathbb E Y=1-q_R-q_L>=0`. The `k` indicators in `Z` lie on a path; adjacent ones are mutually exclusive, nonadjacent ones independent, and each has probability `p_j<=1/4`; therefore
\[
\operatorname{Var}(Z)\le\sum p_j(1-p_j)\le 3k/16.\tag{10}
\]
Moreover `Cov(Y,Z)>=0`: edges not incident to an extreme block are independent of `Y`; if the first edge is in `E`, `Cov(Y,I_1)=E[a_L]p_1=q_Lp_1>=0` (because `I_1=1` forces `a_L=0`), and if the last edge is in `E`, `Cov(Y,I_{r-1})=p_{r-1}q_R>=0` (because `I_{r-1}=1` forces `b_R=1`); for `r=2,k=1` the single edge has `Cov=p(q_L+q_R)>=0`. Hence
\[
\operatorname{Var}(C_i)=\operatorname{Var}(Y-Z)
=\operatorname{Var}(Y)+\operatorname{Var}(Z)-2\operatorname{Cov}(Y,Z)\le \frac12+\frac{3k}{16}.\tag{11}
\]
Also `\mathbb E Z\le k/4`, so `\mu_i=\mathbb E C_i=A+\mathbb E Y-\mathbb E Z>=A-k/4`, and `C_i>=A-k-1`, except the minimal `r=2,k=1` configuration where `I=1` forces `Y=1`, so `C_i>=A-1`.
We use the identity and variance bound
\[
K_i-1=\mathbb E\!\left[\frac{(C_i-\mu_i)^2}{C_i\,\mu_i}\right]\le \frac{\operatorname{Var}(C_i)}{C_{i,\min}\,\mu_i}.\tag{12}
\]
- **`k=1,r=2`:** `A=4n`, `C_min>=4n-1`, `\mu>=4n-1/4`, `Var<=11/16`. Thus
  \[
  K_i-1\le \frac{11/16}{(4n-1)(4n-1/4)}<\frac{1}{2((2n+2)^2-1)}\quad(n\ge2).\tag{13a}
  \]
- **`k=1,r>=3`:** at least one extra internal edge gives `d>=n+1`, so `A>=4n+2`, `C_min>=4n`, `\mu>=4n+7/4`, `Var<=11/16`:
  \[
  K_i-1\le \frac{11/16}{4n(4n+7/4)}<\frac{1}{2((2n+2)^2-1)}.\tag{13b}
  \]
- **`k>=2`:** `d>=kn`, so `A>=2n(k+1)`, `C_min>=A-k-1=(k+1)(2n-1)`, `\mu>=2n(k+1)-k/4`:
  \[
  K_i-1\le \frac{1/2+3k/16}{(k+1)(2n-1)(2n(k+1)-k/4)}
  <\frac{1}{2((2n+2)^2-1)}.\tag{13c}
  \]
  The last inequality is elementary: cross-multiplying gives a quadratic in `n` with positive leading coefficient and positive derivative at `n>=2`; at `n=2` it reduces to `6(k+1)(15k+16)>35(8+3k)`, i.e. `90k^2+81k-184>0`, true for all `k>=2` (`k=2`: `338>0`).
All inequalities (13a)-(13c) are also checked exactly as rationals in `checks.py` C2-C4 for `n<200` / `n,k<60`; equality never occurs.

### 2.4 Gluing and equality

If `c>=1`, (2) gives `K(C)=K(sum_i C_i)<=max_i K(C_i)`. Each run is either a single block, a no-`delta=n` single cluster (earlier report bound (1)), or an internal-`delta=n` run ((13), strict). Hence `K<=P_n`. If `c=0`, either `C=M` (`K=1`) or the cyclic coupled bound (8) applies. Therefore `K<=P_n` for every sector and every `m>=1`.

Equality in `K<=P_n` requires a single no-`delta=n` cluster with earlier report equality (`r=2,d=1,q_L=q_R=1/2`), no other positive deterministic contribution, and no coupled/cut strict case. This is exactly `m=2` with two adjacent degree-1 blocks; an internal `delta=n` edge or any extra block gives strict inequality. Subadditivity equality would force all run contributions proportional a.s.; positive deterministic cut shifts or nonidentical runs make it strict, so no additional extremizers occur. ∎

---

## 3. Exact certification

`the working archive report/checks.py` (pure Python 3 stdlib, `Fraction`, deterministic, 29 PASS / 0 FAIL; log `checks.log`):
- **A. Exhaustive exact fibres:** `(n,L)=(2,4)` 255 sectors `beta in {0,1,2,3}^4`; `(2,5)` 322 sectors `beta in {0,1,2}^5`; `(3,6)` 664 sectors `beta in {0,1,2}^6` - maxima `71/70`, `71/70`, `127/126`, all strictly below/at `P_n`, unique at adjacent pair; sharpness `K_adj=P_n` for `n=2..10`: `71/70,127/126,199/198,287/286,391/390,511/510,647/646,799/798,967/966`.
- **B. Exact identities:** cyclic gap formula (3) over 500 random block-state configurations (n=2,3,4); coupled cyclic identity (6) `C=M-Z` over 263 random coupled chains; open-run identity (9) over 500 random runs with internal gaps `1..n`.
- **C. Exact inequality certificates:** C1 `3/[64n(2n-1)]<=T_n` (`n<200`); C2 `(11/16)/[(4n-1)(4n-1/4)]<=T_n`; C3 `(11/16)/[(4n)(4n+7/4)]<=T_n`; C4 `(1/2+3k/16)/[(k+1)(2n-1)((k+1)2n-k/4)]<=T_n` (`n,k<60`); C5 single-block; C6 `p(1-p)<=3/16` (`p<=1/4`); all exact `Fraction`.
- **D. Constants:** `P_n=(8(n+1)^2-1)/(8(n+1)^2-2)` equals `1/(1-kappa_adj,n)` with `kappa_adj,n=1/[8(n+1)^2-1]`.

---

## 4. Bridge, limits, credits

**Consumer bridge (testbed only).** This supplies the sharp all-chaos baseline `kappa_beta<=1/[8(n+1)^2-1]` and the unique extremizer for C14/C10/C12/C25 Gaussian SDPI/M2 testbed comparisons, and closes the `earlier report Lemma L` residual. It is an exact 1D product-Gaussian statement; it feeds no actual-Wilson `PROVED` state and does not bound 4D SU(2) Wilson coherence, `alpha_D`, `(H2)`, M2, existence, or the mass gap.

**Credits/inputs (read-only):** earlier report/189 (earlier report `kappa` formula and adjacency conjecture), earlier report/223/229/234 (C14 theorem/computation setup, single-cluster algebra, subadditivity, residual Lemma L, exact scans), earlier report synthesis. No external content used; no unlicensed code copied. External credits remain those of earlier report/239 (Shoal issues #8/#11; an external public claim `/yang-mills-group/YM` commit `319ecd5...` Apache-2.0; Alpöge-Sussman cite-only; Francescato 3D CC-BY-4.0; Goldstein-Guevara 3D Apache-2.0; no 4D weak-coupling input).

**Final labels.** New Lemma-L proof, coupled/open-run bounds, all-chaos extremum theorem and rational certificates: `PROVED` (1D product-Gaussian testbed). Inherited `W_n=0` finite-zero/zero-pattern classifications and finite-chaos counterexamples: unchanged (`PROVED`/`COUNTEREXAMPLE` per earlier report/231/233/235). Actual 4D SU(2) Wilson `(H2)`/SDPI/M2/coherence/existence/mass gap/Clay: `OPEN`. No breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
