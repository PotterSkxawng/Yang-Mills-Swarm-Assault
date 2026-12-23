import Init

/-!
# YM.W38E100.TruncationCore

Self-contained rational finite core for the report-100 certified truncation engine.
No Mathlib, no `sorry`, no `axiom`, no `native_decide`.

Machine-checked content:
* sharp rational Cauchy--Schwarz via the Lagrange increment identity;
* attainment at the tail vector (exact additive operator norm);
* the finite geometric-series identity and majorant step.
-/

namespace YM.W38E100

/-- Bilinear pairing of two rational lists (stops at the shorter list). -/
def dot : List Rat → List Rat → Rat
  | [], _ => 0
  | _, [] => 0
  | a :: as, b :: bs => a * b + dot as bs

/-- Squared Euclidean norm `dot l l`. -/
def nrm (l : List Rat) : Rat := dot l l

/-- Sum of squared cross products `Σ_i (b l_i - a m_i)^2`. -/
def crossSq : List Rat → List Rat → Rat → Rat → Rat
  | [], _, _, _ => 0
  | _, [], _, _ => 0
  | c :: cs, d :: ds, a, b => (b * c - a * d) ^ 2 + crossSq cs ds a b

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem crossSq_nonneg : ∀ (l m : List Rat) (a b : Rat),
    l.length = m.length → 0 ≤ crossSq l m a b
  | [], [], _, _, _ => by unfold crossSq; exact Rat.le_refl
  | [], _ :: _, _, _, h => by simp at h
  | _ :: _, [], _, _, h => by simp at h
  | c :: cs, d :: ds, a, b, h => by
      have ih := crossSq_nonneg cs ds a b (by simpa using h)
      have h1 := rat_sq_nonneg (b * c - a * d)
      unfold crossSq
      exact Rat.add_nonneg h1 ih

theorem dot_cons (a b : Rat) (as bs : List Rat) :
    dot (a :: as) (b :: bs) = a * b + dot as bs := rfl

theorem nrm_cons (a : Rat) (as : List Rat) :
    nrm (a :: as) = a ^ 2 + nrm as := by
  unfold nrm
  rw [dot_cons]
  have h2 : a ^ 2 = a * a := by rw [Rat.pow_succ]; simp
  rw [h2]

theorem crossSq_eq : ∀ (l m : List Rat) (a b : Rat),
    l.length = m.length →
    crossSq l m a b = b ^ 2 * nrm l + a ^ 2 * nrm m - 2 * a * b * dot l m
  | [], [], _, _, _ => by unfold crossSq nrm dot; grind
  | [], _ :: _, _, _, h => by simp at h
  | _ :: _, [], _, _, h => by simp at h
  | c :: cs, d :: ds, a, b, h => by
      have ih := crossSq_eq cs ds a b (by simpa using h)
      unfold crossSq
      rw [ih, nrm_cons, nrm_cons, dot_cons]
      grind

theorem lagrange_step (a b A B D : Rat) :
    (a ^ 2 + A) * (b ^ 2 + B) - (a * b + D) ^ 2
      = (A * B - D ^ 2) + (b ^ 2 * A + a ^ 2 * B - 2 * a * b * D) := by
  grind

/-- **Sharp rational Cauchy--Schwarz inequality** for equal-length lists. -/
theorem cauchy_schwarz_sq : ∀ (l m : List Rat),
    l.length = m.length → (dot l m) ^ 2 ≤ nrm l * nrm m
  | [], [], _ => by
      simp [dot, nrm]
      have h : (0 : Rat) ^ 2 = 0 := by rw [Rat.pow_succ]; simp
      rw [h]; exact Rat.le_refl
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
  | a :: as, b :: bs, h => by
      have hlen : as.length = bs.length := by simpa using h
      have ih : (dot as bs) ^ 2 ≤ nrm as * nrm bs := cauchy_schwarz_sq as bs hlen
      have hcross_nonneg : 0 ≤ crossSq as bs a b := crossSq_nonneg as bs a b hlen
      have hcross_eq :
          crossSq as bs a b = b ^ 2 * nrm as + a ^ 2 * nrm bs - 2 * a * b * dot as bs :=
        crossSq_eq as bs a b hlen
      have hdiff : nrm (a :: as) * nrm (b :: bs) - (dot (a :: as) (b :: bs)) ^ 2
          = (nrm as * nrm bs - (dot as bs) ^ 2) + crossSq as bs a b := by
        rw [nrm_cons, nrm_cons, dot_cons, hcross_eq, lagrange_step]
      have htail : 0 ≤ nrm as * nrm bs - (dot as bs) ^ 2 := by grind
      have hsum : 0 ≤ (nrm as * nrm bs - (dot as bs) ^ 2) + crossSq as bs a b :=
        Rat.add_nonneg htail hcross_nonneg
      have hprod : 0 ≤ nrm (a :: as) * nrm (b :: bs) - (dot (a :: as) (b :: bs)) ^ 2 := by
        rw [hdiff]; exact hsum
      grind

/-- Additive tail inequality `|Σ c_i f_i|^2 ≤ (Σ c_i^2)(Σ f_i^2)`. -/
theorem additive_tail_bound (c f : List Rat) (h : c.length = f.length) :
    (dot c f) ^ 2 ≤ nrm c * nrm f :=
  cauchy_schwarz_sq c f h

theorem dot_self : ∀ l : List Rat, dot l l = nrm l
  | [] => rfl
  | a :: as => by
      rw [dot_cons, nrm_cons]
      have ih := dot_self as
      have h2 : a * a = a ^ 2 := by rw [Rat.pow_succ]; simp
      rw [h2, ih]

/-- Attainment: the additive bound is an equality at `f = c`. -/
theorem cauchy_schwarz_attained (c : List Rat) :
    (dot c c) ^ 2 = nrm c * nrm c := by
  rw [dot_self c, Rat.pow_succ]
  simp

theorem additive_tail_constant_exact (c f : List Rat) (h : c.length = f.length) :
    (dot c f) ^ 2 ≤ nrm c * nrm f ∧ (dot c c) ^ 2 = nrm c * nrm c :=
  ⟨cauchy_schwarz_sq c f h, cauchy_schwarz_attained c⟩

/-- `geom q n = Σ_{j=0}^{n-1} q^j`. -/
def geom (q : Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => geom q n + q ^ n

theorem geom_identity (q : Rat) : ∀ n : Nat,
    (1 - q) * geom q n = 1 - q ^ n
  | 0 => by unfold geom; grind
  | n + 1 => by
      have ih := geom_identity q n
      rw [geom, Rat.mul_add, ih, Rat.pow_succ]
      grind

theorem rat_pow_nonneg {q : Rat} (hq : 0 ≤ q) : ∀ n : Nat, 0 ≤ q ^ n
  | 0 => by grind
  | n + 1 => by rw [Rat.pow_succ]; exact Rat.mul_nonneg (rat_pow_nonneg hq n) hq

theorem geom_nonneg {q : Rat} (hq : 0 ≤ q) : ∀ n : Nat, 0 ≤ geom q n
  | 0 => by simp [geom]
  | n + 1 => by
      rw [geom]
      exact Rat.add_nonneg (geom_nonneg hq n) (rat_pow_nonneg hq n)

/-- Finite geometric majorant step: `(1-q) Σ_{j<n} q^j ≤ 1` for `0 ≤ q`. -/
theorem geom_majorant_step {q : Rat} (hq0 : 0 ≤ q) (n : Nat) :
    (1 - q) * geom q n ≤ 1 := by
  rw [geom_identity q n]
  have hp := rat_pow_nonneg hq0 n
  grind

end YM.W38E100
