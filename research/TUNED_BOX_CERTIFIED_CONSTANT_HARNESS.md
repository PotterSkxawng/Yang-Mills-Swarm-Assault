# Certified exact-rational/interval constants for tuned-box and principal-box transfer limits

## Summary

A self-contained pure-standard-library exact rational and outward-interval computation certifies the finite constant layer supporting the tuned-box/principal-box transfer programme. All 138 checks pass with zero failures and 14 of 14 deterministic corruption controls reject mutated certificates or wrong multiplicity tables. No toy, finite-dimensional, fixed-slice, or abstract result is presented as an actual 4D SU(2) Wilson moving-box proof: the tuned-box `(B_tun)`, principal-box `(FL_princ)`, `(B°)`, thermodynamic `(P)`, Smith `E`, and mass-gap targets remain **OPEN**.

## Certified results

1. **Exact rational energy-shell duality testbed.** On 16 rational finite transfer spectra (four explicit, twelve deterministic pseudo-random, with degeneracies), the discrete summation-by-parts identity `M_eff = m_1 + sum_{k>=1} G_k (q_k^T - q_{k+1}^T)` and `theta_T = r_1^T M_eff` hold exactly in rational arithmetic with zero floating point. Near-threshold rationals certify both sides of `theta_T <= delta := e^c - 1 <=> d_B := -ln theta_T >= a_* := ln(1/delta)`.

2. **Threshold and critical-coupling intervals.** Independent outward intervals confirm the fixed/sub-principal and six-character thresholds `V_T, V_T^(3), V_T^(char), V_T^(star)` for `T=3,4,5,6,10,12,30,100,1000,10000`, with `3/512 < V_T < V_T^(3) < V_T^(char) < V_T^(star) < 3/16`. At `T=3`, certified critical couplings: `beta_crit(V_T) in [306225.09254412248, 306225.09254412272]`, `beta_crit(V_T^(3)) in [239152.92783362200, 239152.92783362226]`, `beta_crit(V_T^(char)) in [238628.21977581712, 238628.21977581739]`, `beta_crit(V_T^(star)) in [238314.22083134967, 238314.22083134993]`.

3. **Shell-majorant constants and sharpness.** Exact/interval certificates verify polynomial (`p=1,2,3`) and exponential Weyl-majorant sharpness witnesses, the sharp Weyl-closure constant `B = m_* + C + A Gamma(p+1) s^{-p}` with `log(B/M_eff) = 4.9995e-6 < 0.01` at `A=10^5`, and an abstract diagonal-spectrum obstruction at `M=32,48,64` with exact rational `theta_M < delta`, `q_T = M ln 2`, margins `d_B - a_* = 2.1108, 7.6455, 13.1855`, violating every fixed polynomial/exponential shell profile. The majorant soundness direction is unrestricted; the sharpness statement is stated in its integer-valued/floor-corrected form.

4. **Corrected full-space multiplicity and exact gauge-invariant envelope at `beta=1`.** With link label `n=2j` (`V_n` dimension `n+1`, tensor product step 2 in `n`), the exact gauge-invariant table for `n_i <= 1` is `1,3,6,5` (15 states; per-sector `m(110)=2`, `m(111)=5`); the step-1 table `1,3,9,15` (28 states) is rejected. The single-link full-space multiplicity is `(n+1)^2` (not `(2n+1)^2`), giving certified `S_1 = 2.4048819255110`, `S_2 = 1.2450006940768`, `S_3 = 1.0559749992146`; corrected `A_1 = 0.03199705028 = 262.10 delta`, `A_2 = 5.712792505e-6 = 0.046796 delta`, `A_3 = 2.703321102e-9 = 2.2144e-5 delta`. The exact gauge-invariant two-sided class-envelope ratios at `beta=1` are `29.9970615285 delta` (`T=1`, class infimum `> c`), `0.0100609331490 delta` (`T=2`, `< c`), and `5.35575276613e-6 delta` (`T=3`, `< c`). The low-sector `Q_1 = 3r_1 + 6r_1^2 + 5r_1^3` gives `e^{-6} Q_1 / delta = 23.06668233`.

5. **Fixed-slice recertification (actual Wilson, fixed `(1,1,1)` slice at `beta=1`).** Independent degree-6 Chebyshev-Bessel envelope (tail `0.000548070599`) and correct block trace weights `2 e^3 c_1^2 c_0` for `(110)` and `5 e^3 c_1^3` for `(111)` certify `L_lo >= 12.643831475282`, `U_110 <= 3.4125112844`, `U_111 <= 2.0178478967 < U_000 <= 6.27960633193`, `U_hi < 6.279606332`, `L_lo/U_hi >= 2.013475177734`, and `X(1) > 0.6998621733140 = 5733.270924 c`. A minor display typo in a prior fixed-slice report (`c_3 = 0.005823...`) is corrected to the certified `c_3 = 0.005474240442`; no bound changes.

6. **Beta windows (actual Wilson one-site `T=1,2`).** Adaptive rational bisection certifies `X_1 > c` on `beta in [1/5000, 8/5]` (21 leaves) and `X_2 > c` on `beta in [1/30, 12/25]` (20 leaves), with certified endpoint/peak lower ratios `1.2274, 408.65, 1.1764` and `1.1440, 5.7806, 1.1254`.

7. **Principal-box two-loop tuning and survival arithmetic.** Certified `beta_N` brackets for `N = 10^3, 10^6, 10^12, 10^50, 10^100, 10^300, 10^307, 10^308` match prior tuning tables; `ell(264) = 708.839291063649`, `log10 N(264) = 307.844992665`; `beta_N(10^307) < 264 < beta_N(10^308)`; at sampled `N = 10^12 .. 10^308`, `16 N^4 eps(beta_N/2) > 3/32` and `T^4 eps(beta_N/2) > 3/16` at `T = N/100`.

## Constants

`c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `a_* = ln(1/delta) = 9.0108523115021573060908...`; `a_* + ln 8192 = 18.0217656587814463`; `c_1 = 11/(3 pi^2) = 0.371511006688571828627558`; `r_1 = I_2(1)/I_1(1) = 0.24019372387009`.

## Reproduction and scope

`python3 checks.py > checks.log` exits 0 with **138 PASS / 0 FAIL** and 14/14 tamper controls rejected; `tables/` contains the certificate tables and `canonical_recompute.json` the machine-readable recomputation. The computation is pure Python 3 standard library, deterministic, offline, and uses exact `Fraction` outward-rounded intervals with rigorous series remainders. Scope: finite-dimensional positive-transfer algebra, abstract diagonal spectra, fixed `beta=1` finite-slice and relaxed two-sided-class bounds, and lower-dimensional/finite constants; actual 4D SU(2) Wilson moving principal-box and continuum targets remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
