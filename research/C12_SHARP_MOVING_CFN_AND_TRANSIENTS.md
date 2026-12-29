# Sharp moving-CFN constant, quantitative B-uniqueness, and exact lambda-affine transient/saturated B_eff theorem

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (abstract moving-CFN class): independent proof of the normalization-free moving-CFN normal form with a strictly sharper explicit constant
     `C_v^{P2} = C_M * min{ B_A, B_B }`,
     `B_A = C_r + 2 C_theta + 3A(|B|+C_c+C_a) + (4/3)|B|C_a`,
     `B_B = C_r + 3 C_theta + 3A C_a + (4/3)|B|C_a`,
     `C_M = max(25/16, kappa^M)`, `kappa = 1/(1+log(3/4)) = 1.4038675166326...`.
     It satisfies `C_v^{P2} <= C_v^{old} = (16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` for every `M>=0` and all admissible constants, and is strictly smaller in the coefficients of `C_r`, `A C_a`, `|B|C_a` and removes `3A(|B|+C_c)` in form `B_B`. At `M=32`, the conversion factor drops from `(16/9)2^32 = 7.635e9` to `kappa^32 = 51812.7`; on the control tuple `(A_L(13),B_L(13),C_c=0.25,C_a=0.1,C_r=1,C_theta=0.1)` the constant drops from `9.1626e9` to `8.3199e4` (ratio `9.08e-6`); at the inherited rational test point it drops from `478/675` to `77/384`.
  2. `ERRATUM` (abstract): the prior derivation converts `u_k^{-2}` to `v_k^{-2}` via the invalid inference `u<=(4/3)v => u^{-2}<=(16/9)v^{-2}` (true sharp factor is `(v/u)^2<=25/16`, attained at `u=1,a=C_a=1/4,v=5/4`), and uses the crude factor `2^M` for `(1+log u)^M/(1+log v)^M` (valid sharp factor is `kappa^M`). The printed final constant is nevertheless valid since `16/9>25/16` and `2>kappa`; only the proof step was wrong.
  3. `ERRATUM` + `COUNTEREXAMPLE` (abstract moving-CFN class): the pointwise-at-`U_*` step margin `A - C_c/U_* - C_r U_*^{-2}(1+log U_*)^M >= A/2` does **not** imply `beta_{k+1} in [A/2,3A/2]` or `u_{k+1}>=u_k/2` when `U_* < e^{M/2-1}` (for `M=32`, `e^{15}=3.269e6`), because `phi(u)=u^{-2}(1+log u)^M` increases up to `u=e^{M/2-1}`. Explicit globally consistent data: `A=1/3, B=3/25, C_c=7/50, C_a=1/4, C_r=1/50, C_theta=0, M=32, U_*=1`, periodic bounded coboundary `(a_k,c_k)` with `a_k in [-1/4,0]`, `|c_k|<=7/50`, mean `B=3/25`, `u_0=2^45`, `r_0=u_0-1-A-c_0/u_0`; the pointwise margin at `U_*` is `13/75 >= 1/6 = A/2`, `|r_0|~3.518e13 <= 2.858e19 = C_r u_0^{-2}(1+log u_0)^32`, `|a_k|<=C_a`, yet `beta_1=u_0-1~3.518e13 >> 3A/2=1/2` and `u_1=1 < u_0/2=2^44`. **Repair:** replace the pointwise margin by the uniform margin `C_c/U_* + C_r Phi(U_*) <= A/2`, where `Phi(U_*)=sup_{u>=U_*} u^{-2}(1+log u)^M` equals `phi(U_*)` if `1+log U_* >= M/2` and `(M/2)^M e^{2-M}` otherwise (`M>=1`; `Phi(U_*)=U_*^{-2}` for `M=0`). Equivalently, `U_* >= e^{M/2-1}` restores equivalence of the pointwise margin and the uniform one. All moving-CFN conclusions survive with this repair and the improved constant.
  4. `PROVED` (abstract): complete quantitative `B` uniqueness. If `(a,B,theta)` and `(a',B',theta')` are two bounded moving coboundaries on a depth-`N` tube with `u_k >= U_*+(A/2)(N-k)`, `|a_k(0)|,|a'_k(0)|<=C_a`, `|theta_k|,|theta'_k|<=C_theta u_k^{-1}(1+log u_k)^M`, and `delta=0` is a fixed point of the state recursion, then
     `|B'-B| <= 2C_a/N + (8 C_theta K_M/A) * sqrt(U_*+(A/2)N)/N`,
     `K_M=(2M)^M e^{1/2-M}` (`M>=1`), `K_0=1`; hence `B'=B` when the bound is uniform over arbitrarily deep admitted histories. On `O(N)`-height tubes the sharper rate `O((log N)^{M+1}/N)` holds. Also `B = lim_{N->infinity} N^{-1} sum_{k<N} c_k(0)` (Cesaro mean). Decay of `theta` is essential: if `theta` is allowed merely bounded, `B` is not unique (`c_k(0)=0` admits `(a=0,B=0,theta=0)` and `(a'=0,B'=1,theta'=1)`). Only `sum_{k<N} theta_k = o(N)` is needed.
  5. `PROVED` (abstract/model class): exact `lambda`-affine transient/saturated theorem. For a stationary affine coefficient `c_2(R_*+delta)=B_eff+ell(delta)`, contraction `F(delta)=lambda delta` (`|lambda|<1`), orbit `delta_k=lambda^k delta_0`, `d=ell(delta_0)`: exact stationary primitive `a(delta)=-ell(delta)/(1-lambda)`; unique `B=B_eff`; `c_{2,k}-B_eff=d lambda^k`; partial sums `d(1-lambda^N)/(1-lambda)`; exact minimax `inf_B sup_{k>=0}|c_{2,k}-B| = |d|/2` for `lambda>=0` and `|d|(1+|lambda|)/2` for `lambda<0`; exact averaged constant `|d|/(1-|lambda|)`, giving `|d|/((1-|lambda|)h)` whenever `u_k>=h`; transient layer `k_*=max(0,ceil([log(D_0 u_0)-log C_r-M log(1+log U_*)]/|log|lambda||))` with `D_0=|ell(delta_0)|+|Q(delta_0,delta_0)|` (affine-quadratic `c_2`) replacing the inherited conservative `C_{a,1}`; literal `(E1)` holds iff `d=0` (`delta_0=0` or `ell=0`), and fails for every fixed `B` when `d!=0`. Both seed realizations are exact instances: block saturated `lambda=1/2,d=-2` (sequence `-2^{1-k}`, minimax `1`, averaged constant `4=4/h`, `k_*=0` at `M=32,u_0=200`); fixed-`theta` Gaussian `lambda=1/2,d=-1/4` (sequence `-2^{-(k+2)}`, minimax `1/8`, averaged constant `1/2=1/(2h)`). The two minimax numbers differ because `|d|` differs (`2` vs `1/4`); no contradiction.
- **Scope/constants.** All new theorems are abstract/model-class statements. `A>0`, `M` is a nonnegative integer (physical case `M=32`); `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=51/121`, `A_L=c_G log L`, `B_L=c_* log L` are control constants only. **No actual 4D SU(2) Wilson input is discharged:** literal L10, `(E1)`, `(SI+)`/moving coboundary existence, actual scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, `B_eff<=B_L`/`=B_L`, transient centering, named Smith/Balaban readings, and mass gap remain `OPEN`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files, exact `Fraction` arithmetic with certified rational `log`/`pi` enclosures); `checks.log` (**SUMMARY PASS=57 FAIL=0 TOTAL=57**).
- **One-line public summary.** The moving-CFN constant is rigorously improved to `C_v = C_M min{B_A,B_B}` with `C_M=max(25/16,kappa^M)`, the prior proof's direction error and pointwise-margin gap are exposed with an explicit counterexample, `B` uniqueness is proved quantitatively, and the transient/saturated `B_eff` analysis is solved exactly for every real contraction ratio `|lambda|<1`.
- **Opening exploited.** The prior C17/C12 moving-coboundary CFN theorem and its quoted "sharpest" constant `C_v^{old}`, its `O((log N)^{M+1})`-unspecified `B` uniqueness, its saturated-transient audit limited to `lambda=1/2`, and the partial `39 PASS/4 FAIL` check script left by the earlier proof/breach-2 attempt.
- **Ledger item moved.** C12-L2 (exact `C_v`, `B` uniqueness, transient/saturated `B_eff`) in abstract scope; errata feed C12-L5; transient classification feeds C12-L7. Actual-Wilson C12-L2 remains `OPEN`.

---

## 1. Setting, exact residual identity, and inherited constant

Work in the abstract moving-CFN class: `A>0`, sequences `u_k, delta_k` (`k>=0`) with `u_k>=U_*>0`, `delta_k in B_r`, `u_{k+1}=u_k-beta_{k+1}`,
```
beta_{k+1} = A + c_k(delta_k)/u_k + r_k,      |c_k| <= C_c  on B_r,
delta_{k+1} = F_k(delta_k) + Psi_k(delta_k),  F_k(0)=0, Psi_k(0)=0, Lip(F_k)<=rho<1,
```
and a bounded moving coboundary `(a_k, theta_k)` with coefficient `B`:
```
a_{k+1}(delta_{k+1}) - a_k(delta_k) = c_k(delta_k) - B + theta_k(delta_k),
sup_k sup_{B_r}|a_k| <= C_a,   |theta_k| <= C_theta u_k^{-1}(1+log u_k)^M,
|r_k| <= C_r u_k^{-2}(1+log u_k)^M.
```
Write `a_k=a_k(delta_k)`, `c_k=c_k(delta_k)`, `theta_k=theta_k(delta_k)`, `v_k=u_k+a_k/u_k`. From
`v_{k+1}-v_k = -A - c_k/u_k - r_k + (a_k+c_k-B+theta_k)/u_{k+1} - a_k/u_k`
one obtains the exact residual identity
```
e_k := v_{k+1}-v_k + A + B/v_k
     = -r_k + theta_k/u_{k+1} + (a_k+c_k-B) beta_{k+1}/(u_k u_{k+1}) - B a_k/(u_k^2 v_k).    (1.1)
```
Identity (1.1) is checked exactly over the rationals on five signed tuples (`S1.exact_identity_five_rational_tuples`). The inherited constant `C_v^{old}` of the prior corpus is
```
C_v^{old} = (16/9) [ 2^M(C_r+2C_theta) + 3A(|B|+C_c+C_a) + (4/3)|B|C_a ],
```
under `U_* >= max(3A,4C_a,1)` and (as repaired in Section 3) the uniform margin.

## 2. Independent proof of the improved constant `C_v^{P2}`

### 2.1 Step bounds under the uniform margin

**Lemma 2.1 (step comparability).** Assume
```
U_* >= max(3A, 4C_a, 1),      C_c/U_* + C_r Phi(U_*) <= A/2,                              (2.1)
Phi(U_*) := sup_{u>=U_*} u^{-2}(1+log u)^M.
```
Then for every `k` with `u_k>=U_*`: `beta_{k+1} in [A/2, 3A/2]`, `u_k/2 <= u_{k+1} <= u_k - A/2`, and `v_k=u_k+a_k/u_k` satisfies
```
1 - eps <= v_k/u_k <= 1 + eps,      eps := C_a/U_*^2 <= 1/(4U_*) <= 1/4.                   (2.2)
```
*Proof.* `|c_k|/u_k+|r_k| <= C_c/U_* + C_r phi(u_k) <= C_c/U_* + C_r Phi(U_*) <= A/2`, so `beta_{k+1} in [A/2,3A/2]`. Then `u_{k+1}>=u_k-3A/2>=u_k/2` since `u_k>=3A`, and `u_{k+1}<=u_k-A/2`. Finally `|v_k/u_k-1|=|a_k|/u_k^2 <= C_a/U_*^2 = eps` and `C_a <= U_*/4 => eps <= 1/(4U_*) <= 1/4`. ∎

### 2.2 Sharp conversion factors

**Lemma 2.2 (conversion).** For every `k`, with `u=u_k`, `v=v_k` and the hypotheses of Lemma 2.1,
```
u^{-2}(1+log u)^M <= C_M v^{-2}(1+log v)^M,     C_M := max(25/16, kappa^M),               (2.3)
kappa := 1/(1+log(3/4)) = 1.4038675166326019...
```
Moreover `25/16` is sharp for the non-log factor `(v/u)^2` (equality at `u=1,a=C_a=1/4,v=5/4`), `kappa` is sharp for the log ratio (equality at `u=1,a=-C_a,v=3/4`), and `kappa^M >= 25/16` iff `M>=2`.

*Proof.* Write `t=v/u=1+a/u^2`, so `|t-1|<=eps<=1/4`, `v in [u-1/4,u+1/4]`, `v>=3/4`.
- If `v>=u`: `(v/u)^2 <= 1+eps <= 25/16` and `(1+log u)/(1+log v)<=1`, so the product is `<=25/16`.
- If `v<u`: `(v/u)^2<=1` and `v>=u-1/4`. The function `u -> (1+log u)/(1+log(u-1/4))` is decreasing on `u>=1` because its derivative has the sign of `(u-1/4)(1+log(u-1/4)) - u(1+log u) < 0` (the map `x -> x(1+log x)` is strictly increasing on `x>=3/4`, derivative `2+log x >= 1.712>0`). Hence `(1+log u)/(1+log v) <= 1/(1+log(3/4)) = kappa`, and the product is `<=kappa^M`.
Thus the product is `<=max(25/16,kappa^M)`. Sharpness assertions are exact rational/log evaluations at the stated points (`S0.factor_25_16_sharp`, `S0.kappa_sharp_at_u1_v3_4`). ∎

*Remark (errata).* The prior proof wrote "`u_k <= (4/3)v_k` hence `u_k^{-2} <= (16/9)v_k^{-2}`": from `u<=(4/3)v` one gets `u^{-2}>=(9/16)v^{-2}`, so the stated inference is backwards. The conclusion `u^{-2}<=(16/9)v^{-2}` happens to be true because `u^{-2}=(v/u)^2v^{-2}` and the true sharp bound is `(v/u)^2<=25/16 <= 16/9`. Likewise `1+log u_k <= 2(1+log v_k)` was claimed "for `v_k>=1`" although `v_k` can be `3/4`; the inequality still holds there (`1 <= 2(1+log(3/4)) = 1.4246`). The old final constant is therefore safe, but neither factor is sharp.

### 2.3 Sharper residual bound

**Theorem 2.3 (improved moving-CFN constant; `PROVED`, abstract).** Under the hypotheses of Section 1 and the uniform margin (2.1),
```
v_{k+1} = v_k - A - B/v_k + e_k,     |e_k| <= C_v^{P2} v_k^{-2}(1+log v_k)^M,             (2.4)
C_v^{P2} = C_M * min{ B_A, B_B },
B_A = C_r + 2C_theta + 3A(|B|+C_c+C_a) + (4/3)|B|C_a,
B_B = C_r + 3C_theta + 3A C_a + (4/3)|B|C_a.
```
For every `M>=0` and all nonnegative admissible constants, `C_v^{P2} <= C_v^{old}`; the inequality is strict in the `C_r`, `3A C_a` and `(4/3)|B|C_a` coefficients (and in `C_theta` whenever `M>=1`); the term `3A(|B|+C_c)` disappears in `B_B`.

*Proof.* From (1.1), using Lemma 2.1 (`beta_{k+1}<=3A/2`, `u_{k+1}>=u_k/2`, `u_k>=1`, `v_k>=(3/4)u_k`):
- `|r_k| <= C_r u_k^{-2}(1+log u_k)^M`;
- `|theta_k|/u_{k+1} <= 2 C_theta u_k^{-2}(1+log u_k)^M`;
- `|(a_k+c_k-B) beta_{k+1}/(u_k u_{k+1})| <= 3A|a_k+c_k-B| u_k^{-2}` (since `beta/(u_k u_{k+1}) <= (3A/2)/(u_k(u_k/2)) = 3A/u_k^2`);
- `|B a_k/(u_k^2 v_k)| <= (4/3)|B|C_a u_k^{-2}` (since `u_k v_k >= (3/4)u_k^2 >= (3/4)u_k` as `u_k>=1`).

Two valid bounds on the third term produce the two brackets:
- **(A)** trivially `|a_k+c_k-B| <= C_a+C_c+|B|`, giving `|e_k| <= [ (C_r+2C_theta)(1+log u_k)^M + 3A(|B|+C_c+C_a) + (4/3)|B|C_a ] u_k^{-2}`;
- **(B)** by the coboundary identity at `delta_k`, `a_k+c_k-B = a_{k+1}-theta_k`, hence `|a_k+c_k-B| <= C_a + |theta_k|` and
  `3A|a_k+c_k-B|u_k^{-2} <= 3A C_a u_k^{-2} + 3A C_theta u_k^{-3}(1+log u_k)^M <= 3A C_a u_k^{-2} + C_theta u_k^{-2}(1+log u_k)^M`,
  using `3A <= U_* <= u_k`; this gives `|e_k| <= [ (C_r+3C_theta)(1+log u_k)^M + 3A C_a + (4/3)|B|C_a ] u_k^{-2}`.

Take the minimum of (A) and (B), then apply Lemma 2.2 to the log/`u^{-2}` factor (using `(1+log u_k)^M >=1` to absorb the non-log terms into the same bracket). This gives (2.4). Dominance over `C_v^{old}` follows from `C_v^{P2} <= C_M B_A <= (16/9)2^M B_A = C_v^{old}` because `C_M <= (16/9)2^M` for every `M>=0`: at `M=0`, `25/16<16/9`; at `M=1`, `25/16<32/9`; at `M>=2`, `kappa^M<2^M<=(16/9)2^M`. ∎

*Sharpness of the conversion factor.* `C_M` is the best factor obtained from the two separate bounds `(v/u)^2<=25/16` and `(1+log u)/(1+log v)<=kappa`; the true maximum of the combined product is smaller (at `u=1,a=-C_a=-1/4`, `v=3/4`, the product is `(9/16)kappa^M` because `(v/u)^2=9/16` and the log ratio is `kappa`, so `C_M` has slack `16/9` at that point for `M>=2`). We keep the closed form `C_M=max(25/16,kappa^M)` for simplicity; this is a statement about the product-bound proof method, not optimality of `C_v^{P2}` over all admissible conversions.

## 3. Step-margin erratum and repaired hypothesis

### 3.1 Explicit counterexample to the pointwise margin

Let `phi(u)=u^{-2}(1+log u)^M = e^2 s^M e^{-2s}` with `s=1+log u>=1`. Since `d/ds log g(s) = M/s - 2`, `phi` increases for `1+log u < M/2` and decreases for `1+log u > M/2`; its maximum is at `u=e^{M/2-1}` with value `(M/2)^M e^{2-M}`. For `M=32`, the peak is at `e^{15}=3.269017e6` with `Phi(1)=16^32 e^{-30}=3.18e25`, while `phi(1)=1`. Therefore the pointwise margin at a small `U_*` controls nothing at large `u_k`.

**Corollary 3.1 (`ERRATUM` + `COUNTEREXAMPLE`, abstract).** The conditions `U_*>=max(3A,4C_a,1)` and `A-C_c/U_*-C_r phi(U_*)>=A/2` do **not** imply `beta_{k+1} in [A/2,3A/2]` or `u_{k+1}>=u_k/2`.

*Explicit data.* Take
```
A=1/3, B=3/25, C_c=7/50, C_a=1/4, C_r=1/50, C_theta=0, M=32, U_*=1, u_0=2^45.
```
The pointwise margin is `A-C_c/U_*-C_r phi(U_*) = 1/3-7/50-1/50 = 13/75 = 0.17333... >= 1/6 = A/2`, and `U_*=1=max(3A,4C_a,1)`. Define a period-14 bounded moving coboundary by `a_0=0`, `a_1=-1/4`, `a_{1+j}=-1/4+j/50` (`j=1,...,12`, so `a_{13}=-1/100`), `a_{14}=0`, extended periodically; set `c_k := B + (a_{k+1}-a_k)` periodically. Then
```
c_0 = -13/100,  c_1=...=c_{12}=7/50,  c_{13}=13/100,   |c_k|<=7/50=C_c,
a_k in [-1/4,0] subset [-C_a,C_a],  a_{k+1}-a_k = c_k-B  (theta=0)  for all k>=0,
sum over one period c_k = 14B = 42/25,  so B=3/25 is the mean and partial sums are bounded.
```
Take `F_k=0, Psi_k=0, delta_0=0` (so all `delta_k=0`), `u_1=1` and `r_0:=u_0-1-A-c_0/u_0`. Then `|r_0| <= C_r u_0^{-2}(1+log u_0)^32` holds (certified: `|r_0|~3.518e13 <= 2.858e19`, using `log u_0=45 log 2 <= 45*0.693147...`). All pointwise hypotheses of the moving-CFN theorem hold at `k=0`, yet
```
beta_1 = A + c_0/u_0 + r_0 = u_0 - 1 ~ 3.518e13 >> 3A/2 = 1/2,     u_1 = 1 < u_0/2 = 2^44.
```
Indeed `C_r phi(2^45) ~ 2.858e19 > A/2`, so the uniform margin fails; the example also shows the claimed "`beta in [A/2,3A/2]`, `u_{k+1}>=u_k/2`" derivation is false as written. (Checks `S2.*` verify periodicity, bounds, `r_0`, `beta_1`, `u_1`.)

### 3.2 Repaired margin

Since `u_k` enters `phi` only through `u_k>=U_*`, the correct hypothesis is
```
C_c/U_* + C_r Phi(U_*) <= A/2,      Phi(U_*) = sup_{u>=U_*} phi(u) = { phi(U_*), 1+log U_* >= M/2;
                                                                       { (M/2)^M e^{2-M}, 1+log U_* < M/2   (M>=1; Phi(U_*)=U_*^{-2} for M=0).
```
With this replacement, Lemma 2.1, Lemma 2.2 and Theorem 2.3 all hold without further change. Equivalently, the original pointwise margin at `U_*` suffices whenever `U_* >= e^{M/2-1}` (`M=32`: `log10 U_* >= 6.514`), where `phi` is nonincreasing on `[U_*,infinity)`. At the control thresholds of the physical application (`log10 U_* ~ 29.8-30`), `U_*` lies well inside the monotone region; the erratum only affects small-`U_*` statements and the inherited proof's intermediate step. Checks: `S2.Phi_peak_formula`, `S2.repaired_margin_holds_in_monotone_region`.

## 4. Quantitative uniqueness of `B`

### 4.1 Theorem and proof

**Theorem 4.1 (`PROVED`, abstract).** Let `(a,B,theta)` and `(a',B',theta')` be two bounded moving coboundaries on a depth-`N` tube: `u_k>=U_*+(A/2)(N-k)` for `0<=k<N` (which follows from `beta_{j+1}>=A/2`), `F_k(0)=0`, `Psi_k(0)=0`, `|a_k(0)|,|a'_k(0)| <= C_a`, `|theta_k(0)|,|theta'_k(0)| <= C_theta u_k^{-1}(1+log u_k)^M`. Then
```
|B'-B| <= 2C_a/N + (8 C_theta K_M/A) * sqrt(U_*+(A/2)N) / N,                               (4.1)
K_0=1,   K_M=(2M)^M e^{1/2-M}  (M>=1).                                                     (4.2)
```
If the bound holds with `C_a,C_theta` uniform over admitted histories of arbitrarily large depth, then `B'=B`. If additionally `u_0<=U_*+(3A/2)N` (an `O(N)`-height tube), then
```
|B'-B| <= 2C_a/N + 4C_theta (2+log N)(1+log(U_*+(3A/2)N))^M / (A N).                       (4.3)
```
In either case, when `B` exists, `B = lim_{N->infinity} N^{-1} sum_{k<N} c_k(0)`.

*Proof.* Put `alpha_k:=a_k(0)`, `alpha'_k:=a'_k(0)`. Evaluating both coboundary identities at `delta=0` (using `F_k(0)=Psi_k(0)=0`) gives `alpha_{k+1}-alpha'_ {k+1} - (alpha_k-alpha'_k) = (B'-B) + (theta_k(0)-theta'_k(0))`. Summing `k=0,...,N-1`:
```
N(B'-B) = (alpha_N-alpha'_N) - (alpha_0-alpha'_0) - sum_{k<N}(theta_k(0)-theta'_k(0)),
|B'-B| <= [2C_a + 2C_theta sum_{k<N} u_k^{-1}(1+log u_k)^M] / N.                          (4.4)
```
For `M>=1`, `sup_{u>=1} (1+log u)^M u^{-1/2} = sup_{t>=0} (1+t)^M e^{-t/2} = (2M)^M e^{1/2-M} = K_M` (at `t=2M-1`); for `M=0`, `(1+log u)^0 u^{-1/2}=u^{-1/2}` so `K_0=1`. Hence `u_k^{-1}(1+log u_k)^M <= K_M u_k^{-1/2}`. With `m=N-k` and `u_k>=U_*+(A/2)m`,
```
sum_{k<N} u_k^{-1/2} <= sum_{m=1}^N (U_*+(A/2)m)^{-1/2} <= integral_0^N (U_*+(A/2)x)^{-1/2} dx
                      = (4/A)(sqrt(U_*+(A/2)N)-sqrt(U_*)) <= (4/A)sqrt(U_*+(A/2)N).
```
Substituting into (4.4) gives (4.1). For (4.3), on an `O(N)`-height tube `u_k<=u_0<=U_*+(3A/2)N`, so `(1+log u_k)^M<= (1+log(U_*+(3A/2)N))^M`; and `sum_{k<N} u_k^{-1} <= sum_{m=1}^N (U_*+(A/2)m)^{-1} <= (2/A) log((U_*+(A/2)N)/U_*) <= (2/A)(2+log N)` (using `A/(2U_*)<=1/2`). Then (4.4) gives (4.3). In the limit `N->infinity`, both error terms vanish: `B'=B`. The Cesaro statement follows from `alpha_N-alpha_0 = sum_{k<N}(c_k(0)-B+theta_k(0))` divided by `N`, with `|alpha_N|<=C_a` and `N^{-1}sum_{k<N}|theta_k(0)| -> 0` by the same sum bound. ∎

**Remarks (sharpness / limits).**
- (4.1) is completely universal: it needs no upper control on `u_0`. The price is the large constant `K_M` for large `M` (`K_32~1.311e44`); at `M=0`, `K_0=1` and the bound is concrete (e.g. `C_a=C_theta=0.1,A=0.5,U_*=1`: `8.36e-2, 8.02e-3, 8.00e-4, 8.00e-5` at `N=10^2,10^4,10^6,10^8`).
- (4.3) is the sharp log-power rate `O((log N)^{M+1}/N)` on `O(N)`-height tubes; for `M=32` it falls below `1e-20` only at astronomically large depth (`N=1e100` gives `~8.0e-23`). For any fixed physical constants both rates are valid; neither is a uniform-in-`u_0` rate of order `log^{M+1}N/N` for arbitrary height.
- **Necessity of `theta` decay.** If `|theta_k|` is only assumed bounded, `B` is not unique: take `c_k(0)=0` for all `k`. Then `(a_k=0,B=0,theta_k=0)` and `(a'_k=0,B'=1,theta'_k=1)` both satisfy `a_{k+1}(0)-a_k(0)=c_k(0)-B+theta_k(0)` with bounded `a,a'`. Constant `theta'=1` violates `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M` for every fixed `C_theta,M` once `u_k->infinity`. More generally, the proof only uses `sum_{k<N}(theta_k-that'_k)=o(N)` along the tube; this weaker condition already suffices for uniqueness, and is implied by the stated `O(u^{-1}(1+log u)^M)` decay (whose tube sum is `O((log N)^{M+1})` on `O(N)`-height tubes). Conversely, `theta_k=2^{-k}` is summable (`o(N)`), so uniqueness still holds; the partial sums `sum_{k<N}(0-1+2^{-k})` grow linearly so no bounded `a'` exists with `B'=1`, consistent with (4.1)/(4.3).
- The earlier phrase "the error `O(u^{-1}(1+log u)^M)` is not summable" is correct, and does not obstruct uniqueness: only `o(N)` partial-sum growth matters, not summability.

## 5. Exact `lambda`-affine transient/saturated theorem

### 5.1 General theorem

**Theorem 5.1 (`PROVED`, abstract/model class).** Let `lambda in (-1,1)` and let `c_2(R_*+delta)=B_eff+ell(delta)+Q(delta,delta)` be a stationary affine-quadratic coefficient with `Q` symmetric bilinear. Let `F(delta)=lambda delta`, `delta_k=lambda^k delta_0` (`delta_0 in B_r`), and define `d:=ell(delta_0)`, `d_2:=Q(delta_0,delta_0)`. Then:
1. **Exact stationary primitive.** `a(delta):=-ell(delta)/(1-lambda)-Q(delta,delta)/(1-lambda^2)` satisfies `a(F delta)-a(delta)=c_2(R_*+delta)-B_eff`; in particular `a(lambda delta)-a(delta)=ell(delta)+Q(delta,delta)`. (For affine `Q=0`, `a(delta)=-ell(delta)/(1-lambda)`.)
2. **Scalar orbit.** `c_{2,k}-B_eff = d lambda^k + d_2 lambda^{2k}`; `c_{2,k}-B_eff -> 0`; `B_eff` is the unique coefficient admitting bounded partial sums (`sum_{k<N}(c_{2,k}-B) = d(1-lambda^N)/(1-lambda)+d_2(1-lambda^{2N})/(1-lambda^2)-N(B-B_eff)` is bounded iff `B=B_eff`).
3. **Exact partial sums (affine `Q=0`).** `sum_{k<N}(c_{2,k}-B_eff) = d(1-lambda^N)/(1-lambda)`, bounded by `|d|(1+|lambda|^N)/|1-lambda|`.
4. **Exact minimax (affine `Q=0`).** `m(lambda,d):=inf_{B in R} sup_{k>=0}|c_{2,k}-B|` equals
   `|d|/2` if `lambda>=0` (minimum at `B=B_eff+d/2`) and `|d|(1+|lambda|)/2` if `lambda<0` (minimum at `B=B_eff+d(1+lambda)/2`). The supremum includes the limit value `B_eff` (`k->infinity`); the minimizing `B` is the center of the interval hull of `{0} union {d lambda^k}`.
5. **Averaged constant (affine `Q=0`).** `sum_{k<N}|c_{2,k}-B_eff| = |d|(1-|lambda|^N)/(1-|lambda|)`, so if a tuned history satisfies `u_k>=h` for `k<N`, then `|sum_{k<N}(c_{2,k}-B_eff)/u_k| <= |d|/((1-|lambda|)h)`. This recovers `4/h` (block model) and `1/(2h)` (Gaussian model).
6. **Literal physical `(E1)` criterion.** Along exact-shooting histories with `u_k->infinity` at fixed `k`, physical `(E1)` with coefficient `B` holds for all `k` iff `c_{2,k}(delta_k)=B` for all `k`. Necessarily `B=B_eff` (take `k->infinity`). With `B=B_eff`, the condition is `d=d_2=0` when `lambda!=0` (from `k=0,1,2`), and `d+d_2=0` when `lambda=0` (the orbit is `delta_0,0,0,...`); in the affine case `Q=0` (`d_2=0`) it reduces to `d=0`, i.e. `delta_0=0` or `ell=0`. If the condition fails at some fixed `k_0`, then literal `(E1)` fails for every fixed `B`: the offending `B` is `B=B_eff` when `d lambda^{k_0}+d_2 lambda^{2k_0}!=0`, and any `B!=B_eff` already fails at sufficiently large `k` since `c_{2,k}->B_eff`. No choice of constants repairs it.
7. **Transient layer.** For stationary `c_2` with `D_0:=|ell(delta_0)|+|Q(delta_0,delta_0)|` and `C_r>0`, the scalar deviation `|c_{2,k}-c_2(0)| <= D_0 |lambda|^k` (because `|lambda|^{2k}<=|lambda|^k`) is absorbable into the remainder `C_r u_k^{-2}(1+log u_k)^M` for all `k>=k_*`, where
   ```
   k_* = max(0, ceil( [ log(D_0 u_0) - log C_r - M log(1+log U_*) ] / |log|lambda|| ));   (5.1)
   ```
   with `k_*=0` if `D_0=0`. The sufficient condition is `D_0 |lambda|^k u_k <= C_r(1+log u_k)^M`; using `u_k<=u_0` and `u_k>=U_*` gives (5.1). Since `D_0 <= C_{a,1}:=||ell||r/(1-|lambda|)+||Q||r^2/(1-|lambda|^2)` for `delta_0 in B_r` (`C_{a,1}` is the inherited primitive-bound constant), (5.1) is never worse than the inherited `C_{a,1}`-formula and can be strictly smaller.

*Proof.* (1) Direct substitution: `a(lambda delta)-a(delta) = -ell(lambda delta-delta)/(1-lambda) - Q(lambda^2 delta^2-delta^2)/(1-lambda^2) = ell(delta)+Q(delta,delta)`. (2) `c_{2,k}-B_eff = ell(lambda^k delta_0)+Q(lambda^k delta_0,lambda^k delta_0)=d lambda^k+d_2 lambda^{2k}`, and the geometric series converge since `|lambda|<1`; bounded partial sums force `B=B_eff` by dividing the `-N(B-B_eff)` term by `N` and letting `N->infinity`. (3) Geometric sum. (4) For `d!=0` the closure of `{d lambda^k : k>=0} union {0}` is the interval with endpoints `d` and `0` if `lambda>=0`, and the interval with endpoints `d` and `d lambda` if `lambda<0` (the endpoints are attained or approached, and all other values lie between: for `lambda>=0` the sequence is monotone; for `lambda<0` the odd-index values have sign opposite to `d` and magnitude `<=|d lambda|`, while even-index positive values lie between `0` and `d`). The Chebyshev radius of an interval is half its length, attained at its midpoint; this yields both formulas. If `d=0` both sides are zero. (5) Sum of geometric absolute values; divide by `u_k>=h`. (6) By the transient theorem of the prior corpus, `c_k(delta_k)=c_k(F^k delta_0)+O(1/u_k)`, so along exact shooting with `u_k->infinity` at fixed `k`, physical `(E1)` with fixed `B` forces `c_k(F^k delta_0)=B` for every `k`. Here `c_{2,k}-B_eff=d lambda^k+d_2 lambda^{2k}`; taking `k->infinity` forces `B=B_eff`. With `B=B_eff`, `d lambda^k+d_2 lambda^{2k}=0` for all `k` iff `d=d_2=0` when `lambda!=0` (use `k=0,1,2`: `d+d_2=0`, `d+d_2 lambda=0`, `d+d_2 lambda^2=0`, so `d_2 lambda(1-lambda)=0` and then `d=0`) and iff `d+d_2=0` when `lambda=0` (then the orbit is `delta_0,0,0,...`). In the affine case `Q=0` this is simply `d=0`. If `d lambda^{k_0}+d_2 lambda^{2k_0}!=0` for some `k_0`, then `B=B_eff` fails at `k_0`; any `B!=B_eff` fails at large `k` because `c_{2,k}->B_eff`. In either case at that fixed `k` the scaled residual ratio `|c_{2,k}-B|u_k/(1+log u_k)^M` diverges along exact shooting. (7) `|c_2(R_*+delta_k)-c_2(R_*)| <= D_0|lambda|^k`; the state-dependent difference `[c_2(R_*+delta_k)-c_2(R_*)]/u_k` is absorbed in `r_k` if `D_0|lambda|^k u_k <= C_r(1+log u_k)^M`; the sufficient condition with `u_k<=u_0` and `(1+log u_k)^M >= (1+log U_*)^M` gives (5.1). ∎

### 5.2 Realizations (exact model class)

1. **Block saturated model.** `R_{k+1}=R_k/2+1`, `R_*=2`, `c_2(R)=B_L-2+R = B_L+(R-2)`. Here `lambda=1/2`, `ell=1`, `delta_0=-2`, `d=-2`, `c_{2,k}-B_L=-2*(1/2)^k=-2^{1-k}` (`-2,-1,-1/2,...`), `a(delta)=-2delta`, `B_eff=B_L`. Partial sums `sum_{k<N}|c_{2,k}-B_L|=4(1-2^{-N})<4`; minimax `|d|/2=1` at `B=B_L-1`; averaged constant `4` (`4/h`). `delta_0=0` (centering `R_0=2`) gives `c_{2,k}≡B_L` and literal `(E1)` with `M=0`.
2. **Fixed-`theta` Gaussian model.** `M(theta,N,s)` Gaussian integration gives `c_2(R)=theta+NR+s`; with `N=1/4, s=1/20, R_*=1, theta=B_L-3/10`, `c_2(1)=B_L` and `c_2(R)=B_L+(R-1)/4`. Here `lambda=1/2`, `ell=1/4`, `delta_0=-1`, `d=-1/4`, `c_{2,k}-B_L=-2^{-(k+2)}` (`-1/4,-1/8,...`), `a(delta)=-delta/2`, `B_eff=B_L`; partial sums `sum_{k<N}|...|=(1/2)(1-2^{-N})<1/2`; minimax `|d|/2=1/8` at `B=B_L-1/8`; averaged constant `1/2` (`1/(2h)`). Note the two seed models have different minimax values (`1` vs `1/8`) because `|d|=2` vs `1/4`; both satisfy the general theorem.
3. **Negative `lambda` illustration.** `lambda=-1/2`, `ell=1`, `delta_0=1` gives `d=1`, `c_{2,k}-B_eff=(-1/2)^k`, `a(delta)=-(2/3)delta`, minimax `(1+|lambda|)/2=3/4` at `B=B_eff+1/4`, averaged constant `2`. This shows the sign-sensitive minimax formula; for `lambda<0` the naive `|d|/2` bound is false (e.g. `B=B_eff+1/2` would give `sup >= |-1/2-1/2|=1 > 1/2`).
4. **Transient layer.** With `lambda=1/2, D_0=2, u_0=3e9, C_r=1, U_*=10, M=0`: (5.1) gives `k_*=33` (barely fails at `k=32`: `2*2^{-32}*3e9=1.397>1`; holds at `33`: `0.698<=1`), whereas replacing `D_0` by `C_{a,1}=10/3` (`ell=1,Q=1,delta_0=-1,r=1`) gives `34`. For `M=32, U_*=2, u_0=200, D_0=2`: `(1+log 2)^32~2.08e7 >= 400`, so `k_*=0`, consistent with the corrected value in the dossier (not the superseded prose `55`).
5. **Literal `(E1)` ratios at `u=1e100, M=32`.** Block model at `k=0`: `|c_{2,0}-B_L|u/(1+log u)^32 = 2u/(...)=10^{24.65}`; Gaussian at `k=0`: `(1/4)u/(...)=10^{23.75}`; both unbounded along exact shooting, so no fixed `B` repairs physical `(E1)`.

## 6. Ledger change, conditional consumer statement, and scope

- **C12-L2 (abstract moving-CFN / `C_v` / `B` uniqueness):** upgraded from the inherited `C_v^{old}` and sketch `B` uniqueness to `C_v^{P2}=C_M min{B_A,B_B}` with full proof, repaired uniform margin, and explicit `B`-uniqueness bounds (4.1)/(4.3), plus an exact obstruction when `theta` decay is dropped. Label: `PROVED` in abstract scope; errata `ERRATUM`/`COUNTEREXAMPLE` in abstract scope.
- **C12-L5 (errata):** (i) invalid direction `u<=(4/3)v => u^{-2}<=(16/9)v^{-2}` and non-sharp factors `16/9, 2^M` (replaced by `25/16` and `kappa^M`); (ii) pointwise-at-`U_*` margin gap, repaired by `Phi(U_*)` or `U_*>=e^{M/2-1}`; (iii) explicit `theta`-decay necessity for `B` uniqueness.
- **C12-L7 (transient/saturated separator):** general real-`lambda` affine theorem with exact minimax (`|d|/2` for `lambda>=0`, `|d|(1+|lambda|)/2` for `lambda<0`), averaged constant `|d|/(1-|lambda|)`, sharp transient layer, and exact literal-`(E1)` criterion; both seed models are instances.
- **C12-L1/L3/L4:** no claim. The moving-CFN theorem still consumes a bounded moving coboundary `(H2)` (or, via the prior scalar criterion, bounded partial sums of `c_k(0)`).
- **Actual 4D SU(2) Wilson scope:** all actual-Wilson inputs remain `OPEN`: `(SI+)`/`(SI+)_as^32`/bounded moving coboundary for Wilson, the actual scalar sequence `b_k^0=c_{2,k}^0(R_*^G)` and `B_1`, `B_eff<=B_L`/`=B_L`, transient constancy `c_2(R_*^G-L^kR_*^G)≡B`, named Smith/Balaban readings, autonomy line-check, `E,(I1),(I2)`, UV transfer, and mass gap. Nothing here is a 4D Wilson theorem or a 4D Wilson counterexample.

## 7. Reproducibility

`python3 checks.py > checks.log` (pure Python 3 stdlib: `fractions`, `decimal`; deterministic; reads no files) gives **SUMMARY PASS=57 FAIL=0 TOTAL=57**. The script implements a certified rational enclosure engine: `pi` via Machin's formula with alternating arctan series; `log q` via reduction to `[1,2)` and the positive `atanh` series with a rigorous geometric tail bound; all rational tests involving `log` use these brackets (no floating-point inequality is used for certified PASS lines). Sections:

- **S0 (19 checks):** constants `A_L(13),B_L(13),A_L(3),B_L(3)`, exact `gamma_2=51/121`, `c_*!=0.058`; `kappa=1.4038675...`; `C_M(0)=C_M(1)=25/16`, `C_M(2)=1.9708`; `kappa^32 in [51812.7,51812.7]` vs `(16/9)2^32=7.635e9`; invalid-direction counterexample `u=1/2,v=1`; sharp `25/16` and `kappa` points; inherited rational point `478/675 -> 77/384`; `M=32` control tuple `9.1626e9 -> 8.3199e4` (ratio `9.08e-6`); dominance `C_v^{P2}<=C_v^{old}` for `M=0,1,2,3,32`.
- **S1 (5 checks):** exact residual identity (1.1) on five rational tuples; local bound at the rational test point (`|e|=0.016079 <= new 0.043472 <= old 0.119711`); 96 exact rational random admissible tuples at `M=0,2` and 14 certified random tuples at `M=32` (`U=2^100`) verifying `|e|<=C_v^{P2}v^{-2}(1+log v)^M` and the step bounds.
- **S2 (10 checks):** pointwise-margin counterexample including the globally periodic bounded coboundary, certified `r_0` bound using `log 2` bracket, `beta_1`/`u_1` failure, `Phi` peak formula, and the repaired margin.
- **S3 (10 checks):** exact two-coboundary difference identity; harmonic majorant `K_M` samples; integral bounds; quantitative uniqueness decay at `M=0`; `O((log N)^{M+1}/N)` bound at `N=1e100`; `theta`-decay failure counterexample; Cesaro mean convergence.
- **S4 (12 checks):** exact minimax for `lambda>=0` and `lambda<0`; geometric partial sums and nonzero-shift divergence; averaged absolute sums; stationary primitive for all sampled `lambda` (including negative and zero); block and Gaussian model sequences, minimax, averaged constants; centered restoration; transient layer `33` vs `34` and `k_*=0` at `M=32,u_0=200`; literal `(E1)` residual ratios.
- **S5 (1 scope guard):** explicit actual-Wilson `OPEN` assertion.

All exact identities and rational inequalities are certified by `Fraction` arithmetic; numerical displays are high-precision `Decimal` (`prec=80`) sanity values only.

## 8. Limits and credits

- **Actual 4D SU(2) Wilson status:** unchanged `OPEN` for literal L10, `(E1)`, `(SI+)`/bounded moving coboundary, actual `B_eff<=B_L`/`=B_L`, transient centering, named Smith/Balaban readings, `E,(I1),(I2)`, UV transfer, and mass gap. The counterexamples in Sections 3-5 are abstract/model-class statements, not 4D Wilson counterexamples.
- **Credits (context only; no new external input):** inherited internal C17/C12 corpus (moving-coboundary CFN, scalar reduction, saturated/Gaussian model computations); Smith Zenodo record 24094979 (CC-BY-4.0; unrefereed, conditional Hypothesis 10.16 still open); Balaban 1982/1984-88 RG papers (print inputs unverified). No external unlicensed material was copied; no new external source is used to discharge any Wilson input.

## 9. Verdict table

| Claim | Label |
|---|---|
| Improved moving-CFN constant `C_v^{P2}=C_M min{B_A,B_B}`, `C_M=max(25/16,kappa^M)`, proof and dominance `<=C_v^{old}` | `PROVED` (abstract moving-CFN class) |
| Direction error `u<=(4/3)v => u^{-2}<=(16/9)v^{-2}`, non-sharp `16/9,2^M`; true sharp factors `(v/u)^2<=25/16`, log ratio `<=kappa` | `ERRATUM` + exact algebra (abstract) |
| Pointwise-at-`U_*` margin does not imply `beta in [A/2,3A/2]`, `u_{k+1}>=u_k/2`; explicit periodic-coboundary data | `ERRATUM` + `COUNTEREXAMPLE` (abstract) |
| Repaired uniform margin `C_c/U_*+C_r Phi(U_*)<=A/2`; all constants survive | `PROVED` (abstract) |
| Quantitative `B` uniqueness (4.1),(4.3), Cesaro mean; failure if `theta` decay dropped | `PROVED` (abstract) + `COUNTEREXAMPLE` (abstract) |
| General `lambda`-affine transient/saturated theorem (exact primitive, minimax, averaged constant, transient layer, literal-`(E1)` criterion); block and Gaussian realizations | `PROVED` (model class); finite numerical displays `NUMERICAL` |
| Actual 4D SU(2) Wilson literal L10, `(E1)`, `(SI+)`, `B_eff<=B_L`/`=B_L`, mass gap | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
