# earlier report - Exact rational replication engine, 100-check report audit, and two earlier report table errata

**Slot:** earlier report (Campaign C24, Computation/Certification E2) · **Wave:** report

## 0. Verdict at a glance

1. **New certified computation package (`exactiv.py`, `exactseries.py`).** Every enclosure endpoint is a `fractions.Fraction`: outward interval addition/multiplication/division, fixed-scale outward Taylor bounds for `exp`/`ln`, Machin `pi`, positive-series Bessel `I_n` with rigorous tail, theta3/theta_free with Gaussian tail, exact `Fraction` formal power series in `beta`. `Decimal` is used only to propose root brackets; every bracket is re-certified by exact rational sign evaluation. Corruption tests reject reversed intervals, division by intervals containing zero, and false membership claims.
2. **Independent replication result: 100/100 checks pass** (`replicate.log`), covering core constants, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report and seam/spectral/product-Gaussian/Wilson-`V_2`/R9 constants.
3. **New erratum to earlier report `N_min` table (`7/50` entries overstated).** The earlier report scan skips odd cutoffs above `N=10` (`sharp_tail.log` prints `N=10,12,14,16,18,20`), so seven minimal-cutoff entries are one step too large. The true minimal cutoffs are certified here by exact Bessel bounds (examples: `beta=1/2, eps=1e-8`: true `11/11` vs reported `12/12`; `beta=1, eps=1e-6`: true `10/11` vs reported `10/12`; full list in §2).
4. **New erratum to earlier report selected “upper bounds” table (`7/12` entries not upper).** Seven displayed numbers are nearest-rounded values below the certified upper endpoints (e.g. `beta=1, N=4`: displayed `rho_sharp <= 9.177e-2` for delta, certified `delta_hi = 0.0917749179453`; `beta=2, delta_sharp` displayed `26.16`, certified `26.1631821712`). The CSV fields are also 12-significant-digit rounded decimals, not guaranteed outward ceilings. Corrected outward ceilings are in §3.
5. **C24 sibling harness defects recorded.** Delivered sibling scripts are not runnable as-is: `the working archive report/replicate.py` crashes in `dec_trunc` on an `IV`; `the working archive report/audit_w38.py` fails because it compares Newton elementary symmetric functions with signed monic coefficients without `(-1)^k`, bisects a decreasing function in the wrong direction, and calls `frac_iv(-5,3)` with two arguments. This slot's standalone suite avoids all three and passes cleanly.

## 1. What was independently reproduced (exact arithmetic)

| Source | Certified content | Result |
|---|---|---|
| core ledger | `c=1/8192`, `delta=e^{1/8192}-1=1.220777633837710765e-4`, `a*=9.010852311502157306...`, `log(7/delta)`, `log(3/delta)`, `r_min`, `1/4097<M_inf<1/4096`, exact rational identities `2c-1/4097=1/16781312`, `c-1/8194=1/33562624` | all match |
| earlier report | `Omega_crit(beta)=log(theta_free(1/(4beta))/delta)` for all 8 table points `0.21,0.25,0.30,0.40,0.50,1,2,10`; strict monotonicity; zero-flux identity `Omega_crit(1/4)=Omega_crit^0(1)`; `sqrt(3)pi=5.441398092703` | all match 9 displayed digits |
| earlier report | integer dilation certificates `2^89<63^15`, `2^84>63^14`, `4097*2^70<63^15`, `4097*2^30>63^7`, `2^47<63^8`; sharper sharp-`psi` certificates `4097^2*2^65<63^15`, `4097^2*2^60>63^14`; `C_*(2/137)=3416/3425<1`; `G(1/450)=6.8001688282`, `G(1/69)=4.9126008156069` | all exact |
| earlier report | all five minimal finite-sampling collision pairs `M=1..5`: equal power sums `p_1..p_M`, first differing `p_{M+1}` exactly `4/25, -9/128, 720/28561, -63/8000, 175/55296`; correct Newton reconstruction (elementary-to-signed-monic) matches `prod(x-v)`; floor incompatibility `floor(42/10)=4 != 3 floor(14/10)=3` | all exact |
| earlier report | scalar quadratic maximum identity and 2x2 rank-one PSD extremizer; exact Bessel bounds for `rho_sharp`, `rho_W36=2 sqrt(r)+r`, `delta_sharp` at `beta=1/2,1,3/2,2`, `N=4`; exact ratio identity `delta_W36/delta_sharp=r_W36/r_sharp=4-r`; all 50 `N_min` pairs recomputed | theorem and identities match; table errata below |
| earlier report | exact certificates for `F2(x_B)=delta` (`width=1.3e-53`) and `F2(x_0)=1`; `x_B=9.01085261192110745...` (quoted 17-decimal prefix is a truncation of true `9.01085261192110745152...`); `x_0=0.486569500586...`; `M_eff=1.00000030041899527...`; `x_B-a*=3.004189501454e-7`; `log M_eff=x_B-a*`; `X(a*)-c=3.6670020788e-11>0`; leading multiplicity ratio `1+7.393e-10` | all match; brackets certified exactly |
| earlier report | exact Bessel-ratio series `beta^4..beta^16` and partial `beta^18`: `1/128, -1/768, 1/1536, 509/1105920, -165277/849346560, 1515833/11890851840, -3427667/11415217766400, -2733896513/136982613196800`; split `-4103867/11415217766400 + 161/2717908992`; area-16 distribution `7160/32768+3136/8192+6272/2048=15007/4096` over 16568 supports; stale CSV sum `137023/36864` differs by `245/4608`; Borel ledger rows sum to `-8372560/pi`; `c*=3pi^2/11=2.691710291206...>2` | all exact |
| seam / spectra / constants | `W(n)=64n^3-216n^2+248n-97` gives `47,1535,7439,20831`; Krawtchouk radial eigenvalues `(1535,-91,-25,5,-1)`, weighted `(1535,-364,-150,20,-1)`, trace `1040=16*65`, per-offset `16R_w(4)=1040<1535`; Hermite single-pair `R_coh/n'^3=(1-2^{1-m})/(1-2^{-m}) in [2/3,1)`; Wilson `V_2` quotient at `n'=4` is `5/896`, limit `1/64`, `n^2 nu^(2)_0=5/3584`; R9 `C_B^*` identities; `K_1^*=1/2`, `varpi=1/(2e)`; `m*=phi`, `varpi=0.075739334826928`; two-alpha separation `kappa=9/50, alpha_D=1, alpha_SDPI=50/41` | all exact |

## 2. Erratum 1 - earlier report `N_min` table: 7 of 50 entries overstated

The table in earlier report §2 reports minimal cutoffs `(N_sharp / N_W36)`. Its own `logs/sharp_tail.log` evaluates only `N=1,...,10,12,14,16,18,20` and never evaluates odd `N=11,13,15,17,19`. Consequently the first passing odd cutoff is missed whenever a threshold first passes there. Recomputing every pair with exact rational Bessel enclosures gives exactly these seven discrepancies:

| `beta` | `eps` | true `(N_sharp, N_W36)` | earlier report table | witness |
|---:|---:|---:|---:|---|
| 0.50 | `1e-8` | `(11, 11)` | `(12, 12)` | `rho_sharp_hi(11)=1.5264700583e-9 <= 1e-8`; `rho_W36_hi(11)=6.1058802333e-9 <= 1e-8` |
| 0.75 | `1e-8` | `(12, 13)` | `(12, 14)` | `rho_W36_hi(13)=1.7693500855e-9 <= 1e-8` |
| 1.00 | `1e-6` | `(10, 11)` | `(10, 12)` | `rho_W36_hi(11)=3.7582430855e-7 <= 1e-6` |
| 1.00 | `1e-8` | `(13, 14)` | `(14, 14)` | `rho_sharp_hi(13)=3.2381818701e-9 <= 1e-8` |
| 1.50 | `1e-8` | `(15, 15)` | `(16, 16)` | `rho_sharp_hi(15)=2.3564313908e-9 <= 1e-8`; `rho_W36_hi(15)=9.4257255631e-9 <= 1e-8` |
| 2.00 | `1e-6` | `(13, 14)` | `(14, 14)` | `rho_sharp_hi(13)=3.5766933160e-7 <= 1e-6` |
| 2.00 | `1e-8` | `(16, 17)` | `(16, 18)` | `rho_W36_hi(17)=4.6616712268e-9 <= 1e-8` |

All other `43/50` table pairs reproduce exactly. The qualitative claim that the sharp theorem saves one or two character levels at fixed tolerance is unaffected, but the exact saving counts at these seven entries change (three decrease, two increase, two unchanged).

## 3. Erratum 2 - earlier report selected “upper bounds” table: 7 of 12 displayed values are not upper

earlier report §2 labels its selected table “upper bounds”. Exact Bessel/exp enclosures show `7/12` displayed numbers lie strictly below the certified upper endpoint:

| `beta` | column | displayed | certified exact upper endpoint |
|---:|---|---:|---:|
| 0.5 | `rho_sharp` | `5.762e-4` | `0.000576223304319221` |
| 1.0 | `rho_sharp` | `3.164e-3` | `0.003164013941198` |
| 1.0 | `delta_sharp` | `9.177e-2` | `0.0917749179453127` |
| 1.5 | `rho_W36` | `3.330e-2` | `0.033304269632739` |
| 2.0 | `rho_sharp` | `1.611e-2` | `0.0161142668630834` |
| 2.0 | `rho_W36` | `6.444e-2` | `0.0644408565739475` |
| 2.0 | `delta_sharp` | `26.16` | `26.1631821711761` |

The remaining `5/12` displayed values do bound their exact endpoints. The CSV endpoints (`sharp_tail_table.csv`) are printed to 12 significant digits by rounding, not outward decimal rounding, so they also cannot be cited verbatim as certified decimal ceilings without a one-ulp correction. Safe outward replacements for the four rows (using 4 significant digits upward):

| `beta` | `rho_sharp` upper | `rho_W36` upper | `delta_sharp` upper |
|---:|---:|---:|---:|
| 0.5 | `5.763e-4` | `2.305e-3` | `2.835e-3` |
| 1.0 | `3.165e-3` | `1.266e-2` | `9.178e-2` |
| 1.5 | `8.327e-3` | `3.331e-2` | `1.681` (exact hi `1.6807485`) |
| 2.0 | `1.612e-2` | `6.445e-2` | `26.17` |

The exact identities and `4-r_N` ratio intervals in earlier report are unaffected.

## 4. Reproducibility and C24 harness audit

- Run: `cd the working archive report && python3 replicate_w38.py`; captured output is `replicate.log` (**100 PASS / 0 FAIL**). No third-party packages, no file reads, deterministic.
- Root-bracket certification: `Decimal` finds candidate rationals near `x_B` and `x_0`; `F2_iv` then evaluates both exact rational endpoints with outward `Fraction` arithmetic and verifies `F2(x_lo)>delta>F2(x_hi)` and `F2(x_0lo)>1>F2(x_0hi)`. This removes the bisection-direction bug in `the working archive report/audit_w38.py` (which moved the lower bound to `9.0` and `0.6`).
- Sibling C24 state: `the working archive report/replicate.py` aborts on line 61 (`dec_trunc` passes an `IV` to `Fraction`); `the working archive report/audit_w38.py` has the Newton sign mismatch, the reversed bisection direction, and a `frac_iv(-5,3)` arity error; `the working archive report/` contains engine modules but no run log. This slot's files are standalone and supersede those harnesses for replication evidence.

**Labels:** exact rational engine and all 100 replication checks: `PROVED`; two earlier report table errata (7 `N_min` entries and 7 displayed non-upper ceilings): `COUNTEREXAMPLE`; quoted 17-decimal `x_B` and truncated displayed decimals elsewhere: `NUMERICAL`; actual 4D SU(2) Wilson claims: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
