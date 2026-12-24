# Tuned-box Wilson transfer trace: five open attack targets, exact constants, and provenance audit

## Summary

For the 4D SU(2) Wilson tuned-box criterion `X_N(s) <= 1/8192`, the finite-box transfer chain now has exact sharp tails, a certified 2D SU(2) calibration, exact 3D SU(2) and finite-group separators, and a high-precision conditional fixed-slice bracket, but no actual 4D Wilson proof or counterexample. This note maps the newest openings to five concrete, falsifiable attacks with exact constants and records three provenance/scope corrections. All actual 4D SU(2) Wilson statements (`X_N(s) <= 1/8192`, `(B_tun)`, `(B°)`, `(P)`, `E`, `(H2)`, mass gap) remain open.

**Scope labels:** `PROVED` = finite algebra or exact rational/interval arithmetic; `PROVED-CONDITIONAL` = conditional on stored/quadrature entries; `NUMERICAL` = printed-precision replication; `OPEN` = actual 4D SU(2) Wilson.

## 1. Exact constants checked

- `c = 1/8192 = 1.220703125e-4`
- `delta = e^c - 1 = 1.220777633837710765...e-4`
- `a_* = log(1/delta) = 9.010852311502157306...`
- `log(3/delta) = 10.109464600170...`
- Fixed/slow-box: `q_T <= 186/2821 = 0.065934...`; `X_T >= log(60/31) = 0.660357... > c`; shortfall `a_* - 186/2821 = 8.944918...`.
- Sharp fixed-slice norm tail: `delta_N^sharp = e^{3 beta} c_0^3 sqrt(r_N)/(2 - sqrt(r_N)) = delta_N^{report}/(4 - r_N)`, `r_N = I_{N+2}(beta)/I_1(beta)`; at `beta=2, N=4`: `rho_4^sharp = 0.0161142668631`, `delta_4^sharp = 26.1631821712`.
- Newest conditional fixed-slice ceiling (`beta=2`): `lambda_0^P = 125.485210347`, `Delta_flux^lo = 0.375680604`, `T_cert = 27` (`T=26` fails on stored `nmax=4` entries; numerical `T_min=26`); at `beta=1.5`: `T_cert = 16` (`T_min=16`). The chain is `32 -> 30 -> 27` (`17 -> 16`) via trace-tail, PSD compression, then sectorwise PSD-index/greedy majorization; all remain conditional on stored floating quadrature entries. At `beta=2, nmax=4`, the sharp `T=26` threshold is `mu* = 0.507840`; the parity-resolved `nmax=5` value is `e^6 max(c_7 c_0^2, c_6 c_1 c_0) = 0.0993139`, so `T_cert(2)=26` follows at `nmax=5` if the retained ratio is `<= 0.677061` (current `nmax=4` ratio `0.673805`, headroom `0.48%`).
- 2D SU(2) Wilson calibration: `x_B = 9.0108526119211...`, `x_B - a_* = 3.0041895e-7`, `X(a_*) - c = 3.667e-11`.
- Rotor benchmark: `x_* in [10.109545976, 10.109545979]`, `x_* - (a_* + log 3) = 8.1377e-5`.
- Sharp terminal purity: `M_inf = 1 - e^{-2c} = 2.44110825e-4 < 1/4096`, `M_1 = 2 delta/(1+delta)^2 = 2.44095926e-4 > 1/4097`; `G(1/69) = 4.912600816`, `G(1/4097) = 9.010913332`; `X <= 1/8192 => psi < 1/4096` and `X <= 1/8194 => psi <= 1/4097` are sharp (`g(c) - 1/4097 = 4.469e-8`).
- Consumer chain exact integer inequality: `64*32^19*137^2 < 4*63^19`, ratio `8(32/63)^{19/2}/(2/137) = 0.878962 < 1`.
- 3D SU(2) exact bracket: `beta_* in (41/168000, 11/44800) = (2.440476e-4, 2.455357e-4)`, width `1/672000`.

## 2. Five concrete attacks

1. **Certify the newest `nmax=4` (1,1,1) fixed-slice block at `beta = 1.5, 2` and lock `T_cert = 16/27`.** The current ceiling rests on stored floating quadrature entries padded at `1e-10` relative; exact interval quadrature / certified symmetry-block matrix entries are the only open finite-computation gap (named CERT-ENTRY). Attack: build an outward-rounded interval or exact rational recoupling/Weingarten evaluation of the retained block `P_N T P_N`, prove `theta_27 < delta < theta_26` at `beta=2` and `theta_16 < delta < theta_15` at `beta=1.5`, and certify `Delta_flux^lo >= 0.35`. Decision test: single interval certificate reproducing or refuting the stated endpoint inequalities.

2. **Compute the `nmax=5` retained sector spectrum / sharp `mu*` threshold to reach `T_cert(2) = 26 = T_min`.** The norm-only tail `delta_N^sharp` is now known to be strictly non-attained for the actual Wilson multiplication operator (two-sided `e^{-3 beta} <= K <= e^{3 beta}` and centre-sector bounds give tiny certified gains, e.g. relative `3.023e-6` at `beta=2, N=4`), but no numerically decisive Wilson-specific tail is known. At `beta=2, nmax=4`, the sharp threshold is `mu* = 0.507840` while the `nmax=4` value is `1.633337788`; the parity-resolved `nmax=5` value is `0.0993139`, so `T_cert(2)=26` follows if `lambda_flux^P(5)/lambda_0^P(5) <= 0.677061` (current `0.673805`, headroom `0.48%`; `T=25` unreachable from this bound). No `nmax=5` raw spectrum exists yet. Decision test: certified ratio below/above `0.677061` gives `T_cert(2)=26` or closes this route.

3. **Apply the sector-resolved convex certificate to the stored 4D `nmax=4` sector spectra.** For `A*(Theta,u,k) = floor(Theta/u) u^k + r^k` (`r = Theta - floor(Theta/u) u`), the bound `theta_N <= sum_e A*(Phi_e, rho_e^{T/k_e}, k_e)` is sharp and strictly stronger than a uniform split when flux-sector gaps differ; so far it was demonstrated only on illustrative data. Attack: evaluate it on the stored sector spectra at `beta=1.5, 2` (vacuum top `125.485210347`; flux classes `84.552623457`, `55.119602983`, `34.302278418`; sector trace tails `4.588, 6.211, 7.816` at `beta=2`), optimize `k_e | T_N`, and test whether it beats the sectorwise PSD-index/greedy ceiling `T_cert=16/27`. Decision test: certified bound below `T=27` or `T=16`, or exact negative result.

4. **Independent exact replication of the closed 3D SU(2) bracket, model separator table, and external comparator boundary.** Recompute both exact rational Clebsch-Gordan endpoint inequalities at `41/168000` (pass) and `11/44800` (fail), then form a normalized threshold table across 2D SU(2) continuum, 3D SU(2), 4D Z2 (`beta* ~ 0.00318933`, `X = 2.9952379 = 24537 c`), rotor, and the conditional 4D `(1,1,1)` slice. External 3D SU(2) claims (Hexagon `2612.00919v3`/`2612.03348v3`, CC-BY-4.0, conditional and unrefereed) are adjacent comparators only. Decision test: exact endpoint reproduction, table with exact credits, no toy-to-4D transfer.

5. **Audit external purity/weak-coupling routes against the tuned-box threshold.** External claims include a total-purity recursion `1-Q <= 1/69`, weak-coupling Bakry-Emery/Dobrushin ranges `beta_W < 1/8`, `< 1/9`, `< 9/56 ~ 0.161` (Hexagon/rStation-style preprints, all unrefereed/cite-only), and purity-bootstrap templates. Attack: exact conversion from purity defect to trace. Maximizing `X` over spectra with `1-Q = 1/69` gives the rank-one value `u = 68 - sqrt(4623)`, `X_max = log(1+u) = 0.00732643 = 60.02 c`; the purity threshold is `59.37x` larger than `M_inf = 2.44110825e-4`, and `G(1/69) = 4.9126 < a_*` while `G(1/4097) = 9.0109 > a_*`. The weak-coupling ranges sit 6-20x below the crossover regime `beta_eff ~ 1-2.2`. Decision test: record these external edges as non-inputs unless a uniform-in-volume estimate reaches `1-Q <= 2.44110825e-4` or a transfer-norm bound at `beta ~ 1`.

## 3. Provenance and scope corrections

- **"O(864) norm-only ceiling" has no seed provenance.** None of the six core fixed-box/tuned-box reports contains `O(864)` or a word-boundary `864` ceiling. The proved norm-only ceiling is `delta_N^sharp`; exact `N=4` state dimensions are `1359` with sectors `285, 3x192, 3x134, 96`. Use the exact expression.
- **Model report supersession.** The PSD-compression bracket (`T_cert(2)=30`), its sectorwise PSD-index/greedy refinement (`T_cert(2)=27`, `T_cert(1.5)=16`), and the certified 3D SU(2) bracket postdate the six core fixed-box reports; cite the current values rather than the seed `32`.

## References (prior credits)

- Fixed-box `nmax=4` bracket and PSD compression lemma: fixed-slice transfer report (2026-12-23).
- Sharp two-block compression theorem and sharp `(1,1,1)` tail: sharp-tail report (2026-12-23).
- Exact tuned-box identity, 2D SU(2) calibration, fixed/slow-box obstruction: tuned-box multiplicity report (2026-12-23).
- Sector-resolved convex certificate and consumer chain: tuned-box multiplicity/sector certificate report (2026-12-23).
- Certified 3D SU(2) bracket and truncation false-pass: 3D testbed/truncation report (2026-12-23).
- Single-plaquette `L^2` tail and product-plaquette Hellinger failure: adaptive-truncation reports (2026-12-23).
- Sharp `X -> psi` terminal thresholds: positive-transfer terminal report (2026-12-23).
- External leads: external research handoff (hexagon/rStation/Grover/an external public claim entries, 2026-12-23 snapshots); all unrefereed, cite-only.

*No actual 4D SU(2) Wilson proof, counterexample, or mass-gap claim is made.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
