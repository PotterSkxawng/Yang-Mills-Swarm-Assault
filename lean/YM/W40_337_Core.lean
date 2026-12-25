import Init
import W40_337_Data

/-!
# report-337 - Kernel-checked rational core for the corrected C17 series and Borel jet

Self-contained Lean 4 (`Init` only) certificate for Campaign C17
("Exact series, Borel structure, legal-torus singularities, and H2").

What is checked here (exact `Rat` arithmetic, kernel `grind`, no Mathlib,
no placeholders, no custom axioms, no `native_decide`):

1. **Corrected strong-coupling series** (report-441 / report-321 / report-330): the old-support
   monomial table and the nine missing even-spin monomials give
   `beta^4..beta^16` corrected coefficients, the partial `beta^18`
   coefficient `-8580682517/547930452787200` (including the area-18 all-half
   leading term), and the exposed partial `beta^20` value.
2. **Borel-log jet at t=2** (`u = 1 - t/2`, `Q_N = pi A_N`): exact sums for the
   old-support cost<=16 table, the missing sector, the corrected cost<=16 jet
   `Q = (-10477264, -457158936, -4768567617, -42041037681/2)`, the area-18
   old-support row, and the corrected partial cost<=18 jet
   `Q = (-34139920, -1628460408, -18677772597, -182338404021/2)`, with strict
   negativity of all four corrected/partial entries.
3. **Large-beta jet** `G_0, G_1` for the corrected cost<=16 and partial cost<=18 sums.
4. **Stokes quadratic certificate**: exact discriminants and the statement that
   `2 Q_0 - Q_1 x + Q_2 x^2 < 0` for every rational `x = 1/beta > 0`
   (indeed for every rational `x`), for corrected cost<=16, partial cost<=18,
   and the superseded old cost<=18 jet; exact ratio `E_u/(2 C_log)`.
5. **Finite arithmetic cores**: area-16 distribution/counts, area-18 all-half
   `Q_0`, Möbius total, edge-manifold counts, the lift `2 L3 L4 >= 128` on legal
   `L3,L4 >= 8`, and the local 3-cube single-marked-face parity obstruction.

Scope guard: every theorem is a finite rational/algebraic statement about the
published monomial tables.  The spin-network amplitude evaluations, the support
enumerations, and the analytic existence of the Borel transform are external
certified inputs recorded in `STATEMENT_FIDELITY.md`; nothing here proves an
actual 4D SU(2) Wilson theorem.
-/

namespace YM.W40_337

-- ---------------------------------------------------------------------------
-- 1. Corrected beta-series (rational sums over the monomial table)
-- ---------------------------------------------------------------------------

theorem seriesOld_4_value : seriesOld_4 = ((1 : Rat) / 128) := by
  unfold seriesOld_4; simp only [Rat.div_def] <;> grind

theorem seriesOld_6_value : seriesOld_6 = ((-1 : Rat) / 768) := by
  unfold seriesOld_6; simp only [Rat.div_def] <;> grind

theorem seriesOld_8_value : seriesOld_8 = ((1 : Rat) / 1536) := by
  unfold seriesOld_8; simp only [Rat.div_def] <;> grind

theorem seriesOld_10_value : seriesOld_10 = ((509 : Rat) / 1105920) := by
  unfold seriesOld_10; simp only [Rat.div_def] <;> grind

theorem seriesOld_12_value : seriesOld_12 = ((-165277 : Rat) / 849346560) := by
  unfold seriesOld_12; simp only [Rat.div_def] <;> grind

theorem seriesOld_14_value : seriesOld_14 = ((1515833 : Rat) / 11890851840) := by
  unfold seriesOld_14; simp only [Rat.div_def] <;> grind

theorem seriesOld_16_value : seriesOld_16 = ((-3427667 : Rat) / 11415217766400) := by
  unfold seriesOld_16; simp only [Rat.div_def] <;> grind

theorem seriesOld_18_value : seriesOld_18 = ((-5694677477 : Rat) / 547930452787200) := by
  unfold seriesOld_18; simp only [Rat.div_def] <;> grind

theorem seriesMissing_10_value : seriesMissing_10 = ((1 : Rat) / 16384) := by
  unfold seriesMissing_10; simp only [Rat.div_def] <;> grind

theorem seriesMissing_12_value : seriesMissing_12 = ((-19 : Rat) / 786432) := by
  unfold seriesMissing_12; simp only [Rat.div_def] <;> grind

theorem seriesMissing_14_value : seriesMissing_14 = ((12631 : Rat) / 849346560) := by
  unfold seriesMissing_14; simp only [Rat.div_def] <;> grind

theorem seriesMissing_16_value : seriesMissing_16 = ((65267 : Rat) / 13589544960) := by
  unfold seriesMissing_16; simp only [Rat.div_def] <;> grind

theorem seriesMissing_18_value : seriesMissing_18 = ((-12025021 : Rat) / 2283043553280) := by
  unfold seriesMissing_18; simp only [Rat.div_def] <;> grind

theorem series_corrected_beta4 : seriesOld_4 + seriesMissing_4 = ((1 : Rat) / 128) := by
  unfold seriesOld_4 seriesMissing_4; simp only [Rat.div_def] <;> grind

theorem series_corrected_beta6 : seriesOld_6 + seriesMissing_6 = ((-1 : Rat) / 768) := by
  unfold seriesOld_6 seriesMissing_6; simp only [Rat.div_def] <;> grind

theorem series_corrected_beta8 : seriesOld_8 + seriesMissing_8 = ((1 : Rat) / 1536) := by
  unfold seriesOld_8 seriesMissing_8; simp only [Rat.div_def] <;> grind

theorem series_corrected_beta10 : seriesOld_10 + seriesMissing_10 = ((1153 : Rat) / 2211840) := by
  unfold seriesOld_10 seriesMissing_10; simp only [Rat.div_def] <;> grind

theorem series_corrected_beta12 : seriesOld_12 + seriesMissing_12 = ((-185797 : Rat) / 849346560) := by
  unfold seriesOld_12 seriesMissing_12; simp only [Rat.div_def] <;> grind

theorem series_corrected_beta14 : seriesOld_14 + seriesMissing_14 = ((1692667 : Rat) / 11890851840) := by
  unfold seriesOld_14 seriesMissing_14; simp only [Rat.div_def] <;> grind

theorem series_corrected_beta16 : seriesOld_16 + seriesMissing_16 = ((51396613 : Rat) / 11415217766400) := by
  unfold seriesOld_16 seriesMissing_16; simp only [Rat.div_def] <;> grind

theorem series_partial_beta18 : seriesOld_18 + seriesMissing_18 = ((-8580682517 : Rat) / 547930452787200) := by
  unfold seriesOld_18 seriesMissing_18; simp only [Rat.div_def] <;> grind

/-- Cost<=16 partial beta^18: remove the area-18 all-half leading term
`41081/2^32` from the old-support beta^18 sum, keep the missing-sector beta^18. -/
theorem series_partial_beta18_cost16 :
    seriesOld_18 - ((41081 : Rat) / 4294967296) + seriesMissing_18
      = ((-3455397773 : Rat) / 136982613196800) := by
  unfold seriesOld_18 seriesMissing_18; simp only [Rat.div_def] <;> grind

/-- Exposed partial beta^20 (all listed cost<=16 monomials plus area-18 all-half;
full beta^20 is OPEN pending area-20 and cost-18 mixed/even-spin sectors). -/
theorem series_partial_beta20_exposed : seriesOld_20 + seriesMissing_20 = ((313436557951 : Rat) / 65751654334464000) := by
  unfold seriesOld_20 seriesMissing_20; simp only [Rat.div_def] <;> grind

-- ---------------------------------------------------------------------------
-- 2. Borel-log jet Q_0..Q_3 at t=2
-- ---------------------------------------------------------------------------

theorem jetOld16Q0_value : jetOld16Q0 = (-8372560 : Rat) := by
  unfold jetOld16Q0; grind

theorem jetOld16Q1_value : jetOld16Q1 = (-360278232 : Rat) := by
  unfold jetOld16Q1; grind

theorem jetOld16Q2_value : jetOld16Q2 = (-3703710921 : Rat) := by
  unfold jetOld16Q2; grind

theorem jetOld16Q3_value : jetOld16Q3 = ((-32160712089 : Rat) / 2) := by
  unfold jetOld16Q3; simp only [Rat.div_def] <;> grind

theorem jetMissingQ0_value : jetMissingQ0 = (-2104704 : Rat) := by
  unfold jetMissingQ0; grind

theorem jetMissingQ1_value : jetMissingQ1 = (-96880704 : Rat) := by
  unfold jetMissingQ1; grind

theorem jetMissingQ2_value : jetMissingQ2 = (-1064856696 : Rat) := by
  unfold jetMissingQ2; grind

theorem jetMissingQ3_value : jetMissingQ3 = (-4940162796 : Rat) := by
  unfold jetMissingQ3; grind

theorem jetOld18Q0_value : jetOld18Q0 = (-32035216 : Rat) := by
  unfold jetOld18Q0; grind

theorem jetOld18Q1_value : jetOld18Q1 = (-1531579704 : Rat) := by
  unfold jetOld18Q1; grind

theorem jetOld18Q2_value : jetOld18Q2 = (-17612915901 : Rat) := by
  unfold jetOld18Q2; grind

theorem jetOld18Q3_value : jetOld18Q3 = ((-172458078429 : Rat) / 2) := by
  unfold jetOld18Q3; simp only [Rat.div_def] <;> grind

theorem jetCorr16Q0_value : jetCorr16Q0 = (-10477264 : Rat) := by
  unfold jetCorr16Q0; grind

theorem jetCorr16Q1_value : jetCorr16Q1 = (-457158936 : Rat) := by
  unfold jetCorr16Q1; grind

theorem jetCorr16Q2_value : jetCorr16Q2 = (-4768567617 : Rat) := by
  unfold jetCorr16Q2; grind

theorem jetCorr16Q3_value : jetCorr16Q3 = ((-42041037681 : Rat) / 2) := by
  unfold jetCorr16Q3; simp only [Rat.div_def] <;> grind

theorem jetPartial18Q0_value : jetPartial18Q0 = (-34139920 : Rat) := by
  unfold jetPartial18Q0; grind

theorem jetPartial18Q1_value : jetPartial18Q1 = (-1628460408 : Rat) := by
  unfold jetPartial18Q1; grind

theorem jetPartial18Q2_value : jetPartial18Q2 = (-18677772597 : Rat) := by
  unfold jetPartial18Q2; grind

theorem jetPartial18Q3_value : jetPartial18Q3 = ((-182338404021 : Rat) / 2) := by
  unfold jetPartial18Q3; simp only [Rat.div_def] <;> grind

theorem jetOld16_add_missing_eq_corr16 :
    jetOld16Q0 + jetMissingQ0 = jetCorr16Q0 ∧
    jetOld16Q1 + jetMissingQ1 = jetCorr16Q1 ∧
    jetOld16Q2 + jetMissingQ2 = jetCorr16Q2 ∧
    jetOld16Q3 + jetMissingQ3 = jetCorr16Q3 := by
  unfold jetOld16Q0 jetMissingQ0 jetCorr16Q0 jetOld16Q1 jetMissingQ1 jetCorr16Q1
    jetOld16Q2 jetMissingQ2 jetCorr16Q2 jetOld16Q3 jetMissingQ3 jetCorr16Q3
  simp only [Rat.div_def] <;> grind

theorem jetCorr16_add_area18_eq_partial18 :
    jetCorr16Q0 + (jetOld18Q0 - jetOld16Q0) = jetPartial18Q0 ∧
    jetCorr16Q1 + (jetOld18Q1 - jetOld16Q1) = jetPartial18Q1 ∧
    jetCorr16Q2 + (jetOld18Q2 - jetOld16Q2) = jetPartial18Q2 ∧
    jetCorr16Q3 + (jetOld18Q3 - jetOld16Q3) = jetPartial18Q3 := by
  unfold jetOld16Q0 jetCorr16Q0 jetOld18Q0 jetPartial18Q0
    jetOld16Q1 jetCorr16Q1 jetOld18Q1 jetPartial18Q1
    jetOld16Q2 jetCorr16Q2 jetOld18Q2 jetPartial18Q2
    jetOld16Q3 jetCorr16Q3 jetOld18Q3 jetPartial18Q3
  simp only [Rat.div_def] <;> grind

/-- No finite-order cancellation through corrected cost<=16: Q_0..Q_3 all negative. -/
theorem jetCorr16_signs :
    jetCorr16Q0 < 0 ∧ jetCorr16Q1 < 0 ∧ jetCorr16Q2 < 0 ∧ jetCorr16Q3 < 0 := by
  rw [jetCorr16Q0_value, jetCorr16Q1_value, jetCorr16Q2_value, jetCorr16Q3_value]
  grind

/-- No finite-order cancellation in the corrected partial cost<=18 jet. -/
theorem jetPartial18_signs :
    jetPartial18Q0 < 0 ∧ jetPartial18Q1 < 0 ∧ jetPartial18Q2 < 0 ∧ jetPartial18Q3 < 0 := by
  rw [jetPartial18Q0_value, jetPartial18Q1_value, jetPartial18Q2_value, jetPartial18Q3_value]
  grind

/-- The superseded old-support cost<=18 jet also has all-negative entries. -/
theorem jetOld18_signs :
    jetOld18Q0 < 0 ∧ jetOld18Q1 < 0 ∧ jetOld18Q2 < 0 ∧ jetOld18Q3 < 0 := by
  rw [jetOld18Q0_value, jetOld18Q1_value, jetOld18Q2_value, jetOld18Q3_value]
  grind

-- ---------------------------------------------------------------------------
-- 3. Large-beta jet G_0, G_1
-- ---------------------------------------------------------------------------

theorem largeCorr16G0_value : largeCorr16G0 = (342938 : Rat) := by
  unfold largeCorr16G0; grind

theorem largeCorr16G1_value : largeCorr16G1 = (-8234652 : Rat) := by
  unfold largeCorr16G1; grind

theorem largePartial18G0_value : largePartial18G0 = (1000234 : Rat) := by
  unfold largePartial18G0; grind

theorem largePartial18G1_value : largePartial18G1 = (-25981644 : Rat) := by
  unfold largePartial18G1; grind

theorem largeOld18G0_value : largeOld18G0 = (923338 : Rat) := by
  unfold largeOld18G0; grind

theorem largeOld18G1_value : largeOld18G1 = (-24063276 : Rat) := by
  unfold largeOld18G1; grind

-- ---------------------------------------------------------------------------
-- 4. Stokes lateral-jump quadratic certificate
-- ---------------------------------------------------------------------------

def stokesQuad (Q0 Q1 Q2 x : Rat) : Rat := 2 * Q0 - Q1 * x + Q2 * x ^ 2

theorem rat_mul_self_nonneg (x : Rat) : 0 ≤ x * x := by
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have := Rat.mul_nonneg h h
    grind

/-- If `Q_0<0`, `Q_2<0` and the discriminant `Q_1^2 - 8 Q_0 Q_2` is negative, then
`2 Q_0 - Q_1 x + Q_2 x^2 < 0` for every rational `x`. -/
theorem stokesQuad_neg (a0 a1 a2 x : Rat) (_h0 : a0 < 0) (h2 : a2 < 0)
    (hd : a1 * a1 - 8 * a0 * a2 < 0) : stokesQuad a0 a1 a2 x < 0 := by
  have hsq : 0 ≤ (2 * a2 * x - a1) * (2 * a2 * x - a1) := rat_mul_self_nonneg _
  have hpos : 4 * (-a2) > 0 := by grind
  have hkey : 4 * (-a2) * stokesQuad a0 a1 a2 x
      = (a1 * a1 - 8 * a0 * a2) - (2 * a2 * x - a1) * (2 * a2 * x - a1) := by
    unfold stokesQuad; grind
  have hlt : 4 * (-a2) * stokesQuad a0 a1 a2 x < 0 := by
    rw [hkey]; grind
  have hb : ¬ (0 ≤ stokesQuad a0 a1 a2 x) := by
    intro hge
    have hmul : 0 ≤ 4 * (-a2) * stokesQuad a0 a1 a2 x :=
      Rat.mul_nonneg (Rat.le_of_lt hpos) hge
    grind
  exact Rat.not_le.mp hb

theorem jetCorr16_stokes_disc :
    jetCorr16Q1 * jetCorr16Q1 - 8 * jetCorr16Q0 * jetCorr16Q2
      = (-190698041836627008 : Rat) := by
  rw [jetCorr16Q0_value, jetCorr16Q1_value, jetCorr16Q2_value]; grind

theorem jetPartial18_stokes_disc :
    jetPartial18Q1 * jetPartial18Q1 - 8 * jetPartial18Q0 * jetPartial18Q2
      = (-2449377997494651456 : Rat) := by
  rw [jetPartial18Q0_value, jetPartial18Q1_value, jetPartial18Q2_value]; grind

theorem jetOld18_stokes_disc :
    jetOld18Q1 * jetOld18Q1 - 8 * jetOld18Q0 * jetOld18Q2
      = (-2168132132522229312 : Rat) := by
  rw [jetOld18Q0_value, jetOld18Q1_value, jetOld18Q2_value]; grind

/-- Corrected cost<=16 Stokes quadratic truncation keeps the sign of `Q_0<0`
for every rational `x = 1/beta`. -/
theorem jetCorr16_stokes_negative (x : Rat) :
    stokesQuad jetCorr16Q0 jetCorr16Q1 jetCorr16Q2 x < 0 := by
  have h0 : jetCorr16Q0 < 0 := by rw [jetCorr16Q0_value]; grind
  have h2 : jetCorr16Q2 < 0 := by rw [jetCorr16Q2_value]; grind
  have hd : jetCorr16Q1 * jetCorr16Q1 - 8 * jetCorr16Q0 * jetCorr16Q2 < 0 := by
    rw [jetCorr16_stokes_disc]; grind
  exact stokesQuad_neg _ _ _ _ h0 h2 hd

/-- Corrected partial cost<=18 Stokes quadratic truncation keeps the sign of `Q_0<0`. -/
theorem jetPartial18_stokes_negative (x : Rat) :
    stokesQuad jetPartial18Q0 jetPartial18Q1 jetPartial18Q2 x < 0 := by
  have h0 : jetPartial18Q0 < 0 := by rw [jetPartial18Q0_value]; grind
  have h2 : jetPartial18Q2 < 0 := by rw [jetPartial18Q2_value]; grind
  have hd : jetPartial18Q1 * jetPartial18Q1 - 8 * jetPartial18Q0 * jetPartial18Q2 < 0 := by
    rw [jetPartial18_stokes_disc]; grind
  exact stokesQuad_neg _ _ _ _ h0 h2 hd

/-- The superseded old-support cost<=18 Stokes quadratic truncation also has no sign flip. -/
theorem jetOld18_stokes_negative (x : Rat) :
    stokesQuad jetOld18Q0 jetOld18Q1 jetOld18Q2 x < 0 := by
  have h0 : jetOld18Q0 < 0 := by rw [jetOld18Q0_value]; grind
  have h2 : jetOld18Q2 < 0 := by rw [jetOld18Q2_value]; grind
  have hd : jetOld18Q1 * jetOld18Q1 - 8 * jetOld18Q0 * jetOld18Q2 < 0 := by
    rw [jetOld18_stokes_disc]; grind
  exact stokesQuad_neg _ _ _ _ h0 h2 hd

theorem jetCorr16_stokes_ratio :
    jetCorr16Q1 / (2 * jetCorr16Q0) = ((57144867 : Rat) / 2619316) := by
  unfold jetCorr16Q1 jetCorr16Q0; simp only [Rat.div_def] <;> grind

theorem jetPartial18_stokes_ratio :
    jetPartial18Q1 / (2 * jetPartial18Q0) = ((203557551 : Rat) / 8534980) := by
  unfold jetPartial18Q1 jetPartial18Q0; simp only [Rat.div_def] <;> grind

-- ---------------------------------------------------------------------------
-- 2b. Full corrected cost<=18 sector (report-330 / report-321 canonical values)
-- ---------------------------------------------------------------------------

theorem series_cost18_beta18 : seriesCost18_18 = ((36757 : Rat) / 32614907904) := by
  unfold seriesCost18_18; simp only [Rat.div_def] <;> grind

theorem series_full_beta18 : seriesFull_18 = ((-7963164917 : Rat) / 547930452787200) := by
  unfold seriesFull_18; simp only [Rat.div_def] <;> grind

/-- Exposed partial beta^20 including the cost-18 even-spin monomials;
area-20 remains OPEN. -/
theorem series_full_beta20_exposed : seriesFull_20 = ((259582981951 : Rat) / 65751654334464000) := by
  unfold seriesFull_20; simp only [Rat.div_def] <;> grind

theorem jetCost18Q0_value : jetCost18Q0 = (-3860480 : Rat) := by
  unfold jetCost18Q0; grind

theorem jetCost18Q1_value : jetCost18Q1 = (-202691584 : Rat) := by
  unfold jetCost18Q1; grind

theorem jetCost18Q2_value : jetCost18Q2 = (-2556370816 : Rat) := by
  unfold jetCost18Q2; grind

theorem jetCost18Q3_value : jetCost18Q3 = ((-41130808256 : Rat) / 3) := by
  unfold jetCost18Q3; simp only [Rat.div_def] <;> grind

theorem jetCost18Q4_value : jetCost18Q4 = ((-118196481718 : Rat) / 3) := by
  unfold jetCost18Q4; simp only [Rat.div_def] <;> grind

theorem jetCost18Q5_value : jetCost18Q5 = ((-1030390648187 : Rat) / 15) := by
  unfold jetCost18Q5; simp only [Rat.div_def] <;> grind

theorem jetCost18Q6_value : jetCost18Q6 = ((-9411389074861 : Rat) / 120) := by
  unfold jetCost18Q6; simp only [Rat.div_def] <;> grind

theorem jetFullQ0_value : jetFullQ0 = (-38000400 : Rat) := by
  unfold jetFullQ0; grind

theorem jetFullQ1_value : jetFullQ1 = (-1831151992 : Rat) := by
  unfold jetFullQ1; grind

theorem jetFullQ2_value : jetFullQ2 = (-21234143413 : Rat) := by
  unfold jetFullQ2; grind

theorem jetFullQ3_value : jetFullQ3 = ((-629276828575 : Rat) / 6) := by
  unfold jetFullQ3; simp only [Rat.div_def] <;> grind

theorem jetFullQ4_value : jetFullQ4 = ((-53376077905147 : Rat) / 192) := by
  unfold jetFullQ4; simp only [Rat.div_def] <;> grind

theorem jetFullQ5_value : jetFullQ5 = ((-859725939503989 : Rat) / 1920) := by
  unfold jetFullQ5; simp only [Rat.div_def] <;> grind

theorem jetFullQ6_value : jetFullQ6 = ((-7265311502233307 : Rat) / 15360) := by
  unfold jetFullQ6; simp only [Rat.div_def] <;> grind

/-- No finite-order cancellation through u^6 log u: all seven full corrected
cost<=18 Borel-log numerators are strictly negative. -/
theorem jetFull_signs :
    jetFullQ0 < 0 ∧ jetFullQ1 < 0 ∧ jetFullQ2 < 0 ∧ jetFullQ3 < 0 ∧
    jetFullQ4 < 0 ∧ jetFullQ5 < 0 ∧ jetFullQ6 < 0 := by
  rw [jetFullQ0_value, jetFullQ1_value, jetFullQ2_value, jetFullQ3_value,
      jetFullQ4_value, jetFullQ5_value, jetFullQ6_value]
  grind

theorem jetCost18_signs :
    jetCost18Q0 < 0 ∧ jetCost18Q1 < 0 ∧ jetCost18Q2 < 0 ∧ jetCost18Q3 < 0 ∧
    jetCost18Q4 < 0 ∧ jetCost18Q5 < 0 ∧ jetCost18Q6 < 0 := by
  rw [jetCost18Q0_value, jetCost18Q1_value, jetCost18Q2_value, jetCost18Q3_value,
      jetCost18Q4_value, jetCost18Q5_value, jetCost18Q6_value]
  grind

theorem largeFullG0_value : largeFullG0 = (1124746 : Rat) := by
  unfold largeFullG0; grind

theorem largeFullG1_value : largeFullG1 = (-29498956 : Rat) := by
  unfold largeFullG1; grind

theorem largeCost18G0_value : largeCost18G0 = (124512 : Rat) := by
  unfold largeCost18G0; grind

theorem largeCost18G1_value : largeCost18G1 = (-3517312 : Rat) := by
  unfold largeCost18G1; grind

/-- Full corrected cost<=18 Stokes quadratic truncation keeps the sign of
`Q_0 = -38000400 < 0` for every rational `x = 1/beta`. -/
theorem jetFull_stokes_disc :
    jetFullQ1 * jetFullQ1 - 8 * jetFullQ0 * jetFullQ2
      = (-3102129929005353536 : Rat) := by
  rw [jetFullQ0_value, jetFullQ1_value, jetFullQ2_value]; grind

theorem jetFull_stokes_negative (x : Rat) :
    stokesQuad jetFullQ0 jetFullQ1 jetFullQ2 x < 0 := by
  have h0 : jetFullQ0 < 0 := by rw [jetFullQ0_value]; grind
  have h2 : jetFullQ2 < 0 := by rw [jetFullQ2_value]; grind
  have hd : jetFullQ1 * jetFullQ1 - 8 * jetFullQ0 * jetFullQ2 < 0 := by
    rw [jetFull_stokes_disc]; grind
  exact stokesQuad_neg _ _ _ _ h0 h2 hd

theorem jetFull_stokes_ratio :
    jetFullQ1 / (2 * jetFullQ0) = ((228893999 : Rat) / 9500100) := by
  unfold jetFullQ1 jetFullQ0; simp only [Rat.div_def] <;> grind

theorem jetFull_stokes_magnitude : 2 * (-jetFullQ0) = (76000800 : Rat) := by
  rw [jetFullQ0_value]; grind

-- ---------------------------------------------------------------------------
-- 5. Finite arithmetic cores (area-16/18, legal-torus central parity skeleton)
-- ---------------------------------------------------------------------------

theorem area16_distribution_sum :
    (7160 : Rat) / 32768 + (3136 : Rat) / 8192 + (6272 : Rat) / 2048
      = ((15007 : Rat) / 4096) := by
  simp only [Rat.div_def]; grind

theorem area16_support_count : 7160 + 3136 + 6272 = 16568 := by omega

theorem area16_orbit_count : 1 + 1 + 4 + 12 + 76 + 339 = 433 := by omega

theorem area_le16_support_count : 1 + 16 + 96 + 308 + 3424 + 16568 = 20413 := by omega

theorem area18_allhalf_Q0 :
    (2 : Rat) * 18 * 2 ^ 18 * ((41081 : Rat) / 16384) = (23662656 : Rat) := by
  simp only [Rat.div_def]; grind

theorem area18_mobius_total :
    (128 : Rat) * (((-1 : Rat) / 262144)) = ((-1 : Rat) / 2048) := by
  simp only [Rat.div_def]; grind

theorem area18_edge_manifold_count : 572 + 4 = 576 := by omega

/-- Non-legal `(2,2,1,1)` action-2 saddle lifts to `2 L3 L4 >= 128` on legal `L3,L4 >= 8`. -/
theorem legal_lift_ge_128 (L3 L4 : Nat) (h3 : 8 ≤ L3) (h4 : 8 ≤ L4) :
    128 ≤ 2 * (L3 * L4) := by
  have h : 8 * 8 ≤ L3 * L4 := Nat.mul_le_mul h3 h4
  omega

theorem constant_link_action_at_L8 : 2 * 8 ^ 4 = 8192 := by decide

/-- Local 3-cube parity obstruction: a cube has six boundary faces, so a
coloring with exactly one marked (`-I`) face has odd face count `1`, while the
closed-cube parity condition requires an even count. -/
def countTrue : List Bool → Nat
  | [] => 0
  | b :: t => (if b then 1 else 0) + countTrue t

def cubeSingleMarked : List Bool := [true, false, false, false, false, false]

theorem cube_single_marked_odd : countTrue cubeSingleMarked % 2 = 1 := by decide

theorem cube_boundary_faces_even : (6 : Nat) % 2 = 0 := by decide

example (L3 L4 : Nat) (h3 : 8 ≤ L3) (h4 : 8 ≤ L4) : 128 ≤ 2 * (L3 * L4) :=
  legal_lift_ge_128 L3 L4 h3 h4

end YM.W40_337
