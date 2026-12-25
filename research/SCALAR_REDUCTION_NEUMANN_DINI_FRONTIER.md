# Exact Neumann-Dini frontier for scalar reduction: nonautonomous contraction, Dini moduli, and sharp counterexamples

## Integrator card

- **Exact claims and labels.**
  1. **Theorem 1 (exact scalar-reduction frontier; `PROVED`, abstract difference-equation class).** For `c_k(delta)=b_k+tilde c_k(delta)`, `tilde c_k(0)=0`, `L_k:=Lip(tilde c_k)<infinity`, `F_k(0)=0`, `F_k:B_r->B_r`, `rho_k:=Lip(F_k)<=1`, `P_{k,n}:=prod_{j=0}^{n-1}rho_{k+j}`, put `D:=sup_{k>=0}sum_{n>=0}L_{k+n}P_{k,n}`. If `D<infinity`, the canonical state primitive `a_k^*(delta)=-sum_{n>=0}tilde c_{k+n}(F_{k+n-1} o ... o F_k delta)` converges absolutely and uniformly on `B_r`, satisfies `a_k^*(0)=0`, `||a_k^*||_inf<=rD`, `Lip(a_k^*)<=D`, `a_{k+1}^*(F_k delta)-a_k^*(delta)=tilde c_k(delta)`, and with `O(1/u)` generation `||Psi_k||<=C_psi/u_k` its mismatch obeys `|theta_k^*|<=D C_psi/u_k`. Hence bounded moving-coboundary scalar reduction holds for every `b_k` with bounded centered partial sums, with explicit `C_A<=M_0+rD`, `L_A<=D`, `C_theta=DC_psi` (log budget `M=0`). Conversely, in the uniform-in-coupling class, existence of a bounded Lipschitz moving primitive forces bounded centered scalar partial sums and an exact bounded Lipschitz state coboundary. Constants `D`, `rD`, `DC_psi` are sharp (exact linear model).
  2. **Theorem 2 (sharp failure at `D=infinity`; `PROVED` abstract necessity + `COUNTEREXAMPLE` in the stated model class).** If `rho_k in (0,1]`, `L_k>=0`, `sup_k L_k<infinity` and `D=infinity`, then on `E=R` the linear model `F_k(delta)=rho_k delta`, `Psi_k=0`, `c_k(delta)=L_k delta` has `b_k=c_k(0)=0` identically and admits **no** bounded moving primitive for any `B` (exact or with the uniform-in-coupling tolerance). Explicit rational models: (a) harmonic contraction `rho_k=(k+1)/(k+2)`, `L_k=1`, every step strictly contractive and every forward orbit `->0`, yet `D=infinity` and `c_k(delta)=delta` fails; (b) algebraic approach `rho_k=1-c/(k+2)` fails for every `c>0`; at `c=2`, every start time has finite future sum `k+1`, but the sup over start times is infinite; (c) conversely, the alternating neutral/halving model `rho_k=1` (even), `1/2` (odd), `L_k=1` has `Lip(F_k)=1` on infinitely many steps yet `D=4<infinity`, with exact bounded primitive `a_even=-4 delta`, `a_odd=-3 delta`. Thus `D<infinity` is the exact frontier, strictly weaker than uniform contraction and strictly stronger than pointwise contraction.
  3. **Theorem 3 (Dini-modulus frontier and log-budget rate; `PROVED` abstract + `COUNTEREXAMPLE` model class).** Replacing `L_k` by moduli `omega_k` gives the exact state-coboundary criterion `D_omega:=sup_k sum_n omega_{k+n}(P_{k,n}r)<infinity`. With generation `Psi_k`, the mismatch is bounded by the composed modulus `Omega_{k+1}(C_psi/u_k)`, `Omega_k(t):=sum_n omega_{k+n}(P_{k,n}t)`. In particular, log-Lipschitz state modulus `omega_k(t)<=C_0 t(1+log(1/t))^M` yields `Omega_k(t)<=C_M t(1+log(1/t))^M`, so it fits the same `M`-log remainder budget at rate `O(u^{-1}(1+log u)^M)`; `M=0` recovers the sharp Lipschitz constant. Sharpness: for uniform `rho=1/2`, the bounded continuous `c_k(delta)=g(delta)`, `g(0)=0`, `g(t)=1/(1+log_2(1/t))`, has `g(2^{-n})=1/(n+1)`, Dini sum divergent, `b_k=0`, and no bounded primitive. Holder `t^alpha` (`0<alpha<1`) has finite Dini sum but `Omega(t)~t^alpha`, exceeding every `t(1+log(1/t))^M`; hence it gives an exact state coboundary that does **not** meet the fixed-`M` log budget via the canonical primitive.
  4. **Rate/forcing frontiers.** Prior scalar rate thresholds (`u^{-alpha}(1+log u)^beta` absorbed at budget `M` iff `alpha>1` or `alpha=1,beta<=M`) and forcing thresholds (`(1+log(k+e))^{-alpha}` coarse-bounded iff `alpha>=1`; coupling-rate integral `integral omega(v)/v dv<infinity` for coarse and `omega(v)=O((log v)^M/v)` for pointwise residual) are unchanged and rechecked numerically; the new contribution is the exact state-side frontier `D<infinity` and the modulus/log-budget trade `M_state<=M_remainder`.
- **Scope:** exact abstract difference-equation/cohomology theorems in the same setting as the prior scalar-reduction theorem, plus exact finite-dimensional/rational model-class counterexamples. **No actual 4D SU(2) Wilson statement is proved or refuted**: actual-Wilson `b_k^0=c_{2,k}^0(R_*^G)`, `(SI+)`/`(SI+)_as^{32}` or bounded moving coboundary, `B_eff<=B_L`/`=B_L`, transient centering, literal L10/`(E1)`, and mass gap remain `OPEN`.
- **Constants:** `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `c_*/c_G^2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11 pi^2)`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; model constants `D=4` and `D=3` (alternating), `Lip=8` with `8/3,5/3` (nonlinear check), `sum_n P_{k,n}=k+1` exactly at `rho_k=k/(k+2)`, log-budget `M=32` in the Smith route.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, reads no files; **54 PASS / 0 FAIL**).
- **One-line public summary:** In the bounded-Lipschitz class, the state-dependent part of the one-step coefficient is an automatic bounded moving coboundary exactly when the backward Neumann-Dini budget `D=sup_k sum_n L_{k+n} prod rho_j` is finite; outside it explicit rational models with identically constant scalar term break scalar reduction, and a Dini/log-Lipschitz modulus governs the rate budget.
- **Opening exploited:** the prior scalar-reduction theorem proved by a canonical geometric series under uniform contraction `Lip(F_k)<=rho<1` and uniform Lipschitz `sup_k Lip(c_k)<infinity`, whose exact boundary (uniform contraction versus summability; Lipschitz versus modulus; log-budget cost under `O(1/u)` generation) was left open, and whose minimality witnesses did not isolate failure with constant scalar term `b_k`.
- **Ledger item moved:** **C12-L3** (scalar reduction: only `b_k=c_{2,k}(R_*^G)` matters; rate/forcing frontiers): abstract scalar-reduction status is upgraded from "PROVED under uniform contraction" to "PROVED exact iff `D<infinity`" with sharp constants, exact boundary counterexamples, and the state-modulus/log-budget frontier; actual-Wilson `b_k^0` remains `OPEN`. Proposed verdict-card entry: `C12-L3 | scalar reduction exact Dini-Neumann iff D<infinity>; sharp boundary counterexamples; state-modulus log-budget frontier | PROVED abstract + COUNTEREXAMPLE model class; OPEN actual Wilson`.

---

## 1. Setting and notation

Let `E` be a real Banach space, `B_r={delta in E: ||delta||<=r}` with `r>0`, and let `k in N={0,1,2,...}`. Assume:

- `F_k:B_r->B_r`, `F_k(0)=0`, `rho_k:=Lip(F_k) in [0,1]`, `P_{k,0}:=1`, `P_{k,n}:=prod_{j=0}^{n-1}rho_{k+j}` for `n>=1`. Then `F_{k+n-1} o ... o F_k(0)=0` and `Lip(F_{k+n-1} o ... o F_k)<=P_{k,n}`.
- `c_k(delta)=b_k+tilde c_k(delta)`, `tilde c_k(0)=0`, `L_k:=Lip(tilde c_k)<infinity`, `sup_k L_k<infinity`; `b_k in R`.
- Tail generation `Psi_k:B_r->E` with `F_k(delta)+Psi_k(delta) in B_r` and `||Psi_k(delta)||<=C_psi/u_k` for `u_k>=U_*>0`.
- A bounded moving primitive with coefficient `B in R` means bounded Lipschitz `A_k:B_r->R` with `sup_k sup|A_k|<=C_A`, `Lip(A_k)<=L_A`, and errors `theta_k` satisfying
  `A_{k+1}(F_k delta+Psi_k(delta))-A_k(delta)=c_k(delta)-B+theta_k(delta)`, `|theta_k(delta)|<=C_theta u_k^{-1}(1+log u_k)^M`.
  The **uniform-in-coupling** class (the class in which the prior scalar-reduction theorem is stated and in which actual-Wilson histories lie) requires this identity for every admitted tuple `(u_k,delta)` with `u_k>=U_*`, the functions `A_k,c_k,F_k` being independent of `u`.

Define the **Neumann-Dini budget**
```
D_m := sum_{n>=0} L_{m+n} P_{m,n},     D := sup_{m>=0} D_m in [0,infinity].
```
The prior theorem assumed `rho_k<=rho<1` for all `k`; then `D<=L_c/(1-rho)`. No uniform `rho<1` is assumed below.

## 2. Theorem 1 - exact scalar-reduction frontier

**Theorem 1 (`PROVED`, abstract).** In the setting above, if `D<infinity`, then:

1. For every `k`, the series
   ```
   a_k^*(delta) := - sum_{n>=0} tilde c_{k+n}(F_{k+n-1} o ... o F_k delta)
   ```
   converges absolutely and uniformly on `B_r`, and
   ```
   a_k^*(0)=0,   sup_{delta in B_r}|a_k^*(delta)| <= r D_k <= r D,   Lip(a_k^*) <= D_k <= D,
   ```
   ```
   a_{k+1}^*(F_k delta) - a_k^*(delta) = tilde c_k(delta)   for all k>=0, delta in B_r.
   ```
2. With generation, define `theta_k^*(delta):=a_{k+1}^*(F_k delta+Psi_k(delta))-a_{k+1}^*(F_k delta)`. Then
   `sup_{B_r}|theta_k^*| <= D_{k+1} C_psi/u_k <= D C_psi/u_k`.
3. Let `S_N:=sum_{j<N}(b_j-B)` with `M_0:=sup_N|S_N|<infinity`. Then `A_k:=S_k+a_k^*` (`S_0=0`) is a bounded moving primitive with
   ```
   sup_k sup_{B_r}|A_k| <= M_0+rD,     sup_k Lip(A_k) <= D,     |theta_k^*| <= D C_psi u_k^{-1} (1+log u_k)^M
   ```
   for every `M>=0`.
4. Conversely, in the uniform-in-coupling class, if a bounded Lipschitz moving primitive `(A_k,B)` exists with any tolerance `|theta_k(delta)|<=C_theta u_k^{-1}(1+log u_k)^M` and `C_A:=sup_k sup|A_k|<infinity`, then the scalar centered partial sums are bounded with `M_0<=2C_A`; moreover `A_k-A_k(0)` is an exact bounded Lipschitz coboundary for `tilde c_k`.

**Proof.**

(1) For `delta in B_r`, `|tilde c_{k+n}(F_{k+n-1} o ... o F_k delta)| = |tilde c_{k+n}(F_{k,n}delta)-tilde c_{k+n}(0)| <= L_{k+n}P_{k,n}||delta|| <= L_{k+n}P_{k,n}r`. Summing gives absolute convergence and `sup|a_k^*|<=rD_k`; for `delta,delta' in B_r`, each term is Lipschitz with constant `L_{k+n}P_{k,n}`, so `Lip(a_k^*)<=D_k`. Reindexing: the `n`-th term of `a_{k+1}^*(F_k delta)` equals the `(n+1)`-st term of `a_k^*(delta)` (with `tilde c_{k+n+1}(F_{k+n} o ... o F_k delta)`), and the unpaired `n=0` term of `a_k^*(delta)` is `-tilde c_k(delta)`, giving `a_{k+1}^*(F_k delta)-a_k^*(delta)=tilde c_k(delta)`.

(2) `|theta_k^*(delta)|<=Lip(a_{k+1}^*)||Psi_k(delta)||<=D_{k+1}C_psi/u_k`.

(3) `A_{k+1}(F_k delta+Psi_k(delta))-A_k(delta) = (S_{k+1}-S_k)+tilde c_k(delta)+theta_k^*(delta) = c_k(delta)-B+theta_k^*(delta)`, with `S_{k+1}-S_k=b_k-B`. The bounds follow from (1)-(2) and `|S_k|<=M_0`.

(4) Fix `k,delta`. The identity holds for every `u_k>=U_*` with the same `A_k,F_k,tilde c_k,b_k,B`; `theta_k(delta)->0` and `Psi_k(delta)->0` as `u_k->infinity`, and `A_{k+1}` is continuous. Passing to the limit gives the exact equation `A_{k+1}(F_k delta)-A_k(delta)=c_k(delta)-B`. At `delta=0` (using `F_k(0)=0`) this is `A_{k+1}(0)-A_k(0)=b_k-B`. Summing, `|S_N|=|A_N(0)-A_0(0)|<=2C_A`. Subtract the value at `0`: with `a_k:=A_k-A_k(0)`, `a_k(0)=0`, `Lip(a_k)=Lip(A_k)`, and `a_{k+1}(F_k delta)-a_k(delta)=tilde c_k(delta)`. `square`

**Corollary 1.1 (recovery and strict strengthening of the prior Lipschitz theorem).** If `Lip(F_k)<=rho<1` and `L_k<=L_c`, then `D<=L_c/(1-rho)` and Theorem 1 gives the prior constants `C_A=M_0+L_c r/(1-rho)`, `L_A=L_c/(1-rho)`, `C_theta=(L_c/(1-rho))C_psi` (with `rho=0` interpreted as `rho<=rho<1`). The hypothesis is strictly weaker: the alternating model of Theorem 2(c) has `Lip(F_k)=1` infinitely often and `D=4<infinity`.

**Sharpness of the constants.** Take `E=R`, `F_k(delta)=rho_k delta`, `tilde c_k(delta)=L_k delta` with `L_k>=0`, `rho_k>0`. Then `a_k^*(delta)=-D_k delta`, so `Lip(a_k^*)=D_k`, `sup_{B_r}|a_k^*|=rD_k`, and `sup_k Lip(a_k^*)=D`, `sup_k sup_{B_r}|a_k^*|=rD`. For `theta`, take `k` with `D_{k+1}` attaining `sup_{m>=1}D_m=:D_+` and `Psi_k(delta) identically w` with `|w|=C_psi/u_k` and sign chosen so `|a_{k+1}^*(F_k delta+w)-a_{k+1}^*(F_k delta)|=D_{k+1}|w|`; this gives `|theta_k^*|=D_+ C_psi/u_k`. In stationary/periodic models `D_+=D`; the harmless one-index shift `D_+` is recorded for full precision.

## 3. Theorem 2 - sharp boundary when `D=infinity`

**Theorem 2 (`PROVED` necessity + `COUNTEREXAMPLE`).** Assume `rho_k in (0,1]`, `L_k in [0,infinity)`, `sup_k L_k<infinity`, and `D=infinity`. Let `E=R`, any `r>0`, `F_k(delta)=rho_k delta`, `Psi_k=0`, and define `c_k(delta):=L_k delta` (so `b_k=c_k(0)=0` for every `k`). Then there is no bounded moving primitive for the exact equation `a_{k+1}(F_k delta)-a_k(delta)=c_k(delta)-B` for any `B in R`; hence a fortiori none in the uniform-in-coupling class with tolerance `O(u_k^{-1}(1+log u_k)^M)`.

**Proof.** Suppose `sup_k sup_{B_r}|a_k|<=C_a<infinity` and the exact identity holds. At `delta=0`: `a_{k+1}(0)-a_k(0)=-B`; summing over `k<N` and using boundedness forces `B=0`. Since `D=infinity`, there is `k` with `D_k=sum_{n>=0}L_{k+n}P_{k,n}>2C_a/r` (strictly; if the series diverges this is immediate, if it converges there is such `k` because the sup is infinite). Evaluate the identity along the orbit starting at time `k` with `delta_k=r`: `delta_{k+n}=rP_{k,n} in [0,r]` (so all terms stay in `B_r`). Summing the identity from `k` to `k+N-1` gives
```
a_{k+N}(delta_{k+N}) - a_k(r) = sum_{n=0}^{N-1} L_{k+n} r P_{k,n} - N B = r sum_{n=0}^{N-1} L_{k+n}P_{k,n}.
```
For `N` large the right side is `>2C_a`, while the left side is bounded by `2C_a`: contradiction. In the tolerance class, passing to `u_k->infinity` at each fixed `(k,delta)` (uniform-in-coupling reading) forces `theta_k=0` and reduces to the exact equation; or the exact model itself is already a counterexample to the exact scalar reduction. `square`

**Three explicit rational model families.**

1. **Harmonic nonautonomous contraction (every step strictly contractive, every orbit `->0`).** Take `rho_k=(k+1)/(k+2) in (0,1)`, `L_k=1`, `c_k(delta)=delta` (`b_k=0`). Then `P_{k,n}=(k+1)/(k+n+1)` (exact telescope), so for every `k`, `D_k=(k+1)sum_{n>=0}1/(k+n+1)=infinity` and `D=infinity`. Forward orbits satisfy `delta_{k+n}=delta_k (k+1)/(k+n+1)->0`; in particular `delta_n=delta_0/(n+1)` from `k=0`. Direct telescoping from `k=0`, `delta_0 in (0,r]`, gives `a_N(delta_N)-a_0(delta_0)=delta_0 H_N`, and `H_N->infinity` (`H_{2^m}>=1+m/2`), contradicting boundedness. Thus pointwise/asymptotic contraction is insufficient.

2. **Algebraic approach `rho_k=1-c/(k+2)` fails for every `c>0`.** For `c=1` this is the harmonic model of (1). For integer `c=2`, `rho_j=j/(j+2)` and
   ```
   P_{k,n} = k(k+1)/[(k+n)(k+n+1)]   (k>=1, n>=1),     sum_{n=0}^{N}P_{k,n} = 1+k - k(k+1)/(k+N+1) -> k+1.
   ```
   Thus for each fixed start time `k` the future sum is finite (`=k+1`), every forward orbit from `k>=1` decays to `0`, yet `sup_k D_k=sup_k(k+1)=infinity`. Theorem 2 gives failure for `c_k(delta)=delta`; explicitly, for any putative `C_a`, choose `k` with `r(k+1)>2C_a` and `N` large so `r sum_{n<N}P_{k,n}>2C_a`. For general real `c>0`, the same conclusion holds: `rho_k->1`, and `D_k` is finite for `k` large only when `c>1` (where `P_{k,n} asymp (k/(k+n))^c` and `D_k asymp k/(c-1)`), diverges for every `c in (0,1]`; in all cases `D=infinity`. Hence no algebraic `1-c/k` approach to `1` can replace uniform contraction uniformly in the starting step.

3. **Isolated neutral steps are allowed (`D=4<infinity`, no uniform contraction).** Take `rho_k=1` for even `k`, `rho_k=1/2` for odd `k`, `L_k=1`. Then
   `P_{2m,n}<=2^{-floor(n/2)}`, `P_{2m+1,n}<=2^{-ceil(n/2)}`, so `D<=sum_{n>=0}2^{-floor(n/2)}=2 sum_{j>=0}2^{-j}=4<infinity`, while `Lip(F_k)=1` infinitely often. For `tilde c_k(delta)=delta`, the exact primitive is `a_k^*(delta)=-4delta` (even `k`), `-3delta` (odd `k`): indeed for even `k`, `F_k=id`, `a_{k+1}(delta)-a_k(delta)=-3delta+4delta=delta`; for odd `k`, `F_k(delta)=delta/2`, `a_{k+1}(delta/2)-a_k(delta)=-4(delta/2)+3delta=delta`. Lip values are `4` and `3`, so `sup_k Lip(a_k^*)=4=D` exactly. For the nonlinear check `tilde c_k(delta)=delta^2` (`L_k=2` on `B_1`, so `D=8`), the exact primitive is `a_even=-8/3 delta^2`, `a_odd=-5/3 delta^2`; both coboundary identities hold exactly and `Lip=16/3<=8`. This proves the prior uniform-contraction hypothesis is genuinely stronger than the sharp condition `D<infinity`, even with uniformly bounded positive Lipschitz constants.

**Summary of the boundary (all statements exact rational).**

| Model | `rho_k` | `L_k` | `D` | Scalar reduction? |
|---|---|---|---|---|
| Alternating neutral/halving | `1` even, `1/2` odd | `1` | `4` | Yes; exact primitive `-4delta`/`-3delta` |
| Harmonic nonautonomous | `(k+1)/(k+2)` | `1` | `infinity` | No; `c_k(delta)=delta`, `b_k=0` |
| Algebraic `c=1` | `(k+1)/(k+2)` | `1` | `infinity` | No; harmonic telescope `H_N` |
| Algebraic `c=2` | `k/(k+2)` | `1` | `infinity` | No; per-start sum `k+1`, `sup_k(k+1)=infinity` |
| Log-modulus (Sec. 4) | `1/2` | not Lipschitz | `D_omega=infinity` | No; `g(2^{-n})=1/(n+1)`, `b_k=0` |

## 4. Theorem 3 - Dini modulus frontier and the log-budget rate

Let `omega_k:[0,infinity)->[0,infinity)` be nondecreasing moduli of continuity with `omega_k(0)=0` and `|tilde c_k(x)-tilde c_k(y)|<=omega_k(||x-y||)` on `B_r`. Define
`D_omega:=sup_{k>=0} sum_{n>=0} omega_{k+n}(P_{k,n} r)` and `Omega_k(t):=sum_{n>=0} omega_{k+n}(P_{k,n}t)`.

**Theorem 3 (`PROVED`, abstract).**
1. **(Dini state coboundary)** If `D_omega<infinity`, the canonical series `a_k^*(delta)=-sum_{n>=0}tilde c_{k+n}(F_{k,n}delta)` converges absolutely and uniformly on `B_r`, `a_k^*(0)=0`, `sup_{B_r}|a_k^*|<=D_omega`, and `a_{k+1}^*(F_k delta)-a_k^*(delta)=tilde c_k(delta)`. No Lipschitz hypothesis is used. In particular, for uniform contraction `rho_k=rho<1` and a common modulus `omega`, the sufficient condition is the Dini-type sum `sum_{n>=0}omega(rho^n r)<infinity`.
2. **(Generation/log-budget)** `|theta_k^*(delta)|<=Omega_{k+1}(C_psi/u_k)`. If `omega_k(t)<=C_0 t(1+log(1/t))^M` for `0<t<=r` (with `(1+log(1/t))^M` replaced by `1` at `t>=1`), then with `rho=sup_k rho_k<1` there is `C_M<infinity` (explicitly `Omega_k(t)<=C_0 t(1+log(1/t))^M S_M(rho)(1+|log rho|)^M`, `S_M(rho):=sum_{n>=0}rho^n(1+n)^M<infinity`) such that `|theta_k^*|<=C' u_k^{-1}(1+log u_k)^M`. Hence a state modulus of log-Lipschitz order `M_state<=M` fits the same `M`-log remainder budget; `M=0` is Lipschitz and recovers `D<=L_c/(1-rho)`.
3. **(Sharpness of Dini under uniform contraction)** Let `F_k(delta)=rho delta`, `rho=1/2`, `c_k(delta)=g(delta)` with `g(0)=0`, `g(t)=1/(1+log_2(1/t))` for `t in (0,1]`. Then `g` is bounded and continuous on `[-1,1]`, `b_k=g(0)=0`, `g(rho^n)=1/(n+1)` (for `r=1`), so for the modulus `omega_g` of `g` one has `omega_g(2^{-n})>=1/(n+1)`, `sum_n omega_g(2^{-n})=infinity`, and `D_{omega_g}=infinity`. No bounded moving primitive exists for any `B`: as in Theorem 2, the value at `0` forces `B=0`, while along `delta_n=2^{-n}` telescoping gives `a_N(2^{-N})-a_0(1)=sum_{n<N}1/(n+1)=H_N->infinity`. Thus bounded continuity alone (non-Lipschitz) breaks scalar reduction even at uniform geometric contraction; Dini summability is the sharp universal boundary in the modulus class.
4. **(Holder gap is a real rate frontier with generation)** For `omega(t)=t^alpha`, `0<alpha<1`, and uniform `rho<1`, `D_omega=r^alpha/(1-rho^alpha)<infinity` gives an exact bounded state coboundary (`theta=0` when `Psi=0`). But `Omega(t)=t^alpha/(1-rho^alpha)` and `Omega(t)/[t(1+log(1/t))^M] = t^{alpha-1}/[(1-rho^alpha)(1+log(1/t))^M]->infinity` for every finite `M` as `t->0`. Hence with `O(1/u)` generation the canonical mismatch `Omega(C_psi/u_k)` has order `u_k^{-alpha}`, which exceeds the budget `u_k^{-1}(1+log u_k)^M` for every finite `M`; e.g. at `alpha=1/2`, `M=32`, the log-ratio is `-25.65` at `u=10^{100}` but `+59.12` at `u=10^{300}` (NUMERICAL). Thus `M=0` Lipschitz is not the only admissible modulus, but Holder `alpha<1` sits strictly outside the finite-`M` log budget for the canonical primitive. (Whether a different non-canonical primitive can absorb the mismatch for Holder `alpha<1` is left `OPEN`; no claim is made here.)

**Proof sketch of (2).** For `0<t<=1`, `a:=log(1/t)>=0`, `b:=|log rho|`, `log(1/(rho^n t))=a+nb <= (1+n)(a+b) <= (1+n)(1+a)(1+b)`, hence `(1+a+nb)^M <= (1+n)^M(1+b)^M(1+a)^M`; summing against `rho^n t` gives `Omega(t)<=C_0 t(1+a)^M (1+b)^M S_M(rho)`. For `t>=1`, `omega_k(t)<=C_0 t(2)^M` and `Omega(t)<=C_0 2^M t/(1-rho)`, absorbed into the same constant. `square`

## 5. Relation to rate/forcing frontiers and checks

**Inherited frontiers unchanged.** In the notation of this report the prior scalar frontiers are:
- pointwise/fixed-step defect `C u_k^{-alpha}(1+log u_k)^beta` absorbable into `u_k^{-2}(1+log u_k)^M` iff `alpha>1`, or `alpha=1,beta<=M`; `alpha<1` fails eventually and `alpha=0` fails at every fixed step (checked numerically at `M=32`: `alpha=1/2` log-ratio `-25.65` at `u=10^{100}` and `+59.12` at `10^{300}`; `alpha=0,k=10,u=10^{100}` residual log10 `21.34`);
- step-index forcing `(1+log(k+e))^{-alpha}`: coarse weighted sum bounded iff `alpha>=1`; `alpha=2` is weighted-bounded but has no bounded moving coboundary; `alpha=1/2` exits;
- coupling-indexed `|eps_k(R)|<=omega(u_k)`: coarse-harmless iff `integral omega(v)/v dv<infinity` (verified numerically for log powers: `p=2` partial sum stabilizes around `2.03<2.2` at `N=2*10^5`, `p=1` grows to `3.30`); literal pointwise `(E1)` needs the much stricter `omega(v)=O((log v)^M/v)`.

**What is new in this lane.** The exact state-side frontier `D<infinity` replaces "uniform contraction + uniform Lipschitz" in the scalar-reduction theorem, with a matching counterexample for every failure of `D<infinity`; and the state-modulus/log-budget trade `Omega(t)<=Ct(1+log(1/t))^M` identifies how much non-Lipschitz regularity the `M`-log remainder can absorb. Neither statement changes the actual-Wilson open leaves: the actual scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, its bounded partial sums/center `B_1`, `B_1<=B_L`/`=B_L`, and transient centering remain unproved for 4D SU(2) Wilson.

**Checks (`checks.py`, `checks.log`; 54 PASS / 0 FAIL).** Pure stdlib (only `fractions.Fraction` for exact identities, `math` for a few clearly labelled NUMERICAL displays). Sections:
- `S0` seed constants (`gamma_2=51/121`, `B_L/A_L=17/(11 pi^2)`, `A_L(13)`, `B_L(13)`): 3 checks.
- `S1` alternating neutral/halving model: exact product bound `P_{k,n}<=2^{-floor(n/2)}` (`k<6,n<25`), exact geometric partial sums approaching `4`, actual even/odd sums approaching `4` and `3`, exact linear coboundary identities and sharp Lipschitz constants, exact nonlinear `delta^2` coboundary with `8/3,5/3` and `16/3<=8`: 20 checks.
- `S2` harmonic nonautonomous model: exact product formula `P_{k,n}=(k+1)/(k+n+1)`, exact `H_{2^m}>=1+m/2` (`m<=12`), `H_4096>7`, contradiction threshold `>2C_a` for `C_a=10`: 8 checks.
- `S3` algebraic `c=2` model: exact product formula, exact finite-sum formula, exact convergence gaps `k(k+1)/(k+N+1)`, explicit `k=21,N=210` partial sum `20.0086>20`, `limit k+1=22`, positive decreasing orbit: 9 checks.
- `S4` Dini/log-modulus: exact dyadic `g(2^{-k})=1/(k+1)`, harmonic partial sum `>7`, modulus lower bound; Holder `alpha=1/2` fail at `10^{-300}` and shallow at `10^{-100}`; exact `S_0(1/2)=2`, `S_1(1/2)=4`, `S_2(1/2)=12`: 9 checks.
- `S5` inherited rate/coupling frontier numeric consistency: 5 checks.
Total: 54 PASS / 0 FAIL. Exact checks cover every new identity; the few float/truncated sums are `NUMERICAL` sanity displays only and are not used as proof premises.

## 6. Ledger impact and remaining leaves

- **C12-L3 abstract scalar reduction:** `PROVED` exact iff `D<infinity>`; `COUNTEREXAMPLE` for all three failure families (harmonic, algebraic `1-c/(k+2)`, log-modulus) in the stated model classes; constants sharp; Dini/log-budget frontier proved. Proposed `L_min` clause refinement: replace "`Lip(F_k)<=rho<1`" in the contraction clause by the exact summability budget `sup_k sum_n L_{k+n}P_{k,n}<infinity` (or state modulus condition), which is strictly weaker and has an explicit counterexample when violated.
- **Actual 4D SU(2) Wilson:** all claims remain `OPEN`. This note supplies no actual-Wilson `(SI+)`, scalar sequence, `B_eff`, transient, or mass-gap input, and no model-class counterexample is promoted to a 4D Wilson counterexample.
- **Consumer note:** downstream conditional moving-CFN/T1/T2/T3 statements can consume Theorem 1 with the same constants as before when uniform contraction holds, and now also when contraction is non-uniform but `D<infinity` (e.g. isolated neutral steps); they must not drop uniform summation of backward products.

External credits: none used beyond the prior campaign seed theorems restated in the opening card; no external material was fetched or copied. All reports and checks are self-contained pure-stdlib artifacts.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
