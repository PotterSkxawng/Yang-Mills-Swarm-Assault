import Init

/-!
# Rational and finite algebraic core for the principal-box limit cluster

Self-contained Lean 4 development (`import Init` only; no Mathlib).
It formalises the finite rational cores of:
  * all-L straight-path block-spin power-trace equivariance and composition;
  * finite-list tightness counting and UV-tail monotonicity;
  * two-atom power-sum uniqueness and the exact PTE(4,3) finite-sampling barrier;
  * exact rational floor compatibility and cumulative floor defect along rays;
  * rational threshold certificates (pinning margin, Smith constant identity,
    finite log-2 partial-sum lower bound proving log 2 > 1/8192).

Nothing here is an actual 4D SU(2) Wilson theorem: no real exponentials,
measures, transfer operators, Blaschke/Montel theorems, or Wilson actions
are formalised.  See REPORT.md for the statement-fidelity audit.
-/

namespace YM.W39_037

/-! ## Rational and finite-list helpers -/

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

/-! ## Finite spectra, block-spin equivariance, monotonicity, tightness count -/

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

/-- Coarse-action composition: blocking by `L` then by `M` equals blocking by `L*M`. -/
theorem blockMap_comp (l : List Rat) (L M : Nat) :
    (l.map (fun x => x ^ L)).map (fun x => x ^ M)
      = l.map (fun x => x ^ (L * M)) := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.map_cons]
      rw [ih]
      congr 1
      exact (rat_pow_mul x L M).symm

theorem blockMap_comp_power (l : List Rat) (L M p : Nat) :
    sumPow ((l.map (fun x => x ^ L)).map (fun x => x ^ M)) p
      = sumPow l ((L * M) * p) := by
  rw [blockMap_comp, sumPow_map_pow]

theorem sumPow_append (l1 l2 : List Rat) (m : Nat) :
    sumPow (l1 ++ l2) m = sumPow l1 m + sumPow l2 m := by
  induction l1 with
  | nil =>
      simp only [List.nil_append, sumPow]
      exact (Rat.zero_add _).symm
  | cons x xs ih =>
      simp only [List.cons_append, sumPow]
      rw [ih, Rat.add_assoc]

theorem sumPow_nonneg (l : List Rat) (hl : ∀ x ∈ l, 0 ≤ x) (m : Nat) :
    0 ≤ sumPow l m := by
  induction l with
  | nil => simp [sumPow]
  | cons x xs ih =>
      simp only [sumPow]
      have hx : 0 ≤ x ^ m := Rat.pow_nonneg (hl x (by simp))
      have hxs : 0 ≤ sumPow xs m := ih (fun y hy => hl y (by simp [hy]))
      exact Rat.add_nonneg hx hxs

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

/-- Tightness counting: `K` weights each `>= eta` inside a total `<= C` obey `K*eta <= C`. -/
theorem atom_count_le (l : List Rat) (C eta : Rat)
    (hge : ∀ x ∈ l, eta ≤ x)
    (hsum : sumRat l ≤ C) :
    (l.length : Rat) * eta ≤ C :=
  Rat.le_trans (sumRat_ge_length_mul l eta hge) hsum

/-- Two power sums determine a two-atom rational spectrum up to permutation. -/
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

/-! ## Exact PTE(4,3) finite-sampling barrier -/

def pteA : List Rat := [1/13, 5/13, 8/13, 12/13]
def pteB : List Rat := [2/13, 3/13, 10/13, 11/13]

theorem pteA_weights : ∀ x ∈ pteA, 0 < x ∧ x < 1 := by
  intro x hx
  simp [pteA] at hx
  rcases hx with rfl | rfl | rfl | rfl <;> grind

theorem pteB_weights : ∀ x ∈ pteB, 0 < x ∧ x < 1 := by
  intro x hx
  simp [pteB] at hx
  rcases hx with rfl | rfl | rfl | rfl <;> grind

theorem pteA_sum1 : sumPow pteA 1 = 2 := by
  simp [sumPow, pteA]
  grind

theorem pteB_sum1 : sumPow pteB 1 = 2 := by
  simp [sumPow, pteB]
  grind

theorem pteA_sum2 : sumPow pteA 2 = 18/13 := by
  simp [sumPow, pteA, Rat.pow_succ]
  grind

theorem pteB_sum2 : sumPow pteB 2 = 18/13 := by
  simp [sumPow, pteB, Rat.pow_succ]
  grind

theorem pteA_sum3 : sumPow pteA 3 = 14/13 := by
  simp [sumPow, pteA, Rat.pow_succ]
  grind

theorem pteB_sum3 : sumPow pteB 3 = 14/13 := by
  simp [sumPow, pteB, Rat.pow_succ]
  grind

theorem pte_sum4_diff : sumPow pteA 4 - sumPow pteB 4 = 720/28561 := by
  simp [sumPow, pteA, pteB, Rat.pow_succ]
  grind

/-- Exact finite-sampling barrier: two positive 4-atom rational spectra agree at
moments 1,2,3 and differ at moment 4 by `720/28561`. -/
theorem pte43_collision :
    (∀ m ∈ [1, 2, 3], sumPow pteA m = sumPow pteB m) ∧
      sumPow pteA 4 ≠ sumPow pteB 4 := by
  constructor
  · intro m hm
    simp at hm
    rcases hm with rfl | rfl | rfl
    · rw [pteA_sum1, pteB_sum1]
    · rw [pteA_sum2, pteB_sum2]
    · rw [pteA_sum3, pteB_sum3]
  · intro h
    have hd := pte_sum4_diff
    have hzero : sumPow pteA 4 - sumPow pteB 4 = 0 := by rw [h]; grind
    rw [hd] at hzero
    grind

/-! ## Exact rational floor compatibility and cumulative defect -/

/-- `floor(N*p/q)` for rational principal-box scale `s = p/q`. -/
def floorBox (p q N : Nat) : Nat := (N * p) / q

/-- Single-step exact blocking compatibility: `T_{LN} = L T_N` iff `{N p/q} < 1/L`. -/
theorem floor_step_eq_iff (p q N L : Nat) (hq : 0 < q) :
    floorBox p q (L * N) = L * floorBox p q N ↔ L * ((N * p) % q) < q := by
  unfold floorBox
  have hNp : q * ((N * p) / q) + (N * p) % q = N * p :=
    Nat.div_add_mod (N * p) q
  have hdecomp : L * N * p
      = q * (L * ((N * p) / q)) + L * ((N * p) % q) := by
    calc
      L * N * p = L * (N * p) := by grind
      _ = L * (q * ((N * p) / q) + (N * p) % q) := by rw [hNp]
      _ = q * (L * ((N * p) / q)) + L * ((N * p) % q) := by grind
  constructor
  · intro heq
    have hdm := Nat.div_add_mod (L * N * p) q
    rw [heq] at hdm
    have hrem : L * ((N * p) % q) = (L * N * p) % q := by omega
    rw [hrem]
    exact Nat.mod_lt _ hq
  · intro hlt
    apply Nat.div_eq_of_lt_le
    · rw [Nat.mul_comm (L * ((N * p) / q)) q, hdecomp]
      omega
    · rw [hdecomp]
      have h1 : (L * ((N * p) / q) + 1) * q
          = q * (L * ((N * p) / q)) + q := by grind
      rw [h1]
      omega

/-- Cumulative defect along the ray `N_K = L^K N_0`: `T_{L^K N} - L^K T_N = floor(L^K theta)`. -/
theorem floor_pow_defect (p q N L K : Nat) (hq : 0 < q) :
    floorBox p q (L^K * N)
      = L^K * floorBox p q N + (L^K * ((N * p) % q)) / q := by
  have hNp : q * ((N * p) / q) + (N * p) % q = N * p :=
    Nat.div_add_mod (N * p) q
  have hdecomp : L^K * N * p
      = q * (L^K * ((N * p) / q)) + L^K * ((N * p) % q) := by
    calc
      L^K * N * p = L^K * (N * p) := by grind
      _ = L^K * (q * ((N * p) / q) + (N * p) % q) := by rw [hNp]
      _ = q * (L^K * ((N * p) / q)) + L^K * ((N * p) % q) := by grind
  unfold floorBox
  rw [hdecomp, Nat.add_comm (q * (L^K * ((N * p) / q))) (L^K * ((N * p) % q))]
  rw [Nat.add_mul_div_left (L^K * ((N * p) % q)) (L^K * ((N * p) / q)) hq]
  rw [Nat.add_comm]

theorem two_pow_ge_succ (N : Nat) : N + 1 ≤ 2 ^ N := by
  induction N with
  | zero => simp
  | succ N ih =>
      rw [Nat.pow_succ]
      omega

theorem exists_pow_mul_ge (L R q : Nat) (hL : 2 ≤ L) (hR : 1 ≤ R) :
    ∃ K : Nat, q ≤ L^K * R := by
  refine ⟨q, ?_⟩
  have hpow : q + 1 ≤ L^q := by
    have h1 : 2^q ≤ L^q := Nat.pow_le_pow_left hL q
    exact Nat.le_trans (two_pow_ge_succ q) h1
  have hmul : L^q ≤ L^q * R := Nat.le_mul_of_pos_right (L^q) (by omega : 0 < R)
  omega

/-- All-`K` ray compatibility `T_{L^K N}=L^K T_N` holds for every `K` iff `q | N*p`
(equivalently `N*s` is an integer). -/
theorem floor_all_K_compat (p q N L : Nat) (hq : 0 < q) (hL : 2 ≤ L) :
    (∀ K : Nat, floorBox p q (L^K * N) = L^K * floorBox p q N)
      ↔ (N * p) % q = 0 := by
  unfold floorBox
  constructor
  · intro hall
    rcases Nat.eq_zero_or_pos ((N * p) % q) with h0 | hpos
    · exact h0
    · exfalso
      have hr : 1 ≤ (N * p) % q := hpos
      obtain ⟨K, hK⟩ := exists_pow_mul_ge L ((N * p) % q) q hL hr
      have hdef := floor_pow_defect p q N L K hq
      unfold floorBox at hdef
      have heq := hall K
      have hdivpos : 0 < (L^K * ((N * p) % q)) / q := Nat.div_pos hK hq
      rw [heq] at hdef
      omega
  · intro hmod K
    have hdef := floor_pow_defect p q N L K hq
    unfold floorBox at hdef
    rw [hmod] at hdef
    simpa using hdef

/-- Floor witness from the seed reports: `L=3, N=2, s=7/10` gives `T_6=4 != 3*T_2=3`. -/
theorem floor_witness_3_2_7_10 :
    floorBox 7 10 (3 * 2) ≠ 3 * floorBox 7 10 2 := by decide

/-! ## Rational threshold and consumer-constant certificates -/

def cStar : Rat := 1 / 8192
def smithDStar : Rat := 2 / 137

/-- Exact pinning margin `(32/63)^8/64 < 1/8192 = c`. -/
theorem pinning_margin_lt_cStar : ((32 : Rat) / 63)^8 / 64 < cStar := by
  unfold cStar
  grind

/-- Exact Smith constant identity `C_* D_* = (1708/25)(2/137) = 3416/3425 < 1`. -/
theorem CstarDstar_eq : ((1708 : Rat) / 25) * ((2 : Rat) / 137) = 3416 / 3425 := by
  grind

theorem CstarDstar_lt_one : (3416 : Rat) / 3425 < 1 := by
  grind

theorem cStar_lt_smithDStar : cStar < smithDStar := by
  unfold cStar smithDStar
  grind

/-- Finite partial sums of the `log 2` series `sum_{k=1}^n 1/(k 2^k)`. -/
def log2Partial : Nat → Rat
  | 0 => 0
  | n + 1 => log2Partial n + 1 / (((n + 1 : Nat) : Rat) * (2 : Rat) ^ (n + 1))

theorem log2Partial_one : log2Partial 1 = 1/2 := by
  simp [log2Partial]
  grind

theorem rat_one_div_nonneg {a : Rat} (ha : 0 < a) : 0 ≤ 1 / a := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg (by grind) (Rat.le_of_lt ((Rat.inv_pos).mpr ha))

theorem log2Term_nonneg (n : Nat) :
    0 ≤ 1 / (((n + 1 : Nat) : Rat) * (2 : Rat) ^ (n + 1)) := by
  apply rat_one_div_nonneg
  exact Rat.mul_pos (Rat.natCast_pos.mpr (Nat.succ_pos n)) (Rat.pow_pos (by grind))

theorem log2Partial_mono (n : Nat) : log2Partial n ≤ log2Partial (n + 1) := by
  have h := log2Term_nonneg n
  show log2Partial n ≤ log2Partial n + 1 / (((n + 1 : Nat) : Rat) * (2 : Rat) ^ (n + 1))
  have h' : log2Partial n + 0
      ≤ log2Partial n + 1 / (((n + 1 : Nat) : Rat) * (2 : Rat) ^ (n + 1)) :=
    (Rat.add_le_add_left (c := log2Partial n)).mpr h
  simpa [Rat.add_zero] using h'

theorem log2Partial_ge_half : ∀ n : Nat, 1 ≤ n → (1/2 : Rat) ≤ log2Partial n := by
  intro n
  induction n with
  | zero => intro h; omega
  | succ n ih =>
      intro hn
      cases n with
      | zero => simp [log2Partial_one]
      | succ m =>
          have hprev : 1 ≤ m + 1 := by omega
          have h1 : (1/2 : Rat) ≤ log2Partial (m + 1) := ih hprev
          have h2 : log2Partial (m + 1) ≤ log2Partial (m + 1 + 1) :=
            log2Partial_mono (m + 1)
          exact Rat.le_trans h1 h2

/-- Rational finite-series certificate of the zero-mode floor `log 2 > c = 1/8192`. -/
theorem log2_gt_cStar (n : Nat) (hn : 1 ≤ n) : cStar < log2Partial n := by
  have h := log2Partial_ge_half n hn
  unfold cStar
  grind

end YM.W39_037
