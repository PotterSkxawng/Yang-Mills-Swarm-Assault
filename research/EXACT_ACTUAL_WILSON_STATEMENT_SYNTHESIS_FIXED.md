# Exact Actual-Wilson Statement, Synthesis Fixed-Point No-Go, Shortest-Chain Leaf Audit, and Next-Wave Opening Validation

**Public report (Wave 52 synthesis and next-wave opening audit).** All rigorous statements below are exact statement-fixing, finite graph logic, finite derivation-algebra checks, exact rational arithmetic, or line-locked source validation. **No actual 4D SU(2) Wilson existence, Osterwalder-Schrader, uniqueness, mass-gap, or Clay theorem is proved or refuted; every actual-Wilson target remains OPEN.**

## Summary

- The exact actual 4D SU(2) Wilson target theorem is fixed with its required **uniform** quantifier prefix, together with a finite countermodel showing that a per-volume positive gap (`forall N exists m_N > 0`) does not imply a uniform mass gap (`exists m > 0 forall N`).
- A **Synthesis Fixed-Point No-Go** is proved: adding any finite set of derivation rules each having a premise outside the accepted closure leaves the closure unchanged. Hence no synthesis-only route can promote an actual-Wilson G-row. The theorem is machine-checked on 146,655 exhaustive small systems, 300 seeded five-atom systems, 100 negative controls, and the 72-rule synthesis instance on the actual proof graph.
- A twelve-state label/scope meet algebra is verified (commutative, associative, idempotent). No derivation whose premises include an open or narrower-scope atom can reach `(PROVED, actual-Wilson scope)`; eight candidate promotion rules are rejected.
- The repaired shortest actual-Wilson chain is reconstructed independently: `CLAY_SU2` has a **unique minimal 8-leaf bundle** (8 singleton cuts; every single-leaf deletion blocks the chain), and the all-group target adds one leaf (9 leaves, 9 cuts). All eight leaves and the all-group leaf remain OPEN.
- The live Wave 52 board's sentence "72 actual-Wilson G-rows (24 campaigns x 3)" has **zero** enumerated G-row records in the 24 campaign ledgers (which contain their 192 ledger items instead). A line-locked proposed completion of 72 rows (24 campaigns x 3), all OPEN, is supplied with null official-row pointers to keep the gap visible.
- The canonical 24-campaign next-wave opening ledger is validated at a frozen SHA-256: 24 unique atoms, 24 explicit G53 rows all OPEN, one atom and one distinct falsifiable kill test per campaign, zero synthesis-only campaigns. Two content errata and two traceability notes are reported for the Lead.

## 1. Exact actual-Wilson statement and uniformity

Let `Lambda_N = prod_{mu=0}^3 Z / N_mu Z`, with links `U_e in SU(2)`, plaquette holonomies `U_p`, Wilson action

`S_W(U; beta) = beta * sum_{p in P_N} (1 - (1/2) tr_fund U_p)`,

and normalized Gibbs measure `d mu_{N,beta} = Z_{N,beta}^{-1} exp(-S_W) prod_e dU_e` with Haar measure. Smoothed Wilson-loop Schwinger functions are expectations of compactly supported functions of loop holonomies.

**The exact target `T*_Clay(SU(2))`** requires: (1) limits of smeared Schwinger functions along lattice spacings `a_j -> 0`, sizes `N_j -> infinity`, couplings `beta_j -> infinity`, satisfying the Osterwalder-Schrader axioms; (2) Wightman reconstruction on a Hilbert space with Poincaré/O(4) symmetry and unique vacuum; (3) nontriviality; (4) a **uniform mass gap** with quantifier prefix

`exists m > 0, exists C > 0, exists beta_0 >= 0, exists N_0 in N : for all beta >= beta_0, for all N_mu >= N_0, for all boundary conditions and trajectories in the registered class`,

with constants independent of lattice size/volume, coupling, and subsequence index; and (5) uniqueness in the registered class. Six weaker statements do not imply `T*`: per-volume gap; fixed-volume continuum; conditional; two-sided/relaxed operator class; finite/model/adjacent dimension; synthesis-only.

**Uniformity separation (proved, model class).** For `T_N = diag(1, 1 - 1/(N+1))`, the spectral gap is `1/(N+1) > 0` for every `N`, so `forall N exists m_N > 0` holds, but `inf_N gap(T_N) = 0`, so `exists m > 0 forall N` fails. This is a finite countermodel to the quantifier swap, not a counterexample to actual Wilson.

## 2. Synthesis fixed-point no-go

**Theorem.** Let `S` be initial facts, `R` a finite set of AND-rules, and `C = Cl_R(S)` the least fixed point. If every rule in a finite set `Delta` has at least one premise outside `C`, then `Cl_{R union Delta}(S) = C`. Proof: if a `Delta`-rule fired, take the first one; before it only `R`-rules fired, so all premises lie in `C`, contradicting the hypothesis.

**Corollary.** Any finite collection of synthesis-only rules whose derivation still meets an open actual-Wilson atom leaves every G-row atom outside the closure. On the actual graph with initial fact `UV_FEAS` and 72 synthesis-only G-row rules, the closure stays `{UV_FEAS}`, no G-row enters, and a synthesis layer cannot derive the Clay target.

**Checks.** 146,655/146,655 exhaustive 3-atom systems with `Delta` of size 1-2; 300/300 seeded 5-atom systems; 100/100 negative controls where an in-closure-premise rule strictly grows the closure; positive control where an added rule `(CLAY_SU2 <- {UV_FEAS})` grows the closure and is detected.

## 3. Label/scope meet algebra

Twelve states = six labels x two scopes. The meet is closed, commutative, associative, idempotent; a list meets to `(PROVED, AW)` if and only if every premise is `(PROVED, AW)`. On the actual graph, the Clay targets evaluate to `(OPEN, AW)` and no derived node reaches `(PROVED, AW)`. All eight tested promotion rules (scope inflation, label inflation, open premise, side labels) are rejected; admissible weakening rules pass.

## 4. Shortest chain and open leaves

The repaired chain has 18 rules over 11 derived nodes. `CLAY_SU2` has the unique minimal bundle

`B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`

(size 8, 8 singleton cuts, every single-leaf deletion blocks the target). `CLAY_ALL_G` has unique minimal bundle `B_ex union {ALL_G_LIFT}` (size 9, 9 cuts). `GAP_TARGET` retains 7 bundles / 18 cuts. The OPE input `I1_OPE` cannot replace `R47`; the graph is acyclic; the base closure contains none of the targets. Every listed leaf is OPEN.

## 5. Wave 52 snapshot and the "72 G-rows" gap

Snapshot at 2026-12-24T17:46:29Z: 24 campaigns, 192 campaign ledger items (17 OPEN, 175 terminal), 158 live/final verdict-card rows, 420 landed campaign reports (0 missing Integrator card, 0 overclaim hits), **0 G-row records enumerated in campaign ledgers** while the wave board declares 72 policy slots. The supplied 72-row registry (`24 campaigns x 3`: atom leaf, quantified uniform theorem, consumer/falsification row) is fully line-locked, all 72 OPEN, all official-row pointers null. Two campaign ledgers now carry final verdict cards; the parser handles both live and final headings.

## 6. Canonical next-wave opening ledger validation

Frozen ledger SHA-256 `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b` (43,387 bytes): 24 campaigns `report-C01..C24`, 24 unique atoms, 24 unique G53 rows all OPEN. Campaigns C01-C08 carry the canonical eight-leaf bundle identifiers, C09 carries the all-group lift, C10 the merged H2 target; every campaign has an explicit leaf alias equal to its atom, a kill-refutation predicate (`kill_when`), a distinct kill test (24/24 distinct, all with falsifier markers), and a `row_kind` tag (18 actual-Wilson leaf, 1 actual-Wilson scope audit, 5 scoped non-leaf). Zero synthesis-only campaigns; 6 rules; no-go record present; 8+ errata entries; 15 corruption controls fire.

**Errata and recommendations for the Lead (non-blocking for freeze):**
1. The `I2_STRESS` campaign kill test and kill predicate still say an exact weight-6 computation in which the first-order `d_C=6` coefficient vanishes would remove the `d_C=6` requirement. Accepted Wave 52 analysis shows the exact first-order multiplicity is `889` (`234` SO(4), `120` O(4)) in `dim V_6 = 500`, so it does not vanish; removing `d_C=6` alone is power-neutral; the exact failing lemma is the residual frame OPE `ROPE-SUB` with exact subtraction of all `d_C <= 5` channels and `sigma < 2`, with `sigma_fixed(kappa) = max(1,kappa)` and threshold `kappa < 2`. Replace the kill predicate accordingly.
2. The `E_WILSON` campaign kill test covers the trace-ratio class route but omits the equivalent pressure-defect reformulation: `D_N(h;l0) = 16 log Z_N(l0) - log Z_N(2l0) = 16 S^4 [p_N(S) - p_N(2S)]`, so the seed condition is `p_N(l0) - p_N(2l0) <= 1/(1096 l0^4)`, with the exact failing lemma `(PDL)`: `sum_{j>=0} 16^{-j} |D_N(2^j l0)| <= 2/137 for all N >= K` (sharp at `2/137`). Add `(PDL)` as the second falsifier; a strong-coupling finite-box control holds for `beta <= 1/(13152 n^4)`.
3. Informational: several `kill_when` predicates mix closure/success disjuncts with refutation disjuncts; splitting a `close_when` field from `kill_when` would match the stated kill semantics exactly.
4. Informational: 14 of 24 campaign atoms are scoped non-bundle frontier targets (tagged by `row_kind`); an explicit optional DAG-node field would make canonical-node traceability machine-exact.

## 7. Reproducibility

Pure Python 3 standard library, deterministic, no network. The snapshot builder regenerates the synthesis table and 72-row registry from live campaign ledgers and reports. The checker covers source anchors, snapshot/registry validity, hypergraph bundle/cut enumeration, exhaustive and seeded fixed-point checks, the 12-state algebra, exact rational uniformity witnesses, frozen-ledger validation with corruption controls, and public-file hygiene. Corruption controls verify that every detector fires on crafted bad inputs and stays silent on negated true statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
