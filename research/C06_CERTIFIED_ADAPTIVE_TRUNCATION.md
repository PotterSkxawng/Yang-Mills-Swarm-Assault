# Campaign C06: Certified Adaptive Character Truncation, Exact Multi-Plaquette Constants, and Volume-Uniformity Obstruction

**Scope.** This report delivers a theorem/proof chain, an exact obstruction, and a reproducible interval-certified computation for SU(2) single-plaquette Wilson character truncation and its independent-plaquette (non-Wilson intermediate-law) products. It does **not** claim any actual 4D SU(2) Wilson `(H2)`, `ULBL`, `(CB0)`, or mass-gap result; those remain `OPEN`. Pure-stdlib code and logs accompany this report (`engine.py`, `certify_all.py`, `certify_tail.py`, `selfcheck.py`, `probe_witness.py`, and logs).

## 0. Bottom line

1. **`PROVED` - exact additive truncation constants.** For the normalized single-plaquette Wilson density `q_beta = e^{beta cos theta}/c_0 = sum_{n>=0} (n+1) r_n chi_n` with `r_n = I_{n+1}(beta)/I_1(beta)` and `q_N = sum_{n<=N} (n+1) r_n chi_n`,
   `E_q[f] - E_{q_N}[f] = sum_{n>N} (n+1) r_n f_n`, and the exact operator norm on `L^2(SU(2),dg)` is
   `eta_N = (sum_{n>N} (n+1)^2 r_n^2)^{1/2} = ||q - q_N||_2`.
   This is attained by the tail-density direction; no smaller additive `L^2` constant exists.
2. **`PROVED` - exact multi-plaquette factorization.** For `M` independent plaquettes with product density `q^{otimes M}` and truncated product `q_N^{otimes M}`, the exact `L^2` additive operator norm is
   `||E_{q^{otimes M}} - E_{q_N^{otimes M}}|| = (S^M - S_N^M)^{1/2}`,
   with `S = sum_{n>=0} (n+1)^2 r_n^2 = ||q||_2^2` and `S_N = sum_{n=0}^N (n+1)^2 r_n^2`.
3. **`COUNTEREXAMPLE` / exact obstruction - no blanket volume-uniformity.** For every `beta>0` and fixed `N`, `S>S_N`; hence `(S^M - S_N^M)^{1/2} -> infinity` exponentially as `M -> infinity` (at `beta=10,N=22`: `M=1,2,4,8,16,32` give `2.35e-9, 1.28e-8, 2.70e-7, 8.45e-5, 5.85, 1.986e10`). A fixed-`N` additive `L^2` bound cannot be uniform over arbitrary global test functions on growing plaquette products. In contrast, for every fixed `k`-local observable (depending on `k` plaquettes) the bound is `(S^k - S_N^k)^{1/2}`, independent of `M`; for `k=1` it is `eta_N`. For product intermediate laws with `q_N>=0`, the per-plaquette relative entropy satisfies the volume-uniform bound `D(q||q_N) <= log(1+ eta_N^2/m_N) <= eta_N^2/m_N`, where `m_N = min q_N > 0` is interval-certified below.
4. **`PROVED` - sharper continued-fraction tail majorants.** From `t_m = I_{m+1}/I_m = 1/(a_m + t_{m+1})`, `a_m = 2(m+1)/beta`, odd-depth continued fractions give rational upper bounds and even-depth rational lower bounds. The depth-3 upper bound has the exact monotonicity identity `N(b)D_0(b+1)-N(b+1)D_0(b) = 2 + 2s + 12s^2 + 3bs + 28bs^2 + b^2 s + 23 b^2 s^2 + 8 b^3 s^2 + b^4 s^2 > 0` (all positive coefficients, `s=(2/beta)^2`). Replacing the one-step ratio bound by depth-3 CF yields certified upper bounds `delta_22(10) < 0.822551`, `delta_112(50) < 0.633574`, `delta_224(100) < 0.536576`, improving the prior certified bounds `0.840381, 0.642891, 0.544020` (relative improvements `2.12%, 1.45%, 1.37%`).
5. **`PROVED` - complete strict positivity thresholds at seven couplings.** Directed fixed-point interval arithmetic (`P=2000` bits) plus adaptive Bernstein subdivision certifies:
   `N_pos(5,10,20,30,50,60,100) = (10,22,44,66,112,134,224)`.
   For each `beta`, `q_{N_pos}>0` is certified on `[0,1]` with positive Bernstein lower bounds `m_N` (table below), and every `m < N_pos` has an explicit rational negative witness (`u=p/q` with `q_m(u)<0` by outward-rounded Horner evaluation): `9/9, 21/21, 43/43, 65/65, 111/111, 133/133, 223/223`. This closes the open direct-positivity certificates at `beta=5,20,30,60` left in prior work where `delta_N<1` is unavailable at the minimal `N`.
6. **`PROVED` - exact SU(2) polynomial checks.** `chi_a chi_b = sum_{c=|a-b|, step 2}^{a+b} chi_c` and `int chi_a chi_b chi_c dg = 1` iff `c in chi_product(a,b)` were verified exactly for `0<=a,b<=8` (891 triple integrals). `selfcheck.py` reports **PASS 1065 checks**, including CF bracketing, monotonicity, tail-majorant domination of partial sums, and the improved `delta` bounds.
7. **`PROOF SKETCH WITH GAPS` / unchanged scope.** Uniform Debye error control for the two-term parity asymptotics `N_pos(beta)` and actual 4D non-Wilson uniform tail/`ULBL` remain open; the exact single-factor/product-law and certified finite-`beta` results above do not close them.

## 1. Setup and exact additive identities

SU(2) class angle `theta in [0,pi]`, normalized Haar `dg`; characters `chi_n(theta)=sin((n+1)theta)/sin theta=U_n(cos theta)` are orthonormal with `chi_n(1)=n+1`. The Wilson character expansion gives
`q_beta(theta)=e^{beta cos theta}/c_0 = sum_{n>=0} (n+1) r_n chi_n`, `c_0=2 I_1(beta)/beta`, `r_n=I_{n+1}(beta)/I_1(beta)>0`.
Set `q_N=sum_{n=0}^N (n+1) r_n chi_n`. For a class function `f=sum f_n chi_n`, `||f||_2^2=sum |f_n|^2`, and
`E_q[f]-E_{q_N}[f] = sum_{n>N}(n+1) r_n f_n`. Therefore
`|E_q[f]-E_{q_N}[f]| <= eta_N ||f||_2`, `eta_N=(sum_{n>N}(n+1)^2 r_n^2)^{1/2}`, and evaluation on `g_N=sum_{n>N}(n+1)r_n chi_n / eta_N` makes the bound sharp: `eta_N=||E_q-E_{q_N}||=||q-q_N||_2`. This is exact and independent of positivity of `q_N`; when `q_N>=0`, `E_{q_N}` is a probability expectation.

**Product law.** On `X^M` with Haar product measure, `q^{otimes M}` has orthogonal product character coefficients; Parseval gives `||q^{otimes M}||_2^2=S^M`, `||q_N^{otimes M}||_2^2=S_N^M`, hence
`||q^{otimes M}-q_N^{otimes M}||_2^2 = S^M-S_N^M` and the exact dual norm is `sqrt(S^M-S_N^M)`. For an observable depending on `k` coordinates, marginalizing the other `M-k` factors (both `q` and `q_N` have integral 1) gives the `M`-independent bound `sqrt(S^k-S_N^k)||f||_2`. Since `S=S_N+eta_N^2` with `eta_N>0` for all finite `N` and `beta>0`, the full-space `k=M` norm blows up exponentially in `M`; this is an exact obstruction to a fixed-`N` volume-uniform additive `L^2` lemma over arbitrary global test functions. For `q_N>=0` and `m_N=min q_N>0`, `D(q||q_N) <= log(1+eta_N^2/m_N)` (chi-square domination), which is per-site volume-uniform for products.

## 2. Continued-fraction tail majorants (`PROVED`)

Bessel recurrence gives `t_m=I_{m+1}/I_m=1/(a_m+t_{m+1})`, `a_m=2(m+1)/beta`, and `0<t_m<1/a_m`. Recursing `r>=1` steps gives alternating rational bounds: `CF(m,r)=[0;a_m,...,a_{m+r-1}]` is an upper bound for odd `r` and a lower bound for even `r`. For tail index `n0=N+1+K`, `r_{n0+j}/r_{n0}=prod_{i=1}^j t_{n0+i} <= q^j` with `q=CF(n0+1,3)` (depth-3 monotonicity in the index is the positive polynomial identity in item 4 above). Then
`eta_N^2 <= sum_{j=0}^{K-1}(N+2+j)^2 r_{N+1+j}^2 + r_{n0}^2[(n0+1)^2/(1-q^2)+2(n0+1)q^2/(1-q^2)^2+q^2(1+q^2)/(1-q^2)^3]`,
and analogously for `delta_N=e^beta c_0 sum_{n>N}(n+1)^2 r_n` with `q`-linear geometric sums. All quantities are exact rationals times interval enclosures of `r_{N+1}`; code `Engine.eta_tail_upper/delta_tail_upper`.

## 3. Certified strict thresholds and constants

`Engine` uses fixed-point intervals at scale `2^2000` with outward rounding: positive-series Bessel enclosures with certified geometric remainder; `r_n=I_{n+1}/I_1`; exact power coefficients of `q_N(1-2u)` in `u=(1-cos theta)/2`; exact power-to-Bernstein conversion; adaptive de Casteljau subdivision. All roundings are outward; no floating point enters sign decisions.

| beta | N_pos | POS segments/depth | certified `m_N = min q_N` lower | negative witnesses | `eta_N` interval | certified `delta_N` upper | `S=||q||_2^2` | `eta_N^2/m_N` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 10 | 4/3 | `4.482542e-4` | 9/9 | `[1.005042e-4, 1.005063e-4]` | `2.181891` | `5.6376275189` | `2.254e-5` |
| 10 | 22 | 4/3 | `4.231839e-8` | 21/21 | `[2.351509e-9, 2.351570e-9]` | `0.822551` | `14.8773167348` | `1.307e-10` |
| 20 | 44 | 6/5 | `2.678765e-16` | 43/43 | `[1.616326e-17, 1.616385e-17]` | `1.903333` | `40.7989183454` | `9.753e-19` |
| 30 | 66 | 7/6 | `2.707153e-25` | 65/65 | `[8.346896e-26, 8.347236e-26]` | `3.866201` | `74.2169950693` | `2.574e-26` |
| 50 | 112 | 6/5 | `7.424242e-42` | 111/111 | `[7.441876e-44, 7.442178e-44]` | `0.633574` | `158.4578882475` | `7.460e-46` |
| 60 | 134 | 7/6 | `2.499445e-50` | 133/133 | `[3.096121e-52, 3.096251e-52]` | `1.162999` | `207.8995494339` | `3.836e-54` |
| 100 | 224 | 7/6 | `9.331460e-85` | 223/223 | `[3.330643e-87, 3.330789e-87]` | `0.536576` | `445.6277601640` | `1.189e-89` |

Notes: `delta_N<1` at `N_pos` holds only for `beta=10,50,100`; at `5,20,30,60` the Bernstein positivity certificate is essential. Worst certified negative witnesses: `beta=10,m=20,u=1923/1936` (`q<-1.088e-8`); `beta=20,m=40,u=7046/7056` (`q<-3.377e-17`); `beta=50,m=110,u=50163/50176` (`q<-1.220e-42`); `beta=100,m=222,u=200690/200704` (`q<-2.298e-85`). Full witness list generated in `certify_all.log`/code.

**Adaptive additive vs multiplicative schedules.** At `beta=10,N_pos=22`, `eta_22^2<=5.530e-18`, `delta_22<=0.823`; for targets `3/(16 n^2)` with `n=(2,8,32,128,4096)` and `x_*=2.7116e-3`, minimal additive degrees are all `22` while minimal multiplicative degrees are `(24,26,28,29,33,26)`. At `beta=20,N_pos=44`, additive degrees are all `44`; multiplicative degrees are `(47,49,50,52,56,49)`. This reproduces the practical additive separation and extends it to `beta=20`.

## 4. Red-team audit and errata

- **Self-caught index bug (fixed):** an initial geometric tail routine used `(n0+j)^2` instead of `(n0+1+j)^2` for the `(n+1)^2` weight, producing a bound below the true tail (`0.756` vs exact `delta_22(10)=0.820572`). Caught by comparison to the exact finite sum; corrected to `(n0+1+j)^2`. `selfcheck.py` now asserts tail majorants strictly dominate finite partial sums at `(10,22)` and `(50,112)`.
- **Improved, not contradictory, constants:** `eta_22(10)≈2.3515e-9`, `eta_112(50)≈7.442e-44`, `eta_224(100)≈3.331e-87` agree with prior values. Certified `delta_N` upper bounds are tighter than prior geometric bounds because depth-3 CF lowers the tail ratio (`U3/U1=0.956-0.979` on tested indices, reducing the squared ratio by `4.2-8.6%`); exact `delta_22(10)=0.820572` lies between exact and our upper bound `0.822551`.
- **Independent cross-check:** the concurrent prototype used for comparison (an earlier working report read-only, not imported) returned the same POS segment counts/depths for `(5,10),(20,44),(30,66),(60,134)`; our engine is independently written.
- **Scope audit:** no positivity/Bernstein certificate here applies automatically to intermediate non-Wilson coarse laws; those lack a uniform lower bound `m_N` and the product-law counterexample shows full-space additive uniformity fails without a locality/entropy formulation. Actual 4D Wilson inputs remain `OPEN`.

## 5. State map and top three concrete attacks for C02/C05/C09

**State map (concise).** Prior baseline: exact `N_pos` certified at `beta=10,50,100`; `delta_N<1` positivity route; additive Lemma A once `N_pos` known; geometric tail majorants; Debye asymptotics with parity constant (`PROOF SKETCH WITH GAPS`); operator perturbation Lemma T `PROVED` abstract (`PROVED-CONDITIONAL` on trial forms); multiplicative `(1±delta_N)` route dead at fixed `N` but adaptive schedules valid. New here: all seven `N_pos` entries certified with direct Bernstein positivity and explicit negative witnesses; depth-3 CF tail majorants sharper; exact product-law norm and exponential `M` obstruction; per-site KL bound. External survey (`HANDOFF.md`) supplies no new 4D truncation estimate; Yi Yu Zenodo 25530047 (no licence, cite only) and rStation AI papers (unrefereed, cite only) are workflow comparators only.

**Top three concrete attacks.**
1. **Block-local/renormalized version of the product obstruction.** Prove a volume-uniform additive bound only for K-local observables with K fixed (or relative-entropy per site) along the dyadic RG tower; test whether the certified `m_N` Bernstein lower bound can be replaced by a named positive excess/positivity hypothesis for intermediate non-Wilson laws. This is the exact gap between the product theorem and actual 4D Wilson.
2. **Certified tuned-box margin assembly.** Feed `eta_N` upper bounds and `m_N` lower bounds into C05 trial-matrix eigenvalue perturbation (report Lemma T): certify `|lambda_trunc-lambda_exact| <= (lambda+1)eta_N/(beta0-eta_N)` for block matrices at principal-box `beta in [9.84,12.09]` once a rational-beta Bernstein run is executed (engine already supports rational `beta=p/q`).
3. **Close the Debye/parity proof gap and sharpen CF order.** Derive uniform error-controlled Debye bounds for `N_pos(beta)` (including parity constants) to turn the asymptotic schedule from `PROOF SKETCH WITH GAPS` to `PROVED`; simultaneously test depth-5 CF majorants and direct SOS/Bernstein certificates for arbitrary rational `beta` requested by C02/C09.

## 6. Labels

- `PROVED`: single-factor exact `L^2` additive norm `eta_N`; product-law exact norm `sqrt(S^M-S_N^M)`, local `k`-body bound, per-site KL bound; depth-3 CF upper/lower bracketing and monotonicity identity; tail majorants and certified strict `N_pos(5,10,20,30,50,60,100)` plus witness negativity; 891 exact SU(2) character integrals; 1065 self-checks PASS.
- `COUNTEREXAMPLE` / exact obstruction: fixed-`N` full-space additive `L^2` truncation is not volume-uniform on growing independent-plaquette products (`S^M-S_N^M -> infinity`).
- `PROOF SKETCH WITH GAPS`: uniform Debye asymptotics/parity `O(1)` constants for `N_pos`.
- `PROVED-CONDITIONAL`: operator-level Lemma T application once trial-form `beta0>0` and uniform tail control are supplied.
- `OPEN`: actual 4D SU(2) Wilson `(H2)`, `ULBL`, `(CB0)`, intermediate non-Wilson uniform truncation, mass gap.

## 7. Files, credits, and reproducibility

- Code/logs: `engine.py` (interval arithmetic, Bessel enclosures, Bernstein subdivision, CF majorants, exact character algebra); `certify_all.py` → `certify_all.log` (positivity/witnesses/tails/product norms/schedules); `certify_tail.py` → `certify_tail.log` (CF checks + character integrals); `selfcheck.py` → `selfcheck.log` (`PASS 1065`); `probe_witness.py`; `mono.py`; `test_engine.py`. Pure Python 3 stdlib, deterministic under stated `P=2000`; runtimes: positivity+witnesses ~90 s, tail/integrals ~10 s.
- Internal sources (read-only): report (additive Lemma A/geometric majorants/certified `N_pos` 10,50,100), report (single-plaquette setup/red-team), report (CF tail majorant idea, 3-term CF), report (synthesis), HANDOFF external survey; report prototype used only as independent numeric cross-check.
- External credits: Yi Yu, *Certified bounds on the plaquette of 4D SU(3) lattice Yang-Mills at beta=6*, Zenodo 25530047 (no licence; cite only, no files copied, unrefereed); rStation AI papers #2/#4/#10/#11 (AI-generated, unrefereed, no explicit licence; cite-only comparators); Shoal `shoal/yang-mills-mass-gap` and an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) cited only for background/status; no external source supplies any actual-4D Wilson input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
