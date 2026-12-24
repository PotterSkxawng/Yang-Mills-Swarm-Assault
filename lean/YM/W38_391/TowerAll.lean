import YM.W37_377.Core

/-!
# YM.W38_391.TowerAll - all-`K` dyadic Gram-tower closure

Adds a kernel-checked consumer theorem closing the explicitly `OPEN` Lean-polish
item recorded in `research/W37_LEAN_GRAM_CORE.md` §2.2/§5: the shifted general
dyadic product bound `dyadic_tower_prod_le_all` is glued into the Gram tower
closure so that the tower product bound holds for **every** `K = K₁+K₂ ≥ 0`
(not only under `2(K₁+K₂) < n₀`) by choosing a shift `M` with
`2(K₁+K₂) < n₀ 2^M`.

Pure Lean 4 core (`Init` only, via `YM.W37_377.Core` / `YM.report` / `YM.report`).
No Mathlib, no `sorry`, no `axiom`, no `native_decide`.
Nothing here is a proof about the actual 4D SU(2) Wilson measure; the
measure-side inputs remain `OPEN`.
-/

namespace YM.W38_391

open YM.W32D
open YM.W32D.Block2
open YM.W37_377

/-- **All-`K` Gram tower closure (shifted dyadic bound).**
Along `n_j = n₀ 2^j`, per-step scalar Gram margins with fixed `m, K₁, K₂`
imply every step passes `gramPSD` at `C_B,j = 1 + (K₁+K₂)/n_j`, and for every
shift `M` with `2(K₁+K₂) < n₀ 2^M` and every `J ≥ M`, the total `C_B` product
is bounded by `(1 + K/n₀)^M · (n₀ 2^M)/(n₀ 2^M − 2K)`, `K = K₁+K₂`.
This removes the small-`K` restriction `2K < n₀` of
`YM.W37_377.gram_tower_margin_closure`. -/
theorem gram_tower_margin_closure_all
    {n0 CA0 m K1 K2 : Rat} (B : Nat → Block2) {Bc : Rat}
    (hn0 : 0 < n0) (hm : 0 < m) (hK1 : 0 ≤ K1) (hK2 : 0 ≤ K2)
    (hBc : 0 ≤ Bc)
    (hD : ∀ j, 0 < (B j).D) (hS : ∀ j, 0 < (B j).S)
    (hα : ∀ j, (B j).alpha ≤ CA0 - m)
    (hβ : ∀ j, (B j).beta Bc ≤ 1 + K1 / (n0 * pow2 j))
    (hδ : ∀ j, (B j).deltaSq Bc ≤ m * K2 / (n0 * pow2 j))
    {M J : Nat} (h2K : 2 * (K1 + K2) < n0 * pow2 M) (hMJ : M ≤ J) :
    (∀ j, (B j).gramPSD Bc CA0
        (1 + (K1 + K2) / (n0 * pow2 j))) ∧
      prod (fun j => 1 + (K1 + K2) / (n0 * pow2 j)) J ≤
        (1 + (K1 + K2) / n0) ^ M *
          ((n0 * pow2 M) / (n0 * pow2 M - 2 * (K1 + K2))) := by
  constructor
  · intro j
    have hn : 0 < n0 * pow2 j := Rat.mul_pos hn0 (pow2_pos j)
    exact (gram_step_margins (B := B j) (Bc := Bc) (CA0 := CA0) (m := m)
      (K1 := K1) (K2 := K2) (n := n0 * pow2 j)
      (hD j) (hS j) hBc hm hn hK1 hK2 (hα j) (hβ j) (hδ j)).2
  · have hKsum : 0 ≤ K1 + K2 := by grind
    exact dyadic_tower_prod_le_all (n0 := n0) (K := K1 + K2) (m := M) (J := J)
      hn0 hKsum h2K hMJ

/-- Compatibility corollary: in the small-`K` regime `2K < n₀` the original
`YM.W37_377.gram_tower_margin_closure` yields the sharp bound
`n₀/(n₀ − 2K)` (the shifted bound at `M = 0`). -/
theorem gram_tower_margin_closure_all_shift_zero
    {n0 CA0 m K1 K2 : Rat} (B : Nat → Block2) {Bc : Rat}
    (hn0 : 0 < n0) (hm : 0 < m) (hK1 : 0 ≤ K1) (hK2 : 0 ≤ K2)
    (hBc : 0 ≤ Bc)
    (hD : ∀ j, 0 < (B j).D) (hS : ∀ j, 0 < (B j).S)
    (hα : ∀ j, (B j).alpha ≤ CA0 - m)
    (hβ : ∀ j, (B j).beta Bc ≤ 1 + K1 / (n0 * pow2 j))
    (hδ : ∀ j, (B j).deltaSq Bc ≤ m * K2 / (n0 * pow2 j))
    (h2K : 2 * (K1 + K2) < n0) (J : Nat) :
    prod (fun j => 1 + (K1 + K2) / (n0 * pow2 j)) J ≤
      n0 / (n0 - 2 * (K1 + K2)) := by
  exact (gram_tower_margin_closure (n0 := n0) (CA0 := CA0) (m := m)
    (K1 := K1) (K2 := K2) (B := B) (Bc := Bc)
    hn0 hm hK1 hK2 hBc hD hS hα hβ hδ).2 h2K J

/-- **All-`K` tower product bound for arbitrary nonnegative sequences**
dominated by the dyadic `C_B` schedule `1 + K/(n₀ 2^j)`, with arbitrary shift
`M ≥ 0` satisfying `2K < n₀ 2^M`. -/
theorem tower_product_bound_all {n0 K : Rat} (hn0 : 0 < n0) (hK : 0 ≤ K)
    {M J : Nat} (h2K : 2 * K < n0 * pow2 M) (hMJ : M ≤ J)
    {CB : Nat → Rat} (hCB0 : ∀ j, 0 ≤ CB j)
    (hCB : ∀ j, CB j ≤ 1 + K / (n0 * pow2 j)) :
    prod CB J ≤
      (1 + K / n0) ^ M * ((n0 * pow2 M) / (n0 * pow2 M - 2 * K)) := by
  exact Rat.le_trans (prod_le_prod hCB0 hCB J)
    (dyadic_tower_prod_le_all (n0 := n0) (K := K) (m := M) (J := J)
      hn0 hK h2K hMJ)

/-- Exact rational calibration of the shifted bound at `n₀=2, K=1` with shift
`M=1`: `(1+1/2)·(4/(4−2)) = 3`, matching `example_tower_bound_K1_n0_2`. -/
theorem example_shift_bound_value :
    (1 + (1 : Rat) / 2) ^ 1 * ((2 * pow2 1) / (2 * pow2 1 - 2 * 1)) = 3 := by
  simp only [pow2, Rat.div_def]
  grind

end YM.W38_391
