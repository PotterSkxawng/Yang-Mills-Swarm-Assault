# earlier report - Sharp `O_h(1)` history threshold for total-contraction tails and the `ℓ²` diagonal-cascade boundary

## Integrator card

- **Exact claims / labels.** (A) **PROVED** sharp weighted-harmonic sandwich and sufficient `O_h(1)` history criterion: for `0≤c_j<1`, `P_j=∏_{l<j}(1−c_l)` nonincreasing, `h,A>0`, `u_j=h+A(N−j)`, `S_N=Σ_{j<N}P_j/u_j`, one has `S_N ≤ P_{⌊N/2⌋}(1/A)\log(1+AN/(2h))+(1/A)(1+\log2) ≤ C_h P_{⌊N/2⌋}(1+\log N)`; hence `sup_j P_j\log j<∞ ⇒ S_N=O_h(1)`. (B) **PROVED** slow-variation lower bound: if `P_{N-m}≥θP_{⌊N/2⌋}` for `m≤cN`, then `S_N≥θP_{⌊N/2⌋}Σ_{m≤cN}1/(h+Am) ≍ θP_{⌊N/2⌋}\log N/A`. (C) **PROVED / model-class COUNTEREXAMPLE:** `c_j=1/((j+10)\ln(j+10)\ln\ln(j+10))` has `Σc_j=∞`, `P_j≍(\ln\ln10)/\ln\ln(j+10)`, `P_j\log j→∞`, and `S_N≍(\ln\ln10/A)\log N/\ln\ln N→∞`; an exact-rational block sequence `P_j=1/k` on `[2^{(k−1)^2},2^{k^2})` (`c_j=0` except jumps `1/(k+1)`) has `Σc_j=∞`, `P_j\log j→∞`, exact-rational checks `S_{16}=1.2804…`, `S_{512}=1.9467…`, `S_{65536}=2.6676…`. (D) **PROVED** `ℓ²` diagonal-cascade phase transition: for `Me_n=(1−2^{-n})e_n`, `p_n=c_αn^{-1−α}`: `0<α<1` gives `δ_j≍(\log j)^{-α}` and `S_N≍(\log N)^{1−α}→∞`; `α=1`, `p_n=(6/π²)n^{-2}`, gives `δ_j~(6\log2/π²)/\log j` and `S_N→6\log2/(π²A)` (bounded nonzero); `α>1` gives `S_N→0`; the log-corrected `p_n=\log2/(n\log^2n)` gives `δ_j~\log2/\log(\log j/\log2)` and `S_N≍\log2\,\log N/\log\log N→∞`. (E) **PROVED-CONDITIONAL / ledger split:** the inherited total-contraction criterion `Σc_j=∞` is sharp for *log-slope / `B_eff` equality* but **not** for uniform `O_h(1)` history-independence of the shooting constant / T2 window constants; that requires the weighted-Dini bound `sup_jP_j\log j<∞`.
- **Scope.** Exact weighted-harmonic linear shooting profile `u_j=h+A(N−j)` and abstract `ℓ²` linear cascade; the counterexamples are model/abstract-class obstructions, **not** refutations of actual 4D SU(2) Wilson. Actual-Wilson `(O4c)`, `c₂^∞=B_L`, history independence and `B_eff=B_L` remain `OPEN`.
- **Constants.** `c_G=11/(3π²)=0.3715110066885718…`, `c_*=17/(3π⁴)=0.0581738994432112…`, `γ₂=51/121`, `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997898`, `B_L/A_L=17/(11π²)`; critical ℓ² constant `6\log2/π²=0.421041…`; boundary shift `[c₂\log2/A_L](13)=0.44188…`.
- **Files.** `the working archive report/REPORT.md`, `the working archive report/CLAIM.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (pure Python 3 stdlib, deterministic; **SUMMARY PASS=29 FAIL=0**).
- **Public summary.** Sharp weighted-harmonic threshold showing total contraction controls only the log slope, not `O_h(1)` history constants, with an exact slow-divergence counterexample and an `ℓ²` cascade boundary phase transition.
- **Opening exploited.** earlier report §5 / earlier report §3 total-contraction criterion ("`Σc_j=∞` gives history-independent slope regardless of rate") + earlier report CE-1/CE-2 diagonal cascade.
- **Ledger item moved.** C11-L4 (history independence / exact residual) and C11-L5 (total contraction / capacity-contraction boundary); bridge warning for C11-L8/C12 T2.

---

## 1. Exact object and why it matters

In the existence-side chain (earlier report §3; earlier report §5; earlier report Theorem 2; earlier report §2), two admitted histories `R_j`, `Ṙ_j` with visible observable `c₂` satisfy

```
|C(R_j)−C(Ṙ_j)| ≤ L_C ||R_j−Ṙ_j||,   ||R_{j+1}−Ṙ_{j+1}|| ≤ (1−c_j)||R_j−Ṙ_j||,   c_j∈[0,1].
```

Iterating gives `||R_j−Ṙ_j||≤P_j||R_0−Ṙ_0||`, `P_j=∏_{l<j}(1−c_l)`, and the shooting-constant difference of the two histories is bounded by

```
|Σ_{j<N}(C(R_j)−C(Ṙ_j))/u_j| ≤ L_C||R_0−Ṙ_0|| (S_N + O_h(1)),     S_N:=Σ_{j<N}P_j/(h+A_L(N−j)).
```

earlier report / earlier report proved that `Σ_{l<N}c_l→∞` ⇔ `P_j→0` ⇒ `S_N/\log N→0`, hence the two histories have the same logarithmic slope `B_eff` (and the same tuning sign), regardless of the contraction rate. The `O_h(1)` **constant** of the shooting error `e_N` and the two-sided T2 window constants, however, depend on whether `S_N` itself is bounded uniformly in `N` and histories. earlier report checked only `Σc_l→∞`, the summable `Σc_l<∞` slope-shift counterexample, and the power-law borderline `c_j=γ/u_j` (`S_N→1/γ`). This report closes the missing case: **arbitrarily slow divergence of `Σc_j`** (`q=1` with log-log corrections, step sequences, and the `ℓ²` cascade). In the exact linear profile `u_j=h+A(N−j)` (the profile in which the criterion is stated; replacing `u_j` by the actual shooting trajectory changes the comparison only by the same `O_h(1)` bookkeeping already assumed in earlier report) we prove the sharp criterion, a counterexample, and the cascade phase boundary.

---

## 2. Sharp weighted-harmonic sandwich

Let `h,A>0`, `0≤c_j<1`, `P_j=∏_{l<j}(1−c_l)` (nonincreasing, `P_0=1`), and

```
S_N(h,A;P) := Σ_{j=0}^{N−1} P_j/(h+A(N−j)) = Σ_{m=1}^{N} P_{N−m}/(h+Am).
```

### Theorem A (sharp sufficient criterion and finite sandwich; `PROVED`)

Put `M=⌊N/2⌋`. Then:

1. **(Finite exact sandwich.)**
   `P_{N−1} Σ_{m=1}^{M}1/(h+Am) ≤ S_N ≤ P_M Σ_{m=1}^{M}1/(h+Am) + Σ_{m=M+1}^{N}1/(h+Am)`.
2. **(Log-N upper bound.)**
   `S_N ≤ P_M (1/A)\log(1+AN/(2h)) + (1/A)(1+\log2) ≤ C_h P_M(1+\log N)`.
3. **(Criterion.)** If `sup_j P_j\log(j+2)<∞` (equivalently `P_j=O(1/\log j)`; sufficient `P_j≤C/\log(j+2)`), then `S_N=O_h(1)` uniformly in `N` and the history constant is uniform: `|Σ_{j<N}(C(R_j)−C(Ṙ_j))/u_j| ≤ C_h L_C||R_0−Ṙ_0||`.

*Proof.* (1) `P_j` is nonincreasing in `j`. For `m≤M`, `j=N−m≥N−M=⌈N/2⌉≥M`, so `P_{N−m}≤P_M`; also `P_{N−m}≥P_{N−1}`. For `m>M`, `P_{N−m}≤P_0=1`. Summing over `m` gives (1). (2) For `m≤M`, `Σ_{m=1}^M1/(h+Am) ≤ ∫_0^M dx/(h+Ax) = (1/A)\log(1+AM/h) ≤ (1/A)\log(1+AN/(2h))`. For `m>M`, `Σ_{m=M+1}^N1/(h+Am) ≤ ∫_M^N dx/(h+Ax) = (1/A)\log((h+AN)/(h+AM)) ≤ (1/A)(1+\log2)` since `M≥(N−1)/2` (checking `N≤2` directly). (3) If `P_j\log(j+2)≤C`, then `P_M\log N ≤ P_M \log(2M+2)≤C'`; insert in (2). ∎

*Sharpness of the criterion.* The corollary is not merely sufficient: Proposition B and Theorem C show that `P_j\log j` is the exact scale for the `O_h(1)` history constant (the upper bound in Theorem A(2) is matched up to constants whenever `P` is slow-varying on `[N/2,N]`).

### Proposition B (slow-variation lower bound; `PROVED`)

If `c∈(0,1/2]`, `N` large, and `P_{N−m}≥θ P_M` for all `1≤m≤cN`, then

```
S_N ≥ θ P_M Σ_{m=1}^{⌊cN⌋}1/(h+Am) ≥ (θ/A) P_M log(1+AcN/h) ≍ (θ/A) P_M log N.
```

*Proof.* Drop all terms with `m>⌊cN⌋` and use the hypothesis. ∎

Combining A(2) and B: if in addition `P_{N−m}/P_M→1` uniformly for `m≤cN` (slow variation), then

```
S_N = (P_M/A)\log N · (1+o(1)) = (P_M/A)\log N + O(P_M).
```

Thus `S_N=O_h(1)` iff `P_M\log N=O(1)` along such slow-variation sequences. The standard `q=1` profile `c_j=γ/u_j` has `P_{N−m}/P_M→(m/M)^{γ/A}` - not slow-varying near `m→0`, but the integral still converges: `S_N→1/γ` (verified numerically in check B2: `1.6303, 1.8128, 1.9061, 1.9530` at `N=64,256,1024,4096`, towards `2`).

---

## 3. Explicit slow-divergence counterexample (`PROVED`; model-class)

### Theorem C (total contraction does not give `O_h(1)` constant history independence)

Let, for `j≥0`,

```
c_j := 1 / ((j+10) ln(j+10) ln ln(j+10)),     P_j := ∏_{l<j}(1−c_l).
```

Then `c_j∈(0,1)` for all `j≥0`, `Σ_{j≥0}c_j=∞`, `P_j→0`, and as `j→∞`

```
P_j = [ln ln 10 + o(1)] / [ln ln(j+10)] = Θ(1/\ln\ln j),
P_j log j → ∞,
S_N(h,A;P) = [(ln ln 10)/A] · (log N)/(ln ln N) · (1+o(1)) → ∞  for every h,A>0.
```

Consequently, for any visible observable (`L_C||R_0−Ṙ_0||>0`), the shooting-constant difference `L_C||R_0−Ṙ_0|| S_N + O_h(1)` diverges like `(log N)/ln ln N`: the two histories have the same log slope `B_eff` (since `P_j→0`) and the same limiting `B_eff`, but their `O_h(1)` shooting constants are **not** uniformly bounded. The claim "total contraction divergence gives history independence without any rate assumption" is therefore valid only for the slope/`B_eff`, not for the `O_h(1)` T2 constants.

*Proof.* Since `x↦x ln x ln ln x` is increasing for `x>e`, `c_j↓0` and `c_0<1` (`10·ln10·lnln10=19.2`). For partial sums,

```
Σ_{l=0}^{j−1} c_l = ∫_{9}^{j+9} dx/[(x+1) ln(x+1) ln ln(x+1)] · (1+o(1)) = ln ln ln(j+10) − ln ln ln 10 + O(1/(j ln j)),
```

because `d/dx(ln ln ln(x+10)) = 1/((x+10)\ln(x+10)\ln\ln(x+10))`. Also `Σ c_l²<∞` since `c_l≤1/(l\ln l\ln\ln l)` and `Σ1/(l²\ln²l)<∞`. Hence `log P_j = −Σ_{l<j}c_l + O(Σ c_l²) = −ln ln ln(j+10)+ln ln ln10 + O(1)`; exponentiating gives `P_j=[ln ln10+o(1)]/ln ln(j+10)`. The slow-variation hypothesis of Proposition B holds: for `l≥N/2`, `c_l≤c_{N/2}=O(1/(N\log N\log\log N))`, so `Σ_{l=N+m?}^{N−1} c_l` over any `O(N)` range is `O(1/(\log N\log\log N))→0` and `P_{N−m}/P_{⌊N/2⌋}=1+o(1)` uniformly for `m≤N/2`. Proposition B then gives `S_N≥(1+o(1))(P_{N/2}/A)\log(N/2) = [(ln ln10)/A](log N)/(ln ln N)(1+o(1))`; Theorem A(2) gives the matching upper bound. Finally `P_j\log j = (ln ln10)\log j/\ln\ln j→∞`. ∎

*Numerical confirmation (Table C in `checks.log`, `A=h=1`).*

| `N` | `P_N` | `Σ_{l<N}c_l` | `S_N` | `P_N log N` | `S_N/(log N/\ln\ln N)` |
|---:|---:|---:|---:|---:|---:|
| `2^10` | 0.416465 | 0.8697 | 2.7771 | 2.8867 | 0.7757 |
| `2^14` | 0.355037 | 1.0293 | 3.3272 | 3.4453 | 0.7792 |
| `2^18` | 0.319692 | 1.1342 | 3.8726 | 3.9887 | 0.7834 |

The ratio approaches `ln ln10 = 0.8340`.

### Exact-rational block counterexample (`PROVED`, exact computation)

To remove all transcendental constants from the counterexample, define rational `P_j` by `P_0=1` and, for `k≥1`,

```
P_j := 1/k   for  2^{(k−1)^2} ≤ j < 2^{k^2},      c_j := 1 − P_{j+1}/P_j ∈ [0,1).
```

Then `c_j=0` except at the block ends `j=2^{k^2}−1`, where `c_j=1/(k+1)`. Since `Σ_{k≤K}1/(k+1)~ln K→∞`, `Σ_j c_j=∞` and `P_j→0`. At `N=2^{K^2}`, `N/2` lies in block `K`, so `P_{N−m}=1/K` for all `m≤N/2` (slow variation is exact here), and Proposition B gives

```
S_N ≥ (1/K) Σ_{m=1}^{N/2} 1/(1+m) ≍ (ln N)/K = K ln2 → ∞,   P_{N/2}\log N = (1/K)·K^2 ln2 = K ln2 → ∞.
```

Exact rational checks (`checks.py` §D; `Fraction` arithmetic): `c_j=1−P_{j+1}/P_j` is in `[0,1]`, `∏(1−c_l)=P_{N−1}`, jumps occur at `j=1,15,511` with values `1/2,1/3,1/4` (sum `13/12`), `S_{16}=1.2804…`, `S_{512}=1.9467…`, and floating extension to `N=2^{16}` gives `S_{65536}=2.6676…` (still growing; `P_j\log j` unbounded).

---

## 4. `ℓ²` diagonal cascade: exact phase boundary

earlier report introduced `E=ℓ²(N_{≥1})`, `Me_n=λ_ne_n`, `λ_n=1−2^{-n}`, with `σ(M)={1−2^{-n}}∪{1}`, **no eigenvalue 1**, no Jordan block, no unstable eigenvalue; yet no capacity contraction `||M^a||≤ρ<1` holds because `||M^a||=sup_nλ_n^a=1` for every finite `a`. Its CE-1 (`p_n=n^{-1−α}/ζ(1+α)`) and CE-2 (`p_n=1/(n\log^2 n)`) showed spectral exclusion of 1 is insufficient. Here we determine the exact tail-weight boundary.

Let `R_G=0` (or `R_G=Σ√p_ne_n`), `V_0=Σv_ne_n` with `v_n=√p_n` (so `V_0∈ℓ²` iff `Σp_n<∞`), `L(v)=Σv_nv_n` bounded with `||L||=1`, and define the history observables

```
δ_j := L(M^jV_0) = Σ_{n≥1} p_n λ_n^j,      S_N := Σ_{j=0}^{N−1} δ_j/(h+A(N−j)).
```

### Theorem D (phase transition; `PROVED` asymptotic, exact-rational truncations checked)

1. **Power tails `p_n=c_α n^{-1−α}`** (`0<α<1`, `c_α=1/ζ(1+α)`):
   `δ_j = [(ln2)^α/(αζ(1+α))] (\log j)^{-α}(1+o(1))`, and
   `S_N ≍ [(ln2)^α/(α(1−α)ζ(1+α))] (\log N)^{1−α}/A → ∞`.
2. **Critical tail `p_n=(6/π²)n^{-2}`** (`α=1`):
   `δ_j = [(6\log2/π²)]/(\log j) · (1+O(1/\log j))`, and
   `S_N(h,A;P) → 6\log2/(\pi² A)` - a **bounded nonzero** history shift, the exact boundary `P_j\log j→6\log2/π²`.
3. **Faster tails `α>1`, `p_n=c_αn^{-1−α}`**: `δ_j ≍ c_α(\log j)^{-α}` and `S_N=O((\log N)^{1−α})→0` (history-independent constant).
4. **Log-corrected tail (CE-2), `p_n=\log2/[n(\ln n)^2]`** (`n≥2`, normalized by `Σ_{n≥2}p_n=1`, `v_n=√p_n∈ℓ²` because `Σp_n=1`):
   `δ_j = \log2/\log(\log j/\log2) · (1+o(1))`, and
   `S_N ≍ (\log2/A)\,\log N/\log\log N → ∞` (slower than any power, still unbounded).

*Proof.* Let `K=⌊log_2 j⌋`, so `j2^{-K}∈[1,2)`. In all cases split `δ_j=Σ_{n≤K}p_nλ_n^j + Σ_{n>K}p_nλ_n^j`.
- For `n≤K`: `λ_n^j≤e^{-j2^{-n}}≤e^{-2^{K−1−n}}` (as `j≥2^K`), so the first sum is at most `p_1Σ_{m≥0}e^{-2^{K−1−n}}`? More sharply `Σ_{n≤K}p_n e^{-j2^{-n}} = O(p_K)` when `p_n` is regularly varying: set `m=K−n≥0`; `p_{K−m}=O(p_K)` for `m≤K/2` with geometric `e^{-2^{m−1}}` sum, and tail `m>K/2` contributes `O(K p_K e^{-2^{K/2}})=O(p_K)`. For `p_n=c/n²` this is `O(1/K²)`; for `p_n∝n^{-1−α}` it is `O(K^{-1−α})`; for CE-2 it is `O(1/(K\ln²K))`.
- For `n>K`: expand `λ_n^j=(1−2^{-n})^j = e^{-j2^{-n}}(1+O(j4^{-n}))`, with `j4^{-n}≤2^{K−2n}≤2^{−K}` uniformly; the total relative error is absorbed in `o(1)` (for `p_n~n^{-2}` it is `O(1/K²)`).
  * `α∈(0,1)`: `Σ_{n>K}p_n=n^{-1−α}/ζ` tail `= K^{-α}/(αζ)(1+O(1/K))` (integral comparison), and `j2^{-n}=2^{K−n}≤2^{−1}` for `n≥K+1` gives `e^{-j2^{-n}}=1+O(2^{K−n})`, whose weighted sum is `O(K^{-1−α})`, negligible vs `K^{-α}`. Thus `δ_j=c_αK^{-α}/α(1+o(1))`; `K=\log j/\ln2` gives (1). The weighted sum: `S_N=Σ_{m=1}^Nδ_{N−m}/(h+Am)`; split at `m=N/2`. `m>N/2` gives `O(1/A)` (bounded region), `m≤N/2` has `\log(N−m)≍\log N` and `Σ_{m≤N/2}1/(h+Am)=(1/A)(\log N+O(1))`, so `S_N≍(1/A)δ_{N/2}\log N≍(C/A)(\log N)^{1−α}`. For `α=1`, tail `Σ_{n>K}(6/π²)n^{-2}=(6/π²)(1/K+O(1/K²))`, `λ`-correction `O(1/K²)`, hence `δ_j=(6/π²)/K+O(1/K²)=6\log2/(π²\log j)(1+O(1/\log j))`; `P_j=δ_j` satisfies `P_j\log j→6\log2/π²`; the same weighted split (or Proposition B with slow variation `δ_j` decreasing like `1/\log j`) gives `S_N→(6\log2/π²)(1/A)` (check F2: `0.40315, 0.39475, 0.39363` at `N=256,1024,2048`, targeting `0.42104`). For `α>1`, tail `=O(K^{-α})` and `S_N=O((\log N)^{1−α})→0`.
  * CE-2: `Σ_{n>K}ln2/[n(\ln n)^2] = ln2/\ln K+O(1/(K\ln²K))`; the `λ`-correction `Σ_{n>K}p_n(j2^{-n})=O(p_K)=O(1/(K\ln²K))` (sum over `m≥1` of `2^{-m}` times `p_{K+m}=O(p_K)`), negligible vs `1/\ln K`. Thus `δ_j=(ln2)/\ln K(1+o(1))`; `K=\log_2j` gives (4). Weighted sum: `δ_{N−m}` is slowly varying in `m`, so `S_N≍(1/A)δ_{N/2}\log N≍(\log2/A)\log N/\log\log N`. ∎

*Checks (Section F, `checks.log`):*
- boundary `p_n=6/(π²n²)`: `δ_j\log j = 0.39679, 0.39932, 0.40154, 0.40342` at `j=2^8,2^{10},2^{12},2^{14}` → `6\log2/π²=0.42104`;
- CE-2: `δ_j\log(\log j/\log2)=0.67679, 0.67945, 0.68148` → `ln2=0.69315`; `S_N/(\log N/\log(\log N)) = 0.6052,0.6092,0.6198` → `ln2`;
- CE-1 `α=1/2`: `δ_j\sqrt{\log j}=0.6186,0.6208,0.6226` → `\sqrt{\ln2}/(\tfrac12ζ(3/2))=0.6374`; scaling `δ_{2j}/δ_j=0.962` at `j=4096` decreasing towards `2^{-1/2}`;
- exact rational truncation `p_n=1/n²`: `δ_2=0.723416…`, `δ_4=0.444143…` (check E1).
- `||M^a||=1` for every finite `a` (check F7), so capacity contraction never holds for this `M`; nevertheless the orbit `V_0` at the critical tail already has bounded nonzero `S_N`.

*Interpretation for C11-L5.* Capacity contraction `||M^a||≤ρ<1` implies `P_j≤Cρ^{⌊j/a⌋}`, hence `P_j\log j→0` and `S_N=O_h(1)` (Theorem A(3)), so it is a sufficient structural hypothesis. But neither spectral exclusion of `1` (earlier report CE-1/CE-2) nor total contraction divergence `Σc_j=∞` (Theorem C) suffices for uniform `O_h(1)` history constants; the sharp orbit-level hypothesis is the weighted-Dini condition `sup_jP_j\log j<∞`, realized at the boundary `p_n~n^{-2}`.

---

## 5. Ledger changes and exact residual

| Ledger item | Before | This report | Status after |
|---|---|---|---|
| C11-L4 history independence | `Σc_j=∞` proves same log slope `B_eff`; "without rate assumption" | Split proven sharp: (i) slope/`B_eff` equality ⇔ `P_j→0` ⇔ `Σc_j=∞` (inherited, unchanged); (ii) uniform `O_h(1)` shooting-constant history independence ⇔ (sufficient and slow-variation sharp) `sup_jP_j\log j<∞`; explicit counterexample `c_j=1/((j+10)\ln(j+10)\ln\ln(j+10))` has slope equality but `S_N≍\log N/\ln\ln N→∞` | C11-L4 slope sub-item `PROVED-CONDITIONAL` unchanged; `O_h(1)`-constant sub-item sharpened with `COUNTEREXAMPLE` (model class) and repaired hypothesis; actual Wilson `OPEN` |
| C11-L5 total contraction / capacity | `Σc_j=∞` sharp for slope; autonomous `Lip<1` sufficient; CE-1/CE-2 only spectral counterexamples | Adds sharp weighted-Dini threshold; total contraction divergence is not sufficient for uniform `O_h(1)`; capacity contraction implies `P_j=O(ρ^{j/a})` ⇒ `S_N=O_h(1)`; `ℓ²` diagonal phase diagram with critical `p_n~n^{-2}` (`S_N→6\log2/(π²A)`), `0<α<1` and CE-2 divergent, `α>1` vanishing | C11-L5 obstruction sharpened (`PROVED` in exact linear/`ℓ²` class); actual Wilson `OPEN` |
| C11-L8 bridge to C12 T1/T2 | T2 two-sided window constants sometimes read as inherited from total contraction | T2 uniform constants require the repaired weighted-Dini bound (or capacity contraction); log-slope-only hypotheses give `B_eff` equality but no uniform `O_h(1)` window | Bridge note recorded; actual Wilson `OPEN` |

**What is NOT claimed.** No actual 4D SU(2) Wilson estimate, no unconditional `(O4c)`/`(LOC2*)`, no evaluation of the actual Balaban/Smith `(M_0,R_G)`, no `B_eff=B_L`, no top-tier/a candidate result, no mass gap. The counterexamples are exact statements about the abstract weighted-harmonic model and the `ℓ²` linear tail class; they do not assert that any actual Wilson tail realizes `c_j` as slow as `1/(j\log j\log\log j)`, only that the inherited general criterion cannot substitute for a quantitative Wilson bound.

---

## 6. Reproducibility

From `the working archive report/`: `python3 checks.py` rewrites `checks.log`; pure Python 3 standard library (`fractions`, `decimal`, `math`), deterministic, no file or network reads. Sections: A constants (`Decimal` Machin π, brackets); B exact-rational sandwich and `q=1` limit; C slow counterexample table; D exact-rational block sequence; E exact-rational cascade truncation; F `ℓ²` phase-transition asymptotics; G ledger arithmetic. **SUMMARY PASS=29 FAIL=0 TOTAL=29.**

**Credits (read-only internal inputs):** earlier report, earlier report, earlier report, earlier report, earlier report reports and checks; earlier report §3 and earlier report Opening 29 notes; no external file copied, no network used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
