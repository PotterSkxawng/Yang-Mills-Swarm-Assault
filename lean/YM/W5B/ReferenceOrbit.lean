import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import YM.W5B.TubeCore

/-!
# Scalar two-loop reference orbit: comparison, exact shooting, forward window

This file formalizes the scalar/discrete part of `RG_LEMMA_SPEC` §4.3 and Corollary 4.2:

* `comparison_with_reference_sharp` / `comparison_with_reference`: Lemma 4.1, comparison
  of a perturbed two-loop orbit `x_{k+1} = x_k - A - B/x_k + r_k` ending at `h` with the
  reference orbit `y_{k+1} = y_k - A - B/y_k`, `y_N = h`.  The sharp comparison has
  constant `1` (backward contraction); the `exp (2B/(A h) + B/h^2)` form (4.5) follows.
* `refSeq`: the explicit backward recursion `z_{n+1} = z_n + A + B/z_n`, `z_0 = h`.
* `backStep` / `refBackExact`: the exact inverse two-loop step (positive root of
  `y = u + A + B/y`) and the exact reference orbit ending at `h`.
* `shooting_ivt` and `shooting_in_tube`: Corollary 4.2(1) (exact shooting), conditional on
  continuity and strict monotonicity of the `N`-step terminal map (the propagation of
  `(H4)` to these properties is left explicit).
* `forward_window_in_tube`: Corollary 4.2(3) crude forward window from Theorem 2.

No `sorry`, no `axiom`, no `native_decide`.
-/

namespace YM.W5B

noncomputable section

open scoped BigOperators

/-! ### Lemma 4.1: comparison with the two-loop reference orbit -/

/-- Backward-contraction comparison (sharp form of Lemma 4.1): for two sequences with
the same terminal value `h`, the difference at time `k` is bounded by the sum of
`|r_j|` for `j ∈ [k,N)`.  The exponential factor in (4.5) is not needed because
`1 + B/(x_k y_k) ≥ 1` yields a contraction when solved backwards from `k+1` to `k`. -/
theorem comparison_with_reference_sharp
    (A B h : ℝ) (hB : 0 ≤ B) (N : ℕ) (x y r : ℕ → ℝ)
    (hxrec : ∀ k < N, x (k + 1) = x k - A - B / x k + r k)
    (hyrec : ∀ k < N, y (k + 1) = y k - A - B / y k)
    (hxN : x N = h) (hyN : y N = h)
    (hxpos : ∀ k ≤ N, 0 < x k) (hypos : ∀ k ≤ N, 0 < y k)
    (k : ℕ) (hk : k ≤ N) :
    |x k - y k| ≤ |x N - y N| + ∑ j ∈ Finset.Ico k N, |r j| := by
  have hmain : ∀ m ≤ N, |x (N - m) - y (N - m)| ≤
      |x N - y N| + ∑ j ∈ Finset.Ico (N - m) N, |r j| := by
    intro m hm
    induction m with
    | zero =>
        simp
    | succ m ih =>
        have hm' : m ≤ N := Nat.le_of_succ_le hm
        have hih := ih hm'
        set j : ℕ := N - (m + 1) with hjdef
        have hjlt : j < N := by omega
        have hj1 : j + 1 = N - m := by omega
        have hxj : 0 < x j := hxpos j (by omega)
        have hyj : 0 < y j := hypos j (by omega)
        have hrel : x (j + 1) - y (j + 1) =
            (1 + B / (x j * y j)) * (x j - y j) + r j := by
          rw [hxrec j hjlt, hyrec j hjlt]
          field_simp [hxj.ne', hyj.ne']
          ring
        have hxypos : 0 < x j * y j := mul_pos hxj hyj
        have ha0 : 0 ≤ B / (x j * y j) := div_nonneg hB hxypos.le
        have hone : 1 ≤ 1 + B / (x j * y j) := by linarith
        have hpos1 : 0 < 1 + B / (x j * y j) := by linarith
        have hdiff : |x j - y j| ≤ |x (j + 1) - y (j + 1)| + |r j| := by
          have h1 : |x j - y j| =
              |x (j + 1) - y (j + 1) - r j| / (1 + B / (x j * y j)) := by
            rw [hrel]
            have hcancel : (1 + B / (x j * y j)) * (x j - y j) + r j - r j =
                (1 + B / (x j * y j)) * (x j - y j) := by ring
            rw [hcancel, abs_mul, abs_of_pos hpos1]
            field_simp [hpos1.ne']
          calc |x j - y j|
              = |x (j + 1) - y (j + 1) - r j| / (1 + B / (x j * y j)) := h1
            _ ≤ |x (j + 1) - y (j + 1) - r j| :=
                div_le_self (abs_nonneg _) hone
            _ ≤ |x (j + 1) - y (j + 1)| + |r j| := abs_sub _ _
        -- sum splitting
        have hsplit : ∑ i ∈ Finset.Ico (j + 1) N, |r i| + |r j| =
            ∑ i ∈ Finset.Ico j N, |r i| := by
          rw [add_comm]
          have hconsec := Finset.sum_Ico_consecutive (fun i => |r i|)
            (Nat.le_succ j) (Nat.succ_le_of_lt hjlt)
          have hsingle : ∑ i ∈ Finset.Ico j (j + 1), |r i| = |r j| := by simp
          rw [← hconsec, hsingle]
        have hih' : |x (j + 1) - y (j + 1)| ≤
            |x N - y N| + ∑ i ∈ Finset.Ico (j + 1) N, |r i| := by
          have htmp := hih
          rw [← hj1] at htmp
          exact htmp
        calc |x j - y j| ≤ |x (j + 1) - y (j + 1)| + |r j| := hdiff
          _ ≤ (|x N - y N| + ∑ i ∈ Finset.Ico (j + 1) N, |r i|) + |r j| := by
                linarith [hih']
          _ = |x N - y N| + ∑ i ∈ Finset.Ico j N, |r i| := by
                rw [← hsplit]; ring
  have hNm : N - (N - k) = k := Nat.sub_sub_self hk
  have h := hmain (N - k) (Nat.sub_le N k)
  rw [hNm] at h
  have hz : |x N - y N| = 0 := by rw [hxN, hyN, sub_self, abs_zero]
  simpa [hz] using h

/-- **Lemma 4.1** in the exact form of (4.5): exponential comparison constant
`C_cmp(h) = exp(2B/(Ah) + B/h²)`. -/
theorem comparison_with_reference
    (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (N : ℕ) (x y r : ℕ → ℝ)
    (hxrec : ∀ k < N, x (k + 1) = x k - A - B / x k + r k)
    (hyrec : ∀ k < N, y (k + 1) = y k - A - B / y k)
    (hxN : x N = h) (hyN : y N = h)
    (hxpos : ∀ k ≤ N, 0 < x k) (hypos : ∀ k ≤ N, 0 < y k)
    (k : ℕ) (hk : k ≤ N) :
    |x k - y k| ≤ Real.exp (2 * B / (A * h) + B / h ^ 2) *
      (|x N - y N| + ∑ j ∈ Finset.Ico k N, |r j|) := by
  have hsharp := comparison_with_reference_sharp A B h hB N x y r
    hxrec hyrec hxN hyN hxpos hypos k hk
  have hexp : 1 ≤ Real.exp (2 * B / (A * h) + B / h ^ 2) := by
    have hden : 0 < A * h := mul_pos hA hh
    have h1 : 0 ≤ 2 * B / (A * h) := div_nonneg (by linarith) hden.le
    have h2 : 0 ≤ B / h ^ 2 := div_nonneg hB (sq_nonneg h)
    exact Real.one_le_exp (by linarith)
  have hS : 0 ≤ |x N - y N| + ∑ j ∈ Finset.Ico k N, |r j| := by
    have := abs_nonneg (x N - y N)
    have hsum : 0 ≤ ∑ j ∈ Finset.Ico k N, |r j| :=
      Finset.sum_nonneg (fun j _ => abs_nonneg (r j))
    linarith
  calc |x k - y k| ≤ |x N - y N| + ∑ j ∈ Finset.Ico k N, |r j| := hsharp
    _ = 1 * (|x N - y N| + ∑ j ∈ Finset.Ico k N, |r j|) := by ring
    _ ≤ Real.exp (2 * B / (A * h) + B / h ^ 2) *
          (|x N - y N| + ∑ j ∈ Finset.Ico k N, |r j|) :=
        mul_le_mul_of_nonneg_right hexp hS

/-! ### Explicit backward recursion and exact two-loop reference orbit -/

/-- Explicit approximate backward recursion `z_{n+1} = z_n + A + B/z_n`, `z_0 = h`
(the `z_j` of the proof sketch of Corollary 4.2(2)). -/
def refSeq (A B h : ℝ) : ℕ → ℝ
  | 0 => h
  | n + 1 => refSeq A B h n + A + B / refSeq A B h n

@[simp] lemma refSeq_zero (A B h : ℝ) : refSeq A B h 0 = h := rfl

lemma refSeq_succ (A B h : ℝ) (n : ℕ) :
    refSeq A B h (n + 1) = refSeq A B h n + A + B / refSeq A B h n := rfl

lemma refSeq_pos (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) :
    ∀ n, 0 < refSeq A B h n
  | 0 => hh
  | n + 1 => by
      rw [refSeq_succ]
      have ih := refSeq_pos A B h hA hB hh n
      have hdiv : 0 ≤ B / refSeq A B h n := div_nonneg hB ih.le
      linarith

lemma refSeq_ge_linear (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) :
    ∀ n : ℕ, h + (n : ℝ) * A ≤ refSeq A B h n
  | 0 => by simp
  | n + 1 => by
      rw [refSeq_succ]
      have ih := refSeq_ge_linear A B h hA hB hh n
      have hpos := refSeq_pos A B h hA hB hh n
      have hdiv : 0 ≤ B / refSeq A B h n := div_nonneg hB hpos.le
      push_cast
      linarith

/-- Exact inverse two-loop step: positive root `y` of `y = u + A + B/y`. -/
def backStep (A B u : ℝ) : ℝ :=
  ((u + A) + Real.sqrt ((u + A) ^ 2 + 4 * B)) / 2

lemma backStep_pos (A B u : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hu : 0 < u) :
    0 < backStep A B u := by
  unfold backStep
  have hD : 0 ≤ (u + A) ^ 2 + 4 * B := by
    have hsq : 0 ≤ (u + A) ^ 2 := sq_nonneg _
    linarith
  have hs := Real.sqrt_nonneg ((u + A) ^ 2 + 4 * B)
  linarith

lemma backStep_eq (A B u : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hu : 0 < u) :
    backStep A B u = u + A + B / backStep A B u := by
  have hypos : 0 < backStep A B u := backStep_pos A B u hA hB hu
  have hD : 0 ≤ (u + A) ^ 2 + 4 * B := by
    have hsq : 0 ≤ (u + A) ^ 2 := sq_nonneg _
    linarith
  have hsq := Real.sq_sqrt hD
  have hprod : backStep A B u * (backStep A B u - (u + A)) = B := by
    unfold backStep
    field_simp
    nlinarith [hsq]
  have hdiv : B / backStep A B u = backStep A B u - (u + A) := by
    field_simp [hypos.ne']
    linarith
  linarith

/-- Exact backward reference sequence: `z_0 = h`,
`z_{n+1} = backStep A B (z_n)` so `z_n = z_{n+1} - A - B / z_{n+1}`. -/
def refBackExact (A B h : ℝ) : ℕ → ℝ
  | 0 => h
  | n + 1 => backStep A B (refBackExact A B h n)

@[simp] lemma refBackExact_zero (A B h : ℝ) : refBackExact A B h 0 = h := rfl

lemma refBackExact_succ (A B h : ℝ) (n : ℕ) :
    refBackExact A B h (n + 1) = backStep A B (refBackExact A B h n) := rfl

lemma refBackExact_pos (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) :
    ∀ n, 0 < refBackExact A B h n
  | 0 => hh
  | n + 1 => backStep_pos A B _ hA hB (refBackExact_pos A B h hA hB hh n)

lemma refBackExact_step (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (n : ℕ) :
    refBackExact A B h (n + 1) =
      refBackExact A B h n + A + B / refBackExact A B h (n + 1) :=
  backStep_eq A B (refBackExact A B h n) hA hB
    (refBackExact_pos A B h hA hB hh n)

/-- Exact two-loop reference orbit of length `N` ending at `h`:
`refOrbitExact A B h N k = refBackExact A B h (N - k)`. -/
def refOrbitExact (A B h : ℝ) (N : ℕ) (k : ℕ) : ℝ :=
  refBackExact A B h (N - k)

lemma refOrbitExact_N (A B h : ℝ) (N : ℕ) : refOrbitExact A B h N N = h := by
  simp [refOrbitExact]

lemma refOrbitExact_pos (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (N k : ℕ) :
    0 < refOrbitExact A B h N k :=
  refBackExact_pos A B h hA hB hh (N - k)

lemma refOrbitExact_rec (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h)
    (N : ℕ) {k : ℕ} (hk : k < N) :
    refOrbitExact A B h N (k + 1) =
      refOrbitExact A B h N k - A - B / refOrbitExact A B h N k := by
  set m := N - (k + 1) with hmdef
  have hNk : N - k = m + 1 := by omega
  have hNk1 : N - (k + 1) = m := rfl
  unfold refOrbitExact
  rw [hNk, hNk1]
  have hstep := refBackExact_step A B h hA hB hh m
  linarith [hstep]

/-- Lemma 4.1 specialized to the exact reference orbit `refOrbitExact`. -/
theorem comparison_with_refOrbitExact
    (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (N : ℕ)
    (x r : ℕ → ℝ)
    (hxrec : ∀ k < N, x (k + 1) = x k - A - B / x k + r k)
    (hxN : x N = h) (hxpos : ∀ k ≤ N, 0 < x k)
    (k : ℕ) (hk : k ≤ N) :
    |x k - refOrbitExact A B h N k| ≤
      Real.exp (2 * B / (A * h) + B / h ^ 2) *
        (|x N - h| + ∑ j ∈ Finset.Ico k N, |r j|) := by
  have hyrec : ∀ j < N, refOrbitExact A B h N (j + 1) =
      refOrbitExact A B h N j - A - B / refOrbitExact A B h N j :=
    fun j hj => refOrbitExact_rec A B h hA hB hh N hj
  have hyN : refOrbitExact A B h N N = h := refOrbitExact_N A B h N
  have hypos : ∀ j ≤ N, 0 < refOrbitExact A B h N j :=
    fun j _ => refOrbitExact_pos A B h hA hB hh N j
  have h := comparison_with_reference A B h hA hB hh N x (refOrbitExact A B h N) r
    hxrec hyrec hxN hyN hxpos hypos k hk
  simpa [hyN] using h

/-! ### Approximate explicit reference sequence vs exact orbit -/

/-- Forward orbit read off from the explicit backward recursion `refSeq`:
`refSeqOrbit A B h N k = refSeq A B h (N - k)`. -/
def refSeqOrbit (A B h : ℝ) (N k : ℕ) : ℝ := refSeq A B h (N - k)

lemma refSeqOrbit_N (A B h : ℝ) (N : ℕ) : refSeqOrbit A B h N N = h := by
  simp [refSeqOrbit]

lemma refSeqOrbit_pos (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (N k : ℕ) :
    0 < refSeqOrbit A B h N k :=
  refSeq_pos A B h hA hB hh (N - k)

/-- The explicit-recursion forward orbit differs from the exact two-loop reference
orbit by at most `exp(2B/(A h) + B/h²) * B/h`, uniformly in `N`.  This uses the sharp
Lemma 4.1 and the telescoping sum `∑ B(1/x_{j+1} - 1/x_j) = B(1/h - 1/x_0) ≤ B/h`. -/
theorem refSeqOrbit_close_to_exact
    (A B h : ℝ) (hA : 0 < A) (hB : 0 ≤ B) (hh : 0 < h) (N : ℕ) :
    |refSeqOrbit A B h N 0 - refOrbitExact A B h N 0| ≤
      Real.exp (2 * B / (A * h) + B / h ^ 2) * (B / h) := by
  let x : ℕ → ℝ := refSeqOrbit A B h N
  let r : ℕ → ℝ := fun j => B / x j - B / x (j + 1)
  have hxpos : ∀ k ≤ N, 0 < x k := fun k _ => refSeqOrbit_pos A B h hA hB hh N k
  have hrec : ∀ k < N, x (k + 1) = x k - A - B / x k + r k := by
    intro k hk
    have hm : 1 ≤ N - k := by omega
    have hmeq : (N - (k + 1)) + 1 = N - k := by omega
    have hz := refSeq_succ A B h (N - (k + 1))
    rw [hmeq] at hz
    have hx1 : x (k + 1) = refSeq A B h (N - (k + 1)) := rfl
    have hx0 : x k = refSeq A B h (N - k) := rfl
    dsimp [r]
    rw [hx0, hx1]
    linarith [hz]
  have hcmp := comparison_with_refOrbitExact A B h hA hB hh N x r hrec
    (refSeqOrbit_N A B h N) hxpos 0 (Nat.zero_le N)
  -- rewrite `|x N - h| = 0`
  have hxN : x N = h := refSeqOrbit_N A B h N
  have hzero : |x N - h| = 0 := by rw [hxN, sub_self, abs_zero]
  rw [hzero, zero_add] at hcmp
  -- telescoping bound on ∑ |r j|
  have hsum_le : ∑ j ∈ Finset.Ico 0 N, |r j| ≤ B / h := by
    have hsum_eq : ∑ j ∈ Finset.Ico 0 N, |r j| =
        B * (1 / x N - 1 / x 0) := by
      have hpt : ∀ j ∈ Finset.Ico 0 N, |r j| =
          B * (1 / x (j + 1) - 1 / x j) := by
        intro j hj
        have hjN : j < N := (Finset.mem_Ico.mp hj).2
        have hm : 1 ≤ N - j := by omega
        have hmeq : (N - (j + 1)) + 1 = N - j := by omega
        have hz := refSeq_succ A B h (N - (j + 1))
        rw [hmeq] at hz
        have hx1 : x (j + 1) = refSeq A B h (N - (j + 1)) := rfl
        have hx0 : x j = refSeq A B h (N - j) := rfl
        have hle : x (j + 1) ≤ x j := by
          rw [hx0, hx1]
          have hpos1 : 0 < refSeq A B h (N - (j + 1)) :=
            refSeq_pos A B h hA hB hh (N - (j + 1))
          have hdiv : 0 ≤ B / refSeq A B h (N - (j + 1)) :=
            div_nonneg hB hpos1.le
          linarith [hz]
        have hxj1 : 0 < x (j + 1) := hxpos (j + 1) (by omega)
        have hdiff : 0 ≤ 1 / x (j + 1) - 1 / x j := by
          have := one_div_le_one_div_of_le hxj1 hle
          linarith
        have hrval : r j = -(B * (1 / x (j + 1) - 1 / x j)) := by
          dsimp [r]
          field_simp [(hxpos j (le_of_lt hjN)).ne', hxj1.ne']
          ring
        rw [hrval, abs_neg, abs_of_nonneg (mul_nonneg hB hdiff)]
      calc ∑ j ∈ Finset.Ico 0 N, |r j|
          = ∑ j ∈ Finset.Ico 0 N, B * (1 / x (j + 1) - 1 / x j) :=
              Finset.sum_congr rfl hpt
        _ = B * ∑ j ∈ Finset.Ico 0 N, (1 / x (j + 1) - 1 / x j) := by
              rw [Finset.mul_sum]
        _ = B * (1 / x N - 1 / x 0) := by
              rw [Finset.sum_Ico_sub (f := fun j => 1 / x j) (Nat.zero_le N)]
    have hx0pos : 0 < x 0 := hxpos 0 (Nat.zero_le N)
    have hxNpos : 0 < x N := hxpos N le_rfl
    have hNX : 1 / x N = 1 / h := by rw [hxN]
    have hnonneg : 0 ≤ 1 / x 0 := div_nonneg zero_le_one hx0pos.le
    have hsub : 1 / h - 1 / x 0 ≤ 1 / h := by linarith
    calc ∑ j ∈ Finset.Ico 0 N, |r j|
        = B * (1 / x N - 1 / x 0) := hsum_eq
      _ = B * (1 / h - 1 / x 0) := by rw [hNX]
      _ ≤ B * (1 / h) := mul_le_mul_of_nonneg_left hsub hB
      _ = B / h := by ring
  calc |x 0 - refOrbitExact A B h N 0|
      ≤ Real.exp (2 * B / (A * h) + B / h ^ 2) * ∑ j ∈ Finset.Ico 0 N, |r j| := hcmp
    _ ≤ Real.exp (2 * B / (A * h) + B / h ^ 2) * (B / h) := by
        apply mul_le_mul_of_nonneg_left hsum_le
        exact (Real.exp_pos _).le

/-! ### Exact shooting (Corollary 4.2(1), conditional on terminal-map IVT data) -/

/-- Pure IVT shooting lemma: a continuous strictly increasing `N`-step terminal map
with endpoint signs has a unique zero at level `h`. -/
theorem shooting_ivt {F : ℝ → ℝ} {lo hi h : ℝ} (hlohi : lo ≤ hi)
    (hcont : ContinuousOn F (Set.Icc lo hi))
    (hmono : StrictMonoOn F (Set.Icc lo hi))
    (hlo : F lo ≤ h) (hhi : h ≤ F hi) :
    ∃ a ∈ Set.Icc lo hi, F a = h ∧ ∀ b ∈ Set.Icc lo hi, F b = h → b = a := by
  have hmem : h ∈ Set.Icc (F lo) (F hi) := ⟨hlo, hhi⟩
  obtain ⟨a, haIcc, haeq⟩ := intermediate_value_Icc hlohi hcont hmem
  refine ⟨a, haIcc, haeq, ?_⟩
  intro b hbIcc hbeq
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have := hmono hbIcc haIcc hlt
    rw [hbeq, haeq] at this
    exact lt_irrefl h this
  · have := hmono haIcc hbIcc hgt
    rw [hbeq, haeq] at this
    exact lt_irrefl h this

/-- **Corollary 4.2(1)** (exact shooting, conditional form): if a family of tube orbits
parameterized by the initial inverse coupling `a ∈ [lo,hi]` starts sufficiently far
inside the tube (`x a 0 ≥ X_* + (3A/2) N`), every step satisfies the scalar one-step
hypotheses, and the terminal map `a ↦ x a N` is continuous and strictly increasing with
endpoint signs `x lo N ≤ h ≤ x hi N`, then there is a unique `a* ∈ [lo,hi]` with
`x a* N = h`, and all `0 ≤ k ≤ N` iterates of that orbit lie in the tube.

The analytic propagation of `(H4)` (one-step monotonicity in `x`) to continuity and
strict monotonicity of the `N`-step terminal map is taken as an explicit hypothesis
(`hcont`, `hmono`); it is not faked here. -/
theorem shooting_in_tube (P : TubeParams) (N : ℕ) (lo hi h : ℝ)
    (hlohi : lo ≤ hi)
    (x r : ℝ → ℕ → ℝ)
    (hstep : ∀ a, ∀ k, Step P (x a k) (r a k) (x a (k + 1)) (r a (k + 1)))
    (htube0 : ∀ a ∈ Set.Icc lo hi, Tube P (x a 0) (r a 0))
    (hfar : ∀ a ∈ Set.Icc lo hi, P.X + (3 * P.A / 2) * (N : ℝ) ≤ x a 0)
    (hcont : ContinuousOn (fun a => x a N) (Set.Icc lo hi))
    (hmono : StrictMonoOn (fun a => x a N) (Set.Icc lo hi))
    (hlo : x lo N ≤ h) (hhi : h ≤ x hi N) :
    ∃ aStar ∈ Set.Icc lo hi, x aStar N = h ∧
      (∀ k ≤ N, Tube P (x aStar k) (r aStar k)) ∧
      (∀ b ∈ Set.Icc lo hi, x b N = h → b = aStar) := by
  obtain ⟨aStar, haStar, hval, huniq⟩ :=
    shooting_ivt hlohi hcont hmono hlo hhi
  have hfarStar : P.X + (3 * P.A / 2) * (N : ℝ) ≤ x aStar 0 := hfar aStar haStar
  have htubeStar : Tube P (x aStar 0) (r aStar 0) := htube0 aStar haStar
  have hinv := tube_forward_invariance P N (x aStar) (r aStar) (hstep aStar)
    htubeStar hfarStar
  exact ⟨aStar, haStar, hval, fun k hk => (hinv k hk).1, huniq⟩

/-- **Corollary 4.2(3)** (crude forward window): in the scalar tube, any initial
`x 0 ≥ X_* + (3A/2) N` with `(x 0, r 0) ∈ I_*` and scalar one-step hypotheses produces
an orbit in `I_*` for all `0 ≤ k ≤ N`, with `x_N ≥ X_*`, and with exit time `> N`. -/
theorem forward_window_in_tube (P : TubeParams) (N : ℕ) (x r : ℕ → ℝ)
    (hstep : ∀ k, Step P (x k) (r k) (x (k + 1)) (r (k + 1)))
    (htube0 : Tube P (x 0) (r 0))
    (hx0 : P.X + (3 * P.A / 2) * (N : ℝ) ≤ x 0) :
    (∀ k ≤ N, Tube P (x k) (r k) ∧
        x 0 - (3 * P.A / 2) * (k : ℝ) ≤ x k ∧ x k ≤ x 0 - (P.A / 2) * (k : ℝ)) ∧
      P.X ≤ x N ∧ N < exitTime P x r hstep htube0 := by
  have hinv := tube_forward_invariance P N x r hstep htube0 hx0
  refine ⟨hinv, (hinv N le_rfl).1.1, ?_⟩
  exact exitTime_gt_of_far P N x r hstep htube0 hx0

end

end YM.W5B
