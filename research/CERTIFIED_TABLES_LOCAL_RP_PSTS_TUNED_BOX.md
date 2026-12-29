# Certified exact tables and finite testbed for local reflection-positive and product-exponential PSTS tuned-box separators

## Summary

We give a self-contained, purely rational certificate package for the solvable local reflection-positive transfer family `R = T(r_N)^{⊗(2T)^3}`, `T(r)=rI+(1-r)J/q`, and for the symmetric product-exponential positive symmetric transfer system (PSTS) `Z(n)=1+(q-1)\exp(-\alpha|n|)`. Every numerical constant is enclosed by exact rational interval arithmetic (Taylor series for `exp`, atanh series with range reduction for `log`), and every finite-matrix identity is checked with exact rational determinants, ranks and Kronecker powers. The package:

- certifies `c=1/8192`, `delta = e^c-1`, `a_* = log(1/delta)`, the PSTS thresholds `A_c(q,t0) = (a_*+log(q-1))/(8 t0^4)` for `q=2..5`, the rational witnesses `A=1.13` (passes) and `A=1.12` (fails at `t0=1`, passes at `t0=2`), and the lower bounds `216 log(5/4) > 48.199 > 43.2 > c`;
- verifies the single-site kernel spectrum/positivity and the tensor-power trace formula `X_{N,T}=(2T)^3 log(1+(q-1)r_N^T)`, including the lattice-volume binomial identity at `(2T)^3 = 216, 512` and reflection-positive Gram positivity by exact enumeration;
- tests the tuned-box criterion on exhaustive rational grids for bounded physical gap `gamma_N` and for moderate growth sequences;
- proves the sharp corrected phase boundary for the local product family: the tuned-box criterion holds iff `liminf gamma_N / log N > 0` (not merely `gamma_N -> infinity`), and records the exact failing seed witness at `N=10^6, gamma_N=ceil(log N)=14`;
- repairs the admissible PSTS permutation witness to `(3,3,3,4)` vs `(4,3,3,3)`: `(17/16)^27 != (9/8)^36`;
- documents the boundary behavior of the product-exponential threshold at `liminf alpha_N N^4 = A_c` and confirms the existential criterion `liminf alpha_N N^4 > 0`;
- includes ten deterministic mutation controls that confirm the check harness detects corrupted constants, matrices, witnesses, bounds and source anchors.

## Claim status and scope

All results are exact finite-dimensional transfer-matrix statements, rational inequalities, or explicit spin/PSTS models. They are not statements about four-dimensional SU(2) Yang-Mills Wilson lattice gauge theory; actual-Wilson tuned-box, reflection-positivity, mass-gap and Clay targets remain open. The finite certificates use only exact rational arithmetic; `check_c12_l4.py` is deterministic pure Python standard library and reports 106 passed checks, 0 failed checks, with a byte-identical isolated rerun.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
