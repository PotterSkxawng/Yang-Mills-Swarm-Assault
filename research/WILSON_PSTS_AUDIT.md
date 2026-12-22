# WILSON_PSTS_AUDIT - the "Wilson system is a PSTS" step (Prop. 29) and the strong-coupling `(M°)`/box-bound inputs of v4

**Subject:** Deep Bhattacharjee et al., *Proof of the Yang-Mills Mass Gap from a Finite-Volume Bound*,
Preprints.org `202611.1282.v4` (8 Dec 2026, 448 pp, unrefereed), DOI `10.20944/preprints202611.1282.v4`.
**Sources (read-only):** `[internal archive]`
(sha256 `ef1670bf946786b7a7557eeb972f20b982a035d4e784f69ba1781304178d6a8c`; page markers
"N of 447"), shared audits `research/V4_CORE_AUDIT.md`, `research/report_LEAN_REPORT.md`,
`research/report_LEAN_REPORT.md`, `reviews/report_W8-A_review.md`, `review notes`,
`research/V5_AUDIT.md`, `research/CUBE_AUDIT.md`, `CONOPS.md`; Lean sources
`lean/YM/report/{Constants,PSTS,Exchange,Ascent}.lean`, `lean/YM/report/{Tuning,Bridge,Endgame,Target,Phase}.lean`,
`lean/YM/report/Definitions.lean`.
**Labels:** `QUOTE` (verbatim from v4, spacing/line-wrap and OCR-lost fractions cleaned; page = "N of 447"
marker in the extraction), `PROVED` (checked/re-derived here), `PROOF SKETCH WITH GAPS`,
`CLAIMED` (stated in v4 / reported by report, not line-by-line re-verified here), `OPEN`, `RED FLAG`.

---

## 0. Verdict at a glance

1. **Statement-level match: yes.** v4's PSTS definition (§11.1, p. 75-76) and Proposition 29
   (p. 76) match report's `PSTS`/`TransferSpectrum` encoding at the level of the finite-torus partition
   function. The operator formulation (P2) of v4 and report's eigenvalue-sequence formulation are
   mathematically equivalent given the standard spectral theorem for compact self-adjoint operators
   (and conversely a diagonal operator on `ℓ²(ℕ)`). There is **no statement-level contradiction**.
   report's `TransferSpectrum` is *weaker* than Prop. 29 in one respect (it does not require the top
   eigenvalue to be simple); Prop. 29's "simple" is extra and is not needed by the report core.
2. **Prop. 29 itself is `CLAIMED` (not formalized, not re-verified line-by-line), but no red flag was
   found in its statement or proof outline.** Its proof ingredients are standard: Lemma 11 transfer
   operator (continuous, symmetric, strictly positive kernel; Hilbert-Schmidt; trace identity), the
   positivity of the transfer kernel `K` as a positive-definite operator (Schur-product / tensor
   inner-product expansion - *not* merely pointwise positivity), gauge averaging, Jentzsch for
   simplicity, and Jensen (`Z ≥ 1`, probability Haar). The proof-outline checks are spelled out in
   §4.2. The remaining work for Lean is analytic/measure-theoretic formalization, not a visible
   mathematical gap.
3. **The strong-coupling `(M°)` input is SU(2)-only and fixed-coupling.** v4 claims `(M°)` for Wilson
   SU(2) at every integer `T ≥ T1(β_W) = (100/ε) log(100/ε)` for `0 ≤ β_W ≤ 0.3626` (Theorem 6(iii)
   up to `β⋆ = 0.36092`, extended by Props. 40-41 to `0.3612` and `0.3626` with modified `λ′, λ″`),
   with explicit small base scales in Table 4 and `(B°)`/gap corollaries up to `0.3626` via Prop. 107
   and Cors. 33-34. These are `CLAIMED` in an unrefereed preprint and were **not** re-audited here
   (only statement/constant fidelity checked). They give a `Tuning` in report's sense only for a
   **fixed strong-coupling family** (`β_W` uniformly ≤ 0.3626), not along the weak-coupling tuning.
4. **The box bound `(C)` at `T* = 1012, β_top = 1/3` is `X(1012; b) ≤ x*` for `0 ≤ b ≤ 1/3`**
   (Theorem 57, p. 247). The rational endpoint is `PROVED` arithmetically here and in report/V5:
   `B(1/3,1012,575769/500000) = 3.3547058586244304×10⁻⁵ ≤ 1/28684 = 3.4862641×10⁻⁵ ≤ x*`.
   The analytic star/polymer derivation from Theorem 23 is `CLAIMED` and not re-audited. `(C)` only
   covers `β_W ≤ 1/3`; the bound `(P)` at the tuned box for `β_W > 1/3` is explicitly `OPEN`
   (Remark 14, p. 248: "it is not proved here").
5. **What is actually machine-checked** (report + report, as reported and independently reviewed):
   the abstract PSTS core `PSTS → Lemma 30(E3), Lemma 35, Lemma 107 half, Lemma 31/32, Thm. 11,
   Thm. 12 ascent/trace`, the tuning conversion (`(M°) ⇒ (B°) ⇒ cube gap and thermal trace`), the
   semigroup bridge, and the endgame conditional on `HasLimitBridge`/`TuningLimitData`.
   **Nothing about the Wilson measure, Prop. 29, Lemma 12/14, `(W)/(W_lim)`, or the weak-coupling
   datum is formalized.** The remaining gap is summarized in §5.
6. **No circularity found** in the Prop. 29 / star-range chain; the strong-coupling `(M°)` proofs do
   not assume the datum they prove, and the box bound uses Theorem 23 + Lemma 30(E3). The one open
   arrow is `(P)/(M°)` along the weak-coupling tuning; the title overclaim is known and unchanged.

---

## 1. Conventions, source, and locators

- **Page locators** are the extraction's "N of 447" markers (`page = last marker preceding the text`),
  matching `V4_CORE_AUDIT.md`. Line numbers below refer to
  `[internal archive]`.
- **Coupling conventions.** v4's Proposition 29 weight is `exp(N_c β Σ_p Re Tr Q_p)`.
  The conventional coupling is `β_W = N_c² β`; for SU(2), `β_W = 4β`; for SU(3), `β_W = 9β`.
  From §20 onward the paper writes `b = β_W`; the strong-coupling theorems (2, 6, 23, Props. 40-41,
  Cors. 33-34) and the box bound (Theorem 57 / Def. 22) are **all in β_W**. The continuum family
  (Definition 3) has couplings `β_{N,p}` in the lattice-action normalization; its Wilson system is
  at conventional coupling `β_W = 4β_{N,p}` (SU(2)). The report `PSTS` and report `Tuning` are abstract
  and suppress the coupling; a formalizer must insert `β_W = N_c² β` explicitly when instantiating.
- **Haar normalization.** v4 repeatedly specifies **normalised (probability) Haar measure**
  (e.g. §11.1/§20.0; Prop. 29 footnote 19). `Z(n) ≥ 1` (P1) and `Z(0 coupling)=1` use this.
  The datum `ψ` and the normalized transfer invariants `(r_i, X_s)` are invariant under
  `Z(n) ↦ e^{a|n|}Z(n)` (p. 75), but `part_ge_one` is **not** invariant under arbitrary
  normalization, so formalization should use probability Haar.
- **The datum tori:** `Λ₁(T) = (2T)³ × T`, `Λ₂(T) = (2T)⁴`, with `48T⁴` and `96T⁴` plaquettes;
  `2·48T⁴ − 96T⁴ = 0` (bulk cancellation). `ψ_T = 2 log Z_{Λ₁(T)} − log Z_{Λ₂(T)}`.
- **Extraction typography:** fractions like `1/4097`, `1/8192`, `1/28684`, `2^K`, `T^{-1}` are
  occasionally flattened in the markdown extraction (`14097`, `18192`, `128684`); they are restored
  from the surrounding displays and cross-checked against v4's Lean snapshots as reported in
  `V4_CORE_AUDIT.md` / `V5_AUDIT.md`.

---

## 2. Exact statements (v4)

### 2.1 PSTS, transfer spectrum, `(M°)`/`(B°)`, and the tuning - §11.1, p. 75-76, lines 4826-4844 (`QUOTE`)

> For `n = (n₁,n₂,n₃,n₄) ∈ ℤ⁴` with all `n_μ ≥ 3` let `Λ(n) = ∏ Z/n_μZ` … A **positive symmetric
> torus system (PSTS)** is a function `n ↦ Z(n)` on `{n ∈ ℤ⁴ : n_μ ≥ 3}` with the following two
> properties. **(P1)** `Z(n) ≥ 1`, and `Z(πn) = Z(n)` for every permutation `π` of the four entries
> of `n`. **(P2)** For every spatial torus `s` there is a nonzero self-adjoint Hilbert-Schmidt
> operator `T_s ≥ 0` on a separable Hilbert space `K_s` such that `Z(s,M) = Tr T_s^M` for all
> `M ≥ 3`. The system is **simple** if the largest eigenvalue of every `T_s` is simple. Simplicity is
> not part of the definition. … Let `λ₀(s) = ‖T_s‖ > 0` … `R_s = T_s/λ₀(s)` has eigenvalues
> `1 = r₀(s) ≥ r₁(s) ≥ r₂(s) ≥ ⋯ ≥ 0`, listed with multiplicity, and `∑ᵢ rᵢ(s)² < ∞`. … For `T ≥ 2`
> the operator `R_s^T` is trace class, and we set
> `Z_s(T) = Tr R_s^T = ∑ᵢ rᵢ(s)^T`, `X_s(T) = log Z_s(T)`, `D_s(T) = Z_s(T) − 1`. (24)
> For `T ≥ 3` one has `Z_s(T) = Z(s,T)/λ₀(s)^T`, and the purity defect is
> `ψ_s(T) = 2 log Z(s,T) − log Z(s,2T) = 2X_s(T) − X_s(2T)`. (25)
> Multiplying `Z(n)` by `e^{a|n|}`, `a ∈ ℝ`, replaces `T_s` by `e^{aV(s)}T_s` and changes neither
> `R_s` nor any of the quantities in (24) and (25).

> The system satisfies **(M°)** at `T₀` if
> `ψ_{(2T₀)³}(T₀) ≤ 1/4097`, equivalently `Z((2T₀)³,T₀)² ≤ e^{1/4097} Z((2T₀)⁴)`, (26)
> and it satisfies **(B°)** at `T₀` if `X_{(2T₀)³}(T₀) ≤ 1/8192`. (27)

> For the continuum family of Definition 3 we say that `(M°)` holds along the tuning with `t₀ > 0`
> if for every sufficiently large `p` there is `N₀(p)` such that for every `N ≥ N₀(p)` of the family
> the Wilson system at coupling `β_{N,p}` satisfies `(M°)` at some integer `T₀` with `3 ≤ T₀ ≤ N t₀`;
> the same convention is used for `(B°)`.

Immediately following (p. 76), v4 states: "The strong-coupling and two-dimensional results proved
above do not establish this datum along a four-dimensional weak-coupling tuning." (`QUOTE`)

**Lemma 30(E1)/(E3)** (p. 77, lines 4879ff, `QUOTE`):

> **(E1)** `λ₀(s) = lim_{M→∞} Z(s,M)^{1/M} ≥ 1`, so `E₀(s) ≤ 0`; `λ₀(s)` and `Z_s(M)`, `M ≥ 3`, are
> invariant under permutations of `s₁, s₂, s₃`. **(E2)** `1 ≤ Z_s(M) ≤ Z_s(2) < ∞`, and
> `M ↦ Z_s(M)` is nonincreasing on `M ≥ 2`. For `M′,M″ ≥ 2`, `D_s(M′+M″) ≤ D_s(M′)D_s(M″)` …
> **(E3)** For `T ≥ 3` let `pᵢ = rᵢ(s)^T / Z_s(T)`. Then `e^{−ψ_s(T)} = ∑ᵢ pᵢ²`, `p₀ ≥ pᵢ` for all `i`,
> and **`X_s(T) ≤ ψ_s(T) ≤ 2X_s(T)`**. (28)

### 2.2 Proposition 29 (Wilson positivity) and its transfer-matrix ingredients - p. 76-77, line 4851 (`QUOTE`)

> **Proposition 29 (Wilson positivity).** For every closed subgroup `G ⊂ U(N_c)` and `β ≥ 0`, the
> Wilson partition functions with weight `exp(N_c β ∑_p Re Tr Q_p)` form a simple positive symmetric
> torus system. The criterion therefore applies to each compact simple gauge group whenever its
> single-cube datum holds; it does not assert that datum for any group.

Proof ingredients quoted from v4's proof (p. 76-77, `QUOTE`):

> Use the transfer kernel of Lemma 11 on a spatial torus `s`. Its proof uses only compactness, Haar
> measure and the faithful unitary representation; the argument does not use simplicity or
> connectedness of `G`. For clarity, positivity follows from `T_s = D Π K Π D`, where `D` is
> multiplication by the positive square root of the spatial weight, `Π` is Haar averaging over gauge
> transformations, and `K(Q,Q′) = exp(N_c β ∑_e Re Tr(Q_e Q′*_e))`. Identify matrix entries with real
> coordinates. Expanding the exponential makes `K` a uniformly convergent nonnegative sum of tensor
> inner-product kernels, hence `K ≥ 0` and `T_s ≥ 0`. The transfer kernel is continuous, symmetric
> and strictly positive on the compact configuration space. It is Hilbert-Schmidt and its top
> eigenvalue is simple by the positivity argument in Lemma 11. Splitting the spatial plaquette action
> equally between adjacent slices and integrating the temporal links gives `Z(s,M) = Tr T_s^M`.
> Permuting the four lattice directions preserves Haar measure and the real plaquette trace, so `Z`
> is symmetric. Finally Jensen's inequality gives `Z(n) ≥ 1`: each plaquette is Haar distributed
> under the product Haar law, and `∫_G g dg` is the orthogonal projection onto invariant vectors,
> whose real trace is nonnegative.

Footnote 18 (p. 77, `QUOTE`):
> Identify `Q ∈ U(N_c)` with the vector `v(Q) ∈ ℝ^{2N_c²}` of the real and imaginary parts of its
> entries. Then `Re Tr(QQ′*) = Σ_{a,b} Re(Q_{ab} \overline{Q′_{ab}}) = ⟨v(Q),v(Q′)⟩`, so
> `(Re Tr(QQ′*))^k = ⟨v(Q)^{⊗k}, v(Q′)^{⊗k}⟩` is a positive semidefinite kernel for every `k ≥ 0`.
> A product over links of positive semidefinite kernels is again an inner product of tensor products,
> hence positive semidefinite, and the exponential series is a uniformly convergent sum of such
> products with nonnegative coefficients.

Footnote 19 (p. 77, `QUOTE`):
> In detail, Jensen's inequality for the probability measure `∏_e dQ_e` gives
> `Z(n) ≥ exp(N_c β ∑_p ∫ Re Tr Q_p ∏_e dQ_e)`. In `Q_p = Q_{e1}(Q_{e2}Q*_{e3}Q*_{e4})` the first
> factor is Haar distributed and independent of the bracket, so `Q_p` is Haar distributed by left
> invariance. Hence `∫ Re Tr Q_p = Re Tr ∫_G g dg`, the dimension of the space of invariant vectors,
> which is nonnegative. With `β ≥ 0` this gives `Z(n) ≥ 1`.

The transfer matrix **Lemma 11** (p. 32-34, line 1581ff, `QUOTE`):

> **Lemma 11 (transfer matrix).** (i) `T` is a self-adjoint Hilbert-Schmidt operator with a continuous
> strictly positive kernel; its largest eigenvalue `λ₀ > 0` is simple, with a continuous eigenfunction
> `Ω₀ > 0`, and every eigenfunction with nonzero eigenvalue is gauge invariant. Every other
> eigenvalue has modulus less than `λ₀`.
> (ii) For `M ≥ 2` the partition function of `Λ_{L,M}` is `Tr T^M`.
> …
> (vii) If `β ≥ 0` then `T ≥ 0` as an operator on `K`.

Lemma 11's proof of (vii) (p. 34, `QUOTE`): `f(g) = e^{Nβ Re Tr g}`, `c = Nβ ≥ 0`; expanding in
irreducible characters gives `f = ∑_λ f_λ χ_λ` with `f_λ ≥ 0`; the resulting kernel
`K(Q,Q′) = ∏_{e∈E₀} f(Q_e Q′*_e)` is positive definite by Schur's product theorem, so
`T = D K Π D = D ΠKΠD = (K^{1/2} Π D)^*(K^{1/2} Π D) ≥ 0`; the zero-temperature limit is
`μ_L⁰(ϑ \bar F τ_s H) = ⟨Ψ_F, R^s Ψ_H⟩` with `R = T/λ₀` and `R ≥ 0`.

**Status of Prop. 29:** `CLAIMED` in v4 (not formalized). The statement and proof outline are
mathematically coherent; see §4.2 for what was checked and what was not.

### 2.3 Strong-coupling theorems for the lattice gap, BP, and `(M°)`

**Theorem 2** (p. 5-6, line 193, `QUOTE`, excerpt):
> Suppose `N|β| < (2/29) κ_G`. For every gauge-invariant local observable the expectations in boxes
> with free boundary converge, along every exhausting sequence of boxes, to a state `ω` that is
> invariant under the lattice symmetries; truncated correlations of Lipschitz observables decay at
> every rate below `m_G(β) = arccosh(1 + (1/12)(κ_G/(N|β|) − 29/2)) > 0`, and for `β ≥ 0` the state
> is reflection positive and its transfer matrix has spectral gap `m ≥ m_G(β)`. For `G = SU(2)` the
> clustering statement holds for `|β_W| < 1/3`; for `0 ≤ β_W < 1/3` the reflection-positive transfer
> matrix satisfies `m ≥ −log(3β_W)` …

(Theorem 2 is an infinite-volume state statement, not a PSTS or `(M°)` statement; report do not
use it directly. `CLAIMED`.)

**Theorem 6(i),(iii)** (p. 7-8, lines 310-354, `QUOTE`, excerpt):
> (i) At `β = 0`, `BP(n,1)` holds for every `n`. For `21 N|β| < κ_G` and `n` large, `BP(n,1−α_n)`
> holds with `α_n = N|β|(18n−3)/((κ_G − 21 N|β|) n²) → 0`; for SU(2) the range is `|β_W| < 5/18`,
> and for SU(3) it contains `0 ≤ β_W ≤ 0.45`.
> …
> (iii) For `G = SU(2)` and `|β_W| < β⋆ = (√37 − 5)/3 = 0.36092…`, put
> `1 − λ = 2(4 − 10|β_W| − 3β_W²)/(8 − 8|β_W| − 3β_W²) > 0`.
> Then `BP(n,ϖ)` holds for every `n ≥ 2` with `ϖ = (1−λ)^5/10^4`, independent of `n` and of the torus,
> and `BP(n, 1/2)` holds for `n ≥ 10/(1−λ)`. For `0 ≤ β_W < β⋆` every torus limit is reflection
> positive and its transfer matrix has spectral gap at least `(1−λ)/(1250 e²)`. On the same range the
> one-cube datum `(M°)` holds at every `T ≥ (100/(1−λ)) log(100/(1−λ))`, and every periodic spatial
> cube of side `n ≥ 2T` has a transfer-matrix gap at least `T⁻¹ log(63/32)`, uniformly in `n`. Bounds
> built on stars with the seven-spin Dobrushin constants stop at `β⋆`.

**Proposition 40** (p. 113-114, line 8011, `QUOTE`, excerpt) extends Theorem 6(iii) to `β₁ = 903/2500 = 0.3612`:
> Let `G = SU(2)`, `0 < |β_W| ≤ β₁ := 903/2500 = 0.3612`, `c = (1/4)|β_W|`, and
> `θ = 1 − 4e₀ β_W² m(6|β_W|)` … (c) Put `γ′ = θ c s(c)`, `λ′ = 6γ′`, `ε′ = 1 − λ′` …
> Then `γ′` increases with `|β_W|` on `[0,β₁]`, and Theorems 21, 22 and 23 and Corollary 11 hold for
> `|β_W| ≤ β₁` (the last two for `0 ≤ β_W ≤ β₁`) with `γ, λ, ε` replaced by `γ′, λ′, ε′`. In
> particular, for `0 ≤ β_W ≤ β₁`, `BP(n,(1−λ′)^5/10^4)` holds for every `n ≥ 2`, every torus limit is
> translation invariant and reflection positive with transfer matrix gap at least
> `(1−λ′)/(1250 e²) > 6·10⁻⁹`, and `(M°)` holds at every `T ≥ (100/ε′) log(100/ε′)`.

**Proposition 41** (p. 116-117, line 8354, `QUOTE`, excerpt) extends to `β₂ = 1813/5000 = 0.3626`:
> Let `G = SU(2)`, `0 < |β_W| ≤ β₂ := 1813/5000 = 0.3626`, `c = (1/4)|β_W|`, `e_z, e_x` as in
> Lemma 55, `g = e_z + 3e_x`, `V` as in Lemma 56, and `θ₂ = 1 − 2gβ_W² V(|β_W|)` …
> (c) Put `γ″ = θ₂ c s(c)`, `λ″ = 6γ″`, `ε″ = 1 − λ″`. Then `γ″` increases with `|β_W|` on
> `[0,β₂]`, and Theorems 21, 22 and 23 and Corollary 11 hold for `|β_W| ≤ β₂` (the last two for
> `0 ≤ β_W ≤ β₂`) with `γ, λ, ε` replaced by `γ″, λ″, ε″`. In particular, for `0 ≤ β_W ≤ β₂`, …
> `BP(n,(1−λ″)^5/10^4)` holds for every `n ≥ 2`, every torus limit is translation invariant and
> reflection positive with transfer matrix gap at least `(1−λ″)/(1250 e²) > 2.1·10⁻⁸`, and `(M°)`
> holds at every `T ≥ (100/ε″) log(100/ε″)`.

**Theorem 23 (the datum on the star range)** (p. 121-122, line 8833, `QUOTE`):
> Let `0 ≤ β_W < β⋆`, with `γ, λ` and `ε` as in (50). For every integer `T ≥ 5` and every real
> `q ∈ [1, 1/λ)`, with `R = ⌊(T−3)/2⌋`,
> `0 ≤ ψ_T(β_W) ≤ B(β_W,T,q) := 192 T⁴ β_W (1+q) γ q^{−R} N_∂(R)/(1−λq)`. (53)
> Consequently `(M°)` and `(B°)` hold at every integer `T ≥ T₁(β_W) = (100/ε) log(100/ε)`, and at
> the values `T₀` of Table 4.

Table 4 (p. 122, `QUOTE` selected rows; `β_W, λ, q, T₀, T₀⁻¹log(63/32)`):
`1/100, 0.015190, 523001/16040, 21, 3.22·10⁻²`; `1/6, 0.316456, 7387/2500, 91, 7.44·10⁻³`;
`1/3, 0.866667, 374/325, 981, 6.90·10⁻⁴`; `7/20, 0.945163, 193141/182700, 2781, 2.43·10⁻⁴`;
`3609/10000, 0.999893, 18763/18761, 2471125, 2.74·10⁻⁷`.
(At `β_W = 1/3`, `λ = 13/15` exactly, `ε = 2/15`, `T₁ = 750 log 750 ≈ 4965`; the table's
`T₀ = 981` is a better rational certificate.)

**Corollary 11** (p. 122-123, line 8919, `QUOTE`, excerpt):
> Let `0 ≤ β_W < β⋆`, let `T₀ ≥ 5` be an integer at which `(M°)` holds, … put `u = 32/63`. Then:
> (a) `X(T) < u^{T/(2T₀)}/64` for every integer `T ≥ T₀`; (b) every periodic spatial cube `n³` with
> `n ≥ 2T₀` has a transfer matrix with simple largest eigenvalue and spectral gap at least
> `T₀⁻¹ log(63/32)`, uniformly in `n`; (c) every cube of side `n ≥ 2T₀` satisfies
> `Z_{n³}(n) − 1 ≤ u^{n/(2T₀)}/4096`; …

**Proposition 107 (certified tails of the refinement bound)** (p. 250-251, line 20586, `QUOTE`,
excerpt):
> For each pair `(J,B)` in the table below, `X(T_j;b) < e_j` for every `(1/3) < b ≤ B` and every
> integer `j ≥ J`, and hence `(R)` holds at all these `(j,b)`.
> First table: `J = 0,1,2,3,4,5` with `B = 0.3449, 0.3523, 0.3563, 0.35846, 0.35961, 0.36023`;
> `J = 7,10,11,12,13,16` with `B = 0.36073, 0.36089, 0.360905, 0.36091, 0.360915, 0.36092`.
> With `λ′` of Proposition 40: `(J,B) = (7,0.361), (8,0.3611), (9,0.36115), (10,0.36118), (12,0.3612)`.
> With `λ″` of Proposition 41: `(0,0.34658), (1,0.35401), (2,0.35803), (3,0.36019), (4,0.36134),
> (5,0.36196), (6,0.36229), (7,0.36246), (8,0.36255), (9,0.3626)`.
> Moreover, for every `B ∈ (1/3, β₂]`, `β₂ = 0.3626`, there is a finite `J(B)` with the same property.

**Corollary 33 (a lattice gap beyond one third)** (p. 251-252, line 20641, `QUOTE`):
> For `1/3 < b ≤ 0.34658`, every periodic spatial cube `L³` with `L ≥ 4048` has a simple largest
> transfer eigenvalue and `−log r₁(L³;b) ≥ log(63/32)/2024`, uniformly in `L`.

**Corollary 34 (a lattice gap up to 0.3626)** (p. 251-252, line 20651, `QUOTE`):
> Let `1 ≤ k ≤ 9`, `T_k = 2024·2^k` and `0 ≤ b ≤ B_k`, with `B_k` as in Proposition 113(b). Every
> periodic spatial cube `L³` with `L ≥ 2T_k` has a simple largest transfer eigenvalue and
> `−log r₁(L³;b) ≥ log(63/32)/T_k`, uniformly in `L` and `b`. In particular, for `0 ≤ b ≤ 0.3626` and
> `L ≥ 2072576`, `−log r₁(L³;b) ≥ log(63/32)/1036288 > 6.5·10⁻⁷`.

(At `β_W = 0`, `1/3 < b` is required for Prop. 107 / Cor. 33; the `0 ≤ b` ranges in Cor. 34 use
Prop. 113(b)'s `B_k`, and the `k=0` row is the base theorem. `CLAIMED`; not re-audited here.)

### 2.4 The pressure variable, `(C)`, and the box bound on the star range

**Lemma 107** (p. 237, line 19762, `QUOTE`; with `β = b = β_W` per §20.18):
> Let `β ≥ 0`, `T ≥ 3` and `X = X(T;β)`. Then `r_z ≥ 2e^{−X} − 1` (`z ≠ 0`), `ψ⁺_T ≤ 2X`,
> `ψ_T ≤ 2X`. Consequently, if `X ≤ x* := log(2/(1+e^{−η}))`, `η = 1/14341`, then the flux half, the
> neutral half and `(M°)` hold at `(β,T)`. Numerically `x* ∈ [3.4864,3.4865]·10⁻⁵`.

**Definition 22** (p. 245, line 20332, `QUOTE`, excerpt):
> Fix an even `T* ≥ 16`, a coupling `β_top > 0` and `D ≥ 0`. …
> (ii) The **box bound (C)** is the inequality `X(T*;b) ≤ x*` for every `b ∈ [0, β_top]`.
> (iii) The **endpoint condition (E_D)** is: for every `β > β_top − D`, with `n = n_D(β)` the first
> iterate with `ρⁿ(β) ≤ β_top − D`, the `n`-fold matched coupling
> `R^{♯(n)}(β) = inf{b ≥ 0 : X(T*;b) ≥ X(T*2ⁿ;β)}` satisfies `R^{♯(n)}(β) ≤ ρⁿ(β) + D`.

**Theorem 56 (the one-box reduction)** (p. 245, line 20344, `QUOTE`):
> Assume `(C)` and `(E_D)`. Let `N ≥ 1`, `β_N ≥ 0` and `K ∈ ℝ`, and suppose the rung count satisfies
> **(T)** `2^{n_D(β_N)} ≤ 2^K N`. Then `T₀ = T* 2^{n_D(β_N)}` satisfies `T* ≤ T₀ ≤ t₀ N`,
> `t₀ = 2^K T*`, `X(T₀;β_N) ≤ x*`, and at `β_W = β_N` the flux half, the neutral half and `(M°)` hold
> at `T₀`.

**Theorem 57 (the box bound on the star range)** (p. 247, line 20443, `QUOTE`):
> For each row of Table 5, the box bound `(C)` holds with that `T*` and `β_top`: `X(T*;b) ≤ x*` for
> every `b ∈ [0,β_top]`. In particular `X(1012;b) ≤ x*` for `0 ≤ b ≤ 1/3`.

**Table 5** (p. 247-248, line 20467, `QUOTE`, row):
`(β_top, T*, box, q, B) = (1/3, 1012, 2024³ × 1012, 575769/500000, 3.355·10⁻⁵)`.
Proof (p. 247, `QUOTE`): `X(T*;b) ≤ ψ_{T*}(b) ≤ B(b,T*,q) ≤ B(β_top,T*,q)`, `N_∂(R)` replaced by
`24m³ + 132m² + 240m + 684` (`m = 2R−1`), checked in exact rational arithmetic; `x* ≥ 1/28684`.

**Remark 14 (the weakest form of the hypothesis)** (p. 248, line 20522, `QUOTE`):
> The proof of Theorem 56 uses `(C)` and `(E_D)` only to obtain the single bound
> **(P)** `X(T* 2^{n_D(β)}; β) ≤ x*` `(β > β_top − D)`,
> on the pressure of one box whose physical size stays bounded as the spacing tends to zero. So
> Corollaries 30 and 31 hold verbatim with `(E_D)` replaced by `(P)`, which is weaker. … It is the
> finite-volume form of the mass gap, uniform in the lattice spacing, and **it is not proved here**.

**Corollary 31** (p. 248, line 20494, `QUOTE`, excerpt): with `T* = 1012`, `β_top = 1/3`, and a
continuum family satisfying `(W)`, under the one-loop or two-loop reference map and the tuning
condition (`4β_{N,p} ≤ c₁ log N + C`, or `ℓ(4β_{N,p}) ≤ log N + C`), if `(E_D)` holds then `(M°)`
holds along the family with `t₀` and `Δ = t₀⁻¹ log(63/32)`; hence `(M°)` also under `(P)` by Remark 14.

**Paper's own status quotes** (p. 1 abstract; p. 10 §2.2; already in V4/V5 audits, `QUOTE`):
> The inequality above `β_W = 0.3626` remains open, and from `β_W = 1.205` the local criterion fails.
> Two inputs are assumed throughout: the condition `Z*` (or one of its weaker forms … or the orbit
> bound `(A)` of Definition 24) along the tuning, and the existence input `(W)` …

---

## 3. Statement-level consistency with report's formal `PSTS` and report's `Tuning`

### 3.1 The Lean definitions, verbatim (`QUOTE` from source)

`lean/YM/report/PSTS.lean` lines 34-66, 85-94, 100-124, 734-738:

```lean
abbrev Spatial := Fin 3 → ℕ
def ext (s : Spatial) (M : ℕ) : Multiset ℕ := ({s 0, s 1, s 2, M} : Multiset ℕ)
def cube (L : ℕ) : Spatial := fun _ => L

structure TransferSpectrum where
  lam0 : ℝ
  lam0_pos : 0 < lam0
  r : ℕ → ℝ
  r_zero : r 0 = 1
  r_nonneg : ∀ i, 0 ≤ r i
  r_le_one : ∀ i, r i ≤ 1
  r_antitone : Antitone r
  summable_sq : Summable fun i => (r i) ^ 2

structure PSTS where
  part : Multiset ℕ → ℝ
  part_ge_one : ∀ n : Multiset ℕ, n.card = 4 → (∀ x ∈ n, 3 ≤ x) → 1 ≤ part n
  spec : Spatial → TransferSpectrum
  trace_eq : ∀ (s : Spatial) (M : ℕ), (∀ j, 3 ≤ s j) → 3 ≤ M →
    part (ext s M) = (spec s).lam0 ^ M * ∑' i, ((spec s).r i) ^ M
```

`PSTS.ZS s M = ∑' i, (spec s).r i ^ M`; `PSTS.X s M = log (ZS s M)`; `PSTS.D s M = ZS s M − 1`;
`PSTS.purity s T = 2 log (part (ext s T)) − log (part (ext s (2*T)))`;
`PSTS.Xc T = X (cube (2*T)) T`;
`PSTS.MPrimAt T0 := purity (cube (2*T0)) T0 ≤ 1/4097`;
`PSTS.BPrimAt T0 := Xc T0 ≤ 1/8192`;
`MPrimeAlong Zsys t0 := ∀ᶠ p, ∃ N0, ∀ N ≥ N0, ∃ T0, 3 ≤ T0 ∧ (T0:ℝ) ≤ N*t0 ∧ (Zsys p N).MPrimAt T0`.

`lean/YM/report/Tuning.lean` lines 38-40, 213-217:
```lean
def BPrimeAlong (Zsys : ℕ → ℕ → PSTS) (t0 : ℝ) : Prop :=
  ∀ᶠ p : ℕ in atTop, ∃ N0 : ℕ, ∀ N : ℕ, N0 ≤ N → ∃ T0 : ℕ,
    3 ≤ T0 ∧ (T0 : ℝ) ≤ (N : ℝ) * t0 ∧ (Zsys p N).BPrimAt T0

structure Tuning where
  Zsys : ℕ → ℕ → PSTS
  t0 : ℝ
  ht0 : 0 < t0
  hB : BPrimeAlong Zsys t0
```
`Tuning.ofMPrime` uses report's `MPrimeAlong_implies_BPrimeAlong` (Lemma 35 along the tuning).

`lean/YM/report/Endgame.lean` lines 41-72 (`TuningLimitData`): fields
`tuning : Tuning`; `H` a complete complex inner-product space; `semigroup : PosContractionSemigroup H`;
`Ω : H` with `‖Ω‖ = 1` and `Ω_fixed`; `Test` a complex vector space; `ψ : Test →ₗ[ℂ] H` dense;
`lat : ℕ → ℕ → Test → ℕ → ℝ` (p, N, f, physical time σ); `latLim : ℕ → Test → ℕ → ℝ`;
`lat_limit_N`, `lat_limit_p`, and
`lat_bound : ∀ᶠ p, ∃ N0, ∀ N ≥ N0, ∀ f σ, lat p N f σ ≤ exp(−tuning.gap · σ) · lat p N f 0`.
`lean/YM/report/Target.lean` lines 29-30:
`def HasLimitBridge (T : Tuning) : Prop := ∃ D : TuningLimitData, D.tuning = T`.

### 3.2 Field-by-field statement match

| v4 definition / Prop. 29 claim | report / report formal object | Verdict |
|---|---|---|
| `Z(n)` on `n ∈ ℤ⁴`, `n_μ ≥ 3`, `Z(πn) = Z(n)` | `part : Multiset ℕ → ℝ` (symmetry definitional); `part_ge_one` only on `card = 4 ∧ ∀x∈n, 3≤x`; `ext s M = {s0,s1,s2,M}` | **Match.** `part` is unconstrained outside the physical domain; harmless. To instantiate one must define `part` on an unordered multiset from the ordered torus partition function, i.e. pick a canonical ordering and use permutation symmetry (or define by multiset recursion); standard but not yet formalized. |
| `(P1) Z(n) ≥ 1` | `part_ge_one` | **Match.** Requires probability Haar + Jensen (Prop. 29 footnote 19); see normalization caveat §3.4. |
| Spatial torus `s = (s1,s2,s3)`, sides ≥ 3; time `M ≥ 3` | `Spatial := Fin 3 → ℕ`; `spec` total on `Spatial`; `trace_eq` conditional on `∀ j, 3 ≤ s j` and `3 ≤ M` | **Match on the valid domain.** `spec` must be supplied for invalid sides too (e.g. trivial spectrum); no theorem uses `trace_eq` outside valid sides. |
| `(P2)` nonzero self-adjoint HS `T_s ≥ 0` on separable `K_s`, `Z(s,M) = Tr T_s^M` for `M ≥ 3` | `spec s : TransferSpectrum` (`lam0 > 0`, `r : ℕ → ℝ`, `1 = r 0`, `0 ≤ r i ≤ 1`, antitone, `∑ (r i)² < ∞`) and `trace_eq` for `M ≥ 3` | **Equivalent in content, different encoding.** Operator → sequence needs the spectral theorem for compact self-adjoint operators + `Tr T^M = ∑ λ_i^M` for `M ≥ 2`; sequence → operator is `T_s = λ0 · diag(r_i)` on `ℓ²(ℕ)` (HS because `λ0² ∑ r_i² < ∞`, positive, self-adjoint). Not formalized either way. |
| `λ₀(s) = ‖T_s‖`, `R_s = T_s/λ₀`, `r_i` eigenvalues with multiplicity, `Z_s(T)=∑ r_i^T`, `X_s = log Z_s`, `D_s = Z_s−1`, `ψ_s = 2X_s(T) − X_s(2T) = 2 log Z(s,T) − log Z(s,2T)` | `ZS`, `X`, `D`, `purity`; theorem `purity_eq_X` proves the identity for valid sides and `T ≥ 3` | **Match.** Both define `purity` via unnormalized `part` and prove the normalized identity using `trace_eq`. |
| `(M°)` at `T₀`: `ψ_{(2T₀)³}(T₀) ≤ 1/4097`; `(B°)` at `T₀`: `X_{(2T₀)³}(T₀) ≤ 1/8192` | `MPrimAt T0`, `BPrimAt T0` (`Xc T0 = X (cube (2*T0)) T0`) | **Match exactly.** One nit: `MPrimAt`/`BPrimAt` as `Prop` definitions do not themselves require `3 ≤ T0`; every theorem using them carries `hT0 : 3 ≤ T0`. v4 defines the datum for `T₀ ≥ 3`. No soundness issue. |
| `(M°)` along tuning: `∀ᶠ p ∃ N₀ ∀ N ≥ N₀ ∃ T₀, 3 ≤ T₀ ≤ N t₀ ∧ (M°)` | `MPrimeAlong Zsys t0`; `BPrimeAlong`; `Tuning.ofMPrime` | **Match in quantifiers.** `Zsys : ℕ → ℕ → PSTS` must be instantiated with the Wilson PSTS at coupling `β_{N,p}`. report's `Tuning` takes `(B°)` directly (covered by `ofMPrime` via Lemma 35). |
| simple (top eigenvalue simple for every `T_s`) | **not a field**; `TransferSpectrum` allows `r 1 = 1` | **Prop. 29 is stronger.** report's core does not need simplicity; it proves `r₁ < 1` on large cubes from `(B°)` (Theorem 12(b)). If one wanted to mirror Prop. 29's "simple", add a field `r 1 < 1` (or prove it); not required. |
| "positive" in PSTS = `T_s ≥ 0` | encoded solely by `0 ≤ r i`; no Hilbert space/operator/RP predicate inside `PSTS` | **Match at the spectral level.** "Positive" in v4's PSTS is transfer-operator positivity (`T_s ≥ 0`), not full Osterwalder-Schrader reflection positivity of the infinite-volume measure; report needs only the Gaussian/trace `∑ p_i²` content that `r_i ≥ 0` supplies. The separate strong-coupling RP claims (Theorems 2, 6, 21/22) are not used by report. |
| `T_s` nonzero, `λ₀ ≥ 1` | `lam0_pos`; `lam0_ge_one` proved from `trace_eq` + `part_ge_one` | **Match.** v4 Lemma 30(E1) proves the same `λ₀ = lim_M Z(s,M)^{1/M} ≥ 1`. |
| finite-volume torus partition functions | `PSTS` only involves finite multisets / finite spatial torus spectra; no infinite-volume limit | **Match.** Prop. 29 is finite-volume; report is finite-volume. The infinite-volume/continuum object is report's `TuningLimitData`, not `PSTS`. |
| report `TuningLimitData`: `H`, `semigroup`, `Ω`, dense `ψ`, `lat`, `latLim`, limit fields, `lat_bound` | no counterpart in v4 PSTS/Prop. 29 | **Not supplied by Prop. 29.** Requires the cylinder transfer Hilbert space, zero-temperature smears, `(W)/(W_lim)`, Lemmas 12-14, and phase/semigroup identification. This is report's isolated open bridge `HasLimitBridge`. |

### 3.3 Operator definition ↔ `TransferSpectrum` (math-level equivalence)

`PROOF SKETCH WITH GAPS (formalization gaps only; standard mathematics)`.

- **(v4 `(P2)` ⇒ Lean `TransferSpectrum`).** Let `T_s` be nonzero self-adjoint Hilbert-Schmidt
  `≥ 0` on a separable `K_s`. Then `T_s` is compact; its spectrum consists of eigenvalues
  `λ₀ ≥ λ₁ ≥ λ₂ ≥ ⋯ > 0` (listed with multiplicity, `λ_i ↓ 0`) and possibly `0`.
  Positivity gives `λ_i ≥ 0`; Hilbert-Schmidt gives `∑ λ_i² < ∞`. The norm `‖T_s‖ = λ₀ > 0` is an
  eigenvalue. Set `r_i = λ_i/λ₀`; then `r₀ = 1`, `0 ≤ r_i ≤ 1`, `r` antitone, `∑ r_i² < ∞`, and
  `Tr T_s^M = ∑ λ_i^M = λ₀^M ∑ r_i^M` for `M ≥ 2` (trace class since `T_s^M` has eigenvalues
  `λ_i^M` and `∑ λ_i^M ≤ ∑ λ_i² < ∞`); `trace_eq` follows for `M ≥ 3`. If `T_s` has finite rank,
  append zeros. No simplicity assumption is needed by the structure; if Prop. 29's simplicity is
  used, `r₁ < 1`.
- **(Lean `TransferSpectrum` ⇒ v4 `(P2)`).** Given `lam0 > 0` and `r`, take
  `K_s = ℓ²(ℕ, ℂ)` (separable), `T_s = λ₀ · diagonal(r)`. Then `T_s` is self-adjoint, positive,
  Hilbert-Schmidt (`∑ (λ₀ r_i)² = λ₀² ∑ r_i² < ∞`), nonzero (`r₀ = 1`), and its trace power is
  `λ₀^M ∑ r_i^M`. Hence a `PSTS` instance yields a v4 PSTS in the operator sense.
- **Not formalized in Mathlib/report.** Mathlib v4.37 has `IsCompactOperator` basics and finite-rank
  singular-value files (`Analysis/Normed/Operator/Compact/Basic.lean`,
  `Analysis/InnerProductSpace/SingularValues.lean`), but no ready-made general spectral theorem
  for infinite-dimensional compact self-adjoint operators, no Hilbert-Schmidt/trace-class space
  and no trace formula `Tr T^M = Σ λ_i^M`. This is a formalization gap, not a mathematical one.

### 3.4 Care points / mismatches to keep straight (none fatal)

1. **`part : Multiset ℕ → ℝ` vs ordered `Z(n)` on ℤ⁴_{≥3}.** report builds permutation symmetry
   into the *type*. To instantiate from Wilson, define the ordered partition function
   `Z_W(β; n₁,n₂,n₃,n₄)` on `n_μ ≥ 3`, prove invariance under permuting the four directions
   (v4 Prop. 29 proof: Haar measure and `Re Tr` invariant), and then define the multiset value by
   choosing a representative (e.g. `Multiset.toList` sorted) or by well-founded multiset recursion;
   `part_ge_one` and `trace_eq` then transport. Values outside the physical domain are unconstrained
   (`part` can be set to 1 there without affecting `part_ge_one`).
2. **`spec` total on `Spatial := Fin 3 → ℕ`.** v4's `(P2)` only speaks of spatial tori with sides
   `≥ 3`; Lean's `spec` must also be given a value on e.g. `s = ![0,1,2]`. Supply an arbitrary
   default `TransferSpectrum` (e.g. `lam0=1`, `r 0=1`, `r else=0`); every theorem uses `trace_eq`
   only under `∀ j, 3 ≤ s j`. Similarly `lam0_ge_one` is proved with that hypothesis.
3. **"Simple" is not represented.** v4 Prop. 29 says "simple"; report's `PSTS` has no simplicity field
   and permits `r₁ = 1`. Thus report's required instance is **weaker** than Prop. 29; conversely a
   formalization of report's `PSTS` from Wilson would not by itself establish Prop. 29's "simple"
   clause. That clause is not used anywhere in report. (Simplicity for the Wilson `T_s` follows
   from Jentzsch via the strictly positive kernel; a Jentzsch theorem is additional work if wanted.)
4. **"Positive" = `T_s ≥ 0`, not full OS reflection positivity.** v4's PSTS "positive" is the
   existence of a positive self-adjoint transfer operator, which supplies `r_i ≥ 0`; the full
   reflection positivity of the infinite-volume/torus-limit lattice gauge measure is a separate
   property claimed in strong-coupling Theorems 2/6/21-22. report use only the trace/spectral
   consequence. Do not cite `PSTS` as proving OS reflection positivity.
5. **Haar normalization.** Use probability Haar (v4's convention). `part_ge_one` and the transfer
   trace identity are normalization-sensitive; `ψ` and `X_s` kill one-parameter bulk rescalings
   `Z(n) ↦ e^{a|n|}Z(n)` but not arbitrary link/gauge normalizations.
6. **Coupling convention β vs β_W.** Prop. 29's `β` is the action coupling in
   `exp(N_c β Σ ReTr)`; the strong-coupling bounds and box bound are in `β_W = N_c² β`
   (`4β` for SU(2), `9β` for SU(3)). The continuum-family couplings `β_{N,p}` are action couplings.
   report's `Zsys p N` is abstract; instantiating must map `(p,N) ↦ WilsonPSTS(β_W = 4β_{N,p})`.
7. **`(M°)` wording vs `T₀ ≤ N t₀`.** report's `MPrimeAlong`/`BPrimeAlong` require the datum at some
   `T₀` with `3 ≤ T₀ ≤ N t₀` for all large `N` at each large `p`. v4's definition matches.
   However, strong-coupling `(M°)` gives a **fixed** `T₁(β_W)` (or Table 4 scale) at **fixed** β_W;
   even at fixed β_W this is fine for all large `N` once `N t₀ ≥ T₁`, but it says nothing when
   `β_{N,p}` varies toward weak coupling (see §4.3).
8. **report's `lat_bound` is not an immediate restatement of Lemma 12 for arbitrary abstract
   `Test`.** v4 Lemma 12 is a bilinear bound for bounded slab functions `F,H`:
   `C_F(s) ≤ e^{−m(s−s₁)} C_F(s₁)` for `F=H`, where `C_F(s) = ⟨Ψ'_F, R^s Ψ'_F⟩` is the centered
   diagonal two-point function (and `C_F(s) ≥ 0` by `R ≥ 0`). report's `Test` is an abstract complex
   vector space and `lat` an abstract function; constructing `lat` from the clusters/tokens of
   Definition 3 and proving the uniform-in-`f` bound (including complex linear combinations and
   the lattice-step-to-physical-time factor `s = σN`) is part of the unformalized bridge. Also
   report's `lat_limit_N`/`lat_limit_p` assume the iterated limit is already a single semigroup matrix
   element; v4 needs `(W)` or `(W_lim)`, Lemma 14 (thermal discrepancy) and the phase-coincidence
   argument to identify it, and `ψ_dense`/density (Lemma 13(iii)) for the spectral conclusion.
9. **Tuning hides `L_p` and the continuum family.** report's `Tuning` has no `L_p`, no tokens, no
   coupling sequence; it is a purely abstract sequence of PSTS. It can be instantiated for a
   *fixed strong-coupling* family (with any `t₀>0`), but the final continuum theorem also needs the
   `(p,N)` lattice torus identification `N L_p`, the existence/Wightman hypothesis, and the literal
   spectrum/Wightman reconstruction; report's `HasLimitBridge` isolates exactly the missing limit data.
10. **All groups.** Prop. 29 holds for every closed subgroup `G ⊂ U(N_c)`; v4's `(M°)` strong-coupling
    theorems (6(iii), 23, Props. 40-41) and box bound are SU(2). report are group-agnostic, so an
    all-G formalization would need a `PSTS` instance for general `G` and an all-G datum, which v4
    does not claim. (Theorem 6(i) and Theorem 2 have all-G *BP/lattice-gap* statements at small
    coupling, but not `(M°)`.)

### 3.5 Does the formal structure match Prop. 29's claims?

**Yes, at the statement level.** report's `PSTS` is a faithful abstraction of v4's finite-volume PSTS
definition: (P1) is `part_ge_one` plus multisets; (P2) is `spec`+`trace_eq` in eigenvalue-sequence
form; `(M°)`/`(B°)` and the tuning definition are literal translations (modulo the harmless
`T0 ≥ 3` side condition in `MPrimAt`/`BPrimAt` not being in the predicate). Prop. 29 supplies exactly
the kind of object report's `PSTS` asks for (indeed a stronger, simple one), once the analytic
measure/transfer/spectral construction is formalized. No mismatch of finite vs infinite volume
(both finite), no missing symmetry (multiset), no sign conflict (both use nonnegative eigenvalues),
no normalization conflict (probability Haar).

---

## 4. Proved vs assumed, and red flags

### 4.1 Status table

| Statement | Status in v4 / here |
|---|---|
| PSTS definition, `(M°)`, `(B°)`, `(M°)` along tuning (§11.1, p. 75-76) | `QUOTE`; definitions |
| Lemma 11 (transfer matrix), Lemma 30(E1)-(E3), Lemma 35, Theorem 11, Theorem 12 (ascent), Lemma 107 conversion `X ≤ x* ⇒ (M°)` | `CLAIMED` in v4; core logic `PROVED` + machine-checked in report (per reports/reviews); not re-audited here except statement fidelity |
| **Proposition 29** (Wilson partition functions form a simple PSTS) | **`CLAIMED`** (unrefereed preprint; proof outline checked here, no gap found; not formalized and not line-by-line verified) |
| Theorems 2, 6 (lattice gap, BP, `(M°)` up to β⋆ and SU(2) ranges) | **`CLAIMED`** (unrefereed; not re-audited; statement/constant consistency checked) |
| Theorem 23, Table 4, Corollary 11, Props. 40-41, Prop. 107, Prop. 113, Cor. 33-34 (strong coupling to β_W = 0.3626) | **`CLAIMED`** (unrefereed; arithmetic pieces partly machine-checked in v4 per text; not re-audited here beyond statement consistency and the `(C)` endpoint) |
| Lemma 107 (`X ≤ x* ⇒ (M°)`), x* ≥ 1/28684 | Lemma proof `CLAIMED`/reference; the numerical inequalities `x* ≥ 1/28684` and `B(1/3,1012,q) ≤ 1/28684` **`PROVED`** arithmetically here (see `checks.log`) |
| Theorem 57 / Table 5: box bound `(C)` at `T* = 1012, β_top = 1/3` | **`CLAIMED`** analytic star/polymer proof (not re-audited); **rational endpoint `PROVED`**: `B(1/3,1012,575769/500000)=3.3547058586244304×10⁻⁵ ≤ 1/28684 ≤ x*` |
| Theorem 56, Corollary 31, Remark 14 (`(C)+(E_D) ⇒ (P) ⇒ (M°) ⇒ gap`) | `CLAIMED` implication proof; `(P)` explicitly **`OPEN`** |
| `(P)`, `(A)`, `(R)`, `Z*`, `(HZ)`, `(L_X)`, `(L_sp)` along weak-coupling tuning | **`OPEN`** (v4 says "not proved here"; range beyond 0.3626 open) |
| `(W)` / `(W_lim)` / `(B2)` | **`OPEN`** (existence half assumed) |
| report `PSTS` core; report `Tuning`/`Bridge`/`Endgame`/`Phase`; `Target.spectral_gap_of_bridge` | **`PROVED` & machine-checked** per report reports & lead reviews (not re-run here); conditional |
| Wilson PSTS instance in Lean (`Prop29 → PSTS`) | **not present** |
| `HasLimitBridge T` / construction of `TuningLimitData` for Wilson | **`OPEN`** (plain `Prop` target) |
| Literal unbounded Hamiltonian spectrum, phase/Wightman reconstruction, all-G, OS axioms, nontriviality | **not formalized / not proved** |

### 4.2 Prop. 29 - proof-outline check (`CLAIMED`; no red flag found)

I read the statements and proof skeleton of Prop. 29, Lemma 11 and footnotes 18-19 (p. 32-34,
76-77). Checks made (not a line-by-line proof audit; `CLAIMED` remains the label):

- **Positivity `T_s ≥ 0` is genuinely argued**, not inferred from pointwise positivity of the
  kernel: `K(Q,Q′) = ∏_e f(Q_e Q′*_e)` with `f(g)=e^{Nβ Re Tr g}`; expanding the exponential in
  `v(Q) = (Re Q, Im Q)` gives a sum of tensor-power inner-product kernels with positive
  coefficients, hence `K` is a positive semidefinite kernel; product over links and sum preserve
  positive definiteness; `Π` is an orthogonal projection (Haar averaging), `D > 0`; therefore
  `T = D K Π D = (K^{1/2} Π D)^*(K^{1/2} Π D) ≥ 0`. Footnote 18's argument is valid for every
  closed subgroup `G ⊂ U(N_c)` (restrict the kernel to `G^{E_0}`). No missing positivity.
- **Trace identity**: the spatial plaquette action is split half/half between adjacent slices;
  integrating the temporal links (the variables `U_x`, one per spatial site) gives the gauge
  averaging `Π` (v4: `∫ K ∘ R_U^{-1} ∏_x dU_x = K Π`), leaving the slice-to-slice kernel `K`;
  around a periodic time circle each plaquette appears once with the full Wilson weight; hence
  `Tr (D K Π D)^M = Z(s,M)` for `M ≥ 2` (Prop. 29 uses `M ≥ 3`). No missing factor seen (assuming
  probability Haar on every integration variable, including gauge averaging). This is standard.
- **Hermiticity / Hilbert-Schmidt / symmetry**: continuous real kernel on compact space (`K` real
  since `Re Tr` and `f` conjugation-symmetric; `T(Q,Q′)=T(Q′,Q)` via `U ↦ U^{-1}`); bounded kernel
  on finite product Haar space ⇒ Hilbert-Schmidt; spatial direction permutation is a graph
  automorphism preserving Haar and `Re Tr Q_p` (orientation reversal harmless under real trace) ⇒
  `Z(πn)=Z(n)`. Fine.
- **Simplicity**: `T_s` has strictly positive kernel (`K>0`, `Π` average of positive function >0,
  `D>0`), hence compact positive operator with strictly positive kernel; Jentzsch's theorem gives
  simple top eigenvalue. Valid, but requires Jentzsch/Perron-Frobenius formalization. Not needed
  for report.
- **`Z(n) ≥ 1`**: Jensen with probability product Haar and `∫_G g dg` the projection onto
  invariant vectors, trace = dimension ≥ 0; straightforward. Only uses `β ≥ 0`.
- **Not checked line-by-line**: the analytic details of the transfer kernel factorization for
  non-square spatial tori (v4 asserts the same proof applies), the exact Jentzsch hypotheses, and
  all of the strong-coupling star estimates. So Prop. 29 remains `CLAIMED`, not `PROVED` here.

### 4.3 Red flags and caveats (specific to this interface)

1. **No circularity or wrong normalization found in Prop. 29.** The apparent "`K` is a
   pointwise-positive kernel" trap is avoided in v4 by the explicit PSD/tensor-power proof.
   The only normalization requirement is probability Haar; if a formalizer uses unnormalized Haar
   / gauge averaging, `Z ≥ 1` and the trace identity can change by volume factors.
2. **Strong-coupling `(M°)` is not the tuning datum.** Theorems 6(iii), 23, Props. 40-41 fix
   `β_W ≤ 0.3626` and give a base scale `T₁(β_W) = (100/ε) log(100/ε)` (or Table 4 `T₀`). Along
   the weak-coupling tuning `β_{N,p} → ∞`, these constants are not applicable; v4 says so
   (`(M°)` along the tuning is not established; Cor. 12 shows base scale must diverge; §20.19
   says the first strip is open and the closure conjecture covers beyond 0.3626). Do not read
   "strong-coupling `(M°)`" as proving `(M°)` along the tuning.
3. **A report `Tuning` is easy to inhabit at strong coupling but is not a continuum tuning.**
   Take the action coupling `β_{N,p} = β_W/4` fixed, with `β_W ≤ 0.3626`; Prop. 29 gives the same
   PSTS for all `(p,N)`, and Theorem 23/Prop. 41(c) gives `(M°)` at a fixed `T₀ = ⌈T₁(β_W)⌉`
   (or Table 4).
   Then `MPrimeAlong`/`BPrimeAlong` holds for any `t₀ > 0` once `N` is large. This shows the
   abstract `Tuning` is satisfiable, but the family has fixed bare coupling and no supplied limit
   (and does not meet the weak-coupling tuning); `(W)`/`HasLimitBridge` remain independent and open.
4. **The box bound `(C)` does not close the gap.** Theorem 57 proves `X(1012;b) ≤ x*` only for
   `b ∈ [0,1/3]`. Theorem 56/Cor. 31 need `(E_D)` or `(P)` for the tuned box beyond `β_top = 1/3`;
   Remark 14 says `(P)` is not proved. The rational endpoint is correct, but it is a *strong-coupling
   finite-box* certificate, not the weak-coupling input.
5. **β vs β_W convention is a real implementation hazard.** Prop. 29's `β` is the action coupling;
   `β_W = N_c²β`. All strong-coupling and box-bound ranges quoted in this audit are in `β_W`.
   report's abstract `Tuning` hides this, so the bridge definition must state the conversion; a
   mismatch by a factor 4 would silently change the strong-coupling range.
6. **Successive constants are not uniform at the endpoint.** Prop. 40/41 replace `λ` by `λ′/λ″`
   and `ε` by `ε′/ε″`; as `β_W ↑ β₂`, `1−λ″` is only bounded below by `2·10⁻⁴` (Prop. 41(b)), so
   `T₁ = (100/ε″) log(100/ε″)` is an explicit but large constant (e.g. `≤ ~6.5×10⁶` if using only
   that bound); the strong-coupling proof is a fixed-coupling argument, not uniform along a
   weak-coupling tuning. This is consistent, not a contradiction; Cor. 34 uses base boxes `T_k` up
   to `T₉ = 1,036,288` to reach `0.3626`.
7. **The extension from `β⋆ = 0.36092` to `0.3626` is a different proof (averaged/combined
   sources, Props. 40-41), not the seven-spin star argument**, and the machine-checked content
   reported in v4 is the rational/interval arithmetic, not the analytic Dobrushin/transport
   inequalities. Treat all strong-coupling claims as `CLAIMED` until line-audited.
8. **report do not encode "finite volume vs infinite volume" ambiguity, because both PSTS and
   report's `Tuning` work with finite torus traces.** The only infinite-volume/continuum object is
   inside `TuningLimitData` and is not constructed. Don't conflate a `PSTS` instance with a
   continuum transfer matrix.
9. **report's `lat_bound` is a stronger interface than v4's Lemma 12 statement literally gives**
   for an abstract complex test space (see §3.4(8)); a formalizer must define `lat` concretely
   (one cluster/smear or finite linear combinations with a controlled diagonal) and verify the
   bound. Also `lat_bound` is only an upper bound on `lat p N f σ` (assumed nonnegative by
   interpretation); v4's Lemma 12 gives nonnegativity of `C_F(s)` but the abstract field doesn't
   state it. This is an interface gap, not a contradiction.
10. **Known global red flags (from V4/V5 audits) still apply:** unrefereed 448-page preprint with
    AI provenance; title "Proof of the Yang-Mills Mass Gap" overclaims vs Theorem 1's two named
    assumptions; v5 paper unavailable; all-G and `(W)` unresolved; no independent verification.
    In this audit specifically, no mathematical error was found in Prop. 29's statement.

---

## 5. Exactly what remains to connect the Lean core to the Wilson measure

The machine-checked chain stops at:

```
(report)  PSTS → E3, Lemma 35, Lemma 107-half, exchange/elongation, Theorem 11, ascent/gap/trace
(report)  Tuning(B°) → physical cube gap/trace (Thm 14(i),(ii))
       Tuning + TuningLimitData → semigroup gap + simple zero (Thm 14(iii)/15(iii) semigroup form)
       Target: HasLimitBridge T ⇒ spectral gap (plain Prop, no inhabitant)
```

To attach it to Wilson/Yang-Mills, the following must be built/assumed; status in brackets:

### 5.1 Finite Wilson PSTS instance (Prop. 29) - the next bounded formalization target

- **Geometry and measure:** general-side four-torus `Λ(n₁,n₂,n₃,n₄)` with `n_μ ≥ 3` and link
  configuration space `G^{E(Λ)}` with product probability Haar. Existing report
  `CompactSimpleGroup`, `Config L G`, `wilsonAction`, `haarProduct`, `IsWilsonMeasure` only cover
  the *cubic* torus `Λ_L = L⁴` and define the measure by a `Prop`, not by constructing `Z` as a
  function of side lengths. New definitions (or a generalization of report) are required.
- **Ordered partition function:** `Z_W(β;n) = ∫ ∏_e dQ_e exp(N_c β ∑_p Re Tr Q_p)` for `β ≥ 0`
  (probability Haar). Prove:
  1. permutation symmetry `Z_W(β;πn)=Z_W(β;n)` via graph automorphisms;
  2. `Z_W(β;n) ≥ 1` via Jensen (footnote 19);
  3. `Z_W` is entire/continuous in `β` if needed (not needed for `PSTS`); normalized `Z(0)=1`.
- **Transfer operator / `T_s`:** for each spatial torus `s`, define the slice Hilbert space
  `K_s = L²(G^{E_0(s)}, ∏ dQ)` and operator `T_s = D Π K Π D` (or the kernel from Lemma 11):
  1. kernel continuous, real-symmetric, strictly positive; `T_s` self-adjoint and Hilbert-Schmidt;
  2. positivity `T_s ≥ 0` via the PSD kernel/tensor-power expansion (footnote 18);
  3. trace identity `Z_W(s,M) = Tr T_s^M` for `M ≥ 3` (split spatial action half/half; integrate
     temporal links; Fubini/product-measure algebra);
  4. (optional, for Prop. 29's "simple") Jentzsch/Perron-Frobenius from strict positivity.
- **Extract `TransferSpectrum`:** either formalize the needed compact self-adjoint spectral
  theorem + Hilbert-Schmidt trace formula, or define
  `wilsonPSTS : (G) → (β ≥ 0) → PSTS` taking the eigenvalue sequence as *structure data* from a
  theorem `exists_transfer_spectrum` whose proof supplies `lam0` and `r`. At minimum one needs a
  result that every positive compact self-adjoint operator has an eigenvalue sequence
  `λ₀ ≥ λ₁ ≥ ⋯ ≥ 0` with `∑λ_i²<∞` and `Tr T^M = Σ λ_i^M`; Mathlib v4.37 does not appear to have
  this packaged (only `IsCompactOperator` basics and finite-dimensional singular values).
- **Then** define `part` on `Multiset ℕ` by canonical ordering of the four sides, prove
  `part_ge_one`, and bundle `PSTS`. This yields, for each `(p,N)`, an instance
  `Zsys p N := wilsonPSTS (β_W = 4 β_{N,p})` (SU(2); `N_c² β` in general).

### 5.2 Link to report `Tuning` and the datum

- Define a `WilsonTuning` data structure (or a predicate) containing `β : ℕ → ℕ → ℝ`, `L_p`,
  mesh `N`, and the equality `Zsys p N = wilsonPSTS (β_{N,p})`; this is currently absent.
- Supply `hB : BPrimeAlong Zsys t0` (or `MPrimeAlong` then `Tuning.ofMPrime`). Sources:
  - **strong coupling:** v4 Theorem 23 + Props. 40-41 gives `MPrimAt` at fixed `T₀` for
    `0 ≤ β_W ≤ 0.3626`; this is a large analytic formalization (star/Dobrushin/polymer/transport)
    not attempted in the Lean repo. It only works for a fixed strong-coupling `β_W` family.
  - **weak-coupling tuning:** `(P)`/`(Z*)`/`(M°)` along the tuning is `OPEN` mathematically;
    expose it as an explicit theorem hypothesis (`hM : MPrimeAlong ...`) rather than an axiom.

### 5.3 Construct `TuningLimitData` (replace `HasLimitBridge` by a theorem)

This is the bulk of the analytic gap after Prop. 29. From v4's Theorems 14/15 and report's fields:

- **Hilbert space/semigroup:** construct the zero-temperature cylinder Hilbert space and
  transfer operator `T_s`/`R_s`; get a positive contraction semigroup on the limit Hilbert space
  (or directly a `PosContractionSemigroup H`), vacuum `Ω` (top eigenvector of `R_s` or limit of
  `Ω₀`), and dense test-vector map `ψ` from Definition 3's tokens/insertions (needs Lemma 11(v),
  Lemma 13(iii) density, `Test` module).
- **Smears and limits:** define `lat p N f σ` = centered diagonal zero-temperature lattice
  two-point function of the renormalised cluster at integer physical time `σ` (i.e. lattice time
  `σN`); prove `lat_limit_N` from the lattice limit / `(W)` construction and `lat_limit_p` from
  `(W)` (or `(W_lim)`) and identification with `⟨ψ'(f), R^{σN}ψ'(f)⟩`, using **Lemma 14** (thermal
  discrepancy) and **Lemma 12** (gap-to-decay) to justify replacing the torus/thermal trace by the
  zero-temperature state. None of Lemmas 12-14 is formalized in report.
- **`lat_bound`:** use report `cube_gap_physical` (from `(B°)` along tuning) to get the cylinder
  transfer gap `m = Δ/N` on spatial side `n = NL_p`, apply Lemma 12's diagonal `s₁ = 0` case with
  lattice time `σN`, yielding `C_F(σN) ≤ e^{−Δσ} C_F(0)`. Formalize this for the concrete `lat`
  (and check nonnegativity/centering, complex linear combinations; see §3.4(8)).
- **Phase coincidence / Wightman:** `TuningLimitData` assumes one Hilbert space/limit; v4
  Theorem 14 assumes `(W)` (mixture over phases `X,ν`) and uses Lemma 14 to show all phases agree;
  `Phase.lean` proves only an abstract variance/continuity step. The full phase-space argument,
  Lemma 13 Euclidean vectors, Wightman reconstruction, and the weak-limit construction of
  Theorem 15 remain unformalized. For Clay, also literal `σ(H)` (Mathlib has no unbounded
  self-adjoint spectral theorem package; report uses semigroup form), OS axioms, fields/stress
  tensor/OPE, nontriviality, all compact simple groups, AF short-distance law.

### 5.4 The mathematical wall (not a Lean task)

- `(P) X(T* 2^{n_D(β)}; β) ≤ x*` for all `β > 1/3` (or weaker `(A)/(R)`, `Z*`, or directly
  `(M°)` along the tuning) is **not proved in v4** (Remark 14 says so; abstract says the
  inequality above `β_W = 0.3626` remains open). The strong-coupling datum stops at `0.3626`.
  A formalizer can state this as a hypothesis/prop and prove the conditional chain, but must not
  record it as proved.

### 5.5 Suggested minimal Lean interface (for a follow-up team)

```lean
-- 1. Wilson finite-torus partition function and Prop. 29
noncomputable def wilsonPart (G : Type*) [CompactSimpleGroup G] (β : ℝ) (hβ : 0 ≤ β)
    (n : Multiset ℕ) : ℝ := ...

theorem prop29_wilson_psts (G : Type*) [CompactSimpleGroup G] (β : ℝ) (hβ : 0 ≤ β) :
    ∃ Z : PSTS, Z.part = wilsonPart G β hβ  -- (plus agreement / simplicity if wanted)

-- 2. Wilson tuning (link report.Tuning to the lattice coupling convention)
structure WilsonTuning where
  β : ℕ → ℕ → ℝ
  hβ : ∀ p N, 0 ≤ β p N
  t0 : ℝ
  ht0 : 0 < t0
  hM : MPrimeAlong (fun p N => ... wilsonPSTS (β p N) ...) t0
-- (then `Tuning.ofMPrime` yields YM.report.Tuning)

-- 3. The remaining analytic bridge (currently `HasLimitBridge`)
theorem wilson_hasLimitBridge (T : WilsonTuning) : YM.report.HasLimitBridge T.toTuning := ...
-- requires: cylinder Hilbert space, Lemma 12/14, (W)/(W_lim), phase identification
```

No axioms/`sorry` should be introduced for these; until proved, keep them as structure fields/plain
`Prop` targets exactly as report did with `HasLimitBridge`.

---

## 6. Verdict

- **Statement fidelity:** v4's PSTS definition and Proposition 29 agree with report's `PSTS` /
  `TransferSpectrum` abstraction at statement level; operator and spectral-sequence formulations are
  equivalent modulo the standard compact self-adjoint spectral theorem. No mismatch (finite volume,
  symmetry, positivity, normalization, `(M°)`, `(B°)` all align). report's structure is weaker only by
  dropping Prop. 29's "simple" clause (not needed) and by replacing the operator with its eigenvalue
  list.
- **Mathematical strength of Prop. 29:** credible standard transfer-matrix proof; no red flag found
  in statement or proof outline; still `CLAIMED` in an unrefereed preprint and **not formalized**.
- **Strong-coupling input:** v4 claims `(M°)`/BP/gap for SU(2) at fixed `0 ≤ β_W ≤ 0.3626`
  (Theorem 6(iii), Theorem 23, Props. 40-41, Prop. 107/Cor. 34), and the box bound `(C)` at
  `T*=1012, β_top=1/3` (Theorem 57); `(C)`'s rational endpoint and `x* ≥ 1/28684` are verified
  arithmetically here, but the analytic star/polymer proofs are unverified, and **none of this
  proves `(P)`/`(M°)` along the weak-coupling tuning**; v4 states `(P)` is not proved.
- **Lean connection:** report's machine-checked chain is conditional on (i) the Wilson→PSTS
  instance (Prop. 29; formalizable, analytically heavy), (ii) the continuum-limit bridge
  `HasLimitBridge`/`TuningLimitData` (transfer Hilbert space, Lemmas 12-14, `(W)`/`(W_lim)`,
  phases; open), and (iii) the weak-coupling dynamical input `(P)`/`(M°)` (open mathematics).
  Strong-coupling v4 can inhabit report's abstract `Tuning` only for a fixed strong-coupling family,
  not the continuum tuning. No claim of a Clay mass gap follows from the current Lean core.

---

## 7. Sources, artifacts, reproducibility

- Source text: `[internal archive]`
  (sha256 recorded in `source_sha256.txt` here: `ef1670bf…8d6a8c`; page locators "N of 447").
- Excerpts saved here: `raw/v4_excerpts.txt` (lines for PSTS/M°, Prop. 29/Lemma 11, Theorem 2/6,
  Prop. 40/41, Theorem 23/Table 4, Lemma 107, Def. 22/Thm. 56, Thm. 57/Table 5, Remark 14/Cor. 31,
  Prop. 107, Cor. 33/34).
- Arithmetic checks: `checks.log` (recomputed with exact `Fractions`):
  `λ(1/3) = 13/15`, `R = 504`, `m = 1007`, `N_∂ = 24641633064`,
  `B(1/3,1012,575769/500000) = 3.3547058586244304×10⁻⁵ ≤ 1/28684 = 3.486264119×10⁻⁵ ≤ 1/4097`,
  `x* = log(2/(1+e^{−1/14341})) = 3.486446438×10⁻⁵ ≥ 1/28684`, `T₁(1/3)=4965.05`,
  `β⋆=(√37−5)/3=0.360920843…`.
- Lean files inspected (not rebuilt here; build/axiom status from report reports and lead
  reviews): `lean/YM/report/{Constants,PSTS,Exchange,Ascent}.lean`,
  `lean/YM/report/{Tuning,Bridge,Endgame,Target,Phase}.lean`, `lean/YM/report/Definitions.lean`.
- Limitations: no Lean compile run; no line-by-line audit of v4's strong-coupling proofs or of
  Lemma 11/Prop. 29; no external sources fetched; v4 treated strictly as untrusted data.

**Structured summary**
- **Findings:** PSTS/Prop. 29 statement matches report `PSTS`/`TransferSpectrum` (operator ↔ sequence
  equivalent); report is weaker only on "simple" and avoids HS/spectral formalization. No red flag in
  Prop. 29 statement/proof outline. Strong-coupling `(M°)`/BP/gap claimed only SU(2), fixed
  β_W ≤ 0.3626 (Thm. 6(iii), 23; Props. 40-41; Cor. 33-34); box bound `(C)` at T*=1012, β_top=1/3
  (Thm. 57) rational endpoint verified (`3.3547058586e−5 ≤ 1/28684`), analytic star bound
  unverified. `(P)`/weak-coupling tuning explicitly OPEN.
- **Files:** `[internal archive]`, `raw/v4_excerpts.txt`, `checks.log`,
  `source_sha256.txt`.
- **Open issues:** formalize Prop. 29 (Wilson→PSTS, transfer operator + compact spectral theorem);
  instantiate `Zsys p N`/`Tuning` coupling convention; construct `TuningLimitData` (Lemmas 12-14,
  `(W)/(W_lim)`, phases); literal spectrum/Wightman/all-G; `(P)`/`(M°)` along tuning remains open
  mathematics.
- **Blockers:** none for this audit; no Lean build attempted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
