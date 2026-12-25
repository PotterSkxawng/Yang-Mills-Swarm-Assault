# A kernel-checked finite algebraic core for alternate-framework Yang-Mills bootstraps: loop moments, sharp truncation intervals, and dimension-sharp trace pairs

**Scope.** This note records exact finite and model-class results bearing on alternate-framework routes to 4D SU(2) Wilson lattice gauge theory: Schwinger-Dyson/IBP moment bootstraps on a single plaquette, finite-volume trace-only transfer-matrix bootstraps, and a cut-rank finite certificate for blocked Wilson character expansions. **Actual 4D SU(2) Wilson existence, the mass gap, and the Clay problem remain OPEN; no result below is a 4D Wilson theorem.** All claims are exact finite algebraic statements or explicitly marked model-class/computational statements.

## 1. Results

### Result 1 - All-order Prouhet counterexample family for single-plaquette loop moments (counterexample)

Let `t = chi_{1/2}(U)` and `m_k = ∫ t^k dμ` for a central class probability measure `μ` on `SU(2)`. The winding-`n` single-plaquette Wilson loop is `W_n = ∫ P_n(t)dμ`, where `P_n(t) = 2T_n(t/2)` is monic of degree `n`: `P_1=t, P_2=t^2−2, P_3=t^3−3t, P_4=t^4−4t^2+2, P_5=t^5−5t^3+5t, P_6=t^6−6t^4+9t^2−2`.

For every `K ≥ 1`, with `m = K+1`, let `A_m` and `B_m` be the even/odd-popcount subsets of `{0,...,2^m−1}` and map `a ↦ φ(a) = (2a − (2^m−1))/2^m ∈ (−1,1)`. The uniform probability measures `μ_A, μ_B` on `φ(A_m), φ(B_m)` are rational atomic class measures with

- `W_n(μ_A) = W_n(μ_B)` for `n = 1,...,K`;
- `W_m(μ_A) − W_m(μ_B) = (−1)^m m! 2^{(2−m−m^2)/2} ≠ 0`.

First values: `m=2: +1/2`, `m=3: −3/16`, `m=4: +3/64`, `m=5: −15/2048`, `m=6: +45/65536`. Explicitly, at `m=2`, `μ_A = (1/2)(δ_{3/4}+δ_{−3/4})`, `μ_B = (1/2)(δ_{1/4}+δ_{−1/4})`; both have `W_1=0` and `W_2` differs by `+1/2`. Thus no finite collection `W_1,...,W_K` of single-plaquette loop moments determines `W_{K+1}`.

### Result 2 - Sharp finite-truncation interval and IBP residual (single plaquette)

With unnormalized single-plaquette Gibbs density `e^{xt}√(4−t²)dt`, integration by parts gives the exact hierarchy
`4k m_{k−1} − (k+3)m_{k+1} + x(4m_k − m_{k+2}) = 0` (`k ≥ 0`).

At `x=0`, the recursion gives the Haar/Catalan moments `m_{2j}=C_j` (`1,1,2,5,14,42,...`), odd moments `0`. The seed measure `ν = (1/10)(δ_{√3}+δ_{−√3}) + (2/5)(δ_{1/√2}+δ_{−1/√2})` satisfies the identities for `k=0..4` and has exact residual `−4` at `k=5` (`20m_4−8m_6 = 40−44`).

For positive measures on `[−2,2]` with `m_0..m_5 = (1,0,1,0,2,0)` (degree-≤4 truncation), PSD of the Hankel matrix and localizing matrix reduce to `det[[1,2],[2,M]] = M−4 ≥ 0` and `det[[3,2],[2,8−M]] = 20−3M ≥ 0` for `M=m_6`. Hence
`4 ≤ m_6 ≤ 20/3`, equivalently `−1 ≤ W_6 = m_6−5 ≤ 5/3`.
Both endpoints are attained by positive atomic measures: `μ_L = (1/2)δ_0 + (1/4)(δ_{√2}+δ_{−√2})` gives `m_6=4, W_6=−1`; `μ_U = (1/20)(δ_2+δ_{−2}) + (9/20)(δ_{√(2/3)}+δ_{−√(2/3)})` gives `m_6=20/3, W_6=5/3`. The seed `ν` has `m_6=11/2, W_6=+1/2`, strictly interior.

General truncation `N`: for `N=2k−2` (`k≥2`), `W_{2k} ∈ [−1, 1+2/k]` (and `W_2 ∈ [−2,2]`); for `N=2j+1`, `W_{2j+3} ∈ [−(j+3)/(j+2), (j+3)/(j+2)]`.

### Result 3 - Dimension-sharp fixed-dimension trace-bootstrap counterexamples (model class)

For `d×d` Hermitian `T`, Newton identities show traces `Tr(T^n)`, `n=1..d`, determine the characteristic polynomial and spectrum; if the Perron eigenvalue is known, traces through `d−1` determine the remaining spectrum. Hence equal traces through `K` with different spectrum require `d ≥ K+1` (`d ≥ K+2` in the Perron-known case). The bound is sharp:

- **`K=1, d=2=K+1`:** `A_2=[[1,1/2],[1/2,1]]`, `B_2=[[1,1/4],[1/4,1]]`; `Tr=2` both, `Tr²=5/2` vs `17/8`; spectra `{3/2,1/2}` vs `{5/4,3/4}`; gaps `log 3` vs `log(5/3)`.
- **`K=2, d=3=K+1`:** `A_3=[[3,1,1],[1,3,1],[1,1,3]]`, `B_3=[[3,1/3,1/3],[1/3,3,5/3],[1/3,5/3,3]]`; `Tr=9, Tr²=33` both; `Tr³=141` vs `1225/9`; characteristic polynomials `x³−9x²+24x−20` and `x³−9x²+24x−496/27`; spectra `{5,2,2}` vs `{4/3,(23±√33)/6}`; gaps `log(5/2)` vs `log((23+√33)/(23−√33))` (different since `339² ≠ 33·23²`).
- **`K=3, d=4=K+1`:** `M_1 = [[22,1,10,12],[1,22,12,10],[10,12,22,1],[12,10,1,22]]`, `M_2 = [[22,2,4,15],[2,22,15,4],[4,15,22,2],[15,4,2,22]]`; traces `Tr¹,Tr²,Tr³ = 88, 2916, 110152` equal, `Tr⁴ = 4510788` vs `4349508` (`+161280`); Hadamard spectra `{45,23,19,1}` vs `{43,31,9,5}`; gap ratios `45/23` vs `43/31` (different since `45·31=1395 ≠ 989=43·23`).
- **Perron-normalized stochastic `K=2, d=4=K+2`:** `P_1 = (1/24)[[12,1,5,6],[1,12,6,5],[5,6,12,1],[6,5,1,12]]`, `P_2 = (1/24)[[12,2,3,7],[2,12,7,3],[3,7,12,2],[7,3,2,12]]`; strictly positive, symmetric, doubly stochastic; spectra `{1,1/12,5/12,1/2}` vs `{1,1/6,1/4,7/12}`; `Tr=2` and `Tr²=103/72` both, `Tr³=115/96` vs `39/32` (difference `−1/48`); gaps `log 2` vs `log(12/7)`.

Each pair is symmetric, entrywise strictly positive, and positive definite; the mass-gap ratios differ. All matrices are rational finite-dimensional model-class transfer matrices, not 4D Wilson transfer operators.

### Result 4 - Tensor-network cut-rank and cumulant finite certificate

For `chi_n` normalized by `chi_n(I)=n+1`, the kernel `(A,B) ↦ chi_n(AB)` has exact flattening rank `(n+1)^2`; a class function `W=Σ b_n chi_n` has rank `Σ_{n:b_n≠0}(n+1)^2` across a boundary bipartition. Matching leading character coefficients through level `N` therefore requires total bond dimension
`D ≥ S_N := Σ_{n=0}^N (n+1)^2 = (N+1)(N+2)(2N+3)/6`,
with `S_0..S_10 = 1,5,14,30,55,91,140,204,285,385,506`. The cumulants `μ_n=[z^n] log _0F_3(;2,2,2;z)` satisfy `μ_1=1/8`, `μ_2=−19/3456`, `μ_3=31/82944`, and are nonzero with alternating sign through `n=40`; the finite-`N` single-plaquette exponential closure mismatch is `−μ_{N+1} ≠ 0`.

### Result 5 - Independent exact positive rational realizations at `K=3` and `K=4`

Using the Thue-Morse spectra `A_4/B_4` (8 points) and `A_5/B_5` (16 points) and published rational orthogonal Givens conjugations, exact reconstruction gives strictly positive rational symmetric matrices `T_A = H D_A H^T`, `T_B = H D_B H^T` with:

- `K=3` (8×8): spectra `{0,3,5,6,9,10,12,15}` vs `{1,2,4,7,8,11,13,14}`; traces through order 3 equal `(60,620,7200)`, order 4 differs by `+1536`; normalized partition difference `+2/16875`; gaps `log(5/4)` vs `log(14/13)`.
- `K=4` (16×16): Thue-Morse spectra `{0,3,5,6,9,10,12,15,17,18,20,23,24,27,29,30}` vs `{1,2,4,7,8,11,13,14,16,19,21,22,25,26,28,31}`; traces through order 4 equal `(248,5208,123008,3098760)`, order 5 differs by `−122880`; normalized difference `−15/114516604`; gaps `log(30/29)` vs `log(31/28)`.

### Result 6 - One-plaquette convolution-walk gap brackets (single plaquette, certified intervals)

For `g(x) = 1 − I_2(2x)/I_1(2x)`, exact positive-term Bessel series bounds with geometric tails give certified brackets at ten rational points `x ∈ {1/4,1/2,3/4,1,3/2,2,3,4,5,10}`, all of width `≤ 10^{−60}`, with 12-decimal values `0.876282071722, 0.759806276130, 0.655855992931, 0.566872573278, 0.432076350693, 0.341952732641, 0.237273924251, 0.180750589644, 0.145814691676, 0.074012251417`. The brackets are strictly decreasing. This operator is the central convolution random walk, **not** the one-plaquette Gibbs heat-bath sampler (whose gauge-invariant update is a rank-one resampling projection with gap exactly `1`); it is not the local 4D link heat bath.

## 2. Machine-checked Lean core

`MoonshotCoreW40.lean` (pure `Init`, exact `Int`/`Nat`, no Mathlib) compile-checks under Lean `v4.37.0-rc2` with exit code 0 and contains 51 theorems:

- **Loop-moment/IBP/interval core:** Prouhet loop-moment equalities and exact first differences for `m=2..6`; explicit endpoint measures `μ_L, μ_U` with `m_6=4`/`W_6=−1` and `30m_6=200`/`30W_6=50`; `ν` IBP satisfaction for `k≤4` and scaled residual `−8` at `k=5`; x=0 Catalan values/recurrence; algebraic identities `hankelMinor M = M−4`, `locMinor M = 20−3M` and interval equivalence; Haar moments and loop values.
- **Transfer-matrix core:** integer-scaled positive symmetric pairs `A_2/B_2` (2×2), `A_3/B_3` (3×3), `M_1/M_2` (4×4), stochastic `P_1/P_2` (4×4); positivity (Boolean checker plus soundness proof), exact trace powers and mismatches, characteristic polynomials and Newton `d=2,3` reconstruction identities, exact eigenvector/Hadamard-diagonalization certificates, and rational gap comparisons.
- **Cut-rank core:** `S_N` values and closed-form agreement for `N≤10`, cube bound `11³≤3·506`, and the 4×4 `chi_1` flattening permutation matrix satisfying `P²=I_4`.

`AxiomAudit.lean` prints axioms for all 51 theorems: every theorem either depends on no axioms or on a subset of `propext`, `Classical.choice`, `Quot.sound`; zero `sorryAx`, zero nonstandard axioms. Comment-stripped source contains no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `opaque`, `implemented_by`, or `extern`, and no `#eval`.

**Coverage boundary.** The general-`m` Thue-Morse generating-function proof, general-`N` Gaussian-quadrature endpoint theory, general-`d` Newton theorem, Stieltjes-transform uniqueness, log monotonicity, and real-support realization are standard prose/analysis, not Lean theorems. The independent exact Python certificate (`check_w40_certificate.py`) passes 182 checks, covering Prouhet `m≤10`, intervals `N≤20`, `S_N`/bounds `N≤60`, cumulants `n≤40`, flattening ranks `d≤6`, the ten Bessel brackets, and exact reconstruction of the 8×8/16×16 positive pairs; an audit script replays the seven upstream certificates (all PASS, zero FAIL) and checks constant/scope fidelity.

## 3. Artifacts and reproduction

- `MoonshotCoreW40.lean` - Lean 4 core, 51 theorems, `import Init` only.
- `AxiomAudit.lean` / `axiom_audit.log` - `#print axioms` audit for all 51 theorems.
- `check_w40_certificate.py` / `.log` - independent exact rational certificate (182 PASS / 0 FAIL).
- `fidelity_audit.py` / `.log` - replays and statement/hygiene audit (26 PASS / 0 FAIL).

Reproduction from the artifact directory:

```sh
lean MoonshotCoreW40.lean
python3 check_w40_certificate.py
python3 fidelity_audit.py
```

**Labels (stated once).** `PROVED` (Lean-kerneled finite statements with standard axioms): the 51 theorems of `MoonshotCoreW40.lean`. `COUNTEREXAMPLE` (finite/model-class): all-K single-plaquette loop-moment ambiguity; dimension-sharp trace-bootstrap pairs and Perron-normalized stochastic pair. `PROVED` (exact Python/model-class): general-K Prouhet formula, interval formulas checked through `N=20`, exact 8×8/16×16 positive rational realizations, cut-rank `S_N` bounds, certified Bessel intervals. `OPEN`: actual 4D SU(2) Wilson existence, mass gap, continuum, and Clay problem; 4D multi-plaquette exact RG, tensor-network truncation tails, 4D loop equations, local 4D heat-bath and volume-uniform spectral gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
