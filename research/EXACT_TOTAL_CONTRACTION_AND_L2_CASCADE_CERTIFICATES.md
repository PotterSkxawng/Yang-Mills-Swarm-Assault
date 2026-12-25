# Exact total-contraction telescoping, a diagonal weight criterion, and certified ℓ²-cascade enclosures

## Integrator card

| Field | Entry |
|---|---|
| Exact claims / labels | **Theorem A** (critical total-contraction telescoping): for `c_j=γ/u_j∈(0,1)` (`γ>0`), `P_j=∏_{l<j}(1−c_l)`, `P_0=1`, one has the exact finite identity `Σ_{j<N}P_j/u_j=(1/γ)(1−P_N)`; for `u_j=h+A(N−j)` (`h,A>0`) the sum increases strictly to `1/γ`, with certified rational values for the seed rate `h=100,A=953/1000,γ=1/2`. `PROVED` (exact algebra/analysis, abstract finite-step class). **Theorem B** (diagonal weight criterion): for nonnegative nonincreasing `δ_j` and `h,A>0`, `S_N=Σ_{j<N}δ_j/(h+A(N−j))` satisfies `sup_N S_N<∞ ⇔ sup_{N≥2}δ_N ln N<∞`, and `S_N→0 ⇔ δ_N ln N→0`; monotonicity is essential (sparse-spike counterexample with `Σδ_j/(j+1)<11/2` yet `S_N→∞`). `PROVED` (sequence analysis, abstract class). **Certified enclosures**: rational-interval brackets for `π,ln2,ζ(3/2),A_L(13),B_L(13)`, the seed critical sum `T_N`, repaired CE-1 (`α=1/2`) and CE-2 (`W_total`, `c₂(j)−c₂⁰`, `D_j`, partial residuals `S_N`), with explicit tail bounds and corruption controls; `30 PASS / 0 FAIL`. `PROVED` for each finite rational enclosure. **Erratum E1**: the accepted audit earlier report §2 eq. (2.1) misdefines CE-2 `δ_j` as `Σ(1−λ_n^j)/(n log²n)` and calls it `Θ(1/log log j)`; that sum increases to `W_total=Σ_{n≥2}(n log²n)^{−1}∈[2.109299,2.110193]`, not `0`. The correct CE-2 `δ_j` is `Σλ_n^j/(n log²n)=c₂(j)−c₂⁰` (as in seed earlier report §3.3); the divergence conclusion survives unchanged. `COUNTEREXAMPLE` to the printed formula; repaired statement `PROVED`. Neutral-mode orbit averages: exact rational values (`M=−1`: `1/2`; 90° rotation: `1` for `Q=|V|²`). `PROVED` (finite model). |
| Scope | Abstract `ℓ²` linear cascades, finite-step scalar total-contraction sequences, and finite rational neutral-cycle models only. All actual-Wilson targets - actual Balaban/Smith `M₀,R_G`, capacity contraction, weighted-Dini decay, neutral `+1`/Jordan exclusion, `c₂^∞=B_L`, `B_eff=B_L`, `(O4c)/(LOC2*)`, mass gap - remain `OPEN`. No 4D SU(2) Wilson, mass-gap, or Clay claim. |
| Constants | `π∈` certified 45-digit bracket; `ln2∈` certified 45-digit bracket; `ζ(3/2)∈[2.612375348685488, 2.612375348685489]` (width `8.2e−21`); `A_L(13)∈[0.952906917895740,0.952906917895741]`; `B_L(13)∈[0.149213105,0.149213106]`; `B_L/A_L=17/(11π²)∈[0.156587283810,0.156587283811]`; `γ₂=51/121`; seed-rate `T_2000∈[1.584815821,1.584815822]`, `T_8000∈[1.795324402,1.795324403]`, limit `1/γ=2`; CE-2 `W_total∈[2.109299,2.110193]`; repaired CE-1 scaled deficit at `j=4096`: `0.745649…0.745650`. |
| Files | `REPORT.md`; `certify_total_contraction_cascade.py`; `certify_total_contraction_cascade.log` (`SUMMARY PASS=30 FAIL=0 TOTAL=30`); `table_critical_sum.csv`; `table_ce1_certified.csv`; `table_ce2_certified.csv`; `table_dini_benchmarks.csv`. |
| One-line public summary | Exact telescoping evaluates the critical total-contraction weighted sum, a sharp diagonal weight criterion replaces heuristic Dini bounds for monotone tails, and certified rational enclosures verify the seed critical sum and both ℓ² cascade laws while correcting one printed CE-2 formula. |
| Opening exploited | Seed earlier report §5 critical `q=1` total-contraction check (a two-point float test `1.585→1.795`, predicted limit `1/γ`, no exact finite formula); seed earlier report §3 infinite-dimensional `ℓ²` cascade CE-1/CE-2 (`M e_n=(1−2^{−n})e_n`); accepted earlier report erratum/repair with float-only illustrations and truncated CE-2 series. |
| Ledger item moved | **C11-L5** (Total contraction / neutral modes / capacity contraction; infinite-dimensional cascade obstruction): critical `q=1` rate theorem upgraded from a numerical check to an exact telescoping identity with certified finite-N values and sharp `q=2` nonvanishing `P_∞` bound; exact monotone diagonal weight criterion added to the finite-dimensional/abstract total-contraction package; repaired CE-1 and CE-2 certified with rational enclosures including full infinite tails; earlier report CE-2 formula erratum logged. Actual-Wilson capacity contraction/weighted-Dini decays remain `OPEN`. |

---

## 0. Bottom line

1. **Critical total contraction is exactly solvable (`PROVED`, Theorem A).** The seed §5 check evaluated `T_N=Σ_{j<N}P_j/u_j` numerically at `N=2000,8000` and predicted `1/γ` for `c_j=γ/u_j` with `u_j=h+A_L(N−j)`. The exact identity
   `T_N=(1/γ)(1−P_N)`, `P_N=∏_{j=0}^{N−1}(1−c_j)`,
   holds for every finite `N` and every positive sequence with a constant `γ` (`c_j=γ/u_j`). For `u_j=h+A(N−j)` the product decreases to `0`, so `T_N↑1/γ`. Exact rational arithmetic gives `T_2000=1.584815821…`, `T_8000=1.795324402…` for the seed parameters, matching its float window and pinning the limit `2` exactly. No Gamma-function or asymptotic estimate is needed.
2. **`q=2` retains a nonzero fraction of the harmonic divergence (`PROVED`).** For `c_j=γ/u_j²`, `Σc_j≤γ/(Ah)` and `P_∞=∏(1−c_j)≥1−γ/(Ah)>0`; for the seed parameters `P_∞≥1−γ/(Ah)=0.994753…`, and `T_N≥P_N H_N` grows like `P_∞A^{−1}log N`. Certified values `P_8000∈[0.994859467,0.994859468]`, `T_N≥4.528078` illustrate the surviving history-dependent log slope.
3. **Exact diagonal weight criterion (`PROVED`, Theorem B).** For nonnegative nonincreasing `δ_j` and the shooting kernel `1/(h+A(N−j))`, boundedness of `S_N` is equivalent to boundedness of `δ_N ln N`; convergence to zero is equivalent to `δ_N ln N→0`. This settles the asymptotic rate of the CE-1 (`δ_j=Θ((log j)^{−α})`) and CE-2 (`δ_j=Θ(1/log log j)`) residuals without unspecified `Θ` constants. For non-monotone sequences the `Σδ_j/(j+1)<∞` test is not sufficient: explicit sparse spikes `δ_{2^k−1}=k²` have `Σδ_j/(j+1)<11/2` yet `S_{2^K}≥K²/2→∞`.
4. **Certified rational enclosures (`PROVED` finite statements).** Pure-stdlib interval arithmetic using Machin `π`, `atanh` `ln`, Euler-Maclaurin `ζ(3/2)`, and explicit geometric/integral tails gives rigorous brackets for repaired CE-1 and CE-2 including their infinite tails. `30 PASS / 0 FAIL`; corruption controls fire. In particular `W_total=Σ_{n≥2}1/(n log²n)∈[2.109299,2.110193]`, repaired CE-1 `δ_j(log₂j)^{1/2}∈[0.745649,0.745650]` at `j=4096`, and `S_N` brackets grow (`CE-1: 0.0723, 0.1772, 0.3703` at `N=16,64,256`; `CE-2: 0.161, 0.344, 0.674`).
5. **Erratum E1 in earlier report §2 eq. (2.1) (`COUNTEREXAMPLE` to printed formula; conclusion survives).** earlier report prints `δ_j:=Σ(1−λ_n^j)/(n log²n)=Θ(1/log log j)`. That sum is `W_total−c₂(j)`; it increases to `W_total∈[2.109,2.111]`, while `Θ(1/log log j)→0`. The correct CE-2 deficit is `δ_j=Σλ_n^j/(n log²n)=c₂(j)−c₂⁰↑0` as in seed earlier report §3.3; earlier report's own `checks.py` computes `Σλ_n^j/(n log²n)`, so the report line is a notation error, not a change in the divergence theorem. Its `NMAX=80` truncation also omits the tail `Σ_{n>80}(n log²n)^{−1}≈1/ln80≈0.228`; our enclosures include it.
6. **Neutral modes and constants certified.** Exact rational orbit averages: `M=−1,R_G=1,Q(v)=v²` gives period-2 orbit `(0,1)` with average `1/2`; 90° rotation `M=[[0,−1],[1,0]]` gives period-4 orbit `(0,0),(1,0),(1,1),(0,1)` with `|V|²` average `1`; the alternating weighted sum is bounded by `1/(h+A)`. `A_L(13)=0.952906917895740…`, `B_L(13)=0.149213105…` with `149/1000<B_L(13)<3/20`, `B_L/A_L=17/(11π²)`, `γ₂=51/121`.

All items are model-class/abstract results; **no actual 4D SU(2) Wilson claim is made**.

---

## 1. Setting and notation

Let `h>0`, `A=A_L>0`, `u_j=h+A(N−j)` for `j=0,…,N−1`, and let the scalar total-contraction sequence be `c_j∈[0,1]` with `P_j=∏_{l<j}(1−c_l)`, `P_0=1`. The weighted history-difference sum is
```
T_N := Σ_{j=0}^{N−1} P_j/u_j ,        P_{j+1}=P_j(1−c_j).
```
In the abstract `ℓ²` cascade of seed earlier report §3, `E=ℓ²(ℕ_{≥1})`, `M e_n=λ_n e_n`, `λ_n=1−2^{−n}`, and `c₂(j)=c₂⁰+L(V_j)` with bounded `L`. Repaired CE-1 uses `R_G=(I−M)V_∞`, `V_{∞,n}=a_n`, so `V_{j,n}=a_n(1−λ_n^j)` and `δ_j=1−c₂(j)+c₂⁰=Σp_nλ_n^j` with `p_n=n^{−3/2}/ζ(3/2)` (`α=1/2`). CE-2 uses `R_G=0`, `V_{0,n}=v_n=1/(√n log n)`, `L(w)=Σv_nw_n`, so `δ_j:=c₂(j)−c₂⁰=Σ_{n≥2}λ_n^j/(n log²n)`. Here `σ(M)={1−2^{−n}}∪{1}`, `1` is not an eigenvalue, and `‖M^a‖=1` for every finite `a`; no capacity contraction holds.

---

## 2. Theorem A - exact critical total-contraction identity and sharp rates

**Theorem A1 (`PROVED`, finite exact algebra).** Let `γ>0`, `u_j>0`, `c_j=γ/u_j∈(0,1)` for `0≤j<N`. Then
```
Σ_{j=0}^{N−1} P_j/u_j = (1/γ)(1 − P_N),          P_N=∏_{j=0}^{N−1}(1−γ/u_j).         (A.1)
```
*Proof.* `P_j/u_j=(1/γ)P_j c_j=(1/γ)(P_j−P_{j+1})`; sum over `j=0,…,N−1` and telescope. ∎

**Corollary A2 (`PROVED`, critical `q=1` rate).** For `u_j=h+A(N−j)` (`h,A>0`) and any `γ∈(0,1)`:
- `P_N=∏_{k=1}^N(1−γ/(h+Ak))↓P_∞≥0`; since `Σ_{k≥1}γ/(h+Ak)=∞`, `P_N→0` (using `log(1−x)≤−x`), hence `T_N=(1/γ)(1−P_N)↑1/γ`.
- Each finite `T_N` is the exact rational number `(1/γ)(1−P_N)`; the transient is `1/γ−T_N=P_N/γ>0` exactly.
- The seed parameters `h=100, A=953/1000, γ=1/2` give `T_2000∈[1.584815821,1.584815822]` and `T_8000∈[1.795324402,1.795324403]`, with `P_2000∈[0.207592089,0.207592090]`, `P_8000∈[0.102337798,0.102337799]`. This matches the seed float window `(1.5,2.1)` and proves its predicted limit `2` exactly.

**Corollary A3 (`PROVED`, `q=2` nonvanishing `P_∞`).** Let `c_j=γ/u_j²` with `u_j=h+Aj` (`j≥1`; equivalently terminal-indexed `u_k=h+Ak`, `k=1..N`). Since `x↦(h+Ax)^{−2}` decreases,
```
Σ_{k=1}^∞ c_k = γΣ_{k=1}^∞ 1/(h+Ak)² ≤ γ∫_0^∞ dx/(h+Ax)² = γ/(Ah).
```
Hence `P_N↓P_∞=∏_{k≥1}(1−c_k)>0` and (for `γ<Ah`) `P_∞≥1−γ/(Ah)`. Moreover `T_N=Σ_{j<N}P_j/u_j` satisfies `P_N H_N≤T_N≤H_N` with `H_N=Σ_{m=1}^N1/(h+Am)=(1/A)log N+O_h(1)`, so the harmonic log divergence survives with the nonzero prefactor `P_∞/A`. For the seed parameters, `1−γ/(Ah)=0.994753…`, `P_8000∈[0.994859467,0.994859469]`, `P_NH_N≥4.528078` at `N=8000`.

**Remark A4 (sharpness within constant-`γ` sequences).** Identity (A.1) uses only `c_j=γ/u_j` with constant `γ`; it does not require `u_j` arithmetic. When `γ_j` varies with `j`, `P_j/u_j=P_jc_j/γ_j` and no single-`γ` telescoping is available; the seed's general `Σc_j=∞` sufficiency for `o(log N)` remains the correct weaker statement. The seed `q=1` numeric check is thereby replaced by an all-`N` exact formula.

**Neutral-cycle exact checks (`PROVED`, finite models).** Exact rational orbit recursion gives:
- `M=−1`, `R_G=1`, `V_0=0`, `Q(v)=v²`: `V_j=(0,1,0,1,…)`, period-2 quadratic orbit average `(0²+1²)/2=1/2`.
- `M=[[0,−1],[1,0]]`, `R_G=(1,0)`, `V_0=0`, `Q(V)=|V|²`: `V_j=(0,0),(1,0),(1,1),(0,1)` repeated with period 4 and average `(0+1+2+1)/4=1`.
- Alternating weighted harmonic sum: `|Σ_{m=1}^{59}(−1)^m/(50+m/2)|≤1/(50+1/2)` exactly; the general pairing bound `≤1/(h+A)` is immediate.

---

## 3. Theorem B - exact diagonal weight criterion

Let `δ_j≥0` be nonincreasing, `h>0`, `A>0`, and `S_N:=Σ_{j=0}^{N−1}δ_j/(h+A(N−j))` for `N≥1`.

**Theorem B (`PROVED`, sequence analysis).**
```
sup_{N≥2} S_N < ∞   ⇔   sup_{N≥2} δ_N ln N < ∞ ,          (B.1)
lim_{N→∞} S_N = 0   ⇔   lim_{N→∞} δ_N ln N = 0 .          (B.2)
```
Consequently `S_N→∞` whenever `δ_N ln N→∞`.

*Proof.* For `N≥8`, split
```
S_N = S_N^{(1)} + S_N^{(2)},   S_N^{(1)}:=Σ_{m=1}^{⌊N/4⌋} δ_{N−m}/(h+Am),
                               S_N^{(2)}:=Σ_{m=⌊N/4⌋+1}^{N} δ_{N−m}/(h+Am).
```
(Necessity.) In `S_N^{(1)}`, `j=N−m∈[3N/4,N−1]`, and monotonicity gives `δ_j≥δ_N`, while `h+Am≤h+AN/4`; hence
`S_N≥δ_N Σ_{m≤N/4}1/(h+Am) ≥ δ_N·(1/(2A))ln N` for large `N`, because the harmonic-type sum is `≥∫_1^{N/4+1}dx/(h+Ax)=(1/A)ln((h+A(N/4+1))/(h+A))`. Thus bounded `S_N` forces bounded `δ_N ln N`; `δ_N ln N→∞` forces `S_N→∞`; and bounded `S_N` forces `δ_N ln N→0` along sequences with `S_N→0`.

(Sufficiency.) Assume `C_*:=sup_{M≥2}δ_M ln M<∞`. For `N≥8`:
- In `S_N^{(1)}`, `δ_{N−m}≤δ_{⌈3N/4⌉}≤C_*/ln(3N/4)` and `Σ_{m≤N/4}1/(h+Am)≤(1/A)(1+ln(h+A⌊N/4⌋)/(h+A))`, so `S_N^{(1)}≤C'C_*` with `C'` depending only on `h,A` (for all `N≥8`).
- In `S_N^{(2)}`, `h+Am>A N/4`, so `S_N^{(2)}≤(4/(AN))Σ_{j<N}δ_j≤(4/(AN))·Nδ_0=4δ_0/A`.

Hence `sup_N S_N≤C'C_*+4δ_0/A+max_{N<8}S_N<∞`. If in addition `δ_N ln N→0`, then for every `ε>0` and all large `N`, `δ_M ln M≤ε` for `M≥N_0` and `δ_j≤ε/ln j` for `N_0≤j<N`. This gives `S_N^{(1)}≤C''ε` (the ratio `ln(h+A⌊N/4⌋)/(h+A)` cancels `ln(3N/4)` asymptotically) and `Σ_{j<N}δ_j≤O(1)+ε N/ln N`, so `S_N^{(2)}≤(4/(AN))(O(1)+ε N/ln N)→0`; then `ε↓0`. ∎

**Finite certified illustration (`PROVED` intervals).** For rational benchmarks (`h=A=1`, outward-rounded rational interval sums):
- Bounded: `δ_j=1/(1+⌊log₂(j+1)⌋)` has `δ_N ln N≤ln 2<0.7`; `S_16=0.688180`, `S_64=0.673938`, `S_256=0.666374`, `S_1024=0.665281` (bounded, consistent with (B.2)).
- Divergent: `δ_j=1/(1+⌊√(1+⌊log₂(j+1)⌋)⌋)` is nonincreasing rational with `δ_N ln N≍√(log₂N)·ln2→∞`; `S_16=0.8983`, `S_256=1.6723`, `S_4096=1.9795`, `S_16384=2.3217` (`S_N` is not monotone in `N`, with finite-`N` oscillations at block changes `δ_N`; the theorem's divergence statement is `sup_N S_N=∞`, certified by the lower-bound proof and illustrated by `S_16384>2`).

**Counterexample B1 (`COUNTEREXAMPLE`, abstract non-monotone sequence).** Monotonicity cannot be dropped for the sufficient test `Σδ_j/(j+1)<∞`. Set `δ_{2^k−1}=k²` for `k≥2` and `δ_j=0` otherwise. Then
```
Σ_{j≥0} δ_j/(j+1) = Σ_{k≥2} k²/2^k < Σ_{k≥1}k²/2^k = 6−1/2 = 11/2,
```
yet at `N=2^K`, the spike `j=2^K−1` contributes `K²/(1+1)=K²/2` (`h=A=1`), so `S_{2^K}≥K²/2→∞`. Exact rational table: `K=4,8,12,16,20,24` gives `S_{2^K}=9.186, 32.791, 72.165, 128.024, 200.003, 288.000` while `Σ_{k=2}^Kk²/2^k=3.125, 5.1016, 5.4517, 5.4950, 5.4995, 5.5000<5.5`. This is why Theorem B assumes `δ_j` nonincreasing (which holds for both repaired CE-1 deficits `δ_j=Σp_nλ_n^j` and CE-2 `δ_j=Σ_{n≥2}λ_n^j/(n log²n)`).

**Application to the cascade obstructions.** For repaired CE-1 at `α=1/2`, `δ_j=Θ((log j)^{−1/2})`, so `δ_N ln N=Θ((ln N)^{1/2})→∞` and `sup_N S_N=∞`; Theorem B gives the exact growth scale `S_N=Θ((ln N)^{1/2})`, strengthening the seed's `Θ((log N)^{1−α})` for `α=1/2`. For CE-2, `δ_j=Θ(1/log log j)`, so `δ_N ln N=Θ(ln N/loglog N)→∞` and `S_N=Θ(ln N/loglog N)`. Both diverge; no capacity contraction or weighted-Dini bound holds in these abstract cascades, confirming the C11-L5 obstruction in the abstract `ℓ²` class.

---

## 4. Certified rational enclosures for CE-1 and CE-2

### 4.1 Interval method (pure stdlib)

- `π`: Machin `π=16 atan(1/5)−4 atan(1/239)` with alternating-series remainder bound; width `1.0e−45`.
- `ln2=2 atanh(1/3)` and `ln x=m ln2+2 atanh((x/2^m−1)/(x/2^m+1))` for rational `x>0`, with geometric remainder; widths `≤1e−42`.
- `ζ(3/2)`: Euler-Maclaurin at `M=32` with `K=4` Bernoulli terms (`B₂,…,B₈`) plus rigorous `B₁₀` remainder; width `8.2e−21`, bracket `[2.612375348685488,2.612375348685489]`.
- Every product/sum is evaluated in `fractions.Fraction` interval arithmetic and snapped outward to fixed decimal grids; all tail bounds are rational.
- Corruption controls: the corrupted identity `(1/γ)(1+P_N)` is rejected; the `D_j→0` claim is contradicted by certified `D_4096>1.5`; a flipped CE-1 sign/tail predicate fails. Log ends `SUMMARY PASS=30 FAIL=0 TOTAL=30`.

### 4.2 Repaired CE-1 (`α=1/2`)

`p_n=n^{−3/2}/ζ(3/2)` is enclosed with `1/(n√n·ζ)`; `λ_n^j` is enclosed by repeated squaring of `1−2^{−n}`; for `M=64`,
```
δ_j = 1 − Σ_{n=1}^{M} p_n(1−λ_n^j) − R_j,   0 ≤ R_j := Σ_{n>M}p_n(1−λ_n^j) ≤ j·2^{−M}·tail_p,
tail_p := Σ_{n>M}p_n ∈ [0.09532598, 0.09532599].
```
Certified brackets (`table_ce1_certified.csv`):
| `j` | `δ_j` | `δ_j(log₂j)^{1/2}` |
|---|---|---|
| 16 | `[0.363775, 0.363776]` | `[0.727550, 0.727551]` |
| 64 | `[0.299956, 0.299957]` | `[0.734740, 0.734741]` |
| 256 | `[0.261428, 0.261429]` | `[0.739431, 0.739432]` |
| 1024 | `[0.234935, 0.234936]` | `[0.742930, 0.742931]` |
| 4096 | `[0.215250, 0.215251]` | `[0.745649, 0.745650]` |

Certified partial residuals with `h=100`, `A=A_L(13)∈[0.952906917895740,0.952906917895741]`, `M=24` certificate (`j·2^{−24}tail_p` bounded below `3e−6`): `S_16∈[0.072313,0.072314]`, `S_64∈[0.177175,0.177176]`, `S_256∈[0.370268,0.370270]` (growing).

### 4.3 CE-2 (`R_G=0`, `v_n=1/(√n log n)`)

With `W_tail(M):=Σ_{n>M}1/(n log²n)`, monotonicity of `f(x)=1/(x log²x)` gives `1/ln(M+1)≤W_tail(M)≤1/ln M`. At `M=64`, `W_tail(64)∈[0.239556,0.240450]` and
```
W_total := Σ_{n≥2}1/(n log²n) ∈ [2.109299, 2.110193].
```
For `c₂(j)−c₂⁰=Σ_{n≥2}λ_n^j/(n log²n)`, `M=64` splits off `W_tail(64)−R_j` with `0≤R_j≤j2^{−64}W_tail(64)`, giving (`table_ce2_certified.csv`):
| `j` | `c₂(j)−c₂⁰` | `D_j:=Σ(1−λ_n^j)/(n log²n)=W_total−(c₂(j)−c₂⁰)` |
|---|---|---|
| 16 | `[0.701971, 0.702865]` | `[1.406435, 1.408222]` |
| 64 | `[0.538435, 0.539329]` | `[1.569971, 1.571758]` |
| 256 | `[0.466653, 0.467547]` | `[1.641752, 1.643539]` |
| 1024 | `[0.423581, 0.424475]` | `[1.684825, 1.686612]` |
| 4096 | `[0.394016, 0.394910]` | `[1.714390, 1.716177]` |

Certified CE-2 partial residuals (`M=24` certificate, `W_tail(24)∈[0.310667,0.314695]`): `S_16∈[0.160748,0.161340]`, `S_64∈[0.343341,0.345329]`, `S_256∈[0.671560,0.676724]` (growing). The certified residual growth illustrates `S_N=Θ(ln N/loglog N)` under Theorem B.

### 4.4 Erratum E1 (earlier report §2 eq. (2.1))

earlier report §2 states (with `E=ℓ²`, `R_G=0`, `V_0=v`, `v_n=1/(√n log n)`, `L(w)=Σv_nw_n`):
```
c₂(j)−c₂⁰ = L(V_j) = Σ_{n≥2} λ_n^j/(n log²n) ↓ 0,
δ_j := Σ_{n≥2}(1−λ_n^j)/(n log²n) = Θ(1/log log j).     (earlier report eq. (2.1), printed)
```
The second line is false as printed: `Σ(1−λ_n^j)/(n log²n)=W_total−Σλ_n^j/(n log²n)=D_j` is nondecreasing and tends to `W_total∈[2.109299,2.110193]>0`, whereas `Θ(1/log log j)→0`. The proof text and the code in earlier report `checks.py` actually use `Σλ_n^j/(n log²n)` (`c2(j)` printed in lines 86-103 of the audit script), and seed earlier report §3.3 defines `δ_j=Σλ_n^j/(n log²n)`; hence the correct statement is
```
δ_j := Σ_{n≥2}λ_n^j/(n log²n) = c₂(j)−c₂⁰ ↓ 0,   δ_j=Θ(1/log log j),   S_N=Θ(log N/log log N)→∞.
```
The divergence conclusion of earlier report §2 and the C11-L5 obstruction stand unchanged; only the displayed `1−λ_n^j` definition (and its identification with `δ_j`) must be corrected. In addition, `checks.py` truncates the sum at `NMAX=80`, omitting the tail `≈1/ln80≈0.228`; its finite-`j` numeric values are truncated-series values, whereas the enclosures above include the exact tail (e.g. `c₂(4096)−c₂⁰∈[0.394016,0.394910]`, not the smaller truncated approximation).

---

## 5. Constants and reproducibility

**Constants.** Certified rational brackets: `A_L(13)∈[0.952906917895740,0.952906917895741]`, `B_L(13)∈[0.149213105,0.149213106]`, `B_L/A_L∈[0.156587283810,0.156587283811]`, `B_L(13)>149/1000` and `<3/20`, `γ₂=51/121` exact. Constructions use `A_L=c_G log L`, `B_L=c_* log L` with `c_G=11/(3π²)`, `c_*=17/(3π⁴)`; `ln 13` is enclosed via `m=⌊log₂13⌋=3`, `y=13/8`, `ln13=3ln2+2 atanh(5/21)` (atanh series, `K=80`), giving interval width `<1e−35` before outward snapping.

**Run.** From this directory:
```
python3 -I -S certify_total_contraction_cascade.py
```
Pure Python 3 standard library (`fractions`, `math`, `os`, `sys`), deterministic, no network, reads no external files. It writes `certify_total_contraction_cascade.log` (`SUMMARY PASS=30 FAIL=0 TOTAL=30`; run time ~4-5 s user on the reference host) and four CSV tables (`table_critical_sum.csv`, `table_ce1_certified.csv`, `table_ce2_certified.csv`, `table_dini_benchmarks.csv`). All `Fraction` identities (telescoping across 50 rational instances, integer-product agreement) are exact; transcendental quantities are rigorous rational intervals with outward snapping.

**Credits / dependencies.** Read-only seeds: earlier report REPORT §5 and `checks.py` lines 300-336 (total-contraction and neutral-mode statements, seed-rate check); earlier report REPORT §3 (CE-1/CE-2 construction); earlier report REPORT §2 and `checks.py` lines 86-103 (erratum target and repair); earlier report constants. No external files copied; no network used.

---

## 6. Scope, limitations, and remaining OPEN items

- **Abstract/finite-model scope only.** Theorems A and B, the neutral-cycle averages, and the certified enclosures concern scalar total-contraction sequences and the `ℓ²` diagonal cascade. They are not 4D SU(2) Wilson maps and do not construct actual Balaban/Smith `M₀,R_G`.
- **Actual-Wilson residuals remain `OPEN`:** actual capacity contraction `∃a,ρ<1: ‖M₀^a‖≤ρ` (or weighted-Dini decay) for the Balaban/Smith tail; exclusion of visible neutral `+1`/Jordan modes; actual `(SI+)`, `c₂^∞=B_L`, `(R1)/(R3)`, `B_eff=B_L`; `(O4c)/(LOC2*)` at the literal printed readings; mass gap and Clay. C11-L1/L4/L6/L8 statuses are unchanged.
- **What is new for C11-L5:** exact all-`N` critical-rate identity `T_N=(1/γ)(1−P_N)` replacing a two-point float check; sharp `q=2` nonzero-`P_∞` lower bound; exact monotone diagonal weight criterion with non-monotone sparse-spike counterexample; certified rational enclosures (including infinite tails) for repaired CE-1 and CE-2; erratum E1 to the printed CE-2 `δ_j` formula. The C11-L5 finite-dimensional total-contraction criterion `Σc_j=∞` and the abstract capacity-contraction obstruction are confirmed and quantitatively sharpened, not promoted to actual Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
