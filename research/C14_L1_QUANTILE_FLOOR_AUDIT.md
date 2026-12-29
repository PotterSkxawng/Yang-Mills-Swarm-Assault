# Weighted (I1) density floor at C14-L1: exact quantile criterion, upper-bound-only obstruction, and audit of the Gaussian determinant claim

## Integrator card

- **Ledger item moved:** C14-L1, actual-Wilson `(I1)` / weighted density floor / operator-representative bound.
- **Opening exploited:** prior-wave weighted-floor report (Theorems 1-3 and Proposition 4: weight-based `FLOOR-kappa`, admissibility exponent `c_*=2A_0/(1+beta_0)=7A_0/4`, multiscale history accumulation, product-of-step Gaussian determinant claim); prior-wave finite-volume count report (`N_P=6n^2(n+1)^2`, worst-case density `rho>=exp(-48 beta n^4)`); prior-wave weighted-norm report (Theorems 1-2); prior-wave channel/consumer report (R1/R2/Proposition T); Smith TeX `sec06.tex:151-166, 255-282, 142, 2851-2876, 4763-4817`.
- **Exact claims and labels:**
  1. **Theorem 1 (Quantile criterion; `PROVED`, finite/countable atomic filtration model).** Existence of an admissible weight `w_j(A)<=C p_j(A)` with `w_j(A)>=f_j` on a set of mass `>=1-eps` is equivalent to `T_j(f_j/C)>=1-eps`, where `T_j(t)=sum_{A:p_j(A)>=t}p_j(A)`. The optimal constant is `C_*(f_j,eps)=f_j/Q_j(1-eps)`, with `Q_j(1-eps)=max{t:T_j(t)>=1-eps}`. Consequently `FLOOR-kappa` is exactly the atom-mass quantile condition `Q_j(1-eps)>=c s_j^kappa (log(1/s_j))^K`, and the channel-margin chain survives iff the exact floor exponent `kappa_eff(eps):=limsup_j log Q_j(1-eps)/log s_j` satisfies `kappa_eff(eps)<1`.
  2. **Theorem 2 (Upper-bound-only obstruction; `COUNTEREXAMPLE` in exact finite exponential models; erratum E-QFL-1).** The printed large-field bound `q_k<=C exp(-c_*p(g_k))` makes `c_*` only a *necessary* exponent threshold. It does not make `w=exp(-c_*p)` admissible: explicit profiles with `q<=exp(-c_*p)` defeat every fixed deterministic exponential `exp(-c p)` (and every positive deterministic weight if `q` may vanish). A matching lower bound restores sufficiency. Missing leaf named: `LB-large-field`.
  3. **Theorem 3 (Gaussian chart-step cell mass; `PROVED` exact Gaussian model; erratum E-GD-2).** A centered Gaussian fluctuation `xi=gB`, `0<lambda_min I<=Gamma<=lambda_max I`, has central-ball mass `>=1-2D exp(-r^2/(2D lambda_max g^2))->1` for fixed `r>0`, and density at the center scaling as `g^{-D}` (large), not `g^D`. The determinant `g^D sqrt(det Gamma)` is the fluctuation *volume* scale, not a probability mass. With `u_k=g_k^{-2}<=1/(C_0+a_-q)`, one chart cell per step can give a nested atom of mass `>=49/50` uniformly in depth (explicit constants), so the product-of-step determinant does not imply `kappa_eff=infinity`. The multi-block threshold `r^2 a_->8D lambda_max log L` is explicit. The Gaussian-determinant obstruction of prior-wave weighted-floor report Theorem 3(2) is retracted as stated.
  4. **Proposition 4 (Exact single-plaquette SU(2) audit; `PROVED`, finite volume).** For one Wilson plaquette, `Z(beta)=e^{-beta} 2I_1(beta)/beta`, exact worst conditional density `rho_min=e^{-2beta}/Z(beta)=e^{-beta} beta/(2I_1(beta))`, and `e^{-2beta}<rho_min<e^{-beta}` for all `beta>0`; rational range certificates at `beta=1/10,1/2,1,2`. The bounded-action bound `e^{-2beta N_P}` is strictly loose but its `kappa=infinity` consequence survives as a worst-case lower-bound statement only, not as a no-go on the quantile floor.
  5. **Proposition 5 (Precise remaining open leaves; `PROVED` logic).** Actual-Wilson `(I1)`, weighted density floor and operator-representative bound remain `OPEN`. The unproved analytic leaves are `(Q-floor)` (`kappa_eff(eps)<1`), `(LF-mass)` (`LB-large-field` or mass exclusion), and chart control `(GC)+(CC)`. No actual 4D SU(2) Wilson OPE/Ward/reconstruction/mass-gap claim is made.
- **Scope:** abstract/finite-filtration, exact Gaussian-step model, and exact single-plaquette finite-volume arithmetic. All actual-Wilson analytic inputs remain `OPEN`.
- **Constants:** `c_*=2A_0/(1+beta_0)=7A_0/4`; `C_*(f,eps)=f/Q(1-eps)`; `kappa_eff(eps)=limsup log Q_j(1-eps)/log s_j`; Gaussian tail constant `2D`, threshold `r^2 a_->8D lambda_max log L`; one-block certificate `C_0=1/2,a_-=1,D=1,lambda_max=1,r=3` gives bad-mass `<=0.002345<1/50`; single-plaquette `Z(1/10) in [0.905968936175,0.905968936177]`, `rho_min(1/10) in [0.903707313115,0.903707313117]`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS=78 FAIL=0`, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** The auxiliary weight in the weighted density floor can be eliminated: feasibility is exactly a quantile lower bound on atom masses; the printed large-field upper bound alone cannot produce a deterministic admissible weight; and the claimed Gaussian-determinant small-field obstruction is a density/volume inversion that fails for chart-cell probabilities, leaving actual-Wilson `(I1)` open with two named leaves.
- **Opening exploited -> result -> ledger change:** prior-wave weighted-floor report weight-based `FLOOR-kappa` plus its `varpi`/Gaussian obstructions -> exact quantile theorem, exact upper-bound counterexample, retraction of the Gaussian determinant branch obstruction, exact single-plaquette density gap -> C14-L1 changes from "density floor blocked on both branches, small-field branch obstructed by Gaussian determinants" to: `FLOOR-kappa` is the exact quantile condition `kappa_eff(eps)<1`; the Gaussian small-field obstruction is withdrawn; actual-Wilson `(I1)` remains `OPEN` with leaves `(Q-floor)`, `(LF-mass)`, `(GC)+(CC)`.

---

## 1. Setup and inherited operator-representative identity

Let `(Omega,F,nu)` be a probability space with a filtration `F_0 subset ... subset F_N` (or a decreasing filtration; only the atoms of each level matter below), finite or countable atomic at each level, with atoms `A` and masses `p_j(A)=nu(A)>0`, `sum_A p_j(A)=1`.

For a nonnegative `F_j`-measurable weight `w_j`, the weighted pointwise-domination (WPD) / operator-representative constant is
```
C_OR(w_j) = || w_j P_{F_j} ||_{L^1(F) -> L^infty(F_j)} = max_A w_j(A)/p_j(A),
```
where `P_{F_j}h=E[h|F_j]`. This is prior-wave weighted-norm report Theorem 1 and prior-wave weighted-floor report Theorem 1; we re-derive it for completeness: on an atom `A`, `|P_G h|=|int_A h dnu|/p_A <= nu(|h|1_A)/p_A`, giving the upper bound; the spike `h=1_B`, `B subset A` of mass `q>0`, has `nu|h|=q` and `|P_G h|=q/p_A` on `A`, giving ratio `w_A/p_A`, and finite atoms attain it. Call `w_j` `(C,j)`-admissible if `w_j(A)<=C p_j(A)` for all atoms `A`.

**Definition (`FLOOR` with floor `f_j>0`, error `eps in [0,1)`).** There exist a constant `C>0` and `(C,j)`-admissible nonnegative weights `w_j` such that for every level `j`,
```
nu{ omega : w_j(omega) >= f_j } >= 1-eps.
```
For `f_j=c s_j^kappa (log(1/s_j))^K` with `kappa>=0`, `c>0`, `K in R`, this is prior-wave weighted-floor report's `FLOOR-kappa` (equivalently `C_OR(w_j)<=C s_j^{-kappa}(log)^K`). On an atomic level `F_j`, any `F_j`-measurable set is a union of atoms, so the requirement is that atoms on which `w_j>=f_j` have total mass `>=1-eps`.

---

## 2. Theorem 1 - Exact quantile criterion

For `t>=0` put
```
T_j(t) := nu{ omega : p_j(omega) >= t } = sum_{A: p_j(A)>=t} p_j(A),
Q_j(1-eps) := max{ t>=0 : T_j(t) >= 1-eps }.
```
For a finite partition the maximum is attained (it is one of the atom masses).

**Theorem 1 (`PROVED`, finite/countable atomic model).**
1. **Feasibility criterion.** There exist `C>0` and `(C,j)`-admissible `w_j` satisfying `nu{w_j>=f_j}>=1-eps` iff
   ```
   T_j(f_j/C) >= 1-eps.
   ```
   Equivalently, `FLOOR(f_j,eps)` is feasible with some `C` iff `Q_j(1-eps)>=c_0 f_j` for some `c_0>0` (indeed `C>=f_j/Q_j(1-eps)`).
2. **Sharp constant.** The minimal admissibility constant at level `j` is
   ```
   C_*(f_j,eps) = f_j / Q_j(1-eps)
   ```
   (with `C_*=infinity` if `Q_j(1-eps)=0`). At `C=C_*` the optimal weight is `w_j^*(A)=f_j 1_{p_j(A)>=Q_j(1-eps)}` up to the constant `C`; equivalently `w_j^*(A)=C_* p_j(A) 1_{p_j(A)>=f_j/C_*}`, which is admissible and equals `f_j` on the atoms with `p_j(A)>=f_j/C_*`.
3. **Quantile floor.** `FLOOR` with floor `f_j=c s_j^kappa (log(1/s_j))^K` is feasible iff `Q_j(1-eps) >= (c/C) s_j^kappa (log(1/s_j))^K` for all `j`.

*Proof.*
(1, =>) If `w_j>=f_j` on a union `S` of atoms of mass `>=1-eps` and `w_j(A)<=C p_j(A)`, then every atom `A subset S` obeys `p_j(A)>=f_j/C`. Hence `T_j(f_j/C)>=nu(S)>=1-eps`.
(1, <=) If `T_j(f_j/C)>=1-eps`, let `S={A:p_j(A)>=f_j/C}` and define `w_j(A)=C p_j(A)` for `A in S`, `w_j(A)=0` otherwise. Then `0<=w_j<=C p_j` and `w_j(A)=C p_j(A)>=f_j` on `S`, so `nu{w_j>=f_j}>=nu(S)=T_j(f_j/C)>=1-eps`.
(2) By (1), feasibility at constant `C` holds iff `f_j/C <= Q_j(1-eps)` (since `T_j` is nonincreasing and right-continuous: `T_j(t)>=1-eps` iff `t<=Q_j(1-eps)` for finite partitions). This is `C>=f_j/Q_j(1-eps)`. The construction in (1) with `C=C_*` attains it.
(3) Substitute `f_j` in (1) and choose `C=1/c_0`. `q.e.d.`

**Corollary 1.1 (Exact floor exponent and channel-margin threshold; `PROVED`).** Assume `0<Q_j(1-eps)<1` for all large `j` and `s_j->0`. Define
```
kappa_eff(eps) := limsup_{j->infty} log Q_j(1-eps) / log s_j          (in [0,infty]).
```
Then:
1. If `kappa_eff(eps)<1`, there exists `kappa in (kappa_eff(eps),1)` and `c>0` such that `Q_j(1-eps)>=c s_j^kappa` for all `j` (taking `K=0`), hence `FLOOR-kappa` holds and the deterministic channel bound `sigma(w,d_C;kappa,theta)` of prior-wave weighted-norm report/prior-wave channel/consumer report gives `sigma_worst=1+kappa<2` at `(w,d_C,theta)=(7,6,0)` after exact `d_C<=5` subtraction.
2. Conversely, if `FLOOR-kappa` holds for some `kappa<1` and any fixed log power `K`, then `kappa_eff(eps)<=kappa<1`.
3. If `kappa_eff(eps)>=1`, no `kappa<1` works (even with arbitrary fixed log gain `K`); in particular `kappa_eff(eps)=1` cannot be rescued by log factors because for any `kappa<1`, `s_j^{1-delta}` with `delta=(1-kappa)/2` is `<s_j^kappa` beyond any fixed log factor as `s_j->0`.

*Proof.* (1) If `kappa_eff<kappa`, then for all large `j`, `log Q_j/log s_j <= kappa`; multiplying by `log s_j<0` gives `log Q_j >= kappa log s_j`, i.e. `Q_j>=s_j^kappa`; finitely many initial levels are absorbed by lowering `c` (each `Q_j>0`). Then Theorem 1(3) applies with `K=0`. (2) If `Q_j>=c' s_j^kappa (log(1/s_j))^K`, taking logs and dividing by `log s_j<0` gives `log Q_j/log s_j <= kappa + (log c'+K log log(1/s_j))/log s_j -> kappa`; take `limsup`. (3) If `limsup kappa_j>=1`, then for every `kappa<1`, choosing `delta=(1-kappa)/2>0` there are infinitely many `j` with `kappa_j>1-delta`, i.e. `Q_j<s_j^{1-delta}`. Since `(1-delta)-kappa>0`, `s_j^{1-delta}/[s_j^kappa (log)^K] = s_j^{(1-kappa)/2}/(log)^K ->0`, so `Q_j < c' s_j^kappa (log)^K` eventually along that subsequence for every fixed `c',K`; Theorem 1(3) fails. `q.e.d.`

**Remark 1.2 (Scope).** Theorem 1 is an exact finite/countable atomic statement. It removes the auxiliary weight from `FLOOR-kappa` and turns the small-field floor into a statement purely about the atom-mass quantile. It is a *sufficient density/operator-representative surrogate* for Smith's actual `(I1)` (the joining-scale history-weighted local insertion norm of `sec06.tex:4763-4817`, `s06:rem:UVL`); it is not claimed equivalent to the actual continuous/fine-link analytic assertion. All checks in `checks.py` §A (22,816 exhaustive quantile-vs-subset instances, 3,472 sharp-constant instances, irregular partitions, exact power comparisons) pass with rational arithmetic.

---

## 3. Theorem 2 - Upper-bound-only deterministic repair is not sufficient

Recall the printed large-field data: `p(g)=(log g^{-2})^{p_0}`, `p_0>1`, `P_k=A_0 p(g_k)`, `beta_0=1/7`, and by `(R4)(d)` / `(B6)` (`sec06.tex:346-352,584-612`), the conditional probability `q_k` of a given scale-`k` large-field cell obeys
```
q_k <= C exp[-2P_k/(1+beta_0)] = C exp[-c_* p(g_k)],       c_* := 2A_0/(1+beta_0) = 7A_0/4.
```
Exact arithmetic: `2/(1+1/7)=7/4` (`checks.py` B1). The printed `varpi(g)=exp(-c_varpi p(g))` has `c_varpi<c_*`, so `varpi/q >= C^{-1} exp(Delta p)` with `Delta=c_*-c_varpi>0`: it is not admissible (prior-wave weighted-floor report Theorem 2(2), unchanged).

**Necessity (`PROVED`, one line).** If `w(p)=exp(-c p)` is to satisfy `w(p)<=C_1 q(p)` for a cell whose mass is near the upper bound `q(p) ~ e^{-c_* p}`, then `e^{-c p} <= C_1 C e^{-c_* p}`, i.e. `e^{(c_*-c)p}<=C_1C` as `p->infty`, forcing `c>=c_*`. Thus `c_*` is the minimal exponent *not excluded* by the printed upper bound.

**Theorem 2 (`COUNTEREXAMPLE`, exact finite exponential models; erratum E-QFL-1).** The printed upper bound alone does **not** imply the existence of a positive deterministic admissible weight `w(p)`, nor does it make `w=exp(-c_* p)` admissible.
1. Fix any finite `c>=0`. On the rational exponential grid (base `2`, `c_*=7`, `p=n`, `n in N`), the family
   ```
   q(n) = 2^{-7n-n^2} <= 2^{-7n} =: ub(n)
   ```
   satisfies the printed upper bound for every `n>=1`, yet for every fixed `c` (checked `c=7,8,10,12`), `w_c(n)/q(n)=2^{n^2-(c-7)n}->infty`; hence `w_c(n)<=C_1 q(n)` fails for all sufficiently large `n` and every fixed `C_1`. The family `q_m(n)=2^{-7n}/n^m` (`m=1,2,3`) and `q(n)=e^{-c_*p}p^{-m}` likewise defeat `w=exp(-c_*p)` with ratios `n^m -> infty`.
2. More generally, if the admissible class of large-field cell masses is only required to satisfy `0<q(p)<=C e^{-c_*p}`, then for every deterministic `w(p)>0` and every `p` choose `q(p)<w(p)/C_1`; no positive deterministic weight is certified. The only weight certified by the upper bound is the state-dependent `q_k` itself (which satisfies `q_k<=C p` with `C=1` after normalization but carries the full unknown mass).
3. **Two-sided restoration (`PROVED`).** If a matching lower bound `c_1 exp(-c_* p(g_k)) <= q_k <= c_2 exp(-c_* p(g_k))` is supplied, then `w=exp(-c_* p)` is admissible with constant `C=c_2/c_1`, since `w/q <= c_2/c_1`. Exact checks B6 verify `C=c_2/c_1` across sample rational constants.

*Proof.* Part 1 is exact rational arithmetic (`checks.py` B4-B5). Part 2 is immediate from the quantifier: `w<=C_1 q` with arbitrary `q<=C e^{-c_*p}` forces `w(p)->0` faster than every allowed decay; taking `q` arbitrarily small defeats any prescribed positive value. Part 3 is the displayed inequality. `q.e.d.`

**Erratum E-QFL-1 (scope correction to prior-wave weighted-floor report Theorem 2(1,3)).** prior-wave weighted-floor report's statement that `c_*=7A_0/4` is the "least deterministic exponent compatible with the printed bound" is correct only as a *necessary threshold* (or as an upper envelope for admissible deterministic weights: any admissible deterministic exponential must satisfy `c_eff>=c_*`). It must not be read as proving that `w=exp(-c_* p)` is admissible; the printed upper bound alone establishes no positive deterministic admissible weight. The missing lemma is a lower bound on the large-field cell mass, named **`LB-large-field`**: `q_k >= c_0 exp(-c_*' p(g_k))` with `c_*'<=c_*` (or directly a quantile lower bound at the relevant scale), or a proof that long-lived large-field histories are `eps`-negligible in the quantile sense.

---

## 4. Theorem 3 - Gaussian chart-step cell mass and audit of prior-wave weighted-floor report Theorem 3(2)

### 4.1 Exact tail bound and the determinant scaling

Model one small-field chart step: `xi = g B in R^D`, `B~N(0,Gamma)`, `Gamma` symmetric positive definite with `lambda_min I <= Gamma <= lambda_max I`, `0<lambda_min<=lambda_max<infty`. (This is the covariance structure of Bałaban's cutoff Gaussian `g_k^2 Gamma_k(V_{k+1})` in `(R4)(a)`; `D` is the chart dimension per block.)

**Lemma 3.1 (`PROVED`, exact Gaussian model).** For every `s>0`,
```
P(|B| > s) <= 2D exp(-s^2/(2 D lambda_max)).
```
Hence for every `r>0`,
```
P(|xi| <= r) >= 1 - 2D exp(-r^2/(2 D lambda_max g^2)).
```
*Proof.* `Var(B_i)=Gamma_{ii}<=lambda_max`; `P(|B_i|>t)<=2 exp(-t^2/(2 lambda_max))` for a centered Gaussian coordinate. Since `|B|^2 <= D max_i B_i^2`, `{|B|>s} subset union_i {|B_i|>s/sqrt(D)}`, and a union bound gives the claim. `q.e.d.`

**Determinant direction.** For `xi=gB`, the covariance matrix is `g^2 Gamma`, so
```
det(g^2 Gamma)^{1/2} = g^D (det Gamma)^{1/2}       (fluctuation volume scale),
p_xi(0) = (2 pi)^{-D/2} g^{-D} (det Gamma)^{-1/2}   (density at center, scales as g^{-D}).
```
A *density* lower bound at a typical point scales as `g^{-D}` and is **large** as `g->0`; multiplying per-step determinant factors `g_k^D` is multiplying by fluctuation *volumes*, not probability masses. The probability mass of a cell `C` is `int_C p_xi(xi) d xi`; it is not bounded below by a pointwise density factor alone without a matching lower bound on `vol(C)`.

**Explicit counterexample to the determinant-mass inference (`COUNTEREXAMPLE`, exact Gaussian model).** Take `D=1, Gamma=1, g=1/10, r=1`. By Lemma 3.1,
```
P(|xi|<=1) >= 1 - 2 exp(-1/(2 g^2)) = 1 - 2e^{-50} > 999999/1000000,
```
whereas `g^D=1/10` and `g^{2D}=1/100`. With the two-cell partition `{[-1,1], R\[-1,1]}` (or any chart partition whose central cell contains `[-1,1]`), the central atom has mass `>0.999999 >> g^D,g^{2D}`. With `D=1,g=1/2,r=2`: mass `>=1-2e^{-8}=0.999329... >99/100` while `g^D=1/2`; with `D=1,g=1/10,r=1`: mass `>1-10^{-6}` while `g=1/10` (`checks.py` C1,C1b,C2,C2b). The claim that per-step determinant factors `g_k^D` yield an upper bound `g_k^D` on atom mass is therefore false; cells of width `~g^2` have mass `~g^D` (density `g^{-D}` times volume `g^{2D}`; check C9), but fixed chart cells of radius `r` have mass `~1`.

### 4.2 One-block nested chart atom: an explicit `kappa_eff=0` floor

Let levels be indexed so that at step `k` (with `q=N-k in {1,...,N}`) the running coupling obeys Smith's `(s06:eq:band)` lower bound
```
u_k := g_k^{-2} >= C_0 + a_- q          (C_0>0, a_->0).
```
Suppose at each step the centered Gaussian chart fluctuation has a chart cell containing the ball of radius `r>0` around the conditional background (hypothesis `(CC)` below), and its conditional law is the centered Gaussian of Lemma 3.1 (or a perturbation with the same ball lower bound). Then the nested history atom along the sequence of conditional backgrounds has mass at least
```
prod_{q=1}^N (1 - t_q) >= 1 - sum_{q=1}^N t_q >= 1 - 2D sum_{q=1}^{infty} exp(-r^2 (C_0+a_- q)/(2 D lambda_max)),
```
using `prod(1-t_q)>=1-sum t_q` for `t_q in [0,1]`. The exponent is geometric in `q` with ratio `exp(-r^2 a_-/(2D lambda_max))`.

**Corollary 3.2 (`PROVED`, exact Gaussian model; explicit constant).** Take `D=1, lambda_max=1, C_0=1/2, a_-=1, r=3`. Then `t_q <= 2 exp(-9(q+1/2)/2)`, and with exact rational exponential bounds
```
2D sum_{q>=1} exp(-r^2(C_0+a_- q)/(2D lambda_max)) <= 0.002345 < 1/50.
```
Hence there is a nested chart atom of mass `>=49/50` at every depth `N`, uniformly in `N`: the quantile satisfies `Q_j(1-1/50)>=49/50`, so `kappa_eff(1/50)=0`. Exact rational check C4-C5 (`exp(x)` bounded below by Taylor partial sums and above by a geometric Taylor tail uniformly).

### 4.3 Multi-block caveat and the exact concentration threshold

At scale `k` with lattice block size `s_k=aL^k=L^{-q}` in a unit 4-volume there are `M_q=s_k^{-4}=L^{4q}` blocks. Requiring every block's chart fluctuation in a ball of radius `r` uses a union bound
```
P(some block outside r) <= M_q * 2D exp(-r^2 (C_0+a_- q)/(2 D lambda_max))
  = 2D exp( [4 log L - r^2 a_-/(2D lambda_max)] q + O(1) ).
```
Thus a fixed chart-ball concentration holds uniformly in `q` iff
```
r^2 a_- > 8 D lambda_max log L.                                  (CC-threshold)
```
Exact sample checks: with `D=1, lambda_max=1, a_-=1, L=2`, `r=6` gives coefficient `18 > 4 log 2` (certified by `exp(18)>2^4`, check C6), while `r=1` gives `0.5 < 4 log 2` (certified by `exp(0.5)<2^4`, check C7). If the threshold holds, the small-field branch has a uniform `kappa_eff=0` floor (one nested atom of mass `>=c(r)>0`); if it fails, the fixed-radius chart ball has vanishing probability of containing all `M_q` blocks, so the deterministic "one cell per step" argument does not apply and the multi-block/entropy counting (or larger chart radii/iterated history resolution) is needed. In neither regime does the determinant factor `g_k^D` produce the claimed mass loss `exp(-D sum log u_k)` with `kappa_eff=infty`: the naive argument is a density/volume inversion, and the actual multi-block threshold is an entropy condition `(CC-threshold)` independent of determinant direction.

**Erratum E-GD-2 (retraction of prior-wave weighted-floor report Theorem 3(2)).** prior-wave weighted-floor report Theorem 3(2) states that per-step Gaussian determinant factors give a mass lower bound `>=exp[-D sum_k log u_k]` and "the product construction gives `kappa_eff=infinity` for every finite `kappa`." That inference is not valid as an atom-mass argument: (i) `det(g^2 Gamma)^{1/2}=g^D` is the fluctuation volume, and the density at a typical point is `g^{-D}`; (ii) with chart cells containing balls of fixed radius `r`, the conditional mass per step is `1-O(e^{-r^2 u/(2D lambda_max)})`, not `g^D`, and the product over steps yields `kappa_eff=0` (Corollary 3.2); (iii) with `M_q=L^{4q}` blocks, concentration is governed by `(CC-threshold)`; when it fails the obstruction is an entropy/block-count threshold, not a determinant inversion. Theorem 3(1) (large-field history accumulation `sum p(g_k)>= (N/2)[log(1+a_-N/2)]^{p_0}`) is unaffected; only the small-field branch's alleged Gaussian-determinant `kappa=infty` obstruction is withdrawn.

---

## 5. Proposition 4 - Exact single-plaquette SU(2) Wilson audit

Consider one Wilson plaquette with `x=1/2 Tr U_p`, Haar link measure, `S=beta(1-x)`, `beta>0`. The partition function is
```
Z(beta) = int e^{-beta(1-x)} dU = e^{-beta} E[e^{beta x}].
```
Using the SU(2) character expansion `E[e^{t Tr U}]=2I_1(2t)/(2t)` with `t=beta/2`, or equivalently `E[x^{2m}]=Catalan_m/4^m` and the moment series, gives
```
E[e^{beta x}] = 2 I_1(beta)/beta
              = sum_{m>=0} beta^{2m}/(2^{2m} m!(m+1)!),
Z(beta) = e^{-beta} 2 I_1(beta)/beta.
```
Exact coefficient identity `(1/2)^{2m+1}*2/(m!(m+1)!) = Catalan_m/(4^m (2m)!)` is checked for `m=0..7` (D1). The worst-case conditional density w.r.t. product Haar is at `x=-1` (`U_p=-I`, action `2 beta`):
```
rho_min(beta) = e^{-2 beta}/Z(beta) = e^{-beta} beta/(2 I_1(beta)).
```
**Proposition 4 (`PROVED`, finite volume).** For every `beta>0`, `e^{-beta}<Z(beta)<1` (since `1-x>=0` and nonconstant, and `e^{beta x}` is strictly convex with `E[x]=0`), hence
```
e^{-2 beta} < rho_min(beta) < e^{-beta}.
```
At `U_p=+I`, `rho=1/Z>1`. Thus the bounded-action action-range bound `e^{-2beta N_P}` (`N_P=1` here) is strict and loose by the factor `Z^{-1} in (1,e^{beta})`; it can never be saturated for `beta>0`. Exact rational Bessel/Taylor bounds (`checks.py` D2-D4) certify:
```
beta=1/10: Z in [0.905968936175,0.905968936177], rho_min in [0.903707313115,0.903707313117],
           e^{-2beta}=0.818730753... < rho_min < e^{-beta}=0.904837418...;
beta=1:    Z in [0.415820830698,0.415820830700], rho_min in [0.325465376539,0.325465376541],
           e^{-2beta}=0.135335283... < rho_min < e^{-beta}=0.367879441....
```
The exact count `N_P=6n^2(n+1)^2<=24n^4`, `N_P(1)=24` (prior-wave finite-volume count report) is rechecked (D5). Bounded-action positivity still gives only `rho_B>=e^{-2beta N_P}`, hence `kappa=infty` for a *worst-case lower-bound guarantee*; Proposition 4 sharpens its constant/prefactor on one plaquette but does not turn that worst-case bound into a statement about the actual quantile `Q_j(1-eps)`. In particular, the finite-volume positivity bound is not a no-go on `(Q-floor)`.

---

## 6. Proposition 5 - Ledger status and precise remaining leaves

**Proposition 5 (`PROVED` logic; actual-Wilson scope locked).**
1. **What changed.** `FLOOR-kappa` is exactly equivalent (finite/countable atomic model) to the quantile condition `Q_j(1-eps)>=c' s_j^kappa (log)^K`, and the channel-margin chain survives iff `kappa_eff(eps)<1` (Theorem 1). The printed `(R4)(d)` upper bound gives only the necessary exponent threshold `c_*`; it does not prove any deterministic `w=exp(-c p)` admissible; matching lower bound `LB-large-field` is required (Theorem 2, E-QFL-1). The claimed Gaussian small-field `kappa=infty` obstruction from determinant factors is invalid and retracted; one-block centered chart Gaussian steps with fixed chart balls give `kappa_eff=0`, with explicit multi-block threshold `r^2 a_->8D lambda_max log L` (Theorem 3, E-GD-2). The single-plaquette worst-case density is exact (`rho_min=e^{-beta}beta/(2I_1(beta))`, `e^{-2beta}<rho_min<e^{-beta}`; Proposition 4).
2. **What remains `OPEN` for actual 4D SU(2) Wilson `(I1)`.**
   - **`(Q-floor)`:** for the actual joining-scale history/cell filtration, find a fixed `eps in (0,1)` (or arbitrary `eps`) with `kappa_eff(eps)=limsup_j log Q_j(1-eps)/log s_j < 1`, i.e. `Q_j(1-eps)>=c s_j^kappa (log(1/s_j))^K` for some `kappa<1`; equivalently an admissible operator-representative weight with `C_OR(w_j)<=C s_j^{-kappa}(log)^K` on the full joining-scale support.
   - **`(LF-mass)`:** prove `LB-large-field`: a matching lower bound `q_k>=c_0 exp(-c_*' p(g_k))` with `c_*'<=c_*` (or a quantile lower bound), or prove that long-lived large-field histories have total mass `<eps` at the relevant scales so they can be excluded from the quantile set `{p_j>=Q_j(1-eps)}`.
   - **`(GC)+(CC)`:** prove the analytic step chart confinement and chart-cell covering for actual Wilson along all scales: a conditional ball-mass lower bound for the interacting fluctuation law (Gaussian plus analytic perturbation `W(g,U,B)` and partition-function lower bound), and either one-block cell covering with radius satisfying `(CC-threshold)` or a rigorous multi-block/history entropy estimate when the threshold fails.
3. **What did not change.** Actual-Wilson `(I1)`, the weighted density/operator-representative floor, `(H-OPE-ext)` and exact `d_C<=5` coincident subtraction, `(I2)`, `E`/Hyp. 10.16, Ward/F3, scalar Wightman reconstruction, the seed `D_N<=2/137`, and the mass gap remain `OPEN`. No actual 4D SU(2) Wilson theorem or Clay claim is made.

---

## 7. Reproducibility

Run `python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib, deterministic, reads no files). Final line: **`TOTAL PASS=78 FAIL=0`**. Sections:
- **A:** exact quantile criterion vs brute-force subset feasibility over 22,816 exhaustive finite-composition instances (`M=2..7`, up to 5 atoms, multiple `f,C,eps`, zero mismatches); 3,472 exact sharp-constant `C_*=f/Q(1-eps)` instances; irregular Partition checks; floor power order and `kappa_eff<1` threshold.
- **B:** exact base-2 rational counterexample families for upper-bound-only deterministic replacement (`c=7,8,10,12`; `q=2^{-7n-n^2}<=ub`, `q=2^{-7n}/n^m`), necessity failure for `c<c_*`, two-sided restoration `C=c_2/c_1`; `c_*=7A_0/4`, `Delta=11/2>0`.
- **C:** exact rational Gaussian tail bound grid; explicit counterexamples `mass>99/100>g^D=1/2` and `mass>999999/1000000>g^D,g^{2D}`; one-block geometric step-sum bound `0.002345<1/50`; multi-block threshold regimes `r=6` vs `r=1`; exact binomial inequality `(1-t)^M>=1-Mt`; cell-volume scaling `g^D`.
- **D:** Catalan/Bessel coefficient identity `m=0..7`; rational Bessel and exponential brackets for `Z` and `rho_min` at `beta=1/10,1/2,1,2` proving `e^{-2beta}<rho_min<e^{-beta}` and `Z<1`; `N_P` bound and `N_P(1)=24`.

---

## 8. Exact labels, credits, open leaves

- **`PROVED` (abstract/finite):** Theorem 1 quantile criterion, sharp constant, floor exponent `kappa_eff` threshold; exact rational exponential/Bessel and combinatorial checks; algebraic identities.
- **`PROVED` (exact Gaussian-step model):** Lemma 3.1 tail bound; Corollary 3.2 one-block `kappa_eff=0` nested atom with explicit `49/50`; multi-block threshold arithmetic.
- **`COUNTEREXAMPLE` (exact finite exponential models):** Theorem 2 upper-bound-only deterministic replacement; explicit `q<=2^{-7n}` families defeating every fixed `w_c`.
- **`COUNTEREXAMPLE`/`ERRATUM` (Gaussian model):** E-GD-2 retracting the determinant-mass `kappa=infty` inference; E-QFL-1 scope correction to `c_*` sufficiency.
- **`PROVED` (finite volume, single plaquette):** Proposition 4 exact `Z,Rho_min` and strict inequalities; action-range bound strict looseness; prior-wave finite-volume count report count recheck.
- **`OPEN` (actual 4D SU(2) Wilson):** `(Q-floor)`, `(LF-mass)`, `(GC)+(CC)`, actual `(I1)`, density/operator-representative floor, OPE/coincident subtraction, `(I2)`, `E`, Ward/F3, reconstruction, mass gap, Clay problem.
- **Credits:** prior-wave weighted-norm report, prior-wave channel/consumer report, prior-wave weighted-floor report, prior-wave finite-volume count report (internal seed reports, read-only); Smith TeX `sec06.tex` locators (read-only, data only). No external unlicensed material copied or used as proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
