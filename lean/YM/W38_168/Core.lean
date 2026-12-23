import YM.W32D.SDPIGram

/-!
# YM.W38_168.Core - finite rational core of the product-Gaussian coherence theorem
(Campaign C10: `R_coh ≤ C n'^3`, sharp C = 1, seam Gram, common-mode counterexample)

Additions on top of the campaign's public rational baseline `YM.report.SDPIGram`
(`lean/YM/report/SDPIGram.lean`). Imports only Init transitively; no Mathlib,
no `sorry`, no `axiom`, no `native_decide`.

All statements are exact rational / finite algebra. Nothing here is a proof
about the actual 4D SU(2) Wilson measure; the measure-side inputs
(`N(A,σ) ≤ n'^3` for Wilson seam innovations, common-mode elimination,
all-order Wilson Gram) remain `OPEN`.
-/

namespace YM.W38_168

open YM.W32D

/-! ## Rational order helpers -/

theorem rat_div_lt_iff {a b c : Rat} (hb : 0 < b) : a / b < c ↔ a < c * b := by
  rw [Rat.div_def]
  constructor
  · intro h
    have h1 := Rat.mul_lt_mul_of_pos_right h hb
    have h2 : b⁻¹ * b = 1 := Rat.inv_mul_cancel b (Rat.ne_of_gt hb)
    grind
  · intro h
    have hinv : 0 < b⁻¹ := Rat.inv_pos.mpr hb
    have h1 := Rat.mul_lt_mul_of_pos_right h hinv
    have h2 : b⁻¹ * b = 1 := Rat.inv_mul_cancel b (Rat.ne_of_gt hb)
    grind

theorem rat_lt_div_iff {a b c : Rat} (hc : 0 < c) : a < b / c ↔ a * c < b := by
  rw [Rat.div_def]
  constructor
  · intro h
    have h1 := Rat.mul_lt_mul_of_pos_right h hc
    have h2 : c * c⁻¹ = 1 := Rat.mul_inv_cancel c (Rat.ne_of_gt hc)
    grind
  · intro h
    have hinv : 0 < c⁻¹ := Rat.inv_pos.mpr hc
    have h1 := Rat.mul_lt_mul_of_pos_right h hinv
    have h2 : c * c⁻¹ = 1 := Rat.mul_inv_cancel c (Rat.ne_of_gt hc)
    grind

/-! ## Finite sums and products over `0, …, K-1` -/

/-- `pow2 j = 2^j` as a rational. -/
def pow2 : Nat → Rat
  | 0 => 1
  | j + 1 => 2 * pow2 j

theorem pow2_pos (j : Nat) : 0 < pow2 j := by
  induction j with
  | zero => decide
  | succ j ih =>
      have h2 : (0 : Rat) < 2 := by decide
      exact Rat.mul_pos h2 ih

theorem pow2_ge_one (j : Nat) : (1 : Rat) ≤ pow2 j := by
  induction j with
  | zero => decide
  | succ j ih =>
      have hstep : 2 * 1 ≤ 2 * pow2 j :=
        Rat.mul_le_mul_of_nonneg_left ih (by decide : (0 : Rat) ≤ 2)
      have hp : pow2 (j + 1) = 2 * pow2 j := rfl
      rw [hp]
      grind

/-- `sum f K = ∑_{i=0}^{K-1} f i`. -/
def sum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | K + 1 => sum f K + f K

/-- `prod f K = ∏_{i=0}^{K-1} f i`. -/
def prod (f : Nat → Rat) : Nat → Rat
  | 0 => 1
  | K + 1 => prod f K * f K

theorem sum_congr_lt {f g : Nat → Rat} (h : ∀ i, i < K → f i = g i) :
    sum f K = sum g K := by
  induction K with
  | zero => rfl
  | succ K ih =>
      have h1 := ih (fun i hi => h i (by omega))
      have hK := h K (by omega)
      simp only [sum, h1, hK]

theorem sum_congr {f g : Nat → Rat} (h : ∀ i, f i = g i) (K : Nat) :
    sum f K = sum g K :=
  sum_congr_lt (fun i _ => h i)

theorem sum_nonneg {f : Nat → Rat} (hf : ∀ i, i < K → 0 ≤ f i) :
    0 ≤ sum f K := by
  induction K with
  | zero => simp [sum]
  | succ K ih =>
      simp only [sum]
      have h1 : 0 ≤ sum f K := ih (fun i hi => hf i (by omega))
      have h2 : 0 ≤ f K := hf K (by omega)
      grind

theorem sum_mono {f g : Nat → Rat} (h : ∀ i, i < K → f i ≤ g i) :
    sum f K ≤ sum g K := by
  induction K with
  | zero => simp [sum]
  | succ K ih =>
      have h1 := ih (fun i hi => h i (by omega))
      have h2 := h K (by omega)
      simp only [sum]
      grind

theorem sum_add (f g : Nat → Rat) (K : Nat) :
    sum (fun i => f i + g i) K = sum f K + sum g K := by
  induction K with
  | zero => simp [sum]; grind
  | succ K ih =>
      simp only [sum, ih]
      grind

theorem sum_mul_left (c : Rat) (f : Nat → Rat) (K : Nat) :
    sum (fun i => c * f i) K = c * sum f K := by
  induction K with
  | zero => simp [sum]
  | succ K ih =>
      simp only [sum, ih]
      grind

theorem sum_mul_right (f : Nat → Rat) (c : Rat) (K : Nat) :
    sum (fun i => f i * c) K = sum f K * c := by
  induction K with
  | zero => simp [sum]
  | succ K ih =>
      simp only [sum, ih]
      grind

/-- Sum-of-squares ≤ square-of-sum for nonnegative rationals. -/
theorem sum_sq_le_sq_sum {f : Nat → Rat} (hf : ∀ i, i < K → 0 ≤ f i) :
    sum (fun i => (f i) ^ 2) K ≤ (sum f K) ^ 2 := by
  induction K with
  | zero =>
      simp only [sum]
      have h0 : (0 : Rat) ^ 2 = 0 := by rw [rat_pow_two, Rat.mul_zero]
      rw [h0]
      exact Rat.le_refl
  | succ K ih =>
      have h1 : sum (fun i => (f i) ^ 2) K ≤ (sum f K) ^ 2 :=
        ih (fun i hi => hf i (by omega))
      have hS0 : 0 ≤ sum f K := sum_nonneg (fun i hi => hf i (by omega)) (K := K)
      have hf0 : 0 ≤ f K := hf K (by omega)
      have hSq : (sum f K + f K) ^ 2 =
          (sum f K) ^ 2 + 2 * sum f K * f K + (f K) ^ 2 := by
        simp only [rat_pow_two]
        grind
      have hcross : 0 ≤ 2 * sum f K * f K := by
        have h2 : (0 : Rat) ≤ 2 := by decide
        exact Rat.mul_nonneg (Rat.mul_nonneg h2 hS0) hf0
      simp only [sum]
      rw [hSq]
      grind

/-- `Σ f_i² ≤ M Σ f_i` for `0 ≤ f_i ≤ M`. -/
theorem sum_sq_le_M_mul_sum {f : Nat → Rat} {M : Rat}
    (hf0 : ∀ i, i < K → 0 ≤ f i) (hfM : ∀ i, i < K → f i ≤ M) :
    sum (fun i => (f i) ^ 2) K ≤ M * sum f K := by
  have hpoint : ∀ i, i < K → (f i) ^ 2 ≤ M * f i := by
    intro i hi
    have h := Rat.mul_le_mul_of_nonneg_right (hfM i hi) (hf0 i hi)
    have heq : f i * f i = (f i) ^ 2 := by rw [rat_pow_two]
    rw [← heq]
    exact h
  have hsum := sum_mono hpoint (K := K)
  have hright : sum (fun i => M * f i) K = M * sum f K := sum_mul_left M f K
  rwa [hright] at hsum

theorem sum_mul_sum (f g : Nat → Rat) (K : Nat) :
    sum (fun i => sum (fun j => f i * g j) K) K = sum f K * sum g K := by
  have hinner : ∀ i, sum (fun j => f i * g j) K = (f i) * sum g K := by
    intro i
    have h1 : sum (fun j => f i * g j) K = sum (fun j => g j * f i) K := by
      apply sum_congr_lt; intro j _; grind
    rw [h1, sum_mul_right]
    exact Rat.mul_comm (sum g K) (f i)
  rw [sum_congr_lt (fun i _ => hinner i), sum_mul_right]

/-- Sum of a single-point indicator sequence. -/
theorem sum_ite_eq_zero (c : Rat) (f : Nat → Rat) (i K : Nat) :
    sum (fun j => (if j = i then c else 0) * f j) K =
      if i < K then c * f i else 0 := by
  induction K with
  | zero =>
      have h0 : ¬ i < 0 := by omega
      simp [sum, h0]
  | succ K ih =>
      have hterm : (if K = i then c else 0) * f K =
          if K = i then c * f K else 0 := by
        by_cases h : K = i <;> simp [h]
      simp only [sum, ih, hterm]
      by_cases hlt : i < K
      · have hne : K ≠ i := by omega
        have hlt' : i < K + 1 := by omega
        simp [hlt, hlt', hne]
        grind
      · by_cases heq : i = K
        · subst heq
          have hnot : ¬ i < i := by omega
          simp [hnot]
          grind
        · have hne : K ≠ i := by omega
          have hnot : ¬ i < K + 1 := by omega
          simp [hlt, hnot, hne]
          grind

/-! ## Sign-Gram quadratic form and the finite bound -/

/-- Gram entry of the product-Gaussian sign Gram for a fixed seam set `A`:
diagonal `D_T − D_C`, off-diagonal `−D_C`. -/
def gramEntry (DT DC : Rat) (i j : Nat) : Rat :=
  if i = j then DT - DC else -DC

/-- Quadratic form `Σ_{i,j<K} n_i n_j G_{ij}`. -/
def gramQuad (DT DC : Rat) (n : Nat → Rat) (K : Nat) : Rat :=
  sum (fun i => sum (fun j => gramEntry DT DC i j * (n i * n j)) K) K

/-- Expanded sign-Gram numerator `(D_T − D_C) Σ n² − D_C ((Σ n)² − Σ n²)`. -/
def gramNum (DT DC : Rat) (n : Nat → Rat) (K : Nat) : Rat :=
  (DT - DC) * sum (fun i => (n i) ^ 2) K
    - DC * ((sum n K) ^ 2 - sum (fun i => (n i) ^ 2) K)

/-- Denominator `(D_T − D_C) Σ n` of `D_coh` for one seam block. -/
def gramDen (DT DC : Rat) (n : Nat → Rat) (K : Nat) : Rat :=
  (DT - DC) * sum n K

/-- The diagonal/off-diagonal Gram form expands to `gramNum`. -/
theorem gramQuad_eq (DT DC : Rat) (n : Nat → Rat) (K : Nat) :
    gramQuad DT DC n K = gramNum DT DC n K := by
  have hdec : ∀ i j, gramEntry DT DC i j * (n i * n j)
      = (-DC) * (n i * n j) + (if i = j then DT else 0) * (n j * n i) := by
    intro i j
    unfold gramEntry
    by_cases h : i = j
    · subst h; simp; grind
    · simp [h]; grind
  have hinner : ∀ i, sum (fun j => gramEntry DT DC i j * (n i * n j)) K
      = sum (fun j => (-DC) * (n i * n j)) K
        + sum (fun j => (if i = j then DT else 0) * (n j * n i)) K := by
    intro i
    rw [← sum_add]
    exact sum_congr_lt (fun j _ => hdec i j)
  have htot : gramQuad DT DC n K
      = sum (fun i => sum (fun j => (-DC) * (n i * n j)) K) K
        + sum (fun i => sum (fun j => (if i = j then DT else 0) * (n j * n i)) K) K := by
    unfold gramQuad
    rw [sum_congr_lt (fun i _ => hinner i), sum_add]
  have h2 : sum (fun i => sum (fun j => (-DC) * (n i * n j)) K) K
      = (-DC) * (sum n K * sum n K) := by
    have hrow : ∀ i, sum (fun j => (-DC) * (n i * n j)) K
        = ((-DC) * n i) * sum n K := by
      intro i
      have h' : sum (fun j => (-DC) * (n i * n j)) K
          = sum (fun j => ((-DC) * n i) * n j) K := by
        apply sum_congr_lt; intro j _; grind
      rw [h', sum_mul_left]
    rw [sum_congr_lt (fun i _ => hrow i)]
    have h' : sum (fun i => ((-DC) * n i) * sum n K) K
        = sum (fun i => n i * ((-DC) * sum n K)) K := by
      apply sum_congr_lt; intro i _; grind
    rw [h', sum_mul_right]
    grind
  have h3 : sum (fun i => sum (fun j => (if i = j then DT else 0) * (n j * n i)) K) K
      = DT * sum (fun i => (n i)^2) K := by
    have hrow : ∀ i, sum (fun j => (if i = j then DT else 0) * (n j * n i)) K
        = if i < K then (DT * n i) * n i else 0 := by
      intro i
      have h' : sum (fun j => (if i = j then DT else 0) * (n j * n i)) K
          = sum (fun j => (if j = i then DT * n i else 0) * n j) K := by
        apply sum_congr_lt; intro j _
        by_cases h : i = j
        · subst h; simp; grind
        · have hji : ¬ j = i := fun hji => h hji.symm
          simp [h, hji]
      rw [h', sum_ite_eq_zero]
    rw [sum_congr_lt (fun i _ => hrow i)]
    have h' : sum (fun i => if i < K then (DT * n i) * n i else 0) K
        = sum (fun i => (DT * n i) * n i) K := by
      apply sum_congr_lt; intro i hi; simp [hi]
    rw [h']
    have h'' : sum (fun i => (DT * n i) * n i) K
        = DT * sum (fun i => (n i)^2) K := by
      have h1 : sum (fun i => (DT * n i) * n i) K
          = sum (fun i => DT * (n i * n i)) K := by
        apply sum_congr_lt; intro i _; grind
      rw [h1, sum_mul_left]
      have hsq : sum (fun i => n i * n i) K = sum (fun i => (n i)^2) K := by
        apply sum_congr_lt; intro i _; rw [rat_pow_two]
      rw [hsq]
    rw [h'']
  rw [htot, h2, h3]
  unfold gramNum
  simp only [rat_pow_two]
  grind

/-- **Sign-Gram bound (single seam block)**: if `D_C ≥ 0`, `D_T − D_C ≥ 0`,
`0 ≤ M`, and sign counts satisfy `0 ≤ n_i ≤ M` for `i < K`, then
`Σ n_i n_j G_{ij} ≤ M · (D_T − D_C) · Σ n_i`. -/
theorem sign_gram_bound {DT DC M : Rat} {n : Nat → Rat} {K : Nat}
    (hDC : 0 ≤ DC) (hA : 0 ≤ DT - DC) (_hM : 0 ≤ M)
    (hn0 : ∀ i, i < K → 0 ≤ n i) (hnM : ∀ i, i < K → n i ≤ M) :
    gramNum DT DC n K ≤ M * gramDen DT DC n K := by
  have hS2 : sum (fun i => (n i) ^ 2) K ≤ (sum n K) ^ 2 :=
    sum_sq_le_sq_sum hn0 (K := K)
  have hNonneg : 0 ≤ (sum n K) ^ 2 - sum (fun i => (n i) ^ 2) K := by
    grind
  have hsub : 0 ≤ DC * ((sum n K) ^ 2 - sum (fun i => (n i) ^ 2) K) :=
    Rat.mul_nonneg hDC hNonneg
  have hMS : sum (fun i => (n i) ^ 2) K ≤ M * sum n K :=
    sum_sq_le_M_mul_sum hn0 hnM (K := K)
  have hAMS : (DT - DC) * sum (fun i => (n i) ^ 2) K ≤
      (DT - DC) * (M * sum n K) :=
    Rat.mul_le_mul_of_nonneg_left hMS hA
  have hEq : (DT - DC) * (M * sum n K) = M * gramDen DT DC n K := by
    unfold gramDen
    grind
  rw [hEq] at hAMS
  unfold gramNum
  have h1 : (DT - DC) * sum (fun i => (n i) ^ 2) K
      - DC * ((sum n K) ^ 2 - sum (fun i => (n i) ^ 2) K)
      ≤ (DT - DC) * sum (fun i => (n i) ^ 2) K := by grind
  exact Rat.le_trans h1 hAMS

/-- Sign-Gram bound over a finite family of orthogonal seam blocks. -/
theorem sign_gram_family_bound
    {NB : Nat} {DT DC : Nat → Rat} {n : Nat → Nat → Rat} {K : Nat → Nat} {M : Rat}
    (hDC : ∀ a, a < NB → 0 ≤ DC a)
    (hA : ∀ a, a < NB → 0 ≤ DT a - DC a)
    (hM : 0 ≤ M)
    (hn0 : ∀ a i, a < NB → i < K a → 0 ≤ n a i)
    (hnM : ∀ a i, a < NB → i < K a → n a i ≤ M) :
    sum (fun a => gramNum (DT a) (DC a) (n a) (K a)) NB
      ≤ M * sum (fun a => gramDen (DT a) (DC a) (n a) (K a)) NB := by
  have hstep : sum (fun a => gramNum (DT a) (DC a) (n a) (K a)) NB
      ≤ sum (fun a => M * gramDen (DT a) (DC a) (n a) (K a)) NB := by
    apply sum_mono
    intro a ha
    exact sign_gram_bound (hDC a ha) (hA a ha) hM (hn0 a · ha) (hnM a · ha)
  have hrhs : sum (fun a => M * gramDen (DT a) (DC a) (n a) (K a)) NB
      = M * sum (fun a => gramDen (DT a) (DC a) (n a) (K a)) NB :=
    sum_mul_left M _ NB
  rwa [hrhs] at hstep

/-- Ratio form: `Num ≤ M Den`, `0 < Den` gives `Num / Den ≤ M`. -/
theorem ratio_le_of_le_mul {Num Den M : Rat} (hDen : 0 < Den)
    (h : Num ≤ M * Den) : Num / Den ≤ M := by
  rw [rat_div_le_iff hDen]
  exact h

/-- Ratio corollary: with `Num = Σ_A gramNum_A`, `Den = Σ_A gramDen_A` and
`Den > 0`, the coherence ratio satisfies `Num/Den ≤ M` (`= n'^3`). -/
theorem sign_gram_coherence_ratio
    {NB : Nat} {DT DC : Nat → Rat} {n : Nat → Nat → Rat} {K : Nat → Nat} {M : Rat}
    (hDC : ∀ a, a < NB → 0 ≤ DC a)
    (hA : ∀ a, a < NB → 0 ≤ DT a - DC a)
    (hM : 0 ≤ M)
    (hn0 : ∀ a i, a < NB → i < K a → 0 ≤ n a i)
    (hnM : ∀ a i, a < NB → i < K a → n a i ≤ M)
    (hDen : 0 < sum (fun a => gramDen (DT a) (DC a) (n a) (K a)) NB) :
    sum (fun a => gramNum (DT a) (DC a) (n a) (K a)) NB
        / sum (fun a => gramDen (DT a) (DC a) (n a) (K a)) NB ≤ M :=
  ratio_le_of_le_mul hDen
    (sign_gram_family_bound hDC hA hM hn0 hnM)

/-! ## Sharpness arithmetic: single-edge Hermite ratio -/

/-- `(2^m − 2)/(2^m − 1)`, the single-edge `He_m(c_e)` coherence ratio divided
by `n'^3` in the product-Gaussian testbed. -/
def singleEdgeRatio (m : Nat) : Rat := (pow2 m - 2) / (pow2 m - 1)

theorem singleEdgeRatio_values :
    singleEdgeRatio 1 = 0 ∧ singleEdgeRatio 2 = 2 / 3 ∧
    singleEdgeRatio 3 = 6 / 7 ∧ singleEdgeRatio 4 = 14 / 15 ∧
    singleEdgeRatio 8 = 254 / 255 ∧ singleEdgeRatio 10 = 1022 / 1023 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (simp only [singleEdgeRatio, pow2, Rat.div_def]; grind)

theorem pow2_ge_two {m : Nat} (hm : 1 ≤ m) : 2 ≤ pow2 m := by
  cases m with
  | zero => omega
  | succ k =>
      have h1 : 1 ≤ pow2 k := pow2_ge_one k
      have h2 : 2 * 1 ≤ 2 * pow2 k :=
        Rat.mul_le_mul_of_nonneg_left h1 (by decide : (0 : Rat) ≤ 2)
      have hp : pow2 (k + 1) = 2 * pow2 k := rfl
      rw [hp]
      grind

theorem singleEdgeRatio_eq_sub {m : Nat} (hm : 1 ≤ m) :
    singleEdgeRatio m = 1 - 1 / (pow2 m - 1) := by
  have h : 2 ≤ pow2 m := pow2_ge_two hm
  have hden : pow2 m - 1 ≠ 0 := Rat.ne_of_gt (by grind : (0 : Rat) < pow2 m - 1)
  unfold singleEdgeRatio
  simp only [Rat.div_def]
  grind

theorem singleEdgeRatio_lt_one {m : Nat} (hm : 1 ≤ m) :
    singleEdgeRatio m < 1 := by
  rw [singleEdgeRatio_eq_sub hm]
  have h : 2 ≤ pow2 m := pow2_ge_two hm
  have hden : 0 < pow2 m - 1 := by grind
  have hpos : 0 < 1 / (pow2 m - 1) := rat_div_pos (by decide) hden
  grind

theorem singleEdgeRatio_lt_succ {m : Nat} (hm : 1 ≤ m) :
    singleEdgeRatio m < singleEdgeRatio (m + 1) := by
  rw [singleEdgeRatio_eq_sub hm, singleEdgeRatio_eq_sub (by omega : 1 ≤ m + 1)]
  have h : 2 ≤ pow2 m := pow2_ge_two hm
  have hp : pow2 (m + 1) = 2 * pow2 m := rfl
  have hd1 : 0 < pow2 m - 1 := by grind
  have hd2 : 0 < pow2 (m + 1) - 1 := by rw [hp]; grind
  have hlt : pow2 m - 1 < pow2 (m + 1) - 1 := by rw [hp]; grind
  have hdiff : 1 / (pow2 m - 1) - 1 / (pow2 (m + 1) - 1) > 0 := by
    have heq : 1 / (pow2 m - 1) - 1 / (pow2 (m + 1) - 1)
        = (pow2 (m + 1) - pow2 m) / ((pow2 m - 1) * (pow2 (m + 1) - 1)) := by
      simp only [Rat.div_def]; grind
    rw [heq]
    apply rat_div_pos
    · rw [hp]; have hp0 := pow2_pos m; grind
    · exact Rat.mul_pos hd1 hd2
  grind

theorem singleEdgeRatio_gap_le (k : Nat) :
    1 - singleEdgeRatio (k + 1) ≤ 1 / pow2 k := by
  have hm : 1 ≤ k + 1 := by omega
  rw [singleEdgeRatio_eq_sub hm]
  have hp := pow2_pos k
  have hp1 : pow2 (k + 1) = 2 * pow2 k := rfl
  have hge : pow2 k ≤ pow2 (k + 1) - 1 := by
    rw [hp1]; have := pow2_ge_one k; grind
  have hle : 1 / (pow2 (k + 1) - 1) ≤ 1 / pow2 k :=
    rat_div_le_div_left (by decide : (0 : Rat) ≤ 1) hp hge
  grind

/-! ## Sharpness arithmetic: transverse aligned pair and stale formula refutation -/

/-- Exact transverse aligned-pair ratio `R_coh/n'^3 = 2(1 − 2/n')²/(3 + 10/n')`
in simplified rational form. -/
def alignedPairOverN3 (p : Rat) : Rat :=
  2 * (p - 2) ^ 2 / (p * (3 * p + 10))

/-- Stale report-116 formula `2(1 − 2/n')²/(1 + 14/n')`. -/
def staleW116 (p : Rat) : Rat :=
  2 * (p - 2) ^ 2 / (p * (p + 14))

theorem alignedPair_eq_original (p : Rat) (hp : p ≠ 0) :
    alignedPairOverN3 p = 2 * (1 - 2 / p) ^ 2 / (3 + 10 / p) := by
  unfold alignedPairOverN3
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem staleW116_eq_original (p : Rat) (hp : p ≠ 0) :
    staleW116 p = 2 * (1 - 2 / p) ^ 2 / (1 + 14 / p) := by
  unfold staleW116
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem alignedPair_values :
    alignedPairOverN3 4 = 1 / 11 ∧ alignedPairOverN3 6 = 4 / 21 ∧
    alignedPairOverN3 8 = 9 / 34 := by
  refine ⟨?_, ?_, ?_⟩ <;>
    (unfold alignedPairOverN3; simp only [rat_pow_two, Rat.div_def]; grind)

theorem staleW116_values :
    staleW116 4 = 1 / 9 ∧ staleW116 6 = 4 / 15 ∧ staleW116 8 = 9 / 22 := by
  refine ⟨?_, ?_, ?_⟩ <;>
    (unfold staleW116; simp only [rat_pow_two, Rat.div_def]; grind)

theorem alignedPair_lt_two_thirds {p : Rat} (hp : 2 ≤ p) :
    alignedPairOverN3 p < 2 / 3 := by
  have hp0 : 0 < p := by grind
  have hd : 0 < p * (3 * p + 10) := Rat.mul_pos hp0 (by grind)
  have key : 2 * (p - 2) ^ 2 < (2 / 3) * (p * (3 * p + 10)) := by
    have hdiff : p * (3 * p + 10) - 3 * (p - 2) ^ 2 = 22 * p - 12 := by
      simp only [rat_pow_two]; grind
    have h1 : (22 : Rat) * 2 ≤ 22 * p :=
      Rat.mul_le_mul_of_nonneg_left hp (by decide : (0 : Rat) ≤ 22)
    have hpos : 0 < p * (3 * p + 10) - 3 * (p - 2) ^ 2 := by grind
    have h23 : (0 : Rat) < 2 / 3 := by
      simp only [Rat.div_def]
      exact Rat.mul_pos (by decide) (Rat.inv_pos.mpr (by decide))
    have hmul := Rat.mul_lt_mul_of_pos_left hpos h23
    grind
  unfold alignedPairOverN3
  rw [rat_div_lt_iff hd]
  exact key

theorem aligned_lt_stale {p : Rat} (hp : 2 < p) :
    alignedPairOverN3 p < staleW116 p := by
  have hp0 : 0 < p := by grind
  have hd1 : 0 < p * (3 * p + 10) := Rat.mul_pos hp0 (by grind)
  have hd2 : 0 < p * (p + 14) := Rat.mul_pos hp0 (by grind)
  have hnum : 0 < 2 * (p - 2) ^ 2 := by
    have hsq : 0 < (p - 2) ^ 2 := rat_sq_pos (by grind)
    exact Rat.mul_pos (by decide) hsq
  unfold alignedPairOverN3 staleW116
  rw [rat_div_lt_iff hd1]
  -- goal: 2*(p-2)^2 < [2*(p-2)^2/(p*(p+14))] * (p*(3p+10))
  have hmul : 0 < p * (p + 14) := hd2
  have hrewrite : (2 * (p - 2) ^ 2 / (p * (p + 14))) * (p * (3 * p + 10))
      = (2 * (p - 2) ^ 2) * (3 * p + 10) / (p + 14) := by
    simp only [Rat.div_def]; grind
  rw [hrewrite]
  have hp14 : 0 < p + 14 := by grind
  rw [rat_lt_div_iff hp14]
  have h1 : p + 14 < 3 * p + 10 := by grind
  have hmul2 := Rat.mul_lt_mul_of_pos_left h1 hnum
  exact hmul2

theorem staleW116_gt_one_at_64 :
    1 < staleW116 64 ∧ alignedPairOverN3 64 = 961 / 1616 ∧
      staleW116 64 = 961 / 624 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold staleW116
    simp only [rat_pow_two, Rat.div_def]
    grind
  · unfold alignedPairOverN3
    simp only [rat_pow_two, Rat.div_def]
    grind
  · unfold staleW116
    simp only [rat_pow_two, Rat.div_def]
    grind

/-- Exact collinear-pair saturation `R_coh = n'^3`: with `N=n'^6/2`,
`D=n'^3/2`, `N = D * n'^3`. -/
theorem collinear_exact (p : Rat) (hp : p ≠ 0) :
    (p ^ 3 / 2) * p ^ 3 = p ^ 6 / 2 := by
  have h6 : p ^ 6 = p ^ 3 * p ^ 3 := by
    simp only [Rat.pow_succ, rat_pow_two]
    grind
  rw [h6]
  simp only [Rat.div_def]
  grind

/-! ## Wilson `V_2` leading channel arithmetic -/

/-- `R_coh^{(2)} = n'^2 (2 n'^2 − 2 n' + 1)/(2 n' − 1)`. -/
def wilsonV2 (p : Rat) : Rat :=
  p ^ 2 * (2 * p ^ 2 - 2 * p + 1) / (2 * p - 1)

theorem wilsonV2_eq (p : Rat) (hp : 2 * p - 1 ≠ 0) :
    wilsonV2 p = p ^ 3 - p ^ 2 * (p - 1) / (2 * p - 1) := by
  unfold wilsonV2
  simp only [Rat.pow_succ, rat_pow_two, Rat.div_def]
  grind

theorem wilsonV2_lt_cube {p : Rat} (hp : 1 < p) : wilsonV2 p < p ^ 3 := by
  have hden : 0 < 2 * p - 1 := by grind
  rw [wilsonV2_eq p (Rat.ne_of_gt hden)]
  have hsq : 0 < p ^ 2 := rat_sq_pos (by grind)
  have hpos : 0 < p ^ 2 * (p - 1) / (2 * p - 1) := by
    apply rat_div_pos
    · exact Rat.mul_pos hsq (by grind)
    · exact hden
  grind

theorem wilsonV2_factor (p : Rat) (hp : p ≠ 0) (hden : 2 * p - 1 ≠ 0) :
    wilsonV2 p = p ^ 3 * (1 - (p - 1) / (p * (2 * p - 1))) := by
  unfold wilsonV2
  simp only [Rat.pow_succ, rat_pow_two, Rat.div_def]
  grind

theorem pow3_ne_zero {p : Rat} (hp : p ≠ 0) : p ^ 3 ≠ 0 := by
  have h : p ^ 3 = (p * p) * p := by
    rw [Rat.pow_succ, rat_pow_two]
  rw [h]
  intro h0
  rcases Rat.mul_eq_zero.mp h0 with h1 | h1
  · rcases Rat.mul_eq_zero.mp h1 with h2 | h2
    · exact hp h2
    · exact hp h2
  · exact hp h1

theorem wilsonV2_ratio {p : Rat} (hp : 1 < p) :
    wilsonV2 p / p ^ 3 = 1 - (p - 1) / (p * (2 * p - 1)) := by
  have hp0 : 0 < p := by grind
  have hpne : p ≠ 0 := Rat.ne_of_gt hp0
  have hp3 : p ^ 3 ≠ 0 := pow3_ne_zero hpne
  have hden : 2 * p - 1 ≠ 0 := by grind
  rw [wilsonV2_factor p hpne hden]
  have hinv : p ^ 3 * (p ^ 3)⁻¹ = 1 := Rat.mul_inv_cancel _ hp3
  simp only [Rat.div_def]
  grind

theorem wilsonV2_values :
    wilsonV2 4 = 400 / 7 ∧ wilsonV2 8 = 7232 / 15 ∧
    wilsonV2 16 = 123136 / 31 := by
  refine ⟨?_, ?_, ?_⟩ <;>
    (unfold wilsonV2; simp only [rat_pow_two, Rat.div_def]; grind)

theorem wilsonV2_ratio_values :
    wilsonV2 4 / 4 ^ 3 = 25 / 28 ∧ wilsonV2 8 / 8 ^ 3 = 113 / 120 ∧
    wilsonV2 16 / 16 ^ 3 = 481 / 496 := by
  refine ⟨?_, ?_, ?_⟩ <;>
    (simp only [wilsonV2, rat_pow_two, Rat.div_def]; grind)

/-- Weighted Wilson `V_2` quotient `q_2 = N_2/(n'^6 A_0)`. -/
def q2 (p : Rat) : Rat :=
  (2 * p ^ 2 - 2 * p + 1) / (128 * (p + 1) * (p + 3))

theorem q2_correction (p : Rat) (hp : 0 < p) :
    (1 : Rat) / 64 - q2 p = (10 * p + 5) / (128 * (p + 1) * (p + 3)) := by
  have hp1 : p + 1 ≠ 0 := by grind
  have hp3 : p + 3 ≠ 0 := by grind
  unfold q2
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem q2_lt_one_over_64 (p : Rat) (hp : 0 < p) : q2 p < 1 / 64 := by
  have hp1 : 0 < p + 1 := by grind
  have hp3 : 0 < p + 3 := by grind
  have hden : 0 < 128 * (p + 1) * (p + 3) := by
    apply Rat.mul_pos
    · apply Rat.mul_pos (by decide : (0 : Rat) < 128) hp1
    · exact hp3
  have hnum : 0 < 10 * p + 5 := by grind
  have hpos : 0 < (10 * p + 5) / (128 * (p + 1) * (p + 3)) :=
    rat_div_pos hnum hden
  have hid := q2_correction p hp
  grind

theorem q2_values :
    q2 4 = 5 / 896 ∧ q2 8 = 113 / 12672 ∧
      q2 4 < 1 / 64 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold q2; simp only [rat_pow_two, Rat.div_def]; grind
  · unfold q2; simp only [rat_pow_two, Rat.div_def]; grind
  · exact q2_lt_one_over_64 4 (by decide)

/-! ## Exact dense reflection-positive common-mode formula -/

/-- Conditional coefficient `a = V/(N + 2(N−V))` in the dense RP model. -/
def denseA (N V : Rat) : Rat := V / (N + 2 * (N - V))

/-- Exact single-cube norm `‖w_S‖_G² = a² O (2N+O)/(2N)`, `O = N−V`. -/
def denseNormW (N V : Rat) : Rat :=
  (denseA N V) ^ 2 * (N - V) * (2 * N + (N - V)) / (2 * N)

/-- Exact sum norm `‖Σ_S w_S‖_G² = M² · 3 a² O²/(2N)`. -/
def denseNormSum (N V M : Rat) : Rat :=
  M ^ 2 * (3 * (denseA N V) ^ 2 * (N - V) ^ 2 / (2 * N))

/-- `R_coh` of the dense RP common-mode model `3M(N−V)/(3N−V)`. -/
def denseRcoh (N V M : Rat) : Rat :=
  3 * M * (N - V) / (3 * N - V)

/-- Cross-multiplied exact derivation identity of the dense RP common-mode
model, useful to avoid nested division expansion in the kernel proof. -/
theorem denseAlgebraCross (a N V M : Rat) (h2N : 2 * N ≠ 0)
    (hD : 2 * N + (N - V) ≠ 0) (hM : M ≠ 0) :
    (M ^ 2 * (3 * a ^ 2 * (N - V) ^ 2 / (2 * N)))
      = (3 * M * (N - V) / (2 * N + (N - V))) *
        (M * (a ^ 2 * (N - V) * (2 * N + (N - V)) / (2 * N))) := by
  simp only [rat_pow_two, Rat.div_def]
  grind

/-- Exact derivation identity `‖Σ w‖²/(M ‖w‖²) = 3M(N−V)/(3N−V)` for
`0 < V < N`, `0 < M`. -/
theorem denseDerivation {N V M : Rat} (hV : 0 < V) (hVN : V < N)
    (hM : 0 < M) :
    denseNormSum N V M / (M * denseNormW N V) = denseRcoh N V M := by
  have hN : 0 < N := by grind
  have hO : 0 < N - V := by grind
  have hA : 0 < N + 2 * (N - V) := by grind
  have h2N : 0 < 2 * N := Rat.mul_pos (by decide : (0 : Rat) < 2) hN
  have hD : 0 < 2 * N + (N - V) := by grind
  have h2Nne : 2 * N ≠ 0 := Rat.ne_of_gt h2N
  have hDne : 2 * N + (N - V) ≠ 0 := Rat.ne_of_gt hD
  have hMne : M ≠ 0 := Rat.ne_of_gt hM
  have ha : 0 < denseA N V := rat_div_pos hV hA
  have hWnum : 0 < (denseA N V) ^ 2 * (N - V) * (2 * N + (N - V)) := by
    apply Rat.mul_pos
    · apply Rat.mul_pos
      · exact rat_sq_pos ha
      · exact hO
    · exact hD
  have hW : 0 < denseNormW N V := by
    unfold denseNormW
    exact rat_div_pos hWnum h2N
  have hYne : M * denseNormW N V ≠ 0 :=
    Rat.ne_of_gt (Rat.mul_pos hM hW)
  have hcross : denseNormSum N V M = denseRcoh N V M * (M * denseNormW N V) := by
    unfold denseNormSum denseNormW denseRcoh
    have heq : 3 * N - V = 2 * N + (N - V) := by grind
    rw [heq]
    exact denseAlgebraCross (denseA N V) N V M h2Nne hDne hMne
  rw [hcross]
  have hinv : (M * denseNormW N V) * (M * denseNormW N V)⁻¹ = 1 :=
    Rat.mul_inv_cancel _ hYne
  simp only [Rat.div_def]
  grind

theorem denseRcoh_16_1_16 : denseRcoh 16 1 16 = 720 / 47 := by
  unfold denseRcoh
  simp only [Rat.div_def]
  grind

/-- 4D minimal-torus (`L = n'+2`, `N = L^4`, `V = (n'/2)^4`) specialisation. -/
def denseTorusR (p : Rat) : Rat :=
  denseRcoh ((p + 2) ^ 4) ((p / 2) ^ 4) ((p + 2) ^ 4)

/-- At `n'=4`: `N = 6^4 = 1296`, `V = 2^4 = 16`; `R_coh/n'^3 = 2430/121 > 1`. -/
theorem denseTorusN4_growth :
    denseRcoh 1296 16 1296 = 155520 / 121 ∧
      denseRcoh 1296 16 1296 / 4 ^ 3 = 2430 / 121 ∧
      1 < denseRcoh 1296 16 1296 / 4 ^ 3 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold denseRcoh; simp only [Rat.div_def]; grind
  · unfold denseRcoh; simp only [rat_pow_two, Rat.div_def]; grind
  · unfold denseRcoh; simp only [rat_pow_two, Rat.div_def]; grind

/-! ## Seam row-sum arithmetic -/

/-- Per-offset cut-overlap count `(n'−1)^4 − (n'−2)^4`. -/
def Rw (p : Rat) : Rat := (p - 1) ^ 4 - (p - 2) ^ 4

/-- Correct polynomial expansion of `R_w`: `4n'^3 − 18n'^2 + 28n' − 15`. -/
def RwPoly (p : Rat) : Rat := 4 * p ^ 3 - 18 * p ^ 2 + 28 * p - 15

/-- Stale report-157 printed polynomial `4n'^3 − 6n'^2 + 4n' − 1`. -/
def RwStale (p : Rat) : Rat := 4 * p ^ 3 - 6 * p ^ 2 + 4 * p - 1

theorem Rw_eq_poly (p : Rat) : Rw p = RwPoly p := by
  unfold Rw RwPoly
  simp only [Rat.pow_succ, rat_pow_two]
  grind

theorem Rw_values :
    Rw 4 = 65 ∧ Rw 6 = 369 ∧ RwStale 4 = 175 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold Rw; simp only [Rat.pow_succ, rat_pow_two]; grind
  · unfold Rw; simp only [Rat.pow_succ, rat_pow_two]; grind
  · unfold RwStale; simp only [Rat.pow_succ]; grind

/-- Fixed-cube cut-overlap Schur row sum `W_actual(n')`. -/
def Wactual (p : Rat) : Rat := 64 * p ^ 3 - 216 * p ^ 2 + 248 * p - 97

/-- Shifted `s = n'−1` form `64s^3 − 24s^2 + 8s − 1`. -/
def WactualS (s : Rat) : Rat := 64 * s ^ 3 - 24 * s ^ 2 + 8 * s - 1

/-- Raw-union report-161 polynomial `96n'^3 − 360n'^2 + 504n' − 255`. -/
def Wunion (p : Rat) : Rat := 96 * p ^ 3 - 360 * p ^ 2 + 504 * p - 255

theorem Wactual_shift (p : Rat) : Wactual p = WactualS (p - 1) := by
  unfold Wactual WactualS
  simp only [Rat.pow_succ, rat_pow_two]
  grind

theorem Wactual_values :
    Wactual 2 = 47 ∧ Wactual 4 = 1535 ∧
    Wactual 6 = 7439 ∧ Wactual 8 = 20831 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    (unfold Wactual; simp only [Rat.pow_succ, rat_pow_two]; grind)

theorem seam_rowsum_refute :
    Wactual 4 = 1535 ∧ Wunion 4 = 2145 ∧ (1535 : Rat) ≠ 2145 ∧
      16 * Rw 4 = 1040 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold Wactual; simp only [Rat.pow_succ, rat_pow_two]; grind
  · unfold Wunion; simp only [Rat.pow_succ, rat_pow_two]; grind
  · decide
  · unfold Rw; simp only [Rat.pow_succ, rat_pow_two]; grind

theorem per_offset_le_Wactual {p : Rat} (hp : 2 ≤ p) :
    16 * Rw p ≤ Wactual p := by
  have hdiff : Wactual p - 16 * Rw p = 72 * p ^ 2 - 200 * p + 143 := by
    unfold Wactual Rw
    simp only [Rat.pow_succ, rat_pow_two]
    grind
  have hfact : 72 * p ^ 2 - 200 * p + 143 =
      31 + (p - 2) * (72 * p - 56) := by
    simp only [rat_pow_two]
    grind
  have hprod : 0 ≤ (p - 2) * (72 * p - 56) := by
    apply Rat.mul_nonneg
    · grind
    · grind
  have hnonneg : 0 ≤ Wactual p - 16 * Rw p := by
    rw [hdiff, hfact]
    grind
  grind

end YM.W38_168
