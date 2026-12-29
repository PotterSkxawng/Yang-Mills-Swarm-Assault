/-
  C22Core.lean

  Machine-checked finite/rational core of the Campaign C22 shortest
  actual-Wilson proof DAG (seed: earlier report consumer-DAG certificate).

  Toolchain: Lean 4 core only (no Mathlib, no extra imports beyond Init.Data.Rat.Lemmas).
  Scope: exact Nat arithmetic, finite monotone DAG algebra, acyclicity,
  minimal missing-input bundles, minimal cut sets and scope soundness.

  It does NOT prove any analytic actual-Wilson leaf. Every actual 4D SU(2)
  Wilson leaf remains OPEN; see the statement-fidelity table in REPORT.md.
-/

import Init.Data.Rat.Lemmas

set_option linter.unusedVariables false
set_option exponentiation.threshold 4096
set_option maxRecDepth 1000000

namespace C22

/-! ## Part 1. Exact rational constants (Nat cross-multiplied) -/

/-- Smith Wall-I constants: `C* = 1708/25`, `D* = 2/137`, so `C* D* = 3416/3425`. -/
theorem D_star_times_C_star :
    1708 * 2 = 3416 ∧ 25 * 137 = 3425 := by decide

/-- The fast-growth ratio `q = 3416/3425` is strictly below `1`. -/
theorem q_lt_one : 3416 < 3425 := by decide

/-- Complement `1 - q = 9/3425`. -/
theorem one_minus_q_num : 3425 - 3416 = 9 := by decide

/-- `gcd(3416, 3425) = 1` so `3416/3425` is in lowest terms. -/
theorem q_coprime : Nat.gcd 3416 3425 = 1 := by decide

/-- Repaired Theorem A'/B2 constant `1/16` exceeds the v7 Theorem 66 constant `16/625`. -/
theorem improved_gap_gt_old : 256 < 625 := by decide

/-- Ratio identity `m_*^imp / m_* = 625/256`, i.e. `(1/16) = (16/625) * (625/256)`. -/
theorem gap_ratio_identity : 1 * (256 * 625) = (625 * 16) * 16 := by decide

/-- `(625/256) * (16/625) = 1/16`. -/
theorem gap_ratio_cancel : 625 * 16 * 16 = 256 * 625 * 1 := by decide

/-- MAC(2) bridge: `512 * (1/35072) = 2/137`. -/
theorem mac_bridge_identity : 512 * 137 = 2 * 35072 := by decide

/-- Wall-I dyadic coverage erratum, exact lower side:
    `delta_10^max = (25/1708) * (3416/3425)^1024 > 1/8192`. -/
theorem delta10_gt_inv8192 :
    1708 * 3425 ^ 1024 < 25 * 3416 ^ 1024 * 8192 := by decide

/-- Wall-I dyadic coverage erratum, repaired level:
    `delta_11^max = (25/1708) * (3416/3425)^2048 < 1/8192`. -/
theorem delta11_lt_inv8192 :
    25 * 3416 ^ 2048 * 8192 < 1708 * 3425 ^ 2048 := by decide

/-! ## Part 2. Route-ceiling theorem for the `(H2)` gate (rationals as Nat pairs)

For `C_A = a/b > 0` and `Gamma = g/h >= 1`, the Corollary 102 rate is
`varpi = min(1/2, 1/C_A) / Gamma = min(1/2, b/a) * h/g`.
We represent `min(1/2, b/a)` by `capNum a b / capDen a b` and `varpi` by
`varpiNum a b g h / varpiDen a b g h`. -/

def capNum (a b : Nat) : Nat := if a ≤ 2 * b then 1 else b

def capDen (a b : Nat) : Nat := if a ≤ 2 * b then 2 else a

def varpiNum (a b g h : Nat) : Nat := capNum a b * h

def varpiDen (a b g h : Nat) : Nat := capDen a b * g

/-- Positivity of the numerator and denominator of `varpi`. -/
theorem varpi_pos (a b g h : Nat) (ha : 0 < a) (hb : 0 < b) (hh : 0 < h) (hg : h ≤ g) :
    0 < varpiNum a b g h ∧ 0 < varpiDen a b g h := by
  have hgpos : 0 < g := by omega
  unfold varpiNum varpiDen capNum capDen
  by_cases hc : a ≤ 2 * b
  · simp [hc]
    exact ⟨by simpa using hh, hgpos⟩
  · simp [hc]
    exact ⟨Nat.mul_pos hb hh, Nat.mul_pos ha hgpos⟩

/-- Route ceiling, inequality side: `varpi <= 1/2` for every `C_A > 0`, `Gamma >= 1`. -/
theorem route_ceiling_le (a b g h : Nat) (ha : 0 < a) (hb : 0 < b)
    (hh : 0 < h) (hg : h ≤ g) :
    2 * varpiNum a b g h ≤ varpiDen a b g h := by
  unfold varpiNum varpiDen capNum capDen
  by_cases hc : a ≤ 2 * b
  · simp [hc]
    omega
  · simp [hc]
    have h1 : 2 * b < a := by omega
    have h2 : 2 * b * h < a * h := Nat.mul_lt_mul_of_pos_right h1 hh
    have h3 : a * h ≤ a * g := Nat.mul_le_mul_left a hg
    rw [← Nat.mul_assoc]
    exact Nat.le_trans (Nat.le_of_lt h2) h3

/-- Route ceiling, equality characterization: `varpi = 1/2` iff `C_A <= 2` and `Gamma = 1`. -/
theorem route_ceiling_eq (a b g h : Nat) (ha : 0 < a) (hb : 0 < b)
    (hh : 0 < h) (hg : h ≤ g) :
    (2 * varpiNum a b g h = varpiDen a b g h ↔ a ≤ 2 * b ∧ g = h) := by
  unfold varpiNum varpiDen capNum capDen
  by_cases hc : a ≤ 2 * b
  · simp [hc]
    constructor
    · intro heq
      omega
    · intro hgh
      rw [hgh]
  · simp [hc]
    have h1 : 2 * b < a := by omega
    have h2 : 2 * b * h < a * h := Nat.mul_lt_mul_of_pos_right h1 hh
    have h3 : a * h ≤ a * g := Nat.mul_le_mul_left a hg
    have hstrict : 2 * (b * h) < a * g := by
      rw [← Nat.mul_assoc]
      exact Nat.lt_of_lt_of_le h2 h3
    exact Nat.ne_of_lt hstrict

/-- Strict version in the losing regime `C_A > 2`: `varpi < 1/2` strictly. -/
theorem route_ceiling_lt_of_gt (a b g h : Nat) (ha : 0 < a) (hb : 0 < b)
    (hh : 0 < h) (hg : h ≤ g) (hgt : 2 * b < a) :
    2 * varpiNum a b g h < varpiDen a b g h := by
  unfold varpiNum varpiDen capNum capDen
  have hnc : ¬ a ≤ 2 * b := by omega
  simp [hnc]
  have h2 : 2 * b * h < a * h := Nat.mul_lt_mul_of_pos_right hgt hh
  have h3 : a * h ≤ a * g := Nat.mul_le_mul_left a hg
  rw [← Nat.mul_assoc]
  exact Nat.lt_of_lt_of_le h2 h3

/-! ## Part 3. The finite consumer DAG of earlier report -/

inductive Kind : Type
  | openLeaf
  | accepted
  | derivedNode
  deriving DecidableEq, Repr

inductive Node : Type
  /- 26 OPEN leaves -/
  | E_WILSON | H2_DIAG_IR | BP_LOC_WILSON_TUNING | CUBE_D_ALPHA | N_U_RATIO_LOWER
  | GS2_W_POSTERIOR_MIXING | H2_W_SUMMABLE | DEF44_LIMIT | REG_AC | SC_W | FT_W
  | LD_WILSON | SC_GIBBS_WILSON | BP_F_WILSON | GC_STAR | CD_POLY_W | SVG_W
  | BALABAN_B1_B3 | I1_OPE | I2_STRESS | SP_BRIDGE | E1_O4_COV | E4_CLUSTERING
  | WIGHTMAN_FIELDS | STRESS_TENSOR | ALL_G_LIFT
  /- 21 accepted base nodes -/
  | COMPRESSION_GI | SEC_PRODUCT_ALLD | SEC_HIDDEN_ISLAND | LADDER_SEPARATION
  | H2_LINEAR_HIDDEN | GAUSSIAN_ALLOCHAOS_BARRIER | C22_DETERMINISTIC_BPLOC
  | C22_SEPARATOR_BPLOC | C22_FLAT_BPLOC | C22_LAYERED_SEPARATOR_NAB
  | C22_FLAT_SEPARATOR_E | WALL_I_EQUIV | H1_DIAG_COR166 | WALL_II_COR102
  | WALL_II_BPLOC_GAP | WALL_I_GAP_CHAIN | XAVG_LD_SC | XAVG_H2_DIRECT
  | UV_GAUSSIAN_CONSEQ | FULL_RANGE_H2_NOGO | SMITH_S7_11_RECON
  /- 9 derived / target nodes -/
  | WALL_I_GAP | WALL_II_BP_DIAG | WALL_II_GAP | H2_DIAG_VIA_XAVG | GAP_TARGET
  | SCHWINGER_SUBSEQ | EXIST_AXIOMATIC_SU2 | CLAY_SU2 | CLAY_ALL_G
  deriving DecidableEq, Repr

def kind : Node → Kind
  | .E_WILSON | .H2_DIAG_IR | .BP_LOC_WILSON_TUNING | .CUBE_D_ALPHA | .N_U_RATIO_LOWER
  | .GS2_W_POSTERIOR_MIXING | .H2_W_SUMMABLE | .DEF44_LIMIT | .REG_AC | .SC_W | .FT_W
  | .LD_WILSON | .SC_GIBBS_WILSON | .BP_F_WILSON | .GC_STAR | .CD_POLY_W | .SVG_W
  | .BALABAN_B1_B3 | .I1_OPE | .I2_STRESS | .SP_BRIDGE | .E1_O4_COV | .E4_CLUSTERING
  | .WIGHTMAN_FIELDS | .STRESS_TENSOR | .ALL_G_LIFT => .openLeaf
  | .COMPRESSION_GI | .SEC_PRODUCT_ALLD | .SEC_HIDDEN_ISLAND | .LADDER_SEPARATION
  | .H2_LINEAR_HIDDEN | .GAUSSIAN_ALLOCHAOS_BARRIER | .C22_DETERMINISTIC_BPLOC
  | .C22_SEPARATOR_BPLOC | .C22_FLAT_BPLOC | .C22_LAYERED_SEPARATOR_NAB
  | .C22_FLAT_SEPARATOR_E | .WALL_I_EQUIV | .H1_DIAG_COR166 | .WALL_II_COR102
  | .WALL_II_BPLOC_GAP | .WALL_I_GAP_CHAIN | .XAVG_LD_SC | .XAVG_H2_DIRECT
  | .UV_GAUSSIAN_CONSEQ | .FULL_RANGE_H2_NOGO | .SMITH_S7_11_RECON => .accepted
  | .WALL_I_GAP | .WALL_II_BP_DIAG | .WALL_II_GAP | .H2_DIAG_VIA_XAVG | .GAP_TARGET
  | .SCHWINGER_SUBSEQ | .EXIST_AXIOMATIC_SU2 | .CLAY_SU2 | .CLAY_ALL_G => .derivedNode

/-- Scope tag of an OPEN leaf: `actualWilson` leaves are the 17 genuine 4D SU(2)
Wilson inputs; `existence` leaves are the 8 constructive-existence inputs;
`allG` is the all-G lift; non-open nodes are not tagged. -/
inductive Scope : Type
  | actualWilson
  | existence
  | allG
  deriving DecidableEq, Repr

def openScope : Node → Option Scope
  | .BP_F_WILSON | .BP_LOC_WILSON_TUNING | .CD_POLY_W | .CUBE_D_ALPHA | .DEF44_LIMIT
  | .E_WILSON | .FT_W | .GC_STAR | .GS2_W_POSTERIOR_MIXING | .H2_DIAG_IR
  | .H2_W_SUMMABLE | .LD_WILSON | .N_U_RATIO_LOWER | .REG_AC | .SC_GIBBS_WILSON
  | .SC_W | .SVG_W => some .actualWilson
  | .BALABAN_B1_B3 | .E1_O4_COV | .E4_CLUSTERING | .I1_OPE | .I2_STRESS
  | .SP_BRIDGE | .STRESS_TENSOR | .WIGHTMAN_FIELDS => some .existence
  | .ALL_G_LIFT => some .allG
  | _ => none

def isActualWilson (n : Node) : Bool :=
  match openScope n with
  | some .actualWilson => true
  | _ => false

def isExistenceLeaf (n : Node) : Bool :=
  match openScope n with
  | some .existence => true
  | _ => false

def allNodes : List Node :=
  [ .E_WILSON, .H2_DIAG_IR, .BP_LOC_WILSON_TUNING, .CUBE_D_ALPHA, .N_U_RATIO_LOWER,
    .GS2_W_POSTERIOR_MIXING, .H2_W_SUMMABLE, .DEF44_LIMIT, .REG_AC, .SC_W, .FT_W,
    .LD_WILSON, .SC_GIBBS_WILSON, .BP_F_WILSON, .GC_STAR, .CD_POLY_W, .SVG_W,
    .BALABAN_B1_B3, .I1_OPE, .I2_STRESS, .SP_BRIDGE, .E1_O4_COV, .E4_CLUSTERING,
    .WIGHTMAN_FIELDS, .STRESS_TENSOR, .ALL_G_LIFT,
    .COMPRESSION_GI, .SEC_PRODUCT_ALLD, .SEC_HIDDEN_ISLAND, .LADDER_SEPARATION,
    .H2_LINEAR_HIDDEN, .GAUSSIAN_ALLOCHAOS_BARRIER, .C22_DETERMINISTIC_BPLOC,
    .C22_SEPARATOR_BPLOC, .C22_FLAT_BPLOC, .C22_LAYERED_SEPARATOR_NAB,
    .C22_FLAT_SEPARATOR_E, .WALL_I_EQUIV, .H1_DIAG_COR166, .WALL_II_COR102,
    .WALL_II_BPLOC_GAP, .WALL_I_GAP_CHAIN, .XAVG_LD_SC, .XAVG_H2_DIRECT,
    .UV_GAUSSIAN_CONSEQ, .FULL_RANGE_H2_NOGO, .SMITH_S7_11_RECON,
    .WALL_I_GAP, .WALL_II_BP_DIAG, .WALL_II_GAP, .H2_DIAG_VIA_XAVG, .GAP_TARGET,
    .SCHWINGER_SUBSEQ, .EXIST_AXIOMATIC_SU2, .CLAY_SU2, .CLAY_ALL_G ]

/-- Topological rank. Every OPEN leaf and accepted base node has rank 0;
    every rule strictly increases rank. This certifies acyclicity. -/
def rank : Node → Nat
  | .WALL_I_GAP | .WALL_II_BP_DIAG | .H2_DIAG_VIA_XAVG | .SCHWINGER_SUBSEQ => 1
  | .EXIST_AXIOMATIC_SU2 => 2
  | .WALL_II_GAP => 3
  | .GAP_TARGET => 4
  | .CLAY_SU2 => 5
  | .CLAY_ALL_G => 6
  | _ => 0

structure Rule : Type where
  inputs : List Node
  out : Node
  deriving DecidableEq, Repr

/-- The 16 AND-rules of earlier report (`dag.json`), in table order. -/
def rules : List Rule :=
  [ ⟨[.E_WILSON], .WALL_I_GAP⟩,                                              -- R_W1
    ⟨[.H1_DIAG_COR166, .H2_DIAG_IR], .WALL_II_BP_DIAG⟩,                       -- R_C102
    ⟨[.WALL_II_BP_DIAG, .DEF44_LIMIT, .REG_AC], .WALL_II_GAP⟩,                -- R_W2A
    ⟨[.BP_LOC_WILSON_TUNING, .DEF44_LIMIT, .REG_AC], .WALL_II_GAP⟩,           -- R_W2B
    ⟨[.CUBE_D_ALPHA, .DEF44_LIMIT, .N_U_RATIO_LOWER], .WALL_II_GAP⟩,          -- R_W2C
    ⟨[.GS2_W_POSTERIOR_MIXING, .H2_W_SUMMABLE, .DEF44_LIMIT, .REG_AC], .WALL_II_GAP⟩, -- R_W2D
    ⟨[.LD_WILSON, .SC_GIBBS_WILSON, .BP_F_WILSON], .H2_DIAG_VIA_XAVG⟩,        -- R_XH2
    ⟨[.H2_DIAG_VIA_XAVG, .DEF44_LIMIT, .REG_AC], .WALL_II_GAP⟩,               -- R_W2E
    ⟨[.E_WILSON, .SC_W], .WALL_II_GAP⟩,                                       -- R_CROSS_SC
    ⟨[.WALL_I_GAP], .GAP_TARGET⟩,                                             -- R_G1
    ⟨[.WALL_II_GAP], .GAP_TARGET⟩,                                            -- R_G2
    ⟨[.H2_DIAG_IR, .FT_W], .GAP_TARGET⟩,                                      -- R_G3
    ⟨[.BALABAN_B1_B3, .I1_OPE, .I2_STRESS, .SP_BRIDGE], .SCHWINGER_SUBSEQ⟩,   -- R_EX1
    ⟨[.SCHWINGER_SUBSEQ, .E1_O4_COV, .E4_CLUSTERING, .WIGHTMAN_FIELDS, .STRESS_TENSOR],
      .EXIST_AXIOMATIC_SU2⟩,                                                   -- R_EX2
    ⟨[.EXIST_AXIOMATIC_SU2, .GAP_TARGET], .CLAY_SU2⟩,                         -- R_CLAY_SU2
    ⟨[.CLAY_SU2, .ALL_G_LIFT], .CLAY_ALL_G⟩ ]                                 -- R_CLAY_ALL_G

/-! ## Part 4. Acyclicity, evaluator, and soundness -/

/-- All 16 rules strictly increase the topological rank (acyclicity certificate). -/
theorem acyclic_rank_check :
    rules.all (fun r => r.inputs.all (fun i => decide (rank i < rank r.out))) = true := by
  decide

theorem edge_rank_lt {r : Rule} (hr : r ∈ rules) {i : Node} (hi : i ∈ r.inputs) :
    rank i < rank r.out := by
  have h1 := List.all_eq_true.mp acyclic_rank_check r hr
  have h2 := List.all_eq_true.mp h1 i hi
  exact of_decide_eq_true h2

/-- Membership in a list (decidable equality). -/
def inList (n : Node) (l : List Node) : Bool := l.any (fun x => decide (x = n))

def closedBy (l : List Node) : Node → Bool := fun n => inList n l

def removeOne (x : Node) (l : List Node) : List Node :=
  l.filter (fun y => !decide (y = x))

/-- Initial availability: accepted base nodes always; an OPEN leaf iff assumed closed. -/
def init (closed : Node → Bool) (n : Node) : Bool :=
  match kind n with
  | .accepted => true
  | .openLeaf => closed n
  | .derivedNode => false

/-- One monotone closure step. -/
def step (closed : Node → Bool) (f : Node → Bool) (n : Node) : Bool :=
  init closed n || rules.any (fun r => decide (r.out = n) && r.inputs.all f)

/-- Iterated closure. Rank max is 6, so `iter closed 7` is the exact fixed point. -/
def iter (closed : Node → Bool) : Nat → (Node → Bool)
  | 0 => init closed
  | k + 1 => step closed (iter closed k)

def derives (closed : Node → Bool) (n : Node) : Bool := iter closed 7 n

/-- Inductive derivability from accepted base nodes, assumed-closed OPEN leaves, and rules. -/
inductive Derivable (closed : Node → Bool) : Node → Prop
  | accepted (n : Node) : kind n = .accepted → Derivable closed n
  | leaf (n : Node) : kind n = .openLeaf → closed n = true → Derivable closed n
  | rule (r : Rule) : r ∈ rules → (∀ i ∈ r.inputs, Derivable closed i) → Derivable closed r.out

theorem init_sound (closed : Node → Bool) {n : Node} (h : init closed n = true) :
    Derivable closed n := by
  unfold init at h
  cases hk : kind n with
  | accepted => exact Derivable.accepted n hk
  | openLeaf =>
      rw [hk] at h
      exact Derivable.leaf n hk h
  | derivedNode =>
      rw [hk] at h
      exact Bool.noConfusion h

theorem step_sound (closed : Node → Bool) {f : Node → Bool}
    (ih : ∀ i, f i = true → Derivable closed i) {n : Node} (h : step closed f n = true) :
    Derivable closed n := by
  unfold step at h
  rcases Bool.or_eq_true_iff.mp h with h0 | hany
  · exact init_sound closed h0
  · rcases List.any_eq_true.mp hany with ⟨r, hr, hrf⟩
    rcases Bool.and_eq_true_iff.mp hrf with ⟨hout, hin⟩
    have houteq : r.out = n := of_decide_eq_true hout
    rw [← houteq]
    apply Derivable.rule r hr
    intro i hi
    exact ih i (List.all_eq_true.mp hin i hi)

theorem iter_sound (closed : Node → Bool) : ∀ k {n : Node},
    iter closed k n = true → Derivable closed n
  | 0, n, h => init_sound closed h
  | k + 1, n, h => step_sound closed (fun i => iter_sound closed k) h

theorem derives_sound (closed : Node → Bool) {n : Node} (h : derives closed n = true) :
    Derivable closed n :=
  iter_sound closed 7 h

theorem step_mono_f (closed : Node → Bool) {f g : Node → Bool}
    (hfg : ∀ i, f i = true → g i = true) {n : Node} (h : step closed f n = true) :
    step closed g n = true := by
  unfold step at h ⊢
  rcases Bool.or_eq_true_iff.mp h with h0 | hany
  · exact Bool.or_eq_true_iff.mpr (Or.inl h0)
  · apply Bool.or_eq_true_iff.mpr
    right
    rcases List.any_eq_true.mp hany with ⟨r, hr, hrf⟩
    refine List.any_eq_true.mpr ⟨r, hr, ?_⟩
    rcases Bool.and_eq_true_iff.mp hrf with ⟨hout, hin⟩
    exact Bool.and_eq_true_iff.mpr ⟨hout, List.all_eq_true.mpr (fun i hi =>
      hfg i (List.all_eq_true.mp hin i hi))⟩

theorem iter_le_succ (closed : Node → Bool) : ∀ k {n : Node},
    iter closed k n = true → iter closed (k + 1) n = true
  | 0, n, h => by
      exact step_mono_f closed (fun _ hi => hi)
        (Bool.or_eq_true_iff.mpr (Or.inl h))
  | k + 1, n, h => step_mono_f closed (fun i => iter_le_succ closed k) h

theorem iter_of_init (closed : Node → Bool) {n : Node} (h : init closed n = true) :
    ∀ k, iter closed k n = true
  | 0 => h
  | k + 1 => iter_le_succ closed k (iter_of_init closed h k)

theorem rank_le_six (n : Node) : rank n ≤ 6 := by
  cases n <;> decide

theorem derivable_iter (closed : Node → Bool) {n : Node} (hd : Derivable closed n) :
    ∀ k, rank n + 1 ≤ k → iter closed k n = true := by
  induction hd with
  | accepted n hk =>
      intro k _
      apply iter_of_init closed
      unfold init
      rw [hk]
  | leaf n hk hcl =>
      intro k _
      apply iter_of_init closed
      unfold init
      rw [hk]
      exact hcl
  | rule r hr hinputs ih =>
      intro k hk
      have hpos : 1 ≤ k := by
        have h0 : rank r.out + 1 ≤ k := hk
        omega
      obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
      show step closed (iter closed k') r.out = true
      unfold step
      apply Bool.or_eq_true_iff.mpr
      right
      refine List.any_eq_true.mpr ⟨r, hr, ?_⟩
      apply Bool.and_eq_true_iff.mpr
      constructor
      · exact decide_eq_true rfl
      · apply List.all_eq_true.mpr
        intro i hi
        have hlt : rank i < rank r.out := edge_rank_lt hr hi
        have hik : rank i + 1 ≤ k' := by omega
        exact ih i hi k' hik

theorem derives_complete (closed : Node → Bool) {n : Node} (hd : Derivable closed n) :
    derives closed n = true :=
  derivable_iter closed hd 7 (by have := rank_le_six n; omega)

theorem derives_iff (closed : Node → Bool) (n : Node) :
    derives closed n = true ↔ Derivable closed n :=
  ⟨derives_sound closed, derives_complete closed⟩

theorem underivable_of_false (closed : Node → Bool) {n : Node} (h : derives closed n = false) :
    ¬ Derivable closed n := by
  intro hd
  have ht : derives closed n = true := derives_complete closed hd
  rw [h] at ht
  exact Bool.noConfusion ht

theorem derives_mono (closed1 closed2 : Node → Bool)
    (hmono : ∀ n, closed1 n = true → closed2 n = true) :
    ∀ k {n : Node}, iter closed1 k n = true → iter closed2 k n = true
  | 0, n, h => by
      simp only [iter] at h ⊢
      unfold init at h ⊢
      cases hk : kind n with
      | accepted => simp
      | openLeaf => rw [hk] at h; exact hmono n h
      | derivedNode => rw [hk] at h; exact Bool.noConfusion h
  | k + 1, n, h => by
      simp only [iter] at h ⊢
      unfold step at h ⊢
      rcases Bool.or_eq_true_iff.mp h with h0 | hany
      · apply Bool.or_eq_true_iff.mpr
        left
        unfold init at h0 ⊢
        cases hk : kind n with
        | accepted => simp
        | openLeaf => rw [hk] at h0; exact hmono n h0
        | derivedNode => rw [hk] at h0; exact Bool.noConfusion h0
      · apply Bool.or_eq_true_iff.mpr
        right
        rcases List.any_eq_true.mp hany with ⟨r, hr, hrf⟩
        refine List.any_eq_true.mpr ⟨r, hr, ?_⟩
        rcases Bool.and_eq_true_iff.mp hrf with ⟨hout, hin⟩
        exact Bool.and_eq_true_iff.mpr ⟨hout, List.all_eq_true.mpr (fun i hi =>
          derives_mono closed1 closed2 hmono k (List.all_eq_true.mp hin i hi))⟩

theorem derives_mono_closed {closed1 closed2 : Node → Bool}
    (hmono : ∀ n, closed1 n = true → closed2 n = true) {n : Node}
    (h : derives closed1 n = true) : derives closed2 n = true :=
  derives_mono closed1 closed2 hmono 7 h

/-! ## Part 5. Minimal missing-input bundles and minimal cut sets -/

/-- The unique 8-leaf constructive-existence pack of earlier report. -/
def existPack : List Node :=
  [.BALABAN_B1_B3, .E1_O4_COV, .E4_CLUSTERING, .I1_OPE, .I2_STRESS, .SP_BRIDGE,
   .STRESS_TENSOR, .WIGHTMAN_FIELDS]

/-- The 7 inclusion-minimal missing-input bundles for `GAP_TARGET`. -/
def gapBundles : List (List Node) :=
  [ [.E_WILSON],
    [.H2_DIAG_IR, .FT_W],
    [.BP_LOC_WILSON_TUNING, .DEF44_LIMIT, .REG_AC],
    [.CUBE_D_ALPHA, .DEF44_LIMIT, .N_U_RATIO_LOWER],
    [.H2_DIAG_IR, .DEF44_LIMIT, .REG_AC],
    [.GS2_W_POSTERIOR_MIXING, .H2_W_SUMMABLE, .DEF44_LIMIT, .REG_AC],
    [.LD_WILSON, .SC_GIBBS_WILSON, .BP_F_WILSON, .DEF44_LIMIT, .REG_AC] ]

/-- The 6 minimal bundles for `WALL_II_GAP`. -/
def wallIIBundles : List (List Node) :=
  [ [.E_WILSON, .SC_W],
    [.BP_LOC_WILSON_TUNING, .DEF44_LIMIT, .REG_AC],
    [.CUBE_D_ALPHA, .DEF44_LIMIT, .N_U_RATIO_LOWER],
    [.H2_DIAG_IR, .DEF44_LIMIT, .REG_AC],
    [.GS2_W_POSTERIOR_MIXING, .H2_W_SUMMABLE, .DEF44_LIMIT, .REG_AC],
    [.LD_WILSON, .SC_GIBBS_WILSON, .BP_F_WILSON, .DEF44_LIMIT, .REG_AC] ]

def wallIBundles : List (List Node) := [[.E_WILSON]]

def existBundles : List (List Node) := [existPack]

def clayBundles : List (List Node) := gapBundles.map (fun b => existPack ++ b)

def clayAllBundles : List (List Node) := clayBundles.map (fun b => .ALL_G_LIFT :: b)

def deletionMinimal (target : Node) (bs : List (List Node)) : Bool :=
  bs.all (fun b => b.all (fun x => !(derives (closedBy (removeOne x b)) target)))

def acceptedOnly : Node → Bool := fun _ => false

/-- Sufficiency of every listed bundle. -/
theorem wallI_bundles_sufficient :
    wallIBundles.all (fun b => derives (closedBy b) .WALL_I_GAP) = true := by decide

theorem wallII_bundles_sufficient :
    wallIIBundles.all (fun b => derives (closedBy b) .WALL_II_GAP) = true := by decide

theorem gap_bundles_sufficient :
    gapBundles.all (fun b => derives (closedBy b) .GAP_TARGET) = true := by decide

theorem exist_bundles_sufficient :
    existBundles.all (fun b => derives (closedBy b) .EXIST_AXIOMATIC_SU2) = true := by decide

theorem clay_bundles_sufficient :
    clayBundles.all (fun b => derives (closedBy b) .CLAY_SU2) = true := by decide

theorem clayAll_bundles_sufficient :
    clayAllBundles.all (fun b => derives (closedBy b) .CLAY_ALL_G) = true := by decide

/-- Deletion-minimality: dropping any single leaf from a bundle breaks sufficiency. -/
theorem gap_bundles_deletion_minimal :
    deletionMinimal .GAP_TARGET gapBundles = true := by decide

theorem wallII_bundles_deletion_minimal :
    deletionMinimal .WALL_II_GAP wallIIBundles = true := by decide

theorem wallI_bundles_deletion_minimal :
    deletionMinimal .WALL_I_GAP wallIBundles = true := by decide

theorem exist_bundles_deletion_minimal :
    deletionMinimal .EXIST_AXIOMATIC_SU2 existBundles = true := by decide

theorem clay_bundles_deletion_minimal :
    deletionMinimal .CLAY_SU2 clayBundles = true := by decide

theorem clayAll_bundles_deletion_minimal :
    deletionMinimal .CLAY_ALL_G clayAllBundles = true := by decide

/-- Exact counts. -/
theorem bundle_counts :
    gapBundles.length = 7 ∧ wallIIBundles.length = 6 ∧ wallIBundles.length = 1 ∧
    existBundles.length = 1 ∧ clayBundles.length = 7 ∧ clayAllBundles.length = 7 ∧
    existPack.length = 8 := by decide

theorem node_rule_counts :
    allNodes.length = 56 ∧ rules.length = 16 ∧
    (allNodes.filter (fun n => decide (kind n = .openLeaf))).length = 26 ∧
    (allNodes.filter (fun n => decide (kind n = .accepted))).length = 21 ∧
    (allNodes.filter (fun n => decide (kind n = .derivedNode))).length = 9 := by decide

/-- Every rule endpoint is a declared node; no rule outputs an OPEN leaf. -/
theorem rules_wellformed :
    rules.all (fun r => inList r.out allNodes &&
      r.inputs.all (fun i => inList i allNodes)) = true := by decide

theorem no_rule_outputs_open :
    rules.all (fun r => !(decide (kind r.out = .openLeaf))) = true := by decide

/-- No target is derivable from accepted results alone (all leaves OPEN). -/
theorem wallI_not_from_accepted : derives acceptedOnly .WALL_I_GAP = false := by decide

theorem wallII_not_from_accepted : derives acceptedOnly .WALL_II_GAP = false := by decide

theorem gap_not_from_accepted : derives acceptedOnly .GAP_TARGET = false := by decide

theorem exist_not_from_accepted : derives acceptedOnly .EXIST_AXIOMATIC_SU2 = false := by decide

theorem clay_not_from_accepted : derives acceptedOnly .CLAY_SU2 = false := by decide

theorem clayAll_not_from_accepted : derives acceptedOnly .CLAY_ALL_G = false := by decide

/-- Inductive form of non-derivability from accepted results alone. -/
theorem gap_underivable_from_accepted : ¬ Derivable acceptedOnly .GAP_TARGET :=
  underivable_of_false acceptedOnly gap_not_from_accepted

theorem clay_underivable_from_accepted : ¬ Derivable acceptedOnly .CLAY_SU2 :=
  underivable_of_false acceptedOnly clay_not_from_accepted

/-! ### Minimal cut sets -/

/-- All OPEN leaves are assumed closed except those in `c`. -/
def closedExcept (c : List Node) : Node → Bool := fun n => !(inList n c)

def cutBlocks (target : Node) (c : List Node) : Bool := !(derives (closedExcept c) target)

def cutMinimal (target : Node) (c : List Node) : Bool :=
  cutBlocks target c && c.all (fun x => derives (closedExcept (removeOne x c)) target)

/-- The 18 inclusion-minimal cut sets for `GAP_TARGET`. -/
def gapCuts : List (List Node) :=
  [ [.DEF44_LIMIT, .E_WILSON, .FT_W],
    [.DEF44_LIMIT, .E_WILSON, .H2_DIAG_IR],
    [.CUBE_D_ALPHA, .E_WILSON, .FT_W, .REG_AC],
    [.CUBE_D_ALPHA, .E_WILSON, .H2_DIAG_IR, .REG_AC],
    [.E_WILSON, .FT_W, .N_U_RATIO_LOWER, .REG_AC],
    [.E_WILSON, .H2_DIAG_IR, .N_U_RATIO_LOWER, .REG_AC],
    [.BP_F_WILSON, .BP_LOC_WILSON_TUNING, .CUBE_D_ALPHA, .E_WILSON, .GS2_W_POSTERIOR_MIXING, .H2_DIAG_IR],
    [.BP_F_WILSON, .BP_LOC_WILSON_TUNING, .CUBE_D_ALPHA, .E_WILSON, .H2_DIAG_IR, .H2_W_SUMMABLE],
    [.BP_F_WILSON, .BP_LOC_WILSON_TUNING, .E_WILSON, .GS2_W_POSTERIOR_MIXING, .H2_DIAG_IR, .N_U_RATIO_LOWER],
    [.BP_F_WILSON, .BP_LOC_WILSON_TUNING, .E_WILSON, .H2_DIAG_IR, .H2_W_SUMMABLE, .N_U_RATIO_LOWER],
    [.BP_LOC_WILSON_TUNING, .CUBE_D_ALPHA, .E_WILSON, .GS2_W_POSTERIOR_MIXING, .H2_DIAG_IR, .LD_WILSON],
    [.BP_LOC_WILSON_TUNING, .CUBE_D_ALPHA, .E_WILSON, .GS2_W_POSTERIOR_MIXING, .H2_DIAG_IR, .SC_GIBBS_WILSON],
    [.BP_LOC_WILSON_TUNING, .CUBE_D_ALPHA, .E_WILSON, .H2_DIAG_IR, .H2_W_SUMMABLE, .LD_WILSON],
    [.BP_LOC_WILSON_TUNING, .CUBE_D_ALPHA, .E_WILSON, .H2_DIAG_IR, .H2_W_SUMMABLE, .SC_GIBBS_WILSON],
    [.BP_LOC_WILSON_TUNING, .E_WILSON, .GS2_W_POSTERIOR_MIXING, .H2_DIAG_IR, .LD_WILSON, .N_U_RATIO_LOWER],
    [.BP_LOC_WILSON_TUNING, .E_WILSON, .GS2_W_POSTERIOR_MIXING, .H2_DIAG_IR, .N_U_RATIO_LOWER, .SC_GIBBS_WILSON],
    [.BP_LOC_WILSON_TUNING, .E_WILSON, .H2_DIAG_IR, .H2_W_SUMMABLE, .LD_WILSON, .N_U_RATIO_LOWER],
    [.BP_LOC_WILSON_TUNING, .E_WILSON, .H2_DIAG_IR, .H2_W_SUMMABLE, .N_U_RATIO_LOWER, .SC_GIBBS_WILSON] ]

def clayCuts : List (List Node) := existPack.map (fun x => [x]) ++ gapCuts

def clayAllCuts : List (List Node) := clayCuts ++ [[.ALL_G_LIFT]]

theorem gap_cuts_ok : gapCuts.all (cutMinimal .GAP_TARGET) = true := by decide

theorem clay_cuts_ok : clayCuts.all (cutMinimal .CLAY_SU2) = true := by decide

theorem clayAll_cuts_ok : clayAllCuts.all (cutMinimal .CLAY_ALL_G) = true := by decide

theorem cut_counts :
    gapCuts.length = 18 ∧ clayCuts.length = 26 ∧ clayAllCuts.length = 27 := by decide

/-! ### Scope-soundness certificates -/

/-- Every minimal gap bundle for `GAP_TARGET` contains at least one actual-Wilson leaf. -/
theorem gap_bundles_scope :
    gapBundles.all (fun b => b.any isActualWilson) = true := by decide

theorem wallII_bundles_scope :
    wallIIBundles.all (fun b => b.any isActualWilson) = true := by decide

/-- Every Clay bundle contains the full 8-leaf existence pack and at least one
actual-Wilson leaf; the existence pack consists of existence-scope leaves. -/
theorem clay_bundles_scope :
    clayBundles.all (fun b => existPack.all (fun x => inList x b) && b.any isActualWilson) = true := by
  decide

theorem exist_pack_scope : existPack.all isExistenceLeaf = true := by decide

/-- Every bundle consists of OPEN leaves only and is nonempty. -/
theorem gap_bundles_open_only :
    gapBundles.all (fun b => decide (0 < b.length) &&
      b.all (fun x => decide (kind x = .openLeaf))) = true := by decide

theorem clayAll_bundles_open_only :
    clayAllBundles.all (fun b => decide (0 < b.length) &&
      b.all (fun x => decide (kind x = .openLeaf))) = true := by decide

/-! ## Part 6. Axiom audit -/

#print axioms C22.D_star_times_C_star
#print axioms C22.delta10_gt_inv8192
#print axioms C22.delta11_lt_inv8192
#print axioms C22.route_ceiling_le
#print axioms C22.route_ceiling_eq
#print axioms C22.route_ceiling_lt_of_gt
#print axioms C22.acyclic_rank_check
#print axioms C22.edge_rank_lt
#print axioms C22.derives_sound
#print axioms C22.derives_complete
#print axioms C22.derives_iff
#print axioms C22.underivable_of_false
#print axioms C22.gap_underivable_from_accepted
#print axioms C22.clay_underivable_from_accepted
#print axioms C22.gap_bundles_sufficient
#print axioms C22.gap_bundles_deletion_minimal
#print axioms C22.clay_bundles_sufficient
#print axioms C22.clay_bundles_deletion_minimal
#print axioms C22.clayAll_bundles_sufficient
#print axioms C22.gap_cuts_ok
#print axioms C22.clay_cuts_ok
#print axioms C22.clayAll_cuts_ok
#print axioms C22.gap_bundles_scope
#print axioms C22.clay_bundles_scope
#print axioms C22.exist_pack_scope
#print axioms C22.no_rule_outputs_open
#print axioms C22.bundle_counts
#print axioms C22.cut_counts
#print axioms C22.node_rule_counts

end C22
