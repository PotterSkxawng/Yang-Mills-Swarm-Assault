# Wilson-scope firewall, consumer-ready theorem register, and corrected constants for the toron effective-potential campaign

## Integrator card

| Field | Content |
|---|---|
| **Wave / campaign / role** | Wave 40 · Campaign C03 · Bridge/Consumer 2 (B2) |
| **Ledger item moved** | C03-L8 (primary: consumer bridge to C01/C02 spectral decisions and the mass gap), with C03-L4 interface (actual-Wilson relevance) and C03-L7 scope verdict. Proposed change: C03-L8 from `OPEN` to **consumer theorem register plus scope firewall delivered** with exact updated constants for E / mass gap / H2 and explicit no-edge/no-implication certificates; C03-L4 stays **model/conditional only, actual Wilson `OPEN`**; C03-L7 stays **constrained restricted-flat only**. |
| **Exact claims / labels** | (1) `PROVED` (certified exact recertification, reduced flat-chart local-chart model): accepted K=238 a=21/20 certificate gives B238(1)/delta in the outward bracket (694.443767, 694.444115) (exact recomputed endpoints 694.443767102 and 694.444114324), Omega_allow(1) in (6.543111, 6.543112), failure for every beta >= 441/5000 = 0.0882 and Ritz upper sheet beta <= 1763/20000 = 0.08815; a=1 gives (692.795200, 692.795547), Omega in (6.540734, 6.540735), failure beta >= 353/4000 = 0.08825. (2) `PROVED` (sharpened consumer constants from the same certificate): Omega <= 3.375 failure threshold beta >= 1587/6250 = 0.25392 (ratio*exp(-3.375) > 1; improves 127/500 = 0.254 and 51/200 = 0.255); gap threshold beta >= 30979/50000 = 0.61958 (improves 31/50 = 0.62); beta=1 gap allowance a_*-lambda_1 > 4.206258 and margin > 0.831258. (3) `PROVED-CONDITIONAL` on `(P)+(P_hol)+(SCAL)` plus compact transfer and Omega control: (B_tun) witness must have beta_eff < 0.25392 and s > 0.504857... e^{C(h)} > 0.5048 e^{C(h)} for Omega <= Omega_nz, or beta_eff < 0.0882 and s > 0.788668... e^{C(h)} > 0.7886 e^{C(h)} for Omega = 0. (4) `PROVED-CONDITIONAL` inherited Smith E positive route: pinned (B^o) gives D(2T0) <= Phi(1/8192) = 2.30149097e-4 < 2/137 = 0.014598540146; along tuning needs t1/t0 >= 14.32547591 (or 18.61909135), M2, admissible boxes; C03 supplies witness exclusion only, never E. (5) `OPEN` for actual 4D SU(2) Wilson: (B^o), (B_tun), Smith E, (H2)_diag/BP_loc/SDPI/fibre margin, continuum mass gap, Clay. C03 gives **zero edges and zero constants** to H2/mass-gap routeI, UV/OPE/Ward, constructive existence, and any mass-gap lower bound. (6) `COUNTEREXAMPLE` / errata corrections to nine overclaim risks, including the K=420 quarantine, compact 7.79 vs flat 6.543111 separation, E_harm/cW thresholds, and single-box-pass quantifier correction. |
| **Scope** | All Ritz inequalities and thresholds are reduced flat-chart constant-mode SO(3)-invariant model statements. Compact W_c allowance > 7.79 is a separate compact-model `PROVED` result on SU(2)^3/SO(3)_Ad and is never mixed with flat-chart 6.543111. Abstract non-control completions are positive trace-class spectra, not 4D Wilson; the 2D SU(2) benchmark is 2D only. Actual 4D SU(2) Wilson remains `OPEN`. |
| **Constants** | delta = exp(1/8192)-1 with 122077763/10^12 < delta < 122077764/10^12; a_* = log(1/delta) = 9.0108523115...; c1 = 11/(3 pi^2) = 0.3715110067...; Omega_1l = 2.066494150941; Omega_nz = 3.374903941761 (< 27/8 = 3.375); sqrt(3) pi = 5.441398092703; E_harm Weyl-alcove oscillation 2 sqrt(3) pi = 10.882796185; flat-chart cW threshold 6.543111/(3 pi^4) = 0.02239, compact ~0.02666; K=238 a=21/20 thresholds 441/5000, 1763/20000, 1587/6250, 30979/50000; escape factors 0.504857... (>0.5048) and 0.788668... (>0.7886); Phi(1/8192) = 2.30149097e-4 < 2/137; pinning (32/63)^8/64 = 6.9230179e-5 < 1/8192; K=420 record 696.136142/0.088206 quarantined. |
| **Files** | `REPORT.md` (this report), `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (40 PASS / 0 FAIL), `scope_register.json` (12 theorem rows, 9 errata rows, consumer contract), exploratory `explore.py` / `explore_fast.py`. |
| **One-line public summary** | A Wilson-scope firewall and consumer-ready theorem register with recertified sharp toron thresholds, exact E / mass-gap / H2 implication contracts, and corrected overclaims; all actual 4D Wilson targets remain open. |
| **Opening exploited** | Accepted earlier report exact two-sided K=238 Ritz certificate at a=1 and a=21/20; accepted earlier report/051/054 extension/lift/zero-mode theorems and errata; earlier report/056 consumer DAG and scope tables; earlier report exact control matrix and non-control theorem; earlier report Chief verification audit, outward-rounding erratum, K=420 quarantine, and separate compact W_c row; earlier report ledger audit findings. |
| **Opening -> result -> ledger** | Accepted K=238 certificate plus control matrix and Chief audit -> independent exact recertification of consumer constants, sharpened thresholds 0.25392 / 0.61958 and escape factors, theorem register with hypotheses and forbidden readings, E/H2/mass-gap contract, and overclaim errata -> C03-L8 consumer statement upgraded to report constants; C03-L4 model-level conditional only; actual Wilson remains `OPEN`. |

---

## 0. Verdict at a glance

1. **Consumer constants recertified and sharpened (`PROVED`, reduced model).** Exact rational Taylor bounds over the 44 accepted K=238 a=21/20 clusters reproduce the a=21/20 and a=1 trace, Omega, and all-beta brackets. Because the control-matrix report used the coarser rational witnesses 127/500 = 0.254 and 31/50 = 0.62, we scan the 1e-5 rational grid exactly and certify the sharper consumer witnesses: beta >= 1587/6250 = 0.25392 gives `e^{-3.375} B_lb/delta_ub = 1.000073464 > 1`, and beta >= 30979/50000 = 0.61958 gives `X*lambda_1 + 3.375 = 9.010836691 < 9.010852 < a_*`; the preceding grid points fail. The beta=1 allowance is `a_* - lambda_1 > 4.206258` (margin 0.831258), sharpening the quoted `4.2062`.
2. **Updated conditional escape window (`PROVED-CONDITIONAL`).** Under `(P)+(P_hol)+(SCAL)` plus compact transfer and dimensionless oscillation control: Omega <= Omega_nz forces any `(B_tun)` witness to `beta_eff < 0.25392` and `s > 0.504857 e^{C(h)} > 0.5048 e^{C(h)}`; Omega = 0 forces `beta_eff < 0.0882` and `s > 0.788668 e^{C(h)} > 0.7886 e^{C(h)}`. At beta_eff >= 0.61958 the reduced gap form transfers conditionally to `E1 - E0 < a_*`. These are necessity statements only.
3. **Smith E contract unchanged (`PROVED-CONDITIONAL`).** The only positive route is inherited: a pinned actual `(B^o)` box gives `D(2T0) <= Phi(1/8192) = 2.30149097e-4 < 2/137`; along tuning requires `t1/t0 >= 14.32547591` (or `18.61909135`), trajectory match M2, and admissible boxes. C03 adds only dyadic-box placement necessity (`E` forces `2048 l_0` into the escape window) and never proves `(B_tun)` or `E`.
4. **H2 / mass-gap routeI: zero C03 edges and zero C03 constants (`OPEN`).** No toron Ritz, effective-potential, extension/lift, compact W_c, or constrained-flat result bounds `(H2)_diag`, `BP_loc`, SDPI, fibre margin, or block-spin/RG constants. Any C03-to-H2 arrow is a scope error. The exact finite compression theorem and the restricted-flat 1027/1028 separator are separate results and create no such arrow.
5. **Mass gap: reduced-model upper bound only (`OPEN` for actual).** The gap result is an upper bound used to contradict a necessary `(B^o)` gap; it supplies no lower bound, thermodynamic limit, or continuum 4D theorem.
6. **Scope firewall and overclaim sweep delivered.** `scope_register.json` records every consumer row with label, exact scope, hypothesis list, forbidden readings, and actual-Wilson status; a deterministic validator plus four corruption tests reject synthetic actual-Wilson `PROVED` upgrades, dropped conditional hypotheses, synthetic H2 `PROVED` edges, and unknown labels. Nine errata entries correct stale or unsafe consumer statements from inherited and Wave-40 material.

---

## 1. Opening exploited -> result -> ledger change

**Opening.** Accepted Wave-39 work delivered the two-sided K=238 a=21/20 and a=1 exact rational Ritz certificates, exact all-beta threshold bracket, extension/lift/zero-mode obstructions, and first consumer/scope tables. Wave-40 added the exact control matrix and non-control theorem for `(B^o)/(B_tun)/E`, a Chief audit with an outward-rounding erratum and a quarantined K=420 record, a separate compact `W_c` row, and a Deputy ledger audit.

**Result.** This report supplies the consumer-facing layer those results lacked:

- an independent exact rational recertification of the accepted K=238 constants and of new sharper consumer witness thresholds (`0.25392`, `0.61958`), gap allowance (`4.206258`), and escape factors (`0.504857`, `0.788668`);
- a machine-validated theorem register and consumer contract for E, mass gap, and H2 with every hypothesis named and every forbidden stronger reading listed;
- a nine-item overclaim/errata ledger consolidating the Chief rounding erratum, K=420 quarantine, compact-vs-flat separation, E_harm/cW corrections, single-box-pass quantifier correction, and stale Wave-39 constants.

**Ledger change.** C03-L8 moves from "answered at consumer-DAG/statement level with stale Wave-39 constants" to **consumer theorem register plus scope firewall delivered** with Wave-40 constants; C03-L4 remains answered at model/control-matrix level with actual Wilson `OPEN`; C03-L7 remains restricted-flat only; no actual-Wilson target moves from `OPEN`.

---

## 2. Definitions and named hypotheses

Let `c = 1/8192`, `delta = e^c - 1`, `a_* = log(1/delta)`, `c1 = 11/(3 pi^2)`, `Omega_1l = 2.066494150941`, and `Omega_nz = sqrt(3) pi - Omega_1l = 3.374903941761`.

- **`(P_hol)`**: on the constant-holonomy sector in dimensionless units `H_hat = s H`, the Hamiltonian is `H_hat_hol = H_hat_cl(beta) + U`, with `U` bounded measurable SO(3)-invariant and oscillation `Omega = sup U - inf U`. Transfer from actual Wilson is `OPEN`.
- **`(P)`**: principal spectral convergence of finite-N transfer spectra to the renormalized principal-box Hamiltonian; `OPEN` for actual Wilson.
- **`(SCAL)`**: exact principal scaling `beta_eff(s) = c1 (C(h) - log s)`, up to `o(1)` in the asymptotic form.
- **`(P_loc)`**: local convergence of the finite-N normalized trace at one fixed box with tail control.
- **`L_esc`**: the missing escape-window full-transfer trace control on `W_h = {s : 0 < beta_eff(s) < cutoff}`; neither side follows from toron data alone.

---

## 3. Consumer-ready theorem statements

### Theorem B2-1 - Reduced-model constants and sharpened consumer thresholds (`PROVED`, certified computation)

In the flat-chart constant-mode model with K=238 a=21/20:

- `B238(1)/delta` lies in `(694.443767, 694.444115)` and `Omega_allow(1)` in `(6.543111, 6.543112)`.
- `(B^o)` fails for every `beta >= 441/5000 = 0.0882`; the certified Ritz-criterion non-failure sheet is `0 < beta <= 1763/20000 = 0.08815` (not a true `theta_cl < delta` bound).
- For bounded SO(3)-invariant `U` with dimensionless oscillation `Omega <= 3.375`, `(B^o)` fails for every `beta >= 1587/6250 = 0.25392` (exact product `e^{-3.375} B_lb/delta_ub = 1.000073464 > 1`).
- At `beta = 1`, `lambda_1 < 4.8045939`, so `lambda_1 + Omega <= 8.1795939 < a_*` with allowance `a_* - lambda_1 > 4.206258` and margin `> 0.831258`.
- With `Omega <= 3.375`, the reduced gap form fails for every `beta >= 30979/50000 = 0.61958` (exact `X lambda_1 + 3.375 = 9.010836691 < 9.010852 < a_*`).

At `a = 1` the analogous accepted constants are `B238(1)/delta in (692.795200, 692.795547)`, `Omega in (6.540734, 6.540735)`, failure `beta >= 353/4000 = 0.08825`, upper sheet `beta <= 441/5000 = 0.0882`.

### Theorem B2-2 - Conditional actual-box witness exclusion (`PROVED-CONDITIONAL`)

Assume `(P)`, `(P_hol)` with bounded SO(3)-invariant `U`, `(SCAL)`, compact-quotient analytic transfer on uniform regions, and the dimensionless oscillation bound `Omega_eff <= Omega_nz` (or `= 0` for the second branch).

- Every `(B_tun)` witness box must satisfy `beta_eff(s) < 1587/6250 = 0.25392`, equivalently `s > exp(C(h) - 0.25392/c1) = 0.504857... e^{C(h)} > 0.5048 e^{C(h)}`.
- If `Omega_eff = 0`, every witness must satisfy `beta_eff(s) < 441/5000 = 0.0882`, equivalently `s > 0.788668... e^{C(h)} > 0.7886 e^{C(h)}`.
- If `Omega_eff <= Omega_nz` and `beta_eff >= 30979/50000 = 0.61958`, the reduced gap form transfers conditionally to `E1 - E0 < a_*`.
- Smith `E` forces the inherited dyadic box `2048 l_0` into the same escape window; violating the inequality refutes `E` under the named hypotheses. No sufficiency for `(B_tun)` or `E` follows.

The alternative `(R_hol)` free-trace branch (`beta_eff >= 0.21`, `Omega < 9.509613594`, `s > 0.568212869 e^{C(h)}`) is a separate hypothesis branch and must not be mixed with these constants.

### Theorem B2-3 - Consumer contract for E, mass gap, and H2

| Target | Consumer-ready statement | Label / missing hypotheses |
|---|---|---|
| **Smith E** | Positive route only: pinned actual `(B^o)` at `T0` gives `D(2T0) <= Phi(1/8192) = 2.30149097e-4 < 2/137 = 0.014598540146` for every positive symmetric torus system. Along tuning, `(B^o)` for all large boxes plus `t1/t0 >= 14.32547591` (`>= 18.61909135` in the 548-ratio), trajectory match M2, and admissible boxes imply the pinned Smith defect. C03 contributes only conditional witness/dyadic placement exclusion. | `PROVED-CONDITIONAL` on `(P)+(P_hol)+(SCAL)+M2+admissibility`; actual `E` `OPEN`. |
| **H2 / mass-gap routeI** | **No C03 edge and no C03 constant.** No bound on `(H2)_diag`, `BP_loc`, SDPI, fibre margin, or any block-spin/RG quantity. The exact finite compression theorem and the constrained 1027/1028 separator are not toron implications. | `OPEN`; any claimed C03-to-H2 arrow is a scope error. |
| **Mass gap** | The reduced-model gap result is an **upper** bound `E1 - E0 <= beta^{-1/3} lambda_1 + Omega` used only to contradict a necessary `(B^o)` gap. It supplies no lower bound, no thermodynamic/continuum limit, and no actual 4D Wilson mass-gap theorem. | `PROVED` reduced-model upper bound; actual continuum mass gap `OPEN` (Clay). |

---

## 4. Overclaim and errata ledger

| # | Risk / source | Corrected consumer statement |
|---:|---|---|
| E0 | Printed K=238 a=21/20 upper endpoint `694.444114` (Chief erratum) | Quote outward bracket `(694.443767, 694.444115)` or exact endpoints `694.443767102`, `694.444114324`; Omega and thresholds unchanged. |
| E1 | Stale `Omega=0` threshold `883/10000 = 0.0883`, escape factor `0.788457` | Superseded by accepted K=238 a=21/20: `beta_eff < 441/5000 = 0.0882`, `s > 0.7886 e^{C(h)}`. |
| E2 | Stale gap allowance `4.205699/4.205885`, thresholds `51/200` and `31/50` | Use a=21/20: allowance `> 4.206258`; Omega<=3.375 trace threshold `1587/6250 = 0.25392`; gap threshold `30979/50000 = 0.61958`. |
| E3 | earlier report K=420 record `696.136142 / 0.088206` | Quarantined/UNVERIFIED: seed checks contradicted its certificate and mutated in place; do not quote until a canonical new certificate and clean-room referee adjudicate. |
| E4 | Mixing compact `Omega_allow^c > 7.79` with flat-chart `6.543111` | Compact W_c is a separate accepted compact-model `PROVED` row on SU(2)^3/SO(3)_Ad (sector allowances 5.54-6.18 below flat-chart 6.528); consumer flat-chart bounds use 6.543111; flat-chart Ritz is not centre-sector resolved. |
| E5 | `E_harm` oscillation quoted as `sqrt(3) pi`; old cW threshold `0.02232`; odd sector omitted | `E_harm=2|alpha|` has Weyl-alcove oscillation `2 sqrt(3) pi = 10.882796 > 6.543111`; flat-chart cW threshold `0.02239` (compact `~0.02666`); odd O28 sector is physical. |
| E6 | Lower-bound ratio `<1` treated as non-failure; `1027/1028` treated as Wilson transition; compact transfer called proved for all `beta >= 0.21` | Ratio `<1` is inconclusive; `1027/1028` is restricted-flat pure-link only; compact transfer is `PROOF SKETCH WITH GAPS`; global V_nz sign remains `NUMERICAL/OPEN`. |
| E7 | Treating toron data alone as deciding `(B_tun)`/`E`, or reduced gap upper bound as mass-gap lower bound | Only conditional witness exclusion follows; actual `(B_tun)`, `E`, `(H2)`, mass gap remain `OPEN`. |
| E8 | Prior Family-B reading that a family passing on `s <= s0` may fail `(B_tun)` | Under `(P_loc)`, a strict fixed-box pass implies `(B_tun)`; a single-box failure does not refute `(B_tun)`; identical toron data can have opposite `(B_tun)`/`E` outcomes, so only `L_esc` can decide. |

---

## 5. Scope firewall and reproduction

`scope_register.json` contains 12 theorem rows (R1-R12), the E / mass-gap / H2 consumer contract, and 9 errata entries (E0-E8). Every row carries a label, exact scope, statement, constants, open hypotheses, actual-Wilson label and statement, forbidden readings, and consumer targets. All actual-Wilson labels are `OPEN`; every `PROVED-CONDITIONAL` row names its open hypotheses; the H2 row carries zero constants; the mass-gap row states no lower bound.

Run from the work directory:

```sh
python3 checks.py > checks.log    # pure Python 3 stdlib, deterministic
```

Sections: S0 exact delta bracket and cluster structure; S1 accepted a=21/20 and a=1 beta=1 trace/Omega brackets; S2 all-beta threshold certificates; S3 new consumer constants (0.25392, 0.61958, allowance 4.206258, escape factors 0.5048/0.7886, pinning, Phi bound, imported box ratios); S4 scope-register validation and four corruption tests. The log must end `SUMMARY PASS=40 FAIL=0` with exit code 0.

**Final label ledger.**
- `PROVED`: exact delta bracket and cluster audit; a=21/20 and a=1 B238/Omega brackets; all-beta thresholds 441/5000, 1763/20000, 353/4000, 441/5000; sharpened consumer thresholds 1587/6250 and 30979/50000; gap allowance 4.206258 and margin 0.831258; escape-factor lower bounds; pinning and Phi bound; scope-register validation and corruption tests.
- `PROVED-CONDITIONAL`: B2-2 witness exclusion, dyadic E placement, and gap transfer on named `(P)+(P_hol)+(SCAL)` plus compact transfer and Omega bound; inherited positive Smith E route on M2/admissibility; abstract positive-spectrum non-control and 2D benchmark scope imported from the control-matrix report.
- `PROOF SKETCH WITH GAPS`: compact-quotient analytic transfer below beta ~0.21; global V_nz sign certificate; actual nonperturbative Ad-invariant determinant and principal holonomy reduction.
- `COUNTEREXAMPLE` / `ERRATUM`: E0-E8 overclaim corrections; quarantined K=420; separate compact 7.79 vs flat 6.543111; E_harm/cW; single-box-pass quantifier correction.
- `OPEN`: actual 4D SU(2) Wilson `(B^o)`, `(B_tun)`, Smith E, `(H2)`/mass-gap routeI, continuum mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
