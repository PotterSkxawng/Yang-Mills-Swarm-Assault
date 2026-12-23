# Sharp PSD compression bound and certified fixed-box trace brackets on the 4D SU(2) 1^3 Wilson slice at beta = 1.5, 2.0

**Scope:** fixed-box transfer spectrum and trace at crossover; exact rational tail intervals; truncation ceilings; 2+1D/3D comparator calibration. All finite-slice data are the spatial `1^3` torus SU(2) Wilson transfer slice with link labels `n_i <= 4` (1359 states; sector dimensions `285,192,192,192,134,134,134,96`). No continuum or principal-box claim is made.

## 0. Verdict card

| # | Result | Label |
|---:|---|---|
| 1 | Actual 4D SU(2) Wilson principal moving-box trace `X_N(s) <= 1/8192` at crossover | `OPEN` |
| 2 | Sharp PSD compression lemma: for every positive operator `T` and orthogonal projection `P`, `lambda_k(T) <= lambda_k(PTP) + ||QTQ||` for all `k` (top version `lambda_max(T) <= lambda_max(PTP)+||QTQ||`), strictly sharper than `(sqrt(lambda_P)+sqrt(mu))^2` | `PROVED` |
| 3 | Rebuilt N6-grid (`6,6,12,6`), `nmax=4` full-operator brackets at `beta=2`: `Delta_flux in [0.375680604, 0.396639402]`, `Delta_0 in [1.630582599, 1.641783584]`, `theta_1^hi=8.900262`, `theta_2^hi=3.188458`; at `beta=1.5`: `Delta_flux in [0.642275990, 0.647332790]`, `Delta_0 in [2.098417748, 2.100861276]`, `theta_1^hi=4.779550`, `theta_2^hi=1.222983` | `PROVED-CONDITIONAL` on exact stored truncated matrix entries |
| 4 | Sector gap bracket target met at `beta=2`: `Delta_flux^lo = 0.375680604 >= 0.35` (margin `0.025681`); prior square-root-bracket value `0.134535` reproduced on the same data | `PROVED` lemma + `PROVED-CONDITIONAL` data |
| 5 | All-time trace ceiling: `T_cert(beta=2)=30` (was `78`), `T_cert(beta=1.5)=17` (was `20`); `T=29` fails and `T=30` holds at `beta=2`, with explicit margin (upper bound `8.62e-5 < delta=1.2207776e-4`); `T_cert` is defined by the all-`T` corollary `theta_T <= e^{-(T-k)Delta_min^lo} theta_k^hi` | `PROVED-CONDITIONAL` on exact truncated entries |
| 6 | Quadrature-grid mismatch fixed: prior certified brackets at `beta=1.5,2.0` were built on the `N5`/`q5` grid while the production spectra at those couplings are `N6`/`q6`; both grids are rebuilt and compared here | `PROVED` audit / `NUMERICAL` quadrature; exact interval quadrature `OPEN` |
| 7 | Exact truncation ceiling at `beta=2`: relative operator-norm tail radius `rho_N=2 sqrt(r_N)+r_N` with `r_N=I_{N+2}(2)/I_1(2)` is `0.865169, 0.389059, 0.163368, 0.064441, 0.023909, 0.008363, 0.002769, 0.000871, 0.000262, 0.000075` for `N=1..10`; `N_min(2;1%,0.1%,0.01%)=(6,8,10)`; fixed-`N` saturation `rho_N -> 4` as `beta -> infinity` | exact `PROVED`; `beta_cert` crossings `NUMERICAL` |
| 8 | Purity/trace consolidation re-verified: `M_inf=1-e^{-2c}=0.000244110825103...<1/4096`, `>1/4097`, `<1/450` (ratio `9.1033`); `M_1=0.000244095925760...>1/4097`; `G(1/450)=2log(15+4 sqrt(14))=6.800168828227...<L=9.010852311502...` | `PROVED` exact arithmetic |
| 9 | 2+1D Z2, 3+1D Z2 and 3D Z2 finite-box comparators summarized (all far above `c` at crossover; finite-toy obstructions only, no 4D input) | `TOY` / `NUMERICAL` / `EXACT` finite testbed |

## 1. Sharp PSD compression lemma (`PROVED`)

**Lemma 1.1.** Let `T >= 0` be a bounded positive self-adjoint operator on a Hilbert space `H = P H oplus Q H`, `P` an orthogonal projection, `Q=1-P`. Then for every `k >= 1`,
\[
\lambda_k(T) \le \lambda_k(PTP) + \|QTQ\|,
\]
and in particular `lambda_max(T) <= lambda_max(PTP) + ||QTQ||` (with `||QTQ|| = lambda_max(QTQ)`). Both inequalities hold with eigenvalue multiplicities counted from the top.

**Proof.** Write `T = T^{1/2}(P+Q)T^{1/2} = T^{1/2}PT^{1/2} + T^{1/2}QT^{1/2}`. Both summands are positive. The nonzero spectra of `T^{1/2}PT^{1/2} = (T^{1/2}P)(T^{1/2}P)^*` and `(PT^{1/2})(PT^{1/2})^* = PTP` coincide (standard `AA^*`/`A^*A` nonzero-spectrum identity), so `lambda_k(T^{1/2}PT^{1/2}) = lambda_k(PTP)` for every `k` when eigenvalues are listed decreasingly with zero padding. Likewise `||T^{1/2}QT^{1/2}|| = ||QTQ||`. Weyl's inequality for the sum of two positive operators gives `lambda_k(T^{1/2}PT^{1/2}+T^{1/2}QT^{1/2}) <= lambda_k(T^{1/2}PT^{1/2}) + lambda_1(T^{1/2}QT^{1/2})`, which is the claim. The top version also follows from `||A+B|| <= ||A||+||B||` for positive `A,B`. QED.

**Strict improvement over the prior square-root bracket.** The earlier fixed-box certificate used the min-max/block bound `lambda_max(T) <= (sqrt(lambda_P)+sqrt(mu))^2 = lambda_P + mu + 2 sqrt(lambda_P mu)` whenever `lambda_P >= lambda_max(PTP)` and `mu >= ||QTQ||`. Lemma 1.1 removes the cross term `2 sqrt(lambda_P mu)`. The difference is not cosmetic: for `T = [[1,1],[1,1]]` on `P oplus Q` with `dim P = dim Q = 1`, `lambda_P = mu = 1`, `lambda_max(T)=2 = lambda_P + mu`, while the square-root bound gives `4`. Here `C = PTQ` saturates the PSD Cauchy-Schwarz relation and the cross term is pure over-counting. The square-root bound was valid, not false; Lemma 1.1 strictly dominates it.

**Transfer-operator corollary (`PROVED`).** For the `1^3` Wilson slice `T = D_c^{1/2} K D_c^{1/2}`, where `D_c` is diagonal in the electric basis with entries `prod_i c_{n_i}`, `c_n = 2 I_{n+1}(beta)/beta`, and `0 < K <= e^{3 beta} I` (multiplication by three plaquette weights `W(U,V)W(V,W)W(W,U) <= e^{3 beta}`), let `P_e` project onto link labels `n_i <= nmax` in flux sector `e in Z_2^3` and `Q_e=1-P_e`. Then
\[
\lambda_e^P \le \lambda_e^F \le \lambda_e^P + \min(\mu_e,\delta_e),
\]
with
\[
\mu_e = e^{3\beta}\max_{i=1,2,3}\Bigl[c_{n_i^{\rm next}(e_i)}\prod_{j\ne i} c_{e_j}\Bigr],\qquad
\delta_e = e^{3\beta}\,\mathrm{Tr}(Q_e D_c),
\]
where `n_i^next(e_i)` is the smallest integer `> nmax` of parity `e_i`. The first bound is the operator bound `||Q_e T_e Q_e|| <= e^{3 beta} max_{a in Q_e} D_a = mu_e` (using `c_n` decreasing and the fact that the maximum is attained at a single minimal exceedance, verified here for `nmax=4`, all sectors, `beta in {1.5,2}`); the second is `||Q_e T_e Q_e|| <= Tr(Q_e T_e) <= e^{3 beta} Tr(Q_e D_c)`. Consequently
\[
-\log\frac{\lambda_e^P+\min(\mu_e,\delta_e)}{\lambda_0^P}\ \le\ \Delta_e^F\ \le\ -\log\frac{\lambda_e^P}{\lambda_0^P+\min(\mu_0,\delta_0)} ,
\]
where `Delta_e = -log(lambda_e^F/lambda_0^F)`. We take the minimum over the seven nonzero flux sectors for `Delta_flux^lo`; the neutral gap `Delta_0` is the same formula using the second eigenvalue in the vacuum sector `e=0`.

## 2. Certified brackets at `beta=1.5` and `beta=2.0` (`PROVED-CONDITIONAL` on stored truncated entries)

**Data and independent rerun.** Full spectra at `beta=1.5, 2.0` were regenerated by compiling the fixed-box diagonalizer and running it on the stored real raw `K` matrix file from the prior production (`nmax=4`, grid `(Nt,Nu,Nphi,Nc)=(6,6,12,6)`, file `raw_n4_q66126_b15_b20`). Runtime 23.7 s; raw eigenvalues per sector and traces `t1P=sum lambda`, `t2P=sum lambda^2` are recorded in `tables/slice_extract.csv`. Sector top eigenvalues at `beta=2`: vacuum `125.485210347`, flux `{(1,0,0),(0,1,0),(0,0,1)} = (84.552623457, 84.540761191, 84.540761191)`, `{(1,1,0),(1,0,1),(0,1,1)} = (55.119602983, 55.119602983, 55.117807867)`, `(1,1,1)=34.302278418`. The small `~0.014%` cubic-symmetry spread among the three single-wrap sectors is a quadrature artifact; we take the maximum member (`84.552623457`) for a conservative lower gap bound.

**Exact interval arithmetic.** All Bessel values are enclosed by integer-scaled (`10^60`) intervals from the positive power series `I_n(beta)=sum_k (beta/2)^{n+2k}/(k!(n+k)!)` with a geometric tail bound; `e^{3 beta}` is enclosed the same way. `tau_e` uses exact `delta_e`-like truncated sum to `NM=16` plus the union-bound remainder to `NTOP=32`; the resulting `delta_total = sum_e e^{3 beta} tau_e = 41.795119309` matches the prior double-precision `41.8` to its printed precision. Eigenvalue inputs are padded by `+-1e-10` relative in all certificate arithmetic; this covers diagonalizer rounding but not quadrature error.

| `beta` | `lambda_0^P` | `lambda_flux^P` (max over fluxes) | `mu_flux` | `mu_0` | `Delta_flux^lo` old sqrt | `Delta_flux^lo` new PSD | `Delta_flux^hi` | `Delta_0^lo` | `theta_1^hi` | `theta_2^hi` | `T_cert` old -> new |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1.5 | 21.900743939 | 11.466783710 | 0.055059186 | 0.005840980 | 0.513069350 | **0.642275990** | 0.647332790 | 2.098417748 | 4.779549559 | 1.222982577 | 20 -> **17** |
| 2.0 | 125.485210347 | 84.552623457 | 1.633337788 | 0.229294905 | 0.134535103 | **0.375680604** | 0.396639402 | 1.630582599 | 8.900261953 | 3.188458194 | 78 -> **30** |

The old square-root column is computed on the same N6 raw spectra, and reproduces the previously reported `0.1343` and `T_cert=78` at `beta=2`. The new PSD-bracket gap lower bounds are `0.375680604` (`beta=2`; target `>=0.35`, margin `0.025681`) and `0.642275990` (`beta=1.5`). At `beta=2` the new gap bracket is `[0.375681, 0.396639]`, containing the numerical normalized gap `0.3948`; at `beta=1.5`, `[0.642276, 0.647333]`, containing `0.6471`.

**All-`T` trace ceiling.** For any nonnegative transfer spectrum with normalized excited ratios `r_j`, `theta_T=sum_{j>=1} r_j^T`, `r_1=e^{-Delta_min}` (all excited states), and `1 <= k <= T`, `theta_T = sum_j r_j^k r_j^{T-k} <= r_1^{T-k} theta_k <= e^{-(T-k)Delta_min^lo} theta_k^hi`. Thus `X_T=log(1+theta_T) <= c=1/8192` is certified whenever `e^{-(T-k)Delta_min^lo} theta_k^hi <= delta := e^c-1`. Using `Delta_min^lo = min(Delta_flux^lo, Delta_0^lo)` and `k in {1,2}`:
- `beta=2`: `k=2,T=30` gives upper bound `theta_30 <= 3.188458194 * exp(-28*0.375680604) = 8.62e-5 < delta = 1.2207776338e-4`; `T=29` gives `1.233e-4 > delta`, so this bound is tight at `T_cert=30`. (`k=1` gives `31`.) The numerical truncated `T_min` is `26`; the full-operator `nmax=4`-certified ceiling improves from `78` to `30`.
- `beta=1.5`: `k=2,T=17` gives `1.222982577 * exp(-15*0.642275990) = 8.01e-5 < delta`; `T=16` gives `1.52e-4 > delta`, so `T_cert(2)=17` (`k=1` gives `18`), improving `20 -> 17` (numerical `T_min=16`).

The `theta_k^hi` brackets come from the trace-tail lemma `0 <= Tr T - Tr(PTP) <= e^{3 beta} tau`, `0 <= Tr T^2 - Tr(PTP)^2 <= 2 e^{3 beta} tau Tr(PTP) + (e^{3 beta} tau)^2` summed over the eight sectors, then normalized by `lambda_0^F in [lambda_0^P, lambda_0^P+mu_0]`. At `beta=2`, `delta_total=41.795` is large but contributes only `~` few percent to `t2`; the new `theta_2^hi=3.188458` is slightly wider than the prior `N5`-grid value `3.168604`.

### 2.1 Quadrature-grid mismatch fix and audit

The prior certified CSV row at `beta=2` has grid tag `N5` (order `(5,5,10,5)`) because the eigenvalue loader preferred the shared `N5` files for couplings where only `N5` existed in that directory, while the production spectra used at `beta=1.5,2.0` are `N6`/`q6`. Rebuilding the certificate directly on the `N6` raw spectra changes:
- old square-root `Delta_flux^lo`: `0.134315 -> 0.134535` (`+0.16%`);
- `theta_2^hi`: `3.168604 -> 3.188458` (`+0.63%`);
- `theta_1^hi`: `8.784924 -> 8.900262` (`+1.3%`);
- `Delta_0^lo`: `1.495530 -> 1.630583` (the larger change comes from the sharpened PSD bound; see table).
The prior `q5 -> q6` shifts reported by the production study are `X_1: 2.24549 -> 2.25834` (`+0.57%`) and `Delta_flux: 0.39738 -> 0.39481` (`-0.65%`) at `beta=2`; the `q6 -> q8` shifts are smaller (`-0.043%` in `X_1` at `beta=1`). The new gap margin `0.02568` above `0.35` is an order of magnitude above these quadrature shifts, and the PSD-bound improvement (`+0.241` at `beta=2`) dominates. Quadrature entries themselves remain floating-point and not interval-certified; exact interval quadrature is `OPEN`.

## 3. Truncation ceiling (`PROVED` identity; exact table at `beta=2`)

For the `1^3` slice, the relative operator-norm tail radius of the standard norm-tail certificate satisfies the exact identity
\[
\frac{\delta_N}{\|T\|_{\rm upper}}\ =\ \frac{e^{3\beta}(2c_0^{3/2}\eta_N+\eta_N^2)}{e^{3\beta}c_0^3}\ =\ 2\sqrt{r_N}+r_N =: \rho_N(\beta),\qquad r_N=\frac{c_{N+1}}{c_0}=\frac{I_{N+2}(\beta)}{I_1(\beta)}.
\]
Exact rational intervals at `beta=2` give:

| `N` | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `rho_N(2)` | 0.865169 | 0.389059 | 0.163368 | **0.064441** | 0.023909 | **0.008363** | 0.002769 | **0.000871** | 0.000262 | 0.000075 |

Thus `N_min(beta=2; 1%, 0.1%, 0.01%) = (6,8,10)`, and `N=4` (the production rank for the spectra above) has only `6.44%` relative operator-norm tail radius at `beta=2`, confirming that its gap bracket must come from the positive PSD compression lemma rather than from a small tail. `NUMERICAL` bisection gives the fixed-rank crossing `beta_cert(N,eta)` (largest `beta` with `rho_N <= eta`): for `eta=1%`, `beta_cert(2)=0.169`, `beta_cert(3)=0.470`, `beta_cert(4)=0.908`, `beta_cert(6)=2.116`, `beta_cert(8)=3.726`; for `eta=0.1%`, `(0.036, 0.148, 0.357, 1.053, 2.068)`. Since `r_N(beta) -> 1` as `beta -> infinity` for every fixed `N` (uniform Bessel asymptotics `I_n(beta) ~ e^beta/sqrt(2 pi beta)`), `rho_N -> 4 > 1`; no fixed rank gives a uniform tail certificate along the weak-coupling tuning. The truncation ceiling is therefore a moving-rank ceiling `N_min ~ (3/2) alpha_* beta + ...`, not a fixed finite `N`; fixed-box truncation at `nmax=4` is adequate at `beta=2` only for the rank-insensitive PSD gap bracket and the coarser `T_cert=30` trace ceiling, not for percent-level trace precision.

## 4. Purity-trace consolidation (`PROVED`, exact arithmetic re-verified)

For a positive trace-class transfer operator with simple Perron eigenvalue 1, excited weights `a_j`, `theta=sum a_j`, `Q=Z(2s)/Z(s)^2=(1+sum a_j^2)/(1+theta)^2`:
- `X(s)=log(1+theta) <= c=1/8192` (`theta<=delta=e^c-1`) implies `1-Q <= M_inf(delta) = 1-e^{-2c} = 0.000244110825102783... < 1/4096` (margin `2.98e-8` above `1/4097`, ratio `9.1033` below `1/450`); every finite rank obeys the same `M_inf`, but rank 1 attains `M_1(delta)=0.000244095925760449... > 1/4097=0.0002440810349...`, so `1-Q <= 1/4097` is strictly stronger than `X<=c` and cannot replace it.
- Sharp thermal-purity gap at `eps=1/450`: `1-Q<=1/450` implies `sE_1 >= G(1/450)=log(1/t)=2 log(15+4 sqrt(14)) = 6.800168828226679...` (attained by a rank-one positive kernel); at `eps=1/69`, `G=4.912600815607...`; at `1/4097`, `G=9.010913332378...`. Since `X<=c` already implies `sE_1 >= L=log(1/delta)=9.010852311502... > G(1/450)`, purity criteria add no stronger gap input than the one-box trace bound in this setting.

## 5. 2+1D / 3D testbed comparators (`TOY`, `NUMERICAL`, `EXACT` finite only)

These are finite-lattice comparators, not 4D SU(2) Wilson inputs or counterexamples:
- **2+1D Z2 exact rational transfer matrices** (spatial `2x2, 2x3, 2x4, 3x3, 4x4`): at the critical coupling `t=tanh(beta/2)=4/11` (`beta=0.76214`), exact sector-0 certified `X(2)` values are `0.962934 (2x2), 1.028905 (2x3), 1.04533 (2x4), 1.2044 (3x3), [1.508446,1.508728] (4x4)`, all `>> c`; the principal `N=2` box `4x4` passes `X(2)<c` only on the confined side (`t=1/10`, `beta=0.20067`: `X(2) in [5.52230e-5,5.52230e-5]`, passes) and fails at `beta=0.3` (`1.26e-3`) and above; `N=1 (2x2,T=1)` passes only at `beta <= 0.005524`. No `L`-uniform threshold exists across the phase transition.
- **3+1D Z2** spatial `2^3` torus (dim `2^17=131072`): exact rational/fixed-point certificates give `X(2) <= c` only below `beta* ~ 0.05653`; at `beta=0.05` `X(1)=0.03057, X(2)=7.50e-5<c`; at `beta=0.10` `X(2)=1.204e-3>c`; at `beta=0.3, 0.67` `X(1)=1.73, 2.15`. The 4D Z2 `2x2x2` box fails the one-box trace until a tiny threshold `beta*_1 in [0.0031893287,0.0031893307]`.
- **3D Z2 purity** at `s=1/2` (confined phase): `Q = 178183607887501277892602044417 / 2531620701526296007140599957345281 ~= 7.03832e-5`, `1-Q ~= 0.9999296`, failing Grover's `D=3` threshold `1/98` and exact `1/19` by factors `~19-100`; at `s=1/10`, `1-Q ~= 0.28213`.
Reading: finite-box trace/purity certificates fail robustly on the crossover/deconfined side in every exact toy, so lower-dimensional successes do not transfer to a fixed-box 4D SU(2) crossing; they calibrate only that the failure mechanism is finite-box size, not algorithm error.

## 6. Red-team audit and consumer bridge

- **Independent re-derivation:** `checks.py` (pure stdlib) reports **21 PASS / 0 FAIL**; it checks the PSD compression inequality on 60 seeded random PSD block matrices (`worst excess = -2.14e-2`), the exact `2x2` rank-one example, exact Bessel/tail interval arithmetic from the stored sector extract, old vs new brackets, `T_cert` minimality, and purity inequalities. Logs: `logs/checks.log`, `logs/certify_fast.log`, `logs/truncation_ceiling.log`, `logs/fullspec_n4_q6.log`; summary `logs/checks.json`.
- **Constant/quantifier audit:** `c=1/8192`, `delta=e^c-1=1.2207776338377108e-4`, `L=log(1/delta)=9.010852311502...`, `log(3/delta)=10.109464600...`; `T_cert` uses `delta`, not `c`. `Delta_flux^lo` takes the maximum flux-sector top (`84.552623457` at `beta=2`) and minimum sector gap lower bound, so the cubic quadrature spread cannot inflate it. The `mu_e` maximum uses verified `c_0>c_1>...>c_8` at `beta=1.5,2.0`; the `delta_e` trace tail is bounded by `NM=16` realistic parity restricted sums plus the union-bound remainder (`<2e-14` at `beta=2`).
- **Errata/corrections:** (i) the prior square-root eigenvalue bracket is valid but loose; Lemma 1.1 replaces it and raises `Delta_flux^lo(2)` from `0.134535` to `0.375681` and lowers `T_cert(2)` from `78` to `30` (`T_cert(1.5)`: `20 -> 17`). (ii) Prior `beta=1.5,2.0` certified brackets were built on the `N5`/`q5` grid while production spectra at those points use `N6`/`q6`; both are rebuilt here, with `q6` preferred (closer to `q8`). (iii) exact interval quadrature remains uncertified and is flagged `OPEN`; the bracket is conditional on the stored float matrix entries and the PSD lemma, not a certified interval enclosure of the quadrature.
- **Consumer bridge:** the immediate consumer is the fixed-box trace criterion `X_N(s)<=1/8192` on the moving principal box: our result supplies the first full-operator `1^3`-slice certificate at `beta=2` (`T=30`) and shows the fixed-rank truncation ceiling is not the obstruction; a principal-box theorem still needs the missing moving-box/UV inputs `(U1)/(U2)` and `(P)/(CTL)_s` (all `OPEN`). The `1^3` slice is a fixed-slice strong-coupling/finite-volume testbed, not a witness on the principal sequence.

## 7. Reproducibility

All code is pure Python 3 stdlib and deterministic; workroot files:
- `code/certify_slice_fast.py` (interval arithmetic and brackets; `python3 code/certify_slice_fast.py tables/n4_q6_b15_b20_raw.csv`);
- `code/baseline_n4.py` (baseline old-bracket reconstruction);
- `code/extract_table.py` (sector extract and truncation ceiling table);
- `code/fullspec_raw_n4.c` (compiled copy of the fixed-box raw-K diagonalizer; rerun on `raw_n4_q66126_b15_b20` produced `tables/n4_q6_b15_b20_raw.csv` in 23.7 s);
- `checks.py` (`python3 checks.py > logs/checks.log`; 21 PASS / 0 FAIL);
- `tables/slice_extract.csv`, `tables/slice_cert_q6.json`, `logs/`.

---

**Labels (exact):** Lemma 1.1 and the all-`T` corollary `PROVED`; bracket values and `T_cert` `PROVED-CONDITIONAL` on exact stored truncated matrix entries and floating quadrature; truncation-ceiling identity and `beta=2` ratio table exact `PROVED` (`beta_cert` crossings `NUMERICAL`); purity consolidation `PROVED`; 2+1D/3D comparators `TOY`/`NUMERICAL`/`EXACT` finite; exact interval quadrature `OPEN`; actual 4D SU(2) Wilson principal-box `X_N(s)<=1/8192` at crossover `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
