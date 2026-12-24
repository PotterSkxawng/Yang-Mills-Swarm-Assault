# Certified rational/interval replication engine and independent report audit

**Scope.** An independent pure-stdlib certified-computation engine and a 114-check replication battery for flagship report finite algebra, exact series, spectra, interval thresholds, and exact counterexamples. The engine reads no files, uses no third-party packages, and produces a machine-readable audit table. Actual 4D SU(2) Wilson targets are not proved or refuted here.

---

## 0. Verdict

1. **Engine and battery:** `cert_engine.py` + `replicate_w38.py` run cleanly with **114 PASS / 0 FAIL** (`replication.log`, `audit_table.csv`, `replication_results.json`).
2. **Flagship report finite claims independently reproduced:** report principal-box thresholds (all 8 tabled values + monotonicity + zero-flux identity), report sharp compression theorem and Bessel table, report constant ledger and 15x dilation integers, report minimal finite-sampling collisions and Newton reconstruction, report exact 2D SU(2) tuned-box tower (including the finite-N=4 Bessel threshold), report exact beta-series through beta^16, partial beta^18, and Borel-log ledger.
3. **Two display-rounding errata found (no theorem or inequality changes):**
   - report's table labelled "upper" rounds to four significant digits, and five entries round *down* below the true upper endpoint (details in §4.1); use the outward ceilings listed there.
   - report prints exact Fraction endpoints through `float()` / `%.17g`, which is double-rounded rather than outward: `G(1/4096)`, `G(1/4097)`, and `Phi(c)` differ from the exact enclosures in their last printed digit by <= 1 double ulp (details in §4.2).
4. **Scope reaffirmed:** report's beta^18 coefficient is the cost<=16 partial coefficient only; full beta^18 remains open. report's finite-N=8,16,32 rows and 4D free-gas sum were not re-run here (only N=4 was re-certified); no extrapolation is claimed.
5. **Actual 4D SU(2) Wilson mass gap, (B_tun), H2, and all Clay targets remain `OPEN`.** The audit certifies finite arithmetic/interval/model statements only.

---

## 1. Engine design and soundness (`cert_engine.py`)

| Component | Representation | Rigour |
|---|---|---|
| Interval endpoints `IV` | exact `fractions.Fraction` | exact outward `+ - * /`, integer powers, reciprocal |
| `exp_iv`, `ln_iv`, `sqrt_iv` | Decimal at precision >= 90, converted to Fraction | Python Decimal `exp/ln/sqrt` are correctly rounded; padded outward by 20 decimal digits (~10^19 ulps) |
| `pi_iv` | exact rational Machin formula `16 atan(1/5) - 4 atan(1/239)` | alternating-series bracket `[S,S+t]` / `[S-t,S]` with explicit next-term bound |
| `theta3_iv`, `theta_free_iv` | exact rational series + outward exp | positive-term geometric tail bound `first/(1-ratio)` |
| `F2d_iv` | 2D SU(2) tower `sum exp(-x m(m+2)/3)` | positive-term tail `first/(1-ratio)` with ratio `exp(-x(2m+5)/3)` |
| `bessel_I_iv` | positive power series `sum (x/2)^(n+2k)/(k!(n+k)!)` | decreasing ratio tail bound after the peak term |
| exact algebra helpers | `Fraction` | power sums, Newton identities, characteristic-polynomial reconstruction, truncated power-series ring over Q |

Engine self-tests (6 checks) verify the first 100 digits of pi, pi width < 1e-90, `exp(1)exp(-1)` contains 1, `ln(exp(1/7))` contains 1/7, `sqrt(2)^2` contains 2, and `theta3(1) = 1.7726372048...`.

---

## 2. Independent replication battery (`replicate_w38.py`)

| Section | Audited claims | Checks | Result |
|---|---|---:|---|
| S0 | engine self-tests | 6 | PASS |
| S1 | core constants, report ledger, report constants, dilation ratios, `c_* = 3 pi^2/11` | 28 | PASS |
| S2 | report threshold table, theta_free values, monotonicity, zero-flux identity | 20 | PASS |
| S3 | report quadratic maximum, exact 2x2 sharpness, Bessel sharp-tail table, ratio identity `4-r_N` | 18 | PASS |
| S4 | report five minimal collision pairs, exact Delta p, Newton reconstruction with signs, floor example | 16 | PASS |
| S5 | report exact Bessel-ratio beta-series, beta^16 split, area-16 sums, Borel-log ledger | 13 | PASS |
| S6 | report 2D SU(2) x_B, x_0, x_B-a_*, M_eff, X(a_*)-c, leading expansion, finite-N=4 threshold | 7 | PASS |
| S7 | exact 15x dilation integer inequalities; Z5/Z4 block-map enumerations | 3 | PASS |
| S8 | report float-rendered display-precision adjudication | 3 | PASS |
| **Total** | | **114** | **0 FAIL** |

---

## 3. Selected independently certified values

### 3.1 Core ledger

| Quantity | Certified interval/agreement in this run |
|---|---|
| `c` | `1/8192` exact |
| `delta = e^c - 1` | `1.220777633837710765035...e-4` |
| `a_* = log(1/delta)` | `9.010852311502157306090797389...` |
| `r_min = (1-delta)/(1+delta)` | `0.999755874275554883...` |
| `M_inf = 1 - e^{-2c}` | `2.441108251027834869...e-4`, `1/4097 < M_inf < 1/4096` |
| `Phi_vol(c)` | `2.3014909716850122960...e-4 < 2/137`; margin `63.430794756919...` |
| `x_crit` | `9.54427902658961947...e-4 = 7.8186733786... c` |
| `sqrt(3) pi` | `5.441398092702653...` |
| `c_* = 3 pi^2 / 11` | `2.691710291206... > 2` |
| box ratios | `2 log 128 / log(63/32) = 14.32547591...`; `2 log 548 / log(63/32) = 18.61909135...` |

### 3.2 report principal-box thresholds

All eight reported values agree to their printed digits and are strictly increasing:
`Omega_crit(0.21)=9.509613594...`, `0.25 -> 9.837230643...`, `0.30 -> 10.161435858...`, `0.40 -> 10.646884723...`, `0.50 -> 11.008921786...`, `1 -> 12.091537311...`, `2 -> 13.145993904...`, `10 -> 15.567409008...`; zero-flux identity `Omega^0(1)=Omega_crit(1/4)=Omega_crit(0.25)` verified.

### 3.3 report sharp compression and Bessel table

The scalar quadratic maximum identity and the explicit two-state rank-one `K` sharpness construction hold exactly over Q for all tested rational `(a,b,M)` samples. For `N=4` the independently computed `(rho_sharp, rho_W36, delta_sharp)` intervals agree with the table to its printed four significant digits, and `rho_W36/rho_sharp = 4-r_N` is verified in interval arithmetic for beta = 0.5, 1, 1.5, 2.0.

### 3.4 report minimal collisions

All five pairs `(M=1..5)` have equal power sums `p_1..p_M`, the exact reported first differences `4/25, -9/128, 720/28561, -63/8000, 175/55296`, and distinct characteristic polynomials recovered by Newton identities with the correct alternating signs. The floor example `T_6=4 != 3T_2=3` passes.

### 3.5 report exact series and Borel ledger

Independently expanded from `rho_j = (2j+1) I_{2j+1}/I_1` in exact `Fraction` power series:

- `E_c1(beta)`: beta^4..beta^16 coefficients all match, including
  `beta^16 = -3427667/11415217766400`, split as all-half `-4103867/11415217766400` plus mixed `161/2717908992`.
- Partial beta^18 coefficient `-2733896513/136982613196800` matches with its stated cost<=16 scope.
- Corrected area-16 distribution `7160/32768 + 3136/8192 + 6272/2048 = 15007/4096` over 16568 supports.
- Leading Borel-log ledger: area<=16 cumulative `K = -8350288`, mixed terms `-11520` and `-10752`, total `-8372560/pi`.

### 3.6 report exact 2D SU(2) tower

Rigorous bisection with positive-term `F(x)=sum_{m>=1} exp(-x m(m+2)/3)` tails certifies:

| Quantity | Certified value |
|---|---|
| `x_B` (`F(x_B)=delta`) | `9.010852611921107451523...` |
| `x_0` (`F(x_0)=1`) | `0.486569500586318051125...` |
| `x_B - a_* = log M_eff(x_B)` | `3.004189501454325511015...e-7` |
| `M_eff(x_B)` | `1.000000300418995271210...` |
| `X(a_*) - c` | `+3.6670020788767534773e-11 > 0` |
| `(M_eff-1)/e^{-5x_B/3}` | `1.0000000007393...` (`1 + 7.39e-10`) |
| finite `N=4` threshold `x_4*` | `9.0108526175218480159...` (matching the reported `9.010852617521848`) |

The finite-N=4 value is certified using Bessel series with explicit geometric tail and the explicit `m>=7` tower tail; it is a finite-Bessel calibration check, not an actual 4D Wilson result.

---

## 4. Errata and adjudications

### 4.1 report table heading "upper" rounds down in five entries (display erratum)

The reported table values are rounded to four significant digits, but five are below the true certified upper endpoint; relabel them as rounded displays or round outward:

| `(beta,N=4)` | quantity | true value (this run) | printed | safe 4-sig-fig ceiling |
|---|---|---:|---:|---:|
| 0.5 | `rho_sharp` | `5.7622330e-4` | `5.762e-4` | `5.763e-4` |
| 1.0 | `rho_sharp` | `3.1640139e-3` | `3.164e-3` | `3.165e-3` |
| 1.0 | `delta_sharp` | `9.1774918e-2` | `9.177e-2` | `9.178e-2` |
| 2.0 | `rho_sharp` | `1.6114267e-2` | `1.611e-2` | `1.612e-2` |
| 2.0 | `delta_sharp` | `26.163182` | `26.16` | `26.17` |

No theorem, ratio identity, or cutoff conclusion changes.

### 4.2 report exact endpoints rendered through float (display erratum)

report's `I.__repr__` prints `float(lo)/float(hi)` via `%.17g`. The underlying exact intervals and the reported inequalities are correct, but three printed decimals are double-rounded rather than outward:

| Quantity | exact enclosure (this run) | printed in report |
|---|---|---|
| `G(1/4096)` | `9.0106691619386749577...` (16-dp round `...6750`) | `9.0106691619386758` |
| `G(1/4097)` | `9.0109133323781274955...` (16-dp round `...1275`) | `9.0109133323781272` |
| `Phi(c)` | `2.3014909716850122960...e-4` (17+ sig `...0123e-4`) | `2.3014909716850124e-4` |

Deviations are `8.4e-16`, `3.0e-16`, `1.0e-20`, all within about one double-precision ulp. The exact ordering `G(1/4096) < a_* < G(1/4097)` and all 43 report checks are unaffected. Consumers needing certified digits should take the exact rational endpoints, not the float-rendered string.

### 4.3 Confirmed scope boundaries

- report: all exact algebra through cost 16 is reproduced; beta^18 is only the cost<=16 partial coefficient and remains `OPEN` for full area-18/mixed cost-18.
- report: the exact 2D tower and N=4 threshold are reproduced; the finite-N=8,16,32 rows and the 4D free-gas sum are outside this run.
- earlier working reports/report consumer transfers remain conditional on their named hypotheses as stated in those reports; nothing here promotes them to actual 4D Wilson statements.

---

## 5. Reproducibility package and consumer bridge

Package contents: `cert_engine.py` (engine), `replicate_w38.py` (114-check battery), `replication.log` (full PASS/FAIL transcript), `audit_table.csv` (one row per check), `replication_results.json` (machine-readable results).

Reproduce from the package directory with pure Python 3 stdlib:

```sh
python3 cert_engine.py
python3 replicate_w38.py
```

Consumers: use the exact rational enclosures or the `audit_table.csv` status column; replace report "upper" table cells with the outward ceilings in §4.1 and report printed decimals with §4.2 where certified display digits are required. The engine is reusable for interval root/tail checks, exact series/ledger expansion, Bessel/theta enclosures, and exact rational certificate audits.

**Final labels.** Engine soundness, all 114 finite exact/interval checks, reproduced finite constants/series/collisions/2D-tower enclosures, and exact integer/enumeration certificates: `PROVED` (scope limited to the listed finite checks and 2D/lower-dimensional models). Rounded table displays and finite-N=4 calibration: `NUMERICAL` with `PROVED` interval/tail bounds. earlier working reports erratum items: display-precision errata only. Actual 4D SU(2) Wilson `(B_tun)`, H2, mass gap, and Clay targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
