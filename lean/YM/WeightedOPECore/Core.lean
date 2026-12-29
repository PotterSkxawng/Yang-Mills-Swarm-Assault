import Init

/-!
# YM.WeightedOPECore.Core

Self-contained Lean 4 (`import Init` only; no Mathlib, no incomplete proof placeholders,
no custom axioms, no compiler-trust reduction) rational/finite/algebraic core for Campaign C14:

* exact B4 signed-permutation character arithmetic: `Hom_{B4}(R4⊗V4,V5)=53`,
  `Hom(R4⊗V4,1)=0`, `Hom(R4⊗V4,V4)=0`, `Hom(R4⊗V4,V6big)=0` (AMBIENT `V6big` only),
  `Hom(S1,1)=3`, and ambient first-order `Hom(S1,V6big)=1373`;
* exact channel-margin theorem `sigmaWorst < 2 ↔ w+theta>5 ∧ m+theta>4+kappa`,
  fixed-`d_C<=5` threshold `kappa<1`, and the unique minimal downward-closed
  subtraction set `{0,4,5}` among the seven prefixes of `{0,4,5,6,7,8}`;
* exact geometric-sum identity behind the channel power count;
* finite-atom weighted floor criterion and the `m=k^2` separator ratios;
* finite-volume plaquette counting `24(n'+1)^4 <= 384 n'^4` for `n'>=1`.

Scope guard: this is a formalization of finite/rational/algebraic cores only.
It does NOT formalize analytic limits, actual Wilson `V_6` quotient multiplicities,
or any actual 4D SU(2) Wilson theorem; those remain OPEN.
-/

namespace YM.WeightedOPECore

set_option maxRecDepth 200000

/-! ## 1. Exact channel-margin algebra (C14-L3) -/

/-- Raw OPE channel exponent `sigma(w,d;kappa,theta)`. -/
def sigma (w d kappa theta : Rat) : Rat :=
  max (7 - w - theta) (7 - d + kappa - theta)

/-- Worst remaining channel exponent after removing all `d_C <= m`. -/
def sigmaWorst (w m kappa theta : Rat) : Rat :=
  max (7 - w - theta) (6 - m + kappa - theta)

/-- Exact threshold equivalence: `sigma_worst < 2` iff `w+theta>5` and `m+theta>4+kappa`. -/
theorem sigmaWorst_lt_two_iff (w m kappa theta : Rat) :
    sigmaWorst w m kappa theta < 2 ↔ 5 < w + theta ∧ 4 + kappa < m + theta := by
  unfold sigmaWorst
  grind

/-- Fixed subtraction cutoff `m=5`, `w=7`, `theta=0`: margin is `sigma_worst = max 0 (1+kappa)`. -/
theorem sigmaWorst_fixed_m5_eq (kappa : Rat) :
    sigmaWorst 7 5 kappa 0 = max 0 (1 + kappa) := by
  unfold sigmaWorst
  grind

/-- Fixed `d_C <= 5` subtraction at `w=7, theta=0` has margin `< 2` iff `kappa < 1`. -/
theorem sigmaWorst_fixed_m5_iff (kappa : Rat) :
    sigmaWorst 7 5 kappa 0 < 2 ↔ kappa < 1 := by
  rw [sigmaWorst_lt_two_iff]
  grind

theorem sigma_w7_d0 : sigma 7 0 0 0 = 7 := by unfold sigma; grind
theorem sigma_w7_d4 : sigma 7 4 0 0 = 3 := by unfold sigma; grind
theorem sigma_w7_d5 : sigma 7 5 0 0 = 2 := by unfold sigma; grind
theorem sigma_w7_d6 : sigma 7 6 0 0 = 1 := by unfold sigma; grind
theorem sigma_w7_d7 : sigma 7 7 0 0 = 0 := by unfold sigma; grind
theorem sigma_w7_d8 : sigma 7 8 0 0 = 0 := by unfold sigma; grind

/-- Allowed channel dimensions and their seven downward-closed prefixes. -/
def dimsC14 : List Nat := [0, 4, 5, 6, 7, 8]

def prefixesC14 : List (List Nat) :=
  [[], [0], [0, 4], [0, 4, 5], [0, 4, 5, 6], [0, 4, 5, 6, 7], [0, 4, 5, 6, 7, 8]]

/-- Worst `sigma` at `(w,kappa,theta)=(7,0,0)` over the dimensions left unremoved. -/
def worstSigmaPrefix (rem : List Nat) : Rat :=
  match dimsC14.filter (fun d => !rem.contains d) with
  | [] => 0
  | d :: _ => sigma 7 (d : Rat) 0 0

/-- Downward-closed prefixes claimed to pass `sigma_worst < 2` at `(w,kappa,theta)=(7,0,0)`. -/
def passingPrefixes : List (List Nat) :=
  [[0, 4, 5], [0, 4, 5, 6], [0, 4, 5, 6, 7], [0, 4, 5, 6, 7, 8]]

theorem prefixes_count : prefixesC14.length = 7 := by decide

theorem worstSigmaPrefix_nil : worstSigmaPrefix [] = 7 := by
  unfold worstSigmaPrefix dimsC14 sigma; simp; grind
theorem worstSigmaPrefix_0 : worstSigmaPrefix [0] = 3 := by
  unfold worstSigmaPrefix dimsC14 sigma; simp; grind
theorem worstSigmaPrefix_04 : worstSigmaPrefix [0, 4] = 2 := by
  unfold worstSigmaPrefix dimsC14 sigma; simp; grind
theorem worstSigmaPrefix_045 : worstSigmaPrefix [0, 4, 5] = 1 := by
  unfold worstSigmaPrefix dimsC14 sigma; simp; grind
theorem worstSigmaPrefix_0456 : worstSigmaPrefix [0, 4, 5, 6] = 0 := by
  unfold worstSigmaPrefix dimsC14 sigma; simp; grind
theorem worstSigmaPrefix_04567 : worstSigmaPrefix [0, 4, 5, 6, 7] = 0 := by
  unfold worstSigmaPrefix dimsC14 sigma; simp; grind
theorem worstSigmaPrefix_045678 : worstSigmaPrefix [0, 4, 5, 6, 7, 8] = 0 := by
  unfold worstSigmaPrefix dimsC14; simp

/-- Exactly the four listed prefixes pass `sigma_worst < 2`. -/
theorem passing_prefixes_iff (p : List Nat) (hp : p ∈ prefixesC14) :
    p ∈ passingPrefixes ↔ worstSigmaPrefix p < 2 := by
  simp only [prefixesC14, passingPrefixes, List.mem_cons, List.not_mem_nil,
    or_false] at hp ⊢
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · simp only [worstSigmaPrefix_nil]; grind
  · simp only [worstSigmaPrefix_0]; grind
  · simp only [worstSigmaPrefix_04]; grind
  · simp only [worstSigmaPrefix_045]; grind
  · simp only [worstSigmaPrefix_0456]; grind
  · simp only [worstSigmaPrefix_04567]; grind
  · simp only [worstSigmaPrefix_045678]; grind

theorem passing_prefixes_count : passingPrefixes.length = 4 := by decide

/-- Every passing prefix contains the full low-grade subtraction set `{0,4,5}`. -/
theorem passing_prefixes_contain_045 :
    passingPrefixes.all (fun p => [0, 4, 5].all (fun x => p.contains x)) = true := by
  decide

theorem prefix_045_member : [0, 4, 5] ∈ passingPrefixes := by decide

/-- Hence `{0,4,5}` is the unique inclusion-minimal passing downward-closed subtraction set. -/
theorem minimal_subtraction_045 :
    [0, 4, 5] ∈ passingPrefixes ∧
      ∀ p ∈ passingPrefixes, 0 ∈ p ∧ 4 ∈ p ∧ 5 ∈ p := by
  constructor
  · exact prefix_045_member
  · intro p hp
    have hall := passing_prefixes_contain_045
    rw [List.all_eq_true] at hall
    have h1 := hall p hp
    rw [List.all_eq_true] at h1
    constructor
    · exact List.contains_iff_mem.mp (h1 0 (by decide))
    · constructor
      · exact List.contains_iff_mem.mp (h1 4 (by decide))
      · exact List.contains_iff_mem.mp (h1 5 (by decide))

/-! ## 2. Exact geometric sums behind the channel power count -/

def geomSum (r : Rat) : Nat → Rat
  | 0 => 0
  | N + 1 => geomSum r N + r ^ N

theorem geom_sum_mul (r : Rat) (N : Nat) :
    (r - 1) * geomSum r N = r ^ N - 1 := by
  induction N with
  | zero => simp [geomSum]; grind
  | succ N ih =>
      simp only [geomSum, Rat.pow_succ]
      rw [Rat.mul_add, ih]
      grind

theorem geom_sum_closed (r : Rat) (hr : r ≠ 1) (N : Nat) :
    geomSum r N = (r ^ N - 1) / (r - 1) := by
  have h := geom_sum_mul r N
  have hne : r - 1 ≠ 0 := by grind
  rw [← h, Rat.mul_comm (r - 1) (geomSum r N), Rat.mul_div_cancel hne]

/-! ## 3. Finite-atom weighted floor criterion and `m=k^2` separator (C14-L5/L7) -/

/-- Pointwise floor criterion: a floor `b` is dominated by an admissible weight `w <= C p`
    at an atom of mass `p` iff `b <= C p`. -/
theorem weighted_floor_criterion (b p C : Rat) :
    (∃ w : Rat, b ≤ w ∧ w ≤ C * p) ↔ b ≤ C * p := by
  constructor
  · rintro ⟨w, hbw, hwC⟩
    grind
  · intro h
    exact ⟨b, by grind, h⟩

/-- Atom-wise finite-family floor criterion. -/
theorem weighted_floor_criterion_family (ι : Type) (b p : ι → Rat) (C : Rat) :
    (∃ w : ι → Rat, (∀ i, b i ≤ w i) ∧ (∀ i, w i ≤ C * p i)) ↔
      ∀ i, b i ≤ C * p i := by
  constructor
  · rintro ⟨w, hb, hC⟩ i
    grind
  · intro h
    exact ⟨b, fun i => by grind, h⟩

def wpdRatio (p w : Rat) : Rat := w / p
def l2SqRatio (p w : Rat) : Rat := w ^ 2 / p

/-- `m=k^2` equal atoms with `p=1/k^2`, `w=1/k`: WPD ratio is `k`. -/
theorem counterexample_wpdRatio (k : Rat) (hk : 0 < k) :
    wpdRatio (1 / (k ^ 2)) (1 / k) = k := by
  unfold wpdRatio
  simp only [Rat.div_def]
  have hk0 : k ≠ 0 := by grind
  grind

/-- Same `m=k^2` atoms: the squared `L1 -> L2` sharp norm `w^2/p` equals `1` for every `k`. -/
theorem counterexample_l2SqRatio (k : Rat) (hk : 0 < k) :
    l2SqRatio (1 / (k ^ 2)) (1 / k) = 1 := by
  unfold l2SqRatio
  simp only [Rat.div_def]
  have hk0 : k ≠ 0 := by grind
  grind

/-- `1/k^2 > 0` for `k > 0`. -/
theorem counterexample_positive_mass (k : Rat) (hk : 0 < k) :
    0 < (1 : Rat) / (k ^ 2) := by
  have hk2 : 0 < k ^ 2 := by
    have h2 : k ^ 2 = k * k := by rw [Rat.pow_succ]; simp
    rw [h2]
    exact Rat.mul_pos hk hk
  rw [Rat.div_def]
  have h1 : (0 : Rat) < 1 := by decide
  have h2 : 0 < (k ^ 2)⁻¹ := Rat.inv_pos.mpr hk2
  exact Rat.mul_pos h1 h2

/-! ## 4. Finite-volume plaquette counting (C14-L1/L6) -/

/-- Elementary counting bound `N_P(B) <= 24(n'+1)^4 <= 384 n'^4` for `n' >= 1`. -/
theorem block_plaquette_count (n : Nat) (hn : 1 ≤ n) :
    24 * (n + 1) ^ 4 ≤ 384 * n ^ 4 := by
  have h1 : n + 1 ≤ 2 * n := by omega
  have h2 : (n + 1) ^ 4 ≤ (2 * n) ^ 4 := Nat.pow_le_pow_left h1 4
  have h3 : (2 * n) ^ 4 = 16 * n ^ 4 := by grind
  rw [h3] at h2
  have h4 : 24 * (n + 1) ^ 4 ≤ 24 * (16 * n ^ 4) := Nat.mul_le_mul_left 24 h2
  have h5 : 24 * (16 * n ^ 4) = 384 * n ^ 4 := by grind
  omega

/-! ## 5. Exact B4 signed-permutation character arithmetic (C14-L2) -/

def allLists4 : List (List Nat) :=
  [0, 1, 2, 3].flatMap fun a =>
    [0, 1, 2, 3].flatMap fun b =>
      [0, 1, 2, 3].flatMap fun c =>
        [0, 1, 2, 3].map fun d => [a, b, c, d]

def nodupB : List Nat → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && nodupB xs

def isPerm4 (l : List Nat) : Bool :=
  l.length == 4 && l.all (fun x => x < 4) && nodupB l

def perms4 : List (List Nat) := allLists4.filter isPerm4

def allSigns : List (List Int) :=
  [1, -1].flatMap fun a =>
    [1, -1].flatMap fun b =>
      [1, -1].flatMap fun c =>
        [1, -1].map fun d => [a, b, c, d]

def signedPerms : List (List Nat × List Int) :=
  perms4.flatMap fun p => allSigns.map fun s => (p, s)

theorem perms4_count : perms4.length = 24 := by decide
theorem perms4_nodup : perms4.Nodup := by decide
theorem allSigns_count : allSigns.length = 16 := by decide
theorem allSigns_nodup : allSigns.Nodup := by decide

def monoStep (p : List Nat) (s : List Int) (st : Nat × Int) : Nat × Int :=
  let idx := st.1
  let prod := st.2
  (p.getD idx 0, prod * s.getD idx 1)

def monoIter (p : List Nat) (s : List Int) : Nat → Nat × Int → Nat × Int
  | 0, st => st
  | k + 1, st => monoIter p s k (monoStep p s st)

def traceCoeff (p : List Nat) (s : List Int) (k i : Nat) : Int :=
  let st := monoIter p s k (i, 1)
  if st.1 == i then st.2 else 0

def tracePow (p : List Nat) (s : List Int) (k : Nat) : Int :=
  (List.range 4).foldl (fun acc i => acc + traceCoeff p s k i) 0

def p1c (p : List Nat) (s : List Int) : Int := tracePow p s 1
def p2c (p : List Nat) (s : List Int) : Int := tracePow p s 2
def p3c (p : List Nat) (s : List Int) : Int := tracePow p s 3
def p4c (p : List Nat) (s : List Int) : Int := tracePow p s 4
def p5c (p : List Nat) (s : List Int) : Int := tracePow p s 5
def p6c (p : List Nat) (s : List Int) : Int := tracePow p s 6

def chiR (p : List Nat) (s : List Int) : Int := p1c p s
def chiL2 (p : List Nat) (s : List Int) : Int := (p1c p s ^ 2 - p2c p s) / 2
def chiL3 (p : List Nat) (s : List Int) : Int :=
  (p1c p s ^ 3 - 3 * p1c p s * p2c p s + 2 * p3c p s) / 6
def q2c (p : List Nat) (s : List Int) : Int := (p2c p s ^ 2 - p4c p s) / 2
def q3c (p : List Nat) (s : List Int) : Int := (p3c p s ^ 2 - p6c p s) / 2
def chiL3L2 (p : List Nat) (s : List Int) : Int :=
  (chiL2 p s ^ 3 - 3 * chiL2 p s * q2c p s + 2 * q3c p s) / 6
def chiSym2R (p : List Nat) (s : List Int) : Int := (p1c p s ^ 2 + p2c p s) / 2
def chiDF (p : List Nat) (s : List Int) : Int := chiR p s * chiL2 p s - chiL3 p s
def chiV4 (p : List Nat) (s : List Int) : Int := (chiL2 p s ^ 2 + q2c p s) / 2
def chiV5 (p : List Nat) (s : List Int) : Int := chiL2 p s * chiDF p s
def chiJ4amb (p : List Nat) (s : List Int) : Int := chiSym2R p s * chiL2 p s
def chiV6big (p : List Nat) (s : List Int) : Int :=
  chiL3L2 p s + chiL2 p s * chiJ4amb p s + chiDF p s * chiDF p s
def chiOp (p : List Nat) (s : List Int) : Int := chiR p s * chiV4 p s
def chiS1 (p : List Nat) (s : List Int) : Int := chiR p s * chiR p s * chiV4 p s

def chSum (f : List Nat → List Int → Int) : Int :=
  signedPerms.foldl (fun acc (ps : List Nat × List Int) => acc + f ps.1 ps.2) 0

def homCount (f : List Nat → List Int → Int) : Int := chSum f / 384

def idP : List Nat := [0, 1, 2, 3]
def idS : List Int := [1, 1, 1, 1]

theorem B4_card : signedPerms.length = 384 := by decide

theorem B4_dims :
    chiR idP idS = 4 ∧ chiL2 idP idS = 6 ∧ chiL3 idP idS = 4 ∧
      chiV4 idP idS = 21 ∧ chiDF idP idS = 20 ∧ chiV5 idP idS = 120 ∧
      chiV6big idP idS = 780 ∧ chiOp idP idS = 84 ∧ chiS1 idP idS = 336 := by
  decide

/-- Order-zero `d_C=0` channel vanishes: `Hom_{B4}(R4⊗V4, 1) = 0`. -/
theorem B4_d0_zero : homCount (fun p s => chiOp p s * 1) = 0 := by decide
/-- Order-zero `d_C=4` channel vanishes: `Hom_{B4}(R4⊗V4, V4) = 0`. -/
theorem B4_d4_zero : homCount (fun p s => chiOp p s * chiV4 p s) = 0 := by decide
/-- Order-zero `d_C=5` channel multiplicity is `53`: `Hom_{B4}(R4⊗V4, V5) = 53`. -/
theorem B4_d5_53 : homCount (fun p s => chiOp p s * chiV5 p s) = 53 := by decide
/-- Order-zero `d_C=6` vanishes on the AMBIENT `V6big`: `Hom_{B4}(R4⊗V4, V6big) = 0`. -/
theorem B4_d6big_zero : homCount (fun p s => chiOp p s * chiV6big p s) = 0 := by decide
/-- Trivial-representation multiplicity in the first-order source: `Hom_{B4}(S1, 1) = 3`. -/
theorem B4_S1_trivial : homCount chiS1 = 3 := by decide
/-- Ambient first-order multiplicity: `Hom_{B4}(S1, V6big) = 1373` (ambient-only). -/
theorem B4_S1_V6big : homCount (fun p s => chiS1 p s * chiV6big p s) = 1373 := by decide

end YM.WeightedOPECore
