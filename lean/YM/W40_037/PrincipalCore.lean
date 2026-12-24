import Init

/-!
# report-037 rational and finite algebraic core for the principal-box limit cluster

Self-contained Lean 4 development (`import Init` only; no Mathlib), written for
Campaign C02 in report.  Compared with the report core, this file adds:
  * sector-labelled finite spectra: label-preserving block-spin power traces
    and all-L composition;
  * general-P floor defect `T_{P N} = P T_N + floor(P r / q)` and the
    variable-block chain criterion `exactChain Ls ↔ (prod Ls) * r < q`;
  * eventual incremental exactness along a fixed block factor `L`:
    `eventual ↔ ∃ k, q ∣ L^k * (N p)`, and the coprime `L`-smooth form
    `eventual ↔ ∃ k, q ∣ L^k`;
  * the certified erratum witness `L=6, s=1/2, N_0=1`: eventual exactness
    starts at `K=1`, while `2 ∤ 6^0`, `2 ∣ 6^1` and `2` is not a power of `6`;
  * tightness counting, two-atom uniqueness, the PTE(4,3) sampling barrier;
  * rational threshold/consumer constants, finite log-2 partial sums, and a
    conditional exact-square separation of the 2D Z2/SU(2) thresholds.

Nothing here is an actual 4D SU(2) Wilson theorem: no real exponentials,
measures, transfer operators, Blaschke/Montel theorems, or Wilson actions are
formalised.  See REPORT.md for the statement-fidelity audit.
-/

namespace YM.W40_037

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

theorem rat_lt_trans {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c := by grind

theorem rat_lt_of_le_of_lt {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c := by grind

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

/-! ## Finite spectra, tightness, two-atom uniqueness, PTE(4,3) -/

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
      = sumPow l (L * M * p) := by
  rw [blockMap_comp, sumPow_map_pow, Nat.mul_assoc]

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

/-! ## Sector-labelled finite spectra: label-preserving all-L block-spin core -/

/-- Weights of one sector label `e` in a finite list of `(label, weight)` pairs. -/
def sectorWeights (e : Nat) : List (Nat × Rat) → List Rat
  | [] => []
  | p :: ps => if p.1 = e then p.2 :: sectorWeights e ps else sectorWeights e ps

def sumPowSector (e : Nat) (l : List (Nat × Rat)) (m : Nat) : Rat :=
  sumPow (sectorWeights e l) m

/-- Blocking by `L` raises every weight to power `L` and keeps the sector label. -/
def blockList (L : Nat) (l : List (Nat × Rat)) : List (Nat × Rat) :=
  l.map (fun p => (p.1, p.2 ^ L))

theorem sectorWeights_blockList (e L : Nat) (l : List (Nat × Rat)) :
    sectorWeights e (blockList L l)
      = (sectorWeights e l).map (fun x => x ^ L) := by
  induction l with
  | nil => rfl
  | cons p ps ih =>
      rcases p with ⟨k, x⟩
      have ih' : sectorWeights e (List.map (fun p => (p.1, p.2 ^ L)) ps)
          = List.map (fun x => x ^ L) (sectorWeights e ps) := by
        simpa only [blockList] using ih
      simp only [blockList, List.map_cons, sectorWeights]
      by_cases h : k = e
      · simp only [h, ite_true, List.map_cons]
        rw [ih']
      · simp only [h, ite_false]
        exact ih'

/-- Exact sectorwise power-trace identity for straight-path blocking by any `L`. -/
theorem sector_trace_block (e L m : Nat) (l : List (Nat × Rat)) :
    sumPowSector e (blockList L l) m = sumPowSector e l (L * m) := by
  unfold sumPowSector
  rw [sectorWeights_blockList, sumPow_map_pow]

/-- Blocking by `M` after `L` equals blocking by `L*M`, including sector labels. -/
theorem blockList_comp (L M : Nat) (l : List (Nat × Rat)) :
    blockList M (blockList L l) = blockList (L * M) l := by
  induction l with
  | nil => rfl
  | cons p ps ih =>
      rcases p with ⟨k, x⟩
      unfold blockList at ih ⊢
      simp only [List.map_cons]
      rw [ih, rat_pow_mul]

theorem sector_trace_block_comp (e L M m : Nat) (l : List (Nat × Rat)) :
    sumPowSector e (blockList M (blockList L l)) m
      = sumPowSector e l (L * M * m) := by
  rw [blockList_comp, sector_trace_block]

theorem blockList_label_preserved (L : Nat) (l : List (Nat × Rat))
    {k : Nat} {x : Rat} (h : (k, x) ∈ l) :
    ∃ y : Rat, (k, y) ∈ blockList L l := by
  refine ⟨x ^ L, ?_⟩
  unfold blockList
  exact List.mem_map.mpr ⟨(k, x), h, rfl⟩

/-! ## Exact floor compatibility, variable-block chains, and eventual exactness -/

/-- `floor(N*p/q)` for rational principal-box scale `s = p/q`. -/
def floorBox (p q N : Nat) : Nat := (N * p) / q

/-- General-`P` floor defect: `T_{P N} = P T_N + floor(P r / q)` with `r = (N p) mod q`. -/
theorem floor_mul_defect (p q P N : Nat) (hq : 0 < q) :
    floorBox p q (P * N) = P * floorBox p q N + (P * ((N * p) % q)) / q := by
  have hNp : q * ((N * p) / q) + (N * p) % q = N * p :=
    Nat.div_add_mod (N * p) q
  have hdecomp : P * N * p
      = q * (P * ((N * p) / q)) + P * ((N * p) % q) := by
    calc
      P * N * p = P * (N * p) := by grind
      _ = P * (q * ((N * p) / q) + (N * p) % q) := by rw [hNp]
      _ = q * (P * ((N * p) / q)) + P * ((N * p) % q) := by grind
  unfold floorBox
  rw [hdecomp, Nat.add_comm (q * (P * ((N * p) / q))) (P * ((N * p) % q))]
  rw [Nat.add_mul_div_left (P * ((N * p) % q)) (P * ((N * p) / q)) hq]
  rw [Nat.add_comm]

/-- General-`P` exact blocking criterion: `T_{P N} = P T_N ↔ P * ((N p) mod q) < q`. -/
theorem floor_mul_eq_iff (p q P N : Nat) (hq : 0 < q) :
    floorBox p q (P * N) = P * floorBox p q N ↔ P * ((N * p) % q) < q := by
  have hdef := floor_mul_defect p q P N hq
  constructor
  · intro heq
    rw [heq] at hdef
    by_cases hlt : P * ((N * p) % q) < q
    · exact hlt
    · exfalso
      have hge : q ≤ P * ((N * p) % q) := Nat.le_of_not_lt hlt
      have hpos : 0 < (P * ((N * p) % q)) / q := Nat.div_pos hge hq
      omega
  · intro hlt
    have hzero : (P * ((N * p) % q)) / q = 0 := Nat.div_eq_of_lt hlt
    rw [hdef, hzero, Nat.add_zero]

/-- Single-step block `L`: `T_{L N} = L T_N ↔ L * ((N p) mod q) < q`. -/
theorem floor_step_eq_iff (p q N L : Nat) (hq : 0 < q) :
    floorBox p q (L * N) = L * floorBox p q N ↔ L * ((N * p) % q) < q :=
  floor_mul_eq_iff p q L N hq

/-- Cumulative defect along a power ray `P = L^K`. -/
theorem floor_pow_defect (p q N L K : Nat) (hq : 0 < q) :
    floorBox p q (L^K * N)
      = L^K * floorBox p q N + (L^K * ((N * p) % q)) / q :=
  floor_mul_defect p q (L^K) N hq

theorem floor_witness_3_2_7_10 :
    floorBox 7 10 (3 * 2) ≠ 3 * floorBox 7 10 2 := by decide

/-- Strictness of the criterion: `P r = q` already fails (boundary witness). -/
theorem floor_boundary_witness :
    floorBox 1 2 (2 * 1) ≠ 2 * floorBox 1 2 1 := by decide

def blockProd : List Nat → Nat
  | [] => 1
  | L :: ls => L * blockProd ls

/-- `exactChain p q N Ls` says every consecutive variable-block step is exact. -/
def exactChain (p q N : Nat) : List Nat → Prop
  | [] => True
  | L :: ls =>
      floorBox p q (L * N) = L * floorBox p q N ∧ exactChain p q (L * N) ls

theorem one_le_blockProd (Ls : List Nat) (h : ∀ L ∈ Ls, 1 ≤ L) : 1 ≤ blockProd Ls := by
  induction Ls with
  | nil => simp [blockProd]
  | cons L ls ih =>
      unfold blockProd
      have hL : 1 ≤ L := h L (by simp)
      have hls : 1 ≤ blockProd ls := ih (fun M hM => h M (by simp [hM]))
      simpa using Nat.mul_le_mul hL hls

/-- Remainder propagation when one more block stays inside `[0, q)`. -/
theorem mod_mul_eq_of_mul_mod_lt (x L q : Nat) (_hq : 0 < q)
    (h : L * (x % q) < q) : (L * x) % q = L * (x % q) := by
  have hx : q * (x / q) + x % q = x := Nat.div_add_mod x q
  have hdecomp : L * x = q * (L * (x / q)) + L * (x % q) := by
    calc
      L * x = L * (q * (x / q) + x % q) := by rw [hx]
      _ = q * (L * (x / q)) + L * (x % q) := by grind
  rw [hdecomp, Nat.mul_add_mod_self_left, Nat.mod_eq_of_lt h]

/-- Variable-block chain criterion (report-021 Theorem 1 rational core):
all `K` consecutive exact variable-block steps hold iff `M_K * r < q`,
where `M_K = prod Ls` and `r = (N p) mod q`. -/
theorem exactChain_iff (p q N : Nat) (hq : 0 < q) (Ls : List Nat)
    (hL : ∀ L ∈ Ls, 1 ≤ L) :
    exactChain p q N Ls ↔ blockProd Ls * ((N * p) % q) < q := by
  induction Ls generalizing N with
  | nil =>
      simp only [exactChain, blockProd, Nat.one_mul]
      exact ⟨fun _ => Nat.mod_lt (N * p) hq, fun _ => trivial⟩
  | cons L ls ih =>
      have hL1 : 1 ≤ L := hL L (by simp)
      have hLs : ∀ M ∈ ls, 1 ≤ M := fun M hM => hL M (by simp [hM])
      have hP1 : 1 ≤ blockProd ls := one_le_blockProd ls hLs
      unfold exactChain blockProd
      have hfirst := floor_mul_eq_iff p q L N hq
      have ihN := ih (L * N) hLs
      constructor
      · intro h
        rcases h with ⟨heq, hrest⟩
        have hLr : L * ((N * p) % q) < q := hfirst.mp heq
        have hrest' := ihN.mp hrest
        have hmod : ((L * N) * p) % q = L * ((N * p) % q) := by
          have hassoc : (L * N) * p = L * (N * p) := Nat.mul_assoc L N p
          rw [hassoc]
          exact mod_mul_eq_of_mul_mod_lt (N * p) L q hq hLr
        rw [hmod] at hrest'
        have hfin : blockProd ls * (L * ((N * p) % q)) < q := hrest'
        have heq' : (L * blockProd ls) * ((N * p) % q)
            = blockProd ls * (L * ((N * p) % q)) := by ac_rfl
        rw [heq']
        exact hfin
      · intro hfin
        have heq' : (L * blockProd ls) * ((N * p) % q)
            = blockProd ls * (L * ((N * p) % q)) := by ac_rfl
        rw [heq'] at hfin
        have hLrle : L * ((N * p) % q) ≤ blockProd ls * (L * ((N * p) % q)) :=
          Nat.le_mul_of_pos_left (L * ((N * p) % q)) (by omega)
        have hLr : L * ((N * p) % q) < q := Nat.lt_of_le_of_lt hLrle hfin
        refine ⟨hfirst.mpr hLr, ?_⟩
        have hmod : ((L * N) * p) % q = L * ((N * p) % q) := by
          have hassoc : (L * N) * p = L * (N * p) := Nat.mul_assoc L N p
          rw [hassoc]
          exact mod_mul_eq_of_mul_mod_lt (N * p) L q hq hLr
        apply ihN.mpr
        rw [hmod]
        exact hfin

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

/-- All-`K` ray compatibility `T_{L^K N} = L^K T_N` holds for every `K` iff
`q | N p` (equivalently `N s` is an integer when `s = p/q`). -/
theorem floor_all_K_compat (p q N L : Nat) (hq : 0 < q) (hL : 2 ≤ L) :
    (∀ K : Nat, floorBox p q (L^K * N) = L^K * floorBox p q N)
      ↔ (N * p) % q = 0 := by
  constructor
  · intro hall
    by_cases hr : (N * p) % q = 0
    · exact hr
    · exfalso
      have hr1 : 1 ≤ (N * p) % q := by omega
      obtain ⟨K, hK⟩ := exists_pow_mul_ge L ((N * p) % q) q hL hr1
      have hdef := floor_pow_defect p q N L K hq
      have heq := hall K
      have hpos : 0 < (L^K * ((N * p) % q)) / q := Nat.div_pos hK hq
      rw [heq] at hdef
      omega
  · intro hmod K
    have hdef := floor_pow_defect p q N L K hq
    rw [hmod] at hdef
    simpa using hdef

/-- `L`-smooth denominator: some power of `L` is divisible by `q`. -/
def LSmooth (L q : Nat) : Prop := ∃ K : Nat, q ∣ L^K

/-- Eventual incremental exactness along a fixed block factor `L` (finite arithmetic):
there is `K0` such that every step from `L^K N` to `L^{K+1} N` is exact for `K ≥ K0`. -/
theorem eventual_increment_iff_div (p q N L : Nat) (hq : 0 < q) (hL : 2 ≤ L) :
    (∃ K0 : Nat, ∀ K : Nat, K0 ≤ K →
      floorBox p q (L * (L^K * N)) = L * floorBox p q (L^K * N))
    ↔ ∃ K : Nat, q ∣ L^K * (N * p) := by
  constructor
  · rintro ⟨K0, hK0⟩
    let r : Nat → Nat := fun K => (L^K * N * p) % q
    by_cases hzero : r K0 = 0
    · refine ⟨K0, ?_⟩
      apply Nat.dvd_iff_mod_eq_zero.mpr
      have hassoc : L^K0 * (N * p) = L^K0 * N * p := (Nat.mul_assoc (L^K0) N p).symm
      rw [hassoc]
      exact hzero
    · exfalso
      have hr0pos : 1 ≤ r K0 := by
        have hlt : r K0 < q := Nat.mod_lt (L^K0 * N * p) hq
        omega
      have hstep : ∀ j : Nat, r (K0 + j) = L^j * r K0 := by
        intro j
        induction j with
        | zero => simp [r]
        | succ j ih =>
            have hKt : K0 ≤ K0 + j := Nat.le_add_right K0 j
            have hex := hK0 (K0 + j) hKt
            have hLr_lt : L * r (K0 + j) < q := by
              have hiff := floor_mul_eq_iff p q L (L^(K0 + j) * N) hq
              exact hiff.mp hex
            have hrew : L^(K0 + j + 1) * N * p = L * (L^(K0 + j) * N * p) := by
              rw [Nat.pow_succ]
              ac_rfl
            have hmul : r (K0 + j + 1) = L * r (K0 + j) := by
              show (L^(K0 + j + 1) * N * p) % q = L * ((L^(K0 + j) * N * p) % q)
              rw [hrew]
              exact mod_mul_eq_of_mul_mod_lt (L^(K0 + j) * N * p) L q hq hLr_lt
            have hadd : K0 + (j + 1) = K0 + j + 1 := by omega
            rw [hadd, hmul, ih, Nat.pow_succ]
            ac_rfl
      obtain ⟨j, hj⟩ := exists_pow_mul_ge L (r K0) q hL hr0pos
      have hKj : K0 ≤ K0 + j := Nat.le_add_right K0 j
      have hex := hK0 (K0 + j) hKj
      have hLr_lt : L * r (K0 + j) < q := by
        have hiff := floor_mul_eq_iff p q L (L^(K0 + j) * N) hq
        exact hiff.mp hex
      have hrj : r (K0 + j) = L^j * r K0 := hstep j
      rw [hrj] at hLr_lt
      have hlt2 : L^(j + 1) * r K0 < q := by
        calc
          L^(j + 1) * r K0 = L * (L^j * r K0) := by
            rw [Nat.pow_succ]
            ac_rfl
          _ < q := hLr_lt
      have hpowle : L^j ≤ L^(j + 1) := by
        rw [Nat.pow_succ]
        exact Nat.le_mul_of_pos_right (L^j) (by omega : 0 < L)
      have hle : L^j * r K0 ≤ L^(j + 1) * r K0 :=
        Nat.mul_le_mul_right (r K0) hpowle
      omega
  · rintro ⟨K, hKdvd⟩
    refine ⟨K, ?_⟩
    intro t ht
    have hdvd_t : q ∣ L^t * (N * p) := by
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le ht
      obtain ⟨c, hc⟩ := hKdvd
      refine ⟨L^j * c, ?_⟩
      rw [Nat.pow_add]
      calc
        L^K * L^j * (N * p) = L^j * (L^K * (N * p)) := by ac_rfl
        _ = L^j * (q * c) := by rw [hc]
        _ = q * (L^j * c) := by ac_rfl
    have hmod0 : (L^t * N * p) % q = 0 := by
      have hassoc : L^t * N * p = L^t * (N * p) := Nat.mul_assoc (L^t) N p
      rw [hassoc, Nat.dvd_iff_mod_eq_zero.mp hdvd_t]
    exact (floor_mul_eq_iff p q L (L^t * N) hq).mpr (by rw [hmod0]; omega)

/-- Coprime form: when `q` is coprime to `N p` (e.g. reduced `s=p/q` with `q ∤ N`),
eventual incremental exactness holds iff the reduced denominator `q` is `L`-smooth. -/
theorem eventual_increment_iff_LSmooth (p q N L : Nat) (hq : 0 < q) (hL : 2 ≤ L)
    (hcop : Nat.Coprime q (N * p)) :
    (∃ K0 : Nat, ∀ K : Nat, K0 ≤ K →
      floorBox p q (L * (L^K * N)) = L * floorBox p q (L^K * N))
    ↔ LSmooth L q := by
  have hmain := eventual_increment_iff_div p q N L hq hL
  constructor
  · intro hev
    obtain ⟨K, hK⟩ := hmain.mp hev
    exact ⟨K, hcop.dvd_of_dvd_mul_right hK⟩
  · rintro ⟨K, hK⟩
    apply hmain.mpr
    obtain ⟨c, hc⟩ := hK
    refine ⟨K, ⟨c * (N * p), ?_⟩⟩
    rw [hc]
    ac_rfl

/-- Certified erratum witness: `L=6, s=1/2, N_0=1` is eventually incrementally exact. -/
theorem floor_witness_L6_half_eventual :
    ∃ K0 : Nat, ∀ K : Nat, K0 ≤ K →
      floorBox 1 2 (6 * (6^K * 1)) = 6 * floorBox 1 2 (6^K * 1) := by
  apply (eventual_increment_iff_LSmooth 1 2 1 6 (by decide) (by decide) (by decide)).mpr
  exact ⟨1, 3, by decide⟩

/-- The same witness already fails at `K=0` (`T_6=3 ≠ 6 T_1=0`). -/
theorem floor_witness_L6_half_fail_K0 :
    floorBox 1 2 (6 * (6^0 * 1)) ≠ 6 * floorBox 1 2 (6^0 * 1) := by decide

theorem two_not_pow_six : ∀ k : Nat, (6 : Nat)^k ≠ 2 := by
  intro k
  cases k with
  | zero => decide
  | succ k =>
      rw [Nat.pow_succ]
      have hpos : 0 < 6^k := Nat.pow_pos (by decide)
      omega

theorem two_dvd_six_pow_one : (2 : Nat) ∣ 6^1 := by decide

theorem two_not_dvd_six_pow_zero : ¬ ((2 : Nat) ∣ 6^0) := by decide

/-- Boundary sharpness in the variable-block chain criterion: product `P r = q` fails. -/
theorem exactChain_boundary_fail : ¬ exactChain 1 10 1 [2, 5] := by
  simp [exactChain, floorBox]

/-- Interior variable-block example: `P r = 8 < 10` gives two exact steps. -/
theorem exactChain_example_ok : exactChain 1 10 1 [2, 4] := by
  simp [exactChain, floorBox]

/-! ## Rational threshold and consumer-constant certificates -/

def cStar : Rat := 1 / 8192
def smithDStar : Rat := 2 / 137

theorem two_pow_13_eq : (2 : Nat)^13 = 8192 := by decide

theorem cStar_mul_8192 : cStar * 8192 = 1 := by
  unfold cStar
  grind

theorem two_cStar_eq_inv4096 : 2 * cStar = 1 / 4096 := by
  unfold cStar
  grind

theorem pinning_margin_lt_cStar : ((32 : Rat) / 63)^8 / 64 < cStar := by
  unfold cStar
  grind

/-- Weaker rational surrogate for the exponent-`15/2` pinning margin. -/
theorem pinning_margin_15_lt_cStar : ((32 : Rat) / 63)^15 / 64 < cStar := by
  unfold cStar
  grind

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

/-! ## Exact rational square comparison and conditional 2D threshold separation -/

/-- On nonnegative rationals, strict square comparison reflects strict order. -/
theorem rat_lt_of_sq_lt_sq {x y : Rat} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : x^2 < y^2) : x < y := by
  have hsum_pos : 0 < y + x := by
    by_cases hpos : 0 < y + x
    · exact hpos
    · exfalso
      have hle : y + x ≤ 0 := by grind
      have hx0 : x = 0 := by grind
      have hy0 : y = 0 := by grind
      rw [hx0, hy0] at h
      simp at h
  have hfact : y^2 - x^2 = (y - x) * (y + x) := by grind
  have hpos : 0 < (y - x) * (y + x) := by grind
  have hmul : (0 : Rat) * (y + x) < (y - x) * (y + x) := by
    simpa using hpos
  have hlt : 0 < y - x := Rat.lt_of_mul_lt_mul_right hmul (Rat.le_of_lt hsum_pos)
  grind

/-- Rational upper bracket for `a* = log(1/delta)`: `9.01085232 > a*`
(certified in `checks.py` by 70-digit Decimal arithmetic, not in Lean). -/
def aHigh : Rat := 901085232 / 100000000

/-- Separator between the 2D `Z2` and `SU(2)` thresholds. -/
def zSep : Rat := 212259892 / 100000000

theorem aHigh_half_lt_zSep_sq : aHigh / 2 < zSep ^ 2 := by
  unfold aHigh zSep
  grind

/-- Conditional exact-square threshold separation (`C02-L7` arithmetic core):
if the Z2 square threshold is `a/2` with `a ≤ aHigh`, and the SU(2) threshold
`sS` satisfies `zSep^2 < sS^2`, then `sZ < sS`.  The two numerical hypotheses
`a* ≤ aHigh` and `zSep^2 < (s*_SU2)^2` are certified independently in
`checks.py` (Decimal theta-sum bisection); Lean checks only the square algebra. -/
theorem threshold_separation_conditional {a sZ sS : Rat}
    (ha : a ≤ aHigh) (hsZ : 0 ≤ sZ) (hsZ2 : sZ^2 = a / 2)
    (hzs : zSep^2 < sS^2) (hsS : 0 ≤ sS) : sZ < sS := by
  have hZ2 : sZ^2 ≤ aHigh / 2 := by
    rw [hsZ2, Rat.div_def, Rat.div_def]
    have hhalf : (0 : Rat) ≤ (2 : Rat)⁻¹ :=
      Rat.le_of_lt ((Rat.inv_pos).mpr (by decide))
    exact Rat.mul_le_mul_of_nonneg_right ha hhalf
  have hZ2' : sZ^2 < zSep^2 := rat_lt_of_le_of_lt hZ2 aHigh_half_lt_zSep_sq
  have hzSep_nonneg : 0 ≤ zSep := by unfold zSep; grind
  have h1 : sZ < zSep := rat_lt_of_sq_lt_sq hsZ hzSep_nonneg hZ2'
  have h2 : zSep < sS := rat_lt_of_sq_lt_sq hzSep_nonneg hsS hzs
  exact rat_lt_trans h1 h2

end YM.W40_037
