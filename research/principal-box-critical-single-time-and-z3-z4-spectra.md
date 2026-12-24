# Exact-critical single-time trace certificates and finite-group 4D transfer spectra for the principal-box limit

## Integrator card

- **Campaign / role:** Principal-box limit: trace/spectral limit, no-escape and RG-limit campaign · Computation/Certification 2 (E2).
- **Exact claims and labels:**
  1. **`PROVED`** (directed-rounding interval certificate, exact 2D lattice-gauge benchmarks): fresh certified brackets for the unique single-time thresholds `X_cont(s) <= c` in the 2D SU(2) (`sigma=1`) and 2D U(1) (`gamma=1`) principal-box benchmarks, with opposite strict endpoint signs and bracket widths `5.293955920339377e-23 < 1e-22`: SU(2) `s_* in [2.1225989508054868832175818768050711005113129203891730870, 2.1225989508054868832176348163642744942825046905454655646]`; U(1) `s_* in [3.1151243140623345002752701851070522842679366704032872807, 3.1151243140623345002753231246662556780391284405595797583]`.
  2. **`PROVED`** (machine-checked interval + monotonicity certificate; single-time decision at the exact critical point without `(CTL)` or `(P)`): at the exact critical scale `s_*` where `X_cont(s_*) = c`, finite-`N` box traces are certified on opposite sides in the two exact 2D benchmarks for `N = 4, 8, 16, 32`:
     - 2D SU(2): `X_N(s_*) > c` strictly at every certified `N`, with certified lower gaps `X_N(s_*)-c` equal to `6.8364e-13, 4.0483e-14, 2.4997e-15, 1.5577e-16` for `N = 4, 8, 16, 32`.
     - 2D U(1): `X_N(s_*) < c` strictly at every certified `N`, with certified lower gaps `c-X_N(s_*)` equal to `3.3632e-5, 9.0373e-6, 2.2999e-6, 5.7752e-7` for `N = 4, 8, 16, 32`.
     Both decisions use only finite-`N` interval enclosures at the certified rational bracket of the irrational `s_*`; no `(CTL)_s`, no `(P)_s`, and no convergence assumption is used. The opposite finite-`N` directions show how the equality boundary undecided by the continuum limit is resolved by finite-`N` data in both benchmarks; the general abstract equality ambiguity is unchanged and actual-Wilson evaluation stays `OPEN`.
  3. **`PROVED`** (exact rational spectral / Sturm / PSD certificate, 4D finite-group `Z_3` and `Z_4` `1^3` abelian Wilson transfer operators): at rational couplings with single-link spectrum `{1, 1/2}` multiplicity pattern, the 4D single-site-torus transfer matrices `T_q = A_q^{\otimes 3}` of dimensions `27` (`q=3`) and `64` (`q=4`) are symmetric, stochastic, strictly positive definite and diagonalizable over `Q`:
     - `Z_3`: eigenvalues `1` (multiplicity 1), `1/2` (6), `1/4` (12), `1/8` (8); `26 = 3^3 - 1` excited states; exact trace `X_{Z_3}(T) = 3 log(1+2^{1-T})`; exact threshold `T_cert = 16` for `X <= c`.
     - `Z_4`: eigenvalues `2^{-m}` with multiplicities `C(6,m)`, `m = 0,...,6`; `63 = 4^3 - 1` excited states; exact trace `X_{Z_4}(T) = 6 log(1+2^{-T})`; exact threshold `T_cert = 16` for `X <= c`.
     Both are finite-atom branches: `(CTL)` holds trivially on a finite-dimensional space and `(P)` fails; the excited-state count grows `7, 26, 63` across `Z_2, Z_3, Z_4` as `q^3 - 1`.
  4. **`OPEN`:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, single-time `X_cont(s) <= c`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`. No 2D, finite-group, or model-class result is promoted to actual 4D SU(2) Wilson.
- **Scope:** directed-rounding interval certificates for exact 2D lattice-gauge benchmark transfer operators; exact rational linear-algebra/Sturm certificates for finite-group 4D `1^3` Wilson toy transfer operators; no 4D SU(2) Wilson theorem, no continuum construction, no Clay claim.
- **Constants:** `c = 1/8192 = 0.0001220703125`; `delta = e^c - 1 in [0.0001220777633837710765035196704053169651875701325660726, 0.0001220777633837710765035196704053169651875701325660790]`; `a_* = log(1/delta) = 9.010852311502157306...`; `log 2 = 0.693147180559945309... > c`; `T_cert = 16`; for `Z_3` exact `S_Tcert = 35187593412609/35184372088832 < e^c < S_15 = 4398851866625/4398046511104`; for `Z_4` exact `S_1 = 729/64` and exact threshold inequality `S_16 < e^c < S_15`.
- **Files:** `REPORT.md`; `CLAIM.md`; `interval_cert.py`; `certify_critical.py`; `certify_finite_groups.py`; `verify_certificates.py`; `corruption_tests.py`; `checks.py`; `checks.log` (**30 PASS / 0 FAIL** plus in-suite **43 PASS / 0 FAIL** corruption checks); `certificates/critical.json`; `certificates/finite_groups.json`.
- **One-line public summary:** Machine-checked interval certificates decide the finite-`N` single-time trace sign at the exact critical threshold of both 2D gauge benchmarks in opposite directions, plus exact rational Sturm/PSD spectra and thresholds for 4D finite-group `Z_3` and `Z_4` transfer operators.
- **Opening exploited -> result -> ledger status change:** exploited the previously certified 2D SU(2)/U(1) threshold brackets and spectra, the single-time trace trichotomy/equality-boundary result, the finite-group `1^3` Sturm/PSD certificate, and the atom-dichotomy/no-escape framework -> produced independent directed-rounding critical-threshold brackets, new exact-critical finite-`N` sign decisions at `s_*` in both 2D benchmarks without `(CTL)`/`(P)`, new exact rational `Z_3`/`Z_4` 4D `1^3` spectral/Sturm/PSD certificates with `T_cert=16` and `26`/`63` excited states, an independent verifier, and 43 corruption rejections -> moves the single-time `X_cont(s)<=c` ledger item from a classified boundary with only strict-margin/equality-abstract results to certified finite-`N` equality-boundary decisions in both exact 2D benchmarks (opposite signs), and moves the `(P)_s`/no-escape ledger item with exact finite-group `Z_3`/`Z_4` finite-atom branch certificates; actual-Wilson inputs remain `OPEN`.

---

## 1. Definitions and exact targets

1. **2D SU(2) principal-box benchmark (`sigma=1`).** The tuned coupling `beta_N` is the unique positive solution of `N^2 (-log(I_2(beta_N)/I_1(beta_N))) = 1`; the level ratio is `r_m = I_{m+1}(beta_N)/I_1(beta_N)` and the continuum single-time trace is
   `X_cont(s) = log sum_{m>=0} exp(-(2/3) s^2 m(m+2))`.
   The finite-`N` box trace at scale `s` is `X_N(s) = log(1 + sum_{m>=1} r_m^{2 N^2 s^2})`; it is strictly decreasing in `s > 0` because `0 < r_m < 1`.
2. **2D U(1) critical benchmark (`gamma=1`).** With exact `beta_N = N^2`, `r_k = I_k(N^2)/I_0(N^2)`, and
   `X_cont(s) = log(1 + 2 sum_{k>=1} exp(-s^2 k^2))`, `X_N(s) = log(1 + 2 sum_{k>=1} r_k^{2 N^2 s^2})`, again strictly decreasing in `s > 0`.
3. **Threshold `c`:** `c = 1/8192 = 2^{-13}`. The single-time condition `X_cont(s) <= c` has a unique critical root `s_* > 0` in each benchmark because `X_cont` is continuous and strictly decreasing with `X_cont(0+) = +infinity`, `X_cont(infinity) = 0`, and `0 < c < X_cont(1)`.
4. **4D finite-group `1^3` Wilson transfer operators.** On the one-site spatial torus `1^3` with abelian group `Z_q`, spatial plaquettes are trivial and the exact transfer operator factorizes over the three spatial links as `T_q = A_q^{\otimes 3}`, where `A_q` is the symmetric stochastic single-link Wilson transfer matrix (circulant with plaquette weights normalized by their sum). At the selected rational couplings, `A_3` has weights `(4,1,1)/6` and eigenvalues `1, 1/2, 1/2`; `A_4` has weights `(9,3,1,3)/16` and eigenvalues `1, 1/2, 1/2, 1/4`. The box trace at temporal extent `T` is `Tr(T_q^T) = (Tr(A_q^T))^3` and `X_q(T) = log Tr(T_q^T)`.

All internal lineage is credited by topic in Section 7; no external data are used.

---

## 2. Certified computation method

### 2.1 Directed-rounding interval arithmetic

`interval_cert.py` implements pure-standard-library outward-rounded decimal intervals with 56-digit contexts (`ROUND_FLOOR` for lower endpoints, `ROUND_CEILING` for upper endpoints). Addition, subtraction, multiplication, division, integer powers, `exp`, `log` and modified Bessel `I_n` are enclosed by proved monotone series with explicit remainder bounds:

- `exp(x)`: binary range reduction to `|v| <= 1/4`, degree-64 Taylor polynomial plus Lagrange remainder `<= 2 |v|^65/65!`, repeated interval squaring.
- `log(x)`: binary range reduction `x = 2^e m`, `m in [1,2)`, `2 atanh((m-1)/(m+1))` with 110 terms and geometric tail; `ln 2` enclosed once by the same series with 96 terms.
- `I_n(x) = sum_{k>=0} (x/2)^{n+2k}/(k!(n+k)!)`: positive series evaluated in outward rounding until the term ratio is `< 1/2` and the proved geometric tail is below `1e-50` relative; monotonicity in `x` gives interval enclosures.

No floating-point `math` value enters any certificate inequality. All series truncation tails and geometric sum tails are proved bounds; no finite-difference or numerical ODE approximation is used.

### 2.2 Critical thresholds

`certify_critical.py` bisects `X_cont` with `M = 20` explicit terms and proved monotone tails (for SU(2) the tail after `m=20` is bounded by `exp(-alpha*21*23)/(1-exp(-alpha*45))`; for U(1) after `k=20` by `2 exp(-alpha*441)/(1-exp(-alpha*43))`) until the rational bracket width is `< 1e-22`. At the lower endpoint `X_cont(s_lo) > c` and at the upper endpoint `X_cont(s_hi) < c` are both certified by outward-rounded intervals, which together with strict monotonicity proves `X_cont(s_*) = c` for a unique `s_*` inside the bracket.

### 2.3 Exact-critical finite-`N` trace decision without `(CTL)`/`(P)`

For each `N in {4,8,16,32}`:

- SU(2): `beta_N` is bracketed by interval bisection using the strictly decreasing tuning function `N^2(-log(I_2/I_1))`, with certified signs `>1` at `beta_lo` and `<1` at `beta_hi` (bracket widths around `5.5e-17`). Because `I_{m+1}/I_1` is increasing in `beta`, ratio bounds use `beta_lo` for lower and `beta_hi` for upper endpoints. The geometric tail uses the proved ratio inequality `I_{m+1}/I_1 <= (I_2/I_1)^m` with `M=20`.
- U(1): `beta_N = N^2` exactly; ratio bounds use `I_k/I_0 <= (I_1/I_0)^k` (Bessel log-concavity) with `M=20`.
- For each endpoint `s_lo`, `s_hi` of the certified `s_*` bracket, the exact finite-`N` trace `X_N(s)` is enclosed. Since `X_N(s)` is strictly decreasing in `s` and `s_lo < s_* < s_hi`, `X_N(s_hi) <= X_N(s_*) <= X_N(s_lo)`. When both endpoint enclosures lie strictly on the same side of `c`, the sign of `X_N(s_*) - c` is certified at the exact irrational point `s_*` without evaluating `s_*` itself and without any spectral-limit hypothesis.

### 2.4 Exact rational `Z_3`/`Z_4` spectral and Sturm certificates

`certify_finite_groups.py` constructs `A_3, A_4` in exact `Fraction` arithmetic, checks symmetry, positive entries, row sums `1`, and computes exact nullities of `A_q - lambda I` to certify the claimed eigenvalues and multiplicities (all eigenspaces span `Q^q`, so `A_q` is diagonalizable over `Q`; positive rational eigenvalues give positive definiteness and hence PSD for `A_q` and `T_q = A_q^{\otimes 3}`). Tensor-product eigenvalues with multiplicities are computed by triple convolution of the single-link spectrum and verified to sum to `q^3`. The monic characteristic polynomial of `T_q` is built exactly from the eigenvalue multiset; its square-free part, exact Euclidean gcd with the derivative, and exact rational Sturm chain are computed. Each claimed distinct root is isolated by exact Sturm root counts in a rational interval and its multiplicity is certified by exact repeated division by `(x - lambda)`. Exact rational trace sums `S_T = Tr(T_q^T) = sum mult * lambda^T` are compared with outward-rounded `e^c`: `S_Tcert < e^c < S_{Tcert-1}` certifies `T_cert`.

### 2.5 Independent verifier and corruption controls

`verify_certificates.py` reads only stored JSON endpoints/coefficients and re-evaluates every defining inequality from definitions with separately written interval, gaussian-elimination, polynomial, Sturm and exact-Fraction code. `corruption_tests.py` runs 4 positive controls (valid certificates accepted, including deep copies) and 39 single-field mutations (threshold bracket swap/width/endpoint, flag/bound/constant corruption, beta/tuning/decision/beta_N/trace mutations, unexpected/missing `N`, matrix entry/symmetry/row-sum/eigenvalue/charpoly/root-interval/multiplicity/Sturm/threshold/schema mutations). All 43 checks pass with every mutant rejected.

---

## 3. Results

### 3.1 Certified critical single-time thresholds

| Benchmark | `s_*` bracket (width `5.293955920339377e-23`) | `X_cont(s_lo)` | `X_cont(s_hi)` |
|---|---|---|---|
| 2D SU(2), `sigma=1` | `[2.1225989508054868832175818768050711005113129203891730870, 2.1225989508054868832176348163642744942825046905454655646]` | `> c` (lower bound exceeds `c`) | `< c` (upper bound below `c`) |
| 2D U(1), `gamma=1` | `[3.1151243140623345002752701851070522842679366704032872807, 3.1151243140623345002753231246662556780391284405595797583]` | `> c` | `< c` |

The brackets agree with the previously certified seed values to better than `1e-20` and are about three orders narrower (`< 1e-22`).

### 3.2 Exact-critical finite-`N` decisions at `X_cont(s_*) = c`

Certified decisions for `X_N(s_*)` compared with `c` (no `(CTL)`/`(P)` used):

| `N` | 2D SU(2) decision | certified lower gap `X_N(s_*)-c` | 2D U(1) decision | certified lower gap `c-X_N(s_*)` |
|---:|---|---:|---|---:|
| 4 | `above_c` (`> c`) | `6.836427739593524e-13` | `below_c` (`< c`) | `3.363191718274117e-5` |
| 8 | `above_c` (`> c`) | `4.048336163850076e-14` | `below_c` (`< c`) | `9.037342781324118e-6` |
| 16 | `above_c` (`> c`) | `2.499657615888884e-15` | `below_c` (`< c`) | `2.299861024029478e-6` |
| 32 | `above_c` (`> c`) | `1.557673861609248e-16` | `below_c` (`< c`) | `5.775162179789127e-7` |

For example, at `N=32` in SU(2), `X_32(s_lo)` is enclosed in `[0.00012207031250015576738616092481076572570436467069473366247, 0.00012207031250015576742591106350674646437837867767113775299]` and `X_32(s_hi)` is enclosed in `[0.00012207031250015576738610606023514399987140012303399802214, 0.00012207031250015576742585619893112473854539824817171218509]`; both lower endpoints exceed `c = 0.0001220703125`, proving `X_32(s_*) > c`. For U(1) at `N=32`, both upper endpoints (`0.000121492796282021087232895465...` at `s_lo` and `0.000121492796282021087232855376...` at `s_hi`) are below `c`, proving `X_32(s_*) < c`.

In both benchmarks the certified gaps decrease by factors close to `16` per doubling of `N`, consistent with the established `O(N^{-4})` (SU(2) tuned) and `O(N^{-2})` (U(1) critical) rates, but the decision above uses only finite-`N` interval bounds, not any rate theorem or limit assumption.

**Interpretation.** The continuum limit at equality `X_cont(s_*) = c` cannot decide `(B_tun)` in general (abstract equality family elsewhere in the campaign). In both exact 2D benchmarks the finite-`N` single-time sign nevertheless decides the box at exact equality, in opposite directions: the tuned 2D SU(2) finite box violates the bound at `s_*` (approach from above), while the critical 2D U(1) finite box satisfies the bound at `s_*` (approach from below). The sign certificate is a pure finite-`N` computation; it does not prove convergence of `X_N(s_*)` and makes no actual-Wilson claim.

### 3.3 Exact rational `Z_3` and `Z_4` `1^3` transfer spectra and thresholds

| Toy | dimension | single-link eigenvalues | transfer eigenvalues `lambda` (multiplicity) | excited states | `T_cert` | exact threshold inequality |
|---|---:|---|---|---:|---:|---|
| 4D `Z_3` `1^3` | 27 | `1^1, (1/2)^2` | `1` (1), `1/2` (6), `1/4` (12), `1/8` (8) | 26 | 16 | `S_16 = 35187593412609/35184372088832 < e^c < S_15 = 4398851866625/4398046511104` |
| 4D `Z_4` `1^3` | 64 | `1^1, (1/2)^2, (1/4)^1` | `2^{-m}` with multiplicity `C(6,m)`, `m=0..6` | 63 | 16 | `S_16 = (1+2^{-16})^6 < e^c < S_15 = (1+2^{-15})^6` |

Both matrices are certified symmetric, strictly positive stochastic, positive definite (all rational eigenvalues positive) and diagonalizable over `Q`; Sturm certificates give exactly `4` (`Z_3`) and `7` (`Z_4`) distinct positive roots with exact repeated-division multiplicities summing to `27` and `64`, and exact gcd degrees `23` and `57`. Exact trace identities `X_{Z_3}(T)=3 log(1+2^{1-T})` and `X_{Z_4}(T)=6 log(1+2^{-T})` hold at `T=1,15,16` (and follow for all `T` from the certified rational eigenvalue multisets). Both are finite-atom branches on a finite-dimensional space: `(CTL)` is automatic and `(P)` fails, with excited-state count `q^3 - 1 = 26, 63` growing beyond the `Z_2` seed value `7`.

---

## 4. Proof/obstruction logic and label scope

- **Critical threshold brackets (`PROVED`, model benchmark):** `X_cont` is a sum of strictly decreasing positive exponentials, hence strictly decreasing on `s>0`; the certified interval signs at `s_lo`, `s_hi` therefore isolate a unique root `s_*` with `X_cont(s_*)=c`.
- **Exact-critical finite-`N` sign (`PROVED`, model benchmark, no CTL/P):** monotonicity of `X_N(s)` in `s` places `X_N(s_*)` between the certified enclosures at `s_hi` and `s_lo`; both endpoint enclosures being on the same strict side of `c` proves the claimed sign at the exact irrational critical point. This does not assume or prove convergence of `X_N(s)` and is not a 4D Wilson statement.
- **Finite-group spectra (`PROVED`, defined finite matrices):** exact nullity computations over `Q` show `A_q` is diagonalizable with the claimed positive rational eigenvalues; hence `T_q=A_q^{\otimes 3}` is diagonalizable with the product eigenvalues counted by triple convolution, is positive definite, and has the stated exact characteristic polynomial. Exact Sturm/gcd/multiplicity and exact rational trace comparisons certify the root structure and threshold `T_cert=16`. If the transfer operator is interpreted as the finite-dimensional single-site-torus `Z_q` model, `(CTL)` holds trivially and `(P)` fails (finite atoms).
- **Not claimed / `OPEN`:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, single-time `X_cont(s)<=c`, `(B_tun)`, Smith `E`, mass gap and Clay. The abstract equality-boundary ambiguity remains; only the two exact 2D benchmarks and finite-group toys are certified.

---

## 5. Ledger changes and consumer notes

| Ledger target | Previous state | This package | Actual 4D SU(2) Wilson scope |
|---|---|---|---|
| Single-time `X_cont(s)<=c` decision without full `(CTL)/(P)` | OPEN: boundary classified; strict margin/equality abstract only | Certified tight critical brackets for both 2D benchmarks; new exact-critical finite-`N` sign decisions at `X_cont(s_*)=c` (SU(2) above, U(1) below) for `N=4,8,16,32`, decided without convergence, `(CTL)` or `(P)` | remains `OPEN` |
| `(P)_s` / no-escape / infinite-atom alternatives | OPEN; model finite/infinite branches seeded | New exact rational `Z_3`/`Z_4` 4D `1^3` finite-atom branch certificates (`26`, `63` excited states; `q^3-1` growth), exact thresholds `T_cert=16`, PSD/Sturm/diagonalizability | remains `OPEN` |

**Consumer notes:** (i) Every certificate inequality is rechecked from definitions by the independent verifier; (ii) 39 single-field mutations are rejected (43 PASS / 0 FAIL in the corruption suite); (iii) finite-`N` critical sign certificates can be used downstream whenever a consumer needs a finite-box statement at the exact critical scale without assuming `(CTL)`/`(P)`; (iv) no toy/2D/finite-group result substitutes for actual-Wilson inputs.

---

## 6. Reproducibility

From the package directory, pure Python 3 standard library, no network or external data:

```sh
python3 checks.py                 # regenerates certificates, verifies, runs corruption suite + extra checks: 30 PASS / 0 FAIL; writes checks.log
python3 certify_critical.py       # rewrites certificates/critical.json
python3 certify_finite_groups.py  # rewrites certificates/finite_groups.json
python3 verify_certificates.py all  # VERIFY PASS [critical]; VERIFY PASS [finite_groups]
python3 corruption_tests.py       # SUMMARY corruption/test checks: 43 PASS, 0 FAIL
```

Deterministic parameters: precision `PREC=56` decimal digits; continuum tail `M=20`; threshold bisection width target `1e-22`; tuning bisection width target `1e-16`; exact `Fraction` for all finite-group matrices, nullities, polynomials, Sturm chains and trace sums.

---

## 7. Credits and scope guardrails

- **Internal lineage (quoted definitions/results):** the principal-box campaign's certified benchmark threshold and spectrum package (2D SU(2) tuned and 2D U(1) critical thresholds, interval method, `Z_2` `1^3` Sturm/PSD toy, finite-window `(P)` obstruction); the single-time trace trichotomy/equality-boundary and consumer-constant package; the atom-dichotomy/2D no-partial-escape package; the equality-boundary counterexample and finite-group transfer-matrix definitions from the principal-box seeds. No external data or unlicensed material were used.
- **Toy-to-Wilson guard:** every result here is either an exact interval certificate for a 2D lattice-gauge benchmark transfer operator or an exact rational linear-algebra/Sturm certificate for a finite-group 4D `1^3` transfer operator. None is a theorem or counterexample for principal-tuned 4D SU(2) Wilson Yang-Mills. Actual 4D Wilson `(P)_s`, `(CTL)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
