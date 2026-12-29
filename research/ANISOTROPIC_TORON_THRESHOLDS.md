# Certified anisotropic toron thresholds and flux-vacuum transitions

**Labels:** `PROVED` (certified outward-rounded interval computation in the reduced continuum one-loop/free-rotor torus model at `beta=1, T=1/2`); `NUMERICAL` (root uniqueness on the certified brackets and float root locations); `ERRATUM` (inherited interval bookkeeping for `delta`, no constant change); `OPEN` (actual 4D SU(2) Wilson flux gaps, sector potentials, `(B°)`/`(B_tun)`/`E`, mass gap).

**Summary.** We certify tight two-sided rational brackets for the four anisotropic one-loop toron shape thresholds at `beta=1, T=1/2`, for all four anisotropic electric-flux vacuum transitions, and for the prolate/aspect and anisotropic-flux counterexample inequalities. The shape brackets sharpen earlier coarse intervals by three to six orders, newly certify the thin crossing of the `(1,r,r)` family, and the width-`1e-12` flux brackets turn all transition boundaries from numerical estimates into certified brackets. All results concern the reduced continuum one-loop holonomy potential `U_T(d;L)` and free-rotor sector traces on rectangular tori; they do not assert actual 4D SU(2) Wilson flux gaps or a mass gap.

## Setup

For `L=(L_1,L_2,L_3)`, `T>0`, `d=alpha/pi`, the exact one-loop holonomy potential and its corner maximum are

`U_T(d;L) = (2TV/pi^2) sum_{m!=0} (1-cos(2*pi*m.d)) / (m_1^2 L_1^2 + m_2^2 L_2^2 + m_3^2 L_3^2)^2`,

`Omega_1l(L) = U_T((1/2,1/2,1/2); L) = (4TV/pi^2) sum_{m!=0, m_1+m_2+m_3 odd} (m_1^2 L_1^2 + m_2^2 L_2^2 + m_3^2 L_3^2)^{-2}`.

With `delta=e^{1/8192}-1`, `tau_j = T L_j^2/(2 beta V)`, `theta_free^shape = 1/2(prod_j theta_3(tau_j)-1)`, `Omega_crit^shape = max(0, log(theta_free^shape/delta))`, define `D_beta(L)=Omega_1l(L)-Omega_crit^shape(beta;L)`. At `beta=1, T=1/2` we evaluate `D_1` in outward-rounded 55-digit Decimal interval arithmetic through exact Ewald real/dual sums with explicit tail bounds, a Machin bracket for `pi`, an exact Taylor bracket for `delta`, and rigorous `erf/erfc` bounds. Opposite certified endpoint signs imply a zero of the continuous function `D_1` in each bracket.

For the flux sector, with `y_j=tau_j`, `S_0(y)=sum_{m even} e^{-y m^2}=theta_3(4y)`, `S_1(y)=sum_{m odd} e^{-y m^2}`, `P=prod_j S_0(y_j)`, `R(y)=e^y S_1(y)/S_0(y)>1`, the exact competition formula is `theta_e^exc - theta_0^exc = 1/2[P(Q_e-1)-1]` with `Q_e=prod_{j:e_j=1} R(y_j)`. Zero flux is uniquely cheapest iff all three margins `m_j=P(R(y_j)-1)-1` are nonnegative; a certified sign flip of a margin between two rational endpoints certifies the transition root, with the negative-margin index identifying the winning unit-flux sector on the other side.

## Certified anisotropic shape crossings (`beta=1, T=1/2`)

| family | crossing | certified bracket | width | sign of `D_1` at lower / upper endpoint |
|---|---|---|---:|---|
| A `(1,1,r)` | `r_-(1)` | `[0.3439954902, 0.3439954903]` | `1e-10` | `D_1(lo) in [5.038435295e-9, 5.061742464e-9] > 0`; `D_1(hi) in [-3.919858790e-9, -3.896551621e-9] < 0` |
| A `(1,1,r)` | `r_+(1)` | `[14.75256033, 14.75256036]` | `3e-8` | `D_1(lo) in [-1.070650926e-8, -6.478306503e-9] < 0`; `D_1(hi) in [1.494332541e-8, 1.917152834e-8] > 0` |
| B `(1,r,r)` | `r_-^{(2)}(1)` | `[0.3048488190, 0.3048488191]` | `1e-10` | `D_1(lo) in [2.937926159e-10, 2.937926178e-10] > 0`; `D_1(hi) in [-6.399586504e-9, -6.399586502e-9] < 0` |
| B `(1,r,r)` | `r_+^{(2)}(1)` | `[5.75289842, 5.75289843]` | `1e-8` | `D_1(lo) in [-1.855330447e-8, -1.006617391e-8] < 0`; `D_1(hi) in [2.658290400e-8, 3.507003497e-8] > 0` |

Exact rational endpoints are `[1719977451/5000000000, 3439954903/10000000000]`, `[1475256033/100000000, 368814009/25000000]`, `[304848819/1000000000, 3048488191/10000000000]`, and `[287644921/50000000, 575289843/100000000]`. The prolate counterexample `L=(1,1,5)` is certified by `D_1(5) in [-8.120354983, -8.120354979] < 0` despite aspect `0.2 < 0.344`. Earlier reported decimals `0.3439954903`, `14.75256034`, `5.75289842`, `0.304848819` are consistent with these brackets.

## Certified anisotropic flux-vacuum transitions (`beta=1, T=1/2`)

| family | boundary | certified bracket | width | signs of `(m_0,m_1,m_2)` at `lo` / `hi` |
|---|---|---|---:|---|
| A `(1,1,r)` | `r_{*,1}` | `[0.751479896919, 0.751479896920]` | `1e-12` | `[+,+,-]` / `[+,+,+]` |
| A `(1,1,r)` | `r_{*,2}` | `[2.280328459179, 2.280328459180]` | `1e-12` | `[+,+,+]` / `[-,-,+]` |
| B `(1,r,r)` | `r_{*,1}` | `[0.597507971826, 0.597507971827]` | `1e-12` | `[+,-,-]` / `[+,+,+]` |
| B `(1,r,r)` | `r_{*,2}` | `[1.475467781874, 1.475467781875]` | `1e-12` | `[+,+,+]` / `[-,+,+]` |

Each bracket contains a transition root, and the other margins stay positive on both sides, so the vacuum is unique on each side and the winner is explicit. Certified point evaluations: isotropic cube `r=1` has margins `0.580557982869... > 0`; family A `r=1/2` has `m_2 in [-0.460550886, -0.460550885] < 0` (theta difference `-0.230275443 < 0`); family A `r=5` has `m_0=m_1 in [-0.183782492, -0.183782491] < 0` (theta difference `-0.091891246 < 0`); family B `r=2` has `m_0 in [-0.281598789, -0.281598788] < 0` (theta difference `-0.140799394 < 0`). These certify the anisotropic zero-flux-cheapest counterexamples.

## Verification and erratum

The certificate is generated by deterministic pure Python 3 standard-library code using outward-rounded Decimal interval arithmetic and explicit geometric tails (`precision=55`, `EPS=1e-42`, `RELS=1e-50`, Ewald real cutoff 12, dual cutoff 30), and records exact rational endpoints and both endpoint intervals. An independent verifier re-validates all 13 entries structurally, recomputes every `D_1` endpoint with a different Ewald truncation (real cutoff 13, dual cutoff 33), recomputes all flux margins with an independently coded theta-series interval evaluator, checks refined Machin `pi` and independent 8-term Taylor `delta` containment, and rejects 11 deliberate corruptions (lowered `pi` or `delta` upper bounds, changed precision, flipped/collapsed shape signs or brackets, removed flux sign flip, collapsed flux bracket, dropped entry, duplicate name, wrong expected sign, tampered pass count). All checks pass.

The independent verifier also exposed a minor inherited interval-bookkeeping erratum: bounding the positive Taylor remainder of `delta=e^{1/8192}-1` after `x^4/24` by `(x^5/120)/(1-x/7)` is slightly below the true remainder because consecutive-term ratios are at most `x/6 > x/7`; the valid bound used here is `(x^5/120)/(1-x/6)`. This shifts the upper endpoint by about `6.5e-28` (relative `5.3e-24`) and changes no sign or accepted constant (the smallest certified margin here is `2.94e-10`). Root uniqueness inside the brackets and global crossing uniqueness remain numerical (float locations `0.343995490256...`, `14.7525603411...`, `0.304848819004...`, `5.75289842325...`; flux roots `0.751479896920...`, `2.28032845918...`, `0.597507971826...`, `1.47546778187...`). Actual 4D SU(2) Wilson flux/twist gaps, `(B°)`/`(B_tun)`/`E`, and mass gap remain `OPEN`; no actual-Wilson claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
