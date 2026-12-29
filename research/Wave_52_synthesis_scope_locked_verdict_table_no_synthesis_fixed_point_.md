# Wave 52 Synthesis: Scope-Locked Verdict Table, No-Synthesis Fixed Point, and an Atom-Direct Next-Wave Opening

## Summary

Wave 52 runs 24 atom-direct campaigns against the actual four-dimensional SU(2) Wilson frontier: Balaban's printed positivity/regularity input, the R47 comparison window, the stress-tensor channel, the Wilson defect bound, the frame annulus, Schwinger-Dyson and Ward identities, sharp-time reconstruction, all-group uniformity, weighted coherence, the E4 ratio, diagonal H2, sign-character boundary terms, principal-box transfer, polymer positivity, Borel series constants, UV step invariance, spectral gap, a counterexample sweep, the shortest proof chain, the OPE floor staircase, an external Lean kernel replay, the actual SU(2) Griffiths scope, and the 3D-to-4D transfer question.

**No unconditional actual 4D SU(2) Wilson target is closed.** Existence/UV-OS, uniqueness, continuum mass gap, diagonal (H2), all-tori (H1), BP_loc, E, L10, and the Clay problem remain OPEN. No toy, finite-model, model-class, conditional, or adjacent-dimension result is promoted to an actual-Wilson theorem.

## 1. Corpus audit and erratum

The live audit of the 24 campaign ledgers finds 24 x 8 = 192 ledger items, with 0 enumerated G-row records. The wave-level statement that "72 actual-Wilson G-rows (24 campaigns x 3) are watched" is a policy specification, not an enumerated registry. The next-wave opening fixes this by attaching one explicit, OPEN row to each campaign (rows 01-24).

All campaign reports scanned carry an Integrator card, and no scanned report claims a closed actual-Wilson row.

## 2. Synthesis fixed-point no-go

Let C = Cl_R(S) be the least closure of an accepted atom set S under AND-rules R. If every added rule in Delta has at least one premise outside C, then Cl_{R union Delta}(S) = C. Proof: any first firing of a Delta-rule in the least-fixed-point iteration would have all premises already in C, contradicting the hypothesis.

Consequences:
- A wave made only of synthesis, conditional, survey, or support claims cannot add an actual-Wilson G-row atom to the closure.
- Only a direct actual-Wilson proof or an actual-Wilson counterexample can move a G-row.
- The next-wave ledger therefore admits zero synthesis-only campaigns.

The theorem was checked on 300 deterministic seeded five-atom Horn systems, a negative control that strictly grows the closure, and an 8-leaf / 9-leaf minimal-bundle instance (every single-leaf deletion of the eight-leaf bundle blocks the SU(2) Clay target; an optional all-group lift yields the all-group target).

## 3. Exact two-sided class-extremum kill test

For positive gauge-invariant K with mI <= K <= MI and D the link-representation operator, the infimum of X_T = log(Tr(T_D^T)/lambda_max(T_D)^T) over the class is attained exactly by K_* = mI + (M-m) P_0, where P_0 projects onto the top eigenvector of D. At beta = 1, L = 1, with c = 1/8192 and delta = e^c - 1:

- delta is enclosed in (0.0001220777, 0.0001220778) by exact Taylor bounds.
- A_2 = 1.713115041e-5, with A_2/delta = 0.1403298187577927... < 1.
- A_3 = 6.526223088e-9, with A_3/delta = 5.3459556e-5 < 6e-5.
- The attainment identity was checked exactly on a rational three-dimensional spectrum: 13/360000 = 13/360000.

Therefore any proof of the tuned-box ceiling at T >= 2, or at the moving principal box, that uses only the two-sided envelope mI <= K <= MI and the spectrum of D is refuted: the class infimum is already below c at T = 2 and T = 3. A valid next-wave campaign must either use genuinely Wilson-specific structure (multiplication by the Wilson weight) or certify a finite box with X_T > 1/8192 at T >= 2 or at the principal box. This is a finite-dimensional operator and exact-arithmetic result; it makes no claim about actual Wilson X_T at T >= 2.

## 4. Next-wave opening: 24 campaigns, one atom and one falsifiable kill test each

Rules: (R0) pre-register one atom, exact target, and dated kill test per campaign; (R1) zero synthesis-only or conditional-extension campaigns; (R2) meet-label and scope discipline, no toy/finite/model/conditional/adjacent promotion; (R3) kill tests falsifiable by one exact computation, proof, or line-locked source verdict, undecided = OPEN; (R4) actual-Wilson G-rows change only on direct proof or counterexample; (R5) every report leads with an Integrator card and a deterministic check log, and public files contain no slot IDs, private paths, or internal tool names.

| Campaign | Atom | Kill test (condensed) |
|---|---|---|
| 01 | BALABAN_B1_B3 | One used printed (B1)-(B6) hypothesis neither proved nor implied by R47 + UV_FEAS, or a finite-volume violating configuration |
| 02 | R47_REMARK_4_7 | Explicit admissible (A_L, E) with E >= 3A_L/8 failing a displayed inequality, or close the window proof |
| 03 | I2_STRESS_D6 | Exact weight-6 computation with vanishing first-order d_C=6 coefficient, or proof of the Ward/increment-birth identity; stale sigma=1, kappa<1 boundary fails against corrected sigma=max(1,kappa), kappa<2 |
| 04 | E_WILSON_WALL_I | Class-only proof of X_T > c at T >= 2 or principal box refuted by K_* (class infimum < c; A2/delta = 0.14033); must give a Wilson-specific bound or a finite box with X_T > 1/8192 |
| 05 | AN_FRAME_ANNULUS | A reconstruction step reaching WIGHTMAN_ALL without AN_FRAME, or a model satisfying scalar E1 inputs but failing the annulus estimate |
| 06 | SD_FRAME_WARD | Derivation of SD_FRAME from I2_STRESS + UV_FEAS, or a finite-dimensional counterexample satisfying I2_STRESS but violating frame Schwinger-Dyson |
| 07 | WARD_FRAME_DIV | Gauge-invariant model satisfying I2_STRESS but violating the frame-list Ward identity, or derivation from I2_STRESS alone |
| 08 | SHARP_TIME_COINCIDENCE | Derivation of WIGHTMAN_ALL from E1_FRAME without SHARP_TIME, or model satisfying E1_FRAME but failing sharp-time coincidence |
| 09 | ALL_G_UNIFORM | One compact simple group and one non-uniform step, or a group-uniform transfer theorem; neither affects the SU(2) Clay target |
| 10 | H2_DIAG | Exact actual-Wilson finite-torus counterexample or failing dyadic-tower lemma to the corrected four-block H2_diag criterion; reviving the refuted two-block identity is an automatic fail |
| 11 | BP_SIGN_CHAR_LAYERED | Exact counterexample in the layered sign-character class at lambda = 15/16, or proof 1+2/n is not sharp at positive beta_W |
| 12 | PCF_WEIGHTED_COHERENCE | Exact all-order actual-Wilson computation where weighted (W) fails, or proof that leading order was cited as all-order; super-coherent-family-style counterexample |
| 13 | E4_RATIO_WITNESS | Certified actual-Wilson witness family with E'(bar W)/Var(bar W) < c, or proof that model-class barriers extend to Wilson |
| 14 | PRINCIPAL_BOX_MOVING | Class-only or fixed-slice-citing proof refuted (class extremum / scope leak); need a uniform-in-N actual-Wilson bound or an explicit violating sequence beta_N -> infinity |
| 15 | POLYMER_MIXED_K_TAIL | Exact weighted mixed-k enumeration or transfer violating the tail bound or uniform-in-N Kotecky-Preiss inequality; unweighted Mobius-band results stay unweighted |
| 16 | BOREL_BETA18_RECONCILE | Exact cost-18 orbit computation showing a currency version of beta18/beta20/K wrong, or proof the remaining sector leaves them unchanged; no finite-order H2 claim |
| 17 | UV_STEP_INVARIANCE | Exact admissible counterexample to a displayed step bound, or proof of b_j = A_L / (SI+) on the printed trust base; toy RG never promoted |
| 18 | SPECTRAL_GAP_TRANSFER | Exact finite-torus actual-Wilson family with a uniform gauge-invariant gap collapsing, or a uniform-in-volume gap lower bound with explicit constant |
| 19 | LOCAL_RP_PSTS_SEPARATOR | One exact explicit local RP/PSTS separator refuting the tuned-box implication, or a proof closing the implication with uniform constants (uncovered report-C12 atom) |
| 20 | SHORTEST_CHAIN_CUT | Proof of the SU(2) Clay target from fewer than 8 leaves of the minimal bundle or outside atoms without new premises, or a new load-bearing leaf on every derivation |
| 21 | FLOOR_KAPPA | Exact m=1,w=6,d=6 channel recomputation at kappa=3/2 disagreeing with sigma=max(1,kappa), or certified vanishing of the first-order d_C=6 multiplicity 889; stale kappa<1 boundary fails |
| 22 | OPENAI_OCT_KERNEL | Non-standard axiom or non-stub sorry in the Solution closure, unexplained PublicTheory hash or 13-vs-17 headline mismatch, or downstream mass-gap/uniqueness citation |
| 23 | GRIFFITHS_SCOPE | One load-bearing nonabelian Griffiths I/II or beta-monotonicity step for SU(2) surviving in a live chain is refuted by the explicit finite-torus counterexample; SU(3) loop data may not transfer without an exact SU(2) loop-moment computation |
| 24 | DIM_3TO4_LEMMA | A 3D-specific constant or unreproducible script blocks the transfer; no 4D mass-gap claim without changed constants and the removed 3D-only step |

## 5. Scope and verification

- All 24 opening rows remain OPEN.
- Exact rational/Decimal checks cover the class-extremum constants and operator-attainment identity; deterministic controls verify that missing kill tests, duplicate atoms, closed rows, synthesis atoms, dropped campaigns, overclaims, and ledger status mutations are all detected.
- The synthesis fixed-point theorem is a statement about derivation calculus, not about Yang-Mills; the class-extremum result is finite-dimensional algebra and rational interval arithmetic, not an actual-Wilson bound.
- Actual four-dimensional SU(2) Wilson existence/UV-OS, uniqueness, continuum mass gap, diagonal (H2), all-tori (H1), BP_loc, E, L10, and the Clay problem remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
