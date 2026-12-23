# Exact weighted-average criterion for history independence, sharp Abel constant, and O4c constant certification

**Role:** Computation/Certification 4 (Campaign C16) · **Wave:** the current campaign
**Scope labels:** `PROVED` = complete elementary proof / exact rational arithmetic given here; `EXACT-CERTIFIED` = rational interval enclosure; `PROVED-CONDITIONAL` = conditional on explicitly named inherited inputs; `NUMERICAL` = finite float/log illustration only; `COUNTEREXAMPLE` = explicit model-class construction; `OPEN` = unproved for actual 4D SU(2) Wilson. **No actual 4D SU(2) Wilson theorem, breakthrough result, Smith `E`, or mass-gap claim is made.**

## 0. Bottom line

1. **Exact monotone history-excess criterion (`PROVED`).** Fix `h>0`, `A>0`, and let `Δ=(Δ_j)_{j≥0}` be nonnegative and nonincreasing. Define the exact-shooting weighted residual
   `W_N(Δ):=Σ_{j=0}^{N-1} Δ_j/(h+A(N-j))=Σ_{m=1}^{N} Δ_{N-m}/(h+A m)`.
   Then
   \[
   \sup_{N\ge1} W_N(\Delta)<\infty
   \iff
   \sup_{N\ge1}\Delta_N\log(N+1)<\infty.
   \tag{0.1}
   \]
   Thus in the monotone nonnegative tail class the sharp frontier is the **`1/log N` frontier**, not merely `Δ_j→0`: `Δ_j=c/log(j+2)` has bounded weighted residual (`W_N→c/A`), while any nonincreasing `Δ_j` with `Δ_N log N→∞` - e.g. `1/\sqrt{\log N}` - makes `W_N(Δ)→∞` even though its log-averaged coefficient `B_eff=lim W_N/S_N=0`. This strengthens the slow-forcing classification to an exact equivalence in the monotone class.

2. **Sharp Abel partial-sum constant; correction of the safe `2M/h` bound (`PROVED`).** If `|S_j|≤M` for all partial sums `S_j=Σ_{i≤j}Δ_i`, the exact fixed-`N` supremum over this cube is
   \[
   \sup_{|S_j|\le M} W_N(\Delta)=M\Big(\frac{2}{h+A}-\frac{1}{h+AN}\Big)\ \xrightarrow[N\to\infty]{}\ \frac{2M}{h+A},
   \tag{0.2}
   \]
   attained at each `N≥2` by `Δ_0=-M`, `Δ_1=…=Δ_{N-2}=0`, `Δ_{N-1}=2M`. The earlier bound `2M/h` is valid but not sharp; at `h=100, A_L(13)=0.9529069…`, `2/(h+A)=0.0198112… < 0.02=2/h`.

3. **Exact O4c combinatorics and constant audit (`PROVED` / `EXACT-CERTIFIED`).** Brute-force matching enumeration confirms `23` Wick pairings (`1+3+1+3+15`), all connected, and `463=4+27+9+48+375` ordered two-derivative product-rule monomials grouped as `(m factors,n internal legs): (2,2):4,(3,2):9,(3,4):27,(4,4):48,(5,6):375`. The spanning-tree kernel constant
   `C₅^{(2)}=(4A₀²+9A₀³)S²+(27A₀³+48A₀⁴)S⁴+375A₀⁵S⁶`, `S=S₄(δ₀/2)`, is verified exactly. **Erratum:** a recent internal O4c torus-split note claims the final rate `min(κ₀/2,3δ₀/16)` after halving a raw outside-ball rate `3δ₀/16`; the correct halved rate is **`min(κ₀/2,3δ₀/32)`** (still a factor `3/2` improvement over `min(κ₀/2,δ₀/16)`). Constants `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `A_L=c_G log L`, `B_L=c_* log L` are certified by rational interval arithmetic with widths `<10⁻³⁰`.

4. **Cauchy-min extremal clarification (`PROVED`).** At a bidisc centre, the sharp mixed-derivative constant is `min(M₁,M₂)/R`, attained by `c z₁z₂`; uniformly on the half-bidisc `D_{R/2}`, `f=z₁z₂/R` gives the uniform lower bound `1/R` and one-slice Schwarz-Pick gives the upper bound `4/(3R)`. The upper endpoint `4/(3R)` is sharp for the relaxed one-slice bounded-function problem (Blaschke factor at `a=R/2`), but it is **not** admissible as a mixed derivative of a bidisc potential with both partial-derivative caps because the extremal's derivative reaches `3/R` at the boundary; the simultaneous two-variable extremal in `[1/R,4/(3R)]` remains `OPEN`.

5. **Actual 4D Wilson status is unchanged: `OPEN`.** `(O4c)/(LOC2*)` remains `PROVED-CONDITIONAL` on the named readings `(W),(H),(A),(TL),(B5′)`; `c₂^∞=B_L`, history independence, `B_eff≤B_L`/`=B_L`, tail contraction, Smith `E`, v4 `(P)`, and the mass gap remain `OPEN`. The theorem (0.1) is an exact statement about the deterministic shooting functional and finite-dimensional cascade class, not an evaluation of the actual Balaban/Smith tail.

## 1. Context and exact object

The exact-shooting identity inherited from the audited chain (used as data) is
\[
e_N=\beta_N(h)-h-A_LN
=O_h(1)+\sum_{m=1}^{N}\frac{\Delta_{N-m}}{h+A_Lm},
\qquad \Delta_j:=c_2^{(N)}(j)-B_{\rm eff},
\tag{1.1}
\]
with `u_j=h+A_L(N-j)+O_h(\log(1+N-j))` in the weighted sum and `A_L=c_G log L>0`, `B_L=c_* log L`. When `Δ_j` is summable/small enough one writes `e_N=(B_eff/A_L)\log N+O_h(1)`; conversely the exact residual from any target `B_L` is `W_N(c₂-B_L)+O_h(1)`. Thus the deterministic boundedness question for history/tail uniformity is precisely boundedness of `W_N(Δ)`.

The exact local/toy cascade analyses show `c₂` is generically history-dependent through the generated old tail `(a_j,q_j)`; the remaining load-bearing questions for actual Wilson are whether the tail excess relative to the attractor has the required summability/oscillation structure and whether `B_eff-B_L` has the required sign/value. Theorem 2.1 below settles the exact monotone borderline for the deterministic functional. It does not assume or assert that the actual 4D Wilson excess is monotone.

## 2. Theorems and proofs

### 2.1 Exact `1/log N` criterion for nonincreasing nonnegative excess (`PROVED`)

**Theorem 2.1.** Let `h,A>0`, and let `Δ_0≥Δ_1≥…≥0`. Then (0.1) holds.

*Proof.* Let `S_K:=Σ_{m=1}^K (h+Am)^{-1}` and split
`W_N(Δ)=W_N^{(1)}+W_N^{(2)}`, where `W_N^{(1)}` sums `m=1..⌊N/2⌋` and `W_N^{(2)}` sums `m=⌊N/2⌋+1..N`.

**(⇐)** Suppose `M:=sup_N Δ_N log(N+1)<∞`. Then `Δ_N→0`. In `W_N^{(1)}`, put `k=m`; then `j=N-k≥N/2`, so monotonicity gives `Δ_{N-k}≤Δ_{⌈N/2⌉}`. Hence
`W_N^{(1)}≤Δ_{⌈N/2⌉}S_{⌊N/2⌋}≤M S_{⌊N/2⌋}/\log(⌈N/2⌉+1)`.
Since `S_K=O_h(\log K)` and `log(⌊N/2⌋+1)/log(⌈N/2⌉+1)→1`, this is uniformly bounded in `N`. In `W_N^{(2)}`, every denominator is at least `h+A N/2`, so
`W_N^{(2)}≤(h+AN/2)^{-1}Σ_{j< N/2}Δ_j`.
Because `Δ_j→0`, its Cesàro mean `(2/N)Σ_{j< N/2}Δ_j→0`; multiplying by `N/(h+AN/2)=O(1)` yields `W_N^{(2)}→0`. Hence `sup_N W_N(Δ)<∞`.

**(⇒)** Suppose `K:=sup_N W_N(Δ)<∞`. For `N≥2`, `W_N(Δ)≥Σ_{m=1}^{⌊N/2⌋}Δ_{N-m}/(h+Am)≥Δ_{N-1}S_{⌊N/2⌋}`, since `N-m≤N-1` and `Δ` is nonincreasing. Therefore `Δ_{N-1}≤K/S_{⌊N/2⌋}`. Since `h+Am≤(h+A)m` for `m≥1`, `S_K≥(h+A)^{-1}log(K+1)`; hence `Δ_{N-1}log(⌊N/2⌋+1)≤(h+A)K` uniformly, which gives `sup_N Δ_N log(N+1)<∞`. ∎

**Corollary 2.2 (sharp log frontier and `B_eff=0` failure).**
1. For `c>0`, `Δ_j=c/log(j+2)` is nonincreasing and `Δ_N log N→c`, so `sup_N W_N(Δ)<∞`; the weighted average converges to `c/A` (standard split as in the proof), while `B_eff=lim W_N/S_N=0`.
2. For any `Δ_j≥0` nonincreasing with `Δ_N log N→∞` (e.g. `Δ_j=1/\sqrt{\log(j+2)}`), `W_N(Δ)→∞`. In the exact-shooting class (1.1) with `B_eff=0` this gives **upper-tuning failure `e_N→∞` at logarithmic-averaged `B_eff=0`**; pointwise `Δ_j→0` is not sufficient.
3. The criterion is sharp at the boundary: multiplying `c/log(j+2)` by any factor `φ(j)→∞` makes `W_N` unbounded; multiplying by `φ(j)→0` keeps `sup_N Δ_N log N<∞` if `φ` is bounded (if `φ(j)↓0`, still bounded and `W_N→0`).

**Red-team note.** The proof uses only monotonicity to replace `Δ_{N-m}` by endpoint values on the two blocks and the Cesàro mean for the far block; no regularity beyond monotonicity is assumed. For non-monotone sequences the criterion is false (bounded partial sums like `(-1)^j` have bounded `W_N` but `Δ_N log N` unbounded; conversely sparse monotone steps are included in the theorem). The theorem does not claim `Δ_N log N→L` is necessary for `W_N→` a limit: dyadic log-periodic modulations can keep `Δ_N log N` bounded without convergence.

### 2.2 Sharp Abel constant for bounded partial sums (`PROVED`)

**Proposition 2.3.** Let `S_j=Σ_{i=0}^j Δ_i` with `S_{-1}=0`. Then
\[
W_N(\Delta)=\frac{S_{N-1}}{h+A}
-A\sum_{j=0}^{N-2}\frac{S_j}{(h+A(N-j))(h+A(N-j-1))}.
\tag{2.1}
\]
Consequently, for fixed `N≥1`,
\[
\sup_{|S_j|\le M}W_N(\Delta)
=M\Big(\frac{2}{h+A}-\frac{1}{h+AN}\Big),
\tag{2.2}
\]
attained by `Δ_0=-M`, `Δ_1=…=Δ_{N-2}=0`, `Δ_{N-1}=2M` (for `N=1`, `Δ_0=M`), and the sharp uniform constant for all `N` is `2M/(h+A)`.

*Proof.* Summation by parts: `Σ_{j=0}^{N-1}Δ_j w_j = S_{N-1}w_{N-1}+Σ_{j=0}^{N-2}S_j(w_j-w_{j+1})` with `w_j=(h+A(N-j))^{-1}`; here `w_{N-1}=(h+A)^{-1}` and `w_j-w_{j+1}=-A/[(h+A(N-j))(h+A(N-j-1))]`. All coefficients of `S_0,…,S_{N-2}` in (2.1) are negative, so the maximum over the cube is obtained by `S_j=-M` (`j<N-1`) and `S_{N-1}=M`; summing the telescoping differences gives (2.2). ∎

The inherited `2M/h` bound follows because `2/(h+A)<2/h`; the exact gap at `L=13 h=100` is `1.89×10^{-4}` absolute (`0.94%` relative).

### 2.3 Constants certified and exact combinatorial certification

Using exact `Fraction` interval arithmetic (Machin `π`, atanh-series `log L` with explicit remainder bounds) we certify width `<10^{-30}`:
- `c_G∈[0.371511006688,0.371511006689]`, `c_*∈[0.058173899443,0.058173899444]`, `c_G²(51/121)=c_*` exactly.
- `A_L(3)∈[0.408146557323,0.408146557324]`, `B_L(3)∈[0.063910560808,0.063910560809]`.
- `A_L(13)∈[0.952906917895,0.952906917896]`, `B_L(13)∈[0.149213105997,0.149213105998]`.

For O4c, exact matching enumeration and the `(factors, legs)` distribution give `23` pairings and `463` monomials. Grouping by powers of `A₀` and `S` gives exactly
\[
C_5^{(2)}=(4A_0^2+9A_0^3)S^2+(27A_0^3+48A_0^4)S^4+375A_0^5S^6,\qquad S=S_4(\delta_0/2),
\tag{2.3}
\]
with `C_5^{(2)}≤463 A_0^5 S^6` for `A₀≥1` and coefficient sums by `A₀`-power `{A₀²:4, A₀³:36, A₀⁴:48, A₀⁵:375}`. The raw outside-ball exponent `3δ₀/16` must be halved to `3δ₀/32`; hence the final finite-torus comparison rate is `κ_V^{(2)}=min(κ₀/2,3δ₀/32)`.

### 2.4 Cauchy-min extremal clarification (`PROVED`)

For holomorphic `f` on the bidisc `|z_j|<R` with `|∂_{b_j}f|≤M_j` on the bidisc, Cauchy in the other variable gives at the centre `|∂_{b₁}∂_{b₂}f(0)|≤min(M₁,M₂)/R`, attained by `f=c z₁z₂` with `|c|=min(M₁,M₂)/R`. For evaluation uniformly on `|z_j|≤R/2`, `f=z₁z₂/R` attains `1/R` with both partial caps `≤1`. The one-variable Schwarz-Pick bound gives `4/(3R)`. The Blaschke factor `B_{1/2}(2z/R)` attains `4/(3R)` at `R/2` for the relaxed problem `||g||∞≤1`, but its derivative reaches `3/R` at the boundary; in the bidisc potential class `g=∂_{b₁}f` must also satisfy `||g'||∞≤4/(3R)` (since `g'=∂_{b₁}∂_{b₂}f=h_z` and `|h_z|≤4/(3R)` by Schwarz-Pick on the second slice). Thus the upper endpoint `4/(3R)` is not jointly admissible, and the exact simultaneous two-variable constant remains `OPEN` in `[1/R,4/(3R)]`.

## 3. Consumer bridge to C16 / red-team audit

- **To history independence / `B_eff`:** if an actual cascade produces a nonnegative nonincreasing excess `Δ_j=c₂(j)-B_eff` (or a monotone majorant), Theorem 2.1 replaces pointwise tail convergence by a single exact `1/log N` condition for bounded shooting residual. If `Δ_j` is non-monotone, the bounded-partial-sum criterion Proposition 2.3 (`Σ|Δ_j|<∞` is sufficient; periodic zero-mean is harmless) and the existing weighted-harmonic Toeplitz analyses remain applicable.
- **To `c₂^∞=B_L`:** no value of `B_eff` is computed; `B_eff=B_L` remains an independent matching condition. If `B_eff>B_L`, bounded residual fails regardless of monotonicity by the exact identity (1.1).
- **To O4c:** the exact combinatorics and `C₅` formula sharpen only constants; the torus exponent correction replaces `3δ₀/16` by `3δ₀/32` but preserves the conclusion `(LOC2*)⇒(O4c)` conditional on the named readings.
- **Red-team checks:** (i) all rational identities are verified in exact `Fraction` arithmetic; (ii) no finite float values are used in the theorem/proof or the certified constant enclosures; (iii) the monotone theorem is model-class only, not an assertion that actual Wilson `Δ_j` is monotone; (iv) the `1/R` lower bound is attained by an explicit bidisc potential `z₁z₂/R`, so the open interval cannot be narrowed below `1/R`; (v) the O4c torus erratum is a constant factor only and cannot change any logical status.

## 4. Status ledger

| Item | Label | Witness |
|---|---|---|
| Monotone `W_N(Δ)` bounded iff `sup Δ_N log N<∞` | `PROVED` | Theorem 2.1, §2.1 |
| Sharp Abel cube constant `2M/(h+A)-M/(h+AN)`; correction of `2M/h` | `PROVED` | Prop. 2.3, exact Fraction checks |
| Exact constants `c_G,c_*,A_L,B_L` | `EXACT-CERTIFIED` | rational interval enclosures, §2.3 |
| 23 pairings / 463 monomials / `C₅` formula | `PROVED` | exact matching enumeration, §2.3 |
| O4c torus rate `3δ₀/16 → 3δ₀/32` | `PROVED` arithmetic erratum | §2.3 |
| Cauchy-min centre `1/R`, uniform lower `1/R`, upper `4/(3R)` | `PROVED` | §2.4 |
| Simultaneous bidisc extremal in `[1/R,4/(3R)]` | `OPEN` | §2.4 |
| Actual 4D Wilson `(O4c)/(LOC2*)`; `c₂^∞=B_L`; history independence; `B_eff≤B_L`/`=B_L`; Smith `E`; mass gap | `OPEN` | unchanged; no breakthrough claim |

## 5. Reproducibility

Run `python3 checks.py` in this directory (pure Python 3 stdlib, no external reads/network; `checks.log`: `SUMMARY PASS=102 FAIL=0`). It covers: certified `π`, `log L`, `c_G`, `c_*`, `A_L`, `B_L` enclosures via `Fraction` interval arithmetic; 20 exact Abel-identity trials and fixed-`N` cube-max/extremal attainment for `N=1..8`; monotone block inequalities, monotone rational `log`/`sqrt-log` threshold sequences, and plateau checks; exact 23-pairing/463-monomial enumeration and the `(m,n)` grouping; and the O4c torus-rate erratum arithmetic. The proof of Theorem 2.1 and Proposition 2.3 is fully contained in §2; the script certifies the arithmetic, not the analytic implications beyond elementary algebra.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
