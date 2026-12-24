# earlier report - Complete affine-quadratic harmonic classification with unit-circle Jordan blocks: exact `B_eff` existence criterion, nonvanishing character lemma, and certified checks

**Slot:** earlier report (Exploitation Reserve, C16/C17 target `O4c/c2/L10/B_eff`) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED` = complete elementary proof or exact algebra/arithmetic here in the stated finite-dimensional model class; `PROVED-CONDITIONAL` = from explicitly named inherited inputs; `NUMERICAL` = display only; `COUNTEREXAMPLE` = explicit model-class construction, never a counterexample to actual 4D SU(2) Wilson; `ERRATUM`/`REFINEMENT`; `OPEN` = actual 4D SU(2) Wilson targets.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Nothing below closes or refutes actual Wilson `(O4c)/(LOC2*)`, complex-`B` print-only, `c_2^∞=B_L`, history independence, `B_eff≤B_L`/`=B_L`, `(SI+)`, literal L10, `E`, or the mass gap. No breakthrough claim is made.

2. **New theorem (`PROVED`, finite-dimensional affine-quadratic tail class, no semisimplicity assumption).** Let `M∈R^{d×d}`, `R∈R^d`, `V_{j+1}=MV_j+R`, `c_2(V)=c_0+L·V+V^TQV` (`Q=Q^T`), with `ρ(M)≤1` and `R∈ran(I−M)` so a fixed point `V_*` exists; put `Δ=V_0−V_*` and `f_Δ(j):=c_2(V_*+M^jΔ)`. With terminal harmonic weights `H_N:=Σ_{j=0}^{N−1}1/(h+A(N−j))` (`h,A>0`), the normalised harmonic-log coefficient
   ```
   B_eff(Δ) := lim_{N→∞} H_N^{-1} Σ_{j=0}^{N−1} c_2(V_*+M^jΔ)/(h+A(N−j))
   ```
   exists and is finite **iff the scalar orbit observable `f_Δ(j)` is bounded in `j`**. Equivalently, in the unit-circle Jordan decomposition of `M`, every positive-degree polynomial×character coefficient of `f_Δ` vanishes. When it exists, `B_eff(Δ)` is independent of `h,A` and equals the Cesàro mean `lim_{N→∞} N^{-1}Σ_{j<N}f_Δ(j)`, with the closed Jordan-decomposition formula (2.4) below. This is a strict extension of earlier report Theorem 1 (which required `M` diagonalizable) to all unit-circle Jordan blocks and to secular-term cancellation.

3. **New analytic lemma (`PROVED`).** For `c>0` and `z` on the unit circle with `z≠1`,
   ```
   C_0(z) := Σ_{m≥1} z^m/(m+c) ≠ 0.
   ```
   Proof: `C_0(z)=∫_0^1 t^{c−1} zt/(1−zt) dt`; for `z=e^{iθ}`, `sinθ≠0`, the imaginary part is `sinθ∫_0^1 t^c/|1−zt|^2 dt≠0`; for `z=−1` it is a nonzero alternating series. This nonzero constant is exactly what forces any nonconstant Jordan polynomial term at a nontrivial unit character to make the normalised harmonic average diverge.

4. **Sharp classification consequences (`PROVED`/`COUNTEREXAMPLE` in the finite-dimensional class).**
   - Generic Jordan block at `λ=1` of size `r` (`M=λ(I+N)`, `N^r=0`): `f_Δ` is a polynomial in `j` of degree `≤2(r−1)`; if any positive-degree coefficient is nonzero, the normalised harmonic average diverges like `N^d` (`d≥1` the top nonzero degree). Exact coupon: `M=[[1,1],[0,1]]`, `Δ=(0,1)`, `f_j=½j²+…`; `H_100/logweight=3505.3…` (`NUMERICAL`, exact rational sum).
   - **Secular cancellation**: boundedness of `f_Δ`, not boundedness of the orbit `M^jΔ`, is the exact criterion. Exact example: `M=[[1,1],[0,1]]`, `Δ=(0,1)`, `c_0=3/7`, `L=(−2,0)`, `Q=[[0,1],[1,0]]` gives `M^jΔ=(j,1)` unbounded yet `f_j≡3/7` for every `j` (checked `j=0..30`), so `B_eff=3/7`.
   - Jordan block at `λ≠1`: e.g. `M=[[−1,−1],[0,−1]]`, `M^jΔ=(−1)^j(j,1)`, `L=(1,0)`, `Q=0` gives `f_j=(−1)^j j`; the unnormalised harmonic sum grows like `N` times a nonzero oscillating constant, so the normalised `B_eff` diverges like `N/log N` (no finite limit), while `L=(0,1)` gives `f_j=(−1)^j`, bounded with `B_eff=0`.
   - Size-3 `λ=1` block checked exactly: `M^j e_3=(C(j,2),j,1)`; `f_Δ` is generally degree `≤4`.

5. **Inherited-audit refinements.** (i) earlier report Theorem 1 is confirmed and recovered as the semisimple special case; its `Q_{avg,u}` is exactly the `λμ=1` degree-0 quadratic sum. (ii) earlier report's phrase "visible unit-circle Jordan blocks of size `r` with `λ≠1` give `N^{r−1}`" is correct for the *unnormalised* harmonic sum `W_N` (with a nonzero oscillating factor `μ^N C_0(μ)`), but the normalised log coefficient `B_eff=W_N/H_N` diverges like `N^{r−1}/log N`; it is not a finite coefficient. (iii) earlier report's non-normal orbit-average warning is confirmed: for the order-6 `M=[[0,−1],[1,1]]` and `Q=I`, `Δ=(1,0)`, the exact period-6 orbit mean is `4/3`, while the naive orthonormal trace value is `1`; use the orbit-average (2.4), not a trace formula.

6. **Exact certificate.** `checks.py` → `checks.log`: **143 PASS / 0 FAIL**. Sections S1-S5 verify the nonvanishing-lemma exact brackets (`z=−1,i`), Jordan power formulas (`λ=±1`, size 3), exact polynomial/cancellation identities, rational rotation/period-4 and non-normal order-6 orbit means, bounded character Abel bound, and numerical displays labelled `NUMERICAL`.

---

## 1. Setting and complete theorem

Let `M∈R^{d×d}`, `R∈R^d`, `V_{j+1}=M V_j+R`, and
```
c_2(V)=c_0+L·V+V^TQV,   Q=Q^T.
```
Assume `ρ(M)≤1` and `R∈ran(I−M)`; choose a fixed point `V_*=MV_*+R`. (Without a fixed point the affine orbit has a polynomial secular part; the orbit-boundedness criterion for `f(j):=c_2(V_j)` survives, while (2.4) acquires a secular term; we do not need that extension here.) Put `Δ=V_0−V_*`, `W_j:=M^jΔ`, and
```
f_Δ(j):=c_2(V_*+W_j)=B_*+L_*·W_j+W_j^TQW_j,   B_*:=c_2(V_*),  L_*:=L+2QV_*.
```
For `h,A>0`, define
```
H_N:=Σ_{j=0}^{N−1} 1/(h+A(N−j)) = (1/A)log N + O_h(1),
B_eff(Δ):=lim_{N→∞} H_N^{-1} Σ_{j=0}^{N−1} f_Δ(j)/(h+A(N−j))   (when the limit exists).
```

### Theorem 1 (complete affine-quadratic harmonic classification; `PROVED`)

Work over `C` and decompose `C^d=⊕_λ E_λ(M)` into generalised eigenspaces; let `P_λ` be the Riesz projections, `r_λ:=dim E_λ`, `Δ_λ:=P_λΔ`. For `|λ|=1` write `M|_{E_λ}=λ(I+N_λ)` with `N_λ^{r_λ}=0`; for `|λ|<1` the restriction is exponentially decaying.

**(a) Form of the observable.** `f_Δ(j)` equals an exponentially decaying term `g_j=O(e^{−cj})` plus a finite sum over `λ,μ∈σ(M)` with `|λ|=|μ|=1`:
```
f_Δ(j)=B_* + Σ_{|λ|=1}Σ_{s=0}^{r_λ−1} C(j,s) λ^j L_*·(N_λ^sΔ_λ)
       + Σ_{|λ|=|μ|=1} Σ_{s=0}^{r_λ−1}Σ_{t=0}^{r_μ−1} C(j,s)C(j,t)(λμ)^j (N_λ^sΔ_λ)^T Q (N_μ^tΔ_μ).   (2.1)
```
Equivalently `f_Δ(j)−g_j = Σ_{ν∈U} p_ν(j)ν^j`, where `U` is the finite set of products `λ` and `λμ` on the unit circle, and `p_ν` are polynomials of degree `≤max(r_λ−1, r_λ+r_μ−2)`.

**(b) Existence criterion.** The finite limit `B_eff(Δ)` exists **iff** `f_Δ(j)` is bounded in `j`, **iff** every polynomial `p_ν` is constant (all positive-degree coefficients vanish). If bounded, write
```
f_Δ(j)=a_1 + Σ_{ν∈U, ν≠1} a_ν ν^j + g_j        (a_1∈R, a_ν∈C, g_j=O(e^{−cj}));
```
then
```
B_eff(Δ)=a_1=lim_{N→∞} (1/N)Σ_{j=0}^{N−1} f_Δ(j),                                 (2.2)
```
independent of `h,A`. If `f_Δ` is unbounded, let `d≥1` be the maximal degree of a nonzero `p_ν`; if `p_1` has degree `d` the normalised harmonic average grows like `a_{1,d}N^d+o(N^d)`; otherwise it has magnitude `Θ(N^d/log N)` along a subsequence and no finite limit exists.

**(c) Closed formula when bounded.** Under boundedness,
```
B_eff(Δ)=c_2(V_*) + (2QV_*+L)·Δ_1 + Σ_{\substack{λ,μ∈σ(M), |λ|=|μ|=1\\ λμ=1}} Q(Δ_λ,Δ_μ),        (2.3)
```
where `Δ_1=P_1Δ` (the full generalised `λ=1` component; zero if `1∉σ(M)`). The sum is over ordered pairs `(λ,μ)`; it contains `Q(Δ_1,Δ_1)` once and pairs `λ,μ=λ^{−1}` for `λ≠1` in symmetric pairs, so it is real. `B_eff(Δ)` is independent of the decaying (`|λ|<1`) component of `Δ`.

**(d) History independence.** `B_eff(Δ)` is independent of `Δ` iff the RHS of (2.3) is constant in `Δ` **on the set of `Δ` for which `f_Δ` is bounded**. On the semisimple subspace this reduces to earlier report's three conditions `(2QV_*+L)|_{E_1}=0`, `Q|_{E_1}=0`, `Q_{avg,u}=0`; on generalised `λ=1` blocks one must additionally require orbit-boundedness/all positive-degree `p_ν` coefficients zero (e.g. the cancellation directions of §3).

---

## 2. Proofs

### 2.1 Lemma 1 (character constant nonzero; `PROVED`)

Let `c>0`, `z∈C`, `|z|=1`, `z≠1`. Then
```
C_0(z):=Σ_{m≥1} z^m/(m+c) ≠ 0.
```
**Proof.** For `|z|=1, z≠1`, `|1−zt|>0` on `[0,1]` and
```
Σ_{m≥1} z^m/(m+c) = Σ_{m≥1} z^m ∫_0^1 t^{m+c−1}dt = ∫_0^1 t^{c−1} zt/(1−zt) dt.
```
Write `z=e^{iθ}`, `θ∈(0,2π)`. Since `zt/(1−zt)=zt(1−\bar z t)/|1−zt|^2`, its imaginary part is `t sinθ/|1−zt|^2`, so the imaginary part of the integral is
```
sinθ ∫_0^1 t^c/|1−zt|^2 dt,
```
whose integrand is strictly positive on `(0,1]`; it is nonzero because `sinθ≠0` for `z≠±1`. For `z=−1`, `C_0(−1)=−∫_0^1 t^c/(1+t)dt<0` (equivalently the alternating decreasing series is strictly negative). ∎

### 2.2 Lemma 2 (weighted polynomial-character asymptotics; `PROVED`)

Fix `h,A>0` and put
```
S_N(ν,d):=Σ_{j=0}^{N−1} j^d ν^j/(h+A(N−j)),   |ν|=1, d≥0.
```
(i) `S_N(1,0)=H_N=(1/A)log N+O_h(1)`; for `d≥1`, `S_N(1,d)=Θ(N^d log N)`.
(ii) For `ν≠1`, `S_N(ν,0)=O_h(1)`; for `d≥1`,
```
S_N(ν,d)=ν^N N^d \widetilde C_0(ν^{-1})+O(N^{d−1}),   \widetilde C_0(z):=Σ_{m≥1} z^m/(h+Am) ≠ 0,
```
where nonvanishing is Lemma 1 with `c=h/A` (and `\widetilde C_0(z)=C_0(z)/A`).

**Proof.** (i) For `d=0` standard. For `d≥1`, substitute `m=N−j`: `S_N(1,d)=Σ_{m=1}^N (N−m)^d/(h+Am)`. Upper bound `≤N^d H_N=O(N^d log N)`. Lower bound on `1≤m≤N/2`: `(N−m)^d≥(N/2)^d`, and `Σ_{m≤N/2}1/(h+Am)=(1/A)log N+O(1)`, giving `≥cN^d log N`.
(ii) For `d=0`, `Σ_{j<N}ν^j/(h+A(N−j))` is bounded by Abel summation since partial sums of `ν^j` are bounded and weights `1/(h+A(N−j))` have total variation `≤1/(h+A)`. For `d≥1`, write `m=N−j`:
```
S_N(ν,d)=ν^N Σ_{m=1}^N (N−m)^d ν^{−m}/(h+Am).
```
On `1≤m≤N/2`, `(N−m)^d=N^d+O(N^{d−1}m)`; using convergence of `Σ_{m≥1}ν^{−m}/(h+Am)` (Dirichlet) and tail `O(1/N)`, plus `Σ_{m≤N/2}m/(h+Am)=O(N)`, this block is `ν^N N^d \widetilde C_0(ν^{-1})+O(N^{d−1})`. The block `m>N/2` has `(N−m)^d≤(N/2)^d` and `|Σ_{N/2<m≤N}ν^{−m}/(h+Am)|=O(1/N)` by Abel (bounded partial sums of `ν^{−m}`, decreasing weights `1/(h+Am)`), hence contributes `O(N^{d−1})`. `\widetilde C_0(ν^{-1})≠0` by Lemma 1. ∎

### 2.3 Proof of Theorem 1

**(a)** On `E_λ` with `M=λ(I+N_λ)`, `N_λ^{r_λ}=0`, the binomial theorem gives
`M^j=λ^jΣ_{s=0}^{r_λ−1} C(j,s)N_λ^s`. Insert into `B_*+L_*·M^jΔ+(M^jΔ)^TQ(M^jΔ)` and collect terms by character `ν=λ` (linear) and `ν=λμ` (quadratic). Terms with at least one decaying eigenvalue are bounded by `C e^{−cj}` (times polynomial), because `|λ|<1` factors decay exponentially. This yields (2.1), with polynomial factors `C(j,s)` of degrees `s` and `s+t`.

**(b)** If some `p_ν` has positive degree, let `d≥1` be the maximal degree among all nonconstant `p_ν`. The degree-`d` part is `j^d Σ_ν a_{ν,d}ν^j` with not all `a_{ν,d}` zero. Since distinct characters on the unit circle are linearly independent sequences, the exponential polynomial `E_d(j):=Σ_ν a_{ν,d}ν^j` is not identically zero; hence `f_Δ` is unbounded. Conversely if all nonconstant coefficients vanish, `f_Δ(j)=a_1+Σ_{ν≠1}a_νν^j+O(e^{−cj})` is bounded.
For the normalised harmonic average, linearity reduces to `S_N(ν,d)/H_N`. For `d=0, ν=1` the ratio is `1`; for `d=0, ν≠1` it is `O(1)/log N→0`; for `g_j` exponentially decaying `Σ|g_j|/(h+A(N−j))=O(1)`, so its ratio `→0`. If `p_1` has top degree `d≥1`, Lemma 2(i) (in fact `S_N(1,d)=(N^d/A)\log N+O(N^d)`) gives `a_{1,d}S_N(1,d)/H_N=a_{1,d}N^d+o(N^d)`, which dominates all `ν≠1` degree-`d` terms `O(N^d/log N)`; hence divergence like `N^d`. If no `ν=1` term has top degree `d`, Lemma 2(ii) gives
```
H_N^{-1} S_N(ν,d) = (A/log N) N^d ν^N \widetilde C_0(ν^{-1})(1+o(1)),
```
so the normalised average has modulus `Θ(N^d/log N)` along a subsequence (the finite exponential sum `Σ_{ν≠1}a_{ν,d}ν^N\widetilde C_0(ν^{-1})` is not identically zero because distinct characters are independent and all `\widetilde C_0≠0`), hence no finite limit. Lower-degree `ν=1` terms are `O(N^{d−1})` after normalisation and are dominated. This proves the dichotomy and (2.2): in the bounded case only `a_1` survives, and its Cesàro mean is `a_1`.

**(c)** The constant frequency `ν=1` in (2.1) receives contributions exactly from:
- `B_*`;
- linear terms with `λ=1`, `s=0`: `L_*·Δ_1`;
- quadratic terms with `λμ=1`, `s=t=0`: `Q(Δ_λ,Δ_μ)` (ordered pairs).

All other terms have `ν≠1` (or positive degree, excluded by boundedness). Since `L_*:=L+2QV_*`, this is (2.3). Decaying components enter only through `g_j` and disappear from `a_1`, giving independence of `Δ_c`. ∎

---

## 3. Sharp model-class examples and relation to inherited report results

All matrices/vectors below are exact rational and checked in `checks.py`.

### 3.1 `λ=1` Jordan block (size 2 and size 3)

`M=[[1,1],[0,1]]=I+N`, `Δ=(0,1)`: `M^jΔ=(j,1)` (checked `j=0..8`). With `c_0=5/7`, `L=(2,3)`, `Q=[[1/2,1/4],[1/4,1]]`:
```
f_j=½ j²+(2·¼+2)j+(1+3+5/7)=½j²+(5/2)j+33/7,
```
checked exactly for `j=0..10`; degree 2, so `B_eff` diverges. At `N=100, h=A=1`, `H_100/logweight=3505.32…`.

**Secular cancellation.** Same `M,Δ`, but `L=(−2,0)`, `Q=[[0,1],[1,0]]`, `c_0=3/7`:
```
f_j=3/7+(−2j)+2j=3/7   for every j=0,…,30 (exact check),
```
although `M^jΔ=(j,1)` is unbounded. Here all positive-degree coefficients cancel and (2.3) gives `B_eff=c_2(0)+L·Δ+Q(Δ,Δ)=3/7`. This proves that the correct criterion is boundedness of the *observable* `f_Δ`, not of the state orbit.

**Linear annihilation.** `L=(0,5)`, `Q=0`, `c_0=1/3`: `f_j=1/3+5=16/3` bounded, so `B_eff=16/3`; `L·NΔ=0` kills the linear growth.

**Size 3.** `M=[[1,1,0],[0,1,1],[0,0,1]]`, `e_3=(0,0,1)`: `M^j e_3=(C(j,2),j,1)` (checked `j=0..6`); generic `c_2` along this orbit has degree up to `4` (`C(j,2)^2`), so any nonzero top coefficient makes `B_eff` diverge like `N^2`/`N^4` after normalisation according to degree.

### 3.2 `λ=−1` Jordan block

`M=[[−1,−1],[0,−1]]`, `M^jΔ=(−1)^j(j,1)` (checked `j=0..8`).
- `L=(1,0)`, `Q=0`: `f_j=(−1)^j j`, unbounded positive degree at character `ν=−1`. Exact harmonic sums `H_10,H_20,H_40` have strictly growing modulus; Lemma 2(ii) gives unnormalised `S_N~(−1)^N N C_0(−1)`, so `B_eff=S_N/H_N` diverges like `N/log N` with oscillation. No finite limit.
- `L=0`, `Q=[[1/2,0],[0,0]]`: `f_j=j²/2`, character `ν=1` polynomial degree 2; normalised average grows like `N²`.
- `L=(0,1)`, `Q=0`: `f_j=(−1)^j`, bounded; `B_eff=0`, and the exact finite harmonic sum obeys the Abel bound `|H_N|≤2/(h+A)=1` (checked at `N=50` for `h=A=1`).

### 3.3 Semisimple, periodic, and non-normal checks

- `M=diag(1,−1)`, `Δ=(1,1)`, `Q=diag(1,1)`, `L=0`, `c_0=0`: `f_j=2`; formula (2.3) gives `Q(Δ_1,Δ_1)+Q(Δ_{−1},Δ_{−1})=1+1=2`, matching `B_eff=2`.
- Same with `Q=[[0,1],[1,0]]`: `f_j=2(−1)^j`, bounded zero-mean character; `B_eff=0`; exact `H_100=−0.6038…` obeys Abel bound `≤2`.
- `M=J_{90}=[[0,−1],[1,0]]` (period 4): `M^4=I`; `Δ=(1,0)`, `Q=I` gives `f_j=1` (`B_eff=1`); `Q=diag(1,−1)` gives `f_j=1,−1,1,−1` with mean 0 (`B_eff=0`).
- Non-normal order-6 `M=[[0,−1],[1,1]]`: `M^6=I` and `M` is non-normal; orbit mean of `Q=I` on `Δ=(1,0)` is `4/3` (exact), while the naive trace value is `1`. This confirms earlier report's warning and validates the coordinate-free orbit average in (2.1)/(2.3).

### 3.4 Relation to earlier report and earlier report

- **earlier report Theorem 1** is the semisimple (`r_λ=1`) special case: then `C(j,0)=1`, `f_Δ(j)=a_1+Σ_{ν≠1}a_νν^j+g_j`, and (2.3) is exactly their `B_eff(V_0)=c_0+L·V_*+V_*^TQV_*+(2QV_*+L)·Δ_1+Q_1(Δ_1)+Q_{avg,u}(Δ_u)`, with `Q_{avg,u}(Δ_u)=Σ_{λμ=1}Q(Δ_λ,Δ_μ)`. Our theorem proves that their conclusion extends to arbitrary `M` with `ρ(M)≤1` provided one uses the observable-boundedness condition.
- **earlier report spectral table** says visible unit-circle Jordan blocks of size `r` at `λ≠1` produce `N^{r−1}`. Precise statement: the unnormalised harmonic sum `W_N=Σ f_j/u_j` has order `|C_0|N^{r−1}` along a subsequence (oscillating factor `λ^{N}`); after normalisation by `H_N~(1/A)log N`, `B_eff` diverges like `N^{r−1}/log N` and is not a finite coefficient. For `λ=1` the unnormalised sum has an extra `log N`, so normalised divergence is `N^{r−1}`; this matches earlier report's remark. The `λ≠1` log denominator is the refinement recorded here.

---

## 4. Certified computation ledger (`checks.py` → `checks.log`)

Run from `the working archive report/`: `python3 checks.py`. Pure stdlib (`fractions`, `math`); deterministic; no file reads/network. Final line: **`SUMMARY PASS=143 FAIL=0 TOTAL=143`**.

| Section | Exact/certified content | Checks |
|---|---|---|
| S0 | 2×2 matrix powers for `λ=±1` Jordan blocks | exact |
| S1 | `C_0(−1)` alternating bracket `S20,S21<0`, width `1/22`; `C_0(−i)` imaginary blocks positive/decreasing, first block `1/4`; generic unit-`z` series/integral imaginary-part agreement (`0.7` rad, `NUMERICAL`) | exact + numerical display |
| S2 | `λ=1` Jordan powers `M^j(0,1)=(j,1)`; generic quadratic polynomial identity (`j=0..10`); secular cancellation `f_j≡3/7` (`j=0..30`); linear annihilation `f_j≡16/3`; size-3 Jordan formula `M^j e_3=(C(j,2),j,1)` (`j=0..6`) | exact |
| S3 | `λ=−1` Jordan powers; `f_j=(−1)^j j` exact + harmonic sum growth display; quadratic `f_j=j²/2`; bounded character `f_j=(−1)^j` with Abel bound `|H_50|≤1` | exact + numerical display |
| S4 | `M=diag(1,−1)` two forms; `J90` period-4 orbit/qforms; order-6 non-normal `M^6=I`, non-normality, orbit mean `4/3≠1` | exact |
| S5 | generic `λ=1` polynomial `H100/logweight=3505.323…`; bounded character normalised ratio decays (`NUMERICAL`) | exact + numerical display |

**Limits.** All exact checks are finite algebra/arithmetic in model classes; the only general proofs are the analytic arguments of §2.1-2.3. Nothing here is evidence for actual 4D SU(2) Wilson RG maps.

---

## 5. Consumer bridge and exact C16/C17 residual

- **C16 `B_eff`/history target:** for any finite-dimensional affine-quadratic tail chart, the pair `(existence, value, history independence)` is now completely decided by: (i) orbit observable boundedness (if and only if all positive-degree polynomial×character coefficients vanish); (ii) the closed formula (2.3); (iii) vanishing of the coefficient functionals in (d). This includes Jordan blocks at `λ=1`, `λ=−1`, general roots of unity, non-normal matrices, and observable cancellation.
- **C17 moving-CFN interface:** when `B_eff` exists, its value used in the moving-CFN theorem is the Cesàro/constant-frequency coefficient `a_1` of (2.2), scheme-covariant exactly as in earlier report/earlier report; the criterion separates the `j`-polynomial secular obstruction from the periodic zero-mean character, which is invisible to the log coefficient.
- **Actual 4D SU(2) Wilson residual remains unchanged (`OPEN`):** (i) prove/accept the named Balaban/Smith readings `(W),(H),(A),(TL),(B5′),(F1-lin),(CH2)` and `(LOC2*)⇒(O4c)`; (ii) supply actual `(M_0,R_G)` in the localized tail chart and decide whether its orbit observable is bounded (no Jordan/visible-`1`/oscillatory `λμ=1` positive-degree mode or exact cancellation); (iii) evaluate `B_eff` by (2.3) and decide `B_eff≤B_L`/`=B_L`; (iv) prove `(SI+)` or a valid moving-coboundary/heterogeneity replacement; (v) Smith `E`, `(H1)/(H2)`, mass gap. No top-tier/a candidate result or mass-gap claim.

**Internal credits:** earlier report (linear power-bounded/Banach theorem), earlier report/260/264 (forcing/Tauberian frontier), earlier report/267 (periodic orbit average; affine-quadratic semisimple classification and `Q_{avg,u}`), earlier report (spectral/orbit table, complex-`B` audit, non-normal warning), earlier report/275/278/280/281/283/285 (C17 moving-CFN, heterogeneity, minimal lemma), earlier report (C16 consolidated map), earlier report/earlier report (exact residual chain). **External comparators (context only, no input used):** an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit, no gap); Alpöge-Sussman (no licence, cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Smith Zenodo 24094979 (CC-BY-4.0); Balaban RG2 CMP 116 (1988) DOI `10.1007/BF01239022` metadata only. No unlicensed material copied.

**Exact labels:** Theorem 1, Lemmas 1-2, formula (2.3), exact algebraic identities: `PROVED`. Inherited conditional Wilson chain: `PROVED-CONDITIONAL` on named readings. Secular-cancellation, Jordan-block, periodic and non-normal examples: `COUNTEREXAMPLE`/model-class exact witnesses. Finite numerical displays: `NUMERICAL`. Actual 4D SU(2) Wilson `(O4c)`, `(LOC2*)`, `c_2^∞=B_L`, history independence, `B_eff≤B_L`/`=B_L`, `(SI+)`, literal L10/`(E1)`, Smith `E`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
