# Sturm/interval certificates and sharp `2^{-k}` laws for the C07-L2 finite-level SDPI optimizer

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` (exact algebra + machine-checkable certificates): Sturm uniqueness/isolation for the stationary polynomial `Q_k` and finite threshold polynomial `R_k` (`k=1..12`), exact rational brackets for `m_k*`, `Phi_k*`, `K_1^{(k)}` for `k=1..32`; exact rational brackets for `K_1^*`, `m_inf*`, `Phi_inf*` via geometric tail and rational `log`/`exp` bounds; sharp `2^{-k}` convergence laws with exact limit constants `C_K`, `C_m`, `C_Phi` and two-sided bounds for `k>=2,4,8`; exact PSD/invariant certificates for the three-norm cross-leakage frontier (scalar attainer and strict non-scalar witness). `COUNTEREXAMPLE`: at `k=2` on the linear slice `K_0+4K_1=4` (`a=0,n_0=2`) the slice minimum of `Phi_2*` is interior (`K_1=0.4128450964...`, value `0.0774730380...`), strictly below both endpoints `1/12` and `0.100088...`, refuting extension of the `k=1` endpoint theorem to `k=2`. `PROVED-CONDITIONAL` (inherited consumer context): finite-scale Cor. 102 constants at `Phi_k*`. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, diagonal-limit/regularity/nontriviality, mass gap. |
| Scope | Exact block algebra, exact rational Sturm/interval computation, and conditional Cor. 102 consumer constants. All decimals are displays of exact rational brackets. No scalar-block, finite-model, or conditional result is presented as an actual Wilson theorem. |
| Constants | `K_1^* in [0.594173794563, 0.594173794564]`; `m_inf* in [1.400063625031, 1.400063625032]`; `Phi_inf* in [0.0632457318718105, 0.0632457318718132]`. Limit constants: `C_K in [0.832047407565474, 0.832047407567278]`, `C_m in [1.37928794896658, 1.37928794897142]`, `C_Phi in [1.71425325400990, 1.71425325401041]`. Two-sided `2^k` bounds: for `k>=2`: `K` gap in `[0.79,1.62]`, `m` gap in `[0.58,2.12]`, `Phi_k*/Phi_inf*-1` in `[1.55,3.46]`; for `k>=4`: `[0.82,1.08]`, `[0.61,1.52]`, `[1.68,1.98]`; for `k>=8`: `[0.83,0.97]`, `[1.35,1.39]`, `[1.71,1.73]`. Benchmarks: `k=1` `Phi_1*=1/6` exact, `K_1^{(1)}=2` exact; `k=2` `K_1^{(2)}=(sqrt(33)-3)/3`; main table `K_0=0,K_1=1,n_0=2,a=0`, `k=1..32`. |
| Files | `REPORT.md` (this report), `certificates.json` (373,491 bytes, 641 verifier checks), `verify_certificates.py` (independent verifier + 12 corruption tests), `certlib.py`, `certcore.py`, `make_certificates.py`, `checks.py`, `checks.log` (`SUMMARY PASS=653 FAIL=0`), `tables/finite_optimizer.csv`, `tables/rational_certificates.txt`. |
| One-line public summary | Certified Sturm/interval certificates for the finite-level SDPI product optimizer, sharp `2^{-k}` convergence laws with exact constants, and a `k=2` counterexample showing the joint `(K_0,K_1)` frontier minimum need not be at endpoints; Wilson instantiation stays open. |
| Opening exploited | The prior finite-level exact-product-optimizer report introduced `q_k`, `Phi_k*`, `K_1^{(k)} downarrow K_1^{*,ex}`, the `(K_0,K_1)` factorization/frontier, and a `k=1` linear-slice endpoint theorem, with decimal brackets only through `k=8`, no Sturm uniqueness certificate, and no asymptotic law for the finite-to-infinite gap. |
| Ledger item moved | Campaign C07 item L2: finite-level exact product optimizer and `(K_0,K_1)` optimization move from "algebra proved, decimal brackets `k<=8`" to "machine-checkable Sturm/interval certificate for `k<=12` uniqueness and `k<=32` brackets, sharp `2^{-k}` laws with exact constants, exact PSD frontier witnesses, and a `k=2` slice counterexample"; actual-Wilson instantiation remains `OPEN` at `(M1)-(M4)+(H1)`. |

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** For a dyadic tower `n_j=2^j n_0`, coarse margin `m>0`, `u_0=1+a`, `u=u_0+m`, `r=u/m`, the sharp per-level Gram closure is
\[
C_B^*(n_j;m)=\Bigl(1+\frac{K_0}{n_j}\Bigr)\Bigl(1+\frac{rK_1}{n_j-K_1}\Bigr),\qquad
\Gamma_k(m)=\prod_{j=0}^{k-1}C_B^*(n_j;m)=P_k(K_0/n_0)H_k(m;K_1),
\]
and the finite-horizon objective is `Phi_k(m)=min(1/2,1/(u_0+m))/Gamma_k(m)`. The prior report proved that `q_k(m)=1` has a unique positive root and that the finite threshold satisfies `K_1^{(k)} downarrow K_1^{*,ex}`, but displayed the optimizer only through `k=8` as decimal brackets (with exact rational `q_k`-sign checks), supplied no polynomial/Sturm uniqueness certificate, no rigorous infinite-tail certificate, and no rate for the finite-to-infinite gap. Its `(K_0,K_1)` linear-slice theorem was proved only at `k=1`.

**Result.** This report supplies the certification layer and sharpens the finite-horizon theory:

1. **Exact polynomial/Sturm certificates.** The stationary equation `q_k(m)=1` clears to an integer polynomial `Q_k(m)` of degree `k+1`, and the `a=0` boundary-threshold equation clears to `R_k(x)` of degree `k`. Exact Sturm sequences certify `Q_k` (resp. `R_k`) has exactly one positive real root and exactly one root in the stated rational bracket for `k=1..12`. Exact rational `q_k`/`g_k` sign checks extend the brackets to `k=32`.
2. **Exact rational optimizer brackets, `k=1..32`.** For the benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, every `m_k*` is bracketed by rationals of denominator `10^12`; exact monotonicity of `log Phi_k` yields rigorous rational brackets for `Phi_k*`; `K_1^{(k)}` is bracketed; and `Phi_k* > Phi_inf*` is certified at every finite `k` with an exact gain bracket.
3. **Sharp `2^{-k}` laws with exact constants.** With `K_1^{(k)}` the finite threshold, `m_k*` the finite optimizer, `m_inf*`/`Phi_inf*` the infinite optimizer/value:
   \[
   2^k(K_1^{(k)}-K_1^*)\to C_K,\qquad 2^k(m_\infty^*-m_k^*)\to C_m,\qquad 2^k(\Phi_k^*/\Phi_\infty^*-1)\to C_\Phi,
   \]
   with exact rational brackets for `C_K,C_m,C_\Phi` and explicit two-sided bounds valid for all `k>=2`, `k>=4`, and `k>=8`.
4. **Exact PSD/frontier certificates and a `k=2` slice counterexample.** Exact positive-definiteness and invariant checks certify the scalar cross-leakage attainer and the strict 4x4 witness. At `k=2` the linear-slice minimum can be strictly interior: on `K_0+4K_1=4`, `Phi_2*(K_1)` has a unique critical point in the boundary branch at `K_1=0.412845096385..096416` with value `<0.0774730381`, below both endpoint values `1/12=0.08333...` and `0.100088...`. Hence the `k=1` endpoint theorem does not extend to `k=2`.
5. **Corruption-tested certificate bundle.** `verify_certificates.py` independently re-derives all checks from primitive formulas (641 checks, 0 errors) and rejects 12/12 mutated certificates (polynomial coefficient, bracket endpoint, PSD invariant, interval bound, limit constant, slice witness).

**Ledger change.** Proposed `C07-L2` update: *finite-level optimizer certification `PROVED` with Sturm/interval/PSD certificates; sharp `2^{-k}` convergence laws `PROVED`; `k=2` slice endpoint obstruction `COUNTEREXAMPLE`; Wilson instantiation `OPEN` at `(M1)-(M4)+(H1)`*. (Lane-board note: this lane targets `C07-L2` per the mission/LANES assignment; the LEDGER row for `C07-L6` currently also lists this lane number, flagged for the Chief.)

---

## 1. Definitions and benchmark

Throughout this report the main benchmark is
\[
K_0=0,\quad K_1=1,\quad n_0=2,\quad a=0\ (u_0=1),\quad n_j=2\cdot 2^j=2^{j+1}.
\]
For `m>0`, `u=1+m`, `r=u/m=1+1/m`:
\[
\Gamma_k(m)=\prod_{j=0}^{k-1}\Bigl(1+\frac{K_0}{n_j}\Bigr)\Bigl(1+\frac{rK_1}{n_j-K_1}\Bigr),\qquad
\Phi_k(m)=\frac{\min(1/2,\,1/(1+m))}{\Gamma_k(m)},
\]
\[
q_k(m):=\frac{1+m}{m}\sum_{j=0}^{k-1}\frac{K_1}{m n_j+K_1},\qquad
S_k(m):=\sum_{j=0}^{k-1}\frac{K_1}{m n_j+K_1}.
\]
On the region `m>1` (`u>2`), `d/dm log Phi_k(m) = (q_k(m)-1)/(1+m)`, and the `m<1` region has `Phi_k(m)=1/(2 Gamma_k(m))` which is strictly increasing in `m`. The prior report proves `q_k` is strictly decreasing with `q_k(0+)=+infinity`, `q_k(infinity)=0` (each summand `(1+1/m)/(m n_j+1)` is a product of positive strictly decreasing functions), so `q_k(m)=1` has a unique positive root `m_k^{root}`. The finite maximizer is `m_k*=1` (boundary) if `q_k(1)<=1`, else `m_k*=m_k^{root}`.

At `a=0`, `m_b=1`, the boundary criterion is `q_k(1;K_1)<=1`, i.e. `2 sum_{j<k} K_1/(n_j+K_1) <= 1`; the finite threshold `K_1^{(k)}` solves equality and `K_1^{*,ex}` is its `k->infinity` limit. At `K_1=1,n_0=2`: `q_1(1)=2/3<1` (boundary), `q_2(1)=2(1/3+1/5)=16/15>1` and `q_k(1)` is strictly increasing in `k` (exact Fraction evaluation), so `k=1` is boundary and every `k>=2` is interior.

**Polynomials cleared for Sturm certification.**
\[
Q_k(m):=(1+m)\sum_{j=0}^{k-1}K_1\prod_{i\ne j}(m n_i+K_1)-m\prod_{i=0}^{k-1}(m n_i+K_1),
\]
of degree `k+1` with leading coefficient `-prod_i n_i`; on `m>0` the removed denominator `m prod_i(m n_i+K_1)` is positive, so `Q_k(m)=0` iff `q_k(m)=1`. At `m=0`, `Q_k(0)=k>0`, so all positive roots are simple to isolate by sign.
\[
R_k(x):=2x\sum_{j=0}^{k-1}\prod_{i\ne j}(n_i+x)-\prod_{i=0}^{k-1}(n_i+x),
\]
of degree `k` with leading coefficient `(2k-1)>0` and constant term `-prod_i n_i<0`; on `x>0`, `R_k(x)=0` iff `2 sum_{j<k}x/(n_j+x)=1`. At `k=1`, `R_1(x)=x-n_0`, root `n_0=2`; at `k=2,n_0=2`, `R_2(x)=3x^2+6x-8`, whose positive root is `(sqrt(33)-3)/3=0.914854215512...`.

**Exact rational arithmetic convention.** Every bracket `[lo,hi]` stored in `certificates.json` is a pair of integers `[numerator,denominator]` representing an exact rational; all checks are performed by `fractions.Fraction` cross-multiplication/Horner evaluation. Decimal strings in this report and in the CSV are rounded displays only.

---

## 2. Cross-leakage frontier: exact PSD certificates

The prior report proved `delta^2 <= alpha*beta*kappa` and the sharp three-norm frontier `sup delta^2 = alpha*beta_0*kappa/(1-kappa)` over positive blocks with fixed `(alpha,beta_0,kappa)`, attained by scalar `2x2` blocks `A=1`, `D=1/[alpha(1-kappa)]`, `C=sqrt(kappa D)`, `B_c=beta_0`, and strict for general blocks. As an independent machine check, `certificates.json -> cross_leakage.blocks` records two exact rational witnesses and `verify_certificates.py` re-checks every matrix minor and invariant from the raw entries:

1. **Scalar attainer** `A=1`, `C=1/3`, `D=10/9`, `B_c=11/10`: `T=[[A,C],[C,D]]` has minors `1>0`, `det T=10/9-1/9=1>0`; `S=1-1/10=9/10>0`, `D_A=10/9-1/9=1>0`; invariants `alpha=1`, `beta_0=11/10`, `kappa=1/10`, `beta=11/9`, `delta^2=11/90`, and the exact identities `beta=beta_0/(1-kappa)`, `delta^2=alpha*beta*kappa=alpha*beta_0*kappa/(1-kappa)=11/90` hold.
2. **Non-scalar strict 4x4 witness** `A=D_2=I_2` (i.e. `A=diag(1,1)`), `C=diag(1/2,0)`, `D=diag(1,2)`, `B_c=diag(1,2)`: `T` positive definite (leading minors `1,1,1,1`), `D_A=diag(3/4,2)>0`, `S=diag(3/4,1)>0`; invariants `alpha=4/3`, `beta_0=2`, `kappa=1/4`, `beta=2`, `delta^2=4/9`. Strictness: `beta=2<8/3=beta_0/(1-kappa)` and `delta^2=4/9<8/9=alpha*beta_0*kappa/(1-kappa)`; the general cross-leakage bound `delta^2<=alpha*beta*kappa=2/3` also holds strictly. The resolvent identity and `rho_2` factorization were additionally verified exactly on this block in earlier reports; the PSD certificate here independently confirms all dominant minors and invariant values.

This is exact finite-dimensional algebra; it does not claim any Wilson-measure estimate.

---

## 3. Sturm certificates and exact rational optimizer table

### 3.1 Stationary equation `q_k(m)=1`

`certificates.json -> stationary_polys` stores for each `k=1..12`: the primitive integer coefficient list of `Q_k` (ascending), the rational root bracket `[lo,hi]`, the exact Sturm positive-root count and the Sturm count in the bracket. Verification independently:
- rebuilds `Q_k` from `(k,K_1,n_0,u_0)` and asserts coefficient equality with the stored polynomial;
- runs the Euclidean Sturm sequence over `Q` (primitive integer normalization by positive scalars only, so sign variations are preserved) and checks `V(0)-V(+infinity)=1`;
- checks exact signs `Q_k(lo)>0>Q_k(hi)` and `V(lo)-V(hi)=1`.

Sturm's theorem then certifies that `m_k^{root}` is the unique positive root and lies in `(lo,hi)`. Examples (exact root bracket endpoints are stored with denominator `10^12`):

| `k` | degree `Q_k` | `m_k^{root}` bracket | regime at `K_1=1` |
|---:|---:|---|---|
| 1 | 2 | `1/sqrt(2) = 0.7071067811865475...` (exact rational bracket stored) | boundary (`m_1*=1`) |
| 2 | 3 | `[1.054546675598, 1.054546675599]` | interior |
| 3 | 4 | `[1.227491959980, 1.227491959981]` | interior |
| 4 | 5 | `[1.313819421530, 1.313819421531]` | interior |
| 8 | 9 | `[1.394675635278, 1.394675635279]` | interior |
| 12 | 13 | `[1.399726884239, 1.399726884240]` | interior |

For `k=1`, `m_1^{root}=1/sqrt(2)<1=m_b`, which is consistent with the boundary maximizer `m_1*=1`; the Sturm certificate covers the unique stationary point even when it lies outside the maximizing region.

### 3.2 Boundary-threshold equation `q_k(1;K_1)=1`

`certificates.json -> threshold_polys` similarly stores `R_k` for `k=1..12`; the verifier rebuilds `R_k`, checks Sturm uniqueness (`V(0)-V(inf)=1`), bracket isolation, and exact sign change (`R_k(lo)<0<R_k(hi)` for `k>=2`; for `k=1` the exact root `n_0=2` is checked by `R_1(2)=0`). The table of `K_1^{(k)}` brackets (same brackets as in the optimizer table) begins
\[
K_1^{(1)}=2,\quad K_1^{(2)}\in(0.914854215512,\,0.914854215513),\quad
K_1^{(3)}\in(0.720329595866,\,0.720329595867),\ldots,
\]
\[
K_1^{(8)}\in(0.597441904004,\,0.597441904005),\quad
K_1^{(16)}\in(0.594186490871,\,0.594186490872),\quad
K_1^{(32)}\in(0.594173794757,\,0.594173794758),
\]
strictly decreasing toward `K_1^* in [0.594173794563, 0.594173794564]`. For `k>12` the verifier checks the exact `g_k` signs `g_k(K_lo)<1/2<g_k(K_hi)`; monotonicity of `g_k` in `x` (already proved analytically: each summand is strictly increasing) then certifies the bracket. For `k<=12`, the verifier additionally checks `R_k(K_lo)<0<R_k(K_hi)`.

### 3.3 Exact `Phi_k*` brackets

For the interior regime (`m_k* in (lo,hi)`, `q_k(lo)>1>q_k(hi)`), monotonicity gives:
\[
\log\Phi_k(m_k^*)-\log\Phi_k(lo)=\int_{lo}^{m_k^*}\frac{q_k(t)-1}{1+t}\,dt
\le (hi-lo)\frac{q_k(lo)-1}{1+lo}=:dx_k .
\]
Since `q_k(t)>=1` on `[lo,m_k*]` and `q_k(t)<=q_k(lo)` on `[lo,m_k*]`, and `1/(1-x)>=e^x` for `0<=x<1`,
\[
\Phi_k(lo)\ \le\ \Phi_k^*\ \le\ \Phi_k(lo)/(1-dx_k).
\]
Both endpoints are exact rationals; the certificate stores them as `phi_lo`, `phi_hi` and the verifier recomputes equality. In the boundary regime `m_k*=1` and `Phi_k*` is exact rational (`Phi_1*=1/6` for the benchmark). All 32 rows are in `tables/finite_optimizer.csv`; selected certified values:

| `k` | regime | `m_k*` lower display | `Phi_k*` certified lower display | `K_1^{(k)}` lower display | `Phi_k*/Phi_inf*` lower bound |
|---:|---|---:|---:|---:|---:|
| 1 | boundary | 1.000000000000 | 0.166666666667 (`1/6` exact) | 2.000000000000 | 2.635223938976 |
| 2 | interior | 1.054546675598 | 0.100088338697 | 0.914854215512 | 1.582531116880 |
| 3 | interior | 1.227491959980 | 0.078922946550 | 0.720329595866 | 1.247877828491 |
| 4 | interior | 1.313819421530 | 0.070520870608 | 0.651180143510 | 1.115029718535 |
| 8 | interior | 1.394675635278 | 0.063671087371 | 0.597441904004 | 1.006725441965 |
| 16 | interior | 1.400042578765 | 0.063247386246 | 0.594186490871 | 1.000026157872 |
| 32 | interior | 1.400063624710 | 0.063245731897 | 0.594173794757 | 1.000000000399 |

The verifier checks strict monotonicity across rows: `K_1^{(k)}` strictly decreases, `Phi_k*` strictly decreases, and `m_k*` strictly increases for `k>=2`, with every row's exact gain lower bound strictly `>1`.

### 3.4 Infinite quantities by exact tail bounds

The infinite benchmark quantities were bracketed without floating point trust:
- For `g_inf(x)=sum_{j>=0}x/(n_j+x)`, termwise `1/(1+y) in [1-y,1]` with `y=x/(n_0 2^j)` gives for the tail from `J`:
  \[
  \frac{x}{n_0}\frac{2}{2^J}-\Bigl(\frac{x}{n_0}\Bigr)^2\frac{4}{3\cdot 4^J}\ \le\ \sum_{j\ge J}\frac{x}{n_j+x}\ \le\ \frac{x}{n_0}\frac{2}{2^J}.
  \]
  Exact finite sums plus these tail bounds certify `g_inf(Klo)<1/2<g_inf(Khi)` for `Klo=0.594173794563`, `Khi=0.594173794564`, giving `K_1^* in [Klo,Khi]`. (Values: `g_inf-1/2` interval at `Klo` has upper endpoint `-5.37e-13<0`; at `Khi` lower endpoint `+1.77e-13>0`.)
- For `g_inf'(x)=sum n_j/(n_j+x)^2`, using `(1+y)^{-2} in [1-2y,1]` gives exact rational brackets; the certificate stores `Dlo=0.714110505194929` (lower bound at `Khi`) and `Dhi=0.714110505195275` (upper bound at `Klo`), and `D2lo=0.617733569000964` at `x=0.915` (valid because `K_1^{(2)}<0.915`, certified by `g_2(0.915)>1/2`).
- For `q_inf(m)=((1+m)/m) sum_{j>=0}1/(m n_j+1)`, the same geometric tail bounds certify `q_inf(mlo)>1>q_inf(mhi)` for `mlo=1.400063625031`, `mhi=1.400063625032`, hence `m_inf* in [mlo,mhi]`. The derivative bound `|q_inf'(m)|` uses the closed form `(1/m^2)S_inf(m)+((1+m)/m) sum n_j/(m n_j+1)^2` and the same tail bounds, giving `Qlo=0.88771236331649` (lower bound at `mhi`) and `Qhi=0.887712363317971` (upper bound at `mlo`).
- For `Gamma_inf(m)=P(K_0/n_0)H_inf(m;K_1)`, each `log(1+x)` is bracketed by the outward-rounded atanh series `2 sum y^{2n+1}/(2n+1)` with `y=x/(2+x)` on grid `10^{-30}`, and the small tails by `x-x^2/2 <= log(1+x) <= x`; `exp` is bracketed by a quantized Taylor lower bound and Taylor-with-remainder upper bound after halving the argument below `1/2`. At `m=mlo` this gives `Phi_inf(mlo) in [0.0632457318718105, 0.0632457318718132]`. Monotonicity up to `m_inf*` plus the integral bound gives
  \[
  \Phi_\infty^*\in\Bigl[\Phi_\infty(mlo)_{lo},\ \Phi_\infty(mlo)_{hi}\cdot\exp\bigl((mhi-mlo)(q_\infty(mlo)_{hi}-1)/(1+mlo)\bigr)\Bigr]
  \]
  with `dx=9.88e-26`, yielding the stored interval `[0.0632457318718105, 0.0632457318718132]`.

All intermediate intervals and the exact `dx`, `Phi_inf*` bracket are re-derived and compared for exact equality by the verifier.

---

## 4. Sharp `2^{-k}` convergence laws

### Theorem B (`PROVED`; exact rational certificates)

With the benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`:
1. **Threshold gap.** Let `K_1^*` solve `g_inf(K)=1/2`, `K_1^{(k)}` solve `g_k(K)=1/2`. Then `K_1^{(k)} > K_1^*` and
   \[
   \lim_{k\to\infty}2^k(K_1^{(k)}-K_1^*)=C_K:=\frac{2K_1^*}{n_0\,g_\infty'(K_1^*)} \in [0.832047407565474,\ 0.832047407567278].
   \]
   Two-sided bounds for all `k>=2`: `0.79 <= 2^k(K_1^{(k)}-K_1^*) <= 1.62`; for all `k>=4`: `0.82 <= ... <= 1.08`; for all `k>=8`: `0.83 <= ... <= 0.97`.
2. **Optimizer gap.** Let `m_inf*` be the unique root of `q_inf(m)=1` and `m_k*` the finite maximizer. Then `m_k* < m_inf*` and
   \[
   \lim_{k\to\infty}2^k(m_\infty^*-m_k^*)=C_m:=\frac{2K_1(1+m_\infty^*)}{(m_\infty^*)^2 n_0\,|q_\infty'(m_\infty^*)|}\in[1.37928794896658,\ 1.37928794897142].
   \]
   For all `k>=2`: `0.58 <= 2^k(m_inf*-m_k*) <= 2.12`; for all `k>=4`: `0.61 <= ... <= 1.52`; for all `k>=8`: `1.35 <= ... <= 1.39`.
3. **Rate gain.** Let `Phi_inf*=max_m Phi_inf(m)`. Then `Phi_k*/Phi_inf* > 1` for every finite `k` and
   \[
   \lim_{k\to\infty}2^k\Bigl(\frac{\Phi_k^*}{\Phi_\infty^*}-1\Bigr)=C_\Phi:=\frac{2(K_0+r(m_\infty^*)K_1)}{n_0}\in[1.71425325400990,\ 1.71425325401041],
   \qquad r(m)=\frac{1+m}{m}.
   \]
   For all `k>=2`: `1.55 <= 2^k(Phi_k*/Phi_inf*-1) <= 3.46`; for all `k>=4`: `1.68 <= ... <= 1.98`; for all `k>=8`: `1.71 <= ... <= 1.73`.

*Proof.* Write `g_inf(x)-g_k(x)=T_k(x)=sum_{j>=k}x/(n_j+x)`. For `y=x/(n_0 2^j)` and `x/(n_0 2^k)<=1`, `1/(1+y)>=1-y` yields
\[
\frac{x}{n_0}\frac{2}{2^k}\Bigl(1-\frac{x}{n_0}\frac{2}{3\cdot 2^k}\Bigr)\le T_k(x)\le \frac{x}{n_0}\frac{2}{2^k}.
\tag{1}
\]
`g_inf(K_1^*)-g_k(K_1^*)=T_k(K_1^*)` and `g_k(K_1^{(k)})-g_k(K_1^*)=T_k(K_1^*)`; since `g_k` is increasing and `g_k'(x)=sum_{j<k}n_j/(n_j+x)^2` is decreasing, the mean value theorem gives
\[
\frac{T_k(K_1^*)}{g_k'(K_1^*)}\ \le\ K_1^{(k)}-K_1^*\ \le\ \frac{T_k(K_1^*)}{g_k'(K_1^{(k)})}.
\]
Also `g_k'(K_1^*) <= g_inf'(K_1^*)`, `g_k'(K_1^{(k)}) >= g_inf'(K_1^{(k)}) - (2/n_0)2^{-k} >= g_inf'(0.915) - (2/n_0)2^{-k}` (using `K_1^{(k)}<=K_1^{(2)}<0.915` and `g_inf'` decreasing), and `T_k(x)` is increasing for `x` near `K_1^*`; substituting (1) and the certified brackets for `K_1^*`, `g_inf'(K_1^*)`, `g_inf'(0.915)` gives the stated constants and the three regimes; the fractional expressions in `2^k` are monotone in `k`, so checking at `k0=2,4,8` suffices (the verifier also spot-checks larger `k`). The limit `C_K` follows as `T_k(K_1^*)/(2^{1-k})=2K_1^*/n_0+O(2^{-k})` and `g_k'(K_1^{(k)})->g_inf'(K_1^*)` by continuity (the tail derivative is `O(2^{-k})`).

For the optimizer set `S_inf(m)=sum_{j>=0}K_1/(m n_j+K_1)`, `q_inf=((1+m)/m)S_inf`. Then `q_k<q_inf` termwise for `K_1>0`, so `q_k(m_inf*)<1`, hence `m_k*<m_inf*` when the finite and infinite optima are interior (the case for all `k>=2`). Let
\[
\delta_k:=\frac{1+m_\infty^*}{m_\infty^*}\sum_{j\ge k}\frac{K_1}{m_\infty^* n_j+K_1},
\qquad\text{so}\qquad q_k(m_\infty^*)=1-\delta_k.
\]
The tail sum in `delta_k` is bracketed by the same `1/(1+y)` inequality: with `b_j=m_inf* n_0 2^j+K_1`,
\[
\frac{K_1}{m_\infty^* n_0}\frac{2}{2^k}-\frac{K_1^2}{m_\infty^{*2}n_0^2}\frac{4}{3\cdot 4^k}
\ \le\ \sum_{j\ge k}\frac{K_1}{b_j}\ \le\ \frac{K_1}{m_\infty^* n_0}\frac{2}{2^k}.
\tag{2}
\]
The mean value theorem gives `delta_k = |q_k'(xi_k)|(m_inf*-m_k*)` for some `xi_k in (m_k*,m_inf*)`. By the explicit formula
\[
|q_k'(m)|=\frac{1}{m^2}S_k(m)+\frac{1+m}{m}\sum_{j<k}\frac{K_1 n_j}{(m n_j+K_1)^2},
\]
`|q_k'|` is strictly decreasing in `m`, so `|q_k'(xi_k)| in [|q_k'(m_inf*)|, |q_k'(m_k*)|]`, and
\[
|q_k'(m_\infty^*)|\ \ge\ |q_\infty'(m_\infty^*)|-\frac{1}{(m_\infty^*)^2}S^{tail}_k-\frac{1+m_\infty^*}{m_\infty^*}T^{tail}_k
\ \ge\ |q_\infty'(m_\infty^*)|-\Bigl[\frac{K_1}{(m_\infty^*)^3 n_0}+\frac{(1+m_\infty^*)K_1}{(m_\infty^*)^3 n_0}\Bigr]\frac{2}{2^k},
\]
with `S^tail_k=sum_{j>=k}K_1/(m_inf* n_j+K_1)` and `T^tail_k=sum_{j>=k}K_1 n_j/(m_inf* n_j+K_1)^2`, using `S^tail_k<=(K_1/(m_inf* n_0))2^{1-k}` and `T^tail_k<=(K_1/(m_inf*^2 n_0))2^{1-k}`. For the upper derivative bound, every `xi_k >= m_k* >= 1`, so `|q_k'(xi_k)| <= |q_k'(1)| <= |q_inf'(1)|` (certified `<=1.957194821307885`); for `k>=8`, `q_8(1.39)>1` and `q_k(1.39)>=q_8(1.39)>1` imply `m_k*>1.39`, giving the sharper `|q_k'(xi_k)| <= |q_inf'(1.39)| <= 0.90280009954973`. Combining (2) with these derivative brackets gives the stated bounds for `k>=2,4,8` (again `2^k`-normalized bound expressions are monotone in `k`, checked at the boundary `k0`). The limit `C_m` follows since the normalized tail tends to `2K_1(1+m_inf*)/(m_inf*^2 n_0)` and `|q_k'(xi_k)|->|q_inf'(m_inf*)|` (tails vanish and `m_k*->m_inf*`).

For the gain, `Phi_k(m)=Phi_inf(m) tail_k(m)` where `tail_k(m)=Gamma_inf(m)/Gamma_k(m)=prod_{j>=k}C_B^*(n_j;m)>1`. Lower bound: `Phi_k* >= Phi_k(m_inf*)=Phi_inf* tail_k(m_inf*)`, so `G_k:=Phi_k*/Phi_inf* >= tail_k(m_inf*)`. Upper bound: `G_k = tail_k(m_k*) Phi_inf(m_k*)/Phi_inf* <= tail_k(m_k*)`. Since `m_k* >= 1` and `tail_k` is decreasing in `m` (for `K_1>0`, `r(m)` is decreasing), `tail_k(m_k*) <= tail_k(m_inf*) exp(E_k)` where, by the mean value theorem applied to `log tail_k` on `[m_k*,m_inf*]`,
\[
E_k:= (m_\infty^*-m_k^*)\sup_{m\in[m_k^*,m_\infty^*]}\Bigl|\frac{d}{dm}\log tail_k(m)\Bigr|,
\qquad
\Bigl|\frac{d}{dm}\log tail_k(m)\Bigr|\le \frac{K_1}{n_0}\frac{2}{2^k}
\]
because `|dr/dm|=1/m^2<=1` and `n_j-K_1+rK_1>=n_j`. Also for `mu=m_inf*`
\[
\tau_k(\mu):=\log tail_k(\mu)=\sum_{j\ge k}\Bigl[\log\Bigl(1+\frac{K_0}{n_j}\Bigr)+\log\Bigl(1+\frac{r(\mu)K_1}{n_j-K_1}\Bigr)\Bigr].
\]
Using `x-x^2/2 <= log(1+x) <= x`, `r(mhi)<=r(mu)<=r(mlo)`, `1/(n_j-K_1)<=1/n_j * 1/(1-K_1/(n_0 2^k))`, and the exact geometric sums `sum_{j>=k}1/n_j=(1/n_0)2^{1-k}`, `sum_{j>=k}1/n_j^2=(1/n_0^2)(4/3)4^{-k}`, one obtains rational `tau_k^{low} <= tau_k(mu) <= tau_k^{up}`; then
\[
e^{\tau_k^{low}}-1\le tail_k(\mu)-1\le G_k-1\le \exp(\tau_k^{up}+E_k)-1
\]
(with `G_k>=tail_k(mu)` for the lower bound and `G_k<=tail_k(mu)e^{E_k}` for the upper). Taking `m_gap_up_scaled=C_m^{up}` in `E_k=(m_inf*-m_k^*)K_1(1/n_0)2^{1-k}` yields the bounds for `k>=2,4,8`, with the sharper derivative bound for `k>=8`; the explicit expressions are those implemented in `certcore.phi_gap_bounds` and re-derived in the verifier. As `k->infinity`, `tau_k(mu)/(2^{-k}) -> 2(K_0+r(mu)K_1)/n_0=C_Phi`, `tau_k^{low}/(2^{-k})` and `tau_k^{up}/(2^{-k})` both tend to `C_Phi`, and `E_k=O(4^{-k})`, giving the limit `C_Phi`. The fractional bounds are monotone in `k` (the `2^k`-normalized lower bound is `const1 - const2*2^{-k}` with positive `const2` and increases with `k`; the normalized upper bound decreases with `k`), so exact evaluation at `k0=2,4,8` certifies all `k>=k0`; the verifier additionally spot-checks `k0+1,2,4,8,16`. ∎

**Exact limit constants (brackets in `certificates.json -> infinite`).**
\[
C_K\in[0.832047407565474,\,0.832047407567278],\quad
C_m\in[1.37928794896658,\,1.37928794897142],\quad
C_\Phi\in[1.71425325400990,\,1.71425325401041].
\]
The three bounds for `k>=2,4,8` are cross-checked in `certificates.json -> asymptotics.regimes[*].at_k0` by exact rational comparisons; the verifier recomputes the bound functions and asserts both exact equality with stored values and containment in the stated clean rational constants.

---

## 5. `k=2` linear-slice counterexample: interior minimum beats both endpoints

The prior `k=1` linear-slice theorem states that along a line `K_0+lambda K_1=B` at `a=0,n_0=2,k=1`, the minimum of `Phi` over the segment is at one of the two endpoint allocations (`K_0=B,K_1=0`) or (`K_0=0,K_1=B/lambda`). This does **not** extend to `k=2`:

**Theorem C (`COUNTEREXAMPLE`, exact rational + Sturm certificate).** Fix `k=2`, `K_0=0` input `n_0=2`, `a=0`, and the slice `K_0+4K_1=4`, `K_1 in [0,1]` (so `K_0=4-4K_1`). Let `Phi_2*(K_1)=max_{m>0}Phi_2(m;K_0(K_1),K_1)`. Then:
1. For `0<=K_1<=K_1^{(2)} in [0.914854215512,0.914854215513]`, the optimizer is the boundary `m_2*=1` and
   \[
   \Phi_2^*(K_1)=\psi(K_1):=\frac{4-K_1}{2(3-2K_1)(2+K_1)(4+K_1)}.
   \]
   `\psi` decreases strictly on `(0,t*)` and increases strictly on `(t*,0.92)`, where `t* in [0.412845096385, 0.412845096416]` is the unique root of
   \[
   N(t):=-4t^3+15t^2+72t-32=0
   \]
   in `(0,0.92)` (Sturm: `N` has exactly 2 positive roots, exactly 1 in `(0,0.92)`, none in `(0.5,0.92)` or `(0.5,3)`, and `N(0)=-32<0<N(0.92)`).
2. The total slice minimum is attained at the interior allocation `t*=K_1=0.412845096385..096416`, `K_0=4-4t*=2.3486...`, with
   \[
   \Phi_2^*(t^*)<0.077473038031<\frac{1}{12}=\Phi_2^*(0)<0.09<\Phi_2^*(1)=0.1000883386... .
   \]
   Hence both endpoint allocations are strictly worse than the interior minimizer, so the endpoint conclusion of the `k=1` slice theorem is false at `k=2`.

*Proof.* On the boundary branch `m=1` (`u=2,r=2`), `Gamma_2=P_2((4-4t)/2)H_2(1;t)=(3-2t)(2-t)\cdot (2+t)(4+t)/((2-t)(4-t))`, so `Phi_2=1/(2 Gamma_2)` simplifies to `\psi(t)` exactly. Differentiating `log\psi` gives
\[
\frac{d}{dt}\log\psi(t)=-\frac{1}{4-t}+\frac{2}{3-2t}-\frac{1}{2+t}-\frac{1}{4+t}=\frac{N(t)}{(4-t)(3-2t)(2+t)(4+t)},
\]
with the denominator positive on `0<=t<=0.92`; the numerator is exactly `-4t^3+15t^2+72t-32`. The Sturm certificate (independently re-checked in `certificates.json -> slice_k2`) gives the root count; since `t*<0.5<K_1^{(2)}<0.92`, `\psi` attains its unique minimum on `[0,K_1^{(2)}]` at `t*`. Evaluating `\psi` at a rational bracket of `t*` of width `<3.2e-11` gives both endpoint values `<0.077473038031`; exact sign tests certify they are `<1/12`. For `t in [K_1^{(2)},1]`, `Phi_2*(t)>=Phi_2(1;K_0(t),t)=\psi(t)` (value at `m=1` is a lower bound on the maximum over `m`), and `\psi` is increasing on `[t*,3)` because `N>0` there (`N` has no root in `(0.5,3)` and `N(3)>0`), so `\psi(t)>=\psi(K_1^{(2)})>\psi(t*)`. At `t=1`, the certified table interval for `Phi_2*(1)` has lower endpoint `0.100088338696...>9/100>\psi(t*)`. Thus the global minimum over `[0,1]` is the interior point `t*`, strictly below `\psi(0)=1/12` and `\Phi_2*(1)`. ∎

*Certified values (exact rational brackets in `certificates.json -> slice_k2`).* Root bracket `t* in [0.412845096385, 0.412845096416]`; `\psi(t*)` upper bound `0.07747303803034196...<1/12`; endpoint interval at `K_1=1` from row `k=2` of the optimizer table has lower bound `0.100088338696...`. The verifier checks all Sturm counts, signs, the root bracket, `t_hi<K_1^{(2)}_{lo}`, `\psi` endpoint equality, and strict inequalities.

This is a `COUNTEREXAMPLE` to extending the `k=1` endpoint allocation theorem to `k=2`; it is not a counterexample to any `k=1` claim or to the existence of the finite optimizer.

---

## 6. Scope, Wilson instantiation, and ledger adjudication

- **What is proved.** The finite-level optimizer `m_k*`, `Phi_k*`, thresholds `K_1^{(k)}`, infinite limits `K_1^*`, `m_inf*`, `Phi_inf*`, and the `k=1..32` bracket table are certified in exact rational arithmetic for the benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`; the `k<=12` unique-root and bracket-isolation facts are certified by exact Sturm sequences over integer polynomials; the `2^{-k}` laws are proved analytically with explicit rational tail/derivative bounds and exact limit constants; the cross-leakage PSD witnesses and the `k=2` slice counterexample are exact.
- **What remains `OPEN` (unchanged).** Actual 4D SU(2) Wilson all-`f`, level-uniform bounds `(M1)` `beta_0<=1+K_0/n`, `(M2)` `kappa<=K_1/n` (or `K_1/n^2`), `(M3)` fixed-margin `alpha<=u_0-m` with uniform `m>0`, `(M4)` uniformity on intermediate non-Wilson tower laws, together with `(H1)` on all tori and the diagonal-limit/nontriviality/regularity package. No scalar-block, finite-model, or conditional computation here is an actual Wilson estimate; the Wilson instantiation of the optimizer remains `OPEN` with the same exact failing lemmas. The finite-scale Cor. 102 consumer constants (`Phi_k*`, gap constants `16 Phi_k*/(625 e^2 ell)` and `Phi_k*/(16 e^2 ell)`) are `PROVED-CONDITIONAL` on those open inputs and inherit the prior report's formulas; at `k=1` benchmark `Phi_1*=1/6` gives the inherited exact constants `4/(1875 e^2)` and `1/(192 e^2)` at `ell=2`.
- **Ledger items.** `C07-L2` moved as stated in the Integrator card (certified finite-level optimizer + sharp `2^{-k}` laws + `k=2` frontier slice obstruction; Wilson instantiation `OPEN`). `C07-L3` (`n^{-2}` branch) is not touched here; `C07-L4` DAG/consumer constants not re-proved, only the finite-horizon constants feeding them are certified.

---

## 7. Reproducibility, files, and corruption tests

All files are pure Python 3 standard library (`fractions`, `decimal` not used for certificates; `json` only for I/O), deterministic, with no network or external file reads.

| File | Role |
|---|---|
| `certlib.py` | exact Fraction polynomial arithmetic, Sturm sequences (primitive integer normalization preserving signs), outward-rounded rational `exp`/`log(1+x)` brackets, exact determinant/positive-definiteness helpers |
| `certcore.py` | benchmark definitions `q_k`, `Gamma_k`, `Phi_k`, `Q_k`, `R_k`, infinite-tail bracket functions, analytic `2^{-k}` bound functions |
| `make_certificates.py` | builds `certificates.json` (373,491 bytes) and `tables/finite_optimizer.csv`, `tables/rational_certificates.txt` |
| `verify_certificates.py` | independent verifier: reads `certificates.json`, re-derives every check from primitive formulas using `certlib` only (no generator module imported); `--corrupt` runs 12 mutation tests |
| `checks.py` | top-level runner: verifier + corruption tests; `python3 checks.py > checks.log` |
| `checks.log` | full log: `certificate verification: 641 checks, 0 errors -> PASS`; `corruption tests: 12/12 rejected -> PASS`; `SUMMARY PASS=653 FAIL=0` |
| `tables/finite_optimizer.csv` | certified `k=1..32` table (regime, exact bracket decimal displays, gain lower bound) |
| `tables/rational_certificates.txt` | exact numerator/denominator brackets for infinite quantities and slice witness |
| exploratory `explore*.py` | scratch derivations retained for transparency only; no certified claim depends on them |

**Reproduce.**
```
python3 make_certificates.py
python3 verify_certificates.py
python3 verify_certificates.py --corrupt
python3 checks.py > checks.log 2>&1
```
Expected: `VERIFY checks=641 errors=0`, `RESULT: PASS`; `CORRUPTION TESTS: 12/12 rejected`; `SUMMARY PASS=653 FAIL=0`.

**Corruption tests (all rejected by the independent verifier):**
1. `cross_leakage_delta2`: increment stored `delta^2` numerator in the strict 4x4 witness -> invariants recomputation mismatch.
2. `stationary_poly_coeff`: change `Q_6` constant coefficient -> polynomial identity mismatch.
3. `stationary_bracket`: move `Q_4` bracket lower endpoint above the upper endpoint -> sign-bracket failure.
4. `threshold_bracket`: lower `R_5` upper endpoint to `1/2` -> sign-bracket failure.
5. `table_phi_lo`: double row `k=5` `phi_lo` -> exact lower-bound mismatch.
6. `table_K_hi`: move row `k=8` threshold bracket upper endpoint to `0.1` -> exact `g_8` sign failure.
7. `infinite_K_bracket`: collapse `K*` bracket to its lower endpoint -> `g_inf(hi)>1/2` certificate failure.
8. `infinite_Phi_inf`: replace `Phi_inf*` upper endpoint by `0.1` -> gain bracket equality failure (also Phi_inf bracket ordering).
9. `asymptotic_constant`: tighten `k>=8` `Phi` upper constant to `1.72` -> clean-bound containment failure.
10. `slice_root_bracket`: set slice root upper bracket to `0.3` -> sign/order failure.
11. `slice_poly`: perturb `N` coefficient `72 -> 73` -> polynomial identity and Sturm-count failure.
12. `infinite_CK`: set `C_K` lower bound to `1/2` -> limit-constant equality failure.

---

## 8. Exact label ledger

- `PROVED`: Sturm uniqueness and bracket isolation for `Q_k`, `R_k` (`k=1..12`, exact integer polynomials and exact sign checks); exact rational brackets for `m_k*`, `Phi_k*`, `K_1^{(k)}` (`k=1..32`); exact infinite brackets `K_1^*`, `m_inf*`, `Phi_inf*`; analytic `2^{-k}` laws and exact limit constants `C_K`, `C_m`, `C_\Phi` with two-sided bounds for `k>=2,4,8`; exact PSD/frontier identities for the two cross-leakage witnesses; exact `k=1` values `K_1^{(1)}=2`, `m_1*=1`, `Phi_1*=1/6`; exact `k=2` threshold polynomial `3x^2+6x-8` and root `(sqrt(33)-3)/3`.
- `COUNTEREXAMPLE`: `k=2` linear slice `K_0+4K_1=4` interior minimum at `t*=0.412845096...` with value `<0.077473038031<1/12`, refuting extension of the `k=1` endpoint theorem to `k=2`.
- `NUMERICAL`: decimal displays in tables/report are rounded representations of exact rational brackets; no numerical-only claim is load-bearing.
- `PROVED-CONDITIONAL` (inherited, contextual): finite-scale Cor. 102 rates `Phi_k*` and gap constants under `(M1)-(M4)+(H1)` and diagonal-limit inputs; not re-proved here beyond exact `Phi_k*` certification.
- `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, diagonal-limit/nontriviality/regularity, mass gap/continuum existence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
