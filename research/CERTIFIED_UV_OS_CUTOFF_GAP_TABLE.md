# Certified exact tables, sharp two-sided squeeze, and a sectoral-Poincaré obstruction for the cutoff-scaling reconstruction bridge

**Scope.** Exact rational and certified-interval computation on finite-state reversible transfer families, plus an independent re-certification of the finite-volume and consumer-chain constants that sit on the cutoff-scaling route to a 4D SU(2) Yang-Mills mass gap. All counterexamples below are finite-state `0+1`-dimensional abstract transfer models; **no** actual 4D SU(2) Wilson existence, UV-OS, OS/Wightman reconstruction, mass-gap or Clay statement is proved or refuted here.

---

## 1. Two-state trivial-limit family: exact table and sharp squeeze

For integer `N >= 2`, set
`p_N = 2(N-1)/(N(2N+1))`, `q_N = 2/(N(2N+1))`, `r_N = (2N-1)/(2N+1)`, and
`K_N = [[1-p_N, p_N], [q_N, 1-q_N]]` with stationary distribution `pi_N = (1/N, 1-1/N)`.

All entries are positive; `K_N` is stochastic; `pi_{N,1} p_N = pi_{N,2} q_N` (detailed balance); `tr K_N = 1+r_N`, `det K_N = r_N`; and for every observable `f=(f_1,f_2)`,
`Var_{pi_N}(f) = ((N-1)/N^2)(f_1-f_2)^2`, `C_{f,N}(t) = Var_{pi_N}(f) r_N^t` for all integers `t>=0`.
The one-step Poincaré ratio is exactly `(Var - C(1))/Var = 1 - r_N`.
Thus `Delta_N := N(-log r_N) = N log((2N+1)/(2N-1))` and the family converges to the trivial one-dimensional state (all limiting correlations factorize), while its trace bound at box scale `s=10` is `X_N(10)=log(1+r_N^{10N})`.

**Theorem (sharp squeeze; exact for all integers `N>=2`).**
`1 + 1/(12N^2) < Delta_N < 1 + 1/(12N^2-3)`.

*Proof.* Put `u=1/(2N)`. Then `log((2N+1)/(2N-1)) = log((1+u)/(1-u)) = 2 atanh(u)`, so
`Delta_N = 2N sum_{k>=0} u^{2k+1}/(2k+1) = sum_{k>=0} 1/((2k+1) 4^k N^{2k}) = 1 + sum_{k>=1} 1/((2k+1) 4^k N^{2k})`.
The `k=1` term is `1/(12N^2)`, giving the lower bound. For `k>=1`, `1/(2k+1) <= 1/3`, so
`Delta_N - 1 <= (1/3) sum_{k>=1} (1/(4N^2))^k = 1/(3(4N^2-1)) = 1/(12N^2-3)`. ∎

Consequences:
- `1 < Delta_N < 2N/(2N-1)` (since `12N^2-3 > 2N-1`), improving the earlier upper bound `2N/(2N-1)` by a factor about `6`;
- `Delta_{N+1} < 1+1/(12(N+1)^2-3) < 1+1/(12N^2) < Delta_N`, since `12(N+1)^2-3 > 12N^2`: the rescaled gap is **strictly decreasing** to `1` for all `N>=2`, with explicit rate `0 < Delta_N-1 < 1/(12N^2-3)`;
- the interval identity `1/(12N^2-3)-1/(12N^2) = 3/(12N^2(12N^2-3)) < 1/(40N^4)` for `N>=2`.

Selected certified rows (exact `r_N`; all brackets have width below `10^{-40}`):

| `N` | `r_N` | `Delta_N` | `r_N^{10N}` | `X_N(10)` | max `Var_N` |
|---:|---|---|---|---|---|
| 2 | `3/5` | `1.021651247531...` | `0.00003656158440` | `0.00003656091604` | `0.2500000000` |
| 3 | `5/7` | `1.009416709863...` | `0.00004131986839` | `0.00004131901475` | `0.2222222222` |
| 5 | `9/11` | `1.003353477310...` | `0.00004390269838` | `0.00004390173469` | `0.1600000000` |
| 10 | `19/21` | `1.000834585569...` | `0.00004502260523` | `0.00004502159175` | `0.0900000000` |
| 20 | `39/41` | `1.000208411493...` | `0.00004530540962` | `0.00004530438336` | `0.0475000000` |
| 40 | `79/81` | `1.000052088216...` | `0.00004537628790` | `0.00004537525843` | `0.0243750000` |
| 100 | `199/201` | `1.000008333458...` | `0.00004539614653` | `0.00004539511616` | `0.0099000000` |

At `N=100`: `r_{100}^{100} = 0.367876375476...`, trivial `C_{100}(100) = (99/10000) r^{100} = 0.003641976117...`.
Since `Delta_N > 1`, `r_N^{10N} < e^{-10}`, and `X_N(10) <= log(1+e^{-10}) <= 0.00004539889921 < c = 1/8192 = 0.0001220703125`: the one-box trace bound holds uniformly in this family even though `Var_N -> 0` and the limit state is trivial.

---

## 2. Nontrivial companion family with the same eigenvalues

For `N>=2`, let `K_N^{nt} = [[1-p_N, p_N], [p_N, 1-p_N]]` with `p_N = 1/(2N+1)` and `pi=(1/2,1/2)`. It is symmetric, strictly positive, stochastic, with `tr K_N^{nt} = 1+r_N` and `det K_N^{nt} = r_N`: the **same** eigenvalues `1, r_N` and the same `Delta_N` as the family of §1. For `f=1_{state 1}`, `Var = 1/4` and `C_{f,N}(t) = (1/4) r_N^t`; at physical time `t=N`,
`C_{f,N}(N) = (1/4) e^{-Delta_N}` and, using the squeeze,
`0 < e^{-1}/4 - C_{f,N}(N) < (e^{-1}/4)/(12N^2-3) < 1/(48N^2-12)`.
Numerically, `C_{f,40}(40) in [0.091965069871, 0.091965069872]` below `e^{-1}/4 = 0.091969860292...` with gap `< 1/(48*40^2) = 1.3020833e-5`; at `N=100` the gap is `< 2.083385e-6`. The limit autocorrelation is `(1/4)e^{-tau}` and the reconstructed limit mass gap is exactly `1`. The pair of families shows that the spectrum alone does not determine whether the scaling limit is trivial; the Perron weight does.

---

## 3. Sectoral-Poincaré separation counterexample

**Family.** For every integer `N>=2`, on the three states `{1,2,3}` with uniform `pi=(1/3,1/3,1/3)`:

```
K_N = [[ 3/4 - 1/(4N),    1/4,           1/(4N)      ],
       [ 1/4,             3/4 - 1/(4N),  1/(4N)      ],
       [ 1/(4N),          1/(4N),        1 - 1/(2N)  ]]
```

`K_N` is symmetric and doubly stochastic (hence reversible, `pi K_N = pi`), and strictly positive for `N>=2`, so the top eigenvalue `1` is simple. Exact eigenvectors and eigenvalues:
`K_N(1,1,1)=(1,1,1)`, `K_N(1,1,-2)=lambda_s(1,1,-2)` with `lambda_s = 1-3/(4N)`, `K_N(1,-1,0)=lambda_a(1,-1,0)` with `lambda_a = 1/2-1/(4N)`.
For `N>=2`, `lambda_s-lambda_a = (N-1)/(2N)>0`, so the spectral gap is `1-lambda_s = 3/(4N)`.

**Odd sector `S={f: f_1=-f_2, f_3=0}`.** `K_N` preserves `S`. For `f=(x,-x,0)`, `Var_pi(f)=2x^2/3` and `C_f(1)=lambda_a Var_pi(f)`. Since `lambda_a < 1/2 < e^{-1/2} <= e^{-1/N}` for all `N>=2`, the sectoral one-step Poincaré inequality
`C_f(1) <= e^{-1/N} Var_pi(f)` for every `f in S`
holds for **every** `N>=2`.

**Full observable algebra.** For `f_s=(1,1,-2)`, `Var_pi(f_s)=2` and `C_{f_s}(1)=lambda_s Var_pi(f_s)`, so the same inequality fails iff `lambda_s > e^{-1/N}`. For `N>=4`, `e^{-1/N} <= N/(N+1) < 1-3/(4N) = lambda_s` (the middle inequality is `N>3`); for `N=2,3` direct certified intervals give `e^{-1/2}<0.607<5/8=lambda_s(2)` and `e^{-1/3}<0.717<3/4=lambda_s(3)`. Hence full `(UG-W)`-type inequality with `c=1` fails for every `N>=2`, and the full rescaled gap `Delta_full(N)=N(-log lambda_s) = N(-log(1-3/(4N)))` satisfies:

| `N` | `lambda_s` | `lambda_a` | `Delta_full(N)` | `e^{-1/N}` |
|---:|---|---|---|---|
| 2 | `5/8 = 0.625` | `3/8 = 0.375` | `0.9400072584` | `0.6065306597` |
| 3 | `3/4 = 0.75` | `5/12 = 0.4166...` | `0.8630462173` | `0.7165313105` |
| 4 | `13/16 = 0.8125` | `7/16 = 0.4375` | `0.8305574591` | `0.7788007830` |
| 5 | `17/20 = 0.85` | `9/20 = 0.45` | `0.8125946474` | `0.8187307530` |
| 10 | `37/40 = 0.925` | `19/40 = 0.475` | `0.7796154146` | `0.9048374180` |
| 20 | `77/80 = 0.9625` | `39/80 = 0.4875` | `0.7644242564` | `0.9512294245` |
| 50 | `197/200 = 0.985` | `99/200 = 0.495` | `0.7556818905` | `0.9801986733` |
| 100 | `397/400 = 0.9925` | `199/400 = 0.4975` | `0.7528266420` | `0.9900498337` |

Because `-log(1-x) = x + x^2/2 + x^3/3 + ... <= x + x^2/(2(1-x))` for `x=3/(4N) in (0,1)`,
`Delta_full(N) <= 3/4 + 9/(32N-24)`; for `N>=5` the right side is at most `3/4+9/136 = 111/136 < 1`, and `Delta_full(N) -> 3/4 < 1`.

**Meaning.** The one-step Poincaré inequality is not a property of an arbitrary invariant observable sector. On `S` the ratio `(Var-C(1))/Var` equals `1-lambda_a -> 1/2`, while on the full algebra it equals `1-lambda_s = 3/(4N) -> 0`. A uniform one-step Poincaré or spectral-gap estimate verified only in a fixed parity/twist/centre sector that omits the slow eigenvector does not control the full transfer gap; the exact one-step Poincaré equivalence requires the full bounded local observable algebra (density of centered local vectors in the vacuum complement).

---

## 4. Independent certification of consumer-chain constants and cut sets

All numbers below were re-derived from scratch with exact `Fraction` arithmetic and certified rational `exp`/`log` intervals (absolute accuracy `10^{-40}`):

| Constant | Certified value |
|---|---|
| `c` | `1/8192 = 2^{-13} = 0.0001220703125` |
| `delta = e^c-1` | `0.0001220777633837...` |
| `a_* = log(1/delta)` | `9.010852311502...` |
| `epsilon_c = log(1+delta^2)` | `1.4902980201...e-8` |
| `2c - 1/4097` | `1/16781312` exact |
| `g'(1) = 2(2-e)/(1+(e-1)^2)` | `-0.363457660703... < 0`; `ln 2 = 0.693147180559...`, `g'(0)=2>0` |
| `D_*`, `C_*`, `q_max` | `2/137`, `1708/25`, `3416/3425` (`1-q_max=9/3425`) |
| `delta_{10}^{max} = (25/1708)(3416/3425)^{1024}` | `0.00098926626483...` |
| `delta_{11}^{max} = (25/1708)(3416/3425)^{2048}` | `0.00006686121378...` |
| dyadic order (exact rational) | `delta_{11}^{max} < 1/8192 < 1/4097 < delta_{10}^{max}` |
| `x_*` root of `Phi_*(x)=2/137` | in `(0.002711571818314, 0.002711571818315)` |
| rational certificate | `x_0=13/5000`, `Phi_*(x_0)=0.013389842534... < 2/137`, `Phi_*(1/200)=0.052045641208... > 2/137` |
| `s_* = e^{x_*}-1` | in `(0.002715251454291, 0.002715251454292)` |
| `log(3425/3416)` | `0.002631195787...` |
| `H2` finite-`n` coefficient | `m(n)=varpi/(e^2(2+1/n)^4 ell)`; `16/625 <= 1/q_n < 1/16` increasing, `1/q_2=16/625`, limit `1/16` |
| baseline vs improved ratio | `(1/16)/(16/625) = 625/256 = 2.44140625` |

Here `Phi_*(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)`. Each summand is strictly increasing for `x>0`, so the root is unique.

**Consumer cut sets.** For the six open leaves `{E, H2_DIAG, DEF44_LIMIT, AC_REGULARITY, SMITH_EXISTENCE_STACK, SMITH_OS_WIGHTMAN}` with sufficient routes
`R_E = {E, SMITH_EXISTENCE_STACK, SMITH_OS_WIGHTMAN}` and
`R_H2 = {H2_DIAG, DEF44_LIMIT, AC_REGULARITY, SMITH_EXISTENCE_STACK, SMITH_OS_WIGHTMAN}`, exhaustive enumeration over all 64 subsets gives exactly **2** inclusion-minimal sufficient routes (`R_E`, `R_H2`) and exactly **5** inclusion-minimal cut sets:
`{SMITH_EXISTENCE_STACK}`, `{SMITH_OS_WIGHTMAN}`, `{E,H2_DIAG}`, `{E,DEF44_LIMIT}`, `{E,AC_REGULARITY}`.
The six-leaf set is complete and sufficient when all six close, but it is not inclusion-minimal.

**Repaired atomic proof DAG.** Recursive minimal-bundle and minimal-hitting-set enumeration on the repaired proof rules gives:
- existence bundle `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` unique of size **8**, with **8** singleton cuts; the same unique bundle/minimal cut structure for the full Clay target;
- the pure numerical gap target keeps **7** minimal bundles and **18** minimal cut sets, every cut containing `E_WILSON`;
- adding the all-groups lift adds one leaf: unique bundle size **9**, **9** cuts;
- the earlier claimed 8-leaf bundle is insufficient: its intersection with `B_ex` has size 2 and its symmetric difference has size 12.

---

## 5. Deterministic checks and scope

A single pure-Python-3 standard-library script (no file reads, no network, no floating point) checks all statements above: exact `Fraction` matrix/autocorrelation/variance identities, certified rational-series intervals for `exp`/`log`/`Phi_*`, direct matrix-iteration autocorrelation for `t=0..12`, the all-`N` squeeze, the sectoral separation, all consumer constants and graph enumerations. Result: **233 PASS / 0 FAIL**; 9 deliberately corrupted claims (scaled `delta_{10}`, shifted root endpoint, claimed `Delta_2 <= 1`, altered sector witness, corrupted consumer route, wrong `H2` coefficient, altered stationary distribution, deleted `R47` leaf, reversed squeeze direction) are all rejected; two consecutive runs are byte-identical.

**Scope wall.** Every new result here is exact finite arithmetic, a finite-state abstract transfer model, or finite consumer-graph logic. The actual 4D SU(2) Wilson existence, UV-OS, OS/Wightman reconstruction, uniqueness, mass-gap and Clay statements remain **OPEN**; nothing here is promoted to an actual-Wilson theorem or counterexample.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
