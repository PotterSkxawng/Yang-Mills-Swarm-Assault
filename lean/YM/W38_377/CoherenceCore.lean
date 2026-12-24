import Init

namespace YM.W38_377

/-! ## Finite sums over `{0, ..., k-1}` -/

def sumN (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | k + 1 => sumN f k + f k

def sumSq (f : Nat → Rat) (k : Nat) : Rat :=
  sumN (fun i => (f i) ^ 2) k

@[simp] theorem sumN_zero (f : Nat → Rat) : sumN f 0 = 0 := rfl

@[simp] theorem sumN_succ (f : Nat → Rat) (k : Nat) :
    sumN f (k + 1) = sumN f k + f k := rfl

theorem rat_pow_two (x : Rat) : x ^ 2 = x * x := by
  rw [Rat.pow_succ]
  simp

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem sumN_nonneg (f : Nat → Rat) (k : Nat) (hf : ∀ i, i < k → 0 ≤ f i) :
    0 ≤ sumN f k := by
  induction k with
  | zero => simp [sumN]
  | succ k ih =>
      rw [sumN_succ]
      have h1 : 0 ≤ sumN f k := ih (fun i hi => hf i (Nat.lt_succ_of_lt hi))
      have h2 : 0 ≤ f k := hf k (Nat.lt_succ_self k)
      grind

theorem sumN_le_sumN {f g : Nat → Rat} (k : Nat)
    (hfg : ∀ i, i < k → f i ≤ g i) : sumN f k ≤ sumN g k := by
  induction k with
  | zero => simp [sumN]
  | succ k ih =>
      rw [sumN_succ, sumN_succ]
      have h1 : sumN f k ≤ sumN g k :=
        ih (fun i hi => hfg i (Nat.lt_succ_of_lt hi))
      have h2 : f k ≤ g k := hfg k (Nat.lt_succ_self k)
      grind

theorem sq_le_mul_of_bounds {N M : Rat} (h0 : 0 ≤ N) (hNM : N ≤ M) :
    N ^ 2 ≤ M * N := by
  rw [rat_pow_two]
  have hMN : 0 ≤ M := Rat.le_trans h0 hNM
  have h := Rat.mul_le_mul_of_nonneg_left hNM h0
  -- h : N * N ≤ N * M ; commute RHS
  rw [Rat.mul_comm N M] at h
  exact h

theorem mul_sumN (M : Rat) (N : Nat → Rat) (k : Nat) :
    M * sumN N k = sumN (fun i => M * N i) k := by
  induction k with
  | zero => simp [sumN]
  | succ k ih =>
      rw [sumN_succ, Rat.mul_add]
      change M * sumN N k + M * N k = sumN (fun i => M * N i) k + M * N k
      rw [ih]

theorem sumSq_le_mul_sumN (N : Nat → Rat) (k : Nat) (M : Rat)
    (hN0 : ∀ i, i < k → 0 ≤ N i) (hNM : ∀ i, i < k → N i ≤ M) :
    sumSq N k ≤ M * sumN N k := by
  unfold sumSq
  rw [mul_sumN]
  exact sumN_le_sumN k (fun i hi => sq_le_mul_of_bounds (hN0 i hi) (hNM i hi))

/-! ## Sign-Gram coherence bound (product-Gaussian Opening 13 core) -/

/-- `(Σ_i N_i)^2 ≥ Σ_i N_i^2` for nonnegative rationals. -/
theorem sumSq_le_sq_sumN (N : Nat → Rat) (k : Nat)
    (hN0 : ∀ i, i < k → 0 ≤ N i) : sumSq N k ≤ (sumN N k) ^ 2 := by
  induction k with
  | zero => simp [sumSq, sumN, rat_pow_two]
  | succ k ih =>
      have hNk0 : 0 ≤ N k := hN0 k (Nat.lt_succ_self k)
      have hih : sumSq N k ≤ (sumN N k) ^ 2 :=
        ih (fun i hi => hN0 i (Nat.lt_succ_of_lt hi))
      have hS0 : 0 ≤ sumN N k :=
        sumN_nonneg N k (fun i hi => hN0 i (Nat.lt_succ_of_lt hi))
      rw [sumN_succ, sumSq, sumN_succ]
      simp only [sumSq] at hih
      rw [rat_pow_two, rat_pow_two]
      -- (S + Nk)^2 = S^2 + 2 S Nk + Nk^2 ≥ S^2 + Nk^2
      have hcross : 0 ≤ 2 * sumN N k * N k := by
        have h1 : 0 ≤ 2 * sumN N k := Rat.mul_nonneg (by decide) hS0
        exact Rat.mul_nonneg h1 hNk0
      grind

/-- **Abstract sign-Gram bound.**  In one sign block with diagonal norm
`D_T - D_C`, constant negative off-diagonal `-D_C`, multiplicities
`0 ≤ N_σ ≤ M`, and `0 ≤ D_C ≤ D_T`, the summed norm satisfies
`D_T Σ N_σ² - D_C (Σ N_σ)² ≤ M (D_T - D_C) Σ N_σ`. -/
theorem signGram_coherence_le (DT DC M : Rat) (N : Nat → Rat) (k : Nat)
    (hDC0 : 0 ≤ DC) (hDCDT : DC ≤ DT)
    (hN0 : ∀ i, i < k → 0 ≤ N i) (hNM : ∀ i, i < k → N i ≤ M) :
    DT * sumSq N k - DC * (sumN N k) ^ 2
      ≤ M * ((DT - DC) * sumN N k) := by
  have hQ : sumSq N k ≤ M * sumN N k := sumSq_le_mul_sumN N k M hN0 hNM
  have hS0 : 0 ≤ sumN N k := sumN_nonneg N k hN0
  have hS2 : sumSq N k ≤ (sumN N k) ^ 2 := sumSq_le_sq_sumN N k hN0
  have hMSQ : 0 ≤ M * sumN N k - sumSq N k := by grind
  have hS2Q : 0 ≤ (sumN N k) ^ 2 - sumSq N k := by grind
  have hDTDC : 0 ≤ DT - DC := by grind
  have h1 : 0 ≤ (DT - DC) * (M * sumN N k - sumSq N k) :=
    Rat.mul_nonneg hDTDC hMSQ
  have h2 : 0 ≤ DC * ((sumN N k) ^ 2 - sumSq N k) :=
    Rat.mul_nonneg hDC0 hS2Q
  have hsum : 0 ≤ (DT - DC) * (M * sumN N k - sumSq N k)
      + DC * ((sumN N k) ^ 2 - sumSq N k) := by grind
  have hid : M * ((DT - DC) * sumN N k)
      - (DT * sumSq N k - DC * (sumN N k) ^ 2)
      = (DT - DC) * (M * sumN N k - sumSq N k)
        + DC * ((sumN N k) ^ 2 - sumSq N k) := by grind
  grind

/-- Product-Gaussian specialization: `D_T = L·fac`, `D_C = L²·fac` with
`0 ≤ L ≤ 1` (the factor `L = ∏ 2^{-α_e}` is a product of inverse powers of two). -/
theorem signGram_block_bound (L fac M : Rat) (N : Nat → Rat) (k : Nat)
    (hL0 : 0 ≤ L) (hL1 : L ≤ 1) (hfac : 0 ≤ fac)
    (hN0 : ∀ i, i < k → 0 ≤ N i) (hNM : ∀ i, i < k → N i ≤ M) :
    (L * fac) * sumSq N k - (L ^ 2 * fac) * (sumN N k) ^ 2
      ≤ M * (((L * fac) - (L ^ 2 * fac)) * sumN N k) := by
  have hLsq0 : 0 ≤ L ^ 2 := by
    rw [rat_pow_two]; exact Rat.mul_nonneg hL0 hL0
  have hLsq_le : L ^ 2 ≤ L := by
    rw [rat_pow_two]
    have h := Rat.mul_le_mul_of_nonneg_left hL1 hL0
    have h1 : L * 1 = L := Rat.mul_one L
    grind
  have hDC0 : 0 ≤ L ^ 2 * fac := Rat.mul_nonneg hLsq0 hfac
  have hDCDT : L ^ 2 * fac ≤ L * fac := Rat.mul_le_mul_of_nonneg_right hLsq_le hfac
  exact signGram_coherence_le (L * fac) (L ^ 2 * fac) M N k hDC0 hDCDT hN0 hNM

/-! ## Single-path Hermite sharpness ratio `(2^m - 2)/(2^m - 1)` -/

/-- `pow2 m = 2^m` as a rational. -/
def pow2 : Nat → Rat
  | 0 => 1
  | m + 1 => 2 * pow2 m

theorem pow2_pos (m : Nat) : 0 < pow2 m := by
  induction m with
  | zero => decide
  | succ m ih =>
      have h2 : (0 : Rat) < 2 := by decide
      exact Rat.mul_pos h2 ih

theorem pow2_ge_one (m : Nat) : (1 : Rat) ≤ pow2 m := by
  induction m with
  | zero => decide
  | succ m ih =>
      have h := Rat.mul_le_mul_of_nonneg_left ih (by decide : (0 : Rat) ≤ 2)
      change (1 : Rat) ≤ 2 * pow2 m
      grind

theorem pow2_ge_two (m : Nat) (hm : 1 ≤ m) : (2 : Rat) ≤ pow2 m := by
  cases m with
  | zero => omega
  | succ m =>
      have h := pow2_ge_one m
      change (2 : Rat) ≤ 2 * pow2 m
      grind

/-- Single-path Hermite ratio `R_coh(He_m(c_e))/n'^3 = (2^m - 2)/(2^m - 1)`. -/
def hermRatio (m : Nat) : Rat := (pow2 m - 2) / (pow2 m - 1)

theorem hermRatio_two : hermRatio 2 = 2 / 3 := by
  unfold hermRatio
  simp only [pow2]
  grind

theorem hermRatio_eq (m : Nat) (hm : 1 ≤ m) :
    hermRatio m = 1 - 1 / (pow2 m - 1) := by
  unfold hermRatio
  have hp : (2 : Rat) ≤ pow2 m := pow2_ge_two m hm
  have hden : pow2 m - 1 ≠ 0 := by grind
  have hnum : pow2 m - 2 = (pow2 m - 1) - 1 := by grind
  rw [hnum]
  simp only [Rat.div_def]
  -- `(d-1) * d⁻¹ = 1 - d⁻¹`
  have hd := Rat.mul_inv_cancel (pow2 m - 1) hden
  grind

theorem hermRatio_lt_one (m : Nat) (hm : 1 ≤ m) : hermRatio m < 1 := by
  rw [hermRatio_eq m hm]
  have hp : (2 : Rat) ≤ pow2 m := pow2_ge_two m hm
  have hden : 0 < pow2 m - 1 := by grind
  have hpos : 0 < 1 / (pow2 m - 1) := rat_div_pos (by decide) hden
  grind

theorem hermRatio_lt_succ (m : Nat) (hm : 1 ≤ m) :
    hermRatio m < hermRatio (m + 1) := by
  rw [hermRatio_eq m hm, hermRatio_eq (m + 1) (by omega)]
  have hp : (2 : Rat) ≤ pow2 m := pow2_ge_two m hm
  have hp1 : 0 < pow2 m - 1 := by grind
  have hp2 : 0 < pow2 (m + 1) - 1 := by
    have : pow2 (m + 1) = 2 * pow2 m := rfl
    grind
  have hdiff : (1 / (pow2 m - 1)) - (1 / (pow2 (m + 1) - 1)) > 0 := by
    have hsucc : pow2 (m + 1) = 2 * pow2 m := rfl
    rw [hsucc]
    have hpos : 0 < pow2 m := pow2_pos m
    have hden : 0 < (pow2 m - 1) * (2 * pow2 m - 1) :=
      Rat.mul_pos hp1 (by grind)
    have hEq : 1 / (pow2 m - 1) - 1 / (2 * pow2 m - 1)
        = (pow2 m) / ((pow2 m - 1) * (2 * pow2 m - 1)) := by
      simp only [Rat.div_def]
      have h1 := Rat.mul_inv_cancel (pow2 m - 1) (Rat.ne_of_gt hp1)
      have h2 := Rat.mul_inv_cancel (2 * pow2 m - 1) (Rat.ne_of_gt (by grind : (0:Rat) < 2 * pow2 m - 1))
      grind
    rw [hEq]
    exact rat_div_pos hpos hden
  grind

/-! ## Wilson `V_2` leading flat-face channel -/

/-- `R_coh^(2)(n') = n'^2(2 n'^2 - 2 n' + 1)/(2 n' - 1)`. -/
def wilsonR2 (n : Rat) : Rat :=
  n ^ 2 * (2 * n ^ 2 - 2 * n + 1) / (2 * n - 1)

theorem rat_pow_three (x : Rat) : x ^ 3 = x * x * x := by
  rw [Rat.pow_succ, rat_pow_two]

theorem wilsonR2_deficit (n : Rat) (hn : 1 ≤ n) :
    n ^ 3 - wilsonR2 n = n ^ 2 * (n - 1) / (2 * n - 1) := by
  have hden : 2 * n - 1 ≠ 0 := by grind
  unfold wilsonR2
  rw [rat_pow_three, rat_pow_two]
  simp only [Rat.div_def]
  have hmul : (2 * n - 1) * (2 * n - 1)⁻¹ = 1 :=
    Rat.mul_inv_cancel (2 * n - 1) hden
  grind

theorem wilsonR2_lt_cube (n : Rat) (hn : 1 < n) :
    wilsonR2 n < n ^ 3 := by
  have hden : 0 < 2 * n - 1 := by grind
  have hnum : 0 < n ^ 2 * (n - 1) := by
    have hn0 : 0 < n := by grind
    exact Rat.mul_pos (by rw [rat_pow_two]; exact Rat.mul_pos hn0 hn0) (by grind)
  have hpos : 0 < n ^ 2 * (n - 1) / (2 * n - 1) := rat_div_pos hnum hden
  have h := wilsonR2_deficit n (by grind)
  grind

theorem wilsonR2_ratio (n : Rat) (hn : 1 ≤ n) :
    wilsonR2 n / n ^ 3 = 1 - (n - 1) / (n * (2 * n - 1)) := by
  have hn0 : n ≠ 0 := by grind
  have hden : 2 * n - 1 ≠ 0 := by grind
  have h := wilsonR2_deficit n hn
  have h3 : n ^ 3 ≠ 0 := by
    rw [rat_pow_three]; grind
  -- subtract identity from n^3
  have hEq : wilsonR2 n = n ^ 3 - n ^ 2 * (n - 1) / (2 * n - 1) := by grind
  rw [hEq]
  simp only [Rat.div_def]
  have h1 := Rat.mul_inv_cancel n hn0
  have h2 := Rat.mul_inv_cancel (2 * n - 1) hden
  have h3' := Rat.mul_inv_cancel (n ^ 3) h3
  grind

theorem wilsonR2_example_4 :
    wilsonR2 4 = 400 / 7 := by
  unfold wilsonR2
  rw [rat_pow_two]
  simp only [Rat.div_def]
  grind

theorem wilsonR2_ratio_example_4 :
    wilsonR2 4 / (4 : Rat) ^ 3 = 25 / 28 := by
  rw [wilsonR2_ratio 4 (by decide)]
  simp only [Rat.div_def]
  grind

/-! ## Reflection-positive all-to-all common-mode Gaussian -/

/-- Common denominator `(3N - 2V)^2 (2N)`. -/
def rpDen (N V : Rat) : Rat := (3 * N - 2 * V) ^ 2 * (2 * N)

/-- Cube leakage norm `‖w_S‖_G^2 = a^2 O(2N+O)/(2N)` in cleared form. -/
def rpNormW (N V : Rat) : Rat :=
  V ^ 2 * (N - V) * (3 * N - V) / rpDen N V

/-- Summed norm `‖Σ_S w_S‖_G^2` in cleared form (with `M` cubes). -/
def rpNormSum (N V M : Rat) : Rat :=
  M ^ 2 * 3 * V ^ 2 * (N - V) ^ 2 / rpDen N V

/-- `(a/D)/(b/D) = a/b` for `D ≠ 0`, `b ≠ 0`. -/
theorem rat_div_div_cancel (a b D : Rat) (hD : D ≠ 0) (hb : b ≠ 0) :
    (a / D) / (b / D) = a / b := by
  simp only [Rat.div_def]
  rw [Rat.inv_mul_rev b D⁻¹, Rat.inv_inv]
  have hD1 := Rat.mul_inv_cancel D hD
  have hb1 := Rat.mul_inv_cancel b hb
  grind

/-- `(K*C)/(K*E) = C/E` for `K ≠ 0`, `E ≠ 0`. -/
theorem rat_mul_div_mul_cancel (K C E : Rat) (hK : K ≠ 0) (hE : E ≠ 0) :
    (K * C) / (K * E) = C / E := by
  have hKE : K * E ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h1 | h2
    · exact hK h1
    · exact hE h2
  rw [← rat_div_div_cancel (K * C) (K * E) K hK hKE]
  rw [Rat.mul_comm K C, Rat.mul_comm K E, Rat.mul_div_cancel hK, Rat.mul_div_cancel hK]

/-- `M * (X / D) = (M * X) / D`. -/
theorem rat_mul_div (M X D : Rat) : M * (X / D) = (M * X) / D := by
  simp only [Rat.div_def]
  grind

/-- Exact common-mode coherence formula `R_coh = 3M(N-V)/(3N-V)`. -/
theorem rp_coherence_eq (N V M : Rat)
    (hN : 0 < N) (hV : 0 < V) (hVN : V < N) (hM : 0 < M) :
    rpNormSum N V M / (M * rpNormW N V) = 3 * M * (N - V) / (3 * N - V) := by
  have hO : 0 < N - V := by grind
  have h3N2V : 0 < 3 * N - 2 * V := by grind
  have h3NV : 0 < 3 * N - V := by grind
  have h3NVne : 3 * N - V ≠ 0 := Rat.ne_of_gt h3NV
  have hD : (3 * N - 2 * V) ^ 2 * (2 * N) ≠ 0 := by
    rw [rat_pow_two]
    have h2N : 0 < 2 * N := by grind
    exact Rat.ne_of_gt (Rat.mul_pos (Rat.mul_pos h3N2V h3N2V) h2N)
  have hK : M * V ^ 2 * (N - V) ≠ 0 := by
    apply Rat.ne_of_gt
    apply Rat.mul_pos
    · apply Rat.mul_pos
      · exact hM
      · exact Rat.pow_pos hV
    · exact hO
  have hMBne : M * (V ^ 2 * (N - V) * (3 * N - V)) ≠ 0 := by
    apply Rat.ne_of_gt
    apply Rat.mul_pos
    · exact hM
    · apply Rat.mul_pos
      · apply Rat.mul_pos
        · exact Rat.pow_pos hV
        · exact hO
      · exact h3NV
  have h1 : M * (V ^ 2 * (N - V) * (3 * N - V) / ((3 * N - 2 * V) ^ 2 * (2 * N)))
      = (M * (V ^ 2 * (N - V) * (3 * N - V))) / ((3 * N - 2 * V) ^ 2 * (2 * N)) :=
    rat_mul_div _ _ _
  unfold rpNormSum rpNormW rpDen
  rw [h1, rat_div_div_cancel _ _ ((3 * N - 2 * V) ^ 2 * (2 * N)) hD hMBne]
  have hnum : M ^ 2 * 3 * V ^ 2 * (N - V) ^ 2
      = (M * V ^ 2 * (N - V)) * (3 * M * (N - V)) := by
    rw [rat_pow_two, rat_pow_two]
    grind
  have hden : M * (V ^ 2 * (N - V) * (3 * N - V))
      = (M * V ^ 2 * (N - V)) * (3 * N - V) := by grind
  rw [hnum, hden]
  exact rat_mul_div_mul_cancel (M * V ^ 2 * (N - V)) (3 * M * (N - V)) (3 * N - V) hK h3NVne

theorem rp_example_720_47 :
    rpNormSum 16 1 16 / (16 * rpNormW 16 1) = 720 / 47 := by
  rw [rp_coherence_eq 16 1 16 (by decide) (by decide) (by decide) (by decide)]
  simp only [Rat.div_def]
  grind

theorem wilsonR2_example_16 :
    wilsonR2 16 = 123136 / 31 := by
  unfold wilsonR2
  rw [rat_pow_two]
  simp only [Rat.div_def]
  grind

theorem wilsonR2_ratio_example_16 :
    wilsonR2 16 / (16 : Rat) ^ 3 = 481 / 496 := by
  rw [wilsonR2_ratio 16 (by decide)]
  simp only [Rat.div_def]
  grind

/-- A concrete 4D block-cube instance of the all-to-all RP model (`N=6^4`,
`V=2^4`, `M=N`, `n'=4`): exact coherence ratio `2430/121 > 20`. -/
theorem rp_4d_n4_exact :
    ((3 : Rat) * 1296 * (1296 - 16) / (3 * 1296 - 16)) / 64 = 2430 / 121 := by
  simp only [Rat.div_def]
  grind

theorem rp_4d_n4_gt20 :
    ((3 : Rat) * 1296 * (1296 - 16) / (3 * 1296 - 16)) / 64 > 20 := by
  rw [rp_4d_n4_exact]
  have h : (20 : Rat) < 2430 / 121 := by
    rw [Rat.lt_div_iff (by decide : (0 : Rat) < 121)]
    grind
  exact h

theorem hermRatio_chain :
    hermRatio 2 < hermRatio 3 ∧ hermRatio 3 < hermRatio 4 ∧ hermRatio 4 < 1 := by
  constructor
  · exact hermRatio_lt_succ 2 (by decide)
  · constructor
    · exact hermRatio_lt_succ 3 (by decide)
    · exact hermRatio_lt_one 4 (by decide)

end YM.W38_377
