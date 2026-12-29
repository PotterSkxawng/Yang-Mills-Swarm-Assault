/-
  C22Canonical.lean

  Machine-checked finite core of the report canonical shortest actual-Wilson
  proof DAG (earlier report / earlier report: 41 nodes, 16 rules, 29 OPEN leaves).

  Pure Lean 4 core only. No Mathlib import, no unsolved goals, no extra axioms.
  Scope: finite AND-OR graph algebra, acyclicity, exact minimal open-leaf
  bundles (sufficiency + deletion-minimality), evaluator soundness and
  completeness, and scope soundness.  Every actual 4D SU(2) Wilson leaf
  remains OPEN; see REPORT.md and STATEMENT_FIDELITY.md.
-/

set_option linter.unusedVariables false

namespace C22Canonical

/-! ## 1. Canonical 41-node graph (earlier report) -/

inductive Node : Type
  /- 29 OPEN leaves -/
  | B5_READING | B6_READING | SMITH_4_5 | SMITH_5_11 | R47
  | E_SEED | E_HYP | I2
  | H1 | H2_DIAG | DEF44_DIAG | REG_Z_AC
  | FB | RB
  | SD_FRAME | WARD_FRAME | AN_FRAME | SHARP_TIME
  | CB0 | CB1 | UPT | CF_SN | REF_KP | L7_TAIL_TRUNC
  | O4a | O4bplus | O4c | UNIF_C2 | V4_P
  /- 2 closed base nodes: 1 imported printed input, 1 constructible parameter -/
  | BAL_PRINT | UV_FEAS_ETA
  /- 10 additional derived nodes (E_HYP is both a leaf and a derived node) -/
  | BAL_FULL | OS_BASE | E_PLUS | GAP_SEED | GAP_H2 | BRIDGE_H2
  | E1_SCALAR | WIGHTMAN_SCALAR | E1_FRAME | WIGHTMAN_ALL
  deriving DecidableEq, Repr

def isLeaf : Node → Bool
  | .B5_READING | .B6_READING | .SMITH_4_5 | .SMITH_5_11 | .R47
  | .E_SEED | .E_HYP | .I2
  | .H1 | .H2_DIAG | .DEF44_DIAG | .REG_Z_AC
  | .FB | .RB
  | .SD_FRAME | .WARD_FRAME | .AN_FRAME | .SHARP_TIME
  | .CB0 | .CB1 | .UPT | .CF_SN | .REF_KP | .L7_TAIL_TRUNC
  | .O4a | .O4bplus | .O4c | .UNIF_C2 | .V4_P => true
  | _ => false

def isBase : Node → Bool
  | .BAL_PRINT | .UV_FEAS_ETA => true
  | _ => false

def allNodes : List Node :=
  [ .B5_READING, .B6_READING, .SMITH_4_5, .SMITH_5_11, .R47,
    .E_SEED, .E_HYP, .I2,
    .H1, .H2_DIAG, .DEF44_DIAG, .REG_Z_AC,
    .FB, .RB,
    .SD_FRAME, .WARD_FRAME, .AN_FRAME, .SHARP_TIME,
    .CB0, .CB1, .UPT, .CF_SN, .REF_KP, .L7_TAIL_TRUNC,
    .O4a, .O4bplus, .O4c, .UNIF_C2, .V4_P,
    .BAL_PRINT, .UV_FEAS_ETA,
    .BAL_FULL, .OS_BASE, .E_PLUS, .GAP_SEED, .GAP_H2, .BRIDGE_H2,
    .E1_SCALAR, .WIGHTMAN_SCALAR, .E1_FRAME, .WIGHTMAN_ALL ]

/-- Topological rank. Leaves and base nodes have rank 0; only E_HYP is
    simultaneously a leaf (rank 0 assumption) and a derived node (rank 2). -/
def rank : Node → Nat
  | .BAL_FULL | .E_PLUS | .GAP_H2 => 1
  | .OS_BASE | .E_HYP => 2
  | .GAP_SEED | .BRIDGE_H2 | .E1_SCALAR | .E1_FRAME => 3
  | .WIGHTMAN_SCALAR | .WIGHTMAN_ALL => 4
  | _ => 0

structure Rule : Type where
  inputs : List Node
  out : Node
  deriving DecidableEq, Repr

/-- The 16 AND-rules of the report canonical graph. -/
def rules : List Rule :=
  [ ⟨[.BAL_PRINT, .B5_READING, .B6_READING, .SMITH_4_5, .SMITH_5_11], .BAL_FULL⟩, -- R_BAL_FULL
    ⟨[.BAL_FULL, .R47, .UV_FEAS_ETA], .OS_BASE⟩,                                -- R_OS
    ⟨[.E_SEED], .E_PLUS⟩,                                                       -- R_E_DIRECT
    ⟨[.CB0], .E_PLUS⟩,                                                          -- R_E_CB0
    ⟨[.CB1], .E_PLUS⟩,                                                          -- R_E_CB1
    ⟨[.UPT], .E_PLUS⟩,                                                          -- R_E_UPT
    ⟨[.CF_SN, .REF_KP, .L7_TAIL_TRUNC], .E_PLUS⟩,                               -- R_E_POLY
    ⟨[.O4a, .O4bplus, .O4c, .UNIF_C2, .V4_P], .E_PLUS⟩,                         -- R_E_O4
    ⟨[.E_PLUS], .E_HYP⟩,                                                        -- R_EHYP
    ⟨[.OS_BASE, .E_PLUS], .GAP_SEED⟩,                                           -- R_GAP_SEED
    ⟨[.H1, .H2_DIAG, .DEF44_DIAG, .REG_Z_AC], .GAP_H2⟩,                         -- R_GAP_H2
    ⟨[.OS_BASE, .GAP_H2, .FB, .RB], .BRIDGE_H2⟩,                                -- R_BRIDGE_H2
    ⟨[.OS_BASE, .E_HYP, .I2], .E1_SCALAR⟩,                                      -- R_E1_SCALAR
    ⟨[.E1_SCALAR], .WIGHTMAN_SCALAR⟩,                                           -- R_WSCALAR
    ⟨[.OS_BASE, .E_HYP, .I2, .SD_FRAME, .WARD_FRAME, .AN_FRAME], .E1_FRAME⟩,    -- R_E1_FRAME
    ⟨[.E1_FRAME, .SHARP_TIME], .WIGHTMAN_ALL⟩ ]                                 -- R_WALL

theorem acyclic_rank_check :
    rules.all (fun r => r.inputs.all (fun i => decide (rank i < rank r.out))) = true := by
  decide

theorem edge_rank_lt {r : Rule} (hr : r ∈ rules) {i : Node} (hi : i ∈ r.inputs) :
    rank i < rank r.out := by
  have h1 := List.all_eq_true.mp acyclic_rank_check r hr
  have h2 := List.all_eq_true.mp h1 i hi
  exact of_decide_eq_true h2

theorem rank_le_four (n : Node) : rank n ≤ 4 := by
  cases n <;> decide

/-! ## 2. Monotone evaluator, soundness and completeness -/

def inList (n : Node) (l : List Node) : Bool := l.any (fun x => decide (x = n))

def closedBy (l : List Node) : Node → Bool := fun n => inList n l

def removeOne (x : Node) (l : List Node) : List Node :=
  l.filter (fun y => !decide (y = x))

def init (closed : Node → Bool) (n : Node) : Bool :=
  isBase n || (isLeaf n && closed n)

def step (closed : Node → Bool) (f : Node → Bool) (n : Node) : Bool :=
  init closed n || rules.any (fun r => decide (r.out = n) && r.inputs.all f)

def iter (closed : Node → Bool) : Nat → (Node → Bool)
  | 0 => init closed
  | k + 1 => step closed (iter closed k)

/-- Rank max is 4; `iter closed 5` is the exact fixed point. -/
def derives (closed : Node → Bool) (n : Node) : Bool := iter closed 5 n

inductive Derivable (closed : Node → Bool) : Node → Prop
  | base (n : Node) : isBase n = true → Derivable closed n
  | leaf (n : Node) : isLeaf n = true → closed n = true → Derivable closed n
  | rule (r : Rule) : r ∈ rules → (∀ i ∈ r.inputs, Derivable closed i) → Derivable closed r.out

theorem init_sound (closed : Node → Bool) {n : Node} (h : init closed n = true) :
    Derivable closed n := by
  unfold init at h
  rcases Bool.or_eq_true_iff.mp h with hb | hl
  · exact Derivable.base n hb
  · rcases Bool.and_eq_true_iff.mp hl with ⟨hlf, hc⟩
    exact Derivable.leaf n hlf hc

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
  iter_sound closed 5 h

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

theorem derivable_iter (closed : Node → Bool) {n : Node} (hd : Derivable closed n) :
    ∀ k, rank n + 1 ≤ k → iter closed k n = true := by
  induction hd with
  | base n hb =>
      intro k _
      apply iter_of_init closed
      unfold init
      rw [hb]
      simp
  | leaf n hlf hc =>
      intro k _
      apply iter_of_init closed
      unfold init
      rw [hlf, hc]
      simp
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
  derivable_iter closed hd 5 (by have := rank_le_four n; omega)

theorem derives_iff (closed : Node → Bool) (n : Node) :
    derives closed n = true ↔ Derivable closed n :=
  ⟨derives_sound closed, derives_complete closed⟩

theorem underivable_of_false (closed : Node → Bool) {n : Node} (h : derives closed n = false) :
    ¬ Derivable closed n := by
  intro hd
  have ht : derives closed n = true := derives_complete closed hd
  rw [h] at ht
  exact Bool.noConfusion ht

/-! ## 3. Exact minimal open-leaf bundles for the six canonical targets -/

/-- The five mandatory open reading leaves of `OS_BASE`. -/
def os5 : List Node := [.B5_READING, .B6_READING, .SMITH_4_5, .SMITH_5_11, .R47]

def osBaseBundles : List (List Node) := [os5]

def gapH2Bundles : List (List Node) := [[.H1, .H2_DIAG, .DEF44_DIAG, .REG_Z_AC]]

/-- Six E-supply routes, sizes 1,1,1,1,3,5. -/
def eRoutes : List (List Node) :=
  [ [.E_SEED], [.CB0], [.CB1], [.UPT],
    [.CF_SN, .REF_KP, .L7_TAIL_TRUNC],
    [.O4a, .O4bplus, .O4c, .UNIF_C2, .V4_P] ]

/-- `E_HYP` is itself an open leaf alternative, so `E_HYP` has 7 proof bundles. -/
def eHypBundles : List (List Node) := [.E_HYP] :: eRoutes

def gapSeedBundles : List (List Node) := eRoutes.map (fun e => os5 ++ e)

def bridgeH2Bundles : List (List Node) :=
  [os5 ++ [.H1, .H2_DIAG, .DEF44_DIAG, .REG_Z_AC, .FB, .RB]]

def wightmanScalarBundles : List (List Node) :=
  eHypBundles.map (fun e => os5 ++ e ++ [.I2])

def wightmanAllBundles : List (List Node) :=
  eHypBundles.map (fun e => os5 ++ e ++ [.I2, .SD_FRAME, .WARD_FRAME, .AN_FRAME, .SHARP_TIME])

def deletionMinimal (target : Node) (bs : List (List Node)) : Bool :=
  bs.all (fun b => b.all (fun x => !(derives (closedBy (removeOne x b)) target)))

def baseOnly : Node → Bool := fun _ => false

theorem osBase_bundles_sufficient :
    osBaseBundles.all (fun b => derives (closedBy b) .OS_BASE) = true := by decide

theorem gapH2_bundles_sufficient :
    gapH2Bundles.all (fun b => derives (closedBy b) .GAP_H2) = true := by decide

theorem gapSeed_bundles_sufficient :
    gapSeedBundles.all (fun b => derives (closedBy b) .GAP_SEED) = true := by decide

theorem bridgeH2_bundles_sufficient :
    bridgeH2Bundles.all (fun b => derives (closedBy b) .BRIDGE_H2) = true := by decide

theorem wightmanScalar_bundles_sufficient :
    wightmanScalarBundles.all (fun b => derives (closedBy b) .WIGHTMAN_SCALAR) = true := by decide

theorem wightmanAll_bundles_sufficient :
    wightmanAllBundles.all (fun b => derives (closedBy b) .WIGHTMAN_ALL) = true := by decide

theorem osBase_bundles_deletion_minimal :
    deletionMinimal .OS_BASE osBaseBundles = true := by decide

theorem gapH2_bundles_deletion_minimal :
    deletionMinimal .GAP_H2 gapH2Bundles = true := by decide

theorem gapSeed_bundles_deletion_minimal :
    deletionMinimal .GAP_SEED gapSeedBundles = true := by decide

theorem bridgeH2_bundles_deletion_minimal :
    deletionMinimal .BRIDGE_H2 bridgeH2Bundles = true := by decide

theorem wightmanScalar_bundles_deletion_minimal :
    deletionMinimal .WIGHTMAN_SCALAR wightmanScalarBundles = true := by decide

theorem wightmanAll_bundles_deletion_minimal :
    deletionMinimal .WIGHTMAN_ALL wightmanAllBundles = true := by decide

/-- Exact bundle counts and size spectra (earlier report table). -/
theorem canonical_bundle_spectra :
    osBaseBundles.length = 1 ∧ osBaseBundles.map List.length = [5] ∧
    gapH2Bundles.length = 1 ∧ gapH2Bundles.map List.length = [4] ∧
    gapSeedBundles.length = 6 ∧ gapSeedBundles.map List.length = [6, 6, 6, 6, 8, 10] ∧
    bridgeH2Bundles.length = 1 ∧ bridgeH2Bundles.map List.length = [11] ∧
    wightmanScalarBundles.length = 7 ∧
    wightmanScalarBundles.map List.length = [7, 7, 7, 7, 7, 9, 11] ∧
    wightmanAllBundles.length = 7 ∧
    wightmanAllBundles.map List.length = [11, 11, 11, 11, 11, 13, 15] := by
  decide

/-- No target derives from the two closed base nodes (`BAL_PRINT`, `UV_FEAS_ETA`) alone. -/
theorem canonical_none_from_base :
    derives baseOnly .OS_BASE = false ∧
    derives baseOnly .GAP_H2 = false ∧
    derives baseOnly .GAP_SEED = false ∧
    derives baseOnly .BRIDGE_H2 = false ∧
    derives baseOnly .WIGHTMAN_SCALAR = false ∧
    derives baseOnly .WIGHTMAN_ALL = false := by decide

theorem wightmanAll_underivable_from_base :
    ¬ Derivable baseOnly .WIGHTMAN_ALL :=
  underivable_of_false baseOnly (by
    have h := canonical_none_from_base
    exact h.2.2.2.2.2)

/-- Node, leaf, base and rule counts: 41 = 29 + 2 + 10. -/
theorem canonical_counts :
    allNodes.length = 41 ∧ rules.length = 16 ∧
    (allNodes.filter isLeaf).length = 29 ∧
    (allNodes.filter isBase).length = 2 := by decide

theorem canonical_rules_wellformed :
    rules.all (fun r => inList r.out allNodes &&
      r.inputs.all (fun i => inList i allNodes)) = true := by decide

/-- Scope soundness: every listed canonical bundle consists of nonempty OPEN leaves;
    no closed base node (`BAL_PRINT`, `UV_FEAS_ETA`) and no derived node appears;
    in particular the over-coupled `I1_OPE` leaf is absent from all canonical bundles. -/
theorem canonical_bundles_open_only :
    (osBaseBundles ++ gapH2Bundles ++ gapSeedBundles ++ bridgeH2Bundles ++
      wightmanScalarBundles ++ wightmanAllBundles).all
      (fun b => decide (0 < b.length) && b.all isLeaf) = true := by decide

end C22Canonical

/-! ## 4. Axiom audit -/

#print axioms C22Canonical.acyclic_rank_check
#print axioms C22Canonical.edge_rank_lt
#print axioms C22Canonical.derives_sound
#print axioms C22Canonical.derives_complete
#print axioms C22Canonical.derives_iff
#print axioms C22Canonical.underivable_of_false
#print axioms C22Canonical.wightmanAll_underivable_from_base
#print axioms C22Canonical.osBase_bundles_sufficient
#print axioms C22Canonical.gapH2_bundles_sufficient
#print axioms C22Canonical.gapSeed_bundles_sufficient
#print axioms C22Canonical.bridgeH2_bundles_sufficient
#print axioms C22Canonical.wightmanScalar_bundles_sufficient
#print axioms C22Canonical.wightmanAll_bundles_sufficient
#print axioms C22Canonical.osBase_bundles_deletion_minimal
#print axioms C22Canonical.gapH2_bundles_deletion_minimal
#print axioms C22Canonical.gapSeed_bundles_deletion_minimal
#print axioms C22Canonical.bridgeH2_bundles_deletion_minimal
#print axioms C22Canonical.wightmanScalar_bundles_deletion_minimal
#print axioms C22Canonical.wightmanAll_bundles_deletion_minimal
#print axioms C22Canonical.canonical_bundle_spectra
#print axioms C22Canonical.canonical_none_from_base
#print axioms C22Canonical.canonical_counts
#print axioms C22Canonical.canonical_rules_wellformed
#print axioms C22Canonical.canonical_bundles_open_only
