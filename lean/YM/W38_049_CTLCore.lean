import Init

namespace YM.W38_049

/-! ## Basic Rat helpers -/

theorem rat_pow_add (x : Rat) (a b : Nat) : x ^ (a + b) = x ^ a * x ^ b := by
  induction b with
  | zero => simp
  | succ b ih =>
      rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih, Rat.mul_assoc]

theorem rat_pow_mul (x : Rat) (a b : Nat) : x ^ (a * b) = (x ^ a) ^ b := by
  induction b with
  | zero => simp
  | succ b ih =>
      rw [Nat.mul_succ, rat_pow_add, ih, Rat.pow_succ]

theorem rat_add_le_add {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d) : a + c ≤ b + d := by
  have h1' : c + a ≤ c + b := (Rat.add_le_add_left (c := c)).mpr h1
  have h2' : c + b ≤ d + b := (Rat.add_le_add_right (c := b)).mpr h2
  calc
    a + c = c + a := Rat.add_comm a c
    _ ≤ c + b := h1'
    _ ≤ d + b := h2'
    _ = b + d := Rat.add_comm d b

theorem rat_pow_le_one {x : Rat} (h0 : 0 ≤ x) (h1 : x ≤ 1) (n : Nat) : x ^ n ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Rat.pow_succ]
      have hxn : 0 ≤ x ^ n := Rat.pow_nonneg h0
      calc
        x ^ n * x ≤ x ^ n * 1 := Rat.mul_le_mul_of_nonneg_left h1 hxn
        _ = x ^ n := Rat.mul_one (x ^ n)
        _ ≤ 1 := ih

theorem rat_pow_step_le {x : Rat} (h0 : 0 ≤ x) (h1 : x ≤ 1) (n : Nat) :
    x ^ (n + 1) ≤ x ^ n := by
  rw [Rat.pow_succ]
  have hn : 0 ≤ x ^ n := Rat.pow_nonneg h0
  calc
    x ^ n * x ≤ x ^ n * 1 := Rat.mul_le_mul_of_nonneg_left h1 hn
    _ = x ^ n := Rat.mul_one (x ^ n)

theorem rat_pow_le_of_le_one {x : Rat} (h0 : 0 ≤ x) (h1 : x ≤ 1)
    {m n : Nat} (hmn : m ≤ n) : x ^ n ≤ x ^ m := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hmn
  clear hmn
  induction d with
  | zero => simp
  | succ d ih =>
      rw [Nat.add_succ]
      exact Rat.le_trans (rat_pow_step_le h0 h1 (m + d)) ih

theorem rat_abs_le_iff {x c : Rat} (hc : 0 ≤ c) :
    x.abs ≤ c ↔ (-c ≤ x ∧ x ≤ c) := by
  unfold Rat.abs
  split
  · constructor
    · intro h; constructor <;> grind
    · intro h; grind
  · constructor
    · intro h; constructor <;> grind
    · intro h; grind

/-! ## Finite spectra, block-spin equivariance, monotonicity, tightness counting -/

def sumRat : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumRat xs

def sumPow : List Rat → Nat → Rat
  | [], _ => 0
  | x :: xs, m => x ^ m + sumPow xs m

theorem sumPow_map_pow (l : List Rat) (L m : Nat) :
    sumPow (l.map (fun x => x ^ L)) m = sumPow l (L * m) := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.map_cons, sumPow]
      rw [← rat_pow_mul x L m, ih]

theorem block_traceAtCutoff (l : List Rat) (L M m : Nat) :
    sumPow (l.map (fun x => x ^ L)) (M * m)
      = sumPow l (L * (M * m)) := by
  rw [sumPow_map_pow]

theorem sumPow_append (l1 l2 : List Rat) (m : Nat) :
    sumPow (l1 ++ l2) m = sumPow l1 m + sumPow l2 m := by
  induction l1 with
  | nil =>
      simp only [List.nil_append, sumPow]
      exact (Rat.zero_add _).symm
  | cons x xs ih =>
      simp only [List.cons_append, sumPow]
      rw [ih, Rat.add_assoc]

theorem sumPow_le_of_le_one (l : List Rat)
    (h : ∀ x ∈ l, 0 ≤ x ∧ x ≤ 1)
    {m n : Nat} (hmn : m ≤ n) : sumPow l n ≤ sumPow l m := by
  induction l with
  | nil => simp [sumPow]
  | cons x xs ih =>
      simp only [sumPow]
      have hx := h x (by simp)
      have hxs : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ 1 :=
        fun y hy => h y (by simp [hy])
      exact rat_add_le_add (rat_pow_le_of_le_one hx.1 hx.2 hmn) (ih hxs)

theorem sumRat_ge_length_mul (l : List Rat) (c : Rat)
    (h : ∀ x ∈ l, c ≤ x) :
    (l.length : Rat) * c ≤ sumRat l := by
  induction l with
  | nil => simp [sumRat]
  | cons x xs ih =>
      simp only [List.length_cons, sumRat]
      have hc := h x (by simp)
      have hxs := ih (fun y hy => h y (by simp [hy]))
      have hcast : ((xs.length + 1 : Nat) : Rat) * c
          = (xs.length : Rat) * c + c := by
        rw [Rat.natCast_add, Rat.add_mul]
        simp
      rw [hcast]
      calc
        (xs.length : Rat) * c + c ≤ sumRat xs + x := rat_add_le_add hxs hc
        _ = x + sumRat xs := Rat.add_comm (sumRat xs) x

theorem atom_count_le (l : List Rat) (C eta : Rat)
    (hge : ∀ x ∈ l, eta ≤ x)
    (hsum : sumRat l ≤ C) :
    (l.length : Rat) * eta ≤ C :=
  Rat.le_trans (sumRat_ge_length_mul l eta hge) hsum

theorem two_atom_unique {a b c d : Rat}
    (h1 : a + b = c + d) (h2 : a^2 + b^2 = c^2 + d^2) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  have hab : a * b = c * d := by grind
  have hfac : (a - c) * (a - d) = 0 := by grind
  rcases Rat.mul_eq_zero.mp hfac with h | h
  · have ha : a = c := by grind
    left
    constructor
    · exact ha
    · grind
  · have ha : a = d := by grind
    right
    constructor
    · exact ha
    · grind

/-! ## Centre parity and Z2 block-spin algebra -/

theorem odd_mul_mod_two (L k : Nat) (hL : L % 2 = 1) :
    (L * k) % 2 = k % 2 := by
  rw [Nat.mul_mod, hL]
  have hk := Nat.mod_two_eq_zero_or_one k
  omega

def paritySign (m : Nat) : Rat := if m % 2 = 0 then 1 else -1

theorem paritySign_odd_mul (L k : Nat) (hL : L % 2 = 1) :
    paritySign (L * k) = paritySign k := by
  unfold paritySign
  rw [odd_mul_mod_two L k hL]

theorem paritySign_odd_mul_left (e L k : Nat) (hL : L % 2 = 1) :
    paritySign (e * (L * k)) = paritySign (e * k) := by
  unfold paritySign
  have h1 : (e * (L * k)) % 2 = (e * k) % 2 := by
    calc
      (e * (L * k)) % 2 = (e % 2) * ((L * k) % 2) % 2 := Nat.mul_mod e (L * k) 2
      _ = (e % 2) * (k % 2) % 2 := by rw [odd_mul_mod_two L k hL]
      _ = (e * k) % 2 := (Nat.mul_mod e k 2).symm
  rw [h1]

theorem z2_block_trace (u : Rat) (L n T : Nat) :
    let rFine := u ^ (L * n)
    let rCoarse := (u ^ (L * L)) ^ n
    rCoarse = rFine ^ L ∧ (1 + rFine ^ (L * T)) = (1 + rCoarse ^ T) := by
  intro rFine rCoarse
  constructor
  · unfold rFine rCoarse
    calc
      (u ^ (L * L)) ^ n = u ^ ((L * L) * n) := (rat_pow_mul u (L * L) n).symm
      _ = u ^ ((L * n) * L) := by
        congr 1
        simp only [Nat.mul_comm, Nat.mul_left_comm]
      _ = (u ^ (L * n)) ^ L := rat_pow_mul u (L * n) L
  · unfold rFine rCoarse
    have hLHS : (u ^ (L * n)) ^ (L * T) = u ^ ((L * n) * (L * T)) :=
      (rat_pow_mul u (L * n) (L * T)).symm
    have hRHS : ((u ^ (L * L)) ^ n) ^ T = u ^ ((L * L) * (n * T)) := by
      rw [← rat_pow_mul (u ^ (L * L)) n T, ← rat_pow_mul u (L * L) (n * T)]
    rw [hLHS, hRHS]
    congr 1
    simp only [Nat.mul_comm, Nat.mul_left_comm]

/-! ## Limits, geometric escape and counterexamples -/

def IsLimit (f : Nat → Rat) (a : Rat) : Prop :=
  ∀ ε : Rat, 0 < ε → ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → (f N - a).abs ≤ ε

theorem rat_exists_nat_ge {x : Rat} (hx : 0 ≤ x) : ∃ n : Nat, x ≤ (n : Rat) := by
  have hge0 : (0 : Rat) ≤ (x.ceil : Rat) := Rat.le_trans hx Rat.le_ceil
  have hcInt : (0 : Int) ≤ x.ceil := Rat.intCast_le_intCast.mp hge0
  refine ⟨x.ceil.toNat, ?_⟩
  have htoNat : (x.ceil.toNat : Int) = x.ceil := Int.toNat_of_nonneg hcInt
  have hcast : ((x.ceil.toNat : Int) : Rat) = (x.ceil : Rat) := by rw [htoNat]
  have h2 : (x.ceil.toNat : Rat) = ((x.ceil.toNat : Int) : Rat) := by
    rw [Rat.intCast_natCast]
  rw [h2, hcast]
  exact Rat.le_ceil

theorem rat_div_le_of_le_mul {a b c : Rat} (hb : 0 < b) (h : a ≤ c * b) :
    a / b ≤ c := by
  have hbne : b ≠ 0 := Rat.ne_of_gt hb
  have hinv : 0 ≤ b⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hb)
  have h1 := Rat.mul_le_mul_of_nonneg_right h hinv
  have h2 : (c * b) * b⁻¹ = c := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel b hbne, Rat.mul_one]
  rw [h2] at h1
  have h3 : a / b = a * b⁻¹ := Rat.div_def a b
  rw [h3]
  exact h1

theorem isLimit_zero_of_abs_le_div (f : Nat → Rat) (C : Rat) (hC : 0 ≤ C)
    (h : ∀ N : Nat, 1 ≤ N → (f N).abs ≤ C / (N : Rat)) :
    IsLimit f 0 := by
  intro ε hε
  have hεinv : 0 ≤ ε⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hε)
  have hR : 0 ≤ C / ε := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hC hεinv
  obtain ⟨n, hn⟩ := rat_exists_nat_ge hR
  refine ⟨max 1 n, ?_⟩
  intro N hN
  have hN1 : 1 ≤ N := Nat.le_trans (Nat.le_max_left 1 n) hN
  have hNn : n ≤ N := Nat.le_trans (Nat.le_max_right 1 n) hN
  have hNpos : 0 < (N : Rat) := Rat.natCast_pos.mpr (by omega)
  have hRle : C / ε ≤ (N : Rat) :=
    Rat.le_trans hn (Rat.natCast_le_natCast.mpr hNn)
  have hCle : C ≤ ε * (N : Rat) := by
    have := Rat.mul_le_mul_of_nonneg_right hRle (Rat.le_of_lt hε)
    have h1 : (C / ε) * ε = C := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel ε (Rat.ne_of_gt hε), Rat.mul_one]
    rw [h1] at this
    rwa [Rat.mul_comm (N : Rat) ε] at this
  have hle : C / (N : Rat) ≤ ε := rat_div_le_of_le_mul hNpos hCle
  have hf := h N hN1
  have h0 : f N - 0 = f N := by grind
  rw [h0]
  exact Rat.le_trans hf hle

def geo (q : Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => geo q n + q ^ n

theorem geo_half_closed (n : Nat) :
    geo (1/2) n = 2 * (1 - (1/2 : Rat)^n) := by
  induction n with
  | zero =>
      simp only [geo, Rat.pow_zero]
      grind
  | succ n ih =>
      simp only [geo, ih, Rat.pow_succ]
      grind

theorem halfPow_le_one (n : Nat) : (1/2 : Rat)^n ≤ 1 :=
  rat_pow_le_one (by grind) (by grind) n

theorem halfPow_nonneg (n : Nat) : 0 ≤ (1/2 : Rat)^n :=
  Rat.pow_nonneg (by grind)

theorem geo_half_nonneg (n : Nat) : 0 ≤ geo (1/2) n := by
  rw [geo_half_closed]
  have h := halfPow_le_one n
  grind

theorem geo_half_le_two (n : Nat) : geo (1/2) n ≤ 2 := by
  rw [geo_half_closed]
  have h := halfPow_nonneg n
  grind

def escTrace (N : Nat) : Rat :=
  if N = 0 then 0 else (1 / (N : Rat)) * geo (1/2) N

theorem escTrace_abs_le (N : Nat) (hN : 1 ≤ N) :
    (escTrace N).abs ≤ 2 / (N : Rat) := by
  have hN0 : N ≠ 0 := by omega
  have hNpos : 0 < (N : Rat) := Rat.natCast_pos.mpr (by omega)
  have hinv : 0 ≤ (N : Rat)⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hNpos)
  have h1N0 : 0 ≤ 1 / (N : Rat) := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg (by grind) hinv
  unfold escTrace
  rw [if_neg hN0]
  have hgeo0 := geo_half_nonneg N
  have hgeo2 := geo_half_le_two N
  have hval0 : 0 ≤ (1 / (N : Rat)) * geo (1/2) N :=
    Rat.mul_nonneg h1N0 hgeo0
  rw [Rat.abs_of_nonneg hval0]
  have h1 : (1 / (N : Rat)) * geo (1/2) N ≤ (1 / (N : Rat)) * 2 :=
    Rat.mul_le_mul_of_nonneg_left hgeo2 h1N0
  have h2 : (1 / (N : Rat)) * 2 = 2 / (N : Rat) := by
    rw [Rat.div_def, Rat.div_def]
    grind
  rw [h2] at h1
  exact h1

theorem escTrace_isLimit : IsLimit escTrace 0 :=
  isLimit_zero_of_abs_le_div escTrace 2 (by grind) escTrace_abs_le

def altTrace (N : Nat) : Rat :=
  if N % 2 = 0 then 1/2 else 1/4

theorem altTrace_not_limit (a : Rat) : ¬ IsLimit altTrace a := by
  intro ha
  obtain ⟨N0, hN0⟩ := ha (1/16) (by grind)
  have heven : (altTrace (2 * N0) - a).abs ≤ 1/16 :=
    hN0 (2 * N0) (by omega)
  have hodd : (altTrace (2 * N0 + 1) - a).abs ≤ 1/16 :=
    hN0 (2 * N0 + 1) (by omega)
  have hve : altTrace (2 * N0) = 1/2 := by
    unfold altTrace
    have h2 : (2 * N0) % 2 = 0 := by omega
    simp [h2]
  have hvo : altTrace (2 * N0 + 1) = 1/4 := by
    unfold altTrace
    have h2 : ¬ (2 * N0 + 1) % 2 = 0 := by omega
    simp [h2]
  rw [hve] at heven
  rw [hvo] at hodd
  have hc : (0 : Rat) ≤ 1/16 := by grind
  have he := (rat_abs_le_iff hc).mp heven
  have ho := (rat_abs_le_iff hc).mp hodd
  grind



/-! ## Tail-loading obstruction: low levels converge but UV/middle block holds mass 1 -/

theorem rat_mul_pow (a b : Rat) (n : Nat) : (a * b) ^ n = a ^ n * b ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, ih]
      grind

def lowLoad (N : Nat) : Rat := geo (1/2) N / 2

def midLoad (N : Nat) : Rat := (2 : Rat)^N * (1/2 : Rat)^N

def tailLoad (N : Nat) : Rat := (1/2 : Rat)^N * (geo (1/2) N / 2)

theorem rat_one_pow (n : Nat) : (1 : Rat)^n = 1 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Rat.pow_succ, ih, Rat.mul_one]

theorem midLoad_eq_one (N : Nat) : midLoad N = 1 := by
  unfold midLoad
  rw [← rat_mul_pow]
  have h : (2 : Rat) * (1/2 : Rat) = 1 := by grind
  rw [h, rat_one_pow]

theorem lowLoad_closed (N : Nat) : lowLoad N = 1 - (1/2 : Rat)^N := by
  unfold lowLoad
  rw [geo_half_closed]
  grind

theorem tailLoad_closed (N : Nat) :
    tailLoad N = (1/2 : Rat)^N * (1 - (1/2 : Rat)^N) := by
  unfold tailLoad
  have h := lowLoad_closed N
  unfold lowLoad at h
  rw [h]

theorem tail_gap_closed (N : Nat) :
    (lowLoad N + midLoad N + tailLoad N) - lowLoad N
      = 1 + (1/2 : Rat)^N * (1 - (1/2 : Rat)^N) := by
  rw [midLoad_eq_one, tailLoad_closed]
  grind

theorem tail_gap_ge_one (N : Nat) :
    1 ≤ (lowLoad N + midLoad N + tailLoad N) - lowLoad N := by
  rw [tail_gap_closed]
  have hq0 := halfPow_nonneg N
  have hq1 := halfPow_le_one N
  have hmul : 0 ≤ (1/2 : Rat)^N * (1 - (1/2 : Rat)^N) :=
    Rat.mul_nonneg hq0 (by grind)
  grind

theorem total_closed (N : Nat) :
    lowLoad N + midLoad N + tailLoad N = 2 - (1/2 : Rat)^N * (1/2 : Rat)^N := by
  rw [midLoad_eq_one, lowLoad_closed, tailLoad_closed]
  grind

/-! ## 2D SU(2) principal-tuning rational level-ratio identity -/

theorem su2_nat_level_identity (k : Nat) :
    (k + 2)^2 - 1 = (k + 1) * (k + 3) := by
  grind

theorem su2_2d_level_ratio (k : Nat) (sigma s : Rat) :
    (2 * sigma * s) * ((((k + 2)^2 - 1 : Nat) : Rat) / 3)
      = (8 * sigma * s / 3) * (((k + 1 : Nat) : Rat) / 2)
          * (((k + 1 : Nat) : Rat) / 2 + 1) := by
  have h := su2_nat_level_identity k
  have hcast : (((k + 2)^2 - 1 : Nat) : Rat) = (((k + 1) * (k + 3) : Nat) : Rat) := by
    rw [h]
  rw [hcast, Rat.natCast_mul]
  grind


/-! ## Limits of the half-power sequence and the tail-loading loads -/

theorem rat_inv_le_inv {a b : Rat} (ha : 0 < a) (hab : a ≤ b) : b⁻¹ ≤ a⁻¹ := by
  have hb : 0 < b := by grind
  have h1 : 1 ≤ a⁻¹ * b := by
    have hstep := Rat.mul_le_mul_of_nonneg_left hab
      (Rat.le_of_lt ((Rat.inv_pos).mpr ha))
    have heq : a⁻¹ * a = 1 := Rat.inv_mul_cancel a (Rat.ne_of_gt ha)
    rwa [heq] at hstep
  have h2 : (1 : Rat) / b ≤ a⁻¹ := rat_div_le_of_le_mul hb h1
  have h3 : (1 : Rat) / b = b⁻¹ := by rw [Rat.div_def, Rat.one_mul]
  rwa [h3] at h2

theorem two_pow_ge_succ (N : Nat) : N + 1 ≤ 2 ^ N := by
  induction N with
  | zero => simp
  | succ N ih =>
      rw [Nat.pow_succ]
      omega

theorem halfPow_le_inv (N : Nat) (hN : 1 ≤ N) :
    (1/2 : Rat)^N ≤ 1 / (N : Rat) := by
  have hmul : (2 : Rat)^N * (1/2 : Rat)^N = 1 := by
    rw [← rat_mul_pow]
    have h2 : (2 : Rat) * (1/2 : Rat) = 1 := by grind
    rw [h2, rat_one_pow]
  have hq : (1/2 : Rat)^N = ((2 : Rat)^N)⁻¹ :=
    (Rat.inv_eq_of_mul_eq_one hmul).symm
  rw [hq]
  have hNpos : 0 < (N : Rat) := Rat.natCast_pos.mpr (by omega)
  have hNle : (N : Rat) ≤ (2 : Rat)^N := by
    have hnat : N ≤ 2 ^ N := Nat.le_trans (Nat.le_succ N) (two_pow_ge_succ N)
    have h1 : (N : Rat) ≤ ((2 ^ N : Nat) : Rat) := Rat.natCast_le_natCast.mpr hnat
    have h2 : ((2 ^ N : Nat) : Rat) = (2 : Rat)^N := by
      rw [Rat.natCast_pow]
      rfl
    rwa [h2] at h1
  have hinv := rat_inv_le_inv hNpos hNle
  have hpowpos : 0 < (2 : Rat)^N := Rat.pow_pos (by grind : (0:Rat) < 2)
  -- hinv : ((2:Rat)^N)⁻¹ ≤ (N:Rat)⁻¹
  have hone : (1 : Rat) / (N : Rat) = (N : Rat)⁻¹ := by rw [Rat.div_def, Rat.one_mul]
  rwa [hone]

theorem isLimit_of_sub_zero {f : Nat → Rat} {a : Rat}
    (h : IsLimit (fun N => f N - a) 0) : IsLimit f a := by
  intro ε hε
  obtain ⟨N0, hN0⟩ := h ε hε
  refine ⟨N0, fun N hN => ?_⟩
  have := hN0 N hN
  have hzero : f N - a - 0 = f N - a := by grind
  rwa [hzero] at this

theorem lowLoad_isLimit : IsLimit lowLoad 1 := by
  apply isLimit_of_sub_zero
  apply isLimit_zero_of_abs_le_div (fun N => lowLoad N - 1) 1 (by grind)
  intro N hN
  have hq0 := halfPow_nonneg N
  have hqle := halfPow_le_inv N hN
  have hlow := lowLoad_closed N
  have hdiff : lowLoad N - 1 = - (1/2 : Rat)^N := by rw [hlow]; grind
  rw [hdiff, Rat.abs_neg, Rat.abs_of_nonneg hq0]
  exact hqle

theorem totalLoad_isLimit :
    IsLimit (fun N => lowLoad N + midLoad N + tailLoad N) 2 := by
  apply isLimit_of_sub_zero
  apply isLimit_zero_of_abs_le_div
    (fun N => lowLoad N + midLoad N + tailLoad N - 2) 1 (by grind)
  intro N hN
  have hq0 := halfPow_nonneg N
  have hq1 := halfPow_le_one N
  have hqle := halfPow_le_inv N hN
  have htot := total_closed N
  have hqsq : (1/2 : Rat)^N * (1/2 : Rat)^N ≤ 1 / (N : Rat) := by
    have h1 : (1/2 : Rat)^N * (1/2 : Rat)^N ≤ (1/2 : Rat)^N * 1 :=
      Rat.mul_le_mul_of_nonneg_left hq1 hq0
    have h2 : (1/2 : Rat)^N * 1 = (1/2 : Rat)^N := Rat.mul_one _
    rw [h2] at h1
    exact Rat.le_trans h1 hqle
  have hdiff : lowLoad N + midLoad N + tailLoad N - 2
      = - ((1/2 : Rat)^N * (1/2 : Rat)^N) := by rw [htot]; grind
  rw [hdiff, Rat.abs_neg, Rat.abs_of_nonneg (Rat.mul_nonneg hq0 hq0)]
  exact hqsq


/-- Fixed atom of the rational escape family at cutoff `N`: weight `2^{-j}/N`
    (so the level escapes as `N -> infinity`). -/
def escAtom (N j : Nat) : Rat :=
  if N = 0 then 0 else (1 / (N : Rat)) * (1/2 : Rat)^j

theorem escAtom_abs_le (N j : Nat) (hN : 1 ≤ N) :
    (escAtom N j).abs ≤ (1/2 : Rat)^j / (N : Rat) := by
  have hN0 : N ≠ 0 := by omega
  have hNpos : 0 < (N : Rat) := Rat.natCast_pos.mpr (by omega)
  have hinv : 0 ≤ (N : Rat)⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hNpos)
  have h1N0 : 0 ≤ 1 / (N : Rat) := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg (by grind) hinv
  have hq0 := halfPow_nonneg j
  unfold escAtom
  rw [if_neg hN0]
  rw [Rat.abs_of_nonneg (Rat.mul_nonneg h1N0 hq0)]
  have h2 : (1 / (N : Rat)) * (1/2 : Rat)^j = (1/2 : Rat)^j / (N : Rat) := by
    rw [Rat.div_def, Rat.div_def]
    grind
  rw [h2]
  exact Rat.le_refl

theorem escAtom_isLimit (j : Nat) :
    IsLimit (fun N => escAtom N j) 0 :=
  isLimit_zero_of_abs_le_div (fun N => escAtom N j) ((1/2 : Rat)^j)
    (halfPow_nonneg j) (fun N hN => escAtom_abs_le N j hN)

end YM.W38_049
