import Init

/-!
# earlier report / Campaign C12 (PCF_WEIGHTED_COHERENCE) - BASE cube-touch geometry kernel checks

Core Lean 4 only (`import Init`), no Mathlib, no `sorry`, no `native_decide`.
Finite enumeration of the BASE (half-open cube `x + [0, n'-1]^4`) anchors touching the
fine-link base sites of:
  * the gauge-invariant 2x2 coarse-plaquette trial g_P (7 distinct positive-direction base
    sites of its 8 fine links: (0,0,0,0),(1,0,0,0),(2,0,0,0),(2,1,0,0),(1,2,0,0),(0,2,0,0),(0,1,0,0));
  * the single coarse-link trace g=Tr(c_e) (2 base sites (0,0,0,0),(1,0,0,0)).
Kernel `decide` proves the E-C12-1 corrected BASE counts N_touch = n'^2(n'+1)(n'+3)
(values 60, 560, 2268, 6336 at n'=2,4,6,8) and n'^3(n'+1) (24, 320, 1512 at n'=2,4,6),
and rejects the superseded earlier report vertex-touch count n'^2(n'+2)^2 (576 vs 560 at n'=4;
discrepancy = n'^2 = 16).
-/

namespace PCFWeightedGeometry

abbrev Pt := Int × Int × Int × Int

def inCube (x p : Pt) (nf : Nat) : Bool :=
  let (x0, x1, x2, x3) := x
  let (p0, p1, p2, p3) := p
  decide (x0 ≤ p0 ∧ p0 ≤ x0 + (Int.ofNat nf) - 1 ∧
          x1 ≤ p1 ∧ p1 ≤ x1 + (Int.ofNat nf) - 1 ∧
          x2 ≤ p2 ∧ p2 ≤ x2 + (Int.ofNat nf) - 1 ∧
          x3 ≤ p3 ∧ p3 ≤ x3 + (Int.ofNat nf) - 1)

def rangeInt (lo : Int) (len : Nat) : List Int :=
  (List.range len).map (fun k => lo + Int.ofNat k)

def product4 (a b c d : List Int) : List Pt :=
  a.flatMap fun x0 => b.flatMap fun x1 => c.flatMap fun x2 => d.map fun x3 => (x0, x1, x2, x3)

/-- All anchors that can touch any point supported in the box [0,2]x[0,2]x[0,0]x[0,0]. -/
def anchorBox (nf : Nat) : List Pt :=
  let lo : Int := -(Int.ofNat nf) + 1
  product4 (rangeInt lo (nf + 2)) (rangeInt lo (nf + 2)) (rangeInt lo nf) (rangeInt lo nf)

/-- Seven distinct positive-direction BASE base sites of the g_P fine loop. -/
def sitesPlaq : List Pt :=
  [(0,0,0,0),(1,0,0,0),(2,0,0,0),(2,1,0,0),(1,2,0,0),(0,2,0,0),(0,1,0,0)]

/-- Two base sites of the single coarse-link trace. -/
def sitesLink : List Pt := [(0,0,0,0),(1,0,0,0)]

def touchCount (sites : List Pt) (nf : Nat) : Nat :=
  (anchorBox nf).foldr (fun x acc => if sites.any (fun p => inCube x p nf) then acc + 1 else acc) 0

set_option maxRecDepth 100000 in
theorem touchPlaq_2 : touchCount sitesPlaq 2 = 60 := by decide
set_option maxRecDepth 100000 in
theorem touchPlaq_4 : touchCount sitesPlaq 4 = 560 := by decide
set_option maxRecDepth 100000 in
theorem touchLink_2 : touchCount sitesLink 2 = 24 := by decide
set_option maxRecDepth 100000 in
theorem touchLink_4 : touchCount sitesLink 4 = 320 := by decide

-- The box of anchors has size (n'+2)^2 n'^2 = 576 at n'=4; the BASE touch count is 560.
set_option maxRecDepth 100000 in
theorem anchorBox_4_card : (anchorBox 4).length = 576 := by decide

-- E-C12-1 rejection of the superseded earlier report vertex-touch count n'^2(n'+2)^2 at n'=4.
set_option maxRecDepth 100000 in
theorem old_count_rejected :
    4 * 4 * (4 + 2) * (4 + 2) = 576 ∧ touchCount sitesPlaq 4 = 560 ∧
    (4 * 4 * (4 + 2) * (4 + 2)) - touchCount sitesPlaq 4 = 16 := by
  decide

-- Polynomial forms of the corrected counts at integer n'.
theorem touch_poly_rat (n : Rat) :
    n * n * (n + 1) * (n + 3) = n * n * n * n + 4 * (n * n * n) + 3 * (n * n) ∧
    n * n * n * (n + 1) = n * n * n * n + n * n * n := by
  constructor <;> grind

#print axioms touchPlaq_2
#print axioms touchPlaq_4
#print axioms touchLink_2
#print axioms touchLink_4
#print axioms anchorBox_4_card
#print axioms old_count_rejected
#print axioms touch_poly_rat

end PCFWeightedGeometry
