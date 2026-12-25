# Boundary counterexamples and sharp repairs for weighted conditional-expectation norms, absolute-budget minimax loss, and scale-adaptive subtraction

## Integrator card

- **Exact claims and labels:**
  1. **Centered mixed weighted `L^1 -> L^q(w)` norm (`PROVED`, finite/abstract).** For a finite filtered probability space with conditioning atoms of masses `p_A`, constant weight `w = f`, and `1 <= q <= infinity`, the centered norm is `f * max_{empty != S != Atoms} 2 [P(S)^{1-q} + (1-P(S))^{1-q}]^{-1/q}` (value `f` at `q=1`; `2f max_S min(P(S),1-P(S))` at `q=infinity`), where `P(S)=sum_{A in S} p_A`. It equals `f` iff `q=1` or some subset of atoms has mass `1/2`. At `q=2` it is `2f max_S sqrt(P(S)(1-P(S)))`; for three equal atoms it is `2 sqrt(2)/3 * f < f`, and for a two-atom partition `(epsilon,1-epsilon)` it is `2 sqrt(epsilon(1-epsilon)) f -> 0`, so there is no partition-uniform positive fraction. The uncentered `q >= p` floor-free value `f^{1/p}` therefore does **not** transfer to centered finite-output norms; this is a sharp boundary result, not a refutation of the uncentered theorem. For `q=1` and arbitrary nonnegative atom weights, the exact centered `L^1 -> L^1(w)` norm is `(w_(1)+w_(2))/2` (top two atom weights; `0` on a trivial one-atom partition). Weight `w=(0,1)` on masses `(1/10,9/10)` has centered `L^1 -> L^2(w)` norm `3/10` with `inf w = 0`: centered bounds do not force any pointwise floor. On masses `(9/10,1/10)` with `w=1`, the centered pointwise (`L^2 -> L^infinity`) constant is `3`, while the centered mixed (`L^1 -> L^2`) constant is `3/5` (`COUNTEREXAMPLE` to conflating the two centered norm families).
  2. **Exact two-step absolute-budget minimax value for `0 < C <= 1/2` (`PROVED`, abstract).** For the absolute-budget game `0 <= w_{k+1} <= w_k <= 1`, `w_{k+1} X_k <= C`, `E[X_k|F_k]=1`, the one-step value is `V_C(w)=C` for `w >= 2C`, `V_C(w)=w-w^2/(4C)` for `0<=w<=2C`, and the two-step minimax value is `U_2(1)=19C/27`. At `C=1/2`, `U_2(1)=19/54`, strictly below the earlier rational bound `1427/3822` and below `V_{1/2}^2(1)=3/8`; the minimizer is the two-point law `P(X=0)=1/3`, `P(X=3/2)=2/3`. Moreover the literal universal bound `E[w_N] <= V_C^N(1)` fails for **every** `C>0` and **every** `N>=1` (`COUNTEREXAMPLE`/boundary sharpening): no `(C,N)` boundary case survives. The corrected minimax inequality `U_N(1) <= V_C^N(1)` survives and is strict at `N=2` for all `0<C<=1/2`.
  3. **Scale-adaptive subtraction cutoff (`PROVED` in the deterministic channel model; conditional on the named OPE/floor inputs).** Let `m_N` be an `N`-dependent downward-closed subtraction cutoff (`d_C <= m_N`) with `kappa>=0`, channel log power `P`, floor log gain `K`, `Q=P-K`, and `d_*(m)=4` for `m<=3`, `5` for `m=4`, `m+1` for `m>=5` (sparse physical dimensions `{0,4,5,6,...}`). For fixed `eta>0`, uniform `(IB_eta)` holds iff `sup_{N,j} E_{N,j}(eta)<infinity`, with `E_{N,j}(eta)=-j(w-6)+m(kappa+eta+5-d_*(m_N))+Q log_L(1+m log L)`, `m=N-j` (sufficiency for producer factors `q_j>=1`; necessity for `q_j=1`). Because `A_N:=kappa+eta+5-d_*(m_N)` takes discrete values, for `N`-only cutoffs this is equivalent to `A_N<=0` eventually (and `A_N<0` eventually if `Q>0`). Existence of some `eta>0` is equivalent to `m_N >= m_min(kappa) := 5+floor(kappa)` for all sufficiently large `N`. Sparse dips below `m_min` at arbitrarily large `N` (for example `N=k^2`) fail every `eta>0` and every fixed log gain (`COUNTEREXAMPLE` in the deterministic model), while finitely many early anomalies are harmless.
  4. **Inhomogeneous tower-martingale branching (`PROVED`, finite/abstract).** For finite `F_j subset ... subset F_N`, `q_{j,N}(A)=p_j(A) CP_{j,N}(A) >= p_j(A)/K_{j,N}(A)`, where `K_{j,N}(A)` is the number of `F_N`-atoms inside `A`, with equality iff their conditional masses are equal. If level-`i` caps are `M_i`, then `q_{j,N} >= p_j / prod_{i=j}^{N-1} M_i`; with `p_j >= c s_j^{kappa_p}`, the floor exponent shifts by the arithmetic mean `bar_mu_{j,N}=(1/(N-j)) sum_{i=j}^{N-1} log_L M_i`, not by `log_L(max_i M_i)`. On balanced inhomogeneous trees this is sharp; alternating caps `(2,1,2,1)` with `L=2` give `bar_mu=1/2` versus `log_2(max M_i)=1`.
- **Scope:** all four results are finite-dimensional probability, exact rational algebra, deterministic channel-model algebra, or finite-tower combinatorics. No actual 4D `SU(2)` Wilson `(I1)`, density/operator-representative floor, `(I2)`, OPE subtraction, `E`, Ward/F3, Wightman reconstruction, or mass gap theorem is proved or refuted; all remain `OPEN`.
- **Constants:** centered `q=2` three-atom value `2 sqrt(2)/3` (`squared 8/9`); two-atom `(1/100,99/100)` value `sqrt(396)/100` (`squared 99/2500`); centered `q=1` arbitrary-weight law `(w_(1)+w_(2))/2`; vanishing-weight value `3/10` (`squared 9/100`); pointwise-vs-mixed separation `3` vs `3/5` (`squared 9` vs `9/25`); minimax `U_2(1)=19C/27`, `U_2(1)|_{C=1/2}=19/54`, `V_{1/2}^2(1)=3/8`, `1427/3822`, supporting line `l_C(x)=C(1-8x/27)`, `V_C^N`; adaptive cutoff `m_min(kappa)=5+floor(kappa)`, `d_*(m)` table; tower shift `bar_mu=(1/m) sum log_L M_i`, example value `1/2`; exact checks `7116 PASS / 0 FAIL`.
- **Files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, exact `Fraction` arithmetic, no file reads); `checks.log` (`TOTAL PASS 7116 FAIL 0`).
- **One-line public summary:** Exact centered weighted-norm boundary formula and counterexamples, the sharp two-step absolute-budget minimax value `19C/27` for `C<=1/2` with universal-bound failure for every `C,N`, and exact adaptive-cutoff and inhomogeneous branching criteria.
- **Opening exploited:** uncentered weighted `L^q -> L^p(w)` phase diagram (`q>=p` floor-free), centered pointwise constants, boundary study of the absolute-budget minimax game at `C>=1/2` and rational law `1427/3822`, and the scale-adaptive floor criterion plus adaptive subtraction cutoff `5+floor(kappa)`.
- **Ledger item moved:** C14-L5. Status change: the finite/abstract content is sharpened by exact centered mixed norm formulas, the exact boundary minimax value `U_2(1)=19C/27` for `0<C<=1/2` (refuting the literal universal bound on the entire `(C,N)` quadrant and improving `1427/3822`), an exact eventual-cutoff theorem with sparse-dip counterexamples, and a sharp inhomogeneous tower-martingale branching bound; actual Wilson floor remains `OPEN`.

---

## 1. Centered mixed weighted `L^1 -> L^q(w)` norms

### 1.1 Setup

Let `(Omega, F, nu)` be a finite probability space, `F_j subset F_l` finite sigma-algebras with `F_j`-atoms `A` of masses `p_A=nu(A)>0`, `sum_A p_A=1`. Let `w>=0` be `F_j`-measurable with values `w_A`. For `1<=q<=infinity` define the centered weighted norm

```
C^0_{1,q}(w) := sup { int w |E_nu[h|F_j]| dnu : nu(h)=0, ||h||_{L^q(nu)}>0 } / ||h||_{L^q(nu)}.
```

For `h` constant on the `F_j`-atoms, put `m_A = int_A h dnu` (so `sum_A m_A=0`, `E[h|F_j]=m_A/p_A` on `A`). For general `h`, the block integrals `m_A` satisfy

```
||h||_q >= D_q(m) := (sum_A |m_A|^q p_A^{1-q})^{1/q}   (q<infinity),
D_infinity(m) := max_A |m_A|/p_A,
```

with equality for the `F_j`-measurable function `h=m_A/p_A` on each atom (Jensen for finite `q`, sup for `q=infinity`). The numerator is `sum_A w_A |m_A|`. Thus `C^0_{1,q}(w)` is the supremum over nonzero `m` with `sum_A m_A=0` of `(sum_A w_A|m_A|)/D_q(m)`.

### 1.2 Theorem 1: constant weight and exact subset-mass balance (`PROVED`)

Let `w_A = f >= 0` for all atoms and let `Atoms` be the conditioning partition. Then for `1 <= q < infinity`:

```
C^0_{1,q}(f) = f * max_{S subset Atoms, 0<P(S)<1}
               2 / [ P(S)^{1-q} + (1-P(S))^{1-q} ]^{1/q},     P(S) := sum_{A in S} p_A,
```

where at `q=1` the expression inside the max is identically `1` (so `C^0_{1,1}(f)=f`). At `q=infinity`:

```
C^0_{1,infinity}(f) = 2 f * max_{S subset Atoms, 0<P(S)<1} min(P(S), 1-P(S)).
```

**Proof.** Let `S={A: m_A>0}` and `M=sum_{A in S} m_A = sum_{A notin S} |m_A| > 0` (since `sum_A m_A=0` and `m != 0`). Then `sum_A |m_A|=2M`, so the numerator is `2fM`. Write `alpha=P(S) in (0,1)`. On `S`, set `c_A=m_A/p_A>0`; then `sum_{A in S} p_A c_A = M`. By Jensen for the convex map `t -> t^q` (`q>=1`, equality holding for `q=1` trivially and for `q>1` iff all `c_A` are equal):

```
sum_{A in S} |m_A|^q p_A^{1-q} = sum_{A in S} p_A c_A^q >= alpha (M/alpha)^q = M^q alpha^{1-q}.
```

The same bound on `S^c` gives `>= M^q (1-alpha)^{1-q}`. Hence

```
D_q(m)^q >= M^q [alpha^{1-q} + (1-alpha)^{1-q}],
```

so the ratio is at most `2f / [alpha^{1-q}+(1-alpha)^{1-q}]^{1/q}`. Equality is attained by the `F_j`-measurable function with `h=M/alpha` on `S` and `h=-M/(1-alpha)` on `S^c`, i.e. `c_A=M/alpha` on `S` and `c_A=-M/(1-alpha)` on `S^c`; it is centered and has exactly `D_q(m)` norm. Taking the maximum over all subsets `S` gives the formula. For `q=infinity`, `D_infinity(m)=max(max_S c_A, max_{S^c}|c_A|) >= max(M/alpha, M/(1-alpha)) = M/min(alpha,1-alpha)`, with equality for the same constant-on-parts function; the ratio is at most `2M / [M/min(alpha,1-alpha)] = 2 min(alpha,1-alpha)`. QED.

**Consequences.**

1. **At `q=2`:** `C^0_{1,2}(f) = 2f max_S sqrt(alpha(1-alpha))`. By power-mean convexity, `2/[alpha^{1-q}+(1-alpha)^{1-q}]^{1/q} <= 1` for all `q>=1`, `alpha in (0,1)`, with equality iff `alpha=1/2` (for `q>1`); at `q=1` it is always `1`. Thus the centered constant equals the uncentered value `f` iff `q=1` or the conditioning partition has a subset of atoms of total mass exactly `1/2`.
2. **Three equal atoms:** subset masses are `1/3,2/3`. For `q=2`, `C^0_{1,2}(f)=2f sqrt(2/9)=2 sqrt(2)/3 f < f` (`squared 8/9 < 1`). For `q=infinity`, `C^0_{1,infinity}(f)=2f/3 < f`.
3. **Lopsided two-atom partition `(epsilon,1-epsilon)`:** for `q=2`, `C^0_{1,2}(f)=2 sqrt(epsilon(1-epsilon)) f -> 0` as `epsilon -> 0`; at `epsilon=1/100` the squared value is `396/10000=99/2500`. There is no partition-uniform positive fraction of `f`: the finite-output centered norm can be arbitrarily small.
4. **Warning scope:** the uncentered formula `C_{p,q}(f)=f^{1/p}` for `q>=p` is correct and untouched; the theorem shows its naive centered analogue fails, because centering forces both positive and negative atom integrals and hence a subset-mass balance factor.

### 1.3 Arbitrary weight at `q=1` (`PROVED`)

For `q=1` and arbitrary nonnegative atom weights `w_A`, with `n>=2` atoms and top two weights `w_(1)>=w_(2)` (counting multiplicity):

```
C^0_{1,1}(w) = (w_(1)+w_(2))/2;      C^0_{1,1}(w)=0 for n=1.
```

**Proof.** For `m` with `sum_A m_A=0`, let `M=sum_{m_A>0} m_A=sum_{m_A<0}|m_A|`. Then `D_1(m)=sum_A|m_A|=2M` and the numerator is `sum_A w_A|m_A| = sum_{positive} w_A m_A + sum_{negative} w_A|m_A| <= M(w_(1)+w_(2))`, since the positive and negative parts must be supported on disjoint atoms and each part's weighted average is at most the largest weight available on its support. Equality is attained by `m` positive on the top-weight atom and negative on the second-top atom with equal magnitude `M`. QED.

### 1.4 Finite counterexamples (`COUNTEREXAMPLE`, finite/abstract)

- **Centered bounds do not force a floor.** Take masses `(1/10,9/10)` and `w=(0,1)`. For centered `m=(1,-1)` (`M=1`), `D_2(m)^2 = 1/(1/10)+1/(9/10)=100/9`, numerator `=1`, so `C^0_{1,2}(w)^2 = 9/100` and `C^0_{1,2}(w)=3/10`. Yet `inf_A w_A=0` and `w=0` on an atom of positive mass `1/10`. Hence no centered weighted bound can by itself imply a positive atom floor; a floor must be assumed a priori (`w>=f`) or produced by an uncentered/pointwise inequality.
- **Pointwise centered vs finite-output centered.** On masses `(9/10,1/10)` with `w=1`, the centered mixed norm of Section 1.2 has `C^0_{1,2}(1)^2=4*(9/10)*(1/10)=9/25`, i.e. `C^0_{1,2}=3/5`. The centered pointwise constant of the form `max_omega |E[h|F_j]|/||h||_2` (the `L^2 -> L^infinity` centered constant) is, by the two-atom formula `max_A M_2(p_A)/p_A` with `M_2(a)=[a^{-1}+(1-a)^{-1}]^{-1/2}`, equal to `max_A sqrt((1-p_A)/p_A) = sqrt(9)=3`. The two centered constants differ by a factor of `5` here, and move in opposite directions under a lopsided partition: the pointwise constant blows up, while the mixed `L^1 -> L^2(w)` constant vanishes like `2 sqrt(epsilon)`. Both formulas are exact; they answer different operator norms.

---

## 2. Absolute-budget minimax: exact `U_2` at `C <= 1/2` and universal-bound failure everywhere

### 2.1 Setup and one-step value

Let `C>0`, `w_0=1`. At step `k`, `X_k=|h_k|/M_k >= 0` is `F_{k+1}`-measurable with `E[X_k|F_k]=1` (so `X_k=0` is allowed on part of the space), and a causal strategy satisfies `0 <= w_{k+1} <= w_k` and `w_{k+1} X_k <= C` pointwise. The one-step lower value is

```
V_C(w) = inf_{X>=0, E[X]=1} E[min(w, C/X)] = { C,             w >= 2C,
                                                 w - w^2/(4C), 0 <= w <= 2C }.
```

(The `X=0` atom has `C/0=+infinity`, `min(w,+infinity)=w`; the formula follows from the tangent lower bounds `C/x >= 2C-Cx` for `w>=2C` and `C/x >= w - (w^2/(4C))x` for `w<=2C`, with equality laws `X=1` and `X in {0,2C/w}` respectively.) The finite-horizon minimax value is `U_0(w)=w`, `U_{n+1}(w)=inf_{E X=1} E[ U_n(min(w,C/X)) ]`, with `U_1=V_C`.

### 2.2 Theorem 2: exact `U_2(1)=19C/27` for `0<C<=1/2` (`PROVED`, abstract)

For every `0<C<=1/2`:

```
U_2(1) = 19C/27.
```

In particular `U_2(1)=19/54` at `C=1/2`. An attaining adversarial law is `P(X=0)=1/3`, `P(X=3/2)=2/3` (mean `1`), independent of `C`; the strategy uses `w_1=min(1,C/X)`.

**Proof.** Fix `0<C<=1/2` and let `y=min(1,C/x)` for `x>=0` (with `y(0)=1`). For `y in [0,1]`, since `1>=2C`, `V_C(y)=C` when `y>=2C` and `V_C(y)=y-y^2/(4C)` when `y<=2C`. For `x in [0,1/2]`, either `x<=C` (then `y=1>=2C`) or `C<=x<=1/2` (then `y=C/x>=2C`), so `V_C(y)=C`. For `x>=1/2`, `y=C/x<=2C`, so

```
f_C(x) := V_C(min(1,C/x)) = C/x - C/(4x^2).
```

Set `f(x):=f_{1/2}(x)`. Then `f(x)=1/2` on `[0,1/2]` and `f(x)=1/(2x)-1/(8x^2)` on `[1/2,infinity)`, and direct substitution gives the exact scaling identity

```
f_C(x) = 2C f(x)   for all x >= 0.
```

Consider the affine function `l(x):=1/2-(4/27)x`. For `0<=x<=1/2`, `f(x)-l(x)=4x/27>=0`. For `x>=1/2`,

```
f(x)-l(x) = (2x-3)^2 (8x-3) / (216 x^2) >= 0
```

(the factorization is exact; `8x-3>0` for `x>=1/2`). Thus `l(x)<=f(x)` for all `x>=0`, with equality at `x=0` and `x=3/2`. For every random variable `X>=0` with `E[X]=1`,

```
E[f_C(X)] = 2C E[f(X)] >= 2C E[l(X)] = 2C l(1) = 2C*(1/2-4/27) = 2C*(19/54) = 19C/27.
```

Equality holds for the two-point law `P(X=0)=1/3`, `P(X=3/2)=2/3` because `0` and `3/2` are contact points and `(1/3)*0+(2/3)*(3/2)=1`. Taking the infimum over laws proves `U_2(1)=19C/27`. QED.

### 2.3 Comparison with inherited constants

- `V_C(1)=C` for `C<=1/2` and `V_C^2(1)=V_C(C)=C-C^2/(4C)=3C/4`. Thus `U_2(1)=19C/27 < 3C/4 = V_C^2(1)` (cross-multiplication `76<81`), so the corrected minimax inequality is strict already at `N=2` for every `0<C<=1/2`.
- At `C=1/2`: `19/54 = 0.351851... < 1427/3822 = 0.373365... < 3/8 = 0.375 < 1/2 = V_{1/2}(1)`. Exact cross-multiplication: `19*3822=72618 < 1427*54=77058`. The rational two-point law of the prior boundary study (`P(X=2/5)=1/13`, `P(X=21/20)=12/13`) is correct but not optimal; the exact minimizer places mass at the zero atom `X=0` and at `X=3/2`.
- The corrected minimax bound `U_N(1) <= V_C^N(1)` is unaffected and remains strict at `N=2`.

### 2.4 Universal-bound failure for all `C>0`, `N>=1` (`COUNTEREXAMPLE`, sharp boundary)

The literal universal statement “for any causal strategy and admissible law, `E[w_N] <= V_C^N(1)`” is false for every `C>0` and every `N>=1`; there is no exceptional boundary pair `(C,N)`.

1. **`N=1`, `C>1/2`:** deterministic `X=1`, strategy `w_1=min(1,C)`. This is admissible (`w_1 X=w_1<=C`), and `E[w_1]=min(1,C) > V_C(1)` (for `1/2<C<1` the difference is `(2C-1)^2/(4C)>0`; for `C>=1` it is `1/(4C)>0`).
2. **`N=1`, `0<C<=1/2`:** two-point law `P(X=0)=3/4`, `P(X=4)=1/4` (mean `1`), strategy `w_1=1` on `{X=0}` and `w_1=C/4` on `{X=4}`. On `{X=0}` the budget is `0<=C` and `0<=w_1<=1`; on `{X=4}`, `w_1 X=C`. Hence admissible, and

```
E[w_1] = 3/4 + C/16 > C = V_C(1)
```

(the inequality is `3/4 > 15C/16`, true for `C<=1/2`). In particular at `(C,N)=(1/2,1)` this gives `25/32 > 1/2`, so the prior strategy-level “exceptional point” is eliminated by another admissible law.
3. **`N>=2`, all `C>0`:** deterministic `X=1`, constant strategy `w_k=min(1,C)` for all `k>=1`. It is admissible and `E[w_N]=min(1,C)`. For `C>=1/2`, `V_C^N(1)<=V_C(1)<min(1,C)` (strict except `C=1/2` equality at `N=1`); for `C=1/2`, `V_{1/2}^N(1)<=V_{1/2}^2(1)=3/8<1/2`; for `0<C<1/2`, `V_C^2(1)=3C/4<C=min(1,C)` and `V_C^N<=V_C^2`. Thus `E[w_N]>V_C^N(1)` for all `N>=2`, all `C>0`.

The prior boundary inequalities for `C>=1/2` remain correct; the statement that no other boundary case survives is now proved false: the universal wording is false on the entire quadrant.

---

## 3. Scale-adaptive variants

### 3.1 Theorem 3: `N`-dependent subtraction cutoff (`PROVED` deterministic channel model; conditional for Wilson)

Work in the deterministic channel model of the scale-adaptive criterion: residual order `w>=6`, `a=L^{-N}`, `s_j=a L^j=L^{-m}` with `m=N-j`, `j=0,...,N-1`. The floor is `w_j >= c s_j^{kappa}(1+log(1/s_j))^{K}` (`kappa>=0`, `K in R`), the coefficient log power is `P>=0`, and `Q:=P-K`. At each `N`, a downward-closed subtraction removes all channels `d_C<=m_N` (`m_N>=0` integer). Since the allowed physical dimensions are `{0,4,5,6,7,...}`, the worst remaining dimension is

```
d_*(m) = { 4,    m <= 3,
           5,    m = 4,
           m+1,  m >= 5 }.
```

For a remaining channel `d=d_*(m_N)`, the exact per-step ratio to the `(IB_eta)` right side is `R_{N,j}(eta)=(C'/q_j)L^{E_{N,j}(eta)}` with `q_j>=1` and

```
E_{N,j}(eta) = -j(w-6) - m(d-5-eta-kappa) + Q log_L(1+m log L)
             = -j(w-6) + m(kappa+eta+5-d) + Q log_L(1+m log L),      m=N-j.
```

**Criterion.** For fixed `eta>0` and `q_j=1` (sharp deterministic model), `sup_{N,j} R_{N,j}(eta)<infinity` iff `sup_{N,j} E_{N,j}(eta)<infinity`. With `q_j>=1` the boundedness of the `E` supremum is sufficient. Put `A_N:=kappa+eta+5-d_*(m_N)`. Since `kappa,eta` are fixed and `d_*(m_N)` is integer, the values of `A_N` lie in a discrete set. Then:

1. If `A_N>0` for infinitely many `N`, at `j=0` (`m=N`), `E_{N,0}=N A_N+Q log_L(1+N log L) -> +infinity` for every fixed `Q` (linear beats logarithmic).
2. If `Q>0` and `A_N=0` for infinitely many `N`, at `j=0`, `E_{N,0}=Q log_L(1+N log L) -> +infinity`.
3. Conversely, if `A_N<=0` eventually (and `A_N<0` eventually when `Q>0`), then for large `N` either `Q<=0` and `E_{N,j} <= Q log_L(1+m log L) <= 0` (wait: if `A_N<=0`, `m A_N<=0`; if `Q<=0`, `Q log_L(1+m log L)<=0`; and `-j(w-6)<=0`), or `Q>0` and `A_N<=-delta` for a fixed `delta>0` (discreteness), giving `E_{N,j} <= -delta m + Q log_L(1+m log L) <= C(delta,Q) < infinity` (the maximum over `m>=1` of the right side is finite since linear decay beats logarithmic growth). Hence the fixed-`eta` criterion is exact.

**Existence of `eta>0`.** There exists `eta>0` with `sup_{N,j} E_{N,j}(eta)<infinity` iff

```
m_N >= m_min(kappa) := 5 + floor(kappa)      for all sufficiently large N.
```

*Proof.* If `m_N>=m_min` eventually, then `d_*(m_N)=m_N+1` and, choosing `0<eta<1-frac(kappa)` where `frac(kappa)=kappa-floor(kappa) in [0,1)`, for `N>=N_0`:

```
A_N = kappa+eta+5-(m_N+1) <= kappa+eta+4-(5+floor(kappa)) = eta-(1-frac(kappa)) < 0.
```

So both sign conditions hold. Conversely, if `m_N < m_min` for infinitely many `N`, then at those `N` either `m_N<=3` (`d=4`, `A_N=kappa+eta+1>0`), or `m_N=4` (`d=5`, `A_N=kappa+eta>0`), or `5<=m_N<=m_min-1` (`d=m_N+1<=m_min=5+floor(kappa)`, `A_N>=kappa+eta+5-(5+floor(kappa))=frac(kappa)+eta>0`). Thus `A_N>0` at unbounded `N`, and `sup E=infinity` for every `eta>0` and every fixed `Q` (any fixed log gain `K` cannot rescue it). QED.

**Consequences and boundary counterexamples (`COUNTEREXAMPLE`, deterministic model).**

- **Fixed cutoff `m_N==m>=5`:** `d=m+1`, `A=kappa+eta+4-m`. The criterion becomes `A<0` for `Q>0`, `A<=0` for `Q<=0`, i.e. `eta < m-4-kappa` (closed endpoint `eta=m-4-kappa` allowed iff `Q<=0`). This recovers the fixed adaptive subtraction theorem: nonempty window iff `m>4+kappa`, minimal `m=floor(4+kappa)+1=5+floor(kappa)`; at `m=m_min`, `A=eta-(1-frac(kappa))`, window `(0,1-frac(kappa))` if `Q>0` and `(0,1-frac(kappa)]` if `Q<=0`.
- **Sparse dips kill the margin.** Take `kappa=3/2` (`m_min=6`). Let `m_N=6` except at `N=k^2` (`k=2,3,...`), where `m_N=5`. At `N=k^2`, `d_*=6` and `A_N=3/2+eta+5-6=1/2+eta>0`; hence `E_{N,0}>=N(1/2+eta)+Q log_L(1+N log L)`, which is unbounded for every `eta>0` and every fixed `Q` (even arbitrarily negative `Q`, i.e. arbitrarily large fixed log gain `K`). On the rational certificate side, using `ln 2 > 2/3` and `ln(1+x)<=2 sqrt(x)`, `log_2(1+N ln 2)<=3 sqrt(N)`, so at `N=k^2` the positive linear term dominates whenever `k A_N>3|Q|`; e.g. `kappa=3/2, eta=1/2, Q=-1` already satisfies `k^2 A^2 > 9` for every `k>=7`.
- **Eventual threshold is necessary, not average.** `m_N=5` for all even `N` and `6` for all odd `N` with `kappa=3/2` fails (even subsequence has `A=1/2+eta>0`), even though the average extra subtraction diverges; conversely `m_N=6` for all `N>=3` with arbitrary finite early anomalies `m_1=m_2=4` succeeds with `eta=1/4` (constant shift from the finitely many early steps).
- **Scale-dependent cutoff `m_{N,j}` (position remark).** If the cutoff may vary with `j`, a dip at fixed distance from the finest scale (`j=N-k`, fixed `k`) enters only `k` steps with `m=k` in the exponent and contributes a bounded constant; a dip at coarsest `j=0` (`m=N`) gives the unbounded linear term, and a positive-density/cofinal dip at `j=cN` fails. This matches the position dependence found for floor anomalies: the threshold is eventual at coarse scales, not pointwise or averaged.

**Scope:** this is exact algebra in the deterministic channel model and a conditional transfer statement for Smith's chain under the named `(H-OPE-ext)`/floor inputs; no actual Wilson subtraction or floor is proved.

### 3.2 Proposition 4: inhomogeneous tower-martingale branching (`PROVED`, finite/abstract)

Let `F_j subset ... subset F_N` be a finite filtration on a finite probability space, `p_j(A)=P_nu(A)` for `F_j`-atoms, and

```
q_{j,N}(A)=E_nu[p_N | F_j](A)=p_j(A) CP_{j,N}(A),      CP_{j,N}(A)=sum_{B in Atoms(F_N), B subset A} (p_N(B)/p_j(A))^2.
```

Let `K_{j,N}(A)=# {B in Atoms(F_N): B subset A}`. Then

```
CP_{j,N}(A) >= 1/K_{j,N}(A),       q_{j,N}(A) >= p_j(A)/K_{j,N}(A),
```

with equality in the first inequality iff all `K` conditional masses `p_N(B)/p_j(A)` are equal to `1/K`, and `1<=CP<=1`, `q_{j,N}<=p_j`.

**Proof.** Put `rho_B=p_N(B)/p_j(A)>=0`; then `sum_B rho_B=1` and `sum_B rho_B^2 >= (sum_B rho_B)^2/K = 1/K` by Cauchy-Schwarz, with equality iff all `rho_B=1/K`. The upper bound is `sum rho_B^2 <= (sum rho_B)^2=1`. QED.

**Level-dependent branching caps.** If each atom at level `i` splits into at most `M_i` atoms at level `i+1` (level-dependent caps), then `K_{j,N}(A) <= prod_{i=j}^{N-1} M_i`, so

```
q_{j,N}(A) >= p_j(A) / prod_{i=j}^{N-1} M_i.
```

On a balanced inhomogeneous tree (each level-`i` atom splits into exactly `M_i` equal-mass children) equality holds in both bounds. If `p_j(A) >= c s_j^{kappa_p}(1+log(1/s_j))^K` with `s_j=L^{-(N-j)}` and `m=N-j`, then

```
q_{j,N}(A) >= c L^{-m(kappa_p + bar_mu_{j,N})} (1+log(1/s_j))^K,
bar_mu_{j,N} := (1/m) sum_{i=j}^{N-1} log_L M_i.
```

Thus the sharp exponent shift is the arithmetic mean of the log-capacities along the path, **not** `log_L(max_i M_i)` and not the global max cap.

**Counterexample to the max-cap shortcut.** Take `L=2` and alternating caps `(2,1,2,1)` over depth `4`. The tree has `K=4` equal leaves of mass `1/4`; `CP_{0,4}=4*(1/4)^2=1/4=1/K`, `q_{0,4}=1/4`, and `bar_mu=(1+0+1+0)/4=1/2`, whereas `log_2(max_i M_i)=log_2 2=1`. With `kappa_p=3/4`, `s_0=2^{-4}=1/16`, the exact bound is `p_0/4 * s_0^{3/4}=2^{-5}=1/32`, whereas the max-cap formula would give `s_0^{3/4+1}=2^{-7}` (a spurious factor `1/4`). If caps `L` occur only on finitely many levels, `bar_mu->0` along coarse paths and there is no uniform positive exponent loss; a uniform loss requires branching caps of positive density in log scale. The constant-cap proposition is recovered by `M_i==M`, where `bar_mu=log_L M`.

---

## 4. Reproducibility

`checks.py` is pure Python 3 standard library (`fractions`, `itertools`), deterministic, reads no files, and writes only stdout. From the working directory:

```
python3 checks.py > checks.log 2>&1
```

`checks.log` contains `TOTAL PASS 7116 FAIL 0`. Sections:

- **A (centered weighted norms):** exact `M_{1,q}^q` formulas for 11 rational partitions and `q in {1,2,3,4,5,8,infinity}`, subset-mass equality criteria, exact attainment vectors on every subset, brute-force centered vectors on three equal atoms for `q=1,2,3,infinity`, `q=1` arbitrary-weight formula and attainment, vanishing-weight `w=(0,1)` norm `9/100` squared, and pointwise-vs-mixed separation `9` vs `9/25` squared.
- **B (minimax):** scaling identity `f_C=2C f_{1/2}` on rational grids for `C in {1/100,1/8,1/4,2/5,1/2}`; exact supporting-line factorization `(2x-3)^2(8x-3)/(216x^2)` and nonnegativity; minimizer expectation `19C/27`; comparisons `19C/27 < 3C/4`, `19/54 < 1427/3822 < 3/8`; exact recomputation of the prior rational law `1427/3822`; counterexample laws for every `C>0` and `N=1..6` in the deterministic and two-point families.
- **C (scale-adaptive cutoff):** exact exponent linear-identity grid over `w in {6,7,8}`, `N<=6`, `m<=N`, rational `kappa,eta,d`; `d_*(m)` table; fixed-cutoff equivalence `m>=m_min(kappa)` for `kappa` in quarters up to `9/4` and `m=0..9`; eventual-good sequences with finite early anomalies; sparse-dip sequences at `N=k^2` with exact `A=frac(kappa)+eta` or `kappa+eta` and dominance checks over `Q=-1`; endpoint signs at `m=5,kappa=0`; rational certificate `ln 2 > 2/3` from ten positive pairs.
- **D (tower branching):** exact `CP` and `K` on balanced inhomogeneous trees with caps `[2,2,2]`, `[3,2]`, `[2,1,2,1]`, `[2,1,1,1]`, `[2,2,1,1,1]`; `q>=p/K`, `CP<=1`, `K<=prod M_i`; explicit exponent-shift identity `1/32`; uneven leaf mass `CP=67/200>1/3`; constant-cap recovery `M=3` depth `2` with `CP=1/9`.

**Dependencies and credits.** Inputs are the inherited finite-space weighted conditional-expectation formulas, centered pointwise constants, absolute-budget minimax correction and rational boundary law, scale-adaptive channel criterion, adaptive subtraction cutoff, and tower-martingale collision bound (read-only campaign archive). No external material is used as proof input; no unlicensed material is copied. Actual 4D `SU(2)` Wilson `(I1)`, extended weighted density/operator-representative floor, `R_nu`-frame OPE with exact coincident `d_C<=5` subtraction, `(I2)`, `E`/Hypothesis 10.16, Ward/F3, scalar/frame Wightman reconstruction, and mass gap remain `OPEN`; Clay remains `OPEN`.

**Exact labels.** `PROVED`: Theorem 1 (constant-weight centered mixed norm and subset-mass criterion), `q=1` arbitrary-weight centered norm, Theorem 2 (`U_2(1)=19C/27` for `0<C<=1/2`), the fixed/existence parts of Theorem 3, and Proposition 4 (inhomogeneous tower branching). `COUNTEREXAMPLE` (finite/abstract/deterministic models only): three-equal-atom and lopsided centered-norm strictness; vanishing-weight no-floor witness; pointwise-vs-mixed separation; failure of the literal universal absolute-budget bound for every `C>0,N>=1`; sparse-dip adaptive cutoffs; max-cap branching shortcut. `OPEN`: all actual-Wilson inputs and the Clay mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
