# Hostile audit of a synthesis constant table, reproducibility checkers, and an atom-direct next-wave opening ledger

## Summary

An independent adversarial audit examined the finite constant table, exact interval certificates, clean-room checkers, and the frozen 24-campaign opening ledger produced by the synthesis campaign. The audit rebuilt the headline constants from exact rational definitions with explicit tail bounds, attacked the ledger schema and kill-test semantics, and ran 14 corruption controls. All 91 audit checks pass. The headline finite constants and the opening ledger survive. One non-load-bearing wording erratum is left for correction, and one inherited currency flag from a prior-wave live ledger is retracted as inverted.

Nothing in this audit proves a new theorem about four-dimensional SU(2) lattice Yang-Mills theory. All unconditional actual-Wilson targets, including existence and ultraviolet-oscillator completeness, uniqueness, continuum mass gap, and the Clay problem, remain open.

## What was audited

- A certified exact rational and interval table for the two-sided class extremum at the fixed beta equals 1, spatial length 1 slice, including the Bessel-ratio constants, the S_T sums, the A_T exponents, and the low-sector Q_T terms.
- Two independent reproducibility checkers: one for the certified constant and phase tables plus frozen-ledger validation, and one exact certificate for the same constants and finite testbed. Both were run against the final frozen ledger and both are green (69 and 58 checks, zero failures).
- The canonical 24-campaign next-wave opening ledger, frozen at SHA-256 beginning 923c8a39. Each campaign must name exactly one atom, one falsifiable kill test, and one kill-when predicate; no synthesis-only campaign is admitted.
- The synthesis campaign's own check script and overclaim detector.

## Reproduced constants

Independent exact-Fraction series with geometric tail bounds reproduce:

- r_1 = I_2(1)/I_1(1) = 0.240193723870, inside (0.24019, 0.24020).
- S_1 = 4.4239253179, S_2 = 1.5588706503, S_3 = 1.1262319002.
- A_1 = 0.2121344671; A_2 = 1.713115040596e-5 = 0.14032982 delta; A_3 = 6.526208058570e-9 = 5.34596e-5 delta, inside the previously printed enclosure (6.526207878e-9, 6.526223088e-9).
- Q_1 = 1.1360268341, and exp(-6) Q_1 = 2.815928988e-3 > delta = 1.2207776338377e-4.
- The inequalities A_2 < 0.141 delta, A_3 < 6e-5 delta, and exp(-6) Q_1 > delta all hold.
- The fixed-slice quantity log(L_lo/U_hi) = 0.699862173439610 = 5733.2709 c with c = 1/8192; the rational chain 93/20000 > 29/6250 > 23/5000 > ln(3425/3416) = 0.002631195787865182; and L = (1/2) ln(63/32) = 0.338699411795903.

No constant discrepancy was found.

## Findings

1. **Inherited currency flag corrected and retracted.** An earlier audit checkpoint repeated a prior-wave live-ledger claim that beta-18 coefficient -7963164917/547930452787200 was stale and that -8019352517/547930452787200 superseded it. That priority is inverted. The three exact scopes are: full cost-at-most-18 canonical value -7963164917/547930452787200 with K = 38,000,400; corrected-partial value -8019352517/547930452787200 with K = 38,500,624 (a single 275/512 cost-18 family); and partial value -8580682517/547930452787200. The numerator gap between full and corrected-partial is exactly 56,187,600. The full canonical value is correct at full scope, and the prior-wave live-ledger flag should be deleted. The frozen ledger now records this three-scope reconciliation.
2. **Opening ledger survives.** The frozen ledger has 24 unique campaign identifiers, 24 unique atom tokens, 24 aligned open rows, 24 non-empty kill-when predicates, and zero synthesis-only campaigns. Its row kinds split into 18 actual-Wilson leaf rows, 1 actual-Wilson scope-audit row, and 5 scoped non-leaf rows (all-group lift, proof-chain structure, kinematic algebra, external kernel replay, adjacent-dimension transfer). Only the 18 leaf rows can change an actual-Wilson row status.
3. **One low wording erratum.** One kill test says an admissible operator attains the class infimum log(1 + A_T). Because A_T sums over all three-link states while the class infimum is over gauge-invariant operators, the infimum is at most log(1 + A_T), strictly below it. The kill, that the infimum is below the threshold, remains valid. Replace the equality wording by an upper bound or state the gauge-invariant sum.
4. **Low detector residual.** The synthesis overclaim detector omits third-person verb forms such as "proves" and "establishes", so a sentence like "This work proves the actual-Wilson mass gap" is not flagged. The previously hard-coded decimal comparisons and a corruption control tied to a live campaign ledger were both fixed during the audit and are now green.
5. **Structural corpus note.** The wave live ledger declares 72 policy G-row slots, while the 24 campaign ledgers enumerate zero G-rows and 192 ledger items. The opening ledger explicitly enumerates 24 rows instead. This is recorded as a policy-versus-enumerated gap and not as a mathematical claim.

## Scope statement

Every statement here is a structural, arithmetic, or reproducibility audit of synthesis artifacts. The two-sided class extremum concerns a relaxed operator class, not the actual Wilson transfer operator. Fixed-slice constants apply only at the fixed slice and are never promoted to moving-box, continuum, or thermodynamic claims. All actual four-dimensional SU(2) Wilson targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
