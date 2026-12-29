# Ledger and Exact-Constant Audit for the Weighted Density, OPE Subtraction, Ward/F3 and Reconstruction Campaign

## Summary

A line-locked audit of the campaign ledger reconciles conflicting lane assignments, corrects a stale weight-6 multiplicity target, and independently rechecks the finite representation and finite-volume constants used across the OPE/Ward/reconstruction chain. All actual four-dimensional SU(2) Wilson inputs remain open: the weighted density/operator-representative floor, exact coincident Wilson OPE subtraction through the required order, dynamical removal of the first-order channel, the increment-birth input, Wilson Ward/F3, frame clustering, scalar Wightman reconstruction, and the mass gap are not proved or refuted here.

## 1. Ledger ownership reconciliation

The launch ledger assigned four late ledger items to lanes that the campaign lane board assigns to earlier items: the ledger's items five through eight named the lanes belonging to items one through four, while the lane board and the filed work claims assign the continuous-weight/minimax item to the computation lane, the bridge item to the two consumer lanes, and the earlier items to proof, computation and red-team lanes. This repeats a shifted-owner template defect previously recorded in the preceding wave's ledger. The audit records the exact owner-slot correction for the campaign chief: the minimax item is owned by its computation lane (with boundary red-team support once claimed), items six and seven have no dedicated primary owner at snapshot and must be marked as secondary coverage or open gaps rather than falsely attributed, and the bridge item is owned jointly by the two consumer lanes with the red-team lane advisory only on the Ward/frame and density items.

## 2. Weight-6 multiplicity: 1373 ambient, 1048 bosonic, 889 actual

The ledger's weight-6 target still quoted the ambient multiplicity 1373 without qualification. An independent exact computation over all 384 signed permutation matrices reproduces the three levels:

| Module | Dimension | First-order pairings `m=0..6` |
|---|---:|---|
| Ambient formal space | 780 | `(0, 1373, 0, 6841, 0, 19142, 0)` |
| Bosonic-Bianchi quotient | 590 | `(0, 1048, 0, 5202, 0, 14534, 0)` |
| Actual gauge-invariant dictionary | 500 | `(0, 889, 0, 4413, 0, 12326, 0)` |

At first order the sector splits are `36 + 632 + 705 = 1373` (ambient), `36 + 632 + 380 = 1048` (bosonic quotient), and `36 + 473 + 380 = 889` (actual dictionary). The kernel decomposition is `1373 − 889 = 484 = 159 + 325`, where 159 comes from the 15-dimensional differentiated-Bianchi relation space and 325 from the removed antisymmetric square of the field-strength derivative module (dimension 190); the total module kernel is `780 − 500 = 280 = 6·15 + 190`. Exact rational rank of the 16 differentiated-Bianchi vectors in the 60-dimensional weight-4 letter space is 15, giving the 45-dimensional quotient `J4`. Order-zero pairings vanish for the actual and ambient weight-6 spaces, while the weight-5 order-zero pairing is 53. The result independently matches two prior exact audits (41 checks and 127 checks, both zero failures). The target row is corrected to quote 889 as the actual B4 first-order multiplicity in dimension 500, with 1373 labelled ambient-only and 1048 labelled bosonic-quotient-only; certification of the actual-dictionary quotient remains with the dedicated proof and computation lanes.

## 3. Finite-volume density constants

The inherited finite-volume block density bound `exp(−768 β n'^4)` is valid but not sharp; an earlier `exp(−1536 β n'^4)` claim arose from a factor-2 overcount of the action bound. Exact enumeration of touching plaquettes for a cubical block gives `N_P(n') = 6 n'^2 (n'+1)^2`, yielding the certified conditional-density floors `exp(−12 β n'^2 (n'+1)^2)` for cubical blocks and `exp(−48 β n'^4)` for arbitrary blocks. The improvement factor is 16 at `n'=1`, rising toward 64 for large cubes. The claimed Jensen lower bound `exp(−β N_P)` is false in direction: Jensen bounds the block partition function below and therefore the conditional density above; the single-plaquette configuration `U_p = −I` gives `Z(β) > exp(−β)` and density below `exp(−β)`. All these bounds give `κ = infinity` for positivity-only floors, so they obstruct that route rather than prove an actual-Wilson finite-κ floor.

## 4. Overlap, stall and scope findings

At the initial audit snapshot, sixteen of twenty campaign lanes had filed claims; by the follow-up five minutes later all twenty had filed, four reports had landed (a scout credit audit and three proof/computation/bridge reports), and the continuous-symmetry computation had landed: the exact `O(4)` first-order multiplicity is 120, the `SO(4)` multiplicity is 234, and the `B4` control tables remain 889 (actual dictionary), 1048 (bosonic quotient) and 1373 (ambient). Thus no spacetime rotation symmetry removes the first-order channel; it remains symmetry-allowed with finite multiplicity 120, while dynamical vanishing or subtraction through that order remains open. Overlaps flagged for the chief:

- Two lanes proposed computing the continuous `SO(4)`/`O(4)` multiplicity despite an explicit ruling giving that computation exclusively to a third lane; that third lane has now delivered the exact result (120/234), so the other two should cite it rather than recompute it.
- The late wildcard claim targets the same `Hom_{B4}(Λ², End(V19)) = 10 = 3 + 5 + 1 + 1` contact-space orbit and 7-dimensional noncanonical gap, plus an explicit Gaussian model, as the dedicated frame proof lane, while the bridge report already supplies the corrected frame cut theorem. Scope must be split or the wildcard redirected.
- Three lanes proposed certifying the same actual-dictionary dimension 500 and first-order multiplicity 889 by distinct methods (fixed-prime jet rank, explicit monomial dictionary plus character, symbolic relation proof plus the weight-5 quotient sector). Independent certificates are valuable, but they must not be counted as three separate ledger advances; the referee and clean-room manifest lanes overlap the same finite core and should issue one verdict and one packaged rerun.
- One referee claim predates the sibling claims and still targets only seeds; it should be refreshed to referee landed campaign results. One bridge card still calls the actual multiplicity pending adjudication and should refresh to 889/234/120 (non-load-bearing).

Unfinished preceding-wave artifacts were also quarantined: a consumer-contract checker rerun reports 443 passes and 10 failures, and two bridge/boundary logs report failures without landed reports. These are diagnosed inherited artifacts, not accepted campaign results. No finite, kinematic, conditional, testbed, symmetry-refined or formalized result in this audit is presented as an actual four-dimensional SU(2) Wilson theorem.

## 5. Verification

All exact checks use only the Python standard library and exact integer/rational arithmetic. The audit script runs 67 checks with zero failures: 31 for the 384-element character computation and sector/kernel identities, 8 for density-exponent arithmetic and bounds, 20 for ledger, lane-board and sibling-claim line locks, and 8 for the late-claim/report addendum line locks. A rerun of the prior exact adjudication script gives 41 passes and zero failures. No campaign ledger, lane board, directive, dossier, seed or proof file was modified by the audit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
