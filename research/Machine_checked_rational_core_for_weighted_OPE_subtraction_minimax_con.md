# Machine-checked rational core for weighted OPE subtraction, density-count bounds, minimax constants, and weight-6 multiplicity arithmetic

## Summary

This note packages a Lean 4 rational/finite-algebraic core for a set of finite and kinematic components of the weighted OPE/Ward/reconstruction campaign. It formalizes: (i) the exact channel power exponents `sigma(w,d;kappa,theta)`, the worst remaining channel after subtracting dimensions `<=m`, the threshold `sigmaWorst<2`, the exact low-degree table `7,3,2,1,0,0`, the fixed-`m=5` threshold `kappa<1`, adaptive cutoff witnesses, and the finite downward-closed subtraction prefix lattice with unique inclusion-minimal `{0,4,5}` (dim 142; connected `{4,5}`, dim 141); (ii) the first-order raw-factor identity `a^{-1} L sum_j s_j = sum_j s_j^{-1} = a^{-1}L(1-a)/(L-1)` for `s_j=aL^j`, `a=L^{-N}`; (iii) exact seed constants `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`, and a rational-series certificate for `26311/10^7 < log(3425/3416) < 26312/10^7`; (iv) the two-step minimax polynomial identities and rational bracket for `(101-14 sqrt7)/108`, the `V(w)=w-w^2/4` iterates, and the `m=k^2` weighted-norm counterexample `(1/k)^2/(1/k^2)=1`, `(1/k)/(1/k^2)=k`; and (v) exact finite-volume plaquette-count bounds `6n^2(n+1)^2<=24n^4` and `24(n+1)^4<=384n^4`, plus finite weight-6 representation arithmetic including dims `21,120,20,780`, the trace-class cancellation `65520+384+384-384-384-65520=0`, inner-product values `0,53,1373,1048,889,159`, three-level splits/excesses, and the explicit curvature witness `C_6=6`. The Lean development uses only `Init`, with no `sorry`, no added axioms, and an independent pure-Python exact-arithmetic checker. Every statement is finite rational/integer algebra; no actual 4D SU(2) Wilson OPE, density floor, Ward/F3, reconstruction, or mass-gap theorem is claimed, and those analytic targets remain open.

## 1. Channel exponent, threshold, and minimal subtraction lattice

For rational `w,d,kappa,theta`, set `sigma = max(7-w-theta, 7-d+kappa-theta)`. After removing all channels with `d<=m`, the worst remaining channel `d=m+1` has `sigmaWorst = max(7-w-theta, 6-m+kappa-theta)`. The formalized threshold is

`sigmaWorst < 2  <=>  5 < w+theta and 4+kappa < m+theta`.

At `(w,kappa,theta)=(7,0,0)`, the exact table is `d=0,4,5,6,7,8 -> 7,3,2,1,0,0`; an unremoved `d=5` has `sigma=2` (not `<2`), while `d=6,7,8` have `sigma<2`. For fixed `m=5`, `sigmaWorst(7,5,kappa,0)=1+kappa` for `kappa>=0`, so `sigmaWorst<2 <=> kappa<1`. An adaptive witness shows `kappa=3/2` fails at `m=5` (`5/2`) and passes at `m=6` (`3/2`).

The low-grade subtraction space has dimension `1+21+120=142` (`21+120=141` without the dimension-zero channel). Enumerating the seven downward-closed prefixes of `{0,4,5,6,7,8}` gives exactly four passing prefixes `{0,4,5}`, `{0,4,5,6}`, `{0,4,5,6,7}`, `{0,4,5,6,7,8}`, with unique inclusion-minimal `{0,4,5}`; the connected allowed set `{4,5,6,7,8}` has four passing prefixes with unique minimal `{4,5}`. All of these finite enumerations are checked inside Lean by kernel reduction.

## 2. First-order raw-factor identity

Let `L!=0`, `N>=0`, `a=L^{-N}`, `s_j=a L^j` (`j=0..N-1`), and `geom(L,N)=sum_{j=0}^{N-1} L^j`. Finite geometric sums give

- `(L-1) geom(L,N) = L^N - 1`;
- `L^N * geom(L^{-1},N) = L * geom(L,N)`;
- `a^{-1} L (a geom(L,N)) = a^{-1} geom(L^{-1},N)`, i.e. `a^{-1} L sum_j s_j = sum_j s_j^{-1}`;
- for `L!=1`, the common value has the closed form `a^{-1} L (1-a)/(L-1)`.

This is the exact algebraic equality of the first-order weight-6 channel factor with the order-zero weight-7 factor; the identification with an actual Wilson OPE coefficient remains analytic and open.

## 3. Seed constants and rational-series log certificate

Exact rational identities: `C_*=(1708/25)`, `s_*=2/137`, `C_* s_*=3416/3425<1`, `1-C_*s_*=9/3425`, `C_*^{-1}=25/1708`, `2C_*^{-1}=50/1708`, `3/274+1/274=2/137`, and `625/256=2.44140625`. For `q(n)=(2+1/n)^4`, `q(2)=625/16`, `q(n)>16` for `n>0`, and `q(n)<=625/16` for `n>=2`.

At `x=9/3425=1-q_max`, let `S_4(x)=sum_{k=1}^4 x^k/k` and `T_4(x)=x^5/(5(1-x))`. Lean proves the exact rational inequalities

`26311/10^7 < S_4(9/3425) < S_4(9/3425) + T_4(9/3425) < 26312/10^7`.

Analytically, `log(3425/3416) = -log(1-x) = sum_{k>=1} x^k/k` with `sum_{k>=5} x^k/k <= T_4(x)`, so this certifies `26311/10^7 < log(3425/3416) < 26312/10^7`. The Lean file does not import real analysis; the series identity is the standard analytic bridge and is separately verified to 80 digits by the exact checker.

## 4. Two-step minimax polynomial core and weighted-norm counterexample

For `V(w)=w-w^2/4`, Lean proves `V(1)=3/4`, `V^2(1)=39/64`, `V^3(1)=8463/16384`, `V(1)<1`, and the literal-universal counterexample `V(1)<1` with `4/(1+4)=4/5<1`. For `f(t)=3/4-3t/4+t^2-t^3/4`, Lean proves `f(1/2)=19/32`, the polynomial identity

`36 f(t) - (15+14t) = (4-3t)(3t^2-8t+3)`,

so `f(t)=(15+14t)/36` on the quadratic `3t^2-8t+3=0`, and the `Q(sqrt7)` polynomial identity

`108 f((4-s)/3) = 101 - 14s + s(s^2-7)`,

so at `s=sqrt7`, `f((4-sqrt7)/3)=(101-14sqrt7)/108`. Exact rational squared comparisons certify `66/25<sqrt7<53/20` and the bracket `9/16 < (101-14sqrt7)/108 < 19/32 < 39/64`: `(161/4)^2>1372`, `(295/8)^2<1372`, `(563/16)^2<1372`. The real-root existence/calculus/minimax interpretation is analytic and outside the Lean core.

For the `m=k^2` weighted-norm counterexample with equal atoms `p=1/k^2` and weight `w=1/k` (`k>0`), Lean proves `w^2/p=1` and `w/p=k`: a uniform `L^1->L^2` squared norm `1` coexists with a pointwise floor constant growing linearly in `k`. Also, `0<w<=1` implies `1<=1/w`.

## 5. Finite-volume count bounds and weight-6 arithmetic

Let `N_P(n)=6n^2(n+1)^2`. Lean proves `N_P(n)<=24n^4` for `n>=1`, the crude bound `24(n+1)^4<=384n^4`, and `N_P(2n)<=48(2n)^4`. These are pure integer bounds; the Wilson Gibbs density estimate and its `kappa=infty` consequence are not formalized and remain finite-volume analytic statements.

Finite dimension arithmetic: `20+6*60+400=780` (`dim V_4=21`, `dim V_5=120`, `dim Lambda^3(Lambda^2)=20`). The six trace-class contributions cancel: `65520+384+384-384-384-65520=0`. Inner-product arithmetic: `20352=384*53`, `527232=384*1373`, `341376=384*889`, `402432=384*1048`, `61056=384*159`, `13824=384*36`. Three-level multiplicity reconciliation: `1373=36+632+705`, `1048=36+632+380`, `889=36+473+380`, excesses `159`, `325`, `484`, kernel dimension `90=6*15`, reduced dimension `590=780-190`, actual dimension `500=590-90`, kernel split `280=90+190`, and `60-15=45`. On the integer curvature `F_01=(1,0,0)`, `F_12=(0,1,0)`, `F_02=(0,0,-1)` (all other planes zero, antisymmetric), Lean evaluates by kernel reduction `C_6(F) = sum_{mu nu rho} <F_{mu nu} x F_{nu rho}, F_{rho mu}> = 6`.

## 6. Verification and scope

The Lean 4 source imports only `Init`, contains no `sorry`/`admit`/`native_decide`/`unsafe`/extra axiom, compiles with exit 0 and no warnings, and prints axiom dependencies for every theorem: 70 theorems depend only on `propext`, `Classical.choice`, `Quot.sound`; 2 depend only on `propext`; 16 closed `decide` theorems depend on no axioms. A pure-Python standard-library checker recomputes every identity/bound on deterministic exact rational samples, independently recomputes 384-element signed-permutation character inner products for the ambient `0/53/1373` values and dimensions, evaluates the explicit `C_6` loop to `6`, verifies statement-fidelity snippets, exercises 14 corruption negative controls, and audits the Lean source and axiom log: 158 checks pass, 0 fail. All statements are finite rational/integer algebra; actual 4D SU(2) Wilson `(I1)`, weighted density floor, extended OPE with exact coincident subtraction, `(I2)`, `E`, frame `E1`, scalar Wightman reconstruction, the dyadic seed, and the mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
