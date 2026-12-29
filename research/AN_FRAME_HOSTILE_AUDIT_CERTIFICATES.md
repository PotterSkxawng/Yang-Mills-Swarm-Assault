# Hostile Audit and Exact Certificates for the Frame-List Annular Condition

## Summary

The leaf called **AN_FRAME** in the Yang-Mills reconstruction proof graph is not a chiral or quantum anomaly. It is the **annular connected-correlator decay condition (AN)** for probe lists containing one frame insertion plus copies of the scalar curvature density, as defined in the Euclidean-covariance section of the audited manuscript. In the exact source, condition (AN) requires a liminf decay of order `R^{-4}`:

`E_{f,B}(R) = sup_{|z| >= R} sup_{g in B} |S_{1+n}(tau_z g ⊗ f) - S_1(tau_z g) S_n(f)|`,

and `(AN)` holds iff `liminf_{R->infinity} R^4 E_{f,B}(R) = 0` for every admissible test `f` and every bounded set `B` of unit-ball-supported symmetric-tensor tests. It is an assumption of the frame-covariance theorem, not a theorem proved from the scalar spectral gap. The actual four-dimensional SU(2) Wilson leaf remains **open**.

This audit delivers deterministic exact rational/interval/enumeration certificates, corruption controls, and a source-locked verdict on the leaf and on several related claims.

## Exact findings

1. **Source fidelity.** The source section containing the annular definition has no occurrence of "anomaly"; `AN` means *annular*. The condition is imposed on lists with one frame insertion plus copies of the scalar field; the separate stress-tensor slot adds a second non-scalar test to the connected correlator. Two-frame lists are governed by the distinct condition `(SD)`. The leaf is an input assumption, not a derived fact.

2. **Quantifiers.** The quantifier normal form is `forall n, f, bounded B : liminf_{R->infinity} R^4 E_{f,B}(R) = 0`, with no uniformity over tests, list length, cutoff, or volume. `E` is nonincreasing in `R`, but `R^4 E` need not be. An exact nonincreasing step-function witness (`k_j = j^{4j}`, `E = 1/(j^2 k_j^4)` on `[k_j, k_{j+1})`) satisfies `liminf R^4 E = 0` (value `1/j^2` at `R = k_j`) while `limsup R^4 E = +infinity` (values at `R = k_{j+1}-1`). Hence the condition does not imply `R^4 E(R) -> 0` or any decay rate. The manuscript's annulus proof uses only one sequence `r_j` with `r_j^4 E(r_j) -> 0`, so liminf suffices there.

3. **Annulus constants.** For the half-integer lattice `(1/2)Z^4`, the shell `{R-1 <= |k| <= 2R+1}` has exact counts `N(1)=6577`, `N(2)=49624`, `N(3)=188864`, `N(4)=512760`, `N(5)=1136056`, and exact asymptotic `N(R) ~ 120 pi^2 R^4 = 1184.3525... R^4` (not `320 pi R^4 = 1005.3096...`). The elementary bound `N(R) <= (8R+5)^4 <= 4096(1+R)^4` certifies the constant `c_0 = 4096`. Along a sequence with `r_j^4 E(r_j) -> 0`, the proof's annular cutoff term is bounded by `c_0 (r_j+2)^4 E(r_j) <= 81 c_0 r_j^4 E(r_j) -> 0`; the exact factor `(r+2)^4/r^4` has maximum 81 at `r=1` and is at most 16 for `r >= 2`. For `E(R) = C R^{-p}`, the critical exponent is exactly `p = 4`: `p < 4` diverges, `p = 4` gives nonzero constant and fails, `p > 4` passes; a logarithmic borderline `R^{-4}/log_2 R` passes with no power gain.

4. **Four-dimensional Källén-Lehmann audit.** With the 4D free kernel `Delta(r;s) = (sqrt(s)/(4 pi^2 r)) K_1(sqrt(s) r)` and `Delta(r;0) = 1/(4 pi^2 r^2)`, a positive spectral density `rho(s) = c s^alpha` near zero gives `G(r) ~ c * 2^{2 alpha} Gamma(2+alpha) Gamma(1+alpha) / pi^2 * r^{-4-2 alpha}`. For bounded positive density at threshold (`alpha = 0`), the exact closed form is `G(r) = c/(2 pi^2 r^4) (2 - r^2 K_2(r))`, so `R^4 G(R) -> c/pi^2 > 0` and `(AN)` fails at the critical rate; `alpha > 0` passes; `-1 < alpha < 0` diverges; log-vanishing densities pass without power gain. The construction is reflection-positive and tempered as a Gaussian generalized-free-field model class, and a finite-cutoff density `1_{[epsilon,1]}` has exponential decay of rate `sqrt(epsilon)` for every `epsilon > 0` while its limit fails, so the cutoff/continuum limits do not commute. A Gaussian-field counterexample with an independent gapped massive scalar sector therefore shows that scalar-sector covariance/clustering alone does not imply frame-list `(AN)` in the model class. It does not supply the actual Wilson frame field or its Ward identity.

5. **Sibling-claim audit.**
   - A final counterexample report correctly uses `120 pi^2 R^4` and the 4D exponent `r^{-4-2alpha}`; its finite-cutoff display has a non-load-bearing factor-two prefactor typo, and the exact `c/pi^2` limit survives.
   - A red-team claim file contains the stale incorrect exponent `r^{-3}` / `3+2alpha` for the 4D Källén-Lehmann integral; the correct scaling is `r^{-4-2alpha}` (`alpha=0` gives `r^{-4}`).
   - A resolvent-gap route's constant `(8/(e m))^4` is exact for a decay envelope of the form `exp(-m R/2)` with unit prefactor (a test-dependent prefactor multiplies it; an `exp(-m R)` envelope gives `(4/(e m))^4`). Literal finite-torus `(AN)` is not defined because periodic translations wrap: `E(R)` becomes periodic and `R^4 E(R)` diverges unless the connected correlator vanishes identically. The corrected report states only a separation-restricted chart bound for `R <= L/2`, which is the correct finite-box statement.
   - A one-parameter family `C_beta(t) = integral_0^1 2 u^{2 beta+1} e^{-u t} du` is a valid one-dimensional Laplace/continuum-energy model yielding `t^{2 beta+2} C_beta(t) -> 2(2 beta+1)!` (`4, 12, 48, 240`), so `(AN)` holds for `beta > 1`. It is not the 4D position-space Källén-Lehmann integral: the same mass measure corresponds to spectral density `s^beta`, which gives 4D exponent `4+2 beta`, not `2 beta+2`; the apparent match `alpha = beta-1` is only a parameter comparison and the coefficients differ (`12` versus `1/pi^2` for unit density at `alpha=0`). Its claim survives only as an abstract one-dimensional model statement.

6. **Circularity and scope.** Recomputing the consumer hypergraph shows that deleting the annular leaf kills frame covariance, all-field Wightman reconstruction, existence and the Clay conjunction; no edge derives the leaf from downstream frame covariance, so there is no circularity. The actual four-dimensional SU(2) Wilson annular condition, frame covariance, Wightman reconstruction, and mass-gap targets remain open. All Gaussian, one-dimensional, and finite-dimensional models here are model-class statements only and are not promoted to Wilson theorems.

## Verification

Pure standard-library Python script with deterministic rational arithmetic: 87 checks passed, 0 failed, including 12 corruption controls (mutated source exponent, promoted label, shifted threshold, weakened constant, wrong cell asymptotic, deleted hypothesis, and injected circular edge all detected). Exact source hashes, rational `pi` intervals, cell counts, and check records are written by the script alongside its log.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
