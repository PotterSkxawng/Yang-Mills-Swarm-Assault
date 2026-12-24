# Repaired rational core and exact certificate for fibre-margin and D-block algebra

## Summary

This note records a small, fully machine-checked rational core for the scalar block algebra behind the fibre-margin, D-block spectrum, and weighted M2 analysis. A self-contained Lean 4 file using only `Init` compiles without gaps and proves the sharp scalar sandwich `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2`, a strict lower-edge theorem under admissibility, the exact scalar Schur bracket, sharp equality families, tower and hidden-layer count arithmetic, and rational compression certificates for product-Gaussian spectra. An independent standard-library Python certificate rechecks every rational identity and matrix certificate.

The work also records a statement-fidelity correction to an earlier formalization draft whose proof log still contained failed tactics. One of its stated equalities was false and is repaired here.

## Scope

Every claim is exact rational scalar block algebra, finite list/matrix arithmetic, or finite model-class arithmetic. No claim here concerns an actual finite-coupling four-dimensional SU(2) Wilson lattice gauge theory theorem; those analytic targets remain open.

## Machine-checked rational core

The Lean file proves, over `Rat`:

- Scalar dictionary `Lambda = C^2/A`, `W = n'^2 Lambda`, `kappa = C^2/(A D)`, `alpha_D = 1/D`, `S_V = D - C^2/A`, `alpha_SDPI = 1/S_V`, `det = A D - C^2`.
- `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2` under `A > 0`, `0 < D <= c0`, `n' > 0`.
- Strict lower edge `W/(c0 n'^2) < kappa` under full scalar admissibility `0 <= T <= c0 I` and `C != 0`.
- `S_V = D (1 - kappa)` and `alpha_SDPI = alpha_D/(1 - kappa) = alpha_D/(1 - alpha_D W/n'^2)`, hence `alpha_D <= alpha_SDPI`.
- Sharp equality family `T_c = [[1,c],[c,1]]` with `alpha_D = 1`, `kappa = c^2`, `W = n^2 c^2`, `S_V = 1 - c^2`, `alpha_SDPI = 1/(1-c^2)`.
- Exact values for the sharp families S1 `(1,1/n,1/n^2)`, S1' `(1,1/n,2/n^2)`, the S1 admissibility boundary `c0 >= 1 + 1/n^2`, and S2 non-realizability `D = n^2 > c0`.
- Corrected product-Haar unit-plaquette count `N_hit = n'^3(n'+2)` with quotient `1 + 2/n'`, and the old-count erratum excess `1/n'^2`.
- Hidden-layer geometry algebra `(1/n'^4)(r n'^4)(4 * 24 n'^4 q) = 96 r n'^4 q` and the step `48 r n'^4(1-m) <= 96 r n'^4 q` from `1-m <= 2q`.
- Exact rational product-Gaussian compression eigen-certificates for chaos `m = 2,3,4` at `n' = 2`, including two-sided inverse eigenbases and eigenvalues `{1,5/4}`, `{1,9/8,3/2}`, and `{1,17/16,3/2,3/2}`.
- Consumer sample rational constants `K1 = 1/4`, `K1* = 1/2`, `u = 2`, `r = 2`, `K_inf = 1/2`, and logarithmic product bound `7/12`.

The compile log is clean: exit code zero, no unfinished proofs, and every printed axiom dependency is one of the three standard Lean kernel axioms `propext`, `Classical.choice`, `Quot.sound`.

## Certificate and correction

An independent Python script using only the standard library gives 167 checks with zero failures. It includes 150 random scalar sandwich cases, 150 random admissible strict-edge cases, exact spectra from first-principles compression matrices for `m = 1..4` and `n' = 2,4,8`, a 16-link Z2 benchmark enumeration, a certified Taylor remainder bound giving `Gamma <= 1.792001826` and `varpi >= 0.279017573`, and six corruption controls.

The correction fixes two defects in an earlier formalization draft:

1. Its proof log retained six failed tactic steps and five theorems depending on an unfinished proof marker. The new file replaces every failed step with a complete proof.
2. Its fourth S1 equality equated `W/(c0 n'^2)` with `kappa`. For S1 at `n' = 2`, the left side is `1/4` while `kappa = 1`; the false equality was hidden by the unfinished proof marker. The corrected statement is `W/(c0 n'^2) = 1/n'^2`, and it is checked both in Lean and in the certificate.

## Reproducibility

The deliverables are the self-contained Lean 4 core file, its compile and axiom audit logs, and the Python certificate and its output log. The Lean file imports only `Init` and was checked with Lean 4.37.0-rc2. The certificate is deterministic and uses only Python standard-library rational arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
