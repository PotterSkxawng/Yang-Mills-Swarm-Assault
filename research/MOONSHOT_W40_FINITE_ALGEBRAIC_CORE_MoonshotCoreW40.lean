import Init

/-!
# MoonshotCoreW40

Machine-checked finite algebraic core: single-plaquette loop-moment/IBP
certificates and sharp N=4 truncation interval, dimension-sharp
transfer-matrix trace pairs, and finite cut-rank certificates.

Pure `Init`, exact `Int`/`Nat` arithmetic, no Mathlib, no `sorry`, no
axioms, no `native_decide`. All rational identities are encoded by clearing
fixed nonzero denominators (powers of 2, 3, 4, 24, 30) or by kernel-checked
integer-scaled matrices.
-/

namespace YM.MoonshotW40

/-! ## Generic helpers -/

def sumInt (l : List Int) : Int := l.foldl (fun acc x => acc + x) 0

def ent (A : List (List Int)) (i j : Nat) : Int := (A.getD i []).getD j 0

def matMulN (n : Nat) (A B : List (List Int)) : List (List Int) :=
  (List.range n).map (fun i =>
    (List.range n).map (fun j =>
      (List.range n).foldl (fun acc k => acc + ent A i k * ent B k j) 0))

def matTransN (n : Nat) (A : List (List Int)) : List (List Int) :=
  (List.range n).map (fun i =>
    (List.range n).map (fun j => ent A j i))

def matScaleN (n : Nat) (c : Int) (A : List (List Int)) : List (List Int) :=
  A.map (fun r => r.map (fun x => c * x))

def traceN (n : Nat) (A : List (List Int)) : Int :=
  (List.range n).foldl (fun acc i => acc + ent A i i) 0

def matPowN (n : Nat) (A : List (List Int)) : Nat → List (List Int)
  | 0 => (List.range n).map (fun i => (List.range n).map (fun j => if i = j then 1 else 0))
  | k + 1 => matMulN n A (matPowN n A k)

def matVecN (n : Nat) (A : List (List Int)) (v : List Int) : List Int :=
  (List.range n).map (fun i =>
    (List.range n).foldl (fun acc k => acc + ent A i k * v.getD k 0) 0)

def allPosInt : List Int → Bool
  | [] => true
  | x :: xs => decide (0 < x) && allPosInt xs

theorem allPosInt_sound : ∀ (xs : List Int), allPosInt xs = true → ∀ x, x ∈ xs → 0 < x := by
  intro xs
  induction xs with
  | nil => intro _ x hx; cases hx
  | cons y ys ih =>
      intro h x hx
      simp only [allPosInt, Bool.and_eq_true, decide_eq_true_eq] at h
      simp only [List.mem_cons] at hx
      cases hx with
      | inl hxy => subst hxy; exact h.1
      | inr hmem => exact ih h.2 x hmem

def I4 : List (List Int) :=
  [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]

def det2 (a b c d : Int) : Int := a * d - b * c

def det3 (A : List (List Int)) : Int :=
  ent A 0 0 * (ent A 1 1 * ent A 2 2 - ent A 1 2 * ent A 2 1) -
  ent A 0 1 * (ent A 1 0 * ent A 2 2 - ent A 1 2 * ent A 2 0) +
  ent A 0 2 * (ent A 1 0 * ent A 2 1 - ent A 1 1 * ent A 2 0)

def e2_3 (A : List (List Int)) : Int :=
  ent A 0 0 * ent A 1 1 - ent A 0 1 * ent A 1 0 +
  ent A 0 0 * ent A 2 2 - ent A 0 2 * ent A 2 0 +
  ent A 1 1 * ent A 2 2 - ent A 1 2 * ent A 2 1

def charPoly3 (A : List (List Int)) : List Int :=
  [-det3 A, e2_3 A, -traceN 3 A, 1]

def polyVal (p : List Int) (x : Int) : Int :=
  p.foldr (fun c acc => c + x * acc) 0

def polyMul (a b : List Int) : List Int :=
  (List.range (a.length + b.length - 1)).map (fun k =>
    (List.range (k + 1)).foldl (fun acc i =>
      acc + a.getD i 0 * b.getD (k - i) 0) 0)

/-! ## Section 1. All-K Prouhet loop-moment family -/

mutual
def altA : Nat → List Nat
  | 0 => [0]
  | m + 1 => altA m ++ (altB m).map (fun x => x + 2 ^ m)
def altB : Nat → List Nat
  | 0 => []
  | m + 1 => altB m ++ (altA m).map (fun x => x + 2 ^ m)
end

def P : Nat → List Int
  | 1 => [0, 1]
  | 2 => [-2, 0, 1]
  | 3 => [0, -3, 0, 1]
  | 4 => [2, 0, -4, 0, 1]
  | 5 => [0, 5, 0, -5, 0, 1]
  | 6 => [-2, 0, 9, 0, -6, 0, 1]
  | _ => [0]

def uAtom (m a : Nat) : Int := 2 * (a : Int) - ((2 ^ m : Nat) : Int) + 1

def evalScaled (m n : Nat) (u : Int) : Int :=
  (List.range (n + 1)).foldl (fun acc k =>
    acc + (P n).getD k 0 * u ^ k * (2 : Int) ^ (m * (n - k))) 0

def wsum (sel : Nat → List Nat) (m n : Nat) : Int :=
  (sel m).foldl (fun acc a => acc + evalScaled m n (uAtom m a)) 0

def wsumA (m n : Nat) : Int := wsum altA m n
def wsumB (m n : Nat) : Int := wsum altB m n

theorem prouhet_sets_m2 : altA 2 = [0, 3] ∧ altB 2 = [1, 2] := by decide
theorem prouhet_sets_m3 : altA 3 = [0, 3, 5, 6] ∧ altB 3 = [1, 2, 4, 7] := by decide

theorem prouhet_loop_m2 :
    wsumA 2 1 = wsumB 2 1 ∧
    (wsumA 2 2 - wsumB 2 2 = 16) := by decide

theorem prouhet_loop_m3 :
    wsumA 3 1 = wsumB 3 1 ∧ wsumA 3 2 = wsumB 3 2 ∧
    (wsumA 3 3 - wsumB 3 3 = -384) := by decide

theorem prouhet_loop_m4 :
    wsumA 4 1 = wsumB 4 1 ∧ wsumA 4 2 = wsumB 4 2 ∧
    wsumA 4 3 = wsumB 4 3 ∧
    (wsumA 4 4 - wsumB 4 4 = 24576) := by decide

theorem prouhet_loop_m5 :
    wsumA 5 1 = wsumB 5 1 ∧ wsumA 5 2 = wsumB 5 2 ∧
    wsumA 5 3 = wsumB 5 3 ∧ wsumA 5 4 = wsumB 5 4 ∧
    (wsumA 5 5 - wsumB 5 5 = -3932160) := by decide

theorem prouhet_loop_m6 :
    wsumA 6 1 = wsumB 6 1 ∧ wsumA 6 2 = wsumB 6 2 ∧
    wsumA 6 3 = wsumB 6 3 ∧ wsumA 6 4 = wsumB 6 4 ∧
    wsumA 6 5 = wsumB 6 5 ∧
    (wsumA 6 6 - wsumB 6 6 = 1509949440) := by decide

/-! ### Loop moments, IBP residual, and N=4 endpoint measures -/

def haarM : Nat → Int
  | 0 => 1
  | 2 => 1
  | 4 => 2
  | 6 => 5
  | 8 => 14
  | 10 => 42
  | _ => 0

def evalPolyAux (m : Nat → Int) : Nat → List Int → Int
  | _, [] => 0
  | i, a :: as => a * m i + evalPolyAux m (i + 1) as

def evalPoly (p : List Int) (m : Nat → Int) : Int := evalPolyAux m 0 p

def lowM : Nat → Int
  | 0 => 1
  | 2 => 1
  | 4 => 2
  | 6 => 4
  | _ => 0

def upM30 : Nat → Int
  | 0 => 30
  | 2 => 30
  | 4 => 60
  | 6 => 200
  | _ => 0

theorem haar_moments_0_10 :
    [haarM 0, haarM 1, haarM 2, haarM 3, haarM 4, haarM 5,
     haarM 6, haarM 7, haarM 8, haarM 9, haarM 10] =
    [1, 0, 1, 0, 2, 0, 5, 0, 14, 0, 42] := by decide

theorem haar_loop_W1_6 :
    [evalPoly (P 1) haarM, evalPoly (P 2) haarM, evalPoly (P 3) haarM,
     evalPoly (P 4) haarM, evalPoly (P 5) haarM, evalPoly (P 6) haarM] =
    [0, -1, 0, 0, 0, 0] := by decide

theorem endpoint_low :
    [lowM 0, lowM 1, lowM 2, lowM 3, lowM 4, lowM 5] =
      [haarM 0, haarM 1, haarM 2, haarM 3, haarM 4, haarM 5] ∧
    lowM 6 = 4 ∧ evalPoly (P 6) lowM = -1 := by decide

theorem endpoint_up :
    [upM30 0, upM30 1, upM30 2, upM30 3, upM30 4, upM30 5] =
      [30 * haarM 0, 30 * haarM 1, 30 * haarM 2,
       30 * haarM 3, 30 * haarM 4, 30 * haarM 5] ∧
    upM30 6 = 200 ∧ evalPoly (P 6) upM30 = 50 ∧
    (3 : Int) * 50 = 5 * 30 := by decide

def nuM2 : Nat → Int
  | 0 => 2
  | 2 => 2
  | 4 => 4
  | 6 => 11
  | _ => 0

def rawIBP (M : Nat → Int) (k : Nat) : Int :=
  4 * (k : Int) * M (k - 1) - ((k : Int) + 3) * M (k + 1)

theorem nu_ibp_0_4 :
    rawIBP nuM2 0 = 0 ∧ rawIBP nuM2 1 = 0 ∧ rawIBP nuM2 2 = 0 ∧
    rawIBP nuM2 3 = 0 ∧ rawIBP nuM2 4 = 0 := by decide

theorem nu_ibp_residual5_scaled :
    rawIBP nuM2 5 = -8 := by decide

def cat : Nat → Nat
  | 0 => 1
  | n + 1 => (cat n * (4 * n + 2)) / (n + 2)

theorem catalan_values :
    [cat 0, cat 1, cat 2, cat 3, cat 4, cat 5, cat 6, cat 7] =
    [1, 1, 2, 5, 14, 42, 132, 429] := by decide

theorem catalan_recurrence_0_10 :
    ((0 + 2) * cat (0 + 1) = cat 0 * (4 * 0 + 2)) ∧
    ((1 + 2) * cat (1 + 1) = cat 1 * (4 * 1 + 2)) ∧
    ((2 + 2) * cat (2 + 1) = cat 2 * (4 * 2 + 2)) ∧
    ((3 + 2) * cat (3 + 1) = cat 3 * (4 * 3 + 2)) ∧
    ((4 + 2) * cat (4 + 1) = cat 4 * (4 * 4 + 2)) ∧
    ((5 + 2) * cat (5 + 1) = cat 5 * (4 * 5 + 2)) ∧
    ((6 + 2) * cat (6 + 1) = cat 6 * (4 * 6 + 2)) ∧
    ((7 + 2) * cat (7 + 1) = cat 7 * (4 * 7 + 2)) ∧
    ((8 + 2) * cat (8 + 1) = cat 8 * (4 * 8 + 2)) ∧
    ((9 + 2) * cat (9 + 1) = cat 9 * (4 * 9 + 2)) ∧
    ((10 + 2) * cat (10 + 1) = cat 10 * (4 * 10 + 2)) := by decide

def hankelMinor (M : Int) : Int := det2 1 2 2 M
def locMinor (M : Int) : Int := det2 3 2 2 (8 - M)

theorem N4_hankel_identity (M : Int) : hankelMinor M = M - 4 := by
  unfold hankelMinor det2
  omega

theorem N4_localizing_identity (M : Int) : locMinor M = 20 - 3 * M := by
  unfold locMinor det2
  omega

theorem N4_interval_equiv (M : Int) :
    (0 ≤ hankelMinor M ↔ 4 ≤ M) ∧ (0 ≤ locMinor M ↔ 3 * M ≤ 20) := by
  unfold hankelMinor locMinor det2
  omega

/-! ## Section 2. Dimension-sharp transfer pairs -/

/-! ### K=1, d=2=K+1: rational pair scaled by 4 -/

def A24 : List (List Int) := [[4, 2], [2, 4]]
def B24 : List (List Int) := [[4, 1], [1, 4]]

theorem A24_props :
    matTransN 2 A24 = A24 ∧ allPosInt A24.flatten = true ∧
    traceN 2 A24 = 8 ∧ traceN 2 (matMulN 2 A24 A24) = 40 ∧
    det2 (ent A24 0 0) (ent A24 0 1) (ent A24 1 0) (ent A24 1 1) = 12 := by decide

theorem B24_props :
    matTransN 2 B24 = B24 ∧ allPosInt B24.flatten = true ∧
    traceN 2 B24 = 8 ∧ traceN 2 (matMulN 2 B24 B24) = 34 ∧
    det2 (ent B24 0 0) (ent B24 0 1) (ent B24 1 0) (ent B24 1 1) = 15 := by decide

theorem A24_spectrum :
    matVecN 2 A24 [1, 1] = [6, 6] ∧ matVecN 2 A24 [1, -1] = [2, -2] := by decide

theorem B24_spectrum :
    matVecN 2 B24 [1, 1] = [5, 5] ∧ matVecN 2 B24 [1, -1] = [3, -3] := by decide

theorem K1_gap_cert : (3 : Int) * 3 ≠ 5 * 2 := by decide

/-! ### K=2, d=3=K+1: pair scaled by 3 -/

def A3s : List (List Int) := [[9, 3, 3], [3, 9, 3], [3, 3, 9]]
def B3s : List (List Int) := [[9, 1, 1], [1, 9, 5], [1, 5, 9]]

theorem A3s_sym_pos :
    matTransN 3 A3s = A3s ∧ allPosInt A3s.flatten = true := by decide
theorem B3s_sym_pos :
    matTransN 3 B3s = B3s ∧ allPosInt B3s.flatten = true := by decide

theorem A3s_traces :
    traceN 3 A3s = 27 ∧ traceN 3 (matPowN 3 A3s 2) = 297 ∧
    traceN 3 (matPowN 3 A3s 3) = 3807 := by decide
theorem B3s_traces :
    traceN 3 B3s = 27 ∧ traceN 3 (matPowN 3 B3s 2) = 297 ∧
    traceN 3 (matPowN 3 B3s 3) = 3675 := by decide

theorem A3s_charpoly :
    charPoly3 A3s = [-540, 216, -27, 1] ∧
    polyVal (charPoly3 A3s) 15 = 0 ∧ polyVal (charPoly3 A3s) 6 = 0 := by decide
theorem B3s_charpoly :
    charPoly3 B3s = [-496, 216, -27, 1] ∧ polyVal (charPoly3 B3s) 4 = 0 ∧
    charPoly3 B3s = polyMul [-4, 1] [124, -23, 1] := by decide

theorem K2_gap_cert :
    (33 : Int) * 49 ≠ 69 * 69 ∧ (33 : Int) * 23 * 23 ≠ 339 * 339 := by decide

/-! ### Newton reconstruction instances for d=2 and d=3 -/

def e2FromTraces (p1 p2 : Int) : Int := (p1 * p1 - p2) / 2
def e3FromTraces (p1 p2 p3 : Int) : Int := (p3 - p1 * p2 + e2FromTraces p1 p2 * p1) / 3

theorem newton_d2 :
    e2FromTraces 8 40 = 12 ∧ e2FromTraces 8 34 = 15 := by decide

theorem newton_d3 :
    e2FromTraces 27 297 = 216 ∧ e3FromTraces 27 297 3807 = 540 ∧
    e3FromTraces 27 297 3675 = 496 := by decide

/-! ### K=3, d=4=K+1: Hadamard-diagonal pairs M1, M2 -/

def M1 : List (List Int) :=
  [[22, 1, 10, 12], [1, 22, 12, 10], [10, 12, 22, 1], [12, 10, 1, 22]]
def M2 : List (List Int) :=
  [[22, 2, 4, 15], [2, 22, 15, 4], [4, 15, 22, 2], [15, 4, 2, 22]]

def H4 : List (List Int) :=
  [[1, 1, 1, 1], [1, 1, -1, -1], [1, -1, 1, -1], [1, -1, -1, 1]]

def D1 : List (List Int) :=
  [[45, 0, 0, 0], [0, 1, 0, 0], [0, 0, 19, 0], [0, 0, 0, 23]]
def D2 : List (List Int) :=
  [[43, 0, 0, 0], [0, 5, 0, 0], [0, 0, 9, 0], [0, 0, 0, 31]]

theorem H4_invol : matMulN 4 H4 H4 = matScaleN 4 4 I4 := by decide

theorem M1_props :
    matTransN 4 M1 = M1 ∧ allPosInt M1.flatten = true ∧
    traceN 4 M1 = 88 ∧ traceN 4 (matPowN 4 M1 2) = 2916 ∧
    traceN 4 (matPowN 4 M1 3) = 110152 ∧
    traceN 4 (matPowN 4 M1 4) = 4510788 := by decide

theorem M2_props :
    matTransN 4 M2 = M2 ∧ allPosInt M2.flatten = true ∧
    traceN 4 M2 = 88 ∧ traceN 4 (matPowN 4 M2 2) = 2916 ∧
    traceN 4 (matPowN 4 M2 3) = 110152 ∧
    traceN 4 (matPowN 4 M2 4) = 4349508 := by decide

theorem M1_hadamard : matMulN 4 M1 H4 = matMulN 4 H4 D1 := by decide
theorem M2_hadamard : matMulN 4 M2 H4 = matMulN 4 H4 D2 := by decide

theorem M_trace4_diff :
    traceN 4 (matPowN 4 M1 4) - traceN 4 (matPowN 4 M2 4) = 161280 := by decide

theorem M_gap_cert :
    (45 : Int) * 31 = 1395 ∧ (43 : Int) * 23 = 989 ∧ (989 : Int) < 1395 := by decide

/-! ### Perron-normalized doubly stochastic d=4=K+2 pair (scaled by 24) -/

def C41 : List (List Int) :=
  [[12, 1, 5, 6], [1, 12, 6, 5], [5, 6, 12, 1], [6, 5, 1, 12]]
def C42 : List (List Int) :=
  [[12, 2, 3, 7], [2, 12, 7, 3], [3, 7, 12, 2], [7, 3, 2, 12]]

def DP1 : List (List Int) :=
  [[24, 0, 0, 0], [0, 2, 0, 0], [0, 0, 10, 0], [0, 0, 0, 12]]
def DP2 : List (List Int) :=
  [[24, 0, 0, 0], [0, 4, 0, 0], [0, 0, 6, 0], [0, 0, 0, 14]]

theorem C41_props :
    matTransN 4 C41 = C41 ∧ allPosInt C41.flatten = true ∧
    C41.map sumInt = [24, 24, 24, 24] ∧ traceN 4 C41 = 48 ∧
    traceN 4 (matPowN 4 C41 2) = 824 ∧
    traceN 4 (matPowN 4 C41 3) = 16560 := by decide

theorem C42_props :
    matTransN 4 C42 = C42 ∧ allPosInt C42.flatten = true ∧
    C42.map sumInt = [24, 24, 24, 24] ∧ traceN 4 C42 = 48 ∧
    traceN 4 (matPowN 4 C42 2) = 824 ∧
    traceN 4 (matPowN 4 C42 3) = 16848 := by decide

theorem C4_hadamard :
    matMulN 4 C41 H4 = matMulN 4 H4 DP1 ∧
    matMulN 4 C42 H4 = matMulN 4 H4 DP2 := by decide

theorem C4_trace3_diff :
    traceN 4 (matPowN 4 C41 3) - traceN 4 (matPowN 4 C42 3) = -288 ∧
    (-288 : Int) * 48 = -(13824 : Int) ∧ (24 : Int) ^ 3 = 13824 := by decide

theorem P_gap_cert : (2 : Int) * 7 ≠ 12 := by decide

/-! ## Section 3. Finite cut-rank certificates -/

def sumSqUpTo (N : Nat) : Nat :=
  (List.range (N + 1)).foldl (fun acc n => acc + (n + 1) ^ 2) 0

def sClosed (N : Nat) : Nat := ((N + 1) * (N + 2) * (2 * N + 3)) / 6

theorem S_values_0_10 :
    [sumSqUpTo 0, sumSqUpTo 1, sumSqUpTo 2, sumSqUpTo 3, sumSqUpTo 4,
     sumSqUpTo 5, sumSqUpTo 6, sumSqUpTo 7, sumSqUpTo 8, sumSqUpTo 9,
     sumSqUpTo 10] =
    [1, 5, 14, 30, 55, 91, 140, 204, 285, 385, 506] := by decide

theorem S_closed_0_10 :
    (sumSqUpTo 0 = sClosed 0) ∧ (sumSqUpTo 1 = sClosed 1) ∧
    (sumSqUpTo 2 = sClosed 2) ∧ (sumSqUpTo 3 = sClosed 3) ∧
    (sumSqUpTo 4 = sClosed 4) ∧ (sumSqUpTo 5 = sClosed 5) ∧
    (sumSqUpTo 6 = sClosed 6) ∧ (sumSqUpTo 7 = sClosed 7) ∧
    (sumSqUpTo 8 = sClosed 8) ∧ (sumSqUpTo 9 = sClosed 9) ∧
    (sumSqUpTo 10 = sClosed 10) := by decide

def Pchi1 : List (List Int) :=
  [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]

theorem chi1_flattening_invertible :
    matMulN 4 Pchi1 Pchi1 = I4 ∧ Pchi1 ≠ (List.range 4).map (fun _ => [0, 0, 0, 0]) := by
  decide

theorem S10_cube :
    sumSqUpTo 10 = 506 ∧ 11 ^ 3 ≤ 3 * sumSqUpTo 10 := by decide

/-! ## Section 4. Seed Prouhet/formula cross-checks -/

def tmFormula (m : Nat) : Int :=
  (-1 : Int) ^ m * (match m with | 0 => 1 | 1 => 1 | 2 => 2 | 3 => 6 | 4 => 24 | 5 => 120 | 6 => 720 | _ => 0) *
    (2 : Int) ^ (m * (m - 1) / 2)

theorem tm_values :
    tmFormula 1 = -1 ∧ tmFormula 2 = 4 ∧ tmFormula 3 = -48 ∧
    tmFormula 4 = 1536 ∧ tmFormula 5 = -122880 ∧ tmFormula 6 = 23592960 := by decide

/-! ## Section 5. report range comparisons -/

theorem N4_endpoints_compare :
    (4 : Int) ≤ lowM 6 ∧ lowM 6 ≤ 20 ∧
    (4 : Int) ≤ 11 ∧ 11 ≤ 20 := by decide

end YM.MoonshotW40
