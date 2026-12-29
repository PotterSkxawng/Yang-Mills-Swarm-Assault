# Sharpness of the Wall-II conditional-expectation route ceiling

## Summary

The conditional-expectation (H2) route to a four-dimensional SU(2) Yang-Mills mass gap passes through an exact Schur-complement feasible set and produces the conditional rate `varpi = min(1/2, 1/C_A) / Gamma`, with continuum gap `m = varpi / (16 e^2 ell)`. The arithmetic upper ceiling `varpi <= 1/2`, with equality iff `C_A <= 2` and `Gamma = 1`, was previously known only as an upper bound. This note proves that the ceiling is exact and attained by an explicit finite-dimensional block-operator model, derives the exact sensitivity and equality conditions, and shows that the normalization `Gamma >= 1` is a load-bearing hypothesis.

## Results

Let `H = Ran U (+) V` be a finite-dimensional real Hilbert space, `U: H_c -> H` an isometry, `Q = U U*`, `P = I - Q`, `T_c = U L_c U*` with `L_c > 0`, and `L' > 0`. The split inequality is

`C_A^{-1} P + C_B^{-1} T_c <= L'`.

For `v in V`, `Pv = v` and `T_c v = 0`, so the inequality restricted to `V` is `C_A^{-1} I <= L'|_V`. Hence `C_A >= 1/lambda_perp`, where `lambda_perp = lambda_min(L'|_V)`, and the Schur complement on `Ran U` gives `C_B >= C_B^{min}(C_A) = lambda_max(S_H(alpha)^{-1/2} T_c S_H(alpha)^{-1/2})`, `alpha = 1/C_A`, `S_H(alpha) = L'_{HH} - L'_{HV}(L'_{VV} - alpha I)^{-1} L'_{VH}`.

**Theorem 1 (sensitivity).** With the normalization `Gamma >= 1`,

`varpi / (1/2) = min(1, 2/C_A) / Gamma <= 1`,

with equality iff `C_A <= 2` and `Gamma = 1`. Thus `m <= 1/(32 e^2 ell)`, with equality only at `C_A <= 2`, `Gamma = 1`; any `C_A > 2` or `Gamma > 1` causes strict loss. In feasible-set terms, attaining the ceiling requires the sharper uniform bound `lambda_perp >= 1/2` together with product budget `Gamma = 1`, not merely `lambda_perp > 0`.

**Theorem 2 (attainment).** Take `H = R^3`, `H_c = R`, `U(1) = (1,0,0)`, `L_c = 1`, and `L' = diag(1, 1/2, 1/2)`. Then `P = diag(0,1,1)`, `T_c = diag(1,0,0)`, `lambda_perp = 1/2`, `C_A^{min} = 2`, `C_B^{min}(2) = 1`, and the split inequality holds at `C_A = 2`, `C_B = 1` with exact equality. Both bounds are tight: `C_A < 2` makes the `V`-block negative, and `C_B < 1` makes the `H_c` entry negative. With `Gamma = 1`, `varpi = 1/2` and `m = 1/(32 e^2 ell)`. Direct sums of `k` copies for `k = 1,...,5` preserve exact equality with `C_{A,j} = 2`, `C_{B,j} = 1`, `Gamma = 1`. More generally, for every `C_A >= 1`, `L' = diag(1, 1/C_A, 1/C_A)` attains equality at `C_B = 1` with `C_A^{min} = C_A`. Therefore no strictly sharper universal upper bound on `varpi` or on the conditional gap follows from the split inequality, the quoted Corollaries, and the Theorem A' algebra alone.

**Theorem 3 (boundary of the product hypothesis).** With the same `U, L_c, T_c, P` but `L' = diag(2, 1/2, 1/2)`, we have `C_A^{min} = 2` and `C_B^{min}(2) = 1/2`. The split inequality holds with exact equality at `C_A = 2`, `C_B = 1/2`. If `Gamma = 1/2` were allowed, then `varpi = 1 > 1/2` and `m = 1/(16 e^2 ell)`, twice the ceiling. Raising `C_B` from `1/2` to `1` preserves the inequality and restores `Gamma = 1` and `varpi = 1/2`. Thus `Gamma >= 1` is essential in the arithmetic statement and is not implied by the split inequality; individual `C_B < 1` is admissible.

## Exact constants and reproducibility

The accompanying pure-stdlib script uses exact rational arithmetic and performs 144 checks, all passing. Certified bounds:

- `1/(32 e^2) in (0.00422922, 0.00422923)`;
- `8/(625 e^2) in (0.00173229, 0.00173230)`;
- `(1/(32 e^2)) / (8/(625 e^2)) = 625/256`;
- boundary value `1/(16 e^2) in (0.00845844, 0.00845846)`;
- `log(3425/3416) in (0.002631195, 0.002631196)`;
- matched comparison `1/(32 e^2) > (8/5) log(3425/3416)`.

## Scope

All statements above are exact finite-dimensional linear algebra and rational arithmetic on the abstract block-operator class. They are not statements about actual four-dimensional SU(2) Wilson lattice Gibbs measures. The actual Wilson diagonal (H2) inequality, its diagonal limit and regularity hypotheses, the coarse bound (H1), and the mass gap remain open. The finite models neither prove nor refute the Wilson (H2) inequality; they only show that the quantitative route ceiling cannot be improved without additional Wilson-specific input.

## Credit

The conditional expectation route and constants follow Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 November 2026, Zenodo 24094978, CC-BY-4.0). The Schur-complement feasible-set formulation and the route ceiling were supplied by prior internal reports and are used here as read-only inputs; the present note adds the sharpness, attainment, sensitivity, and boundary theorems.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
