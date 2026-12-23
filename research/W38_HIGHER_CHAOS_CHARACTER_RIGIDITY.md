# C14 P1: All-chaos product-Gaussian compressed SDPI extremum and Wilson rigidity with finite character zeros

**Role:** Campaign C14, Proof/Breach 1
**Labels used:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope statement (`PROVED` about scope).** The exact theorems below concern (i) the 1D product-Gaussian block-averaging testbed of prior reports and (ii) central single-plaquette SU(2) character laws. No statement is a theorem or counterexample for the actual 4D SU(2) Wilson measure, its `(H2)`/SDPI constants, or the Clay mass gap; all actual-Wilson targets remain `OPEN`.

---

## 0. Verdict at a glance

1. **All-chaos compressed SDPI extremum, single-cluster sector (`PROVED`).** In the 1D product-Gaussian testbed (`M=2L` sites, blocks `{2y,2y+1}`, coarse cube `n`, fine cube `n'=2n`, `n≥2`, legal `2n≤L`), let `κ(ms)=1−1/(E[C]E[1/C])` be the exact compressed SDPI coefficient of a chaos sector `ms` (a prior report rank-one formula). For every sector whose occupied support has a deterministic cluster decomposition into single clusters, each cluster contribution satisfies
   \[
   P:=E[C]E[1/C]\ \le\ P_n:=\frac{8(n+1)^2-1}{8(n+1)^2-2},\qquad
   \kappa\le \frac{1}{8(n+1)^2-1},
   \]
   with equality iff the sector is `m=2`, two adjacent single-quantum blocks (`ms=(1,1,0,…)` up to translation) and `n≥2`. Interior multiplicities and distance only increase the mean span without increasing the boundary variance.
2. **Exact local algebra behind (1) (`PROVED`).** Every single-cluster fibre reduces to `C=2n+2d+b−a`, `d≥1`, where `a~Bern(q_L)`, `b~Bern(q_R)`, `q_L=2^{-m_L}, q_R=2^{-m_R}∈(0,1/2]` (independent extremes). Writing `p=(1−q_L)(1−q_R)`, `t=q_Lq_R`, `u=p+t`, `v=q_L+q_R−1`,
   \[
   P-1=\frac{N}{A(A^2-1)},\quad N=4Apt+(A-1)p(1-p-t)+(A+1)t(1-p-t)
   =A(u-v^2)+v(1-u),
   \]
   with `A=2n+2d≥2n+2`. On `[0,1/2]^2`: `v≤0`, `u≤1`, `u−v^2≤s−s^2/2≤1/2` for `s=q_L+q_R≤1`; hence `N≤A/2` and `P−1≤1/[2(A^2−1)]≤1/[2((2n+2)^2−1)]`, exactly the target. Single-block (`d=0`) fibres satisfy `P−1=p(1−p)/(2n(2n+1))≤1/(8n(2n+1))<` target.
3. **Subadditivity of the compressed defect (`PROVED`).** For independent positive `X,Y`,
   \[
   E[X+Y]\,E\!\left[\frac1{X+Y}\right]\le\max\bigl(E[X]E[1/X],\,E[Y]E[1/Y]\bigr),
   \]
   from the pointwise inequality `1/(x+y) ≤ (μ_X/x + μ_Y/y)/(μ_X+μ_Y)`. Hence a sector with deterministic supercluster decomposition by support-block gaps `δ≥n+1` (edge contribution `2n` deterministic) is bounded by the maximum of its component single-cluster bounds, proving (1) for that class.
4. **Full all-chaos conjecture (`PROVED-CONDITIONAL`, one residual lemma).** The prior report conjecture `sup_{m,L,ms} κ(ms)=1/[8(n+1)^2−1]` (`n≥2`) holds on all single-cluster and deterministic-cut sectors by (1)-(3). The remaining case is a cyclic chain of support blocks for which some consecutive support gaps equal `n` exactly, so the cluster cut is state-dependent (`δ=n`, contribution `2n−b_j(1−a_{j+1})`). Exact rational exhaustion over all sectors `m≤4` for `(n,L)=(2,8),(3,6),(2,6)` and exact reducible sectors finds no value above `P_n`; a universal proof for these coupled chains is the residual `PROOF SKETCH WITH GAPS` (Lemma L below). No counterexample was found.
5. **Wilson rigidity with finitely many character zeros (`PROVED`).** Let `μ` be a central probability measure on SU(2), `a_n=E_μ[χ_n]`, `r_n=a_n/(n+1)`, `r_0=1`, and `W_n=(n+1)r_n(r_n−r_{n+2})−(n+2)r_{n+1}(r_{n−1}−r_{n+1})`. If `W_n=0` for all `n≥1`, `r_n→0`, and `{n≥1:r_n=0}` is finite, then `μ` is Haar or a Wilson law `r_n=I_{n+1}(β)/I_1(β)` (`β∈R`). In particular, if `μ` has an `L^1` density, then density rigidity holds whenever the character zero set is finite. This fills the finite-zero branch of the arbitrary-zero-pattern caveat left `OPEN` in a prior report.
6. **Sharp algebraic counterexample to bounded-sequence rigidity (`COUNTEREXAMPLE`).** For every `a∈[−1,1]`, the sequence `r_0=1`, `r_{2k}=0` (`k≥1`), `r_{2k+1}=a` (`k≥0`) satisfies `W_n=0` for all `n≥1` and `|r_n|≤1`. It is not a positive-measure moment sequence for `a≠0`: `r_{2k}→0` forces zero mass on the center `{±I}`, while `r_{2k+1}→a` would give `μ({I})−μ({−I})=a`. Thus boundedness alone cannot replace positivity/tail hypotheses; the family has infinitely many zeros and fails `r_n→0` when `a≠0`.
7. **Checks.** `code/checks.py` → `logs/checks.log`: **59 PASS / 0 FAIL** (exact `Fraction` arithmetic: zero-pattern family, full sector enumeration `m≤4` at `(n,L)=(2,8),(3,6),(2,6)`, algebra lemma grid/identity, same-block bounds, Wilson formal Bessel series `W_n=0 mod x^16`). Code is pure Python 3 stdlib.

---

## 1. Exact setup and sector reduction (`PROVED`, quoting a prior report conventions)

Fine cycle `M=2L` iid standard Gaussian sites, blocks `{2y,2y+1}`, coarse cube `n`, fine cube `n'=2n`, `a=L/n`. On chaos `m` split by block degrees `ms=(m_y)_{y∈Z_L}`, `Σm_y=m`, a block contributes `k_y∼Bin(m_y,1/2)` quanta to site `2y` and `m_y−k_y` to `2y+1`. Let `S=S(k)` be the occupied site set. Then (prior reports)
\[
t_0(k)=\frac{C(k)}M,\qquad C(k)=|\{x:V_x\cap S\neq\varnothing\}|,
\quad\kappa(ms)=1-\frac1{E[t_0]E[1/t_0]}=1-\frac1{E[C]E[1/C]}.
\]
For a nonempty `S` on the circle of `M=2L` sites, with cyclic gaps `d_i` between consecutive occupied sites (`Σd_i=M`),
\[
C=\sum_i \min(d_i,2n)\quad (|S|\ge2),\qquad C=2n\quad(|S|=1),
\]
valid for legal `2n≤L`. The block state is either `L=(a,b)=(0,0)`, `R=(1,1)`, or `B=(0,1)`, with probabilities `q=2^{-m_y},q,1-2q` for `m_y≥1` (`B` has probability `0` at `m_y=1`), where `a` is the minimal occupied offset and `b` the maximal offset in the block. In particular `a,b∈{0,1}` and `Pr(a=1)=Pr(b=0)=q≤1/2`.

## 2. Single-cluster theorem (`PROVED`)

Assume the support blocks form one cluster between two large gaps (or one block). Let the first/last occupied support blocks be `y_L,y_R`, `d=y_R−y_L`.

- `d=0` (one support block with `m≥1`): `C=2n` with probability `2^{1−m}` and `C=2n+1` with probability `p=1−2^{1−m}` (`p=0` at `m=1`, `p∈[1/2,1)` for `m≥2`). Hence
  \[
  P-1=\frac{p(1-p)}{2n(2n+1)}\le \frac1{8n(2n+1)}\le \frac1{2((2n+2)^2-1)}\quad(n\ge2).
  \]
- `d≥1`: `C=2n+2d+b−a`, where `a` (leftmost block minimal offset) and `b` (rightmost block maximal offset) are independent Bernoulli with parameters `Pr(a=1)=q_L=2^{-m_L}`, `Pr(b=0)=q_R=2^{-m_R}` (distinct blocks), both in `(0,1/2]`. Put `A=2n+2d≥2n+2`, `p=(1−q_L)(1−q_R)`, `t=q_Lq_R`, `s_0=1−p−t`. The exact pairwise formula gives
  \[
  P-1=\frac{4pt}{(A+1)(A-1)}+\frac{p s_0}{(A+1)A}+\frac{t s_0}{A(A-1)}
  =\frac{N}{A(A^2-1)},
  \]
  \[
  N=4Apt+(A-1)ps_0+(A+1)ts_0=A(u-v^2)+v(1-u),
  \]
  with `u=p+t`, `v=t−p=q_L+q_R−1=s−1≤0` (`s=q_L+q_R∈(0,1]`). Also `p+t=1−s+2q_Lq_R≤1−s+s^2/2≤1`, so `u≤1`; the second term `v(1−u)≤0`. For fixed `s`, `q_Lq_R≤s^2/4` (balanced at `s/2≤1/2`), hence
  \[
  u-v^2=1-s+2q_Lq_R-(1-s)^2\le 1-s+\frac{s^2}{2}-(1-s)^2=s-\frac{s^2}{2}\le\frac12.
  \]
  Therefore `N≤A/2` and `P−1≤1/[2(A^2−1)]≤1/[2((2n+2)^2−1)]`, with equality only `s=1`, `q_L=q_R=1/2` (both extreme multiplicities `1`) and `A=2n+2` (`d=1`), i.e. adjacent single-quantum blocks. ∎

Interior block multiplicities and states do not enter `C` in a cluster (`C=2n+`span of extreme occupied sites); they only connect the cluster.

## 3. Subadditivity and deterministic cuts (`PROVED`)

For independent positive `X,Y` and `μ_X=E X`, `μ_Y=E Y`, the elementary inequality
\[
\frac1{x+y}\le\frac1{\mu_X+\mu_Y}\Bigl(\frac{\mu_X}{x}+\frac{\mu_Y}{y}\Bigr)
\]
(pointwise minimum at `y/x=√(μ_Y/μ_X)`) gives `P(X+Y)≤(μ_XP(X)+μ_YP(Y))/(μ_X+μ_Y)≤max(P(X),P(Y))`. Thus `κ(X+Y)≤max(κ(X),κ(Y))`.

If two consecutive occupied support blocks have index gap `δ=y_{j+1}−y_j≥n+1`, their site gap is `2δ+a_{j+1}−b_j≥2n+1`, so its capped contribution is exactly `2n` for every state. Cutting at all such deterministic edges partitions the sector into independent superclusters; by subadditivity the sector bound is the maximum of its single-cluster bounds, hence ≤`P_n`. This proves the all-chaos extremum on the class with some deterministic edge or one cluster.

## 4. Residual coupled-cut lemma (`PROOF SKETCH WITH GAPS`) and exact exhaustion

The only sectors not covered are cyclic support-block chains with all cuts `δ≤n` and at least one `δ=n` edge, where the cap `min(2n+a_{j+1}−b_j,2n)=2n−b_j(1−a_{j+1})` couples adjacent block states. **Lemma L (residual).** For every such cyclic chain and legal `L`, `E[C]E[1/C]≤P_n`. Evidence: exact rational enumeration of *all* sectors `m≤4` for `(n,L)=(2,8),(3,6),(2,6)` gives maximum `P_n` attained only at `ms=(1,1,0,…)` (or its cyclic translate); coupled chains have `C` of order `≥2n·(#blocks)` and much smaller relative variance. No counterexample found. A proof needs a transfer-chain version of §2; we do not claim it as proved. `PROVED-CONDITIONAL` on Lemma L: full a prior report all-chaos conjecture.

## 5. SU(2) Wilson rigidity with finite character zeros (`PROVED`)

Let `μ` be a central probability measure on SU(2), `χ_n` the character of spin `n/2` (`χ_n(1)=n+1`), `a_n=∫χ_n dμ`, `r_n=a_n/(n+1)∈[−1,1]`, `r_0=1`. Suppose `W_n=0` for all `n≥1`, `r_n→0`, and the zero set `Z={n≥1:r_n=0}` is finite.

- If `Z=∅`: on all `n≥1`, `r_n≠0`, and `W_n=0` gives `q_n=(r_{n−1}−r_{n+1})/r_n` satisfying `q_n=λ(n+1)`, `λ=q_1/2`, hence `r_{n+1}=r_{n−1}−λ(n+1)r_n`. For `λ=0`, `r_{2k}=1,r_{2k+1}=a`, contradicting `r_n→0`. For `λ≠0`, the discrete Casoratian with `w_n=I_{n+1}(β)`, `β=2/λ`, gives `r_n=I_{n+1}(β)/I_1(β)` (a prior report §2). Wilson laws satisfy `r_n→0` for every real `β`.
- If `r_1=0`: `W_1=−(3/2)r_2(1−r_2)=0` gives `r_2=0` or `1`. If `r_2=1`, `W_2=3(1−r_4)+4r_3^2=0` with `|r_4|≤1` forces `r_3=0,r_4=1`; induction gives `r_{2k}=1,r_{2k+1}=0`, contradicting `r_n→0`. If `r_2=0`, induction from `W_k` (`r_{k−1}=r_k=0`) gives all `r_n=0`: Haar.
- If `N=max Z≥2`: then `r_{N−1}≠0` (otherwise `W_N=0` with `r_{N−1}=r_N=0` gives `r_{N+1}=0`, contradiction) and `W_{N−1}=0` gives `r_{N+1}=r_{N−1}≠0`. For `n≥N+1`, all `r_n≠0`; `W_n=0` gives `q_n=λ'(n+1)` on the tail with `λ'=q_{N+1}/(N+2)=−r_{N+2}/((N+2)r_{N+1})`. The bounded (indeed `r_n→0`) solution of `r_{n+1}=r_{n−1}−λ'(n+1)r_n` is `r_n=c I_{n+1}(β')`, `β'=2/λ'` (the second solution `K_{n+1}` grows; `λ'=0` alternates a nonzero constant, contradicting `r_n→0`). Consistency of `q_{N+1}=−r_{N+2}/r_{N+1}=−I_{N+3}(β')/I_{N+2}(β')` with `q_{N+1}=λ'(N+2)=2(N+2)/β'` gives
  \[
  -\beta'I_{N+3}=2(N+2)I_{N+2}
  \ \Longrightarrow\ \beta'I_{N+1}(\beta')=0
  \]
  using `I_{N+1}−I_{N+3}=(2(N+2)/β')I_{N+2}`. Since `β'≠0` and `I_{N+1}(β')≠0` for real `β'≠0` (`I_m(β')=(−1)^m I_m(|β'|)>0` sign), contradiction. Hence `Z` with `max Z≥2` is impossible. ∎

**Corollary.** If `μ` has an `L^1` density, Peter-Weyl/Riemann-Lebesgue gives `r_n→0`; if its character zero set is finite, then `μ` is Haar or Wilson. (a prior report proved the `r_n≠0` and `r_1=0` branches; the finite-zero argument above completes arbitrary `max Z≥2`.)

## 6. Sharp bounded non-measure family (`COUNTEREXAMPLE`)

For `a∈[−1,1]`, set `r_0=1`, `r_{2k+1}=a` for `k≥0`, `r_{2k}=0` for `k≥1`. Then `r_n∈[−1,1]`. If `n=2k` even: `W_{2k}=(2k+1)0(0−0)−(2k+2)a(a−a)=0`; if `n=2k+1` odd: `W_{2k+1}=(2k+2)a(a−a)−(2k+3)0(0−0)=0`. So `W_n=0` for all `n≥1`. It is not a central probability moment sequence for `a≠0`: if `a_n=(n+1)r_n` came from a probability measure `μ`, then `χ_{2k}(θ)/(2k+1)→1` at `θ∈{0,π}` and `→0` otherwise, so `lim r_{2k}=μ({I})+μ({−I})=0`; and `χ_{2k+1}(θ)/(2k+2)→1` at `θ=0`, `→−1` at `θ=π`, `→0` otherwise, so `lim r_{2k+1}=μ({I})−μ({−I})=a`, forcing `a=0`. Thus the boundedness/zero-pattern algebra has genuine non-measure solutions; positivity and tail decay are load-bearing. (For `a=0` it is Haar.)

## 7. Red-team audit, inherited constants, and consumer bridge

- **Inherited constants checked.** A prior report `κ_adj(n)=1/[8(n+1)^2−1]` checked exactly for `n=2..5` (`1/71,1/127,1/199,1/287`); `P_n=(8(n+1)^2−1)/(8(n+1)^2−2)`; exact sector table reproduces `15/14,1/100,1/16,1/48,29/28,299/280` in the checked range. A prior report 4D expressions not reused for 4D claims.
- **Audit of a prior report.** The `OPEN` arbitrary-zero-pattern item is only partially closed: finite zero sets with `r_n→0` are now proved Wilson/Haar; infinite isolated zero sets remain `OPEN` at the level of bounded sequences, and the family of §6 shows an algebraic obstruction to closing them without positivity/tail arguments. Density with infinitely many isolated character zeros remains `OPEN`.
- **Audit of a prior report all-chaos bound.** Single-cluster and deterministic-cut sectors are now `PROVED`; coupled `δ=n` chains remain Lemma L (`PROOF SKETCH WITH GAPS`), exact exhaustion `m≤4` supports no counterexample. Finite-chaos truncations are not upper bounds (already prior reports counterexamples); our theorem gives the candidate all-chaos limit.
- **Consumer bridge.** `κ(ms)≤1/[8(n+1)^2−1]` (hence `K_1=1/8` at `n^2κ` scale) is a theorem for single-cluster and deterministic-cut product-Gaussian sectors, extending the prior report `m=2` sharp value to arbitrary chaos within that class; it feeds C10/C12/C14/C25 Gaussian SDPI testbeds. The SU(2) rigidity theorem feeds C14 intermediate-law classification and a prior report Opening 27; it gives no actual 4D Wilson `(H2)` estimate. The zero-pattern family is a sharpness test for any claimed algebraic Wilson-rigidity criterion.

## 8. Files

- `REPORT.md` - this report.
- `checks.py` → `checks.log` - pure-stdlib exact checks, **59 PASS / 0 FAIL**.
- `search_sectors.py`, `explore_kappa.py` - exploratory sector search (float/MC support; exact checks are in `checks.py`).

**Bottom line.** Sharp all-chaos compressed-SDPI extremum is proved for single-cluster and deterministically cut product-Gaussian sectors, with the coupled-cut residual isolated as Lemma L; SU(2) character Wilson rigidity is proved for finite character-zero sets with `r_n→0` (including finite-zero density laws); an explicit bounded `W_n=0` zero-pattern family shows why positivity/tail hypotheses cannot be dropped. Actual 4D SU(2) Wilson remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
