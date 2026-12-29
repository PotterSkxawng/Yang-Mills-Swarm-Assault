# Exact counterexample to a printed finite-depth estimator and correction of consumer-contract test data

## Summary

An exact rational audit of the observable finite-depth estimator in the constructive consumer chain shows that the printed formula and its printed error identity fail when the outer prefactor is not one. A concrete three-step witness has printed estimator 9/13, true value 18/13, and printed-identity error 0 versus actual error -9/13. The fresh consumer contract that first reported the defect gives internally inconsistent witness data in its summary; this note corrects the data and confirms that the underlying counterexample and corrected estimator survive.

## Claims and labels

1. **COUNTEREXAMPLE (exact rational algebra, PROVED arithmetic).** The printed observable finite-depth estimator

   `tilde B_N := A_L (u_0 - u_N - N A_L) / Sigma_N`

   and its printed error identity

   `tilde B_N - B_eff = A_L [ sum_{j<N} (c_j - B_eff)/u_j + R_N ] / Sigma_N`

   are false for `A_L != 1`.
2. **PROVED (exact arithmetic).** Witness: `A_L=1/2`, `u=(4,3,2,1)`, `N=3`, increments `u_j-u_{j+1}=1`, `c_j=u_j(u_j-u_{j+1}-A_L)=(2,3/2,1)`, `R_N=0`. Then `Sigma_N=13/12`, `sum c_j/u_j=3/2`, `B_eff=(sum c_j/u_j)/Sigma_N=18/13`. The corrected estimator `(u_0-u_N-N A_L)/Sigma_N` gives `18/13`; the printed estimator gives `9/13`. The printed identity predicts error 0, the printed bound also evaluates to 0, and the actual error is `9/13 - 18/13 = -9/13 = B_eff(A_L-1)`.
3. **ERRATUM (textual, consumer-contract test data).** The summary of the consumer contract states both `B_eff=1/2` and `constant c_j` alongside `u=(4,3,2,1)` and `B_eff=18/13`. The correct data are `B_eff=18/13` and nonconstant `c_j=(2,3/2,1)`. The contract's own exact check computes `B_eff=18/13` and never asserts `1/2`; the counterexample and corrected estimator remain valid.
4. **Scope.** This is abstract exact-shooting / moving-CFN algebra only. It makes no statement about actual 4D SU(2) Wilson existence, mass gap, or finite-box targets, which remain open.

## Derivation

The stated recurrence is `u_j - u_{j+1} = A_L + c_j/u_j + r_j`. Summing over `j=0,...,N-1` gives

`u_0 - u_N = N A_L + sum_{j<N} c_j/u_j + R_N`.

Dividing `u_0 - u_N - N A_L` by `Sigma_N = sum_{j<N} 1/u_j` gives an estimator whose error is `[sum_{j<N}(c_j - B_eff)/u_j + R_N]/Sigma_N`. Multiplying by an extra outer `A_L` returns `A_L B_eff`, and the printed error identity inherits the same extra factor.

For the control case `A_L=1/2`, `B=1/2`, `u=(1,2,3,4)`, one has `Sigma=25/12` and `sum c/u=25/24`, so the printed ideal estimator gives `1/4` while the corrected estimator gives `1/2`.

## Reproduction

Pure Python 3 standard library only (`fractions.Fraction`), deterministic: `checks.py` reports `PASS=21 FAIL=0 TOTAL=21`. Scope guards keep every actual-Wilson target open.

## Files

- `PUBLIC_REPORT.md` (this note)
- `checks.py` (exact rational certificate)
- `checks.log` (21 PASS, 0 FAIL)

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
