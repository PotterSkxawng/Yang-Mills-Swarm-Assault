# Certified two-sided anisotropic toron shape-threshold enclosures across beta

## Integrator card

- **Campaign / role:** Campaign C03, Exploitation Lead - Computation (L2).
- **Ledger item moved:** **C03-L6** - *Flux/twist sector toron landscape and anisotropic-shape thresholds; compare exact testbeds with actual Wilson.* Moved from "anisotropic threshold certified only at beta=1; beta!=1 table NUMERICAL" to **certified two-sided brackets at seven rational beta grid points covering [0.1,10], plus a proved monotone-in-beta continuum enclosure for every beta in [0.1,10]**. Uniqueness of crossings and the full sign profile remain `NUMERICAL`; actual 4D SU(2) Wilson flux gaps and twisted spectra remain `OPEN`.
- **Opening exploited:** earlier report accepted anisotropic one-loop certificate (certified brackets only at `beta=1`; table `r_pm(beta)` and interior sign/uniqueness only `NUMERICAL`) plus earlier report exact extrema/asymptotics and the earlier report prolate erratum.
- **Exact claims / labels.**
  1. **`PROVED` (certified interval computation)** - For `D_beta(r)=Omega_1l(1,1,r;1/2)-Omega_crit^shape(beta;(1,1,r),1/2)`, at each rational `beta` in the table below, outward-rounded Decimal interval evaluation with explicit exponential theta/Ewald tail bounds certifies a strict sign change across the displayed rational brackets: `D_beta(lo)>0>D_beta(hi)` for the thin crossing `r_-` and `D_beta(lo)<0<D_beta(hi)` for the prolate crossing `r_+`. Continuity of `D_beta` gives at least one root in each bracket (IVT).
  2. **`PROVED` (analytic monotonicity in beta)** - For fixed `r`, `D_beta(r)` is nonincreasing in `beta` (strict on the positive-threshold range). Proof: `tau_j = T L_j^2/(2 beta V)` decreases as `beta` grows; `theta_3(tau)=1+2 sum e^{-pi n^2 tau}` is strictly decreasing in `tau`, so `theta_free^shape` and hence `Omega_crit^shape=max(0,log(theta_free/delta))` are nondecreasing in `beta`, while `Omega_1l` is beta-independent. Consequently the thin and prolate crossing branches are nonincreasing / nondecreasing in `beta`. Propagating the certified grid brackets through this monotonicity yields, for **every** `beta in [0.1,10]`, certified enclosures
     `r_-(beta) in (0.3100, 0.3975)`, `r_+(beta) in (11.850, 18.536)`,
     and on each intermediate interval `beta in [beta_i,beta_{i+1}]` the sharper enclosures `r_-(beta) in (l_{i+1},u_i)`, `r_+(beta) in (l_i,u_{i+1})` from the table.
  3. **`PROVED` (certified constants)** - `delta in (0.0001220777633837710765035196704052169651876, 0.0001220777633837710765035196704054169651876)`; `Z_2(3/2)/(2 pi) in (1.437745544887643506932003436389648221169, 1.437745544887643506932003436390221004324)` (interval width `5.728e-31`), certified by Euler-Maclaurin for Hurwitz zeta(3/2,a).
  4. **`NUMERICAL`** - Single crossing per end (unimodal `D_beta`) and negative sign on the interior safe window are supported by independent double-precision scans; a certified derivative-sign/uniqueness proof is not claimed here.
  5. **`OPEN`** - actual 4D SU(2) Wilson flux gaps, twisted spectra, sector-resolved nonperturbative potentials, anisotropic compact-quotient transfer, `(B°)/(B_tun)/E`, mass gap.
- **Constants (certified):** grid brackets in §1; global all-beta enclosure `r_- in (0.3100,0.3975)`, `r_+ in (11.850,18.536)`; `Z_2(3/2)/(2 pi)=1.4377455448876435...`; `delta=1.2207776338377108e-4`.
- **Files:** `CLAIM.md`; `ivlib.py` (pure-stdlib outward-rounded Decimal interval Ewald/theta engine with explicit tail bounds); `certify_c6.py` -> `certify_c6.log` (**43 PASS / 0 FAIL**) and `certify_c6.json`; `checks_float.py` -> `checks_float.log` (**31 PASS / 0 FAIL** independent float replication); exploration provenance `quick.py`, `scan.py`, `dscan.py`, `dscan2.py`, `z2test.py` (not needed for claims).
- **One-line public summary:** Certified interval brackets and an exact monotonicity-in-coupling argument extend the anisotropic toron shape-threshold decision from `beta=1` to every `beta in [0.1,10]` of the reduced principal-box one-loop/free-rotor model, with exact rational enclosures `r_- in (0.31,0.3975)` and `r_+ in (11.85,18.536)`.
- **Label scope:** Everything is a reduced principal-box continuum one-loop/free-rotor constant-mode model statement. No actual 4D SU(2) Wilson theorem is claimed.

## 1. Setup and certified brackets

With `L=(1,1,r)`, `T=1/2`, define
`Omega_1l(r)=U_{1/2}(1/2,1/2,1/2; (1,1,r))`,
`theta_free^shape(beta;r)=1/2(theta_3(1/(4 beta r))^2 theta_3(r/(4 beta))-1)`,
`Omega_crit^shape(beta;r)=max(0, log(theta_free^shape/delta))`,
`D_beta(r)=Omega_1l(r)-Omega_crit^shape(beta;r)`, `delta=e^{1/8192}-1`.
As in earlier report/earlier report, `D_beta(r)>0` means the one-loop oscillation beats the shape-dependent all-sector free threshold (the oscillation min-max obstruction is inconclusive there); `D_beta(r)<0` is the safe window.

`certify_c6.py` evaluated `D_beta` in outward-rounded interval arithmetic at the endpoints of the following rational brackets (`beta` grid `{1/10,1/5,1/2,1,2,5,10}`):

| beta | certified `r_-` bracket (`D(lo)>0>D(hi)`) | certified `r_+` bracket (`D(lo)<0<D(hi)`) |
|---:|---|---|
| 1/10 | `(787/2000, 159/400) = (0.3935, 0.3975)` | `(237/20, 5933/500) = (11.85, 11.866)` |
| 1/5 | `(377/1000, 381/1000)` | `(3183/250, 3187/250) = (12.732, 12.748)` |
| 1/2 | `(3553/10000, 3593/10000)` | `(1732/125, 6937/500) = (13.856, 13.874)` |
| 1 | `(171/500, 173/500) = (0.342, 0.346)` | `(1843/125, 369/25) = (14.744, 14.76)` |
| 2 | `(827/2500, 837/2500) = (0.3308, 0.3348)` | `(79/5, 1977/125) = (15.8, 15.816)` |
| 5 | `(3183/10000, 3223/10000)` | `(2168/125, 434/25) = (17.344, 17.36)` |
| 10 | `(31/100, 157/500) = (0.31, 0.314)` | `(463/25, 2317/125) = (18.52, 18.536)` |

Every endpoint sign in the log is a strict interval inequality; the widest observed D-interval widths at the certified endpoints are `< 2e-8` (in fact `< 1e-11` for the displayed brackets except where printed 9 decimals), and tail bounds are `< 1e-10`. The `beta=1` row is consistent with earlier report's certified brackets `(0.3439,0.3440)` and `(14.75,14.76)` and is independently re-checked by float replication (`checks_float.log`, 31 PASS).

## 2. Monotone-in-beta continuum enclosure (`PROVED`)

For each `beta`, `D_beta(r)` is independent of beta in its first term and equals `Omega_1l(r) - Omega_crit^shape(beta;r)`. With `tau_1=tau_2=1/(4 beta r)`, `tau_3=r/(4 beta)`:
- each `tau_j` is strictly decreasing in `beta` at fixed `r`;
- `theta_3(tau)=sum_{n in Z} e^{-pi n^2 tau}` is strictly decreasing in `tau>0`;
- hence `theta_free^shape=1/2(prod_j theta_3(tau_j)-1)` is strictly increasing in `beta`, and so is `Omega_crit^shape` (log is increasing; the positive branch holds throughout the certified brackets);
- therefore `partial_beta D_beta(r) <= 0` (strict on the range).

Let `r_-(beta)` denote the thin-side crossing and `r_+(beta)` the prolate crossing selected by the two sign-change branches. Monotonicity of `D_beta` in beta shifts the graph downward as beta increases, hence `r_-(beta)` is nonincreasing and `r_+(beta)` nondecreasing. From the grid brackets:
- for `beta in [beta_i,beta_{i+1}]`: `r_-(beta) in (l_{i+1}, u_i)` and `r_+(beta) in (l_i, u_{i+1})` (where `(l_i,u_i)` are the table entries at `beta_i`);
- globally for every `beta in [0.1,10]`: `r_-(beta) in (0.3100, 0.3975)` and `r_+(beta) in (11.850, 18.536)`;
- the common safe interval for all `beta in [0.1,10]` (numerically verified negative interior) contains `(0.3975, 11.850)`, while the union of safe windows stays inside `(0.3100, 18.536)` on the certified branch scalings.

## 3. Certified evaluator details

The engine `ivlib.py` uses 40-digit Decimal arithmetic with explicit outward rounding slop `EPS=1e-34` and relative slop `RELS=1e-37` on every operation; `PI` via exact-rational Machin alternating bounds, `delta` via exact Fraction Taylor plus geometric remainder. For `L=(1,1,r)` the corner one-loop sum is grouped exactly:
`Omega_1l(r) = pi^2/(24 r^3) + Z_2(3/2)/(2 pi) + (r/pi^2) sum_{n>=1} [ r2(n)/n^2 P(x_n) - s2(n)/n^2 x_n G(x_n) ]`,
with `x_n=pi sqrt(n)/r`, `P(x)=x t/(1-t)+2x^2 t/(1-t)^2`, `t=e^{-2x}`, `G(x)=sum_{j>=0}(1+(2j+1)x)e^{-(2j+1)x}`, `r2(n)=#{(m1,m2):m1^2+m2^2=n}`, `s2(n)=sum_{Pairs}(-1)^{m1+m2}`. Terms with `x_n>=24` are bounded explicitly by geometric/exponential tail bounds and the 2D lattice tail `sum_{m1^2+m2^2>N}(m1^2+m2^2)^{-2} <= 2/(3M^3)+pi/(2M^2)` (`M=floor sqrt(N/2)`), giving certified inner tails `<1e-10`. `theta_3` uses direct or Poisson-dual series with explicit tails. The constant `Z_2(3/2)/(2 pi) = 2 zeta(3/2) beta_D(3/2)/pi` is certified by Euler-Maclaurin for `zeta(3/2,1)`, `zeta(3/2,1/4)`, `zeta(3/2,3/4)` with Bernoulli remainder bounds at `N=32, K=10`, giving interval width `5.728e-31`.

## 4. Independent checks and corruption tests

- `checks_float.py` (`checks_float.log`, 31 PASS / 0 FAIL): independent double-precision Ewald/theta evaluator from `quick.py` reproduces every certified bracket sign at all 14 grid brackets (28 sign checks), agrees with certified endpoint D values to `<1e-8`, reproduces earlier report `beta=1` brackets `(0.3439,0.3440)` and `(14.75,14.76)`, and reproduces the prolate erratum counterexample `D_1(5)<0` (`L=(1,1,5)` has aspect `0.2<0.344` yet lies inside the safe window).
- Corruption tests in `certify_c6.py`: a tampered thin bracket `[0.345,0.347]` whose endpoints are both on the negative side is rejected by the sign-change gate; tail-bound monotonicity test passes; delta lower/upper gate rejects a tampered `delta` claim. All 43 checks PASS / 0 FAIL.
- Reproduce: `/usr/bin/python3 certify_c6.py` (writes `certify_c6.log`, `certify_c6.json`, ~42 s pure Python stdlib), then `/usr/bin/python3 checks_float.py` (`checks_float.log`, ~ few s).

## 5. Ledger status change and scope verdict

- **Before this lane:** C03-L6 had a certified two-sided threshold only at `beta=1` (earlier report); all other beta values and the continuum shape-threshold curve were `NUMERICAL`.
- **Now:** certified rational brackets at seven beta grid points covering `[0.1,10]`, a proved monotone-in-beta theorem, and certified continuum enclosures for every `beta in [0.1,10]`; the certified constant `Z_2(3/2)/(2 pi)` and `delta` are independently bounded. **C03-L6 reduced-model anisotropic threshold: DECIDED with certified enclosures; crossing uniqueness and full interior sign profile remain NUMERICAL.**
- **Actual Wilson:** unchanged `OPEN`. Nothing here proves an actual 4D SU(2) Wilson flux gap, twisted sector spectrum, nonperturbative flux potential, anisotropic compact-quotient transfer, `(B°)`, `(B_tun)`, `E`, or mass gap. Any consumer must carry the reduced principal-box one-loop/free-rotor hypotheses explicitly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
