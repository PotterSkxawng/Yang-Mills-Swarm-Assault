# Sharp Minimal-Dimension Counterexamples for Transfer-Matrix Trace Bootstraps at Orders 4 and 5

**Scope.** This report concerns finite-dimensional transfer matrices and trace-only finite-volume data. It does not prove or refute any statement about actual 4D SU(2) Wilson lattice gauge theory; the Clay problem remains open. All arithmetic is exact rational arithmetic.

## 1. Boundary being tested

For a Hermitian `d×d` transfer matrix `T`, periodic finite-volume partition functions are `Z_n = Tr(T^n)`, and the mass gap is `log(lambda_1/lambda_2)` when `lambda_1 > lambda_2`. Newton's identities imply:

1. traces `p_1,...,p_d` determine the characteristic polynomial and full spectrum;
2. therefore equal traces `p_1,...,p_K` with different spectra or gaps require `d >= K+1`;
3. if the Perron eigenvalue `lambda_1` is known in advance (for example `lambda_1=1` for a symmetric stochastic matrix), ambiguity requires `d >= K+2`.

Previously the `d=K+1` bound was attained by strictly positive rational symmetric positive-definite pairs only for `K=1,2,3`, and the Perron-known boundary `d=K+2` only for `K=2`. The all-orders positive construction uses dimension `2^K`. Below, exact ideal Prouhet-Tarry-Escott pairs and rational orthogonal conjugation attain the sharp dimension `d=K+1` at `K=4` and `K=5`, extend the Perron-known boundary to `K=3`, and show that even knowing the exact gap does not restore identifiability at `K=2`.

## 2. `K=4`, `d=5=K+1`

The centered integer multisets
```
A0 = {-8, -7, 1, 5, 9},      B0 = {-9, -5, -1, 7, 8}
```
have equal power sums through degree 4: `p_1=0`, `p_2=220`, `p_3=0`, `p_4=13684`; their first difference is `p_5(A0)-p_5(B0)=12600-(-12600)=25200`.

Adding the common constant `10` to every entry preserves equality of `p_0,...,p_4` (`p_0=5`) and the `p_5` mismatch, giving the positive spectra
```
Lambda_A = {19, 15, 11, 3, 2},      Lambda_B = {18, 17, 9, 5, 1}.
```
Exact rational orthogonal Givens rotations with parameters `t=p/q` (`c=(q^2-p^2)/(q^2+p^2)`, `s=2pq/(q^2+p^2)`) give rational orthogonal `H` and `T = H diag(Lambda) H^T`. The resulting `5×5` matrices are symmetric, entrywise strictly positive, positive definite (all leading principal minors positive), and satisfy:

- exact traces `p_1..p_4 = 50, 720, 11600, 195684` for both;
- `p_5(A)=3396800`, `p_5(B)=3371600`, difference `+25200`;
- gaps `log(19/15) ≈ 0.23639` vs `log(18/17) ≈ 0.05716`, distinct since `19·17=323 ≠ 270=18·15`;
- common rescaling by `1/50` gives `Tr=1` for both, equal normalized traces through order 4, unchanged gaps, and normalized order-5 mismatch `25200/50^5`.

Thus strict entrywise positivity and positive definiteness do not push the sharp dimension above `K+1=5` at `K=4`.

## 3. `K=5`, `d=6=K+1`

The triples `(1,9,10)` and `(5,6,11)` satisfy `1^2+9^2+10^2 = 5^2+6^2+11^2 = 182` and `1^4+9^4+10^4 = 5^4+6^4+11^4 = 16562`. Hence the symmetric multisets
```
{±1, ±9, ±10},      {±5, ±6, ±11}
```
have all odd power sums zero, equal `p_2 = 364`, equal `p_4 = 33124`, and first difference
`p_6 = 3062884 - 3667684 = -604800`.

Adding the common constant `12` preserves equality through degree 5 and the degree-6 difference, giving positive spectra
```
Lambda_A = {22, 21, 13, 11, 3, 2},      Lambda_B = {23, 18, 17, 7, 6, 1}.
```
Exact rational `6×6` Givens conjugation gives strictly positive rational symmetric positive-definite matrices with:

- exact traces `p_1..p_5 = 72, 1228, 23472, 472036, 9770352` for both;
- `p_6(A)=205745188`, `p_6(B)=206349988`, difference `-604800`;
- gaps `log(22/21) ≈ 0.04652` vs `log(23/18) ≈ 0.24512`, distinct since `22·18=396 ≠ 483=23·21`;
- all leading principal minors strictly positive.

This attains the sharp dimension `d=K+1=6` at `K=5`.

## 4. Known Perron eigenvalue / symmetric stochastic boundary at `K=3`, `d=5=K+2`

The size-4 degree-3 PTE pair `{45,23,19,1}` vs `{43,31,9,5}` has equal `p_1,p_2,p_3` and fourth-power difference `161280`. Scaling by `1/50` and adjoining the common simple Perron eigenvalue `1` gives
```
spec(A) = {1, 45/50, 23/50, 19/50, 1/50},
spec(B) = {1, 43/50, 31/50, 9/50, 5/50}.
```
Using the rational mutually orthogonal vectors
```
v0=(1,-1,1,-1,0), v1=(1,-1,-1,1,0), v2=(1,1,-1,-1,0), v3=(1,1,1,1,-4)
```
in `V = 1^perp ⊂ Q^5` (norms `4,4,4,20`), set `P_i = v_i v_i^T/||v_i||^2` and `T = J/5 + sum_i alpha_i P_i` with the four scaled eigenvalues assigned to `(v3,v0,v1,v2)`. Then `T` is rational symmetric, `T1=1` (symmetric doubly stochastic), and `T v_i = alpha_i v_i`.

The two resulting `5×5` matrices are strictly positive (minimum entries `1/50` and `7/250`), symmetric, doubly stochastic, and positive definite, with:

- equal traces `p_1=69/25`, `p_2=1354/625`, `p_3=29394/15625`;
- `p_4(A)=2690197/1562500`, `p_4(B)=2649877/1562500`, difference `2016/78125 = 161280/50^4`;
- gaps `log(10/9) ≈ 0.10536` vs `log(50/43) ≈ 0.15082`, distinct since `10·43=430 ≠ 450=9·50`.

This attains the shifted Perron-known boundary `d=K+2=5` at `K=3`.

## 5. Neighboring assumption: exact gap known does not restore identifiability

The triples `{1,1/2,0}` and `{15/14,2/7,1/7}` have equal sum `3/2` and equal sum of squares `5/4`. Scaling by `c=1/2` gives interiors
```
X = {1/2, 1/4, 0},      Y = {15/28, 1/7, 1/14},
```
which have equal `p_1=3/4`, equal `p_2=5/16`, and `p_3(X)-p_3(Y) = 9/64 - 3447/21952 = -45/2744`. Adjoining the common top eigenvalues `{2,1}` (all interior entries are `<1`) gives
```
Lambda_A = {2, 1, 1/2, 1/4, 0},      Lambda_B = {2, 1, 15/28, 1/7, 1/14}.
```
Both spectra have exact mass gap `log(2/1)=log 2` (top two eigenvalues `2>1`), equal `p_1=15/4` and `p_2=85/16`, but distinct spectra and
`p_3(A)=585/64`, `p_3(B)=201015/21952`, difference `-45/2744`.

Exact rational Givens conjugation produces strictly positive rational symmetric `5×5` matrices with these spectra; the first is positive semidefinite singular (one zero eigenvalue) and the second is positive definite. Thus exact finite-volume traces through order `K=2` together with the exact mass gap do not determine the spectrum or `Z_3`. Dimension 5 is not claimed minimal for this strengthened data set.

## 6. Reproducibility

All statements are verified by exact `fractions.Fraction` arithmetic in the accompanying deterministic pure-stdlib script (orthogonality, symmetry, strict entrywise positivity, leading principal minors, eigenvector certificates, trace powers, power-sum identities, and gap-ratio distinctions). No floating-point comparison enters any certificate; decimals above are diagnostics only.

**Open leaves.** General `d=K+1` sharpness for all `K>=6`; minimal dimension under the equal-trace-plus-equal-gap constraint; locality-constrained 3D/4D transfer-matrix bootstrap; and actual 4D SU(2) Wilson existence, mass gap, continuum limit, and Clay remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
