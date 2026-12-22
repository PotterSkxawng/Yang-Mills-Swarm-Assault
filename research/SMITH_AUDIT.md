# AUDIT - Smith, “Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean” (9 Nov 2026)

Auditor: report (auditor) · Date of audit: 2026-12-20
Target: A. T. Smith, Zenodo record `24094979`, DOI `10.5281/zenodo.24094979`, 344 pp., one version (9 Nov 2026).
Artifacts used (all in this directory):
- `Smith_Yang-Mills_construction_2026-11-09.pdf` (MD5 `ae65e8c2a4795dc584fd0441ed180663`, matches Zenodo; SHA-256 in `CHECKSUMS.txt`)
- `smith.txt` (`pdftotext -layout` extraction of the PDF)
- `zenodo/paper_source.tar.gz` (TeX source; MD5 matches Zenodo), unpacked in `paper_src/`
- `zenodo/lean_companion_sources.tar.gz` (Lean sources; MD5 matches Zenodo), unpacked in `lean_src/`
- `lean_src/outline/EXISTENCE_PATH.md`, `BRIDGE_INPUTS.md`, `build_outline.py` (the paper’s status registry / generator)

Status vocabulary used here: **Quote** = verbatim from the target (page/section given);
**Inference** = auditor’s reading; **Uncertainty** = not checked or underdetermined by what I saw.
This audit checked Section 10.1-10.2, the fixed-box route of Section 10.6, the relevant part of
Section 4.8, the abstract/Section 1/Section 2, Appendix A’s main entry, the outline registry, and the
deposited Lean sources at source-text level (I did not compile Lean). I did **not** line-by-line verify
the 300-page existence chain (Sections 3-9).

---

## 0. Bottom line

**Inference.** The conditional reduction in the paper is logically coherent as far as I could check it:
Hypothesis 10.16 is equivalent to a positive spectral gap of the Osterwalder-Schrader Hamiltonian
(Theorem 10.18); Hypothesis 10.16 follows from a single fixed-physical-box free-energy defect bound
`D_N(h; ℓ0) ≤ 2/137` for all `N ≥ K` (Lemma 10.75 + Proposition 10.76 + Proposition 10.71), provided
the family’s boxes are dyadic multiples `ℓ_N = 2^{j_N}ℓ0` with `N2^{-j_N} → 0`. I re-derived the
spectral certificate, the dyadic-doubling lemma and the numerical constants, and found no gap or
circularity in that subchain. The bound `E` itself (the “seed”) is **not proved**; the paper says so
repeatedly and identifies it with centre-flux confinement plus a zero-flux gap on one box of a few
string lengths at weak bare coupling - i.e. the infrared/crossover problem itself, not a small leftover.

**Red flags.** (1) The paper’s Lean companion covers **only the existence path**. Every mass-gap result
(Hypothesis 10.16, Theorems 10.18/10.33/10.38/10.71/10.88, Proposition 10.76, Theorem 1.2, Lemma 11.4,
Theorem 11.5, Corollary 11.6) is off the registry: no Lean tag, no companion entry, no Appendix A
record, no `leanst@` entry. (2) Even the existence-path formalization is incomplete by the paper’s own
account: 132 results = 80 “verified”, 44 “verified from named inputs”, 7 partly formalized, 1 Bałaban;
45 bridge items (incl. `thm:main`) = 16 Balaban-side inputs, 16 unwired paper results, 12 unformalized
paper computations, 1 setting item; `MainInputs6` is a large structure (not two estimates); the `Package`
contains only (B1)-(B4); Appendix A lists “Open glue … not wired”. (3) The deposited Lean tarball is
not self-contained: `Existence/CDX_AxiomAudit.lean`, `Existence/LatticeRP.lean`, `Existence/Restriction.lean`
import `UnitA.*` and `UnitB.*` modules that are absent from the archive; the CDX allow-list names 24
such modules incl. `UnitA.DoublingLemma`, `UnitA.UniformGap`, `UnitB.Diagonal`, `UnitB.Moments`,
`UnitB.SingleConverse` - apparently off-deposit Lean work on the very spectral/seed chain, not
reported or audited in the paper. `build.py` is a Windows-workstation script. (4) Provenance: unrefereed
Zenodo-only preprint, single author, “Several AI language models were used as tools”; the registry notes
refer to a “source paper”, a “correction sequence”, a “combined-paper”, and `research/…` drafts that are
not in the submission.

**Verdict.** Worth formalizing in WP2 **as a reduction**, with `E` kept as an explicit hypothesis and
with the existence chain’s inputs kept explicit. Not a solution; `E` is the whole crossover/IR
difficulty in a new coordinate. Priority for formalization: the abstract spectral certificate
(Theorem 10.18) + the deterministic dyadic-defect chain (Lemma 10.75 / Prop 10.76 / Prop 10.71); do
not rely on the paper’s Lean deposit for the mass-gap chain or for the claimed trust base.

---

## 1. Exact statements (quotation, with locators)

### 1.1 What the paper says it does - §1.1, p. 4

> “This paper does not solve that problem in full. It constructs the theory, with two estimates taken
> as named inputs, and it proves the mass gap under one hypothesis, which it shows to be equivalent to
> the mass gap and reduces to a bound on one physical box that it does not prove.” [p. 4]

### 1.2 Theorem 1.1 (Existence) - pp. 5-6

> **Theorem 1.1 (Existence).** LEAN: verified from named inputs Let `G`, `ρ` and `L` be as above and
> `h ≥ h_F`. Bałaban’s theorem is used through the reading of its coupling hypothesis (B4) recorded in
> Remark 4.7 and through Lemmas 4.5, 4.6 and 4.34, each at its stated scope. Two estimates are taken as
> inputs and are not proved in this paper:
> - **(I1)** for the operator product expansion in (c), the joining-scale local-norm assertion of
>   Remark 7.23 for the source classes used there (its global-spectator companion is proved, Lemma 7.22);
> - **(I2)** for the stress tensor in (d), the increment-birth bound (IB) of Proposition 8.35.
>
> Every other step is proved below; Remark 1.3 says where each of the remaining estimates is proved.
> Let `F` be an admissible countable set of scalar marks containing `O_s` (for instance, when also
> `h ≥ h_SP`, the set `F = {O_s}`, which is admissible by Proposition 5.28), and let `D` be the dictionary
> of the fields of `F` and of all their derivative fields. For every sequence of sides `ℓ_N ∈ 2M_B ℕ`
> with `ℓ_N → ∞` (Assumption 5.1), the refining family of Wilson lattice gauge theories
> `(Λ_N, a_N, β_N)`, `a_N = L^{-N}`, with bare couplings `β_N = β_N(h)` selected by the renormalization
> group (Theorem 4.8) and independent of the sides, has a subsequence, the common extraction of
> Convention 11.1, along which the following hold.
>
> **(a) Euclidean Schwinger distributions.** For every `n ≥ 1` and all fields `O_1,…,O_n ∈ D` the cutoff
> Schwinger functions converge to tempered distributions `S_n(O_1(x_1)⋯O_n(x_n))` on `S(R^{4n})`. The
> hierarchy satisfies the temperedness and linear growth condition `(E0')`, the reflection positivity
> `(E2)` and the symmetry `(E3)` of Osterwalder and Schrader [27, 28]; it is invariant under all
> translations of `R^4` and covariant under the hyperoctahedral group `B_4` with the tensor laws of the
> fields; the distributions of the derivative fields are the distributional derivatives; and the
> extension of every `S_n` across the coincidence diagonals is the one inherited from the cutoff family
> (Theorem 5.50, Corollary 5.52).
>
> **(b) Local fields.** For every `d` the space `V_d` of gauge-invariant local polynomials of dimension
> `d` in `F` and its covariant derivatives is finite dimensional, and every `O ∈ V_d` has a renormalized
> lattice field `O_N`, a bounded gauge-invariant local function of the link variables, with finite lower
> mixing: `O_N` is a combination of lattice words of dimension at most `d`, the correspondence
> `O ↦ O_N` is linear, intertwines the hyperoctahedral group, and is compatible with derivatives and,
> through normal products, with products. The dimension-four block is normalized by the complete frame
> of the twenty-one curvature bilinears; `O_s` is not mixed with the other twenty components
> (Proposition 6.28, Theorem 6.29). For the fields of `D` the Schwinger distributions of (a) are those
> of these lattice fields (Theorem 6.33).
>
> **(c) Short distances.** For nonnegative nonzero `f_1, f_2 ∈ C_c^∞(R^4)` with `supp f_i ⊂ B(y_i, 1)`,
> `|y_1 − y_2| > 2`, and `f_{i,r}(x) = r^{-4} f_i(x/r)`, the connected two-point function satisfies, as
> `r → 0`,
> `S(O_s(f_{1,r}); O_s(f_{2,r})) = ḡ(r)^4 r^{-8}[(3 dim g / π^4) ∬ f_1(x)f_2(y)|x−y|^{-8} dx dy + o(1)]`,
> `ḡ(r)^{-2} = c_G log(1/r) + h`,
> and the operator product expansion holds for every finite dictionary of renormalized words closed
> under lower mixing whose components form an admissible dictionary (Definition 5.31), with
> coefficients having the singularities prescribed by the engineering dimensions up to logarithms, to
> every order in the running coupling, and with finite-order matching to the running-coupling
> expansion (Theorem 7.1).
>
> **(d) Stress tensor.** There is a symmetric tensor field `T_{μν}` of dimension four in the curvature
> frame which satisfies the Ward identity of Theorem 8.46 on every probe of every list of the scalar
> sector, is conserved away from the insertion points, generates the translations of the insertions
> through its flux, and is nonzero (Propositions 8.7, 8.23, 8.30 and 8.35, Theorem 8.46).
>
> **(e) Hilbert space and Hamiltonian.** Let `A_+` be the algebra of words in the fields of `D` with
> test functions supported in `{x_0 > 0}`, and `⟨P, Q⟩ = S(ΘP · Q)` the reflected form. The completion
> `H` of `A_+` modulo the null space of this form is a separable Hilbert space with the vacuum
> `Ω = [1]`, on which the time translations `[P] ↦ [τ_{te_0}P]`, `t ≥ 0`, extend to a strongly continuous
> self-adjoint contraction semigroup `e^{-tH}` with `H ≥ 0` and `HΩ = 0`, and the spatial translations
> extend to a strongly continuous unitary group `e^{ia·P}`, `a ∈ R^3`, whose generators `P_1, P_2, P_3`
> are commuting self-adjoint operators commuting with `H` and annihilating `Ω` (Proposition 11.3).
>
> **(f) Nontriviality.** `Ω^⊥ ≠ {0}`, and the theory is not the free gauge theory: the scaled connected
> two-point function of `O_s` carries the logarithmic factor `(c_G log 1/r)^{-2}` with the nonabelian
> coefficient `c_G ∝ C_A ≠ 0`, which no constant renormalization of the field removes (Theorem 11.7).
>
> Let `Δ_⊥ = inf spec(H|_{Ω^⊥})` and `Δ = inf(spec H \ {0})`, with `inf ∅ = ∞`, and let `D_0 ⊂ D` be the
> scalar sector: `O_s` and its derivative fields of all orders, with their tensor laws. [pp. 5-6]

Notation fixed just before the theorem (p. 4-5): `G` compact connected Lie group with simple Lie algebra,
`ρ : G → U(D)` faithful unitary rep, `c_G = 11 N_ρ C_A/(24π^2 T_ρ)` the one-loop coefficient of the beta
function, `L` the fixed odd block factor of Section 4, `h` the terminal inverse coupling (fixes the
physical unit), `h_F` the threshold of Theorem 6.33, `h_SP` the threshold of Prop 5.28.

### 1.3 Theorem 1.2 (Mass gap) - pp. 6-7

> **Theorem 1.2 (Mass gap).** In the setting of Theorem 1.1, assume Hypothesis 10.16, and let `m > 0`
> be a rate for which the native long-time decay test of Definition 10.15 holds on some total centred
> family; by Theorem 10.18 these are exactly the numbers `0 < m ≤ Δ_⊥`. Then the following hold;
> Remark 1.3(ii) records which statements use only the hypothesis.
>
> **(a) Euclidean covariance.** The Schwinger distributions of the fields of `D_0` are covariant under
> the Euclidean group `R^4 ⋊ O(4)`, with their tensor laws, on all test functions vanishing to every
> order on the coincidence diagonals (Theorem 9.21(ii)).
>
> **(b) Wightman theory.** There are a closed subspace `H_0 ⊂ H` containing `Ω` and reducing `H`, a
> strongly continuous unitary representation `U` of the universal covering group of the restricted
> Poincaré group on `H_0`, and, for every field `O ∈ D_0`, an operator-valued tempered distribution
> `O(x)` on a common dense invariant domain `D ⊃ Ω`, such that the Wightman axioms [37] hold: Poincaré
> covariance with the tensor law of `O`, locality, the spectrum condition, cyclicity of `Ω` for the
> field polynomials, and invariance and uniqueness of `Ω`. The Wightman functions are the analytically
> continued Schwinger distributions of (a), and the generator of the time translations of `U` is
> `H|_{H_0}`.
>
> **(c) Spectral gap.** `ker H = CΩ` and `spec H ⊂ {0} ∪ [m, ∞)`; the same holds for `H|_{H_0}` and for
> the generator `H_e` of the translations in every direction `e` of Section 10. The joint spectrum of
> `(H, P)` on `H_0` lies in `{0} ∪ {p_0 ≥ (|p|^2 + m^2)^{1/2}}`. The mass satisfies
> `0 < m ≤ Δ = Δ_⊥ < ∞`, and likewise `m ≤ inf(spec H|_{H_0} \ {0}) < ∞`.
>
> **(d) Exponential clustering.** For words `A, B` separated by the distance `d` along a direction `e`,
> with `A, B` rotation-covariant when `e` is not a coordinate direction,
> `|S(AB) − S(A)S(B)| ≤ e^{-md} S(Θ_{e,c}A·A)^{1/2} S(Θ_{e,c+d}B·B)^{1/2}`; translates of fixed words
> cluster at the rate `m` (rotation-covariant words) or `m/2` (all words); and for every `C < Δ` and
> every component `O` of a field of `D_0` with `⟨Ω, O(x⃗)Ω⟩ = 0`, `|⟨Ω, O(x⃗)O(y⃗)Ω⟩| ≤ e^{-C|x⃗−y⃗|}`
> for `|x⃗−y⃗|` sufficiently large (Theorem 10.88, Corollary 10.89).
>
> **(e) Necessity of the hypothesis.** Conversely, if `ker H = CΩ` and `spec H ⊂ {0} ∪ [m_0, ∞)` for some
> `m_0 > 0`, then Hypothesis 10.16 holds, with every rate `0 < m ≤ m_0` (Theorem 10.18). [pp. 6-7]

### 1.4 Remark 1.3 - what each statement rests on (p. 7-8)

> **(i) Theorem 1.1.** Statements (a), (b), (e) and (f), and the scalar short-distance law of (c), use no
> input beyond Bałaban’s theorem and the proofs of this paper. … The input (I1) is used only for the
> operator product expansion of (c). The input (I2) is used only through Condition (FT), which
> Proposition 8.35 proves from it, and so enters (d).
>
> **(ii) Theorem 1.2.** The statements of (c) about `H` on `H`, the separation bound of (d) along the
> coordinate directions and the clustering of translates of arbitrary words at the rate `m/2` follow
> from the hypothesis by Theorems 10.18 and 10.88, using only translation invariance, `B_4` covariance
> and, for `Δ < ∞`, `Ω^⊥ ≠ {0}` (Theorem 11.7(ii)). The remaining statements use in addition the
> conditions (SD), (LF), (FT) and (CAL) of Section 8 and the conclusions of Theorem 6.33(iv) for the
> dictionary of Section 9, which hold by Propositions 8.7, 8.23, 8.30 and 8.35; through (FT) they use
> (I2). Statement (e) is the converse direction of Theorem 10.18, whose hypotheses are the conventions
> of Section 10.
>
> **(iii)** In one table:
>
> | Statement | Uses, beyond Bałaban’s theorem and the proofs of this paper |
> |---|---|
> | Theorem 1.1(a), (b), (e), (f); the scalar law of (c) | nothing |
> | Theorem 1.1(c), operator product expansion | (I1) |
> | Theorem 1.1(d) | (I2), through (FT) |
> | Theorem 1.2(c); (d) along coordinate directions; translates at rate m/2 | Hypothesis 10.16 |
> | Theorem 1.2(a), (b); the rest of (d) | Hypothesis 10.16; (SD), (LF), (FT), (CAL), hence (I2) |
> | Theorem 1.2(e) | Theorem 10.18 alone |
>
> [pp. 7-8; minor imprecision noted in §4.3(i): row 4 labels all of 1.2(c), though the `H_0` and
> joint-spectrum clauses of (c) need (a),(b), hence I2]

### 1.5 Definition 10.15 and Hypothesis 10.16 - p. 249

> **Definition 10.15 (Native long-time decay test).** A set `F_0 ⊂ A_+` is a *total centred family* if
> `{f_P : P ∈ F_0}` is total in `Ω^⊥`. Let `m > 0`. The refining family satisfies the *native long-time
> decay test with rate `m`* on `F_0` if for every `P ∈ F_0` there are `N_j → ∞` along the extraction and
> times `t_j ∈ a_{N_j}ℕ` with `t_j → ∞` and `t_j ≤ b_{N_j,P}`, such that
> `C_{N_j,P}(t_j) ≤ exp{−m t_j + o(t_j)}` (`j → ∞`). [p. 249]

Here `C_{N,P}(t) = S_N(Θ(I_N P)·τ_1^{t/a_N}(I_N P)) − S_N(I_N P)S_N(I_N P)` (eq. (10.2)), and
`b_{N,P} = ℓ_N − 2a_N(n_{N,P}+1)` (below (10.2)).

> **Hypothesis 10.16 (Terminal clustering).** There is `m > 0` such that the refining family satisfies
> the native long-time decay test of Definition 10.15 with rate `m` on `A_+`: for every word `P ∈ A_+`
> there are `N_j → ∞` along the extraction and times `t_j ∈ a_{N_j}ℕ` with `t_j → ∞` and
> `t_j ≤ b_{N_j,P}` such that `C_{N_j,P}(t_j) ≤ exp{−m t_j + o(t_j)}` as `j → ∞`. [p. 249]

Quantifier reading (inference): `∃m>0 ∀P∈A_+ ∃(N_j)_j ∃(t_j)_j` with the `o(t_j)` allowed to depend
on `P` and on the sequence. `N_j,t_j` are not required common across `P`; no uniform cutoff gap is
required. Note that Hypothesis 10.16 is **dictionary-dependent** (`A_+`, `H`, `H` depend on the fixed
dictionary `D` of Assumption 10.3), but the paper observes (p. 249): if the seed of Prop 10.76 holds
with dyadic sides, it gives the hypothesis for every such dictionary at once because the gap bound is
on the whole gauge-invariant transfer-matrix space `K_N`.

### 1.6 Theorem 10.18 (Native rate certificate) - pp. 250-251

> **Theorem 10.18 (Native rate certificate).** Let `G` be a compact connected Lie group with simple Lie
> algebra, `ρ` a faithful unitary representation, and `(a_N, β_N)` the refining family of Theorem 4.8,
> with the cutoff data and continuum limit of Conventions 10.1 and 10.3. Let
> `Δ_⊥ = inf spec(H|_{Ω^⊥}) ∈ [0, ∞]`, with `inf ∅ = ∞`. If `Δ_⊥ > 0`, then `ker H = CΩ` and
> `Δ_⊥ = Δ = inf(spec H \ {0})`. For every `m > 0` the following are equivalent:
> - **(a)** the native long-time decay test with rate `m` holds on some total centred family;
> - **(b)** for every `P ∈ A_+` and every `t ≥ 0`, `lim_N C_{N,P}(a_N⌈t/a_N⌉) = ⟨f_P, e^{-tH} f_P⟩ ≤ e^{-mt}‖f_P‖^2`;
> - **(c)** for some `N_0 ∈ ℕ` and some `δ ∈ a_{N_0}ℕ`, with `r = e^{-mδ}`, every finite list
>   `(P_1,…,P_J)` in `A_+` and every `d ≥ 0` satisfy `lim inf_N λ_min(M_{N,d}) ≥ 0`, where
>   `M_{N,d}[(α,a),(β,b)] = r C_N(P_α,P_β;(a+b)δ) − C_N(P_α,P_β;(a+b+1)δ)`, `0 ≤ a,b ≤ d`, a Hermitian
>   matrix, defined for all large `N`;
> - **(d)** `ker H = CΩ` and `spec H ⊂ {0} ∪ [m, ∞)`;
> - **(e)** `m ≤ Δ_⊥`.
>
> If `w_ρ c_G < 1`, they are also equivalent to
> - **(f)** for some choice of proper spatial link colour classes `C = C_N ⊂ E(T_N)`, some total centred
>   family `F_0 ⊂ A_+` and every `P ∈ F_0` there are `N_j → ∞` along the extraction and times
>   `t_j ∈ a_{N_j}ℕ` with `t_j → ∞` and `t_j ≤ ½ℓ_{N_j} − 2T_P − a_{N_j}` such that the exterior-projected
>   correlation `R_{N_j,C,P}(t_j)` of (10.16) satisfies `|R_{N_j,C,P}(t_j)| ≤ exp{−m t_j + o(t_j)}`.
>
> If they hold, the test with rate `m` holds on all of `A_+`, with testing times in `δ_0ℕ` for any
> prescribed `δ_0 ∈ a_{N_0}ℕ`, and (c) holds for every `δ ∈ ⋃_{N_0} a_{N_0}ℕ`. In particular
> Hypothesis 10.16 holds if and only if `Δ_⊥ > 0`, and then it holds with every rate `0 < m ≤ Δ_⊥`.
> [pp. 250-251; numbering of equations/typeset as in PDF]

The equivalence (a)-(e) does **not** use `w_ρ c_G < 1`; only the extra fibre-decay certificate (f) does.

### 1.7 The remaining estimate E: Lemma 10.75, Proposition 10.76, Remark 10.77, Remark 4.44

**Definition of the defect.** Proposition 4.32(d) (p. 52): for cut-off depth `r` and box side `S`,
`D_r(h; S) = 16 log Z_r(S) − log Z_r(2S)`, where `Z_r(S)` is the Wilson partition function (3.1) on the
four-dimensional periodic cubic torus of side `S` at lattice spacing `a_r = L^{-r}` and inverse coupling
`β_r(h)`. Also `|D_N(h;S) − D_K(h;S)| ≤ C_B(S,h) e^{-dK}` for `N ≥ K`, with `C_B(S,h) = 16ℓ_{S,h}^{-1}C_S + ℓ_{2S,h}^{-1}C_{2S}`.

**Setup for Lemma 10.75** (p. 284): fix `h ≥ h_1`, `N ≥ 1`, admissible side `ℓ_0 ∈ 2M_Bℕ`. For
`v ∈ ℤ_{≥0}^4`, `Λ(v)` is the periodic lattice of spacing `a_N` with period `2^{v_μ}ℓ_0` in direction `μ`;
`Z(v) = Z_{Λ(v), β_N(h)}`; `f(v) = log Z(v)`; `p_μ(v) = 2f(v) − f(v+e_μ)`,
`D(v) = 16f(v) − f(v+𝟙)`, `δ_j = D(j𝟙)`; so `δ_0 = D_N(h;ℓ_0)`. Put `C_* = 1708/25`, `s_* = 2/137`, so
`C_* s_* = 3416/3425 < 1`.

> **Lemma 10.75 (Dyadic doubling of the defect).** If `δ_0 = D_N(h;ℓ_0) ≤ s_*`, then, with
> `q = C_*δ_0`, for every `j ≥ 0`:
> (a) `δ_{j+1} ≤ C_*δ_j^2` and `0 < δ_j ≤ C_*^{-1} q^{2^j}`;
> (b) on the spatial torus `T^{(j)} = (a_Nℤ/2^jℓ_0ℤ)^3` at `β_N(h)`, `ϑ(2^jℓ_0/a_N) ≤ δ_j/4` and
> `gap(H_{T^{(j)}}) ≥ ℓ_0^{-1} log(1/q)`;
> (c) if `j ≥ 1`, then `ϑ(2^{j-1}ℓ_0/a_N) ≤ 2δ_{j-1}` on `T^{(j)}`.
> Here `ϑ` is the excited trace of Proposition 3.5(v) for the torus named. [pp. 284-285]

> **Proposition 10.76 (From a fixed-box seed to the hypothesis).** Let `h ≥ h_1`, let
> `ℓ_0 ∈ 2M_Bℕ` be an admissible side, let `K ≥ 1`, and suppose that
> `D_N(h;ℓ_0) ≤ 2/137 (N ≥ K)`.
> By Proposition 4.32(d) this holds for some `K ≥ 1` if the continuum fixed-box defect
> `D_∞(h;ℓ_0) = lim_{N→∞} D_N(h;ℓ_0)` satisfies `D_∞(h;ℓ_0) < 2/137`, or quantitatively at a single
> cutoff `K` if `D_K(h;ℓ_0) ≤ 3/274` and `C_B(ℓ_0,h)e^{-dK} ≤ 1/274` (Remark 4.44).
> Put `q = C_* sup_{N≥K} D_N(h;ℓ_0)` and `m_{ℓ_0} = ℓ_0^{-1} log(1/q)`, so that
> `m_{ℓ_0} ≥ ℓ_0^{-1} log(3425/3416) > 0`.
> (a) For every `N ≥ K` and `j ≥ 0`, the Hamiltonian of the spatial torus `(a_Nℤ/2^jℓ_0ℤ)^3` at
> `β_N(h)` has gap at least `m_{ℓ_0}`, and for `j ≥ 1` its excited trace satisfies
> `ϑ(2^{j-1}ℓ_0/a_N) ≤ (50/1708) q^{2^{j-1}}`.
> (b) Under Conventions 10.1 and 10.3, for the refining family at this `h`, if its sides are
> `ℓ_N = 2^{j_N}ℓ_0` with `N2^{-j_N} → 0`, then the gap condition of Proposition 10.71(a) with
> `m = m_{ℓ_0}` and the thermal condition (10.55) hold. Consequently `ker H = CΩ`, `Δ_⊥ ≥ m_{ℓ_0}`,
> and Hypothesis 10.16 holds. [p. 285]

> **Remark 10.77 (The seed).** By Proposition 10.76 this route needs only its hypothesis at one
> admissible side `ℓ_0 ∈ 2M_Bℕ`, together with the dyadic sides `ℓ_N = 2^{j_N}ℓ_0`, `N2^{-j_N} → 0`, for
> the family: the bound `D_N(h;ℓ_0) ≤ 2/137` for every `N ≥ K`, or, through Remark 4.44, the continuum
> fixed-box defect bound `D_∞(h;ℓ_0) < 2/137` … or the one-cutoff bound `D_K(h;ℓ_0) ≤ 3/274` with
> `C_B(ℓ_0,h)e^{-dK} ≤ 1/274` … **This paper does not prove it.** The dyadic sides are a choice of the
> family: for instance `j_N = N^2` gives sides `ℓ_N = 2^{N^2}ℓ_0 ∈ 2M_Bℕ` that tend to infinity, with
> `N2^{-j_N} → 0`; a family with these sides satisfies the standing data of Convention 11.1, and the
> mass gap obtained on this route is asserted for the theory built from such a family. [p. 286]

`Remark 4.44 (A fixed-box seed at one cutoff and in the continuum limit)` (p. 63) records the
`D_∞(h;S) < 2/137` and one-cutoff forms and that `D_N(h;S) ≤ 2/137` forces `r_N(S) > 0.99817` for all
`z ∈ Z(G)` with `z^2 = e` (by Corollary 4.37).

**What E means, in the paper’s words:**
- Lemma 10.80 (p. 287): `D_N(h;ℓ_0) ≤ 2/137` for all `N ≥ K` ⇒ on the four transverse tori
  `T_i(ℓ_0)` of the box pair `(ℓ_0, 2ℓ_0)`, `ϑ_N^{(i)}(n) ≤ 4/137` and `gap(H_{T_i(ℓ_0)}) ≥ ℓ_0^{-1} log(137/4)`;
  conversely gap ≥ m + thermal bound at a shorter reference size ⇒ `D_N(h;ℓ_0) ≤ 30Θe^{-m(ℓ_0−ℓ_ref)}`.
- Remark 10.81 (p. 287): “By Lemma 10.80, the seed of Remark 10.77 is equivalent to a gap, uniform in
  the cutoff, on the four transverse tori of one physical box, together with a thermal bound on them at
  a shorter reference size. The gap alone is not the seed … In one sentence: the seed says that the
  theory in a box of side `ℓ_0`, at inverse temperature `ℓ_0`, is frozen, with no thermal term in its
  free energy and its Polyakov loops [54] confined.”
- Remark 10.83 (p. 288): “Together with Lemma 10.80, the seed is therefore exactly: on one box of side
  `ℓ_0`, electric centre flux costs `ℓ_0ΔE ≳ 12` and the zero-ﬂux sector has a gap, uniformly in the
  cutoff; in the conﬁning reading `ΔE = σℓ_0` this is `σℓ_0^2 ≳ 12`, a box of about three string
  lengths. In words, the running coupling continues to grow through the crossover until the box
  freezes. This paper proves the growth inside Bałaban’s regime (Theorem 4.8) and does not prove it
  beyond.”

### 1.8 The other routes to Hypothesis 10.16 (Summary, p. 290, and §10.6)

> “Hypothesis 10.16 follows from any one of: (T) together with (D^ga) (Theorem 10.60), or (T) together
> with (CL) (Theorem 10.38), where (T) may be replaced by the bounds listed in Remark 10.41; (EF) in the
> window form of Remark 10.65 (Proposition 10.64); its temporal-limit form (10.56) with the thermal
> condition (Proposition 10.71(b)); a gap uniform in N with the thermal condition (Proposition 10.71(a));
> or the bound `D_N(h;ℓ_0) ≤ 2/137` for `N ≥ K` at one admissible side `ℓ_0 ∈ 2M_Bℕ`, with the dyadic
> sides `ℓ_N = 2^{j_N}ℓ_0`, `N2^{-j_N} → 0`, for the family (Proposition 10.76). Remark 10.86 is a route
> to the uniform gap. The consumers are proved here; the inputs are not. Among the inputs, the fixed-box
> seed is the one this paper singles out: it holds at strong coupling for every compact simple group
> (Remark 10.78), it is equivalent to a cutoff-uniform gap with a thermal bound on one box (Lemma 10.80),
> and what remains is to carry it along the trajectory of Theorem 4.8 from the strong-coupling window to
> the coupling of the family, the step stated in Remark 10.78.” [p. 290]

---

## 2. Dependency breakdown

### 2.1 What the paper proves vs. what it takes as input

**Existence half (Theorem 1.1).** The paper claims to prove, for arbitrary compact connected `G` with
simple Lie algebra, faithful `ρ`, odd `L ≥ 13`, `h ≥ h_F`:

- **Trajectory / coupling flow** (Section 4): exact shooting family `β_N(h)` (Theorem 4.8(i)-(iv),
  volume-independent, asymptotic freedom `|β_N(h) − h − A_L N| ≤ 2E + R(h,N)`, `A_L = c_G log L`,
  `R(h,N) = O((1+log(1+N))^{21})`), via Proposition 4.9 (couplings increments: two-loop remainder
  `|β_{j+1}^B − b_j| ≤ C_1 g_j^2(1+log(1/g_j))^{20}`, `|Σ_{j<n} b_j − c_G n log L| ≤ E`, continuity) and
  Theorem 4.24 (one-loop coefficient). This is the paper’s claimed closure of the Balaban
  coupling-flow gap (not independently verified in this audit).
- **UV stability, marked families, fixed-box comparison** (Theorem 4.8(v)-(vii), Propositions 4.30-4.32).
- **Uniform source bounds / continuum Schwinger distributions** (Section 5): Condition (SP)
  (Definition 5.16), admissible dictionaries (Definition 5.31), marked multiscale representation
  (Proposition 5.30), uniform cumulant bound `|K_{a,I}(f_1,…,f_n)| ≤ A_n (n!)^{10} ∏ p(f_i)`
  (Theorem 5.42), convergence to OS distributions along an extraction with inherited contact
  extension (Theorem 5.50, Corollary 5.52). Reflection positivity at every cutoff from the Wilson
  measure (Proposition 3.5).
- **Local fields and renormalization** (Section 6): covariant grammar, 21-component first-mark curvature
  frame, finite lower mixing, normal products, `O_s` scalar curvature density (Theorem 6.33).
- **Short-distance law and OPE** (Section 7): scalar law (Theorem 7.25 / Theorem 1.1(c)); OPE
  (Theorem 7.43 / Theorem 1.1(c)) **conditionally on (I1)**; averaged ultraviolet localization
  (Theorem 7.21).
- **Ward identity and stress tensor** (Section 8): exact lattice identity, stress ansatz, calibration
  criterion (SD), (CAL), (LF), (FT) (Propositions 8.7, 8.23, 8.30, 8.35), Theorem 8.46, **conditionally
  on (I2)** through (FT).
- **Euclidean covariance on scalar sector** (Section 9, Theorem 9.21): for tests vanishing to every
  order on diagonals; nonscalar covariance conditional on extra assumptions (SD,WK,Q,AN) it states.
- **OS Hilbert space / H, P** (Proposition 11.3) and **nontriviality / finite mass** (Theorem 11.7).
- **Mass-gap deterministic chain (Section 10)**: Lemma 10.2 (Laplace representation of cutoff
  correlations), Lemma 10.4 (Gram/time pairing convergence), Lemma 10.5-10.6, Theorem 10.7 (diagonal
  certificate), Proposition 10.8 (converse), Proposition 10.9 (shifted moments), Theorem 10.18 (native
  rate certificate), Lemma 10.70 (periodic vs temporal-limit comparison), Proposition 10.71 (uniform
  cutoff gap), Lemma 10.75 (dyadic doubling), Proposition 10.76 (seed ⇒ hypothesis), Theorem 10.88,
  Corollary 10.89 (clustering of local fields), Lemma 10.87 (all directions equivalent). Also, off the
  E route: whole-colour contraction Theorem 10.12, Prop 10.13-10.14, the terminal-law route
  (Definitions 10.21/10.30/10.34, Theorems 10.33/10.38), Dobrushin variants (Defs 10.54/10.58,
  Theorems 10.56/10.60), evolved-form floor (Prop 10.64), total covariance (Lemma 10.39, Cor 10.40,
  Remark 10.41), two-mark births (Prop 10.27), etc.

**Explicitly not proved in the paper** (all stated as such):
1. **(I1)** joining-scale UV localization assertion (Remark 7.23); used only for the OPE.
2. **(I2)** increment-birth bound (IB) of Prop 8.35; used only through (FT) → stress tensor.
3. **E / seed** (`D_N(h;ℓ_0) ≤ 2/137` ∀N≥K, or `D_∞(h;ℓ_0)<2/137`; equivalently a box frozen with
   confined centre flux and zero-flux gap); “This paper does not prove it.” (Remark 10.77).
4. **All other routes to Hypothesis 10.16**: terminal polymer form (T) of Def 10.30 (the expansion of
   the terminal relative density on large-field histories is not constructed, Remark 10.31), covariance
   clustering (CL) of Def 10.34 (not proved), block Dobrushin (D) fails at small terminal coupling
   (Remarks 10.57/10.62), gauge-aligned (D^ga) unproved, evolved-form floor (EF) unproved, Assumption 10.42
   (readings of Balaban’s large-field construction) + conditional covariance bounds of Remark 10.41(a),(c)
   unproved, thermal conditions unproved in practice, signed prefix bound Remark 10.86 unproved.
5. **Strong-coupling seed** (Remark 10.78): stated without proof, and “nothing in this paper depends
   on” it; “This paper does not carry the strong-coupling statement along the trajectory to that
   coupling; the step between the two is the crossover.” (pp. 286-287).
6. The two lattice-model remarks of Remark 10.17 (stated for comparison, not used, no proofs).
7. The two halves / equivalent reductions of Remark 4.45(ii)-(iii) are “stated without proof, as forms
   that a bound on the seed may take; nothing in this paper depends on them” (p. 63-64).

### 2.2 Named inputs, external results, readings of Balaban

**External mathematical inputs that enter the logical chain.**

- **Bałaban’s renormalization-group papers** [1-6, 8-12], consolidated as **Theorem 4.1 (Bałaban)**,
  tagged “OUTSIDE INPUT (Bałaban, as printed)” (pp. 22-23):
  - (B1) background fields [4], [8,(1.1),(2.2)-(2.3)]: unique regular critical orbit, compatibility,
    analytic/holomorphic dependence.
  - (B2) propagators [1,2], [5, Thms 3.1-3.12, Cor 3.5-3.8]: `K, M_a, C, C'` invertible with uniform
    bounds, exponential kernels, random-walk expansions, positive at real backgrounds.
  - (B3) small-ﬁeld eﬀective actions [8, Thm 3], [9]: inductive estimates (1.1)-(1.22), localized
    activities `E^{(j)}(X,·)`, Gaussian factor, second-derivative kernel `Π_{μν}`, coupling increment
    `β_{k+1}^B`, irrelevance of remainders.
  - (B4) large ﬁelds [10,11,12]: two-sided bounds on effective densities (4.5), coupling recursion.
  - (B5) insertions [9, Lemmas 1-3, (1.33)-(1.36), (1.41)-(1.43), (2.1)-(2.41)]: two-stage cluster
    expansion. **“Later sections apply the second stage to the fluctuation action plus a further family
    of activities; that extension is Lemma 4.5 below, and it is not part of the printed statement.”**
  - (B6) large-field histories [12, (1.71)-(1.89), §2]: history decomposition, positivity/operator
    bounds, birth suppression, reserve, size recursion, resolution. The paper records **readings** in
    Remarks 4.2-4.4 (B4 coupling, vacuum constants, resolution time, births after the first step,
    operator form of (1.89)); the Lean entry for `s03:prop:msr` still lists `ReserveAt`, the
    identification of large-field terms with `MRepZ.Tev`, `FromRun`, `StepC` as named inputs (bridge).
  - Lemmas derived by reading Bałaban: Lemma 4.5 (second stage for added families), Lemma 4.6
    (reserve induction with enlarged cost), Lemma 4.34 (fading memory).
- **Named analytic inputs of the paper**: (I1) (Remark 7.23 / (7.44)); (I2) (IB) in Prop 8.35:
  `|Cov_{μ_a}(F_π, D_j)| ≤ C_{π,η} ‖χ‖_{C^3} L^{(1+η)(j−N)} ‖I_j‖_j / ‖χ‖_∞`, `0 ≤ j < N`.
- **External classical results cited/proved-used**:
  - Osterwalder-Schrader axioms/reconstruction [27,28]; Osterwalder-Seiler [29] (reﬂection positivity /
    transfer matrix for lattice gauge theory); Lüscher [25]; standard OS reconstruction (Glimm-Jaffe
    [21, Ch. 6]).
  - Streater-Wightman [37] (Wightman axioms; Bergmann-Hall-Wightman analyticity; Jost points).
  - Perron-Frobenius/Perron theorem, spectral theorem, Stone’s theorem, Hahn-Banach/Weierstrass,
    Cauchy estimates, Hoelder, etc.
  - Dobrushin [47] / Dobrushin-Shlosman [18] (block Dobrushin / constructive uniqueness criterion)
    in Section 10.5 (used only in alternative routes, not in the E route).
  - Bröcker-tom Dieck [13] (closed subgroup theorem, smoothness of ρ) in Lemma 3.2.
  - Bargmann-Hall-Wightman, Mack-Petkova [41,42], Kovács-Tomboulis [40], Kogut-Susskind [53],
    Polyakov [54] - cited in remarks/context, not in the proof chain.
  - Dimock [17] exposition of Bałaban, Magnen-Rivasseau-Sénéor [26], lower-dimensional works, etc. -
    context only.

**Named inputs inside the Lean main theorem (see §2.3 for detail).** `pkg : BalabanTheorem.Package`
(clauses (B1)-(B4) only), `R : RGIn pkg` (RG point, torus data, two-loop data, `HeadInput` at every
depth incl. the coefficient-level conclusion of `s03:lem:LH7`), `I : MainInputs6` with fields `msrc`,
`mem` (marked construction with (SP) at steps k≥1, (B5) at complex backgrounds, (B6) data), `LS`, `hn`,
`fam5`, `t1`, `f21`, `scal`, `cG`, `ope`, `ward` (`WardIn''`: `RemModel`, `FTIn`, `CALIn`, `P3Inputs`,
19 `HypRest''` fields, `hκsym`). These are *not* all “properties of Balaban’s construction used without
stating them”; many are unformalized paper results (kind W/P) and the paper’s own inputs (I1),(I2)/setting.

### 2.3 What is claimed about Lean formalisation and its trust base - then what the sources show

**Claims (quotation).**
- Abstract p. 1: “The proof is written in the classical way and is accompanied, result by result, by a
  formal development in Lean 4 with Mathlib. Bałaban’s printed renormalization-group theorems are the
  only hypothesis from outside the paper in its trust base; some formal proofs still take, as named
  inputs, properties of his construction that he uses without stating them. Each result on the
  maintained existence path carries the status of its formalization … Of these 132 results, one is
  Bałaban’s theorem; of the others, 80 are verified, 44 are verified from named inputs that are stated
  with their locators, and 7 are partly formalized. The existence theorem itself is a single Lean
  theorem, proved from named inputs (Section 2.4), whose conclusion is the conjunction of the
  statements of the results it cites.”
- §2.1 p. 10: “When this version was generated it consisted of 1077 files in the directory
  `lean/Existence/`”; toolchain v4.34.0-rc1, Mathlib revision `1f29011`.
- §2.1 p. 11: “The maintained registry follows the existence dependency path … Clauses used only for
  the mass gap are not on this path. … 32 results, Theorem 1.1 among them, are pinned only to the
  definitions and structures they use, in the placeholder form `(∀ _ : type_of% @X, True)`; their
  propositions are true by construction, and for Theorem 1.1 the outline theorem proves a trivially
  true proposition.” “Besides Bałaban’s theorem, the outside input, the outline has one open step:
  the block of Theorem 4.8 with Propositions 4.30, 4.31 and 4.32.”
- §2.2 p. 11: “A Lean proof is checked by the kernel … The formal development uses no `sorry`,
  declares no `axiom`, and every pinned declaration depends only on the three standard axioms of Lean
  and Mathlib (`propext`, `Classical.choice`, `Quot.sound`), as reported by `#print axioms`. Each file
  is compiled with warnings treated as errors, and the build writes a receipt with the SHA-256 of the
  source and of the compiled file.”
- §2.2 p. 11: “Some results are still bridge … because their Lean proofs take, as named inputs listed
  in the companions, properties of Bałaban’s construction that he uses without stating them as
  theorems (for instance the locality of his averaging operation); these are to be proved from his
  printed statements, and until they are, the results that take them are not counted as built. The
  second stage of his cluster expansion with an added family … is proved in Lean from the printed
  first stage (files `B5Final_*.lean` and `B5C_*.lean`); the companion of Section 4 records the inputs
  this part still takes.”
- §2.3 p. 12: “The tags describe the registered Lean declarations. Repairs to the written proof do not
  by themselves update those declarations or discharge their named inputs. In particular, a new lemma
  introduced in this edition is not certified by the tag of a result that cites it; the correspondence
  of the repaired statement with the formal declaration must also be checked.”
- §2.4 p. 12: `thm_main6` takes `(B : StandingBase fam ρ Adm) [Fintype B.𝔉] [DecidableEq B.𝔉]
  {n : ℕ} {lb : ...} (pkg : Package lb B.P.L) (R : RGIn pkg) (hρ : Continuous ...)
  (I : MainInputs6 B pkg R hρ) (hD : 0 < D) : MainConclusion ...`; “When every named input, in R and
  in I, has been discharged, the theorem is Theorem 1.1 for finite F with Bałaban’s theorem (B1)-(B6)
  as its only hypothesis.”
- Appendix A, p. 302 onward: the ledger lists 132 results “on which Theorem 1.1 rests”; no Section 10
  or Theorem 1.2 entries.

**What the deposited sources show (checked).**
- `lean_src/Existence/` has 1077 `.lean` files (matches); `outline/` and `build.py` present.
- No `sorry`, no `admit`, no `axiom` declaration, no `native_decide` in `Existence/*.lean`
  (the two “axiom” hits are comments). I did **not** compile; `#print axioms` claims are not verified.
- `Existence/MGw_9.lean` (around lines 60-280) confirms `thm_main6` and its hypotheses. `BalabanTheorem.lean`
  docstring says: **“Clauses (B5) and (B6) are not yet included; see BALABAN_STATEMENT_PLAN.md.”**
  So `pkg` is (B1)-(B4) only; B5/B6 enter via `MainInputs6.mem` / `MSRMember` fields (e.g. `hSP`,
  `hbase`, `hsmall`, `hcost`, `hres`, `hfac`, `uvmod`, `hratio`).
- `RGIn` (MGw_8.lean:87) includes `p : RGPoint pkg`, `T : TorusData`, `Dd : TwoLoopData`, and
  `hH : ∀ m, 1 ≤ m → Incr.HeadInput ... (∑_{j<m} bcoef T j)`. Its docstring: “among them the conclusion
  of `s03:lem:LH7`”; Appendix A p. 303 adds “its identification with the second-moment route’s `b_j =
  c[log Z^{(j)}]` is not yet made”.
- `MainInputs6` (MGw_9.lean:226): fields `msrc`, `mem : Members'`, `LS`, `hn`, `fam5 : Family5.Inputs`,
  `t1 : T1In`, `f21 : First21In`, `scal : ∀(t1 t2 f1 f2), PairCond ... → ScalarCutoff ...`, `cG : ℝ`,
  `ope : OPEData`, `ward : WardIn''`. `WardIn''` contains `Prb, Ctx, B0,WardBase0, ft : FTIn,
  LM : LatContact, RM : RemModel, hκsym, cal : CALIn, rest : HypRest'' (19 fields), p3 : P3Inputs`.
- Appendix A pp. 302-303 “what is proved, and the inputs” for 1.1 explicitly lists: `I_0`, `SmallStep`,
  `BareEval`, `LF/LFCost/LFReserve`, `hfac`, `hcard`, `GFChart`, `hS`, `hadm`, `UVmod`, extensive ratio,
  `(QF1) constants`, `First21In`, `ScalarCutoff`, `cG`, `OPEData`, `FTIn`, `CALIn`, 29 `HypRest`
  fields, `P3Inputs`, and **“Open glue: word-form / joint-form identification … (b)(ii) (T1) for normA
  vs operator form, (b)(iii) B4-intertwining/refnorm, (b)(iv) not wired; c_G not tied to Flow.A = c_G
  log L; SD and LF enter Ward through HypRest; SmallStep/LFCost/LFReserve/UVmod are (B5)/(B6) readings
  outside Package; Standing.adm not linked to the members’ ClauseSP.”**
- `outline/BRIDGE_INPUTS.md` (6 Nov 2026) lists **45 bridge items** (all 44 bridge results plus
  `thm:main`): kinds **B 16** (Bałaban construction properties not printed), **W 16** (conclusions of
  paper results whose Lean exists, not yet wired), **P 12** (paper computations not formalized), **S 1**
  (setting). The paper’s abstraction “some formal proofs still take, as named inputs, properties of his
  construction” understates the P/W items. `outline/EXISTENCE_PATH.md` count: 153 items on the
  existence path (132 results + 21 defs/conventions/remarks); `built 80, bridge 44, partial 7, input 1`;
  141 blocks; 1 open step.
- **Mass-gap results are not formalized in the deposited development.** `gen/companion_sec09.tex`:
  “The table lists the 2 results of this section on which Theorem 1.1 rests” - those two are
  Conventions 10.1 (Cutoff data, verified) and 10.3 (Words and continuum limit, bridge), *not*
  Definition 10.15/Hypothesis 10.16/Theorem 10.18/Prop 10.76/Theorem 10.88. The PDF’s formal companion
  at the end of Section 10 lists “Not used by Theorem 1.1: … Hypothesis 10.16, … Theorem 10.18, …
  Lemma 10.75, Proposition 10.76, … Theorem 10.88, Corollary 10.89 …”. `gen/leanstatus.tex` has no
  entries for `hyp:terminal`, `thm:rate`, `s09:prop:seed`, `thm:main-gap`, etc. The source has
  `\leanbadge{...}` calls on these labels, but since no `leanst@` macro is defined they print nothing.
  Appendix A has no Section 10/11 mass-gap entries. Grep of `Existence/*.lean` finds no Lean
  declarations for Theorem 10.18 / Prop 10.76 / the constant 2/137.
- **Deposit is not self-contained.** `Existence/CDX_AxiomAudit.lean` imports `UnitA.Audit`,
  `UnitA.ExistingAudit`, `UnitB.Diagonal`, `UnitB.Moments`, `UnitB.SingleConverse`;
  `Existence/LatticeRP.lean` imports `UnitB.Thermal`; `Existence/Restriction.lean` imports
  `UnitB.Setting`. None of `UnitA/`, `UnitB/` are in the tarball (only `Existence/`, `outline/`,
  `build.py`). The CDX allow-list names 24 off-deposit modules whose names map onto the mass-gap/seed
  chain: `UnitA.BuildCentre, CentreTwist, Characters, DoublingC, DoublingLemma, Neutral, Neutrality,
  SectorProjections, Sectors, SectorTraces, TwistBounds, TwistedTrace, TwistOperator, UniformGap,
  VacuumNeutral, WilsonRep, WilsonRows, Audit, ExistingAudit` and `UnitB.Diagonal, Moments, Setting,
  SingleConverse, Thermal`. `build.py` hard-codes `[local path]` and
  `[local path]`; `tools/build_paper.py` (Appendix B) is absent. The paper’s
  Appendix B digest (`83b8ec71…`) could not be reproduced by my simple reconstructions, and the build
  cannot be run from the deposit as-is (missing modules; Windows paths; toolchain absent).
  *Uncertainty:* the missing `UnitA/UnitB` sources may exist in the author’s working repository; they
  are not in the Zenodo deposit and no statuses/declarations for them appear in the paper.
- `outline/EXISTENCE_PATH.md` and `build_outline.py` notes repeatedly refer to a “source paper”, a
  “correction sequence”, a “combined-paper” (`c37-c38`, `c33`, `c39`), and `research/...` drafts
  (`balaban_coupling_flow_completion_20261012`, `pairs_trace_repair_20261105`, `WALK_PROOF`), none of
  which are in the submitted PDF/TeX. They also say things like “This records the written analytic
  supplying proof, not a kernel formalization of that full application; formal statuses and existing
  named interfaces stay unchanged.” So parts of the current written proof (esp. UV localization
  repairs) have no corresponding Lean declarations.

**My trust-base assessment.** The only outside theorem assumed as a *Lean axiom-free hypothesis* is
`pkg : Package` = Bałaban (B1)-(B4) as structures; the Lean `thm_main6` additionally assumes `R` and
`I`, containing (B5)/(B6) readings, (SP) at steps k≥1, and 19 unproved Ward fields among much else.
Thus the abstract sentence “Bałaban’s printed theorems are the only hypothesis from outside the paper
in its trust base” is true only in the narrow sense that no extra `axiom` is declared; as a statement
that the Lean proof’s hypotheses are exhausted by Balaban’s printed theorems it is **not** what
`thm_main6` exhibits (and the paper’s own §2.2/Appendix A partly acknowledge this). The status count
“80 verified / 44 bridge / 7 partial” is the author’s registry; I confirmed the registry text but did
not compile any Lean declaration.

---

## 3. Precise statement of the remaining estimate E

Let all notation be as in the paper.

**Fixed data.** `G` a compact connected Lie group with simple Lie algebra; `ρ : G → U(D)` faithful
unitary; `L` the fixed odd block factor `L ≥ 13`; `h_1 = γ^{-2} + 2E` from (4.8) (with
`0 < γ ≤ min(γ_B, e^{-10})`, `4Eγ^2 ≤ 1`, `C_1γ^2(1+log(1/γ))^{20} ≤ ½A_L`), and in the theorem
`h ≥ h_F ≥ h_1`; `M_B` the odd cube side of Convention 5.1 chosen for the dictionary (requires the
marks to have bounded stencil radii); `a_N = L^{-N}`; `β_N(h)` the exact-shooting bare coupling of
Theorem 4.8 (depends on `N,h,G,ρ,L`, not on the box sides). For a side `S` (in physical units, an even
multiple `2M_Bℕ` in the application), `Λ_N(S)` is the 4D periodic lattice of spacing `a_N` and period
`S` in all four directions; `Z_N(S) = Z_{Λ_N(S), β_N(h)}` is the Wilson partition function (3.1) (no
sources).

**Defect.** `D_N(h; S) := 16 log Z_N(S) − log Z_N(2S)` for `N ≥ 1`, `h ≥ h_1`, `S` an admissible side
(`S ∈ 2M_Bℕ`). This is `D_r(h;S)` of Proposition 4.32(d) at `r = N`. By Prop 4.32(d),
`D_N(h;S)` is Cauchy in `N` at rate `e^{-dN}` and `D_∞(h;S) := lim_N D_N(h;S)` exists and is finite.

**E (the fixed-box free-energy defect bound).**
> There exist an admissible side `ℓ_0 ∈ 2M_Bℕ` and `K ≥ 1` such that
> `D_N(h; ℓ_0) ≤ 2/137` for every `N ≥ K`.  **(E)**

Equivalently (Prop 10.76/Remark 4.44): `D_∞(h;ℓ_0) < 2/137` for some admissible `ℓ_0`; or
quantitatively at one cutoff `K`, `D_K(h;ℓ_0) ≤ 3/274` and `C_B(ℓ_0,h) e^{-dK} ≤ 1/274`.

**Family restriction (must hold for the conclusion).** The refining family’s sides must be
`ℓ_N = 2^{j_N}ℓ_0` with integers `j_N ≥ 1` (for large `N`) and `N 2^{-j_N} → 0` (e.g. `j_N = N^2`).
Then `ℓ_N ∈ 2M_Bℕ`, `ℓ_N → ∞`; the couplings `β_N(h)` are unchanged (independent of sides);
`T_N = (a_Nℤ/ℓ_Nℤ)^3`; `M_N = ℓ_N/a_N = 2^{j_N}ℓ_0/a_N`; `⌊M_N/2⌋ = 2^{j_N-1}ℓ_0/a_N`.

**Quantifiers / uniformity.**
- `G, ρ, L, h, M_B` are fixed; `ℓ_0`, `K`, `m_{ℓ_0}` may depend on them (and on the constants of
  the dictionary in Assumption 10.3); they are **independent of `N` and `ℓ_N`** (uniform in the cutoff
  and volume).
- No uniformity in `G`, `h` or over dictionaries is claimed; the result is for every fixed admissible
  choice.
- `D_N(h;ℓ_0)` is defined with no source/dictionary, so E is dictionary-free.
- E is required for **all** `N ≥ K`, not a subsequence. `D_N ≤ 2/137` implies `q := C_* sup_{N≥K}
  D_N(h;ℓ_0) ≤ C_*·2/137 = 3416/3425 < 1`; `m_{ℓ_0} := ℓ_0^{-1} log(1/q) ≥ ℓ_0^{-1} log(3425/3416) > 0`.

**What E implies, step by step.**
1. **Lemma 10.75** (checked; constants verified, see §4.1): if `δ_0 := D_N(h;ℓ_0) ≤ 2/137`, then for
   all `j ≥ 0`, `δ_{j+1} ≤ C_*δ_j^2`, `0 < δ_j ≤ C_*^{-1} q_N^{2^j}` with `q_N = C_*δ_0 ≤ q`,
   `gap(H_{T^{(j)}}) ≥ ℓ_0^{-1} log(1/q_N) ≥ m_{ℓ_0}` on the spatial torus of side `2^jℓ_0`, and
   `ϑ(2^{j-1}ℓ_0/a_N) ≤ 2δ_{j-1} ≤ (50/1708) q^{2^{j-1}}` for `j ≥ 1` (uniform in `N ≥ K`).
2. **Thermal condition** (10.55): `a_N^{-p} ϑ_N(⌊M_N/2⌋) → 0` for every `p ≥ 0`; from the bound:
   `a_N^{-p}ϑ_N(⌊M_N/2⌋) ≤ (50/1708) exp(p N log L − 2^{j_N-1} log(1/q)) → 0`, since `N2^{-j_N} → 0`
   and `q < 1`.
3. **Proposition 10.71(a)**: under (10.55), a uniform gap `gap(H_N) ≥ m` for all large `N` implies
   condition (b) of Theorem 10.18 with rate `m`; here `gap(H_N) ≥ m_{ℓ_0}` by step 1 (with `j = j_N`).
   Therefore `ker H = CΩ`, `m_{ℓ_0} ≤ Δ_⊥`, and Hypothesis 10.16 holds with every rate `0 < m_0 ≤ Δ_⊥`.
4. **Theorem 10.18** then gives, for every `m_0 ≤ Δ_⊥`, `ker H = CΩ` and `spec H ⊂ {0} ∪ [m_0,∞)`;
   Theorem 1.2(c) gives the gap statement for `H`; Theorem 10.88(i) gives the norm bound
   `‖e^{-tH}|_{Ω^⊥}‖ ≤ e^{-mt}`; coordinate-direction clustering and the `m/2` translate bound follow
   from translation invariance and `B_4` covariance alone (Remark 1.3(ii)).
5. To obtain the **full Theorem 1.2** (Euclidean O(4) covariance of the scalar sector, Wightman
   reconstruction, joint spectrum, all-direction clustering), one additionally needs Theorem 9.21(ii)
   (scalar-sector covariance), Theorem 9.21(i)/Theorem 11.5/Cor 11.6 and Theorem 11.7(iv). Those need
   the stress tensor conditions (SD),(LF),(FT),(CAL), hence **(I2)** (but not (I1)). The spectral-gap
   statement on `H` itself and coordinate-direction clustering use only Hypothesis 10.16 beyond the
   existence clauses (a),(b),(e),(f) of Theorem 1.1, which per Remark 1.3(i) use no named input beyond
   Bałaban (but do rely on the whole written existence proof).

**What E does not need.** `E ⇒` spectral gap/coordinate clustering does **not** use `w_ρ c_G < 1`
(that condition is only for the fibre-decay certificate (f) of Thm 10.18 / Prop 10.14), does not use
(I1), does not use the terminal polymer (T)/(CL) conditions, and does not require `D`-independent
admissibility except for the definitions of `A_+`, `H` and Lemma 10.4.

**Remarks on the constant `2/137` (inference).** `s_* = 2/137` is a tuned smallness threshold making
the rational majorant of Lemma 10.75 close (`C_*s_* = 3416/3425 < 1`); any smaller positive threshold
would work with the same argument, and nothing suggests `2/137` is sharp. It is not a physical
constant. The quantities `C_* = 1708/25`, `b_k`, `c_k` and all four rational differences in Step 5 of
Lemma 10.75 were re-checked with exact rational arithmetic (see §4.1).

---

## 4. Sanity checks and red flags

### 4.1 Does E ⇒ mass gap look coherent? (line-by-line check of the reduced chain)

**Checked in detail (Quote-level proof reading plus re-derivation).**

- **Theorem 10.7 (Diagonal certificate), pp. 244-245** [quote of mechanism]: for `H ≥ 0` self-adjoint,
  unit `Ω`, `HΩ=0`, a total family `f_i ∈ Ω^⊥`, `C_i(t)=⟨f_i,e^{-tH}f_i⟩`, measures `ν_{N,i}` on `ℝ`
  with `C_{N,i}(t)=∫e^{-tω}ν_{N,i}(dω)` for `0≤t≤b_{N,i}`, `b_{N,i}→∞`, moment convergence at
  `t = kδ`, and per-`i` subsequences/times with `limsup t_j^{-1} log C_{N_j,i}(t_j) ≤ −m`, one gets
  `ker H=CΩ` and `spec H ⊂ {0}∪[m,∞)`. **I re-derived the proof**: map `ω ↦ x=e^{-δω}`; the
  long-time decay drives the mass on `(1,∞)` (negative frequencies) to zero by Hoelder; the remaining
  measures on `[0,1]` have convergent moments (Lemma 10.6 Weierstrass), so the open-set Portmanteau
  bound gives `σ([0,λ))=0` for `λ<m`; totality gives the spectral conclusion. No gap found.
- **Lemma 10.5 (single-vector decay), Prop 10.8 (converse), Prop 10.9 (shifted moments, pp. 243-245)**:
  proofs are short and correct as far as checked. Prop 10.9's equivalence of `M_{F,d} ⪰ 0` with
  `T ≤ r` on `Ω^⊥` uses `T=e^{-δH}` and a polynomial-density argument; fine.
- **Lemma 10.2 (Laplace form of cutoff correlations), pp. 241-242**: writes the reflected cutoff
  correlation as Laplace transform of a finite positive measure using the transfer-matrix eigenbasis
  and `Tr(A_G^* T^k A_G T^{M-2n-k})/Tr(T^M)`; **appears correct** (note it needs the trace-class /
  Hilbert-Schmidt properties of `T` from Prop 3.5).
- **Lemma 10.4 (Gram/time pairings), p. 243**: uses (R2), (R3), (R5) (localization of products and
  uniform Schwartz bounds) and convergence of fixed-test pairings (R4) to show
  `C_N(P,Q;t_N)→⟨f_P,e^{-tH}f_Q⟩`; checked; requires support separation on the periodic box for large
  `N` (`ℓ_N→∞`), the `O(a_N)` shifts from time differences (R2), and boundedness (R3). Fine given
  Sections 5/11.
- **Theorem 10.18, pp. 250-251**: the proof assembles 10.7, 10.4, 10.5, 10.8, 10.9, and 10.14 for
  (f). I checked all directions (a)⇒(d)⇒(b)⇒(a), (c)⇔(d), (d)⇔(e), and (a)⇔(f) under `w_ρc_G<1`.
  No gap or circularity found; the only assumptions are the cutoff-data conventions and the
  existence-path results. The subtle point - per-source subsequences/times and negative-frequency
  cut-off measure mass - is handled correctly by Theorem 10.7.
- **Lemma 10.70 (periodic vs temporal-limit correlations), p. 281**: identity
  `E_{μ_N}[ΘF·τ_1^k F]−|E_{μ_N}F|^2 = Tr(A_G^*T^k A_G T^{m_0})/(1+ϑ_N(M))` and error bound
  `≤ (5ϑ+4ϑ^2)‖F‖_∞^2`; re-derived; correct given Prop 3.5(v),(vi) and the definitions.
- **Proposition 10.71(a), p. 282**: proof combines 10.70, (R6) (`‖I_N P‖_∞ ≤ C a_N^{-4d_P}`), the
  uniform gap, and 10.4 to verify Theorem 10.18(b); checked. It uses the thermal condition only to
  make `e_N→0`. Correct.
- **Lemma 10.75 (dyadic doubling), pp. 284-285**: I re-derived every step: transfer-matrix
  representation `p_μ(v)=2logΞ_1−logΞ_2`; `Υ`-inequality `2Ξ_4−Ξ_2^2−2Ξ_1^2Ξ_2+Ξ_1^4≥0`; the
  one-direction squaring bound `p_μ(v+e_μ) ≤ x^2/(2−x^2)`; the rectangle identity
  `p_μ(v+e_ν)=2p_μ(v)−2p_ν(v)+p_ν(v+e_μ)`; the rational majorant `e^u−1 ≤ uρ(u)`; the four-step
  induction with `b_k,c_k`; the `D(v_0+1) ≤ C_*D(v_0)^2` step; and the gap/thermal bounds in Step 7.
  All signs, indices and floor/ceiling issues check out. **Exact rational verification (Python
  `fractions`)** confirms `C_* = 1708/25`, `C_* s_* = 3416/3425`, `b_k s_* < 1/4`,
  `(b_k s_* ρ_k)^2 < 2`, the four `c_k` inequalities, the three `2b_k+c_k s_* ≤ b_{k+1}` inequalities,
  and the four claimed rational differences in Step 5 are exact.
- **Proposition 10.76, p. 285**: checked. From `D_N(h;ℓ_0)≤2/137` for all `N≥K`, `q=C_*sup D_N ≤
  C_*s_*<1`; Lemma 10.75 applied with `δ_0=D_N(h;ℓ_0)` gives gap `≥ℓ_0^{-1}log(1/q_N)≥m_{ℓ_0}` on all
  spatial tori `2^jℓ_0` and the excited-trace bound; `a_N^{-p}ϑ_N(⌊M_N/2⌋) ≤ (50/1708) exp(pNlogL −
  2^{j_N−1}log(1/q)) → 0`; Prop 10.71(a) gives the conclusion. No hidden issue with the fact that
  `ℓ_0` is fixed while `N→∞`; the `δ_0` in the lemma depends on `N` but all bounds are uniform because
  `sup_{N≥K} D_N(h;ℓ_0) =: D_* ≤ 2/137` is used. Good.
- **No circularity**: E is a statement about finite-volume partition functions `Z_N(S)` and fixed
  couplings `β_N(h)`; it does not reference the continuum Hilbert space, the mass gap, or any limiting
  spectral quantity. Hypothesis 10.16 is equivalent to the gap, E is a sufficient condition for
  Hypothesis, not assumed equivalent. The paper shows E is *nearly equivalent* to finite-box
  cutoff-uniform gap + thermal bound (Lemma 10.80), which is an independent finite-volume statement
  but morally the same difficulty.

**Conclusion of this subsection.** *Inference:* the reduced chain
`E (dyadic sides) ⇒ uniform cutoff gap + thermal bound (Prop 10.76/10.71) ⇒ native rate test
(Theorem 10.18) ⇒ ker H = CΩ, spec H ⊂ {0}∪[m,∞) ⇒ coordinate clustering (Theorem 10.88)`
is sound at the level of the paper’s stated lemmas, with no circularity and no missing uniformity found.
The chain’s inputs beyond E are the existence-path results (Section 5 bounds and the extraction/
conventions) and, for the full Theorem 1.2, (I2)/Section 9 and the reconstruction in Section 11.

### 4.2 Missing uniformity / hidden assumptions (inference)

- **The existence-path hypotheses are not discharged by E.** The reduction is conditional on the
  existence half (Theorem 1.1) and its named inputs (I1),(I2), Balaban’s theorem and the 45 bridge
  inputs of the Lean registry. For the pure spectral statement `ker H=CΩ, spec H⊂{0}∪[m,∞)`, one needs
  Theorem 1.1(a),(b),(e),(f) and the scalar law; Remark 1.3(i) says those need no (I1)/(I2), but the
  written proof of these uses Sections 3-9 and Balaban. For Theorem 1.2(a),(b) and parts of (d), one
  needs (I2) (through stress tensor → Theorem 9.21(ii)).
- **The dictionary enters through admissibility and through (R3)/(R4)/(R6).** I checked that the gap
  bound of Prop 10.76 holds on the whole `K_N`, making Hypothesis 10.16 dictionary-independent, but
  the proof of Prop 10.71(a) and Lemma 10.4 still uses the source representation of the fixed
  dictionary (via `(R6)` and the bound `‖I_N P‖_∞≤C a_N^{-4d_P}`). This is supplied by Section 5 under
  (SP); the paper assumes an admissible countable set `F` containing `O_s` exists (e.g. `F={O_s}` when
  `h≥h_SP`). If no admissible dictionary exists for a given `h`, the theorem has no content; the paper
  asserts `F={O_s}` admissible for `h≥h_SP` via Prop 5.28, else assumes an admissible `F`.
- **The common extraction.** Theorem 10.18 uses the common extraction of Convention 11.1; E/Prop 10.76
  must hold along that extraction. Since endpoints in N of the defect do not depend on the extraction
  (`D_N` is an exact finite-volume quantity) and Prop 10.76(b) uses the stated extraction, there is no
  mismatch; but a formalizer must fix the extraction before stating Theorem 10.18.
- **`h` may be huge**: `h ≥ h_F ≥ h_1 = γ^{-2}+2E` with `γ ≤ e^{-10}`, so `h_1 ≥ e^{20} ≈ 4.85×10^8`
  and `β_N(h) ≥ ½(h+A_L N) ≥ ½ h_1` (Theorem 4.8(iii)). `ℓ_0` is allowed to depend on `h`; no
  explicit bound on `ℓ_0` or on `K` is given, so E is a pure existence statement in `(ℓ_0,K)`. This is
  legal but makes it impossible to check numerically without solving the physics.
- **“admissible side” means `ℓ_0 ∈ 2M_Bℕ`** (TeX `2M_{\rm B}\N`), not `2^{M_B}`. I initially
  mis-parsed the PDF extraction; the TeX source confirms `2M_{\rm B}\N`. The dyadic sides
  `ℓ_N=2^{j_N}ℓ_0` then remain admissible because `M_B` is odd and the number of cells is even.
- **No `w_ρc_G<1`**: the E route does not need the whole-colour contraction; this matters for `SU(3)`
  where `w_ρc_G>1`, but the paper’s E-route is stated for all compact simple `G`. Good (important
  positive point).
- **Family restriction**: E proves the gap only for the dyadic-side family `ℓ_N=2^{j_N}ℓ_0`, `j_N` with
  `N2^{-j_N}→0`, not for arbitrary `ℓ_N` (Theorem 1.1 allows every side sequence and then takes a
  subsequence). The Clay problem only asks existence of a theory, so restricting the family is
  legitimate, but this must be stated clearly in any formalization (the theorem is about a specific
  chosen family). Also `j_N` is not fixed in advance; only the asymptotic condition `N2^{-j_N}→0` is
  required.

### 4.3 Red flags / statement-provenance issues

**(a) E is the whole hard problem, not a technical leftover.** Quote Remarks 10.81, 10.83, 10.78 and
the Summary (pp. 286-290) above: E is (equivalent to) a cutoff-uniform gap plus thermal and
centre-flux-confinement bound on a single box of a few string lengths at weak bare coupling. The paper
itself says the remaining step is the crossover, and that its strong-coupling seed statement (unproved
here) cannot be carried along the trajectory. `D_∞(h;ℓ_0) < 2/137` requires the continuum free energy
of a periodic box to have thermal correction below `1.5%` - a genuinely nonperturbative IR statement.
So “reduced to a bound on one box” is true but does not lower the difficulty of the Clay problem.

**(b) Abstract vs formalization - mass gap is not formalized.** The abstract says the proof “is
accompanied, result by result, by a formal development in Lean 4 with Mathlib,” and the title says
“with a conditional mass gap and a formal companion in Lean.” In fact the formal development covers
**only the existence path** (Theorem 1.1). The paper states this in §2.1 (“Clauses used only for the
mass gap are not on this path”), but the abstract’s “result by result” and the title’s juxtaposition
are misleading. No Lean statement, declaration, status, or Appendix A record exists in the deposit for
Hypothesis 10.16, Theorem 10.18, Prop 10.76, Theorem 10.88, Theorem 1.2, Theorem 11.5, Corollary 11.6,
Lemma 11.4. The off-deposit `UnitA/UnitB` names suggest some formalization was attempted, but it is
not reported, not audited, and not reproducible.

**(c) Trust base and “two estimates”**: the abstract says besides Balaban’s printed theorems “the
existence theorem takes two estimates as named inputs” (I1),(I2). The Lean `thm_main6` actually takes
`pkg : Package` (B1-B4 only), `R : RGIn`, and `I : MainInputs6` with all the fields listed in §2.3.
The paper’s §2.2 and Appendix A explain that B5/B6, (SP) at steps k≥1, 19 Ward fields, etc. are
inputs; but the sentence “Bałaban’s printed theorems are the only hypothesis from outside the paper in
its trust base” is at best about absence of extra `axiom`s. It is not an accurate description of the
theorem’s hypothesis set. Also `Package` stops at (B1)-(B4), and B5/B6 are not formalized as printed
theorems in the package (their readings sit in `I`). `HeadInput.lh7` (the coefficient-level conclusion
of `s03:lem:LH7`, i.e. the coupling-flow key) is an input of `RGIn` and “its identification with the
second-moment route’s `b_j` is not yet made” (Appendix A p. 303).

**(d) Partial status of the existence-path formalization.** 45 bridge items = B16 + report + P12 + S1
(registry 6 Nov). 7 results partial, 32/132 outline propositions are placeholders `(∀ _ :
type_of% @X, True)` and the outline theorem is trivially true; the content is `thm_main6`. Appendix A
“Open glue” lines: word-form/joint-form identification, finite F only in word form, (b)(ii)/(iii)/(iv)
not wired, `c_G` not tied to `Flow.A = c_G log L`, SD/LF enter Ward through `HypRest`, `Standing.adm`
not linked to member `ClauseSP`. Paper §2.3: repairs to the written proof are not reflected in Lean
declarations; “a new lemma introduced in this edition is not certified by the tag of a result that
cites it.” The outline registry also refers to a “source paper”, “correction sequence”, “combined-paper
c37-c38”, and `research/…` documents absent from the submission - so parts of the written proof are
not in the paper at all (they are “recorded separately” in the author’s working files), and the paper
says these are “not a kernel formalization of that full application.”

**(e) Statement-fidelity gaps in the Lean existence theorem (statement audit, regardless of whether
proofs compile).**
- **Finite vs countable `F`.** The paper’s Theorem 1.1 quantifies over “an admissible countable set
  `F`”; §2.4 says “The Lean standing data take `F` finite; this covers `F={O_s}`, while the paper
  allows a countable `F`.” So the Lean statement is not the paper’s theorem as written.
- **“Conclusion is conjunction of cited results”, not a standalone statement.** `MainConclusion` in
  `Main10_7.lean` is a structure of fields, each `type_of%` of a cited Lean theorem applied to inputs;
  the docstring of `thm_main6` says the conclusion is a conjunction of statements of cited results.
  This makes comparison to Theorem 1.1’s English clauses non-transparent and leaves glue (e.g.
  word-form vs joint-form limits; (b)(ii)-(iv)) open.
- **Group hypotheses.** Lean `thm_main6` has `[Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [ConnectedSpace G] [Nontrivial G] [SecondCountableTopology G]` and a
  continuous faithful `ρ`, plus `LieBasis` inside the inputs; I found no Lean hypothesis that `G` is a
  Lie group or that its Lie algebra is simple. `S10_1.lean` says: “the Lie-theoretic hypotheses -
  connected, simple Lie algebra - are not expressible in Mathlib and are carried by the other
  sections’ Lean”; `LieBasis` assumes a real orthonormal basis `u_a` of Hermitian matrices whose
  exponentials lie in `ρ(G)` and which spans all Hermitian generators, but no simplicity. This is a
  statement-fidelity gap (whether the Lean theorem is stronger or vacuous for some groups needs a
  separate audit).
- **Coefficient `c_G` not tied to group data.** `ScalarCutoff.cG` is just a positive real input
  (`hcG : 0 < cG`); Appendix A says “c_G not tied to Flow.A = c_G log L”. The paper’s identification of
  `c_G` with `11N_ρC_A/(24π^2T_ρ)` (Theorem 4.24/§4.5) is not in the formal chain.
- **`Package` = (B1)-(B4) only**, while the paper's Theorem 4.1 includes (B5),(B6). The paper says
  (B5),(B6) enter through `I`; a formal statement audit must treat the paper's “only outside input
  Balaban (B1)-(B6)” and the Lean statement as different objects until the (B5)/(B6) readings are
  proved from printed statements.
- **Non-axiom trust**: I found no `sorry`/`axiom`/`native_decide` text in `Existence/*.lean`, but did
  not compile; the claim “every pinned declaration depends only on propext, Classical.choice,
  Quot.sound” is unverified by me, and the archive cannot be built as deposited.

**(f) Deposit/reproducibility issues.** As in §2.3: missing `UnitA/UnitB` modules (`import UnitB.Setting`,
`UnitB.Thermal`, `UnitA.Audit`, `UnitB.Diagonal`, `UnitB.Moments`, `UnitB.SingleConverse`); the CDX
allow-list names 24 off-deposit modules matching the mass-gap/seed results; Windows-only `build.py`;
missing `tools/build_paper.py`; simple digest reconstructions do not match Appendix B's digest; the
deposit has one version only (no later correction combining `UnitA/UnitB`). This means the Lean
“receipts” and the claim “1077 files” cannot be checked from the deposit alone; the paper’s official
Lean companion is incomplete for the very mass-gap chain it advertises in the title.

**(g) Scope restrictions in Theorem 1.2 relative to the Clay statement.**
- Wightman theory and Euclidean O(4) covariance are proved only for the **scalar sector** `D_0`
  (`O_s` and its derivative fields), not for all gauge-invariant local polynomials in `F` (e.g. tensor
  components of `F` are not in `D_0`); Theorem 1.1(c) OPE is for admissible scalar dictionaries;
  nonscalar covariance in Section 9 is conditional on extra assumptions (SD,WK,Q,AN) the paper
  explicitly says are not supplied.
- The existence is along a **subsequence** (common extraction) of a single refining family; no
  uniqueness of the limit, no full O(4) covariance for nonscalar fields, no Wightman theory outside
  the scalar sector under the paper’s proved statements. (For Clay, existence of some limit suffices,
  but the “axiomatic properties at least as strong as Wightman/OS” for the full field content is not
  established by this paper as stated.)
- The theory is not shown to be the free theory (nontriviality proved) and scalar short-distance law
  holds; but the OPE is conditional on (I1), stress tensor conditional on (I2).

**(h) Minor documentation imprecision**: Remark 1.3(iii) table row 4 lists “Theorem 1.2(c)” as using
only Hypothesis 10.16, while clause (c) also contains `H|_{H_0}` and the joint spectrum on `H_0`,
which per Remark 1.3(ii) need (a),(b) and hence (I2). This is a presentation glitch, not a mathematical
error, but a formalizer must split the clauses correctly.

**(i) Provenance / AI assistance.** Zenodo-only preprint (CC-BY-4.0), single author, no affiliation
listed, no refereeing; date 9 Nov 2026, PDF built 10 Nov 04:00 IST; acknowledgments: “The author worked
alone. Several AI language models were used as tools in the preparation of this work; the author is
responsible for its content.” The outline/registry files mention a “source paper from which this
edition was assembled,” a “correction sequence,” a “combined-paper” and `research/...` documents; the
PDF's own §2.1 says the registry follows “the source paper from which this edition was assembled.”
This is consistent with an AI-assisted assembly pipeline; it is not by itself a mathematical defect,
but it means: (i) the paper is not an independently human-vetted proof; (ii) several repair lemmas
exist only in the working corpus/outline notes, not in the submission; (iii) statements/tags may be
stale relative to the written text (the paper itself warns this). Status: **claimed**, unrefereed.

### 4.4 What is solid vs. uncertain (summary)

| Component | Auditor’s reading | Evidence / caveat |
|---|---|---|
| Theorem 10.18 equivalence (native rate test ⇔ spectral gap) | Sound as checked; proof readable | re-derived Thm 10.7 / 10.18; relies on Lemma 10.4 / (R3)-(R5) |
| Lemma 10.75 dyadic doubling & constants | Sound as checked; constants exact | exact rational arithmetic verified; proof re-derived |
| Prop 10.76 E ⇒ Hypothesis (dyadic family) | Sound as checked | re-derived; relies on Prop 10.71(a) + Lemma 10.70 + (R6) |
| Prop 10.71(a) uniform cutoff gap ⇒ rate | Sound as checked | Lemma 10.70 re-derived; uses (R6) |
| No circularity / no hidden uniformity in E⇒gap | Confirmed for reduced chain | E is finite-volume, dictionary-free; ℓ0,K may depend on G,ρ,L,h |
| E provability | Unknown; essentially the IR/crossover problem | paper: “does not prove it”; Lemma 10.80/Rem 10.81/10.83; strong-coupling seed unproved |
| Existence half (Sections 3-9) | Not audited; depends on 45 bridge inputs | 300 pages; Balaban readings, (I1),(I2); Balaban coupling-flow claim unverified |
| Formal Lean companion for existence | Registry: 80 built, 44 bridge, 7 partial; outline placeholders, open glue | source-text inspection only; not compiled; deposit incomplete |
| Formal Lean for mass gap | None in deposit/paper; off-deposit UnitA/UnitB only | imports missing; no declarations/statuses; CDX allow-list names them |
| Statement fidelity of Lean theorem vs Theorem 1.1 | Several gaps: finite F vs countable; c_G untied; group simplicity; conjunction vs theorem; B5/B6 in inputs | source inspection; statement audit needed before use |

---

## 5. Verdict and what a WP2 proof team must establish

### 5.1 Verdict (inference)

**Credible reduction worth formalizing? Yes - as a conditional reduction, with explicit caveats.**
- The subchain from **E (fixed-box defect ≤ 2/137 along dyadic boxes) + the existence half’s OS/Hilbert
  space data** to **`ker H=CΩ`, `spec H ⊂ {0}∪[m,∞)`, coordinate-direction exponential clustering**
  is coherent, self-contained at the lemma level, and I found no gap. It is a good formalization target
  in WP2 because it is a clean finite-volume-to-spectral reduction with explicit constants you can
  check mechanically (`Lemma 10.75` algebra, `Proposition 10.76` quantifiers), and it does not require
  the unproved terminal-law (T)/(CL) machinery or the `w_ρc_G<1` whole-colour contraction.
- Full Theorem 1.2 additionally needs (I2)/Section 9 (stress tensor) and Section 11 reconstruction;
  those are large and remain conditional on the existence chain and the paper’s unproved/unaudited
  parts.
- **This is not a Clay solution, and it does not make the hard estimate easier in any known way.** E
  is the crossover/IR statement (uniform weak-coupling box gap + centre-flux confinement); the paper
  does not prove it, its strong-coupling analogue is not proved either, and its own text says the
  remaining step is the crossover. The main value is a precise, checkable target and a sharp location
  for the remaining difficulty, plus formal infrastructure for the spectral certificate.
- **Do not rely on the paper’s Lean claim for the mass-gap chain.** The mass-gap results are not in
  the formal development; the existence-path Lean is bridge-heavy (44 bridge/7 partial/32 placeholder
  outline pins/“open glue”), the archive is incomplete, and repairs in the current text are not in
  Lean. Any WP2 formalization must re-state and prove its own reduction against a frozen statement of
  `E`, not inherit Smith’s Lean claims.

### 5.2 What exactly must a proof team establish (obligations)

Let `Ex` denote the existence-path hypotheses/outputs needed to define the OS Hilbert space `(H,Ω,H)`
from the Wilson family and the extraction (Sections 3, 5, 11, and Theorem 1.1(a),(b),(e),(f) plus the
scalar law if one wants `Ω^⊥≠{0}, Δ<∞`). Let `E` be the statement in §3.

**WP2-O1 (freeze definitions and statement fidelity).**
- Define: compact connected Lie group with simple Lie algebra; faithful unitary `ρ`; Wilson measure
  `μ_N` on `Λ_N` with equal side `ℓ_N∈2M_Bℕ`; `β_N(h)` (as a parameter with the Theorem 4.8 properties
  or as definition via shooting); transfer matrix `T_N`, `H_N=−a_N^{-1}log T_N`, `ϑ_N(n)`; `D_N(h;S)`,
  `D_∞(h;S)`; the common extraction; the OS Hilbert space `(H,Ω,H)` from the limiting Schwinger
  distributions; `Hypothesis 10.16` and `E`.
- Fix the mismatches in §4.3(e): countable vs finite `F` (either extend the formal theorem or record
  the finite-`F` restriction as a scope limitation), `c_G` tied to group invariants or explicitly a
  parameter, group simplicity encoded or explicitly quoted as an assumption, and clause-by-clause
  statements instead of a conjunction-of-cited-results structure.
- Separate the “pure spectral certificate” theorem (no gauge theory) from the Wilson/transfer-matrix
  theorem (needs finite-lattice data) and from the reconstruction theorem (needs I2/OS reconstruction).

**WP2-O2 (abstract spectral certificate - likely the best formalization target).**
- Formalize: Lemma 10.2 (Laplace form of `C_{N,P}`), Lemma 10.4 (pairing convergence), Lemmas 10.5-10.6,
  Theorem 10.7 (diagonal certificate), Props 10.8-10.9, Theorem 10.18 (all equivalences (a)-(e), and
  (f) only if `w_ρc_G<1` and the colour contraction is also formalized). State it abstractly over a
  Hilbert space with a self-adjoint `H≥0`, unit `Ω` with `HΩ=0`, and measures `ν_{N,i}` satisfying the
  listed hypotheses. This does not depend on the unproved E; it is the “consumer” half.

**WP2-O3 (deterministic transfer-matrix / defect chain).**
- Assuming the finite-lattice transfer-matrix structure (Prop 3.5: Perron-Frobenius, eigenbasis
  `1=r_0>r_1≥…`, `ϑ_N(n)=Tr(T^nP0)−1`, positivity) and the finite-lattice definitions, formalize:
  Lemma 10.70 (periodic vs temporal-limit correlation, with the `ϑ` error);
  Lemma 10.75 (dyadic doubling) with exact constants `C_*=1708/25`, `s_*=2/137`, all `b_k,c_k`;
  Proposition 10.71(a) (uniform cutoff gap + thermal condition ⇒ Theorem 10.18(b) with rate `m`);
  Proposition 10.76 (E + dyadic sides ⇒ gap + thermal condition ⇒ Hypothesis 10.16);
  and the elementary dyadic choice (e.g. `j_N=N^2`).
- Include the `(R6)` bound/`(SP)` origin of `‖I_N P‖_∞ ≤ C a_N^{-4d}` and the definitions of `C_{N,P}`;
  if formalizing abstractly, take `(R3),(R4),(R5),(R6)` as explicit hypotheses and record them as
  obligations inherited from WP1/existence.

**WP2-O4 (spectral-gap and clustering consumers under Hypothesis).**
- Formalize Lemma 10.87 (directions equivalent; coordinate directions need only translation + B4;
  all directions need O(4) covariance on the scalar sector), Theorem 10.88 (i), (ii), (iii) for
  coordinate directions, (iv) second bound; Corollary 10.89 (clustering of local fields, Jaffe-Witten
  form) given the continuity/analyticity input from the reconstruction. This yields the exact
  spectral gap and coordinate-direction clustering from Hypothesis 10.16.
- For the full Theorem 1.2(a),(b),(d)-noncoordinate, add hypotheses matching Theorem 9.21(ii) /
  (SD),(LF),(FT),(CAL), i.e. **(I2)** and the stress tensor; either formalize that chain or state it as
  a named input with exact locator (this is the honest minimum for WP2; WP1 owns existence).

**WP2-O5 (the estimate E itself - the open mathematical core).**
- The team must either prove E or isolate a smaller/alternative explicit estimate. What is needed:
  for fixed `G,ρ,L,h≥h_F`, exhibit `ℓ_0∈2M_Bℕ`, `K≥1` with `D_N(h;ℓ_0)≤2/137` for all `N≥K`
  (equivalently `D_∞(h;ℓ_0)<2/137`; or `D_K(h;ℓ_0)≤3/274` and `C_B(ℓ_0,h)e^{-dK}≤1/274`).
- By the paper’s own Lemmas 10.80-10.83 this amounts to a cutoff-uniform gap + thermal bound on four
  transverse tori of one box, i.e. centre-flux confinement (`σℓ_0^2≳12`) and a zero-flux gap at scale
  `ℓ_0`. Winning moves (if any) must bridge strong coupling to weak bare coupling β_N(h) through the
  crossover; strong-coupling seed (Remark 10.78) is not proved in the paper and not enough alone.
- A proof team should also check whether the factor `16` and the bound `2/137` are tight enough to be
  physically feasible for SU(2) (paper’s own illustration `S≈5/√σ`, `∆≥3√σ` gives `D_N≤2/137`), and
  whether any finite-scale rigorous certificate (interval arithmetic / lattice bounds) can prove
  `D_K(h;ℓ_0)≤3/274` plus the `C_B` bound for a finite box, then propagate via Remark 4.44/Prop 4.32(d).
  Without that, E remains an explicit named hypothesis.

**WP2-O6 (independent verification of the existence half / named inputs).**
- Before any “zero named hypotheses” claim, the 44 bridge/7 partial existence results, the
  `Package` (B1)-(B4) plus (B5)/(B6) readings, `HeadInput.lh7`/`b_j` identification, (I1), (I2), and
  the “open glue” items must be discharged or explicitly kept. In particular, the paper’s
  coupling-flow closure (Prop 4.9/Theorem 4.24) should be independently checked against the Balaban
  audit’s coupling-flow gap; this audit did not verify it.

**What would kill the reduction as a WP2 target.**
- Finding an actual mathematical gap in Lemma 10.70/10.75/Prop 10.71/10.76 or in the measure-theoretic
  certificate (I found none).
- Discovering that E is false for a simple gauge group/representation (no evidence; the paper proves
  necessary conditions and strong-coupling construction only).
- Discovering that the existence half is unusable (e.g., a fatal gap in the claimed coupling-flow
  closure or in the uniform source bounds); this would not kill the abstract spectral certificate but
  would kill the application to Yang-Mills.
- A mismatch in the extraction/uniformity (not found in Section 10; depends on Sections 5/11).

---

## Appendix A - Selected exact quotations with locators

1. **Abstract, p. 1**: “We construct four-dimensional quantum Yang-Mills theory from Bałaban’s
   renormalization group with two estimates taken as named inputs, and we prove its mass gap under one
   hypothesis, which we reduce to a bound on one physical box that is not proved here.” … “if the
   free-energy defect of a box of admissible side is at most 2/137 at every cutoff from some depth on,
   and the boxes of the family are dyadic multiples of it whose sides grow faster than the depth, the
   hypothesis holds.” … “Bałaban’s printed renormalization-group theorems are the only hypothesis from
   outside the paper in its trust base; some formal proofs still take, as named inputs, properties of
   his construction that he uses without stating them.” … “Of these 132 results, one is Bałaban’s
   theorem; of the others, 80 are verified, 44 are verified from named inputs that are stated with
   their locators, and 7 are partly formalized.”
2. **§2.1, p. 11**: “At the time of this version, 32 results, Theorem 1.1 among them, are pinned only to
   the definitions and structures they use, in the placeholder form `(∀ _ : type_of% @X, True)`; their
   propositions are true by construction, and for Theorem 1.1 the outline theorem proves a trivially
   true proposition.” … “Besides Bałaban’s theorem, the outside input, the outline has one open step:
   the block of Theorem 4.8 with Propositions 4.30, 4.31 and 4.32.”
3. **§2.2, pp. 11-12**: “Some results are still bridge (Section 2.3) because their Lean proofs take, as
   named inputs listed in the companions, properties of Bałaban’s construction that he uses without
   stating them as theorems (for instance the locality of his averaging operation); these are to be
   proved from his printed statements, and until they are, the results that take them are not counted
   as built. … Repairs to the written proof do not by themselves update those declarations or
   discharge their named inputs. In particular, a new lemma introduced in this edition is not certified
   by the tag of a result that cites it; the correspondence of the repaired statement with the formal
   declaration must also be checked.”
4. **Appendix A, p. 303** (entry for 1.1): “Open glue: word-form / joint-form identification … finite F
   only in the word form; (b)(ii) (T1) for normA vs operator form, (b)(iii) B4-intertwining/refnorm,
   (b)(iv) not wired; c_G not tied to Flow.A = c_G log L; SD and LF enter Ward through HypRest;
   SmallStep/LFCost/LFReserve/UVmod are (B5)/(B6) readings outside Package; Standing.adm not linked to
   the members’ ClauseSP.”
5. **Lemma 4.5, p. 24**: “Later sections apply the second stage to the fluctuation action plus a further
   family of activities; that extension is Lemma 4.5 below, and it is not part of the printed
   statement.”
6. **Remark 10.77, p. 286**: “This paper does not prove it.”
7. **Remark 10.78, pp. 286-287**: “One proves, by a strong-coupling comparison whose proof is not
   included here and on which nothing in this paper depends, that if `g_0^4 ≥ 64 v d_G r D^3/(3c_*)`,
   then `H_{g_0}` has a simple, strictly positive, gauge-invariant ground state and gap … uniformly in
   the volume. … This paper does not carry the strong-coupling statement along the trajectory to that
   coupling; the step between the two is the crossover.”
8. **Summary, p. 290**: “The consumers are proved here; the inputs are not. Among the inputs, the
   fixed-box seed is the one this paper singles out: it holds at strong coupling for every compact
   simple group (Remark 10.78), it is equivalent to a cutoff-uniform gap with a thermal bound on one
   box (Lemma 10.80), and what remains is to carry it along the trajectory of Theorem 4.8 from the
   strong-coupling window to the coupling of the family, the step stated in Remark 10.78.”
9. **Proposition 4.32(d), p. 52**: “the fixed-box defect `D_r(h;S) = 16 log Z_r(S) − log Z_r(2S)` … and
   `|D_N(h;S) − D_K(h;S)| ≤ C_B(S,h) e^{-dK}` with `C_B(S,h) = 16ℓ_{S,h}^{-1}C_S + ℓ_{2S,h}^{-1}C_{2S}`.”
10. **Convention 5.1(b), p. 67**: “A member of the family is a pair `(N,ℓ)` with `N ≥ 1` and
    `ℓ = (ℓ_0,…,ℓ_3) ∈ (2M_Bℕ)^4`; thus every period is an admissible box side in the sense of
    Section 4 … the number `ℓ_μ/M_B` of cells of step N … is even.”
11. **Remark 4.45, p. 64**: “Reductions (ii) and (iii) are stated without proof, as forms that a bound on
    the seed may take; nothing in this paper depends on them. This paper proves none of the bounds named
    above.”

## Appendix B - Source-artifact notes

- Zenodo API record: title “Construction of four-dimensional quantum Yang-Mills theory, with a
  conditional mass gap, and a formal companion in Lean”; publication date 2026-11-09; one version;
  creator A. T. Smith (ORCID 0009-0001-2440-4398); CC-BY-4.0; files: paper PDF (2,891,006 bytes; MD5
  `ae65e8c2a4795dc584fd0441ed180663`), `paper_source.tar.gz` (623,348 bytes; MD5
  `b030a6a919e956a9fde498a9551c8040`), `lean_companion_sources.tar.gz` (4,391,623 bytes; MD5
  `bb1b305c642c1a28807d22a864e076f4`). All three MD5s match the downloads.
- Paper PDF: 344 pages, LaTeX/`xdvipdfmx`, creation 2026-11-10 04:00:31 IST; title page says 9 November
  2026. SHA-256 `101ddb5d3e473c08151d455e2d5637644342dbc8d266c6d96b2da42b38c21cc1`.
- Lean tarball top-level: `Existence/` (1077 `.lean` files), `outline/` (6 files: `BRIDGE_INPUTS.md`,
  `EXISTENCE_PATH.md`, `UNIFORM_DEPTH.md`, `build_outline.py`, `dag.json`, `dag.py`), `build.py`;
  no `UnitA/`, no `UnitB/`, no `tools/`. `build.py` uses `[local path]`, `[local path]`.
  `CDX_AxiomAudit.lean` imports `UnitA.Audit`, `UnitA.ExistingAudit`, `UnitB.Diagonal`, `UnitB.Moments`,
  `UnitB.SingleConverse`; `LatticeRP.lean` imports `UnitB.Thermal`; `Restriction.lean` imports
  `UnitB.Setting` - none present.
- `outline/EXISTENCE_PATH.md` header: “Items on the existence path: 153 (132 theorems, propositions,
  lemmas and corollaries; 21 definitions, conventions and remarks). Results by Lean status: built 80,
  bridge 44, partial 7, input 1. … Clauses used only for the mass gap are left out (the (E1)/cluster
  clauses of `s10:os-axioms`, (iv) of `thm:nontrivial`, (ii)-(iv) of `thm:euclidean`); with them removed
  `hyp:terminal` is not reached.”
- `outline/BRIDGE_INPUTS.md`: 45 bridge items including `thm:main`; counts by kind B 16, W 16, P 12,
  S 1; notes “The Lean files themselves were not re-read for this list”.
- I did not run Lean or any code from the paper; the only computation was exact rational arithmetic
  checking Lemma 10.75’s constants (described in §4.1), and text searches/parsing.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
