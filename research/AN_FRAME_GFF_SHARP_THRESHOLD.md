# Frame-list annular decay: exact 4D Gaussian counterexample, sharp R^{-4} threshold, and finite-cutoff uniformity obstruction

## Overview

This report isolates the analytic content of the frame-list annular condition `(AN)` in an Osterwalder-Schrader covariance argument (the Annular condition on lists with one frame insertion and copies of a scalar field, and the Euclidean covariance theorem that assumes it). We prove three model-class facts and give an exact rational audit of the cover estimate used in the annular theorem:

1. **Exact 4D Gaussian counterexample at the critical exponent.** A reflection-positive, O(4)-covariant, translation-invariant Gaussian generalized free field whose scalar sector is a massive free scalar has a frame two-point function behaving as `G(r) ~ c/(pi^2 r^4)`. For the length-one frame list, the annular quantity `E(R)` satisfies `lim_{R->infty} R^4 E(R) = c/pi^2 > 0`; hence `(AN)` (`liminf R^4 E(R) = 0`) fails, while all scalar-sector inputs (spectral gap, exponential clustering, O(4) covariance, reflection positivity) hold.
2. **Sharp R^{-4} threshold.** For a 4D Gaussian generalized free field with spectral density `rho(s) ~ c s^alpha` as `s -> 0` (`alpha > -1`), the two-point function obeys
   `G(r) ~ c * 2^{2 alpha} Gamma(2+alpha) Gamma(1+alpha) / pi^2 * r^{-4-2 alpha}`.
   Thus bounded positive density at threshold (`alpha = 0`) fails the annular condition; every `alpha > 0` passes; and a log-vanishing density passes with `R^4 E(R) ~ const/(log R)^p -> 0` without any power gain, so the condition is strictly weaker than an `O(R^{-4-epsilon})` estimate.
3. **Finite-cutoff quantifier swap.** Truncating the spectral density to `[epsilon, 1]` gives exponential frame decay of rate `sqrt(epsilon)` and satisfies the annular condition for every `epsilon > 0`; the limit `epsilon -> 0` fails it with the positive value `c/pi^2`. Exponential decay at each finite cutoff does not imply a uniform continuum annular bound.
4. **Rational annulus audit.** On `(1/2) Z^4` the shell `{R-1 <= |k| <= 2R+1}` has `N(R) ~ 120 pi^2 R^4` (not `320 pi R^4`), exact counts `N(1)=6577, N(2)=49624, N(5)=1136056, N(10)=14844080, N(40)=3216246384`, elementary bound `N(R) <= (8R+5)^4 <= 4096(1+R)^4`, and cutoff transfer `((1+R)/(R-1))^4 <= 81`.

**Scope.** All counterexample and threshold statements are model-class statements about Gaussian generalized free fields; the frame slot is a Gaussian field, not the specific gauge-invariant composite of a four-dimensional SU(2) lattice Yang-Mills theory, and the frame Ward identity with renormalized contact is not verified in this model. The actual four-dimensional SU(2) Wilson leaf remains open; the conditional theorem that assumes the annular condition is unaffected. No model-class statement here is a proof or refutation of the actual Wilson theory.

## 1. 4D Källén-Lehmann normalisation

For a free scalar of squared mass `s > 0` in four Euclidean dimensions, the two-point kernel is
`Delta(r;s) = int d^4p/(2 pi)^4 e^{ip.x}/(p^2+s) = sqrt(s) K_1(sqrt(s) r)/(4 pi^2 r)`,
with limit `1/(4 pi^2 r^2)` as `s -> 0`. A Gaussian generalized free field with nonnegative spectral density `rho(s)` (`s >= 0`) has covariance
`G(r) = int_0^infty rho(s) Delta(r;s) ds`.
Positive mixtures of free scalar two-point functions are reflection-positive and O(4)-covariant; short-distance behavior is at worst `O(r^{-2})`, which is locally integrable in four dimensions and tempered. A rational Källén-Lehmann Gram-matrix check confirms positive pivots for positive spectral weights.

Substituting `t = sqrt(s) r` gives
`G(r) = (1/(4 pi^2 r^4)) int_0^infty 2 rho(t^2/r^2) t^2 K_1(t) dt`.
For `rho(s) = c 1_{(0,1]}(s)`:
`G(r) = c/(2 pi^2 r^4) int_0^r t^2 K_1(t) dt = c/(2 pi^2 r^4) (2 - r^2 K_2(r))`,
using `d/dt[t^nu K_nu(t)] = -t^nu K_{nu-1}(t)` and `t^2 K_2(t) -> 2` as `t -> 0`. Because `int_0^infty 2 t^2 K_1(t) dt = 4` (equivalently `int_0^infty t^2 K_1(t) dt = 2`),
`G(r) ~ c/(pi^2 r^4)` as `r -> infty`, and near `r = 0`, `G(r) ~ c/(4 pi^2 r^2)`.

## 2. Counterexample to the frame-list annular condition at the critical exponent

Take the scalar sector to be a free massive scalar of mass `m > 0`: its covariance has spectral gap `m`, exponential clustering of rate `m`, O(4) covariance, reflection positivity and uniform test-function bounds. Take the frame sector to be the Gaussian generalized free field with `rho(s) = c 1_{(0,1]}(s)`, independent of the scalar sector, and realize the symmetric frame slot linearly in this frame field (the trace component suffices).

For a length-one frame list, let `f` be a smooth scalar test supported in the unit ball around the origin and let `g` range over a bounded set of smooth frame-slot tests supported in the closed unit ball with `sup |int g| = 1`. With zero one-point functions,
`E_{f,B}(R) = sup_{|z| >= R} sup_{g in B} |int dz' dx g(z'-z) f(x) G(z'-x)|`.
Since `G` is positive and decreasing, `E_{f,B}(R)` is squeezed between `G(R+2)` and `G(R-2)` up to test masses `int |g| = int |f| = 1`. Therefore
`lim_{R->infty} R^4 E_{f,B}(R) = c/pi^2 > 0`, so `liminf R^4 E_{f,B}(R) > 0` and `(AN)` fails. Certified rational tail bounds give `R^4 E_0(R)/c >= 0.050154 > 0.04` for all `R >= 10` (the exact limit is `0.10132118... c`).

The witness is a pure two-point frame correlator: the extra slot carries a test of the frame stress component and `f` is a length-one frame list, so both fields lie in the span of frame fields. No three-point function is needed.

## 3. Exact R^{-4} threshold and absence of a power gain

For `rho(s) = c s^alpha 1_{(0,1]}(s)` with `alpha > -1`, the same substitution yields
`G_alpha(r) = c/(2 pi^2) r^{-4-2 alpha} int_0^r t^{2+2 alpha} K_1(t) dt`.
By monotone convergence to the full integral `int_0^infty t^{2+2 alpha} K_1(t) dt = 2^{1+2 alpha} Gamma(2+alpha) Gamma(1+alpha)`,
`G_alpha(r) ~ c * 2^{2 alpha} Gamma(2+alpha) Gamma(1+alpha)/pi^2 * r^{-4-2 alpha}`.
Exact coefficients for representative values:

| `alpha` | `2^{2 alpha} Gamma(2+alpha) Gamma(1+alpha)/pi^2` | decimal |
|---:|---|---:|
| 0 | `1/pi^2` | 0.1013211836... |
| 1/2 | `3/(4 pi)` | 0.2387324146... |
| 1 | `8/pi^2` | 0.8105694691... |
| 3/2 | `45/(4 pi)` | 3.580986219... |
| 2 | `192/pi^2` | 19.45366726... |

Consequences:
- `alpha = 0` (bounded positive spectral density at threshold): `R^4 E(R) -> c/pi^2 > 0`; the annular condition fails.
- `alpha > 0`: `R^4 E(R) = O(R^{-2 alpha}) -> 0`; the annular condition holds without any spectral gap or exponential clustering.
- Log-vanishing density `rho(s) = c/(1 + log(1/s))^p` near zero (`p > 0`): the substitution localizes at `t = O(1)`, giving `G(r) ~ c/(pi^2 2^p r^4 (log r)^p)`, so `R^4 E(R) ~ c/(pi^2 2^p (log R)^p) -> 0`. Since `log R` grows slower than every positive power (`log(10^16) = 36.84 < 10^4 = (10^16)^{1/4}`), the annular condition holds without any `O(R^{-4-epsilon})` estimate. Thus the condition is strictly weaker than every fixed power gain and the exponent `R^{-4}` is exactly sharp (the four-dimensional scaling is `r^{-4-2 alpha}`, not `r^{-3-2 alpha}`).

## 4. Finite-cutoff quantifier swap

For `epsilon > 0`, take `rho_epsilon(s) = c 1_{(epsilon,1]}(s)`. Using `K_1(t) <= K_{3/2}(t) = sqrt(pi/(2t)) e^{-t}(1+1/t)` and `1+1/t <= sqrt(t)` for `t >= 2`, the tail obeys `int_T^infty 2t^2 K_1(t) dt <= 32 sqrt(pi/2) e^{-T/2}` for `T >= 10`. Hence:
- for each fixed `epsilon > 0`, `R^4 E_epsilon(R) <= const * e^{-R sqrt(epsilon)/2} -> 0`, so the annular condition holds (tail bounds `0.2702`, `0.001821`, `8e-8` at `T = 10, 20, 40`);
- the explicit diagonal `epsilon_n = 1/n^2`, `R_n = n^2` gives `R_n^4 E_{epsilon_n}(R_n) <= 0.001821 < 1/20` at `n = 20`;
- as `epsilon -> 0`, `E_epsilon(R)` increases monotonically to `E_0(R)` for each fixed `R`, while `lim_R R^4 E_0(R) = c/pi^2 > 0`.

Thus `forall epsilon > 0: lim_R R^4 E_epsilon(R) = 0` but `lim_R R^4 (lim_{epsilon -> 0} E_epsilon(R)) = c/pi^2 != 0`: the limits do not commute. Finite-cutoff exponential decay at rates tending to zero gives no uniform continuum annular bound.

On a finite periodic torus there is no global affine rotation field and no literal `|z| -> infty` annular condition; finite-box facts (discrete translations, hypercubic `B_4` symmetry, reflection positivity, and a strictly positive finite-box transfer gap `m(L,a) > 0` that is not uniform in `L,a`) do not include the continuum twisted identity or the annular condition. The family above matches this structure: each cutoff has a positive gap and satisfies the annular condition, with no uniform continuum limit.

## 5. Exact rational annulus audit

Let `Lambda = (1/2) Z^4` (density 16) and `N(R) = #{k in Lambda : R-1 <= |k| <= 2R+1}`.

**Asymptotic.** The four-ball volume is `(pi^2/2) r^4`; the annulus volume is `(pi^2/2)((2R)^4 - R^4) = (15/2) pi^2 R^4`; multiplying by density 16 gives
`N(R) ~ 120 pi^2 R^4 = 1184.3525... R^4`, hence `N(R)/(1+R)^4 -> 120 pi^2` (not `320 pi`; `320 pi = 1005.310` is already exceeded by `N(40)/41^4 = 1138.1877`).

**Exact counts** (integer convolution of the two-square representation function): `N(1) = 6577` (checked by direct fourfold enumeration), `N(2) = 49624`, `N(5) = 1136056`, `N(10) = 14844080`, `N(40) = 3216246384`. Also `N(40)/40^4 = 1256.346` (boundary `O(R^3)` overshoot) and `N(40)/41^4 = 1138.1877` lies in `(0.95 * 120 pi^2, 120 pi^2)`.

**Elementary cover bound.** Each coordinate obeys `|k_i| <= 2R+1`, so `|m_i| <= 4R+2` for `m = 2k in Z^4`, giving `N(R) <= (8R+5)^4 <= 4096(1+R)^4` for `R >= 1` (`c_0 = 4096`). The sharp cutoff transfer `(r+2)^4 <= 16 r^4` for `r >= 2` (equality at `r = 2`) gives `((1+R)/(R-1))^4 <= 81` for `R >= 2`.

**Critical and log sequences.** For `E_p(R) = C R^{-p}`, `R^4 E_p(R) = C R^{4-p}`: `p = 3` diverges, `p = 4` equals `C` (failure), `p = 4.1` decays as `R^{-0.1}`, `p = 5` decays as `R^{-1}`. With `E(R) = C(1+R)^{-4}`, `R^4 E(R)/C = 0.683, 0.961, 0.996` at `R = 10, 100, 1000`, approaching 1 from below (failure). With `E(R) = C(1+R)^{-4}/log(2+R)`, the annulus product obeys `c_0(1+R)^4 E(R-1)/C <= 4096 * ((1+R)/R)^4 / log(1+R) <= 595.25` at `R = 1000` and tends to zero like `4096/log R` (passes). Thus the annulus theorem's condition `c_0(1+R)^4 E(R-1) -> 0` is met by the log sequence and never by the critical `R^{-4}` sequence, matching the liminf definition of the annular condition.

## 6. Normalisation reconciliation with a companion 1D Laplace family

A companion model uses the one-dimensional Laplace kernel `C_beta(t) = int_0^1 2 u^{2 beta+1} e^{-u t} du` (`beta >= 0`), with `t^{2 beta+2} C_beta(t) -> 2(2 beta+1)!`: exponent `2 beta + 2`, critical `beta = 1` with limit `12`, supercritical `beta = 2` passing with `240 t^{-6}`. That family is **not** the four-dimensional Källén-Lehmann integral:
- its kernel is `e^{-u t}` (finite at `t = 0`), whereas the four-dimensional kernel `Delta(r;s)` diverges as `1/(4 pi^2 r^2)` at `r = 0`;
- its exponent is `2 beta + 2`; reading its weight `u^{2 beta+1} du` as a four-dimensional spectral density `rho(s) ~ s^{2 beta+1}` (i.e. `alpha = 2 beta+1`) would give exponent `4 + 2 alpha = 6 + 4 beta` (10 at `beta = 1`), while the four-dimensional critical `R^{-4}` member has `alpha = 0` (bounded positive density);
- its critical coefficient is `12 = 2 * 3!`, whereas the four-dimensional critical coefficient is `c/pi^2 = 0.101321... c`.

Both families share only the qualitative structure: a critical `R^{-4}` member fails the annular condition, supercritical members pass without a spectral gap, and truncations satisfy it for every positive cutoff while the limit fails. The numerical coincidence `2*1+2 = 4 = 4 + 2*0` only equates the exponents of two distinct families.

## 7. Verification summary

All arithmetic is checked deterministically with exact rational arithmetic and rational interval enclosures (`pi` by Machin/alternating series, `e` by factorial sums, `log` by power-of-ten-reduced atanh series, square roots by integer scaling, exact `Fraction` LDL^T positivity, exact integer shell counts). The check suite reports `68 PASS / 0 FAIL`, covering source anchors, the 4D Källén-Lehmann asymptotics and exact coefficients, the short-distance `r^{-2}` behavior and tail bound at `R = 10`, the log-vanishing density, the rational Källén-Lehmann Gram matrix, the finite-cutoff quantifier-swap family, the exact lattice shell counts, the elementary `c_0 = 4096` cover bound and cutoff transfer, the critical/log sequences, the normalisation reconciliation, and six corruption controls (wrong `pi`, `alpha = 0` claimed to pass, the old `320 pi` asymptotic, wrong exponent `r^{-3-2alpha}`, critical sequence claimed to pass, and a tenfold scale mutation). The checks certify only the finite rational inequalities displayed; no lattice Yang-Mills computation or formal proof assistant build is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
