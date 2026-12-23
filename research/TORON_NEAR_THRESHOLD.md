# : Rigorous K=11/16/20 Ritz certificates and V_nz chart resolution for the toron near-threshold decision

**Slot:** report (E3) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` = exact algebraic/finite-rational certificate or theorem in the stated reduced model; `PROVED-CONDITIONAL` = transfer under a stated reduction; `NUMERICAL` = reproducible floating/optimization table; `COUNTEREXAMPLE` = reduced model violation of `(B°)`; `QUOTE` = inherited result not re-proved; `OPEN` = actual 4D SU(2) Wilson. No breakthrough claim is made; actual 4D SU(2) Wilson remains **OPEN**.

---

## 0. Verdict at a glance

1. **Verdict on constant-mode failure for all `beta >= 0.21`: YES, rigorously in the reduced local-chart model (`PROVED` finite rational certificate + scaling lemma).** A new exact rational `K=16` Ritz certificate at `beta = 21/100`, `a = 2/5` gives `B_16/delta > 1.689431`; at `beta = 9/50 = 0.18`, `a = 7/20` it gives `B_16/delta > 1.061019`. The exact scaling identity `H_beta(a) = beta^{-1/3} H_1(a beta^{-2/3})` (unitary rescaling on the local chart, monomials of definite weighted degree) gives monotonicity of the optimized lower bound: choosing `a(beta) = a_0 (beta/beta_0)^{2/3}` yields `B_K(beta,a(beta)) >= B_K(beta_0,a_0) > delta` for every `beta >= beta_0`. Hence the full non-adiabatic constant-mode model fails `(B°)` for **every `beta >= 0.18`** on the local chart (upgrades report's `0.21`), and for every `beta >= 0.25` with the compact-domain cutoff already stated by report (`PROVED` local chart; `PROOF SKETCH WITH GAPS` for transfer/cutoff).

2. **Ritz `K=10-20` pushed (`NUMERICAL` optimized tables; exact rational certificates for `K=11,16,20`).** Independent exact-moment engine (Wishart generating function `det(I-2X)^{-3/2}`, integer invariant moments) reproduces report's `K=2/4/7` values exactly, then extends the weighted-degree basis through degree 5 (`K=16`) and degree 6 (`K=20,23`). At `beta=1`, optimized over `a`: `B_K(1)/delta = 63.70 (K=10), 64.52 (K=11), 64.57 (K=12), 65.15 (K=13), 66.16 (K=14), 67.14 (K=15), 67.43 (K=16), 67.45 (K=17), 70.01 (K=18), 70.66 (K=19), 70.86 (K=20), 71.68 (K=23)`; the added-potential allowance `Omega_allow(K)=log(B_K/delta)` rises from `3.7281 (K=4)` and `3.9682 (K=7)` to `4.1542 (K=10)`, `4.1670 (K=11)`, `4.2111 (K=16)`, `4.2608 (K=20)`, `4.2722 (K=23)`. Exact rational certificates (`Fraction` matrices + exact inertia of `H-uS` + rational `exp` lower bounds) prove `B_11(1,1)/delta > 64.5001`, `B_16(1,1)/delta > 67.4040`, `B_20(1,1)/delta > 70.8597`. Variational threshold `beta_c^var(K)` (optimized `a`, numerical bisection) drops from `0.1943 (K=7)` to `0.1786 (K=11)`, `0.1766 (K=16)`, `0.1730 (K=23)`.

3. **`V_nz` chart oscillation vs `K=4/K=7` allowance: RESOLVED as chart-dependent heuristic, not a full-9D theorem (`PROVED` chart structure + `NUMERICAL` Ewald values; `PROOF SKETCH WITH GAPS` only for the added-potential reading).** On the physical Weyl/centre periodic cell `d in [0,1/2]^3` (`alpha = pi d in [0,pi/2]^3`), `V_nz = U_1l - 2 pi |d|` has `max=0` at `d=0`, `min = 2.066494151 - sqrt(3) pi = -3.374903942` at `d=(1/2,1/2,1/2)`, hence oscillation `3.374904`. This is below every allowance `Omega_allow(K)` for `K=4,...,23` (`3.7281` through `4.2722`), so the Weyl-cell comparison is consistent with (and numerically favors) no lift by `V_nz`. But the comparison is not chart-invariant: on the doubled chart `[0,1]^3`, using the period-1 function `U_1l` and the non-periodic term `2 pi |d|`, one gets `V_nz(1,1,1) = -2 sqrt(3) pi = -10.882796`, oscillation `10.882796 > Omega_allow(K)` for all `K<=23`. The physical determinant `U_1l` is period-1 in `d` (period-`pi` in `alpha`), so `d=(1,1,1)` is the same centre point as `d=0`; the `10.882796` value is the same non-periodic doubled-chart artefact flagged in earlier working reports/report. Furthermore, `V_nz` is only defined on the commuting holonomy torus and has no canonical `SO(3)`-invariant extension to non-commuting `V` in the 9D constant-mode chart with oscillation `3.3749`; adding `V_nz` to `H_cl` also double-counts the `n=0` transverse dynamics. Thus report F5/report R8's `3.3749 < 3.7281/3.9682` inequality is arithmetically correct on its chart but remains a **chart-level heuristic**, not a load-bearing theorem; the load-bearing result is the direct `H_cl` Ritz obstruction (item 1-2).

4. **report / report / report adjudications reconciled and re-verified** (§5): periodic Weyl-cell `sqrt(3) pi = 5.441398` upheld over report's doubled `2 sqrt(3) pi`; corrected crossings `0.053345 / 0.213381` vs retracted `0.462289 / 1.849156`; report free-rotor threshold typo `theta_free=c` vs `delta` (`0.0247289533 / 0.0247291026`, shift `1.493e-7`) and `beta_0` counterpart; glueball ratio `3.8/0.55=6.9091` (not `2.09`), `Omega_glue = 2.352247` not `4.519955`, report budget `6.5864 -> 4.4187 < Omega_F = 9.8595 < Omega_crit`; `U_1l` centre-twist/period reconciliation (report §1.3 caveat false); seven-mode probe oscillation `10 > 6`.

5. **External survey (report) integrated; no external 4D input (`ASSESSMENT` of report).** report's verified snapshot (97 PASS / 0 FAIL) finds no external proof or estimate closing actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, or the nonperturbative holonomy potential at `beta_eff=O(1)`. Purity/one-box results (OpenAI Haldane, Grover, rStation, Francescato 3D SU(2), arhancanli, Smith, One Cube, v4, da Silva, Agience) and 3D/2D results (Goldstein-Guevara QED3, Piazza-Shen, Shen, Misumi, etc.) are method analogues/comparators only; none supplies a controlled 4D weak-coupling `V_eff` or flux gap. Actual 4D SU(2) Wilson remains **OPEN**; no external result is used as a theorem input here. Credits in §6.

**Bottom line.** In the reduced constant-mode model the obstruction is now rigorously certified at `K=20` and extended by exact scaling to all `beta >= 0.18` (local chart), with `K=10-20` optimized Ritz numbers and allowances. `V_nz` cannot be used as a chart-invariant added-potential lift argument; on its physical periodic cell its oscillation `3.3749` stays below even the `K=4/7` allowances, and the doubled-chart `10.88` is a non-periodic artefact. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E` and `V_eff^(s)` remain **OPEN**.

---

## 1. Setup and exact reduced Hamiltonian (inherited `QUOTE`/`PROVED`)

From report (`TORON_QUANTUM` §§1-3): on the principal spatial torus with constant spatial links `g_j = exp(i v_j . sigma)` near the identity, the constant-mode quantum mechanics on the 9-dimensional Lie-algebra chart `V = (v_1,v_2,v_3) in R^{3x3}` is
\[
  \widehat H_{\rm cl}(\beta) = -\frac{1}{4\beta}\Delta_V + \beta W(V),\qquad
  W(V)=\sum_{1\le i<j\le 3}|v_i\times v_j|^2 = \tfrac12\bigl[(\operatorname{Tr}G)^2-\operatorname{Tr}G^2\bigr]=e_2(G),
\]
with `G = V V^T`; physical wavefunctions are `SO(3)`-invariant (functions of `G`). Trial family:
`F_i(V) = P_i(G) e^{-a Tr G}`, `P_i` polynomials in the invariant power sums `p1 = Tr G`, `p2 = Tr G^2`, `p3 = Tr G^3`. Under `|F|^2 ∝ e^{-2a Tr G}`, `V` has 9 i.i.d. `N(0, sigma^2)` entries with `sigma^2=1/(4a)`, so `G` is real Wishart `W_3(3, sigma^2 I)`. For any `K`-dimensional subspace, Courant-Fischer and `H_cl>=0` give
\[
  \theta_{\rm cl}(\beta)=\sum_{j\ge1}e^{-E_j}\ \ge\ \sum_{j=1}^{K-1}e^{-\lambda_j}=:B_K(\beta,a),
\]
so `B_K > delta` proves failure of `(B°)` at `beta` (`PROVED` reduced model). For a bounded `SO(3)`-invariant added potential `U` of oscillation `Omega`, min-max gives failure whenever `Omega < log(B_K/delta)` (`QUOTE` report (0.13)); this is the "allowance" compared with `V_nz` below.

---

## 2. Fast exact moment engine and independent reproduction (new `PROVED` algebra + `NUMERICAL`)

### 2.1 Wishart generating function (`PROVED` exact rational/integer moments)

For symmetric `X`, `E[exp(Tr(XG))] = det(I-2X)^{-3/2}` (three independent Gaussian rows). Writing `u = Tr(2X) - e_2(2X) + det(2X)` and `(1-u)^{-3/2} = sum_n (2n+1)!!/(2^n n!) u^n`, `moments.py` computes the full 6-variable Taylor series through degree `D` using exact integer polynomial powers and extracts `E[G^gamma] = 2^{-(gamma_01+gamma_02+gamma_12)} gamma! c_gamma`; expanding `p1^A p2^B p3^C` gives exact integers `mu(A,B,C) = E[p1^A p2^B p3^C]` for `sigma=1` (102 triples through weight 12 in ~2 s; 147 through weight 14 in ~4 s; all denominators 1, max numerator 61 bits). Scaling: `E_sigma[p1^A p2^B p3^C] = sigma^{2(A+2B+3C)} mu(A,B,C)`.

Matrix elements in the 3-variable invariant basis are then tiny exact rational expressions (`ritz.py`):
- inner product `S_ij = E[P_i P_j]`;
- kinetic `K_ij = 4 E[Tr(A_i G A_j)]` where `A_i = alpha_i I + beta_i G + gamma_i G^2` with `alpha_i = dP_i/de1 - a P_i`, `beta_i = 2 dP_i/dp2`, `gamma_i = 3 dP_i/dp3`, and `Tr G^m` reduced via Newton identities from `p1,p2,p3`;
- potential `V_ij = E[P_i W P_j]`, `W = (1/2)(p1^2 - p2)`;
- `H_ij = K_ij/(4 beta) + beta V_ij`.

This avoids all 9-variable Wick pairings and reproduces report exactly:

| check (`beta,a,basis`) | independent value | report | status |
|---|---:|---:|---|
| `K=2` `{1,e1}`, `beta=1,a=1.1` | `(3.36930721, 5.77986635)` | same | PASS |
| `K=4` `{1,e1,p2,e1^2}`, `beta=1,a=1.2` | `B_4/delta=41.6018`, `Omega=3.7281` | `41.6018, 3.7281` | PASS |
| `K=7`, `beta=1,a=1.2` | `(3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116)`, `B_7/delta=52.8903`, `Omega=3.9682` | same | PASS |
| `K=4`, `beta=0.21,a=0.31` | `B_4/delta=1.1057` | `1.1057` | PASS |

### 2.2 Exact rational certification and scaling lemma (`PROVED`)

`certify.py` implements exact symmetric congruence inertia with 1x1/2x2 pivots over `Fraction`. `certify_bounds.py` builds exact `S,H`, verifies `S` positive definite (inertia `(K,0,0)`), finds rational upper bounds `u_j` with `neg(H-u_j S) >= j+1` (hence `lambda_j < u_j` by Sylvester/Courant-Fischer), and uses a rational Taylor upper bound on `e^{u_j}` (plus `delta < 1/8191`) to get a rigorous rational lower bound on `B_K/delta = sum_{j>=1}e^{-lambda_j}/delta`.

**Scaling lemma (`PROVED`, local chart R^9).** Under `V = c U`, `W(cU)=c^4 W(U)` and `Delta_V = c^{-2} Delta_U`. With `c = beta^{-1/3}`,
\[
  \widehat H_{\rm cl}(\beta;a) = \beta^{-1/3}\Bigl[-\tfrac14\Delta_U + W(U)\Bigr] \quad\text{on trial } F(U)=P(c^2 G_U)e^{-a c^2\,\mathrm{Tr}G_U},
\]
and every basis monomial `p1^A p2^B p3^C` has definite weighted degree `w=A+2B+3C`, so the monomial subspace maps to itself. Hence matrix-level generalized eigenvalues obey
\[
  \lambda_j(\beta,a) = \beta^{-1/3}\,\lambda_j(1,\,a\beta^{-2/3}),
\]
verified numerically to relative error `3.9e-10` at `K=16`, `beta=0.21`, `a=0.3663`. Consequently for fixed `a' = a beta^{-2/3}` every `B_K(beta,a) = sum_j e^{-beta^{-1/3} lambda_j(1,a')}` is strictly increasing in `beta` (all `lambda_j(1,a')>=0`), and optimizing over `a` preserves monotonicity. If `B_K(beta_0,a_0)>delta`, then for every `beta>=beta_0` choose `a(beta)=a_0 (beta/beta_0)^{2/3}`, giving `lambda_j(beta,a(beta))=(beta_0/beta)^{1/3}lambda_j(beta_0,a_0) <= lambda_j(beta_0,a_0)`, hence `B_K(beta,a(beta)) >= B_K(beta_0,a_0) > delta`. **This proves the all-`beta` statement from a single rational point.** The only caveat is the compact-quotient cutoff at small `beta` (report: local-chart certificate for `beta in [0.21,0.25)`, compact-domain certificate for `beta>=0.25`; we now extend the local-chart range down to `0.18`).

### 2.3 Certified rational points (`checks.py`, `cert_*.log`)

| rational point | basis | exact float `lambda_1` | certified `B_K/delta >` | log file |
|---|---|---:|---:|---|
| `beta=1, a=1` | `K=11` (weight<=4) | `5.116962` | `64.5001` | `checks.log` |
| `beta=1, a=1` | `K=16` (weight<=5) | `5.104141` | `67.4040` | `cert_1_16.log` |
| `beta=1, a=1` | `K=20` (weight<=6 subset) | `5.082198` | `70.8597` | `cert_1_20.log` |
| `beta=21/100, a=2/5` | `K=16` | `8.585086` | `1.689431` | `cert_021_16.log` |
| `beta=21/100, a=9/25` | `K=11` | `8.608866` | `1.629847` | `cert_021_11.log` |
| `beta=9/50=0.18, a=7/20` | `K=16` | `9.038131` | `1.061019` | `cert_018_16.log` |

Therefore, by the scaling lemma and exact rational certificates: **the full non-adiabatic constant-mode model fails `(B°)` for all `beta >= 0.18` on the local chart (rigorous; `K=16` certificate at `beta=9/50`), with in particular all `beta >= 0.21` certified by the `beta=21/100` point; and all `beta >= 0.25` on the compact quotient by report's cutoff bound** (`PROVED` local-chart reduced model / `PROVED-CONDITIONAL` transfer; actual Wilson `OPEN`).

---

## 3. Ritz `K=10-23` optimized tables and thresholds (`NUMERICAL`, `scan.py`)

Basis is nested: all monomials `p1^A p2^B p3^C` with weighted degree `A+2B+3C <= W`, lexicographic within each layer (`K` truncated to the requested count). `a` optimized by log-grid + golden section (`scan.py`, `best_a`); logs: `scan_beta1.json`, `scan_lowbeta.json`, `scan_midbeta.json`, `threshold.log`.

### 3.1 `beta=1` (principal crossover), optimized `a`

| K | weight W | `a_opt` | `B_K/delta` | `Omega_allow = log(B_K/delta)` | `lambda_1` |
|---:|---:|---:|---:|---:|---:|
| 4 | 2 | 1.2 (report) | 41.6018 | 3.7281 | 5.4550 |
| 7 | 3 | 1.2 (report) | 52.890 | 3.9682 | 5.2525 |
| 10 | 4 | 0.9875 | 63.6986 | 4.1542 | 5.1274 |
| 11 | 4 | 0.9820 | 64.5247 | 4.1670 | 5.1175 |
| 12 | 5 | 0.9879 | 64.5726 | 4.1678 | 5.1172 |
| 13 | 5 | 1.0551 | 65.1542 | 4.1768 | 5.1167 |
| 14 | 5 | 1.1328 | 66.1580 | 4.1920 | 5.1149 |
| 15 | 5 | 1.0846 | 67.1420 | 4.2068 | 5.1064 |
| 16 | 5 | 1.0366 | 67.4300 | 4.2111 | 5.1038 |
| 17 | 6 | 1.0395 | 67.4492 | 4.2114 | 5.1036 |
| 18 | 6 | 0.9630 | 70.0063 | 4.2486 | 5.0868 |
| 19 | 6 | 1.0424 | 70.6601 | 4.2579 | 5.0844 |
| 20 | 6 | 1.0034 | 70.8644 | 4.2608 | 5.0822 |
| 23 | 6 | 0.9701 | 71.6788 | 4.2722 | 5.0784 |

(`K=17,19` from `scan_beta1b.json`; `K=23` from `scan_test.json`; entries are nested-subspace values, so monotone increase is expected and observed up to tiny optimization noise; `K=17` adds `q3^2` first and gains little, while `K=18` adds `q2^3`.)

### 3.2 Optimized `a` near threshold and at other `beta`

| beta | K=7 `B/delta` (Omega) | K=11 `B/delta` (Omega) | K=16 `B/delta` (Omega) | K=20 `B/delta` (Omega) |
|---:|---:|---:|---:|---:|
| 0.18 | 0.7881 (-0.2381) | 1.0240 (0.0237) | 1.0611 (0.0593) | 1.1172 (0.1108) |
| 0.19 | 0.9333 (-0.0691) | 1.2087 (0.1895) | 1.2524 (0.2251) | 1.3184 (0.2764) |
| 0.21 | 1.2667 (0.2364) | 1.6310 (0.4892) | 1.6902 (0.5248) | 1.7785 (0.5757) |
| 0.50 | - | 15.4619 (2.7384) | 16.0724 (2.7771) | 16.8855 (2.8265) |
| 2.00 | - | 209.7354 (5.3458) | 220.9438 (5.3979) | 232.5121 (5.4489) |
| 10.0 | - | 1625.2732 (7.3934) | 1763.2336 (7.4749) | 1871.3204 (7.5344) |

Variational thresholds (`threshold.log`, bisection on `max_a B_K(beta,a)/delta = 1`):
- `K=7`: `beta_c^var ~ 0.19433`
- `K=11`: `beta_c^var ~ 0.17859`
- `K=16`: `beta_c^var ~ 0.17656`
- `K=23`: `beta_c^var ~ 0.17300`

So optimizing `a` and raising `K` moves the constant-mode lifting threshold from report's `~0.203` (K=4/5) / `0.21` bound down to `~0.173` (K=23 numerical), while the rigorous certified bound is `beta_c^var <= 0.18` (`K=16`) - i.e. the constant-mode model fails for all `beta >= 0.21` with a wide margin, and indeed for all `beta >= 0.18`.

---

## 4. `V_nz` chart oscillation resolution (`NUMERICAL` Ewald + `PROVED` chart structure)

`vnz.py` implements the independent `T=1` Ewald representation (same as report)
\[
  U_{1\ell}(d)=\sum_{m\ne0}\frac{(1-\cos 2\pi m\cdot d)(\pi^2|m|^2+1)e^{-\pi^2|m|^2}}{\pi^2|m|^4}
  -\sqrt{\pi}\sum_{n\in\mathbb Z^3}\bigl[g(|n+d|^2)-g(|n|^2)\bigr],
\]
`g(a)=2e^{-a}-2\sqrt{\pi a}\,\mathrm{erfc}(\sqrt a)`, with `d in R^3` (period 1; physical holonomy angle `alpha=pi d`). Reproduces all 8 earlier working reports reference values to `4.3e-10` (including `U_1l(1/2,1/2,1/2)=2.066494151`), satisfies `U(d+e_i)=U(d)` to `<1e-8`, `U(0)=0`, and `U(1,0,0)=0 != U(1/2,0,0)=1.605241`. Log: `vnz.log`.

`V_nz(d) := U_{1\ell}(d) - 2\pi|d|`:

| domain | `max V_nz` | `min V_nz` | oscillation | compare `Omega_allow(K=4..23) = 3.728..4.272` |
|---|---:|---:|---:|---|
| Weyl/centre cell `[0,1/2]^3` (grid N=12; corner exact) | `0` at `(0,0,0)` | `-3.374903942` at `(1/2,1/2,1/2)` (`=2.066494151-\sqrt3\pi`) | **3.374904** | below all `K=4..23` allowances |
| doubled chart `[0,1]^3` (`U` periodic, `-2\pi|d|` not) | `0` at `(0,0,0)` | `-10.882796185` at `(1,1,1)` (`=-2\sqrt3\pi`) | **10.882796** | above all `K=4..23` allowances |

Other `V_nz` values: `d=(1/2,1/2,1/4)` `-2.73165`; `d=(1/2,1/4,0)` `-1.75903`; `d=(1/4,0,0)` `-0.37546`; `d=(1,0,0)` `-2\pi=-6.28319`; `d=(1,1,0)` `-2\sqrt2\pi=-8.88577`.

**Resolution.**
1. On the physically periodic Weyl cell, `V_nz` oscillates by `3.374904`, below even the old `K=4` (`3.7281`) and `K=7` (`3.9682`) allowances, and still further below the new `K=10-23` allowances (`4.154-4.272`). This is consistent with failure of `H_cl + V_nz`, not an escape.
2. The chart `[0,1]^3` value `10.882796` is the same non-periodic doubled-cell number as the retracted report harmonic oscillation `2\sqrt3\pi` (`U_{1\ell}(1,1,1)=U_{1\ell}(0)=0`, since `d=(1,1,1)` is the trivial centre point); it must not be treated as a physical potential oscillation. earlier working reports/report upheld: physical Weyl-cell radius `sqrt(3) pi = 5.441398`, `2\sqrt3 pi` doubled-chart wrong.
3. Even on the Weyl cell, `V_nz` is defined only on the commuting holonomy torus (`v_1,v_2,v_3` collinear), not on the full 9D constant-mode chart; an `SO(3)`-invariant extension to non-commuting `V` is not canonically fixed by the commuting-slice values (the determinant at non-commuting constant links depends on products of non-commuting holonomies), and the subtraction `-2|alpha|` is the harmonic `n=0` piece already contained in `H_cl`. Hence the added-potential comparison with `V_nz` remains a `PROOF SKETCH WITH GAPS`/chart-level consistency statement (report F5), not a theorem; it is superseded as the load-bearing obstruction by the direct `H_cl` certified Ritz bounds in §§2-3. (For comparison, the full periodic one-loop `U_{1\ell}` itself has oscillation `2.066494`, also below all allowances.)

---

## 5. Reconciliation of report / report / report adjudications

| item | adjudication (upheld/verified here) | evidence |
|---|---|---|
| report factor-2 holonomy cell / `2\sqrt3\pi` | earlier working reports upheld over report: periodic Weyl cell has radius `sqrt3 pi=5.441398`, oscillation `2*sqrt3 pi=5.441398` for the local `n=0` term; `2sqrt3 pi=10.882796` is non-periodic doubled-chart artefact. Crossings of `sqrt3 pi` with `Omega_crit/Omega_crit^0`: `0.053345/0.213381`; old `0.462289/1.849156` retracted. | `checks.log`: `sqrt3*pi`, crossings reproduced; `U_1l` period-1 in `d`, corner `d=(1,1,1)` equals `d=0`. |
| report free-rotor threshold typo | earlier working reports/report F5: correct roots solve `theta=delta` (`beta_all*=0.0247291026`, `beta_0*=0.0989164105`), not `theta=c` (`0.0247289533`, `0.0989158134`); shift `1.493e-7`. | `checks.log` bisection. |
| report K=2/4/7 variational obstruction | Upheld. Independent moment engine reproduces `K=2` closed form, `K=4` (`41.60 delta`), `K=7` (`52.89 delta`, `lambda_1=5.2525<L=9.01085`). | §2-3; `checks.log`. |
| report Gaussian upper `10.887` -> `5.458` etc. | earlier working reports F5 accepted as quoted repair (not re-evaluated in this slot; local harmonic non-Gaussian bound uses corrected cell); variational obstruction independent of it. | `QUOTE` earlier working reports. |
| report glueball ratio / budget | earlier working reports: `3.8/0.55=6.909091`, not `2.09`; `Omega_glue(1)=2.352247` not `4.519955`; report budget `6.5864 -> 4.4187 < Omega_F=9.8595 < Omega_crit=12.0915`; conclusion survives. | `checks.log` values computed. |
| report §1.3 centre-twist caveat | report: false (coordinate-mixing); `U_1l` is `pi`-periodic in `alpha` (period 1 in `d`) and commutes with all centre twists, preserving flux grading. | `checks.log`: `U(d+e_i)=U(d)`, `U(0.5,0,0) != U(0)`. |
| single-cosine ceiling / seven-mode probe | report: single cosine oscillation <=6, must not extend ceiling to multi-harmonic; seven-mode `U=-sum_{n in {0,1}^3\0} cos(2 pi n.d)` has osc 10 (`7` at 0, `-3` at `(1/4,1/4,1/4)`). | `checks.log` seven-mode check. |
| report other items F1/F3/F4/F6 | E/FVC consumer-chain errata outside Opening 1; not re-audited here; read as referee-liaison context, no change to actual-Wilson `OPEN`. | `QUOTE` report. |
| report F5 / report R8 `V_nz` | Reconciled: `3.3749 < 3.7281/3.9682` correct on Weyl chart, now `3.3749 < 4.154..4.272` for `K=10-23`; but chart-dependent (`10.8828` on doubled chart) and no canonical full-9D extension -> heuristic only. | §4. |

---

## 6. External survey integration (from report) and required credits

`[internal archive]` (snapshot 2026-12-23 04:20Z; 97 PASS/0 FAIL) is a verified global external-progress survey; its executive table and §§4-5 show **no external 4D weak-coupling mass-gap proof, no controlled 4D Wilson holonomy potential at `beta_eff=O(1)`, and no closure of `E`, `(H1)`, `(H2)`, `P`, or the Opening 1 toron gap**. Its usable material for Opening 1 is methodological/comparative only:

- **Existence / statement fidelity (no gap input):** Shoal `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, README/KITP 4th statement expressly no uniqueness or mass gap); L. Alpöge & E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, do not copy; SU(2), subsequential, one observable, no gap); KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area-law Lean); `ColinBundschu/mass-gap` (Apache-2.0; finite-truncation Lean).
- **One-box / purity / conditional reductions (`CLAIMED`, all open seeds):** OpenAI Haldane gap (2026-09-24) and T. Grover arXiv:2611.07400 (finite-size purity criterion, arbitrary dimensions; spin-chain, not gauge); rStation papers #2/#4/#10/#11 (<https://rstation.ai/problems/yang_mills/papers/2/v1> etc.; AI-generated, no explicit licence, cite only; strong-coupling LSI windows `beta_W<9/56` etc.; gap `1.658/beta_0` at `1/450`); A. Francescato (Alberto Francescato) `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; 3D SU(2) directional purity seeds, not 4D); Smith Zenodo 24094979 (CC-BY-4.0); One Cube / Hexagon `2610.00341v7` (CC-BY-4.0; one averaged cube estimate open); v4 six-author Preprints `10.20944/preprints202611.1282.v4`; da Silva Jr Zenodo 25508176 (MIT); `arhancanli/yang-mills-mass-gap` (no licence, cite only; WIP threshold 0.058, internal AI referees only); Agience/Sessford v0.4.3 (code Apache-2.0, paper CC-BY-4.0); J. G. George Zenodo 23227070 (CC-BY-4.0); Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0). None supplies a 4D holonomy potential or flux gap; none is used as an estimate here.
- **3D/2D/strong-coupling context (not 4D input):** M. Goldstein & A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0): 3D abelian Higgs/scalar QED3 continuum+gap+Lean, not pure 4D YM; Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all `beta`); Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849 (SU(2) on `R^2 x T^2` 't Hooft flux, not `R^4`); Yi Yu Zenodo 25530047 (no licence, cite only; certified finite-`beta` SU(3) plaquette bounds); OpenAI Haldane/Grover purity packages.
- **Assessment:** all external analogues are 3D/2D, fixed-spacing strong coupling, conditional reductions with open seeds, or method templates (purity/one-box/tensor/TRG/Balaban-Lean). None changes the reduced-model obstruction or supplies actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, or `V_eff^(s)`; actual Wilson remains `OPEN`. Required credits listed here and in report §7; unlicensed items cited only, no files copied; OpenAI Apache-2.0 LICENSE/NOTICE kept with any reuse.

---

## 7. Files and reproducibility

All in `[redacted]/yang-mills/[internal archive]`:

| file | content / role |
|---|---|
| `REPORT.md` | this report |
| `checks.py`, `checks.log` | pure-stdlib consolidated deterministic checks; `PASS=35 FAIL=0`, ~24 s; reads no external files (uses local `moments.py`, `ritz.py`, `certify.py`, `certify_bounds.py`, `vnz.py`) |
| `moments.py` | exact 6-variable Taylor `det(I-2X)^{-3/2}` and integer invariant moment `mu(A,B,C)` (`python3 moments.py 12` ~2 s; `14` ~4 s) |
| `ritz.py` | exact/float invariant-basis Ritz matrices `S,H`, generalized Jacobi eigensolver, nested monomial bases |
| `vnz.py`, `vnz.log` | Ewald `U_1l`, `V_nz` Weyl/doubled chart values and grid scan |
| `certify.py` | exact rational symmetric inertia (1x1/2x2 congruence pivots); standalone eigenvalue certification test |
| `certify_bounds.py` | exact rational Ritz certification with rational `exp` lower bounds; `python3 certify_bounds.py beta_num beta_den a_num a_den W [K]` |
| `cert_1_16.log`, `cert_1_20.log`, `cert_021_16.log`, `cert_021_11.log`, `cert_018_16.log` | captured exact rational certificate logs |
| `scan.py`, `scan_beta1.json`, `scan_beta1b.json`, `scan_lowbeta.json`, `scan_midbeta.json`, `scan_test.json`, `threshold.log` | optimized-`a` Ritz tables `K=10-23`, thresholds, `scan.py table ...` / `scan.py threshold ...` reproducible |
| `time_eval.py`, `scale_check.py`, `cert_016_...` (where present) | timing / scaling diagnostics |

Run core checks:
```sh
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log     # PASS=35 FAIL=0, exit 0 (~24 s)
python3 vnz.py > vnz.log
python3 scan.py table 10,11,12,13,14,15,16,17,18,19,20 1.0 scan_beta1.json
```

**Limitations / OPEN.** All statements in §§1-4 are about the reduced constant-mode model `H_cl` (or its commuting-holonomy one-loop remainder) on the local chart with the quoted compact-cutoff caveat; none is an actual 4D SU(2) Wilson theorem. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, `S1_5`, the nonperturbative `V_eff^(s)` at `beta_eff=O(1)`, the singular-added-potential extension, and a controlled SO(3)-invariant non-commuting extension of `V_nz` remain **OPEN**. The `K=10-23` optimized values and thresholds are `NUMERICAL`; rigorous rational certificates are supplied for `K=11,16,20` at listed rational points. No breakthrough claim is made; no the public repository edits; public submission routed through `the release process/submit_public.py` to the integrator.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
