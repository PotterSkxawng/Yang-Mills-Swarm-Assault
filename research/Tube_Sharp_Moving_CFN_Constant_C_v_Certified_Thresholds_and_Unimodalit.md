# Tube-Sharp Moving-CFN Constant `C_v`, Certified Step-Margin Thresholds, and a Unimodality Domain-Gap Erratum for Literal L10/E1

**Scope.** All unconditional results here are exact abstract difference-equation / interval-arithmetic theorems for the moving-coboundary centered-feedback normal form (CFN) used in the conditional L10/E1 chain. They replace a loose universal `C_v` bound by a tube-sharp closed-form constant, prove strict dominance and asymptotic sharpness, correct a step-margin domain gap, and certify the resulting threshold roots. No statement below is an actual 4D SU(2) Wilson estimate: actual-Wilson `(SI+)`/moving coboundary, `B_eff <= B_L`/`= B_L`, literal L10/E1, and mass gap remain `OPEN`.

## Integrator card

- **Exact claims/labels.**
  1. `PROVED`: tube-sharp moving-CFN constant `C_v^tube(U)` (Theorem 2), replacing the prior universal constant `C_v^old = (16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` (which used `v in [3u/4,5u/4]` and `(1+log u)^M <= 2^M(1+log v)^M`).
  2. `PROVED`: strict dominance `C_v^tube(U) < C_v^old` for all `U >= 4/3` and every `M >= 0` (Theorem 3); asymptotic sharpness `C_v^tube(U) -> C_r+C_theta` and exact supremum `C_v^*(U) -> C_r+C_theta` as `U -> infinity` (Theorem 4).
  3. `COUNTEREXAMPLE` (abstract one-step class only) + `ERRATUM`: the step margin checked only at `U_*` does not imply it for all `u >= U_*` when `U_* < e^{M/2-1}` because `u^-2(1+log u)^M` is unimodal with peak `e^{2-M}(M/2)^M` at `u=e^{M/2-1}` (Proposition 5); explicit admissible counterexample `M=32, A=1, C_r=10^-15, U_*=10, u=3269017` gives `beta > 3.18e10 >> 3A/2`. Fix: check the margin at `max(U_*, e^{M/2-1})` or assume `U_* >= e^{M/2-1}` (all threshold roots here satisfy `U_* > 10^29`).
  4. `NUMERICAL` (certified rational-interval bisection): step-margin threshold roots using `C_v^old` vs `C_v^tube` for `(L=3,13) x (unit, pure, 0.1)` scenarios at `M=32, C_r=1`; the sharp root drops by about `6.3` in `log10 U_*` (factor `~2e6`), and for unit `C_theta=1` coincides with the seed T1 root.
- **Scope/constants.** Abstract CFN class `beta=A+c/u+r`, `|c|<=C_c`, `|r|<=C_r u^-2(1+log u)^M`, `|theta|<=C_theta u^-1(1+log u)^M`, `|a|<=C_a`, `delta'=F delta+Psi`, `Lip(F)<1`; `u=g^-2`, `A_L=(11/(3 pi^2)) log L`, `B_L=(17/(3 pi^4)) log L`; `C_v^tube` as in Theorem 2. Actual-Wilson `C_c,C_a,C_theta` remain `OPEN` inputs; nothing here evaluates actual Wilson `B_eff` or `(SI+)`.
- **Files.** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, no external reads), `checks.log` (PASS/FAIL), `CLAIM.md`.
- **One-line public summary.** The moving-CFN error constant can be sharpened by about ten orders of magnitude at the relevant tube threshold (`2^32*16/9` eliminated in favor of a tube-adaptive exact supremum), certified threshold roots drop from `log10 U_* ~ 36.2` to `~29.8`, and the step-margin condition is shown to have a unimodality gap below `e^15` with an explicit fix.
- **Opening exploited.** The most recent claimed "sharpened" moving-CFN constant `C_v^old` and the step-margin threshold checks of the prior C17/C12 seed reports; no worst-case tuple, exact supremum, or threshold-root sensitivity had been computed.
- **Ledger item moved.** C12-L2 (exact `C_v` and step margin; `B` uniqueness untouched/confirmed); C12-L5 (erratum + explicit counterexample); C12-L6 (certified computation); supporting C12-L3.

## 0. Bottom line

1. **Exact residual identity (recalled and rechecked over Q).** For `v_k=u_k+a_k/u_k` and a bounded moving coboundary `a_{k+1}-a_k=c_k-B+theta_k`,
   ```
   e_k := v_{k+1}-v_k + A + B/v_k
        = -r_k + theta_k/u_{k+1} + (c_k+a_k-B)(u_k-u_{k+1})/(u_k u_{k+1}) - B a_k/(u_k^2 v_k).   (0.1)
   ```
2. **Tube-sharp constant (Theorem 2, `PROVED`).** Fix `U >= max(3A,4C_a,1)` and assume the uniform margin `C_c/u + C_r u^-2(1+log u)^M <= A/2` for all `u >= U`. Let `v_-=U-C_a/U`, `L_x=1+log x`, `lambda=L_U/L_{v_-}`. Then every admissible one-step tuple with `u>=U` satisfies
   ```
   |e| <= C_v^tube(U) v^-2 (1+log v)^M,
   C_v^tube(U) = (1+C_a/U^2)^2 [ (C_r + C_theta/(1-3A/(2U))) lambda^M
                                  + (3A/2)(C_c+C_a+|B|) / ((1-3A/(2U)) L_{v_-}^M) ]
                 + |B| C_a (1+C_a/U^2)/(U L_{v_-}^M).                             (0.2)
   ```
   The factors are exact in `U`: at `U=10^30`, `C_v^tube(U)=2+O(10^-40)` for the unit tuple `(C_r,C_theta,C_c,C_a)=(1,1,1,1)` where the prior constant is `2.290649225660969e10`.
3. **Dominance and sharpness (Theorems 3-4, `PROVED`).** For `U>=4/3` and all `M>=0`, the four terms of `C_v^tube(U)` are each bounded by `(225/256)` times the corresponding terms of `C_v^old` (the coefficient sweep records `max C_v^tube/C_v^old = 0.658943`), so `C_v^tube(U) < C_v^old`; and `lim_{U->infinity} C_v^tube(U) = C_r+C_theta = lim_{U->infinity} sup |e| v^2/(1+log v)^M`. The closed form is therefore asymptotically exact, with explicit corner data approaching it to relative error `<10^-12` at `U=10^30`.
4. **Domain-gap erratum (Proposition 5, `COUNTEREXAMPLE` + `ERRATUM`).** For `M>2`, `f_M(u)=u^-2(1+log u)^M` increases on `[1,e^{M/2-1}]` and decreases afterwards, with peak `e^{2-M}(M/2)^M` (for `M=32`: `3.18423409259e25` at `e^15=3269017.372...`). Hence the prior condition "margin at `U_*`" alone does not imply `beta in [A/2,3A/2]` for all `u_k>=U_*` when `U_*<e^{M/2-1}`: `M=32, A=1, C_c=C_a=C_theta=0, C_r=10^-15, U_*=10` passes the displayed condition (`margin=0.5988>=0.5`) yet at `u=3269017`, `r=+10^-15 u^-2(1+log u)^32=3.18e10` is admissible and `beta=1+r=3.18e10`, `u'=u-beta<0`. The prior theorem's parenthetical `(so beta in [A/2,3A/2] and u_{k+1}>=u_k/2)` is false at small `U_*`; imposing the margin at `max(U_*, e^{M/2-1})` (or `U_* >= e^{M/2-1}`) repairs it. All threshold applications have `U_*>10^29`, so no numerical threshold or actual-Wilson conditional chain is weakened.
5. **Certified threshold roots (Theorem 6, `NUMERICAL`, outward-rounded interval bisection).** Solving the CFN step margin `C_v U^-2(1+log U)^32 = A/2` at `M=32, C_r=1`:

   | scenario | `L` | `C_c=C_a=C_theta` | old root `C_v^old`, `log10 U_*` | sharp root `C_v^tube`, `log10 U_*` | drop |
   |---|---|---|---|---|---|
   | unit | 13 | 1 | 36.148932201601 | 29.793446953429 | 6.355485 |
   | pure | 13 | 0 | 35.854153812863 | 29.597813950173 | 6.256340 |
   | 0.1 | 13 | 0.1 | 35.903113113598 | 29.624736807615 | 6.278376 |
   | unit | 3 | 1 | 36.376056595378 | 30.032242401860 | 6.343814 |
   | pure | 3 | 0 | 36.081708323857 | 29.837069875129 | 6.244638 |
   | 0.1 | 3 | 0.1 | 36.130595592697 | 29.863928902999 | 6.266667 |

   Each root is certified in an interval of width `3.04e-17` in `log10 U_*` (values shown to 12 decimals inside that bracket).

   The sharp unit `L=13` root coincides (to `<10^-6`) with the seed T1 root `29.793447` because `C_v^tube(10^30)->C_r+C_theta=2`; the old constant forces `log10 U_* ~ 36.2`, a spurious loss of a factor `~2.3e6` in `U_*`.
6. **Actual 4D SU(2) Wilson status:** `OPEN` (unchanged). No actual-Wilson `(SI+)`, moving coboundary, `B_eff`, L10/E1, or mass-gap claim is made; the erratum's counterexample is a tuple in the abstract one-step class, not a 4D Wilson counterexample.

## 1. Setup, inherited identities, and independent checks

Pinned dictionary as in the campaign seed reports: `G=SU(2)` fundamental, odd block factor `L>=13` (`L=3` illustrative), `u_k=g_k^-2=beta_W=4x`, `u_{k+1}=u_k-beta^B_{k+1}`, `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=c_*/c_G^2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11 pi^2)`.

The CFN one-step data at a tube point `u>=U`:
```
beta = A + c/u + r,  |c|<=C_c,  |r|<=C_r u^-2(1+log u)^M,  u'=u-beta>0,
a' = a + c - B + theta,  |a|<=C_a,  |theta|<=C_theta u^-1(1+log u)^M,
v = u + a/u,  v' = u' + a'/u'.                                                 (1.1)
```
Direct algebra (no normalization `a(0)=0`) gives `e := v'-v+A+B/v = -r + theta/u' + (c+a-B)beta/(u u') - B a/(u^2 v)` (`checks.py` S1 verifies (0.1) exactly over `Q` on four signed rational tuples and reproduces the seed 8-step alternating orbit with `max |e|v^2 = 0.0403325 <= C_v^old=478/675`). `B` uniqueness (already proved in the seed reports by summing the bounded difference identity at `delta=0`) is unaffected: `sum_{k<N} u_k^-1(1+log u_k)^M = O((log N)^{M+1}) = o(N)` along a tube; `checks.py` S5 verifies the integral upper bound on the mean at `N=10^4, 10^50, 10^100` (`5.42e27 -> 4.36e16 -> 3.27e24 -> 0`, the last being `3.27e-24`).

## 2. Theorem 2 - tube-sharp closed-form `C_v^tube`

**Hypotheses.** `A>0`, `B in R`, `M in N_0`, `C_c,C_a,C_r,C_theta>=0`, `U >= max(3A,4C_a,1)`. Uniform margin:
```
C_c/u + C_r u^-2(1+log u)^M <= A/2   for all u >= U.                               (2.1)
```
For `U >= e^{M/2-1}` (for `M<=2`, for all `U>=1`) condition (2.1) is equivalent to the seed's displayed check at `U`; see Proposition 5 for the gap below `e^{M/2-1}` and the corrected check.

**Consequences of (2.1).** For every `u>=U`: `|c/u+r|<=C_c/u+C_r u^-2(1+log u)^M <= A/2`, so `A/2 <= beta <= 3A/2`, `u'=u-beta >= u-3A/2 >= u/2` (using `U>=3A`), and `|a|/u <= C_a/U <= 1/4` (using `U>=4C_a`), hence `v=u+a/u in [3u/4,5u/4]` and `v>=v_-:=U-C_a/U >= 3U/4 >= 3/4`. Put `L_x=1+log x>0` for `x>=3/4`.

**Proof of (0.2).**
1. `|r| v^2/L_v^M <= C_r (v/u)^2 (L_u/L_v)^M`. Now `|v/u-1|=|a|/u^2 <= C_a/U^2`, so `(v/u)^2 <= (1+C_a/U^2)^2`. For `u>=U` and `v>=u-C_a/u`: `L_v >= L_{v_-}`; and `L_u/L_v <= L_U/L_{v_-}=lambda`. Indeed, with `w=u-C_a/u`, the derivative of `L_u/L_w` has numerator `L_w/u - (L_u/w)(1+C_a/u^2) = (1/u)[L_w - L_u (u+C_a/u)/(u-C_a/u)] < 0` because `(u+C_a/u)/(u-C_a/u)>1` and `L_u>L_w`; so `L_u/L_w` is decreasing on `u>=U`, and its maximum over `u>=U` occurs at `u=U`, while for fixed `u` the ratio is largest at `a=-C_a` (smallest `v`). Hence the first term is `<= C_r (1+C_a/U^2)^2 lambda^M`.
2. `|theta| v^2/(u' L_v^M) <= C_theta (v^2/(u u')) (L_u/L_v)^M <= C_theta (1+C_a/U^2)^2 * (u/u') * lambda^M`; `u' = u-beta >= u(1-3A/(2U))` (since `u>=U`), giving coefficient `C_theta (1+C_a/U^2)^2 lambda^M/(1-3A/(2U))`.
3. `|c+a-B| beta v^2/(u u' L_v^M) <= (C_c+C_a+|B|)(3A/2)(v^2/(u u'))/L_{v_-}^M <= (C_c+C_a+|B|)(3A/2)(1+C_a/U^2)^2/(1-3A/(2U))/L_{v_-}^M`. (Here `L_v>=L_{v_-}` and `v^2/(u u')=(v/u)^2(u/u')`.)
4. `|B a| v^2/(u^2 v L_v^M) = |B a| v/(u^2 L_v^M) <= |B|C_a (1+C_a/U^2)/(U L_{v_-}^M)` using `v/u <= 1+C_a/U^2`, `L_v>=L_{v_-}`, `u>=U`.
Summing 1-4 yields (0.2). `square`

**Remark (why `lambda` and `16/9` were loose).** The prior proof bounded `v/u<=4/3` globally, giving `(v/u)^2<=16/9`, and used `L_u<=2L_v` for `v>=3/4`, giving `2^M`. For large `U` (all thresholds), `v/u=1+O(C_a/U^2)` and `lambda=1+O(C_a/(U^2 L_U))`, so both losses are `1+O(U^-2)`, not constants; (0.2) retains the exact `U`-dependence. It is valid for all `U>=max(3A,4C_a,1)` with `L_{v_-}>0`.

## 3. Theorems 3-4 - strict dominance and asymptotic sharpness

**Theorem 3 (`PROVED`).** Let `U>=4/3`, `U>=max(3A,4C_a,1)`, and `C_v^old=(16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]`. Then `C_v^tube(U) <= C_v^old`, with strict inequality whenever `M>=1` or one of the coefficients is nonzero on the dominant terms. Proof: `v_-=U-C_a/U >= 3U/4 >= 1` (since `C_a<=U/4`), hence `L_{v_-}>=1` and `1/L_{v_-}^M<=1`; `1+C_a/U^2 <= 1+1/(4U) <= 5/4`; `1/(1-3A/(2U)) <= 2`; and `lambda=L_U/L_{v_-} <= L_U/L_{3U/4} <= 1/(1-log(4/3)) = 1.404... < 2` (the ratio `y/(y-c)`, `y=1+log U>=1`, `c=log(4/3)`, is maximized at `U=1`). Termwise:
- `C_r`: `<= (25/16)lambda^M` vs `(16/9)2^M`; ratio `<= 225/256 * (1.404/2)^M <= 0.879`.
- `C_theta`: `<= (25/8)lambda^M` vs `(32/9)2^M`; ratio `<= 225/256 * (0.702)^M <= 0.879`.
- `3A(|B|+C_c+C_a)`: `<= (25/16)*3A(...)` vs `(16/9)*3A(...)`; ratio `<= 225/256`.
- `|B|C_a`: `<= (5/4)|B|C_a` vs `(64/27)|B|C_a`.
So `C_v^tube(U) <= (225/256) C_v^old` for all `M>=0` (strict whenever `C_r+C_theta>0` or any coefficient is positive). `square` (`checks.py` S2 sweeps 5 `M`-values, 4 `A`-values, 5 coefficient tuples, 6 `U`-values and records `max C_v^tube/C_v^old = 0.658943 < 1`.)

**Theorem 4 (`PROVED`, asymptotic sharpness).** Fix data with `C_r+C_theta>0`. As `U->infinity`, `C_v^tube(U) -> C_r+C_theta`, because `v_->U`, `lambda->1`, `1+C_a/U^2->1`, `1/(1-3A/(2U))->1`, and the `L_{v_-}^M` terms vanish. The exact supremum `C_v^*(U):=sup |e|v^2/L_v^M` over the admissible class at `u>=U` also tends to `C_r+C_theta`: upper bound `C_v^*<=C_v^tube`; lower bound along the admissible corner `u=U, a=-C_a` (or any `a in [-C_a,C_a]`), `c=+C_c`, `r=-C_r U^-2 L_U^M`, `theta=+C_theta U^-1 L_U^M` gives `|e|v^2/L_v^M = C_r(v/U)^2(L_U/L_v)^M + C_theta(v^2/(U U'))(L_U/L_v)^M + O(L_U^M/U^2) -> C_r+C_theta`. Hence the closed form is asymptotically exact: relative error `o(1)`. At the canonical unit tuple at `U=10^30`, `C_v^tube(U)=2+O(10^-40)`, and explicit corner data gives `|e|v^2/L_v^M >= (1-10^-12) C_v^tube(U)` (`checks.py` S2/S6). `square`

## 4. Proposition 5 - unimodality domain-gap erratum

For `M>2`, `f_M(u)=u^-2(1+log u)^M` on `[1,infinity)` has
```
f_M'(u) = u^-3 (1+log u)^{M-1} (M - 2(1+log u)),
```
positive for `u<u_M:=e^{M/2-1}` and negative for `u>u_M`. Hence `f_M` is unimodal with maximum
```
f_M(u_M) = e^{2-M}(M/2)^M.                                                          (4.1)
```
For `M=32`: `u_M=e^15=3269017.372472...`, `f_32(u_M)=3.18423409259067e25`. (For `M<=2`, `M-2(1+log u)<=0` on `u>=1`, so `f_M` is decreasing.)

**Consequence (`ERRATUM` to the step-margin formulation).** The condition `C_c/U_* + C_r U_*^-2(1+log U_*)^M <= A/2` checked at `U_*` alone controls `u>=U_*` only when `U_*>=u_M` (or `M<=2`). If `U_*<u_M`, `f_M` can be larger at `u in (U_*,u_M]` by the factor `f_M(u)/f_M(U_*)`, and the claimed implication `beta in [A/2,3A/2]`, `u' >= u/2` fails.

**Explicit admissible counterexample (`COUNTEREXAMPLE`, abstract one-step class only).** Take `M=32`, `A=1`, `C_c=C_a=C_theta=0`, `C_r=10^-15`, `U_*=10`. Then:
- `U_*=10 >= max(3A,4C_a,1)=3`;
- margin at `U_*`: `A - C_c/U_* - C_r U_*^-2(1+log U_*)^32 = 1 - 0.40117... = 0.59883... >= A/2=0.5` (certified interval);
- at `u=3269017 >= U_*`, the admissible `c=0`, `r=+10^-15 u^-2(1+log u)^32 = 3.18423e10` (certified `>3e10`) gives `beta=A+r=1+3.18423e10 >> 3A/2=1.5` and `u'=u-beta<0`.

Thus `(so beta_{k+1} in [A/2,3A/2] and u_{k+1}>=u_k/2)` is false for the displayed hypotheses. **Repair:** require the margin at `max(U_*,u_M)` (or assume `U_*>=u_M`); equivalently use the sufficient condition `C_c/U_* + C_r f_M(max(U_*,u_M)) <= A/2`. The same convention should be used wherever a `C_v U^-2(1+log U)^M <= A/2` margin is checked at `U_*`. All threshold roots below are `>10^29 >> u_M`, so the repair does not change them. This is a statement-level correction in the abstract CFN class, not a 4D Wilson counterexample.

## 5. Theorem 6 - certified threshold roots

Define the two margin equations at `M=32, C_r=1`:
```
g_old(U) := C_v^old U^-2(1+log U)^32 - A/2 = 0,
g_new(U) := C_v^tube(U) U^-2(1+log U)^32 - A/2 = 0.
```
Both are strictly decreasing for `U>u_M` (the second up to negligible `O(U^-2)` corrections since `C_v^tube` is decreasing), with a unique root in `[10^20,10^55]`. Outward-rounded interval bisection (60 multiplicative-bisection steps, Decimal precision 50, transcendental error radius `10^-42`) certifies each root in a `log10` interval of width `<3.1e-17`:

| scenario | `L` | `C_c=C_a=C_theta` | old `log10 U_*` (`C_v^old`) | sharp `log10 U_*` (`C_v^tube`) | drop |
|---|---|---|---|---|---|
| unit | 13 | 1 | 36.148932201601 | 29.793446953429 | 6.355485 |
| pure | 13 | 0 | 35.854153812863 | 29.597813950173 | 6.256340 |
| 0.1 | 13 | 0.1 | 35.903113113598 | 29.624736807615 | 6.278376 |
| unit | 3 | 1 | 36.376056595378 | 30.032242401860 | 6.343814 |
| pure | 3 | 0 | 36.081708323857 | 29.837069875129 | 6.244638 |
| 0.1 | 3 | 0.1 | 36.130595592697 | 29.863928902999 | 6.266667 |

(Exact certified intervals are `[x-1.5e-17, x+1.5e-17]`; see `checks.log` INFO lines.)

- The sharp `unit L=13` root coincides with the seed T1 root `29.793447` (`C_r U^-2 L^32 = A_L/4`) because `C_v^tube(10^30)->C_r+C_theta=2`; `checks.py` S4 certifies agreement to `<10^-6` (in fact the finite-`U` corrections are `<10^-50`).
- **Gain:** replacing `C_v^old` by `C_v^tube` lowers the required `log10 U_*` by `~6.3` (a factor `~2e6` in `U_*`) in the unit scenarios; the sharp margin root is then governed by the irreducible `C_r`/`C_theta` envelope, not by a `2^32` artifact.
- The `pure` (`C_theta=0`) sharp root equals the seed's earlier (unimodality-corrected) margin root (`~29.5978` at `L=13`, `~29.8371` at `L=3`) and lies below the seed T1 root by `0.196` and `0.195` respectively.

## 6. Independent checks and reproducibility

`python3 checks.py` (pure Python 3 stdlib: `fractions`, `decimal`, `math`; deterministic; reads no files; ~1 min) produces `checks.log` with **SUMMARY PASS=31 FAIL=0 TOTAL=31**. Sections:
- **S0**: `pi` rational interval by Machin/atan series (width `<10^-80`); exact `8 beta_0=11/3`, `32 beta_1=17/3`, `gamma_2=51/121`; `A_L,B_L` intervals containing the seed 6-digit values; `B_L/A_L=17/(11 pi^2)`; peak location/value.
- **S1**: exact residual identity over `Q` on four signed tuples; reproduction of the seed 8-step orbit (`C_v^old=478/675`).
- **S2**: outward-rounded interval verification of `|e|v^2/L_v^M <= C_v^tube(U)` on adversarial corner grids (`M=0,7,32`, `U` from `4/3` to `10^35`); dominance `C_v^tube <= C_v^old` over a parameter sweep; asymptotic sharpness at `U=10^30` and envelope `C_v^tube(U)->C_r+C_theta`.
- **S3**: unimodality derivative sign; explicit admissible counterexample certifying `U_*=10` margin `>=0.5`, `beta>3e10` at `u=3269017`, and `A-C_r f_32(u)<0`.
- **S4**: certified roots for six scenarios (bracket width `3.04e-17` in `log10 U_*`), strict separation of old/new intervals, agreement with seed T1, log-threshold gains.
- **S5**: independent arithmetic of `C12-L2/L3` seeds: erratum minimax `1/4` and repaired periodic coboundary (`a_odd=-1/4`); saturated transient partial sums `sum_{k<N}2^{1-k}=4(1-2^-N)<4`; saturated minimax `inf_B sup_{k>=0}|c_k-B|=1` including the limit point; block-drift `M_j=2^{j+2}`; `B` uniqueness `o(N)` tail-mean display.
- **S6**: dense numeric supremum scan matching `C_v^tube` at `U=10^30` (relative error `<1e-9`) and no violation at moderate `U=10`.

All identities in S1/S5 are exact `Fraction`; S0/S2/S3/S4/S6 inequalities are certified with outward-rounded `Decimal` intervals (audit trail in `checks.log`). The checks do not read or execute any prior seed code; they are independent re-derivations.

## 7. Limits, consumer bridge, and credits

- **Consumer bridge.** Downstream users of the moving-CFN theorem (T1 forward containment, T2 two-sided window, exit `B>B_L`, averaged bound, and the minimal local lemma) should replace `C_v^old` with `C_v^tube(U)` (or the asymptotically exact supremum `C_v^*(U)`) and replace "margin at `U_*`" by "margin at `max(U_*, e^{M/2-1})`". The `B`-uniqueness conclusion is unchanged. Actual-Wilson `(SI+)`/moving coboundary, `C_c,C_a,C_theta`, `B_eff <= B_L`/`=B_L`, transient constancy, and all named Smith/Balaban readings remain `OPEN`; this note proves no 4D Wilson bound and does not evaluate the pinned Balaban Gaussian-determinant `B_eff`.
- **Credits (context only; none closes L10/E1/mass gap).** Smith, Zenodo 24094979 (CC-BY-4.0, conditional, unrefereed); Balaban 1982/1984-88 RG papers; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no uniqueness/mass gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpoge-Sussman (no licence, cite only); Goldstein-Guevara 3D QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0) and Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0) are lower-dimensional comparators; rStation papers (AI-generated, no licence, cite only); no unlicensed material copied.

## 8. Verdict labels

| Claim | Label |
|---|---|
| Exact residual identity (0.1); `B` uniqueness arithmetic | `PROVED` (abstract; identity rechecked over Q) |
| Tube-sharp `C_v^tube(U)` formula (0.2) under the corrected uniform margin | `PROVED` (abstract CFN class) |
| Dominance `C_v^tube(U) < C_v^old` for `U>=4/3`; limit `C_r+C_theta` and asymptotic sharpness | `PROVED` |
| Unimodality peak `u_M=e^{M/2-1}` and explicit domain-gap counterexample | `PROVED` / `COUNTEREXAMPLE` (abstract one-step class only) |
| Certified threshold roots and `~6.3` log10 gain | `NUMERICAL` (certified interval bisection) |
| Actual-Wilson `(SI+)`/coboundary, `B_eff<=B_L/=B_L`, literal L10/E1, mass gap | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
