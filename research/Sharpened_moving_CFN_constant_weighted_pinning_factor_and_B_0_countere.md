# Sharpened moving-CFN constant, sharpened pinning factor, and a B<0 counterexample in the scalar moving-coboundary chain

## Integrator card

- **Exact claims and labels:**
  1. **Theorem 1 (sharpened moving-CFN constant; `PROVED`, abstract difference-equation algebra).** Under the hypotheses of earlier report Theorem 1 - `β_{k+1}=A+c_k/u_k+r_k`, bounded moving coboundary `(a_k,B,θ_k)`, `U_*≥max(3A,4C_a,1)`, step margin `A-C_c/U_*-C_rU_*^{-2}(1+log U_*)^M≥A/2` - the coordinate `v_k=u_k+a_k/u_k` obeys `v_{k+1}=v_k-A-B/v_k+e_k` with
     ```
     |e_k| ≤ C_v^* v_k^{-2}(1+log v_k)^M,
     C_v^* = (25/16)[ 3A(|B|+C_c+C_a) + (4/3)|B|C_a/U_* + c_0^M (C_r+2C_θ) ],
     c_0 = 1/(1+log(3/4)) = 1/(1-log(4/3)) = 1.4038675166…
     ```
     This strictly improves earlier report's
     `C_v=(16/9)[2^M(C_r+2C_θ)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]`
     for every allowed parameter tuple with nonzero right-hand side: the leading log coefficient shrinks by `(16/9)/(25/16)·(2/c_0)^M`, i.e. by `>1.3×10^3` at canonical `M=20` and by `>9×10^4` at fallback `M=32` when the `C_r,C_θ` term dominates; for `M=0` it is `12.1%` smaller and retains the improved `1/U_*` factor.
  2. **Erratum/repair to earlier report Theorem 1 proof (`PROVED` / `ERRATUM`, non-load-bearing for final old constant).** The printed implication `u_k≤(4/3)v_k ⇒ u_k^{-2}≤(16/9)v_k^{-2}` is a reversed inequality as written; the true bound in the opposite direction is `u_k^{-2}≤(16/9)v_k^{-2}` only after proving `v_k≤(5/4)u_k`, which in fact yields the sharper `25/16`. The printed `1+log u_k≤2(1+log v_k)` claim is stated only for `v_k≥1`, but the admissible range is `v_k≥3/4`; the proof is repaired uniformly with `c_0=1/(1+log(3/4))<2`.
  3. **Theorem 2 (sharpened weighted-summability pinning factor; `PROVED`, scalar model class, `B≥0`).** In earlier report Theorem 2/4.2, with `B≥0,A>0,U_*>0,h≥U_*`, `ε_k≥0`, unperturbed orbit ending at `u_N^0=h`, and perturbed orbit `≥U_*` through `N-1`, replace `P=exp(B/(U_*h)+B/A^2)` by
     ```
     P_J := exp{ B/[U_*(h+A)] + (B/A^2) [ Σ_{m=1}^{J-1} 1/((m+u)(m+u+c))
                                              + 1/((J+u)(J+u+c)) + (1/c) log((J+u+c)/(J+u)) ] }
     ```
     (`u=U_*/A`, `c=(A+h-U_*)/A≥1`, any integer `J≥1`; the limit `J→∞` is the exact series bound). Then `h-P_J M≤u_N≤h` and no exit occur whenever `h≥U_*+P_J M`. For `U_*≥A` one has `log P_J<log P` strictly (`B>0`), and at earlier report's own test values `P` drops from `1.468013597` to `1.008245511` (`J=1`; `1.008143153` at `J=64`) for `L=3`, and from `1.179302013` to `1.008483624` (`1.008257291` at `J=64`) for `L=13`.
  4. **Theorem 3 (exact rational counterexample to earlier report Lemma 2.1 and to literal Theorem 4.2; `COUNTEREXAMPLE`, model class only, not 4D Wilson).** earlier report Lemma 2.1 asserts `d_k:=u_k^0-u_k≥0` for arbitrary real `B`. With `A=1,B=-1/2,u_0^0=u_0=2,ε_k=1/10`, all terms are positive rationals and exact recursion gives `d_0=0,d_1=1/20,d_2=7/60,d_3=53/390,d_4=-60131/722670<0`. At `N=4`, `h=u_4^0=17341/28340`, `U_*=1/1000`, `M=Σ_{k<4}ε_k/u_k=2749/4080`, one has `h≥U_*+P M` (certified with `P≤1/(1+X)=34682/28392023`, `X=28357341/34682`), yet `u_4=709/1020>h`, violating the upper conclusion `u_N≤h`. Adding `B≥0` restores the proof; alternatively, if the super-solution inequality `u_k^0≥h+A(N-k)` is imposed as a separate hypothesis, it is automatically false for `B<0` and the counterexample is excluded.
  5. **Minor display erratum (`PROVED`).** earlier report §7 item 5 says a finite prefix `k≤2` of the saturated offsets `{2,1,1/2}` has minimax radius `1/2`; exact minimax for the three points is `3/4` (`1/2` is the radius for `k≤1`).
- **Scope:** All theorems above are exact abstract difference-equation/scalar-model results or exact rational model-class counterexamples. They are **not** actual 4D SU(2) Wilson proofs or counterexamples. Actual-Wilson `(SI+)`, bounded moving coboundary, actual `b_k=c_{2,k}(R_*^G)`, `B_eff≤B_L`/`=B_L`, transient centering, literal L10/`(E1)`, mass gap and the Clay problem remain `OPEN`.
- **Constants:** `c_0=1.4038675166…`; `c_0^20≈883`, `c_0^32≈51813`; `2^20/c_0^20≈1186`, `2^32/c_0^32≈82894`; `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `P_new(L=3)=1.008245511` (`J=1`), `1.008143153` (`J=64`); `P_new(L=13)=1.008483624` (`J=1`), `1.008257291` (`J=64`); rational test `A=2/5,B=1/16,U=5,h=50`: old `log P=0.390875`, new `L_1∈[0.0081902566,0.0081902566]`, `L_64∈[0.0080912899,0.0080912899]`.
- **Files:** `REPORT.md` (this report); `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (**SUMMARY PASS=20 FAIL=0**); `seed_rerun.py` / `seed_rerun.log` (clean rerun of six C17 seed suites: **430 PASS / 0 FAIL**); `CLAIM.md`.
- **One-line public summary:** Exact re-derivation sharpens the moving-coboundary normal-form constant by up to five orders of magnitude and the weighted-forcing pinning factor from `1.47` to `1.008`, while an exact rational orbit identifies a missing `B≥0` hypothesis in the printed weighted-summability lemmas; all actual-Wilson inputs remain open.
- **Opening exploited:** earlier report Theorem 1's advertised sharpened `C_v` and Theorem 2/4.2's exact `P`, together with earlier report's two-scale/weighted-forcing context and earlier report/277/289's scalar/pinning hierarchy. Sibling earlier report and earlier report consumer cards currently quote the old `C_v` and old `P(3),P(13)`; this report supplies strictly smaller certified replacements under the same hypotheses.
- **Ledger item moved:** C12-L2 (exact `C_v`, weighted forcing/transient pinning) and C12-L6 (certified computational checks): old `C_v` and `P` are superseded by strictly sharper proved constants for all abstract/model uses; a missing `B≥0` hypothesis and a false finite-prefix minimax display are recorded as exact errata/counterexample. Actual-Wilson status unchanged `OPEN`.

---

## 1. Opening → result → ledger status change

earlier report §2 claimed the sharpened moving-CFN constant
`C_v=(16/9)[2^M(C_r+2C_θ)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]`, and §3 claimed the exact pinning factor `P=exp(B/(U_*h)+B/A^2)` with window `[h-PM,h]`; earlier working reports consumer cards quote these constants. Direct exact audit shows:

1. The conversion from `u_k^{-2}` to `v_k^{-2}` used a reversed implication but a valid (non-sharp) final factor `16/9`; the true admissible range is `v_k/u_k∈[3/4,5/4]`, giving `25/16`. The log conversion used `2^M` although `(1+log u_k)/(1+log v_k)≤c_0=1.40387` on the entire admissible range. Result: `C_v^*` above, strictly smaller for every nonzero tuple, with up to `9.4×10^4` gain at `M=32` and `1.35×10^3` at `M=20`.
2. The pinning factor `P` replaced exact denominators `(U_*+Am)(h+A(m+1))` by `A^2m(m+1)`; keeping the `U_*,h` factors gives the exact convergent series and certified bounds `P_J`, shrinking `P` by factors 20-57 at the report's own test values and making the window width correspondingly sharper.
3. earlier report Lemma 2.1 (`d_k≥0`) and the literal Theorem 4.2 window are false as stated for `B<0`: an exact rational orbit gives `d_4<0`, `u_4>h`, while all displayed hypotheses hold. The repair is to require `B≥0` (or impose the super-solution condition separately, which excludes `B<0`).
4. All six seed check suites independently rerun clean (`430 PASS / 0 FAIL`), and the new 20-check suite passes (`20 PASS / 0 FAIL`).

Ledger status change: C12-L2's `C_v` and transient/weighted-pinning constant entries move from the report values to the strictly sharper proved values above; C12-L6 gains certified exact rational/interval checks and one exact counterexample/erratum. No actual-Wilson input is added or claimed.

---

## 2. Theorem 1 - sharpened moving-CFN constant

### 2.1 Setting and one-step bounds

Use the hypotheses of earlier report Theorem 1:
```
u_{k+1}=u_k-β_{k+1},  β_{k+1}=A+c_k/u_k+r_k,
a_{k+1}=a_k+c_k-B+θ_k,  v_k=u_k+a_k/u_k,
|c_k|≤C_c, |a_k|≤C_a, |r_k|≤C_r u_k^{-2}(1+log u_k)^M,
|θ_k|≤C_θ u_k^{-1}(1+log u_k)^M,
U_*≥max(3A,4C_a,1),  A-C_c/U_*-C_r U_*^{-2}(1+log U_*)^M≥A/2.
```
Then `A/2≤β_{k+1}≤3A/2`, so `u_{k+1}≥u_k/2`.

**Admissible `v/u` range.** `|v_k-u_k|/u_k=|a_k|/u_k²≤C_a/U_*²`. Since `U_*≥4C_a` and `U_*≥1`, `C_a/U_*²≤1/(4U_*)≤1/4`. Hence
```
3/4 ≤ v_k/u_k ≤ 5/4,
```
which gives `u_k^{-2}=(v_k/u_k)^2 v_k^{-2}≤(25/16)v_k^{-2}`. (The printed implication `u≤(4/3)v ⇒ u^{-2}≤(16/9)v^{-2}` is invalid: for example `u=1,v=2` satisfies the premise and violates the conclusion; in our admissible range the conclusion is true for the opposite reason `v≤(5/4)u`.)

**Log conversion.** Set `μ=a_k/u_k²∈[-1/4,1/4]`, so `u_k=v_k/(1+μ)≤(4/3)v_k`. For `v≥3/4` define
`g(v)=(1+log((4/3)v))/(1+log v)`. Then `g'(v)=-[log(4/3)]/[v(1+log v)^2]<0`, so
`g(v)≤g(3/4)=1/(1+log(3/4))=c_0=1.4038675166…<2`.
Therefore `1+log u_k≤c_0(1+log v_k)` and `(1+log u_k)^M≤c_0^M(1+log v_k)^M`. Note `v_k≥3/4` gives `1+log v_k≥0.712>0`, so the power comparison is well-defined even when `v_k<1`; no `v_k≥1` assumption is needed.

### 2.2 Exact residual and bound

From earlier report (2.1),
```
e_k = -r_k + θ_k/u_{k+1} + (c_k+a_k-B)β_{k+1}/(u_k u_{k+1}) - B a_k/(u_k² v_k).
```
Using `u_{k+1}≥u_k/2`, `β_{k+1}≤3A/2`, `v_k≥(3/4)u_k`, `|a_k|≤C_a`, `|c_k+a_k-B|≤C_c+C_a+|B|`:
```
|r_k| ≤ C_r u_k^{-2}(1+log u_k)^M,
|θ_k|/u_{k+1} ≤ 2C_θ u_k^{-2}(1+log u_k)^M,
|(c_k+a_k-B)β_{k+1}/(u_k u_{k+1})| ≤ 3A(|B|+C_c+C_a)u_k^{-2},
|B a_k|/(u_k² v_k) ≤ (4/3)|B|C_a u_k^{-3} ≤ (4/3)|B|C_a/(U_*) u_k^{-2}.
```
Summing and applying the two conversions:
```
|e_k| ≤ [3A(|B|+C_c+C_a)+(4/3)|B|C_a/U_* + (C_r+2C_θ)(1+log u_k)^M] u_k^{-2}
     ≤ C_v^* v_k^{-2}(1+log v_k)^M,
C_v^* = (25/16)[3A(|B|+C_c+C_a)+(4/3)|B|C_a/U_*+c_0^M(C_r+2C_θ)].  ∎
```

### 2.3 Comparison and sharpness of each comparison factor

Because `16/9>25/16`, `2^M≥c_0^M` (`c_0<2`), and `1/U_*≤1`, we have `C_v^*≤C_v` for all `M≥0,U_*≥1`, with strict inequality unless the tuple is trivial (`A=B=C_r=C_θ=C_c=C_a=0`). For log-dominated data the improvement factor is `(16/9)/(25/16)·(2/c_0)^M`; certified rational bounds give `>1.3×10^3` at `M=20` and `>9×10^4` at `M=32`.

Each comparison factor is individually attained by an admissible exact rational one-step tuple with `U_*=1,A=1/12,C_a=1/4,C_c=C_r=C_θ=B=0,u=1`:

- `a=+1/4` gives `v=5/4`, `u^{-2}/v^{-2}=25/16` exactly.
- `a=-1/4` gives `v=3/4`, `(1+log u)/(1+log v)=1/(1+log(3/4))=c_0` exactly.

Both satisfy `U_*≥max(3A,4C_a,1)` and the step margin. They show `25/16` and `c_0` cannot be improved as separate comparison factors; the product is not claimed to be the joint supremum over all tuples.

### 2.4 Exact checks

`checks.py` S1 recomputes the earlier report 8-step rational alternating orbit (`max |e|v²=0.040332493930`) and verifies both old `C_v=478/675` and new `C_v^*=1429/2304=0.620226…` (ratio `1.141759`), plus three exact one-step rational tuples and the two equality witnesses. All PASS.

---

## 3. Theorem 2 - sharpened weighted-summability pinning factor

### 3.1 Setup and exact denominator bound

Take `A>0,B≥0,U_*>0,h≥U_*`, `ε_k≥0`, unperturbed `u_{k+1}^0=u_k^0-A-B/u_k^0` ending at `u_N^0=h`, perturbed `u_{k+1}=u_k-A-(B+ε_k)/u_k` staying `≥U_*` for `0≤k≤N-1`. As in earlier report Lemma 2.1 (which is valid for `B≥0`),
```
d_{k+1}=d_k(1+B/(u_k u_k^0))+ε_k/u_k,  d_k≥0,
d_N=Σ_{k<N}(ε_k/u_k) Π_{j=k+1}^{N-1}(1+B/(u_j u_j^0)).
```
For `B≥0`, `1+x≤e^x`, so the product is at most `exp(Σ_{j=k+1}^{N-1}B/(u_j u_j^0))`, and the total coefficient sum is bounded by `Σ_{k<N}B/(u_k u_k^0)`. Put `h` as terminal value and `m=N-1-k≥0`. Then `u_k^0≥h+A(m+1)` and `u_k≥U_*+Am` (forward decrement `≥A`), so
```
Σ_{k<N} B/(u_k u_k^0) ≤ B/[U_*(h+A)] + Σ_{m=1}^{∞} B/[(U_*+Am)(h+A(m+1))].
```
Scale `u=U_*/A`, `c=(A+h-U_*)/A≥1`; then `(U_*+Am)(h+A(m+1))=A²(m+u)(m+u+c)`, so the series is
`(B/A²) Σ_{m≥1} 1/[(m+u)(m+u+c)]`.

### 3.2 Certified finite-term + integral bounds

`f(x)=1/[(x+u)(x+u+c)]` is positive and decreasing on `[1,∞)`. For every integer `J≥1`,
```
Σ_{m=J}^{∞} f(m) ≤ f(J) + ∫_J^{∞} f(x)dx
                  = 1/[(J+u)(J+u+c)] + (1/c) log((J+u+c)/(J+u)).
```
Thus `log P_J` defined in the Integrator card is an upper bound for the product exponent; letting `J→∞` gives the exact series (the bound converges monotonically down to it). Since `f(m)≥0`, the product bound gives `d_N≤P_J M` and, with `h≥U_*+P_J M`, the same first-exit contradiction as earlier report Theorem 4.2 proves `u_N≥U_*` for all `N` and `h-P_J M≤u_N≤h`.

### 3.3 Strict comparison with earlier report `P`

Write `u=U_*/A≥1` if `U_*≥A`. With `J=1`, the tail bracket `T` above is
`T=1/[(1+u)(1+u+c)] + (1/c)log(1+c/(1+u)) ≤ 1/(1+u)²+1/(1+u) ≤ 3/4` (using `c≥1` and `log(1+x)≤x`). The first term `B/[U_*(h+A)]` is strictly smaller than `B/(U_*h)` when `B>0`. Hence `log P_1<log P` strictly for all `B>0,U_*≥A,h≥U_*`. In the physical normal-form regime `U_*` is typically far larger than `A` and `h≫U_*`, so the improvement is much larger than this worst-case 25% bound.

### 3.4 Numerical and rational-certified values

At earlier report's own tests (`A=A_L(L),B=B_L(L),U_*=5,h=50`):

| `L` | old `P` | new `P_1` | new `P_{64}` |
|---|---|---|---|
| 3 | 1.468013597 | 1.008245511 | 1.008143153 |
| 13 | 1.179302013 | 1.008483624 | 1.008257291 |

Display values are `NUMERICAL`; at rational test `A=2/5,B=1/16,U=5,h=50`, `checks.py` S2 certifies with exact rational `atanh`-series logarithm brackets `L_1∈[0.0081902566,0.0081902566]`, `L_64∈[0.0080912899,0.0080912899]`, both strictly below old `log P=0.390875`. The `J=64` upper bound uses exact `f(65)+∫_{65}∞f`; earlier exploratory integral-only tails were corrected upward.

**Erratum/counterexample for `B<0` (Theorem 3).** For `B<0` the factor `1+B/(u_k u_k^0)` can turn negative after `d_k` has become positive, or the unperturbed orbit can start increasing after crossing small `u`, so `d_k≥0` and the denominator bounds fail. Exact rational witness:
```
A=1, B=-1/2, u_0^0=u_0=2, ε_k=1/10.
u^0: 2, 5/4, 13/20, 109/260, 17341/28340
u:   2, 6/5, 8/15, 17/60, 709/1020
d:   0, 1/20, 7/60, 53/390, -60131/722670 < 0.
```
With `N=4`, `h=u_4^0=17341/28340`, `U_*=1/1000`, `M=2749/4080`, and `P=exp(-X)` with `X=28357341/34682>0`, the elementary bound `e^{-X}≤1/(1+X)` gives `P≤34682/28392023`, so `U_*+PM<0.001+0.00083<h`; nevertheless `u_4=709/1020>h`. Thus earlier report Lemma 2.1 and the window `u_N≤h` of Theorem 4.2 are false without `B≥0` (under the displayed recursion-only reading); adding `B≥0` repairs both. If the inequality `u_k^0≥h+A(N-k)` is taken as a separate assumption, it is incompatible with `B<0`, so the theorem is vacuous there rather than contradicted.

---

## 4. Minor display erratum

earlier report §7 item 5 comments on the finite prefix `k≤2` of saturated offsets `{2,1,1/2}`: its minimax radius over `B` is `3/4` (midpoint `5/4`), not `1/2`; `1/2` is the radius for the two-point prefix `k≤1` (`{2,1}`). The infinite-prefix value `1` including the limit `0` remains correct.

---

## 5. Checks, reproducibility, scope

Run in the slot directory:
```
python3 checks.py > checks.log          # SUMMARY PASS=20 FAIL=0
python3 seed_rerun.py > seed_rerun.log  # six report seed suites: 430 PASS / 0 FAIL
```
`checks.log` covers: rational `ln(4/3)` brackets and `c_0^M` gains; exact recomputation of the earlier report orbit and both constants; exact equality witnesses for `25/16` and `c_0`; exact one-step bound checks; rational-certified `P_J` bounds and `P_new<P_old`; exact rational `B<0` counterexample; finite-prefix minimax; and a `B>0` sanity window. `seed_rerun.log` records `earlier report 126/0`, `earlier report 47/0`, `earlier report 124/0`, `earlier report 49/0`, `earlier report 40/0`, `earlier report 44/0` (`430 PASS / 0 FAIL`).

**Scope limits.** All constants/proofs are exact abstract difference-equation or scalar-model statements. No actual 4D SU(2) Wilson `(SI+)`, moving coboundary, scalar sequence `b_k=c_{2,k}(R_*^G)`, `B_eff≤B_L`/`=B_L`, transient centering, literal L10/`(E1)`, UV/mass-gap input, or Clay claim is proved or refuted. The `B<0` counterexample is a model-class counterexample to a printed scalar lemma, not a Wilson counterexample. No external literature input was needed; internal credits are the report C17 seed corpus and the earlier working reports C12 ledgers.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
