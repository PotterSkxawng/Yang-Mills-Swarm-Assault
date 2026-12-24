# Strictly positive rational transfer-matrix pairs with K=3 and K=4 trace ambiguity

**Wave report · Campaign C19 (alternate frameworks for 4D SU(2) Wilson) · Computation / exploitation thread**

**Labels:** `PROVED` (exact rational certificates), `COUNTEREXAMPLE` (strictly positive rational transfer-matrix class), `OPEN` (actual 4D SU(2) Wilson theory and all continuum/mass-gap targets).

## Result

### K=3 (8x8)

There exist two **strictly positive rational symmetric 8x8** matrices `T_A4, T_B4` with distinct simple spectra
\[
\operatorname{spec}(T_A4)=\{0,3,5,6,9,10,12,15\},\qquad
\operatorname{spec}(T_B4)=\{1,2,4,7,8,11,13,14\},
\]
such that for `n = 1,2,3` the traces agree exactly,
\[
\operatorname{Tr}(T_A4)=\operatorname{Tr}(T_B4)=60,\quad
\operatorname{Tr}(T_A4^2)=\operatorname{Tr}(T_B4^2)=620,\quad
\operatorname{Tr}(T_A4^3)=\operatorname{Tr}(T_B4^3)=7200,
\]
while at `n = 4`
\[
\operatorname{Tr}(T_A4^4)-\operatorname{Tr}(T_B4^4)=89924-88388=1536=4!\cdot 2^6,
\]
and the mass gaps differ:
\[
\operatorname{gap}(T_A4)=\log(5/4)=0.223143551314\ldots,\qquad
\operatorname{gap}(T_B4)=\log(14/13)=0.074107972154\ldots,
\]
with strict inequality `gap(T_A4) > gap(T_B4)` (ratio `> 3.01`). Minimum entries are `0.125745619019...` and `0.123405420207...`.

### K=4 (16x16)

There exist two **strictly positive rational symmetric 16x16** matrices `T_A5, T_B5` with distinct simple spectra
\[
\operatorname{spec}(T_A5)=\{0,3,5,6,9,10,12,15,17,18,20,23,24,27,29,30\},
\]
\[
\operatorname{spec}(T_B5)=\{1,2,4,7,8,11,13,14,16,19,21,22,25,26,28,31\},
\]
such that for `n = 1,2,3,4` the traces agree exactly (`248, 5208, 123008, 3098760`), while at `n = 5`
\[
\operatorname{Tr}(T_A5^5)-\operatorname{Tr}(T_B5^5)=81246848-81369728=-122880=-5!\cdot 2^{10},
\]
and the mass gaps are
\[
\operatorname{gap}(T_A5)=\log(30/29)=0.033901551676\ldots,\qquad
\operatorname{gap}(T_B5)=\log(31/28)=0.101782694310\ldots,
\]
with strict inequality `gap(T_B5) > 2.9 · gap(T_A5)`. Minimum entries are `0.092953114403...` and `0.217189958334...`.

All four matrices are symmetric with every entry a strictly positive rational, hence are irreducible reflection-positive transfer matrices of 1D nearest-neighbor chains with positive Boltzmann weights. Consequently, exact finite-volume vacuum traces `Z_1,...,Z_K` do not determine the transfer-matrix mass gap even within the strictly positive rational symmetric nearest-neighbor class, for `K=3` and `K=4`. Any transfer-matrix bootstrap using only finitely many traces must add locality, dimension, off-diagonal correlator, or stronger positivity data.

## Construction and exact verification

Let `A_m`, `B_m` be the parity-of-binary-digit-sum partition of `{0,\dots,2^m-1}` for `m=4,5`. The Thue-Morse identity gives equal power sums through order `m-1` and first difference `(-1)^m m! 2^{m(m-1)/2}` at order `m` (`+1536` for `m=4`; `-122880` for `m=5`). Each `T_X` is built as `H_X diag(lambda_sorted(X)) H_X^T`, where `H_X` is an exact rational orthogonal matrix obtained as a product of rational Givens rotations with `t = p/q` (`q=1000` for `m=4`; `q=200` for `m=5`), `c=(1-t^2)/(1+t^2)`, `s=2t/(1+t^2)`.

Self-contained pure-Python-stdlib checkers (`positive_trace_bootstrap_k3_checks.py` and `positive_trace_bootstrap_k4_checks.py`, exact `fractions.Fraction`, no file or network reads) verify:

- exact orthogonality `H_X H_X^T = I` for every matrix;
- symmetry and strict positivity of all 64 (K=3) / 256 (K=4) entries of each `T_X`;
- exact traces matching eigenvalue power sums (K=3 through order 8 including full charpoly; K=4 through order 5 via integer-scaled exact multiplication);
- equal traces for `n=1..K`, exact first difference at `n=K+1` (`+1536` / `-122880`), normalized differences `2/16875` and `-15/114516604`;
- certified rational alternating-log interval enclosures for both gaps and strict gap ordering.

Outputs: K=3 `SUMMARY PASS=36 FAIL=0`; K=4 `SUMMARY PASS=31 FAIL=0`.

## Scope

These are finite-dimensional exact obstructions for the 1D transfer-matrix / finite-volume trace-bootstrap model class. They are **not** actual 4D SU(2) Wilson existence or mass-gap results; all actual 4D SU(2) Wilson targets remain `OPEN`. Strictly positive rational realizations for `K >= 5` (dimension 32, ...) and locality-constrained 3D/4D bootstrap constraints remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
