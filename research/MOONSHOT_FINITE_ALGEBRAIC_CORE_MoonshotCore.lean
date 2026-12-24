import Init

/-!
# MoonshotCore

Machine-checked finite algebraic core: Thue-Morse power-sum certificates,
the explicit strictly positive rational K=2 transfer-matrix pair (integer-scaled
certificate), single-plaquette loop-moment counterexample, and degree-4 RG
coefficient identities. Pure Init, exact Int/Nat, no Mathlib, no sorry, no axioms.
-/

namespace YM.MoonshotCore

/-! ## Finite sums and lists -/

def psum (l : List Nat) (r : Nat) : Nat :=
  l.foldl (fun acc x => acc + x ^ r) 0

mutual
def altA : Nat → List Nat
  | 0 => [0]
  | m + 1 => altA m ++ (altB m).map (fun x => x + 2 ^ m)
def altB : Nat → List Nat
  | 0 => []
  | m + 1 => altB m ++ (altA m).map (fun x => x + 2 ^ m)
end

def fact : Nat → Int
  | 0 => 1
  | n + 1 => (n + 1 : Int) * fact n

def tmFormula (m : Nat) : Int :=
  (-1 : Int) ^ m * fact m * (2 : Int) ^ (m * (m - 1) / 2)

theorem tmFormula_values :
    tmFormula 1 = -1 ∧ tmFormula 2 = 4 ∧ tmFormula 3 = -48 ∧
    tmFormula 4 = 1536 ∧ tmFormula 5 = -122880 ∧ tmFormula 6 = 23592960 := by
  decide

theorem altA2 : altA 2 = [0, 3] := by decide
theorem altB2 : altB 2 = [1, 2] := by decide
theorem altA3 : altA 3 = [0, 3, 5, 6] := by decide
theorem altB3 : altB 3 = [1, 2, 4, 7] := by decide

theorem thueMorse_m1 :
    psum (altA 1) 0 = psum (altB 1) 0 ∧
    (psum (altA 1) 1 : Int) - (psum (altB 1) 1 : Int) = tmFormula 1 := by
  decide

theorem thueMorse_m2 :
    psum (altA 2) 0 = psum (altB 2) 0 ∧
    psum (altA 2) 1 = psum (altB 2) 1 ∧
    (psum (altA 2) 2 : Int) - (psum (altB 2) 2 : Int) = tmFormula 2 := by
  decide

theorem thueMorse_m3 :
    psum (altA 3) 0 = psum (altB 3) 0 ∧
    psum (altA 3) 1 = psum (altB 3) 1 ∧
    psum (altA 3) 2 = psum (altB 3) 2 ∧
    (psum (altA 3) 3 : Int) - (psum (altB 3) 3 : Int) = tmFormula 3 := by
  decide

theorem thueMorse_m4 :
    psum (altA 4) 0 = psum (altB 4) 0 ∧
    psum (altA 4) 1 = psum (altB 4) 1 ∧
    psum (altA 4) 2 = psum (altB 4) 2 ∧
    psum (altA 4) 3 = psum (altB 4) 3 ∧
    (psum (altA 4) 4 : Int) - (psum (altB 4) 4 : Int) = tmFormula 4 := by
  decide

theorem thueMorse_m5 :
    psum (altA 5) 0 = psum (altB 5) 0 ∧
    psum (altA 5) 1 = psum (altB 5) 1 ∧
    psum (altA 5) 2 = psum (altB 5) 2 ∧
    psum (altA 5) 3 = psum (altB 5) 3 ∧
    psum (altA 5) 4 = psum (altB 5) 4 ∧
    (psum (altA 5) 5 : Int) - (psum (altB 5) 5 : Int) = tmFormula 5 := by
  decide

theorem thueMorse_m6 :
    psum (altA 6) 0 = psum (altB 6) 0 ∧
    psum (altA 6) 1 = psum (altB 6) 1 ∧
    psum (altA 6) 2 = psum (altB 6) 2 ∧
    psum (altA 6) 3 = psum (altB 6) 3 ∧
    psum (altA 6) 4 = psum (altB 6) 4 ∧
    psum (altA 6) 5 = psum (altB 6) 5 ∧
    (psum (altA 6) 6 : Int) - (psum (altB 6) 6 : Int) = tmFormula 6 := by
  decide

/-! ## Integer-matrix helpers for the K=2 transfer pair -/

def sumList : List Int → Int
  | [] => 0
  | x :: xs => x + sumList xs

def zipDot : List Int → List Int → Int
  | [], _ => 0
  | _, [] => 0
  | x :: xs, y :: ys => x * y + zipDot xs ys

def col (A : List (List Int)) (j : Nat) : List Int :=
  A.map (fun r => r.getD j 0)

def matTrans (A : List (List Int)) : List (List Int) :=
  [col A 0, col A 1, col A 2, col A 3]

def matMul (A B : List (List Int)) : List (List Int) :=
  A.map (fun r =>
    [zipDot r (col B 0), zipDot r (col B 1), zipDot r (col B 2), zipDot r (col B 3)])

def scaleI (c : Int) (A : List (List Int)) : List (List Int) :=
  A.map (fun r => r.map (fun x => c * x))

def matTrace (A : List (List Int)) : Int :=
  (A.getD 0 []).getD 0 0 + (A.getD 1 []).getD 1 0 +
  (A.getD 2 []).getD 2 0 + (A.getD 3 []).getD 3 0

def allPos : List Int → Bool
  | [] => true
  | x :: xs => decide (0 < x) && allPos xs

theorem allPos_sound : ∀ (xs : List Int), allPos xs = true → ∀ x, x ∈ xs → 0 < x := by
  intro xs
  induction xs with
  | nil => intro _ x hx; cases hx
  | cons y ys ih =>
      intro h x hx
      simp only [allPos, Bool.and_eq_true, decide_eq_true_eq] at h
      simp only [List.mem_cons] at hx
      cases hx with
      | inl hxy => subst hxy; exact h.1
      | inr hmem => exact ih h.2 x hmem

/-! ## Explicit K=2 rational transfer pair, scaled by LA^2, LB^2 -/

def LA2 : Int := 120670225
def LB2 : Int := 352876225

def I4 : List (List Int) :=
  [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]

def MA : List (List Int) :=
  [[10140, -3900, 1400, 825],
   [0, 4225, 8736, 5148],
   [-4225, -9360, 3360, 1980],
   [0, 0, -5577, 9464]]

def MB : List (List Int) :=
  [[6375, 15300, -7800, 4160],
   [-13872, 5780, 5304, 9945],
   [10404, -4335, 7072, 13260],
   [-3400, -8160, -14625, 7800]]

def DA : List (List Int) :=
  [[0,0,0,0],[0,3,0,0],[0,0,5,0],[0,0,0,6]]

def DB : List (List Int) :=
  [[1,0,0,0],[0,2,0,0],[0,0,4,0],[0,0,0,7]]

def NA : List (List Int) :=
  [[59513750, 37202100, 142833000, 7807800],
   [37202100, 594151779, 89285040, 48720672],
   [142833000, 89285040, 342799200, 18738720],
   [7807800, 48720672, 18738720, 692918421]]

def NB : List (List Int) :=
  [[873319825, 212547600, 99159300, 412065000],
   [212547600, 1064100023, 878697564, 185548200],
   [99159300, 878697564, 1576673602, 345657600],
   [412065000, 185548200, 345657600, 1426173700]]

theorem MA_orth : matMul (matTrans MA) MA = scaleI LA2 I4 := by decide
theorem MA_orth_right : matMul MA (matTrans MA) = scaleI LA2 I4 := by decide
theorem MB_orth : matMul (matTrans MB) MB = scaleI LB2 I4 := by decide
theorem MB_orth_right : matMul MB (matTrans MB) = scaleI LB2 I4 := by decide

theorem NA_def : matMul (matMul MA DA) (matTrans MA) = NA := by decide
theorem NB_def : matMul (matMul MB DB) (matTrans MB) = NB := by decide

theorem NA_symmetric : NA = matTrans NA := by decide
theorem NB_symmetric : NB = matTrans NB := by decide

theorem NA_all_positive : allPos NA.flatten = true := by decide
theorem NB_all_positive : allPos NB.flatten = true := by decide

theorem NA_eigen_columns : matMul NA MA = scaleI LA2 (matMul MA DA) := by decide
theorem NB_eigen_columns : matMul NB MB = scaleI LB2 (matMul MB DB) := by decide

theorem NA_trace14 : matTrace NA = 14 * LA2 := by decide
theorem NB_trace14 : matTrace NB = 14 * LB2 := by decide
theorem NA_trace2_70 : matTrace (matMul NA NA) = 70 * LA2 ^ 2 := by decide
theorem NB_trace2_70 : matTrace (matMul NB NB) = 70 * LB2 ^ 2 := by decide
theorem NA_trace3_368 : matTrace (matMul (matMul NA NA) NA) = 368 * LA2 ^ 3 := by decide
theorem NB_trace3_416 : matTrace (matMul (matMul NB NB) NB) = 416 * LB2 ^ 3 := by decide

theorem gap_compare : (6 : Int) * 4 < 7 * 5 := by decide

/-! ## Single-plaquette loop moments (Result 3) -/

def HaarM : Nat → Int
  | 0 => 1
  | 2 => 1
  | 4 => 2
  | 6 => 5
  | _ => 0

def NuM2 : Nat → Int
  | 0 => 2
  | 2 => 2
  | 4 => 4
  | 6 => 11
  | _ => 0

def P : Nat → List Int
  | 1 => [0, 1]
  | 2 => [-2, 0, 1]
  | 3 => [0, -3, 0, 1]
  | 4 => [2, 0, -4, 0, 1]
  | 5 => [0, 5, 0, -5, 0, 1]
  | 6 => [-2, 0, 9, 0, -6, 0, 1]
  | _ => [0]

def evalPolyAux (m : Nat → Int) : Nat → List Int → Int
  | _, [] => 0
  | i, a :: as => a * m i + evalPolyAux m (i + 1) as

def evalPoly (p : List Int) (m : Nat → Int) : Int :=
  evalPolyAux m 0 p

def W2H (n : Nat) : Int := 2 * evalPoly (P n) HaarM
def W2N (n : Nat) : Int := evalPoly (P n) NuM2

theorem loop_raw_moments_match :
    2 * HaarM 0 = NuM2 0 ∧ 2 * HaarM 2 = NuM2 2 ∧ 2 * HaarM 4 = NuM2 4 := by
  decide

theorem loop_raw_moment6_diff : NuM2 6 - 2 * HaarM 6 = 1 := by decide

theorem loop_W2_haar :
    [W2H 1, W2H 2, W2H 3, W2H 4, W2H 5, W2H 6] = [0, -2, 0, 0, 0, 0] := by decide

theorem loop_W2_nu :
    [W2N 1, W2N 2, W2N 3, W2N 4, W2N 5, W2N 6] = [0, -2, 0, 0, 0, 1] := by decide

theorem loop_W2_match_1_5 :
    W2H 1 = W2N 1 ∧ W2H 2 = W2N 2 ∧ W2H 3 = W2N 3 ∧
    W2H 4 = W2N 4 ∧ W2H 5 = W2N 5 := by decide

theorem loop_W2_diff6 : W2N 6 - W2H 6 = 1 := by decide

/-! ## Finite RG coefficient certificate at x^4 (integer cleared) -/

def conv5 (a b : List Int) : List Int :=
  [ a.getD 0 0 * b.getD 0 0,
    a.getD 0 0 * b.getD 1 0 + a.getD 1 0 * b.getD 0 0,
    a.getD 0 0 * b.getD 2 0 + a.getD 1 0 * b.getD 1 0 + a.getD 2 0 * b.getD 0 0,
    a.getD 0 0 * b.getD 3 0 + a.getD 1 0 * b.getD 2 0 + a.getD 2 0 * b.getD 1 0 +
      a.getD 3 0 * b.getD 0 0,
    a.getD 0 0 * b.getD 4 0 + a.getD 1 0 * b.getD 3 0 + a.getD 2 0 * b.getD 2 0 +
      a.getD 3 0 * b.getD 1 0 + a.getD 4 0 * b.getD 0 0 ]

def vsub (a b : List Int) : List Int :=
  [ a.getD 0 0 - b.getD 0 0, a.getD 1 0 - b.getD 1 0,
    a.getD 2 0 - b.getD 2 0, a.getD 3 0 - b.getD 3 0,
    a.getD 4 0 - b.getD 4 0 ]

theorem RG_y_sq_deg4 :
    conv5 [0, 0, 3, 0, -1] [0, 0, 3, 0, -1] = [0, 0, 0, 0, 9] := by
  decide

theorem RG_residual_deg4 :
    conv5 [0, 0, 72, 0, -24] [576, 0, 576, 0, 240] =
      conv5 [0, 0, 576, 0, 384] [72, 0, 0, 0, 9] := by
  decide

theorem RG_mismatch_components_deg4 :
    conv5 [0, 0, 0, 0, 144] [72, 0, 0, 0, 9] = [0, 0, 0, 0, 10368] ∧
    conv5 [0, 0, 0, 0, 9] [576, 0, 576, 0, 240] = [0, 0, 0, 0, 5184] := by
  decide

theorem RG_cleared_mismatch_deg4 :
    vsub [0, 0, 0, 0, 10368] [0, 0, 0, 0, 15552] = [0, 0, 0, 0, -5184] ∧
    (-5184 : Int) * 24 = -124416 := by
  decide

end YM.MoonshotCore
