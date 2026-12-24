# Certified independent replication engine and red-team verdict card

**Role:** Adversarial/Red-Team 2 (independent replication/referee), Campaign C24.
**Labels:** `PROVED` (finite exact rational algebra and rational/outward-rounded interval certificates), `NUMERICAL` (high-precision interval-evaluated transcendental values), `ERRATUM`/`ADJUDICATION` (audit flags), `OPEN` (all actual 4D SU(2) Wilson targets; Clay problem). No result below is an actual 4D SU(2) Wilson theorem.

## 0. Verdict at a glance

1. **Independent certified engine and suite:** pure Python 3 stdlib, deterministic, no reads by the computation suite; `checks.py` → `checks.log`: **96 PASS / 0 FAIL / 6 ERRATA / 102 checks**. Two independent arithmetic layers: exact `Fraction` intervals with series/remainder-bounded `exp`, `ln`, `sqrt`, Machin `pi`, and 90-digit directed-rounding `Decimal` intervals with a 1e-68 safety pad on correctly-rounded transcendentals.
2. **Reproduced from scratch across nine landed campaign reports:** earlier report, 016, 025, 031, 070, 109, 133, 152, 182, 200 (plus inherited earlier report constants). Key constants, roots, Bessel series, Gauss-sum algebra, block identities, support/Borel integer sums and interval thresholds match independently.
3. **Six new strict-inequality rounding errata found** (display rounding written as a strict upper/lower bound; exact rational certificates remain valid): one in earlier report (propagated in earlier report) and five in earlier report. Details in §3.
4. **Statement-fidelity / credit / log scan:** 372 report reports scanned (`audit_table.csv`, `audit_scan.log`). **No actual-4D-SU(2)-Wilson or Clay overclaim found.** Two regex hits were manually cleared (finite-`N` Wilson inequalities in earlier report; an external paper title cited in earlier report). Four support/external reports omit the `OPEN` token; four lack the actual-Wilson guard phrase (all support slots, not campaign proof reports). 22 reports contain `FAIL` tokens in logs; most are expected negative controls/display test labels, one (earlier report) is flagged for owner/referee triage. earlier report's two log FAILs on `delta`/`a_*` references are test-strictness artifacts, not mathematical failures (§4).

## 1. Independent engine files (pure stdlib)

| File | Content |
|---|---|
| `engine.py` | exact `Fraction` interval class `IV`; rigorous series bounds for `atanh`/`ln`/`exp`/`sqrt`/`atan`/`pi` with explicit remainder bounds |
| `engine_di.py` | 90-digit directed-rounding `Decimal` interval class `DI`; `dexp`, `dln`, `dsqrt` with safety pad; long theta/product sums |
| `engine_series.py` | exact `Fraction` power-series arithmetic in `y = beta^2` |
| `suite_core.py`, `suite_algebra.py`, `suite_algebra2.py`, `suite_bessel.py` | 102 checks across constants, toron transfer, 2D SU(2) tower, exact algebra, Bessel/sheet factors, series/Borel |
| `checks.py` → `checks.log` | driver; rerun `python3 checks.py` (≈12 s) |
| `audit_scan.py` → `audit_table.csv`, `audit_scan.log` | statement-fidelity, label, credit, and check-log scanner over wave reports |

## 2. Independent replication table (selected certified outputs)

| Source claims | Independent method / result | Status |
|---|---|---|
| Core constants `c=1/8192`, `delta=e^c-1`, `a_*=ln(1/delta)`, `log(3/delta)`, `log(7/delta)`, `r_min`, `M_inf=1-e^{-2c}` | exact rational interval series: `delta` matches `1.220777633837710765e-4`; `a_*` matches `9.010852311502157306`; `log(7/delta)=10.956762460557`; `M_inf` between `1/4097` and `1/4096` | `PROVED` / `NUMERICAL` |
| Purity/`Phi` constants `G(1/450)=2ln(15+4sqrt14)`, `G(1/69)`, `M_inf`, `Phi_vol(c)`, `Phi_*(c)` | exact rational interval `ln/exp/sqrt`: `G(1/450)=6.800168828226679`, `G(1/69)=4.9126008156069`; `Phi_vol(c)=2.3014909717e-4` with root bracket `954427/1e9 < x_crit < 954428/1e9`; `Phi_*(c)=2.7942523523e-5` with root bracket `271157/1e8 < x_crit* < 271158/1e8` | `PROVED` certified interval |
| earlier report `Omega_crit` table | theta-free interval sums (rigorous geometric tails): `Omega_crit(0.21,0.4,1,0.25,2,10) = 9.50961359439, 10.6468847225, 12.0915373106, 9.83723064334, 13.1459939045, 15.5674090084`; strictly increasing on sample | `NUMERICAL` / certified interval |
| earlier report 2D SU(2) tower | independent bisection of `F(x)=sum_{m>=1} exp(-x m(m+2)/3)`: `x_B=9.0108526119211074515`, `x_B-a_*=3.004189501454e-7`, `M_eff=1.00000030041899527`, `x_0=0.486569500586`, `X(a_*)-c=3.6670020788e-11 > 0`; 4D free `q=14.5431108196194`, `q-a_*=5.532258508117`, `M_eff=252.714023653` | `PROVED` certified intervals |
| earlier report K=84 constants | `sqrt3*pi=5.441398092703`, `V_nz` corner `-3.374903941761`, `osc 3.374904 < 6.354166`, `first-gap 8.208668 < a_*`; `B84/delta=574.883061 > 574.883061`; see E1 for the strict `6.354167` erratum | `PROVED` arithmetic; E1 |
| earlier report sharp compression | exact `Fraction` quadratic max `max_eta[2ab eta-(2ab-b^2)eta^2]=a^2b/(2a-b)`, 2x2 extremizer eigenvalue identity and `det K=0`, ratio `(2sqrt(r)+r)/(sqrt(r)/(2-sqrt(r)))=4-r` on 4 rational samples | `PROVED` |
| earlier report dilation integers | all five integer certificates checked: `2^89<63^15`, `4097*2^70<63^15`, `2^84>63^14`, `4097*2^30>63^7`, `2^47<63^8`; `C_*=1708/25`, `C_*(2/137)=3416/3425<1` | `PROVED` |
| earlier report Z7 counterexample & spectral algebra | exact cyclotomic reduction in `Z[zeta_7]` gives `|G_k|^2=7` for all `k=1..6`; `log(21/19)>1/10`; `3/(5sqrt7)>1/(2e)`; `g(1/8194)<1/4097<g(1/8192)` and rational cert `50311169/1125899856515072 < g(c)-1/4097`; exact consumer arithmetic | `PROVED` / `COUNTEREXAMPLE` (finite-group model class) |
| earlier report exact series/Borel | `-3427667/11415217766400 = -4103867/11415217766400 + 161/2717908992`; independent Bessel leading coefficients `c[beta16](rho_h^4 rho_1^6)=1/4194304`, `c[beta16](rho_h^13 rho_3/2)=1/393216` reproduce the mixed amplitude `161/2717908992`; partial beta18 difference `4701480/136982613196800`; Borel sums `8372560`, `666704`, `13968`; support counts sum `20413`; action lifts `128`, `8192` | `PROVED` exact |
| earlier report RP-Gaussian/fibre boundary | exact `kappa=675/3619`, `Lambda=C0^2/A0=675/69184`, `alpha_D=1472/77`, gauge-invariant `25/16`, `81/64`; scalar family `alpha=n^4/(2n^2-1)` for `n=2,4,8,16`; `(cosh(1/2)-1)/(1/4)=0.510503861<0.511`; wall bound `1/(32 n^2)` | `PROVED` |
| earlier report exact-product optimizer | exact block identities (1.3) in 3 rational samples; rational-series root brackets `x_*=0.297086897281876`, `y_*=0.520862215997826`, stationary `m*=1.4000636..1.4000637`; product `Gamma_inf=6.587885131`, `varpi=0.063245732`; `8/(625e^2)<ln(3425/3416)<1/(32e^2)` with ratio factors `1.519` and `1.607` | `PROVED` / certified interval |
| earlier report Bessel/sheet factors | independent Fraction Bessel series: `u=I2/I1=0.147847987291101`, `a1=I3/I1=0.014680117952752`, `h(2,3,4)=0.7555291658, 0.4240880546, 0.1877404332`; beta=0.556 `h2=0.7547566957`, `h3=0.4230452899`, `h4=0.1869703237` | `PROVED` exact; E2 |

## 3. Errata ledger (new, independently certified)

**E1 - earlier report (and propagated in earlier report): strict `Omega_allow(84) > 6.354167` is false.**
`certify_k84.log` prints `B_84_lb/delta_ub = 574.883061` and `Omega_lb = 6.354167` with `%.6f` (rounded). The certified ratio `574.883061...` has `ln = 6.3541666481269...`, which is **less** than `6.354167` by `3.519e-7`. Correct strict statement: `Omega_allow(84) = ln(B_84/delta) > 6.354166` (indeed `> 6.3541666`). earlier report §0/§2 repeats the false strict inequality. Non-load-bearing for the K=84 certificate: `B_84_lb > 574.883061 delta_ub` is true, `6.3541666 > 3.374904` still beats the canonical-extension oscillation, and the first-gap bound `4.833764+3.374904=8.208668 < a_*=9.010852` is unaffected.

**E2 - earlier report: five strict sheet-factor upper bounds from 6-decimal display are false.**
At `beta=600203/1000000`, exact rational Bessel enclosures give `h(2)=0.7555291658 > 0.755529`, `h(3)=0.4240880546 > 0.424088`, `h(4)=0.1877404332 > 0.187740`. At `beta=0.556`, `h(3)=0.4230452899 > 0.423045`, `h(4)=0.1869703237 > 0.186970` (while `h(2)=0.7547566957 < 0.754757` is a valid strict bound). Correct rounded-up display caps are `h(2)<0.755530`, `h(3)<0.424089`, `h(4)<0.187741` at `0.600203`; `h(3)<0.423046`, `h(4)<0.186971` at `0.556`. The exact certificate uses rational interval endpoints and is unaffected; only the report prose converts a rounded-to-nearest display into an asserted strict upper bound. `u` and `a1` values are confirmed.

**E3 - earlier report log FAILs are test-strictness artifacts, not constant errata.**
`C0.delta_contains_ref15` and `C0.a_star_contains_ref` fail only because a rounded reference decimal string is required to be a point inside an enclosure of width ~1e-96/1e-91 while the true digits continue beyond the printed string (`delta=0.0001220777633837710765035...`, `a_*=9.01085231150215730609079...`); prefix/tolerance checks pass. No change to earlier working reports constants.

## 4. Statement-fidelity, label, credit, and log audit

- **372 reports scanned**; canonical labels and actual-Wilson `OPEN` guards present in all campaign proof reports; no report asserts a Clay/4D continuum proof. Two additive-risk regex hits are benign: earlier report Corollary 1.3 proves unconditional *finite-N* untruncated-Wilson inequalities (not continuum/Clay), and earlier report quotes a third-party paper title.
- **Support/external slots without `OPEN` token:** earlier report, earlier report, earlier report, earlier report; without guard phrase: earlier report, 448, 451, 475. These are support/external/reserve notes, not proof reports; integrator may add scope lines on export.
- **Check-log FAIL token triage:** 22 slots show `FAIL` strings; inspected samples are expected negative-control assertions or display labels. earlier report reports `SUMMARY: 541 PASS / 6 FAIL` (`A7.psd_oracle_negative_diag`, `A7.psd_oracle_boundary_zero_det`, `B2.row0_beats_w37_quoted`, `C2.scaling_sharp_a14`, `C5.phi_value_decimal`, `D5.benchmark_gap_decimals`) and should be triaged by its owner/referee before consumer use. earlier report/061/076/119 and earlier report failures are expected infeasibility/counterexample test outputs, not false proofs.
- **Credits/external inputs:** scanned reports carry credit/licence terms in 334/372 reports (licence/Apache/MIT/CC-BY/cite-only/Zenodo/arXiv); no unlicensed code copying was found in the replication suite (pure-stdlib independent code only; no external files read by checks).

## 5. Consumer / integrator notes

- Use `96 PASS / 0 FAIL / 6 ERRATA` as the certified replication summary; the six errata are display-rounding strictness issues with negligible numerical size and no downstream proof dependency, but public text should replace strict rounded bounds by rational interval bounds or rounded-up decimal ceilings.
- All actual 4D SU(2) Wilson, Clay, mass-gap, continuum and top-tier/a candidate result targets remain **`OPEN`**; this report supplies no breakthrough claim is made.
- Reproducibility: `python3 checks.py > checks.log` (≈12 s, pure stdlib); `python3 audit_scan.py` regenerates `audit_table.csv`/`audit_scan.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
