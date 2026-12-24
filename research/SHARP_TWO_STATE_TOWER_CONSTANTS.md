# Sharp two-state coexistence tower constants for all exponents p in [0,4], rigorous unimodality, and a precision erratum

## Integrator card

- **Exact claims / labels.** `PROVED` (all p in [0,4]): in the abstract two-state positive-partition class of earlier report Thm 2, the sharp residual and defect tower constants are `R_p^* = sup_{y>0} N_0(y)/y^{p/4}` and `D_p^* = sup_{y>0} N_D(y)/y^{p/4}`, with `N_0(y)=y-log cosh y=log(2/(1+e^{-2y}))` and `N_D(y)=log cosh(16y)-16 log cosh y=15 log2-16 log(1+e^{-2y})+log(1+e^{-32y})`. The ratios `phi_0(y)=yN_0'(y)/N_0(y)` and `phi_D(y)=yN_D'(y)/N_D(y)` are **strictly decreasing** on `(0,infty)` (analytic proof, not a grid check); hence for `0<p<4` (`0<p<=4` for `D`) the maximizer is unique and solves `phi(y)=p/4`. `CERTIFIED` (exact rational interval arithmetic, pure stdlib): 30-decimal enclosures for `R_p^*,D_p^*` and 30-decimal root brackets for all `p=0,1,2,3,4`. `ERRATUM`: the 70-digit printed `C_D^*` value of earlier report is accurate only to ~30 decimals; its trailing digits come from a 45-step bisection root with error ~`5.9e-17`, which lowers `N(y)/y` by ~`1e-32` below the true maximum. `OPEN`: actual 4D SU(2) Wilson targets, unchanged.
- **Scope.** Abstract two-state positive-partition towers only: `Z_r(S)=exp((F_0+x_r)S^4) 2 cosh(x_r S^4)`, `x_r>0` strictly decreasing to `0`, `S>0`. Not a local 4D gauge measure and not an actual-Wilson theorem; no breakthrough claim is made.
- **Key constants (rounded display; certified enclosures in §4).** `R_0^*=log2=0.693147...`, `R_1^*=0.582961663581213...`, `R_2^*=0.569834192922906...`, `R_3^*=0.640794844008589...`, `R_4^*=1`. `D_0^*=15log2=10.397207708399179...`, `D_1^*=8.694034329872853...`, `D_2^*=8.381064040565749...`, `D_3^*=9.081851486845215...`, `D_4^*=C_D^* in [11.324910344148058720438888557257163717118146155, 11.324910344148058720438888557257163717118421836]`. Unique `D_4` maximizer `y_* in [0.300818152089899027902711584748, 0.300818152089899027902711584749]`.
- **Files.** `REPORT.md` (this file), `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log` (`SUMMARY: PASS=47 FAIL=0`), `CLAIM.md`.
- **One-line public summary.** Exact sharp constants, unique maximizers, and a certified high-precision correction for two-state coexistence towers at every exponent `p in [0,4]`.
- **Opening exploited -> result -> ledger change.** earlier report Thm 2 left the two-state constants only as two-sided bounds `Delta x_K^{-(1-p/4)} <= sup <= (log2)^{1-p/4} x_K^{-(1-p/4)}` for `p<4`, gave `C_D^*` by a numerical 1D bracket, and asserted uniqueness via a numerical bisection; exploiting this certified/computational opening turns all of them into exact sharp constants with proved unimodality, certified rational brackets, and exposes the trailing-digit erratum in the printed 70-digit `C_D^*`. Ledger item moved: **C15-L4** (positive canonical towers/endpoint coexistence/tower non-uniformity) with **C15-L3** (tower dichotomy sharp constants) as consumer.

---

## 1. Setting and exact reduction

Let `x_r>0` be strictly decreasing to `0`, `F_0 in R`, `S>0`, and
```
Z_r(S) = exp((F_0 + x_r) S^4) * 2 cosh(x_r S^4),   F_r = F_0 + x_r,
G_r(S) = log(1 + e^{-2 x_r S^4}) = g(x_r S^4),      g(t) := log(1+e^{-2t}),
rho_{N,K} = G_N - G_K,      D_r(S) = 16 log Z_r(S) - log Z_r(2S).
```
Then `Z_r>0`, `F_r` is the exact pressure, `G_r=o(S^4)`, and `D_N-D_K=T rho_{N,K}` with `(Tf)(S)=16f(S)-f(2S)`. Write `y := x_K S^4`, `c := x_N/x_K in (0,1)` (for `N>K`). Then
```
rho_{N,K}(S) = g(cy) - g(y) >= 0,
(D_N-D_K)(S) = delta(c,y) := 16[g(cy)-g(y)] - [g(16cy)-g(16y)].
```
Using `g(t)=log 2 - t + log cosh t` gives the two profile functions
```
N_0(y) := g(0)-g(y) = y - log cosh y = log 2 - log(1+e^{-2y}) = log(2/(1+e^{-2y})),
N_D(y) := delta(0,y) = 15 log 2 - 16 log(1+e^{-2y}) + log(1+e^{-32y})
          = log cosh(16y) - 16 log cosh y.
```
For fixed `y`, `g` is strictly decreasing, so `c |-> g(cy)-g(y)` is maximized as `c downarrow 0`, giving `N_0(y)`. For the defect, `g'(t)=-2/(e^{2t}+1)` is strictly increasing; hence
```
partial_c delta(c,y) = 16 y [g'(cy) - g'(16cy)] <= 0    (0<c<1),
```
so `c |-> delta(c,y)` is also maximized as `c downarrow 0`, giving `N_D(y)`.

**Sharp-constant reduction (`PROVED`).** For `p in [0,4]`, put `alpha=p/4`. For every two-state tower and every `K>=1`,
```
sup_{N>=K, S>0} |rho_{N,K}(S)| / (S^p x_K)        = R_p^* x_K^{-(1-p/4)},
sup_{N>=K, S>0} |D_N(S)-D_K(S)| / (S^p x_K)       = D_p^* x_K^{-(1-p/4)},
R_p^* := sup_{y>0} N_0(y)/y^{p/4},   D_p^* := sup_{y>0} N_D(y)/y^{p/4}.        (1.1)
```
*Proof.* Since `S^p = (y/x_K)^{p/4} = y^{p/4} x_K^{p/4}` and `p/4=alpha`, the ratio `rho_{N,K}/(S^p x_K)` equals `[g(cy)-g(y)] y^{-alpha} x_K^{-(1-alpha)}`. For fixed `S` (hence fixed `y`), `c=x_N/x_K downarrow 0` as `N->infty` because `x_N downarrow 0`; the supremum over `N>=K` is exactly `N_0(y) y^{-alpha} x_K^{-(1-alpha)}` (not attained at finite `N` unless `c=0`, but approached). The supremum over `S>0` is then `R_p^* x_K^{-(1-alpha)}`; the defect identity is identical with `delta` in place of `g(cy)-g(y)` and `N_D` in place of `N_0`. Boundary cases: `p=0` has `sup_{y>0} N_0(y)=log2` and `sup_{y>0} N_D(y)=15log2`; `p=4` for the residual has `sup_{y>0} N_0(y)/y=1` because `N_0(y)/y=1-y/2+O(y^3) ->1` as `y downarrow 0`. ∎

---

## 2. Analytic unimodality theorem (`PROVED`)

> **Theorem 1 (strict monotonicity of the criticality ratios).** On `(0,infty)`,
> (a) `phi_0(y) := y N_0'(y)/N_0(y)` is strictly decreasing from `1` to `0`;
> (b) `phi_D(y) := y N_D'(y)/N_D(y)` is strictly decreasing from `2` to `0`.

### 2.1 Two scalar lemmas

> **Lemma 1.** For `0<s<1` and `0<v<1`, `F^-(s,v) := s v^s/(1-v^s) - v/(1-v) >= 0`.

*Proof.* Put `v=e^{-t}` (`t>0`). Then `v^s/(1-v^s)=1/(e^{st}-1)` and `v/(1-v)=1/(e^t-1)`, so `F^-(s,v)>=0` is equivalent to `s(e^t-1) >= e^{st}-1`. Let `x:=st>0` and `a:=1/s>1`; this reads `(e^{ax}-1)/a >= e^x-1`. The function `psi_x(a):=(e^{ax}-1)/a` has
```
psi_x'(a) = [a x e^{ax} - (e^{ax}-1)] / a^2 = [e^{ax}(ax-1)+1]/a^2 > 0
```
because `z |-> e^z(z-1)+1` vanishes at `z=0` and has derivative `z e^z>0` for `z>0`. Hence `psi_x(a)>=psi_x(1)` for `a>=1`. ∎

> **Lemma 2.** For `0<s<1` and `0<v<1`, `G(s,v) := (1-s) + s v^s/(1+v^s) - v/(1+v) >= 0`.

*Proof.* Again put `v=e^{-t}`, `t>0`. Since `st<t`, `e^{st}+1 < e^t+1`, so `1/(e^{st}+1) > 1/(e^t+1)`. Therefore
```
G = (1-s) + s/(e^{st}+1) - 1/(e^t+1)
  > (1-s) + s/(e^t+1) - 1/(e^t+1)
  = (1-s) (1 - 1/(e^t+1)) = (1-s) e^t/(e^t+1) > 0.
```
∎

### 2.2 Proof of Theorem 1(a) (residual)

Let `h(y):=N_0'(y)=1-tanh y=2/(e^{2y}+1)>0`; then `N_0(y)=int_0^y h(t)dt` and
```
q_h(y) := h'(y)/h(y) = -1 - tanh y = -2/(1+e^{-2y}) in (-2,-1),
q_h'(y) = -sech^2 y < 0.
```
For `0<s<1`, `d/dy log[h(sy)/h(y)] = s q_h(sy) - q_h(y)`. Since `q_h` is strictly decreasing and `sy<y`, we have `q_h(sy)>q_h(y)`; multiplying by `s>0` gives `s q_h(sy)>s q_h(y)`, and because `q_h(y)<0` and `0<s<1`, `s q_h(y)>q_h(y)`. Hence `d/dy log[h(sy)/h(y)]>0`: `y |-> h(sy)/h(y)` is strictly increasing for every `s in (0,1)`. Now
```
a_0(y) := N_0(y)/(y h(y)) = int_0^1 [h(sy)/h(y)] ds
```
is strictly increasing, so `phi_0(y)=y h(y)/N_0(y)=1/a_0(y)` is strictly decreasing. Limits: `h(sy)/h(y) -> 1` as `y downarrow 0`, so `a_0(0+)=1` and `phi_0(0+)=1`; as `y->infty`, `h(y)~2e^{-2y}` and `h(sy)/h(y)~e^{2(1-s)y}->infty` for each `s<1`, so `a_0(y)->infty` and `phi_0(y)->0`. ∎

### 2.3 Proof of Theorem 1(b) (defect)

Let `k(y):=N_D'(y)/16 = tanh(16y)-tanh y = h(y)-h(16y)>0`; then `N_D(y)=16 int_0^y k(t)dt` (with `N_D(0)=0`). With `u=e^{-2y}`,
```
k(y) = 2u(1-u^{15}) / [(1+u)(1+u^{16})],
q(y) := k'(y)/k(y)
     = -2 + 30 u^{15}/(1-u^{15}) + 2u/(1+u) + 32 u^{16}/(1+u^{16}).
```
For `0<s<1`, replacing `y` by `sy` replaces `u=e^{-2y}` by `u^s`, so
```
s q(sy) - q(y) = 2(1-s) + 30 F^-(s,u^{15}) + 2[s u^s/(1+u^s) - u/(1+u)] + 32 F^-(s,u^{16})
               = 30 F^-(s,u^{15}) + 32 F^-(s,u^{16}) + 2 G(s,u) > 0
```
by Lemmas 1-2 (since `u in (0,1)`). Hence `d/dy log[k(sy)/k(y)] = s q(sy)-q(y) > 0` for every `s in (0,1)`. Therefore `a_D(y):=int_0^y k / (y k(y)) = int_0^1 [k(sy)/k(y)] ds` is strictly increasing, and `phi_D(y)=y k(y)/int_0^y k = 1/a_D(y)` is strictly decreasing. Limits: `k(y)~15y`, so `k(sy)/k(y)->s` and `a_D(0+)=int_0^1 s ds=1/2`, giving `phi_D(0+)=2`; as `y->infty`, `k(y)~2e^{-2y}(1-e^{-30y})`, so `k(sy)/k(y)~e^{2(1-s)y}->infty` and `phi_D(y)->0`. ∎

### 2.4 Unique maximizers (consequence)

For `N>0` increasing, `C^1` on `(0,infty)` and `phi(y)=yN'(y)/N(y)` strictly decreasing from `L` to `0`, set `f_alpha(y):=N(y)/y^alpha` (`alpha>0`). Then
```
f_alpha'(y) = y^{-alpha-1} [y N'(y) - alpha N(y)] = y^{-alpha-1} N(y) [phi(y)-alpha].
```
Since `N(y)>0` and `phi` is strictly decreasing, `f_alpha'` has exactly one zero `y_alpha` where `phi(y_alpha)=alpha` (whenever `0<alpha<L`), with `f_alpha` strictly increasing before `y_alpha` and strictly decreasing after it. Thus `sup_{y>0} f_alpha(y)` is attained at the unique interior maximizer `y_alpha`.

- Residual (`L=1`): `N_0` is increasing, `N_0(0)=0`, `N_0(infty)=log2`. For `0<alpha<1` (`p=1,2,3`) there is a unique interior maximizer `y_alpha^R` solving `phi_0(y)=alpha`; for `alpha=0` (`p=0`) `R_0^*=log2` (limit `y->infty`); for `alpha=1` (`p=4`) `f_1(y)=N_0(y)/y` is strictly decreasing (as `phi_0<1`), so `R_4^*=lim_{y downarrow 0} N_0(y)/y=1`, recovering the sharp `C_4=1` of earlier report.
- Defect (`L=2`): `N_D(0)=0`, `N_D` increasing, `N_D(infty)=15log2`. For every `alpha in (0,2)` - in particular `alpha=p/4` for `p=1,2,3,4` - there is a unique interior maximizer `y_alpha^D` solving `phi_D(y)=alpha`; for `alpha=1` this is the sharp `(R_4^D)` constant `C_D^*`, now with a proved unique interior maximizer. For `alpha=0` (`p=0`), `D_0^*=15log2` (limit `y->infty`). ∎

---

## 3. Certified computation (`CERTIFIED`)

`checks.py` implements outward-rounded fixed-point rational interval arithmetic with scale `S=10^45` (`Fraction` is used only to bound `log 2` via `log2=2 sum_{k>=0}(1/3)^{2k+1}/(2k+1)` with geometric tail). Elementary functions are enclosed rigorously:
- `e^{-z}` by Taylor series through `N=85` with Lagrange remainder bound `z^{86}/86!` (monotone in `z`);
- `log(1+t)=2 atanh(t/(2+t)) = 2 sum_{k>=0} s^{2k+1}/(2k+1)`, `s=t/(2+t)`, through `K=40` with geometric tail bound `2 s^{81}/(81(1-s^2))` (monotone in `t`);
- `u=e^{-2y}`, `h=2u/(1+u)`, `u^{16}`, and roots `y^{p/4}` via exact interval multiplication/division and directed integer square roots.

Bisection on `[1/4,3/2]` certifies `phi(a)>p/4>phi(b)` at rational endpoints using the interval enclosure; because Theorem 1 proves `phi` strictly decreasing on all of `(0,infty)`, these endpoint signs certify that the unique root lies inside the reported bracket; no global monotonicity is inferred from sampling (the grid check in `checks.py` is explicitly labelled sanity only). Run `python3 checks.py` to regenerate `checks.log`: **PASS=47 FAIL=0**.

---

## 4. Certified sharp-constant table

All intervals are outward-rounded rational enclosures from `checks.log` (shown to 30 decimal places for the table; 45-digit `D_4^*` enclosure below).

| `p` | `R_p^* = sup N_0(y)/y^{p/4}` | residual maximizer `y` | `D_p^* = sup N_D(y)/y^{p/4}` | defect maximizer `y` |
|---:|---|---|---|---|
| 0 | `0.693147180559945309417232121458` (`log2`, `y->infty`) | `infty` | `10.397207708399179641258481821872` (`15log2`, `y->infty`) | `infty` |
| 1 | `[0.582961663581213226415711938949, 0.582961663581213226415711938950]` | `[1.409166688530430270703247677306, 1.409166688530430270703247677307]` | `[8.694034329872853420909040866976, 8.694034329872853420909040866977]` | `[1.460499227998567773513731677392, 1.460499227998567773513731677393]` |
| 2 | `[0.569834192922906524421889387067, 0.569834192922906524421889387068]` | `[0.849690487357925377206220236172, 0.849690487357925377206220236173]` | `[8.381064040565749923777317351028, 8.381064040565749923777317351029]` | `[0.923223777961355675189836621965, 0.923223777961355675189836621966]` |
| 3 | `[0.640794844008589575669316918083, 0.640794844008589575669316918084]` | `[0.432421398550432803178373340327, 0.432421398550432803178373340328]` | `[9.081851486845215270145669675910, 9.081851486845215270145669675911]` | `[0.559818475206947922426736175657, 0.559818475206947922426736175658]` |
| 4 | `1` exactly (`y->0`) | `0` (limit) | `[11.324910344148058720438888557257, 11.324910344148058720438888557258]` | `[0.300818152089899027902711584748, 0.300818152089899027902711584749]` |

45-digit `D_4` enclosure:
```
C_D^* in [11.324910344148058720438888557257163717118146155,
          11.324910344148058720438888557257163717118421836].
```

**Comparison with earlier report Thm 2 (sharpening).** earlier report eq. (2.2) gave `Delta x_K^{-(1-p/4)} <= sup <= (log2)^{1-p/4} x_K^{-(1-p/4)}` with `Delta=1-log cosh 1=0.566219169516972812973505...`. For `p=1,2,3` the old upper bounds `(log2)^{3/4}=0.7598...`, `(log2)^{1/2}=0.8326...`, `(log2)^{1/4}=0.9124...` are replaced by the sharp `0.58296...`, `0.56983...`, `0.64079...`; the old lower bound `Delta` is strictly beaten in each case (`checks.log` exact strict comparisons). At defect level the old uniform lower bound `N_D(1)=16Delta-log2+g(16)=J+g(16)=8.366359531711632...` is replaced by the exact `D_p^*`; for `p=0` the sharp value is `15log2=10.397207708399179...` (vs. `8.366...`). Note `D_4^*=11.3249...>D_0^*=10.3972...` is not a contradiction: the weight `S^p` differs with `p` and `y^{p/4}` normalizes differently; the table is exact for each `p`.

---

## 5. Erratum to earlier report's 70-digit printed value (`ERRATUM`)

earlier report (its check script, lines 120-128) computed `y_*` by 45 bisections starting from `[0.3,0.31]`, leaving interval width `0.01/2^45 = 2.842e-16`. The midpoint printed there is
```
y_seed = 0.300818152089899086831792374141514301300048828125...
```
while our certified bracket gives
```
y_* in [0.300818152089899027902711584748..., 0.300818152089899027902711584749...],
```
so `y_seed - y_* ~ 5.9e-17` (root error). Since `y_*` is an interior maximizer, `C'(y_*)=0` and the value error is second order: `C(y_seed) = C_D^* - (1/2)|C''(y_*)| (y_seed-y_*)^2 + O(|y_seed-y_*|^3)`, of size `~1e-32`. Indeed earlier report's printed
```
11.32491034414805872043888855725707963283267152917250036362314902340894...
```
lies **strictly below** our certified lower bound `11.324910344148058720438888557257163717...` (`checks.log`: exact Fraction comparison `seed_scaled_lo < D[4].lo` passes). The first ~30 decimal digits are correct, and the bracket `(11.3249, 11.3250)` and all inequalities of earlier report remain valid; but the trailing ~40 printed digits are digits of `N(y_seed)/y_seed`, not of the sharp constant `C_D^*`, and are not certified to 70 digits. The corrected sharp value is the certified interval above; consumers should quote the interval or `C_D^* = 11.324910344148058720438888557257163717...` (30-decimal-truncated lower endpoint is safe; the table's 30-decimal floor is `...557257`, ceiling `...557258`).

---

## 6. Ledger status change and scope

- **C15-L4 (moved).** Positive canonical towers/endpoint coexistence/tower non-uniformity: exact sharp two-state constants `R_p^*,D_p^*` for all `p in [0,4]` with proved unique interior maximizers for `0<p<4` (and `p=4` defect), certified rational enclosures, and the earlier report precision erratum. earlier report Thm 2's envelope bounds are superseded by sharp equalities (1.1).
- **C15-L3 (consumer).** Tower dichotomy/inverse-weight constants: for two-state towers the exact growth of the smallest uniform constant at exponent `p` is `R_p^* x_K^{-(1-p/4)}` (residual) and `D_p^* x_K^{-(1-p/4)}` (defect), sharpening the exponent-only statement `x_K^{-(1-p/4)}` with exact prefactors.
- **Actual 4D SU(2) Wilson status: `OPEN`.** No actual-Wilson `(R_p)`, log-defect bound, `(UPT)`, `(CB0)/(CB1)`, seed `E`, or mass gap is proved or refuted here. All towers are abstract positive-partition families; no overclaim to local gauge measures.

---

## 7. Reproducibility and credits

From the report directory: `python3 checks.py > checks.log`; expected last line `SUMMARY: PASS=47 FAIL=0`, exit 0. `checks.py` is pure Python 3 stdlib (`math`, `fractions`), deterministic, reads no files, and logs every certified bracket and comparison. Credits: internal seed corpus earlier report Thm 2 (two-state tower and `C_D^*` formula), earlier report/325/327/336 (defect/residual envelope, tower classification); no external source fetched or copied. All proofs in §2 are analytic; numerical interval work in §3-§5 certifies only the displayed inequalities and enclosures.

*End of REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
