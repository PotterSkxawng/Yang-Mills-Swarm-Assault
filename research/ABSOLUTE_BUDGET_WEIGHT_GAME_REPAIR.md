# report - Repair of the absolute-budget adaptive-weight game: universal counterexample, exact Bellman minimax value `U_2`, and proof of `U_N \le V^N(1) \le 4C/(N+4C)`

**Slot:** report (Exploitation Reserve, Campaign C19: OPE/I1/Ward/reconstruction) · **Wave:** report · **Date:** 2026-12-23

## 0. Result in one paragraph

The literal absolute-budget adaptive-weight game of earlier working reports/report was misstated in one quantifier direction. For arrays with `0 \le w_{k+1} \le w_k \le 1`, `E[X_k|F_k] \le 1`, and `w_{k+1} X_k \le C` pointwise, **no decay bound on `E[w_N]` holds for arbitrary laws**: the sharp universal bound is `1` (`X_k \equiv 0` or admissible rare spikes, `w_k \equiv 1`), refuting both the report `\rho(C)^N` and the report `E[w_N] \le V^N(1) \le 4/(N+4)` universal readings. report's displayed step `E[w_{k+1}|F_k] \le V(w_k)` is false (`X=1, w=1, C=1`: `1 > 3/4`). However, for the **genuine adversarial minimax value** `U_N(C)` (adversary chooses adapted laws to minimize retention of the maximal causal strategy), we prove `U_N(C) \le V_C^N(1) \le 4C/(N+4C)` by a valid Bellman-monotonicity induction, give the exact two-step value `U_2(1)=(101-14\sqrt7)/108`, and show `U_2 < V^2(1)=39/64 < 4/6` (so `V^N` is a strict non-sharp upper bound already at `N=2`). The report claim that the spike law forces `E[w_{k+1}|F_k] \le \rho(C) w_k` against every strategy is also false at state `w_k=1/2,C=1` (`E=1/2 > 3/8`). All Wilson-side targets remain untouched and open; the correction is an abstract weight-game/quantifier repair and a certified `Q(\sqrt7)` computation.

## 1. Game, quantifiers, and universal counterexamples

**Game.** Let `(w_k)` be a nonnegative adapted weight with `0 \le w_{k+1} \le w_k \le 1`, and let `(X_k)` be a nonnegative adapted sequence (think `X_k=|h_k|/M_k`) with `E[X_k|F_k] \le 1`. The **absolute budget** constraint is
```
w_{k+1} X_k <= C      pointwise (earlier working reports/report).
```
The **relative budget** is `w_{k+1} X_k \le C w_k`; for that game report's `\rho(C)^N` minimax proof is correct and is not touched here.

**Sharp universal bound over all admissible pairs (`PROVED`).** For every admissible pair and every `N`,
```
0 <= w_N <= 1,  hence  E[w_N] <= 1,
```
and `E[w_N]=1` is attained by `w_k \equiv 1` with `X_k \equiv 0` (which satisfies `E[X_k|F_k]=0\le 1` and `w_{k+1}X_k=0\le C`; if one insists on `E[X_k|F_k]=1`, take `X_k=0` with probability `1-\varepsilon`, `X_k=1/\varepsilon` with probability `\varepsilon`, and let `\varepsilon\downarrow0`, with `w_k\equiv1` giving `E[w_N]\ge(1-\varepsilon)^N\to1`). Consequently:
- `E[w_N] \le \rho(C)^N` is **false** universally (report; report line 96 literal absolute reading);
- `E[w_N] \le V^N(1) \le 4/(N+4)` is **false** universally (report §0(4), §3.2): `N=10,C=1` gives `1>4/14=2/7` (this matches the S5a audit in report);
- the displayed report step `E[w_{k+1}|F_k] \le V(w_k)` is **false** pointwise: at `C=1,w_k=1,X_k=1`, `w_{k+1}=1` is admissible and `E=1 > V(1)=3/4`.

**report spike law fails as a bound against every strategy (`PROVED`/`COUNTEREXAMPLE`).** At `C=1`, state `w_k=1/2`, take the report extremal law `P(X=0)=1/2`, `P(X=2)=1/2` (`EX=1`). For any admissible weight, pointwise
`w_{k+1} \le \min(w_k, C/X_k) = \min(1/2, 1/X_k) = 1/2` on both events, so `E[w_{k+1}|F_k]=1/2`. But `\rho(1) w_k = (3/4)(1/2)=3/8 < 1/2`. Thus report's sentence that the spikes force `E[w_{k+1}|F_k]\le\rho(C)w_k` against every strategy is false; the correct one-step minimizer depends on the current state `w_k` (see §2).

**Scope note.** The universal counterexamples use the literal absolute budget and arbitrary `E[X|F]\le1` laws; they do not assert anything about actual Wilson born coefficients, for which `X` is restricted and `(I1)` is missing.

## 2. Exact one-step operator and two-step minimax value (`PROVED`, exact `Q(\sqrt7)`)

Define the adversarial minimax value at state `w\in[0,1]`:
```
U_0(w)=w,    U_{n+1}(w)= inf_{X>=0, E X<=1} E[ U_n( min(w, C/X)) ].
```
Here the inner `min(w,C/X)` is the pointwise maximal weight allowed by `0\le w'\le w` and `w'X\le C`. For any causal admissible strategy `w'`, pointwise `w'\le\min(w,C/X)`, hence the maximal strategy `w^*_{k+1}=\min(w_k,C/X_k)` dominates every strategy; taking the infimum over adapted adversarial laws gives the minimax interpretation: for every strategy there is an adversarial law with `E[w_N]\le U_N(1)`, and the maximal strategy attains `U_N(1)` against the minimizing law. This is the sharp value of report's "for every strategy an adversarial conditional sequence" claim.

**One step (`PROVED`).** For `C>0` and `0\le w\le 2C`,
```
V_C(w) := U_1(w) = inf_{EX<=1} E[min(w,C/X)] = w - w^2/(4C)
```
(and `V_C(w)=C` for `w\ge2C`). Proof: for `x\le C/w`, `min(w,C/x)=w\ge w-w^2x/(4C)`; for `x\ge C/w`, the exact identity
```
4 C x ( C/x - w + w^2 x/(4C) ) = (w x - 2C)^2 >= 0
```
gives `C/x \ge w - w^2 x/(4C)`. Expectation and `EX\le1` give `E[min(w,C/X)]\ge w-w^2/(4C)`. Equality is attained by `X=2C/w` with probability `w/(2C)` (valid since `w\le2C`) and `X=0` otherwise (`EX=1`). Thus `U_1(1)=V_C(1)=3/4` for all `C\ge1/2`, and at `C=1`, `V_1(w)=w-w^2/4` on `[0,1]`.

**Two steps (`PROVED`, exact).** At `C=1`, `U_2(1)=\inf_{EX\le1}E[V_1(\min(1,1/X))]`. Put `g(x)=V_1(\min(1,1/x))`: `g(x)=3/4` for `0\le x\le1`, and `g(x)=1/x-1/(4x^2)` for `x\ge1`. `g` is convex on `[1,\infty)` and constant on `[0,1]`; the lower convex envelope at mean `1` is achieved by a two-point law supported on `\{0,x_2\}` with `x_2>1`, weight `1/x_2` on `x_2`. Writing `t=1/x_2\in(0,1]`,
```
U_2(1) = min_{0<t<=1} f(t),   f(t)=3/4 + t(V_1(t)-3/4) = 3/4 - 3t/4 + t^2 - t^3/4.
```
`f'(t)=-(3t^2-8t+3)/4` has the unique root `t^*=(4-\sqrt7)/3\in(0,1)`, and `f''(t)=2-3t/2>0` on `[0,1]`. Therefore
```
U_2(1) = f(t^*) = (101 - 14\sqrt7)/108 = 0.592217423...,
```
with certified rational brackets `2645751/10^6 < \sqrt7 < 2645752/10^6` giving `0.592217 < U_2(1) < 0.592218` (`checks.py` S2). Comparisons:
```
9/16 = 0.5625 = rho(1)^2 < U_2(1) < 19/32 = 0.59375 (explicit rational law),
U_2(1) = 0.592217... < V_1^2(1) = 39/64 = 0.609375 < 4/6 = 0.666667.
```
So both report's `\rho^2` and report's `V^2` fail to equal the true minimax value; `V^2` is still a valid upper bound (next section).

## 3. Valid Bellman comparison proof of the polynomial bound (`PROVED`)

report derived `E[w_N]\le V^N(1)` from the false pointwise inequality. The following gives a correct proof for the actual minimax value `U_N(1)`.

**Lemma (Bellman comparison).** For `C\ge1/2`, `0\le w\le1`, and all `n\ge0`,
```
U_n(w) <= V_C^n(w),       and       V_C^n(w) <= w.
```
*Proof.* Induction on `n`. `n=0`: `U_0(w)=w=V_C^0(w)`. Assume `U_{n-1}(y)\le V_C^{n-1}(y)` for all `y\in[0,1]` and `V_C^{n-1}(y)\le y`. Since `V_C` is increasing and `V_C^{n-1}(y)\le y\le1\le2C`, monotonicity of the infimum gives
```
U_n(w) = inf_{EX<=1} E[U_{n-1}(min(w,C/X))]
      <= inf_{EX<=1} E[V_C^{n-1}(min(w,C/X))]
      =  inf_{EX<=1} E[min(V_C^{n-1}(w), V_C^{n-1}(C/X))]
      <= inf_{EX<=1} E[min(V_C^{n-1}(w), C/X)]
      =  V_C(V_C^{n-1}(w)) = V_C^n(w),
```
using `min(w,C/X)\le1`, monotonicity of `V_C^{n-1}`, `V_C^{n-1}(C/X)\le C/X` when `C/X\le1` (and the bound is trivial when `C/X\ge1`), and the one-step formula for `V_C` at `a=V_C^{n-1}(w)\le1\le2C`. Also `V_C^n(w)\le w` follows from `V_C(y)=y-y^2/(4C)\le y`. `q.e.d.`

**Exact polynomial bound.** Set `u_0=1`, `u_{k+1}=V_C(u_k)=u_k-u_k^2/(4C)`. Then `u_k\le 4C/(k+4C)` for all `k\ge0`: base `u_0=1=4C/(0+4C)`, and if `u_k\le4C/(k+4C)` then monotonicity and the exact identity
```
V_C(4C/(k+4C)) = 4C (k+4C-1)/(k+4C)^2 <= 4C/(k+1+4C)
```
(since `(k+4C-1)(k+4C+1)=(k+4C)^2-1\le(k+4C)^2`) give the step. Therefore
```
U_N(C) := U_N(1) <= V_C^N(1) = u_N <= 4C/(N+4C)      (C>=1/2).
```
For `C=1`, `u_1=3/4`, `u_2=39/64`, `u_3=8463/16384`, `u_4=483008799/1073741824`, ...; all satisfy `u_N\le4/(N+4)`. In particular `U_N(1)\to0` at least as fast as `1/N`, so no uniform-`C` minimax retention survives; but the polynomial bound is on the minimax value, not on `E[w_N]` for arbitrary laws.

**Numerical grid Bellman values (`NUMERICAL`, not a proof).** Discretizing the lower convex envelope defining `T` on a 160-point `w`-grid and `x`-grid up to `300` gives:
```
N       1        2        3        4        5        6        7        8
U_N(1) 0.750000 0.592218 0.485682 0.409841 0.353538 0.310302 0.276176 0.248620
u_N    0.750000 0.609375 0.516541 0.449837 0.399249 0.359399 0.327107 0.300357
4/(N+4) 0.800000 0.666667 0.571429 0.500000 0.444444 0.400000 0.363636 0.333333
```
The grid agrees with exact `U_2` to `6` decimals and lies strictly below `u_N` and `4/(N+4)`; the printed grid is a diagnostic, while the theorem above is exact.

## 4. C19 replication: channel frontier, B4 representation multiplicities, inherited errata (`PROVED` exact)

`checks.py` S5 independently re-verifies the core C19 algebra (not used in the weight-game proof):
- **Channel power/frontier:** exact `Fraction` sums over `L\in\{2,3,5,16\}`, `N=1..5`, `w=5..8`, `d=4..8` satisfy `Raw = a^{w-7}\sum_j s_j^{d-w} = a^{-\sigma}\Phi` with `\sigma=\max(7-w,7-d)`, positive `\Phi`, and exact bounds `1\le\Phi\le L/(L-1)` (`d<w`), `\Phi=N` (`d=w`), `0<\Phi\le1/(L^{d-w}-1)` (`d>w`). Exact grid confirms `d_C\le5` subtraction is load-bearing for `\sigma<2`; first-order weight-6 rule `\sigma_A(1;6,d)=\max(0,5-d)` is unaffected. Details in earlier working reports are consistent with these checks.
- **B4 multiplicities:** by direct signed-permutation characters over all 384 elements (no matrix powers), `\dim V_4=21`, `\dim V_5=120`, and
```
Hom_{B4}(Sym^m R^4 (x) R^4, V_4) = (0,3,0,12),
Hom_{B4}(Sym^m R^4 (x) R^4, V_5) = (3,0,26,0),   m=0,1,2,3.
```
Parity minima for `w=2r+k>5` with `w\equiv m+1 (mod 2)` are `(7,6,7,6,7)` for `m=0..4`. This independently replicates report S3 and report's character values.
- **Inherited C19 errata confirmed:** report's claimed factor `a^{-1}/(L-1)` for `w\ge8,d=6` is false (`L=2,N=2,w=8,d=6`: exact factor `5/4>1=1/(L-1)`; correct universal bound `L/(L-1)=2`); report's partial sum `81^0+\cdots+81^4` is `43584805`, not `43584804` (off by one, non-load-bearing).

## 5. Consumer bridge / what changes downstream

The repair removes a quantifier bug in the R10 weighted-`(I1')` adaptive-tax discussion; it does **not** change the Smith chain:
- The relative-budget theorem `E[w_N]=\rho(C)^N` (report under relative budget, report §3.1) remains valid; the absolute-budget minimax value is `U_N(C)\le V_C^N(1)\le4C/(N+4C)` (not `\rho^N`, not a universal law bound).
- The stronger pointwise/floor results of report/284/287 (`WPD` atom-mass criterion, `q_{j,N}=p_j CP_{j,N}` maximal martingale, purity-adjusted floor, `\sigma_{\rm res}=\max(7-w,6-m+\kappa)` channel threshold) are unaffected; they do not use the false absolute-budget pointwise step.
- For the C19 consumer chain, nothing new is supplied for actual Wilson `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, exact `d_C\le5` coincident subtraction, `(I2)`, Ward/F3, scalar `E1`, reconstruction, or `E`/mass gap; all remain open, and no toy/conditional statement is presented as a 4D Wilson theorem.

## 6. Reproducibility, credits, status labels

Run from ``:
```
python3 working archive/report/checks.py > working archive/report/checks.log 2>&1   # TOTAL PASS 5416 FAIL 0
python3 working archive/report/game2.py                                       # optional float diagnostics
```
Internal credits: report (absolute/relative budget formulation and `\rho` one-step lemma), report (literal absolute-budget statement line 96), report (§3.2 `V`/`U_2` and polynomial claim), report/299/300/322 (channel/B4 audits and errata), report (B4 character exploration). No external material is used or copied here; no public repository edits.

| Item | Result | Label |
|---|---|---|
| Sharp universal bound for literal absolute-budget adaptive weights | `E[w_N]\le1`, attained (`X\equiv0` or spikes, `w\equiv1`); `\rho^N`, `V^N`, `4C/(N+4C)` fail as universal bounds | `PROVED` / `COUNTEREXAMPLE` (abstract weight game) |
| report pointwise `E[w_{k+1}\|F_k]\le V(w_k)`; report spike `\le\rho w_k` | false at `X=1,w=1` (`1>3/4`); false at `w=1/2,X\in\{0,2\}` (`1/2>3/8`) | `COUNTEREXAMPLE` (abstract) |
| One-step minimax operator `U_1=V_C` | `V_C(w)=w-w^2/(4C)` (`w\le2C`), `C` (`w\ge2C`), exact proof/attaining law | `PROVED` exact |
| Two-step minimax `U_2(1)` | `(101-14\sqrt7)/108`; exact `9/16 < U_2(1) < 39/64 = V_1^2(1) < 4/6` | `PROVED` exact in `Q(\sqrt7)` |
| Bellman comparison/polynomial minimax bound | `U_N(1)\le V_1^N(1)\le4/(N+4)`; general `U_N(C)\le4C/(N+4C)` for `C\ge1/2` | `PROVED` (valid repair of report) |
| Grid Bellman values `U_N(1)` `N=1..8` | decreasing table agreeing with exact `U_2`, below `V^N(1)` and `4/(N+4)` | `NUMERICAL` |
| C19 channel frontier, B4 Hom multiplicities, inherited errata | exact replication (`Hom (0,3,0,12)/(3,0,26,0)`, `5/4>1`, `43584805`) | `PROVED` exact checks |
| Actual 4D SU(2) Wilson `(I1)`, `(I1')_\varpi`, density floor, `R_\nu` OPE/subtraction, `(I2)`, Ward/F3, E1, reconstruction, `E`, mass gap | unchanged | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
