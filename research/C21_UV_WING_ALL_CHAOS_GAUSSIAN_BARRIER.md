# All-chaos Gaussian resampling-Poincaré barrier and boundary counterexamples for the UV-wing `(GC*)` / `(CD-poly-W)` problem

## Status

Actual 4D SU(2) Wilson targets `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, and `(SVG-W)` remain **OPEN**. The full-range `(H2)_diag` no-go remains **PROVED-CONDITIONAL** on quoted Cor. 166/102/Theorem 64 plus `(GC*)`/`(CD-)`. No 4D Wilson or Clay claim is made.

## Theorem (PROVED, Gaussian model class)

Let `X` be a centered Gaussian vector on a finite torus with covariance satisfying `m I ⪯ C ⪯ M I`, `0 < m ≤ M < ∞`. For cube side `n`, let `P_x f = E[f | X_{V_x^c}]` and
\[
E_n(f)=\frac{1}{n^4}\sum_x \mathbb{E}\big[\operatorname{Var}(f\mid X_{V_x^c})\big].
\]
Then for every real `f ∈ L²(μ)` (no linearity, degree, locality, boundedness, or chaos restriction),
\[
E_n(f)\ \ge\ \frac{m}{M}\,\operatorname{Var}(f).
\]
Equivalently the resampling-Poincaré constant satisfies `λ_n(μ) ≥ m/M` everywhere on `L²`, and in particular on all bounded real gauge-invariant observables.

**Proof.** Let `H` be the first Wiener chaos with inner product `⟨a·X,b·X⟩ = a^T C b`. For cube `V_x`, `T_x = P_x|_H` is the orthogonal projection onto `span{X_i : i∉V_x}`; write `D_x = I−T_x`. Since `C ⪰ mI` implies `(C^{-1})_{V_xV_x} ⪯ m^{-1}I`, the conditional covariance `K_{V_x} = ((C^{-1})_{V_xV_x})^{-1} ⪰ mI`. Each site lies in exactly `n^4` anchored cubes, so for `h=a·X`,
`E_n(h) = n^{-4}Σ_x a_{V_x}^T K_{V_x} a_{V_x} ≥ m||a||² ≥ (m/M)||h||²`.
Thus `B := n^{-4}Σ_x D_x ⪰ (m/M)I` on `H`. For any orthogonal projection `T` and any `k≥1`, on `H^{⊗k}` the operator inequality
`I − T^{⊗k} ⪰ k^{-1}Σ_{j=1}^k I⊗…⊗(I−T)⊗…⊗I`
holds (on a basis with `q` factors in `ker T`, the left eigenvalue is `1_{q≥1}` and the right is `q/k≤1_{q≥1}`). Averaging over cubes and using `B ⪰ (m/M)I` gives `n^{-4}Σ_x(I−T_x^{⊗k}) ⪰ (m/M)I`. Gaussian conditioning acts on the `k`-th Wiener chaos as `T_x^{⊗k}`; orthogonal Wiener-chaos decomposition and preservation of chaos by every `P_x` therefore yield `E_n(f_k)≥(m/M)||f_k||²` for each chaos component, and summing over `k` gives `E_n(f)≥(m/M)Var(f)`. ∎

An independent proof via the one-body reduced density matrix of symmetric tensors (`P_x^{⊗k} ≤ P_x ⊗ I^{⊗(k−1)}`) was also obtained within this campaign; both arguments give the same theorem.

## Sharpness (PROVED algebra; exact rational checks)

For `C = mI + (M−m)vv^T` with `v=(1,…,1)/√N`, singleton cubes, and linear `L=ΣX_i`, the exact ratio is
\[
\frac{m}{M}+\frac{m(M-m)}{M(MN-(M-m))}\ \longrightarrow\ \frac{m}{M}\qquad(N\to\infty).
\]
At `m=1, M=3` this is `N/(3N−2)`: `2/5, 4/11, 8/23, 16/47, 32/95, 512/1535` for `N=4,8,16,32,64,1024`. Hence `m/M` is sharp as a dimension-uniform constant. Two-site exact checks (`C=[[2,1],[1,2]]`, `m=1,M=3`) give ratios `1/2` (linear), `3/5` (quadratic Wick `X_1X_2−1`), and `7/8` (quadratic common mode `Y²−6`), all `≥1/3`.

## Boundary counterexamples (COUNTEREXAMPLE, abstract models only)

1. **Non-Gaussian parity law.** Uniform on even-parity bits `{±1}^N` (`N=4` or `6`) has zero means and covariance `I_N` (`m=M=1`), yet `f=X_1` has `Var(f)=1` and `E_1(f)=0` (every singleton cube exterior determines `X_1` by parity). Exact enumeration verifies all states and zero conditional variances. Thus covariance bounds/pairwise independence alone do not imply the barrier without Gaussianity.
2. **Degenerate Gaussian `m=0`.** `C=[[1,1],[1,1]]` gives `X_0=X_1=Z` almost surely; `f=Z²−1` has `Var=2`, `E_1(f)=0`. The lower bound `m>0` is necessary.

## Consequence for Gaussian and Wilson witnesses

Any centered Gaussian field with uniformly bounded covariance condition number `M/m` has `λ_n ≥ m/M > 0` and cannot witness `(GC*_1)`, regardless of nonlinearity, oscillation, nonlocality, block/fibre structure, higher chaos, or Gaussian random-environment/tensor-network organization. Any Gaussian witness on the UV wing needs `M_k/m_k → ∞` (as in massless free Maxwell, where the covariance condition number grows like `L_k²`, consistent with nonconstructive free-Maxwell `(GC*)`). Actual SU(2) Wilson is non-Gaussian; the parity counterexample shows second-moment/covariance information alone cannot settle its `(GC*)`/`(CD-poly-W)` status. Those targets remain `OPEN`.

## Labels

Gaussian all-chaos theorem, proof, sharpness, and exact rational enumeration: **PROVED**. Wilson full-range no-go: **PROVED-CONDITIONAL** on quoted Cor. 166/102/Theorem 64 plus `(GC*)`/`(CD-)`. Parity and degenerate-Gaussian boundary: **COUNTEREXAMPLE** (abstract models only). Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`: **OPEN**. Clay problem: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
