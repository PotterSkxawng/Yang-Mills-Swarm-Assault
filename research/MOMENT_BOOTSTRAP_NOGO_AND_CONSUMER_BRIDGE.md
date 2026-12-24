# earlier report - Moment-bootstrap no-go, rank/tail threshold, and C25 moonshot→consumer bridge

**Slot:** earlier report · **Campaign:** C25 (Moonshot alternate frameworks) · **Role:** Bridge/Consumer 2 (B2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN` (no result below is an actual 4D SU(2) Wilson proof).

---

## 0. Bottom line

1. **`COUNTEREXAMPLE` / `PROVED` - finite-moment transfer-matrix bootstrap cannot lower-bound a spectral gap.** For every `K>=1` there is a nonempty open class of excited trace vectors `b=(b_1,...,b_K)`, realized by positive trace-class operators (simple Perron eigenvalue 1, positive excited spectrum in `(0,1)`), such that for every small `eps>0` there are **same-rank, same-dimension** positive trace-class operators with identical `Tr(T^j)` for `j=1,...,K` but spectral gap `eps -> 0`. Proven by an exact inverse-function-theorem/Vandermonde argument; exact rational certificates are given for `K=2` (gap `1/10000` vs `>1/25`, both rank 3) and `K=3` (Prouhet-Tarry-Escott pair with gaps `2/13` vs `1/13`, both rank 4). A C25 transfer-matrix bootstrap must therefore supply an extra `RANK_OR_TAIL` or `TRACE/PURITY` input; moment data alone cannot enter `CoreA`, `(B°)`/`(B_tun)`, `H2_diag`, or a Lean gap statement with a positive constant.
2. **`PROVED` - sharp one-moment gap bound and trace/purity constants.** For `b_s=Tr(T^s)-1=sum_i lambda_i^s`: `lambda_1^s<=b_s`, so `sE_1>=-log b_s` whenever `b_s<1` (equality at rank-one excited spectrum). Under the one-box trace target `X(s)=log(1+b_s)<=c:=1/8192`:
   ```
   delta = e^c-1 = 1.220777633837710765...e-4,
   L = log(1/delta) = 9.010852311502157306...,
   sE_1 >= L.
   ```
   The first moment alone suffices in the `b_s<1` regime; higher moments are unnecessary for trace→gap. Exact comparisons with the thermal-purity interface (`1-Q<=eps => sE_1>=G(eps)`): `M_inf(delta)=1-e^{-2c}=0.000244110825102783... < 1/4096 < 1/450`, `G(1/450)=2 log(15+4 sqrt(14))=6.800168828226679... < L` (proved exactly by `delta*(449+120 sqrt(14))<1`). The `1/450` purity criterion is strictly weaker than the trace target at the same `s`.
3. **`PROVED` - rank threshold (positive bridge).** If the excited spectrum has at most `r` positive eigenvalues (with multiplicity), `b_1,...,b_r` determine it exactly by Newton identities; for `K<r` the gap is not determined (Theorem 2 in rank `K+1<=r`). If a certified truncation has `||T-T_N||_op<=eta` and `T_N` rank `<=D` with `K>=D` moments, Weyl's inequality brackets the gap to `eta`. This is the exact interface by which C25 computations can enter the consumer DAG. Actual 4D Wilson `X_N(s)<=c` and uniform 4D `(rank,tail)`/operator-norm tail remain `OPEN`; the single-plaquette additive tail `eta_N(beta)` of earlier report is `PROVED` only in its class-function scope.
4. **Consumer DAG and framework audit (`PROVED-CONDITIONAL` graph, acyclic).** `consumer_dag.json` (23 nodes, 12 hyperedges) links the C25 moonshot interfaces to existence (`CoreA -> Smith_gap`), trace (`CTL_s`,`Xcont_below_c`), UV/OPE (`I1`,`I2`,`OPE`,`FT`) and mass-gap routeI (`H2_diag -> WallII_gap`) chains. The blocked moment-only route has no edge into any consumer theorem. Tensor-network, stochastic-localization, random-cluster/loop-equation, toron, exact-RG and Glauber routes are mapped to existing obstructions/roots; none closes an actual-Wilson root.

---

## 1. Framework → consumer-chain map (C25 B2 audit)

| Alternate framework | Consumer targets | Exact status / interface needed | Obstruction or root |
|---|---|---|---|
| Transfer-matrix / moment bootstrap | `Xcont_below_c`, `CoreA`, `(B°)`, `sE_1` | **Blocked without rank/tail** (Theorem 2). Positive interface: Theorem 1 (trace target), Theorem 3 (rank/Newton/Weyl). | new earlier report; nodes `MOMENT_NOGO`, `ONE_MOMENT_GAP`, `RANK_OR_TAIL`, `TRACE_X_s_c` |
| Constructive QFT (Balaban/Smith RG) | `CoreA`, `Smith_gap`, `O4c`, `(B_tun)`, `E` | `PROVED-CONDITIONAL` on printed Balaban/Smith readings; roots `SI+`, `O4c` readings, `Xcont_below_c` remain `OPEN`. | earlier report DAG; earlier report §2.3 |
| Stochastic localization | `H2_diag`, `BP_loc`, `WallII_gap` | Local tilts cannot change cross-block Hessians; nonlocal loop tilts evade that but meet compactness/curvature-floor obstruction; free-Maxwell Langevin gap `4 sin^2(pi/L)->0`. No 4D closure. | earlier report/87, earlier report |
| Random-cluster / loop equations | strong-coupling polymer positivity, `H2` | SU(2) seam recoupling is signed (rank-2 singlet space, 6j signs); no positive FK/random-cluster representation. Unmarked closed-loop SD identity is `0=0` in SU(2); colour-marked insertion needed. | earlier report; earlier report; earlier report |
| Tensor networks / area law | `H2_diag`, `(BL)`, transfer gap | Exact character TN exists, but area law + RP + low bond dimension + transfer gap does **not** imply `(H2)` or `(BL)`; character tail grows with `beta_W`; gap can close at bond dimension 2 (2D Z2). | earlier report Theorems 2.1-2.4 |
| Semiclassical / toron | `(B°)`, `(B_tun)`, tuned box | Exact anisotropic one-loop holonomy max at `(1/2,1/2,1/2)`; reduced constant-mode failure for all `beta>=0.21`; actual Wilson closure `OPEN`. | earlier report/017/020/021; earlier report §2.1 |
| Exact RG | `(CF)_SN`, `(CB0)/(CB1)`, terminal landing | Conditional on cumulant/norm specifications and recoupling positivity; no seed `E`/terminal landing for actual Wilson. | report C08 scope; earlier report §2.3 |
| Glauber / dynamics | spectral gap, `(H1)/(H2)` | Spectral-localization/heat-bath hypotheses fail to imply uniform `(H1)/(H2)`; heat-bath LSI `+inf`; no actual Wilson dynamics theorem. | earlier report; earlier report §2-4 |

Bridge rule: no qualitative structure (`RP + area law + low-D TN + gap`, finite moments, local tilt, or signed loop gas) may substitute for a quantitative Wilson estimate; each C25 route must name the exact hypothesis node it supplies and the exact consumer node it enters.

---

## 2. Theorem 1 - Sharp one-moment bound and exact constants (`PROVED`)

**Setting.** Let `T` be positive self-adjoint trace-class on a Hilbert space with simple Perron eigenvalue `1` and excited eigenvalues `1 > lambda_1 >= lambda_2 >= ... >= 0` (finite trace power at scale `s>0`). Put `a_i := lambda_i^s in (0,1]`, `b_s := sum_i a_i = Tr(T^s)-1`, `X(s) := log Tr(T^s)=log(1+b_s)`, `sE_1 := -log lambda_1`.

**Theorem 1.** (i) `lambda_1^s = max_i a_i <= sum_i a_i = b_s`, with equality iff all positive `a_i` equal `lambda_1^s`.
(ii) If `b_s<1`, then `sE_1 >= log(1/b_s)`. If `X(s)<=c=1/8192`, then `b_s<=delta=e^c-1` and `sE_1 >= L := log(1/delta) = 9.010852311502157306...`.
(iii) Sharpness: for any `R>=1`, `rho>0`, the strictly positive stochastic kernel `T_R(rho)=((1-rho)/(R+1)) J_{R+1}+rho I_{R+1}` has eigenvalues `1` and `rho` (multiplicity `R`), so `b_s=R rho^s` and `sE_1=log(1/rho)=log(R/b_s)>=log(1/b_s)`, equality at `R=1` for fixed `b_s`; at `b_s=delta,R=1` the value `sE_1=L` is attained.

*Proof.* (i) is `max a_i <= sum a_i` for a summable nonnegative family, with equality iff every nonzero term equals the max. (ii) take `-log` of `lambda_1^s<=b_s` when `b_s<1`; `X(s)<=c` is `1+b_s<=e^c`. (iii) `T_R(rho)1=1` and `T_R(rho)v=rho v` on `1^perp`; entrywise positive for `rho<1`. `QED`.

**Exact constants audit** (`checks.py` §1: exact rational exp intervals + 80-digit Decimal):
```
c            = 1/8192 = 0.0001220703125
delta        = 0.0001220777633837710765035196704053169651875701...
L=log(1/del) = 9.010852311502157306090797389675917573914758441...
G(1/450)     = 6.800168828226679001400374428489734129039565746...
log 8192     = 9.010913347279289022424017578956295384981501746...
M_inf        = 0.000244110825102783... < 1/4096 < 1/450
M_1          = 2 delta/(1+delta)^2 > 1/4097  (exact rational interval)
G(1/450) < L (exact rational test delta*(449+120 sqrt(14))<1)
L < log 8192 (since delta > 1/8192, from e^c > 1+c)
```
Thus `X(s)<=c` dominates the `1/450` purity criterion by `L-G(1/450)=2.210683483...` in `sE_1`, and implies `1-Q<=M_inf(delta)<1/4096`; `M_1>1/4097` shows `1-Q<=1/4097` is strictly stronger than the trace input. The purity theorem `1-Q<=eps => sE_1>=G(eps)` is quoted from earlier report as comparator; its constants were re-certified here.

---

## 3. Theorem 2 - Finite-moment bootstrap no-go (`PROVED` + `COUNTEREXAMPLE`)

**Theorem 2.** Fix `K>=1`. Choose distinct `0<x_1<...<x_K<1` and define `b_j := 1 + sum_{i=1}^K x_i^j` (`j=1,...,K`), the excited trace moments of `T_0:=diag(1,1,x_1,...,x_K)`.
1. There exists `eps_0>0` such that for every `eps in (0,eps_0)` there are distinct `y_1(eps),...,y_K(eps) in (0,1-eps)` with
   ```
   sum_{i=1}^K y_i(eps)^j = b_j - (1-eps)^j,   j=1,...,K.
   ```
   Thus `T_eps := diag(1, 1-eps, y_1(eps),...,y_K(eps))` is positive trace-class with **simple** Perron eigenvalue `1`, excited eigenvalues `1-eps,y_1,...,y_K` all in `(0,1)`, exactly the same power traces `Tr(T_eps^j)=Tr(T_0^j)=1+b_j` for `j=1,...,K`, the **same excited rank `K+1` and dimension `K+2`**, and spectral gap `g(T_eps)=eps -> 0`.
2. Hence for the same fixed `(b_1,...,b_K)` and same rank/dimension there are operators with gap `g(T_{eps_0})>0` and operators with gap `<eps` for every `eps>0`. No function of the first `K` trace moments alone lower-bounds the spectral gap by a positive constant on this class.

*Proof.* Define `Phi: R^K -> R^K` by `Phi_j(y)=sum_i y_i^j`. The Jacobian at `x` is `J_{j,i}=j x_i^{j-1}`, with
```
det J = (prod_{j=1}^K j) * prod_{1<=i<l<=K} (x_l - x_i) != 0.
```
By the inverse function theorem `Phi` has a local inverse near `b' := b-(1,...,1) = Phi(x)`. For small `eps`, `b-((1-eps),...,(1-eps)^K)` is near `b'`, so `y(eps)` near `x` exists with the required moments. Continuity gives `y_i(eps)->x_i`; for small `eps`, the `y_i` are distinct and satisfy `0<y_i<1-eps`. Then `Tr(T_eps^j)=1+(1-eps)^j+sum_i y_i(eps)^j=1+b_j=Tr(T_0^j)`; the largest excited eigenvalue is `1-eps`, so gap `=eps`. `QED`.

**`K=2` numbers.** With `b_1=3/2, b_2=6/5`, `b-(1,1)=(1/2,1/5)=Phi(x)` for `x` the roots of `t^2-(1/2)t+1/40`, i.e. `x={0.443649...,0.056351...}`; `T_0` has excited spectrum `{1,0.44365,0.05635}`.

### 3.1 Exact rational certificate for `K=2` (`checks.py` §2)

Let `b_1=3/2, b_2=6/5`.
- **Spectrum A (rank 2 excited, positive gap):** roots `r_1,r_2` of `t^2-(3/2)t+21/40`; discriminant `3/20>0`; vertex `3/4<24/25`; value at `24/25` is `33/5000>0`; hence `0<r_1<r_2<24/25=0.96`, gap `>1/25=0.04` (roots `0.556351..., 0.943649...`). Exact moments `r_1+r_2=3/2`, `r_1^2+r_2^2=(3/2)^2-2(21/40)=6/5`.
- **Spectrum B_eps (rank 3 excited, gap eps):** `{1-eps,x(eps),y(eps)}` where `x+y=1/2+eps`, `x^2+y^2=1/5+2eps-eps^2`, product `xy=((1/2+eps)^2-(1/5+2eps-eps^2))/2`. For `eps=1/100,1/1000,1/10000`, exact rational discriminant/positivity checks put `x,y in (0,1-eps)`; moments are `(3/2,6/5)` exactly; gap `=eps`.
- **Same-rank ambiguity (rank 3 vs rank 3):**
  - `A'={1/100} U {roots of t^2-(149/100)t+5101/10000}` = `{0.01, 0.53309..., 0.95695...}`. Exact `p(24/25)=13/10000>0`, `p(1/100)=4953/10000>0` and `1/100<vertex=149/200`; roots `>1/100` and `<24/25`, so gap `>0.04`; rank 3; moments `(3/2,6/5)`.
  - `B_{1/10000}` has rank 3, gap `1/10000`, same moments `(3/2,6/5)`.
  Even knowing excited rank 3 and dimension 4 does not remove the ambiguity for `K=2`.

### 3.2 Exact rational certificate for `K=3` (Prouhet-Tarry-Escott; `checks.py` §3)

The integer multisets `{1,5,8,12}` and `{2,3,10,11}` have equal power sums through degree 3: `p_1=26`, `p_2=234`, `p_3=2366`. Scale by `1/13`:
```
A = {1/13, 5/13, 8/13, 12/13}   (rank 4, max 12/13, gap 1/13),
B = {2/13, 3/13, 10/13, 11/13}  (rank 4, max 11/13, gap 2/13).
```
All eight eigenvalues are distinct in `(0,1)`, both rank 4 excited/dimension 5, identical `Tr(T^j)` for `j=1,2,3` (`1+26/13=3`, `1+234/169`, `1+2366/2197`), different gaps. Theorem 2 supplies the continuous `eps->0` family in the same rank-4 class. PTE is classical (Prouhet 1851; Tarry-Escott); shift `+1` and scaling `1/13` preserve equality; no external data/code used.

**Red-team note.** `T_eps` are diagonal positive trace-class operators: valid members of the abstract positive transfer spectral class used in moment/purity bootstraps, but **not** reflection-positive/gauge-invariant/local 4D Wilson transfer matrices. Theorem 2 is a no-go for *moment-only* implications over the abstract transfer class; it does not refute a Wilson-specific bootstrap using spatial locality, gauge invariance, reflection positivity, or a volume-uniform tail. Those inputs must be named in the DAG; none is implied by moment equality alone. The theorem also applies to traces at integer multiples `Tr(T^{ks})` by replacing `lambda_i` with `lambda_i^s`; no claim for arbitrary incommensurate powers.

---

## 4. Theorem 3 - Rank threshold, Weyl/tail bridge, positive interface (`PROVED` / `PROVED-CONDITIONAL`)

**Theorem 3.** Let `T` be positive trace-class with simple Perron eigenvalue `1`.
1. **Newton determination (`PROVED`).** If the excited spectrum has at most `r` positive eigenvalues counted with multiplicity and `b_1,...,b_r` are known, then `e_1,...,e_r` are determined by `k e_k = sum_{i=1}^k (-1)^{i-1} e_{k-i} b_i`; the excited characteristic polynomial `prod_{i=1}^r (t-lambda_i)=sum_{j=0}^r (-1)^j e_j t^{r-j}` determines every excited eigenvalue and the gap. For `r=1`: `gap=1-b_1`; for `r=2`: `lambda_{1,2}=(b_1 ± sqrt(2b_2-b_1^2))/2`, `gap=1-(b_1+sqrt(2b_2-b_1^2))/2` (`2b_2-b_1^2>0`).
2. **Sharpness of the threshold (`COUNTEREXAMPLE`).** For `K<r`, Theorem 2 with `r=K+1` gives same-rank operators with identical `b_1,...,b_K` and gaps `eps->0`; the moment bootstrap closes at `K>=r` and fails at `K<r` in the worst case (unless a separate bound such as `b_K<1` gives Theorem 1).
3. **Tail/Weyl bridge (`PROVED-CONDITIONAL`).** If `T_N` is a certified positive self-adjoint approximation with `||T-T_N||_op<=eta`, `rank(T_N)<=D`, and `K>=D` exact/interval moments of `T_N`, then Newton determines `mu_1>=...>=mu_D`, and Weyl's inequality gives `|lambda_1(T)-mu_1(T_N)|<=eta`, hence `1-lambda_1(T)>=1-mu_1(T_N)-eta`. A positive gap lower bound is certified whenever `mu_1(T_N)+eta<1`; interval enclosures follow by using interval bounds on both `mu_1` and `eta`.
4. **Trace shortcut (`PROVED`).** If `X(s)<=c`, Theorem 1 gives `sE_1>=L` with no rank/tail control; when `b_s>=1`, Theorem 2 shows no finite moment list without rank/tail has a positive gap bound. Thus `X(s)<=c` is the regime where moment complexity collapses to one moment.

**Relation to earlier report/earlier report (no overclaim).** earlier report proves the exact additive class-function truncation norm for the single-plaquette Wilson density,
```
eta_N(beta) = ( sum_{n>N} (n+1)^2 r_n(beta)^2 )^{1/2},  r_n = I_{n+1}(beta)/I_1(beta),
```
with certified strict thresholds `N_pos(10,50,100)=(22,112,224)` and operator perturbation `|lambda_trunc-lambda_exact| <= (lambda+1) eps/(beta0-eps)` under a uniform form lower bound `beta0`. This supplies the `eta`/tail constants of Theorem 3 only in the single-plaquette/trial-matrix scope; the actual 4D coarse non-Wilson tail and uniform `beta0` are `OPEN`. earlier report supplies the sharp purity theorem and constants `G(1/450)`, `M_inf`, `M_1` re-certified in §2; no circularity because `PURITY_GAP` consumes `1-Q<=eps` and `PURITY_FROM_TRACE` consumes `X(s)<=c`, neither consumes `CoreA`.

---

## 5. Consumer-ready DAG and statement ledger

`consumer_dag.json` declares 23 nodes and 12 hyperedges (AND-premises); `checks.py` §4 verifies the premise→conclusion graph is acyclic, every hyperedge references declared nodes, and the blocked route has no forward edge.

- `MOMENTS_K` + `MOMENT_NOGO` (`PROVED`): Theorems 2, 3(2). No edge to `CoreA`, `Smith_gap`, `H2_diag`, `WallII_gap`, or Lean.
- `MOMENTS_K + RANK_OR_TAIL -> GAP_CERTIFIED` (`PROVED-CONDITIONAL`): Theorem 3(1),(3); `K>=D` Newton or `eta` Weyl. Actual Wilson `RANK_OR_TAIL` is `OPEN`.
- `TAIL_410 + RANK_OR_TAIL -> GAP_CERTIFIED` (`PROVED-CONDITIONAL`): earlier report single-plaquette tail + Lemma T trial-matrix perturbation; actual 4D `ULBL`/`(CB0)` tail is `OPEN`.
- `TRACE_X_s_c -> ONE_MOMENT_GAP` (`PROVED`): Theorem 1; `X(s)<=c => sE_1>=L=9.0108523115...`.
- `TRACE_X_s_c -> PURITY_FROM_TRACE -> PURITY_GAP` (`PROVED`): sharp `M_R(delta)` and `G(eps)`; `G(1/450)<L`.
- `CTL_s + TRACE_X_s_c -> Xcont_below_c -> CoreA -> Smith_gap` (`PROVED-CONDITIONAL` consumer edge): a uniform finite-box trace bound `X_N(s)<=c-margin` plus trace convergence gives `X_cont(s)<c`; conditional bridge only. **No** edge from `CoreA`/`Smith_gap` back to `TRACE_X_s_c`; no cycle.
- UV/OPE (`I1`,`I2`,`OPE`,`FT`) and mass-gap routeI (`H2_diag`,`WallII_gap`) remain at named OPEN roots; no C25 moment/trace result enters them without the missing analytic hypotheses.
- **Lean bridge.** Finite algebraic cores of Theorems 1-3 are rational statements ready for Lean/Mathlib-style formalization: exact constant comparisons; `K=2` discriminant/product/root-location certificates (`disc=3/20`, `p(24/25)=33/5000`, `A'` `disc=1797/10000`, `p(24/25)=13/10000`); PTE sums `(26,234,2366)`; Newton recursion; acyclic DAG adjacency. No Lean files submitted; no `sorry`/placeholder theorem claimed. The general IFT step is real-analysis; `K=2,3` counterexamples are finitely checkable.

---

## 6. Red-team audit and adversarial checks

1. **No toy-to-Wilson overclaim.** Spoiler operators are diagonal abstract transfer operators with simple Perron eigenvalue; not 4D SU(2) Wilson transfer matrices and not claimed reflection-positive/gauge-local. `COUNTEREXAMPLE` labels the moment-only implication over the abstract positive trace-class class; nothing here proves/refutes Smith `E`, `(B_tun)`, `H2_diag`, `I1/I2`, or Clay.
2. **Quantifier audit.** Theorem 2 is uniform in `K`: for each fixed `K` the moment map has open interior ambiguity; it refutes any fixed-`K` bootstrap valid for all abstract positive transfer operators. It does not refute `K=K(N)` with explicit rank/tail coupling; Theorem 3 states what must be certified (`K>=D` or `eta`). Applies to integer multiples of fixed `s`; no claim for arbitrary incommensurate moments without generalized Vandermonde check.
3. **Counterexample symmetry check.** `K=2`: `A` (rank 2) vs `B_eps` (rank 3) differ in rank, removed by same-rank `A'` vs `B_1e-4` (both rank 3, dimension 4): `A'` roots satisfy `p(24/25)=13/10000>0`, vertex `149/200<24/25`, gap `>0.04`; `B_1e-4` roots satisfy `p(1-1e-4)>0`, gap `1e-4`. `K=3`: shifted/scaled PTE pair both rank 4, all eigenvalues positive, gaps `1/13` vs `2/13`.
4. **Constant audit.** Recomputed from scratch with rational exp-series bounds/exact algebra: `L=9.010852311502157306...`, `G(1/450)=6.800168828226679001...`; `G(1/450)<L` via `delta*(449+120 sqrt(14))<1`; `L<log 8192` via `e^c>1+c`; `M_inf<1/4096` via `e^{-u}>1-u`; `M_inf>1/4097` via `log(1+x)<x`; `M_1>1/4097` by rational lower bound. No inherited constant error found in the earlier report constants audited.
5. **DAG circularity audit.** Premise→conclusion graph acyclic (DFS); blocked route `MOONSHOT_TM_ROUTE` has no outgoing edge; `TRACE_X_s_c` is not derived from `CoreA`; only route into `CoreA` is explicit `CTL_s + Xcont_below_c` or existing C03 edges, preserving earlier report semantics.
6. **Overturn condition.** If C25 supplies a structural inequality specific to reflection-positive/gauge-invariant 4D Wilson transfer matrices excluding the diagonal spoofs (e.g. uniform tail `||T-T_N||_op<=eta` with `K>=D`, or direct `X(s)<=c`), Theorem 3's positive interface applies honestly; absent that, any moment-only projection into a consumer theorem is invalid.

---

## 7. Reproducibility

From `[redacted]/yang-mills/the working archive report/`:
```
python3 checks.py > checks.log
```
Pure Python 3 stdlib (`fractions`, `decimal`, `math`, `json`, `os`), deterministic, no file reads, no network. **52 PASS / 0 FAIL**; writes `consumer_dag.json` (23 nodes, 12 hyperedges, acyclic). Sections: §1 constants; §2 `K=2` certificate and same-rank pair; §3 PTE `K=3` + IFT Jacobian determinant + Newton identities; §4 DAG acyclicity.

---

## 8. Credits and external references

- Internal campaign inputs (read-only): earlier report synthesis and earlier report/earlier report ledgers; earlier report (additive Lemma T, `eta_N`, certified `N_pos(10,50,100)=(22,112,224)`); earlier report (sharp purity/trace constants/kernels); earlier report consumer DAG format; earlier report tensor-network counterexamples; earlier report random-cluster/loop-gas obstruction; earlier report loop-equation convention; earlier report stochastic-localization obstruction; earlier report dynamics/spectral-independence caveat. All internal results cited, not modified; no other slot files written.
- Classical facts: Newton identities/characteristic polynomial reconstruction; Vandermonde determinant/inverse function theorem; Weyl's eigenvalue inequality for compact self-adjoint operators; Prouhet-Tarry-Escott equal-power-sum identity (`{1,5,8,12}` vs `{2,3,10,11}`, classical; elementary verification in `checks.py`). No external code or unlicensed material copied.
- No external papers newly downloaded in this slot; external comparator constants/credits inherited from internal ledgers and earlier report/HANDOFF.

---

## 9. Exact label ledger

- **`PROVED`:** Theorem 1 (sharp one-moment bound, exact constants/comparisons); Theorem 2 general IFT no-go; Theorem 3(1),(4) (Newton determination, trace shortcut); exact rational certificates in `checks.py` for `K=2`, `K=3` PTE, Jacobian determinants, Newton recovery, DAG acyclicity; exact constant comparisons `delta,L,G,M_inf,M_1`.
- **`COUNTEREXAMPLE`:** explicit rational `K=2` same-rank `(3/2,6/5)` spectra with gaps `>0.04` vs `1/10000`; `K=3` PTE rank-4 spectra with gaps `1/13` vs `2/13` (and Theorem 2 `eps->0` family), refuting moment-only positive gap bounds in the abstract positive trace-class class.
- **`PROVED-CONDITIONAL`:** Theorem 3(3) Weyl/tail bridge; `RANK_OR_TAIL -> GAP_CERTIFIED`; `TAIL_410` consumer edge; `CTL_s + TRACE_X_s_c -> Xcont_below_c -> CoreA -> Smith_gap` consumer graph; framework interface table statuses.
- **`OPEN`:** actual 4D SU(2) Wilson `X_N(s)<=c`, uniform 4D `RANK_OR_TAIL`/operator-norm tail, `CoreA`/`(B_tun)`/Smith `E`, `I1`/`I2`/`OPE`/`FT`, `H2_diag`/`WallII_gap`, and the Clay mass-gap statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
