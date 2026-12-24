# Strictly positive rational transfer-matrix counterexamples to trace-only bootstrap for all K

**Scope labels (stated once):** `PROVED` (all K ≥ 1, exact model class) and `PROVED` (exact rational certificates, 218 PASS / 0 FAIL). This is an exact counterexample for trace-only transfer-matrix bootstrap in 1D classical chains; it is **not** an actual 4D SU(2) Wilson lattice gauge theory theorem. Actual 4D SU(2) Wilson existence, mass gap, and the Clay problem remain `OPEN`.

## Result

For every `K ≥ 1`, put `m = K+1` and partition `{0,1,...,2^m−1}` by parity of binary digit sum:
`A_m = {a : popcount(a) even}`, `B_m = {b : popcount(b) odd}`. Each class has size `2^{m−1} = 2^K`.
Let `D_A = diag(a : a ∈ A_m)` and `D_B = diag(b : b ∈ B_m)` with entries sorted increasingly.

**Theorem.** For every `K ≥ 1` there exist two strictly positive rational symmetric matrices `T_A, T_B` of dimension `n = 2^K`, realizable as nearest-neighbor transfer matrices of 1D classical chains, such that:

1. `T_A` and `T_B` are isospectral to `D_A` and `D_B` respectively.
2. `Tr(T_A^r) = Tr(T_B^r)` for `r = 1,...,K`, and
   `Tr(T_A^{K+1}) − Tr(T_B^{K+1}) = (−1)^{K+1} (K+1)! 2^{K(K+1)/2} ≠ 0`.
3. The normalized vacuum traces `Z_r = Tr(T^r)/D_m^r`, with `D_m = 2^{m−2}(2^m−1)`, agree for `r = 1,...,K` and differ at `r = K+1` by the exact nonzero rational `(−1)^m m! 2^{m(m−1)/2}/D_m^m`.
4. The Perron-Frobenius mass gaps `−log(λ_2/λ_1)` differ. For `K=1` they are `∞` and `log 2`; for `K≥2`, with `x = 2^m ≥ 8`, the unordered pair of gap ratios `λ_1/λ_2` is
   `(x−1)/(x−4)` and `(x−2)/(x−3)`, which differ by `(2x−5)/((x−4)(x−3)) > 0`.

Thus exact knowledge of finitely many vacuum traces `Z_1,...,Z_K` does not determine the transfer-matrix mass gap, even restricted to strictly positive rational symmetric matrices of the minimal Thue-Morse dimension `2^K`.

For `K = 2` the spectra are `{0,3,5,6}` and `{1,2,4,7}`, with traces `14, 70` equal and `368` vs `416` differing by `−48`; gaps `log(6/5)` vs `log(7/4)`.

## Proof

### 1. Power-sum identity

The Thue-Morse generating identity is
`Σ_{a∈A_m} e^{at} − Σ_{b∈B_m} e^{bt} = ∏_{j=0}^{m−1} (1 − e^{2^j t})`.
Near `t=0` the product equals `(−1)^m 2^{m(m−1)/2} t^m + O(t^{m+1})`. Comparing coefficients gives `Σ_{A_m} a^r = Σ_{B_m} b^r` for `0 ≤ r < m` and the nonzero difference `(−1)^m m! 2^{m(m−1)/2}` at `r=m`. Also `Σ A_m = Σ B_m = 2^{m−2}(2^m−1)`.

### 2. Rational Cayley conjugation

Let `n = 2^{m−1} = 2^K` and let `A` be the `n×n` rational skew-symmetric matrix with `A_{ij} = −1` for `i<j`, `A_{ji} = +1` for `i<j`, `A_{ii}=0`. For an integer `N > ||A||`, define
`Q_N = (N I − A)(N I + A)^{−1} = (I − A/N)(I + A/N)^{−1}`.
Then `Q_N` is rational and orthogonal (`Q_N^T Q_N = I`, since `A^T=−A`), and we set
`T_A^{(N)} = Q_N D_A Q_N^T`, `T_B^{(N)} = Q_N D_B Q_N^T`.
Each is rational symmetric and satisfies `Q_N^T T^{(N)} Q_N = D`, so its spectrum is exactly the diagonal entries of `D`.

### 3. Strict positivity for large N

As `N→∞` (entrywise, with `m` fixed),
`Q_N = I − 2A/N + O(N^{−2})`, hence
`T^{(N)} = D + (2/N)(D A − A D) + O(N^{−2})`.

- For `i<j`, `(D A − A D)_{ij} = (d_i − d_j)A_{ij} = d_j − d_i > 0` because all subset sums in a parity class are distinct and sorted. Thus `T_{ij}^{(N)} = (2/N)(d_j − d_i) + O(N^{−2}) > 0` for all sufficiently large `N`.
- Diagonal entries with `d_i>0` satisfy `T_{ii}^{(N)} = d_i + O(N^{−1}) > 0`.
- The only zero diagonal entry is the empty-subset entry `d_0=0` of `D_A`. Its matrix entry is `T_{00}^{(N)} = Σ_k d_k (Q_N)_{0k}²`. Since `(Q_N)_{0k} = −2A_{0k}/N + O(N^{−2}) = 2/N + O(N^{−2})` for every `k>0`, and `(Q_N)_{00}=1+O(N^{−2})`, we get
  `T_{00}^{(N)} = (4/N²) Σ_{k>0} d_k + O(N^{−3}) > 0`
  for all sufficiently large `N`.

Therefore, for every `K≥1`, all entries of both `T_A^{(N)}` and `T_B^{(N)}` are strictly positive rationals for every sufficiently large integer `N`.

### 4. Traces and gaps

Isospectrality gives `Tr(T^r) = Σ_a a^r` (resp. `Σ_b b^r`), so the power-sum identity gives (2) and (3). Strict positivity plus symmetry makes each matrix irreducible and primitive, so the top eigenvalue is simple and the Perron-Frobenius mass gap `−log(λ_2/λ_1)` is well defined. For `K=1`: `D_A` has spectrum `{0,3}` (gap `∞`), `D_B` has `{1,2}` (gap `log 2`). For `K≥2`, `m=K+1≥3` and `x=2^m≥8`; the top two entries of the two parity classes are `(x−1, x−4)` and `(x−2, x−3)` in one order or the other, giving the two ratios above and the strict difference `(2x−5)/((x−4)(x−3))>0`.

## Explicit certified witnesses

The pure Python 3 standard-library script `checks.py` uses exact `Fraction` arithmetic only (deterministic, no file reads) and checks `Q^T Q=I`, symmetry, `Q^T T Q=D`, strict positivity of every entry, exact matrix trace powers, trace agreement/difference, and the gap-ratio formulas. Output `checks.log`: **218 PASS / 0 FAIL**.

Explicit witnesses:
- `K=1`, `m=2`, `n=2`, `N=3`: `T_A` entries in `[27/25, 48/25]`, `T_B` entries in `[12/25, 41/25]`; traces `(3,9)` vs `(3,5)`, difference `4`.
- `K=2`, `m=3`, `n=4`, `N=20`: minimum entries `0.022560205` (`T_A`) and `0.177863202` (`T_B`); traces `(14,70,368)` vs `(14,70,416)`, difference `−48`.
- `K=3`, `m=4`, `n=8`, `N=100`: minimum entries `0.0131293939` (`T_A`) and `0.00138669118` (`T_B`); traces `(60,620,7200,89924)` vs `(60,620,7200,88388)`, difference `1536 = 4!·2^6`.

The check log also verifies the power-sum identities for `m=2..10`, closed-form gap ratios for `m=2..12`, and the perturbation sign structure. The matrices are generated deterministically by the construction in `checks.py`.

## Scope and credit

This is a 1D transfer-matrix/model-class counterexample to trace-only bootstrap. It does not address actual 4D SU(2) Wilson lattice gauge theory: locality/dimension constraints, off-diagonal gauge-invariant loop correlators, reflection-positivity geometry of 4D slabs, and the actual Wilson measure are untouched. Actual 4D SU(2) Wilson existence, mass gap, and the Clay problem remain `OPEN`.

Credit: the Thue-Morse/Prouhet trace-equality construction and the `K=2` spectra/constants are from the prior in-house transfer-matrix bootstrap report; this note supplies the all-`K` rational Cayley conjugation to strictly positive matrices, the explicit `K=1,2,3` rational certificates, the gap-ratio closed form, and the dimension correction (`2^K`, not `2^{K+1}`). No external downloads or unlicensed material were used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
