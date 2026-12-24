import YM.W37_377.Core

/-!
# YM.SDPI137.SDPIFinite

Kernel-checked finite-rational core for the exact-product SDPI Gram threshold
brackets and Cor. 102 propagation constants.

Contents:
* finite-sum split/monotonicity lemmas and explicit geometric tail bounds for
  the exact-product boundary criterion sum_{k>=0} K/(2^{k+1}+K) = 1/2 (p=1)
  and its n^{-2} analogue sum_{l>=0} K/(4^{l+1}+K) = 1/2;
* certified rational brackets for the exact-product boundary thresholds via
  rounded finite partial sums plus proven tails: K1** in (5941/10000,5942/10000)
  and K1**_{n^-2} in (20834/10000,20835/10000);
* rational Cor. 102 propagation arithmetic: ratio 625/256, benchmark gap lower
  bounds m_*^{imp} > 267/1000000 and m_* > 109/100000 from Phi >= 0.06324 and
  e^2 < 739/100, literal Cor. 102 ceiling below 61407/23338112, repaired
  constant above it, and Smith-matching requiring Phi > 311/1000;
* explicit 2x2 diagonal rational counterexamples to beta = beta0/(1-kappa)
  (strict 2 < 8/3) and the strict Schur gap 6/245, plus the calibration block
  frontier 77/60.

Imports only YM.W37_377.Core (transitively Init); no Mathlib.
Every statement is exact rational algebra/finite partial-sum certificate under
displayed hypotheses.  No actual 4D SU(2) Wilson estimate, mass gap, or
continuum existence statement is proved here; those inputs remain open.
-/

namespace YM.SDPI137

open YM.W32D
open YM.W32D.Block2
open YM.W37_377

/-! ## Finite sum splitting, monotonicity, and tail bounds -/

/-- Transitivity `a < b ≤ c -> a < c` for `Rat`. -/
theorem rat_lt_of_lt_of_le {a b c : Rat} (h : a < b) (hbc : b ≤ c) : a < c := by
  refine Rat.lt_iff_le_and_not_ge.mpr ⟨Rat.le_trans (Rat.le_of_lt h) hbc, ?_⟩
  intro hca
  exact (Rat.not_le.mpr h) (Rat.le_trans hbc hca)

/-- Transitivity `a ≤ b < c -> a < c` for `Rat`. -/
theorem rat_lt_of_le_of_lt {a b c : Rat} (hab : a ≤ b) (h : b < c) : a < c := by
  refine Rat.lt_iff_le_and_not_ge.mpr ⟨Rat.le_trans hab (Rat.le_of_lt h), ?_⟩
  intro hca
  exact (Rat.not_le.mpr h) (Rat.le_trans hca hab)

theorem sum_le_sum {f g : Nat → Rat} (h : ∀ j, f j ≤ g j) (N : Nat) :
    sum f N ≤ sum g N := by
  induction N with
  | zero => simp [sum]
  | succ N ih =>
      simp only [sum]
      grind

theorem sum_add_split (f : Nat → Rat) (A B : Nat) :
    sum f (A + B) = sum f A + sum (fun i => f (A + i)) B := by
  induction B with
  | zero =>
      rw [Nat.add_zero]
      simp only [sum]
      rw [Rat.add_zero]
  | succ B ih =>
      have h : A + (B + 1) = A + B + 1 := by omega
      rw [h]
      simp only [sum, ih]
      grind

theorem sum_mul_left (c : Rat) (g : Nat → Rat) (M : Nat) :
    sum (fun i => c * g i) M = c * sum g M := by
  induction M with
  | zero => simp [sum]
  | succ M ih =>
      simp only [sum, ih]
      grind

theorem one_div_pow2_succ (k : Nat) :
    (1 : Rat) / pow2 (k + 1) = (1 / 2) / pow2 k := by
  have hp : pow2 (k + 1) = 2 * pow2 k := rfl
  rw [hp]
  simp only [Rat.div_def]
  grind

theorem sum_half_eq (N : Nat) :
    sum (fun k : Nat => (1 : Rat) / pow2 (k + 1)) N = 1 - 1 / pow2 N := by
  have h := sum_geom_eq (1 / 2) N
  have hf : (fun k : Nat => (1 : Rat) / pow2 (k + 1)) =
      (fun j : Nat => (1 / 2) / pow2 j) := by
    funext k
    exact one_div_pow2_succ k
  rw [hf, h]
  simp only [Rat.div_def]
  grind

theorem tail_half_sum_le (N M : Nat) :
    sum (fun i : Nat => (1 : Rat) / pow2 (N + i + 1)) M ≤ 1 / pow2 N := by
  have hsplit := sum_add_split (fun k : Nat => (1 : Rat) / pow2 (k + 1)) N M
  have hN := sum_half_eq N
  have hNM := sum_half_eq (N + M)
  have htail : sum (fun i : Nat => (1 : Rat) / pow2 (N + i + 1)) M =
      sum (fun k : Nat => (1 : Rat) / pow2 (k + 1)) (N + M) -
        sum (fun k : Nat => (1 : Rat) / pow2 (k + 1)) N := by
    rw [hsplit]
    grind
  rw [htail, hN, hNM]
  have hpos : 0 < pow2 (N + M) := pow2_pos (N + M)
  have hnon : 0 ≤ 1 / pow2 (N + M) := rat_div_nonneg (by decide) hpos
  grind

/-! ## The p=1 boundary series and its prefix tail bound -/

def f1 (K : Rat) (k : Nat) : Rat := 1 / (pow2 (k + 1) + K)

theorem f1_nonneg {K : Rat} (hK : 0 ≤ K) (k : Nat) : 0 ≤ f1 K k := by
  unfold f1
  apply rat_div_nonneg (by decide)
  have hp : 0 < pow2 (k + 1) := pow2_pos (k + 1)
  grind

theorem f1_le_half {K : Rat} (hK : 0 ≤ K) (k : Nat) :
    f1 K k ≤ (1 : Rat) / pow2 (k + 1) := by
  unfold f1
  have hp : 0 < pow2 (k + 1) := pow2_pos (k + 1)
  have hle : pow2 (k + 1) ≤ pow2 (k + 1) + K := by grind
  exact rat_div_le_div_left (by decide : (0 : Rat) ≤ 1) hp hle

theorem f1_prefix_tail {K : Rat} (hK : 0 ≤ K) (N M : Nat) :
    sum (fun k => f1 K k) (N + M) ≤ sum (fun k => f1 K k) N + 1 / pow2 N := by
  rw [sum_add_split]
  have htail : sum (fun i => f1 K (N + i)) M ≤
      sum (fun i : Nat => (1 : Rat) / pow2 (N + i + 1)) M :=
    sum_le_sum (fun i => f1_le_half hK (N + i)) M
  have hb := tail_half_sum_le N M
  have h1 : sum (fun i => f1 K (N + i)) M ≤ 1 / pow2 N := Rat.le_trans htail hb
  grind

/-! ## The n^{-2} boundary series and its prefix tail bound -/

def f2 (K : Rat) (k : Nat) : Rat := 1 / (pow2 (2 * (k + 1)) + K)

theorem f2_nonneg {K : Rat} (hK : 0 ≤ K) (k : Nat) : 0 ≤ f2 K k := by
  unfold f2
  apply rat_div_nonneg (by decide)
  have hp : 0 < pow2 (2 * (k + 1)) := pow2_pos _
  grind

theorem f2_le_quarter {K : Rat} (hK : 0 ≤ K) (k : Nat) :
    f2 K k ≤ (1 : Rat) / pow2 (2 * (k + 1)) := by
  unfold f2
  have hp : 0 < pow2 (2 * (k + 1)) := pow2_pos _
  have hle : pow2 (2 * (k + 1)) ≤ pow2 (2 * (k + 1)) + K := by grind
  exact rat_div_le_div_left (by decide : (0 : Rat) ≤ 1) hp hle

theorem pow2_two_mul (n : Nat) : pow2 (2 * n) = pow2 n * pow2 n := by
  have h := pow2_add n n
  have hn : n + n = 2 * n := by omega
  rw [hn] at h
  exact h

theorem pow2_mono {a b : Nat} (h : a ≤ b) : pow2 a ≤ pow2 b := by
  have hb : a + (b - a) = b := by omega
  rw [← hb, pow2_add]
  have hge : (1 : Rat) ≤ pow2 (b - a) := pow2_ge_one (b - a)
  have hpos : 0 ≤ pow2 a := Rat.le_of_lt (pow2_pos a)
  have hm := Rat.mul_le_mul_of_nonneg_left hge hpos
  rw [Rat.mul_one] at hm
  exact hm

theorem quarter_shift_le (N i : Nat) :
    (1 : Rat) / pow2 (2 * (N + i + 1)) ≤
      (1 / pow2 (2 * N)) * (1 / pow2 (i + 1)) := by
  have he : 2 * (N + i + 1) = 2 * N + 2 * (i + 1) := by omega
  rw [he, pow2_add, pow2_two_mul (i + 1)]
  have hA : 0 < pow2 (2 * N) := pow2_pos _
  have hB : 0 < pow2 (i + 1) := pow2_pos _
  have hBge : (1 : Rat) ≤ pow2 (i + 1) := pow2_ge_one _
  have hBB : pow2 (i + 1) ≤ pow2 (i + 1) * pow2 (i + 1) := by
    have hm := Rat.mul_le_mul_of_nonneg_left hBge (Rat.le_of_lt hB)
    rwa [Rat.mul_one] at hm
  have hprodle : pow2 (2 * N) * pow2 (i + 1) ≤
      pow2 (2 * N) * (pow2 (i + 1) * pow2 (i + 1)) :=
    Rat.mul_le_mul_of_nonneg_left hBB (Rat.le_of_lt hA)
  have hmul : (1 / pow2 (2 * N)) * (1 / pow2 (i + 1)) =
      1 / (pow2 (2 * N) * pow2 (i + 1)) := by
    simp only [Rat.div_def]
    grind
  rw [hmul]
  exact rat_div_le_div_left (by decide : (0 : Rat) ≤ 1)
    (Rat.mul_pos hA hB) hprodle

theorem f2_prefix_tail {K : Rat} (hK : 0 ≤ K) (N M : Nat) :
    sum (fun k => f2 K k) (N + M) ≤ sum (fun k => f2 K k) N + 1 / pow2 (2 * N) := by
  rw [sum_add_split]
  have hterm : ∀ i, f2 K (N + i) ≤
      (1 / pow2 (2 * N)) * ((1 : Rat) / pow2 (i + 1)) := by
    intro i
    have h1 : f2 K (N + i) ≤ (1 : Rat) / pow2 (2 * ((N + i) + 1)) :=
      f2_le_quarter hK (N + i)
    exact Rat.le_trans h1 (quarter_shift_le N i)
  have hsum := sum_le_sum hterm M
  have hhalf : sum (fun i : Nat => (1 : Rat) / pow2 (i + 1)) M ≤ 1 := by
    have h := sum_half_eq M
    have hpos : 0 < pow2 M := pow2_pos M
    have hnon : 0 ≤ 1 / pow2 M := rat_div_nonneg (by decide) hpos
    grind
  have hprodEq : sum (fun i => (1 / pow2 (2 * N)) * ((1 : Rat) / pow2 (i + 1))) M =
      (1 / pow2 (2 * N)) * sum (fun i : Nat => (1 : Rat) / pow2 (i + 1)) M :=
    sum_mul_left (1 / pow2 (2 * N)) (fun i : Nat => (1 : Rat) / pow2 (i + 1)) M
  have htail : sum (fun i => (1 / pow2 (2 * N)) * ((1 : Rat) / pow2 (i + 1))) M ≤
      1 / pow2 (2 * N) := by
    rw [hprodEq]
    have hc : 0 ≤ 1 / pow2 (2 * N) :=
      rat_div_nonneg (by decide) (pow2_pos (2 * N))
    have hm := Rat.mul_le_mul_of_nonneg_left hhalf hc
    rwa [Rat.mul_one] at hm
  have h2 : sum (fun i => f2 K (N + i)) M ≤ 1 / pow2 (2 * N) :=
    Rat.le_trans hsum htail
  grind

/-! ## Certified rounded partial sums and threshold brackets -/

theorem exact_threshold_p1_upper_prefix :
    2 * (5941 / 10000 : Rat) *
      (sum (fun k => f1 (5941 / 10000) k) 16 + 1 / pow2 16) < 1 := by
  have h0 : f1 (5941 / 10000) 0 ≤ (38549016 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h1 : f1 (5941 / 10000) 1 ≤ (21767050 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h2 : f1 (5941 / 10000) 2 ≤ (11635890 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h3 : f1 (5941 / 10000) 3 ≤ (6026239 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h4 : f1 (5941 / 10000) 4 ≤ (3068040 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h5 : f1 (5941 / 10000) 5 ≤ (1548130 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h6 : f1 (5941 / 10000) 6 ≤ (777641 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h7 : f1 (5941 / 10000) 7 ≤ (389721 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h8 : f1 (5941 / 10000) 8 ≤ (195087 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h9 : f1 (5941 / 10000) 9 ≤ (97600 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h10 : f1 (5941 / 10000) 10 ≤ (48814 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h11 : f1 (5941 / 10000) 11 ≤ (24411 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h12 : f1 (5941 / 10000) 12 ≤ (12207 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h13 : f1 (5941 / 10000) 13 ≤ (6104 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h14 : f1 (5941 / 10000) 14 ≤ (3052 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h15 : f1 (5941 / 10000) 15 ≤ (1526 : Rat) / 100000000 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have hsum : sum (fun k => f1 (5941 / 10000) k) 16 ≤ (84150528 : Rat) / 100000000 := by
    simp only [sum]
    simp only [Rat.div_def] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15 ⊢
    grind
  have hK : 0 ≤ 2 * (5941 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hstep : sum (fun k => f1 (5941 / 10000) k) 16 + 1 / pow2 16 ≤
      (84150528 : Rat) / 100000000 + 1 / pow2 16 := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hstep hK
  have hconst : 2 * (5941 / 10000 : Rat) * ((84150528 : Rat) / 100000000 + 1 / pow2 16) < 1 := by
    simp only [pow2, Rat.div_def]
    grind
  exact rat_lt_of_le_of_lt hm hconst

theorem exact_threshold_p1_lower_prefix :
    1 < 2 * (5942 / 10000 : Rat) * sum (fun k => f1 (5942 / 10000) k) 16 := by
  have h0 : (38547529 : Rat) / 100000000 ≤ f1 (5942 / 10000) 0 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h1 : (21766575 : Rat) / 100000000 ≤ f1 (5942 / 10000) 1 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h2 : (11635754 : Rat) / 100000000 ≤ f1 (5942 / 10000) 2 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h3 : (6026201 : Rat) / 100000000 ≤ f1 (5942 / 10000) 3 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h4 : (3068030 : Rat) / 100000000 ≤ f1 (5942 / 10000) 4 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h5 : (1548126 : Rat) / 100000000 ≤ f1 (5942 / 10000) 5 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h6 : (777640 : Rat) / 100000000 ≤ f1 (5942 / 10000) 6 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h7 : (389720 : Rat) / 100000000 ≤ f1 (5942 / 10000) 7 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h8 : (195086 : Rat) / 100000000 ≤ f1 (5942 / 10000) 8 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h9 : (97599 : Rat) / 100000000 ≤ f1 (5942 / 10000) 9 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h10 : (48813 : Rat) / 100000000 ≤ f1 (5942 / 10000) 10 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h11 : (24410 : Rat) / 100000000 ≤ f1 (5942 / 10000) 11 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h12 : (12206 : Rat) / 100000000 ≤ f1 (5942 / 10000) 12 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h13 : (6103 : Rat) / 100000000 ≤ f1 (5942 / 10000) 13 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h14 : (3051 : Rat) / 100000000 ≤ f1 (5942 / 10000) 14 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have h15 : (1525 : Rat) / 100000000 ≤ f1 (5942 / 10000) 15 := by
    unfold f1
    simp only [pow2, Rat.div_def]
    grind
  have hsum : (84148368 : Rat) / 100000000 ≤ sum (fun k => f1 (5942 / 10000) k) 16 := by
    simp only [sum]
    simp only [Rat.div_def] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15 ⊢
    grind
  have hK : 0 ≤ 2 * (5942 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hstep := Rat.mul_le_mul_of_nonneg_left hsum hK
  have hconst : 1 < 2 * (5942 / 10000 : Rat) * ((84148368 : Rat) / 100000000) := by
    simp only [Rat.div_def]
    grind
  exact rat_lt_of_lt_of_le hconst hstep

theorem exact_threshold_p2_upper_prefix :
    2 * (20834 / 10000 : Rat) *
      (sum (fun k => f2 (20834 / 10000) k) 9 + 1 / pow2 18) < 1 := by
  have h0 : f2 (20834 / 10000) 0 ≤ (16438177 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h1 : f2 (20834 / 10000) 1 ≤ (5529934 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h2 : f2 (20834 / 10000) 2 ≤ (1513240 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h3 : f2 (20834 / 10000) 3 ≤ (387472 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h4 : f2 (20834 / 10000) 4 ≤ (97458 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h5 : f2 (20834 / 10000) 5 ≤ (24402 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h6 : f2 (20834 / 10000) 6 ≤ (6103 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h7 : f2 (20834 / 10000) 7 ≤ (1526 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h8 : f2 (20834 / 10000) 8 ≤ (382 : Rat) / 100000000 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have hsum : sum (fun k => f2 (20834 / 10000) k) 9 ≤ (23998694 : Rat) / 100000000 := by
    simp only [sum]
    simp only [Rat.div_def] at h0 h1 h2 h3 h4 h5 h6 h7 h8 ⊢
    grind
  have hK : 0 ≤ 2 * (20834 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hstep : sum (fun k => f2 (20834 / 10000) k) 9 + 1 / pow2 18 ≤
      (23998694 : Rat) / 100000000 + 1 / pow2 18 := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hstep hK
  have hconst : 2 * (20834 / 10000 : Rat) * ((23998694 : Rat) / 100000000 + 1 / pow2 18) < 1 := by
    simp only [pow2, Rat.div_def]
    grind
  exact rat_lt_of_le_of_lt hm hconst

theorem exact_threshold_p2_lower_prefix :
    1 < 2 * (20835 / 10000 : Rat) * sum (fun k => f2 (20835 / 10000) k) 9 := by
  have h0 : (16437905 : Rat) / 100000000 ≤ f2 (20835 / 10000) 0 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h1 : (5529902 : Rat) / 100000000 ≤ f2 (20835 / 10000) 1 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h2 : (1513237 : Rat) / 100000000 ≤ f2 (20835 / 10000) 2 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h3 : (387471 : Rat) / 100000000 ≤ f2 (20835 / 10000) 3 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h4 : (97457 : Rat) / 100000000 ≤ f2 (20835 / 10000) 4 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h5 : (24401 : Rat) / 100000000 ≤ f2 (20835 / 10000) 5 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h6 : (6102 : Rat) / 100000000 ≤ f2 (20835 / 10000) 6 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h7 : (1525 : Rat) / 100000000 ≤ f2 (20835 / 10000) 7 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have h8 : (381 : Rat) / 100000000 ≤ f2 (20835 / 10000) 8 := by
    unfold f2
    simp only [pow2, Rat.div_def]
    grind
  have hsum : (23998381 : Rat) / 100000000 ≤ sum (fun k => f2 (20835 / 10000) k) 9 := by
    simp only [sum]
    simp only [Rat.div_def] at h0 h1 h2 h3 h4 h5 h6 h7 h8 ⊢
    grind
  have hK : 0 ≤ 2 * (20835 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hstep := Rat.mul_le_mul_of_nonneg_left hsum hK
  have hconst : 1 < 2 * (20835 / 10000 : Rat) * ((23998381 : Rat) / 100000000) := by
    simp only [Rat.div_def]
    grind
  exact rat_lt_of_lt_of_le hconst hstep

theorem exact_threshold_p1_upper (M : Nat) :
    2 * (5941 / 10000 : Rat) * sum (fun k => f1 (5941 / 10000) k) (16 + M) < 1 := by
  have hK : 0 ≤ 2 * (5941 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hK0 : 0 ≤ (5941 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hpre := f1_prefix_tail (K := (5941 / 10000 : Rat)) hK0 16 M
  have hm := Rat.mul_le_mul_of_nonneg_left hpre hK
  have hpref := exact_threshold_p1_upper_prefix
  exact rat_lt_of_le_of_lt hm hpref

theorem exact_threshold_p1_lower (M : Nat) :
    1 < 2 * (5942 / 10000 : Rat) * sum (fun k => f1 (5942 / 10000) k) (16 + M) := by
  have hK : 0 ≤ 2 * (5942 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hK0 : 0 ≤ (5942 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hsplit := sum_add_split (fun k => f1 (5942 / 10000) k) 16 M
  have htail0 : 0 ≤ sum (fun i => f1 (5942 / 10000) (16 + i)) M :=
    sum_nonneg (fun i => f1_nonneg hK0 (16 + i)) M
  have hle : sum (fun k => f1 (5942 / 10000) k) 16 ≤
      sum (fun k => f1 (5942 / 10000) k) (16 + M) := by
    rw [hsplit]
    grind
  have hm := Rat.mul_le_mul_of_nonneg_left hle hK
  have hpref := exact_threshold_p1_lower_prefix
  exact rat_lt_of_lt_of_le hpref hm

theorem exact_threshold_p2_upper (M : Nat) :
    2 * (20834 / 10000 : Rat) * sum (fun k => f2 (20834 / 10000) k) (9 + M) < 1 := by
  have hK : 0 ≤ 2 * (20834 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hK0 : 0 ≤ (20834 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hpre := f2_prefix_tail (K := (20834 / 10000 : Rat)) hK0 9 M
  have hm := Rat.mul_le_mul_of_nonneg_left hpre hK
  have hpref := exact_threshold_p2_upper_prefix
  exact rat_lt_of_le_of_lt hm hpref

theorem exact_threshold_p2_lower (M : Nat) :
    1 < 2 * (20835 / 10000 : Rat) * sum (fun k => f2 (20835 / 10000) k) (9 + M) := by
  have hK : 0 ≤ 2 * (20835 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hK0 : 0 ≤ (20835 / 10000 : Rat) := by simp only [Rat.div_def]; grind
  have hsplit := sum_add_split (fun k => f2 (20835 / 10000) k) 9 M
  have htail0 : 0 ≤ sum (fun i => f2 (20835 / 10000) (9 + i)) M :=
    sum_nonneg (fun i => f2_nonneg hK0 (9 + i)) M
  have hle : sum (fun k => f2 (20835 / 10000) k) 9 ≤
      sum (fun k => f2 (20835 / 10000) k) (9 + M) := by
    rw [hsplit]
    grind
  have hm := Rat.mul_le_mul_of_nonneg_left hle hK
  have hpref := exact_threshold_p2_lower_prefix
  exact rat_lt_of_lt_of_le hpref hm

/-! ## Cor. 102 rational propagation constants -/

def mImp (w E l : Rat) : Rat := w / (16 * E * l)

def mCor (w E l : Rat) : Rat := 16 * w / (625 * E * l)

theorem cor102_gap_ratio (w E l : Rat) (hE : E ≠ 0) (hl : l ≠ 0) :
    256 * mImp w E l = 625 * mCor w E l := by
  unfold mImp mCor
  simp only [Rat.div_def]
  grind

theorem cor102_gap_lower_bounds :
    (267 / 1000000 : Rat) < mImp (6324 / 100000) (739 / 100) 2 ∧
    (109 / 1000000 : Rat) < mCor (6324 / 100000) (739 / 100) 2 := by
  constructor
  · unfold mImp
    simp only [Rat.div_def]
    grind
  · unfold mCor
    simp only [Rat.div_def]
    grind

theorem cor102_ceiling_lt_smith :
    (8 / (625 * (739 / 100)) : Rat) < 61407 / 23338112 := by
  simp only [Rat.div_def]
  grind

theorem cor102_smith_rational_identity :
    (9 / 3416 : Rat) - (1 / 2) * (9 / 3416) ^ 2 = 61407 / 23338112 := by
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem cor102_repaired_gt_smith :
    (61407 / 23338112 : Rat) < 1 / (32 * (739 / 100)) := by
  simp only [Rat.div_def]
  grind

theorem cor102_repaired_requires_phi :
    (311 / 1000 : Rat) < 16 * (739 / 100) * (61407 / 23338112) := by
  simp only [Rat.div_def]
  grind

/-! ## Explicit rational counterexamples and calibration -/

def rmax (x y : Rat) : Rat := if x ≤ y then y else x

theorem diag2_beta_identity_fails :
    rmax (1 / (1 - (1 / 2) ^ 2 / 1)) (2 / (1 - (0 : Rat) ^ 2 / 1)) = 2 ∧
    rmax (1 / 1) (2 / 1) = 2 ∧
    rmax ((1 / 2) ^ 2 / (1 * 1)) ((0 : Rat) ^ 2 / (1 * 1)) = 1 / 4 ∧
    2 / (1 - 1 / 4) = 8 / 3 ∧ (2 : Rat) < 8 / 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold rmax; split <;> (simp only [rat_pow_two, Rat.div_def]; try grind)
  · unfold rmax; split <;> (simp only [rat_pow_two, Rat.div_def]; try grind)
  · unfold rmax; split <;> (simp only [rat_pow_two, Rat.div_def]; try grind)
  · simp only [Rat.div_def]; try grind
  · simp only [Rat.div_def]; try grind

theorem diag2_schur_gap_strict :
    rmax (1 / (1 - (0 : Rat) ^ 2 / 1)) (1 / (1 - (1 / 2) ^ 2 / 2)) = 8 / 7 ∧
    rmax (1 / 1) (1 / 1) = 1 ∧
    rmax ((0 : Rat) ^ 2 / (1 * 1)) ((1 / 2) ^ 2 / (1 * 2)) = 1 / 8 ∧
    rmax (1 / (1 - (0 : Rat) ^ 2 / 1)) (1 / (1 - (1 / 2) ^ 2 / 2)) +
      4 / 49 / (2 - 1) = 60 / 49 ∧
    rmax (1 / (1 - (0 : Rat) ^ 2 / 1))
      (1 / (1 - (1 / 2) ^ 2 / (2 - 1 / 2))) = 6 / 5 ∧
    (6 / 5 : Rat) < 60 / 49 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold rmax; split <;> (simp only [rat_pow_two, Rat.div_def]; try grind)
  · unfold rmax; split <;> (simp only [rat_pow_two, Rat.div_def]; try grind)
  · unfold rmax; split <;> (simp only [rat_pow_two, Rat.div_def]; try grind)
  · unfold rmax; split <;> (simp only [rat_pow_two, Rat.div_def]; try grind)
  · unfold rmax; split <;> (simp only [rat_pow_two, Rat.div_def]; try grind)
  · simp only [Rat.div_def]; try grind

theorem calBlock_sharp :
    (11 / 10 : Rat) / (1 - (1 / 3) ^ 2 / (10 / 9)) = 11 / 9 ∧
    ((11 / 10) * (1 / 3) ^ 2 /
      ((10 / 9) ^ 2 * (1 - (1 / 3) ^ 2 / (10 / 9)) ^ 2)) = 11 / 90 ∧
    (11 / 10) / (1 - (1 / 3) ^ 2 / (10 / 9)) +
      ((11 / 10) * (1 / 3) ^ 2 /
        ((10 / 9) ^ 2 * (1 - (1 / 3) ^ 2 / (10 / 9)) ^ 2)) / (3 - 1) =
      77 / 60 := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [rat_pow_two, Rat.div_def]; try grind
  · simp only [rat_pow_two, Rat.div_def]; try grind
  · simp only [rat_pow_two, Rat.div_def]; try grind

end YM.SDPI137
