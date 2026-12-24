# earlier report - Sharp wrapping envelope, cumulant/activity norm conversion, and exact uniform-step control (C10-L3)

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | C10-L3 - Cumulant/norm specification, wrapping lemma sharp constants (17 vs 32), and uniform step control. |
| **Opening exploited** | earlier report/121/131/135 wrapping lemma and `17` vs `32` constants; earlier report/earlier report `w_c=e^{K_c}−1` cumulant-vs-activity ambiguity in `(CF)_SN`; earlier report/earlier report `(CB1)` telescope `Σ_r(2ε_{r,1}+ε_{r,2})≤ε_*` and per-step budgets. |
| **Claims (labels)** | (1) **PROVED** pointwise-sharp wrapping envelope `|16ε_{n0}−ε_{2n0}|≤16C n0^4 u(1+u)` (`u=e^{−ca n0}`), sharp at every `u∈(0,1)` in the sequence class, exact `17` criterion `u≤1/16`, `32` sharp only as `sup_{u<1}` (not attained), exact `n0^crit` equation and certified table; **COUNTEREXAMPLE** to universal `17` for `u>1/16` and to any constant `<32` as a uniform constant. (2) **PROVED** two-sided cumulant/activity norm conversion `‖w‖_a≤e^{‖K‖_a}−1` and `‖K‖_a≤‖w‖_a/(1−‖w‖_a e^{−a})`; **COUNTEREXAMPLE** (exact rational single-polymer witnesses `K=1/11`, `w=−1/11`) to preserving `θ_W≤a/4` under either reading. (3) **PROVED** sharp uniform-step theorems: `sup e_r≤η` gives exact worst case `Kη`; geometric `e_{r+1}≤ρe_r` gives `η/(1−ρ)` and all-`K` threshold `η≤ε_*(1−ρ)`; affine contraction gives exact `ρ^K|ψ0|+δ(1−ρ^K)/(1−ρ)` with threshold `|ψ0|≤ε_*`, `δ≤(1−ρ)ε_*`; **COUNTEREXAMPLE** in product class to norm-only uniform residual control (linear unbounded accumulation). |
| **Scope** | Exact algebra / rational-interval arithmetic in the stated sequence, single-polymer, and product classes; **no actual 4D SU(2) Wilson theorem**. Actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap remain **OPEN**. |
| **Constants** | `u=e^{−ca n0}`; `16(1+u)` sharp finite-`t` factor; `17` iff `u≤1/16`; `32=sup_{u∈(0,1)}16(1+u)`; exact `n0^crit` solves `16C n^4 e^{−ca n}(1+e^{−ca n})≤2/137`; table `(C,c,a)=(1,1,1)`: exact `19`, 17-route `19`, 32-route `20`; `(1,1,1/4)`: `102` vs `103` vs `106`; `(1,1,1/5)`: `133` vs `134` vs `137`; `(10^{-4},1,1)`: `1` vs `3` vs `5`; `1/4097` per-step tolerances `1/233529` (`m=57`), `1/3322667` (`m=811`); `1/4096`: `1/233472`, `1/3321856`. |
| **Files** | `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=85 FAIL=0`, pure stdlib, reads no files, deterministic). |
| **Public one-line summary** | Exact sharp wrapping constant `16(1+e^{-t})` with exact `n0^crit` thresholds, the cumulant-to-activity norm conversion with same-budget counterexamples, and sharp finite/geometric summation criteria for uniform RG-step errors. |
| **Ledger status change** | C10-L3 sub-targets resolved at theorem/counterexample level (wrapping sharp constants, cumulant/norm specification map, uniform step summability); no actual-Wilson input claimed; remaining actual-Wilson targets **OPEN**. |

---

## 0. Verdict at a glance

1. **Wrapping lemma: exact sharp envelope, not just 17 vs 32.** For any sequence with `|ε_n|≤C n^4 e^{−can}` and `u:=e^{−ca n0}∈(0,1)`,
   \[
   |16\varepsilon_{n0}-\varepsilon_{2n0}|\le 16C n_0^4 u+16C n_0^4 u^2=16C n_0^4 u(1+u)=16(1+u)\,C n_0^4 e^{-can_0}.
   \]
   The bound is attained at every `u∈(0,1)` by the sign-alternating sequence `ε_{n0}=+C n0^4 u`, `ε_{2n0}=−C(2n0)^4 u^2` (positive partition sequence `Z_n=e^{ε_n}`). Hence the sharp factor multiplying `C n0^4 e^{−can0}` is exactly `16(1+u)`. Corollaries: unqualified `17` is valid iff `16(1+u)≤17 ⇔ u≤1/16` (counterexample at `u=1/8`: factor `18>17`); `32` is the least *uniform* constant over all `u∈(0,1)` (`sup 16(1+u)=32` as `u↑1`), never attained at finite `t`; on any restricted range `n0≥n_min` the sharp constant is `16(1+e^{−ca n_min})<32`; and the exact threshold is the smallest `n` with `16C n^4 e^{−ca n}(1+e^{−ca n})≤2/137` rather than the 17- or 32-route. Certified table: at `(C,c,a)=(1,1,1)` exact `19` / 17-route `19` / 32-route `20`; at `(1,1,1/4)` `102` / `103` / `106`; at `(1,1,1/5)` `133` / `134` / `137`; at `(10^{-4},1,1)` `1` / `3` / `5`.
2. **Cumulant/norm specification: `K_c` and `w_c=e^{K_c}−1` are not interchangeable at the same `θ_W`.** With `‖z‖_a:=sup_x Σ_{c∋x}|z_c|e^{a|c|}`:
   \[
   \|K\|_a=\kappa<\infty\Longrightarrow \|e^K-1\|_a\le e^\kappa-1,
   \qquad
   \|w\|_a=\theta<\infty,\ \theta e^{-a}<1\Longrightarrow \|K\|_a\le \frac{\theta}{1-\theta e^{-a}},
   \]
   where `K_c=log(1+w_c)`. Both bounds are strict at positive arguments (`e^x−1>x`, `θ/(1−θe^{-a})>θ`). Exact rational single-polymer counterexamples at `a=1`, `|c|=1`: `K=1/11` has cumulant norm `e/11<1/4` but activity norm `e(e^{1/11}−1)>1/4`; `w=−1/11` has activity norm `e/11<1/4` but cumulant norm `e log(11/10)>1/4`. Therefore any `(CF)_SN` specification writing `w_c=e^{K_c}−1` (or "standard cluster activity") with the same budget `θ_W≤a/4` must state which norm is bounded; a cumulant bound `κ≤a/4` must be shrunk to `κ≤log(1+a/4)` to give activity norm `≤a/4`. This is independent of the earlier report product-rule budget (`θ0+θW+θ0θW`) and of the basis/weighted-norm issues (`earlier report/476`).
3. **Uniform step control: uniform one-step size is not summable; exact criteria are available.** For `e_r=2ε_{r,1}+ε_{r,2}≥0`, `S_K=Σ_{r=0}^{K-1}e_r`, budget `S_K≤ε_*`:
   - `e_r≤η` for all `r`: exact worst case `S_K≤Kη`, sharp (constant `e_r=η`); for a fixed horizon `m`, exact tolerance `η≤ε_*/m` (`m=57,811` values below); no positive `η` works uniformly over unbounded `K`.
   - geometric step control `e_{r+1}≤ρe_r` (`0≤ρ<1`, `e_0≤η`): `S_K≤η(1−ρ^K)/(1−ρ)<η/(1−ρ)`, sharp (`e_r=ηρ^r`); all-`K` budget iff `η≤ε_*(1−ρ)`.
   - affine contraction `|ψ_{r+1}−ψ_*|≤ρ|ψ_r−ψ_*|+δ`: exact `|ψ_K−ψ_*|≤ρ^K|ψ_0−ψ_*|+δ(1−ρ^K)/(1−ρ)`; all-`K` containment `≤ε_*` iff `|ψ_0|≤ε_*` and `δ≤ε_*(1−ρ)` (sharp).
   - **Counterexample (product class):** `K` independent sites with reference weights `(2/3,1/3)`, observable `f=±1`, and residual `W_r=λ f` (`λ=1/20000`) on site `r` have `‖W_r‖_∞=λ` uniformly, yet one-step free-energy drift `c(λ)=log((2/3)e^{-λ}+(1/3)e^{λ})` satisfies `1.66655×10^{-5}<|c|<1.66656×10^{-5}`: one and 14 steps fit `ε_*=1/4097`, 15 steps violate it, and `K|c|→∞`. Uniform residual norm alone cannot give a `K`-uniform telescope budget.
4. **Check suite:** `python3 the working archive report/checks.py` → **85 PASS / 0 FAIL** (`checks.log`), pure Python 3 stdlib, exact `Fraction` rational-interval arithmetic, no file reads, deterministic.

---

## 1. Sharp wrapping envelope (`PROVED` / `COUNTEREXAMPLE`)

### 1.1 Theorem

Let `ε_n` (`n≥1`) obey `|ε_n|≤C n^4 e^{−c a n}` with `C,a,c>0`, and put `u:=e^{−c a n0}` for an integer `n0≥1`.

> **Theorem 1 (pointwise-sharp wrapping envelope; `PROVED`).**
> \[
> |D|:=|16\varepsilon_{n0}-\varepsilon_{2n0}|
> \le 16C n_0^4 e^{-can_0}+C(2n_0)^4 e^{-2can_0}
> =16C n_0^4 u(1+u).
> \]
> The bound is attained for every `u∈(0,1)`, every `C>0`, and every `n0∈ℕ` by a sequence satisfying the hypothesis: set `ε_{n0}=+C n0^4 u`, `ε_{2n0}=−C(2n0)^4 u^2` (and e.g. `ε_n=+C n^4 e^{−can}` elsewhere). Then `D=16C n0^4 u(1+u)` exactly. In particular, for any fixed `K>0`, `|D|≤K C n0^4 e^{−can0}` holds for all admissible sequences iff `K≥16(1+u)`.

**Proof.** Triangle inequality gives `|16ε_{n0}−ε_{2n0}|≤16|ε_{n0}|+|ε_{2n0}|≤16C n0^4 u+C(2n0)^4 u^2=16C n0^4(u+u^2)`. The sign-alternating choice makes the two terms add with opposite signs in `D`, giving `16C n0^4u+C(2n0)^4u^2` exactly. Necessity of `K≥16(1+u)` follows by dividing this exact value by `C n0^4u`. ∎

The attaining `ε_n` are logarithms of the positive sequence `Z_n:=e^{ε_n}`; the statement is sharp in the full sequence class, and a fortiori a sharp algebraic constant for sequences satisfying only the pointwise KP wrapping bound. No realization by an actual 4D Wilson partition function is claimed.

### 1.2 Corollaries: exact 17 vs 32 bookkeeping

1. **Exact `17` criterion.** Writing `|D|≤17C n0^4 e^{−can0}` is valid (for all sequences at given `u`) iff `16(1+u)≤17 ⇔ u≤1/16 ⇔ ca n0≥log 16`. At `u=1/8`, the sharp factor is `18>17`; explicit sign-alternating witness violates `17C`. This confirms earlier report/109 and earlier report/121/131/135 that the unqualified `17` is false, and by Theorem 1 gives the exact boundary and exact finite-`u` constant.
2. **Sharp universal `32`.** `sup_{0<u<1} 16(1+u)=32`, not attained. Hence `32` is the least constant valid for all `n0≥1,a,c>0`; for every `K<32`, choosing `u∈(max(0,K/16−1),1)` gives an admissible witness with `16(1+u)>K`. For finite `u`, `16(1+u)<32` (strict), so the bound `32C` is never saturated at a finite step.
3. **Restricted range.** If the theorem is applied only for `n0≥n_min`, then `u≤u_max:=e^{−ca n_min}` and the sharp constant is `16(1+u_max)<32` (since `16(1+u)` is increasing in `u`). In particular, once `n0^crit` is known, the `32C` bound may be replaced by `16(1+e^{−ca n0^crit})C`.

### 1.3 Exact `n0^crit` and certified table

Define the exact sharp threshold
\[
n_0^{\mathrm{crit,exact}}(C,c,a):=1+\max\Bigl\{n\ge1:\ 16C n^4 e^{-can}\bigl(1+e^{-can}\bigr)>\frac{2}{137}\Bigr\}
\]
(empty max gives `1`). Since `h(t)=16C n^4 e^{−can}(1+e^{−can})` satisfies `d log h/dn = 4/n − ca(1+1/(e^{can}+1)) < 4/n−ca<0` for `n>4/(ca)`, `h` is strictly decreasing beyond `4/(ca)`; the search in `checks.py` certifies every integer comparison with rational `Fraction` enclosures of `e^{−can}` and stops once it is past `4/(ca)`. The `17`-route additionally requires `u≤1/16`; the `32`-route uses `32C n^4 e^{−can}≤2/137`.

| `(C,c,a)` | exact sharp `n0^crit` | 17-route | 32-route |
|---|---:|---:|---:|
| `(1,1,1)` | **19** | 19 | 20 |
| `(1,1,2)` | **8** | 8 | 9 |
| `(1,1,1/2)` | **45** | 45 | 47 |
| `(1,1,1/4)` | **102** | 103 | 106 |
| `(1,1,1/5)` | **133** | 134 | 137 |
| `(10^{-4},1,1)` | **1** | 3 | 5 |
| `(10^{-3},1,1)` | **9** | 9 | 10 |
| `(10^{-3},1,2)` | **1** | 2 | 1 |

The exact criterion matches the 17-route where `17` is valid and `u` is small, and strictly beats both routes in the last regimes (`102<103<106`, `133<134<137`, `1<3<5`). Certified boundary values at `(1,1,1)`: `h(18)>2/137` (lower bound `0.0255805...`) and `h(19)≤2/137` (upper bound `0.0116826...`), so exact `n0^crit=19`; `17C` also gives 19 at this point while `32C` gives 20. At `(10^{-4},1,1)` exact=1 while the 17-route cannot use 17 at `n=1,2` because `e^{−1}>1/16` and the 32-route needs `n=5`. All entries are certified by exact rational interval arithmetic in `checks.py` §A.

---

## 2. Cumulant/norm specification: two-sided conversion and same-budget counterexamples

### 2.1 Norm conventions

On finite connected supports `c` containing the origin (or with the usual `sup_x` translation convention), let `K_c∈ℝ` be the connected spin-network/Ursell cumulant and `w_c:=e^{K_c}−1` the standard cluster activity. Put
\[
\|z\|_a:=\sup_x\sum_{c\ni x}|z_c|\,e^{a|c|},\qquad a>0,
\]
with `|c|≥1` the number of plaquettes (so `e^{−a|c|}≤e^{−a}<1`). This is the scalar version of earlier report/earlier report's `(CF)_SN` norm; the fixed-basis/weighted-norm qualifications of earlier report/476 and the SU(2) `ℓ¹` divergence of the companion P1 thread are orthogonal and remain in force.

### 2.2 Theorem

> **Theorem 2 (cumulant ↔ activity norm conversion; `PROVED`).**
> 1. If `‖K‖_a=κ<∞`, then every `|K_c|≤κ e^{−a|c|}≤κ` and
>    \[
>    \|w\|_a=\|e^K-1\|_a\le e^\kappa-1.
>    \]
> 2. If `‖w‖_a=θ<∞` and `θ e^{−a}<1` (so each `|w_c|<1`), then `K_c=log(1+w_c)` is well-defined and
>    \[
>    \|K\|_a\le \frac{\theta}{1-\theta e^{-a}}.
>    \]

**Proof.** (1) For `t=|K_c|≤κ`, `(e^t−1)/t` is increasing, so `|e^{K_c}−1|≤|K_c|(e^κ−1)/κ`. Summing with `e^{a|c|}` gives `‖w‖_a≤(e^κ−1)/κ · ‖K‖_a=e^κ−1`. (2) For `|w_c|<1`, `|log(1+w_c)|≤|w_c|/(1−|w_c|)`. Since `|w_c|≤θ e^{−a|c|}≤θ e^{−a}`, we get `Σ_c |K_c|e^{a|c|}≤[1/(1−θ e^{−a})]Σ_c|w_c|e^{a|c|}≤θ/(1−θ e^{−a})`. ∎

Both estimates are strict at positive arguments: `e^κ−1>κ` for `κ>0` and `θ/(1−θe^{−a})>θ`. The second constant uses `|c|≥1`; without the per-polymer `e^{−a}` factor the simpler valid version is `θ/(1−θ)`.

### 2.3 Same-budget counterexamples (`COUNTEREXAMPLE`, exact rational witnesses)

The inherited specification offers `w_c=e^{K_c}−1` "or the standard cluster activity" under the single budget `θ_W≤a/4`. The two readings are not equivalent at the same constant:

1. **Cumulant-small does not imply activity-small (`K=1/11`).** Take `a=1`, one connected polymer `c={x}` of size `|c|=1`, and `K_c=1/11>0`. Then
   `‖K‖_a=(1/11)e≈0.2471<1/4`, but `‖w‖_a=e(e^{1/11}−1)≈0.2587>1/4`.
   Rational certificate: `e<11/4 ⇒ e/11<1/4`; and `e^{1/11}>1+1/11+1/(2·11²)` gives `e(e^{1/11}−1)>1/4`, certified by the interval bounds `e∈[2.71828...,2.71828...]` in `checks.py` §B.
2. **Activity-small does not imply cumulant-small (`w=−1/11`).** Take `a=1`, `c={x}`, `w_c=−1/11`. Then `‖w‖_a=e/11<1/4`, but `K_c=log(10/11)` and
   `‖K‖_a=e·log(11/10)>e(1/10−1/200)>(2.718)(19/200)=0.2582>1/4` (alternating series bound for `log(1+1/10)`, `e>2.718>50/19`). Thus a negative activity inside the `a/4` KP budget produces a cumulant norm above `a/4`.
3. **Repair.** State explicitly which norm `θ_W` bounds. To make the activity norm obey the `a/4` budget while `K` is bounded by `θ_K`, require `θ_K≤log(1+a/4)<a/4` (strict; at `a=1`, `log(5/4)≈0.22314<0.25`), or keep `θ_W` as the activity-norm budget and convert to cumulant norm via Theorem 2(2). For the reference×perturbation product rule, the separate earlier report budget `θ_0+θ_W+θ_0θ_W≤η≤a/4` still applies; the two corrections are independent.

---

## 3. Uniform step control: exact summation and contraction criteria

### 3.1 Setup

In the `(CB1)` telescope (earlier report/106/111, earlier report), reference actions `Ã_r` (`r=0,…,K−1`) satisfy
`ψ_fine−ψ_coarse=Σ_{r=0}^{K-1}Δψ_r`, with per-step comparison errors `|Δψ_r|≤e_r:=2ε_{r,1}+ε_{r,2}` and budget `S_K:=Σ_{r=0}^{K-1}e_r≤ε_*` (`ε_*=1/4097` for the `ψ≤1/4097` datum, or `ε_*=1/4096` if only `X≤1/8192⇒ψ<1/4096` is used; earlier report §1.4).

### 3.2 Theorem

> **Theorem 3 (sharp uniform-step summation/contraction criteria; `PROVED`).**
> 1. **(Uniform one-step bound.)** If `0≤e_r≤η` for `r=0,…,K−1`, then `S_K≤Kη`; the bound is attained by `e_r≡η`. For fixed horizon `K=m`, the budget `S_m≤ε_*` holds for all such sequences iff `η≤ε_*/m`. Over unbounded horizons (`K→∞`), no `η>0` suffices.
> 2. **(Geometric step control.)** If `e_{r+1}≤ρe_r` for all `r`, with `0≤ρ<1` and `e_0≤η`, then
>    `S_K≤η(1−ρ^K)/(1−ρ)<η/(1−ρ)`, sharp (`e_r=ηρ^r`). Thus `S_K≤ε_*` for every `K≥1` iff `η≤ε_*(1−ρ)`.
> 3. **(Affine contraction.)** If `|ψ_{r+1}−ψ_*|≤ρ|ψ_r−ψ_*|+δ` (`0≤ρ<1`, `δ≥0`), then
>    \[
>    |\psi_K-\psi_*|\le \rho^K|\psi_0-\psi_*|+\delta\,\frac{1-\rho^K}{1-\rho}.
>    \]
>    All-`K` containment in `[ψ_*−ε_*,ψ_*+ε_*]` holds iff `|ψ_0−ψ_*|≤ε_*` and `δ≤(1−ρ)ε_*`; both are sharp (equality in the geometric sum, approached as `K→∞` for `ψ_0=ψ_*` and `δ=(1−ρ)ε_*`). For finite `K` and `|ψ_0|>ε_*`, the exact admissible `δ` is `(1−ρ)(ε_*−ρ^K|ψ_0|)/(1−ρ^K)`, which is negative once `ρ^K|ψ_0|>ε_*`.

**Proof.** (1) Sum `K` inequalities. (2) Finite geometric sum; monotonicity gives the limit; `e_r=ηρ^r` attains every partial sum. (3) Induction on the contraction inequality; finite geometric sum; the limit `K→∞` gives necessity of `δ≤(1−ρ)ε_*` and `K=0` gives necessity of `|ψ_0|≤ε_*`. ∎

### 3.3 Certified per-step tolerances (matches earlier report/earlier report)

| `ε_*` | `m=57` | `m=811` |
|---|---|---|
| `1/4097` | `1/233529 ≈ 4.282123×10^{-6}` | `1/3322667 ≈ 3.009631×10^{-7}` |
| `1/4096` | `1/233472 ≈ 4.283169×10^{-6}` | `1/3321856 ≈ 3.010365×10^{-7}` |

These are exact `ε_*/m` values; `checks.py` §C verifies `m·(ε_*/m)=ε_*` and the geometric thresholds for `ρ=1/2,3/4,9/10`.

### 3.4 Counterexample: uniform residual norm is not summable (`COUNTEREXAMPLE`, product class)

Let each RG step add one independent site with reference probability `(p_+,p_-)=(2/3,1/3)` and bounded observable `f∈{±1}`, with residual `W_r=λ f` (`r=0,…,K−1`) acting on the `r`-th site. Then `‖W_r‖_∞=λ` uniformly in `r`, while the free-energy shift per step is exactly
\[
c(\lambda)=\log Z_\lambda,\qquad Z_\lambda=\tfrac23 e^{-\lambda}+\tfrac13 e^{\lambda}=1-\tfrac{\lambda}{3}+\tfrac{\lambda^2}{2}-\cdots<1
\]
for small `λ>0`; over `K` independent sites the total shift is exactly `K c(λ)`, so `|Σ_rΔψ_r|=K|c(λ)|` grows linearly. At `λ=1/20000`, rational `Fraction` interval bounds give
`1.66655×10^{-5}<|c(λ)|<1.66656×10^{-5}`; with `ε_*=1/4097≈2.4408×10^{-4}`, one step and 14 steps fit (`14|c|<ε_*`) but 15 steps violate (`15|c|>ε_*`), and every `K≥15` violates. This realizes the abstract worst case of Theorem 3(1) inside a positive normalized product model and shows that a uniform `‖W_r‖_∞` bound (or uniform `e_r≤η`) does not imply the `(CB1)` summed budget uniformly in `K`; one needs a finite horizon `K=m` with `η≤ε_*/m`, geometric decay `e_{r+1}≤ρe_r` with `η≤ε_*(1−ρ)`, or a directly proved summability/contraction bound. This sharpens the qualitative earlier report remark (gauge-invariant time-slice perturbation with `|Δψ|=8λcT^3+O(λ²T³)`) to exact certified thresholds. Actual-Wilson step control remains `OPEN`.

---

## 4. Ledger impact, scope, and consumer notes

- **C10-L3 sub-targets:**
  - *Wrapping lemma sharp constants (17 vs 32):* resolved to the pointwise-sharp `16(1+u)` envelope with exact `17` criterion and sharp `32` sup; exact `n0^crit` table supersedes the 17/32 routes (`PROVED`; `COUNTEREXAMPLE` to unqualified 17 and any uniform `<32`).
  - *Cumulant/norm specification:* exact two-sided `K↔w` conversion (`PROVED`) and same-budget counterexamples in both directions (`COUNTEREXAMPLE`); requires one explicit norm/budget convention in `(CF)_SN`.
  - *Uniform step control:* exact finite-horizon, geometric, and affine-contraction criteria (`PROVED`) and a product-class non-summability counterexample (`COUNTEREXAMPLE`).
- **Consumers:** earlier report (E3 testbeds for C10-L3) can rerun `checks.py` as an exact testbed; earlier report/B2 should use the exact `n0^crit` equation and the cumulant/activity budget repair in consumer cards; earlier report Deputy/lane board should record C10-L3 as advanced to theorem/counterexample level while actual-Wilson leaves stay `OPEN`.
- **Not changed / OPEN:** actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign, mass gap. No toy, sequence, product, or model-class statement above is an actual-Wilson estimate.

## 5. Reproduction and labels

- Files: `the working archive report/CLAIM.md`, `the working archive report/checks.py`, `the working archive report/checks.log`, `the working archive report/REPORT.md`.
- Run: `python3 the working archive report/checks.py > the working archive report/checks.log` → `SUMMARY: PASS=85 FAIL=0` (exit 0; pure Python 3 stdlib; exact `Fraction` rational interval arithmetic; no file reads; deterministic).
- Labels: **PROVED** - Theorem 1 and its sharpness/`17`/`32`/restricted-range corollaries, certified `n0^crit` table; Theorem 2 norm conversion; Theorem 3 summation/contraction criteria and exact per-step tolerances. **COUNTEREXAMPLE** - universal `17` for `u>1/16` and any uniform constant `<32` (sequence class); same-budget cumulant/activity preservation both directions (`K=1/11`, `w=−1/11`, single-polymer class); uniform residual norm without summability (product class, `λ=1/20000`). **OPEN** - actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, global lattice sign, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
