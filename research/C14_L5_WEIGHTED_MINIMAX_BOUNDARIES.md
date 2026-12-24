# Boundary cases and counterexamples for weighted conditional-expectation norms, minimax floor loss, and scale-adaptive floor profiles

## Integrator card

- **Ledger item moved:** C14-L5 (Weighted Lp/conditional expectation norms, minimax floor loss, and scale-adaptive variants). Status change: four literal boundary statements in the inherited C14-L5 chain are sharpened or refuted by exact finite/abstract counterexamples, and each is replaced by a proved repaired statement; the scale-adaptive criterion is confirmed robust for arbitrary signed profiles and sparse anomalies. Actual 4D SU(2) Wilson inputs remain `OPEN`.
- **Opening exploited:** the prior campaign's finite-space weighted `L^q -> L^p(w)` norm theorem, centered `L^p` conditional-expectation constants, general floor-loss criterion `kappa_* = limsup_{s downarrow 0} log g(s)/log(1/s) < 1`, corrected absolute-budget minimax theorem, and scale-adaptive floor criterion Theorem S.
- **Exact claims and labels:**
  1. Off-geometric-sequence `g` refutes the literal "iff" of the general floor-loss criterion (`COUNTEREXAMPLE`/`ERRATUM`); repaired exact sequence criterion `kappa_*^(L) = limsup_{m -> infinity} log g(L^{-m})/(m log L) < 1` (`PROVED`), equal to the original `kappa_*` for monotone/regularly varying `g`.
  2. Degenerate atom `nu(A)=1` (trivial conditioning sigma-algebra) refutes the printed centered `L^1` constant `w(A)/(2 nu(A))`: true value is `0` (`COUNTEREXAMPLE`/`ERRATUM`); repaired piecewise formula (`PROVED`); valid for all `a<1`; `p>1` and `p=infinity` already return `0`.
  3. Literal absolute-budget universal bound is false for every `C>1/2` and every `N>=1`, and at the sharp boundary `C=1/2` fails for every `N>=2` (`COUNTEREXAMPLE`, boundary sharpening of the corrected minimax note). Corrected minimax bound `U_N(1) <= V_C^N(1) <= 4C/(N+4C)` survives; at `C=1/2` an explicit rational two-point law gives `U_2(1) <= 1427/3822 = 3/8 - 25/15288 < 3/8 = V_{1/2}^2(1)` (`PROVED`).
  4. For non-`F_j`-measurable weights, finite integral norms use the atom average `bar w_A = (1/nu(A)) int_A w dnu`, while the pointwise norm uses the atom max `w_A^max = max_{omega in A} w(omega)`; explicit two-point witness separates them by factor `2` in `L^1` (`PROVED` extension + `COUNTEREXAMPLE` to naive substitution).
  5. Scale-adaptive Theorem S criterion is unchanged for arbitrary signed `kappa_j(N)` and N-dependent profiles; sparse infinite spikes `kappa(m)=1` at `m=k^2` fail every fixed `eta>0`; fixed `j=0` anomalies fail while fixed `j=N-1` anomalies are bounded; exact endpoint log growth certified for `L=2` (`PROVED` robustness / boundary counterexamples).
- **Scope:** all results are finite-space probability, exact algebra, or deterministic channel-model statements. No actual 4D SU(2) Wilson `(I1)`, `(I2)`, OPE subtraction, density/operator-representative floor, `E`, Ward/F3, Wightman reconstruction, or mass gap is proved or refuted; Clay remains `OPEN`.
- **Constants:** `L=2` sequence counterexample `g=1` on `{2^{-m}}`, `g(s)=s^{-2}` otherwise, `kappa_*=2`, `kappa_*^(2)=0`, `R_j(1/2)<=2^{-N/2}<=1`; centered trivial atom printed `1/2` vs true `0`; boundary minimax `C=1/2`, `V_{1/2}(1)=1/2`, `V_{1/2}^2(1)=3/8`, `U_2 <= 1427/3822 = 3/8 - 25/15288`; induction gap `4C/(A^2(A+1))` with `A=n+4C`; fixed anomaly sup `199/2`; exact checks `7942 PASS / 0 FAIL`.
- **Files:** `REPORT.md`; companion pure-stdlib deterministic exact checker `checks.py`; log `checks.log` (`TOTAL PASS 7942 FAIL 0`).
- **One-line public summary:** Exact boundary counterexamples and sharp repairs for weighted conditional-expectation constants, general floor-loss criteria, absolute-budget minimax bounds, and scale-adaptive floor profiles.

---

## 1. General floor-loss criterion: sequence versus continuum limsup

### 1.1 Inherited statement

For `a=L^{-N}`, `s_j=aL^j=L^{-m}` with `m=N-j in {1,...,N}`, `j=0,...,N-1`, weight inverse-floor `g(s)=1/w_min(s)>0`, log power `P>=0`, and producer factor `q_j>=1`, the per-step `(IB_eta)` ratio in the deterministic channel model is

```
R_j(eta) = q_j^{-1} a s_j^{-eta} g(s_j) (1 + log(1/s_j))^P.
```

The inherited general criterion defines `kappa_* := limsup_{s downarrow 0} log g(s) / log(1/s)` and asserts: there exist `eta>0` and `C<infinity` with `sup_{N>=1, 0<=j<N} R_j(eta) <= C` if and only if `kappa_* < 1`.

### 1.2 Counterexample to the literal iff (`COUNTEREXAMPLE`/`ERRATUM`)

Fix `L=2`, `P=0`, `q_j=1`, and define for `s in (0,1]`

```
g(s) = 1      if s = 2^{-m} for some integer m >= 0,
g(s) = s^{-2} otherwise.
```

Then:

1. **Continuum `kappa_* = 2 >= 1`.** For `s_m = 3 * 2^{-(m+2)}` (not a power of 2), `g(s_m) = s_m^{-2}`, so `log g(s_m) / log(1/s_m) = 2` exactly, and `s_m downarrow 0`. On the sequence `2^{-m}`, the ratio is `0`. Hence `limsup_{s downarrow 0} log g(s)/log(1/s) = 2`.
2. **Every sampled scale has `g(s_j)=1`.** For all `N>=1` and `j=0,...,N-1`, `s_j = 2^{j-N} = 2^{-m}` with `m=N-j in {1,...,N}`. Thus, with the explicit choice `eta=1/2` and `C=1`,

```
R_j(1/2) = 2^{-N} (2^{-m})^{-1/2} = 2^{-N + m/2} <= 2^{-N/2} <= 1,
```

using `m<=N`. Therefore a finite uniform bound exists although `kappa_* = 2`.

The failure is structural: the scales `s_j` range only over the geometric sequence `{L^{-m}: m>=1}` (as `N` varies), not over all real `s` near `0`. For a general measurable `g`, values on the complement of that sequence are never sampled by `R_j`.

### 1.3 Repaired exact theorem (`PROVED`)

Define the sequence limsup

```
kappa_*^(L) := limsup_{m -> infinity} log g(L^{-m}) / (m log L)  in [-infinity, infinity].
```

Assume `q_j >= 1` with `q_0` bounded (in Smith's convention `q_0=1`; a fixed constant `q_0` also works since `log q_0/(N log L) -> 0`). Then:

```
(exists eta>0, C<infinity with sup_{N,j} R_j(eta) <= C)   <=>   kappa_*^(L) < 1.
```

**Proof (necessity).** Suppose the uniform bound holds. Use the term `j=0` (`m=N`, `s_0=L^{-N}=a`):

```
q_0^{-1} L^{-N(1-eta)} g(L^{-N}) (1 + N log L)^P <= C.
```

Taking logs and dividing by `N log L` gives

```
log g(L^{-N})/(N log L) <= 1 - eta - P log(1+N log L)/(N log L) + (log q_0 + log C)/(N log L).
```

Letting `N -> infinity` yields `kappa_*^(L) <= 1 - eta < 1`.

**Proof (sufficiency).** If `kappa_*^(L) < 1`, choose `eta>0` and `epsilon>0` with `eta + kappa_*^(L) + epsilon < 1`, and put `delta := 1 - eta - kappa_*^(L) - epsilon > 0`. For all `m >= m_0`, `g(L^{-m}) <= L^{m(kappa_*^(L)+epsilon)}`. For `m >= m_0` and `j=N-m`,

```
R_j(eta) <= q_j^{-1} L^{-N + m eta + m(kappa_*^(L)+epsilon)} (1+m log L)^P
         = q_j^{-1} L^{-j - m delta} (1+m log L)^P
         <= sup_{m>=1} L^{-m delta} (1+m log L)^P < infinity.
```

The finitely many `m < m_0` contribute a bounded factor since `a s_j^{-eta} = L^{-N} L^{m eta} -> 0` as `N -> infinity` with `m` fixed, and `g(L^{-m})` is finite at each fixed `m`. Hence `sup_{N,j} R_j(eta) < infinity`. QED.

**Robustness (`PROVED`).** If `g` is monotone on a neighborhood of `0`, then for `s in [L^{-(m+1)}, L^{-m}]` the monotone bounds on `g(s)` squeeze `log g(s)/log(1/s)` between the sequence ratios at `L^{-(m+1)}` and `L^{-m}` up to multiplicative factors `(m+1)/m -> 1`; hence `kappa_*^(L) = kappa_*`. Thus the inherited criterion is correct for monotone/regularly varying floor profiles and fails only for non-monotone measurable `g` that varies off the sampled geometric sequence. All profiles with a power, logarithmic, or stretched-exponential form in `s` are covered by the repaired criterion.

**Boundary `q_0`.** If the assumption `q_0` bounded is dropped and an arbitrary `q_j>=1` depending on `N` is permitted, even `kappa_*^(L) >= 1` can be compensated. Exact witness: `L=2`, `kappa=2`, `eta=1/2`, `q_j = 2^{N(5/2)}` gives `R_j = 2^{-N + (5/2)m - (5/2)N} <= 2^{-N} <= 1` because `m<=N`. Smith's producer has `q_0=1`, so this boundary does not arise on the actual chain.

**Checks.** `checks.py` Section D: sequence values `R_j(1/2)<=1` exact for `N<=15`, all `m<=N`; off-sequence rational samples `s_m=3*2^{-(m+2)}` have `g(s_m)=(1/s_m)^2`, so the log ratio is exactly `2`; P=1 repaired bound with `log 2 < 1` exact via `sup_m 2^{-2N+m}(1+m)^2 <= 1` for `8<=N<60`; `q_0` boundary exponent inequality exact for `N<12`. Label `COUNTEREXAMPLE`/`ERRATUM` for the literal theorem and `PROVED` for the repaired theorem. Actual Wilson floor remains `OPEN`.

---

## 2. Centered `L^1` conditional-expectation constant at a degenerate atom

### 2.1 Inherited statement

On a finite probability space with conditioning sigma-algebra `F_j` having atoms `A` of mass `nu(A)>0`, `F_j`-measurable positive weight `w`, and centered pointwise weighted constant

```
C_p^0(w) := sup_{h centered (nu(h)=0), ||h||_p>0} max_omega w(omega)|E_nu[h | F_j](omega)| / ||h||_p,
```

the inherited formula is

```
C_p^0(w) = max_A w(A) M_p(nu(A)) / nu(A),
M_1(a) = 1/2,
M_p(a) = [a^{1-p} + (1-a)^{1-p}]^{-1/p}   (1<p<infinity),
M_infinity(a) = min(a, 1-a).
```

### 2.2 Counterexample at `nu(A)=1` (`COUNTEREXAMPLE`/`ERRATUM`)

Take the one-point probability space `Omega={omega}`, `nu({omega})=1`, trivial `F_j={emptyset,Omega}`, `w(omega)=1`, and `p=1`. A centered `F_l`-measurable `h` satisfies `nu(h)=h(omega)=0`, so `h=0` is the only centered function; hence `C_1^0(w)=0`. The printed formula gives

```
w(A) M_1(nu(A)) / nu(A) = 1 * (1/2) / 1 = 1/2 != 0.
```

The proof's attaining function `h=M/nu(A)` on `A` and `h=-M/(1-nu(A))` on `A^c` divides by `0` when `nu(A)=1`; the actual constraint forces `M=0`. For `1<p<infinity`, `M_p(1)=0` by continuous extension `((1-a)^{1-p}=+infinity)`, and `M_infinity(1)=min(1,0)=0`; hence the printed formula already gives the correct `0` for `p>1` and `p=infinity`. The exception is exactly `(p=1, nu(A)=1)`.

### 2.3 Repaired formula (`PROVED`)

```
C_1^0(w) = max_{A: nu(A)<1} w(A)/(2 nu(A)),   with value 0 if F_j is trivial (only atom has mass 1);
C_p^0(w) = max_A w(A) M_p(nu(A))/nu(A)         for 1<p<=infinity, with M_p(1)=0 (p>1), M_infinity(1)=0.
```

**Proof for `p=1` and `a=nu(A)<1`.** For centered `h`, on atom `A` let `m_A=int_A h dnu`; total mean zero gives `|m_A| = |int_{A^c} h dnu| <= int_{A^c}|h| dnu`, so `||h||_1 >= |m_A| + |m_A| = 2|m_A|`. Hence `|E[h|F_j]|` on `A` equals `|m_A|/a`, and `w(A)|E|/||h||_1 <= w(A)|m_A|/a / (2|m_A|) = w(A)/(2a)`. Equality is attained by `h=+1/(2a)` on `A` and `h=-1/(2(1-a))` on `A^c`: `||h||_1=1`, mean zero, and `E[h|F_j]` on `A` is `1/(2a)`. On a trivial `F_j`, centered `h` is zero, so the constant is `0`. QED.

**Multi-atom checks.** For every `a in {1/100,1/10,1/3,1/2,2/3,9/10,99/100}` the two-valued `L^1` witness has exact norm `1`, mean `0`, and ratio `w/(2a)`; `L^2` exact witness has squared ratio `w^2(1-a)/a`; brute-force centered rational vectors on two atoms satisfy the squared `L^2` bound with equality in the extremal direction. `checks.py` Section B: 59 PASS.

**Scope.** The floor corollary for centered `L^1` on a nontrivial finite partition (all atoms `<1`) is unaffected; only the trivial one-atom partition degenerates. Label `COUNTEREXAMPLE`/`ERRATUM` plus `PROVED` repaired formula.

---

## 3. Absolute-budget minimax: every-`C` boundary sharpening

### 3.1 Setup and corrected minimax theorem

For the literal absolute-budget game `0<=w_{k+1}<=w_k<=1`, `w_{k+1} X_k <= C` pointwise with `X_k=|h_k|/M_k`, `E[X_k|F_k]=1`, the one-step value is

```
V_C(w) := inf_{E X <= 1} E[min(w, C/X)] = w rho(C/w) = { C, w>=2C; w - w^2/(4C), w<=2C }.
```

The corrected finite-horizon minimax value `U_N(w)` satisfies `U_0(w)=w`, `U_{n+1}(w)=inf_{E X=1} E[U_n(min(w,C/X))]`, `U_1=V_C`, and `U_N(1)<=V_C^N(1)<=4C/(N+4C)` (`C>=1/2`). The previous correction exhibited failure of the literal "for any strategy" wording at `C=1` with `X_k==1`, `w_k==1`; the following boundary sharpening covers the full range and the endpoint.

### 3.2 Literal universal bound fails for all `C>=1/2` (`COUNTEREXAMPLE`, sharp boundary)

Fix any `C >= 1/2`. Take the admissible deterministic law `X_k == 1` (so `E[X_k|F_k]=1`) and causal strategy

```
w_0 = 1,     w_k = s := min(1,C) for k >= 1.
```

Then `0 <= w_k <= w_{k-1}`, `w_k X_k = s <= C` pointwise, and `E[w_N]=s`. On the other hand `V_C(1) = 1 - 1/(4C)` (since `1<=2C`), and `V_C(w)<=w` implies `V_C^N(1)<=V_C(1)`. For `C>1/2`:

- if `C>=1`, `s=1 > 1 - 1/(4C) = V_C(1)`;
- if `1/2<C<1`, `s=C` and `C - (1 - 1/(4C)) = (2C-1)^2/(4C) > 0`.

Hence `E[w_N]=s > V_C^N(1)` for every `N>=1` and every `C>1/2`. At the sharp boundary `C=1/2`: `s=1/2=V_C(1)` for `N=1` (equality), but `V_{1/2}^2(1)=V_{1/2}(1/2)=1/2-1/8=3/8<1/2`, and `V_{1/2}^N(1)` is decreasing, so the literal bound fails for every `N>=2`. Thus equality at `N=1,C=1/2` is the unique boundary case where the strategy does not already refute the universal wording. On the corrected minimax statement `sup_{strategy} E[w_N] <= V_C^N` is false; the valid statement is `inf_{adversary} sup_{strategy}` (`U_N`) and the quantifier direction matters at every `C>=1/2`.

### 3.3 Corrected bound survives; strictness at the endpoint (`PROVED`)

The corrected proof survives all boundary checks:

1. `V_C(4C/(n+4C)) = 4C/(n+4C) - 4C/(n+4C)^2` whenever `4C/(n+4C)<=2C`, i.e. `n+4C>=2`; for `C>=1/2,n>=1` this holds. Exact identity with `A=n+4C`:

```
4C/(n+1+4C) - V_C(4C/(n+4C)) = 4C/(A^2(A+1)) > 0.
```

Hence `V_C^N(1) <= 4C/(N+4C)` for all `C>=1/2, N>=1` (exact Fraction checks for `C in {1/2,3/4,1,3/2,2,5,10}`, `N<=12`, and induction up to `n=100`).

2. Strictness at `C=1/2`: the rational two-point law

```
P(X=2/5)=1/13,   P(X=21/20)=12/13,   E[X]=1,
```

gives `Y=min(1,(1/2)/X)` equal to `1` on the first atom and `10/21` on the second, hence

```
E[V_{1/2}(Y)] = (1/13)(1/2) + (12/13)(160/441) = 1427/3822 = 3/8 - 25/15288 < 3/8 = V_{1/2}^2(1).
```

Therefore `U_2(1) <= 1427/3822 < V_{1/2}^2(1)`, so the corrected upper bound `U_N<=V_C^N` is strict already at `N=2` on the boundary `C=1/2` as well as at `C=1`.

`checks.py` Section C: 886 PASS (strategy failure all `C,N`, exact bound and induction gap, explicit endpoint law). Label `COUNTEREXAMPLE` for the literal universal wording at all `C>=1/2`, `PROVED` for the boundary-robust corrected minimax inequality and endpoint strictness.

---

## 4. Non-`F_j`-measurable weights: atom average versus atom maximum

The finite norm theorem for `1<=p<infinity`, `1<=q<=infinity` was stated for `F_j`-measurable weights `w_A` and numerator `(int_Omega w |E[h|F_j]|^p dnu)^{1/p}`, giving

```
C_{p,q}(w) = (sum_A p_A w_A^{q/(q-p)})^{(q-p)/(pq)}   (1<=q<infinity, p<=q),
C_{p,q}(w) = max_A w_A^{1/p} p_A^{1/p-1/q}          (1<=q<p<=infinity),
C_{p,infinity}(w) = (sum_A p_A w_A)^{1/p}           (p<infinity),
C_{infinity,q}(w) = max_A w_A p_A^{-1/q}            (q<infinity),
C_{infinity,infinity}(w) = max_A w_A.
```

### 4.1 Extension (`PROVED`)

If `w>=0` is merely `F_l`-measurable (`F_j subset F_l`), then `E[h|F_j]` is constant on each `F_j`-atom `A`, so for every `1<=p<infinity`

```
int_A w |E[h|F_j]|^p dnu = nu(A) bar w_A |E_A|^p,    bar w_A := (1/nu(A)) int_A w dnu.
```

The reduction of the norm theorem depends on the atom only through this integral, so the formulas above hold verbatim with `w_A` replaced by the atom average `bar w_A`. In contrast, for the pointwise `p=infinity` numerator `max_omega w(omega)|E[h|F_j](omega)|`, the value on atom `A` is `w_A^max |E_A|` with `w_A^max := max_{omega in A} w(omega)`; the formulas hold with `w_A = w_A^max`.

### 4.2 Separation witness (`COUNTEREXAMPLE` to naive substitution)

Let `Omega={0,1}`, `nu(0)=nu(1)=1/2`, `F_j={emptyset,Omega}` trivial, `F_l=2^Omega`, `w(0)=1, w(1)=0`. Then `bar w_{Omega}=1/2` while `w_{Omega}^max=1`.

- For `p=1,q=infinity`, `C_{1,infinity}=sum p_A bar w_A = 1/2`; brute-force rational `h` over the grid `{-2,-1,0,1,2}^2` attains `1/2` at `h==1`; using `w^max` would predict `1`.
- For `p=2,q=infinity`, `C_{2,infinity}^2 = sum p_A bar w_A = 1/2`; attained at `h==1`; using `w^max` would predict `1`.
- For the pointwise `p=infinity,q=infinity`, `C_{infinity,infinity}=w^max=1`, attained at `h==1`; using `bar w` would predict `1/2`.

More generally, putting `w=1` on a sub-event of an `F_j`-atom of relative measure `theta` and `0` elsewhere gives `w^max=1`, `bar w=theta`, so the integral and pointwise norms can differ by `theta^{-1/p}` (unbounded as `theta downarrow 0`). Thus an operator-representative `L^p` integral bound must be converted using the atom average, while a WPD/pointwise floor uses the atom maximum; neither can be blindly substituted for the other.

`checks.py` Sections A and A2: 6243 PASS (finite `L^q->L^p(w)` formulas across 624 rational vectors on masses `(1/3,2/3)` with weights `(1/2,1)`, exact powers) and 99 PASS (separation witness). Label `PROVED` extension; `COUNTEREXAMPLE` to naive atom-max/atom-average substitution.

---

## 5. Scale-adaptive floor criterion: boundary robustness and counterexamples

### 5.1 Inherited criterion

With scale-adaptive floor `w_j >= c s_j^{kappa_j(N)} (1+log(1/s_j))^{K_j(N)}`, channel log power `P_j(N)>=0`, `s_j=L^{-m}`, `m=N-j`, `a=L^{-N}`, and per-step ratio

```
R_j(eta) = (C'/q_j) L^{E_{N,j}(eta)},
E_{N,j}(eta) = m(kappa_j(N)+eta-1) + (P_j(N)-K_j(N)) log_L(1+m log L) - j,
```

the deterministic model (`q_j==1`) has uniform boundedness iff `sup_{N,j} E_{N,j}(eta) < infinity`; `q_j>=1` gives sufficiency. For profiles depending only on the physical scale `m`, the criterion reduces to

```
sup_{m>=1} [ m(kappa(m)+eta-1) + (P(m)-K(m)) log_L(1+m log L) ] < infinity.   (S')
```

### 5.2 Robustness and boundary counterexamples (`PROVED` / `COUNTEREXAMPLE`)

1. **Exact power identity.** `a s_j^{-(kappa+eta)} = L^{m(kappa+eta-1)-j}` holds exactly for rational half-integer profiles on `L=4`, `m=2,4,6,8`, `j=0,...,4` (exact `Fraction` check in `checks.py` Section E). The criterion holds for arbitrary signed `kappa_j(N) in R`, not only `[0,infinity)`: negative `kappa` only lowers `E_{N,j}`.
2. **Pointwise `kappa(m)<1` is insufficient.** `kappa(m)=1-1/m` gives `m(kappa+eta-1)=m eta -1 -> infinity` for every fixed `eta>0`; exact witnesses for `eta in {1/100,1/10,1/2,1}`.
3. **Sparse infinite spikes still fail.** `kappa(m)=1` at `m=k^2` and `0` otherwise gives `E=m eta=k^2 eta -> infinity` at the spikes for every fixed `eta>0`; exact witnesses at `k=10,100,1000` for three rational `eta`. The positive linear margin must hold cofinally, not merely outside a finite set.
4. **Finite anomalies are harmless (constant shift).** `kappa(1)=100`, `kappa(m)=0` for `m>=2`, `eta=1/2` gives exact `sup E=199/2` at `m=1`. The inherited `199/2` arithmetic is confirmed.
5. **Position index matters when profiles are not functions of `m` only.** An anomaly `kappa=1` at `j=N-1` (physical scale `m=1`) gives `E=1*(1+eta-1)-(N-1)=eta-(N-1)`, bounded above by `eta` for all `N`. The same exponent at `j=0` (physical scale `m=N`) gives `E=N eta`, unbounded. Thus the reduction `(S')` genuinely requires physical-scale dependence; N-dependent profiles must be tested by the full `(S)` criterion.
6. **Endpoint log growth.** At `eta=1-kappa` with `P-K=1`, `E=log_L(1+m log L)` grows unbounded; for `L=2`, the rational enclosure `ln 2 in (2/3,1)` (certified by the positive atanh series for `ln 2` with rational tail bound) gives `1+m log 2 > 1+2m/3 -> infinity`. With `P-K=0` the endpoint is bounded, and with `P-K<0` it decays. This confirms the inherited endpoint distinction (`P<=K` closed, `P>K` open) at the boundary.

`checks.py` Section E: 392 PASS. Label `PROVED` robustness; `COUNTEREXAMPLE` in the deterministic channel model for sparse spikes and j-position profiles. Actual Wilson floor remains `OPEN`.

---

## 6. Reproducibility, files, and exact status

- Companion `checks.py` is pure Python 3 standard library (`fractions`, `itertools`), deterministic, no file reads, no randomness. Run from repository root:

```
python3 checks.py > checks.log 2>&1
```

- `checks.log` records `TOTAL PASS 7942 FAIL 0`; sections: A `6243` weighted finite norm checks over 624 rational vectors; A2 `99` average-vs-max separation checks; B `59` centered `L^p` checks including the trivial-atom `p=1` counterexample and exact two-valued attainments; C `886` absolute-budget minimax boundary checks including exact `1427/3822<3/8`; D `263` floor-loss sequence checks including the off-sequence `g` witness and `q_0` boundary; E `392` scale-adaptive exact power identities and profile boundaries.
- **Dependency and credit note:** inputs are the inherited finite-space weighted conditional-expectation theorem, centered `L^p` constants, floor-loss criterion, absolute-budget minimax correction, and scale-adaptive Theorem S from the campaign archive (read-only). No external material is used as proof input; no unlicensed material copied.
- **Exact labels:** `COUNTEREXAMPLE`/`ERRATUM`: off-sequence floor-loss iff, centered `L^1` at `nu(A)=1`, literal absolute-budget universal bound at all `C>=1/2`, naive atom max/average substitution, sparse-spike/`j`-position boundary profiles. `PROVED`: repaired sequence criterion, repaired centered formula, corrected minimax upper bound plus boundary strictness, non-`F_j`-measurable norm extension, scale-adaptive criterion robustness and endpoint log growth. `OPEN`: actual 4D SU(2) Wilson `(I1)`, extended weighted density/operator-representative floor, `R_nu`-frame OPE with exact coincident `d_C<=5` subtraction, `(I2)`, `E`/Hypothesis 10.16, Ward/F3, scalar/frame Wightman reconstruction, mass gap, Clay problem. No actual-Wilson theorem is proved or refuted here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
