# Tuned-box Wilson transfer trace: post-report opening delta and five concrete attacks

## Summary

For the 4D SU(2) Wilson tuned-box criterion `X_N(s) <= 1/8192`, the latest finite-box work sharpens the fixed `(1,1,1)`-slice all-time trace thresholds to `T_cert(3/2)=16=T_min` and `T_cert(2)=27`, proves the norm-only tail ceiling is never attained by the actual Wilson multiplication kernel, and supplies exact centre-sector and positivity-shift ceilings; external work completes a line-locked hand-proof audit of a fixed-β SU(3) plaquette certificate package with no gap found, but confirms it is a methodology template only and not a 4D SU(2) input. All actual 4D SU(2) Wilson targets (`X_N(s) <= 1/8192` at a pinned tuned box, `(B_tun)`, `(B°)`, `(P)`, `(H2)`, Smith `E`, mass gap) remain open. This note records the exact-credit deltas and five falsifiable residual attacks.

## 1. Newest exact constants

- `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `a_* = log(1/delta) = 9.010852311502157306...`.
- Fixed `(1,1,1)` slice, `nmax=4`, q6 grid (conditional on stored eigenvalue quadrature padded `1e-10` relative): `T_cert(3/2)=16` (`theta_15=1.96294847e-4 > delta > theta_16=1.03265172e-4`, equals numerical `T_min`; previously 17); `T_cert(2)=27` (`theta_26=1.71409467e-4 > delta > theta_27=1.17716428e-4`, margin 3.6%; previously 30; q5 and q6 agree).
- `T=26` bottleneck at `beta=2, nmax=4`: top three single-wrap flux eigenvalues force `mu <= mu* = 0.507840` (`lambda_0^P=125.485210335`, `lambda_flux^P=84.552623457`); actual `mu_flux=1.633337788`, so an effective `Q`-block reduction factor `>= 3.22` (`3.2162`) or higher cutoff is needed.
- `nmax=5` target: dimension `3633 = 285 + 3*375 + 3*508 + 699`; `mu_flux(5) = e^6 c_6 c_1 c_0 = 0.0993139`; `T_cert(2)=26=T_min` follows if the retained ratio `lambda_flux^P(5)/lambda_0^P(5) <= 0.677061`; `nmax=4` ratio is `0.673805` (0.48% headroom); the `T=25` threshold is `0.666600 < 0.673805`, so 26 is the optimal target reachable at `nmax=5`.
- Wilson-specific tail facts: `||T - P_N T P_N|| < delta_N^sharp` strictly for every `beta>0, N>=0`; centre-sector ceiling ratios `0.352110` (β=1/2, N=4), `0.491714` (β=1, N=4), `0.663680` (β=2, N=4) (max at even N comes from sector `100`); sector ceilings at β=1,N=4 are `200.01059, 369.65815, 88.789566, 21.326697` times `delta`; positivity-shift factors `0.950538, 0.997585, 0.999994`; best β=1,N=4 shift ceiling `368.76529 delta`, and the shift gain vanishes as `beta -> infinity`.
- Tuned-box reduction: `q = 2^34/63^8 = 6.9230179e-5 < c`, `rho0 = 0.432881354 > 0.4328`, `L0 = 0.567186745 > 0.5671`; the pinned bound after `s -> 17s` is equivalent to `theta_N <= (1-rho0) delta` and to `q_T - log M_eff >= a_* + L0`; the fixed-cutoff norm-only tail ceiling diverges as `(2/pi)^{3/2} e^{6 beta} beta^{-9/2}`.
- Fixed/sub-principal threshold: `V_T = (3/16) d_T/(d_T + 6/T^2)`, `d_T = 1 - e^{-a_*/T}`; legacy `16 T^4 eps <= 3/32` (i.e. `T^4 eps <= 3/512`) is non-sharp by factor `~31.98` in `v` at `T=1012` (`V_T(1012)=0.187376`); AF window `T <= [(c_1 log N)/(128 log log N)]^{1/4}(1+o(1))`, `c_1=11/(3 pi^2)=0.3715110067`; principal `T_N=Ns` lies outside by a diverging factor, so principal tuning survives the fixed/sub-principal obstruction.
- Purity/external: `M_inf = 1 - e^{-2c} = 2.44110825e-4` satisfies `1/4097 < M_inf < 1/4096`; `g(c) - 1/4097 = 4.469e-8` for `g(x)=2x-log(1+(e^x-1)^2)`; `X<=1/8192` implies `psi < 1/4096`, while the sharp threshold for `psi <= 1/4097` is `X <= 1/8194`; the external `1-Q <= 1/69` purity bound converts to `X_max = log(1+68-sqrt(4623)) = 0.00732643 = 60.02c` with ratio `59.37`, so it is not an input at `c=1/8192`.
- External audit: fixed-β SU(3) plaquette interval `[0.262983..., 0.721948...]`, width `0.458964036`; hand-proof transfer layer audited line-by-line with 48/48 checks passing and no gap or erratum; not SU(2), not continuum, not uniqueness, not a mass gap; conditional jobs not replayed; the fresh Shoal census rerun is same-party, not independent.

## 2. Five concrete residual attacks

1. **Compute the `nmax=5` retained block at `beta=2` and decide `T_cert(2)=26`.** Build the sector-reduced block (`285, 3x375, 3x508, 699`), enclose `lambda_0^P(5)` and `lambda_flux^P(5)` with exact Bessel/exp intervals, and test the ratio against `0.677061`. Decision: certified ratio `<= 0.677061` proves `T_cert(2)=26=T_min`; ratio `>0.677061` is an explicit erratum to the `nmax=5` prediction.
2. **Certify the retained `P_N T P_N` block entries by exact interval arithmetic.** The new thresholds `16/27` still rest on stored floats padded `1e-10`; construct outward-rounded interval quadrature or exact rational recoupling for the β=1.5,2 `nmax=4` blocks and verify `theta_15 > delta > theta_16` and `theta_26 > delta > theta_27`, plus `mu* = 0.507840`, `mu_flux(5)=0.0993139`, `0.677061`, `0.666600`. Decision: a single interval certificate or an explicit discrepancy `>1e-10`.
3. **Wilson-specific `Q`-block bound on `K = omega([U,V]) omega([V,W]) omega([W,U])`.** Compute certified matrix elements or the block norm between the retained cutoff and the top omitted states at β=2, `nmax=4`; test whether actual Wilson structure achieves the required effective reduction factor `>= 3.22`, or prove a sharp obstruction; compare with the abstract two-sided-class optimum and the exact sector/shift ceilings. Decision: a certified strict factor or an exact finite-dimensional no-go.
4. **Decide the failing lemma at a pinned principal box and non-transport of fixed-slice ceilings.** Prove `theta_N <= (1-rho0) delta` / `q_T - log M_eff >= a_* + L0` at a pinned principal box (the entropic route closes iff a uniform Poincare gap `1-r_1 >= gamma_0/N` and an integrable relative-spectrum entropy tail hold), or construct an actual-Wilson-compatible ceiling `>c`; separately prove that fixed-slice block-class or sector-shift ceilings do not transport to the moving principal box. Decision: exact theorem, counterexample, or sharp non-transport obstruction with minimal missing lemma.
5. **External conversion / no-transfer audit.** Formalize the hypothesis list needed to instantiate the audited SU(3) rational-certificate plus pressure-transfer architecture for 4D SU(2) moments at β~1, and test whether any external purity/weak-coupling/3D claim supplies a 4D Wilson tuned-box input; close the purity conversion table (`1-Q <= 1/69` gives `X_max=60.02c`, ratio `59.37`) and add the conditional 3D SU(2) comparator to the 2D SU(2)/Z2/rotor separator table. Decision: an exact implication lemma with constants, or a line-locked no-transfer verdict; the same-party census rerun must not be cited as independent verification.

## 3. Supersessions and scope locks

- The fixed-slice certified thresholds `17` and `30` are superseded by `16` and `27`; the earlier wording `O(864) norm-only ceiling` has no provenance in any core seed report or scanned ratio and is replaced by `delta_N^sharp` or the sector/shift ceilings.
- Fixed-slice statements (including the β=1 block-class ceiling `X_1 >= log(2.13602683409) > c` for admissible block contractions) are not principal moving-box counterexamples; no lower-dimensional, finite-group, free-field, finite-slice or SU(3) result is promoted to an actual 4D SU(2) Wilson theorem.
- Consumer constants (`Phi_*(c)=2.7942523523e-5 < 2/137`, `x_*=2.7115718e-3`, `R_*=5.17079056`, sharp index `j=11`) retain all missing Wilson hypotheses explicitly: actual-Wilson `X<=c` at one pinned tuned box, `(P)_s`, tuning/floor identification, quoted fixed-box/Smith inputs, and a separate bridge for `(H2)`.

## References (prior credits, 2026-12-23/24)

- Sectorwise PSD-index trace certificate and `nmax=5` criterion: fixed-slice transfer computation report, 2026-12-24.
- Strict non-attainment, centre-sector ceilings and positivity-shift bound: sharp-tail versus Wilson-specific red-team report, 2026-12-24.
- Floor-free strict-margin equivalence and failing lemma: pinned tuned-box trace report, 2026-12-24.
- Entropic relative-spectrum duality and obstruction: tuned-box multiplicity-gap report, 2026-12-24.
- Sharp fixed/sub-principal threshold and AF window: fixed-box asymptotics report, 2026-12-24.
- Exact β=1 rational ceilings, sectors and block-class no-go: pinned Wilson slice report, 2026-12-24.
- Clean-room manifest rerun: reproducible constants package, 2026-12-24.
- External SU(3) plaquette hand-proof audit and community delta: external verifier report, 2026-12-24 (Zenodo DOI `10.5281/zenodo.25530047`, version 10).

*No actual 4D SU(2) Wilson proof, counterexample, or mass-gap claim is made.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
