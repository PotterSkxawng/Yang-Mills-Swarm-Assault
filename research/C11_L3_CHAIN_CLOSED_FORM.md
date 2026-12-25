# Exact closed form, all-D ceiling, and directional sharpness of the six-leg tree-localization witness (C11-L3)

## Integrator card

- **Claims / labels:**
  1. **PROVED (exact finite combinatorics, inclusion-exclusion).** For any box `L=(L_1,...,L_d)` the number of strict `k`-chains in the product of chains `{0,...,L_1} x ... x {0,...,L_d}` is
     `C_k^{(d)}(L) = sum_{j=1}^k (-1)^{k-j} C(k-1,j-1) prod_{mu=1}^d C(L_mu+j,j)`.
     Consequently `N_chain^{(d)}(L)=sum_{k=1}^6 k! S(6,k) C_k^{(d)}(L)` is an exact polynomial in each argument (uniform box: degree `6d` in `D`, all coefficients strictly positive, leading coefficient `1/(6!)^{d-1}`), with no dynamic-programming table needed.
  2. **PROVED (exact polynomial certificate, all `D>=0`).** For `D>=0`, `R(D)=N_chain^{(4)}(D)/C(D+6,6)^4` is strictly increasing and strictly below `720`, with `lim_{D->inf} R(D)=720` and
     `720 - R(D) = 2,332,800 D^{-4} + 139,968,000 D^{-5} + O(D^{-6})`.
     Explicit certificates: `345600*(720 C(D+6,6)^4 - N_chain(D))` has 21 strictly positive integer coefficients (degree 20), and `N(D+1)O(D)-N(D)O(D+1)` has 44 strictly positive rational coefficients (degree 43).
  3. **PROVED (finite tree-localization / directional sharpness).** For `x_D=(D,...,D,0,...,0)` with `d` active coordinates (`1<=d<=4`), `S_6(x_D)` has fixed-rate polynomial exponent exactly `6d`: `N_chain^{(d)}(D)e^{-d delta D} <= S_6(x_D) <= C_{delta/6}^6 (D+1)^{6d} e^{-d delta D}`. For `d=4` this gives `p0=24` sharp at fixed rate with exact leading lower coefficient `1/(6!)^3 = 1/373,248,000` relative to `D^24` (earlier report's `C(D+6,6)^4` witness had `1/(6!)^4`; improvement factor exactly `720`).
  4. **Inherited constants audited (no change).** `23=1+3+1+3+15` pairings, `463=4+27+9+48+375` ordered monomials, split `101+362`, row-sum channel weights summing to `15`, diagonal Wick witness `z2=15D`, and the 3-terminal Steiner identity all reproduce exactly.
- **Scope:** finite combinatorics, exact rational polynomial certificates, and finite-box tree-localization bounds only. **No actual 4D SU(2) Wilson proof, no unconditional `(O4c)`/`(LOC2*)`, no evaluation of `c2_infinity`, history independence, `B_eff`, mass gap, or Clay claim.** Actual-Wilson targets remain `OPEN`; C11-L3's exact combinatorics layer stays `PROVED` in its stated finite/model class.
- **Constants:** `N_chain^{(4)}(1)=237686`; `C_k^{(4)}(1)=(16,65,110,84,24,0)`; `N_chain^{(4)}(10)=2,816,112,748,762,511,231`; `R(1)=237686/2401=98.9945855893...`; `R(10)=192,344,289,922,991/280,883,040,256=684.7842779959...`; ceiling `720`; `720-R(D)` leading `2,332,800/D^4`; `P(1)=1,491,034`; `1/(6!)^3=1/373,248,000`; `1/(6!)^4=1/268,738,560,000`; leading terms `N_chain^{(4)}(D)=D^24/373,248,000 + 7D^23/31,104,000 + ...`.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, no network/input-file reads), `checks.log` (`SUMMARY PASS=64 FAIL=0 TOTAL=64`), `table_closed_form.csv` (exact `C_k,N_chain,ratio` for `D=1..20`), `table_polynomial_coeffs.csv` (all exact polynomial coefficients for `N_chain^{(d)}`, `O`, `P`, `M`).
- **One-line public summary:** Exact inclusion-exclusion gives closed polynomials for the six-leg chain witness, proves its improvement factor over the previous witness is strictly increasing and bounded by 720 for every `D`, sharpens its asymptotic ceiling and leading constant, and gives the exact directional exponent `6d` for boxes with `d` active coordinates.
- **Opening exploited:** earlier report Theorem 1.2 (sharp fixed-rate exponent `p0=24`, old lower witness `C(D+6,6)^4 e^{-4 delta D}`) and the accepted earlier report refinement `N_chain(D)=sum_k C_k(D) k! S(6,k)` (DP values only for `D=1..10`, monotonicity/limit observed numerically); independent audit of earlier report/earlier report/earlier report 23-pairing, 463-monomial, `15D` census.
- **Ledger item moved:** **C11-L3** (23-pairing/463-monomial Wick/tree localization, `N_b` bounds, `p0=24` sharpness): replaces finite DP/monotone-sampled claims by an exact all-`D` closed-form theorem, exact all-`D` monotonicity and strict-720 ceiling certificates, exact asymptotic expansion, and directional sharp-exponent theorem for `d=1..4`. Overall ledger row remains exact finite/combinatorics layer `PROVED`; actual-Wilson scope `OPEN`.

---

## 1. Setup

Let `T(S)` be the edge count of a smallest connected tree in `Z^4` spanning a finite set `S`, and for `delta>0` and `x in Z^4` define

```
S_6(x) = sum_{y_1,...,y_6 in Z^4} exp(-delta T({0,x} union {y_1,...,y_6})).
```

For `x=(D,D,D,D)` (`D>=1`) this is the diagonal six-leg witness of earlier report and earlier report. A tuple `(y_1,...,y_6)` is counted at zero excess (`T({0,x} union {y_i})=|x|_1=4D`) exactly when its distinct values form a strict chain `p_1<...<p_k` in the box `[0,D]^4` (coordinatewise product order). earlier report counted such tuples as

```
N_chain(D) = sum_{k=1}^6 C_k(D) k! S(6,k),
```

where `C_k(D)` is the number of unordered strict `k`-chains in `[0,D]^4`, `k! S(6,k)` is the number of surjections `[6]->{1,...,k}` (ordered tuples with all `k` values used), and their exact DP values were tabulated only for `D=1..10` (with monotonicity and limit `720` checked on that sample).

## 2. Theorem 1 (closed form for strict chains in any product box)

**Theorem 1 (`PROVED`).** Let `d>=1`, `L=(L_1,...,L_d) in Z_{>=0}^d`, and let `P_d(L)={0,...,L_1} x ... x {0,...,L_d}` be the product of coordinate chains. For `k>=1` the number of strict `k`-chains `p_1<...<p_k` in `P_d(L)` (coordinatewise order, `p_i != p_{i+1}`) is

```
C_k^{(d)}(L) = sum_{j=1}^k (-1)^{k-j} C(k-1,j-1) prod_{mu=1}^d C(L_mu+j,j).
```

(For `k=0` set `C_0=0`; for `k` exceeding the number of comparable elements the alternating sum is `0` automatically.)

**Proof.** Let `M_k(L)` be the number of weak multichains `p_1<=...<=p_k` in `P_d(L)` (coordinatewise, adjacent equality allowed). A weak multichain in a product is exactly a `d`-tuple of weakly increasing sequences of length `k` in the coordinate chains `{0,...,L_mu}`. Per coordinate, weakly increasing length-`k` sequences from `L_mu+1` values are counted by stars and bars as `C(L_mu+k,k)`; hence `M_k(L)=prod_mu C(L_mu+k,k)`.

A weak multichain is strict iff for every `i in {1,...,k-1}` we have `p_i != p_{i+1}` (equivalently not both are in the same equality block). Apply inclusion-exclusion over the sets `E_i={p_i=p_{i+1}}`. For a subset `S subset {1,...,k-1}` of forced equalities, merging the `|S|` adjacent constraints produces `j=k-|S|` blocks and a bijection with weak `j`-multichains in `P_d(L)`, counted by `M_j(L)`. There are `C(k-1,j-1)` subsets `S` yielding `j` blocks, and sign `(-1)^{|S|}=(-1)^{k-j}`. Summing gives the stated formula. QED.

**Corollary 1 (uniform box polynomial).** For `L=(D,...,D)` (`d` copies),

```
C_k^{(d)}(D) = sum_{j=1}^k (-1)^{k-j} C(k-1,j-1) C(D+j,j)^d,
N_chain^{(d)}(D) = sum_{k=1}^6 k! S(6,k) C_k^{(d)}(D).
```

Each `C(D+j,j)` is a polynomial in `D` of degree `j` with positive rational coefficients; hence `N_chain^{(d)}(D)` is a polynomial of degree `6d`, with all coefficients strictly positive and leading coefficient `[6! * (D^6/6!)^d]/D^{6d} = 1/(6!)^{d-1}`. In particular `N_chain^{(1)}(D)=(D+1)^6` (every tuple in a 1D box lies on the monotone path `0->D`), and for `d=4` the leading coefficient is `1/(6!)^3`, improving the earlier report lower witness `C(D+6,6)^4 ~ D^24/(6!)^4` by the exact asymptotic factor `720`.

**Certification.** `checks.py` §A verifies the formula against every earlier report table entry for `D=1..10` (exact integers, 0 mismatches), against an independent definition-level DP for `d=4, D=1,2,3`, `d=3, D=1,2`, `d=2, D=1,2,3`, and against non-uniform boxes `L=(1,2),(2,1),(1,1,2),(2,1,2)`. It also checks all 6561 pairs of the 3-terminal Steiner identity on `[-1,1]^4`. Tables: `table_closed_form.csv` (D=1..20) and `table_polynomial_coeffs.csv`.

## 3. Theorem 2 (all-D strict ceiling 720, monotonicity, and asymptotic expansion)

Write `O(D)=C(D+6,6)^4` (the earlier report lower witness) and `R(D)=N_chain^{(4)}(D)/O(D)`.

**Theorem 2 (`PROVED`, exact polynomial certificates).** For every integer `D>=0`:

1. `R(D) < 720`.
2. `R(D+1) > R(D)` (strictly increasing).
3. `lim_{D->inf} R(D) = 720`, with exact asymptotic expansion
   `720 - R(D) = 2,332,800 D^{-4} + 139,968,000 D^{-5} + O(D^{-6})`.

**Proof.** Let `N(D)=N_chain^{(4)}(D)`. Both `N` (degree 24) and `O` (degree 24) have strictly positive coefficients. Exact rational expansion gives:

- **Ceiling.** `P(D) := 720 O(D) - N(D)` has degree 20 and coefficients (scaled by `345600`):
  `248486400, 2430259200, 11120371200, 31638696960, 62707925728, 91895776000, 103118582480, 90539940240, 63048931738, 35108821100, 15703174210, 5649679220, 1632875143, 377473800, 69229640, 9939400, 1093588, 89100, 5070, 180, 3`
  for powers `D^0,...,D^20`. Every coefficient is strictly positive, so `P(D)>0` for all `D>=0` (in particular `P(1)=1,491,034`), proving `R(D)<720`.
- **Monotonicity.** `M(D) := N(D+1)O(D)-N(D)O(D+1)` has degree 43 and 44 strictly positive rational coefficients (all listed exactly in `table_polynomial_coeffs.csv`; after clearing denominators the smallest scaled integer coefficient is `12`). Hence `M(D)>0` for all `D>=0`, i.e. `R(D+1)>R(D)`.
- **Limit and asymptotics.** `N(D)` and `720 O(D)` have the same leading term `D^24/373,248,000`; therefore `R(D)->720`. Since `P` has degree 20 with `D^20` coefficient `1/115200` and `D^19` coefficient `1/1920`, and `O(D)=D^24/(6!)^4+...=D^24/268,738,560,000+...`, one gets `P(D)/O(D)=2,332,800 D^{-4}+139,968,000 D^{-5}+O(D^{-6})` and hence `720-R=P/O`. QED.

**Remark.** The finite ratios in the accepted table (98.99 at D=1, 684.78 at D=10) approach 720 slowly from below; the exact leading deficit `2,332,800 D^{-4}` explains why. The supremum `720` is an asymptotic ceiling, never attained at finite `D`. Tables for `D=1..20` are in `table_closed_form.csv`.

## 4. Theorem 3 (directional sharp exponent `6d` and exact leading lower constant)

**Theorem 3 (`PROVED`, finite combinatorics).** Fix `delta>0` and `d in {1,2,3,4}`. For `x_D=(D,...,D,0,...,0) in Z^4` with `d` active coordinates,

```
N_chain^{(d)}(D) e^{-delta d D} <= S_6(x_D) <= C_{delta/6}^6 (D+1)^{6d} e^{-delta d D},
```

where `C_eta = sum_{z in Z^4} e^{-eta |z|_1} = ((1+e^{-eta})/(1-e^{-eta}))^4`. Consequently:

1. `lim_{D->inf} (log S_6(x_D))/log D = 6d`; the fixed-rate polynomial exponent is exactly `6d` and no smaller exponent can dominate at the same rate `delta`.
2. `lim_{D->inf} N_chain^{(d)}(D)/D^{6d} = 1/(6!)^{d-1}`. For `d=4` this is `1/(6!)^3=1/373,248,000`, the sharp leading coefficient of the zero-excess chain sector (and the exact limit of earlier report's improvement factor over the old witness divided by `720`).
3. For `d=4` the exponent is `24`, recovering `p0=24` sharpness of earlier report/earlier report from a closed-form proof valid for all `D`, and extending it to every `d=1,2,3` (exponents `6,12,18`) with exact leading constants `1,1/720,1/518,400,1/373,248,000`.

**Proof.** Lower bound: every ordered six-tuple whose distinct values form a strict chain in the active box `[0,D]^d` lies on a monotone path `0->p_1->...->p_k->x_D` of length `dD`; since `T>=dist_1(0,x_D)=dD`, it has `T=dD`, contributes `e^{-delta dD}`, and there are `N_chain^{(d)}(D)` such tuples by Theorem 1 and the surjection count. Upper bound: earlier report's argument `T({0,x} union {y_i}) >= |x|_1 + max_i dist_1(y_i,B(x))` and `max>=average` gives `S_6(x)<=e^{-delta|x|_1} C_{delta/6}^6 |B(x)|^6`, with `|B(x_D)|=(D+1)^d` and `|x_D|_1=dD`. Squeezing logarithms gives the exact exponent; the leading coefficient follows from Corollary 1. QED.

**Scope note.** Theorem 3 is a statement about the bare six-leg tree-localization weight `S_6(x_D)` of finite `Z^4` boxes. It does not construct a 4D SU(2) Wilson block covariance, does not prove `(LOC2*)` or `(O4c)`, and does not touch `c2_infinity`, `B_eff`, or any actual-Wilson target.

## 5. Inherited census audit (C11-L3 constants)

`checks.py` §C reproduces, with exact integers/rationals:

- 23 connected pairings: `qC:1`, `rCC:3`, `aaC:1`, `avCC:3`, `vvCCC:15`.
- 463 ordered `D_0D_x` monomials: `4+27+9+48+375`; same-factor/distinct-factor split `101+362`.
- Row-sum channel weights at `A0=Gamma0=1`: `1+3+1/2+3+15/2=15`; diagonal witness `report=sum(B_i+B_i^3)`, `report=sum(B_i^2+B_i^4)` gives `z2=15D` exactly for `D=1..4` via `1+3+(1/2)(1+6+15)=15`.
- 3-terminal Steiner identity `T({0,x,y})=|x|_1+dist_1(y,B(x))` on all `81x81` pairs in `[-1,1]^4`.

No inherited constant changes; these are certification audits, not new claims.

## 6. Reproducibility and labels

From this directory:

```
python3 checks.py
```

writes `checks.log` with **SUMMARY PASS=64 FAIL=0 TOTAL=64**, `table_closed_form.csv`, and `table_polynomial_coeffs.csv`. The script uses only Python 3 standard-library `fractions`, `math`, `itertools`, `decimal`; it reads no files, uses no network, and is deterministic. Corruption controls in §D detect a sign flip in `P` or `M`, replacement of `720` by `719`, and use of an unordered-pair formula for `C_2`.

**Labels:** Theorems 1-3, Corollary 1, the 23/463/101/362 census, diagonal `15D` witness, and finite-box Steiner identity are `PROVED` (finite algebra/combinatorics/exact rational). The closed-form formula is exact for arbitrary non-uniform boxes; directional sharpness is a finite-box combinatorial statement only. Actual-Wilson `(O4c)/(LOC2*)`, `N_b` analytic bounds for actual Wilson fields, `c2_infinity`, history independence, `B_eff`, mass gap, and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
