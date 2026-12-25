# Strong-coupling polymer positivity: consumer DAG, exact cut sets, and missing hypotheses

## Summary

A machine-readable consumer DAG maps the accepted strong-coupling polymer-positivity results to the Wall-I, Wall-II, constructive-existence and continuum targets. The graph has 63 nodes, 16 AND-hyperedges and 23 relations, is acyclic, and leaves every actual 4D SU(2) Wilson wall target underived: no accepted strong-coupling result implies Smith `E`, the tuned principal-box bound `(B_tun)`, `(H2)_diag`, `BP_loc`, a physical/continuum mass gap, constructive existence, or the Clay problem. Every open hypothesis is an explicit node, and all inclusion-minimal open cut sets are enumerated.

## Scope

Fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics and consumer accounting only. All strong-coupling bounds are fixed-coupling finite/local/conditional statements; all actual-Wilson targets remain open, and every ceiling is a method or representation ceiling.

## Exact minimal open cut sets

- Wall-I (`E`): exactly three minimal packages: `{ (B_tun) }`; `{ (CTL)_s and X_cont(s)<1/8192 }`; or the portal `{ uniform-in-N Kotecky-Preiss constants along beta_N(h)/4 -> infinity }`.
- Wall-II (`(H2)_diag`): exactly three minimal packages: `{ boundary layer BL, weak-coupling BP_f }`; `{ SDPI M1, M2 }`; or `{ Borel remainder with cancellation, continuation and uniform (B4) }`.
- Wall-II gap: each `(H2)_diag` package together with Def.-44 diagonal limit/nontriviality/AC regularity.
- Clay: exactly six minimal packages combining the five existence/Wightman inputs `{ Balaban (B1)-(B4)/(SVG-W), O4c/LOC2, L10/(L10-NF), weighted (I1)/(I2), Wightman/OS }` with one of the three Wall-I gap branches or one of the three Wall-II gap branches.
- Fixed-coupling lattice gap: one conditional package of six explicit hypotheses: quoted sheet-to-support tree identities; four separate finite-support completeness subleaves (cube-filling completeness through 16 faces, independent enumeration of the quoted shell counts at 18/20/22, residual F=18 multi-sheet shells beyond the one-doubled shell, and the Lemma-117 n>=24 tail); and the weighted all-order seam/mixed-sheet tail majorant.
- The embedded all-degree-2 weighted tail bound has an empty cut set: it is proved on its closed-support scope.

## Accepted-result constants mapped into the consumer DAG

- **Degree-2 tail repair and sharpening.** Closed all-degree-2 supports through a fixed link satisfy `N_n <= 6*5^(n-1)` and, sharper, `c_n <= 3*5^(n-1)` with exact `c_6=12, c_8=0, c_10=180, c_12=240, c_14=3276`. The unrestricted connected-support bound `6*5^(n-1)` remains false (`n=2: 105 > 30`, `n=3: 2282`, `n=4: 53928`). Certified majorants: `B_deg2(0.539) <= 8.677545384188e-9` and `B_deg2(0.55615) <= 1.254996684537e-8`. The mixed-sheet/seam all-order tail remains open.
- **Repeated-face unfolded-map obstruction.** The repeated-face count `3*5^(F-1)` is false at `F=24`: `N_4=12*(4!)^12*(3!)^6=20446719959719867318272 > 3*5^23=35762786865234375` (ratio `5.71732e5`); the 6-choice uniform repair fails the budgets (`R_6(0.55615)=0.207275610 > 0.015`, `R_6(0.539)=0.126886903 > 0.01544`). This is a different object from the distinct-plaquette closed-support count.
- **Infinite seam-link flattening rank.** For the exact degree-3 link weight, the matrix `L(a,b,c)` has infinite rank: the `R x R` minor `L(2r,j,j)` is upper triangular with zero entries for `j<r` and diagonal `2^(2r)/(2r+1) != 0`, all parity-even. No finite-state, finite-bond-dimension or finite-rank link-factorized representation exists even with signed weights. The local pairing-basis tensor has negative mass `1/3`, so no positive local delta-pairing/loop-gas/FK representation exists at any positive coupling.
- **Corrected fixed-coupling certificate.** Including the non-mod-2 n=11 term `R_n11=4x^12*4800+4x^16*39321600 = 7.281583584e-6` at `x=0.144509753819`, with corrected shell counts `N_p(12,16)=(80,2728)`, all three cap shells through 18 faces and the quoted 18/20/22 shells, gives `total=0.014998992241 < 0.015`, exact margin `1.007758617e-6`, `T_0=11608`, and lattice gap `>=5.8356204651e-5`. The pre-`R_n11` row `0.014991710658`/margin `8.289342e-6` overstated the margin by factor `8.2255`; `T_0` and the gap bound are unchanged. Any omitted F>=18 shell above `1.00776e-6` would kill this witness.
- **Series/Borel ledger.** The former open area-20 quantity is resolved: `A20=65974697/5308416=12.428320802288>0`; `[beta^20]E_c1=634457894989/43834436222976000=1.447396042147444e-5>0`; `pi*C_log^{<=20}(t=2)=-44898160400/81<0` with all leading-log components negative; nearest singularity `t=2<c_*=3*pi^2/11=2.6917102912`. The finite cost-20 ledger is closed; the all-order Borel remainder is still open.
- **Local-zero scope correction.** The threshold `beta_localzero=1.96162046` is only an unshifted origin-Taylor radius ceiling, not a positivity no-go at crossover: re-centered Rouche disks cover the crossover activity `w_cube(2.2) in [0.040165819655058,0.040165819655778]`. Regular-tree uniqueness at `beta <= 2.144940249229 < 2.2` is the surviving local scalar ceiling (tree margin 2.50%; KP 36.25%).
- **Portal/separation/tuning.** Exact SU(2) constants `(alpha_*,r_*)=(17/50,9/200)` give `n_crit=783` with `U(783)=0.014269472333 < 2/137=0.014598540146 < U(782)=0.014850159882`. Sharp standard separation at crossover 2.2 is `beta_N/beta_* >= 1.102648e8` (conservative effective column `>=2.756620e7`), and `2.2/0.55615=3.955767`. At `k=12` the allowed interval `[0,14]` is covered only 14.012%/4.287%/3.973% by the local-zero/first-strip/conditional windows, with the upper 85.988% failing local zero-free criteria (`w_cube(14)/r_min >= 84.943129`). The linear-tuning example `c>=0.05` fails at `c=1/20` (`beta_12=0.6 <= 0.600203`); the sharp condition is `c>beta_*/12=0.0500169166...`.

## Errata propagated

1. Degree-2 all-order label: refuted unrestricted support count corrected; closed-support scope repaired to PROVED with the sharper constant `8.677545384188e-9`.
2. Coupling normalization: thresholds in standard `beta_W=beta_N(h)`; sharp homogeneous ratio is 4x the conservative effective column.
3. Linear tuning: `c=1/20` counterexample; sharp `c>beta_*/12`.
4. Link-profile label swap (base `{2:32}`, full `{2:28,3:4}`).
5. Same-colour seam-check defect corrected; accepted seam values `4/3, 8/3, 8, 1088/45, 4832/63, 2, 0`.
6. Adaptive interval cell counts are engine-dependent, not conflicts.
7. Omitted `R_n11` term corrected; `T_0` and gap unchanged; printed row omitting cap shells is superseded.
8. Local-zero threshold re-scoped to origin-Taylor radius only.
9. Degree-2 closed-support repairs adjudicated; sharper constant supersedes weaker valid constant; repeated-face count is a distinct refuted object.
10. `A20` resolved positive; stale open branch removed; all-order Borel remainder open.

## Reproduction

The pure-stdlib build script writes the machine-readable consumer DAG and the pure-stdlib check script verifies all quoted constants with exact integer/Fraction arithmetic, graph acyclicity, reachability, and minimal cut-set equality. All checks pass with zero failures. All actual 4D SU(2) Wilson `E`, `(B_tun)`, `(H2)_diag`, `BP_loc`, crossover, mass gap, continuum existence, and Clay targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
