# report (C24 E4) - Certified replication engine v2 and independent report audit

**Slot:** report (Campaign C24, Computation/Certification 4) ·
**Deliverables in slot:** `REPORT.md`; `certeng.py` (pure-stdlib interval engine); `replicate_w38.py` (self-contained 120-check replication suite, deterministic, reads no files); `replication.log` (**120 PASS / 0 FAIL**, ~19 s, exit 0).

---

## 0. Verdict at a glance

1. **A reusable certified engine (`certeng.py`) is delivered and exercised end-to-end.** It combines exact `fractions.Fraction` arithmetic, outward-rounded `Decimal` interval arithmetic (directed rounding for `+ - * /` and integer powers), correctly-rounded `Decimal` `exp/ln/sqrt` with a conservative relative pad, an exact Fraction Machin-series enclosure of `pi`, and positive-series special functions (`theta3`, `theta_free`, `F2`, Bessel `I_n`) with explicit tail majorants. All 120 checks in `replicate_w38.py` pass with 0 failures.
2. **Independent replication of the report constant/threshold ledger succeeds.** The suite reproduces `c`, `delta`, `a_*`, `log(k/delta)`, `r_min`, `M_inf`, purity `G` thresholds, both `Phi` thresholds, the entire `Omega_crit` table, the `t_1/t_0` box ratios, 2D `SU(2)` tuned-box roots, seam/Krawtchouk spectra, R9/channel algebra, and the report collision certificates.
3. **Exact report series and Borel ledger reproduced from first principles.** Independent polynomial-series inversion of `rho_j = (2j+1)I_{2j+1}/I_1` reproduces the exact coefficients through `beta^16`, the partial `beta^18` cost-16 coefficient, the area-16 odd-moment distribution, and cumulative Borel `t=2` coefficient `-8372560/pi`.
4. **Two audit flags are documented.**
   - earlier working reports stale table value `r_225(100)=1.4405e-87` is refuted: certified `r_225(100) = I_226(100)/I_1(100) = 1.4404817716856709...e-89` (factor ~100 smaller; the correct value also appears in report §4 text). `eta_22(10)`, `eta_112(50)`, `eta_224(100)` are independently reproduced.
   - report's rendered table prints 12-significant-digit rounded values while calling them upper bounds: e.g. `rho_sharp(0.5,4) = 5.7622330431922136...e-4` while the CSV/table shows `5.76223304319...e-4` / `5.762e-4`. The theorem and ratio identity are confirmed; outward display should round upward (e.g. `5.76224e-4`). See §4.
5. **Consumer distinction made explicit:** `Phi_vol(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}x}-1)^2)` (`Phi_vol(c)=2.3014909716850124e-4`, root `9.54427902658962e-4`) and `Phi_*(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)` (`Phi_*(c)=2.7942523523e-5`, root `0.002711571818314`) are distinct thresholds; both are certified and must not be interchanged.
6. **Concrete 4D free-gas obstruction reproduced with rigorous lattice tail:** at `M=13.9`, the 4D massive free `SU(2)` gluon benchmark has `q-a_* = 5.2397478302... > 0` yet `X_T = 1.5981011293...e-4 > c=1.220703125e-4`, and its exact threshold is bracketed at `M_* in [14.199734783109157, 14.199734783109257]` with `q=14.5431108196194...`, `M_eff=252.7140236529...`. This is a lower-dimensional/free comparator obstruction to the bare `q >= a_*` criterion, not a statement about actual 4D interacting Wilson.

---

## 1. Engine architecture and soundness argument

### 1.1 Components (`certeng.py`)

| Component | Representation | Rigor mechanism |
|---|---|---|
| Rational conversion | `Fraction -> [lo,hi] Decimal` | directed `ROUND_FLOOR`/`ROUND_CEILING` division at 100 digits |
| Ring operations | `Iv(lo,hi)` | all endpoint operations directed; multiplication checks all four endpoint products; division rejects intervals containing 0 |
| `exp, ln, sqrt` | monotone on domain | evaluated on both endpoints at 115 digits with `ROUND_HALF_EVEN` (Python Decimal correctly-rounded guarantees) and widened by relative pad `10^-75` (25+ digits wider than the rounding error) |
| `pi` | exact Fraction Machin bracket | `16 atan(1/5)-4 atan(1/239)` with alternating-series remainder `<= 1/((2N+1)q^{2N+1})`; width `~3e-107` |
| `theta3(x)` | positive series | tail `<= 2 exp(-x(N+1)^2)/(1-exp(-x(2N+3)))` computed with outward rounding |
| `F2(x)` | positive series `sum_{m>=1} exp(-x m(m+2)/3)` | first-omitted-term geometric majorant with ratio `exp(-x(2m+5)/3)` |
| `I_n(x)` | positive Bessel series | next-term ratio upper bound `(x_hi/2)^2/((k+1)(n+k+1))`; stops when tail `< sum_lo * 10^-75` |
| exact algebra | `Fraction` | collision moments, R9 identities, channel cases, polynomial series, integer dilation certificates |

The inclusion invariant is: if `x in X` and `y in Y`, every operation returns `Z` with `x op y in Z`; monotone transcendental evaluation preserves inclusion on interval endpoints; positive-series tails are explicit upper bounds. Consequently every printed enclosure in `replication.log` is an outward enclosure of the stated mathematical quantity (subject only to the documented Decimal correctly-rounded method).

### 1.2 Engine red-team audit (defects caught and fixed before delivery)

During cross-campaign replication, two precision defects in our first engine draft were exposed by independent checks and fixed:

1. **Unary negation under ambient 28-digit context.** `-Decimal` rounded 115-digit `ln` endpoints to 28 digits, making `a_*` intervals spuriously equal-width and breaking `delta*exp(a_*)=1`. Fixed by exact `Decimal.copy_negate()` in `iv_neg`.
2. **Absolute `10^-75` pad swamping `10^-87` quantities.** Padding `sqrt` / `exp` with `max(|v|,1)*10^-75` turned tiny positive values such as `eta_224(100) ~ 3.33e-87` into `[0,1e-75]`. Fixed by relative padding (`|v|*10^-75`, zero special-cased). This was caught precisely by the report `eta_224(100)` check.

Both regression modes are covered in the final suite (`delta*exp(a_*)` in §1, `eta_224` in §9). This is why the suite is useful as an independent replication gate: it fails closed on precision regressions rather than silently rounding.

---

## 2. Audit table: independently reproduced report claims

All checks below are executed by `replicate_w38.py`; entries show the certified interval midpoint/leading digits from `replication.log`.

| Source slot | Claim replicated | Independent result |
|---|---|---|
| report / C24 ledger | `c=1/8192`, `delta=e^c-1`, `a_*=log(1/delta)`, `r_min`, `M_inf`, `log(k/delta)` | `delta=1.220777633837710765...e-4`, `a_*=9.010852311502157306...`; `delta>c` by `7.45088377e-9`; `1/4097<M_inf<1/4096` |
| report / report | `Phi_vol(c)`, root `x_crit`, margin | `Phi_vol(c)=2.3014909716850124e-4`; margin `63.4307947569...`; `x_crit=9.544279026589619...e-4`; `x_crit/c=7.8186733786...` |
| report / report distinction | `Phi_*` (exponents `3^i`) | `Phi_*(c)=2.7942523523e-5`; root bracket `(0.00271157,0.00271158)`; `0.002711571818314` in bracket |
| report | `Omega_crit(beta)` table `beta=0.21,0.25,0.30,0.40,0.50,1,2,10`; monotonicity; zero-flux identity | all 8 values reproduced; strictly increasing; `Omega_crit^0(1)=Omega_crit(0.25)=9.837230643...` |
| report | `sqrt(3)*pi`, box ratios `2ln128/ln(63/32)`, `2ln548/ln(63/32)` | `5.441398092703...`; `14.3254759085...`; `18.6190913457...` |
| report | purity `G(1/n)=log(n-1+sqrt(n(n-2)))`; `G(1/4096)<a_*<G(1/4097)` | `G450=6.800168828226679...`, `G69=4.9126008156069...`, `G4096=9.010669161938676...`, `G4097=9.010913332378127...` |
| report | 15x dilation and minimality integer certificates | `2^89<63^15`, `2^84>63^14`, `4097^2 2^65<63^15`, `4097^2 2^60>63^14`, `2^47<63^8` all exact |
| report | same-box rank-2 `psi_1` separation; free scalar `r=10`; rank-M blowup | `psi_1=2.4413317350987137e-4 in (1/4097,1/4096)`; `X_cont(10)>2.1364131332e-4>c`; `theta_1>11048` at `T0=2,M=10^12` |
| report | sharp compression theorem algebra; `1/(4-r)` vs naive `1/4`; full cell inequality `4-r_N` | exact rational sample identities pass; `1/(4-r)=1/3` at `r=1 != 1/4`; ratio intervals contain `4-r_N` at 4 betas |
| report | Bessel sharp table `rho_sharp`, `delta_sharp` at `beta=0.5,1,1.5,2`, `N=4` | reproduced to all 12 displayed significant digits; see §4 rounding flag |
| report | `M=1..5` minimal finite-sampling collision pairs; `Delta p_{M+1}`; Newton reconstruction; floor incompatibility | all five pairs exact; first differing moments `4/25,-9/128,720/28561,-63/8000,175/55296`; Newton recovers elementary polynomials; `T_6=4 != 3T_2=3` |
| C24 seam / R9 / channel | seam row sums, Krawtchouk eigenvalues, R9 identities, channel formula 891 cases, SDPI counterexample | `W_actual(2,4,6,8)=(47,1535,7439,20831)`; eigenvalues `(1535,-91,-25,5,-1)`; 80 rational R9 trials exact; all pass |
| report | 2D `SU(2)` tuned tower roots and margin | `x_B=9.010852611921107451523348...`; `M_eff=1.0000003004189952712099...`; `x_B-a_*=3.0041895014543255e-7`; `x_0=0.486569500586318...`; `X(a_*)-c=3.6670020788e-11>0` |
| report | 4D massive free gluon threshold, `q`, `M_eff`, lowest shell, `M=13.9` failure | `M_* in [14.199734783109157, 14.199734783109257]`; `q=14.5431108196194...`; `M_eff=252.7140236529...`; lowest shell fraction `0.1424535112...`; `M=13.9` fails with `q-a_*=5.2397478302...` |
| report | exact `E_c1(beta)` through `beta^16` and partial `beta^18`; area-16 distribution; Borel `t=2` cumulative | beta16 `-3427667/11415217766400`; split all-half `-4103867/11415217766400` + mixed `161/2717908992`; partial beta18 `-2733896513/136982613196800`; 16,568 supports sum `15007/4096`; cumulative `-8372560/pi` |
| report | Bessel ratios/tails at `beta=10,50,100`; stale `r_225` erratum | `r_225(100)=1.4404817716856709e-89` (not `1.4405e-87`); `eta_22(10)=2.351569823216e-9`; `eta_112(50)=7.442178128286e-44`; `eta_224(100)=3.330788646853e-87` |

---

## 3. Certified key values (independent intervals)

Selected intervals from `replication.log` (proper internal precision is 100 digits; display shortened):

```
delta            = 1.2207776338377107650351967040531696518757...e-4
a_*              = 9.0108523115021573060907973896759175739148...
log(7/delta)     = 10.956762460557470611...
M_inf            = 2.4411082510278348...e-4   (1/4097 < M_inf < 1/4096)
Phi_vol(c)       = 2.3014909716850124...e-4   x_crit=9.54427902658962...e-4
Phi_*(c)         = 2.7942523523...e-5         x_crit*=0.002711571818314...
x_B (2D SU(2))   = 9.010852611921107451523348491186337...
x_0              = 0.4865695005863180511253828321...
M_eff(x_B)       = 1.000000300418995271209873222890801...
X(a_*)-c         = 3.6670020788767534773...e-11 > 0
M_* (4D free) in [14.199734783109157, 14.199734783109257]
q - a_*          = 5.5322585081172...
M_eff (4D free)  = 252.7140236529...
```

The 2D and 4D free-gas values are exact spectral calibrations/free comparators; actual 4D interacting Wilson targets are untouched.

---

## 4. Audit flags and errata

1. **report inherited-table erratum independently confirmed.** Computing `I_226(100)/I_1(100)` with positive Bessel series and relative tail `<10^-75` gives
   `r_225(100) in [1.4404817716856709366e-89, 1.4404817716856709366e-89]` (width `~10^-111`), while the stale report table entry is `1.4405e-87` (two orders of magnitude larger). The corrected value also appears in report §4 text and in report; consumers must not cite the stale table entry.
2. **report table display rounding.** The sharp-tail CSV entries are rounded to 12 significant digits and are labeled upper bounds, but are not always strict outward ceilings at the last displayed digit. Example certified values:
   - `beta=0.5,N=4`: `rho_sharp = 5.7622330431922136...e-4` (CSV `5.76223304319e-4`; rendered report `5.762e-4`); a strict outward ceiling at 5 digits is `5.76224e-4`.
   - `beta=0.5,N=4`: `delta_sharp = 2.8349001893409602...e-3` (CSV `2.83490018934e-3`); strict outward ceiling `2.83491e-3`.
   - `beta=2,N=4`: `delta_sharp = 26.16318217117606...` (CSV `26.1631821712`; rendered `26.16`); strict outward ceiling `26.164`.
   The theorem, sharp constant, and ratio identity `delta_W36/delta_sharp=4-r_N` are unchanged and independently confirmed.
3. **`Phi_vol` vs `Phi_*` consumer guard.** earlier working reports `Phi_vol` uses exponents `2^{3+i}`; report `Phi_*` uses `3^i`. Their `c`-values differ by a factor `~8.2` and roots by `~2.84`; both appear in the report corpus. Use `Phi_vol` for the MAC(2) `2/137` threshold and `Phi_*` only for the report quantity.
4. **No inherited numerical contradiction found in report/025/031/046/070/137 replicated claims**; all listed checks pass to the precision shown in `replication.log`.

---

## 5. Consumer bridge and reproducibility

- Import `working archive/report/certeng.py` for certified `Iv` arithmetic, `iv_pi`, `theta3_iv`, `theta_free_iv`, `F2_iv`, `bessel_I_iv`, and `bessel_ratio_iv`.
- Run `python3 working archive/report/replicate_w38.py` (pure Python 3 stdlib, no network, no file reads, deterministic); it prints PASS/FAIL lines and exits `1` on any failure. `replication.log` is the captured clean run: **120 PASS / 0 FAIL**, ~19 s.
- Consumer usage: integrate the suite as a pre-merge/publication gate for report-derived public reports; the suite fails closed on interval or algebra regressions. For any new campaign constant, add exact rational checks first and interval enclosure checks second, with explicit series tail majorants.
- No external material was fetched or copied; all constants and proofs are internal arithmetic and previously cited report slot outputs. No `public repository` edits were made by this slot.

**Final labels.**
- `PROVED`: engine inclusion/soundness scheme; exact rational certificates (dilation integers, collision pairs, R9/channel algebra, exact beta-series coefficients and Borel ledger, compression theorem algebra); certified interval enclosures of all replicated constants (including both `Phi` thresholds, `Omega_crit` table, 2D `SU(2)` roots, Bessel ratios/tails); independent confirmation of the `r_225(100)` erratum and the report display-rounding flag.
- `NUMERICAL`: 4D massive free-gluon threshold `M_*`, `q`, `M_eff`, and `M=13.9` obstruction values (rigorous lattice tail `<10^-23`, but free comparator only).
- `COUNTEREXAMPLE`: stale `r_225(100)=1.4405e-87` table entry; `M=13.9` bare-gap-criterion failure in the 4D free massive gluon class (not actual interacting Wilson); `1/4` universal compression constant at `r=1` (sharp constant is `1/3`).
- `OPEN`: actual 4D `SU(2)` Wilson `(B°)`, `(B_tun)`, `(P)`, Smith `E`, mass gap, and Clay targets; none is asserted or advanced as proved here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
