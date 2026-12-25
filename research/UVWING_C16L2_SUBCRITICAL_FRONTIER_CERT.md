# Certified subcritical spectral-decay frontier for the C16-L2 covariance targets, and the sharp critical exponent 1/6

## Integrator card

- **Claims / labels.**
  1. **Subcritical spectral-decay no-go (Theorem 1)** - `PROVED-CONDITIONAL` on the quoted covariance-decay theorem (Theorem 64; equivalently the prior-wave quantitative CD-to-`lambda` Theorem A). In the finite-range plaquette-product lattice gauge class on the UV-wing sequence `n_k=2^k n0` (`n0=2`), `L_k=2^{3k/2}`, `d_k=floor(sqrt(n_k L_k))`, if along an infinite even subsequence (or all large even `k`) the resampling-Poincare constants satisfy `lambda_{n_k}(mu_k) >= c_* L_k^{-r}` with `0 <= r < 1/6` and `c_*>0`, then for every fixed `A,B>=0` and `c0>0` the plaquette observable `O_p=1-(1/2)Re Tr U_p` obeys
     `|Cov(O_0,O_{d_k e_0})| < c0 k^{-A} d_k^{-B}` for every even `k >= K(A,B,c0,c_*,r)`.
     Hence `(CD-poly-W)` fails at every such `k`. This replaces the uniform lower bound `lambda_{n_k} >= varpi0 > 0` of the prior-wave class no-go by a decaying lower bound `c_* L_k^{-r}`.
  2. **Sharp critical exponent `r_c = 1/6` (Theorem 2)** - `PROVED` (conditional-method sharpness on the same quoted input). At `r=1/6` the Theorem-64 covariance upper bound is bounded below by `4e * exp(-c_*/(16 e^2 sqrt(n0))) > 0` uniformly in `k`, while the `(CD-poly-W)` target `c0 k^{-A} d_k^{-B}` tends to `0`; therefore the conditional method can never contradict `(CD-poly-W)` at `r=1/6` (or any `r>1/6`). The balance `3r/2 = 1/4` gives exactly `r=1/6`.
  3. **Certified all-k thresholds** - `PROVED` (exact computer-assisted). `certificate.json` stores 20 subcritical parameter rows with minimal even `K in [66,356]`, exact rational growth factors `rho>1`, exact rational exponent lower bounds `E_K^lo`, log upper bounds `R_K^hi`, drift bounds `dR^hi`, and 18 critical rows at `r=1/6` (`K=12`). Independent verifier: `errors=0`, `20/20` tampering mutations rejected. For `r=0, c_*=1, c0=1` the exact-interval method lowers the certified threshold to `K=66` for `(A,B)=(0,8),(2,8)` and `K=72` for `(10,20)` (prior-wave coarse-constant thresholds at `P_O=13`: `84,84,90`).
  4. **Inherited-constant audit** - `PROVED` (exact recomputation). The prior-wave Corollary-A2 threshold values and ratios (`k=12,20,40,100,200`) reproduce to relative error `<= 1.4e-7`. Its asymptotic constant is `16 e^2 sqrt(2) B(5/4) ln 2 = 1158.909135...`, not the printed `1159.2...` (minor numerical erratum, relative `2.5e-4`; no inequality or threshold changes).
  5. **Actual 4D SU(2) Wilson targets** `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain **`OPEN`**. No actual-Wilson lower bound and no unconditional Wilson no-go is proved; every conditional statement above is class-level and explicitly inherits quoted Theorem 64.
- **Scope.** Finite-range plaquette-product lattice gauge class (which contains actual Wilson) conditional on quoted Theorem 64 / Theorem A; exact certificates cover only the stated parameter rows and the finite-range class. At `r=1/6` the statement is about the strength of the conditional bound, not a claim that `(CD-poly-W)` holds for any actual Wilson measure.
- **Constants.** `n0=2`, `n_k=2^k n0`, `L_k=2^{3k/2}`, `d_k=floor(sqrt(n_k L_k))`, `d'_k=d_k-2`, `kappa_k=floor(d_k/n_k)-2`, `q_{n_k}=(2+1/n_k)^4`; `e in [2718281828/10^9, 2718281829/10^9]` (certified from factorial series); `4e+1/e^2 < 11.02`; `sqrt(2) in [1414213/10^6, 1414214/10^6]`; `sqrt(32) in [5656/1000, 5658/1000]`; log precision `96` bits, guard `32`; critical balance `3r/2=1/4 <=> r=1/6`; asymptotic constant `1158.909135...`.
- **Files.** `CLAIM.md`, `REPORT.md`, `build_certificate.py`, `verify.py`, `certificate.json`, `build.log`, `verify.log`, `summary.log`. Reproduce: `python3 build_certificate.py && python3 verify.py` (pure Python 3 stdlib; expected `VERIFY errors=0`, `PASS uncorrupted certificate`, `SUMMARY corruptions rejected 20/20; uncorrupted PASS=1`).
- **One-line public summary.** Exact interval certificates show that in the finite-range Wilson class a decaying resampling-Poincare bound `lambda_{n_k} >= c_* L_k^{-r}` with `r<1/6` already refutes polynomial covariance lower bounds `(CD-poly-W)`, with certified all-k thresholds and sharp critical exponent `r_c=1/6`, while actual 4D SU(2) Wilson remains open.
- **Opening exploited -> result -> ledger change.** Prior-wave quantitative CD-to-`lambda` upper bound (Theorem A, conditional on quoted Theorem 64) opens a decaying-`lambda` sufficient no-go frontier beyond the prior-wave uniform-`lambda` no-go; exact rational interval/induction certification yields the sharp frontier `r<1/6`, minimal all-k thresholds, criticality at `r=1/6`, and an inherited-constant erratum -> extends the certified conditional no-go for **C16-L2** from uniform `lambda_{n_k}>=varpi0` to `lambda_{n_k}>=c_* L_k^{-r}`, `r<1/6`; actual-Wilson status stays `OPEN`.

## 1. Setting and quoted inputs

On `Lambda_{L_k}=(Z/L_k Z)^4`, let `mu_k` be probability measures in the finite-range plaquette-product lattice gauge class (quoted Theorem 64 / Theorem A setting), with cube side `n_k`, resampling quadratic form `E_n(f)=n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c})`, and `lambda_n(mu)=inf_{f nonconstant} E_n(f)/Var_mu(f)`. `BP(n,varpi)` is `lambda_n(mu) >= varpi`.

UV-wing sequence (same as prior waves): even `k>=12`, `beta_k=k+2`, `n_k=2^k n0` with `n0=2`, `L_k=2^{3k/2}`, `d_k=floor(sqrt(n_k L_k))`, link distance `d'_k=d_k-2`, `kappa_k=floor((d'_k+2)/n_k)-2 = floor(d_k/n_k)-2`, `q_{n_k}=(2+1/n_k)^4`. Legality `kappa_k>=1`, `d'_k>=3n_k-2`, `d_k<=L_k/4` is verified for all even `k>=12` in `certificate.json` (and holds for all larger even `k` by `d_{k+2}/n_{k+2} >= 5d_k/(4n_k)`, `d_{k+2} <= sqrt(32)(d_k+1)`, `d_{k+2}/d_k >= 5`).

Quoted inputs (`QUOTE` / corpus-conditional):

- **Theorem 64 covariance decay.** If `BP(n,varpi)` holds for a finite-range plaquette-product measure and bounded gauge-invariant `f,g` have link supports at distance `d>=3n-2`, then
  `|Cov_mu(f,g)| <= (e + kappa |S_f||S_g|/(64 e^2)) ||f||_infty ||g||_infty exp(-varpi kappa/(e^2 q_n))`,
  with `kappa=floor((d+2)/n)-2`, `q_n=(2+1/n)^4`.
- **Prior-wave quantitative CD-to-`lambda` Theorem A (`PROVED-CONDITIONAL` on the above).** If `|Cov_mu(f,g)|>=c>0` with `s=max(|S_f|,|S_g|)`, `M=max(||f||_infty,||g||_infty)`, then
  `lambda_n(mu) <= (e^2 q_n/kappa) log((e + kappa s^2/(64e^2)) M^2 / c)`.
- Plaquette observable `O_p=1-(1/2)Re Tr U_p`: `|S_f|=|S_g|=4`, `||O_p||_infty<=2`, so the Theorem-64 prefactor is `(e + 16 kappa/(64e^2))*4 = 4e + kappa/e^2`.

## 2. Theorem 1: subcritical spectral-decay no-go for `(CD-poly-W)`

**Theorem 1 (`PROVED-CONDITIONAL` on quoted Theorem 64).** Fix `n0=2` and let `mu_k` be finite-range plaquette-product measures on the UV-wing sequence. Suppose there exist `c_*>0` and rational `r` with `0 <= r < 1/6` such that `lambda_{n_k}(mu_k) >= varpi_k := c_* L_k^{-r}` for all even `k >= k0`. Then for every `A,B>=0`, `c0>0`, and every even `k >= max(k0, K(A,B,c0,c_*,r))`,
`|Cov_{mu_k}(O_0, O_{d_k e_0})| < c0 k^{-A} d_k^{-B}`.
In particular `(CD-poly-W)` with parameters `(A,B,c0)` fails along all even `k >= max(k0,K(...))`. The certified table gives minimal even `K` (for the sufficient conditions below) in `[66,356]`.

*Proof.* For even `k>=12`, `BP(n_k,varpi_k)` holds by hypothesis and `varpi_k <= 1 < 4` for all large `k`; Theorem 64 with `f=O_0`, `g=O_{d_k e_0}`, link distance `d'_k=d_k-2` and `kappa_k=floor(d_k/n_k)-2` yields
`|Cov| <= (4e + kappa_k/e^2) exp(-E_k) <= P_O (1+d_k) exp(-E_k)`,
where `P_O = 4e + 1/e^2 < 11.02`, `E_k = c_* L_k^{-r} kappa_k/(e^2 q_{n_k})`. (Using `kappa_k<=d_k` and `kappa_k>=1`.)

It suffices to prove `E_k > R_k := ln(2 P_O/c0) + (B+1) ln d_k + A ln k` for all even `k>=K`, since `1+d_k <= 2d_k` gives `ln(P_O(1+d_k)/(c0 k^A d_k^B)) <= R_k`. With `d_k <= sqrt(2) 2^{5k/4}`, `E_k = Theta(2^{(1/4-3r/2)k})` while `R_k = O(k)`. The exact certificate checks:

1. **Exact lower bound on growth.** For all even `k>=K`, with `beta_min(K)=1-3n_K/d_K >0`, `delta(K)=5.656-1/d_K>0` (using `5.656^2=31,990,336<32` and `d_{k+2}/d_k > sqrt(32)-1/d_k >= delta(K)`),
   `kappa_{k+2}/kappa_k >= beta_min(K) * delta(K) / 4` (from `d_k/n_k - 3 <= kappa_k <= d_k/n_k` and `n_{k+2}=4n_k`), hence `E_k >= rho E_{k-2}` for all even `k>=K+2`, where
   `rho := lb(2^{-3r}) * (1-2^{-P}) * beta_min(K) delta(K)/4`
   (`q_{n_k}/q_{n_{k+2}}>=1`; `P=96` bounds root-rounding relative error).
2. **Polynomial drift bound.** `d_{k+2} <= sqrt(32)(d_k+1) <= 2 sqrt(32) d_k` gives `R_{k+2}-R_k <= (B+1) ln(2 sqrt(32)) + A ln(1+2/K) =: dR(K)` for all even `k>=K` (using `sqrt(32)<5.658`).
3. **Exact base and growth checks.** With rigorous rational enclosures `E_K^lo <= E_K`, `R_K^hi >= R_K` from directed fixed-point atanh-series log bounds and rational power-of-two root enclosures, the certificate verifies `rho > 1`, `E_K^lo > R_K^hi`, and `(rho - 1) E_K^lo > dR^hi`. Inductively `E_{K+2j} >= rho^j E_K^lo > R_K^hi + j dR^hi >= R_{K+2j}` for every `j>=0`, hence `|Cov| < c0 k^{-A} d_k^{-B}` for all even `k>=K`. `q.e.d.`

**Why the critical value is `1/6`.** `E_k ~ const * 2^{(1/4 - 3r/2)k}` grows exponentially exactly when `3r/2 < 1/4`, i.e. `r < 1/6`; at `r=1/6` it stays `Theta(1)`, and the induction factor `rho` has limiting value `2^{-1/2} * sqrt(32)/4 = 1` (strictly `<1` for finite `K` because `beta_min<1`, `delta<sqrt(32)`).

### Certified all-k subcritical table (`certificate.json`, 20 rows; minimal even `K>=12`)

Parameters `n0=2`, `c_*=1` unless shown. All rows satisfy the three exact conditions and `K-2` fails (minimality checked).

| `(A,B)` | `c0` | `r=0` | `r=1/12` | `r=1/8` |
|---|---:|---:|---:|---:|
| `(0,8)` | `1` | 66 | 140 | 298 |
| `(0,8)` | `1/10` | 66 | 140 | 298 |
| `(2,8)` | `1` | 66 | 140 | 298 |
| `(2,8)` | `1/10` | 66 | 142 | 298 |
| `(10,20)` | `1` | 72 | 152 | 320 |
| `(10,20)` | `1/10` | 72 | 152 | 320 |
| `(2,8)` | `1`, `c_*=1/10` | 82 | - | 356 |

Sample exact witnesses: at `(A,B)=(2,8), c0=1, c_*=1, r=0, K=66`: `rho = 1.4139... > 1`, `E_66^lo = 554.32 > R_66^hi = 529.25`, `(rho-1)E_66^lo = 229.4 > dR^hi = 21.90`; at `r=1/8, K=298`: `rho = 1.0903... > 1`, `E_298^lo = 2418.0 > R_298^hi = 2341.38`, `(rho-1)E_298^lo > dR^hi = 21.85`. All exact rational values are stored in `certificate.json` and recomputed by `verify.py`.

**Improvement over the prior-wave uniform (`r=0`) certificate.** Prior-wave Theorem 2 used the coarse bound `P_O=13`, `e^{-y}<=2^{-y/2}` and step-function exponents, giving `K=84,84,90` at `c0=1` for `(A,B)=(0,8),(2,8),(10,20)`. Keeping the exact expression `4e+kappa/e^2 <= P_O(1+d_k)` with rational `e`/log interval bounds gives `K=66,66,72`, an exact computer-assisted improvement (same quoted Theorem 64 input).

## 3. Theorem 2: `r=1/6` is critical for the conditional method

**Theorem 2 (`PROVED`, conditional-method sharpness).** At `r=1/6` suppose `lambda_{n_k}(mu_k) >= c_* L_k^{-1/6}` for all large even `k`. Then for all even `k>=12` the Theorem-64 covariance upper bound for `(O_0,O_{d_k e_0})` satisfies
`B_k := (4e+kappa_k/e^2) exp(-E_k) >= 4e * exp(-c_*/(16 e^2 sqrt(n0))) > 0`
uniformly in `k`, whereas `c0 k^{-A} d_k^{-B} -> 0` for every `A,B>=0`. Hence `B_k > c0 k^{-A} d_k^{-B}` for all sufficiently large even `k`: the quoted Theorem-64/Theorem-A route yields no contradiction with `(CD-poly-W)` at `r=1/6` (and, a fortiori, for `r>1/6`).

*Proof.* At `r=1/6`, `L_k^{-1/6} = 2^{-k/4}`. Using `kappa_k <= d_k/n_k`, `d_k <= sqrt(n0) 2^{5k/4}`, `n_k=n0 2^k`, `q_{n_k}>=16`, and `e^2 >= e_lo^2`:
`E_k = c_* 2^{-k/4} kappa_k/(e^2 q_{n_k}) <= c_* 2^{-k/4} (2^{k/4}/sqrt(n0))/(16 e_lo^2) = c_*/(16 e_lo^2 sqrt(n0)) =: E_max`.
Thus `B_k >= 4e * exp(-E_k) >= 4e * exp(-E_max) > 0` (indeed `4e+kappa/e^2 >= 4e`). Since `c0 k^{-A}d_k^{-B} -> 0`, `B_k > target` eventually. `q.e.d.`

The certificate adds finite exact rows (`18` rows: `c_* in {1,10,100}`, `(A,B) in {(2,8),(10,20),(0,0)}`, `c0 in {1,1/10}`): for each, `E_max^hi < 1`, rational lower bound `eta_low = 4 e_lo (1 - E_max^hi)` (using `e^{-x} >= 1-x` on `[0,1]`), and exact `target_12 = c0 12^{-A} d_12^{-B} < eta_low` with non-increasing target (`d_{k+2}>=5d_k`, `k+2>=k`). Values: `E_max^hi in {0.005981, 0.05981, 0.5981}`, `eta_low in {10.81, 10.22, 4.37}`, all `target_12 <= 1`, so `K=12` for every row. The certificate also records the exact balance rows `3r/2 <,=,> 1/4` for `r in {1/24,1/12,1/10,1/8,1/6,1/5}`.

## 4. Inherited-constant audit and erratum candidate

Recomputing the prior-wave Corollary-A2 threshold `(e^2 q_n/kappa) log((4e+kappa/e^2)/c)` at `n0=2, A=2, B=8, c0=1` with rational interval bounds reproduces every logged value to relative error `<= 1.4e-7`:

| `k` | recomputed threshold | prior-wave logged | recomputed ratio to `k 2^{-k/4}` | prior-wave ratio |
|---:|---:|---:|---:|---:|
| 12 | 3679.3808 | 3.679381e3 | 2452.9206 | 2452.9208 |
| 20 | 886.69978 | 8.866998e2 | 1418.7197 | 1418.7197 |
| 40 | 47.829788 | 4.782979e1 | 1224.4426 | 1224.4426 |
| 100 | 3.5881802e-3 | 3.588180e-3 | 1203.9936 | 1203.9936 |
| 200 | 2.1264708e-10 | 2.126471e-10 | 1197.0966 | 1197.0966 |

**Erratum candidate (minor).** The prior-wave report's asymptotic constant is written `16 e^2 sqrt(2) (B (5/4) log 2) = 1159.2...`. Exact evaluation gives `16 e^2 sqrt(2) * 10 ln 2 = 1158.909135...` (our certified bracket midpoint `1158.9091351`; discrepancy `-0.2909`, relative `2.51e-4`). The five finite-`k` values and convergence ratios are unaffected; only the printed limit `1159.2` should read `1158.909...`.

## 5. Independent verification and corruption tests

`verify.py` is a standalone stdlib implementation that recomputes the e-interval from the factorial series, the `sqrt(32)`, `sqrt(2)` brackets, every sequence value (`35` rows `k=12..80`), every subcritical row (`20`), every critical row (`18`), every inherited-audit value (`5`), and every stored rational/log witness from scratch; it never trusts stored booleans. It also checks `K-2` failure (minimality), the exact critical-exponent balance table, and monotone target at `r=1/6`. Result: `VERIFY errors=0`, `PASS uncorrupted certificate`.

It then applies 20 independent tampering mutations (subcritical `r` set to `1/6`; `K` shifted down/up; `E_lo`, `rho`, `R_hi`, `dR_hi`, `cstar`, `A` tampered; critical `eta_low`, `K`, `E_max_hi`, `target` tampered; sequence `d` off by one; admissible flag flipped; meta `e` interval or precision altered; inherited threshold altered; asymptotic lower bound altered; row deleted) and rejects **20/20** (`verify.log`).

## 6. Labels, limits, and open status

- **`PROVED-CONDITIONAL`** (on quoted Theorem 64 / prior-wave Theorem A): Theorem 1 subcritical frontier and the exact all-k threshold certificates.
- **`PROVED`** (exact computer-assisted): finite sequence/legality rows, all 20 subcritical rows and 18 critical rows, critical balance table, inherited-constant audit, corruption rejection.
- **`PROVED` (conditional-method sharpness):** Theorem 2 criticality at `r_c=1/6`: the Theorem-64/Theorem-A method cannot refute `(CD-poly-W)` when `lambda_{n_k} >= c_* L_k^{-1/6}`. This is a statement about the bound, not a construction of a measure satisfying `(CD-poly-W)`.
- **`OPEN`:** actual 4D SU(2) Wilson `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`; no actual-Wilson lower bound `lambda_{n_k} >= c_* L_k^{-r}` (`r<1/6`) or any actual-Wilson covariance lower bound is proved. For `(CD-subexp-subseq-W)` with arbitrary distances, the prior-wave conclusion `lambda_{n_m}->0` remains the only conditional statement; no rate improvement is claimed here. Existence, mass gap, and continuum limits are untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
