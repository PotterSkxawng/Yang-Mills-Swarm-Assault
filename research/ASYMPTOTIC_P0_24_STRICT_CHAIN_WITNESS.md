# Asymptotic exactness of the six-leg `p0=24` tree-localization witness and sharp `Theta(D^23)` off-chain remainder

## Integrator card

- **Claims / labels:**
  1. **PROVED (exact finite lattice combinatorics).** Let `x=(D,D,D,D)`, `B=[0,D]^4`, `delta>0`, and `S_6(D;delta)=sum_{y_1,...,y_6 in Z^4} exp(-delta T({0,x} union {y_i}))`, where `T` is the number of edges of a minimal tree in `Z^4` spanning the terminals. Then
     `S_6(D;delta) = exp(-4 delta D) [ N_chain(D) + R_delta(D) ]`,
     with `N_chain(D)` the strict-chain count of the accepted report refinement and `R_delta(D)=O_delta((D+1)^23)`. Hence `N_chain(D)` is the exact leading `D^24` coefficient of the full six-leg sum, not merely a lower witness: for every fixed `delta>0`, `S_6(D;delta)/(exp(-4 delta D) N_chain(D)) -> 1` as `D -> infinity`, and the exact leading behavior is `S_6(D;delta) ~ D^24 exp(-4 delta D)/720^3`.
  2. **PROVED (explicit family / sharp error order).** The off-chain remainder is genuinely of order `D^23`: an explicit 23-parameter family of non-chain six-tuples with `T=4D+1` has exact cardinality
     `F(D) = C(D+4,5) ( C(D+6,6)^3 - C(D+5,5)^3 )`,
     so `R_delta(D) >= exp(-delta) F(D) = Omega(D^23)` and therefore `R_delta(D)=Theta_delta((D+1)^23)`. Consequently the relative correction is `Theta_delta(1/D)`; the lower bound in the report report is asymptotically sharp and the `Theta(D^23)` error cannot be improved in order.
  3. **PROVED (2D projection lemma).** For an incomparable pair `y,z in B` with opposite coordinate gaps `h_a,h_b` in coordinates `a,b`, the four-terminal lattice Steiner length satisfies `T({0,x,y,z}) >= 4D + min(h_a,h_b)`. Exhaustive exact graph-Steiner checks pass on the 2D grids `D=1..5` and on the full 4D hypercube at `D=1` (`T=4D` iff chain).
  4. **PROVED / exact finite certification.** Independent exact checks pass `72/72` (`SUMMARY PASS=72 FAIL=0 TOTAL=72`): 23 pairings (`1+3+1+3+15`; `vvCCC` split `9+6`), 463 ordered `D_0D_x` monomials, 271 Wick-weighted monomials, diagonal `15D` saturation, exact rational Gaussian oracle for `D=2,3`, `N_chain(D)` by DP for `D=1..16` matching all accepted values `D=1..10`, independent subset enumeration at `D=1`, explicit family counts `F(D)` (`F(1)=127`), exact Gauss-Steiner verification of all 127 family members at `D=1`, and corruption/negative controls that fire.
- **Scope:** finite combinatorial / lattice graph-Steiner / exact rational Gaussian testbed only. **No actual 4D SU(2) Wilson proof, no unconditional `(O4c)`/`(LOC2*)`, no evaluation of `c2_infinity`, history independence, `B_eff`, mass gap, or Clay claim.** The constant `delta>0` is fixed; constants in the `O_delta`/`Theta_delta` bounds degenerate as `delta -> 0`.
- **Constants:** `N_chain` coefficients `k! S(6,k) = 1, 62, 540, 1560, 1800, 720`; `N_chain(1)=237686`; `N_chain(10)=2816112748762511231`; `N_chain(16)=22006896285614685527681`; ratio `N_chain(D)/C(D+6,6)^4` increases to `720` (`684.784278` at `D=10`, `710.069384` at `D=16`); `F(D) ~ D^23/(120*720^3)`; `F(1)=127`, `F(2)=76146`, `F(16)=6309381707143627392`.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, no network/file reads), `checks.log` (`SUMMARY PASS=72 FAIL=0 TOTAL=72`), `table_chain_counts_ext.csv`.
- **One-line public summary:** The accepted six-leg strict-chain lower witness is proved asymptotically exact for the full tree-localized sum, with an explicit non-chain family showing the sharp `Theta(D^23)` remainder, while all actual-Wilson targets remain open.
- **Opening exploited:** earlier report Theorem 1.2 (`p0=24` upper/lower bound and three-terminal Steiner identity); earlier report accepted refinement (`N_chain(D)` strict-chain witness, exact `D=1..10` table, `15D` diagonal saturation, 23/463/271 census); earlier report/earlier report row-sum `N_b` constants.
- **Ledger item moved:** C11-L3 (`23-pairing/463-monomial Wick/tree localization, N_b bounds, and p0=24 sharpness`): upgrades the `N_chain` witness from a lower bound to the exact leading `D^24` coefficient of the full sum `S_6`, proves the exact `Theta_delta(D^23)` remainder with an explicit lower family, and independently recertifies the inherited finite constants. Actual-Wilson scope is unchanged and remains `OPEN`.

---

## 1. Definitions and the equality case `T=4D`

Let `Z^4` be the standard grid graph, `|v|_1=sum_mu |v_mu|`, and for a finite nonempty `S subset Z^4` let `T(S)` be the number of edges in a connected tree of minimal length spanning `S`. Put `x=(D,D,D,D)`, `D>=1`, and `B=[0,D]^4 cap Z^4`.

**Lemma 1 (equality characterization, PROVED).** For `y=(y_1,...,y_6) in (Z^4)^6`,
`T({0,x} union {y_i}) = 4D` if and only if all distinct values among the `y_i` lie in `B` and form a chain in the coordinatewise order.

*Proof.* If the distinct values `p_1 <= ... <= p_k <= x` form a coordinatewise chain in `B`, the monotone path `0 -> p_1 -> ... -> p_k -> x` has length `sum_mu D = 4D`, while `T >= dist_1(0,x)=4D`; hence equality. Conversely, let `P` be the unique path from `0` to `x` in a minimal tree spanning the terminals. Its length is at least `|x|_1=4D`. The whole tree length equals `length(P)` plus the total length of branches attached to `P`. If `T=4D`, then `length(P)=4D`, so `P` is coordinatewise monotone, and every branch has length zero; hence the tree is `P` itself and all `y_i` lie on a single monotone chain in `B`. ∎

Thus the `T=4D` tuples are **exactly** the tuples counted by the accepted report strict-chain witness
`N_chain(D)=sum_{k=1}^6 C_k(D) k! S(6,k)`,
where `C_k(D)` is the number of strict `k`-chains in `[0,D]^4` and `S(6,k)` are Stirling numbers of the second kind. Write
`S_6(D;delta)=exp(-4 delta D)[N_chain(D)+R_delta(D)]`,
where `R_delta(D)=sum_{T>4D} exp(-delta (T-4D))` ranges over all non-chain six-tuples, including tuples outside `B`.

---

## 2. 2D projection lemma and non-chain excess

**Lemma 2 (2D projection lemma, PROVED).** Let `A=(0,0)`, `B_2=(D,D)`, `Y=(p,q)`, `Z=(r,s)` lie in `[0,D]^2` with `p<r` and `q>s`. For the minimal rectilinear grid tree length `T_2` spanning these four points,
`T_2 >= 2D + min(r-p, q-s)`.

*Proof.* Let `T` be a minimal grid tree in `[0,D]^2` (or in `Z^2`) spanning the four terminals; write `V_x,V_y` for the total horizontal and vertical edge length of `T`. Then `T_2=V_x+V_y`, `V_x >= D`, `V_y >= D`. For `t in (p,r)`, let `k_t` be the number of horizontal edges of `T` crossing the vertical line at coordinate `t`; by the coarea identity for unit grid edges, `V_x = integral_0^D k_t dt`. Also every `t in (0,D)` separates `A=(0,0)` from `B_2=(D,D)`, so `k_t >= 1` for every `t in (0,D)`.

- If there is `t_0 in (p,r)` with `k_{t_0}=1`, deleting the unique crossing edge splits `T` into a connected left part containing `A,Y` (since both have `x`-coordinates `<=p<t_0`) and a connected right part containing `Z,B_2` (both have `x`-coordinates `>=r>t_0`). The vertical variation of a connected set spanning points with `y`-coordinates `0` and `q` is at least `q`; the right part spans vertical coordinates `s` and `D`, so its vertical variation is at least `D-s`. Hence `V_y >= q+(D-s)=D+(q-s) >= D+min(r-p,q-s)`. Together with `V_x >= D`, `T_2 >= 2D+min(r-p,q-s)`.
- Otherwise `k_t >= 2` for every `t in (p,r)`. Since `k_t >= 1` on all of `(0,D)` and `k_t >= 2` on `(p,r)` of length `r-p`, we get `V_x >= D+(r-p)`. Since `V_y >= D`, `T_2 >= 2D+(r-p) >= 2D+min(r-p,q-s)`.

This proves the lemma. ∎

**Corollary 3 (4D non-chain lower bound, PROVED).** If `y_i,y_j in B` are incomparable and there are coordinates `a,b` with `y_{i,a}<y_{j,a}` and `y_{i,b}>y_{j,b}`, then
`T({0,x,y_i,y_j}) >= 4D + min(y_{j,a}-y_{i,a}, y_{i,b}-y_{j,b})`.

*Proof.* Project any tree spanning `{0,x,y_i,y_j}` onto coordinates `(a,b)`. The projected connected network spans `(0,0)`, `(D,D)`, `(y_{i,a},y_{i,b})`, `(y_{j,a},y_{j,b})`; its total variation in coordinates `a,b` is `V_a+V_b >= T_2`, and the two remaining coordinates each have variation at least `D` (because the tree spans `0` and `x`, whose remaining coordinates differ by `D`). Thus `T >= 2D+T_2 >= 4D+min(y_{j,a}-y_{i,a}, y_{i,b}-y_{j,b})`. ∎

---

## 3. Main theorem: exact leading term and `Theta(D^23)` remainder

**Theorem 4 (asymptotic exactness, PROVED).** For every fixed `delta>0` and `D>=1`,
`S_6(D;delta)=exp(-4 delta D)[N_chain(D)+R_delta(D)]`, with
`R_delta(D)=Theta_delta((D+1)^23)`.
More precisely, with `q=exp(-delta)<1`,
`R_delta(D) <= [360 q/(1-q) + C'_delta] (D+1)^23` for an explicit finite `C'_delta` (given below), and
`R_delta(D) >= q F(D)`, where `F(D)=C(D+4,5)[C(D+6,6)^3-C(D+5,5)^3]`.

### 3.1 Upper bound

**(a) Outside-box tuples.** Let `d(y)=dist_1(y,B)` and `G_out(eta)=sum_{y notin B} exp(-eta d(y))`. For each `y`, the three-terminal Steiner identity of earlier report gives
`T({0,x} union {y_i}) >= T({0,x,y})=4D+d(y)`.
For a nonempty index set `S={i: y_i notin B}` of size `s`, since `T-4D >= max_{i in S} d(y_i) >= (1/s) sum_{i in S} d(y_i)`, summing over the `s` outside terminals and the `6-s` inside terminals (whose weight is `<=1`) yields at most
`(D+1)^{4(6-s)} G_out(delta/s)^s`.
A shell count in `Z^4` gives
`G_out(eta) <= C_eta (D+1)^3`, `C_eta=sum_{s'=1}^4 C(4,s') 2^{s'} sum_{r>=s'} C(r-1,s'-1) exp(-eta r) < infinity`,
because a point outside `B` at distance `r` is specified by a nonempty outside coordinate set `J` of size `s'`, signs (`2^{s'}`), a composition of `r` into `s'` positive parts (`C(r-1,s'-1)` choices), and `4-s'` inside coordinates (`(D+1)^{4-s'}` choices). Summing over the 63 nonempty `S` and using `4(6-s)+3s=24-s<=23` gives the outside contribution `<= C_1(delta)(D+1)^23`.

**(b) Inside-box non-chain tuples.** If `y_1,...,y_6 in B` are not a chain, some pair `{i,j}` (`15` choices) and coordinate pair `{a,b}` (`6` choices), with one of two orientations, satisfies the incomparability inequalities. Use the union bound over these `15*6*2=180` events. Fix one event. By Corollary 3, the weight is at most `exp(-delta min(h_a,h_b))`, where `h_a=|y_{j,a}-y_{i,a}|>=1`, `h_b=|y_{i,b}-y_{j,b}|>=1`. The remaining 20 coordinates range freely over `D+1` values. For the four involved coordinates, with `q=exp(-delta)`,
`sum_{h_1,h_2>=1} (D+1-h_1)(D+1-h_2) q^{min(h_1,h_2)} <= (D+1)^2 sum_{m>=1} q^m * 2(D-m+1) <= 2(D+1)^3 q/(1-q)`.
Therefore each event contributes at most `2q/(1-q) (D+1)^{23}`, and all 180 events contribute at most `360 q/(1-q) (D+1)^{23}`.

Combining (a) and (b) yields the upper bound with an explicit finite constant (the `C_eta` terms summed over `s` are finite because `eta=delta/s>0`).

### 3.2 Lower bound from an explicit 23-parameter family

Let `F_D` be the set of tuples constructed as follows:

- choose `p=(p_1,p_2,p_3,p_4)` with `0<=p_mu<=D` and `p_2<=D-1`; set `y_6=p+e_2=(p_1,p_2+1,p_3,p_4)`;
- choose `y_1<=y_2<=y_3<=y_4<=p` coordinatewise, all in `B`;
- choose `y_5=(q_1,p_2,q_3,q_4)` with `p_1<=q_1<=D`, `p_3<=q_3<=D`, `p_4<=q_4<=D`, and `(q_1,q_3,q_4) != (p_1,p_3,p_4)`.

Then `y_5` and `y_6` are incomparable: `y_{5,2}=p_2<p_2+1=y_{6,2}` while some coordinate among `1,3,4` has `y_5>y_6`. The monotone path
`0 -> y_1 -> y_2 -> y_3 -> y_4 -> p -> y_5 -> x`
has length `4D` (every step is coordinatewise nondecreasing and the path ends at `x=(D,D,D,D)`), and attaching the single edge `p -> y_6` gives a spanning tree of length `4D+1`. Since the tuple is not a chain, Lemma 1 excludes `T=4D`; hence `T=4D+1` for every member of `F_D`.

Counting parameters coordinatewise gives:
- coordinate 2: `y_{1,2}<=...<=y_{4,2}<=p_2` in `{0,...,D-1}`, giving `C(D+4,5)` choices;
- each coordinate `mu in {1,3,4}`: `y_{1,mu}<=...<=y_{4,mu}<=p_mu<=q_mu` in `{0,...,D}`, giving `C(D+6,6)` choices, except the excluded case `q_mu=p_mu`, which gives `C(D+5,5)` choices.

Therefore
`F(D)=|F_D|=C(D+4,5)[C(D+6,6)^3-C(D+5,5)^3]`.
Every member has `T-4D=1`, so
`R_delta(D) >= F(D) exp(-delta) = q F(D)`.
Since `F(D) ~ D^23/(120*720^3)` as `D -> infinity`, this is `Omega(D^23)` for every fixed `delta>0`; combined with the upper bound, `R_delta(D)=Theta_delta((D+1)^23)`. ∎

### 3.3 Consequences for `p0=24` sharpness

Because `N_chain(D) ~ D^24/720^3`, Theorem 4 gives
`S_6(D;delta)=exp(-4 delta D) N_chain(D) [1+Theta_delta(1/D)]`,
and
`S_6(D;delta) ~ D^24 exp(-4 delta D)/720^3` as `D -> infinity` for each fixed `delta>0`.
Thus:
1. the accepted report strict-chain witness `N_chain(D) exp(-4 delta D)` is **asymptotically exact**, not only a lower bound;
2. no tuple with `T>4D` contributes to the `D^24` leading coefficient at fixed `delta`;
3. the first correction is genuinely `Theta_delta(D^23)` (relative `Theta_delta(1/D)`), realized by the explicit family `F_D`;
4. the fixed-rate exponent `p0=24` and its leading constant `1/720^3` are unchanged and now identified as the exact leading term of the full sum.

---

## 4. Exact finite certification (`checks.py` → `checks.log`, `72 PASS / 0 FAIL`)

All checks are pure Python 3 stdlib, deterministic, no network, no file reads (the script writes its log and extended CSV).

- **§A census:** perfect matchings `1,3,15`; `vvCCC` split `9+6`; pairings `1+3+1+3+15=23`; ordered monomials `4+27+9+48+375=463`; Wick-weighted `4+27+9/2+48+375/2=271`; six fluctuation legs -> `4*6=24`.
- **§B exact Gaussian/Wick:** diagonal witness `z2=15D` for `D=1..6`; moments `1,3,15`; `(1/2)(1+6+15)=11`; cubic-only witness `(15/2)D`; independent direct polynomial Wick recursion with arbitrary SPD covariance agrees exactly with the 23-channel contraction formula at `D=2` (seed 17, value `2520`) and `D=3` (seed 29, value `35982`).
- **§C strict-chain DP:** independent subset enumeration of all 65,536 subsets of `{0,1}^4` reproduces `C_1..C_6=(16,65,110,84,24,0)` and `N_chain(1)=237686`; 4D prefix-sum DP reproduces every accepted `D=1..10` row exactly; extended table `D=1..16` gives monotonically increasing ratio `N_chain/C(D+6,6)^4` from `98.994586` to `710.069384<720`; `N_chain(16)=22006896285614685527681`; leading-coefficient ratio `720^3 N_chain(D)/D^24` is `>1` and decreasing at `D=8,12,16` (consistent with limit `1`).
- **§D graph-Steiner tests:** exhaustive 2D projection inequality on grids `D=1..5` (1, 9, 36, 100, 225 incomparable pairs, all pass); exhaustive 4D hypercube `D=1` over all 120 point pairs: `T=4` iff comparable and incomparable pairs satisfy `T>=4+min gap`; deterministic 80 six-tuple sample on `Q_4` satisfies `T>=4` and `T=4` iff chain; all 127 explicit-family tuples at `D=1` have exact graph-Steiner `T=5`; three `D=2` family samples on the 81-vertex grid have exact `T=9`.
- **§E family asymptotics:** `F(D)>0`; `F(1)=127`, `F(2)=76146`, `F(16)=6309381707143627392`; `F(D)/D^23` strictly decreasing for `D=1..16` toward `1/(120*720^3)` (differences `3.35e-8`, `4.04e-9`, `1.25e-9` at `D=8,12,16`).
- **§F corruption/negative controls:** a flipped `N_chain(1)` is detected; a fake ratio ceiling `600` fails at `D=16` (ratio `710.07`); a wrong family count `64` is rejected.

Extended table: `table_chain_counts_ext.csv` (columns `D,C1..C6,N_chain,old_lower,ratio_float`).

---

## 5. Scope audit and toy-to-Wilson flags

- **What is proved:** exact finite lattice tree combinatorics on `Z^4` (Lemmas 1-2, Corollary 3, Theorem 4, explicit family `F(D)`), plus exact rational Gaussian identities for the finite Wick census. These are genuinely new sharp statements inside the `p0=24` finite testbed class.
- **What is NOT proved:** no actual 4D SU(2) Wilson block covariance, no `(LOC2*)` row-sum bound, no unconditional `(O4c)`, no identification of `N_b` with an actual Balaban/Smith constant, no evaluation of `c2_infinity`, no history independence, no `B_eff`, no mass gap or Clay claim. The `15D` diagonal saturation is an abstract Gaussian/row-sum identity and does not construct a Wilson covariance. The `N_chain`/`S_6` results govern only the finite six-leg tree-localization weight; they do not by themselves prove any analytic Wilson estimate.
- **Inherited constants:** all inherited `N_chain(D=1..10)`, 23/463/271, and 15D saturation constants reproduce exactly; none is weakened. `earlier report`'s channel constants at `A0=Gamma0=1` remain correct; the sharp planar/row-sum class statements are outside this slot's scope and stay as recorded in the campaign ledger.
- **Threshold caveat:** `delta>0` is fixed in Theorem 4; the implicit constants in `Theta_delta` blow up as `delta -> 0`, so the result is not uniform in `delta` and does not address any rate-drop argument.

---

## 6. Credits, reproducibility, labels

- **Read-only internal inputs:** accepted earlier report report (Theorem 1.2, three-terminal Steiner identity), earlier report report (23-pairing/463-monomial/15D census), earlier report report (section 2 constants), earlier report report + `checks.py` + `table_chain_counts.csv` (accepted strict-chain refinement). No external files copied; no network used.
- **Reproduce:** from this directory run `python3 checks.py`; expected output ends with `SUMMARY PASS=72 FAIL=0 TOTAL=72` and writes `checks.log` and `table_chain_counts_ext.csv`.
- **Labels:** Theorem 4, Lemmas 1-2, Corollary 3, family formula `F(D)` and exact finite checks: `PROVED` (finite combinatorics / exact rational / exact graph computation). Actual-Wilson `(O4c)/(LOC2*)`, analytic `N_b` bounds, `c2_infinity`, history independence, `B_eff`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
