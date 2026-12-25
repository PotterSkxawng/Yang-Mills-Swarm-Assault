# Integrator card

- **Claims / labels:**
  1. **Exact Bellman reduction (PROVED, abstract finite-horizon minimax):** for `C=1`, `0<=w<=1`, and any nonnegative `f` on `[0,w]`,
     `inf_{X>=0, E[X]=1} E[f(min(w,1/X))] = min_{0<=y<=w} [(1-y)f(w)+y f(y)]`.
     Consequently the absolute-budget minimax floor-loss recursion is exactly `U_0(w)=w`, `U_{n+1}(w)=min_{0<=y<=w}[(1-y)U_n(w)+y U_n(y)]` on `[0,1]`.
  2. **Exact `U_1`, `U_2` (PROVED exact algebra):** `U_1(1)=3/4`; `U_2(w)=(20+3s^2-4s^3)/27` with `s=sqrt(4-3w+3w^2/4)`; `U_2(1)=(101-14*sqrt7)/108`. A complete `Q(sqrt7)` certificate (attaining law, derivative factorisation, global minimum) is given.
  3. **New exact `U_3(1)` (PROVED exact algebraic characterisation + certified rational enclosure):** `U_3(1)=g(y*)` where `g(y)=(1-y)F+y U_2(y)`, `F=U_2(1)`, and `y*` is the unique zero in `(0,1)` of `g'(y)=U_2(y)-F+y U_2'(y)`; equivalently `y*` solves `P(y)=P_0(y)+P_1(y)sqrt7=0` with `P_0=1728y^6-15552y^5+58455y^4-115344y^3+124686y^2-69840y+14283`, `P_1=-756y^2+2016y-756`. Certified enclosure: `0.485682690461 < U_3(1) < 0.485682690463`; in particular `U_3(1)<1/2`, `U_3(1)<V^3(1)=8463/16384`, and `U_3(1)<U_2(1)`.
  4. **New certified upper-bound table for `U_n(1)` (PROVED finite exact computation):** `U_n(1)<=ub[n]` for `n=2..12` with rational `ub[n]` strictly below the inherited `V^n(1)` and `4/(n+4)` (table below); e.g. `U_10(1)<=0.237778791` vs `V^10(1)=0.2585098689` and `4/14=0.2857142857`.
  5. **Finite-volume Wilson density-floor audit (C14-L1):** the claimed lower bound `rho_B>=exp(-beta N_P)` and floor `exp(-6 beta n^2(n+1)^2)`/`exp(-24 beta n^4)` are **REFUTED/ERRATUM** (invalid division by a lower bound on `Z_B`). The valid band is `e^{-2 beta N_P}<=rho_B<=e^{beta N_P}` with `N_P=6n^2(n+1)^2`; the valid cube floor is `exp(-12 beta n^2(n+1)^2)>=exp(-48 beta n^4)`. Exact counterexample: the one-plaquette partition function `Z_p=e^{-beta}2I_1(beta)/beta` gives minimum density `rho_min=e^{-2beta}/Z_p<e^{-beta}` for every `beta>0` (at `beta=1`: `rho_min in (0.32546537654,0.32546537655)<e^{-1}`). A new valid small-coupling refinement gives `rho_B>=e^{-2 beta N_P}/(1-t+t^2)>e^{-2 beta N_P}` for `0<t=beta N_P<1` (**PROVED** finite volume).
  6. **Weighted/operator-representative finite checks (PROVED finite/abstract, inherited):** exact `m=k^2` counterexample (`L^1->L^2` norm-squared `1` while `C_WPD=k->infinity`) and finite-partition constants rechecked.
- **Scope:** exact abstract finite-horizon minimax algebra and exact finite-volume 4D SU(2) Wilson action inequalities (pointwise range, exact Haar mean/Jensen, one-plaquette integral). No actual-Wilson RG density/operator-representative floor, `(I1)`, extended OPE/coincident subtraction, `(I2)`, Ward/F3, Wightman reconstruction, or mass gap is proved or refuted; all remain `OPEN`. No toy/finite-model result is presented as an actual 4D Wilson theorem.
- **Constants:** `U_2(1)=(101-14sqrt7)/108 = 0.592217422639775...`; `y* in (0.408634312824, 0.408634312825)`, `U_3(1) in (0.485682690461360, 0.485682690462762)`; `V^3(1)=8463/16384=0.51654052734375`; `N_P=6n^2(n+1)^2`; valid exponents `12n^2(n+1)^2` (cube), `48n^4` (general); refuted exponents `6n^2(n+1)^2`, `24n^4`; `Z_p(1) in (0.415820830699,0.415820830700)`; `rho_min(1) in (0.325465376540,0.325465376541)<e^{-1}`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS=177 FAIL=0`, pure Python 3 stdlib, deterministic, no file reads).
- **One-line public summary:** Exact Bellman reduction of the absolute-budget minimax floor-loss recursion, a certified algebraic value for the three-step minimax constant `U_3(1)` with improved rational upper bounds, and an exact one-plaquette refutation of a claimed finite-volume Wilson density floor (with the corrected valid constants and a small-coupling refinement).
- **Opening exploited:** the archived absolute-budget minimax correction (`U_2(1)=(101-14sqrt7)/108`, `U_n(1)<=V^n(1)<=4/(n+4)`, exact values beyond `n=2` left open) and the archived finite-volume Wilson block-density bound (`N_P<=24(n'+1)^4`; claimed Jensen-sharpened floor) together with its exact-count sharpenings.
- **Ledger item moved:** C14-L5 (weighted Lp/minimax floor loss): exact reduction theorem, complete `U_2(1)` certificate, new exact `U_3(1)` algebraic value with certified enclosure, and certified improved upper bounds `ub[n]` for `n=2..12`. C14-L1 (finite-volume density-floor/operator-representative constant audit): invalid factor-2 Jensen lower bound refuted by exact one-plaquette counterexample; valid band/floor constants certified; small-coupling refinement proved. Actual-Wilson floor and all analytic inputs remain `OPEN`.

---

## 1. Opening, result, and ledger status change

The archived absolute-budget minimax computation evaluates the one-step value `V(w)=w-w^2/4` (`0<=w<=1`), gives the exact two-step value `U_2(1)=(101-14sqrt7)/108`, and proves `U_N(1)<=V^N(1)<=4/(N+4)`; exact higher steps were left open. Separately, the archived finite-volume Wilson block-density work counts `N_P=6n^2(n+1)^2` touching plaquettes and claims a Jensen-improved lower bound `rho_B>=exp(-beta N_P)`, hence `exp(-6 beta n^2(n+1)^2)>=exp(-24 beta n^4)`.

This report:
1. derives the exact Bellman reduction of the minimax recursion, turning the continuous-law infimum into a one-dimensional exact minimisation;
2. certifies `U_1`, `U_2(w)`, and `U_2(1)` exactly;
3. computes the new exact algebraic value `U_3(1)` with a rigorous rational enclosure and proves strict improvement over `V^3(1)`;
4. builds a certified rational upper-bound table `ub[n]` for `U_n(1)`, `n=2..12`, using `U_n(y)<=U_2(y)` for `n>=2`;
5. audits the finite-volume density-floor claim: the Jensen inequality `Z_B>=e^{-beta N_P}` is a *lower* bound on `Z_B`, so it yields the **upper** density bound `rho_B<=e^{beta N_P}`, not a lower bound; the valid lower bound is `e^{-2 beta N_P}`. The exact one-plaquette Wilson integral refutes `rho_B>=e^{-beta N_P}` explicitly. The valid cube floor is `exp(-12 beta n^2(n+1)^2)`, and a new valid small-coupling refinement improves the constant factor for `0<beta N_P<1`.

Actual 4D SU(2) Wilson inputs remain `OPEN`: the finite-volume bounds are conditional-density statements for the lattice Wilson action with boundary; they are not an RG density/operator-representative floor, `(I1)`, or a mass-gap result.

## 2. Exact minimax reduction (Theorem R, PROVED)

Normalise the absolute budget to `C=1`; state `w in [0,1]`. For a nonnegative function `f` on `[0,w]` define
```
M := min_{0<=y<=w} [ (1-y) f(w) + y f(y) ].
```
Let `X>=0` be any random variable with `E[X]=1`, and put `Y=min(w,1/X) in (0,w]`. On the event `{Y<w}` one has `X=1/Y`; hence `E[1/Y; Y<w]=E[X; Y<w]<=1`. Let `D:=f(w)-M>=0` (since `y=0` gives value `f(w)`). By definition of `M`, for every `y in (0,w]`,
```
(1-y)f(w)+y f(y) >= M  =>  f(y) >= f(w) - D/y.
```
Taking expectations, using `f(w)` on `{Y=w}` and the inequality on `{Y<w}`,
```
E[f(Y)] >= f(w) P(Y=w) + int_{Y<w} (f(w)-D/Y) dP
        = f(w) - D E[1/Y; Y<w] >= f(w)-D = M.
```
Conversely, for any `y in [0,w]`, take the two-point law `P(Y=y)=y`, `P(Y=w)=1-y` and set `X=1/y` on `{Y=y}`, `X=0` on `{Y=w}` (for `y=0` take `X=1` and `Y=w`). Then `E[X]=1`, `Y=min(w,1/X)` almost surely, and `E[f(Y)]=(1-y)f(w)+y f(y)`. Taking `y=y*` attaining `M` gives equality. `q.e.d.`

**Consequence (exact recursion).** For `U_0(w)=w` and `0<=w<=1`,
```
U_{n+1}(w) = min_{0<=y<=w} [ (1-y) U_n(w) + y U_n(y) ],      U_{n+1}(1)=inf_{EX=1}E[U_n(min(1,1/X))].
```
Moreover `U_{n+1}(w)<=U_n(w)` (take `y=0`), and if `U_n` is nondecreasing then so is `U_{n+1}` (each `(1-y)U_n(w)+yU_n(y)` is nondecreasing in `w`, and the feasible interval expands).

Scale invariance: for general budget `C>0` and `w<=C`, `U_n(w;C)=C U_n(w/C;1)`. In particular the classical `C=1, w=1` value is the normalised case studied here.

## 3. Exact `U_1`, `U_2` (PROVED)

**`U_1`.** `U_1(w)=min_{0<=y<=w}[(1-y)w+y^2]`. The objective has derivative `2y-w`, so the minimum is at `y=w/2` with value `U_1(w)=w-w^2/4` on `[0,1]`; `U_1(1)=3/4`.

**`U_2(w)`.** Put `V=U_1`, `V(w)=w-w^2/4`, and
```
g_w(y) := (1-y)V(w)+yV(y) = V(w)-V(w)y+y^2-y^3/4.
```
Then `g_w'(y)=2y-3y^2/4-V(w)`, which is strictly increasing on `[0,1]` (its derivative `2-3y/2>0`), with `g_w'(0)=-V(w)<0` and `g_w'(w)=wV'(w)=w(1-w/2)>=0`. The unique minimiser in `[0,w]` is the root of `3y^2-8y+4V(w)=0`:
```
y*(w) = (4 - 2 s)/3,       s := sqrt(4-3V(w)) = sqrt(4-3w+3w^2/4),      0<y*(w)<w.
```
Evaluating `g_w(y*(w))` in the quadratic field `Q(s)` (`s^2=q:=4-3V(w)`) gives
```
U_2(w) = (20 + 3 s^2 - 4 s^3)/27 = (20 + 3 q - 4 q s)/27.
```
At `w=1`, `V(1)=3/4`, `q=7/4`, `s=sqrt7/2`, hence
```
U_2(1) = (20 + 21/4 - 7sqrt7/2)/27 = (101 - 14 sqrt7)/108 = 0.59221742263977528...
```
**Complete exact certificate for `U_2(1)` in `Q(sqrt7)`.** Let `y_1=(4-sqrt7)/3`, `y_2=(4+sqrt7)/3`. Then `y_1+y_2=8/3`, `y_1 y_2=1`, `y_1 in (0,1)`, `y_2>1`, and
```
g(y) = (1-y)V(1)+yV(y) = 3/4 - 3y/4 + y^2 - y^3/4,
g'(y) = -3/4 + 2y - 3y^2/4 = -(3/4)(y-y_1)(y-y_2).
```
Thus `g'<0` on `[0,y_1)` and `g'>0` on `(y_1,1]`, so `y_1` is the unique global minimiser on `[0,1]`; direct exact evaluation in `Q(sqrt7)` gives `g(y_1)=(101-14sqrt7)/108`. The attaining law is: `Y=y_1` with probability `y_1` (`X=1/y_1`) and `Y=1` with probability `1-y_1` (`X=0`), with `E[X]=1`.

## 4. New exact `U_3(1)` (PROVED algebraic characterisation and certified bracket)

Put `F=U_2(1)`, `f(y)=U_2(y)`, and
```
g(y) := (1-y)F + y f(y),      U_3(1) = min_{0<=y<=1} g(y).
```
For `y in [0,1]` set `q=q(y)=4-3y+3y^2/4=(3y^2-12y+16)/4`, `s=sqrt(q)`. Differentiating `f(y)=(20+3q-4qs)/27` gives `s'=q'/(2s)`, `q'=(3y-6)/2`, hence
```
f'(y) = (y-2)(1-2s)/6,      g'(y) = f(y)-F+y f'(y).
```
**Strict convexity of `g` on `[0,1]`.** A direct differentiation gives
```
g''(y) = 2f'(y)+y f''(y) = (y-2)(1-2s)/3 + y[(1-2s)/6 - (y-2)^2/(4s)].
```
Since `y-2<=0`, `1-2s<0` and `y>=0`, rearranging with `y<=1` yields
```
g''(y) >= (2s-1)/6 - y(2-y)^2/(4s).
```
Here `q(y)-7/4 = 3(y-1)(y-3)/4 >=0` for `0<=y<=1`, so `s>=sqrt(7/4)>13/10`; hence `2s(2s-1) > 2*(13/10)*(2*13/10-1) = 104/25 > 32/9 = max_{[0,1]} 3y(2-y)^2` (the maximum of `3y(2-y)^2` is at `y=2/3`), which gives `g''(y)>0` on `[0,1]`. Thus `g'` is strictly increasing.

**Root and enclosure.** `g'(0)=-F<0` and `g'(1)=f'(1)=(sqrt7-1)/6>0`, so `g'` has a unique zero `y*` in `(0,1)`, and `y*` is the unique global minimiser of `g`. Exact rational evaluation of the sign of `g'` (in the biquadratic field `Q(sqrt7,sqrt(q))`) gives
```
g'(408634312824/10^12) < 0 < g'(408634312825/10^12),
```
so `y* in (0.408634312824, 0.408634312825)`. A rigorous interval evaluation of `g(y)` over this rational interval (exact rational bounds on `sqrt7`, `sqrt(q)`) yields the certified bracket
```
0.485682690461360...  <=  U_3(1)  <=  0.485682690462762...
```
(stored in `checks.py` as exact rational endpoints `g_lo, g_hi`). In particular `U_3(1)<1/2`, `U_3(1)<V^3(1)=8463/16384=0.51654052734375`, and `U_3(1)<U_2(1)`.

**Algebraic equation for `y*`.** Setting `g'(y)=0` and clearing denominators gives
```
8(6y^2-15y+8) s = 27y^2-72y+27+14sqrt7.
```
Squaring (the relevant branch has both sides positive near `y*`) yields `P(y*)=0` with
```
P(y) = 16(6y^2-15y+8)^2(3y^2-12y+16) - (27y^2-72y+27+14sqrt7)^2
     = P_0(y) + P_1(y) sqrt7,
P_0(y) = 1728 y^6 - 15552 y^5 + 58455 y^4 - 115344 y^3 + 124686 y^2 - 69840 y + 14283,
P_1(y) = -756 y^2 + 2016 y - 756.
```
The enclosure interval is a sign-change bracket for `P` (as certified in `checks.py`).

## 5. Certified improved upper bounds for `U_n(1)` (PROVED finite computation)

Monotonicity in `n`: `U_{n+1}(w)<=U_n(w)` by Theorem R with `y=0`; hence `U_n(y)<=U_2(y)` for all `n>=2` and `y in [0,1]`. Applying Theorem R at `w=1`:
```
U_{n+1}(1) = min_y [(1-y)U_n(1)+y U_n(y)] <= min_y [(1-y)U_n(1)+y U_2(y)].
```
Define rational upper bounds `a_2=ub[2]`, `a_3=ub[3]`, and for `n>=3`
```
a_{n+1} = min_{0<=y<=1} [(1-y)a_n + y U_2(y)]       (evaluated exactly on the grid y=i/1000, then rounded up to 10^-9),
```
where `U_2(y)` is replaced by its exact rational upper bound obtained from `sqrt(q(y))` lower rational bounds. Inductively `U_n(1)<=a_n` for all `n>=2`. The resulting certified table (`TOTAL PASS` checks C1-C5) is:

| `n` | certified `ub[n] >= U_n(1)` | inherited `V^n(1)` | `4/(n+4)` |
|---:|---:|---:|---:|
| 2 | 0.592217423 | 0.609375000 | 0.666666667 |
| 3 | 0.485682691 | 0.516540527 | 0.571428571 |
| 4 | 0.417187500 | 0.449836998 | 0.500000000 |
| 5 | 0.367933420 | 0.399248667 | 0.444444444 |
| 6 | 0.330279033 | 0.3593987925 | 0.400000000 |
| 7 | 0.300317304 | 0.3271069195 | 0.363636364 |
| 8 | 0.275783947 | 0.3003571853 | 0.333333333 |
| 9 | 0.255254518 | 0.2778035756 | 0.307692308 |
| 10 | 0.237778791 | 0.2585098689 | 0.285714286 |
| 11 | 0.222694294 | 0.2418030309 | 0.266666667 |
| 12 | 0.209522408 | 0.2271858544 | 0.250000000 |

Every entry is strictly below both `V^n(1)` and `4/(n+4)`. This is a sharpened finite table of certified constants; it does not assert equality to `U_n(1)` for `n>=4`, nor an asymptotic limit.

## 6. Finite-volume Wilson density-floor audit (C14-L1)

Let `T_N^4` be a 4D periodic torus, `SU(2)` links, Wilson action `S=beta sum_p s_p`, `s_p=1-(1/2)Tr U_p in [0,2]`. Fix a block `B` of `n^4` sites (`1<=n<N`), condition on all boundary links, let `U_B` be links touching `B`, and let `N_P=N_P(B)` be the number of anchored plaquettes meeting `U_B`. The exact counts (independent enumeration in `checks.py`, all subsets on `N=2`, cubes on `N=3,4`, scattered sharpness) are
```
N_P(B) = 6 n^2 (n+1)^2   (cube),       N_P(B) <= 24 n^4   (any n^4-site set),   24(n+1)^4 <= 384 n^4 (old box bound).
```
Let `S_B` be the action of the `N_P` touching plaquettes, `Z_B=int e^{-S_B} dU_B` with product Haar on `U_B`, and `rho_B=e^{-S_B}/Z_B`.

**Valid two-sided band (PROVED).** Each touching plaquette contains at least one free Haar link, and `int_{SU(2)} Tr(AU) dU=0` for fixed `A`; hence `E_0[s_p]=1` and `E_0[S_B]=beta N_P`. Since `x -> e^{-x}` is convex, Jensen gives
```
Z_B = E_0[e^{-S_B}] >= exp(-E_0[S_B]) = e^{-beta N_P}.
```
Also `0<=S_B<=2 beta N_P`, `S_B>=0`, and `Z_B<=1`. Therefore
```
lower bound: rho_B = e^{-S_B}/Z_B >= e^{-2 beta N_P}/1 = e^{-2 beta N_P};
upper bound: rho_B <= 1 / e^{-beta N_P} = e^{beta N_P}.
```
So `e^{-2 beta N_P} <= rho_B <= e^{beta N_P}`. Substituting `N_P=6n^2(n+1)^2` gives the valid cube floor
```
rho_B >= exp(-12 beta n^2(n+1)^2) >= exp(-48 beta n^4),
```
and for arbitrary `n^4`-site blocks `rho_B>=exp(-48 beta n^4)`.

**Erratum / refutation of the factor-2 lower bound.** Dividing `e^{-2 beta N_P}` by the *lower* bound `e^{-beta N_P}` for `Z_B` to claim `rho_B>=e^{-beta N_P}` is invalid: a lower bound on the denominator gives an upper bound on the quotient. The resulting claims `e^{-beta N_P}<=rho_B<=e^{beta N_P}`, `rho_B>=exp(-6 beta n^2(n+1)^2)`, and `rho_B>=exp(-24 beta n^4)` are false.

**Exact one-plaquette counterexample.** For one SU(2) Wilson plaquette with three links fixed and boundary holonomy `A` (equivalently one free link coupled to fixed `A`, or the single-plaquette integral), character expansion gives
```
Z_p(beta) = int e^{-beta(1-(1/2)Re Tr(AU))} dU = e^{-beta} * (2 I_1(beta)/beta),
```
where `I_1(beta)=sum_{k>=0} (beta/2)^{2k+1}/(k!(k+1)!)`. Hence
```
2 I_1(beta)/beta = sum_{k>=0} (beta^2/4)^k/(k!(k+1)!) = 1 + beta^2/8 + ... > 1   for every beta>0.
```
The minimum conditional density on this plaquette occurs at `s_p=2` (`U_p=-I`) and equals
```
rho_min(beta) = e^{-2 beta}/Z_p(beta) = beta e^{-beta}/(2 I_1(beta)) = e^{-beta} * [beta/(2I_1(beta))] < e^{-beta},
```
since `2I_1(beta)/beta>1`. Thus the claimed lower bound `rho_B>=e^{-beta N_P}` already fails at `N_P=1` for every `beta>0`. At `beta=1`, certified rational enclosures give `Z_p(1) in (0.415820830699,0.415820830700)` and `rho_min(1) in (0.325465376540,0.325465376541)<e^{-1} in (0.367879441171,0.367879441172)`.

**Small-coupling refinement (new, PROVED finite volume).** For `S=S_B>=0`, `e^{-S}<=1-S+S^2/2`. Since `S<=2 beta N_P` and `E[S]=beta N_P`, `E[S^2]<=2 beta N_P E[S]=2 beta^2 N_P^2`. Hence
```
Z_B <= 1 - beta N_P + beta^2 N_P^2 < 1      when 0 < t := beta N_P < 1,
rho_B >= e^{-2 beta N_P} / (1 - t + t^2) > e^{-2 beta N_P}   (0<t<1).
```
At `t=1/2` the improvement factor is `4/3`; at `t=1/4`, `16/13`.

## 7. Weighted / operator-representative finite checks

- **Finite-`q` norms do not imply a pointwise floor (`m=k^2` family):** on `m=k^2` equal atoms with masses `p=1/k^2` and weights `w=1/k` (`k=2..8` checked exactly), the operator norm squared `||wP_G||_{L^1->L^2}^2=max_A w_A^2/p_A=1` for every `k`, while `C_WPD=max_A w_A/p_A=k -> infinity`. Hence a uniform `L^1->L^2` (or any finite-`q` averaged) bound does not imply the pointwise density floor; only `L^1->L^\infty` (`C_WPD=max w/p`) does.
- Finite partitions rechecked exactly: `C_WPD=max w_A/p_A`, centered `L^1` constant `C_WPD/2`, `L^2->L^2` constant `max w_A`; uncentered `L^p` floor feasibility `p_A>=(f/C)^p` at `(f,C)=(1,2)` gives: `p_A=1/100` rejects both `L^1` and `L^2`; `p_A=1/4` rejects `L^1`, accepts `L^2`; `p_A=1/2` accepts both. These are inherited finite/abstract facts, recorded for completeness with no change to actual-Wilson status.

## 8. Reproducibility and exact status

- Run `python3 checks.py`; the deterministic pure-stdlib script reads no files and prints **TOTAL PASS=177 FAIL=0** (exit 0), covering: A (exact reduction, `U_1`, `U_2` `Q(s)`/`Q(sqrt7)` certificates), B (`g'(a)<0<g'(b)`, exact `g'` sign arithmetic, `g''>0` bounds, exact rational `U_3(1)` bracket, polynomial `P`), C (certified `ub[n]` table and comparisons), D (exact one-plaquette series brackets and refutation), E (combinatorics/exponent/refinement), F (weighted finite dictionary).
- **Labels:** Theorems R, `U_1/U_2` exact values, `U_3(1)` algebraic characterisation and bracket, `ub[n]` table, valid density band/floor and small-coupling refinement: **PROVED** (finite/abstract or finite-volume as stated). The claimed `exp(-beta N_P)` lower bound and factor-2 floor: **ERRATUM/COUNTEREXAMPLE**. Actual 4D SU(2) Wilson `(I1)`, density/operator-representative floor, OPE subtraction, `(I2)`, Ward/F3, scalar/frame reconstruction, mass gap: **OPEN**.
- **Credits:** archived absolute-budget minimax report (`U_2(1)`, `V^n` iteration, boundary sharpening) and archived finite-volume Wilson density-floor reports (block counts, box bound, Jensen mean); no external unlicensed material used or copied; no public repository edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
