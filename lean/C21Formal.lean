-- Campaign C21 Formalization/Reproducibility 1
-- Machine-checkable rational/finite/algebraic cores refuting load-bearing
-- prior-wave bridge lemmas.  Core Lean 4 only; no Mathlib import, no sorry,
-- no new axioms.  Every certificate is a closed Nat/Int computation checked
-- by the kernel via `decide`, or a linear Nat inequality checked by `omega`.

namespace C21Formal

/-! ## Part 1. Layered sign-character posterior sum

For K non-hit lines, m = 1/2, the latent posterior second moment is
  rho_K = sum_{k=0}^K C(K,k) (3^k - 3^{K-k})^2 / (2^{2K+1} (3^k + 3^{K-k})).
We clear the product of the denominators z_k = 3^k + 3^{K-k}, and state each
value as a cross-multiplied integer identity.  The squared projection norm of
the one-hit-line mode is m^2 * rho_K = rho_K / 4.  At K = 2 this is 1/10,
strictly larger than the inherited m^4 = 1/16. -/

def zVal (K k : Nat) : Nat := 3 ^ k + 3 ^ (K - k)

def prodRange : Nat → (Nat → Nat) → Nat
  | 0, f => f 0
  | n + 1, f => prodRange n f * f (n + 1)

def sumRange : Nat → (Nat → Nat) → Nat
  | 0, f => f 0
  | n + 1, f => sumRange n f + f (n + 1)

def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => binom n k + binom n (k + 1)

def prodZ (K : Nat) : Nat := prodRange K (fun k => zVal K k)

/-- Numerator of `rho_K` over the common denominator `2^(2K+1) * prodZ K`.
`(zVal K k)^2 - 4 * 3^K = (3^k - 3^(K-k))^2`. -/
def rhoNum (K : Nat) : Nat :=
  sumRange K (fun k =>
    binom K k * ((zVal K k) ^ 2 - 4 * 3 ^ K) * (prodZ K / zVal K k))

/-- Common denominator of `rho_K` after clearing `z_k` and `2^(2K+1)`. -/
def rhoDen (K : Nat) : Nat := 2 ^ (2 * K + 1) * prodZ K

/-- Numerator of the squared projection norm `m^2 * rho_K` at `m = 1/2`. -/
def projNum (K : Nat) : Nat := rhoNum K

/-- Denominator of the squared projection norm `m^2 * rho_K` at `m = 1/2`. -/
def projDen (K : Nat) : Nat := 4 * rhoDen K

/-- Exact values `rho_K = 1/4, 2/5, 29/56, 124/205` for `K = 1,2,3,4`. -/
theorem rho_values :
    rhoNum 1 * 4 = 1 * rhoDen 1 ∧
    rhoNum 2 * 5 = 2 * rhoDen 2 ∧
    rhoNum 3 * 56 = 29 * rhoDen 3 ∧
    rhoNum 4 * 205 = 124 * rhoDen 4 := by decide

/-- Erratum: at `K = 2, m = 1/2`, `||P_x phi||^2 = m^2 rho_2 = 1/10`,
which is strictly larger than the inherited bound `m^4 = 1/16`. -/
theorem phase_selection_m4_counterexample :
    projNum 2 * 10 = projDen 2 ∧
    projNum 2 * 16 > projDen 2 := by decide

/-! ## Part 2. D8 two-dimensional irreducible representation audit

D8 = { r^k s^t : t in {0,1}, k in Z/4 }, with index `4*t + k`.
`rhoD8` is the exact orthogonal integer representation R^k S^t, where
R = [[0,-1],[1,0]], S = diag(1,-1), and `g = chi_2 = tr rho`.
For phi_k(U1,U2) = 2 rho_{0k}(U1) rho_{k0}(U2) (norm 1), the unnormalised
response sums over the 64 pairs are computed in integer arithmetic; Haar
averaging over the 8 outputs uses the common denominator 8 * 64^2 = 32768. -/

structure Mat where
  a00 : Int
  a01 : Int
  a10 : Int
  a11 : Int
deriving DecidableEq, Repr

def Mat.one : Mat := ⟨1, 0, 0, 1⟩

def Mat.mul (A B : Mat) : Mat :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10,
   A.a00 * B.a01 + A.a01 * B.a11,
   A.a10 * B.a00 + A.a11 * B.a10,
   A.a10 * B.a01 + A.a11 * B.a11⟩

def Mat.pow (A : Mat) : Nat → Mat
  | 0 => Mat.one
  | n + 1 => Mat.mul (Mat.pow A n) A

def Mat.entry (m : Mat) (r c : Nat) : Int :=
  match r, c with
  | 0, 0 => m.a00
  | 0, 1 => m.a01
  | 1, 0 => m.a10
  | 1, 1 => m.a11
  | _, _ => 0

def d8R : Mat := ⟨0, -1, 1, 0⟩
def d8S : Mat := ⟨1, 0, 0, -1⟩

/-- Index `i = 4*t + k` maps to `rho(t,k) = R^k S^t`. -/
def rhoD8 (i : Nat) : Mat :=
  Mat.mul (Mat.pow d8R (i % 4)) (Mat.pow d8S ((i / 4) % 2))

/-- D8 multiplication on indices `4*t + k`. -/
def gMul (i j : Nat) : Nat :=
  let t1 := i / 4
  let k1 := i % 4
  let t2 := j / 4
  let k2 := j % 4
  let t := (t1 + t2) % 2
  let k := if t1 % 2 = 1 then (k1 + 4 - k2) % 4 else (k1 + k2) % 4
  4 * t + k

def homCheck : Bool :=
  (List.range 8).all fun i =>
    (List.range 8).all fun j =>
      rhoD8 (gMul i j) == Mat.mul (rhoD8 i) (rhoD8 j)

/-- The eight matrices `rhoD8` form a genuine group homomorphism from D8. -/
theorem d8_hom_check : homCheck = true := by decide

def gVal (m : Mat) : Int := m.a00 + m.a11

def sum8 (f : Nat → Int) : Int :=
  (List.range 8).foldl (fun acc i => acc + f i) 0

def sum64 (f : Nat → Nat → Int) : Int :=
  sum8 (fun i => sum8 (fun j => f i j))

/-- Product basis mode `phi_k(U1,U2) = 2 rho_{0k}(U1) rho_{k0}(U2)`. -/
def phi (k i j : Nat) : Int :=
  2 * Mat.entry (rhoD8 i) 0 k * Mat.entry (rhoD8 j) k 0

/-- Unnormalised response sum `64 * (R_g phi_k)(D)` for `g = chi_2`. -/
def RgPhi (k d : Nat) : Int :=
  sum64 fun i j =>
    phi k i j * gVal (Mat.mul (Mat.mul (rhoD8 i) (rhoD8 j)) (rhoD8 d))

def phiNormSum (k : Nat) : Int := sum64 fun i j => (phi k i j) ^ 2

def rgNormSum (k : Nat) : Int := sum8 fun d => (RgPhi k d) ^ 2

def rgCoherentNorm : Int := sum8 fun d => (RgPhi 0 d + RgPhi 1 d) ^ 2

/-- The two product modes have norm 1: `sum phi_k^2 = 64`. -/
theorem d8_phi_norm_one :
    phiNormSum 0 = 64 ∧ phiNormSum 1 = 64 := by decide

/-- The two chain modes have identical response images (coherent channel). -/
theorem d8_chain_images_coincide :
    (List.range 8).all (fun d => RgPhi 0 d == RgPhi 1 d) = true := by decide

/-- `phi_0 + phi_1 = 2 * rho_{00}(U1 U2)`, i.e. `f_sum = sqrt(2) rho_00` is
exactly the normalised coherent sum `(phi_0 + phi_1)/sqrt(2)`. -/
theorem d8_phi_sum_is_matrix_coeff :
    (List.range 8).all (fun i =>
      (List.range 8).all (fun j =>
        phi 0 i j + phi 1 i j ==
          2 * (Mat.mul (rhoD8 i) (rhoD8 j)).a00)) = true := by decide

/-- Coherent-response counterexample, in exact integer arithmetic.
Individual chain response norm squared = 1/8 (4096 / 32768);
the normalised coherent sum `f_sum` has response norm squared = 1/4
(8192 / 32768), twice as large.  Hence the chain parameter `beta_2^2 = 1/8`
is not the operator norm squared `Lambda^2 = 1/4`. -/
theorem d8_beta2_counterexample :
    rgNormSum 0 * 8 = 32768 ∧
    rgNormSum 1 * 8 = 32768 ∧
    (rgCoherentNorm / 2) * 4 = 32768 ∧
    rgCoherentNorm / 2 = 2 * rgNormSum 0 := by decide

/-! ## Part 3. Eight-edge-star counterexample to Lemma L

At cube side `n'`, the 8-edge star has exact full-Gram numerator `N = 2 n'^6`,
diagonal `D = 2 n'^3`, and `B = n'^3 (n' + 8)`, so
  R_coh = N/D = n'^3,   L = D/B = 2/(n'+8),   R_w = N/(n'^2 B) = 2 n'/(n'+8).
Lemma L asserts `L <= 1/n'`.  The cross-multiplied inequality
`2/(n'+8) > 1/n'` is equivalent to `2 n' > n' + 8`, i.e. `n' > 8`. -/

def starN (n : Nat) : Nat := 2 * n ^ 6
def starD (n : Nat) : Nat := 2 * n ^ 3
def starB (n : Nat) : Nat := n ^ 3 * (n + 8)

theorem star8_lemmaL_iff (n : Nat) : 2 * n > n + 8 ↔ n > 8 := by omega

theorem star8_lemmaL_fails (n : Nat) (h : n > 8) : 2 * n > n + 8 := by omega

/-- Exact witness at `n' = 10`: `L = 1/9 > 1/10`, `R_coh = 1000 = 10^3`,
and `R_w = 10/9 = 2*10/(10+8)`. -/
theorem star8_witness_10 :
    starD 10 * 9 = starB 10 ∧
    starD 10 * 10 > starB 10 ∧
    starN 10 = 1000 * starD 10 ∧
    starN 10 * (10 + 8) = (2 * 10) * (10 ^ 2 * starB 10) := by decide

/-! ## Part 4. Four-star corrected full-Gram numerator

At `n' = 4`, scaling by 256:
  D = n'^3 + 15/256 = 16399/256,
  N = n'^6 - n'^3/4 + 15/256 = 1044495/256.
The old (erroneous) numerator `n'^6 + 15/256 = 1048591/256` omits the negative
overlapping-cut cross term `-n'^3/4 = -4096/256`. -/

def star4Dnum : Nat := 4 ^ 3 * 256 + 15
def star4Nnum : Nat := 4 ^ 6 * 256 - 4 ^ 3 * 64 + 15

theorem four_star_corrected_n4 :
    star4Dnum = 16399 ∧
    star4Nnum = 1044495 ∧
    (4 ^ 6 * 256 + 15) = star4Nnum + 4 ^ 3 * 64 := by decide

end C21Formal

#print axioms C21Formal.rho_values
#print axioms C21Formal.phase_selection_m4_counterexample
#print axioms C21Formal.d8_hom_check
#print axioms C21Formal.d8_phi_norm_one
#print axioms C21Formal.d8_chain_images_coincide
#print axioms C21Formal.d8_phi_sum_is_matrix_coeff
#print axioms C21Formal.d8_beta2_counterexample
#print axioms C21Formal.star8_lemmaL_iff
#print axioms C21Formal.star8_lemmaL_fails
#print axioms C21Formal.star8_witness_10
#print axioms C21Formal.four_star_corrected_n4
