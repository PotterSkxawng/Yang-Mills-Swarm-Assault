# All-time positive-semigroup sharpness for cubic twisted-ratio thresholds

## Integrator card

- **Ledger item moved:** C04-L4 - twisted-ratio constraints with `z/A`/neutral spectral input; partial-twist blindness and sharp witnesses (all-time positive-semigroup root refinement and scope verdict).
- **Claims and labels:**
  1. **Theorem 1 (`PROVED`, finite-dimensional cubic-symmetric all-T positive convolution-semigroup class; exact algebra).** For the cubic centre-flux group `K = F_2^3`, restrict sharpness kernels to symmetric cubic convolution kernels whose nonnegative sector eigenvalues `(A,B,C)` (one value on each twist class, weight 1/2/3) have strictly positive `T`-th-root kernels for every `T >= 1`. For neutral trace bound `z <= A0`, put `delta_A := (delta - A0)/(1 + A0)` and `P_A := delta_A/(1 + delta_A) = (delta - A0)/(1 + delta)`. For every proper spanning cubic twist-class subset `S`, the sharp uniform-defect threshold is `eps_S^sem(A0) = P_A / K_S^sem(delta_A)` with exact algebraic constants below; for all seven twists `K_all^sem = 7/8` is unchanged.
  2. **Theorem 2 (`PROVED`, exact symbolic inequalities).** `K_S^sem(delta_A) < K_S^LP` strictly for every proper spanning cubic class subset (`{T1}`, `{T1,T2}`, `{T1,T3}`, `{T2,T3}`), with explicit strictly positive all-T root-positive boundary witnesses achieving equality and sharpness at every `T >= 1`. The all-T semigroup threshold is strictly weaker (more permissive) than the fixed-time LP threshold.
  3. **Theorem 3 (`PROVED` scope correction / negative transfer).** The constants `K_S^sem` are NOT improved thresholds for single-time finite-N Wilson kernels: a kernel at time depth `T` needs only one positive `T`-th root, not all `T`. The fixed-time LP boundary kernels are strictly positive at `T=1` and have strictly positive cube roots at `T=3`, so the LP constants remain sharp in the single-time positive-spectrum class and hence uniformly over time depths. The proposed transfer of `K_S^sem` to finite-N Wilson algebra is refuted; `K_S^sem` is exact only for the all-T semigroup subclass.
  4. **Actual-Wilson dynamical layer (`OPEN`).** Actual 4D SU(2) Wilson values `z_N`, `r_{k,N}`, `X_N` and the minimal missing input `z_N <= A` plus twist deficits on a spanning set remain untouched and OPEN.
- **Scope:** finite-dimensional cubic-symmetric positive convolution/branching kernels on `Z_2^3`; not actual 4D SU(2) Wilson transfer operators. No actual-Wilson value, gap, continuum theorem or Clay claim is made.
- **Exact constants:** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `P = delta/(1+delta) = 1.220628622225587...e-4`; at `A0=0`: `a1 = 4.069093202018...e-5`, `K1^sem = 1.499938966913305...`, `b12 = 0.031012039534342...`, `K12^sem = 0.992480194618205...`, `a13 = 2.034622490248...e-5`, `K13^sem = 0.999996608985514...`, `b23 = 20479.650007853...`, `K23^sem = 1.249963380068518...`, `K_all^sem = 7/8`; fixed-time LP values `(3/2, 1, 1, 5/4, 7/8)`.
- **Files:** `REPORT.md` (this file), `checks.py`, `checks.log` (`SUMMARY PASS=59 FAIL=0`, pure Python 3 stdlib, deterministic, no file reads, exact `Fraction` polynomial/identities and 110-digit `Decimal` root brackets).
- **One-line public summary:** Restricting cubic twisted-ratio sharpness to all-time strictly positive convolution semigroups yields exact algebraic threshold constants strictly below the fixed-time LP values, but the restriction does not transfer to single-time finite-N Wilson thresholds, whose LP constants remain sharp at time depths 1 and 3.
- **Opening exploited -> result -> ledger change:** inherited shape-resolved Walsh/LP algebra, the cubic time-depth root-positivity audit (sharp LP vertices fail positive roots at `T=10,8,16,15`; pure-A iff `T<=9`), partial-twist sharpness witnesses and the unclaimed all-T positive-semigroup refinement opening -> exact all-T semigroup theorem with closed-form roots and factorized all-T positive witnesses, plus proof that the proposed finite-N threshold transfer fails -> C04-L4 sharp-witness/root-positivity branch moves from "fixed-time sharp; all-T semigroup refinement unclaimed" to "all-T semigroup thresholds solved exactly; single-time finite-N LP thresholds unchanged; actual-Wilson input still OPEN".
- **Checks:** `python3 checks.py > checks.log` -> `SUMMARY PASS=59 FAIL=0`.

---

## 1. Setting and inherited cubic dictionary

Let `K = Z_2^3` with the standard dot product and characters `chi_e(k) = (-1)^(e.k)`. For a finite-volume reflection-positive centre-graded transfer operator with centre-twist traces `Z_e = Tr(Pi_e R^T)`, put `Z = sum_e Z_e`, `p_e = Z_e/Z`, `z = Z_0 - 1`, `p_flux = 1 - p_0`, `r_k = sum_e chi_e(k) p_e`, `d_k = 1 - r_k`. The exact Walsh identities are

```
d_k = 2 sum_{e:k.e=1} p_e,   p_flux = (1/8) sum_{k != 0} d_k,
X := log Z = log(1+z) + log(1/(1-p_flux)).
```

Cubic `S_3` symmetry splits the seven nonzero characters/sectors into weights 1, 2, 3 of sizes 3, 3, 1. A symmetric cubic convolution kernel is specified by eigenvalues `(1; A on each weight-1 mode, B on each weight-2 mode, C on each weight-3 mode)`; its eight entries by simplex weight of `g` are

```
f0 = 1 + 3A + 3B + C,
f1 = 1 + A - B - C,
f2 = 1 - A - B + C,
f3 = 1 - 3A + 3B - C,
```

over `8`, and the cubic twist deficits and flux are

```
Z = 1 + 3A + 3B + C,   p_flux = (3A + 3B + C)/Z,
d1 = 2(A + 2B + C)/Z,  d2 = 4(A + B)/Z,  d3 = 2(3A + C)/Z,
3 d1 + 3 d2 + d3 = 8 p_flux.
```

The exact criterion `X <= c := 1/8192 = log(1+delta)` is `z + phi <= delta`, equivalently `p_flux <= (delta - z)/(1+delta)`. Under `z <= A0`, failure requires `p_flux > P_A := (delta - A0)/(1+delta) = delta_A/(1 + delta_A)`, where `delta_A := (delta-A0)/(1+A0)`.

## 2. All-T positive semigroup and necessary log-cone

Define the **all-T positive cubic semigroup** `C_all-T` as the set of kernels with `A,B,C > 0` (strict positivity; boundary cases by limits) such that for every integer `T >= 1` the root kernel with eigenvalues `(1; A^{1/T}, B^{1/T}, C^{1/T})` has all entries `f0,f1,f2,f3 > 0`. At boundary `p_flux = P_A` the base flux sum is fixed:

```
3A + 3B + C = delta_A.
```

Put `b := B/A > 0`, `c := C/A > 0`, so `A = delta_A/(3 + 3b + c)`. For the root at depth `T`, write `s = 1/T`, `mu_A = e^{-us}` etc. Positivity for all large `T` (small `s`) gives the necessary log-cone inequalities, obtained from the first-order terms of `f1,f2,f3`:

```
first-order conditions:  v+w >= u,  u+v >= w,  3u-3v+w >= 0
equivalent in (A,b,c):   A b c <= 1,  c >= A b,  c <= b^3 / A.   (LC)
```

Equivalently, for every all-T positive kernel with boundary flux sum `delta_A`, the ratios must obey (LC). Since `P_A = delta_A/(1+delta_A)`, the boundary deficits are `d_k = P_A L_k`, where

```
L1 = 2(1 + 2b + c)/(3 + 3b + c),
L2 = 4(1 + b)/(3 + 3b + c),
L3 = 2(3 + c)/(3 + 3b + c).
```

Thus the sharp uniform threshold on a subset `S` is `eps_S^sem = P_A L_S^*` with `L_S^* := min max_{k in S} L_k` over all feasible `(A,b,c)` satisfying (LC) and boundary flux sum. Set `K_S^sem := 1/L_S^*`. The next section solves the four constrained minimizations and verifies all-T positivity of the minimizers.

## 3. Exact all-T semigroup constants (Theorem 1 and 2)

Write `delta_A` simply as `d` in this section. Solving the constrained minimization of `L_S` under (LC) gives:

| `S` | minimizer parameters (`A,B,C` in terms of root of a scalar polynomial) | scalar equation | `K_S^sem` |
|---|---|---|---|
| `{T1}` | `(a, a^2, a^3)` | `3a + 3a^2 + a^3 = d`, `a=(1+d)^{1/3}-1` | `(3+3a+a^2)/(2(1+a)^2)` |
| `{T1,T2}` | `(b^3, b^4, b^3)` | `4b^3 + 3b^4 = d` | `(4+3b)/(4(1+b))` |
| `{T1,T3}` | `(a, a, a^2)` | `6a + a^2 = d`, `a=sqrt(9+d)-3` | `(6+a)/(6+2a)` |
| `{T2,T3}` | `(A, A b, A(2b-1))`, `A=d/(5b+2)` | `d b(2b-1) = 5b+2`, i.e. `2d b^2-(d+5)b-2=0` | `(5b+2)/(4(1+b))` |
| all seven | `(d/7, d/7, d/7)` | - | `7/8` |

**Derivation of minima.** Let `S_bc = 3+3b+c`; note `A=d/S_bc`.

- `S={T1}`: `L1 = 2(1+2b+c)/S_bc` is strictly increasing in both `b,c` (`dL1/db = 2(6-2c)/S_bc^2`, `dL1/dc = 2(4+2b)/S_bc^2`; in the minimizing region `c<3`). Constraints `c >= A b` and `c <= b^3/A` force `b >= A` and `c >= A b >= A^2`. The minimum is at the simultaneous intersection `c = A b = b^3/A`, i.e. `b=A`, `c=A^2`; the boundary equation gives `3A+3A^2+A^3=d`, so `A=a`, `(b,c)=(a,a^2)`.
- `S={T1,T2}`: `L1=L2` iff `c=1`. For `c<=1`, `max=L2=4(1+b)/S_bc`, decreasing in `c`; for `c>=1`, `max=L1`, increasing in `c` near the feasible range. Thus the minimum occurs at `c=1`; then `L2` is increasing in `b`, and `c <= b^3/A` with `c=1` gives `b^3 >= A`. At fixed `c=1`, `A=d/(4+3b)` and `b^3>=A`; the minimum is at `b^3=A`, so `d=4b^3+3b^4`; eigenvalues `(b^3,b^4,b^3)`.
- `S={T1,T3}`: `L1<L3` iff `b<1`, and `L1>L3` iff `b>1`. For `b<1`, `L3` decreases in `b` and increases in `c`; for `b>1`, `L1` increases in `b` (for `c<3`). Thus the minimum is at the crossing `b=1`; there `L3=2(3+c)/(6+c)` increases in `c`, while constraint `c >= A b = A` gives minimum `c=A`. The boundary `d=6A+A^2` gives `A=sqrt(9+d)-3`; eigenvalues `(A,A,A^2)`.
- `S={T2,T3}`: `L2=L3` iff `c=2b-1`. For `c<2b-1`, `max=L2`; for `c>2b-1`, `max=L3`; the minimizer lies on the crossing `c=2b-1`, where `L2=4(1+b)/(5b+2)` decreases in `b`. Constraint (LC1) `A b c <= 1` bounds `b`: with `A=d/(5b+2)` and `c=2b-1`, it reads `d b(2b-1)/(5b+2) <= 1`. Hence the minimum is at equality `A b c = 1`, giving `d b(2b-1)=5b+2`; the positive root is `b=[(d+5)+sqrt((d+5)^2+16d)]/(4d)`.
- All seven: `3d1+3d2+d3=8p_flux` gives `max(d1,d2,d3) >= 8p_flux/7`, with equality iff `d1=d2=d3`, which in eigenvalue coordinates forces `A=B=C=d/7`. The equal kernel is all-T positive, so `K_all^sem=7/8`.

**Strict symbolic improvement over LP constants.** For any positive root:

```
3/2 - K1^sem = (3a+2a^2)/[2(1+a)^2] > 0,
1 - K12^sem = b/[4(1+b)] > 0,
1 - K13^sem = a/[2(3+a)] > 0,
5/4 - K23^sem = 3/[4(1+b)] > 0,
```

while `K_all^sem = K_all^LP = 7/8`. Therefore every proper spanning cubic class subset has strictly smaller `K_S^sem` and strictly larger (weaker) certifyable defect threshold `eps_S^sem > eps_S^LP`.

**Exact boundary constants at `A0=0` (`d=delta`):**

| `S` | `K_S^LP` | `K_S^sem` | `eps_S^LP = P/K_LP` | `eps_S^sem = P/K_sem` | `K_LP - K_sem` |
|---|---:|---:|---:|---:|---:|
| `{T1}` | `1.5` | `1.499938966913305...` | `8.13752414817e-5` | `8.13785526712e-5` | `6.1033e-5` |
| `{T1,T2}` | `1` | `0.992480194618205...` | `1.22062862223e-4` | `1.22987705835e-4` | `7.5198e-3` |
| `{T1,T3}` | `1` | `0.999996608985514...` | `1.22062862223e-4` | `1.22063276141e-4` | `3.3910e-6` |
| `{T2,T3}` | `1.25` | `1.249963380068518...` | `9.76502897798e-5` | `9.76531506194e-5` | `3.6619e-5` |
| all seven | `0.875` | `0.875` | `1.39500413969e-4` | `1.39500413969e-4` | `0` |

For general `A0`, the same formulas apply with `d = delta_A` and `eps_S^sem(A0) = P_A/K_S^sem(delta_A)`; the check suite evaluates `A0=delta/4` and confirms the strict inequalities.

## 4. All-T positivity factorizations and sharpness (Theorem 2 continued)

For each witness kernel, the `T`-th root eigenvalues are positive functions of a parameter `t in (0,1)` and every entry has an exact positive factorization:

- `{T1}` witness eigenvalues `(a,a^2,a^3)`. At depth `T`, let `t=a^{1/T} in (0,1)`; roots `(t,t^2,t^3)`:
  `f1 = 1+t-t^2-t^3 = (1+t)^2(1-t)`,
  `f2 = 1-t-t^2+t^3 = (1-t)^2(1+t)`,
  `f3 = 1-3t+3t^2-t^3 = (1-t)^3`, all `>0`.
- `{T1,T2}` witness eigenvalues `(b^3,b^4,b^3)`. Let `t=b^{1/T} in (0,1)`; roots `(t^3,t^4,t^3)`:
  `f1 = f2 = 1-t^4 > 0`,
  `f3 = 1-4t^3+3t^4 = (1-t)^2(3t^2+2t+1) > 0`.
- `{T1,T3}` witness eigenvalues `(a,a,a^2)`. Let `t=a^{1/T}`; roots `(t,t,t^2)`:
  `f1 = f3 = 1-t^2 > 0`, `f2 = 1-2t+t^2 = (1-t)^2 > 0`.
- `{T2,T3}` witness eigenvalues `(A,Ab,A(2b-1))` with `A b c = 1`, `c=2b-1`. At depth `T`, let roots be `alpha,beta,gamma`; `A b c=1` implies `alpha = beta gamma`. Then
  `f1 = 1+beta gamma-beta-gamma = (1-beta)(1-gamma) > 0`,
  `f2 = 1-beta gamma-beta+gamma = (1-beta)(1+gamma) > 0`,
  `f3 = 1-3beta gamma+3beta-gamma = (1-gamma)(1+3beta) > 0`.
- All seven: roots `(t,t,t)` with `t=(delta_A/7)^{1/T} in (0,1)`; `f1=f2=f3=1-t>0`.

Also `f0 > 0` in all cases because all root eigenvalues are positive. Thus every witness is strictly entrywise positive at every `T >= 1`.

At `T=1`, each witness has flux sum `3A+3B+C = delta_A`, so after tensor with the positive neutral block of eigenvalues `(1,A0)` (whose every root is strictly positive for `A0 in (0,1)`) the total trace is `(1+A0)(1+delta_A)=1+delta`, i.e. `z=A0`, `X=c`, and the active deficits equal `eps_S^sem(A0)`. This proves the upper bound `eps <= eps_S^sem` is attained at the boundary. For any `eps > eps_S^sem`, scaling the base eigenvalues by a sufficiently small factor `s>1` retains all-T positivity (each root entry moves continuously from a positive value; `f0` grows and the nonconstant entries stay positive because their root variables scale by `s^{1/T} <= s < 1/t`), gives `p_flux > P_A` hence `X > c`, and deficits at most `eps`. Therefore the constants are sharp in the all-T semigroup class.

**Sufficiency for the all-T class.** Suppose a kernel in `C_all-T` tensored with an all-T positive neutral block has `z <= A0`, `d_k <= eps < eps_S^sem(A0)` for `k in S`, but `X > c`. Then `p_flux > P_A`. Down-scaling the base flux eigenvalues by `s in (0,1)` preserves all-T positivity (convexity of `1 + s^{1/T} M_g` between `1` and the positive root entry), reduces `p_flux` continuously to `P_A` with `z` fixed, and decreases each `d_k` (since `d_k = 2 p_flux * (conditional odd-sector fraction)` for fixed sector ratios). At `p_flux=P_A` we obtain a boundary all-T kernel with `d_k < eps_S^sem` for all `k in S`, contradicting the definition of `eps_S^sem` as the minimum of `max_{k in S} d_k` over boundary all-T kernels. Hence `X <= c`. Combined with sharpness, `eps_S^sem(A0)` is exact in the all-T semigroup class.

## 5. What happens for single-time finite-N kernels and actual Wilson (Theorem 3)

The all-T condition is strictly stronger than the single-time condition relevant to a finite-N box at fixed time depth `T`: a kernel `K` at time depth `T` needs only `K = R^T` for one strictly positive symmetric one-step kernel `R`, not a positive `T`-th root for every `T`.

The inherited fixed-time LP boundary kernels are sharply positive at small time depths:

- At `T=1` they are strictly positive kernels themselves; for example the `{T1}` LP vertex `(delta/3,0,0)` has entries `(1+delta)/8` and `(1-delta)/8 > 0.124`, and all four partial vertices have `min entry > 0.12`.
- At `T=3` they have strictly positive cube roots; the check suite evaluates the root entries for all five vertices and obtains minimum entry `> 0.1` (e.g. `{T1}` root parameter `a=(delta/3)^{1/3} = 0.0344... < 1/3`, `f3=1-3a > 0.89`).
- They first lose root positivity in the cubic family at `T = 10, 8, 16, 15` for `{T1}`, `{T1,T2}`, `{T1,T3}`, `{T2,T3}` respectively; only the all-seven vertex is all-T positive. The check suite verifies positivity at `T0-1` and failure at `T0` for each.

Consequences:

1. **The LP constants `K_S^LP` remain sharp for single-time finite-N kernels.** Any uniform-in-time-depth threshold valid for all finite-N positive transfer kernels cannot beat `K_S^LP`, because the LP boundary kernel is already a valid strictly positive one-step kernel at `T=1`, and a valid strictly positive cube root at `T=3` (matching the time-depth quantifier `T >= 3` quoted for strict twist positivity). Therefore `K_S^sem < K_S^LP` does **not** improve any finite-N Wilson threshold.
2. **Negative transfer.** The prior scout proposal to insert `K_S^sem` into a finite-N Wilson sufficient threshold is false as stated: an actual finite-N kernel at time depth `T` is not required to lie in `C_all-T`. The all-T constants belong strictly to the restricted all-T semigroup subclass.
3. **Sharpness in the all-T class.** Within `C_all-T`, the constants in Section 3 are exact and the root-positive witnesses of Section 4 are valid for every time depth `T >= 1` in that restricted family.
4. **Actual 4D SU(2) Wilson.** The exact Walsh/LP identities and the all-T semigroup calculation are algebraic finite-dimensional statements; no actual-Wilson transfer operator is claimed to be in the 8-dimensional cubic family. Actual-Wilson principal-box values `z_N`, `r_{k,N}`, `X_N` remain `OPEN`; the minimal missing dynamical input is still a uniform-in-`N` neutral trace bound `z_N <= A < delta` and twist deficits on a spanning set (one axial class on a cubic box, three basis twists generically, with the multi-defect frontier `B_S(d) <= (delta-A)/(1+delta)` as the exact criterion).

## 6. Reproducibility, checks and labels

Run from this directory:

```sh
python3 checks.py > checks.log 2>&1
```

Result: `SUMMARY PASS=59 FAIL=0`, exit code 0. The deterministic pure-stdlib script uses exact `fractions.Fraction` for the rational Taylor bracket of `delta`, Walsh identities, LP vertex ratios, polynomial factorizations and exact S23 identities, and 110-digit `Decimal` for root brackets and threshold comparisons. Sections: `S0` constants/ladder/`delta` bracket; `S1` cubic dictionary and LP sharp vertices/ratios; `S2` semigroup root equations, exact constants, strict `K_sem<K_LP`, threshold comparison, general `A0`; `S3` exact all-T positivity factorizations, sampled root positivity, boundary deficits and flux sums; `S4` inherited first-failure depths and `T=1,3` single-time positive kernels; `S5` active constraints and objective values at optima.

**Labels.** `PROVED`: Theorems 1-3 in the cubic-symmetric all-T positive convolution-semigroup class and the single-time scope correction; exact algebraic constants and strictly positive all-T witnesses; exact symbolic strict inequalities `K_S^sem<K_S^LP`. `COUNTEREXAMPLE` (finite-dimensional cubic positive-kernel classes only, not actual 4D Wilson): the LP boundary kernels establish sharpness of the old thresholds at `T=1,3` and refute the transfer of `K_S^sem` to finite-N Wilson algebra. `OPEN`: single-time fixed-`T` semigroup constants for `T` beyond first failure are not computed and are not needed for the uniform finite-N threshold; actual 4D SU(2) Wilson `z_N,r_{k,N},X_N`, sector-resolved convergence, gaps, `(B_tun)`, Smith `E`, mass gap remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
