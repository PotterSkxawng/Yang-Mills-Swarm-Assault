# Tolerance dichotomy for scalar moving-coboundary reductions of literal L10 / (E1)

## Integrator card

- **Exact claims/labels:** (T1) vanishing-tolerance collapse + uniqueness: `PROVED` abstract difference-equation theorem. (T2) matching sufficiency for envelopes `omega(v) >= c/v` with `omega(v) -> 0`: `PROVED`. (C1) nonvanishing tolerance: `COUNTEREXAMPLE` in explicit model class (constant tolerance absorbs every bounded scalar drift, `B` nonunique). (C2) finite-horizon non-escape: `COUNTEREXAMPLE` in explicit model class showing the escaping-family hypothesis is essential. (T3) application to the published scalar criterion: `PROVED` repair/clarification. No actual 4D SU(2) Wilson statement is upgraded.
- **Scope:** exact abstract moving-CFN/difference-equation theorems on tubes with `F_k(0)=0`, `Lip(F_k) <= rho < 1`, `||Psi_k|| <= C_psi/u_k`, uniformly bounded quadratic/Lipschitz coefficients `c_k`; model-class counterexamples only; actual-Wilson `(SI+)`, `B_eff <= B_L`/`=B_L`, literal L10/`(E1)`, mass gap remain `OPEN`.
- **Constants:** inherited `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=51/121`; theorem constants `C_A=M+L_c r/(1-rho)`, `L_A=L_c/(1-rho)`, `C_theta=L_A C_psi`; no new numerical threshold claim.
- **Files:** this report; `checks.py`; `checks.log` (pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** The scalar bounded-partial-sum criterion and coefficient uniqueness for moving CFN coboundaries depend only on whether the defect tolerance vanishes along exact shooting (any vanishing rate forces bounded partial sums; constant tolerance absorbs all drift), with exact sharpness witnesses.
- **Opening exploited:** the published scalar-reduction "iff" theorem for bounded moving coboundaries with defect tolerance `|theta_k| <= C_theta u_k^{-1}(1+log u_k)^M`, and its `B` uniqueness corollary, whose proofs silently use an exact-shooting escape family and do not quantify the role of the tolerance rate.
- **Ledger item moved:** sharp scalar moving-coboundary reduction and `B` uniqueness. Result: the `u^{-1}(1+log u)^M` rate is irrelevant to both the scalar criterion and uniqueness once the envelope vanishes; any vanishing envelope gives the same bounded-partial-sum criterion and uniqueness, while a nonvanishing envelope destroys both. The iff needs the explicit escape-family clause; repaired statement supplied.
- **Reproduce:** `python3 checks.py > checks.log`.

---

## 1. Setting and definitions

Let `E` be a real Banach space, `B_r={delta in E: ||delta|| <= r}`, with `r>0`. Along an admitted tube we have `u_k >= U_*`, `delta_k in B_r`, and
```
(M2)  delta_{k+1} = F_k(delta_k) + Psi_k(delta_k),   F_k(0)=0,   Lip(F_k) <= rho < 1,
      sup_{B_r}||Psi_k|| <= C_psi/u_k,   rho r + C_psi/U_* <= r,   delta_0 in B_r.
```
Let `c_k: B_r -> R` satisfy
```
c_k(delta) = b_k + ell_k(delta) + Q_k(delta,delta),   b_k := c_k(0),
L_c := sup_k Lip(c_k) < infinity,          C_c := sup_{k,delta in B_r}|c_k(delta)| < infinity.
```
Only uniform boundedness and uniform Lipschitzness are used below.

**Definition (tolerance-omega moving coboundary).** Given an envelope `omega: [U_*, infinity) -> [0, infinity)`, a bounded moving coboundary with coefficient `B` and tolerance `omega` is a triple `(A_k, B, theta_k)` with
```
sup_k sup_{B_r}|A_k| <= C_A < infinity,     sup_k Lip(A_k) <= L_A < infinity,
A_{k+1}(F_k(delta)+Psi_k(delta)) - A_k(delta) = c_k(delta) - B + theta_k(delta)   for all k>=0, delta in B_r,
|theta_k(delta)| <= omega(u_k)                                                     for all k>=0, delta in B_r.
```
No normalization `A_k(0)=0` is imposed (the periodic rescue requires bounded, not zero, `A_k(0)`).

**Exact-shooting escape hypothesis (E).** All assertions below that take a limit `N -> infinity` at fixed step `k` are made for a family of admitted histories of depth `N` satisfying
```
(E)  for every fixed j>=0,  u_j^{(N)} -> infinity  as N -> infinity.
```
This is satisfied by the two-loop-tuned Smith shooting band `u_j^{(N)} >= h + (A_L/2)(N-j)` for `0<=j<=N`, the setting in which the moving-CFN scalar criterion is used. A single finite-horizon tube without (E) is treated separately in Section 4 (C2).

---

## 2. Vanishing-tolerance collapse and uniqueness (T1)

**Theorem 1 (vanishing-tolerance collapse; `PROVED`).** Assume `(M2)`, `c_k` uniformly bounded and uniformly Lipschitz, and (E) for the family of admitted histories. Let `omega(v) -> 0` as `v -> infinity` (no rate assumption). If `(A_k, B, theta_k)` is a bounded moving coboundary with tolerance `omega`, then:
1. the scalar partial sums are bounded:
   ```
   sup_{N>=1} |sum_{k=0}^{N-1} (b_k - B)| <= 2 C_A ;
   ```
2. `B` is unique among all bounded moving coboundaries with tolerance `omega` (or with any other vanishing envelope) for the same data `(c_k, F_k, Psi_k)`.

*Proof.* (1) Fix a depth `N` and `0<=k<N`. Evaluate the coboundary at `delta=0`, using `F_k(0)=0`:
```
A_{k+1}^{(N)}(Psi_k^{(N)}(0)) - A_k^{(N)}(0) = b_k - B + theta_k^{(N)}(0).
```
Here and below superscript `(N)` records that `A_k, theta_k, Psi_k` may depend on the history of depth `N`; only the bound `sup_N sup_k |A_k^{(N)}| <= C_A` is used. Rewrite
```
A_{k+1}^{(N)}(0) - A_k^{(N)}(0)
 = b_k - B + theta_k^{(N)}(0) - [A_{k+1}^{(N)}(Psi_k^{(N)}(0)) - A_{k+1}^{(N)}(0)].
```
By the Lipschitz bound and `(M2)`, the bracket has absolute value at most `L_A C_psi/u_k^{(N)}`. Summing `j=0,...,k-1`:
```
|sum_{j=0}^{k-1}(b_j - B)| <= 2C_A + sum_{j=0}^{k-1} [ omega(u_j^{(N)}) + L_A C_psi/u_j^{(N)} ].
```
For fixed `k`, each `u_j^{(N)} -> infinity` by (E), so each term inside the finite sum tends to `0` (`omega(v) -> 0` and `1/v -> 0`). Letting `N -> infinity` gives
```
|sum_{j=0}^{k-1}(b_j - B)| <= 2C_A   for every k>=0.
```
Taking the supremum over `k` proves (1). The proof does not use any lower bound on the tolerance: even `omega(v)=1/(v log v)` or `1/v^2` forces the same bound.

(2) Suppose `(A_k, B, theta_k)` and `(A'_k, B', theta'_k)` are two bounded moving coboundaries with `sup|A_k|, sup|A'_k| <= C_A` and `sup Lip(A_k), sup Lip(A'_k) <= L_A`, with vanishing envelopes. Put `d_k := A'_k - A_k`, so `|d_k| <= 2C_A`, `Lip(d_k) <= 2L_A`. Subtracting the two coboundary equations gives
```
d_{k+1}(F_k(delta)+Psi_k(delta)) - d_k(delta) = (B'-B) + (theta'_k-theta_k)(delta).
```
At `delta=0`, with superscript `(N)`,
```
d_{k+1}^{(N)}(0) - d_k^{(N)}(0)
 = (B'-B) + (theta'_k-theta_k)^{(N)}(0) - [d_{k+1}^{(N)}(Psi_k^{(N)}(0)) - d_{k+1}^{(N)}(0)].
```
The last two terms are bounded in absolute value by `(omega(u_k^{(N)})+omega'(u_k^{(N)})) + 2L_A C_psi/u_k^{(N)} -> 0` as `N -> infinity` for fixed `k`. Hence for every fixed `k>=0`,
```
lim_{N -> infinity} [d_{k+1}^{(N)}(0) - d_k^{(N)}(0)] = B'-B.
```
By induction `d_k^{(N)}(0) - d_0^{(N)}(0) -> k(B'-B)`. Since `|d_k^{(N)}(0) - d_0^{(N)}(0)| <= 4C_A` for all `N`, `|k(B'-B)| <= 4C_A` for every `k>=0`, forcing `B'=B`. QED

---

## 3. Matching sufficiency and the sharp rate frontier (T2)

**Theorem 2 (matching sufficiency; `PROVED`).** Assume `(M2)`, uniform `L_c, C_c`, and suppose there are `B` and `M<infinity` with
```
sup_{N>=1} |sum_{k=0}^{N-1}(b_k - B)| <= M.
```
Let `C_theta := L_A C_psi`, `L_A := L_c/(1-rho)`. Then for every envelope `omega` satisfying `omega(v) >= C_theta/v` for all `v>=U_*`, there is a bounded moving coboundary with coefficient `B` and tolerance `omega`; explicitly
```
a_k^*(delta) := -sum_{n>=0} [ c_{k+n}(F_{k+n-1} o ... o F_k delta) - b_{k+n} ],   (F_{k,0}=Id),
alpha_0 := 0,  alpha_{k+1} := alpha_k + b_k - B,
A_k := alpha_k + a_k^*,  C_A := M + L_c r/(1-rho),  L_A := L_c/(1-rho),
theta_k(delta) := a_{k+1}^*(F_k delta + Psi_k(delta)) - a_{k+1}^*(F_k delta),
```
and `|theta_k(delta)| <= C_theta/u_k <= omega(u_k)`.

*Proof.* For `G_{k,n} := F_{k+n-1} o ... o F_k` (`n>=1`), `G_{k,0}=Id`, contraction gives `||G_{k,n} delta|| <= rho^n r`, hence `|c_{k+n}(G_{k,n}delta)-b_{k+n}| <= L_c rho^n r`; the series is absolutely and uniformly convergent with `|a_k^*| <= L_c r/(1-rho)`, `Lip(a_k^*) <= L_c/(1-rho)`, `a_k^*(0)=0`. Reindexing gives the exact identity
```
a_{k+1}^*(F_k delta) - a_k^*(delta) = c_k(delta) - b_k,
```
because `G_{k+1,n} o F_k = G_{k,n+1}`. Replacing `delta` by `F_k delta + Psi_k(delta)` adds exactly `theta_k(delta)`; Lipschitzness yields `|theta_k(delta)| <= Lip(a_{k+1}^*) ||Psi_k(delta)|| <= (L_c/(1-rho)) C_psi/u_k = C_theta/u_k`. Finally `A_{k+1}(F_k delta+Psi_k(delta)) - A_k(delta) = alpha_{k+1}-alpha_k + a_{k+1}^*(F_k delta+Psi_k(delta)) - a_k^*(delta) = (b_k-B)+(c_k(delta)-b_k+theta_k(delta)) = c_k(delta)-B+theta_k(delta)`. QED

**Corollary 2.1 (rate irrelevance; `PROVED`).** For envelopes with `omega(v) -> 0` and `omega(v) >= C_theta/v` eventually (in particular `omega(v)=C v^{-1}(1+log v)^M` for any `M>=0`, or any slower-decaying envelope), under (E) the following are equivalent:
```
(i) there exists a bounded moving coboundary with coefficient B and tolerance omega;
(ii) sup_N |sum_{k<N}(b_k - B)| < infinity,
```
and in the positive case `B` is unique. Changing `M` (or even changing the vanishing rate as long as `omega >= C/v` eventually) changes neither the criterion nor `B`; only the constants `C_A, C_v` change.

**Fast envelopes.** If `omega(v)=o(1/v)`, Theorem 2 is not available (the canonical `theta_k` from `Psi` is `O(1/u)`); the necessity direction (Theorem 1) still holds, so the equivalence can only become strictly stronger. We do not claim an exact iff at rates `o(1/v)` here.

---

## 4. Sharpness counterexamples (model class only; C1, C2)

**(C1) Nonvanishing tolerance destroys both the criterion and uniqueness (`COUNTEREXAMPLE`).**
Take `E=R`, `F_k(delta)=delta/2`, `Psi_k=0`, `r=1`, and `c_k(delta)=0` (so `b_k=0`). For any prescribed `B in R`, set
```
A_k(delta)=0,   theta_k(delta)=B,   C_A=0,  L_A=0,  C_theta=|B|.
```
Then `A_{k+1}(F_k delta+Psi_k(delta)) - A_k(delta)=0=c_k(delta)-B+theta_k(delta)` for all `k,delta`, and `|theta_k| <= |B|` (constant tolerance). Since `B` is arbitrary, uniqueness fails. Similarly, with `c_k(delta)=1` (`b_k=1`, partial sums `sum_{k<N}(b_k-0)=N` unbounded), take `B=0`, `A_k=0`, `theta_k=-1`: the coboundary holds with constant tolerance `1`. More generally any bounded sequence `b_k` with `sup_k|b_k-B| <= C` is absorbed by `A_k=0`, `theta_k=b_k-B` with constant tolerance `C`, regardless of divergence of partial sums (e.g. `b_k=1` linear drift, or `b_k=1/(k+1)` harmonic drift with `sum_{k<N} b_k=H_N`). Thus the vanishing of `omega` is the exact dividing line between a genuine bounded-partial-sum criterion and trivial absorbability.

**(C2) Without the escape hypothesis (E), vanishing tolerance need not force bounded partial sums (`COUNTEREXAMPLE`).**
Take a single finite horizon `N=8`, `F_k(delta)=delta/2`, `Psi_k=0`, `u_0=1`, `u_k=1-k/25` (`k=0,...,8`), `U_*=17/25`, `c_k(delta)=1`. Then `u_j` stays bounded away from infinity, so at fixed `k` the tolerance `omega(u)=2/u` (which vanishes at infinity) has a fixed positive value on this horizon. Choose `B=0`, `A_k=0`, `theta_k=-1`. The coboundary holds and `|theta_k|=1 <= 2/u_k` for all `k<=7` (since `u_k>=17/25` implies `2/u_k>=50/17>1`), while the partial sums are `S_k=k` and `S_8=8 > 2C_A=0`. The escape hypothesis (E) is therefore not removable: it is what makes `omega(u_j^{(N)}) -> 0` for every fixed prefix `j`.

---

## 5. Consequence for the published scalar criterion and ledger change

1. **Repair of the published "iff" statement.** The published scalar criterion for moving coboundaries with defect tolerance `C_theta u_k^{-1}(1+log u_k)^M` is correct in the exact-shooting setting but its statement omits hypothesis (E); its proof uses (E) when it lets `u_k -> infinity` at fixed `k`. Adding (E) makes both directions rigorous. Corollary 2.1 shows the stated tolerance `C_theta u_k^{-1}(1+log u_k)^M` is not special: any vanishing envelope above `c/v` produces the same bounded-partial-sum criterion and unique `B`.
2. **Strengthened uniqueness.** The earlier uniqueness proof uses `O(u_k^{-1}(1+log u_k)^M)` accumulation (`o(N)`). Theorem 1(2) shows any vanishing tolerance `omega(u_k) -> 0` gives uniqueness; even `sum_k omega(u_k)=o(N)` suffices. Constant tolerance breaks it (C1).
3. **Forcing/rate frontier.** For the tolerance class on exact-shooting tubes the scalar criterion is binary: `omega -> 0` and `omega >= c/v` imply bounded partial sums iff bounded moving coboundary with unique `B`; `omega -> 0` gives necessity always; nonvanishing `omega` (e.g. constant) makes every bounded scalar drift absorbable and `B` nonunique. This sharpens the scalar-reduction frontier and prevents citing the `log^M` tolerance as a weaker scalar hypothesis than bounded partial sums.
4. **Actual-Wilson scope.** Nothing here proves or refutes actual 4D SU(2) Wilson `(SI+)`, the bounded moving coboundary, `B_eff <= B_L`/`=B_L`, literal L10/`(E1)`, or the mass gap; those remain `OPEN` / conditional on the named Smith/Balaban readings. The counterexamples are finite-dimensional/model-class statements, never Wilson counterexamples.

## 6. Exact checks and reproducibility

`checks.py` (pure Python 3 stdlib `fractions`; deterministic; reads no files) produces `checks.log`, all PASS. Sections:
- **S0** rational dictionary check `gamma_2=51/121`.
- **S1** reference instance `lambda=1/2`, `b_k=2^{-k}`, `c_k(delta)=2^{-k}+delta`, exact bounded primitive `a_k(delta)=2(1-2^{-k})-2delta`, partial sums `2(1-2^{-N})<=2`, exact coboundary for `k<=7` on signed rational sample points, bounds `|a_k|<=3`, `Lip=2`.
- **S2** constant-tolerance counterexample: `c_k=0`, `A_k=0`, `theta_k=B` works for `B in {-2, 0, 3/2}`; linear drift `b_k=1` absorbed by `theta_k=-1`; harmonic drift absorbed by `theta_k=-1/(k+1)` with partial sums strictly increasing and `H_16>3`.
- **S3** finite-horizon non-escape witness: `u_k=1-k/25`, `u_k>=17/25`, `|theta|=1<=2/u_k`, `S_8=8`, exact coboundary.
- **S4** escaping-family obstruction: at `N=10^6`, `h=1`, `k=10`, `omega(v)=1/v`, sum error `< 1/50000`, so `10 <= 2+eps` is false; drifting scalar partial sums cannot be absorbed once `u_j^{(N)} -> infinity`.
- **S5** uniqueness collapse arithmetic: `4C_A/k` decreases to `0` for all tested `C_A>0`.

No floating-point or interval claim is needed; all identities are exact `Fraction` arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
