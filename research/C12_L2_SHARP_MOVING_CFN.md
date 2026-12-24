# Sharp moving-CFN constant, minimal B-uniqueness, and exact transient/saturated classification

## Integrator card

- **Claims / labels.** (1) Sharp moving-CFN remainder constant `C_v^sharp` with an exact rational tube-step witness matching it to relative error `8.4e-31` at `M=32`: `PROVED` (abstract difference-equation theorem; explicit upper bound + admissible lower witness). (2) Minimal `B`-uniqueness theorem allowing `Psi_k(0)!=0`, with quantitative bound and an exact constant-`u` counterexample when `u_k` does not diverge: `PROVED` + `COUNTEREXAMPLE` (model class only). (3) Exact transient/saturated classification: literal `(E1)` iff `c_k(F_{k,0}delta_0)=B_L`, exact minimax `inf_B sup_k|s_k-B|=(max s_k-min s_k)/2` (geometric saturated model `c/2`; the known `c=2,rho=1/2` case gives `1`), and sharp averaged constant `2C_a/u_0` (attained exactly): `PROVED` (abstract/model class). Errata: prior sharpened seed `C_v` proof step invalid as a general inference and constant non-sharp by `~1.1e10` at `M=32`; prior sharpened seed uniqueness proof silently assumes `Psi_k(0)=0`; prior scalar-reduction seed scalar iff needs `u_k` divergence or tube growth; literal `(E1)` target coefficient must be `B_L` (not arbitrary `B`).
- **Scope.** All unconditional results are exact real-analysis/difference-equation or explicit model-class theorems; **no actual 4D SU(2) Wilson statement is proved or refuted.** Actual-Wilson `(SI+)`, scalar `(C_const)`, `B_eff<=B_L`/`=B_L`, literal L10/`(E1)`, Smith/Balaban readings, and mass gap remain `OPEN`.
- **Constants.** `C_v^sharp = (1+q)^2 K_log [C_r+C_theta K_u] + [(C_c+C_a+|B|) beta_+ (1+q)^2 K_u + |B|C_a(1+q)/U_*] / (1+log v_-)^M`, with `q=C_a/U_*^2`, `v_-=U_*-C_a/U_*`, `beta_+ = A+C_c/U_*+C_r U_*^{-2}(1+log U_*)^M`, `K_u=(1-beta_+/U_*)^{-1}`, `K_log=((1+log U_*)/(1+log v_-))^M`. Threshold: `U_*>=1`, `q<1`, `beta_+<U_*`, `1+log v_->0`, `C_c/U_*+C_r U_*^{-2}(1+log U_*)^M < A`. At `M=32, U_*=10^30, A=1,B=0,C_a=C_c=0.1,C_r=C_theta=1`: `C_v^sharp=2.000…` vs `2.29e10` (prior sharpened seed), `2953.6` (log-repaired 286+), `8.59e10` (prior M1/scalar seeds).
- **Files.** `REPORT.md`, `checks.py`, `checks.log` (**34 PASS, 0 FAIL**, pure Python 3 stdlib, deterministic), `CLAIM.md`.
- **One-line public summary.** An independent exact re-derivation yields a sharp, asymptotically optimal moving-coboundary CFN constant (eliminating the inherited `2^M` loss), a minimal B-uniqueness theorem with a sharp failure counterexample, and exact minimax/sharp averaged constants for the transient saturated `B_eff=B_L` model; all 4D Wilson targets remain open.
- **Opening exploited.** prior C17 moving-CFN package (M1/M2, prior sharpened seed Thm 1, prior scalar-reduction seed Thm A, prior moving seed Thm 1-3): inherited `C_v` constants carry a `~2^M` loss from `1+log u <= 2(1+log v)`; prior sharpened seed's "sharpened" proof has an invalid inverse-step inference; uniqueness/scalar-iff proofs hide `u_k` growth or `Psi_k(0)=0`; transient minimax was only computed for one geometric case and averaged constant `3C_a+2C_theta/A_L` was not sharp.
- **Ledger item moved.** Moving-CFN C_v/B-uniqueness and transient/saturated B_eff item: from `OPEN` to decided in the abstract/model class (`PROVED` sharp constant + optimality witness + minimal uniqueness + counterexample + exact transient/saturated minimax/averaged constants), with explicit open actual-Wilson inputs listed in §6.

---

## 1. Setting and exact residual identity

Let `A>0`, `B in R`, `M>=0`, `U_*>0`, `C_a,C_c,C_r,C_theta>=0`. Along a tube orbit `u_k>=U_*`, `k=0,...,N`, assume
```
beta_{k+1} := u_k - u_{k+1} = A + c_k/u_k + r_k,
|a_k|<=C_a,  |c_k|<=C_c,  |r_k|<=C_r u_k^{-2}(1+log u_k)^M,
|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M,
a_{k+1} - a_k = c_k - B + theta_k,          (1)
```
where `a_k,c_k,theta_k` are short for the values at the orbit point `delta_k` (so (1) is the evaluated moving coboundary `a_{k+1}(F_k delta_k+Psi_k(delta_k))-a_k(delta_k)=c_k(delta_k)-B+theta_k(delta_k)`; no `a_k(0)=0` normalization). Define `v_k := u_k + a_k/u_k` and `e_k := v_{k+1}-v_k+A+B/v_k`.

**Lemma 1 (exact residual identity; `PROVED`).** On every tube step,
```
e_k = -r_k + theta_k/u_{k+1} + (c_k+a_k-B) beta_{k+1}/(u_k u_{k+1}) - B a_k/(u_k^2 v_k)      (2)
    = B(1/v_k - 1/u_{k+1}) + (c_k+a_k) beta_{k+1}/(u_k u_{k+1}) + theta_k/u_{k+1} - r_k.     (2')
```
*Proof.* Substitute `u_{k+1}=u_k-beta_{k+1}` and `a_{k+1}=a_k+c_k-B+theta_k` into `v_{k+1}-v_k+A+B/v_k`; group `B(1/v_k-1/u_{k+1})` and `(c_k+a_k)(1/u_{k+1}-1/u_k)` and use `1/u_{k+1}-1/u_k=beta_{k+1}/(u_k u_{k+1})`. The algebraic equivalence of (2) and (2') follows from `u_{k+1}-v_k=-(beta_{k+1}+a_k/u_k)` and `(beta u_k+a_k)u_k=beta u_k v_k+a_k u_{k+1}`. Exact `Fraction` checks: `checks.log` S0.1. ∎

## 2. Sharp moving-CFN constant `C_v^sharp` (`PROVED`) and optimality

**Theorem 1 (sharp remainder constant).** Under the bounds of §1, assume `U_*>=1`, `q:=C_a/U_*^2<1`, `beta_+:=A+C_c/U_*+C_r U_*^{-2}(1+log U_*)^M<U_*`, `1+log v_->0` with `v_-:=U_*(1-q)`, and `C_c/U_*+C_r U_*^{-2}(1+log U_*)^M<A`. Then for every tube step,
```
|e_k| <= C_v^sharp v_k^{-2}(1+log v_k)^M,
C_v^sharp := (1+q)^2 K_log [C_r + C_theta K_u]
   + [(C_c+C_a+|B|) beta_+ (1+q)^2 K_u + |B| C_a (1+q)/U_*] / (1+log v_-)^M,
K_u := (1-beta_+/U_*)^{-1},   K_log := ((1+log U_*)/(1+log v_-))^M.
```
*Proof.* Since `0<beta_{k+1}<=beta_+<U_*` and `u_k>=U_*`, `u_{k+1}=u_k-beta_{k+1}>=u_k-beta_+>0`; also `|a_k|/u_k^2<=C_a/U_*^2=q`, so `v_k/u_k in [1-q,1+q]` and `v_k>=U_*(1-q)=v_->0`. Hence
```
(v_k/u_k)^2 <= (1+q)^2,   v_k^2/(u_k u_{k+1}) = (v_k/u_k)^2 (u_k/u_{k+1}) <= (1+q)^2 K_u,
u_k/u_{k+1} <= K_u,       1+log v_k >= 1+log(u_k(1-q)) >= 1+log v_-,
(1+log u_k)^M/(1+log v_k)^M <= K_log,   1/(1+log v_k)^M <= 1/(1+log v_-)^M.
```
Take absolute values in (2'), multiply by `v_k^2/(1+log v_k)^M`, and use `|c_k+a_k-B|<=C_c+C_a+|B|`, `beta_{k+1}<=beta_+`, `|B||a_k| v_k^2/(u_k^2 v_k) <= |B| C_a (1+q) v_k/(u_k u_k)?` precisely `|B||a_k| v_k^2/(u_k^2 v_k)(1+log v_k)^{-M} = |B||a_k| v_k/(u_k^2(1+log v_k)^M) <= |B|C_a(1+q)/(U_*(1+log v_-)^M)`. Summing the four terms gives the claimed constant. ∎

**Theorem 2 (asymptotic optimality and exact saturation).** Fix `A>0`, `B`, `C_r,C_theta>0`, and `C_a>0`. For every `epsilon>0` there exist `U_*` and an admissible one-step tube datum satisfying all bounds of §1 with
```
|e_k| v_k^2 / (1+log v_k)^M >= C_r + C_theta - epsilon.
```
In the large-`U_*` regime the upper constant satisfies `C_v^sharp = (C_r+C_theta)(1+O(A/U_*+M/(U_*(1+log U_*)))+O(q))`, so `lim_{U_*->infinity} (optimal constant)/(C_r+C_theta)=1`; no valid constant can be below `C_r+C_theta`.

*Proof (construction).* For `u_0` large let `L_0=1+log u_0`, `T=C_theta L_0^M/u_0`, `R=C_r L_0^M/u_0^2`. Take `c=C_c`, `theta=T`, `r=-R`, `B=0`, `C_a=(C_c+T)/2` (or any larger bound), `a_0=-C_a`, `a_1=+C_a`; then `a_1-a_0=c-B+theta` and all bounds hold with equality in the `theta,r` bounds. Formula (2') gives `e=-r+theta/u_1+c beta/(u_0 u_1)>=R+T/u_1` up to the nonnegative `c` term, while `v/u_0=1-C_a/u_0^2->1`; hence `e v^2/(1+log v)^M >= C_r(1+o(1))+C_theta(1+o(1))`. ∎

**Exact certified witness (`checks.log` S2).** For `M=0, U_*=10^30, A=1, B=0, C_a=C_c=1/10, C_r=C_theta=1`, the rational tube step `u_0=U_*+2`, `c=1/10`, `theta=1/u_0`, `r=-1/u_0^2`, `a_0=-1/20`, `a_1=a_0+c+theta` satisfies every hypothesis and gives `|e|v^2=2.05` vs exact `C_v^sharp=11/5=2.2` (non-log term not tight at `M=0`). For the actual target `M=32`, the full-bound witness `u_0=10^30+2`, `theta=(1+log u_0)^32/u_0`, `r=-(1+log u_0)^32/u_0^2`, `c=1/10`, `C_a=(c+theta)/2`, `a_0=-C_a`, `a_1=C_a` yields `|e|v^2/(1+log v)^32 = 2.00000000000000000000` and `ratio/C_v^sharp = 1 - 8.43e-31`. Thus `C_v^sharp` is tight to 30 digits, while at the same parameters prior sharpened seed gives `2.290649e10`, its log-repaired version `2953.64`, and prior M1/scalar seeds `8.589935e10` (factor `1.15e10`, `1.48e3`, `4.29e10` improvements).

**Erratum/audit of prior sharpened seed.** (i) The printed step "`u_k<=(4/3)v_k` hence `u_k^{-2}<=(16/9)v_k^{-2}`" is invalid as a general inference (`u=1,v=3` satisfies the premise but not the conclusion; exact check S1.1). Within the allowed band `v_k in [3u_k/4,5u_k/4]` the correct sharp factor is `25/16` from `v_k<=(5/4)u_k` (S1.2), giving the valid improved constant `C_v^{286+}=(25/16)[(1+log(5/4))^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` in the same threshold regime; at `M=32` this replaces `2^32` by `(1+log(5/4))^32≈6.4e2`, improving prior sharpened seed by `~7.8e6` (S1.3-S1.4, S2.7). (ii) All inherited constants (`4[6A(...)+2^M(C_r+4C_theta)]`, etc.) remain valid upper bounds but are not exact; the `2^M` loss is an artifact of bounding `1+log u<=2(1+log v)` instead of comparing `u` and `v` directly.

## 3. Minimal `B`-uniqueness theorem and sharp counterexample

**Theorem 3 (`B` uniqueness with `Psi_k(0)!=0`; `PROVED`).** Suppose two bounded moving coboundaries `(a_k,B,theta_k)` and `(a'_k,B',theta'_k)` satisfy (1) for the same `c_k,F_k,Psi_k` along a tube with `|a_k|,|a'_k|<=C_a`, `Lip(a_k),Lip(a'_k)<=L_a`, `|theta_k|,|theta'_k|<=C_theta u_k^{-1}(1+log u_k)^M`, and `|Psi_k(0)|<=C_psi/u_k`. Then `B=B'`.

*Proof.* Put `d_k:=a'_k-a_k`; `|d_k|<=2C_a`, `Lip(d_k)<=2L_a`. Subtract the two coboundaries at `delta=0` (using `F_k(0)=0`, `delta_{k+1}=Psi_k(0)`):
```
d_{k+1}(Psi_k(0)) - d_k(0) = (B-B') + (theta'_k-theta_k)(0).
```
Writing `d_{k+1}(Psi_k(0))=d_{k+1}(0)+[d_{k+1}(Psi_k(0))-d_{k+1}(0)]` and summing `k<N`:
```
N(B-B') = d_N(0)-d_0(0) - sum_{k<N}(theta'_k-theta_k)(0) + sum_{k<N}[d_{k+1}(Psi_k(0))-d_{k+1}(0)].
```
Hence
```
N|B-B'| <= 2C_a + 2C_theta sum_{k<N} u_k^{-1}(1+log u_k)^M + 2L_a C_psi sum_{k<N} u_k^{-1}.   (3)
```
Along any tube with `beta_{k+1}>=beta_->0` (in particular `beta_->A/2` under §2 threshold), `u_k>=U_*+beta_-(N-k)` for `k<=N`, so `sum_{k<N}u_k^{-1}=O((1/beta_-) log N)` and `sum_{k<N}u_k^{-1}(1+log u_k)^M=O((1/beta_-)(log N)^{M+1})`; both are `o(N)`. Divide (3) by `N` and let `N->infinity`: `|B-B'|<=0`. ∎

In the exact-coboundary case `theta=theta'=0`, (3) gives the quantitative bound `|B-B'|<=2C_a/N` for all `N` (hence `B=B'`); with the tolerated error, `|B-B'|<=[2C_a+O((log N)^{M+1})]/N`.

**Theorem 4 (necessity of divergence; `COUNTEREXAMPLE`, abstract/model class).** Without a divergence/tube-growth hypothesis on `u_k`, both uniqueness and the scalar iff criterion fail. Take `A=1`, `c_k=0` (`C_c=0`), `r_k=-1` (`C_r=1`), `F_k(0)=0`, `Psi_k=0`, `u_k=1` for all `k` (`U_*=1`, `beta_{k+1}=1+0-1=0`), `C_a=1/10`, `C_theta=1`, `M=0`. Then:
- `B=0`, `a_k=0`, `theta_k=0` satisfies (1);
- `B'=1`, `a'_k=0`, `theta'_k=1` also satisfies (1) (`|theta'_k|=1<=C_theta u^{-1}=1`).

Thus `B=0` and `B'=1` are both valid with bounded `a,a'` and all bounds satisfied; and the scalar sequence `c_k(0)=0` has bounded partial sums for `B=0` but unbounded partial sums `-N` for `B'=1`, while a bounded moving coboundary for `B'=1` exists. Exact checks S3.2-S3.4. The repair of the prior scalar-reduction seed scalar-iff proof also avoids its "`u_k->infinity` at fixed `k`" step: summing the `delta=0` relation directly gives `|sum_{k<N}(b_k-B_1)| <= 2C_A+2C_theta sum u_k^{-1}(1+log u_k)^M+L_a C_psi sum u_k^{-1}`, finite in `N` under tube growth, so bounded partial sums follow without any free-`u` limit.

**Audit of prior sharpened seed uniqueness.** Its proof evaluates at `delta=0` with `F_k(0)=0, Psi_k(0)=0`; `Psi_k(0)=0` is not in `(M2)` (which only assumes `sup||Psi_k||<=C_psi/u_k`). Theorem 3 supplies the missing Lipschitz term `2L_a C_psi sum u_k^{-1}`; the conclusion `B=B'` survives, but the printed proof had a gap.

## 4. Transient/saturated `B_eff` classification (`PROVED`)

Let `s_k:=c_k(F_{k,0}delta_0)` be the orbit coefficient sequence (`F_{k,0}=F_{k-1} o ... o F_0`), and let the literal `(E1)` target be `beta_{k+1}=A_L+B_L/u_k+r_k` with `|r_k|<=C_*u_k^{-2}(1+log u_k)^M`.

**Theorem 5 (exact literal-`(E1)` criterion).** Under `(M1')-(M2')` (uniform Lipschitz `c_k`, `|c_k(delta)-c_k(F^k delta_0)|<=L_c||delta-F^k delta_0||`, `||eta_k||<=C_psi/((1-rho)u_k)`) and exact-shooting histories with `u_k->infinity` at each fixed `k`, literal `(E1)` with coefficient `B_L` holds for every fixed `k` iff
```
c_k(F_{k,0} delta_0) = B_L   for every k>=0.        (T_center)
```
If `c_k` is not identically `B_L` along the orbit, then for every fixed `B` there is a fixed `k` with `c_k(F_{k,0}delta_0)!=B` and the scaled residual ratio `|c_k(F_{k,0}delta_0)-B| u_k/(1+log u_k)^M -> infinity`.

*Proof.* `beta_{k+1}=A_L+[c_k(F_{k,0}delta_0)+O(L_c C_psi/((1-rho)u_k))]/u_k+r_k`; the perturbation is `O(u_k^{-2})`, absorbable into `r_k`. Comparing with `A_L+B_L/u_k+O(u_k^{-2}(1+log u_k)^M)` and letting `u_k->infinity` at fixed `k` gives `c_k(F_{k,0}delta_0)=B_L`. Conversely (T_center) gives `(E1)`. ∎

**Correction/scope note.** The target coefficient must be `B_L`: the phrases "literal `(E1)` with fixed `B` iff `c_k(F^k delta_0)=B`" in prior moving seed/289 are only consistent when `B=B_L`; for `B!=B_L` the condition would produce coefficient `B`, not `B_L`.

**Theorem 6 (exact minimax for saturated transients).** For any bounded scalar orbit sequence `(s_k)` with `l:=inf_k s_k`, `u:=sup_k s_k`,
```
inf_{B in R} sup_{k>=0} |s_k-B| = (u-l)/2,     attained uniquely at B=(u+l)/2.
```
For the geometric saturated transient `s_k=B_L-c rho^k` (`c>0`, `0<rho<1`), the range is `[B_L-c,B_L]` (including the limit `B_L`), so
```
inf_B sup_{k>=0}|s_k-B| = c/2,     attained at B=B_L-c/2.
```
For `c=2, rho=1/2` (`s_k=B_L-2^{1-k}`) this gives `1` at `B=B_L-1`, recovering the known value; the centered orbit `delta_0=0` gives `s_k=B_L`, literal `(E1)` with `B_L,M=0`. For non-geometric transients the same half-diameter formula is exact; a bounded sequence with a jump of size `2` still has minimax `1` regardless of decay rate.

*Proof.* `sup_k|s_k-B|=max(u-B,B-l)`; the maximum is at least `(u-l)/2` by the triangle inequality and equals it at `B=(u+l)/2`. For `s_k=B_L-c rho^k`, the set `{s_k}` has infimum `B_L-c` (at `k=0`) and supremum `B_L` (limit), giving `c/2`. Exact checks S4.1-S4.4. ∎

**Theorem 7 (sharp averaged bound).** Under (1) with `theta_k=0` (exact coboundary),
```
sum_{j=0}^{N-1} (c_j-B)/u_j = a_N/u_{N-1} - a_0/u_0 + sum_{j=1}^{N-1} a_j(1/u_{j-1}-1/u_j),
```
hence
```
|sum_{j<N}(c_j-B)/u_j| <= 2C_a/u_0 <= 2C_a/U_*,
```
and the constant `2C_a` is attained exactly: `a_0=-C_a`, `a_j=+C_a` (`j>=1`), `c_0-B=2C_a`, `c_j=B` (`j>=1`) gives `S_N=2C_a/u_0` for every `N>=1`. With generated `theta_j=a_{j+1}(F_j delta_j+Psi_j(delta_j))-a_{j+1}(F_j delta_j)` (`|theta_j|<=L_a C_psi/u_j`), the bound becomes
```
|S_N| <= 2C_a/u_0 + L_a C_psi sum_{j<N} u_j^{-2} <= [2C_a + L_a C_psi(1/U_*+2/A_L)]/U_*
```
along any tube with `beta>=A_L/2`, improving the inherited `C_avg=3C_a+2C_theta/A_L`. For the general moving-coboundary tolerance `|theta_j|<=C_theta u_j^{-1}(1+log u_j)^M` (without generated-`theta` structure), the extra term is
```
C_theta sum_{j<N} u_j^{-2}(1+log u_j)^M <= C_theta [ 1/U_*^2 + (2/A_L) * (1/U_*) * sum_{r=0}^M M!/(M-r)! (1+log U_*)^r ],
```
so the un-logged `C_avg` formula is valid only for `M=0` generated `theta`; for `M=32` it is too small by the polynomial factor `P_M(1+log U_*)`. Exact checks S4.8-S4.12 verify the identity, exact saturation at `2C_a`, the square-sum bound, and the `M=2` integral formula numerically.

## 5. Reproducible checks

`python3 checks.py` (pure Python 3 stdlib: `fractions`, `decimal`; deterministic; reads no files) -> `checks.log`: **SUMMARY PASS=34 FAIL=0**. Sections: S0 exact residual identity over `Q`; S1 prior sharpened seed inference audit and exact corrected 286+ constant; S2 exact M=0 comparison and tight M=32 witness (ratio/C_sharp=1−8.43e-31); S3 B-uniqueness difference identity, constant-`u` counterexample, harmonic tube bound; S4 saturated minimax, literal-`(E1)` criterion, raw ratio `log10=24.6499` at `u=10^100,M=32`, exact `2C_a` saturation, summation-by-parts and integral identities.

## 6. Remaining `OPEN` actual-Wilson inputs and verdict summary

All actual 4D SU(2) Wilson inputs remain `OPEN`: the actual block-map moving coboundary `(MC)`/`(SI+)` or scalar `(C_const)` sequence `c_{2,k}(R_*^G)`; uniform-in-`R` `(O4c)/(LOC2*)` readings `(W),(H),(A),(TL)`; `(O4b+)`, `(F1-lin)`, `(CH2)`; coefficient comparison `B<=B_L`/`B=B_L`; Gaussian-orbit transient condition `c_k(F_{k,0}delta_0)=B_L` for literal `(E1)`; named Smith/Balaban print readings; `E`, `(I1),(I2)`, UV transfer, mass gap. No actual-Wilson `B_eff`, `(SI+)`, L10, or `(E1)` is proved or refuted here.

| Claim | Label |
|---|---|
| Lemma 1 exact residual identity | PROVED |
| Theorem 1 sharp `C_v^sharp` upper bound | PROVED (abstract) |
| Theorem 2 optimality lower witness; exact M=32 saturation | PROVED + certified NUMERICAL witness |
| prior sharpened seed `C_v` inference erratum, 25/16 and log-aware repair | ERRATUM / PROVED algebra |
| Theorem 3 `B` uniqueness with `Psi_k(0)!=0` | PROVED |
| Theorem 4 constant-`u` non-uniqueness and scalar-iff failure | COUNTEREXAMPLE (model class) |
| Theorem 5 literal `(E1)` iff `c_k(F_{k,0}delta_0)=B_L` | PROVED (model class) |
| Theorem 6 minimax half-diameter; geometric `c/2`, `1` for `c=2,rho=1/2` | PROVED |
| Theorem 7 sharp averaged `2C_a/u_0` and general `theta` correction | PROVED |
| Actual 4D SU(2) Wilson L10/`(E1)`/`(SI+)`/`B_eff`/mass gap | OPEN |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
