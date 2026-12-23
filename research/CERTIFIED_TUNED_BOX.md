# report - Certified interval/PSD/spectral computation for the tuned-box B-degree and multiplicity gap

**Slot:** report · **Campaign:** C05 (zero-free to B°/tuned-box criterion for actual Wilson) · **Role:** Computation/Certification 2 (E2) · **Wave:** report · **Date:** 2026-12-23

**Files (all writes in `the working archive`):** `REPORT.md`; `certlib.py` (pure-stdlib exact dyadic interval engine, P=320 bits, outward rounding, finite Taylor/atanh series with rational remainder bounds); `build_certificates.py` -> `certificates.json` (38 KB machine-checkable witness file) + `build.log`; `verify.py` (independent re-verification + corruption suite) -> `verify.log` (**base 0 failures; corruptions 15/15 REJECTED**); `make_tables.py` -> `tables.txt`.

**Labels (strict):** `PROVED` (exact rational algebra, exact PSD matrix factorizations, certified interval inequalities), `NUMERICAL` (decimal renderings and Decimal cross-checks only), `COUNTEREXAMPLE` (abstract finite-rank/tensor/geometric families against the naive edge criterion; and 2D SU(2) Wilson failure of the bare `eps=0` edge criterion), `OPEN` (actual 4D SU(2) Wilson `B°`/`(B_tun)`, `(P)`, `tau*m_phys`, mass gap). Nothing here is a 4D Wilson theorem and Clay remains unsolved.

---

## 0. Verdict at a glance

1. **Certified constants (`PROVED`, interval width < 1e-82).** With exact `c=1/8192`, the engine certifies `delta=e^c-1=1.220777633837710765035197...e-4` (width 5.7e-87), `a_*=-log delta=9.01085231150215730609079738967...` (width 9.0e-83), `log8192-a_*=6.103577713171633322018928...e-5`, and exact `log(1+delta)=c`, hence `a_inf:=a_*+log(1+delta)=a_*+1/8192=9.01097438181465730609079738967...`. The 50-digit value agrees with report/055/419; the stale 12-dp print `a_*=9.010852311503` is rejected by the containment verifier (it is off by 8.4e-13; mutation test). Short-time constants certified: `delta^(1/32)=0.7545836530640786...`, `eta_*^(1/32)=0.7879123951264441...`, with `delta^(1/32)<eta_*^(1/32)`.
2. **Certified finite-rank/multiplicity boundary witnesses (`PROVED`/`COUNTEREXAMPLE`).** For symmetric strictly positive stochastic `T_d(r)=(1-r)J_d/d+rI_d`, exact rational factorization `T-rI=(1-r)uu^T/d` and `I-T=(1-r)(I-uu^T/d)` certifies eigenvalues `1` and `r` (multiplicity `d-1`) and `Tr T^N=1+(d-1)r^N`. Exact/interval certificates (i) bracket the sharp two-state boundary at `r=delta` to within 1e-30 (`d=2` pass/fail), (ii) certify failure of the naive criterion `q=-N log r >= a_*+eps` for `(d,eps)=(3,0.3),(5,1),(10,2)` with `q>a_*` strictly (e.g. `d=3,eps=0.3`: `q=9.31085...`, `d_B=8.617705...<a_*`), (iii) certify the sharp corrected threshold `a_*+log(d-1)` by pass/fail pairs at `±0.01` for `d=3` and `d=10` (`a_*+log2=9.7039994920621026...`, `a_*+log9=11.2080768888383766...`), including an `N=2` box-time witness. Exact moment identities `q-log M_eff=-log S_N` and sandwich `r_1^N<=S_N<= (d-1)r_1^N` pass on five rational spectra.
3. **Certified infinite-spectrum and entropy obstructions (`PROVED`/`COUNTEREXAMPLE`, abstract transfer class).**
   - Simple-spectrum geometric tower `{1,r,r^2,...}` has exact B° threshold `a_inf=a_*+1/8192`, certified by the exact identity `e^{-a_inf}=delta/(1+delta)` (interval overlap) and witnesses: at `q=a_*+c/2` (so `q>a_*`) the trace sum is `S=1.220852...e-4>delta` (fail); at `q=a_*+c+0.001` pass.
   - `D=10` tensor product `T_2(r)^{tensor 10}` has `S=(1+r)^10-1`; at single-site edge `q=a_*+0.5>a_*`, `S=7.406858...e-4>delta` (fail; `X~7.40e-4`), and pass/fail witnesses bracket the entropy shift `log 10`: `q=a_*+log10±0.05`.
   - These are exact certified counterexamples to any multiplicity-free edge criterion `q>=a_*+eps`; they are not actual Wilson counterexamples.
4. **Certified 2D SU(2) Wilson heat-kernel tuned box (`PROVED` interval computation; exact solvable 2D gauge theory, NOT 4D).** For `Z(x)=sum_{m>=0} exp(-x m(m+2)/3)`, `X(x)=log Z(x)` (strictly decreasing):
   - Adaptive truncation at tail target `2^-200` needs `M=5` for `x in [a_*,10]` and `M=4` at `x=12`; certified tail-upper geometric bounds are stored (e.g. `2.43324e-63` at `x=a_*`) and minimality `M-1` fails is checked (`certlib.Z2d_interval`, `tail_bound_for_M`).
   - **Bare edge criterion fails with certified positive margin:** `X(a_*)-c in [3.667002078876753477e-11, ...]` (width < 1e-45), i.e. `X(a_*)>c` in an actual 2D Wilson gauge theory although `T E_1=x=a_*`.
   - **Exact tuned-box threshold bracketed to width 2e-45:** `x_B=9.010852611921107451523348491186...`, `x_B-a_*=3.0041895014543255e-7`, `M_eff(x_B)-1=3.0041899527120987e-7`, `e^{-5a_*/3}=3.0041914546841414e-7`, and the difference `(x_B-a_*)-e^{-5a_*/3}=-1.95323e-13` is certified. Hence `B°` holds iff `x>=x_B`; `log M_eff(x_B)=x_B-a_*` is certified by interval overlap; the 2D physical product `tau*m_phys=s E_1=x` at threshold equals `x_B` (certified bracket). Explicit two-sided box margin: `x>=x_B` is sufficient and `x>=a_*` necessary, with gap `x_B-a_*=3.0042e-7`.
5. **Red-team / corruption suite.** `verify.py` recomputes every enclosure and inequality from definitions (no trust in stored endpoints; stored intervals only as claimed supersets), and rejects **15/15** mutations: stale `a_*` print, shifted `a_*`, doubled `c=1/4096`, sign-flipped 2D margin, collapsed `x_B` bracket, downward-tampered tail `M`, flipped witness status, flipped edge-above flag, non-PSD `r=5/4`, flipped geometric status, tampered tensor `S`, shifted `M_eff`, out-of-band leading comparison, stale Decimal cross-check, tampered moment identity.
6. **Actual 4D SU(2) Wilson `B°`/`(B_tun)`, `(P)`, `tau*m_phys`, mass gap: `OPEN`.** No actual-Wilson estimate is proved or refuted; C06 artifacts were not present at run time, but the adaptive tail engine and certificate schema are directly importable.

---

## 1. Certification protocol and exact arithmetic

All certified endpoints are integers divided by `S=2^320` (`certlib.DI`). Every `+,-,*,/`, integer power and integer scaling rounds outward (floor for lower endpoints, ceil for upper endpoints). `exp` uses reduction to `|y|<=1/2`, Taylor partial sums, and explicit remainder `|R_k| <= |x|^{k+1}/(k+1)! /(1-|x|/(k+2))` until the scaled bound is `<=2^44/S` (series error `<=2^{-276}`). `log` uses reduction `y=2^e m`, `m in [1,2]`, and `2 atanh((m-1)/(m+1))` with remainder `2|z|^{2K+3}/((2K+3)(1-z^2))`; `ln2` is computed by the same series (`z=1/3`). No floating-point value enters any inequality. The only floating/Decimal use is (a) display, (b) Decimal root guesses for `x_B`, which are then certified by exact rational interval evaluation of `X(lo)>c>X(hi)` with a stored rational bracket; the bracket is rejected if signs fail.

For `x_B` the certificate stores `lo,hi` with width `2e-45`; certification is: `X(lo)>c` (lower interval endpoint) and `X(hi)<c` (upper interval endpoint), so by strict monotonicity/continuity of `Z` the unique root lies in `(lo,hi)`. The stored `X_at_a_star` margin uses `a_* in [a_lo,a_hi]` and monotonicity `X(a_hi) <= X(a_*) <= X(a_lo)`.

**Reproduce (all outputs saved in `the working archive`):**
```sh
python3 -u build_certificates.py > build.log 2>&1
python3 -u verify.py certificates.json > verify.log 2>&1   # base PASS 0 failures; 15/15 corruption REJECT
python3 -u make_tables.py > tables.txt 2>&1
```
`certificates.json` SHA-256 `ebc3f968dff9aa100b7f850a3ea8b22acc74b3b72607847572a935c75929ff33`; `verify.log` summary: `base_failures=0 corruptions_rejected=15/15`. `certlib.py` SHA-256 `f34b11929248d6fb723e1e9b4ec02188960bf9a5d920b417de9fbc78d6ccce7f`.

---

## 2. Certified constants and sharp thresholds

From `build_certificates.py` and `tables.txt` (intervals are exact dyadic; decimal display rounded; widths shown):

| quantity | certified value (decimal) | interval width |
|---|---:|---:|
| `delta=e^{1/8192}-1` | `1.220777633837710765035197...e-4` | 5.66e-87 |
| `a_*=-log delta` | `9.0108523115021573060907973896...` | 9.05e-83 |
| `log 8192 - a_*` | `6.103577713171633322018928...e-5` | 1.35e-82 |
| `a_inf=a_*+1/8192` | `9.0109743818146573060907973896...` | 9.05e-83 |
| `delta^{1/32}` | `0.754583653064078627394517...` | 2.16e-84 |
| `eta_*^{1/32}`, `eta_*=e^{1/2055}-1` | `0.787912395126444137059638...` | 1.29e-83 |
| `a_*+log 2` (`d=3`) | `9.703999492062102615508029...` | <1e-80 |
| `a_*+log 4` (`d=5`, `=a_*+log(d-1)`) | `10.39714667262204792492526...` | <1e-80 |
| `a_*+log 9` (`d=10`) | `11.208076888838376688881287...` | <1e-80 |

Exact identities certified: `log(1+delta)=c` (`delta/(1+delta)=e^{-a_inf}` overlap); `delta^{1/32}<eta_*^{1/32}`; `a_*<log8192` with gap `6.1036e-5`. The 60-digit Decimal cross-check (`decimal_a_star_100`) agrees with the interval midpoint to `<1e-60` and is itself independently rejected when replaced by the stale print.

**Inherited constant audit.** Confirmed: `a_*` stale rounding `9.010852311503` differs by `8.4e-13` (erratum carried from report/055/419; mutation `const_stale_a_star_printing` rejects it); `delta^{1/32}=0.7545836531` and `eta_*^{1/32}=0.7879123951` match report; the 2D leading correction identity `x_B-a_* = e^{-5a_*/3}+O(e^{-4a_*})` is quantitatively verified (difference `-1.95323e-13`); no new erratum found.

---

## 3. Certified multiplicity-gap boundary witnesses (finite-rank and infinite-rank)

**Exact theorem used (`PROVED`, finite-rank algebra).** For normalized positive spectrum `1>=r_1>=...>=r_d>=0` at box time `N`, let `S_N=sum_{j>=1} r_j^N`, `q_N=-N log r_1`, `M_eff=S_N/r_1^N`, `d_B=-log S_N`. Then `B° <=> S_N<=delta <=> d_B>=a_* <=> q_N-log M_eff>=a_*`; `r_1^N<=S_N<=(d-1)r_1^N`. The exact rational identities are machine-checked on five rational spectra (`moment_identities`) and in every witness.

**PSD spectral certificate.** For each `T_d(r)=(1-r)J_d/d+rI_d` witness, `verify.py` checks exact entrywise rational identities `T-rI=(1-r)uu^T/d`, `I-T=(1-r)(I-uu^T/d)`, symmetry, strict positivity, stochasticity, trace `1+(d-1)r`, and (for `N<=2`) exact rational matrix power trace `Tr T^N=1+(d-1)r^N`. Thus eigenvalues `1` (simple) and `r` (multiplicity `d-1`) are certified without numerical spectral estimates.

**Witness table (exact rational `r` stored in `certificates.json`; `q=-N log r` intervals; `d_B=-log S` intervals):**

| id | d | N | claim | `q` (decimal) | `q>a_*`? | `d_B` (decimal) |
|---|---:|---:|---|---|---:|---|
| `d2_boundary_pass` | 2 | 1 | pass | `9.0108523115021573` | yes | `9.0108523115021573>a_*` |
| `d2_boundary_fail` | 2 | 1 | fail | `9.0108523115021573` | no | `<a_*` |
| `d3_naive_fail_eps03` | 3 | 1 | fail | `9.3108523115021573` | **yes** | `8.617705130942` |
| `d3_corrected_pass` | 3 | 1 | pass | `9.7139994920621026` | yes | `9.020852311502` |
| `d3_just_below_corrected` | 3 | 1 | fail | `9.6939994920621026` | yes | `9.000852311502` |
| `d5_naive_fail_eps1` | 5 | 1 | fail | `10.010852311502157` | **yes** | `8.624557950382` |
| `d10_naive_fail_eps2` | 10 | 1 | fail | `11.010852311502157` | **yes** | `8.813627734166` |
| `d10_corrected_pass` | 10 | 1 | pass | `11.218076888838377` | yes | `9.020852311502` |
| `d10_just_below_corrected` | 10 | 1 | fail | `11.198076888838377` | yes | `9.000852311502` |
| `d3_naive_fail_N2` | 3 | 2 | fail | `9.3108523115021573` | **yes** | `8.617705130942` |

Boundary pass/fail pair is at `r=delta_lo - 1e-30` and `r=delta_hi + 1e-30` (sharp to `1e-30`, well inside certified `delta` interval). Every `fail` witness with `q>a_*` is an explicit certified counterexample to the naive criterion `q>=a_*+eps` (the corrected threshold adds `log(d-1)`).

**Infinite simple-spectrum tower `{1,r,r^2,...}` (`PROVED` algebra + `COUNTEREXAMPLE`).** `S=r/(1-r)`, `B° <=> r<=delta/(1+delta) <=> q>=-log((1+delta)/delta)=a_*+log(1+delta)=a_*+c=a_inf`. Exact boundary identity `exp(-a_inf)=delta/(1+delta)` is certified by interval overlap (`geometric_boundary`). Witnesses: `geom_fail_half_c` at `q=a_*+c/2` (`q>a_*`, `S=1.22085215556e-4>delta`), `geom_pass_c_plus_1e3` at `q=a_*+c+0.001` (`S=1.2195573e-4<delta`).

**Tensor-product entropy witness (`PROVED`/`COUNTEREXAMPLE`).** `T_2(r)^{tensor 10}` has spectrum `r^m` with binomial multiplicities and `S=(1+r)^10-1`. At `q=a_*+0.5>a_*`, certified `S=7.40685824837e-4>delta` (fail; `X=log(1+S)~7.40e-4>>c`). Nearby witnesses bracket `a_*+log 10`: at `q=a_*+log10-0.05`, `S=1.28344236e-4>delta` (fail); at `+0.05`, `S=1.16130029e-4<delta` (pass), both with `q>a_*`.

---

## 4. Certified 2D SU(2) Wilson heat-kernel tuned box

The exact gauge-reduced 1+1D Wilson transfer spectrum (`QUOTE` 2D_ANALOG, FVC §4.2.2) has one character state per `m>=0` and continuum principal-like limit `Z(x)=sum_{m>=0} exp(-x m(m+2)/3)`, `x=3g^2 s^2/4=2 sigma s^2`, `sE_1=x`. This is the only explicit Wilson gauge theory where B° can be decided exactly, and it is **2D**, not 4D.

**Adaptive truncation schedule (C06-compatible interface).** For `M` terms `m=0..M`, the tail is majorized rigorously by
```
Tail(M,x) = exp(-x (M+1)(M+3)/3) / (1 - exp(-x (2M+5)/3)),
```
because term ratios are `exp(-x(2m+3)/3)` and decreasing in `m`. `Z2d_interval` increments `M` until `Tail(M,x)<=2^-200`; `verify.py` checks both `Tail(M,x)<=2^-200` and `Tail(M-1,x)>2^-200` for minimality.

| x | minimal M | tail upper |
|---|---:|---:|
| `a_*` (`9.010852311502...`) | 5 | `2.43324e-63` |
| `9.0108526` | 5 | `2.43323e-63` |
| `9.01086` | 5 | `2.43294e-63` |
| `9.1` | 5 | `5.84418e-64` |
| `10` | 5 | `3.25749e-70` |
| `12` | 4 | `1.58042e-61` |

**Certified 2D tuned-box results.**
- **Failure of bare edge criterion at `x=a_*`:** `X(a_*)-c` is certified in `[3.667002078876753477e-11, ...]` (strictly positive, interval width `<1e-45`). Thus an actual 2D SU(2) Wilson theory has `q=sE_1=a_*` exactly while `B°` fails because of the excited multiplicity `M_eff>1`: this is the exact calibrated counterexample to the `eps=0` edge criterion.
- **Exact threshold:** `x_B` lies in a certified rational bracket of width `2.0e-45` around `9.010852611921107451523348491186337...`. By strict monotonicity `X(x)<=c <=> x>=x_B`. Certified `x_B-a_* in [3.004189501454325511e-7, ...]`; `x_B<log8192` certified. The 2D physical mass-gap product is `tau*m_phys=sE_1=x`, so `tau*m_phys>=x_B` is the exact tuned-box condition.
- **Effective multiplicity at threshold:** `M_eff(x_B)-1=3.004189952712098732e-7` certified; `log M_eff(x_B)` interval overlaps `x_B-a_*` interval (exact identity), and the leading analytic term `e^{-5a_*/3}=3.004191454684141359e-7` is certified with difference interval `[-1.9532298158e-13,...]`. This quantitatively certifies the multiplicity gap `x_B-a_*=log M_eff(x_B)`.

---

## 5. Red-team audit, boundary scope, and consumer bridge

1. **Adversarial checks passed.** Besides the 15 corruption mutations listed in §0, `verify.py` recomputes constants from the definition (not trusting stored intervals), rejects stale `a_*` rounding (`9.010852311503`), recomputes matrix PSD identities exactly, checks `Tr T^N` by exact rational matrix power, re-evaluates all 2D interval bounds at stored bracket endpoints, and checks tail minimality. `verify.log`: `base_failures=0 corruptions_rejected=15/15`.
2. **No circularity.** Every strict sign comparison uses recomputed certified intervals (`C["a_star"]`, `C["delta"]`), not self-reported witness values. The 2D `X(a_*)` margin uses monotonicity and the certified enclosure of `a_*`; the root bracket uses only exact rational evaluations and monotonicity of `Z`.
3. **Exact boundary of validity.** All positive results are either exact rational algebra, exact finite-rank PSD spectral witnesses, or certified 2D SU(2) heat-kernel interval arithmetic. Abstract finite/tensor/geometric families are not actual 4D Wilson transfer matrices; the 2D result is not a 4D result. Actual 4D SU(2) Wilson `B°`/`(B_tun)`, `(P)`, `tau*m_phys` and the mass gap remain `OPEN`; no top-tier/a candidate result or Clay claim is made.
4. **Consumer bridge (C05/C06/mass-gap route).**
   - Use the certified exact law `B° <=> d_B>=a_* <=> q-log M_eff>=a_*` and sharp constants `a_*`, `a_inf=a_*+1/8192`, `a_*+log(d-1)` as the canonical bench statements. Any proof thread claiming the naive `q>=a_*+eps` criterion is refuted by certified witnesses (`d=3,eps=0.3`; `d=5,eps=1`; `d=10,eps=2`; geometric tower `eps<c/2`; tensor `D=10,eps=0.5`).
   - For actual Wilson, a valid route must bound `M_eff` (excited trace) or prove `X<=c` directly; the 2D calibration shows the exact size of the required entropy shift (`3.00419e-7` at `x_B`, margin `3.66700e-11` at `a_*`).
   - Reusable code: `certlib.DI`, `exp_point/log_iv`, `Z2d_interval`, `tail_bound_for_M`, `equal_mult_matrix/check_equal_mult_structure`; `certificates.json` schema is machine-checkable by `verify.py`. C06 can import `certlib.Z2d_interval`/`tail_bound_for_M` and reuse the outward-rounded dyadic engine for character/tail series without third-party packages.
   - Suggested C05 integration: cite §2 constants, §3 sharp boundary/failure theorem, §4 certified 2D tuned-box threshold/multiplicity as the calibrated testbed; keep the 4D status label `OPEN`.

**Final labels:** `PROVED`: dyadic interval enclosures, exact rational PSD/spectral identities, 2D SU(2) heat-kernel threshold and margins. `NUMERICAL`: decimal renderings, Decimal 100-digit cross-checks, root-guess generation only. `COUNTEREXAMPLE`: abstract finite/tensor/geometric families to naive edge criteria; 2D SU(2) failure of bare `eps=0` edge criterion. `OPEN`: actual 4D SU(2) Wilson `B°`, `(B_tun)`, `(P)`, `tau*m_phys`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
