# Exact-rational adversarial audit of local reflection-positive/PSTS tuned-box separators

## Summary

This report audits the exact constants and claims behind two local reflection-positive transfer-family separators for the tuned-box criterion `(B_tun)` (the existence of a tuned box `3 <= T0 <= N t0` with `X_{N,T0} <= c = 1/8192`). All decisive checks use exact rational arithmetic and rational Taylor/geometric-tail intervals, with deterministic corruption controls.

Main outcomes:
1. The `beta = 1` Bessel/class constants of the two-sided-range tuned-box bound are independently re-derived and agree with the reported values; the exact two-sided class extremum and its equality witness `K_* = m I + (M - m) P_0` survive finite-operator tests.
2. The phase-boundary theorem for the spatially ultralocal product-Markov transfer family is false as first stated (`gamma_N -> infinity` does not imply `(B_tun)`); the exact repaired criterion is `(B_tun)` holds if and only if `liminf_N gamma_N / log N > 0`, where `gamma_N = N(1 - r_N)` is the physical edge-gap parameter. A displayed witness also dropped a factor `/N` in `r_N^{T0} <= exp(-gamma_N T0/N)`, and a fixed `liminf` boundary needs strict inequalities.
3. Two additional minor proof gaps are recorded and repaired: a `delta`-versus-`c` step in a uniform-normalized-gap positive control (repaired because `T0 = O(log N)` eventually implies `T0 <= N/4` and `delta/8 < c`), and a `delta/N < c` step in the original false witness.
4. A four-field line-factor PSTS separator (four independent `q`-state fields, one coupled along each coordinate axis) is verified: its exact partition function is permutation-symmetric on the PSTS domain `n_mu >= 3`, the explicit positive Hilbert-Schmidt operator `T_s = c(s) T(r)^{otimes V}` reproduces all trace powers, the natural time transfer operator is symmetric positive semidefinite and entrywise strictly positive, `c(s)` cancels in the normalized trace defect, and `X_{N,T} = (2T)^3 log(1 + (q-1) r_N^T)` equals the ultralocal formula. Two qualifications are recorded: a minor quantifier wording in the bounded-along-a-subsequence statement, and the scope caveat that the three spatial fields are time-static spectators, so the time-evolution sector remains spatially ultralocal.
5. An anisotropic local Gaussian transfer family with nearest-neighbour spatial coupling in all three directions is verified: exact Fock-space trace, uniform physical gap `N omega_0 in [1/2, 1]`, failure of `(B_tun)` for every `t0 > 0`, and an independent exact modular determinant witness (`det(3,3,3,4) = 404466317 != 803832171 = det(4,3,3,3) mod 1e9+7`) showing it is not a PSTS.

All results concern abstract/local lattice transfer model classes, not a gauge theory and not actual 4D SU(2) Wilson theory. No actual-Wilson tuned-box, existence, mass-gap or Clay statement is proved or refuted.

## Verified constants

- `c = 1/8192`, `delta = e^c - 1` with `c < delta < 2c`, `a_* = log(1/delta) in (9.010852311502157, 9.010852311502158)`.
- `r_1 = I_2(1)/I_1(1) ~ 0.2401937238701`, `r_2 ~ 0.0392251045196`, `r_3 ~ 0.0048430967522`.
- `S_1 ~ 4.4239253179`, `S_2 ~ 1.5588706503`, `S_3 ~ 1.1262319002`; `A_1 ~ 2.1213446708e-1`, `A_2 ~ 1.7131150406e-5`, `A_3 ~ 6.5262080586e-9`; `A_2/delta ~ 0.14032982`, `A_3/delta ~ 5.34594e-5`.
- `Q_1 = 3r_1 + 6r_1^2 + 5r_1^3 ~ 1.1360268341`, `e^{-6}Q_1 ~ 2.8159289878e-3` (ratio to `delta` `23.0667`), `e^{-12}Q_2 ~ 1.192039e-6`.

## Errata recorded and repaired

- **Major (product-Markov phase boundary):** `gamma_N -> infinity` is insufficient. Exact counterexamples include `N = 10^6`, `gamma_N = 14`, `T0 = 5` where the displayed bound `N^3 e^{-70} ~ 3.14e-12 < c` contradicts the exact `X > c` (`X ~ 693.1`), and any slowly diverging `gamma_N = o(log N)` (for example `ceil(sqrt(log N))`), which fails `(B_tun)` for every `t0 > 0`. The repaired theorem is `(B_tun) <=> liminf gamma_N / log N > 0`, with witness `T0 = floor(N t0)` and any fixed `t0 > 6/a` when `gamma_N >= a log N` eventually.
- **Minor (PSTS domain):** the original exchange-failure witness used torus lengths below the axiom domain `n_mu >= 3`; admissible replacement: `Z((3,3,3),4) = (17/16)^27 != (9/8)^36 = Z((4,3,3),3)`.
- **Minor (integer boundary):** an intermediate `8N^3/17 >= 216/17` bound fails at `N = 2` but the conclusion `X > c` holds directly; corrected proof uses integer `T > N => T >= N+1 >= 3`.
- **Minor (fixed-`liminf` boundary):** strict `liminf alpha_N N^4 > L/(8 t0^4)` passes and smaller `liminf` fails; at exact equality the subleading approach decides (`A_c - 1/N` fails at `t0 = 1`, `A_c + 1/N` passes). The existential criterion `(B_tun) <=> liminf alpha_N N^4 > 0` and the rational witnesses `A = 113/100` (pass) and `A = 112/100` (fail at `t0 = 1`, pass at `t0 = 2`) stand.
- **Minor proof gaps:** `X <= delta` does not by itself imply `X <= c` because `delta > c`; repaired in the positive-control proof via `T0 <= N/4 => X <= delta/8 < c`. Likewise `delta/N < c` holds for all `N >= 2` because `delta < 2c`.
- **Minor wording and scope qualifications for the four-field separator:** "bounded along a subsequence ... for all `N >= N0`" should read "along the subsequence" (the failure of `(B_tun)` is unaffected); its spatial fields are time-static spectators with rank-one transfer factors, so any strengthened requirement of irreducible dynamical spatial mixing remains open.

## Reproducibility and controls

All certificates are exact `Fraction` comparisons or outward rational intervals; floating-point or decimal values appear only as diagnostics. Ten injected corruptions (wrong constants, flipped inequalities, corrupted series sum, replaced equality witness, domain-violating witness, invalid parameter, out-of-bracket parameter, false-witness contradiction, backward boundary sequence) are all rejected; an inadmissible operator violating the two-sided class bound is also rejected. Source-fidelity anchors are checked against the cited reports and the PSTS axiom text.

## Scope

The audited claims concern finite-dimensional transfer-operator algebra, explicit local 4D lattice spin transfer families and an anisotropic scalar Gaussian family. The local spin separators are not gauge theories; the two-sided class is not the actual Wilson multiplication operator; the Gaussian family is anisotropic and not a PSTS. Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, Smith `E`, `(H2)`, `(H1)`, `BP_loc`, mass gap and Clay remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
