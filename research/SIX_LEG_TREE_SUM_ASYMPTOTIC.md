# Integrator card

- **Claims / labels:**
  1. **PROVED (exact asymptotic theorem for the full six-leg tree-localization sum).** For every fixed rate `delta > 0` and diagonal `x = (D,D,D,D)`, `D >= 1`, let `T(S)` be the minimum number of lattice edges in a connected tree in `Z^4` spanning `S`, and
     `S_6(D) = sum_{y_1,...,y_6 in Z^4} exp(-delta T({0,x} U {y_1,...,y_6}))`.
     Then
     `S_6(D) = e^{-4 delta D} [ N_chain(D) + R_delta(D) ]`, `0 <= R_delta(D) <= 720 E_q(D)`, `q = e^{-delta/12}`,
     where `N_chain(D) = sum_{k=1}^6 k! S(6,k) S_k(D)` is the exact six-leg minimal-tree chain count (Stirling numbers `S(6,k)`, strict `k`-chain counts `S_k(D)` in `[0,D]^4`), and
     `E_q(D) = F_q(D)^4 - C(D+6,6)^4 = O_q(D^23)`.
     Since `N_chain(D) = 6! C(D+6,6)^4 + O(D^20)`, it follows that
     `S_6(D) = e^{-4 delta D} D^24 / (6!)^3 [ 1 + O_delta(D^{-1}) ]`,
     with **exact leading coefficient `1/(6!)^3 = 1/373248000`, independent of `delta > 0`**. All `O(1)`-excess near-chain tuples contribute to the remainder of order `O_delta(D^23)` (relative order `O_delta(D^{-1})`), not to the leading `D^24` coefficient. This closes the open leaf "exact full leading asymptotic coefficient of the six-leg tree sum" at leading order.
  2. **PROVED (exact transfer-sum closed form).** With `V^-(0,z_1,...,z_6,D) = sum_{j=1}^7 max(0,z_{j-1}-z_j)` (`z_0=0, z_7=D`),
     `F_q(D) := sum_{z in Z^6} q^{V^-(0,z_1,...,z_6,D)} = C(D+6,6) + sum_{p=1}^6 C(7,p) sum_{d=p}^{infinity} C(d-1,p-1) C(D+d+6-p, 6-p) q^d`
     for every integer `D >= 0` and `0 < q < 1` (exact finite rational expression via geometric moments up to degree 5).
  3. **PROVED (exact approximate-order equivalence).** For a six-tuple `y` and permutation `pi`, put `V(pi) = sum_{mu=1}^4 V^-(0, y_{pi(1),mu},...,y_{pi(6),mu}, D)` and `m(y) = min_pi V(pi)`. Let `k(y) = T({0,x} U {y_i}) - 4D >= 0`. Then `k(y) <= 2 m(y)` and `m(y) <= 12 k(y)`; moreover `k(y)=0 <=> m(y)=0 <=> y` is a coordinatewise chain in `[0,D]^4`. Hence `A_0(D) := #{y : T = 4D} = N_chain(D)` exactly.
  4. **PROVED / certified reproduction.** Exact rational checks reproduce the inherited `23 = 1+3+1+3+15` Wick pairings, `463 = 4+27+9+48+375` ordered monomials, `271` weighted, `15D` row-sum coefficient, `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`, strict-chain counts via an independent grid DP, the exact closed form of `F_q(D)` against truncated series, and exact Steiner-tree DP tests of the approximate-order lemma on 44 tuples.
- **Scope:** finite lattice combinatorics and analysis of the bare six-leg tree-localization sum `S_6(x)` only. No actual 4D SU(2) Wilson proof, no unconditional `(LOC2*)`, `(O4c)`, `c2_infinity`, history independence, `B_eff`, mass gap, or Clay claim. The actual-Wilson ledger scope remains `OPEN`; this is an exact finite-combinatorics/analytic improvement inside the tree-localization input.
- **Constants:** `1/(6!)^3 = 1/373248000`; `N_chain(D) = 720 C(D+6,6)^4 + O(D^20)`, with `[D^24] N_chain = 1/373248000` and `[D^23] N_chain = 84/373248000`; `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`; exact formulas use `q=e^{-delta/12}`, `c=delta/12`; `F_{1/2}(10)=170100`.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, no network/file reads), `checks.log` (`SUMMARY PASS=46 FAIL=0 TOTAL=46`).
- **One-line public summary:** The full six-leg tree-localization sum at fixed rate has exact leading asymptotic `e^{-4 delta D} D^24/(6!)^3` with a delta-independent coefficient `1/373248000`; near-chain excess is strictly subleading at order `D^23`, settling the sharp `p0=24` leading coefficient.
- **Opening exploited:** the explicitly open leaf recorded after the sharp `p0=24` fixed-rate theorem and the exact chain-count refinement: the exact leading asymptotic coefficient of the full tree-localization sum `S_6(D,D,D,D)`, where `O(1)`-excess near-chain tuples were noted as a possible leading-order contribution; and the sharp fixed-rate six-leg exponent `p0=24` whose exact optimal leading constant was uncomputed.
- **Ledger item moved:** 23-pairing/463-monomial Wick/tree localization, `N_b` bounds, and `p0=24` sharpness: exact full leading asymptotic coefficient of `S_6` **PROVED** (`=1/(6!)^3`, delta-independent; excess remainder `O_delta(D^23)`). Actual-Wilson scope unchanged `OPEN`.

---

## 1. Opening exploited -> result

The prior sharp fixed-rate theorem proved `p0=24` sharp for the bare six-leg weight
`S_6(x) = sum_{y_1,...,y_6 in Z^4} exp(-delta T({0,x} U {y_i}))`
at `x=(D,D,D,D)`, with crude upper bound `C_{delta/6}^6 (1+|x|_1)^24 e^{-delta|x|_1}` and lower bound `C(D+6,6)^4 e^{-4 delta D}`. The exact chain refinement replaced the lower witness by `N_chain(D)` with leading coefficient `D^24/(6!)^3`, and left open the exact leading coefficient of the **full** sum because configurations with fixed tree excess `T-4D=O(1)` could in principle also contribute at order `D^24`.

We settle this: the chain tuples contribute exactly `N_chain(D) e^{-4 delta D} ~ D^24/(6!)^3 e^{-4 delta D}`, while every non-chain tuple together contributes `O_delta(D^23)` (up to the explicit bound below). Hence the exact leading coefficient of `S_6` is `1/(6!)^3` for every fixed `delta>0`, and `S_6(D) = e^{-4 delta D} D^24/(6!)^3 (1+O_delta(1/D))`.

---

## 2. Definitions and exact chain lemma

Let `B(x) = [0,D]^4 cap Z^4`, `|x|_1=4D`. For a finite `S subset Z^4`, `T(S)` is the number of edges of a smallest connected tree in the grid `Z^4` spanning `S`.

**Lemma 2.1 (chain characterization; exact `k=0` count).** `T({0,x} U {y_i}) >= 4D` for all `y_i`. Equality holds iff every `y_i in B(x)` and the six points are totally ordered coordinatewise: there is a permutation `pi` with `y_{pi(1)} <= y_{pi(2)} <= ... <= y_{pi(6)}` coordinatewise. Consequently `A_0(D) = N_chain(D) = sum_{k=1}^6 k! S(6,k) S_k(D)`, where `S_k(D)` is the number of strict `k`-chains in `[0,D]^4`.

*Proof.* Any spanning tree contains a path from `0` to `x`, of length at least `|x|_1=4D`; equality forces the tree to be a shortest monotone path, so all terminals lie on it and are coordinatewise ordered. Conversely a coordinatewise chain lies on a monotone path via `0 -> y_{pi(1)} -> ... -> y_{pi(6)} -> x` of length `4D`. The count groups an ordered tuple by its `k` distinct values, a strict chain, with `k! S(6,k)` surjective labelings; `S_k(D)` is evaluated by the standard weak-chain inversion from `C(D+j,j)^4`. ∎

---

## 3. Permutations, downward variation, and the two comparison lemmas

For a permutation `pi in S_6` and a coordinate `mu in {1,2,3,4}`, let `z_0=0`, `z_j = y_{pi(j),mu}` (`1<=j<=6`), `z_7=D`, and define
`V^-_mu(y,pi) = sum_{j=1}^7 max(0, z_{j-1}-z_j)`,
`V(y,pi) = sum_{mu=1}^4 V^-_mu(y,pi)`,
`m(y) = min_{pi in S_6} V(y,pi)`.
Put `k(y) = T({0,x} U {y_i}) - 4D >= 0`. All quantities are integers.

**Lemma 3.1 (path upper bound: `k <= 2m`).** For every permutation `pi`,
`T({0,x} U {y_i}) <= 4D + 2 V(y,pi)`. Hence `k(y) <= 2 m(y)`.

*Proof.* Traverse the polygonal path `0 -> y_{pi(1)} -> ... -> y_{pi(6)} -> x`. In coordinate `mu`, the total variation of this coordinate sequence including endpoints equals `V^+_mu + V^-_mu = (D+V^-_mu)+V^-_mu = D+2V^-_mu` because `V^+_mu - V^-_mu = D`. Summing over the four coordinates gives a walk of Manhattan length `4D+2V(y,pi)`. Its edge union is a connected graph spanning `{0,x,y_i}`, and a smallest tree has at most that many edges. ∎

**Lemma 3.2 (tree-to-approximate-order: `m <= 12k`).** If `T({0,x} U {y_i}) = 4D+k`, there is a permutation `pi` with `V(y,pi) <= 12k`. Hence `m(y) <= 12 k(y)`.

*Proof.* Let `calT` be a minimal spanning tree with `4D+k` edges. Choose a simple path `P` in `calT` from `0` to `x`. Since `Z^4` is bipartite, its length is `4D+2r` for an integer `r >= 0`, and `2r <= k`. Removing the edges of `P` from `calT` leaves `k-2r` off-path edges. Each terminal `y_i` attaches to a unique vertex `p_i` of `P`; let `d_i = dist_{calT}(y_i,p_i)`. Every off-path edge lies on the attachment path of at most six terminals, so `sum_i d_i <= 6(k-2r)`.

Order the terminals by the position of `p_i` along `P` oriented from `0` to `x` (ties arbitrary), giving `pi`. Let `b_mu` be the number of negative `mu`-steps along `P`. Since net `mu`-displacement is `D`, the number of `mu`-steps is `D+2b_mu`; summing over `mu` gives `sum_mu b_mu = r`. The sequence `p_{pi(1),mu},...,p_{pi(6),mu}` is a subsequence of the walk coordinates along `P`, so its downward variation is at most the walk's downward variation `b_mu`. Changing a scalar sequence at position `j` by `delta_j` changes its downward variation by at most `2|delta_j|` (two adjacent `max(0,a-b)` terms, each 1-Lipschitz). Therefore
`V^-_mu(y,pi) <= b_mu + 2 sum_i |y_{i,mu}-p_{i,mu}|`,
and summing over `mu`:
`V(y,pi) <= r + 2 sum_i d_i <= r + 12(k-2r) <= 12k`. ∎

**Corollary 3.3.** For every tuple `y`, `k(y) <= 2 m(y)` and `m(y) <= 12 k(y)`; `k(y)=0 <=> m(y)=0 <=> y` is a coordinatewise chain. In particular every non-chain tuple has `m(y) >= 1` and `k(y) >= m(y)/12`.

---

## 4. Exact transfer sum and factorization over coordinates

For `0<q<1` define `F_q(D) = sum_{z in Z^6} q^{V^-(0,z_1,...,z_6,D)}`.

**Lemma 4.1 (exact closed form).** For every integer `D >= 0` and `0<q<1`,
```
F_q(D) = C(D+6,6) + sum_{p=1}^{6} C(7,p) sum_{d=p}^{infinity}
             C(d-1,p-1) C(D+d+6-p, 6-p) q^d .
```
*Proof.* Write `z_0=0, z_7=D`, and for `j=1..7` let `a_j = max(0,z_j-z_{j-1})`, `d_j = max(0,z_{j-1}-z_j)`. Exactly one of `a_j,d_j` is positive, `V^- = sum_j d_j`, and `sum_j a_j = D + V^-`. Let `P={j: d_j>0}`, `p=|P|`. If `p=7`, then all `a_j=0`, contradicting `sum_j a_j = D+sum_j d_j >= sum_j d_j > 0`. Hence `p<=6`. For fixed `P` of size `p` and `d=sum_{j in P} d_j >= p`: the positive values `d_j` on `P` number `C(d-1,p-1)`; the `a_j` are free nonnegative for `j not in P` (`7-p >= 1` of them) and sum to `D+d`, giving `C(D+d+6-p,6-p)` choices. Multiplying by `C(7,p)` and summing over `d` gives the formula; the `p=0` term is `C(D+6,6)` (seven nonnegative `a_j` summing to `D`). ∎

Every term has polynomial growth `O_q(D^5)` after summation in `d` (at `p=1`, `C(D+d+5,5)` has degree 5 in `D,d`; for `p>=2` the degree in `D` is `6-p <= 4`). Hence
`F_q(D) = C(D+6,6) + O_q(D^5)`, and with `Delta_q(D) := F_q(D)-C(D+6,6) >= 0`,
```
E_q(D) := F_q(D)^4 - C(D+6,6)^4 = 4 C(D+6,6)^3 Delta_q(D) + 6 C^2 Delta_q^2 + 4 C Delta_q^3 + Delta_q^4 = O_q(D^23).
```
More explicitly, `Delta_q(D) <= K_q (D+6)^5` with `K_q = 32 (sum_{p=1}^6 C(7,p)) M_5(q) = 4064 M_5(q)`, `M_5(q)=sum_{d>=0} d^5 q^d < infinity`, and `E_q(D) <= 4 F_q(D)^3 Delta_q(D)`; since `F_q(D)=O_q(D^6)`, `E_q(D) <= O_q(D^23)` uniformly for `D>=1` with a constant depending only on `q=e^{-delta/12}`.

**Lemma 4.2 (coordinate factorization).** For every permutation `pi`,
`sum_{y in (Z^4)^6} q^{V(y,pi)} = F_q(D)^4`. Moreover `V(y,pi)=0` iff all four coordinate sequences are weakly nondecreasing between `0` and `D`, i.e. `y` is a chain compatible with `pi`; the number of such tuples is `C(D+6,6)^4`. Therefore
```
sum_{y : V(y,pi) >= 1} q^{V(y,pi)} = E_q(D).
```
*Proof.* `V(y,pi) = sum_mu V^-_mu` is a sum of four independent functions of the four coordinate columns of `(y_{pi(1)},...,y_{pi(6)})`; interchanging the finite product sums gives `F_q(D)^4`. `V^-_mu=0` forces `0 <= z_1 <= ... <= z_6 <= D`; each coordinate has `C(D+6,6)` weak sequences, independently in four coordinates. ∎

---

## 5. Main theorem: exact leading coefficient of `S_6`

**Theorem 5.1 (`PROVED`, exact asymptotic).** For every fixed `delta > 0`, `D >= 1`,
```
S_6(D,D,D,D) = e^{-4 delta D} [ N_chain(D) + R_delta(D) ],
0 <= R_delta(D) <= 720 E_q(D),
q = e^{-delta/12},
```
with `E_q(D)=O_q(D^23)` as in Section 4. Since `N_chain(D) = 6! C(D+6,6)^4 + O(D^20) = D^24/(6!)^3 (1 + 84/D + O(D^{-2})) + O(D^{-4})`, we obtain
```
S_6(D,D,D,D) = e^{-4 delta D} D^24 / 373248000 * (1 + O_delta(1/D)).
```
The leading coefficient `1/373248000` is independent of `delta > 0`.

*Proof.* Split the sum defining `S_6(D)` into chain tuples (`k(y)=0`) and non-chain tuples. By Lemma 2.1, the chain part equals `N_chain(D) e^{-4 delta D}`. For non-chain `y`, Corollary 3.3 gives `m(y)>=1` and `k(y) >= m(y)/12`; with `c=delta/12` and `q=e^{-c}`,
`e^{-delta k(y)} <= e^{-c m(y)} <= sum_{pi in S_6} e^{-c V(y,pi)}`,
because `m(y)` is the minimum of the `720` numbers `V(y,pi)`, so `e^{-c m(y)}` is one summand of the positive sum. Since a non-chain tuple has `V(y,pi)>=1` for every `pi` (Lemma 4.2), summing over all non-chain tuples and using Lemma 4.2:
```
R_delta(D) = sum_{y non-chain} e^{-delta k(y)}
           <= sum_{pi in S_6} sum_{y: V(y,pi)>=1} q^{V(y,pi)}
           = 720 E_q(D)
           = O_q(D^23) = O_delta(D^23).
```
The chain count identity `N_chain(D)=720 C(D+6,6)^4+O(D^20)` follows from the inversion formula: the `k=6` strict-chain term `S_6(D)=W_6(D)+O(D^20)` with `W_6=C(D+6,6)^4`, and all `k<6` terms in `N_chain` have degree at most `20` in `D`. Expanding `C(D+6,6)^4` (`C(D+6,6)=(D^6+21D^5+...)/720`) gives `720 C(D+6,6)^4/D^24 = 1/373248000 (1+84/D+O(D^{-2}))`, and the remainder `R_delta(D)` is `O_delta(D^23)`, hence relative order `O_delta(1/D)`. ∎

**Corollary 5.2 (sharp `p0=24` constant).** At fixed rate `delta>0`, the exact optimal polynomial exponent for `S_6(D,D,D,D)` versus `e^{-4 delta D}` is `p0=24`, and the exact leading asymptotic constant is `1/(6!)^3=1/373248000` for every `delta>0`: `lim_{D->infinity} S_6(D) e^{4 delta D}/D^24 = 1/373248000`. In particular:
- the crude upper bound constant `C_{delta/6}^6` is not sharp, and the exact leading constant is delta-independent;
- the `O(1)`-excess near-chain tuples flagged as a possible leading-order contribution do contribute to the `D^23` term (their total weighted count is bounded above by `720 E_q(D)=O_delta(D^23)`) but do not alter the `D^24` coefficient;
- `N_chain(D)/D^24 -> 1/373248000` with relative correction `84/D+O(D^{-2})`, while `N_chain(D)=720 C(D+6,6)^4+O(D^20)`.

---

## 6. Checks, reproducibility, scope, and what did not change

`checks.py` (pure Python 3 stdlib, deterministic, no network or file reads) -> `checks.log` **SUMMARY PASS=46 FAIL=0 TOTAL=46**. Sections:
- **A (Wick census):** channels `1+3+1+3+15=23`; ordered monomials `4+27+9+48+375=463`; Wick-weighted `271`; row-sum coefficients `1+3+1/2+3+15/2=15`.
- **B (chain counts):** exact `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`; independent grid-DP strict-chain counts agree with the weak-chain inversion for `D=1,2,3` (`[16,65,110,84,24,0]`, `[81,1215,7489,24432,46878,54900]`, `[256,9744,140256,1050369,4752252,14070650]`); ratio `N_chain(D)/C(D+6,6)^4` monotone increasing to `720` (D=10 value `684.784278`); leading coefficient `1/373248000` and `N_chain(D)/D^24` approaches it with relative correction `84/D+O(D^{-2})` (tested `D=1000,10000`).
- **C (exact transfer sum):** exact rational closed form `F_q(D)` equals truncated drop-pattern sum to `<10^{-36}` at `q=1/2`, `D=0,1,2,5`; exact `F_{1/2}(10)=170100`; geometric moments `M_0..M_5(1/2)=2,2,6,26,150,1082`; positivity and `E_q(D)<=4 F_q(D)^3 (F_q(D)-C)` checked; `E_q(D)/D^23` decreases for `D=5,10,20`.
- **D (exact Steiner DP and Lemma 3.2):** exact Dreyfus-Wagner/L1 distance-transform Steiner tree solver on dense bounding boxes; three-terminal identity `T({0,x,y})=|x|_1+dist_1(y,B(x))` verified on 12 random points; 44 random/targeted tuples in `D=1,2` all satisfy `k>=0`, `k<=2m`, `m<=12k`, and `T=4D <=> m=0`; explicit chain `T=4` witness.
- **E (asymptotic arithmetic):** `720^3=373248000`; exact 24th finite difference of `N_chain(D)` equals `24!/720^3`; after subtracting `D^24/720^3`, the 23rd difference equals `84*23!`, certifying the displayed `N_chain` expansion.

**Labels and scope.** The exact transfer closed form, Lemmas 2.1/3.1/3.2/4.1/4.2, Theorem 5.1, and Corollary 5.2 are `PROVED` (elementary lattice combinatorics/analysis plus exact rational identities). The Wick census and `N_chain` reproduction are `PROVED` finite algebra/combinatorics. Actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, `N_b` analytic bounds, `c2_infinity`, history independence, `B_eff`, mass gap, and Clay remain **`OPEN`**; no actual-Wilson estimate, no unconditional tree-localization hypothesis, and no physical constant is claimed.

**What changed / what did not.** Changed: the open leaf "exact full leading asymptotic coefficient of `S_6`" is closed at leading order: exact coefficient `1/(6!)^3=1/373248000` independent of `delta`, with a rigorous `O_delta(D^23)` bound on all non-chain (including `O(1)`-excess near-chain) contributions. Unchanged: `p0=24` sharpness, `23/463/271`, `N_chain(D)` exact formula and values, `15D` saturation, and the actual-Wilson conditional/open status.

**Reproduce.** From this directory: `python3 checks.py` -> `checks.log`, `SUMMARY PASS=46 FAIL=0 TOTAL=46` (pure stdlib, deterministic, no network or external reads).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
