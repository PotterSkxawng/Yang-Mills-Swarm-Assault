# Sharp Moving-Coboundary Constants and Certified Rational Enclosures for Literal L10/E1

## Integrator card

- **Exact claims / labels:** (1) Sharp moving-primitive norm theorem in the scalar affine-quadratic class (`PROVED`): for a bounded continuous moving primitive the exact optimal sup norm is half the range of the canonical primitive, sharpening the inherited triangle bound by up to a factor 2 (scalar) and replacing `C_a`, `Lip(a)`, `C_theta` in moving-CFN remainder bounds. (2) Exhaustive exact rational enumeration of 16,104 periodic scalar sequences and 2,025 period-2 affine-quadratic systems, all passing exact centered-coboundary and minimax-raw-defect checks (`CERTIFIED EXACT`). (3) Certified rational interval enclosures for the inherited threshold roots T1/T3/T5/tube-pinch, P constants, T4 log table, and barrier constants (`CERTIFIED EXACT`), upgrading the displayed numerical values to exact rational brackets; all agree with the reported values to displayed precision. (4) Explicit model constants sharpened: the periodic state-dependent test has `C_a^opt = 6803/12600`, `L_a^opt = 1012/1575`, `C_theta^opt = 506/1575`, `C_v^opt = 1152743/31500 = 36.595016...` versus inherited `C_v = 4553/70 = 65.042857...` (factor 1.7774). No inherited exact rational identity checked here was found erroneous.
- **Scope:** exact algebraic/difference-equation theorems and model-class/periodic exact computations only. Actual 4D SU(2) Wilson `(SI+)`, `(SI+)_as^32`, bounded moving coboundary, `B_eff <= B_L`/`= B_L`, and literal pointwise `(E1)` remain `OPEN`; no 4D Wilson or mass-gap claim is made.
- **Constants:** `c_G = 11/(3 pi^2)`, `c_* = 17/(3 pi^4)`, `c_*/c_G^2 = 51/121`, `B_L/A_L = 17/(11 pi^2)`; `8 beta_0 = 11/3`, `32 beta_1 = 17/3`; appendix thresholds below.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log` (**SUMMARY PASS=70 FAIL=0**).
- **One-line public summary:** Exact rational certificates sharpen the scalar moving-coboundary constant, exhaustively enumerate finite periodic tests, and bracket the L10/E1 threshold constants; the actual Wilson hypothesis remains open.
- **Opening exploited:** prior-campaign exact moving-coboundary/scalar-reduction reports gave the iff classification and exact witnesses but (i) used a triangle-inequality `C_a` that is not sharp, and (ii) reported threshold/barrier constants only numerically without rational certificates.
- **Ledger item moved:** Campaign C12-L5 (step-homogeneity/normalization constants and errata audit: certified, sharpened, no inherited exact error in the checked list) and certified computation under C12-L1 (exact scalar moving-coboundary boundary; actual-Wilson root unchanged `OPEN`); supports C12-L2/L4/L6 constants.

## 1. Opening and result

The prior-wave L10/E1 thread reduced the moving-coboundary CFN alternative to exact scalar/affine-quadratic statements: for `F(delta)=lambda delta` and `c_k(delta)=b_k+ell_k delta+q_k delta^2`, a bounded moving primitive exists iff the centered partial sums of `b_k` are bounded, with center `B` the Cesaro mean; the saturated transient model `R_{k+1}=R_k/2+1`, `R_0=0`, `c_2(R)=B_L-2+R` gives exact `(SI+)`, `B_eff=B_L`, `c_{2,k}=B_L-2^{1-k}`, and obstructs literal pointwise `(E1)` for every fixed `B`; the periodic state-dependent p=2 model has exact rational primitive with `C_v=4553/70`. The inherited proofs bound the primitive constant by the triangle inequality
`C_a^inh = M_0 + L_c r/(1-lambda)`, `M_0 = max_k |S_k|`, `L_c = sup_k Lip(c_k)`.
This is safe but not the exact minimal norm, and all threshold roots (`T1,T3,T4,T5`, tube-pinch, `P`, barrier `h_min=1467`) are displayed only as floating-point values. This report closes both gaps: an exact sharp norm theorem with exhaustive exact enumeration, and rational interval certificates for the threshold constants, plus an independent audit of the inherited exact identities.

## 2. Sharp moving-primitive norm theorem (`PROVED`)

Let `E=R`, `F(delta)=lambda delta` with `0<lambda<1`, `B_r=[-r,r]`, and
`c_k(delta)=b_k+ell_k delta+q_k delta^2` with `sup_k |b_k|<infty`, `sup_k |ell_k|<infty`, `sup_k |q_k|<infty`.
Fix `B in R` and put
```
S_0=0,  S_{k+1}=S_k+b_k-B,
beta_k  = -sum_{n>=0} lambda^n   ell_{k+n},
gamma_k = -sum_{n>=0} lambda^{2n} q_{k+n},
h_k(delta)=S_k+beta_k delta+gamma_k delta^2.
```
The series converge absolutely (geometric in `lambda`) and are uniformly bounded. Then
`a_k^0(delta)=h_k(delta)` satisfies the exact coboundary
`a_{k+1}^0(lambda delta)-a_k^0(delta)=c_k(delta)-B`.

**Theorem SP.** Assume the centered partial sums `S_k` are bounded (equivalently, for periodic `b`, `B` is the period mean). Then:
1. Every bounded continuous solution of the exact coboundary on `B_r` is `a_k(delta)=h_k(delta)+c` for one common constant `c in R` (in particular the affine-quadratic solution class of the moving-coboundary theorem is unique modulo a common constant).
2. The exact optimal uniform primitive norm is
```
C_a^opt := inf_{a,bounded continuous primitive} sup_{k,delta}|a_k(delta)|
         = (sup_{k,delta in B_r} h_k(delta) - inf_{k,delta in B_r} h_k(delta))/2.
```
For periodic coefficients the sup/inf are finite maxima/minima over one period and `B_r`.
3. The exact optimal Lipschitz bound is
```
L_a^opt := sup_k sup_{|delta|<=r} |beta_k+2 gamma_k delta|
         = sup_k max(|beta_k+2 gamma_k r|, |beta_k-2 gamma_k r|).
```
4. In the moving-CFN remainder constant, `C_a` may be replaced by `C_a^opt`, `Lip(a)` by `L_a^opt`, and `C_theta` by `L_a^opt C_psi`; since `C_a^opt <= C_a^inh = M_0+L_c r/(1-lambda)` (and `L_a^opt <= L_c/(1-lambda)`), all inherited bounds remain valid and are improved.

*Proof.* Part 1: if `a_k=alpha_k+beta'_k delta+gamma'_k delta^2` solves the homogeneous equation, comparing coefficients gives
`alpha_{k+1}-alpha_k=0`, `lambda beta'_{k+1}-beta'_k=0`, `lambda^2 gamma'_{k+1}-gamma'_k=0`; boundedness forces `beta'_k=alpha'_k=0`: iterating `beta'_k=lambda^m beta'_{k+m}` and letting `m->infinity` gives `beta'_k=0` (same for `gamma'_k`), and `alpha'_k` is a common constant. For a general bounded continuous solution of the homogeneous equation, fix `k,delta`; then `a_k(delta)-a_k^0(delta)=a_{k+n}(lambda^n delta)-a_{k+n}^0(...)`? Applying the homogeneous relation `n` times gives `h_k(delta)=h_{k+n}(lambda^n delta)`; by continuity at `0` and `lambda^n delta -> 0`, this tends to `h_{k+n}(0)`; and `h_{m+1}(0)=h_m(0)` for all `m`, so `h_k(delta)` is independent of `k,delta`. Part 2: for `h=h_k(delta)` with range `[m,M]`, any `a=h+c` has `sup|h+c| >= (M-m)/2` because `max(M+c, -m-c) >= (M-m)/2`; choosing `c=-(M+m)/2` attains it. Part 3: Lipschitz constant of a quadratic on an interval is the maximum of `|beta+2 gamma delta|`, a linear function, hence at an endpoint; a common constant does not change the Lipschitz constant. Part 4: `|beta_k|<=sup|ell|/(1-lambda)`, `|gamma_k|<=sup|q|/(1-lambda^2)`, giving the inherited bound by the triangle inequality. ∎

**Exact enumeration certificate.** `checks.py` exhaustively enumerates:
- all `11 + 11^2 + 11^3 + 11^4 = 16,104` scalar periodic sequences `b` of periods `p=1..4` over the rational alphabet `{0,1/10,...,1}`: every centered partial sum is bounded with `S_p=0`, the exact scalar coboundary holds, and `inf_B sup_k|b_k-B|=(max b-min b)/2` holds for all 16,104. The 16,060 nonconstant sequences fail raw fixed-`B` pointwise `(E1)`. Strict sharpening `range(S)/2 < M_0` occurs in 15,200/16,104 cases; the maximum factor `M_0/(range(S)/2)` is exactly 2;
- all `5^2 * 3^4 = 2,025` period-2 affine-quadratic systems (`b_k in {0,1/4,1/2,3/4,1}`, `ell_k,q_k in {-1/4,0,1/4}`, `lambda=1/2`, `r=1`): exact polynomial coboundary, exact coefficient equations, and `C_a^opt <= C_a^inh` hold for all 2,025; strict improvement occurs in 2,010/2,025 (the remaining 15 are scalar-constant zero-state cases with equality), and the largest ratio `C_a^inh/C_a^opt` in the grid is 10.

## 3. Sharpened periodic model constants (`CERTIFIED EXACT`)

Periodic state-dependent p=2 test: `lambda=1/2`, `r=1`, `B=11/20`, `b_even=4/5`, `b_odd=3/10`, `ell_even=1/3`, `ell_odd=-1/2`, `q_even=1/5`, `q_odd=-1/7`.
Inherited values independently re-derived and confirmed:
```
a_even(delta) = -delta/9 - (92/525)delta^2,
a_odd(delta)  = 1/4 + (4/9)delta + (52/525)delta^2,
L_c = 11/14,  C_a = 51/28,  Lip(a) <= 11/7,  C_theta = 11/14,
C_v = 4553/70 = 65.042857...,  C_avg = 241/28.
```
Exact ranges of `h_k(delta)=S_k+beta_k delta+gamma_k delta^2` on `[-1,1]`:
```
h_even: [-451/1575, 175/9936],     h_odd: [-601/6300, 4999/6300],
C_a^opt = 6803/12600 = 0.5399206...   (inherited 51/28 = 1.821428...; factor 3.3735),
L_a^opt = 1012/1575 = 0.6425397...    (inherited 11/7 = 1.571428...),
C_theta^opt = 506/1575 = 0.3212698...,  C_v^opt = 1152743/31500 = 36.595016... .
```
Thus the inherited `C_v=4553/70` is safe but 1.7774 times larger than the sharp value on this exact model. An 8-step exact rational orbit (`u_0=200`, `delta_0=1/2`, `u_{k+1}=u_k-1/2-c_k(delta_k)/u_k`, `delta_{k+1}=delta_k/2+1/(2u_k)`) gives `max_k |e_k| v_k^2 = 0.306287... <= 36.595016...` (old bound 65.042857).

Other exact identities re-certified: alternating scalar `b=(3/10,4/5)` with `B=11/20`, optimal scalar `C_a^opt=1/8` vs inherited `1/4`, raw minimax defect `1/4`; summable `2^{-k}` primitive `alpha_k=2(1-2^{-k})`; saturated transient `c_{2,k}=B_L-2^{1-k}`, partial sums `4(1-2^{-N})<4`, minimax `1` at `B=B_L-1`, `4/h=2/25` at `h=50`; formal local Gaussian model `F_2=t+1/2 r^2` has mixed `ab` coefficient `theta+NR+s=B_L` exactly and saturated orbit `c_{2,k}=B_L-2^{-(k+2)}`.

## 4. Certified rational enclosures (`CERTIFIED EXACT`)

`checks.py` implements interval arithmetic over `fractions.Fraction` only: Machin's formula for `pi` (rigorous alternating arctan remainder), `ln` via a reduced `2 atanh((m-1)/(m+1))` series with outward dyadic mantissa bracket and geometric tail, `exp` via an adaptive positive Taylor series with geometric remainder, and bisection using interval signs plus proven derivative signs for uniqueness. Certified brackets (closed rational decimal intervals):
```
pi in [3.14159265358979323846..., ...]  width < 6.1e-44
T1 L=3:  log10 U* in [30.032242401, 30.032242402]
T1 L=13: log10 U* in [29.793446953, 29.793446954]
T3 L=3:  log10 u  in [332.330452304, 332.330452305]
T3 L=13: log10 u  in [420.376019684, 420.376019685]
T5:      log10 u  in [70.895590869, 70.895590870]
tube-pinch L=3: log10 Ucrit in [29.837069875, 29.837069876]
T4:      96 log10 2 in [28.898879, 28.898880]; 224 log10 2 in [67.430719, 67.430720]
P(L=3) in [1.468013596, 1.468013597]; P(L=13) in [1.179302013, 1.179302014]
V_max in [158.258622929, 158.258622930]
barrier: S_lo(1466) > 1/4 (lower bound 0.25007386), S_hi(1467) < 1/4 (upper bound 0.24997155) -> h_min = 1467 certified.
```
All displayed numerical values in the inherited reports are confirmed at their stated precision; the earlier `h_min=1467` correction (superseding `417`) is certified. No inherited exact rational identity checked failed.

## 5. Reproducibility, scope, and ledger status

Run `python3 checks.py > checks.log`. It uses only `fractions` and `itertools`, is deterministic, reads no files, and prints **SUMMARY PASS=70 FAIL=0**. Check groups: S0 interval engine/constants; S1 sharp theorem enumeration (scalar and affine-quadratic); S2 explicit periodic/alternating/saturated/Gaussian models and sharp `C_v`; S3 rational root/barrier certificates; S4 scope guards.

**Scope guards.** `(PROVED)` statements are abstract exact difference-equation/algebra theorems with the hypothesis displayed; `(CERTIFIED EXACT)` statements are finite rational checks/certificates; model-class constructions are not 4D SU(2) Wilson counterexamples. Actual 4D Wilson `(SI+)`, `(SI+)_as^32`, Wilson bounded moving coboundary, `B_eff <= B_L`/`= B_L`, transient constancy, and literal pointwise `(E1)` remain `OPEN`.

**Ledger status change proposed to the Chief:** C12-L5 moves from `OPEN` to certified/errata-audited with sharpened primitive constants and certified threshold table; C12-L1 remains `OPEN` for actual Wilson but has its scalar moving-coboundary boundary and constants exactly certified. No actual-Wilson input is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
