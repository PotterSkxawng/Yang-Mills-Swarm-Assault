import Init

/-!
# Machine-checked rational core for Campaign C12
# (Literal L10, (E1), (SI+), transients, and CFN)

This file formalizes the rational/algebraic core extracted from the C17/C12
seed reports, using core Lean 4 only (no Mathlib, no `sorry`, no new axioms):

* `scalar_iff` / `scalar_forward` / `scalar_backward`: the bounded moving
  primitive for a scalar sequence `b : Nat -> Rat` with coefficient `B` exists
  iff the centered partial sums `sum_{k<N}(b k - B)` are bounded (C17/C12
  Theorem 1, Theorem A, and the scalar projection of Theorem M2).
* `B_unique`: the coefficient `B` in that criterion is unique.
* `alt_step`, `alt_bounded`, `alt_no_normalized`: the exact alternating model
  `(b_even, b_odd) = (3/10, 4/5)`, `B = 11/20`, primitive `(0, -1/4)`; and the
  normalization erratum: with `alpha k = 0` for all `k` at `delta = 0`, no `B`
  can solve the coboundary for this model.
* `delta`, `sat_step`, `sat_psum`, `sat_bounded`: the exact saturated transient
  model `R_0 = 0, R_{k+1} = R_k/2 + 1, R_* = 2`,
  `c_k - B_L = delta k = -2^{1-k}`; its centered partial sums equal
  `-4 (1 - 2^{-N})` and are bounded by `4`.
* `sat_primitive`: the stationary primitive `a(delta) = -2 delta` solves
  `a(delta/2) - a(delta) = delta` exactly.
* `sat_minimax_lower` and `sat_minimax_attained`: `inf_B sup_k |delta k - B| = 1`
  in the precise sense that every `B : Rat` has some `k` with
  `1 <= |delta k - B|`, while `B = -1` attains `|delta k - (-1)| <= 1` for all
  `k` and equality at `k = 0`.

Nothing here is an actual 4D SU(2) Wilson theorem: all results are exact
theorems about the rational model/abstract scalar layer, as labelled in the
companion formalization report.
-/

namespace YM.W51.C12

/-! ## Finite partial sums and boundedness -/

/-- Finite partial sum `psum f N = f 0 + ... + f (N-1)`. -/
def psum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => psum f n + f n

/-- Boundedness of a rational sequence by an explicit rational bound. -/
def Bounded (f : Nat → Rat) : Prop :=
  ∃ C : Rat, 0 ≤ C ∧ ∀ k, -C ≤ f k ∧ f k ≤ C

theorem psum_add (f g : Nat → Rat) : ∀ N, psum (fun k => f k + g k) N = psum f N + psum g N
  | 0 => by simp [psum]; grind
  | n + 1 => by
      simp only [psum, psum_add f g n]
      grind

theorem psum_const (c : Rat) : ∀ N : Nat, psum (fun _ => c) N = (N : Rat) * c
  | 0 => by simp [psum]
  | n + 1 => by
      rw [psum, psum_const c n, Rat.natCast_add]
      simp
      grind

theorem telescope (a : Nat → Rat) : ∀ N, psum (fun k => a (k + 1) - a k) N = a N - a 0
  | 0 => by simp [psum]; grind
  | n + 1 => by
      simp only [psum, telescope a n]
      grind

/-! ## Scalar bounded moving primitive: iff criterion -/

/-- Forward direction: a bounded primitive forces bounded centered partial sums. -/
theorem scalar_forward (b : Nat → Rat) (B : Rat) (α : Nat → Rat)
    (hstep : ∀ k, α (k + 1) - α k = b k - B) (hα : Bounded α) :
    Bounded (fun N => psum (fun k => b k - B) N) := by
  rcases hα with ⟨C, hC0, hC⟩
  refine ⟨2 * C, by grind, fun N => ?_⟩
  change -(2 * C) ≤ psum (fun k => b k - B) N ∧ psum (fun k => b k - B) N ≤ 2 * C
  have hfun : (fun k => b k - B) = (fun k => α (k + 1) - α k) := by
    funext k
    exact (hstep k).symm
  rw [hfun, telescope α N]
  have hN := hC N
  have h0 := hC 0
  grind

/-- Backward direction: bounded centered partial sums give the explicit primitive. -/
theorem scalar_backward (b : Nat → Rat) (B : Rat)
    (h : Bounded (fun N => psum (fun k => b k - B) N)) :
    ∃ α : Nat → Rat, (∀ k, α (k + 1) - α k = b k - B) ∧ Bounded α := by
  rcases h with ⟨C, hC0, hC⟩
  refine ⟨fun k => psum (fun j => b j - B) k, ?_, ⟨C, hC0, fun k => hC k⟩⟩
  intro k
  change psum (fun j => b j - B) (k + 1) - psum (fun j => b j - B) k = b k - B
  rw [psum]
  grind

/-- Scalar bounded-primitive criterion (exact iff). -/
theorem scalar_iff (b : Nat → Rat) (B : Rat) :
    (∃ α : Nat → Rat, (∀ k, α (k + 1) - α k = b k - B) ∧ Bounded α) ↔
      Bounded (fun N => psum (fun k => b k - B) N) := by
  constructor
  · rintro ⟨α, hstep, hα⟩
    exact scalar_forward b B α hstep hα
  · exact scalar_backward b B

/-! ## Archimedean helper for rationals -/

theorem exists_nat_gt_rat (q : Rat) : ∃ N : Nat, q < (N : Rat) := by
  by_cases hq : q < 0
  · exact ⟨1, by grind⟩
  · have hq0 : 0 ≤ q := by grind
    have hle : q ≤ (q.ceil : Rat) := Rat.le_ceil
    have hcrat : (0 : Rat) ≤ (q.ceil : Rat) := by grind
    have hc0 : 0 ≤ q.ceil := Rat.intCast_nonneg.mp hcrat
    refine ⟨q.ceil.toNat + 1, ?_⟩
    have hto : (q.ceil.toNat : Int) = q.ceil := Int.toNat_of_nonneg hc0
    have hcast : ((q.ceil.toNat + 1 : Nat) : Rat) = (q.ceil : Rat) + 1 := by
      rw [Rat.natCast_add]
      have h1 : ((q.ceil.toNat : Nat) : Rat) = (q.ceil : Rat) := by
        rw [← Rat.intCast_natCast, hto]
      rw [h1]
      simp
    rw [hcast]
    grind

/-- Helper: the coefficient `B` is unique, via an Archimedean contradiction. -/
theorem B_unique_aux (b : Nat → Rat) (X Y : Rat)
    (hX : Bounded (fun N => psum (fun k => b k - X) N))
    (hY : Bounded (fun N => psum (fun k => b k - Y) N))
    (hd : 0 < Y - X) : False := by
  rcases hX with ⟨M, hM0, hM⟩
  rcases hY with ⟨M', hM'0, hM'⟩
  have hdiff : ∀ N : Nat, psum (fun k => b k - X) N - psum (fun k => b k - Y) N =
      (N : Rat) * (Y - X) := by
    intro N
    have hfun : (fun k => b k - X) = (fun k => (b k - Y) + (Y - X)) := by
      funext k
      grind
    rw [hfun, psum_add, psum_const]
    grind
  have hbound : ∀ N : Nat, (N : Rat) ≤ (M + M') * (Y - X)⁻¹ := by
    intro N
    have hN := hM N
    have hN' := hM' N
    have hdN := hdiff N
    have hdpos : 0 < (Y - X)⁻¹ := Rat.inv_pos.mpr hd
    have hhigh : (N : Rat) * (Y - X) ≤ M + M' := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_right hhigh (Rat.le_of_lt hdpos)
    have hsimp : ((N : Rat) * (Y - X)) * (Y - X)⁻¹ = (N : Rat) := by
      grind
    have hrhs : (M + M') * (Y - X)⁻¹ = (M + M') * (Y - X)⁻¹ := rfl
    grind
  rcases exists_nat_gt_rat ((M + M') * (Y - X)⁻¹) with ⟨N, hNgt⟩
  have := hbound N
  grind

/-- Uniqueness of the coefficient `B` with bounded centered partial sums. -/
theorem B_unique (b : Nat → Rat) (B B' : Rat)
    (h : Bounded (fun N => psum (fun k => b k - B) N))
    (h' : Bounded (fun N => psum (fun k => b k - B') N)) : B = B' := by
  by_cases hne : B' - B = 0
  · grind
  · by_cases hd : 0 < B' - B
    · exact False.elim (B_unique_aux b B B' h h' hd)
    · have hd' : 0 < B - B' := by grind
      exact False.elim (B_unique_aux b B' B h' h hd')

/-! ## Exact alternating periodic witness and normalization erratum -/

/-- `20 * b_k`: even `6` (= 3/10), odd `16` (= 4/5). -/
def bAlt (k : Nat) : Rat := if k % 2 = 0 then 6 else 16

/-- `20 * alpha_k`: even `0`, odd `-5` (= -1/4). -/
def alphaAlt (k : Nat) : Rat := if k % 2 = 0 then 0 else -5

theorem alt_step : ∀ k, alphaAlt (k + 1) - alphaAlt k = bAlt k - 11 := by
  intro k
  rcases Nat.mod_two_eq_zero_or_one k with h | h
  · have h1 : (k + 1) % 2 = 1 := by omega
    simp [bAlt, alphaAlt, h, h1]
    grind
  · have h1 : (k + 1) % 2 = 0 := by omega
    simp [bAlt, alphaAlt, h, h1]
    grind

theorem alt_bounded : Bounded alphaAlt := by
  refine ⟨5, by grind, fun k => ?_⟩
  by_cases hk : k % 2 = 0 <;> simp [alphaAlt, hk] <;> grind

theorem alt_moving_primitive :
    (∃ α : Nat → Rat, (∀ k, α (k + 1) - α k = bAlt k - 11) ∧ Bounded α) :=
  ⟨alphaAlt, alt_step, alt_bounded⟩

/-- Normalization erratum: if `alpha k = 0` at `delta = 0` for all `k`, then
`b_k = B` for every `k` (with `F(0)=0`). The alternating model has no such `B`. -/
theorem alt_no_normalized (B : Rat) : ¬ (∀ k, bAlt k = B) := by
  intro h
  have h0 := h 0
  have h1 := h 1
  simp [bAlt] at h0 h1
  grind

/-! ## Exact saturated transient model -/

/-- Centered coefficient sequence `c_k - B_L = delta_k = -2 * (1/2)^k`. -/
def delta (k : Nat) : Rat := -2 * ((1 / 2 : Rat) ^ k)

theorem delta_zero : delta 0 = -2 := by simp [delta]

theorem sat_step : ∀ k, delta (k + 1) = delta k / 2 := by
  intro k
  simp only [delta]
  rw [Rat.pow_succ]
  grind

/-- Exact centered partial sums: `sum_{k<N} delta_k = -4 (1 - 2^{-N})`. -/
theorem sat_psum : ∀ N : Nat, psum delta N = -4 * (1 - (1 / 2 : Rat) ^ N)
  | 0 => by simp [psum]; grind
  | n + 1 => by
      simp only [psum, sat_psum n, delta]
      rw [Rat.pow_succ]
      grind

theorem half_pow_bounds : ∀ N : Nat, 0 ≤ (1 / 2 : Rat) ^ N ∧ (1 / 2 : Rat) ^ N ≤ 1
  | 0 => by simp [Rat.pow_zero]; grind
  | n + 1 => by
      rcases half_pow_bounds n with ⟨hp0, hp1⟩
      rw [Rat.pow_succ]
      constructor
      · exact Rat.mul_nonneg hp0 (by grind)
      · have hm := Rat.mul_le_mul_of_nonneg_left hp1 (show (0 : Rat) ≤ 1 / 2 by grind)
        have hcomm : (1 / 2 : Rat) * ((1 / 2 : Rat) ^ n) = ((1 / 2 : Rat) ^ n) * (1 / 2) := Rat.mul_comm _ _
        rw [hcomm] at hm
        exact Rat.le_trans hm (by grind)

theorem sat_bounded : Bounded (fun N => psum delta N) := by
  refine ⟨4, by grind, fun N => ?_⟩
  change -4 ≤ psum delta N ∧ psum delta N ≤ 4
  rw [sat_psum N]
  have hp := half_pow_bounds N
  grind

/-- Stationary moving primitive `a(delta) = -2 delta`: exact coboundary. -/
def satA (d : Rat) : Rat := -2 * d

theorem sat_primitive : ∀ d, satA (d / 2) - satA d = d := by
  intro d
  simp [satA]
  grind

/-! ## Periodic affine-quadratic moving primitive (C17 periodic model) -/

def bPer (k : Nat) : Rat := if k % 2 = 0 then 4 / 5 else 3 / 10
def lPer (k : Nat) : Rat := if k % 2 = 0 then 1 / 3 else -1 / 2
def qPer (k : Nat) : Rat := if k % 2 = 0 then 1 / 5 else -1 / 7

/-- Exact periodic state-dependent primitive `a_k(delta)`. -/
def aPer (k : Nat) (d : Rat) : Rat :=
  if k % 2 = 0 then -d / 9 - (92 / 525 : Rat) * d ^ 2
  else 1 / 4 + (4 / 9 : Rat) * d + (52 / 525 : Rat) * d ^ 2

theorem per_coboundary (k : Nat) (d : Rat) :
    aPer (k + 1) (d / 2) - aPer k d =
      bPer k + lPer k * d + qPer k * d ^ 2 - 11 / 20 := by
  rcases Nat.mod_two_eq_zero_or_one k with h | h
  · have h1 : (k + 1) % 2 = 1 := by omega
    simp [aPer, bPer, lPer, qPer, h, h1]
    grind
  · have h1 : (k + 1) % 2 = 0 := by omega
    simp [aPer, bPer, lPer, qPer, h, h1]
    grind

/-! ## Saturated minimax separation -/

theorem sat_minimax_upper : ∀ k, -2 ≤ delta k ∧ delta k ≤ 0 := by
  intro k
  have hp := half_pow_bounds k
  simp only [delta]
  constructor <;> grind

theorem sat_minimax_attained : ∀ k, -(1 : Rat) ≤ delta k - (-1) ∧ delta k - (-1) ≤ 1 := by
  intro k
  have h := sat_minimax_upper k
  grind

theorem half_pow_mul_le_one : ∀ N : Nat, (1 / 2 : Rat) ^ N * ((N : Rat) + 1) ≤ 1
  | 0 => by simp [Rat.pow_zero]; grind
  | n + 1 => by
      rw [Rat.pow_succ]
      have ih := half_pow_mul_le_one n
      have hcast : ((n + 1 : Nat) : Rat) + 1 = (n : Rat) + 2 := by
        rw [Rat.natCast_add]
        simp
        grind
      rw [hcast]
      have hcoef : (1 / 2 : Rat) * ((n : Rat) + 2) ≤ (n : Rat) + 1 := by grind
      have hp0 : 0 ≤ (1 / 2 : Rat) ^ n := Rat.pow_nonneg (a := (1 / 2 : Rat)) (n := n) (by grind)
      have hm := Rat.mul_le_mul_of_nonneg_left hcoef hp0
      have heq : (1 / 2 : Rat) ^ n * (1 / 2) * ((n : Rat) + 2) =
          (1 / 2 : Rat) ^ n * ((1 / 2) * ((n : Rat) + 2)) := by grind
      rw [heq]
      exact Rat.le_trans hm ih

theorem lt_of_le_of_lt_rat {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c := by
  have hle : a ≤ c := Rat.le_trans h1 (Rat.le_of_lt h2)
  apply Rat.lt_of_le_of_ne hle
  intro heq
  rw [heq] at h1
  exact (Rat.not_le.mpr h2) h1

theorem lt_of_lt_of_le_rat {a b c : Rat} (h1 : a < b) (h2 : b ≤ c) : a < c := by
  have hle : a ≤ c := Rat.le_trans (Rat.le_of_lt h1) h2
  apply Rat.lt_of_le_of_ne hle
  intro heq
  rw [← heq] at h2
  exact (Rat.not_le.mpr h1) h2

theorem exists_delta_small (r : Rat) (hr : 0 < r) :
    ∃ k : Nat, -r ≤ delta k ∧ delta k ≤ 0 := by
  have hinv : 0 < r⁻¹ := Rat.inv_pos.mpr hr
  have hqpos : 0 < 2 / r := Rat.mul_pos (show (0 : Rat) < 2 by grind) hinv
  rcases exists_nat_gt_rat (2 / r) with ⟨N, hN⟩
  have hNposRat : 0 < (N : Rat) := by grind
  have hNr : 2 < (N : Rat) * r := by
    have hmul := Rat.mul_lt_mul_of_pos_right hN hr
    have hleft : (2 / r) * r = 2 := by grind
    rw [hleft] at hmul
    exact hmul
  have hN1pos : 0 < (N : Rat) + 1 := by grind
  have hNr_le : (N : Rat) * r ≤ ((N : Rat) + 1) * r := by
    exact Rat.mul_le_mul_of_nonneg_right (by grind) (Rat.le_of_lt hr)
  have ih := half_pow_mul_le_one N
  have h2 : 2 * ((1 / 2 : Rat) ^ N * ((N : Rat) + 1)) ≤ 2 := by
    have hm := Rat.mul_le_mul_of_nonneg_left ih (show (0 : Rat) ≤ 2 by grind)
    have h2one : (2 : Rat) * 1 = 2 := by grind
    rw [h2one] at hm
    exact hm
  have hchain : 2 * ((1 / 2 : Rat) ^ N * ((N : Rat) + 1)) < ((N : Rat) + 1) * r :=
    lt_of_le_of_lt_rat h2 (lt_of_lt_of_le_rat hNr hNr_le)
  have hchain' : (2 * (1 / 2 : Rat) ^ N) * ((N : Rat) + 1) < r * ((N : Rat) + 1) := by
    grind
  have hsmall : 2 * (1 / 2 : Rat) ^ N < r :=
    Rat.lt_of_mul_lt_mul_right hchain' (Rat.le_of_lt hN1pos)
  have hp0 : 0 ≤ (1 / 2 : Rat) ^ N := Rat.pow_nonneg (a := (1 / 2 : Rat)) (n := N) (by grind)
  refine ⟨N, ?_⟩
  simp only [delta]
  constructor <;> grind

theorem sat_minimax_lower (B : Rat) : ∃ k : Nat, 1 ≤ Rat.abs (delta k - B) := by
  by_cases hB : 0 ≤ B
  · refine ⟨0, ?_⟩
    rw [delta_zero]
    have hnonpos : (-2 : Rat) - B ≤ 0 := by grind
    rw [Rat.abs_of_nonpos hnonpos]
    grind
  · by_cases hC : -B ≤ 1
    · refine ⟨0, ?_⟩
      rw [delta_zero]
      have hnonpos : (-2 : Rat) - B ≤ 0 := by grind
      rw [Rat.abs_of_nonpos hnonpos]
      grind
    · by_cases hB3 : 3 ≤ -B
      · refine ⟨0, ?_⟩
        rw [delta_zero]
        have hnonneg : 0 ≤ (-2 : Rat) - B := by grind
        rw [Rat.abs_of_nonneg hnonneg]
        grind
      · have hr : 0 < (-B) - 1 := by grind
        rcases exists_delta_small ((-B) - 1) hr with ⟨k, hk⟩
        refine ⟨k, ?_⟩
        have hnonneg : 0 ≤ delta k - B := by grind
        rw [Rat.abs_of_nonneg hnonneg]
        grind

end YM.W51.C12
