# report - P4 synthesis proof thread: exact truncation ceiling, certified 3D SU(2) threshold bracket, and truncation false-pass counterexample

**Slot:** report (Campaign C02, Proof/Breach 4) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All statements below are finite-box, exact-testbed, or proof-architecture results; the actual 4D SU(2) Wilson continuum trace target `X_cont <= 1/8192` remains `OPEN`.

## 0. Verdict at a glance

1. **`PROVED` - exact truncation-ceiling monotonicity theorem.** On the 4D SU(2) spatial `(1,1,1)` Wilson slice, the report norm-tail relative radius is exactly
   `rho_N(beta) = delta_N / ||T||_up = 2 sqrt(r_N) + r_N`, `r_N = c_{N+1}/c_0 = I_{N+2}(beta)/I_1(beta)`.
   For every fixed `N>=1`, `rho_N(beta)` is strictly increasing in `beta in (0,infty)` from `0` to `4`; for every fixed `beta>0` it is strictly decreasing in `N` to `0`. Hence for any `eps in (0,4)` and fixed `N` there is a finite `beta_N(eps)` with `rho_N > eps` for all `beta > beta_N(eps)`; equivalently `N_min(beta,eps) -> infty` as `beta -> infty`. This proves the fixed-cutoff uniform norm-tail ceiling and its exact sharp constant `4` (`PROVED`; exact rational Bessel certificates in `src/ceiling_exact.py`, log `logs/ceiling_exact.log`).
2. **`EXACT/CERTIFIED` new computation - certified threshold bracket for the exact 3D SU(2) single-plaquette testbed.** Using the exact rational CG matrices `M_K` (credit report) and exact Fraction interval arithmetic (no float enters an endpoint), the spatial `(1,1)` 2+1D SU(2) Wilson testbed has `X(1) < c=1/8192` at `beta = 41/168000`, and `X(1) > c` at `beta = 11/44800`. Thus the fixed 3D SU(2) box passes only in a deep strong-coupling window and has a certified root bracket
   `beta_*^{3D SU(2)} in (41/168000, 11/44800) = (0.0002440476..., 0.0002455357...)`,
   width `1/672000 = 1.488e-6` (relative ~`0.3%`). Explicit exact rational endpoints: at `41/168000`, `X(1) in [1.214858e-4, 1.220362e-4] < 1.220703125e-4`; at `11/44800`, `X(1) in [1.222250e-4, 1.227804e-4] > 1.220703125e-4` (`logs/threshold_bisect.log`, `logs/threshold_bracket.json`). This upgrades report's `NUMERICAL` crossing to a certified bracket.
3. **`COUNTEREXAMPLE` - finite truncation false-pass in the exact Wilson-form class.** Let `T = D^{1/2} K D^{1/2}` with `K = I_3` (the `beta=0` positive Wilson multiplication kernel), `D = diag(1, 1/10240, 1/11000)`. With `P_N` the first `N` coordinates,
   `X_2 = log(1+1/10240) < 1/10240 < c`, while `X_3 = log(1+1/10240+1/11000) > c`.
   Exact rational proof: `log(1+x) <= x` gives `X_2 < 1/10240 < 1/8192`; `log(1+x) >= x-x^2/2` at `x = 531/2816000` gives `X_3 >= 1.885475624e-4 > 1.220703125e-4`. Hence a finite-cutoff `X_N <= c` does not upper-bound the full operator trace (dangerous direction); truncation requires an explicit tail certificate (`logs/counterexample_trunc.log`, `FALSE_PASS_CERTIFIED`).
4. **Synthesis of the campaign objective (`PROVED` finite-box impossibility chain; actual target `OPEN`).** Combining the exact monotone ceiling theorem, the certified 3D SU(2) threshold bracket (exact, unconditional), the exact 4D Z2 `(2x2x2)` threshold bracket `beta*_1 in (0.003174605841, 0.003200002731)` and `X(1) >> c` at crossover (report/027, independently audited), and the 4D `(1,1,1)` full-operator lower bounds `X_full(1) > 319 c` at `beta=0.05` (`PROVED-CONDITIONAL` on exact truncated entries; report/025):
   - no fixed small box passes `X <= 1/8192` at crossover `beta_eff=O(1)`;
   - for fixed box the norm-tail cutoff ceiling is finite at each fixed `beta` but diverges as `beta -> infty`: exact certified table `N_min(beta,1e-4) = 4,4,5,5,6,8,10,28` at `beta = 0.05,0.1,0.2,0.3,0.5,1,2,20`, and critical bracket `beta_2(1e-4) in (0.00782113,0.00791650)` (for `eps=1e-4`, `rho_2(beta)<=1e-4` only below that coupling; exact rational table in `logs/ceiling_exact.log`);
   - the obstruction is the fixed-box exact trace floor (wrapping geometry), not the rank cutoff; any actual-Wilson proof needs growing boxes and the still-`OPEN` uniform-in-`N` spectral input `(U1)/(U2)` (`E`/Smith route remains `OPEN`).

## 1. Exact truncation ceiling theorem

Setting (`QUOTE` earlier working reports, re-derived): on spatial `(1,1,1)` links `U,V,W`,
`T = D^{1/2} K D^{1/2}`, `D = diag(prod_i c_{n_i})`, `c_n(beta)=2 I_{n+1}(beta)/beta`, `K=omega([U,V])omega([V,W])omega([W,U])`, `||K||<=e^{3 beta}`, `c_0>=c_1>=...>0`. With `P_N` projection `n_i<=N` and `Q_N=I-P_N`,
`eta_N = ||D^{1/2} Q_N|| = sqrt(c_{N+1} c_0^2)`, `||D^{1/2} P_N|| = c_0^{3/2}`, `||T|| <= e^{3 beta} c_0^3`,
`delta_N = ||T - P_N T P_N|| <= e^{3 beta}(2 c_0^{3/2} eta_N + eta_N^2)`.
Hence
`delta_N / (e^{3 beta} c_0^3) = 2 sqrt(c_{N+1}/c_0) + c_{N+1}/c_0 = 2 sqrt(r_N) + r_N =: rho_N(beta)`,
since `c_{N+1}/c_0 = I_{N+2}(beta)/I_1(beta)`.

**Lemma 1.1 (monotonicity, PROVED).** For `nu=N+2>=2`, write `z=beta^2/4`
`I_nu(beta)/I_1(beta) = (beta/2)^{nu-1} [sum_{k>=0} a_k z^k]/[sum_{k>=0} b_k z^k]`,
`a_k=1/(k!(nu+k)!)`, `b_k=1/(k!(k+1)!)`. Then `a_k/b_k=(k+1)!/(nu+k)!` is strictly decreasing in `k`. Therefore the ratio of the two positive power series has nonnegative derivative in `z`: pairing terms `i<j` in the numerator of the derivative gives `(j-i)(a_i b_j - a_j b_i) >= 0` with strict inequality on the first nonzero pair. Multiplying by `(beta/2)^{nu-1}` proves `r_N(beta)` strictly increasing in `beta>0`. Its limits are `0` at `beta->0+` and `1` at `beta->infty` (standard Laplace/Bessel asymptotic `I_n(beta)~e^beta/sqrt(2 pi beta)`; equivalently the series formula above is dominated by the `k=0` term as `beta->0`, and by the integral representation `(1/pi) int_0^pi e^{beta cos theta} cos(n theta) d theta` localized at `theta=0` as `beta->infty`). Thus `rho_N` increases from `0` to `4`. For fixed `beta`, `r_N` decreases strictly to `0` because `c_n(beta) -> 0` as `n->infty`; hence `rho_N -> 0`.

**Corollary 1.2 (exact ceiling).** For fixed `beta>0`, `sup_N rho_N(beta) = rho_1(beta) < 4`, and `N_min(beta,eps)` is finite for every `eps>0`; for fixed `N`, `rho_N(beta)` crosses every `eps in (0,4)` once, with `beta_N(eps) < infty`. Thus no fixed `N` is uniform on `beta_eff=O(1)` or along weak-coupling tuning; `N_min(beta,eps)->infty` as `beta->infty`. This is exact, not a norm-only artifact: report proved both constants in `delta_N` are sharp in the class `0<=K<=e^{3 beta} I`.

## 2. Certified 3D SU(2) threshold bracket (`EXACT/CERTIFIED`)

Model (report): 2+1D SU(2) Wilson on spatial torus `(1,1)`, `T=D^{1/2} K D^{1/2}`, `K=omega([U,V])`, gauge-invariant basis `|n,m,J>`, `0<=n,m<=N`, exact rational `M_K` for `N=2, K<=10`; link-tail `delta_N=e^{beta}(2 c_0 eta_N+eta_N^2)`, `eta_N=sqrt(c_{N+1}c_0)`, character tail `rho_K`; exact Fraction interval endpoints from `cert3d.py` with 60-digit outward Decimal logs and 10^-60 rational square-root brackets. `X(1)=log Tr T-log lambda_max(T)`.

Using `src/threshold3d.py` (`certify_exact(2,beta,10)`), exact certificates:
- `beta=41/168000`: `Tr T in [1.000311? ...]`, `lambda_max(T) in [1.000106...,1.000106...]`, `delta=5.18e-7`; `X(1) in [1.214858267124e-4, 1.220362170427e-4]`; upper endpoint `< c=1/8192=1.220703125e-4` → `PASS` (`X(1)<c`).
- `beta=11/44800`: `X(1) in [1.222249837554e-4, 1.227804164302e-4]`; lower endpoint `> c` → `FAIL` (`X(1)>c`).
- `beta=47/192000` is `MIXED` (`X in [1.218554e-4,1.224083e-4]` contains `c`).
By continuity of the simple Perron eigenvalue of this positive trace-class operator (and the exact sign change; or simply the two independent certified inequalities at the rational endpoints), `beta_*^{3D SU(2)} in (41/168000, 11/44800)`. Width `= 1/672000`. This is a fully certified finite-box threshold bracket for an exact SU(2) Wilson testbed, with no floating point in the inequalities.

All exact endpoint rationals are in `logs/threshold_bracket.json`; the bisection trace is `logs/threshold_bisect.log`.

## 3. False-pass truncation counterexample (`COUNTEREXAMPLE`)

Take `D=diag(1, d1, d2)` with `d1=1/10240`, `d2=1/11000` (descending `1>d1>d2>0`) and `K=I_3` (positive kernel, equals the `beta=0` Wilson plaquette weight). Then `T=D`, and the `N=2` compression is `diag(1,d1)` while full `N=3` is `diag(1,d1,d2)`:
`X_2 = log(1+d1) < d1 = 1/10240 < 1/8192 = c` (`log(1+x)<=x`).
`X_3 = log(1+d1+d2)`. With `x=d1+d2=531/2816000`, `log(1+x) >= x - x^2/2 = 1.88547562465...e-4 > c`.
Hence `X_2 <= c < X_3`: a finite character cutoff can produce a passing truncated trace while the untruncated operator fails. This complements report's non-monotone example (`X_2>X_3`) and proves that no argument using only positivity of `K` and a bare truncated trace can certify `X<=c`; an explicit tail/operator certificate is mandatory. (Exact proof in `src/counterexample_trunc.py`; `logs/counterexample_trunc.log` prints `FALSE_PASS_CERTIFIED`.)

## 4. Synthesis and consumer bridge

Combining compatible lemmas into the shortest rigorous chain toward the C02 objective:

1. **Exact ceiling (this slot):** `rho_N(beta)=2 sqrt(I_{N+2}/I_1)+I_{N+2}/I_1`, strictly increasing from `0` to `4` in `beta`, decreasing to `0` in `N`; fixed-cutoff uniformity fails as `beta->infty`.
2. **Fixed-box exact failure on certified testbeds:**
   - exact 3D SU(2) spatial `(1,1)`: certified `X(1)>c` for all `beta >= 11/44800` tested at `N=2` (including `beta=0.05..1` from report; certified threshold bracket above);
   - exact 4D Z2 `(2x2x2)` spatial torus (toy gauge model): certified `X(1) in [0.6249991,0.625000] = [5120 c,...]` at `beta=0.20067`, `2.995 = 24537 c` at `beta=0.44031`, `X(1)>c` window only below certified bracket `beta*_1 in (0.003174605841, 0.003200002731)` (report/027);
   - exact 4D SU(2) `(1,1,1)` slice: full-operator lower bounds `X_full(1)>319c` at `beta=0.05`, `>661c` at `0.1`, `>1408c` at `0.2`, `>2215c` at `0.3`, `>3736c` at `0.5` (`PROVED-CONDITIONAL` on exact truncated entries; report/025; quadrature audit report shows the qualitative conclusion is robust but the printed report widths understate documented quadrature differences, so these remain conditional).
3. **Truncation is not a certificate:** false-pass counterexample above; plus the truncation tail can be made arbitrarily small at fixed `beta` by raising `N` (`N_min(beta,eps)` table) but cannot change the fixed-box trace floor.
4. **Conclusion / exact obstruction (`PROVED` for the finite-box route; actual target `OPEN`):** no fixed finite box with any fixed character cutoff can deliver a uniform `X_cont <= 1/8192` proof at `beta_eff=O(1)`. A principal-box proof must combine growing boxes with an additional uniform-in-cutoff/volume input; in the existing dependency graph this is the open `(U1)/(U2)`/Smith-`E`/`(B_tun)` input. The actual 4D SU(2) Wilson continuum target remains **`OPEN`**; no Clay / mass-gap claim is made.

## 5. Files and reproduction

- `src/threshold3d.py` - exact Fraction interval certificate for the 3D SU(2) threshold bracket; imports `src/cert3d.py` and `src/run_cert.py` (copied/credited report) and `mk_N2_K10.json` (exact rational `M_K` table, report).
- `src/ceiling_exact.py` - exact rational Bessel bounds, `N_min(beta,eps)` table, monotonicity check, critical `beta_N(eps)` brackets; log `logs/ceiling_exact.log`.
- `src/counterexample_trunc.py` - exact rational false-pass proof; log `logs/counterexample_trunc.log`.
- `logs/threshold_bisect.log`, `logs/threshold_bracket.json`, `logs/test_4000.log` - certificate records.
- Reproduce: `cd the working archive && python3 threshold3d.py one 41/168000 2 10`; `python3 threshold3d.py bisect 1/4200 1/4000 2`; `python3 counterexample_trunc.py`; `python3 ceiling_exact.py`. Pure Python 3 stdlib; no third-party packages; no writes outside `the working archive`.

## 6. Labels / open items

- `PROVED`: Lemma 1.1 monotonicity/limits, Corollary 1.2 exact ceiling; exact false-pass inequalities.
- `EXACT/CERTIFIED`: 3D SU(2) threshold bracket `(41/168000, 11/44800)`; exact 4D Z2 bracket quoted from report/027 (independent audit by report).
- `PROVED-CONDITIONAL`: 4D `(1,1,1)` full-operator lower bounds `X_full(1)>319c..3736c` conditional on exact truncated matrix entries (earlier working reports/025); quadrature certification of those entries remains `OPEN`.
- `COUNTEREXAMPLE`: finite truncation false-pass (`D=diag(1,1/10240,1/11000)`, `K=I_3`).
- `OPEN`: actual 4D SU(2) Wilson fixed-box continuum trace `X_cont <= 1/8192` and uniform-in-`N` input `(U1)/(U2)`; exact interval evaluation of the 4D `(1,1,1)` truncated matrix entries; larger-box extension of the exact 3D SU(2) and 4D Z2 brackets.

External credits: no new external source used beyond report verified external survey and report/024/025/027 internal reports; external claims remain adjacent/unrefereed and are not inputs to any theorem above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
