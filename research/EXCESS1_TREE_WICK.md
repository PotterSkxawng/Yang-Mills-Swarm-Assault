# Exact excess-1 tree-localization tuples, degree-24 chain polynomial, and sharp 22D Wick saturation

## Integrator card

- **Claims / labels:**
  1. **PROVED (exact finite combinatorics).** For the diagonal endpoint `x=(D,D,D,D)` in `Z^4`, the ordered minimal-tree count `N_chain(D)` is an exact polynomial in `D` of degree `24` with leading coefficient `1/(6!)^3=1/373248000`, next coefficient `7/31104000=84/720^3`, and exact integer values certified for `D=0..30`. The closed form is `N_chain(D)=sum_{k=1}^6 k! S(6,k) S_k(D)` with `S_k(D)=sum_{j=1}^k (-1)^{k-j} C(k-1,j-1) C(D+j,j)^4`.
  2. **PROVED (exact boundary identity + exact DP); CERTIFIED table.** Let `c_1^out(D)` count ordered six-tuples `(y_1,...,y_6) in (Z^4)^6` with exactly one terminal outside `B_D=[0,D]^4` whose minimal lattice spanning tree with `{0,x}` has length `4D+1`. Then `c_1^out(D)=sum_{k=1}^5 k! S(5,k) sum_{C strict k-chain in B_D} [sum_{i=0}^k w_out(p_i,p_{i+1}) - sum_{i=1}^k outdeg(p_i)]`, where `p_0=0,p_{k+1}=x`, `w_out(a,b)=sum_j ([a_j=0]+[b_j=D]) prod_{l!=j}(b_l-a_l+1)`, `outdeg(p)=#{j:p_j=0}+#{j:p_j=D}`. Exact values for `D=1..10` are tabulated; the identity and counts were cross-checked by brute force on all 299 strict chains (`D=1`) and all 80095 strict chains of length `<=5` (`D=2`), and by two independent chain DPs.
  3. **PROVED (strictly sharper lower witness).** For every `delta>0` and `D>=1`,
     `S_6(D,D,D,D) >= e^{-4 delta D} [ N_chain(D) + e^{-delta} c_1^out(D) ]`.
     This strictly strengthens the prior `N_chain(D)e^{-4 delta D}` witness at every finite `D`; at `delta=ln 2`, `D=1` gives `713058` (versus `237686`) and `D=10` gives `3840153748312515315` (versus `2816112748762511231`).
  4. **PROVED (exact rational Gaussian identity).** The diagonal witness `A0=Gamma0=1`, `C=I_D`, `a_i=q_ii=v_iii=r_iiii=1` (`W_1=sum_i(B_i+B_i^3)`, `W_2=sum_i(B_i^2+B_i^4)`) saturates the row-sum bounds `z_2=15D` and `E|W_1|^2=22D` simultaneously for every `D>=1`; `E|W_2|^2=16D^2+122D` exactly. The 23-pairing / 463-monomial census (`1+3+1+3+15`, `4+27+9+48+375`, `vvCCC=9+6`) is re-certified.
  5. **Scope / toy-to-Wilson audit.** All new results are finite lattice combinatorics and exact rational Gaussian identities. **No actual 4D SU(2) Wilson theorem follows:** actual-Wilson `(O4c)/(LOC2*)`, `N_b` analytic row sums, `c_2^infinity`, history independence, `B_eff`, and mass gap remain **OPEN**. The `22D`/`15D` identities are abstract row-sum extremals, not Wilson block-covariance estimates.
- **Constants:** `N_chain(0)=1`; `N_chain(1)=237686`; `N_chain(10)=2816112748762511231`; `N_chain(30)=10343429101678364757069195391`; `N_chain(D)/C(D+6,6)^4` rises monotonically from `98.994585589` (`D=1`) to `718.611612412` (`D=30`) and exceeds `719.9` at `D=100`, tending to `720`; `c_1^out(1)=950744`, `c_1^out(2)=443044776`, `c_1^out(5)=34574582032488`, `c_1^out(10)=2048081999100008168`; `E|W_1|^2=22D`; `z_2=15D`.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, no network/file reads), `checks.log` (`SUMMARY PASS=75 FAIL=0 TOTAL=75`), `table_N_chain_extended.csv`, `table_N_chain_poly_coeffs.csv`, `table_excess1_outside.csv`.
- **One-line public summary:** Exact lattice-tree combinatorics gives the degree-24 polynomial for the minimal six-leg tree count, counts a new `O(D^23)` excess-one outside-leaf layer that sharpens the fixed-rate tree-localization lower witness, and certifies simultaneous sharpness of the abstract row-sum Wick constants `15D` and `22D`, with all Wilson targets left open.
- **Opening exploited:** prior-wave strict-chain witness counted only `T=4D` tuples and left all excess-over-minimal tuples and the exact full polynomial open; the diagonal Gaussian witness had saturated `z_2=15D` but not the `E|W_1|^2<=22 A_0^5 D` row-sum bound.
- **Ledger item moved:** **C11-L3** (23-pairing/463-monomial Wick/tree localization, `N_b` bounds, `p0=24` sharpness): added an exact certified excess-1 outside-leaf tuple count and lower-witness refinement, exact degree-24 polynomial/leading-coefficient certificate for `N_chain(D)`, and exact `22D` saturation of the `E|W_1|^2` row-sum bound. Actual-Wilson scope remains **OPEN**.

---

## 1. Exact polynomial `N_chain(D)` (opening exploited -> result)

Let `x=(D,D,D,D)` and `B_D={0,...,D}^4`. A six-leg ordered tuple has minimal spanning-tree length `T({0,x} U {y_i})=4D` iff all six points lie on one monotone shortest path from `0` to `x`, i.e. form a coordinatewise chain (including repetitions). Grouping a tuple by its `k` distinct values gives `k! S(6,k)` surjective labelings of a strict `k`-chain, so

```
N_chain(D) = sum_{k=1}^6 k! S(6,k) S_k(D),
S_k(D) = sum_{j=1}^k (-1)^{k-j} C(k-1,j-1) C(D+j,j)^4.
```

The weak-chain count `W_j(D)=C(D+j,j)^4` has degree `4j`, so `N_chain(D)` has degree `24`. Exact Lagrange/Newton interpolation from `D=0..24` gives

```
N_chain(D) = D^24/373248000 + 7 D^23/31104000 + 1673 D^22/186624000 + ...
             + 1
```

(the full rational coefficient list `D^0..D^24` is in `table_N_chain_poly_coeffs.csv`). The leading coefficient `1/(6!)^3=1/373248000` and next coefficient `84/720^3=7/31104000` are certified, the polynomial reproduces the closed-form values exactly for `D=0..30`, and it reproduces the prior DP/brute-force values at `D=1,2,3,4,5,10` (`checks.py` §B). The ratio to the older lower count `C(D+6,6)^4` is strictly increasing over `D=1..30`, remains `<720`, and exceeds `719.9` at `D=100`.

## 2. Excess-1 outside-leaf tuples `c_1^out(D)` (new exact certificate)

### 2.1 Boundary identity

For a strict `k`-chain `C=(p_1<...<p_k)` in `B_D`, put `p_0=0`, `p_{k+1}=x`, and let `U(C)` be the union of the `k+1` lattice boxes `[p_i,p_{i+1}]`. Let `d_out U(C)` be the set of lattice points outside `B_D` at L1 distance one from `U(C)`.

**Lemma (`PROVED`).** For `D>=1` and any strict chain `C` in `B_D`,
```
|d_out U(C)| = sum_{i=0}^k w_out(p_i,p_{i+1}) - sum_{i=1}^k outdeg(p_i),
w_out(a,b)=sum_{j=1}^4 ([a_j=0]+[b_j=D]) prod_{l!=j}(b_l-a_l+1),
outdeg(p)=#{j:p_j=0}+#{j:p_j=D}.
```

*Proof.* A box `[a,b]` has `w_out(a,b)` outside-`B_D` neighbors: for each coordinate `j`, faces at `a_j-1` exist only when `a_j=0`, and faces at `b_j+1` only when `b_j=D`, each carrying `prod_{l!=j}(b_l-a_l+1)` lattice points of the face. Consecutive boxes `[p_{i-1},p_i]` and `[p_i,p_{i+1}]` intersect only in the corner `p_i` (strict chain). Any outside-`B_D` neighbor counted by both boxes must be an immediate neighbor of `p_i`; at `p_i` there are exactly `outdeg(p_i)` such outside neighbors (`p_i-e_j` when `p_i,j=0`, `p_i+e_j` when `p_i,j=D`), and each is counted twice in the sum of box boundaries, so subtracting `outdeg(p_i)` once leaves every outside neighbor of the union exactly once. No non-adjacent boxes share a neighbor. ∎

The identity was verified exhaustively by explicit box-union and neighbor-set construction on all `299` strict chains for `D=1` and all `80095` strict chains of length `<=5` for `D=2` (`checks.py` §C).

### 2.2 Exact counting formula

**Theorem (`PROVED`).** For `D>=1`, `c_1^out(D)` equals the expression in the Integrator card item 2.

*Proof.* If `T({0,x} U {y_i})=4D+1`, the tree contains a simple `0-x` path of even length `<=4D+1`, hence length `4D`, plus one extra edge. The extra edge attaches a leaf; since a shortest `0-x` path stays in `B_D`, the unique terminal outside `B_D` is that leaf, say `y`, and `y` is adjacent to a vertex of the monotone path through the remaining five terminals. Those five terminals lie in `B_D` and totally ordered, so (with multiplicities) they occupy a strict `k`-chain `C` in `B_D` for some `k<=5`, with `k! S(5,k)` labeled assignments to its values. Conversely, any `y in d_out U(C)` attaches by one edge to a vertex on a shortest monotone path through `C`, giving length `4D+1`; `y` cannot lie on a shortest path because it is outside `B_D`, so `T=4D+1`. The outside terminal is uniquely determined by the tuple, so the sum counts every ordered tuple exactly once. ∎

### 2.3 Exact moment DP and values

The strict-chain sums were evaluated with a 4D DP over grid points `[0,D]^4`. Writing the box weight as a degree-3 polynomial in the predecessor `p`, the transitions `sum_{p<q} f(p) w_out(p,q)` use only prefix sums of the 8 monomials `prod_{l in S} p_l` (`S subset {0,1,2,3}\{j}`) for each coordinate `j`; node penalties `-outdeg(q)` and the initial/final edges `w_out(0,p_1)`, `w_out(p_k,x)` are carried in the same DP. This is exact integer arithmetic (`checks.py` §C).

| `D` | `W_1` | `W_2` | `W_3` | `W_4` | `W_5` | `c_1^out(D)` | `N_chain(D)` |
|---:|---:|---:|---:|---:|---:|---:|---:|
|1|584|1840|2664|1824|480|950744|237686|
|2|6696|66392|320520|885648|1503440|443044776|166141791|
|3|39488|880512|9244488|55925472|216370320|40799679728|20399839864|
|4|161000|6880000|132540000|1444294008|10053699960|1573162118120|983226323825|
|5|516888|38302480|1227792840|21741997920|243093200120|34574582032488|25930936524366|
|6|1402184|167891640|8382675784|225789713464|3783939600840|509524722851144|445834132494751|
|7|3355136|615365632|45580673600|1781272315648|42657654999680|5553279521081216|5553279521081216|
|8|7284168|1961960832|207558039168|11351559220992|374877561196800|47740874128638408|53708483394718209|
|9|14633000|5592870000|819500685000|60944765756064|2699043174499680|338635017624899960|423293772031124950|
|10|27588968|14542452760|2877034603080|284129901319440|16495490260764240|2048081999100008168|2816112748762511231|

Here `W_k` denotes the sum of `|d_out U(C)|` over all strict `k`-chains `C` in `B_D`; `c_1^out(D)=sum_k k! S(5,k) W_k`. At `D=1` and `D=2`, `W_k` from the moment DP agreed exactly with brute-force enumeration of all strict `k`-chains and explicit neighbor sets: `D=1` `[584,1840,2664,1824,480]`, `D=2` `[6696,66392,320520,885648,1503440]`. The DP chain-count arrays also reproduce the prior strict-chain table at `D=1,3,5` (`D=1`: `16,65,110,84,24,0`; `D=3`: `256,9744,140256,1050369,4752252,14070650`; `D=5`: `1296,193185,9446830,223126035,3082798860,27817650965`).

### 2.4 Sharper lower witness and order `D^23`

Every tuple counted by `c_1^out(D)` contributes `e^{-(4D+1)delta}=e^{-delta}e^{-4D delta}` to `S_6(D,D,D,D)`, while every tuple counted by `N_chain(D)` contributes `e^{-4D delta}`; the two sets are disjoint. Hence
```
S_6(D,D,D,D) >= e^{-4 delta D}[N_chain(D) + e^{-delta} c_1^out(D)].
```
Since a strict `k`-chain has box-union outside boundary `O((k+1) D^3)` and there are `O(D^{4k})` strict `k`-chains (`k<=5`), `c_1^out(D)=O(D^23)`, whereas `N_chain(D)~D^24/(6!)^3`. Thus the new term is a lower-order `D^23` correction and does not change the `p0=24` exponent or leading coefficient; it strictly improves the finite-`D` lower witness. At `delta=ln 2` (`e^{-delta}=1/2`) the certified values are `D=1: 713058 > 237686`, `D=5: 43218227540610 > 25930936524366`, `D=10: 3840153748312515315 > 2816112748762511231` (all exact integers). The remaining in-box excess-1 tuples (which may admit multiple minimal path+leaf trees) are not included in `c_1^out` and remain **OPEN**; no claim is made that `c_1^out` is the full excess-1 count.

## 3. Row-sum Wick constants: exact sharpness of `22D` and re-certification of `15D`

For `W_1=a_iB_i+v_{ijk}B_iB_jB_k`, `W_2=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l` and centered Gaussian `B` with covariance `C`, the five channels `qC, rCC, aaC, avCC, vvCCC` have `1,3,1,3,15` Wick pairings (total `23`) and `4+27+9+48+375=463` ordered product-rule monomials; `vvCCC` splits `9` one-cross + `6` three-cross. Under covariance/coefficient row sums `<=A0` and `A0>=1`, the prior upper bounds are `|z_2|<=15A0^5D` and `E|W_1|^2<=22A0^5D`.

Take `A0=1`, `C=I_D`, diagonal `a_i=q_ii=v_iii=r_iiii=1` (other entries zero), i.e. `W_1=sum_i(B_i+B_i^3)`, `W_2=sum_i(B_i^2+B_i^4)`. Exact rational Gaussian moment recursion (`checks.py` §A) gives for `D=1,2,3,4`:

- `z_2=E[W_2+(1/2)W_1^2]=15D` exactly, with all five channels saturating simultaneously: `qC=D`, `rCC=3D`, `aaC=D/2`, `avCC=3D`, `vvCCC=15D/2`.
- `E|W_1|^2 = E[sum_i(B_i+B_i^3)^2] = D E[B^2+2B^4+B^6] = D(1+6+15)=22D` exactly. This is the first explicit saturation witness for the `22A0^5D` row-sum bound at `A0=1`; it also equals `D + 2*3D + 15D` (the `aaC`, cross `2av`, and `vv` pieces all sharp simultaneously).
- `E|W_2|^2 = D E[(B^2+B^4)^2] + D(D-1)(E[B^2+B^4])^2 = D(3+30+105)+16D(D-1) = 16D^2+122D` exactly.

`checks.py` also verifies the single-coordinate exact moments `1+6+15=22` and `3+30+105=138`, the channel split `1+6+15=22`, and the 23/463 census.

## 4. Toy-to-Wilson scope audit (explicit flags)

- **No toy-to-Wilson promotion:** `N_chain`, `c_1^out` and the sharper lower witness are combinatorial counts for the fixed-rate six-leg tree-localization majorant in `Z^4`. They do not prove a 4D SU(2) Wilson estimate, do not construct a Wilson block covariance, and do not discharge the analytic readings `(W),(H),(A),(TL),(B5')` behind `(LOC2*)`.
- **Abstract extremals only:** `15D` and `22D` are sharp constants in the abstract Gaussian row-sum class. The vanishing diagonal witness has zero mixed derivative kernel, so it does not evidence `(O4c)` for Wilson; conversely, actual Wilson covariances need not obey the row-sum hypotheses.
- **No downstream claim:** nothing here gives actual-Wilson `c_2^infinity=B_L`, history independence, `B_eff=B_L` or residual sign, mass gap, or existence. Those remain **OPEN**.
- **Inherited-claim audit:** the prior 23/463 counts, row-sum `15D` constant, strict-chain lower witness and `p0=24` exponent all reproduce exactly. The only missing inherited certificate was sharpness of the `E|W_1|^2<=22A0^5D` bound; it is now supplied at `A0=1`. The new `c_1^out` table should be quoted only as an excess-1 outside-layer contribution, never as the full excess-1 count or full tree-sum asymptotic coefficient.

## 5. Reproducibility

From this directory run `python3 checks.py` -> `checks.log` with **SUMMARY PASS=75 FAIL=0 TOTAL=75** (pure Python 3 stdlib `fractions`/`itertools`/`math`, exact integers/Fractions throughout, deterministic, no network or external file reads). The script writes `table_N_chain_extended.csv` (`D=0..30`), `table_N_chain_poly_coeffs.csv` (degree `0..24` rational coefficients), and `table_excess1_outside.csv` (`D=1..10`).

**Labels:** exact `N_chain(D)` polynomial/coefficients, boundary identity, `c_1^out(D)` formula/table/DP and sharper lower witness, `E|W_1|^2=22D`/`z_2=15D` diagonal identities, and 23/463 census: **PROVED** (finite combinatorics/exact rational algebra). Actual-Wilson `(O4c)/(LOC2*)`, `N_b` analytic bounds, `c_2^infinity`, history independence, `B_eff`, mass gap: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
