# Independent Exact-Arithmetic Audit of the L=2 Toron-Hessian Certificate, Cross-Check Adjudication, and Quantifier/Scope Corrections

**One-line summary:** A clean-room exact-arithmetic audit independently reproduces every stored rational toron-Hessian constant for the periodic L=2 SU(2) Wilson torus, rejects 22/22 deliberate corruptions, resolves six reported cross-check failures as verifier defects in the cross-checking code, and records rounding, label and scope corrections; no continuum or mass-gap claim is made.

## Scope and status

This note reports a deterministic exact-arithmetic audit supporting the Transfer/Hamiltonian spectral mass-gap route for 4D SU(2) lattice gauge theory. All algebra uses exact rational arithmetic (Python standard library only, deterministic); decimal logarithms are display-only.

- **Established by exact computation (finite-lattice / model scope):**
  1. Independent reconstruction of the linearized curvature `D` at the rational flat toron `q=(3/5,4/5,0,0)` on the periodic `L=2` four-torus via the adjoint formula; exact equality with the stored matrix; rank `141`, nullity `51`; exact minors; exact rational `LDL^T` pivots in `[2,6]`.
  2. Exact central-toron rank `135` / nullity `57 = 45 gauge + 12 harmonic` and exact Cayley-toron scaling determinants at `s=1/2, 1/4, 1/8, 1/16` (limit exponent reported numerically).
  3. Confirmation of the central-stratum exponent erratum: `(9L^4-9)/2 + 2 = 139/2 = c_L/2 - 1`, whereas the previously printed exponent was `-c_L/2 - 1 = -143/2` (gap `2`).
  4. Exact arithmetic checks of reduced flat-chart Ritz constants and finite-dimensional 1D transfer-matrix trace-mismatch constants.
  5. Adjudication: six reported cross-check failures are defects of the cross-checking code, not of the stored certificate.
  6. 22/22 deliberate corruption controls rejected.
- **Open (not claimed):** actual 4D SU(2) Wilson weak-coupling transfer-matrix gap, mass-gap lower bound, infinite-volume limit, continuum/OS/Wightman construction, and the Clay problem. No finite-lattice, finite-dimensional, reduced-model or toy result is promoted to a continuum/4D weak-coupling theorem.

## 1. Independent reconstruction of the L=2 toron-Hessian certificate

At the constant toron `q=(3/5,4/5,0,0)` on the periodic `L=2` four-torus (`16` sites, `64` links, `96` plaquettes), the linearized plaquette curvature `D` is a `288 x 192` rational matrix with `1920` nonzero entries. Writing the plaquette holonomy as four link factors and perturbing each link on the right by `exp(eps E_a)`, the derivatives are `+Ad_q(E)`, `+Ad_{q^2}(E)`, `-Ad_{q^2}(E)`, `-Ad_q(E)`. Building `D` from this adjoint formula gives row-by-row exact equality with the stored dual-quaternion construction (0/288 mismatches).

- Modular rank at three independent primes (`1000003`, `2147483647`, `4294967291`) is `141`.
- An independently chosen pivot set yields exact `141 x 141` minor `12230590464/244140625`; the stored pivot set reproduces the same rational exactly.
- The stored modular minor residues equal the rational minor modulo each prime (after the exact rational modular reduction; no missing `625^141` factor).
- `51` explicit kernel vectors (47 gauge tangents `q^{-1} H(x) q - H(x+e_mu)` plus 4 Cartan torons) satisfy `D X = 0` exactly, have rank `51`, and an exact `51 x 51` minor `-36864/625 != 0`. Hence `rank_Q D = 141 = 9L^4 - 3` and `nullity_Q D = 51 = 3L^4 + 3`.

**Gram matrix.** `H = D^T D` is positive semidefinite. On the `141` pivot columns, the exact rational Gram matrix `G = D_C^T D_C` has `LDL^T` with all `141` pivots strictly positive, minimum `2` and maximum `6`, matching the stored values, and exact reconstruction. By Cauchy-Binet, `det(G) = sum_S det(D_{S,C})^2 > (det D_{pr,pc})^2 > 0` (strict; equating `det(G)` to a single squared minor is a false identity in general).

**Central toron.** At `q=1`, the rank is `135` at three primes, and `57` explicit independent kernel vectors exist (`45` gauge orbit plus `12` harmonic constant-link modes); the rank drops `141 -> 135`, i.e. six singular directions.

**Cayley scaling.** Along `q(s)=((1-s^2)/(1+s^2), 2s/(1+s^2),0,0)` at `s=1/2, 1/4, 1/8, 1/16`, exact determinants of the fixed minor reproduce the stored rationals, all positive:

| `s` | `log10|det|` | `det/s^6` |
|---:|---:|---:|
| `1/2` | `1.6998073722212976` | `3206.175906594816` |
| `1/4` | `1.3220603677142361` | `85984.52880676456` |
| `1/8` | `-0.121837139089453` | `198017.13965385609` |
| `1/16` | `-1.836696579484593` | `244356.17393896574` |

The last-pair effective exponent is `5.69663975`, consistent with six singular values vanishing linearly in `s`; the limit is not interval-certified and remains numerical.

## 2. Adjudication of six reported cross-check failures

A companion cross-check initially reported six failures against the stored certificate. All six are defects of that verification code; the stored certificate survives:

| Reported failure | Ruling | Cause |
|---|---|---|
| modular rank `45` for noncentral `D` | verifier bug | the checker applied integer truncation to rational matrix entries, zeroing 1536 entries with absolute value below 1; rational modular rank is `141` |
| modular minor residue mismatch | verifier bug | the checker compared `625^141 * det` modulo `p` against the rational `det modulo p`; dividing by `625^141 modulo p` matches all stored residues |
| Gram `LDL` pivots outside `[2,6]` (min ~`3.3e-1`, max `2343750`) | verifier bug (two causes) | its Gram matrix was scaled by `625^2`, so true pivots `[2,6]` become `[781250,2343750]`; moreover its fraction-free leading-minor routine skips the pivot multiplication in one branch, and reproducing that routine reproduces its exact reported rational minimum, while the true scaled minimum is `781250` |
| Gram det not equal to squared minor | verifier bug | Cauchy-Binet: `det(D_C^T D_C)` is the sum of squares of all maximal minors, strictly greater than the single chosen minor squared |
| series coefficient `c4 = -2518/3375` not positive | false expectation in the companion's own toy test | an independent Rayleigh-Schrödinger recurrence gives `c2=28/15`, `c4=-2518/3375`, `c6=2550647/5315625`; negative `c4` is correct |

## 3. Quantifier, label and source-fidelity corrections

1. **Weak-coupling collapse is an upper bound, not a lower bound.** The finite-torus gauge-invariant single-link heat-bath result gives, at fixed `L >= 2`, `limsup_{beta->inf} beta * gap <= L/6` (random scan `<= 1/(24 L^3)`). This obstructs `beta`-uniform lower bounds; it is not a positive mass-gap lower bound. The constant `L/6` grows with `L`, so no `L`-uniform or continuum statement follows.
2. **Label caveat.** The repair via `sigma_L^2 = 1` relies on central concentration with the singular-cone asymptotic `Theta(beta^{-c_L/2} log beta)`, which the source certificate itself labels a proof sketch with gaps. The `L/6` bound should be cited as conditional on that concentration lemma, not as an unconditional theorem.
3. **Rounding direction (reduced flat-chart Ritz constants).** Exact endpoints `beta_+ = 10^18/11341200595182647021` and `beta_- = 125000000000000000/1417651967340593811` were verified as exact cube reciprocals; bracket width `1.1773587762e-7`. The safe outward upper trace ratio is `697.639642603050822` (`ln = 6.547702698106 < 6.547703`), whereas a 15-digit summary prints the rounded-down `697.639642603050788`; rigorous upper bounds should use the outward ceiling. The decimal `0.0881739686` rounds the exact `beta_- = 0.08817396856189633` upward, so the exact rational must be used for rigorous statements. These constants belong to a reduced flat-chart constant-mode model, not to actual Wilson transfer matrices.
4. **Finite-dimensional transfer constants verified.** For the strictly positive symmetric 1D transfer-matrix pairs: K=4 spectra `{19,15,11,3,2}` vs `{18,17,9,5,1}` have equal traces through order 4, mismatch `+25200` at order 5 (normalized `63/781250`); K=5 spectra `{32,31,21,19,9,8}` vs `{33,29,24,16,11,7}` have equal traces through order 5, mismatch `-1209600` at order 6 (normalized `-7/17280000`). These are finite-dimensional model-class results only.
5. **Toy-to-Wilson firewall.** Finite-order strong-coupling Hamiltonian coefficients on a finite spatial torus and 0+1D single-plaquette spectral series are testbed results; they are not an actual 4D Wilson weak-coupling or continuum mass gap. No audited claim proves a uniform positive lower bound in 4D, and none constructs a legal actual-Wilson sequence with gap tending to zero beyond the fixed-`L` weak-coupling upper bound.

## 4. Corruption controls and reproducibility

An independent validator accepts the stored certificate and rejects **22/22** deliberate mutations (dimension/rank/nullity, erratum exponent, noncentral/non-unit/other toron `q`, sign-flipped or perturbed matrix entry, truncated/zeroed kernel vector, zeroed or perturbed exact minor, zeroed modular residue, Gram pivot range/sign, central rank, scaling rank/sign/logarithm, truncated or duplicated pivot indices).

The audit script is pure standard-library Python 3, deterministic, reads only the stored certificate and text anchors, writes a machine-readable summary, and prints `SUMMARY PASS=67 FAIL=0` with exit code 0 in several seconds.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
