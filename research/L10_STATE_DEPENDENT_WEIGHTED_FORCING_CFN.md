# State-dependent weighted forcing, the sharp stationary-modulus frontier, and the forced-Fatou terminal shift for literal L10 / (E1)

## Result card

- **Theorem 1 (pathwise state-dependent weighted-forcing CFN; PROVED, abstract).** In the Banach-chart normal form with bounded leading primitive `alpha_k`, moving coboundary `a_k` for the baseline coefficient `c_k`, tail contraction `F_k`, and arbitrary signed state-dependent forcing `epsilon_k(delta)`, assume the pathwise weighted bound `S_0=0`, `S_{k+1}=S_k-epsilon_k(delta_k)/u_k`, `sup_k|S_k|<=F_w`. Set `v_k^0=u_k+alpha_k+a_k(delta_k)/u_k`, `w_k=v_k^0-S_k`. Under explicit threshold/margin conditions, `w_{k+1}=w_k-A-B/w_k+e_k^w`, with exact identity `e_k^w=e_k^0+B S_k/(w_k v_k^0)` and
  `|e_k^w|<=C_w(M) w_k^{-2}(1+log w_k)^M`,
  `C_w(M)=4 C_{v,0}(M)(1+log(3/2))^M+2|B|F_w`,
  `C_{v,0}(M)=4[2D_0K_w+4|B|(K_w+Delta_0)+2^M(C_r+2C_theta)]`,
  `K_w=A+2E+C_c/U_*+2F_w+C_r U_*^{-2}(1+log U_*)^M`, `D_0=C_a+C_c`, `Delta_0=E+C_a`. Valid for every fixed `M>=0`, in particular `M=20` and `M=32`; `B` is unique. No sign assumption on `epsilon_k` is used.
- **Theorem 2 (stationary continuous state forcing and the weighted harmonic frontier; PROVED, abstract/model).** For continuous stationary `g:B_r->R` with `g(0)=0`, contraction `F` (`Lip(F)<=rho<1`), and `a_k=sup_{|delta|<=r}|g(F^k delta)|<=omega(rho^k r)`, uniform pathwise weighted control follows from `sup_N W_N(a)<infinity`, `W_N(a)=sum_{k<N}a_k/(h+a(N-1-k))`, with exact dyadic comparison `D_N<=W_N<=2D_N`. Explicit models: `g_rat(2^{-n})=1/(n+1)` gives `W_N->0`; critical `g_crit(2^{-n})=1/ln(n+e)` gives `W_N->1/A` (nonzero); super-critical `g_bad(2^{-n})=1/(1+ln ln(n+10))` gives `W_N->infinity`.
- **Theorem 3 (super-critical stationary continuous separator; COUNTEREXAMPLE in the stated model class).** `g_bad` is continuous, bounded, stationary, `g_bad(0)=0`; the total coefficient `c(0)+g_bad` satisfies exact step-homogeneity and the scalar condition `(C_const)` with `M=0` at the origin, yet along `F(delta)=delta/2`, `delta_0=1`, the coarse two-sided normal-form window fails: the forced orbit either leaves the tube or has unbounded terminal deviation. Thus "only the scalar origin sequence `b_k=c_k(0)` matters" is false for merely continuous state dependence even at the coarse T1/T2 level. The critical and super-critical models have no bounded moving primitive for any coefficient `B`, while `g_crit` still keeps the coarse window with a nonzero terminal shift.
- **Theorem 4 (forced-Fatou terminal shift and sharp `alpha=1` boundary; PROVED, abstract/model).** For `v_{k+1}=v_k-A-(B+delta_k)/v_k`, `B>=0`, tuned `Psi_B(v_0)=Psi_B(h)+N`, on any tube `v_k>=U_*`,
  `Psi_B(v_N)-Psi_B(h)=-(1/A)sum_{k<N}delta_k/v_k+R_N`, `|R_N|<=E_*=C_B*8*pi^2/(27A^2)`, `C_B=B(B+1)/A^2+3B/2`.
  For bounded-sign or state-dependent tube-uniform forcing `|delta_k|<=c/ln(k+e)`, monotonicity squeezes the orbit between the extremal sequences `+-c/ln(k+e)`, giving sharp terminal-shift magnitude `c/A+O(1/h)`, attained by the all-positive sequence. A scalar-at-origin bound alone fails (`g_bad`).

**Scope.** All statements are exact abstract difference-equation theorems or explicit stationary continuous one-dimensional model-class constructions. No actual 4D SU(2) Wilson input is discharged: literal L10, (E1), (SI+)/moving boundary, `ML_W`, scalar `b_k^0=c_{2,k}^0(R_*^G)`, `B_eff<=B_L`/`=B_L`, transient centering, named Smith/Balaban readings, and mass gap remain OPEN. No model-class result is presented as a 4D Wilson theorem or counterexample.

**Constants.** Inherited `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11 pi^2)`; row-sum exponent `M(a)=4a+8` (`a=3 -> M=20`, crude `a=6 -> M=32`). Benchmark exact (`M=0`, tuple below): `C_{v,0}=140669/62500`, `C_w=562801/62500`. Numerical formula displays for the same tuple (not threshold-admissible at `U_*=10` for `M>0`): `C_w(20)~2.802785e10`, `C_w(32)~2.621668e18`.

**Reproducibility.** Pure Python 3 standard-library `checks.py`, deterministic, reads no files: **112 PASS / 0 FAIL**. Sections cover exact rational shifted identities, threshold/orbit bounds, stationary modulus limits, forced-Fatou identity/error, monotonicity squeeze, and corruption controls.

---

## 1. Setup and inherited dictionary

Let `E` be a real Banach space, `B_r` its closed `r`-ball, `A=A_L>0`, `B in R`, `M in N_0`, `0<rho<1`, `u_k=g_k^{-2}=beta_W=4x`, `u_{k+1}=u_k-beta_{k+1}`. Prior internal work (archived Campaign C17/C12 corpus) supplies the scalar/Dini reduction and non-Dini counterexamples, multi-scale weighted forcing with constants `C_v,C_w`, the two-scale `(M0)-(M3)` normal form, accumulated-residual Fatou comparison with sign/Abel repairs, and the boundary/necessity findings. The present report addresses the remaining state-dependent forcing opening: signed/state-dependent weighted forcing absorption, the sharp continuous-modulus boundary at which the coarse window fails, the `alpha=1` terminal shift `c/A`, and the `M=20` vs `M=32` currency.

---

## 2. Theorem 1 - state-dependent weighted-forcing CFN

Assume on a tube `u_k>=U_*`, `delta_k in B_r`, `0<=k<=N`:

- (M0) `b_k=A+eta_k`, `alpha_0=0`, `alpha_{k+1}-alpha_k=eta_k`, `sup_k|alpha_k|<=E`.
- (M1_sigma) `beta_{k+1}=b_k+[c_k(delta_k)+epsilon_k(delta_k)]/u_k+r_k`, `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`, `|c_k|<=C_c`, `epsilon_k` arbitrary state-dependent forcing.
- (M2) `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `F_k(0)=0`, `Lip(F_k)<=rho<1`, `sup||Psi_k||<=C_psi/u_k`, `rho r+C_psi/U_*<=r`, `delta_0 in B_r`.
- (M3) `a_{k+1}(F_k delta+Psi_k(delta))-a_k(delta)=c_k(delta)-B+theta_k(delta)`, `sup|a_k|<=C_a`, `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M` (no `a_k(0)=0` normalization).
- (H-wt-st) `S_0=0`, `S_{k+1}=S_k-epsilon_k(delta_k)/u_k`, `sup_{0<=k<=N}|S_k|<=F_w`.

Put `Delta_0=E+C_a`, `D_0=C_a+C_c`, `K_w=A+2E+C_c/U_*+2F_w+C_r U_*^{-2}(1+log U_*)^M`, `v_k^0=u_k+alpha_k+a_k(delta_k)/u_k`, `w_k=v_k^0-S_k`. Under
```
U_* >= max(1,4E,4C_a,4Delta_0,4(Delta_0+F_w),4F_w,3A,2K_w),
2E + C_c/U_* + 2F_w + C_r U_*^{-2}(1+log U_*)^M <= A/2,
```
one has `w_k in [3u_k/4,5u_k/4]`, `|w_k-u_k|<=Delta_0+F_w`, `|v_k^0-w_k|<=F_w`, and
```
w_{k+1}=w_k-A-B/w_k+e_k^w,   |e_k^w|<=C_w(M) w_k^{-2}(1+log w_k)^M,
C_w(M)=4 C_{v,0}(M)(1+log(3/2))^M+2|B|F_w,
C_{v,0}(M)=4[2D_0K_w+4|B|(K_w+Delta_0)+2^M(C_r+2C_theta)].
```
*Proof.* Margin gives `beta_{k+1} in [A/2,3A/2]` and `u_{k+1}>=u_k/2`; `|v_k^0-u_k|<=Delta_0<=U_*/4<=u_k/4`. With `e_k^0=B(1/v_k^0-1/u_{k+1})+(a_k+c_k)(1/u_{k+1}-1/u_k)+theta_k/u_{k+1}-r_k`, substitution yields `v_{k+1}^0-v_k^0+A+B/v_k^0=e_k^0-epsilon_k/u_k`. Subtracting the `S` recursion gives `w_{k+1}=w_k-A-B/v_k^0+e_k^0`, hence
`w_{k+1}-w_k+A+B/w_k=e_k^0+B S_k/(w_k v_k^0)`.
Bounding each term with `u_{k+1},v_k^0>=u_k/2` and converting `u_k<=2v_k^0`, `v_k^0 in [w_k/2,3w_k/2]`, `1+log v_k^0<=(1+log(3/2))(1+log w_k)` yields the displayed `C_w(M)`. `B` uniqueness is inherited from the moving-coboundary theorem. The formula is valid for every fixed `M>=0`; nothing requires `M=32`, so the `M=20` row-sum currency is covered with exact constants.

---

## 3. Stationary continuous state forcing and weighted harmonic convolution

For continuous `g:B_r->R` with `g(0)=0`, modulus `omega(t)=sup_{||delta||<=t}|g(delta)|`, `a_k=omega(rho^k r)`, contraction `F`, and a linear tube `u_k>=h+a(N-1-k)`, define
```
W_N^{h,a}(a)=sum_{k=0}^{N-1} a_k/(h+a(N-1-k)).
```
Then `|sum_{k<N}g(delta_k)/u_k|<=W_N^{h,a}(a)`. For nonincreasing `a_k>=0`, the exact dyadic comparison of the prior scalar frontier lifts verbatim:
```
D_N:=a_{N-1}/h + sum_{j>=1} [sum_{m in [2^{j-1},min(2^j,N))} a_{N-1-m}]/(h+a 2^j),
D_N <= W_N^{h,a}(a) <= 2 D_N.
```
Thus boundedness of the weighted harmonic convolution (equivalently `D_N`) is the sharp sufficient condition for `(H-wt-st)` and the coarse window when the state dependence is stationary continuous.

Define three continuous, bounded, nondecreasing piecewise-linear functions on `[0,1]`, extended evenly, with `g(0)=0` and dyadic values
```
g_rat(2^{-n})=1/(n+1),    g_crit(2^{-n})=1/ln(n+e),    g_bad(2^{-n})=1/(1+ln ln(n+10)).
```
Take `F(delta)=delta/2`, `delta_0=1`, `delta_k=2^{-k}`. Then:
1. `g_rat`: `W_N -> 0`; unweighted partial sums are harmonic and diverge, so no bounded moving primitive exists for any `B`.
2. `g_crit`: `W_N -> 1/A` (nonzero); unweighted partial sums `sum_{n<N}1/ln(n+e)` diverge, so again no bounded moving primitive exists for any `B`. The coarse window nevertheless holds with terminal shift `1/A`.
3. `g_bad`: `W_N >= a_{floor(N/2)}*(1/A)log(1+AN/(2h)) ~ (1/A)log N/ln ln N -> infinity`; the coarse window fails (Section 4).

*Proof of the limits.* For `g_crit`, write `m=N-1-k`: for `m<=N/2` the logarithm lies in `[ln(N/2+e),ln(N+e)]` and `sum_{m<=N/2}1/(h+Am)=(1/A)(ln N+O(1))`, contributing `1/A+o(1)`; for `m>N/2`, `k=N-1-m<N/2`, denominator `>=h+AN/2`, and `sum_{k<=N/2}1/ln(k+e)=o(N)` (split at `sqrt N`), contributing `o(1)`. For `g_rat` the two halves are `O(log N/N)`. For `g_bad`, for `m<=N/2` one has `N-1-m>=N/2`, so `a_{N-1-m}>=a_{N/2}`, giving the displayed harmonic lower bound. The absence of a bounded moving primitive follows by iterating `A_N(2^{-N})=A_0(1)+sum_{j<N}(a_j-B)`: the sum diverges (or linearithmic) and any nonzero `B` adds linear drift.

---

## 4. Forced-Fatou identity and sharp `alpha=1` terminal shift

**Lemma.** Let `A>0`, `B>=0`, `U_*>=max(6A,4B/A,4,4/A,2(B+1)/A)`, `h>=U_*`, `|delta_k|<=1`, and `v_{k+1}=v_k-A-(B+delta_k)/v_k` with tuned `Psi_B(v_0)=Psi_B(h)+N`, `Psi_B(v)=v/A-(B/A^2)log v`. On any tube `v_k>=U_*`,
```
Psi_B(v_N)-Psi_B(h)=-(1/A)sum_{k<N}delta_k/v_k+R_N,
|R_N|<=E_*:=C_B*8*pi^2/(27A^2),   C_B=B(B+1)/A^2+3B/2.
```
*Proof.* With `d_k=A+(B+delta_k)/v_k`, `x_k=d_k/v_k in [3A/(4v_k),3A/(2v_k)]` and `x_k<=1/4`,
`Psi_B(v_k)-Psi_B(v_{k+1})=d_k/A+(B/A^2)log(1-x_k)=1+delta_k/(Av_k)+r_k`,
where `|r_k|<=C_B/v_k^2` (the `1/v_k` terms cancel; `|B+delta_k|<=B+1`). Summing and using `v_{N-m}>=U_*+(3A/4)m` gives `sum v_k^{-2}<=8pi^2/(27A^2)`. ∎

Consequences:
- If `sum_{k<N}delta_k/v_k -> infinity` (nonnegative forcing, e.g. `g_bad`), the right side tends to `-infinity`; no fixed two-sided window is possible. This is the coarse obstruction for `g_bad` with baseline `B`; the scalar origin sequence `c(0)` is constant and satisfies `(C_const)` with `M=0`.
- For bounded-sign or state-dependent forcing with tube-uniform envelope `|delta_k|<=c/ln(k+e)` and `B>=0`, `U_*^2>B+1`, the map `T_delta(v)=v-A-(B+delta)/v` is increasing in `v` and decreasing in `delta` on the tube. Comparing with the two extremal sequences `+-c/ln(k+e)` gives `|v_N-h|<=c/A+O(1/h)+o(1)`; the all-positive sequence attains `-c/A+O(1/h)`. Hence the `alpha=1` shift `c/A` remains sharp for bounded-sign and tube-uniform state-dependent forcing. A scalar-origin bound alone is insufficient (`g_bad`).
- For `B=0`, `Psi_0(v)=v/A` is linear and the identity is exact: `v_N-h=-sum_{k<N}delta_k/v_k`.

---

## 5. Consequences and scope

The three stationary moduli establish a strict hierarchy:
1. Ordinary Dini (`sum a_k<infinity`): bounded moving primitive, coarse window, exact scalar reduction.
2. Weighted harmonic finite (`sup_N W_N<infinity`, e.g. `g_rat`, `g_crit`): coarse window survives, but no bounded moving primitive exists and the terminal shift can be nonzero (`1/A` at the critical `1/ln(k+e)`).
3. Weighted harmonic divergent (`g_bad`): even the coarse two-sided window fails despite `g_bad(0)=0`, continuity, stationarity, exact `(SI+)` for the total coefficient, and scalar `(C_const)` with `M=0`.

Thus a minimal local lemma for the coarse targets needs the pathwise/state-control clause `(H-wt-st)` (or the weighted harmonic/dyadic bound for stationary continuous state dependence), not only a scalar origin condition. For literal fixed-coordinate `(E1)`, the pointwise order clause and transient centering remain additionally necessary. All actual 4D SU(2) Wilson leaves (`ML_W`, scalar sequence `b_k^0`, `B_eff<=B_L`/`=B_L`, transient centering, named readings, mass gap) remain OPEN.

---

## 6. Reproducible checks

Pure Python 3 stdlib, deterministic, no file reads: **112 PASS / 0 FAIL**.
- Exact rational (`Fraction`) checks: shifted identity and forced recursion on three signed state-dependent rational orbits; exact threshold/margin and rational orbit with all `|e_k^w|w_k^2<=C_w`; exact `M=0` constants `C_{v,0}=140669/62500`, `C_w=562801/62500`; exact `B=0` telescoping and monotonicity squeeze; corruption controls.
- 80-digit `Decimal` numerical diagnostics: `W_N` limits for `1/(n+1)` (`->0`), `1/ln(k+e)` (`->1/A` from below), `1/(1+ln ln(k+10))` (grows past `2` at `N=10^4`, beating harmonic lower bound); forced-Fatou identity for `B=1/10` with `|R_N|<=E_*`; `M=20` vs `M=32` constant display.

Credits: prior internal Campaign C17/C12 corpus for the seed scalar/Dini, weighted-forcing and forced-Fatou identities; external context only (no proof input) Smith Zenodo 24094979 (CC-BY-4.0, unrefereed, conditional), Balaban 1982/1984-88 RG papers, an external public claim package commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only), Shoal issues #8/#11, and lower-dimensional comparators (Goldstein-Guevara QED3; Francescato 3D SU(2)). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
