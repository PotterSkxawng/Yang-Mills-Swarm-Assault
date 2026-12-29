import Init

/-!
# Machine-checked rational and finite synthesis core for Campaign C24
# (report verdict firewall, 24-row G-status certificate, and exact public-card constants)

This file formalizes the finite/rational core used by the report C24 synthesis lanes.
It imports only `Init` (core Lean 4, no Mathlib, no `sorry`, no new axioms):

* `Label`, `Scope`, `Card`, `Card.valid`: the six-label verdict contract, scope
  tags, and the scope firewall predicate for integrator cards.
* `NodeState`, `foldMeet`, `closureState`: the three-state closure lattice
  (`openLeaf` absorbing, `conditional`, `closed` identity), with the theorem
  `foldMeet_open_mem` and the consequence `closure_open_if_any_open`.
* `valid_blocks_open`, `valid_closes_requires`, `badPromotion_rejected`: an
  OPEN premise/leaf can never be promoted into a closed G-row by a valid card.
* `w51GlobalRows`, `w51GlobalRows_length`, `w51GlobalRows_ids`,
  `w51GlobalRows_all_open`, `w51_no_closed_row`: the finite certificate that the
  24 report global rows G1..G24 are all OPEN.
* `publicCardRegistry`, `registry_all_valid`, `registry_no_g_closed`,
  `registry_scoped_actual_wilson_proved`, `registry_has_open_blocker`: a
  concrete registry of strongest-scope cards, all well-scoped, none closing a
  global row, including scoped actual-Wilson PROVED cards and an OPEN blocker.
* Exact rational identities for public-card constants:
  C05 leading-order `N=120, D=7, R=120/7, L=1/80, W=3/224` (and stale-value
  separations `7/576`, `5/384`; `n'=6` cross-check `585, 57/4, 780/19`);
  C06 quartic ordered-limit constants (`256/81`, `4096/2401`, `81/256`,
  `19648/19683`, `1909504/17294403`, quartic-vs-cubic separation);
  C08 corrected zero-coupling margin (`1+2/n` vs stale `(1+1/n)^2`), anchor
  counts `32,135,384,5120`, separator `9/64`, ceiling `9/16`;
  C15 Carleson tower catalogue at `r=1/2` (`2` geometric, `4` block-geometric).

Nothing here is an actual 4D SU(2) Wilson theorem: the actual-Wilson G-rows
remain OPEN and the concrete registry records exactly that status.
-/

namespace YM.W51.C24

/-! ## Verdict labels, scope tags, and card firewall -/

/-- The six permitted report verdict labels. -/
inductive Label where
  | proved
  | provedConditional
  | proofSketch
  | numerical
  | counterexample
  | open
  deriving DecidableEq, Repr

/-- Scope class of a card; `actualWilson` means the claim is about actual
4D SU(2) Wilson in its stated (possibly fixed-slice/leading-order) scope, not
that a global G-row is closed. -/
inductive Scope where
  | actualWilson
  | finiteTestbed
  | modelClass
  | adjacentDim
  | conditional
  deriving DecidableEq, Repr

/-- A verdict card. `premisesOpen` is true when its closure contains an OPEN
actual-Wilson leaf; `closesG` is true only when the card claims a global report
G-row is closed. -/
structure Card where
  id : Nat
  label : Label
  scope : Scope
  premisesOpen : Bool
  closesG : Bool
  deriving DecidableEq, Repr

/-- Scope firewall: a card claiming to close a global G-row must carry the
PROVED label, actual-Wilson scope, and no OPEN premise/leaf. -/
def Card.valid (c : Card) : Bool :=
  (!c.closesG) ||
    ((!c.premisesOpen) && (c.label == Label.proved) && (c.scope == Scope.actualWilson))

/-- No valid card with an OPEN premise/leaf can close a global row. -/
theorem valid_blocks_open (c : Card) (ho : c.premisesOpen = true) (hv : c.valid = true) :
    c.closesG = false := by
  cases c with
  | mk id label scope premisesOpen closesG =>
    cases closesG with
    | false => rfl
    | true =>
        simp [Card.valid] at hv
        simp at ho
        simp_all

/-- A valid card that does close a global row must be PROVED, actual-Wilson,
and free of OPEN premises. -/
theorem valid_closes_requires (c : Card) (hv : c.valid = true) (hc : c.closesG = true) :
    c.label = Label.proved ∧ c.scope = Scope.actualWilson ∧ c.premisesOpen = false := by
  cases c with
  | mk id label scope premisesOpen closesG =>
    cases closesG with
    | false => simp at hc
    | true =>
        simp [Card.valid] at hv
        simp_all

/-- Soundness corollary in implication form. -/
theorem no_promotion_from_open (c : Card) (ho : c.premisesOpen = true) :
    c.valid = true → c.closesG = false :=
  fun hv => valid_blocks_open c ho hv

/-! ## Closure-state lattice and propagation -/

/-- Closure states under meet: `openLeaf` absorbs, `conditional` beats
`closed`, `closed` is the identity. -/
inductive NodeState where
  | openLeaf
  | conditional
  | closed
  deriving DecidableEq, Repr

/-- Worst-case meet of two closure states. -/
def NodeState.meet : NodeState → NodeState → NodeState
  | .openLeaf, _ => .openLeaf
  | _, .openLeaf => .openLeaf
  | .conditional, _ => .conditional
  | _, .conditional => .conditional
  | .closed, .closed => .closed

theorem meet_comm (a b : NodeState) : NodeState.meet a b = NodeState.meet b a := by
  cases a <;> cases b <;> rfl

theorem meet_assoc (a b c : NodeState) :
    NodeState.meet (NodeState.meet a b) c = NodeState.meet a (NodeState.meet b c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem meet_idem (a : NodeState) : NodeState.meet a a = a := by
  cases a <;> rfl

theorem meet_closed (a : NodeState) : NodeState.meet a .closed = a := by
  cases a <;> rfl

/-- Meet of a finite list of closure states; the empty meet is `closed`. -/
def foldMeet : List NodeState → NodeState
  | [] => .closed
  | s :: rest => NodeState.meet s (foldMeet rest)

/-- If any premise state is `openLeaf`, the fold is `openLeaf`. -/
theorem foldMeet_open_mem (states : List NodeState) (h : NodeState.openLeaf ∈ states) :
    foldMeet states = NodeState.openLeaf := by
  induction states with
  | nil => cases h
  | cons s rest ih =>
      simp only [List.mem_cons] at h
      rcases h with rfl | htail
      · rfl
      · have hfold := ih htail
        simp only [foldMeet, hfold]
        cases s <;> rfl

/-- A fold is `closed` exactly when every member is `closed`. -/
theorem foldMeet_eq_closed_iff (states : List NodeState) :
    foldMeet states = NodeState.closed ↔ states.all (fun s => s == NodeState.closed) = true := by
  induction states with
  | nil => simp [foldMeet]
  | cons s rest ih =>
      cases s with
      | openLeaf => simp [foldMeet, NodeState.meet]
      | conditional =>
          cases h : foldMeet rest <;> simp [foldMeet, NodeState.meet, h]
      | closed =>
          have hmeet : NodeState.meet NodeState.closed (foldMeet rest) = foldMeet rest := by
            cases h : foldMeet rest <;> rfl
          simp [foldMeet, hmeet, ih]

/-- Closure state of a card list: each OPEN-premise card contributes
`openLeaf`, every other card contributes `closed` (no blocker). -/
def closureState (premises : List Card) : NodeState :=
  foldMeet (premises.map (fun c => if c.premisesOpen then NodeState.openLeaf else NodeState.closed))

/-- If a card list contains any OPEN-premise card, its closure state is
`openLeaf`. -/
theorem closure_open_if_any_open (premises : List Card) (c : Card)
    (hc : c ∈ premises) (ho : c.premisesOpen = true) :
    closureState premises = NodeState.openLeaf := by
  apply foldMeet_open_mem
  exact List.mem_map.mpr ⟨c, hc, by simp [ho]⟩

/-- Contrapositive: a closed closure state has no OPEN-premise member. -/
theorem closure_closed_no_open (premises : List Card)
    (hclosed : closureState premises = NodeState.closed) (c : Card)
    (hc : c ∈ premises) : c.premisesOpen = false := by
  cases hpc : c.premisesOpen
  · rfl
  · have hopen := closure_open_if_any_open premises c hc hpc
    rw [hclosed] at hopen
    cases hopen

/-! ## Concrete report global G-row certificate (G1..G24 all OPEN) -/

inductive GStatus where
  | open
  | closed
  deriving DecidableEq, Repr

/-- The 24 global report ledger rows from `campaigns/report/LIVE_LEDGER.md`. -/
def w51GlobalRows : List (Nat × GStatus) :=
  [(1, .open), (2, .open), (3, .open), (4, .open), (5, .open), (6, .open),
   (7, .open), (8, .open), (9, .open), (10, .open), (11, .open), (12, .open),
   (13, .open), (14, .open), (15, .open), (16, .open), (17, .open), (18, .open),
   (19, .open), (20, .open), (21, .open), (22, .open), (23, .open), (24, .open)]

theorem w51GlobalRows_length : w51GlobalRows.length = 24 := by decide

theorem w51GlobalRows_ids :
    w51GlobalRows.map Prod.fst = (List.range 24).map (fun n => n + 1) := by decide

theorem w51GlobalRows_all_open :
    w51GlobalRows.all (fun p => p.2 == GStatus.open) = true := by decide

theorem w51_no_closed_row :
    w51GlobalRows.filter (fun p => p.2 == GStatus.closed) = [] := by decide

/-- Count of closed report global rows is zero. -/
theorem w51_closed_row_count :
    (w51GlobalRows.filter (fun p => p.2 == GStatus.closed)).length = 0 := by decide

/-! ## Concrete public-card registry and firewall checks -/

/-- Registry of representative strongest-scope cards from the report ledgers. The
labels/scopes are those recorded in the campaign verdict cards; none closes a
global G-row. -/
def publicCardRegistry : List Card :=
  [ { id := 1,  label := .proved,            scope := .actualWilson,  premisesOpen := false, closesG := false }, -- C01 fixed-slice ceiling
    { id := 2,  label := .proved,            scope := .actualWilson,  premisesOpen := false, closesG := false }, -- C05 leading-order trial
    { id := 3,  label := .proved,            scope := .actualWilson,  premisesOpen := false, closesG := false }, -- C06 quartic ordered limit
    { id := 4,  label := .proved,            scope := .modelClass,    premisesOpen := false, closesG := false }, -- C02 irrational floor family
    { id := 5,  label := .proved,            scope := .modelClass,    premisesOpen := false, closesG := false }, -- C12 Lean rational core
    { id := 6,  label := .proved,            scope := .modelClass,    premisesOpen := false, closesG := false }, -- C15 ABS hierarchy
    { id := 7,  label := .proved,            scope := .finiteTestbed, premisesOpen := false, closesG := false }, -- C07 finite-torus testbed
    { id := 8,  label := .provedConditional, scope := .conditional,   premisesOpen := true,  closesG := false }, -- C01 consumer card v3
    { id := 9,  label := .counterexample,    scope := .modelClass,    premisesOpen := false, closesG := false }, -- C15 two-state refutation
    { id := 10, label := .counterexample,    scope := .actualWilson,  premisesOpen := false, closesG := false }, -- C05 SCF obstruction
    { id := 11, label := .open,              scope := .actualWilson,  premisesOpen := true,  closesG := false }  -- actual-Wilson status OPEN
  ]

theorem registry_all_valid : publicCardRegistry.all Card.valid = true := by decide

theorem registry_no_g_closed :
    publicCardRegistry.all (fun c => !c.closesG) = true := by decide

theorem registry_length : publicCardRegistry.length = 11 := by decide

/-- The registry contains actual-Wilson scoped PROVED cards that do not close
any global G-row. -/
theorem registry_scoped_actual_wilson_proved :
    (publicCardRegistry.filter (fun c => c.scope == Scope.actualWilson && c.label == Label.proved)).length = 3 := by
  decide

/-- The registry contains an explicit OPEN actual-Wilson blocker. -/
theorem registry_has_open_blocker :
    publicCardRegistry.any (fun c => c.premisesOpen && c.label == Label.open) = true := by decide

/-- Concrete invalid promotion attempt: an OPEN-labelled model-class card with
an OPEN premise tries to close a global row. -/
def badPromotion : Card :=
  { id := 99, label := .open, scope := .modelClass, premisesOpen := true, closesG := true }

theorem badPromotion_rejected : badPromotion.valid = false := by decide

/-- A valid G-closure card derived from the OPEN blocker would be rejected. -/
def promotedFromOpen : Card :=
  { id := 100, label := .proved, scope := .actualWilson, premisesOpen := true, closesG := true }

theorem promotedFromOpen_rejected : promotedFromOpen.valid = false := by decide

theorem proposed_promotion_blocked :
    promotedFromOpen.premisesOpen = true ∧ promotedFromOpen.valid = false := by
  exact ⟨rfl, promotedFromOpen_rejected⟩

/-! ## Exact rational identities: C05 leading-order coarse-plaquette trial -/

/-- C05 numerator `N_1 = n'^2 (7 n'^2 + 8)/16`. -/
def c05N (n : Rat) : Rat := n ^ 2 * (7 * n ^ 2 + 8) / 16

/-- C05 denominator `D = S_1 = n'(5 n' + 8)/16`. -/
def c05D (n : Rat) : Rat := n * (5 * n + 8) / 16

/-- C05 leading-order ratio `R_coh^(1) = n'(7 n'^2 + 8)/(5 n' + 8)`. -/
def c05R (n : Rat) : Rat := n * (7 * n ^ 2 + 8) / (5 * n + 8)

/-- C05 corrected BASE `L` coefficient (factoring out `beta_W^2`). -/
def c05L (n : Rat) : Rat := (5 * n + 8) / (16 * n * (n + 1) * (n + 3))

/-- C05 corrected BASE `W` coefficient (factoring out `beta_W^2`). -/
def c05W (n : Rat) : Rat := (7 * n ^ 2 + 8) / (16 * n ^ 2 * (n + 1) * (n + 3))

theorem c05_N4 : c05N 4 = 120 := by simp [c05N]; grind
theorem c05_D4 : c05D 4 = 7 := by simp [c05D]; grind
theorem c05_R4 : c05R 4 = 120 / 7 := by simp [c05R]; grind
theorem c05_L4 : c05L 4 = 1 / 80 := by simp [c05L]; grind
theorem c05_W4 : c05W 4 = 3 / 224 := by simp [c05W]; grind

theorem c05_N6 : c05N 6 = 585 := by simp [c05N]; grind
theorem c05_D6 : c05D 6 = 57 / 4 := by simp [c05D]; grind
theorem c05_R6 : c05R 6 = 780 / 19 := by simp [c05R]; grind

/-- Stale vertex-touch values `7/576` and `5/384` are distinct from the
corrected BASE values `1/80` and `3/224`. -/
theorem c05_stale_L : c05L 4 ≠ 7 / 576 := by simp [c05L]; grind
theorem c05_stale_W : c05W 4 ≠ 5 / 384 := by simp [c05W]; grind

/-- Cross-multiplied exact ratio identity at `n'=4`: `120 = (120/7)*7`. -/
theorem c05_ratio_4 : c05N 4 = c05R 4 * c05D 4 := by simp [c05N, c05R, c05D]; grind

/-! ## Exact rational identities: C06 quartic ordered-phase constants -/

/-- Quartic ordered-phase constant `A_ord(n0) = (2 n0/(2 n0 - 1))^4`. -/
def c06A (n : Rat) : Rat := (2 * n / (2 * n - 1)) ^ 4

/-- Quartic ordered-phase cap `lambda0 <= (1 - 1/(2 n0))^4`. -/
def c06LambdaCap (n : Rat) : Rat := (1 - 1 / (2 * n)) ^ 4

/-- Boundary-branch variable `x = 16 n0^2/(2 n0 - 1)^4`. -/
def c06X (n : Rat) : Rat := 16 * n ^ 2 / (2 * n - 1) ^ 4

/-- Boundary-branch constant `Gamma_bd = x + x^2/3`. -/
def c06Gamma (n : Rat) : Rat := c06X n + (c06X n) ^ 2 / 3

theorem c06_A2 : c06A 2 = 256 / 81 := by simp [c06A]; grind
theorem c06_A4 : c06A 4 = 4096 / 2401 := by simp [c06A]; grind
theorem c06_cap2 : c06LambdaCap 2 = 81 / 256 := by simp [c06LambdaCap]; grind
theorem c06_X2 : c06X 2 = 64 / 81 := by simp [c06X]; grind
theorem c06_Gamma2 : c06Gamma 2 = 19648 / 19683 := by simp [c06Gamma, c06X]; grind
theorem c06_Gamma4 : c06Gamma 4 = 1909504 / 17294403 := by simp [c06Gamma, c06X]; grind

/-- Superseded cubic values are strictly different from the quartic ones. -/
theorem c06_quartic_ne_cubic_A2 : c06A 2 ≠ (4 / 3 : Rat) ^ 3 := by simp [c06A]; grind
theorem c06_quartic_ne_cubic_cap2 : c06LambdaCap 2 ≠ (3 / 4 : Rat) ^ 3 := by simp [c06LambdaCap]; grind

/-! ## Exact rational identities: C08 corrected constants -/

/-- Corrected zero-coupling margin `1 + 2/n`. -/
def c08Correct (n : Rat) : Rat := 1 + 2 / n

/-- Stale overcounted margin `(1 + 1/n)^2`. -/
def c08Wrong (n : Rat) : Rat := (1 + 1 / n) ^ 2

/-- Exact plaquette anchor union count `n^3 (n + 2)`. -/
def c08Anchors (n : Nat) : Nat := n ^ 3 * (n + 2)

/-- Class-separator coefficient at `(b, m)` with unit `v, L0, n0`. -/
def c08Sep (b m : Rat) : Rat := ((b ^ 2 - 1) ^ 2 / b ^ 4) * m ^ 2

/-- Sharp separator ceiling `(1 - 1/b^2)^2`. -/
def c08Ceiling (b : Rat) : Rat := (1 - 1 / b ^ 2) ^ 2

theorem c08_correct4 : c08Correct 4 = 3 / 2 := by simp [c08Correct]; grind
theorem c08_wrong4 : c08Wrong 4 = 25 / 16 := by simp [c08Wrong]; grind
theorem c08_gap4 : c08Wrong 4 = c08Correct 4 + 1 / 16 := by
  rw [c08_correct4, c08_wrong4]; grind
theorem c08_correct_ne_wrong4 : c08Correct 4 ≠ c08Wrong 4 := by simp [c08Correct, c08Wrong]; grind

theorem c08_anchors2 : c08Anchors 2 = 32 := by decide
theorem c08_anchors3 : c08Anchors 3 = 135 := by decide
theorem c08_anchors4 : c08Anchors 4 = 384 := by decide
theorem c08_anchors8 : c08Anchors 8 = 5120 := by decide

theorem c08_sep_2_half : c08Sep 2 (1 / 2) = 9 / 64 := by simp [c08Sep]; grind
theorem c08_ceiling_2 : c08Ceiling 2 = 9 / 16 := by simp [c08Ceiling]; grind

/-! ## Exact rational identities: C15 Carleson tower catalogue at r = 1/2 -/

/-- C15 geometric-yield Carleson constant `1/(1 - r)` (`r = L^{-gamma}`). -/
def c15Geom (r : Rat) : Rat := 1 / (1 - r)

/-- C15 block-geometric yield constant `2/(1 - r)` for `r^{floor(k/2)}`. -/
def c15Block (r : Rat) : Rat := 2 / (1 - r)

theorem c15_geom_half : c15Geom (1 / 2) = 2 := by simp [c15Geom]; grind
theorem c15_block_half : c15Block (1 / 2) = 4 := by simp [c15Block]; grind

end YM.W51.C24
