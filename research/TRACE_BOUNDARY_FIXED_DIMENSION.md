# Sharp Fixed-Dimension Boundary and Counterexamples for Transfer-Matrix Trace Bootstraps

**Scope.** This report concerns finite-dimensional transfer matrices and trace-only finite-volume data. It does not prove or refute any statement about actual 4D SU(2) Wilson lattice gauge theory; the Clay problem remains open. All arithmetic is exact (rational).

## 1. Main result: dimension-sharp trace boundary

Let `T` be a Hermitian `d×d` transfer matrix, with periodic partition functions `Z_n=Tr(T^n)` and eigenvalues `λ_1≥...≥λ_d≥0`. The mass gap is `log(λ_1/λ_2)` when `λ_1>λ_2`.

**Theorem (Newton trace boundary).**
1. The traces `p_n=Tr(T^n)`, `n=1,...,d`, determine the characteristic polynomial and hence the full spectrum and mass gap. Newton's identities are
   `k e_k = ∑_{i=1}^k (-1)^{i-1} e_{k-i} p_i`, and `χ_T(x)=x^d-e_1x^{d-1}+...+(-1)^d e_d`.
2. Therefore equal traces `p_1,...,p_K` with different spectra or gaps require matrix dimension `d≥K+1`.
3. If the Perron eigenvalue `λ_1` is known in advance (for example `λ_1=1` for a symmetric stochastic matrix), then `p_1,...,p_{d-1}` determine the remaining eigenvalues `λ_2,...,λ_d` via `p_n-λ_1^n`. Equal traces through order `K` with different gaps then require `d≥K+2`.

The bound `d≥K+1` is sharp for `K=1,2,3` by the strictly positive rational symmetric positive-definite pairs below. It improves the previous trace-only counterexample dimension `2^(K+1)` (at `K=2`, dimension 4 is reduced to 3; at `K=3`, dimension 16 is reduced to 4). For `K≥4`, `d≥K+1` is a rigorous lower bound; achievability in dimension `K+1` is the ideal Prouhet-Tarry-Escott problem and is not claimed here.

## 2. Explicit minimal-dimension pairs

All matrices below are rational, symmetric, entrywise strictly positive, and positive definite; Perron-Frobenius gives a simple top eigenvalue. All claims are checked with exact rational arithmetic.

### `K=1`, `d=2=K+1`
```
A2 = [[1, 1/2], [1/2, 1]]      B2 = [[1, 1/4], [1/4, 1]]
```
`Tr=2` for both; `Tr A2²=5/2`, `Tr B2²=17/8`. Spectra `{3/2,1/2}` and `{5/4,3/4}`; gaps `log 3` versus `log(5/3)`.

### `K=2`, `d=3=K+1`
```
A3 = [[3, 1, 1], [1, 3, 1], [1, 1, 3]]
B3 = [[3, 1/3, 1/3], [1/3, 3, 5/3], [1/3, 5/3, 3]]
```
`Tr=9` for both; `Tr²=33` for both; `Tr³=141` versus `1225/9` (difference `44/9`). Spectra `{5,2,2}` and `{4/3,(23+√33)/6,(23-√33)/6}`. Gaps `log(5/2)` versus `log((23+√33)/(23-√33))`; they differ because equality would force `√33=339/23`, false since `339²≠33·23²`. Normalized traces `Tr(T^n)/(Tr T)^n` agree at `n=1` (`1`) and `n=2` (`11/27`) and first differ at `n=3`.

### `K=3`, `d=4=K+1`
For the symmetric family `M=tI+N(a,b,c)`,
```
N(a,b,c) = [[0,a,b,c],[a,0,c,b],[b,c,0,a],[c,b,a,0]]
```
the Hadamard eigenvectors give eigenvalues `{t+a+b+c, t+a-b-c, t-a+b-c, t-a-b+c}` and invariants
`Tr N²=4(a²+b²+c²)`, `Tr N³=24abc`, `Tr N⁴=4q²+16(a²b²+a²c²+b²c²)` with `q=a²+b²+c²`.
Take `t=22` and triples `(1,10,12)` and `(2,4,15)`: both have `q=245` and product `120`.
```
M1 = [[22,1,10,12],[1,22,12,10],[10,12,22,1],[12,10,1,22]]
M2 = [[22,2,4,15],[2,22,15,4],[4,15,22,2],[15,4,2,22]]
```
Exact traces: `Tr=88`, `Tr²=2916`, `Tr³=110152` for both; `Tr⁴=4510788` versus `4349508` (difference `161280`). Spectra `{45,23,19,1}` and `{43,31,9,5}`; gaps `log(45/23)` versus `log(43/31)`, distinct since `45·31≠43·23`.

## 3. Known Perron eigenvalue / stochastic normalization

If the top eigenvalue is fixed to `1` (symmetric doubly stochastic transfer matrix), the threshold shifts to `d≥K+2`. For `K=2`, `d=4`:
```
P1 = (1/24)*[[12,1,5,6],[1,12,6,5],[5,6,12,1],[6,5,1,12]]
P2 = (1/24)*[[12,2,3,7],[2,12,7,3],[3,7,12,2],[7,3,2,12]]
```
Both are strictly positive, symmetric, doubly stochastic, and positive semidefinite with simple top eigenvalue `1`; spectra `{1,1/12,5/12,1/2}` and `{1,1/6,1/4,7/12}`. Thus `Tr=2` both, `Tr²=103/72` both, while `Tr³=115/96` versus `39/32` (difference `-1/48`). Gaps are `log 2` versus `log(12/7)`.

## 4. Other normalizations and all-order data

- **Trace-one / spectral radius ≤1.** Common rescaling `T↦cT` preserves all matched traces and gap differences. In particular `A3/9` and `B3/9` have `Tr=1`, equal `Tr²=11/27`, different `Tr³`, and spectral radius `<1`. Density normalization does not restore identifiability.
- **All-order moments.** For a compact positive self-adjoint trace-class operator with spectrum in `[0,M]`, the full sequence `Tr(T^n)` for all `n≥1` is a Hausdorff moment sequence and determines the spectral multiplicity measure uniquely, hence the spectrum and gap. The obstruction is finite-order data, not infinite dimensionality.

## 5. Reproduction

The accompanying pure-Python standard-library script `TRACE_BOUNDARY_CHECKS.py` verifies every exact rational identity, positivity/positive-definiteness condition, eigenvalue certificate, normalized trace, stochastic pair, and rescaling assertion using `fractions.Fraction` only. Running `python3 TRACE_BOUNDARY_CHECKS.py` produces `TRACE_BOUNDARY_CHECKS.log` with `SUMMARY PASS=56 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
