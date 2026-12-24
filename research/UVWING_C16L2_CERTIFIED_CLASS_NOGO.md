# Certified class no-go for covariance lower bounds and a sharp rate-exponent ceiling for `(SVG-W)`

## Integrator card

- **Claims / labels.**
  1. **Uniform-Poincaré class no-go for all three C16-L2 targets** - `PROVED-CONDITIONAL` on the quoted Theorem 64 covariance estimate (rest elementary): if `lambda_{n_k}(mu_k) >= varpi0 > 0` uniformly (or along an infinite even subsequence), then `(SVG-W)` fails pointwise and both `(CD-poly-W)` and `(CD-subexp-subseq-W)` fail for every fixed bounded local gauge-invariant observable. This covers bounded-density tilts of product Haar (uniform density ratio `a/b >= c0`), bounded-spectrum Gaussians (`mI <= C <= MI`, `m/M >= c0`), their bounded-density tilts, and product measures. Actual 4D SU(2) Wilson is **not** covered (no uniform lower bound is known).
  2. **All-k certified crossover thresholds** - `PROVED` (exact computer-assisted certificate): for 72 parameter families `(varpi0,P_O,c0,A,B)` with `varpi0 in {1,1/2,1/3}`, `P_O in {13,100,1000}`, `c0 in {1,1/10}`, `(A,B) in {(0,8),(2,8),(10,20),(2,0)}`, the exact Theorem-64 upper bound is strictly below `c0 k^{-A} d_k^{-B}` for **every** even `k >= K`, with `K in [72,96]`; certified by exact integer/Fraction inequalities, an induction ratio bound, and an independent verifier plus 12/12 rejected corruptions. The plaquette observable `O_p = 1 - (1/2) Re Tr U_p` has `s0=4, M0=2, P_O = (e+1/(4e^2))*4 < 11.02 < 13`.
  3. **Sharp rate-exponent ceiling for `(SVG-W)`** - `PROVED`: if `lambda_{n_k}(mu_k) >= c_* L_k^{-2}` for all large even `k`, then `(SVG-W)` can hold only with exponent `gamma <= 6`; `gamma > 6` is impossible. For the free Gaussian SU(2) Maxwell zero-holonomy benchmark, the 4D lattice Laplacian spectrum gives `m/M = sin^2(pi/L)/4 >= 1/L^2` exactly (certified), so `lambda_{n_k} >= 1/L_k^2` and the ceiling `gamma <= 6` applies. At `gamma = 6` the identity `(n_k/L_k)^6 = n0^6/L_k^2` holds exactly for `n0=2`, so `gamma=6` is the critical (not excluded) exponent; attainability of `gamma=6` by gauge-invariant test functions is `OPEN`.
  4. **Actual 4D SU(2) Wilson targets** `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain **OPEN**; full-range `(H2)_diag` remains `PROVED-CONDITIONAL` on quoted inputs. No a breakthrough claim, no Wilson counterexample.
- **Scope.** Theorems are class-level / Gaussian-benchmark statements, not actual-Wilson proofs. `gamma <= 6` is a necessary scaling condition in the Gaussian/spectrally-coercive class, not an actual-Wilson theorem.
- **Constants.** `e < 3`; `q_n = (2+1/n)^4 <= 625/16`; `c_lo = 8 varpi0/5625`; `m/M = sin^2(pi/L)/4 >= 1/L^2` (even `L >= 2`); `sin x >= 2x/pi` on `[0,pi/2]`; `P_O = (e+s0^2/(64e^2)) M0^2`; UV-wing sequence `k` even `>=12`, `beta_k=k+2`, `L_{0,k}=2^{k/2}`, `L_k=2^{3k/2}`, `n_k=2^k n0` (certificates use `n0=2`), `d_k = floor(sqrt(n_k L_k))`.
- **Files.** `CLAIM.md`, `REPORT.md`, `build_certificate.py`, `verify.py`, `certificate.json`, `build.log`, `verify.log`, `summary.log`. Reproduce: `python3 build_certificate.py && python3 verify.py` (pure Python 3 stdlib; expected `errors=0`, `12/12` corruptions rejected).
- **One-line public summary.** Certified all-k threshold and exponent certificates show that uniformly Poincaré-coercive measures (bounded-density and bounded-spectrum Gaussian classes) cannot satisfy the UV-wing covariance lower bounds or `(SVG-W)`, and that the Gaussian free-Maxwell benchmark forces the `(SVG-W)` rate exponent `gamma <= 6`.
- **Opening exploited -> result -> ledger change.** Previous-wave bounded-spectrum Gaussian all-chaos barrier and bounded-density barrier + Theorem 64 covariance upper bound + free Maxwell Laplacian spectrum -> sharp class no-go for the covariance targets, all-k crossover certificate, and `gamma <= 6` rate-exponent ceiling -> moves the covariance-lower-bound target by a certified class-level obstruction and a sharp necessary exponent bound; actual-Wilson status remains `OPEN`.

## 1. Setting and quoted inputs

On `Lambda_L = (Z/LZ)^4`, let `mu_k` be probability measures for even `k >= 12` on the UV-wing sequence
`beta_k = k+2`, `L_{0,k}=2^{k/2}`, `b_k=2^k`, `L_k=2^{3k/2}`, `n_k=2^k n0` (`n0>=2`), `d_k = floor(sqrt(n_k L_k))`.
Define `E_n(f) = n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c})`, `lambda_n(mu) = inf_{f nonconstant} E_n(f)/Var_mu(f)`.

Targets (quoted definitions): `(CD-subexp-subseq-W)` asks for a fixed bounded local real gauge-invariant `O`, an infinite even subsequence `k_m`, distances `3n_{k_m}-2 <= r_m <= L_{k_m}/4`, `r_m/n_{k_m}->infty`, and `c_m>0` with `|Cov(O_0,O_{r_m e_0})| >= c_m` and `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})`. `(CD-poly-W)` is the special case `r_m=d_{k_m}`, `c_m=c0 k_m^{-A} d_{k_m}^{-B}` (`A,B>=0`). `(SVG-W)` asks for a bounded real gauge-invariant `f_k` with `Var(f_k) >= c beta_k^{-2}` and `E_{n_k}(f_k) <= C (n_k/L_k)^gamma beta_k^{-2}` (`gamma>0`).

Quoted Theorem 64 (`QUOTE`): if `BP_mu(n,varpi)` (`varpi Var(f) <= E_n(f)`) holds and bounded real gauge-invariant `f,g` have link supports at distance `d >= 3n-2`, then
`|Cov_mu(f,g)| <= (e + kappa |S_f||S_g|/(64e^2)) ||f||_infty ||g||_infty exp(-varpi kappa/(e^2 q_n))`,
where `kappa = floor((d+2)/n)-2` and `q_n = (2+1/n)^4 <= 625/16`.

## 2. Theorem 1 (uniform-Poincaré class no-go for the covariance targets)

**Theorem 1 (`PROVED-CONDITIONAL` on quoted Theorem 64).** Let `mu_k` satisfy `lambda_{n_k}(mu_k) >= varpi0 > 0` for all large even `k` (or along an infinite even subsequence `k_m`). Then:
(a) `(SVG-W)` fails: for every bounded gauge-invariant `f_k` with `Var >= c beta_k^{-2}`, `E_{n_k}(f_k)/Var(f_k) >= varpi0`, whereas `(SVG-W)` demands `E_{n_k}/Var <= (C/c)(n_k/L_k)^gamma -> 0`.
(b) For every fixed bounded local real gauge-invariant `O`, covariance decays exponentially: `|Cov(O_0,O_{r e_0})| <= P_O (1+r) exp(-varpi0 kappa/(e^2 q_{n_k}))` for large `r >= 3n_k-2+C_O`. Consequently `(CD-subexp-subseq-W)` fails along every subsequence: a lower bound `|Cov| >= c_m` forces `log(1/c_m)+log(1+r_m) >= c_* r_m/n_{k_m} - O(1)` with `c_* > 0`, contradicting `o(r_m/n_{k_m})`. Hence `(CD-poly-W)` also fails.
(c) Class membership (`PROVED` in prior results): bounded-density tilts of product Haar with uniform density ratio `a/b >= c0` give `lambda_n >= a/b >= c0` (bounded-density barrier theorem); centered Gaussians with `mI <= C <= MI` give `lambda_n >= m/M >= c0` (all-chaos barrier theorem); bounded-density tilts of such Gaussians give `lambda_n >= (m/M)(a/b)`; product measures give `lambda_n = 1`. Thus none of these natural classes can realize any of the three covariance targets. Boundaries where the lower density bound or bounded covariance ratio fails (smooth isotropic mixture, singular parity, soft Maxwell) are outside the class and are not excluded.

*Proof.* (b) from quoted Theorem 64 with `varpi = varpi0`, `f=O_0`, `g=O_{r e_0}`; support distance `r-O(1)` and `kappa >= r/(2n_k)` for large `r/n_k`, absorbing `e + s0^2 d/(64e^2)` into `P_O d` and then `P_O(1+r)`. Then `c_m <= P_O(1+r_m) exp(-c' r_m/n_k)` gives `log(1/c_m) >= c' r_m/n_k - log(P_O(1+r_m))`, so `log(1/c_m)+log(1+r_m) >= c' r_m/n_k - log P_O + log((1+r_m)/r_m) >= c' r_m/n_k - O(1)`, contradicting the little-o condition. All other items are direct. `q.e.d.`

## 3. Theorem 2 (certified all-k crossover)

**Theorem 2 (`PROVED`, exact computer-assisted).** In the setting of Theorem 1(b), fix parameters `(varpi0,P_O,c0,A,B)` and `n0=2`. Let `K` be an even integer `>= 14` satisfying, with `n=n_K`, `L=L_K`, `d=d_K`, `x_K=d/(2n)`, `c_lo=8 varpi0/5625`:
(i) `d^2 <= nL < (d+1)^2`, `d >= 6n`, `3n-2 <= d <= L/4`;
(ii) `G_K := (2P_O/c0) K^A d^{B+1} 2^{-floor(c_lo x_K)} < 1`;
(iii) `R_K := ((K+2)/K)^A 12^{B+1} 2^{-floor(c_lo x_K/4)} < 1`.
Then for every even `k >= K`, `P_O(1+d_k) exp(-varpi0 kappa_k/(e^2 q_{n_k})) < c0 k^{-A} d_k^{-B}`, so `(CD-poly-W)` fails at every even `k >= K`.

*Proof.* For `k>=K`, `d_k/n_k >= 6` (monotone since `d_{k+2}/n_{k+2} >= 5d_k/(4n_k)`), so `kappa_k >= d_k/n_k - 3 >= d_k/(2n_k) = x_k`. Since `q_{n_k} <= 625/16` and `e<3`, the exponent is `>= 16 varpi0 x_k/5625`; using `e^{-y} <= 2^{-y/2}` gives `exp(-exponent) <= 2^{-c_lo x_k}`. Hence the covariance upper bound is at most `P_O(1+d_k) e^{-...} <= 2P_O d_k 2^{-c_lo x_k}`, and (ii),(iii) imply `G_k := (2P_O/c0) k^A d_k^{B+1} 2^{-c_lo x_k} < 1` by induction: `G_{k+2}/G_k <= ((k+2)/k)^A 12^{B+1} 2^{-c_lo(x_{k+2}-x_k)}`, using exact integer bounds `d_{k+2} <= 12 d_k` (from `n_{k+2}L_{k+2}=32 n_kL_k`, `d_{k+2} <= 4 sqrt(2)(d_k+1) <= 12 d_k`) and `x_{k+2} >= (5/4)x_k` (from `(5d_k)^2 <= 25 n_kL_k < 32 n_kL_k`), hence `x_{k+2}-x_k >= x_k/4 >= x_K/4`; `((k+2)/k)^A` decreases in `k`, and `floor(c_lo x_K/4) <= c_lo x_K/4` makes `2^{-floor(...)}` an upper bound. All inequalities are verified in exact integer/rational arithmetic. `q.e.d.`

**Certificate grid (`certificate.json`, verified by `verify.py`).** All 72 rows pass with `K in [72,96]`; `K` is minimal even `>=14` satisfying (i)-(iii).

| `varpi0` | `(A,B)=(0,8)` | `(2,8)` | `(10,20)` | `(2,0)` |
|---:|---:|---:|---:|---:|
| `1` | 84 | 84 | 90 | 72 |
| `1/2` | 88 | 88 | 94 | 76 |
| `1/3` | 92 | 92 | 96 | 78 (80 for `P_O=1000, c0=1/10`) |

Rows cover `P_O in {13,100,1000}` and `c0 in {1,1/10}`. The threshold `varpi0` here is a per-row hypothesis; the table shows the all-k certificate is uniform and small-`k`-checkable, not a claim that an actual measure attains it.

## 4. Theorem 3 (`(SVG-W)` rate-exponent ceiling and Gaussian Maxwell benchmark)

**Theorem 3 (`PROVED`).** Suppose `lambda_{n_k}(mu_k) >= c_* L_k^{-2}` for all large even `k` (`c_*>0`). If `(SVG-W)` holds on this sequence with exponent `gamma > 0`, then `gamma <= 6`.

*Proof.* Let `f_k` be the test functions of `(SVG-W)`: `Var(f_k) >= c beta_k^{-2}` and `E_{n_k}(f_k) <= C(n_k/L_k)^gamma beta_k^{-2}`. The lower bound gives `c_* L_k^{-2} c beta_k^{-2} <= E_{n_k}(f_k)`, so `c_* c L_k^{-2} <= C(n_k/L_k)^gamma = C n0^gamma L_k^{-gamma/3}` because `n_k/L_k = n0 2^{-k/2} = n0 L_k^{-1/3}`. Hence `L_k^{gamma/3-2} <= C n0^gamma/(c_* c)`. For `gamma>6` the left side diverges, contradiction. `q.e.d.`

**Gaussian free Maxwell benchmark (`PROVED` for the Gaussian model).** On the zero-holonomy sector of lattice free Maxwell on `Lambda_L` (even `L`), the transverse gauge-field covariance on nonzero momenta has eigenvalues `(1/beta) mu(m)^{-1}`, where `mu(m)=4 sum_{i=1}^4 sin^2(pi m_i/L)`, `m in (Z/LZ)^4 \\ {0}`. The minimum is `mu_min = 4 sin^2(pi/L)` (at `m=e_i`) and the maximum is `mu_max=16` (even `L`, at `m_i=L/2`). Thus `m/M = mu_min/mu_max = sin^2(pi/L)/4`. Since `sin x >= 2x/pi` on `[0,pi/2]`, `mu_min >= 4(2/L)^2 = 16/L^2`, hence `m/M >= 1/L^2`. Applying the all-chaos Gaussian barrier (`E_n(f) >= (m/M) Var(f)` on transverse modes) gives `lambda_{n_k} >= 1/L_k^2`. Theorem 3 then yields `gamma <= 6`; `gamma>6` is impossible in this benchmark. At `gamma=6`, `(n_k/L_k)^6 = n0^6/L_k^2 = 64/L_k^2` (`n0=2`) matches the `L_k^{-2}` Gaussian lower bound exactly, so `gamma=6` is critical and not excluded; attainability by gauge-invariant `f_k` remains `OPEN` (the corpus free-Maxwell `(GC*)` argument is nonconstructive and gives no rate). Note this benchmark is soft (`m/M ~ L^{-2}`, covariance singular on field-strength coordinates) and is known to satisfy `(CD-poly-W)` via Wick `r^{-8}` covariance; it is not covered by Theorem 1 and illustrates the split between the two targets.

**Exact certificate rows (`svgw_rows`, `gamma6_identity_rows`).** For `gamma in {1/2,1,2,6,13/2,7,8}`: `gamma/3-2 >0` iff `gamma>6`; sample contradictions with `C/c_*=1`, `c_*=1`, `n0=2` first occur at even `k=28` (`gamma=13/2`), `k=16` (`gamma=7`), `k=12` (`gamma=8`), with previous even values certified failing; `gamma=6` rows verify `(n_k/L_k)^6 = 64/L_k^2` exactly at `k=12,20,40,100`. Spectral rows `L in {2,4,6,8,16,64,512,4096}` verify `sin^2(pi/L)/4 >= 1/L^2` by exact Fraction Taylor brackets for `pi` (50-digit enclosure) and exact `L=2` value `1/4`.

## 5. Independent verification and corruption tests

`verify.py` recomputes every stored value and inequality from scratch using exact `Fraction`/big-integer arithmetic (never trusts stored booleans): 55 sequence rows, 8 spectral interval rows, 7 `gamma` rows, 4 exact `gamma=6` identities, and 72 class-threshold rows including full minimality search for `K`. Result: `errors=0`, `PASS uncorrupted certificate`. It then applies 12 tampering mutations (sequence `d` off-by-one; `n` scaled; spectral lower below `1/L^2`; spectral lower above true interval; `gamma=6` verdict flipped; `gamma=7` critical `k` altered; `gamma=6` identity altered; `K` shifted below minimal; `G` witness numerator tampered; `varpi0` tampered; row deletion; admissible flag flipped) and all `12/12` are rejected. Logs: `build.log`, `verify.log`.

**Final labels.** Theorem 1: `PROVED-CONDITIONAL` on quoted Theorem 64 (class-level; not actual Wilson). Theorem 2 and all rational/integer/interval certificates: `PROVED` (exact computer-assisted). Theorem 3, lattice Laplacian spectral bound, `gamma=6` identity, Gaussian benchmark `lambda_n >= 1/L_k^2`: `PROVED` (Gaussian/spectrally-coercive scope). Actual 4D SU(2) Wilson `(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`, full-range `(H2)_diag`, existence, mass gap: `OPEN` (full-range `(H2)_diag` only `PROVED-CONDITIONAL` on quoted inputs).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
