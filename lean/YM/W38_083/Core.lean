import Init

/-!
# YM.W38_083.Core - rational/finite core of campaign C05
(Zero-free to B°/tuned-box criterion: multiplicity gap and adaptive truncation)

Pure Lean 4 Init, kernel-checked; Mathlib not imported.  No placeholder
declarations; only standard Lean axioms appear in `AxiomAudit.lean`.
All statements are exact rational algebra or finite identities.  They do not
prove any estimate about the actual 4D SU(2) Wilson measure.

Main groups:
* `B_holds` threshold predicate, `lsum` finite spectral sums, sharp
  multiplicity bounds (fixed-d threshold, fixed-epsilon refutation);
* the equal-multiplicity symmetric stochastic matrix `T_3(r)` as an explicit
  vector map with exact trace formula `Tr T_3(r)^N = 1 + 2 r^N`;
* the deficit / effective-multiplicity identity `S = q1 * (S / q1)`;
* the negative-eigenvalue 2x2 matrix positivity certificate;
* exact inherited rational identities and the geometric tail majorant core.
-/

namespace YM.W38_083

/-! ## 1. Threshold predicate, list sums, and multiplicity bounds -/

/-- `B°` in log-free rational form: the excited-trace sum at most `δ`. -/
def B_holds (delta S : Rat) : Prop := S ≤ delta

/-- Finite sum of a list of rationals. -/
def lsum : List Rat → Rat
  | [] => 0
  | a :: t => a + lsum t

theorem lsum_nonneg : ∀ {l : List Rat}, (∀ x ∈ l, 0 ≤ x) → 0 ≤ lsum l
  | [], _ => by simp [lsum]
  | a :: t, h => by
      have ha : 0 ≤ a := h a (by simp)
      have ht : 0 ≤ lsum t := lsum_nonneg (fun x hx => h x (by simp [hx]))
      simp only [lsum]
      exact Rat.add_nonneg ha ht

theorem lsum_le_length_mul :
    ∀ (l : List Rat) (q : Rat), (∀ x ∈ l, x ≤ q) → lsum l ≤ ((l.length : Nat) : Rat) * q
  | [], q, _ => by simp [lsum]
  | a :: t, q, h => by
      have ha : a ≤ q := h a (by simp)
      have ht : lsum t ≤ ((t.length : Nat) : Rat) * q :=
        lsum_le_length_mul t q (fun x hx => h x (by simp [hx]))
      have hcast : ((List.length (a :: t) : Nat) : Rat) = ((t.length : Nat) : Rat) + 1 := by
        simp
      rw [hcast]
      have hadd1 : a + lsum t ≤ q + lsum t := (Rat.add_le_add_right).mpr ha
      have hadd2 : q + lsum t ≤ q + ((t.length : Nat) : Rat) * q :=
        (Rat.add_le_add_left).mpr ht
      have hle : a + lsum t ≤ q + ((t.length : Nat) : Rat) * q :=
        Rat.le_trans hadd1 hadd2
      have hEq : q + ((t.length : Nat) : Rat) * q
          = (((t.length : Nat) : Rat) + 1) * q := by grind
      rw [← hEq]
      exact hle

theorem lsum_replicate (m : Nat) (q : Rat) :
    lsum (List.replicate m q) = ((m : Nat) : Rat) * q := by
  induction m with
  | zero => simp [lsum]
  | succ m ih =>
      rw [List.replicate_succ, lsum, ih]
      have hcast : (((m + 1 : Nat) : Rat)) = ((m : Nat) : Rat) + 1 := by simp
      rw [hcast, Rat.add_mul, Rat.one_mul]
      grind

/-- Sharp finite-multiplicity bound: `m` excited states with edge `q` have
excited sum at most `m*q`; equality is attained by equal weights. -/
theorem multiplicity_sharp (delta : Rat) (m : Nat) (q : Rat) :
    (∀ l : List Rat, l.length = m → (∀ x ∈ l, x ≤ q) → B_holds delta (lsum l))
      ↔ ((m : Nat) : Rat) * q ≤ delta := by
  constructor
  · intro h
    have hl : (List.replicate m q).length = m := by simp
    have hmem : ∀ x ∈ List.replicate m q, x ≤ q := by
      intro x hx
      rw [List.eq_of_mem_replicate hx]
      exact Rat.le_refl
    have h1 := h (List.replicate m q) hl hmem
    rwa [lsum_replicate] at h1
  · intro hm l hl hle
    have hle' : lsum l ≤ ((l.length : Nat) : Rat) * q := lsum_le_length_mul l q hle
    rw [hl] at hle'
    exact Rat.le_trans hle' hm

/-- Failure witness at the sharp boundary: if `m*q > delta`, the equal-spectrum
list violates `B°`. -/
theorem multiplicity_fails (delta : Rat) (m : Nat) (q : Rat)
    (h : delta < ((m : Nat) : Rat) * q) :
    ¬ B_holds delta (lsum (List.replicate m q)) := by
  unfold B_holds
  rw [lsum_replicate]
  exact fun hle => Rat.not_le.mpr h hle

/-- Fixed-`ε` refutation in log-free rational form.  For `δ>0`, `e>1`,
and an integer `m > e`, the `m`-state equal spectrum at edge `q = δ/e`
satisfies the edge criterion with multiplicative margin `e` (log margin
`log e`) yet fails `B°` because `m δ/e > δ`. -/
theorem fixed_eps_refutation (delta e : Rat) (hdelta : 0 < delta)
    (he : 1 < e) (m : Nat) (hm : e < (m : Nat)) :
    ¬ B_holds delta (((m : Nat) : Rat) * (delta / e)) := by
  unfold B_holds
  have hepos : 0 < e := by grind
  have hratio : (1 : Rat) < ((m : Nat) : Rat) / e := by
    rw [Rat.lt_div_iff hepos]
    grind
  have hd : delta * 1 < delta * (((m : Nat) : Rat) / e) :=
    Rat.mul_lt_mul_of_pos_left hratio hdelta
  have heq : delta * (((m : Nat) : Rat) / e) = ((m : Nat) : Rat) * (delta / e) := by
    grind
  rw [Rat.mul_one] at hd
  rw [heq] at hd
  exact fun hle => Rat.not_le.mpr hd hle

/-- Two-state exact threshold (`m=1`): no gap between the edge condition and
`B°`; the boundary `q = delta` gives exact equality. -/
theorem two_state_iff (delta q : Rat) :
    B_holds delta q ↔ q ≤ delta := Iff.rfl

/-! ## 2. Effective multiplicity / deficit identity -/

/-- Exact deficit identity in log-free form.  With `q1>0` the edge weight and
`S` the full excited sum, the effective multiplicity is `M = S/q1` and
`B° ⇔ q1 * M ≤ δ`. -/
theorem deficit_identity (delta q1 S : Rat) (hq1 : q1 ≠ 0) :
    B_holds delta S ↔ q1 * (S / q1) ≤ delta := by
  unfold B_holds
  have hmul : q1 * (S / q1) = S := by
    rw [Rat.mul_comm]
    exact Rat.div_mul_cancel hq1
  rw [hmul]

/-- If the edge weight is `q1 = delta/e` (edge exponent `a_* + log e`), then
`B°` is exactly `M_eff ≤ e` for the effective multiplicity `M_eff = S/q1`. -/
theorem deficit_scaled (delta e S : Rat) (hdelta : 0 < delta) (he : 0 < e) :
    B_holds delta S ↔ S / (delta / e) ≤ e := by
  unfold B_holds
  have hqpos : 0 < delta / e := by
    rw [Rat.div_def]
    exact Rat.mul_pos hdelta (Rat.inv_pos.mpr he)
  have hqne : delta / e ≠ 0 := Rat.ne_of_gt hqpos
  have hL : (delta / e) * (S / (delta / e)) = S := by
    rw [Rat.mul_comm]
    exact Rat.div_mul_cancel hqne
  have hR : (delta / e) * e = delta := by
    rw [Rat.div_def, Rat.mul_assoc, Rat.mul_comm e⁻¹ e, Rat.mul_inv_cancel e (Rat.ne_of_gt he),
      Rat.mul_one]
  constructor
  · intro hS
    have hmul : (delta / e) * (S / (delta / e)) ≤ (delta / e) * e := by
      rw [hL, hR]
      exact hS
    exact Rat.le_of_mul_le_mul_left hmul hqpos
  · intro hM
    have hmul : (delta / e) * (S / (delta / e)) ≤ (delta / e) * e :=
      Rat.mul_le_mul_of_nonneg_left hM (Rat.le_of_lt hqpos)
    rw [hL, hR] at hmul
    exact hmul

/-! ## 3. Inherited exact rational identities -/

/-- Exact `Lemma 35` endpoint from the v4/Smith trace chain. -/
theorem lemma35_exact :
    (2 : Rat) * (1 / 8192) - 3 * (1 / 8192) ^ 2 - 1 / 4097
      = 4093 / 274945015808 := by
  grind

theorem lemma35_pos :
    (0 : Rat) < (2 : Rat) * (1 / 8192) - 3 * (1 / 8192) ^ 2 - 1 / 4097 := by
  rw [lemma35_exact]
  grind

/-- Exact rational arithmetic of the negative-eigenvalue 2x2 matrix
`T = [[1/10,1],[2,1/10]]`: `T^2` is entrywise positive. -/
structure Mat2 where
  a00 : Rat
  a01 : Rat
  a10 : Rat
  a11 : Rat

def mat2mul (A B : Mat2) : Mat2 :=
  { a00 := A.a00 * B.a00 + A.a01 * B.a10
    a01 := A.a00 * B.a01 + A.a01 * B.a11
    a10 := A.a10 * B.a00 + A.a11 * B.a10
    a11 := A.a10 * B.a01 + A.a11 * B.a11 }

def negEigMat : Mat2 := { a00 := 1/10, a01 := 1, a10 := 2, a11 := 1/10 }

theorem negEigMat_sq :
    mat2mul negEigMat negEigMat
      = { a00 := 201/100, a01 := 1/5, a10 := 2/5, a11 := 201/100 } := by
  simp only [mat2mul, negEigMat]
  congr 1 <;> grind

theorem negEigMat_sq_positive :
    (0 : Rat) < (mat2mul negEigMat negEigMat).a00 ∧
    (0 : Rat) < (mat2mul negEigMat negEigMat).a01 ∧
    (0 : Rat) < (mat2mul negEigMat negEigMat).a10 ∧
    (0 : Rat) < (mat2mul negEigMat negEigMat).a11 := by
  rw [negEigMat_sq]
  grind

/-! ## 4. Equal-multiplicity matrix `T_3(r)` and exact trace formula -/

structure Vec3 where
  x0 : Rat
  x1 : Rat
  x2 : Rat

def mean3 (v : Vec3) : Rat := (v.x0 + v.x1 + v.x2) / 3

/-- `T_3(r) v = r v + (1-r) mean(v) (1,1,1)`; matrix entries are
`r + (1-r)/3` on the diagonal and `(1-r)/3` off-diagonal (symmetric,
strictly positive, stochastic for `0<r<1`). -/
def T3 (r : Rat) (v : Vec3) : Vec3 :=
  { x0 := r * v.x0 + (1 - r) * mean3 v
    x1 := r * v.x1 + (1 - r) * mean3 v
    x2 := r * v.x2 + (1 - r) * mean3 v }

def T3pow (r : Rat) : Nat → Vec3 → Vec3
  | 0, v => v
  | N + 1, v => T3 r (T3pow r N v)

theorem mean3_T3 (r : Rat) (v : Vec3) : mean3 (T3 r v) = mean3 v := by
  simp only [mean3, T3]
  grind

theorem T3pow_mean (r : Rat) (N : Nat) (v : Vec3) : mean3 (T3pow r N v) = mean3 v := by
  induction N generalizing v with
  | zero => rfl
  | succ N ih =>
      simp only [T3pow]
      rw [mean3_T3, ih]

theorem T3pow_formula (r : Rat) :
    ∀ (N : Nat) (v : Vec3),
      T3pow r N v
        = { x0 := r ^ N * v.x0 + (1 - r ^ N) * mean3 v
            x1 := r ^ N * v.x1 + (1 - r ^ N) * mean3 v
            x2 := r ^ N * v.x2 + (1 - r ^ N) * mean3 v } := by
  intro N
  induction N with
  | zero =>
      intro v
      simp only [T3pow, Rat.pow_zero, mean3]
      cases v with
      | mk a b c =>
          simp only
          grind
  | succ N ih =>
      intro v
      simp only [T3pow, T3]
      rw [ih v]
      simp only [mean3]
      rw [Rat.pow_succ]
      grind

def e0 : Vec3 := { x0 := 1, x1 := 0, x2 := 0 }
def e1 : Vec3 := { x0 := 0, x1 := 1, x2 := 0 }
def e2 : Vec3 := { x0 := 0, x1 := 0, x2 := 1 }

def traceT3 (r : Rat) (N : Nat) : Rat :=
  (T3pow r N e0).x0 + (T3pow r N e1).x1 + (T3pow r N e2).x2

/-- Exact trace formula for the equal-multiplicity 3-state family:
`Tr T_3(r)^N = 1 + 2 r^N`. -/
theorem traceT3_formula (r : Rat) (N : Nat) :
    traceT3 r N = 1 + 2 * r ^ N := by
  unfold traceT3
  rw [T3pow_formula, T3pow_formula, T3pow_formula]
  simp only [e0, e1, e2, mean3]
  grind

/-- At `r^N = q`, the excited sum is `2 q`; `B°` is exactly `2 q ≤ δ`. -/
theorem traceT3_B_iff (delta r : Rat) (N : Nat) :
    B_holds delta (traceT3 r N - 1) ↔ 2 * r ^ N ≤ delta := by
  unfold B_holds
  rw [traceT3_formula]
  grind

/-! ## 5. Geometric tail majorant core (adaptive truncation, C06 bridge) -/

def geom (q : Rat) : Nat → Rat
  | 0 => 1
  | n + 1 => geom q n * q

def geomSum (q : Rat) (J : Nat) : Rat :=
  match J with
  | 0 => 0
  | J + 1 => geomSum q J + geom q J

theorem geom_pow (q : Rat) : ∀ n : Nat, geom q n = q ^ n
  | 0 => by simp [geom]
  | n + 1 => by
      simp only [geom]
      rw [geom_pow q n, Rat.pow_succ]

theorem geomSum_step (q : Rat) (J : Nat) :
    geomSum q (J + 1) = geomSum q J + q ^ J := by
  simp only [geomSum, geom_pow]

theorem geomSum_mul (q : Rat) (J : Nat) :
    (1 - q) * geomSum q J = 1 - q ^ J := by
  induction J with
  | zero =>
      simp only [geomSum, Rat.pow_zero]
      grind
  | succ J ih =>
      rw [geomSum_step, Rat.mul_add, ih, Rat.pow_succ]
      grind

theorem geomSum_le_inv (q : Rat) (hq0 : 0 ≤ q) (hq1 : q < 1) (J : Nat) :
    geomSum q J ≤ 1 / (1 - q) := by
  have hpos : 0 < 1 - q := by grind
  have hpow : (0 : Rat) ≤ q ^ J := Rat.pow_nonneg hq0
  have hnum : 1 - q ^ J ≤ 1 := by grind
  have hmul : (1 - q) * geomSum q J ≤ (1 - q) * (1 / (1 - q)) := by
    rw [geomSum_mul]
    have hq : (1 - q) * (1 / (1 - q)) = 1 := by
      rw [Rat.mul_comm]
      exact Rat.div_mul_cancel (Rat.ne_of_gt hpos)
    rw [hq]
    exact hnum
  exact Rat.le_of_mul_le_mul_left hmul hpos

/-- Adaptive-truncation consumption interface (C06 bridge): if the true
excited trace `S_true` is enclosed by `[S_trunc - tau, S_trunc + tau]`, then
`S_trunc + tau <= delta` certifies `B°` and `delta < S_trunc - tau` certifies
its failure. -/
theorem truncation_sandwich (delta tau S_trunc S_true : Rat)
    (hlo : S_trunc - tau ≤ S_true) (hhi : S_true ≤ S_trunc + tau) :
    (S_trunc + tau ≤ delta → B_holds delta S_true) ∧
    (delta < S_trunc - tau → ¬ B_holds delta S_true) := by
  constructor
  · intro h
    exact Rat.le_trans hhi h
  · intro h hle
    exact Rat.not_le.mpr h (Rat.le_trans hlo hle)

/-- Finite geometric tail sum `∑_{j<J} q^j` bounded by `1/(1-q)`; scalar core
behind the C06 geometric tail majorants. -/
theorem adaptive_geom_tail (q : Rat) (hq0 : 0 ≤ q) (hq1 : q < 1) :
    ∀ J : Nat, geomSum q J ≤ 1 / (1 - q) :=
  fun J => geomSum_le_inv q hq0 hq1 J

end YM.W38_083
