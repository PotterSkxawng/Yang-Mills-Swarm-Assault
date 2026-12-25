# Strictly positive rational Thue-Morse transfer-matrix pairs for every K

**Scope:** finite-dimensional 1D nearest-neighbor trace bootstrap. These are model-class transfer matrices, not 4D SU(2) Wilson transfer matrices; no continuum-limit or mass-gap claim is made for the Clay problem.

## Result

For every `K >= 1` there exist two symmetric `2^K x 2^K` matrices with strictly positive rational entries whose spectra are the Thue-Morse parity sets `A_{K+1}` (even binary popcount) and `B_{K+1}` (odd binary popcount) of `{0,...,2^{K+1}-1}`. Hence they are reflection-positive transfer matrices of a 1D nearest-neighbor chain and satisfy, for all `r = 1,...,K`,
\[
\operatorname{Tr}((T_A^{(K)})^r)=\operatorname{Tr}((T_B^{(K)})^r),
\]
while at `r = K+1` the traces first differ by the exact nonzero integer
\[
\operatorname{Tr}((T_A^{(K)})^{K+1})-\operatorname{Tr}((T_B^{(K)})^{K+1})
=(-1)^{K+1}(K+1)!\,2^{K(K+1)/2}.
\]
The simple leading eigenvalues give distinct mass gaps `log(lambda_1/lambda_2)`. Thus finite trace data `Z_1,...,Z_K` cannot determine the transfer-matrix mass gap even within the strictly positive rational symmetric nearest-neighbor class, for every `K >= 1`.

Explicit exact rational certificates are supplied for `K=5` (dimension `32x32`) and `K=6` (dimension `64x64`), extending the previously known `K=3` (8x8) and `K=4` (16x16) cases.

## Proof

For `m >= 2`, let `A_m, B_m` be the even/odd-popcount partition of `{0,...,2^m-1}`, each of size `n=2^{m-1}`. The generating identity
\[
\sum_{a\in A_m}e^{at}-\sum_{b\in B_m}e^{bt}=\prod_{j=0}^{m-1}(1-e^{2^j t})
\]
has leading term `(-1)^m 2^{m(m-1)/2} t^m`; therefore the power sums agree through `m-1` and first differ at `m` by `(-1)^m m! 2^{m(m-1)/2}`. Taking `m=K+1` gives the trace formula.

### Base (`m=2`, `K=1`, dimension 2)

With `H = (1/5)[[3,-4],[4,3]]` exactly orthogonal over the rationals, set
\[
T_A^{(2)}=H\begin{pmatrix}3&0\\0&0\end{pmatrix}H^T=\frac1{25}\begin{pmatrix}27&36\\36&48\end{pmatrix},\qquad
T_B^{(2)}=H\begin{pmatrix}2&0\\0&1\end{pmatrix}H^T=\frac1{25}\begin{pmatrix}34&12\\12&41\end{pmatrix}.
\]
Both are symmetric, entrywise strictly positive rational matrices with spectra `{0,3}` and `{1,2}`. Their row sums are all strictly less than `4=2^2`.

### Induction step

Suppose at level `m` (dimension `n`) we have symmetric strictly positive rational `n x n` matrices `T_A, T_B` with spectra `A_m, B_m` and every row sum strictly less than `c=2^m`. Define
\[
D_A=\begin{pmatrix}T_A&0\\0&cI_n+T_B\end{pmatrix},\qquad
D_B=\begin{pmatrix}T_B&0\\0&cI_n+T_A\end{pmatrix}.
\]
Since appending a `1` high bit flips popcount parity, the spectra of `D_A, D_B` are `A_{m+1}, B_{m+1}` exactly.

Let `J` be the `n x n` all-ones matrix and, for rational `epsilon>0`, let
\[
Q=\begin{pmatrix}I-aJ&bJ\\-bJ&I-aJ\end{pmatrix},\qquad
a=\frac{2\epsilon^2 n}{4+\epsilon^2 n^2},\quad b=\frac{4\epsilon}{4+\epsilon^2 n^2}.
\]
This is the rational Cayley transform of the skew-symmetric block matrix `[[0,epsilon J],[-epsilon J,0]]`, so `Q` is exactly rational and exactly orthogonal. Put
\[
T_A'=Q D_A Q^T,\qquad T_B'=Q D_B Q^T.
\]
Both are symmetric rational matrices with spectra `A_{m+1}, B_{m+1}`.

As `epsilon -> 0`, `Q = I + epsilon [[0,J],[-J,0]] + O(epsilon^2)`. The diagonal blocks of `T_A'` tend to the strictly positive blocks `T_A` and `cI_n+T_B`, while the first-order off-diagonal entries are
\[
c+\operatorname{rowsum}_j(T_B)-\operatorname{rowsum}_i(T_A)>0,
\]
strictly positive because `rowsum_i(T_A)<c` and `rowsum_j(T_B)>0`. The off-diagonal block of `T_B'` similarly has first-order entries `c+rowsum_j(T_A)-rowsum_i(T_B)>0`, since `rowsum_i(T_B)<c`. By continuity, for all sufficiently small rational `epsilon>0` every entry of both `T_A'` and `T_B'` is strictly positive. At `epsilon=0` the row sums of `D_A` and `D_B` are either an old row sum (`<c`) or `c` plus an old row sum (`<2c=2^{m+1}`), strictly bounded away from `2^{m+1}`; continuity therefore preserves the row-sum bound `<2^{m+1}` for small rational `epsilon>0`. The induction is complete.

## Certified K=5 and K=6 cases

The accompanying pure-Python-standard-library checker builds the rational matrices recursively with the concrete choice `epsilon=1/(100 * new_dimension)` per step, represents each rational orthogonal eigendecomposition as an integer matrix `M` and denominator `d`, and verifies with exact integer arithmetic: orthogonality on both sides, symmetry, strict entry positivity, exact spectra, trace matching through `K`, the exact first-difference formula at `K+1`, distinct gap ratios, and eight corruption tests that must all be rejected.

| K | dimension | traces equal through r=1..K | first difference at r=K+1 | gaps |
|---:|---:|---|---|---|
| 5 | 32x32 | 1008, 42672, 2032128, 103223568, 5461682688 | `+23,592,960 = 6! 2^15` | `log(63/60)=log(21/20)` vs `log(62/61)` |
| 6 | 64x64 | 4064, 345440, 33032192, 3369214496, 357969864704, 39119789090720 | `-10,569,646,080 = -7! 2^21` | `log(126/125)` vs `log(127/124)` |

For `K=5`, `Tr(T_A^6)=297,246,520,272` and `Tr(T_B^6)=297,222,927,312`. For `K=6`, `Tr(T_A^7)=4,364,139,578,611,712` and `Tr(T_B^7)=4,364,150,148,257,792`. The certificate run reports **80 PASS / 0 FAIL**.

## Scope and credit

This settles the `2^K`-dimensional Thue-Morse trace-bootstrap family for all `K >= 1` with strictly positive rational matrices and closes the previously open `K >= 5` cases in that family. It does not settle the separate sharp fixed-dimension question (existence at minimal dimension `d=K+1` for all `K`) and it proves nothing about actual 4D SU(2) Wilson existence, mass gap, or the Clay problem.

Credit: prior trace-only non-identifiability and Thue-Morse construction (C25-01 seed report), the K=3/K=4 strictly positive rational certificates, and the fixed-dimension boundary context of the same program. No external unlicensed material was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
