import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic

/-!
# Sharper constants from `E_ROUTES.md` §2.2 (exact rational/algebraic core)

This file formalizes the deterministic real-variable content of the twist,
mean-square, and centre-flux sharpenings in `research/E_ROUTES.md` §2.2:

* the Cauchy-Schwarz inequality `(∑ r_k)^2 ≤ N ∑ r_k^2`, hence
  `8 log (N / ∑ r_k^2) ≤ 16 log (N / ∑ r_k)` (note: the inequality goes in the
  direction that shows (2.4) does **not** imply (2.5); a counterexample to the
  claimed `16 log Q_n` strengthening of E_ROUTES (2.5) is proved below);
* the true `Q_n` consequence of (2.4) under `0 < r_k ≤ 1`:
  `N / ∑ r_k ≤ Q_n` and `Q_n ≤ exp (D/8)` (constant 8, not 16);
* the mean-square twist bound `∑ r_k^2 / N ≥ exp (-D/8)`;
* under `D ≤ 2/137` (so `D/8 ≤ 1/548`):
  - the order-two twist lower bound `r ≥ sqrt(2 exp(-1/548) - 1) > 0.99817`;
  - the SU(3) uniform lower bound `r_k > 0.97507` for 27 twist ratios in `[0,1]`;
  - the corrected centre-flux bounds `Q < 1.00183`,
    `p_0 = 1/Q > 0.99817`, and nonzero-flux weight `< 0.00183`.

All inequalities are proved; no `axiom`, no `sorry`.
-/

namespace YM.W4B

noncomputable section

/-! ## Exact rational identities and exponential bounds -/

theorem sStar_div_eight : (2 / 137 : ℝ) / 8 = 1 / 548 := by norm_num
theorem sStar_div_sixteen : (2 / 137 : ℝ) / 16 = 1 / 1096 := by norm_num
theorem half_sStar : (2 / 137 : ℝ) / 2 = 1 / 137 := by norm_num
theorem fifty_over_1708 : (50 : ℝ) / 1708 = 25 / 854 := by norm_num
theorem qMax_eq : (1708 / 25 : ℝ) * (2 / 137) = 3416 / 3425 := by norm_num
theorem one_div_547_lt_four_div_137 : (1 : ℝ) / 547 < 4 / 137 := by norm_num

/-- Cubic Taylor lower bound for `exp (-t)` on `[0,1]`. -/
theorem exp_neg_lower_cubic {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    1 - t + t ^ 2 / 2 - (2 / 9) * t ^ 3 ≤ Real.exp (-t) := by
  have habs : |(-t : ℝ)| = t := by rw [abs_neg, abs_of_nonneg ht0]
  have h := Real.exp_bound (x := -t) (by rw [habs]; exact ht1) (n := 3) (by norm_num)
  have hsum : (∑ m ∈ Finset.range 3, (-t) ^ m / (m.factorial : ℝ)) =
      1 - t + t ^ 2 / 2 := by
    simp [Finset.sum_range_succ, Nat.factorial]
    ring
  have herr : |(-t : ℝ)| ^ 3 * ((Nat.succ 3 : ℝ) / ((Nat.factorial 3 : ℝ) * ((3 : ℕ) : ℝ))) =
      (2 / 9) * t ^ 3 := by
    rw [habs]
    norm_num [Nat.factorial]
    ring
  rw [hsum, herr] at h
  have hlow : -((2 / 9) * t ^ 3) ≤ Real.exp (-t) - (1 - t + t ^ 2 / 2) :=
    (abs_le.mp h).1
  linarith

/-- Cubic Taylor upper bound for `exp t` on `[0,1]`. -/
theorem exp_upper_cubic {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    Real.exp t ≤ 1 + t + t ^ 2 / 2 + (2 / 9) * t ^ 3 := by
  have h := Real.exp_bound (x := t) (by rw [abs_of_nonneg ht0]; exact ht1) (n := 3)
    (by norm_num)
  have hsum : (∑ m ∈ Finset.range 3, t ^ m / (m.factorial : ℝ)) =
      1 + t + t ^ 2 / 2 := by
    simp [Finset.sum_range_succ, Nat.factorial]
  have herr : |t| ^ 3 * ((Nat.succ 3 : ℝ) / ((Nat.factorial 3 : ℝ) * ((3 : ℕ) : ℝ))) =
      (2 / 9) * t ^ 3 := by
    rw [abs_of_nonneg ht0]
    norm_num [Nat.factorial]
    ring
  rw [hsum, herr] at h
  have hup : Real.exp t - (1 + t + t ^ 2 / 2) ≤ (2 / 9) * t ^ 3 :=
    (abs_le.mp h).2
  linarith

theorem exp_one_div_548_lt : Real.exp (1 / 548 : ℝ) < 1.00183 := by
  have ht0 : (0 : ℝ) ≤ 1 / 548 := by norm_num
  have ht1 : (1 / 548 : ℝ) ≤ 1 := by norm_num
  have h := exp_upper_cubic ht0 ht1
  have hrat : (1 : ℝ) + 1 / 548 + (1 / 548) ^ 2 / 2 + (2 / 9) * (1 / 548) ^ 3 < 1.00183 := by
    norm_num
  linarith

theorem exp_neg_one_div_548_gt : (0.99817 : ℝ) < Real.exp (-(1 / 548 : ℝ)) := by
  have h := Real.one_sub_lt_exp_neg (x := (1 / 548 : ℝ)) (by norm_num)
  have hrat : (0.99817 : ℝ) < 1 - 1 / 548 := by norm_num
  linarith

theorem exp_one_div_1096_lt : Real.exp (1 / 1096 : ℝ) < 1.000913 := by
  have ht0 : (0 : ℝ) ≤ 1 / 1096 := by norm_num
  have ht1 : (1 / 1096 : ℝ) ≤ 1 := by norm_num
  have h := exp_upper_cubic ht0 ht1
  have hrat : (1 : ℝ) + 1 / 1096 + (1 / 1096) ^ 2 / 2 + (2 / 9) * (1 / 1096) ^ 3 < 1.000913 := by
    norm_num
  linarith

theorem exp_neg_one_div_1096_gt : (0.999088 : ℝ) < Real.exp (-(1 / 1096 : ℝ)) := by
  have ht0 : (0 : ℝ) ≤ 1 / 1096 := by norm_num
  have ht1 : (1 / 1096 : ℝ) ≤ 1 := by norm_num
  have h := exp_neg_lower_cubic ht0 ht1
  have hrat : (0.999088 : ℝ) < 1 - (1 / 1096) + (1 / 1096) ^ 2 / 2 - (2 / 9) * (1 / 1096) ^ 3 := by
    norm_num
  linarith

/-! ## Finite-family twist inequalities -/

variable {ι : Type*} [Fintype ι]

/-- Cauchy-Schwarz: `(∑ r_k)^2 ≤ N ∑ r_k^2`. -/
theorem twist_sum_sq_le (r : ι → ℝ) :
    (∑ i, r i) ^ 2 ≤ (Fintype.card ι : ℝ) * ∑ i, (r i) ^ 2 := by
  simpa using sq_sum_le_card_mul_sum_sq (s := Finset.univ) (f := r)

/--
Correct direction of the Cauchy-Schwarz log inequality:
`log (N / ∑ r_k^2) ≤ 2 log (N / ∑ r_k)`.
-/
theorem twist_cauchy_schwarz_log_le [Nonempty ι] (r : ι → ℝ)
    (hr : ∀ i, 0 < r i) :
    Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤
      2 * Real.log ((Fintype.card ι : ℝ) / ∑ i, r i) := by
  have hNpos : (0 : ℝ) < (Fintype.card ι : ℝ) := by
    exact_mod_cast Fintype.card_pos (α := ι)
  have hS1pos : 0 < ∑ i, r i :=
    Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hS2pos : 0 < ∑ i, (r i) ^ 2 :=
    Finset.sum_pos (fun i _ => sq_pos_of_pos (hr i)) Finset.univ_nonempty
  have hCS : (∑ i, r i) ^ 2 ≤ (Fintype.card ι : ℝ) * ∑ i, (r i) ^ 2 :=
    twist_sum_sq_le r
  have hratio : (Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2 ≤
      ((Fintype.card ι : ℝ) / ∑ i, r i) ^ 2 := by
    rw [div_pow, div_le_div_iff₀ hS2pos (pow_pos hS1pos 2)]
    calc (Fintype.card ι : ℝ) * (∑ i, r i) ^ 2
        ≤ (Fintype.card ι : ℝ) * ((Fintype.card ι : ℝ) * ∑ i, (r i) ^ 2) :=
          mul_le_mul_of_nonneg_left hCS hNpos.le
      _ = (Fintype.card ι : ℝ) ^ 2 * ∑ i, (r i) ^ 2 := by ring
  have hbasepos : 0 < (Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2 := div_pos hNpos hS2pos
  have hlog := Real.log_le_log hbasepos hratio
  rw [Real.log_pow] at hlog
  norm_num at hlog
  exact hlog

/--
**Counterexample to the claimed `16 log Q_n` strengthening (E_ROUTES (2.5))**:
with two twist ratios `r = (1, 1/2)` and `D = 8 log (8/5)`, inequality (2.4)
holds with equality, but `16 log Q_2 ≤ D` fails (`Q_2 = 4/3`).
-/
theorem twist_16_bound_counterexample :
    ∃ (r : Fin 2 → ℝ) (D : ℝ),
      (∀ i, 0 < r i) ∧ (∀ i, r i ≤ 1) ∧
      8 * Real.log ((Fintype.card (Fin 2) : ℝ) / ∑ i, (r i) ^ 2) ≤ D ∧
      ¬ (16 * Real.log ((Fintype.card (Fin 2) : ℝ) / ∑ i, r i) ≤ D) := by
  let r : Fin 2 → ℝ := fun i => if i = 0 then 1 else 1 / 2
  let D : ℝ := 8 * Real.log ((Fintype.card (Fin 2) : ℝ) / ∑ i, (r i) ^ 2)
  refine ⟨r, D, ?_, ?_, le_rfl, ?_⟩
  · intro i; fin_cases i <;> norm_num [r]
  · intro i; fin_cases i <;> norm_num [r]
  · intro hle
    have hsumsq : (∑ i : Fin 2, (r i) ^ 2) = 5 / 4 := by
      norm_num [Fin.sum_univ_two, r]
    have hsum : (∑ i : Fin 2, r i) = 3 / 2 := by
      norm_num [Fin.sum_univ_two, r]
    have hcard : (Fintype.card (Fin 2) : ℝ) = 2 := by norm_num
    simp only [D, hsumsq, hsum, hcard] at hle
    norm_num at hle
    -- hle : 16 * Real.log (4 / 3) ≤ 8 * Real.log (8 / 5)
    have h16 : 16 * Real.log (4 / 3) = 8 * Real.log ((4 / 3) ^ 2) := by
      rw [Real.log_pow]
      ring
    rw [h16] at hle
    have hlog : Real.log ((4 / 3 : ℝ) ^ 2) ≤ Real.log (8 / 5) := by linarith
    have hcmp : ((4 / 3 : ℝ) ^ 2) ≤ 8 / 5 :=
      (Real.log_le_log_iff (by norm_num) (by norm_num)).mp hlog
    norm_num at hcmp

/--
**Mean-square twist bound**: from (2.4) and `D ≤ 2/137`,
`∑ r_k^2 / N ≥ exp (-1/548)`.
-/
theorem mean_square_twist_bound [Nonempty ι] (r : ι → ℝ)
    (hr : ∀ i, 0 < r i) {D : ℝ}
    (hD : 8 * Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤ D)
    (hDle : D ≤ 2 / 137) :
    Real.exp (-(1 / 548 : ℝ)) ≤ (∑ i, (r i) ^ 2) / (Fintype.card ι : ℝ) := by
  have hNpos : (0 : ℝ) < (Fintype.card ι : ℝ) := by
    exact_mod_cast Fintype.card_pos (α := ι)
  have hS2pos : 0 < ∑ i, (r i) ^ 2 :=
    Finset.sum_pos (fun i _ => sq_pos_of_pos (hr i)) Finset.univ_nonempty
  have hbasepos : 0 < (Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2 := div_pos hNpos hS2pos
  have hlog : Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤ 1 / 548 := by
    have h1 : Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤ D / 8 := by linarith
    have h2 : D / 8 ≤ (2 / 137 : ℝ) / 8 := div_le_div_of_nonneg_right hDle (by norm_num)
    rw [sStar_div_eight] at h2
    linarith
  have hle := (Real.log_le_iff_le_exp hbasepos).mp hlog
  have hNle : (Fintype.card ι : ℝ) ≤ Real.exp (1 / 548 : ℝ) * ∑ i, (r i) ^ 2 := by
    have h := (div_le_iff₀ hS2pos).mp hle
    simpa [mul_comm] using h
  have hgoal : 1 ≤ Real.exp (1 / 548 : ℝ) *
      ((∑ i, (r i) ^ 2) / (Fintype.card ι : ℝ)) := by
    rw [mul_div_assoc', le_div_iff₀ hNpos]
    simpa using hNle
  rw [Real.exp_neg, inv_le_iff_one_le_mul₀' (Real.exp_pos (1 / 548 : ℝ))]
  exact hgoal

/--
**Order-two twist bound**: if a two-element centre subgroup has twist ratios
`1` and `r ∈ (0,1]`, then `8 log (2/(1+r^2)) ≤ D ≤ 2/137` implies
`sqrt (2 exp (-1/548) - 1) ≤ r`.
-/
theorem order_two_twist_lower (r D : ℝ) (hr0 : 0 < r) (_hr1 : r ≤ 1)
    (hD : 8 * Real.log (2 / (1 + r ^ 2)) ≤ D) (hDle : D ≤ 2 / 137) :
    Real.sqrt (2 * Real.exp (-(1 / 548 : ℝ)) - 1) ≤ r := by
  have harg : 0 < 2 / (1 + r ^ 2) := by positivity
  have hlog : Real.log (2 / (1 + r ^ 2)) ≤ 1 / 548 := by
    have h1 : Real.log (2 / (1 + r ^ 2)) ≤ D / 8 := by linarith
    have h2 : D / 8 ≤ (2 / 137 : ℝ) / 8 := div_le_div_of_nonneg_right hDle (by norm_num)
    rw [sStar_div_eight] at h2
    linarith
  have hle := (Real.log_le_iff_le_exp harg).mp hlog
  have hpos1 : 0 < 1 + r ^ 2 := by positivity
  have hmul : 2 ≤ Real.exp (1 / 548 : ℝ) * (1 + r ^ 2) := by
    have h := (div_le_iff₀ hpos1).mp hle
    simpa [mul_comm] using h
  have hE : Real.exp (-(1 / 548 : ℝ)) * Real.exp (1 / 548 : ℝ) = 1 := by
    rw [← Real.exp_add]
    norm_num
  have hinv : 2 * Real.exp (-(1 / 548 : ℝ)) ≤ 1 + r ^ 2 := by
    have hEm := mul_le_mul_of_nonneg_left hmul
      (le_of_lt (Real.exp_pos (-(1 / 548 : ℝ))))
    have hE2 : Real.exp (-(1 / 548 : ℝ)) *
        (Real.exp (1 / 548 : ℝ) * (1 + r ^ 2)) = 1 + r ^ 2 := by
      rw [← mul_assoc, hE, one_mul]
    calc 2 * Real.exp (-(1 / 548 : ℝ))
        = Real.exp (-(1 / 548 : ℝ)) * 2 := by ring
      _ ≤ Real.exp (-(1 / 548 : ℝ)) *
            (Real.exp (1 / 548 : ℝ) * (1 + r ^ 2)) := hEm
      _ = 1 + r ^ 2 := hE2
  have hsq : 2 * Real.exp (-(1 / 548 : ℝ)) - 1 ≤ r ^ 2 := by linarith
  calc Real.sqrt (2 * Real.exp (-(1 / 548 : ℝ)) - 1)
      ≤ Real.sqrt (r ^ 2) := Real.sqrt_le_sqrt hsq
    _ = r := Real.sqrt_sq (le_of_lt hr0)

/--
Numerical upgrade of the order-two bound: under the same hypotheses,
`r > 0.99817`.
-/
theorem order_two_twist_gt (r D : ℝ) (hr0 : 0 < r) (hr1 : r ≤ 1)
    (hD : 8 * Real.log (2 / (1 + r ^ 2)) ≤ D) (hDle : D ≤ 2 / 137) :
    (0.99817 : ℝ) < r := by
  have h1 := order_two_twist_lower r D hr0 hr1 hD hDle
  have hlow : (1 : ℝ) - 1 / 548 < Real.exp (-(1 / 548 : ℝ)) := by
    have h := Real.one_sub_lt_exp_neg (x := (1 / 548 : ℝ)) (by norm_num)
    simpa using h
  have h2 : (0.99817 : ℝ) ^ 2 < 2 * Real.exp (-(1 / 548 : ℝ)) - 1 := by
    have hlin : (1 : ℝ) - 1 / 274 = 2 * (1 - 1 / 548) - 1 := by ring
    have hrat : (0.99817 : ℝ) ^ 2 < 1 - 1 / 274 := by norm_num
    linarith
  have hsqrt : (0.99817 : ℝ) < Real.sqrt (2 * Real.exp (-(1 / 548 : ℝ)) - 1) :=
    Real.lt_sqrt_of_sq_lt h2
  linarith

/--
**Uniform twist lower bound for `N` ratios in `[0,1]`**: if
`exp (-1/548) ≤ (∑ r_k^2)/N` and `T^2 < N exp (-1/548) - (N-1)`, then every
`r_j > T`.
-/
theorem twist_uniform_lower [Nonempty ι] (r : ι → ℝ) (N : ℕ)
    (hcard : Fintype.card ι = N) (hN : 0 < N)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i ≤ 1)
    (hms : Real.exp (-(1 / 548 : ℝ)) ≤ (∑ i, (r i) ^ 2) / (N : ℝ))
    (T : ℝ) (hT : T ^ 2 < (N : ℝ) * Real.exp (-(1 / 548 : ℝ)) - ((N : ℝ) - 1))
    (j : ι) : T < r j := by
  classical
  have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have hS2 : (N : ℝ) * Real.exp (-(1 / 548 : ℝ)) ≤ ∑ i, (r i) ^ 2 := by
    have h := (le_div_iff₀ hNpos).mp hms
    simpa [mul_comm] using h
  have hcard_erase : (Finset.univ.erase j).card = N - 1 := by
    rw [Finset.card_erase_of_mem (Finset.mem_univ j), Finset.card_univ, hcard]
  have hsum_rest : (∑ i ∈ Finset.univ.erase j, (r i) ^ 2) ≤ (N : ℝ) - 1 := by
    calc (∑ i ∈ Finset.univ.erase j, (r i) ^ 2)
        ≤ ∑ i ∈ Finset.univ.erase j, (1 : ℝ) := by
          apply Finset.sum_le_sum
          intro i _
          have h0 := hr0 i
          have h1' := hr1 i
          nlinarith [sq_nonneg (r i)]
      _ = ((Finset.univ.erase j).card : ℝ) := by simp
      _ = ((N - 1 : ℕ) : ℝ) := by rw [hcard_erase]
      _ = (N : ℝ) - 1 := by
          have h1N : 1 ≤ N := hN
          rw [Nat.cast_sub h1N]
          norm_num
  have hsplit : (∑ i, (r i) ^ 2) = (r j) ^ 2 + ∑ i ∈ Finset.univ.erase j, (r i) ^ 2 := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j)]
  have hAle : (N : ℝ) * Real.exp (-(1 / 548 : ℝ)) - ((N : ℝ) - 1) ≤ (r j) ^ 2 := by
    linarith
  have hsqrt_le : Real.sqrt ((N : ℝ) * Real.exp (-(1 / 548 : ℝ)) - ((N : ℝ) - 1)) ≤ r j := by
    calc Real.sqrt ((N : ℝ) * Real.exp (-(1 / 548 : ℝ)) - ((N : ℝ) - 1))
        ≤ Real.sqrt ((r j) ^ 2) := Real.sqrt_le_sqrt hAle
      _ = r j := Real.sqrt_sq (hr0 j)
  have hsqrt_lt : T < Real.sqrt ((N : ℝ) * Real.exp (-(1 / 548 : ℝ)) - ((N : ℝ) - 1)) :=
    Real.lt_sqrt_of_sq_lt hT
  linarith

/-- The numerical threshold used for `SU(3)` (`|Z|^3 = 27`):
`0.97507^2 < 27 exp (-1/548) - 26`. -/
theorem su3_threshold :
    (0.97507 : ℝ) ^ 2 < 27 * Real.exp (-(1 / 548 : ℝ)) - 26 := by
  have ht0 : (0 : ℝ) ≤ 1 / 548 := by norm_num
  have ht1 : (1 / 548 : ℝ) ≤ 1 := by norm_num
  have hlow := exp_neg_lower_cubic ht0 ht1
  have hrat : (0.97507 : ℝ) ^ 2 <
      27 * (1 - (1 / 548) + (1 / 548) ^ 2 / 2 - (2 / 9) * (1 / 548) ^ 3) - 26 := by
    norm_num
  linarith

/-- **SU(3) twist corollary (E_ROUTES §2.2)**: if `ι` has `27` elements,
`0 ≤ r_k ≤ 1`, and the mean-square bound holds with `D ≤ 2/137`, then every
twist ratio satisfies `r_k > 0.97507`. -/
theorem su3_twist_lower (r : ι → ℝ) (hcard : Fintype.card ι = 27)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i ≤ 1)
    (hms : Real.exp (-(1 / 548 : ℝ)) ≤ (∑ i, (r i) ^ 2) / 27)
    (j : ι) : (0.97507 : ℝ) < r j := by
  have hne : Nonempty ι := by
    rw [← Fintype.card_pos_iff]
    omega
  have hT : (0.97507 : ℝ) ^ 2 <
      (27 : ℝ) * Real.exp (-(1 / 548 : ℝ)) - ((27 : ℝ) - 1) := by
    have h := su3_threshold
    norm_num at h ⊢
    exact h
  exact twist_uniform_lower r 27 hcard (by norm_num) hr0 hr1 (by simpa using hms)
    (0.97507 : ℝ) hT j

/-! ## Corrected `Q_n` / zero-flux bounds under `D ≤ 2/137` -/

/--
True `Q_n` consequence of (2.4) under `0 < r_k ≤ 1`: since `r_k^2 ≤ r_k`,
`N / ∑ r_k ≤ N / ∑ r_k^2`, hence `Q_n ≤ exp (D/8)` (constant 8, not 16).
-/
theorem twist_Q_le_exp_eight [Nonempty ι] (r : ι → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i ≤ 1) {D : ℝ}
    (hD : 8 * Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤ D) :
    (Fintype.card ι : ℝ) / ∑ i, r i ≤ Real.exp (D / 8) := by
  have hNpos : (0 : ℝ) < (Fintype.card ι : ℝ) := by
    exact_mod_cast Fintype.card_pos (α := ι)
  have hS1pos : 0 < ∑ i, r i :=
    Finset.sum_pos (fun i _ => hr0 i) Finset.univ_nonempty
  have hS2pos : 0 < ∑ i, (r i) ^ 2 :=
    Finset.sum_pos (fun i _ => sq_pos_of_pos (hr0 i)) Finset.univ_nonempty
  have hS2le : (∑ i, (r i) ^ 2) ≤ ∑ i, r i := by
    apply Finset.sum_le_sum
    intro i _
    have h0 := hr0 i
    have h1 := hr1 i
    nlinarith [sq_nonneg (r i)]
  have hratio : (Fintype.card ι : ℝ) / ∑ i, r i ≤
      (Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2 := by
    rw [div_le_div_iff₀ hS1pos hS2pos]
    calc (Fintype.card ι : ℝ) * ∑ i, (r i) ^ 2
        ≤ (Fintype.card ι : ℝ) * ∑ i, r i :=
          mul_le_mul_of_nonneg_left hS2le hNpos.le
      _ = (Fintype.card ι : ℝ) * ∑ i, r i := rfl
  have hQpos : 0 < (Fintype.card ι : ℝ) / ∑ i, r i := div_pos hNpos hS1pos
  have hlog_le := Real.log_le_log hQpos hratio
  have hlog : Real.log ((Fintype.card ι : ℝ) / ∑ i, r i) ≤ D / 8 := by
    have h1 : Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤ D / 8 := by linarith
    linarith
  calc (Fintype.card ι : ℝ) / ∑ i, r i
      = Real.exp (Real.log ((Fintype.card ι : ℝ) / ∑ i, r i)) :=
        (Real.exp_log hQpos).symm
    _ ≤ Real.exp (D / 8) := Real.exp_le_exp.mpr hlog

/-- Corrected rational centre-flux bound: under `D ≤ 2/137` and `r_k ≤ 1`,
`Q_n < 1.00183` (constant 8, not the claimed `1.000913`). -/
theorem twist_Q_lt_rational [Nonempty ι] (r : ι → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i ≤ 1) {D : ℝ}
    (hD : 8 * Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤ D)
    (hDle : D ≤ 2 / 137) :
    (Fintype.card ι : ℝ) / ∑ i, r i < 1.00183 := by
  have hQ := twist_Q_le_exp_eight r hr0 hr1 hD
  have hD8 : D / 8 ≤ 1 / 548 := by
    have h2 : D / 8 ≤ (2 / 137 : ℝ) / 8 := div_le_div_of_nonneg_right hDle (by norm_num)
    rw [sStar_div_eight] at h2
    linarith
  have hE : Real.exp (D / 8) ≤ Real.exp (1 / 548 : ℝ) := Real.exp_le_exp.mpr hD8
  have hrat := exp_one_div_548_lt
  linarith

/-- Corrected zero-flux weight lower bound: `p_0 = 1/Q_n > 0.99817`. -/
theorem zero_flux_weight_gt_rational [Nonempty ι] (r : ι → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i ≤ 1) {D : ℝ}
    (hD : 8 * Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤ D)
    (hDle : D ≤ 2 / 137) :
    (0.99817 : ℝ) < (∑ i, r i) / (Fintype.card ι : ℝ) := by
  have hQ := twist_Q_le_exp_eight r hr0 hr1 hD
  have hD8 : D / 8 ≤ 1 / 548 := by
    have h2 : D / 8 ≤ (2 / 137 : ℝ) / 8 := div_le_div_of_nonneg_right hDle (by norm_num)
    rw [sStar_div_eight] at h2
    linarith
  have hQexp : (Fintype.card ι : ℝ) / ∑ i, r i ≤ Real.exp (1 / 548 : ℝ) :=
    le_trans hQ (Real.exp_le_exp.mpr hD8)
  have hNpos : (0 : ℝ) < (Fintype.card ι : ℝ) := by
    exact_mod_cast Fintype.card_pos (α := ι)
  have hSpos : 0 < ∑ i, r i :=
    Finset.sum_pos (fun i _ => hr0 i) Finset.univ_nonempty
  have hEpos : 0 < Real.exp (1 / 548 : ℝ) := Real.exp_pos _
  have hQpos : 0 < (Fintype.card ι : ℝ) / ∑ i, r i := div_pos hNpos hSpos
  have hinv : (Real.exp (1 / 548 : ℝ))⁻¹ ≤
      ((Fintype.card ι : ℝ) / ∑ i, r i)⁻¹ :=
    (inv_le_inv₀ hEpos hQpos).mpr hQexp
  have hleft : ((Fintype.card ι : ℝ) / ∑ i, r i)⁻¹ =
      (∑ i, r i) / (Fintype.card ι : ℝ) := by
    field_simp [ne_of_gt hNpos, ne_of_gt hSpos]
  have hright : (Real.exp (1 / 548 : ℝ))⁻¹ = Real.exp (-(1 / 548 : ℝ)) := by
    rw [Real.exp_neg]
  rw [hleft, hright] at hinv
  have hgt := exp_neg_one_div_548_gt
  linarith

/-- Corrected total nonzero-flux weight bound: `1 - p_0 < 0.00183`. -/
theorem nonzero_flux_weight_lt_rational [Nonempty ι] (r : ι → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i ≤ 1) {D : ℝ}
    (hD : 8 * Real.log ((Fintype.card ι : ℝ) / ∑ i, (r i) ^ 2) ≤ D)
    (hDle : D ≤ 2 / 137) :
    1 - (∑ i, r i) / (Fintype.card ι : ℝ) < (0.00183 : ℝ) := by
  have h0 := zero_flux_weight_gt_rational r hr0 hr1 hD hDle
  linarith

end

end YM.W4B
