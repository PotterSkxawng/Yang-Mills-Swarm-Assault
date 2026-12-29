import Init

/-!
# earlier report - kernel-checked exact integer core for BorelBeta18Reconcile

Finite-scope certificate of the three declared beta^18 / K scopes of the
one-step b=2 coarse-plaquette strong-coupling activity (8^4 torus):

  earlier report  corrected-partial: beta^18 = -8580682517 / 547930452787200
  earlier report  E39-05 partial:    beta^18 = -8019352517 / 547930452787200, K = 38500624
  canonical full cost<=18:    beta^18 = -7963164917 / 547930452787200, K = 38000400

All theorems are proved by kernel `decide` (no Mathlib, no `sorry`, no
`native_decide`, no custom axioms).  This file proves integer numerator and
K identities only; it makes no actual-Wilson H2/Borel claim.
-/

namespace BorelBeta18Reconcile

theorem denom_1 : 547930452787200 = 240 * 2283043553280 := by decide
theorem denom_2 : 547930452787200 = 16800 * 32614907904 := by decide

theorem gap_full_e39 : 8019352517 = 7963164917 + 56187600 := by decide
theorem gap_e39_337 : 8580682517 = 8019352517 + 561330000 := by decide
theorem gap_full_337 : 8580682517 = 7963164917 + 617517600 := by decide
theorem family_sum : 561330000 + 56187600 = 617517600 := by decide
theorem cost18_numerator : 617517600 = 36757 * 16800 := by decide
theorem missing_numerator : 2886005040 = 12025021 * 240 := by decide
theorem old18_plus_missing : 5694677477 + 2886005040 = 8580682517 := by decide
theorem full_numerators : (-5694677477 : Int) - 2886005040 + 617517600 = -7963164917 := by decide

theorem K_full_sum : 32035216 + 2104704 + 3860480 = 38000400 := by decide
theorem K_five_split : 3379200 + 481280 = 3860480 := by decide
theorem K_other4_split : 40960 + 37120 + 16128 + 387072 = 481280 := by decide
theorem K_five_terms : 40960 + 37120 + 16128 + 387072 + 3379200 = 3860480 := by decide
theorem K_e39_sum : 33016720 + 2104704 + 3379200 = 38500624 := by decide
theorem K_e39_base : 32035216 + 981504 = 33016720 := by decide
theorem K_diff : 38500624 = 38000400 + 500224 := by decide
theorem K_diff_relation : 500224 + 481280 = 981504 := by decide

theorem count_399 : 393 + 4 + 2 = 399 := by decide
theorem supports_20768 : 20528 + 144 + 96 = 20768 := by decide
theorem family_supports : 448 + 240 + 112 + 2304 + 17664 = 20768 := by decide
theorem family_orbits : 13 + 6 + 6 + 44 + 330 = 399 := by decide
theorem support_correction : 17568 + 96 = 17664 := by decide

#print axioms denom_1
#print axioms denom_2
#print axioms gap_full_e39
#print axioms gap_e39_337
#print axioms gap_full_337
#print axioms family_sum
#print axioms cost18_numerator
#print axioms missing_numerator
#print axioms old18_plus_missing
#print axioms full_numerators
#print axioms K_full_sum
#print axioms K_five_split
#print axioms K_other4_split
#print axioms K_five_terms
#print axioms K_e39_sum
#print axioms K_e39_base
#print axioms K_diff
#print axioms K_diff_relation
#print axioms count_399
#print axioms supports_20768
#print axioms family_supports
#print axioms family_orbits
#print axioms support_correction

end BorelBeta18Reconcile
