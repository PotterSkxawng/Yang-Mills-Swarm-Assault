import Mathlib
import YM.W2A.Constants

/-!
# report: Finite-lattice Riemann-sum cancellation (Theorem A, Step 2)

This file formalizes the concrete arithmetic and finite-sum estimates behind
Step 2 of Theorem A in `research/M3_PROBE.md`:

* `box4 N` is the lattice box `[-N, N]^4 ⊂ ℤ^4` (`|box4 N| = (2N+1)^4`).
* `lattice_support_card_le`: for lattice spacing `a ≤ 1`, a support contained in
  `box4 N` with `a N ≤ R` has `a^4 |S| ≤ (2R+1)^4`.
* `lattice_pair_cancellation`: for two such supports,
  `a^8 |S| |T| ≤ (2R+1)^8`, i.e. the Jacobian `a^8` cancels the `a^{-8}`
  growth of the number of lattice pairs (Theorem A, Remark 3.3).
* `weighted_double_sum_le`: a weighted double sum with weights `a^4 f(x)`,
  `a^4 g(y)` and a kernel bounded by `Kmax` is bounded by
  `Mf Mg Kmax * (a^8 |S| |T|)`.
* `poly_exp_kernel_bound`: the physical-space covariance kernel
  `(1+d) e^{-m d}` at time separation `τ` (with bounded support radius `R`)
  is bounded by a `(1+τ) e^{-m τ}` profile with explicit constant.
* `dyadic_volume_cancellation` / `dyadic_pair_cancellation`: exact diagonal
  identity `a_k^4 L_k^4 = (a0 L0)^4`, `a_k^8 (L_k^4)^2 = (a0 L0)^8` for
  `a_k = a0 / 2^k`, `L_k = 2^k L0`.

No `sorry`, no axioms.
-/

open scoped BigOperators

namespace YM.W12T

/-- Four-dimensional integer lattice sites. -/
abbrev Lattice4 := Fin 4 → ℤ

/-- The lattice box `[-N, N]^4`. -/
def box4 (N : ℕ) : Finset Lattice4 :=
  Fintype.piFinset (fun _ : Fin 4 => Finset.Icc (-(N : ℤ)) (N : ℤ))

/-- Physical coordinate of a lattice site at spacing `a`. -/
def phys (a : ℝ) (x : Lattice4) : Fin 4 → ℝ :=
  fun i => a * (x i : ℝ)

lemma card_box4 (N : ℕ) : (box4 N).card = (2 * N + 1) ^ 4 := by
  have hcard : (Finset.Icc (-(N : ℤ)) (N : ℤ)).card = 2 * N + 1 := by
    rw [Int.card_Icc]
    have hz : ((N : ℤ) + 1 - (-(N : ℤ))) = ((2 * N + 1 : ℕ) : ℤ) := by
      push_cast; ring
    rw [hz, Int.toNat_natCast]
  simp only [box4, Fintype.card_piFinset]
  rw [Finset.prod_const, hcard]
  simp

lemma card_le_of_subset_box4 {S : Finset Lattice4} {N : ℕ} (hS : S ⊆ box4 N) :
    S.card ≤ (2 * N + 1) ^ 4 := by
  calc S.card ≤ (box4 N).card := Finset.card_le_card hS
    _ = (2 * N + 1) ^ 4 := card_box4 N

/-- Single-support Jacobian bound: `a^4 |S| ≤ (2R+1)^4` when `S` lies in a
physical ball of radius `R` (and `a ≤ 1`). -/
theorem lattice_support_card_le {a R : ℝ} (ha : 0 < a) (ha1 : a ≤ 1)
    {N : ℕ} {S : Finset Lattice4} (hS : S ⊆ box4 N) (haN : a * (N : ℝ) ≤ R) :
    a ^ 4 * (S.card : ℝ) ≤ (2 * R + 1) ^ 4 := by
  have hcard : (S.card : ℝ) ≤ (((2 * N + 1) ^ 4 : ℕ) : ℝ) := by
    exact_mod_cast card_le_of_subset_box4 hS
  have hnonneg : 0 ≤ a ^ 4 := by positivity
  have h2N : a * ((2 * N + 1 : ℕ) : ℝ) ≤ 2 * R + 1 := by
    push_cast
    nlinarith
  have hbase_nonneg : 0 ≤ a * ((2 * N + 1 : ℕ) : ℝ) := by positivity
  calc a ^ 4 * (S.card : ℝ)
      ≤ a ^ 4 * (((2 * N + 1) ^ 4 : ℕ) : ℝ) := by
        exact mul_le_mul_of_nonneg_left hcard hnonneg
    _ = (a * ((2 * N + 1 : ℕ) : ℝ)) ^ 4 := by
        push_cast
        ring
    _ ≤ (2 * R + 1) ^ 4 := pow_le_pow_left₀ hbase_nonneg h2N 4

/-- **Riemann-sum Jacobian cancellation**: two supports of physical radius `R`
give `a^8 |S| |T| ≤ (2R+1)^8`, uniformly in the lattice spacing `a ≤ 1`. -/
theorem lattice_pair_cancellation {a R : ℝ} (ha : 0 < a) (ha1 : a ≤ 1)
    {N M : ℕ} {S T : Finset Lattice4}
    (hS : S ⊆ box4 N) (hT : T ⊆ box4 M)
    (haN : a * (N : ℝ) ≤ R) (haM : a * (M : ℝ) ≤ R) :
    a ^ 8 * (S.card : ℝ) * (T.card : ℝ) ≤ (2 * R + 1) ^ 8 := by
  have hS4 := lattice_support_card_le ha ha1 hS haN
  have hT4 := lattice_support_card_le ha ha1 hT haM
  have hnonneg1 : 0 ≤ a ^ 4 * (S.card : ℝ) := by positivity
  have hnonneg2 : 0 ≤ a ^ 4 * (T.card : ℝ) := by positivity
  calc a ^ 8 * (S.card : ℝ) * (T.card : ℝ)
      = (a ^ 4 * (S.card : ℝ)) * (a ^ 4 * (T.card : ℝ)) := by ring
    _ ≤ (2 * R + 1) ^ 4 * (2 * R + 1) ^ 4 :=
        mul_le_mul hS4 hT4 hnonneg2 (by positivity)
    _ = (2 * R + 1) ^ 8 := by ring

/-- A weighted double finite sum with weights `a^4 f(x)`, `a^4 g(y)` and a
uniformly bounded kernel is bounded by `Mf Mg Kmax * a^8 |S| |T|`. -/
theorem weighted_double_sum_le {S T : Finset Lattice4}
    (f g : Lattice4 → ℝ) (K : Lattice4 → Lattice4 → ℝ)
    {a Mf Mg Kmax : ℝ} (_ha : 0 ≤ a) (hMf : 0 ≤ Mf) (hMg : 0 ≤ Mg) (_hKmax : 0 ≤ Kmax)
    (hf : ∀ x ∈ S, |f x| ≤ Mf) (hg : ∀ y ∈ T, |g y| ≤ Mg)
    (hK : ∀ x ∈ S, ∀ y ∈ T, |K x y| ≤ Kmax) :
    |∑ x ∈ S, ∑ y ∈ T, (a ^ 4 * f x) * (a ^ 4 * g y) * K x y| ≤
      Mf * Mg * Kmax * (a ^ 8 * (S.card : ℝ) * (T.card : ℝ)) := by
  have ha4 : |a ^ 4| = a ^ 4 := abs_of_nonneg (by positivity)
  have hterm : ∀ x ∈ S, ∀ y ∈ T,
      |(a ^ 4 * f x) * (a ^ 4 * g y) * K x y| ≤ Mf * Mg * Kmax * a ^ 8 := by
    intro x hx y hy
    have h1 : |(a ^ 4 * f x) * (a ^ 4 * g y) * K x y| =
        (a ^ 4 * |f x|) * (a ^ 4 * |g y|) * |K x y| := by
      rw [abs_mul, abs_mul, abs_mul, abs_mul, ha4]
    have h2 : (a ^ 4 * |f x|) * (a ^ 4 * |g y|) * |K x y| ≤
        (a ^ 4 * Mf) * (a ^ 4 * Mg) * Kmax := by
      apply mul_le_mul
      · apply mul_le_mul
        · exact mul_le_mul_of_nonneg_left (hf x hx) (by positivity)
        · exact mul_le_mul_of_nonneg_left (hg y hy) (by positivity)
        · positivity
        · positivity
      · exact hK x hx y hy
      · positivity
      · positivity
    have h3 : (a ^ 4 * Mf) * (a ^ 4 * Mg) * Kmax = Mf * Mg * Kmax * a ^ 8 := by ring
    rw [h1]
    exact h2.trans_eq h3
  calc |∑ x ∈ S, ∑ y ∈ T, (a ^ 4 * f x) * (a ^ 4 * g y) * K x y|
      ≤ ∑ x ∈ S, |∑ y ∈ T, (a ^ 4 * f x) * (a ^ 4 * g y) * K x y| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ x ∈ S, ∑ y ∈ T, |(a ^ 4 * f x) * (a ^ 4 * g y) * K x y| := by
        apply Finset.sum_le_sum
        intro x hx
        exact Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ x ∈ S, ∑ y ∈ T, (Mf * Mg * Kmax * a ^ 8) := by
        apply Finset.sum_le_sum
        intro x hx
        apply Finset.sum_le_sum
        intro y hy
        exact hterm x hx y hy
    _ = Mf * Mg * Kmax * (a ^ 8 * (S.card : ℝ) * (T.card : ℝ)) := by
        simp [Finset.sum_const, nsmul_eq_mul]
        ring

/-- Physical-space covariance kernel bound: if two local observables are
supported within physical radius `R` and separated in time by `τ ≥ 2R`, then
the kernel `(1 + |Δ'|) e^{-m |Δ'|}` is bounded by an explicit constant times
`(1 + τ) e^{-m τ}`. -/
lemma poly_exp_kernel_bound {m R τ d : ℝ} (hm : 0 ≤ m) (hR : 0 ≤ R) (hτ : 2 * R ≤ τ)
    (hd_lo : τ - 2 * R ≤ d) (hd_hi : d ≤ τ + 2 * R) :
    (1 + d) * Real.exp (-m * d) ≤
      (1 + 2 * R) * Real.exp (2 * m * R) * ((1 + τ) * Real.exp (-m * τ)) := by
  have hτnonneg : 0 ≤ τ := by linarith
  have h1 : 1 + d ≤ (1 + 2 * R) * (1 + τ) := by
    have hprod : 0 ≤ 2 * R * τ := by positivity
    nlinarith
  have hd : d ≤ (τ + 2 * R) := hd_hi
  have h2 : Real.exp (-m * d) ≤ Real.exp (2 * m * R) * Real.exp (-m * τ) := by
    rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    have hmd : m * d ≥ m * (τ - 2 * R) := by
      exact mul_le_mul_of_nonneg_left hd_lo hm
    nlinarith
  calc (1 + d) * Real.exp (-m * d)
      ≤ ((1 + 2 * R) * (1 + τ)) * (Real.exp (2 * m * R) * Real.exp (-m * τ)) := by
        exact mul_le_mul h1 h2 (le_of_lt (Real.exp_pos _)) (by positivity)
    _ = (1 + 2 * R) * Real.exp (2 * m * R) * ((1 + τ) * Real.exp (-m * τ)) := by ring

/-- Diagonal torus/lattice-spacing identity: `a_k^4 L_k^4 = (a0 L0)^4` for
`a_k = a0 / 2^k`, `L_k = 2^k L0`. -/
lemma dyadic_volume_cancellation (a0 : ℝ) (L0 k : ℕ) :
    (a0 / (2 : ℝ) ^ k) ^ 4 * (((2 ^ k * L0 : ℕ) : ℝ) ^ 4) =
      (a0 * (L0 : ℝ)) ^ 4 := by
  have h2 : (2 : ℝ) ^ k ≠ 0 := by positivity
  have hcast : ((2 ^ k * L0 : ℕ) : ℝ) = (2 : ℝ) ^ k * (L0 : ℝ) := by
    push_cast
    ring
  rw [hcast]
  field_simp

/-- Pair version of the diagonal cancellation:
`a_k^8 (L_k^4)^2 = (a0 L0)^8`. -/
lemma dyadic_pair_cancellation (a0 : ℝ) (L0 k : ℕ) :
    (a0 / (2 : ℝ) ^ k) ^ 8 * ((((2 ^ k * L0 : ℕ) : ℝ) ^ 4) ^ 2) =
      (a0 * (L0 : ℝ)) ^ 8 := by
  have h2 : (2 : ℝ) ^ k ≠ 0 := by positivity
  have hcast : ((2 ^ k * L0 : ℕ) : ℝ) = (2 : ℝ) ^ k * (L0 : ℝ) := by
    push_cast
    ring
  rw [hcast]
  field_simp

/-- Combined end-to-end lattice-sum bound: on a support box of radius `R`, the
weighted double sum is bounded uniformly in `a ≤ 1` by
`Mf Mg Kmax * (2R+1)^8`. -/
theorem weighted_double_sum_uniform {S T : Finset Lattice4}
    (f g : Lattice4 → ℝ) (K : Lattice4 → Lattice4 → ℝ)
    {a R Mf Mg Kmax : ℝ} {N M : ℕ}
    (ha : 0 < a) (ha1 : a ≤ 1) (_hR : 0 ≤ R)
    (hS : S ⊆ box4 N) (hT : T ⊆ box4 M)
    (haN : a * (N : ℝ) ≤ R) (haM : a * (M : ℝ) ≤ R)
    (hMf : 0 ≤ Mf) (hMg : 0 ≤ Mg) (hKmax : 0 ≤ Kmax)
    (hf : ∀ x ∈ S, |f x| ≤ Mf) (hg : ∀ y ∈ T, |g y| ≤ Mg)
    (hK : ∀ x ∈ S, ∀ y ∈ T, |K x y| ≤ Kmax) :
    |∑ x ∈ S, ∑ y ∈ T, (a ^ 4 * f x) * (a ^ 4 * g y) * K x y| ≤
      Mf * Mg * Kmax * (2 * R + 1) ^ 8 := by
  have hsum := weighted_double_sum_le f g K (le_of_lt ha) hMf hMg hKmax hf hg hK
  have hcancel := lattice_pair_cancellation ha ha1 hS hT haN haM
  have hcoef : 0 ≤ Mf * Mg * Kmax := by positivity
  calc |∑ x ∈ S, ∑ y ∈ T, (a ^ 4 * f x) * (a ^ 4 * g y) * K x y|
      ≤ Mf * Mg * Kmax * (a ^ 8 * (S.card : ℝ) * (T.card : ℝ)) := hsum
    _ ≤ Mf * Mg * Kmax * (2 * R + 1) ^ 8 :=
        mul_le_mul_of_nonneg_left hcancel hcoef

/-- **Canonical smeared covariance bound** (Theorem A Step 2): the weighted
double sum arising from `O_k(f) = Z_k ∑_x a_k^4 f(a_k x) Φ_x` is bounded
uniformly in the lattice spacing `a ≤ 1` by
`Zf Zg Mf Mg Kmax (2R+1)^8`. -/
theorem smeared_covariance_uniform {S T : Finset Lattice4}
    (f g : Lattice4 → ℝ) (cov : Lattice4 → Lattice4 → ℝ)
    {a R Mf Mg Kmax Zf Zg : ℝ} {N M : ℕ}
    (ha : 0 < a) (ha1 : a ≤ 1)
    (hS : S ⊆ box4 N) (hT : T ⊆ box4 M)
    (haN : a * (N : ℝ) ≤ R) (haM : a * (M : ℝ) ≤ R)
    (hMf : 0 ≤ Mf) (hMg : 0 ≤ Mg) (hKmax : 0 ≤ Kmax)
    (hZf : 0 ≤ Zf) (hZg : 0 ≤ Zg)
    (hf : ∀ x ∈ S, |f x| ≤ Mf) (hg : ∀ y ∈ T, |g y| ≤ Mg)
    (hcov : ∀ x ∈ S, ∀ y ∈ T, |cov x y| ≤ Kmax) :
    |Zf * Zg * (a ^ 8 * ∑ x ∈ S, ∑ y ∈ T, f x * g y * cov x y)| ≤
      Zf * Zg * (Mf * Mg * Kmax * (2 * R + 1) ^ 8) := by
  have hR : 0 ≤ R := le_trans (by positivity) haN
  have hweighted := weighted_double_sum_uniform (f := f) (g := g) (K := cov)
    ha ha1 hR hS hT haN haM hMf hMg hKmax hf hg hcov
  have hmul : a ^ 8 * ∑ x ∈ S, ∑ y ∈ T, f x * g y * cov x y =
      ∑ x ∈ S, ∑ y ∈ T, (a ^ 4 * f x) * (a ^ 4 * g y) * cov x y := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro x hx
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro y hy
    ring
  have hZ : 0 ≤ Zf * Zg := mul_nonneg hZf hZg
  calc |Zf * Zg * (a ^ 8 * ∑ x ∈ S, ∑ y ∈ T, f x * g y * cov x y)|
      = |Zf * Zg * ∑ x ∈ S, ∑ y ∈ T, (a ^ 4 * f x) * (a ^ 4 * g y) * cov x y| := by
        rw [hmul]
    _ = Zf * Zg * |∑ x ∈ S, ∑ y ∈ T, (a ^ 4 * f x) * (a ^ 4 * g y) * cov x y| := by
        rw [abs_mul, abs_of_nonneg hZ]
    _ ≤ Zf * Zg * (Mf * Mg * Kmax * (2 * R + 1) ^ 8) :=
        mul_le_mul_of_nonneg_left hweighted hZ

/-- Time-decaying form of `smeared_covariance_uniform`: if the local-field
covariance kernel is bounded by `C (1+τ) e^{-mτ}`, the smeared covariance is
bounded by `Zf Zg Mf Mg C (2R+1)^8 · (1+τ) e^{-mτ}`. -/
theorem smeared_covariance_time_bound {S T : Finset Lattice4}
    (f g : Lattice4 → ℝ) (cov : Lattice4 → Lattice4 → ℝ)
    {a R Mf Mg C m τ Zf Zg : ℝ} {N M : ℕ}
    (ha : 0 < a) (ha1 : a ≤ 1)
    (hS : S ⊆ box4 N) (hT : T ⊆ box4 M)
    (haN : a * (N : ℝ) ≤ R) (haM : a * (M : ℝ) ≤ R)
    (hMf : 0 ≤ Mf) (hMg : 0 ≤ Mg) (hC : 0 ≤ C) (_hm : 0 ≤ m) (hτ : 0 ≤ τ)
    (hZf : 0 ≤ Zf) (hZg : 0 ≤ Zg)
    (hf : ∀ x ∈ S, |f x| ≤ Mf) (hg : ∀ y ∈ T, |g y| ≤ Mg)
    (hcov : ∀ x ∈ S, ∀ y ∈ T, |cov x y| ≤ C * (1 + τ) * Real.exp (-m * τ)) :
    |Zf * Zg * (a ^ 8 * ∑ x ∈ S, ∑ y ∈ T, f x * g y * cov x y)| ≤
      Zf * Zg * (Mf * Mg * (C * (1 + τ) * Real.exp (-m * τ)) * (2 * R + 1) ^ 8) := by
  have hKmax : 0 ≤ C * (1 + τ) * Real.exp (-m * τ) := by positivity
  exact smeared_covariance_uniform f g cov ha ha1 hS hT haN haM hMf hMg hKmax hZf hZg
    hf hg hcov

end YM.W12T
