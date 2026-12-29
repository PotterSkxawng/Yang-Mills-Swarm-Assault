# Sharp-Time Fields and Spatial Coincidences Do Not Follow from the Osterwalder-Schrader Axioms: An Exact Threshold for Generalized Free Fields

## Summary

In the Osterwalder-Schrader reconstruction of a relativistic quantum field theory, the fields are operator-valued tempered distributions in all four spacetime variables. A common but nontrivial extra step is the construction of *sharp-time* operator fields at a fixed time `t=0`, and of equal-time correlations across spatial coincidence points. This note isolates that step in a clean, exactly solvable family: the four-dimensional generalized free field with Källén-Lehmann spectral density

`rho_alpha(s) = (s - m^2)^(-alpha) theta(s - m^2)`, `m > 0`, `0 < alpha < 1`.

For every `0 < alpha < 1` this is a genuine four-dimensional Wightman field: tempered, Poincaré covariant, local, positive, with spectrum in `{0} union [m, infinity)`, a unique vacuum, Euclidean `O(4)` covariance, reflection positivity, and exponential clustering. Nevertheless, its sharp-time smeared field at `t=0` exists as an operator on Fock space for all Schwartz spatial test functions **if and only if `1/2 < alpha < 1`**. At `alpha = 1/2` the sharp-time norm diverges logarithmically; for `alpha < 1/2` it diverges as a power; for `alpha >= 1` the spectral density is not integrable at the threshold and the family leaves its domain. The boundary `alpha = 1/2` is the exact borderline: the equal-time two-point singularity is `|x|^{-(4 - 2 alpha)}` in three spatial dimensions, which is locally integrable exactly when `alpha > 1/2`, with the borderline case giving the exact logarithmic annulus integral `4 pi ln(1/epsilon)`.

Consequently, the standard axioms - Osterwalder-Schrader/Wightman axioms, Euclidean covariance `E1`, reflection positivity `E2`, symmetry `E3`, exponential clustering `E4`, mass gap `m > 0`, and unique vacuum - **do not imply the existence of individual sharp-time operator fields or of a restriction across spatial coincidences**. A proof of those properties from the reconstructed Wightman theory must use an additional spectral or contact-regularity hypothesis. All model statements here concern generalized free fields; they are not theorems about four-dimensional SU(2) Wilson lattice gauge theory, whose sharp-time reconstruction remains open.

## 1. The question

Let a four-dimensional Euclidean field theory satisfy the Osterwalder-Schrader axioms and let its Wightman reconstruction produce operator-valued tempered distributions `O(x)` on a common dense domain containing the vacuum. The reconstruction theorem identifies equal-time Wightman functions only at configurations with pairwise distinct spatial points, obtained as a limit of smoothing the time variables. It does not by itself produce:

1. an operator-valued distribution `O(t, .)` at a fixed sharp time `t`, smeared in the three spatial variables only; or
2. an extension of the equal-time `n`-point functions across spatial coincidence diagonals `x_i = x_j`.

These are the two properties usually bundled as the sharp-time/spatial-coincidence input in reconstruction chains. They are not automatic: one needs control of the short-distance behavior in the spatial variables.

## 2. The generalized free field family

For `m > 0` and `0 < alpha < 1`, set `rho_alpha(s) = (s - m^2)^(-alpha)` for `s > m^2` and zero otherwise, and define the momentum-space two-point weight `rho_alpha(p^2) theta(p_0)`. The associated generalized free field has Wightman two-point function

`W_alpha(x) = integral_0^infinity rho_alpha(s) Delta_+^{(4)}(x; s) ds`,

with `n`-point functions given by Wick's formula in the Fock space built from the corresponding Källén-Lehmann measure. The density is locally integrable at threshold because `alpha < 1`, and polynomially bounded at infinity because `alpha > 0`.

The standard generalized free field construction gives:

- temperedness and polynomial bounds on all Wightman functions;
- Poincaré covariance and the forward-cone spectrum condition with support in `[m^2, infinity)`, hence mass gap `m`;
- locality at spacelike separation;
- positivity from `rho_alpha >= 0`;
- Euclidean `O(4)` covariance, since the Schwinger two-point function is a function of `|x|` only, with scaling `S_alpha(lambda x) = lambda^{-(4 - 2 alpha)} S_alpha(x)`;
- symmetry and reflection positivity from the positive Källén-Lehmann measure;
- exponential clustering at every rate smaller than `m`;
- a unique vacuum, because the spectrum is `{0} union [m, infinity)` with `m > 0`.

The equal-time two-point function therefore has the short-distance form

`W_alpha(0, x) ~ C_alpha |x|^{-(4 - 2 alpha)}` as `|x| -> 0`, with `gamma = 4 - 2 alpha`.

## 3. Sharp-time norm and the exact threshold

A sharp-time field smeared only in space would create from the vacuum the one-particle vector with norm

`||phi(0,g) Omega||^2 = integral_{R^3} |g_hat(p)|^2 omega_alpha(p) d^3p / (2 pi)^3`,

where `A = p^2 + m^2` and

`omega_alpha(p) = (1/2) integral_0^infinity u^(-alpha) (A + u)^(-1/2) du`.

Near `u = 0` the integrand behaves like `A^(-1/2) u^(-alpha)`, which is integrable exactly when `alpha < 1`. Near `u = infinity` it behaves like `u^(-alpha - 1/2)`, which is integrable exactly when `alpha > 1/2`. Therefore `0 < omega_alpha(p) < infinity` for all momenta `p` **if and only if `1/2 < alpha < 1`**.

For `1/2 < alpha < 1`, substituting `u = A s` gives the exact value

`omega_alpha(p) = (1/(2 sqrt(pi))) Gamma(1 - alpha) Gamma(alpha - 1/2) (p^2 + m^2)^(1/2 - alpha)`.

Two elementary rational bounds hold for all `A > 0`:

`(1/2) (A + 1)^(-1/2) / (1 - alpha) <= omega_alpha(p) <= (1/2) [ A^(-1/2)/(1 - alpha) + 1/(alpha - 1/2) ]`.

At the borderline `alpha = 1/2`, the partial integral has the exact antiderivative

`integral_0^U du / (2 sqrt(u (A + u))) = arsinh(sqrt(U/A)) >= (1/2) ln(4U/A)`,

which diverges logarithmically as `U -> infinity`. For `0 < alpha < 1/2`,

`integral_0^U u^(-alpha) (A + u)^(-1/2) du >= (A + U)^(-1/2) U^(1 - alpha)/(1 - alpha)`,

which diverges like `U^(1/2 - alpha)`. For `0 < alpha <= 1/2` the weight is infinite for every momentum, so the sharp-time vector has infinite norm for every nonzero Schwartz test function.

In position space the same threshold appears as local integrability on `R^3` of `|x|^{-gamma}` with `gamma = 4 - 2 alpha`:

- `alpha > 1/2`: the annulus integral equals `4 pi (1 - epsilon^(2 alpha - 1))/(2 alpha - 1)` and has the finite limit `4 pi/(2 alpha - 1)`;
- `alpha = 1/2`: it equals exactly `4 pi ln(1/epsilon)` and diverges;
- `alpha < 1/2`: it equals `4 pi (epsilon^(2 alpha - 1) - 1)/(1 - 2 alpha)` and diverges.

The free-field calibration at `alpha = 1` (delta spectral density at `m^2`) has `gamma = 2 < 3`, consistent with the existence of the free sharp-time field. With the normalization `(1 - alpha) rho_alpha -> delta(s - m^2)` as `alpha -> 1^-`, the weight approaches the free one-particle weight.

## 4. Consequence

The family `GFF_alpha` with `0 < alpha <= 1/2` satisfies the full standard list of Osterwalder-Schrader/Wightman axioms, Euclidean covariance `E1`, reflection positivity `E2`, symmetry `E3`, exponential clustering `E4`, a mass gap `m > 0` and a unique vacuum, yet it has neither an individual sharp-time operator field on a domain containing the vacuum nor an equal-time two-point distribution extended across spatial coincidence. The threshold `alpha = 1/2` is exact and sharp. Hence sharp-time fields and spatial-coincidence restrictions are independent additional regularity properties, not consequences of the reconstruction axioms. Any proof of them in a concrete model needs an extra spectral or contact estimate, for instance a Källén-Lehmann weight bound `integral rho(s)(1 + sqrt(s))^(-1) ds < infinity` or a uniform bound on sharp-time field norms.

This also clarifies the status of the simpler composite-field observation that the Wick square in four dimensions has a divergent sharp-time Fock norm. The four-dimensional Wick square exists as an operator-valued tempered distribution on full four-dimensional Schwartz test functions (analytic continuation of the free Wightman functions supplies the contact values), so it is a valid Wightman field; what fails is its sharp-time or equal-time restriction: the equal-time kernel behaves like `|x-y|^{-4}`, which is not locally integrable in three spatial dimensions, and the sharp-time Fock norm diverges. It is therefore not a counterexample to existence as a four-dimensional Wightman field, but it does fail sharp-time restriction. The generalized free field family above isolates the same borderline at the level of the basic field: the field is a genuine tempered Wightman field, and sharp-time existence still fails at the exact threshold.

## 5. Exact certified computation

A pure standard-library Python checker (`checks.py`, deterministic exact `Fraction` arithmetic, rational series with explicit remainder bounds for `pi`, `ln` and `sqrt`, read-only source checks, no network) certifies:

- all exponent relations for ten rational values of `alpha`, confirming that exactly the samples with `alpha > 1/2` have sharp-time fields;
- exact rational bounds `3.14159265358 < pi < 3.14159265360` and `1.386294 < ln 4 < 1.386295`;
- the substitution identity at `alpha = 1/2` and the growth of the exact antiderivative lower bound to `56.144921` by `U = 4^80`;
- the threshold log bound at `alpha = 1` via the exact rational comparison `289/144 > 2`, giving a lower bound exceeding `2.77` at `epsilon = 4^-12`;
- the power divergence at `alpha = 1/4`, with exact rational squared lower bounds growing past `29,826,161` at `U = 16^12`;
- finite two-sided rational weight enclosures for `alpha = 3/5, 2/3, 3/4, 4/5, 9/10` and a finite table at `alpha = 3/4, m = 1` for `p^2 = 0, 1, 2, 4, 5, 8, 9, 16` (for example `omega(0) in [1.41421, 4.00000]`, `omega(p^2=16) in [0.47140, 2.48507]`);
- exact finite annulus integrals for `alpha > 1/2` (for example `4 pi/(1/5) = 62.831` at `alpha = 3/5`) and diverging annulus values `156.786` at `alpha = 1/2, epsilon = 4^-9` and `102,918.5` at `alpha = 1/4, epsilon = 16^-6`;
- seven corruption controls (negated source disclaimer, wrong spatial exponent, wrong threshold classification, illegal logarithm input, square-root bracket exactness, graph-premise corruption, boundary calibration).

Final log line: `SUMMARY PASS=221 FAIL=0 TOTAL=221`.

## Scope

This is an exact model-class theorem and computation for four-dimensional generalized free fields. It does not prove or refute any statement about four-dimensional SU(2) Wilson lattice gauge theory or its continuum limit, and it does not address non-scalar frame hypotheses. The sharp-time reconstruction input for Wilson theory remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
