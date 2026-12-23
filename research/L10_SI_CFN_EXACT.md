# L10 / Theorem T / (SI+) and the Centered-Feedback Normal Form: repaired theorem, exact counterexamples, and minimal local lemma

**Status:** conditional/algebraic exploitation report; no unconditional 4D SU(2) Wilson theorem, no mass-gap/Clay claim. All counterexamples below are finite-dimensional or exact local-Gaussian model-class statements, not Wilson counterexamples.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `ERRATUM`.

## 0. Summary

1. **Erratum to the Centered-Feedback Normal Form (CFN) report (`ERRATUM`, `PROVED`).** The CFN theorem stated in the previous CFN report cites report Theorem T with `(SI)` and asserts that `B_eff=c_2(R_*^G)` is step-independent under `(SI)`. This is false as stated: the step-dependent local Gaussian model `M(theta_k,N,s)` with `theta_k=0` (even) and `1/2` (odd) satisfies all listed structural bounds and `(SI)`, yet gives `B_eff=3/10` (even) and `4/5` (odd). The CFN algebra survives after repair to **`(SI+)`**: a single fixed quadratic coefficient functional `c_{2,k}\equiv c_2` (plus fixed `O(1)` tail map, domain `delta_0=R_0-R_*^G in B_r`, and uniform-in-`R` kernel/embedding bounds). The repaired theorem is Theorem 1 below; no counterexample to the repaired statement was found.

2. **Repaired CFN theorem with explicit constants (`PROVED-CONDITIONAL`).** Under `(M1)-(M3)` of §2: the cohomological series `a(delta)=-sum_{n>=0}[c_2(R_*+F^n delta)-c_2(R_*)]` is the unique continuous solution of `a(F delta)-a(delta)=c_2(R_*+delta)-c_2(R_*)` with `a(0)=0`; `v_k=u_k+a(delta_k)/u_k` satisfies `v_{k+1}=v_k-A_L-B_eff/v_k+e_k`, `|e_k|<=C_e v_k^{-2}(1+log v_k)^M`; the fixed-`B` normal-form estimate holds iff `B=B_eff`.

3. **Exact counterexamples (`COUNTEREXAMPLE` + `PROVED`).**
   - **Uniform stepwise contraction is not enough.** Fixed `c_2(R)=B_*+eta R`, fixed leading `A_L`, but alternating contractions `F_0(delta)=delta/2`, `F_1(delta)=delta/4` produce `delta_{2m}=8^{-m}`, `delta_{2m+1}=2^{-1}8^{-m}` and infinitely many values of `c_2(delta_k)`. No continuous fixed state-space coordinate `v=u+A(delta)/u+O(u^{-2})` can give a fixed-`B` `O(v^{-2})` estimate: cancellation would force `A(delta/2)=A(delta/4)` and hence `A` constant on `(0,r]`, a contradiction. A fixed `F` (not merely `sup_k Lip(F_k)<=rho<1`) is load-bearing.
   - **Generation exponent threshold is sharp at `1`.** With `R'=lambda R+mu u^{-alpha}`, `0<lambda<1`, `mu!=0`, fixed `c_2(R)=B_eff+eta R` (`eta!=0`), one has `R_k=(mu/(1-lambda))u_k^{-alpha}+O(u_k^{-alpha-1})`; the residual after `B_eff/u_k` is `~u_k^{-1-alpha}`, whose ratio to `u_k^{-2}(1+log u_k)^M` diverges for every `M` when `alpha<1`. At `alpha=1` it is `O(u_k^{-2})`.
   - **`(SI+)` + `B_eff=B_L` still does not imply literal physical-coordinate `(E1)` (`T3`).** In the exact local Gaussian model `M(theta,N,s)` with fixed `theta=0`, `N=1/4`, `s=1/20`, `R_*=1`, `R_{k+1}=R_k/2+1/2`, one has `c_{2,k}=3/10-2^{-(k+2)}`, `B_eff=3/10`; for every fixed `B` some fixed step has `c_{2,k}!=B`, so the scaled residual at that step diverges as `u_0->infty`. Yet CFN in `v` holds and the averaged bound is `sum_{k<N}|c_{2,k}-B_eff|/u_k <= (1/2)/h` for `u_k>=h`. Choosing `theta=B_L-1/4-1/20` gives `B_eff=B_L` exactly.
   - **Time-dependent averaging vs state-space CFN.** For state-independent step-dependent `c_{2,k}` (with `delta_k=0`), a bounded time-dependent coordinate `v_k=u_k+w_k/u_k` with `w_{k+1}-w_k=c_{2,k}-B` absorbs the step dependence iff partial sums of `c_{2,k}-B` are bounded. Thus the alternating `c_{2,k}\in\{3/10,4/5\}` is absorbable with `B=11/20`, `w_k\in\{0,-1/4\}` by a time-dependent coordinate, but no state-space coordinate `a(delta)` works because `a(0)=0`. This clarifies the exact scope of the `(SI)` refutation.

4. **Minimal local lemma `L_min*` and strict hierarchy (`PROVED-CONDITIONAL` + `COUNTEREXAMPLE`).** `L_min*` = `(M1)` step-homogeneous one-step expansion with a single quadratic `c_2`, `(M2)` fixed contraction `F` with `O(1/u)` generation and forward tube, `(M3)` coefficient `B_eff<=B_L` (containment) or `=B_L` (pinning). Each clause is necessary, witnessed by an exact model (§4). Under `(M1)-(M2)`: `T0` (averaged `O_h(1)` bound, always true) `<` `T1` (forward containment) `<` `T2` (two-sided normal-form pinning) `<` `T3` (literal physical-coordinate pointwise `(E1)` with fixed `B` for pure-Wilson initial data), with exact witnesses at `B_eff=B_L-1/2`, `B_eff=B_L+1`, and the fixed-`theta` Gaussian orbit (T2 without T3). `T3` holds iff `c_2(R_*-F^kR_*)\equiv B` for all `k>=0`.

5. **Formal Fatou coordinate and scheme invariance (`PROVED`; `NUMERICAL` divergence indicator).** For `f(u)=u-A-B/u+sum_{n>=2}c_nu^{-n}` a unique formal `Phi(u)=u/A-(B/A^2)log u+sum_{n>=1}d_nu^{-n}` satisfies `Phi(f(u))=Phi(u)-1`; exact rational recursion for `f(u)=u-1-1/u` through `O(u^{-23})` confirms `d_1=-3/2, d_2=5/6, d_3=-17/36, d_4=73/240` and extends to `d_5=-553/1800,...`, with `max_{n<=11}|d_{n+1}/d_n|=9.9122`. Under any normalized analytic reparametrization `u=h(y)=y+c_0+c_1/y+c_2/y^2+...`, the transformed one-step map retains exactly the same `A,B`; under `h(y)=alpha y+...`, `A->A/alpha`, `B->B/alpha^2`.

6. **Open for actual 4D SU(2) Wilson (`OPEN`).** `(SI+)` itself, the localized order-`g^4` finite-torus/kernel package `(ORL)+(LOC2*)` with uniform-in-`R` bounds, the fixed-Banach-norm tail contraction/generation `(F1-lin),(CH2)`, the coefficient inequality `B_eff<=B_L` or `=B_L` (two-loop scheme matching `(SM)`), the transient-centering condition for `T3`, and all downstream existence/gap inputs (`Smith E`, FVC, `(I1)/(I2)`, UV transfer, mass gap) remain open.

## 1. Setting and constants

SU(2) fundamental, Wilson normalization `u_k=g_k^{-2}=beta_W`, odd block factor `L>=13` (illustrative `L=3`). With `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=c_*/c_G^2=51/121`:

```
A_L = c_G log L,    B_L = c_* log L,    B_L/A_L = 17/(11 pi^2)  (independent of L).
```

Numerically `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`. The inherited Smith per-step/cumulative bounds are `|beta^B_{j+1}-b_j|<=C_1 g_j^2(1+log(1/g_j))^{20}` and `|B_n-c_G n log L|<=E`; their ratio to the target `u^{-2}(1+log u)^M` at `u=10^{100}` is `10^{141.3}` for `M=0` and `10^{65.6}` for `M=32`, so they cannot state a second-order coefficient.

**Repair (`(SI+)`, `ERRATUM`).** Add to `(SI)`: the order-`g^2` coefficient functional is step-independent, `c_{2,k}\equiv c_2` (equivalently pure-background vertex and covariance are step-independent), together with `b_k\equiv A_L` (or `b_k\equiv b` plus Smith's cumulative bound forcing `b=A_L`), `G_k\equiv G`, `L_k\equiv L`; fix the initial-tail domain to `delta_0=R_0-R_*^G in B_r`, and add uniform-in-`R` `(O4c)`/norm embedding on `R_*^G+B_r`. The CFN proof uses only a fixed `c_2` and fixed `O(1)` contraction `F` (plus `O(1/u)` generation); no further vertex/covariance homogeneity, and no `(F2)`, is used.

## 2. Repaired CFN theorem

Let `E` be a real Banach space, `B_r={delta: ||delta||<=r}`, `R_* in E`, `delta_k:=R_k-R_*`.

- **(M1) Step-homogeneous one-step marginal expansion.** There exist `A_L>0`, a single quadratic functional `c_2(R)=B_*+ell_0(R)+Q_0(R,R)`, `C_r<infty`, `M>=0`, `U_*>0`, such that for every admitted step with `u_k>=U_*`, `delta_k in B_r`:
  `beta^B_{k+1}=A_L+c_2(R_k)/u_k+r_k`, `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`.
- **(M2) Fixed contracting tail dynamics with `O(1/u)` generation.** There exist `r>0`, `rho in [0,1)`, `F:B_r->B_r`, `F(0)=0`, `Lip(F)<=rho`, `C_psi<infty`, with
  `delta_{k+1}=F(delta_k)+Psi_k(delta_k)`, `sup_{B_r}||Psi_k||<=C_psi/u_k`, and tube closure `rho r+C_psi/U_*<=r`.
- **(M3) Coefficient condition.** `B_eff:=c_2(R_*)` satisfies `B_eff<=B_L` (forward containment) or `B_eff=B_L` (two-sided pinning).

Set `g(delta):=c_2(R_*+delta)-c_2(R_*)`, `G_r:=sup_{B_r}|g|`, `L_g:=Lip_{B_r}(g)`, and
```
a(delta) := -sum_{n=0}^{infty} g(F^{circ n}(delta)).
```

**Theorem 1 (`PROVED-CONDITIONAL`).** Under `(M1)-(M2)`:
1. `a` converges absolutely/uniformly on `B_r`, `a(0)=0`, `a(F delta)-a(delta)=g(delta)`, `|a|<=C_a:=G_r/(1-rho)`, `Lip(a)<=L_a:=L_g/(1-rho)`. It is the unique continuous solution with `a(0)=0` (difference of two solutions is invariant and tends to its value at `0` along `F^n delta->0`). If `g,F` are analytic, `a` is analytic.
2. With `v_k:=u_k+a(delta_k)/u_k` and `U_*` large (`U_*>=max(2 sqrt(C_a),3A_L,e^{M-1})` and a step-size margin), for every step:
   `|v_k-u_k|<=C_a/u_k`, and
   ```
   v_{k+1}=v_k-A_L-B_eff/v_k+e_k,   |e_k|<=C_e v_k^{-2}(1+log v_k)^M,
   C_e <= 2^M [ C_r + L_a C_psi + 3 A_L C_a + 2 |B_eff| C_a ]   (one valid explicit constant).
   ```
   Proof: `a(delta_{k+1})-a(delta_k)=g(delta_k)+R_k`, `|R_k|<=L_a C_psi/u_k`; insert `u_{k+1}-u_k=-A_L-(B_eff+g(delta_k))/u_k-r_k` and `a(delta')/u_{k+1}-a(delta)/u_k=(a(delta')-a(delta))/u_k+a(delta)(1/u_{k+1}-1/u_k)`; the `g/u_k` terms cancel, and the remaining terms are `O(u_k^{-2}(1+log u_k)^M)`; replace `1/u_k` by `1/v_k` and `u` by `v` in the log with `u_k,v_k` comparable.
3. **Transient layer.** Decomposing `delta_k=F^k(delta_0)+eta_k` gives `||eta_k||<=C_psi/((1-rho)u_k)`, `|a(delta_k)-a(F^k delta_0)|<=L_a C_psi/((1-rho)u_k)`, `|a(F^k delta_0)|<=L_a r rho^k`. Hence for
   `k>=k_*(u_0):=max(0, ceil([log(L_a r u_0)-M log(1+log U_*)]/|log rho|))`
   (conservative; replace `u_0` by `U_*` when `U_*>=e^{M-1}`), one has `v_k=u_k+O(u_k^{-2}(1+log u_k)^M)` and `u_k=v_k+O(v_k^{-2}(1+log v_k)^M)`.
4. **Exact coefficient criterion.** If `v_k->infty` at a fixed early step along a shooting family, the uniform estimate `v_{k+1}=v_k-A_L-B/v_k+O(v_k^{-2}(1+log v_k)^M)` with fixed `B` holds iff `B=B_eff`. Conversely `B=B_eff` is (2).

**Extensions.** The proof uses only Lipschitzness of `g`, so it holds for any Lipschitz `g` (non-quadratic). If `c_{2,k}=c_2+Delta_k` with `sup_{R_*+B_r}|Delta_k|<=C_Delta u_k^{-1}(1+log u_k)^{M_Delta}` evaluated along the history, the remainder becomes `O(v_k^{-2}(1+log v_k)^{max(M,M_Delta)})`. For fixed functionals independent of history, any fixed nonzero `delta_k=c_{2,k}(R_*)-c_2(R_*)` at a fixed step ruins uniformity as `u_k->infty`; the deviation must vanish along the orbit at the stated rate.

## 3. Exact counterexamples

### 3.1 Step-dependent coefficient `c_{2,k}` (exact local Gaussian)

On `Z^4` with independent standard Gaussians `phi_x` and background components `a_x,b_x`, `e=e_1+e_2`, take
```
r_x(A;R)=1+(theta_k+NR)a_x+b_{x+e},  t_x(A;R)=s a_x b_{x+e},
W_{A,1}=sum_x r_x phi_x,  W_{A,2}=sum_x t_x phi_x^2.
```
Exact Gaussian integration gives `F_2(A)=sum_x(t_x+1/2 r_x^2)` and `d_{a_0}d_{b_e}F_2|_0=theta_k+NR+s=:c_{2,k}(R)`. With `N=1/4,s=1/20,R_*=1`, `theta_k=0` even and `1/2` odd, `q=1/2`, `delta_0=0`, one has `B_eff(k)=3/10` even and `4/5` odd; all structural bounds are uniform (`max|theta_k+NR|=5/4<10/e=3.6788`, `|r_x|<=73/64<10`). For any fixed `B`, at least one parity has `|B_eff(k)-B|>=1/4`; the scaled residual at fixed step of that parity is `>= (1/4)u_k/(1+log u_k)^M -> infty`. For `theta_k=2^{-k}` the same holds at every fixed `k` even though `B_eff(k)->3/10` and partial sums are bounded.

### 3.2 Alternating contractions `F_k` with fixed `c_2`

Take `c_2(R)=B_*+eta R` (`eta!=0`), exact marginal update `u_{k+1}=u_k-A_L-c_2(R_k)/u_k`, `delta_0=1`, and
```
delta_{k+1}=F_k(delta_k),  F_0(delta)=delta/2,  F_1(delta)=delta/4  (k even/odd).
```
Then `delta_1=1/2, delta_2=1/8, delta_3=1/16, delta_4=1/64, ...`, so `c_2(R_*+delta_k)=B_*+eta delta_k` takes infinitely many values and no fixed `B` works in the physical coordinate. No fixed continuous state-space coordinate `v=u+A(delta)/u+O(u^{-2})` can yield a fixed-`B` `O(v^{-2})` estimate: leading-order cancellation requires `A(F_0 delta)-A(delta)=eta delta=A(F_1 delta)-A(delta)` for all `delta in B_r`; subtracting gives `A(delta/2)=A(delta/4)`, so continuity at `0` forces `A` constant on `(0,r]`, contradicting `eta delta !=0`. Thus the fixed `F` hypothesis (fixed `O(1)` tail dynamics) cannot be weakened to uniform stepwise contraction.

### 3.3 Generation exponent threshold `alpha=1`

With `R_*=0`, `c_2(R)=B_eff+eta R`, exact marginal `u_{k+1}=u_k-A_L-(B_eff+R_k)/u_k`, and `R_{k+1}=lambda R_k+mu u_k^{-alpha}`, `0<lambda<1`, `mu!=0`, `0<=alpha<1`, asymptotic induction gives
```
R_k=(mu/(1-lambda))u_k^{-alpha}+O(u_k^{-alpha-1}),
beta^B_{k+1}-A_L-B_eff/u_k = eta (mu/(1-lambda))u_k^{-1-alpha}+O(u_k^{-alpha-2}).
```
The ratio to `u_k^{-2}(1+log u_k)^M` diverges like `u_k^{1-alpha}/(1+log u_k)^M` for every fixed `M`. At `alpha=1`, `R_k=c_1/u_k+O(u_k^{-2})` and the residual is `O(u_k^{-2})` (log powers absorbed into `M`). Exact checks cover `alpha=0` (`R_k->2`), `alpha=1/2,3/4` (growth), `alpha=1` (`u_kR_k->2`).

### 3.4 Fixed-`theta` Gaussian orbit: T2 holds but T3 fails

Take §3.1 with fixed `theta=0`, `N=1/4`, `s=1/20`, `R_*=1`, `R_{k+1}=R_k/2+1/2`, `R_0=0`. Then `c_2(R)=R/4+1/20` is a single fixed quadratic functional, `R_k=1-2^{-k}`, `B_eff=3/10`, and
```
c_{2,k}=3/10-2^{-(k+2)}   (values 1/20, 7/40, 19/80, 43/160, ...).
```
For `B=B_eff` every `k` gives nonzero difference `2^{-(k+2)}`; for `B!=B_eff`, choose `k` with `2^{-(k+2)}<=|B_eff-B|/2`, giving `|c_{2,k}-B|>=|B_eff-B|/2`. At that fixed step, along exact shooting `u_k->infty`, the scaled residual `|c_{2,k}-B|u_k/(1+log u_k)^M -> infty` for every fixed `M` (at `u=10^{100},M=32,k=0`, ratio `~5.58e23`). Yet the CFN normal-form estimate holds in `v` with `B_eff`, and the averaged bound is `sum_{k<N}|c_{2,k}-B_eff|/u_k <= (1/2)/h` for `u_k>=h`, because `sum_{k>=0}2^{-(k+2)}=1/2`. Setting `theta=B_L-1/4-1/20` gives `B_eff=B_L` exactly.

### 3.5 Time-dependent averaging coordinate

If `c_{2,k}` is state-independent (`delta_k=0`) and `u_{k+1}=u_k-A_L-c_{2,k}/u_k-r_k`, then `v_k=u_k+w_k/u_k` gives
`v_{k+1}-v_k=-A_L-[c_{2,k}-w_{k+1}+w_k]/u_k-r_k+O(u_k^{-2})` for bounded `w_k` (with `w_{k+1}(1/u_{k+1}-1/u_k)=O(u_k^{-2})`). Hence a fixed `B` with `O(v^{-2})` remainder is achieved by a bounded time-dependent `w_k` iff partial sums of `c_{2,k}-B` are bounded. For the alternating `3/10,4/5`, `B=11/20` and `w\in\{0,-1/4\}` work. This does not rescue a state-space coordinate `a(delta)` (at `delta=0`, `a(0)=0`), so the `(SI)` refutation of the state-space CFN/Theorem T remains valid; it only delimits the statement from time-dependent coordinates.

## 4. Minimal local lemma and strict hierarchy

**`L_min*` (`PROVED-CONDITIONAL` sufficiency).** `(M1)+(M2)+(M3<=)` imply forward containment `T1` for the two-loop-tuned forward orbit (`u_N>=h-C_h`, uniform in `N`), and `(M1)+(M2)+(M3=)` imply two-sided pinning `T2` (`|u_N-h|<=C_h`), by Theorem 1 plus the Fatou/barrier lemmas of `L10_LITERAL` (Lemmas 3.3-3.4, Theorem 3.5). For `B_eff>B_L`, the tube exits for all sufficiently large depth.

**Minimality (`COUNTEREXAMPLE` witnesses, all exact/model-class):**

| Clause dropped/weakened | Model | Failure |
|---|---|---|
| single fixed `c_2` | §3.1 `theta_k=0/1/2` | `B_eff=3/10` vs `4/5`; no state-space `B_eff`; ratio diverges |
| fixed `F` (uniform stepwise contractions only) | §3.2 `F_0=delta/2,F_1=delta/4` | infinitely many `c_2(delta_k)`; no fixed continuous `A(delta)` |
| `O(1/u)` generation (weaken to `O(u^{-alpha})`) | §3.3 `alpha<1` | residual `~u^{-1-alpha}`; ratio diverges |
| `(M3)` coefficient | free `theta` in `M(theta,N,s)`; `B_eff=B_L+1` exits, `B_L` pins, `<B_L` drifts up | structural `(O4a-c)/(LOC2)/contraction` do not fix `B_eff` |
| centering for T3 | §3.4 fixed-`theta` Gaussian | T2 in `v` holds, literal physical `(E1)` fails for every `B`; averaged bound `<=1/(2h)` |
| Smith one-loop bound only | inherited arithmetic | ratio to target `10^{141.3}` (`M=0`)/`10^{65.6}` (`M=32`) at `u=10^{100}` |
| `q=0` linear feedback uncentered | NORMAL_FORMS/report map `(u-A-(B+NR)/u, lambda R+mu)` | no uniform fixed-`B_0` `O(u^{-2}log^M u)`; centered `R_0=R_*` restores |
| spectral-radius-only tail decay | Jordan family `L_M=lambda I+N_M`, `M=8` | normal-form primitive `|a|=256`, sup `510`; need fixed-norm contraction |

**Strict hierarchy `T0<T1<T2<T3` (`PROVED` implications; exact witnesses).**
- `T0` (averaged bound): `sum_{j<N}(c_2(R_j)-B_eff)/u_j=O_h(1)` uniformly in `N`; always holds by cohomological telescoping (boundary `O(1/U_*)`, variation `O(sum|1/u_{j+1}-1/u_j|)`, generation `O(sum u_j^{-2})`).
- `T1` (forward containment): holds for `B_eff<=B_L`; fails by exit for `B_eff>B_L` at large depth.
- `T2` (two-sided normal-form pinning): holds iff `B_eff=B_L`; `B_eff<B_L` drifts upward like `((B_L-B_eff)/A_L)log(v_0/h)+O_h(1)`.
- `T3` (literal physical-coordinate pointwise `(E1)` with fixed `B`, pure-Wilson initial data): holds iff `c_2(R_*-F^kR_*)=B` for every `k>=0` (and `B=B_eff`); strictly stronger than T2 by §3.4.

Toy tuned-orbit checks (`A=1,B_L=2,h=100,N=2000`, labeled `NUMERICAL`, not 4D Wilson): `B_eff=B_L` gives `v_N=100.0481`; `B_L-1/2` gives `101.5750` (drift `+1.575` vs `+1.524` predicted); `B_L+1/2` gives `98.5104`; with `h=10,N=10^5`, `B_eff=B_L+1` exits `{v>=1}` at step `99997`. Exact rational transient model confirms `c_{2,k}>B_eff` at every fixed `k`.

## 5. Formal Fatou coordinate and scheme invariance

**Proposition (`PROVED` algebra).** For `A!=0`, `B in R`, `f(u)=u-A-B/u+sum_{n>=2}c_nu^{-n}`, there is a unique formal series `Phi(u)=u/A-(B/A^2)log u+sum_{n>=1}d_nu^{-n}` with `Phi(f(u))=Phi(u)-1`. With `x=1/u`, `P(x)=1-Ax-Bx^2-sum_{n>=2}c_nx^{n+1}`, `g=1/P`, the Abel equation has constant `-1`, zero `x`-coefficient, and at order `x^{n+1}` the coefficient of `d_n` is `n`, so `d_n` is recursively and uniquely fixed; `A,B` are the only formal invariants.

Exact `Fraction` check for `f=u-1-1/u`: residual zero through `x^{22}` (`O(u^{-23})`), `d_1=-3/2,d_2=5/6,d_3=-17/36,d_4=73/240`, `d_5=-553/1800,d_6=2207/7560,...`. Ratios `|d_{n+1}/d_n|` for `n=1..11`: `0.5556,0.5667,0.6441,1.0100,0.9502,0.4772,0.9173,3.0967,0.1848,9.9122,2.0537` (`NUMERICAL` indicator only; no divergence proof). Generic solves for three rational `(A,B,extra)` also give zero residual.

**Scheme invariance (`PROVED` algebra).** If `u=h(y)=y+c_0+c_1/y+c_2/y^2+...` (`h'(infty)=1`), conjugating `u'=u-A-B/u-C_2/u^2-...` yields `y'=y-A-B/y+O(y^{-2})`; the `1/y` coefficient is exactly `-B` independently of `c_0,c_1,c_2,...` and of higher map coefficients. Under `h(y)=alpha y+...`, `A->A/alpha`, `B->B/alpha^2`. Exact checks confirm `Q_1=-A,Q_2=-B` for three parameter sets. Thus the two-loop coefficient is scheme-invariant under normalized static analytic reparametrizations; identifying `B_eff` with `B_L=17/(3pi^4)log L` reduces to a standard two-loop scheme-matching computation `(SM)`, still `OPEN` for the actual block scheme.

## 6. Reproducibility

The reproducibility script (`checks.py`, pure Python 3 stdlib: `fractions`, `math`) produces `checks_output.txt` with **105 PASS, 0 FAIL** (`exit=0`), covering constants/arithmetic; cohomology identities and bounds; exact rational toy CFN residual; summation-by-parts identity; transient-layer sample; all exact counterexample numbers; Gaussian mixed derivative; fixed-`theta` orbit; hierarchy toy orbits; formal Fatou exact recursion through `O(u^{-23})`; generic Fatou solves; scheme invariance and scaling. All toy/float values are `NUMERICAL`, never 4D gauge evidence.

## 7. Limits and open actual-Wilson items

- No unconditional 4D SU(2) Wilson estimate, `(SI+)`, `(M1)`, `(M2)`, `(M3)`, `B_eff` value, `(ORL)`, `(LOC2*)`, `(SM)`, Smith `E`, FVC, `(I1)/(I2)`, UV-transfer, mass gap, or Clay claim is proved here.
- `(SI+)` (`c_{2,k}\equiv c_2`, fixed tail map) is plausible by rescaling invariance but not printed/derived; the counterexamples show it cannot be inferred from listed structural bounds. Even if proved, `B_eff<=B_L`/`=B_L` and the localized order-`g^4`/kernel/tail inputs remain genuinely additional open inputs for actual Wilson.
- All models in §3-§4 are exact finite-dimensional/local-Gaussian model classes; they refute general logical implications only, not the actual 4D SU(2) Wilson block map.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
