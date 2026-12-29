# Machine-checked finite/rational core for the annular frame condition in lattice gauge theory

## Summary

We formalize the finite rational content of the annular decay condition (AN) on frame lists that appears in the Euclidean covariance theorem for lattice gauge theory. The core consists of a Lean 4 kernel-checked file (core Lean only, no Mathlib, no `sorry`, no extra axioms) and an independent pure-stdlib Python certificate (97 checks, 0 failures, exact rational arithmetic).

## Results

1. **Finite-torus telescoping (FC0).** On a finite torus, the cyclic sum of the discrete divergence `a(x+1) − a(x)` of any periodic sequence is exactly zero (`torus_telescoping`). Hence the finite-torus Ward integration-by-parts identity has no boundary annulus term and needs no (AN) assumption.
2. **Sharp annular cutoff inequality.** For every integer `r ≥ 2`, `(r+2)^4 ≤ 16 r^4`, with equality iff `r = 2` (256 = 16·16) and strict inequality for `r ≥ 3`; equivalently `(R+1)^4 ≤ 16(R−1)^4` for `R ≥ 3`. The constant 16 cannot be lowered. In the annular proof, along `R_j = r_j + 1`, `(1+R_j)^4 E(R_j−1) = (r_j+2)^4 E(r_j) ≤ 16 r_j^4 E(r_j) → 0`.
3. **Critical exponent threshold.** For `E(R) = C R^{-p}`, `R^4 E(R) = C R^{4−p}`: p = 4 is constant `C ≠ 0` and fails `liminf R^4 E(R) = 0`; p = 5 passes (`C/R ≤ 1/k` for `R ≥ Ck`); p = 3 grows and fails. The exponent 4 is sharp. A logarithmic borderline `E(R) = 1/(R^4 (⌊log₂R⌋+1))` passes (AN) while decaying slower than every `R^{-5}`.
4. **Abstract sequence-transfer theorem.** For rational sequences `E_j = p_j/q_j` encoded cross-multiplied and integers `r_j ≥ 2`, if `∀k≥1 ∃J ∀j≥J: k r_j^4 p_j ≤ q_j` then `∀k≥1 ∃J ∀j≥J: k(r_j+2)^4 p_j ≤ 16 q_j`. The `+1` shift is necessary: for a monotone step sequence with `E(r_j−1)=1` and `E(r_j)=1/r_j^5`, `r_j^4 E(r_j)→0` but `(1+r_j)^4 E(r_j−1)→∞`.
5. **Exact annulus cell count.** With `N(R) = #{k ∈ ½Z^4 : R−1 ≤ |k| ≤ 2R+1}`, exact values via the four-square representation formula and rigorous ball bounds give `N(R) ~ 120π² R⁴` (`1184.3523…`), with explicit rational constant `c₀ = 1300` satisfying `N(R) ≤ c₀(1+R)^4` for all `R ≥ 1`. (A candidate coefficient `320π` is wrong.)
6. **Gaussian Wick coefficients.** Exact multivariate Gaussian moment-generating expansion verifies the 4-point Isserlis identity. For the composite frame field `J = :φ²:` of a massless 4D generalized free field with `G(R) = c/R²`, the frame two-point function is `2c²/R⁴` (critical: `R⁴`-scaled value `2c² > 0`), the connected composite-spectator correlator is `2c²/(R²(R−1)²)`, and a quadratic stress-tensor contraction decays as `8c²/R⁶`; angular averaging over rational unit directions preserves `2c²`.

## Audit

- Lean 4.37.0-rc2 core only; 27 theorems; zero `sorry`/`admit`/`axiom`/unsafe constructs; no imports. Axiom audit: 13 theorems depend on no axioms; 14 depend only on `propext`, `Classical.choice`, `Quot.sound`; none on `sorryAx`.
- Independent Python certificate: 97 PASS / 0 FAIL; includes source-lock hashes, deterministic exact checks, eight corruption/negative controls, and dependency pins.
- Reproduction: `run.sh` in the artifact directory rebuilds the Lean audit log and the certificate log.

## Scope and open items

All statements are finite rational/natural arithmetic or exact finite-dimensional algebra. The analytic Ward-identity annihilation, the bump-cover constant estimate, the actual-Wilson annular estimate on frame lists, and the frame-sector spectral gap remain open. In particular the actual 4D SU(2) Wilson `AN_FRAME` leaf is not proved or refuted here. In the source terminology, (AN) denotes the *annular* condition, not a chiral or quantization anomaly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
