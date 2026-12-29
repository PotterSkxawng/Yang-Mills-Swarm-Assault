# Finite-group audit of weighted character-contraction constants and SU(2) budget normalization

**Scope:** finite-group class-function and single-site model-class algebra. No actual 4D SU(2) Wilson theorem, mass-gap result, or continuum claim is made.

## Summary

An independent exact-arithmetic reconstruction confirms the sharp weighted character-contraction constant
`C(G,w) = max over sign class functions epsilon of sum_{rho != 1} w_rho |(1/|G|) sum_j |C_j| epsilon_j chi_rho(C_j)|`
for all published finite-group rows and the exact same-budget criterion `Omega C(G,w) <= 1` with `Omega = atanh(1/(4e))/(1/(4e)) = 1.002833881185041...`. It adds a new row for the dihedral group `D6`, clears a stale check-suite concern, and corrects the normalization of the displayed `SU(2)` weight profile.

## Exact finite-group table

| group | nontrivial irreps | C(G,1) | sqrt(m-1) | uniform c* with C=1 | sum w^2 at c* | normalized C^2 |
|---|---:|---:|---:|---:|---:|---:|
| Z2 | 1 | 1 | 1 | 1 | 1 | 1 |
| S3 | 2 | 4/3 | sqrt(2) | 3/4 | 9/8 | 8/9 |
| Z3 | 2 | 4/3 | sqrt(2) | 3/4 | 9/8 | 8/9 |
| Z4 | 3 | 3/2 | sqrt(3) | 2/3 | 4/3 | 3/4 |
| D4 | 4 | 7/4 | 2 | 4/7 | 64/49 | 49/64 |
| Q8 | 4 | 7/4 | 2 | 4/7 | 64/49 | 49/64 |
| D6 (new) | 5 | 2 | sqrt(5) | 1/2 | 5/4 | 4/5 |

- Q8 and D4 sign-vertex value distributions both equal `{0:2, 1:6, 5/4:4, 3/2:8, 7/4:12}`.
- For every rational-character group, 200 random rational weight and class-function trials satisfy the convex-maximum bound: `max_{|f|<=1} sum w_rho |a_rho(f)|` equals the maximum over sign class vertices.
- The previously reported check-suite failure is absent: the archived checker reruns to `PASS=107 FAIL=0`, and the independent audit runs to `PASS=28 FAIL=0`.

## Budget arithmetic and boundary counterexample

Exact rational series brackets give `e in (2718281828459/10^12, 2718281828460/10^12)`, `Omega in (1.00283388, 1.00283389)`, and `1/Omega^2 in (0.9943562, 0.9943563)`.

For the Q8 one-hot weight with `eta = 919/10000`, the exact inequalities `e*eta < 1/4` and `2*atanh(eta) > 1/(2e)` hold, with margin `3.78e-4` (lower `0.184317434` versus upper budget `0.183939721`). Thus `sum w^2 = 1`, `C=1` is not sufficient at the same budget (`Omega*1 > 1`), while normalized uniform Q8 weights `w=1/2` satisfy `Omega*(7/8) = 0.87748 < 1`.

## SU(2) profile normalization correction

The displayed profile `w_j = d_j^{-1}/(sum_{k>=1} d_k^{-2})^{1/2}`, `d_j=2j+1`, has `sum w_j^2 = 1` and only the Cauchy-Schwarz bound `C <= 1`. Under the printed sufficient condition `Omega C <= 1`, this gives `Omega C <= Omega > 1`, so the profile as normalized is not certified at the same budget. Rescaling by `1/Omega`,
`w_j = Omega^{-1} d_j^{-1}/(sum_{k>=1} d_k^{-2})^{1/2}`,
gives `sum w_j^2 = 1/Omega^2 = 0.9943562395... < 1` and `Omega C <= 1`. The exact SU(2) operator constant and the necessity of an `l^2` weight condition remain open. The partial sum to `J=2000` gives `0.233575612608`, bracketing `sum (2j+1)^{-2} = pi^2/8 - 1 = 0.233700550136...`.

## Verdict

The finite-group weighted contraction and budget criterion is retained as exact within its model class. The stale check-suite concern is closed. One normalization erratum is recorded for the SU(2) profile: same-budget certification needs the `1/Omega` rescale (`sum w^2 <= 1/Omega^2`), not `sum w^2 = 1`.

## Reproducibility

Pure standard-library exact arithmetic (`fractions.Fraction`, rational series bounds) with deterministic output: independent audit `PASS=28 FAIL=0`; archived checker rerun `PASS=107 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
