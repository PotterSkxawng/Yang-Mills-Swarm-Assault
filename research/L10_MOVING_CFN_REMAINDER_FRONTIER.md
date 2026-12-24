# Sharp intrinsic-remainder frontier for moving-CFN: accumulated-residual comparison, the `α>1` coarse threshold, and strict separation from pointwise `(E1)`

## Integrator card

- **Exact claims / labels.**
  1. **Theorem 1 - accumulated-residual Fatou comparison (`PROVED`, abstract normal-form class).** Let `A>0`, `B≥0`, and work on a tube `v_k≥U_*` with `U_*≥max(6A,4B/A,4)`. Consider `v_{k+1}=v_k−A−B/v_k+e_k` with `|e_k|≤A/4`, and let `E_N:=Σ_{k<N}e_k`, `M_e:=sup_N|E_N|`. Define `Ψ_B(v):=v/A−(B/A²)log v`, and tune `v_0` by `Ψ_B(v_0)=Ψ_B(h)+N` (`h≥U_*`). If the orbit stays in the tube for `0≤k≤N`, then
     `Ψ_B(v_N)−Ψ_B(h) = −E_N/A + R_N`,
     with the explicit bound
     `|R_N| ≤ Eps(A,B,M_e) := C_0·8π²/(27A²) + M_e/(4A)`, `C_0:=B²/A²+3B/2`.
     Consequently, if `|E_N|≤M_e` for all `N`, then
     `|v_N−h| ≤ W(A,B,M_e) := (4/3)(M_e + A·Eps(A,B,M_e))`,
     uniformly in `N`, with constants depending only on `(A,B,U_*,h,M_e)`. This is the two-sided normal-form window at coefficient `B` (`B=B_L` for T2; T1 containment follows by the standard comparison).
  2. **Theorem 2 - sharp intrinsic-remainder frontier (`PROVED` / `COUNTEREXAMPLE` in the stated model class).**
     - **(a) Summability suffices; any finite log power is harmless to coarse T1/T2.** Uniform `Σ_k|e_k|<∞` (or uniform bounded accumulated residual `E_N`) suffices. In particular every pointwise class `e_k=O(v_k^{-2}(1+\log v_k)^M)` is summable on a tube for **any finite `M`**; the route value `M=32` is not a threshold for T1/T2.
     - **(b) Sharp power boundary `α>1`.** For a constant-sign residual `e_k=c v_k^{-α}` (`c>0`) on the tuned tube at fixed `B`, the two-sided window holds for `α>1` with the explicit sum bound `Σ_{m≥0}(U_*+am)^{-α}≤U_*^{-α}+a^{-1}U_*^{1−α}/(α−1)` (`a=3A/4`), and **fails** for `0<α≤1`: any fixed window leads to the contradiction `E_N→∞` (like `(c/A)log N` for `α=1`, like `N^{1−α}` for `α<1`). At `α=1` the boundary is degenerate with an effective coefficient shift: `A+B/v−c/v=A+(B−c)/v`.
     - **(c) Strict coarse-vs-pointwise separation.** For every finite `M`, the coarse class strictly contains the pointwise `(NF1′)`/literal-`(E1)` class: `e_k=c v_k^{-3/2}` (`1<α<2`) and `e_k=c/[v_k(1+\log v_k)^2]` have uniformly summable residuals (Theorem 1 applies, window holds), yet `e_k/[v_k^{-2}(1+\log v_k)^M]→∞` for every finite `M`; raw pointwise `(E1)` fails at every fixed step. The pointwise power frontier is sharp at `α=2`, with log-exponent boundary `β≤M` at `α=2`.
  3. **Corollary/repair of the minimal local lemma (`PROVED` abstract).** For the coarse targets T1/T2, the pointwise order clause `(L1)` (`|r_k|≤C_r u_k^{-2}(1+\log u_k)^M`) is **not necessary** and is replaced by the accumulated/summable residual clause `(L1^sum)` (`sup_N|Σ_{k<N}r_k|<∞`, plus `|r_k|≤A/4`); the pointwise clause remains necessary/sharp only for the literal physical `(E1)` target T3. This corrects the reading of the seed minimality tables that the `M=32` order clause is necessary for the whole CFN chain.
- **Scope.** All unconditional results are exact abstract difference-equation / model-class theorems. **Actual 4D SU(2) Wilson `(SI+)`, bounded moving coboundary, `B_eff≤B_L`/`=B_L`, literal L10/`(E1)`, transient constancy, and the mass gap remain `OPEN`.** No actual-Wilson estimate or counterexample is claimed.
- **Constants.** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=c_*/c_G²=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π²)`; `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`. New constants: `U_*≥max(6A,4B/A,4)`, `C_0=B²/A²+3B/2`, `Eps(A,B,M_e)=C_0·8π²/(27A²)+M_e/(4A)`, `W(A,B,M_e)=(4/3)(M_e+A·Eps)`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib: `fractions`, `decimal`; deterministic; reads no files); `checks.log` (**53 PASS / 0 FAIL**).
- **One-line public summary.** The moving-CFN normal-form window depends only on the accumulated intrinsic residual, not on its pointwise `O(v^{-2}\log^M v)` order: the sharp coarse threshold is power `α>1` (log drift at `α=1`), strictly weaker than the sharp pointwise `(E1)` threshold `α≥2`, with an explicit Fatou-coordinate proof and constants.
- **Opening exploited.** Seed `L_min`/`(NF1′)` remainder class `r_k=O(u_k^{-2}(1+\log u_k)^M)` (`M=32`), the seed necessity tables for the order clause, and the Fatou/barrier coordinate of the literal-L10 theorem chain; earlier relaxations treated coefficient forcing `ε_k`, not the intrinsic normal-form remainder.
- **Ledger item moved.** C12-L4 (sharp `O(u^{-1}\log^M u)` / remainder-order estimates) from `OPEN` to decided in the abstract/model-class scope: `PROVED` accumulated-residual theorem + sharp `α>1` coarse frontier + `COUNTEREXAMPLE` at `α≤1`; repairs C12-L5 `L_min` order clause (`L_min^sum`) and supports C12-L2 coarse two-sided window. Actual-Wilson inputs remain `OPEN`.

---

## 1. Setting and relation to the seed normal form

The literal-L10 chain reduces, in normal-form coordinates, to the scalar recursion
```
v_{k+1} = v_k − A − B/v_k + e_k,      v_k ≥ U_* > 0,                         (1.1)
```
where `A=A_L>0`, `B` is the moving-CFN coefficient (`B=B_L` for the two-sided window T2), and the accepted seed summaries separately use:
- **T1** forward containment (`B≤B_L`), **T2** two-sided normal-form window (`B=B_L`), **T3** literal raw pointwise `(E1)` in physical coupling (`A_L+B_L/u_k+O(u_k^{-2}(1+\log u_k)^M)` uniformly).
- In `(NF1′)` the one-step remainder `r_k` is assumed pointwise bounded by `C_r u_k^{-2}(1+\log u_k)^M` (`M=32` in the Smith route). Passing to the moving coordinate with bounded coboundary `a_k` gives (1.1) with residual
  ```
  e_k = −r_k + θ_k/u_{k+1} + (c_k+a_k−B)(1/u_{k+1}−1/u_k) + B(1/v_k−1/u_{k+1}),
  ```
  as in the seed moving-CFN algebra (bounded coboundary, `|θ_k|≤C_θ u_k^{-1}(1+\log u_k)^M`). The last three terms are automatically summable along a tube (`O(u_k^{-2}(1+\log u_k)^M)`), so the class of `e_k` is controlled by `r_k` plus a summable intrinsic term. The seed corpus studied forcing in the *coefficient* (`c_{2,k}=c_2+ε_k`) and the state-dependent moving primitive, but did not isolate the sharp admissibility of the intrinsic remainder `e_k`/`r_k` for T1/T2 versus T3.

All statements below concern (1.1) in the abstract/model class. No 4D Wilson input is supplied.

## 2. Theorem 1 - accumulated-residual Fatou comparison

**Assumptions.** `A>0`, `B≥0`, `U_*≥max(6A,4B/A,4)`, `h≥U_*`, `|e_k|≤A/4` for `0≤k<N`. Suppose the tuned orbit defined by
```
Ψ_B(v_0) = Ψ_B(h) + N,      Ψ_B(v) := v/A − (B/A²) log v,                    (2.1)
```
satisfies `v_k≥U_*` for all `0≤k≤N`. Put `E_N:=Σ_{k<N}e_k`, `M_e:=sup_{N}|E_N|` when finite.

**(i) Existence and monotonicity.** `Ψ_B'(v)=1/A−B/(A²v)≥1/A−B/(A²U_*)≥3/(4A)>0` for `v≥U_*` (using `U_*≥4B/A`). Hence `Ψ_B` is strictly increasing on `[U_*,∞)` and the tuned `v_0>h` exists uniquely.

**(ii) Step-size bracket.** With `d_k:=v_k−v_{k+1}=A+B/v_k−e_k`, `0≤B/v_k≤B/U_*≤A/4`, `|e_k|≤A/4`, one has
```
3A/4 ≤ d_k ≤ 3A/2,        d_k/v_k ≤ (3A/2)/U_* ≤ 1/4.                       (2.2)
```
In particular, along the tube `v_{N−m} ≥ U_*+(3A/4)m` for `0≤m≤N`.

**(iii) One-step residual expansion.** Since `d_k=v_k−v_{k+1}`,
```
Ψ_B(v_k)−Ψ_B(v_{k+1}) − 1 + e_k/A
 = d_k/A + (B/A²) log(1−d_k/v_k) − 1 + e_k/A
 = B/(A v_k) − (B/A²) Σ_{n≥1} d_k^n/(n v_k^n).
```
Using `d_k/v_k = A/v_k + B/v_k² − e_k/v_k`, the `n=1` term cancels `B/(A v_k)` up to `−B²/(A²v_k²)+B e_k/(A²v_k)`. For `n≥2`, using `d_k≤3A/2` and `d_k/v_k≤1/4`,
```
(B/A²) Σ_{n≥2} d_k^n/(n v_k^n)
 ≤ (B/A²)·(d_k²/(2v_k²))·(1/(1−d_k/v_k))
 ≤ (B/A²)·((9A²/4)/(2v_k²))·(4/3) = 3B/(2v_k²).
```
Hence, with `C_0:=B²/A²+3B/2`,
```
|Ψ_B(v_k)−Ψ_B(v_{k+1}) − 1 + e_k/A|
 ≤ C_0/v_k² + B|e_k|/(A² v_k).                                              (2.3)
```
(Exact rational series verification: `checks.py` S1; the constant term vanishes identically and the `x^1` coefficient is `B e/A²`.)

**(iv) Summation.** Telescoping (2.3) over `k=0..N−1` and using (2.2),
```
Ψ_B(v_N)−Ψ_B(v_0)+N = −E_N/A + R_N,
|R_N| ≤ C_0 Σ_{k<N} 1/v_k² + (B/(A²U_*)) Σ_{k<N}|e_k|.
```
Since `v_{N−m}≥U_*+(3A/4)m`,
```
Σ_{k<N} 1/v_k² ≤ Σ_{m≥1} (3A m/4)^{-2} = (16/(9A²))·(π²/6) = 8π²/(27A²),
```
and `B/(A U_*)≤1/4` gives `(B/(A²U_*))Σ|e_k| ≤ M_e/(4A)`. Together with `Ψ_B(v_0)=Ψ_B(h)+N`:
```
Ψ_B(v_N)−Ψ_B(h) = −E_N/A + R_N,
|R_N| ≤ Eps(A,B,M_e) := C_0·8π²/(27A²) + M_e/(4A).                          (2.4)
```
**(v) Window.** For `w≥U_*`, `Ψ_B'(w)∈[3/(4A),1/A]`. If `|E_N|≤M_e`, then `|Ψ_B(v_N)−Ψ_B(h)|≤M_e/A+Eps`; by the mean-value lower bound,
```
|v_N−h| ≤ (4A/3)(M_e/A+Eps) = (4/3)(M_e+A·Eps) =: W(A,B,M_e).               (2.5)
```
This is uniform in `N` whenever `|E_N|≤M_e`. ∎

**Remark 2.1 (no finite-M cutoff for coarse T1/T2).** If `|e_k|≤C_r v_k^{-2}(1+\log v_k)^M`, then with `a=3A/4` and `v_{N−m}≥U_*+am`, the sum `Σ|e_k|` is bounded by `C_r[U_*^{-2}(1+\log U_*)^M+a^{-1}∫_{u_0}^\infty e^{-u}(1+u)^M du]`, finite for every finite `M` (verified for `M=4,12,32` in `checks.py` S6). Thus `M=32` is not a threshold for T1/T2; the quantitative threshold there is summability/bounded accumulated residual.

**Remark 2.2 (relation to raw `(E1)`).** Raw pointwise `(E1)`/`(NF1′)` requires the pointwise bound `e_k=O(v_k^{-2}(1+\log v_k)^M)` for a fixed finite `M` (at fixed step `k` along shooting `v_k→∞`). Theorem 1 makes no such pointwise requirement; it uses only the summed `E_N`.

**Remark 2.3 (forward containment for `B≤B_L`).** For `B≤B_L`, tune with `Ψ_{B_L}(v_0)=Ψ_{B_L}(h)+N` and put `F(v):=Ψ_{B_L}(v)−Ψ_B(v)=((B−B_L)/A²)\log v`. On `[U_*,∞)` (enlarging `U_*≥4B_L/A` if needed) `Ψ_{B_L}` is increasing, so `v_0>h`; `F(h)−F(v_0)=((B_L−B)/A²)\log(v_0/h)≥0`. Telescoping the residual identity along the orbit and using `Ψ_B(v_0)=Ψ_B(h)+F(h)+N−F(v_0)` gives `Ψ_B(v_N)−Ψ_B(h)=F(h)−F(v_0)−E_N/A+R_N ≥ −M_e/A−Eps`. Since `Ψ_B'(w)∈[3/(4A),1/A]` on the tube, this yields `v_N≥h−W(A,B,M_e)`. This is forward containment T1 with the same explicit residual constant; no upper bound on `v_N` is asserted when `B<B_L`. The usual first-exit bootstrap (`h−W≥U_*`) makes the bound uniform in `N`.

## 3. Theorem 2 - sharpness and strict separation

### 3.1 Constant-sign power residual: `α>1` iff the window survives

Take `e_k=c v_k^{-α}`, `c>0`, `0<α≤2`, and `c` small enough that `c v_k^{-α}≤A/4` on the tube (e.g. `c≤(A/4)U_*^α`). At `B=B_L`, tune by (2.1).

**(a) `α>1`: window holds.** By (2.2), `v_k≥U_*+(3A/4)(N−k)`, so with `a=3A/4`
```
|E_N| ≤ c Σ_{m≥0}(U_*+a m)^{-α} ≤ c[U_*^{-α}+(1/a)U_*^{1−α}/(α−1)] =: M_e(α)<∞.
```
Theorem 1 gives `|v_N−h|≤W(A,B,M_e(α))` uniformly in `N`. (If the tube were exited, the standard barrier continuation with `h≥U_*+W` excludes the first exit; equivalently the window bound with `h−W≥U_*` closes the bootstrap.)

**(b) `0<α≤1`: every fixed two-sided window fails.** Suppose for contradiction that the tube holds for all `N` and there are fixed `C>0` with `|v_N−h|≤C` for all `N`. Then `v_N≤h+C`, and (2.2) gives `d_j≤3A/2`, hence
```
v_k = v_N + Σ_{j=k}^{N−1} d_j ≤ h+C+(3A/2)(N−k) ≤ C_2(1+N−k),
```
for a fixed `C_2`. Therefore
```
E_N = c Σ_{k=0}^{N−1} v_k^{-α}
   ≥ c C_2^{-α} Σ_{m=1}^{N}(1+m)^{-α}
   ≥ c C_2^{-α} · ( log(N+1)                    (α=1),
                   ((N+1)^{1−α}−1)/(1−α)       (0<α<1) )
   → +∞.                                                                     (3.1)
```
On the other hand (2.4) and `|v_N−h|≤C` give `|E_N|≤A(C/A+Eps)`, a fixed constant, contradicting (3.1). Hence no fixed window holds: the tuned orbit either exits the tube or its terminal deviation is unbounded. At `α=1`, the exact identity `A+B/v−c/v = A+(B−c)/v` shows the boundary is degenerate with the coefficient shift `B→B−c` (checks S4); the log divergence is the same two-loop log drift as in the seed forcing calibration.

### 3.2 Coarse vs pointwise: two explicit separations

For every finite `M`:

1. **Power separation `e_k=c v_k^{-3/2}`.** Since `α=3/2>1`, §3.1(a) gives a uniform window and bounded `E_N`; yet
   `e_k/[v_k^{-2}(1+\log v_k)^M] = c v_k^{1/2}(1+\log v_k)^{-M}→∞`.
   At `v=10^{100}`, `M=32`, the ratio is `10^{50}` for `c=0.1` (checks S3). Hence `(NF1′)` and literal raw `(E1)` fail at every fixed step for every `M`, although the coarse T2 window holds.

2. **Log separation `e_k=c/[v_k(1+\log v_k)^2]`.** For `x≥U_*≥4`, `f(x)=1/[x(1+\log x)^2]` is decreasing and `∫_{U_*}∞ f(x)dx=1/(1+\log U_*)`; with `a=3A/4`,
   ```
   Σ_{m≥0} f(U_*+a m) ≤ f(U_*) + (1/a)/(1+\log U_*) < ∞,
   ```
   so `E_N` is uniformly bounded and Theorem 1 gives the T2 window. Yet
   `e_k/[v_k^{-2}(1+\log v_k)^M]=c v_k(1+\log v_k)^{M−2}→∞` for every finite `M` (at `v_k=10^4`, `M=4`, the ratio is `>10^4`; at `v_k=10^{100}`, `M=32`, its base-10 logarithm is `169.9`; checks S3/S7). Again the coarse window holds while pointwise `(E1)` fails.

Conversely, `e_k=c v_k^{-2}(1+\log v_k)^M` is summable for every finite `M` (Remark 2.1) and lies in the pointwise class at exponent `α=2`; so `α=2` (with log exponent `β≤M` at `α=2`) is the sharp pointwise boundary. Thus there is a one-power gap between the coarse threshold (`α>1`) and the pointwise threshold (`α≥2`); no single order clause is sharp for both.

### 3.3 Model-class scope

The counterexamples are scalar recursions (1.1) with `e_k` as displayed and `A>0`, `B≥0`. They are model-class statements, not 4D Wilson counterexamples. They show that no argument proving T1/T2 from the coarse barrier may simultaneously be cited as proving literal pointwise `(E1)`, and that replacing the `M=32` remainder clause by a summability clause is a genuine strict weakening for the coarse targets.

Numerical confirmation (`checks.py` S3, 80-digit `Decimal`): tuned orbits at `A=0.5,B=0.2,h=50,U_*=6` show `E_N` growing for `α=1/2` (`0.0269→0.0634→0.2064` at `N=20,50,200`) and `α=1` (`0.00363→0.00807→0.02185`, log increment `0.01379` vs predicted `(c/A)log(v_0 ratio)=0.01386`), while `α=3/2`, `α=2` and the log example stabilize with `|v_N−h|` well inside the explicit window `W` and `|R_N|≤Eps`.

## 4. Repair of `L_min`: the `L_min^sum` clause

The seed `L_min`/`L_min++`/`L_min^red` statements pair a pointwise one-step remainder bound `(L1)` `|r_k|≤C_r u_k^{-2}(1+\log u_k)^M` with the coarse barrier/T1/T2 conclusions and list the order clause as necessary (witness: replacing the order by Smith's `u^{-1}(1+\frac12\log u)^{20}` - non-summable - fails). That witness proves failure of the specific non-summable bound, not necessity of `u^{-2}\log^M` order for T1/T2. The sharp statement is:

> **`L_min^sum` (coarse-target repair; `PROVED` abstract / `PROVED-CONDITIONAL` on named readings).** Keep `(L0s)`/`(L0m)`, `(L2)` fixed-norm contraction, `(L3)` scalar bounded primitive/B, and `(T)` for T3 unchanged. For **T1/T2 only**, replace the pointwise `(L1)` remainder clause by:
> **(L1^sum)** `β^B_{k+1}=b_k+c_k(δ_k)/u_k+r_k` with `sup_k|c_k|≤C_c`, `|r_k|≤A/4`, and `sup_N|Σ_{k<N}r_k|<∞` (sufficient uniform version: `Σ_k|r_k|<∞` uniformly over admitted histories); with a bounded moving coboundary `a_k` satisfying `|θ_k|≤C_θ u_k^{-1}(1+\log u_k)^M`, the induced normal-form residual `e_k` has uniformly bounded accumulated sums `|E_N|≤M_e` and Theorem 1 gives the two-sided window at `B=B_L` (and T1 containment at `B≤B_L` by the standard comparison).
> For **T3 (literal raw `(E1)`)**, retain the pointwise `(L1)` order `|r_k|≤C_r u_k^{-2}(1+\log u_k)^M`; by §3.2 it is not implied by `(L1^sum)`.

*Justification of the induced residual.* With `e_k` displayed in §1, the `θ_k/u_{k+1}` term has absolute sum `≤C_θ Σ u_k^{-2}(1+\log u_k)^M·const`, the difference terms are `O(Σ u_k^{-2})`, and `r_k` has bounded accumulated sum by `(L1^sum)`; hence `E_N` is uniformly bounded. `|e_k|≤A/4` holds for large `U_*` (or by absorbing a larger constant into the threshold). The rest is Theorem 1.

**Consequences for the ledger.** C12-L4's remainder-order estimate is resolved in the abstract/model class with the target-indexed sharp frontier: coarse `Σ|r_k|<∞` / power `α>1`, pointwise `O(u_k^{-2}(1+\log u_k)^M)` / power `α≥2`; C12-L5's order clause is repaired accordingly (`L_min^sum`); C12-L2's coarse window receives the exact accumulated-residual constant `W(A,B,M_e)`. The actual-Wilson inputs (`(SI+)`, bounded moving coboundary, `B_eff≤B_L`/`=B_L`, literal L10/`(E1)`, named readings, transient centering, existence/mass gap) remain `OPEN`; no claim here changes an actual 4D SU(2) Wilson target.

## 5. Reproducible checks

`python3 checks.py` (pure Python 3 stdlib; deterministic; reads no external files; 80-digit `Decimal` with Machin π) prints sectioned PASS/FAIL and `SUMMARY PASS=53 FAIL=0` in `checks.log`.

- **S0 constants:** π to 50 digits; `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `B_L/A_L=17/(11π²)`, `A_L(3)`, `B_L(3)`, `B_L(13)`; exact `γ_2=51/121`.
- **S1 Fatou residual algebra:** exact `Fraction` series in `x=1/v` to degree 8: constant term 0, `x^1` coefficient `Be/A²`, `x^2` coefficient `−(B/A²)(B+(A−e)²/2)`; decimal per-step residual below `C_0/v²+B|e|/(A²v)` on four signed sample tuples; decrement bracket `3A/4≤d≤3A/2`.
- **S2 sum bounds:** identity `(16/(9A²))(π²/6)=8π²/(27A²)`; numeric `Σ1/v²` below it; power-sum bounds for `α=3/2,2,3`; log-separation summable bound.
- **S3 tuned orbits (`Decimal`):** α=1/2 and α=1 accumulated residual growth (with log-increment match); α=3/2, α=2, log example bounded with explicit `W` and `|R_N|≤Eps`; pointwise ratio blow-ups at `10^{100}` and `10^4`.
- **S4 boundary degeneracy:** exact `Fraction` identity `A+B/v−c/v=A+(B−c)/v` (α=1 shift).
- **S5 constants:** `C_0=0.46`, `Eps=5.480762`, `W=3.920508` at `A=0.5,B=0.2,U_*=6,M_e=0.2`; threshold hypothesis `U_*≥max(6A,4B/A,4)`.
- **S6 finite-M log remainder:** explicit integral-bound convergence checks for `M=4,12,32`, decreasing summands.
- **S7/S8 ratio growth at `10^{100}`, `M=32` and strict gap `1<α=3/2<2`.**

All exact identities are rational; floating `Decimal` orbit values are finite precision sanity displays, not gauge evidence. No external sources were used beyond the inherited internal seed corpus and the standard Fatou-coordinate template; no unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
