# Strong-coupling polymer positivity: consumer DAG, corrected fixed-coupling witness, and the actual-Wilson no-edge verdict

**Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics, exact finite/local arithmetic, and consumer-target accounting. The conditional fixed-coupling witness below is a lattice-unit, fixed-spacing statement at `beta_W = 55615/100000`; it is not an actual-Wilson weak-coupling, tuned-coupling, crossover `beta = 2.2`, continuum, mass-gap, or Clay theorem. All actual-Wilson targets remain open.

## Main results

1. **Consumer DAG.** A machine-readable implication graph (68 nodes, 16 AND-hyperedges, 28 constraint relations; acyclic) maps every strong-coupling positivity result to the Wall-I, Wall-II, and constructive-existence targets, with exact constants and every missing hypothesis named. No strong-coupling result node derives any Wall-I target (`E`, the tuned tree bound `(B_tun)`, the mass gap), Wall-II target (`(H2)_diag`, `BP_loc`, the mass gap), constructive continuum existence, or Clay. Even adjoining all three named strong-coupling hypotheses derives only the fixed-coupling lattice-gap node.

2. **Certified fixed-coupling witness.** At `beta_W = 11123/20000 = 0.55615`, `F_s = 3/200`, `q_s = 1001/1000`, including the corrected support counts `N_p(12,16) = (80,2728)`, the exact one-doubled cap shells through `F = 18`, the non-mod-2 `n = 11` term `R_n11 = 4 x^12 * 4800 + 4 x^16 * 39,321,600`, the complete `F = 18` two-doubled shell, all known `F = 16/F = 18` low shells, the new `F = 16` five-doubled-plaquette shell `R_caps16^(5) <= 1.6065e-11`, and the `F = 18` one-tripled cap term `R_caps18^(3) <= 9.9741e-13`, exact outward rational Bessel enclosures give
   - `total = 0.014998992387788`, exact margin `1.0076122123e-6 > 0` (adding the tripled-cap bound gives `total = 0.014998992388785`, margin `1.007611215e-6`),
   - first wrapping `T_0 = 11608` (wrapping fails at `11607`),
   - lattice transfer-gap lower bound `>= 5.835620465125828e-5`.

   The earlier four low shells summed to `1.303401e-10`; the five-doubled shell adds at most `1.6065e-11` and the tripled shell at most `9.9741e-13`. The result is conditional on the quoted tree identities, finite-shell completeness beyond the known classes, and a weighted all-order seam/mixed-`k` multi-sheet tail majorant. Any single omitted positive shell above about `1.0076e-6` would kill the witness.

3. **Errata reconciled.**
   - The earlier pre-`R_n11` row `total = 0.014991710657798652`, margin `8.289342e-6` is superseded.
   - The printed row `total = 0.014998990690`, margin `1.00931e-6` omitted the `F = 16/18` cap terms `R_caps16 + R_caps18 = 1.551396e-9`. Including them with `R_n11` gives `total = 0.014998992241`, margin `1.007758617e-6`; adding the remaining known low shells gives the current `0.014998992371723` / `1.007628277e-6`. An independent clean-room referee reproduced both historical omissions and the current positive margin.
   - The former `beta = 0.600203` profile crossing is withdrawn: `R_n11(0.600203) = 1.857857449e-5` flips the old margin `+3.2453e-6` to `-1.533327449e-5`. Exact rational certificates place the corrected profile ceiling in `[0.600170, 0.600180]` and the tail-from-18 profile ceiling in `[0.5567, 0.5568]`.
   - A shifted zero-free disk centred at `w = 2` with radius `2.01` covers the whole physical activity range `[0, 4)`, refuting the literal reading of the origin-centred local-zero radius as a local-analyticity barrier at crossover or beyond; the origin-centred coverage percentages are not analyticity obstructions. The `beta = 11/10` zero-tail profile no-go is certified using only the four lowest certified shells `N_p(6,10,12,14) = (4,60,80,1092)` (117 exact cells).
   - The cost-20 Borel quantity is closed: `A20 = 65974697/5308416`, full `[beta^20]E_c1 = 634457894989/43834436222976000`, and `C_log^{<=20}(t=2) = -44898160400/(81 pi)`. This does not cancel the full `t = 2` branch or close the Wall-II Borel remainder.

## Open hypothesis cut sets

| Target | Open inputs (one choice per OR package) | Supplied by strong-coupling results? |
|---|---|---|
| Wall-I `E` | `{(B_tun)}`; or `{(CTL)_s, X_cont(s) < 1/8192}`; or portal `{uniform-in-N kinetic/Poincare constants}` (plus a transfer from the fixed-beta certificate) | No |
| Wall-II `(H2)_diag` | `{BL, BP_f}`; or `{M1, M2}` (uniform split constants and all intermediate non-Wilson laws); or `{Borel remainder}` | No |
| Wall-II gap | `(H2)_diag` + coarse `H1` + diagonal limit/nontriviality/AC regularity | No |
| Existence / Clay | Balaban bounds + O4c/LOC2 + L10/(L10-NF) + weighted (I1)/(I2) + Wightman/OS + a gap route | No |
| Fixed-coupling lattice gap | quoted tree identities + finite-shell completeness + weighted all-order seam/mixed-`k` tail majorant | Conditional only |

The Wall-I portal requires uniform-in-`N` kinetic/Poincare constants along `beta_N(h)/4 -> infinity`; with `(alpha_*, r_*) = (17/50, 9/200)` the threshold index is `n_crit = 783` (`U(783) < 2/137 < U(782)`). Coupling separation at the witness is `beta_N/beta_* >= 4.361820e8` (conservative `beta_eff/beta_* >= 1.090455e8`); crossover `2.2 / 0.55615 = 44000/11123 = 3.955767`. At the Wall-II edge `k = 12, beta = 14`, `w_cube(14)/r_min >= 84.943129`; linear tuning `beta_k = c k` requires `c > beta_*/12 = 0.0500169166`.

## Companion finite results mapped into the graph

- **Closed all-degree-2 support bound:** for connected closed all-degree-2 plaquette supports through a fixed link in `Z^4`, a canonical boundary-link completion injection proves `N_n <= 6 * 5^{n-1}` for every `n`; exact enumeration gives `N_1 = ... = N_5 = 0`, `N_6 = 12` (the twelve 3-cube boundaries). This restores the embedded all-degree-2 multi-sheet bound `B_deg2 <= 1.538812106141575e-5` at `beta = 539/1000`; the unrestricted counterexample (`105 > 30` at `n = 2`) stands.
- **Seam-tail no-go:** the inherited closed-surface-map count `3 * 5^{F-1}` fails first at `F = 24` (`N_4 = 20446719959719867318272 > 3 * 5^23`, ratio `571731.73`). Scalar per-incidence product factorization of seam links is excluded: `L(2^6) = 4832/63` forces `g_2^4 >= 18`, so the `k = 2` per-plaquette profile activity is at least `0.269515675270`; any product majorant would need closed-support growth base `< 3.7104`, whereas the proved base is `5` (even base `4` fails). A degree-aware vector-valued link summation remains required.
- **Representation classification:** positive local delta-pairing/FK loop-gas representations of the SU(2) Wilson seam tensor are impossible for every `beta > 0` (unique pairing-basis coefficients `(1/3, 1/3, -1/6, -1/6)`, minimal negative pairing mass `1/3`, `6j = -1/3`, Temperley-Lieb loop weight `-2`). All finite-state/finite-bond-dimension/finite-rank seam factorizations are impossible even with signs: the degree-3 link flattening has infinite rank (`L(2r,r,r) = 2^{2r}/(2r+1)`), finite-cutoff ranks are `rank L2^(K) = K` and `rank L3^(K) >= 2 floor(K/2)` (exact `K` for `2 <= K <= 16`), and any rank-`D` factorization fails by total sheet `<= 2D+2` (degree 2) or `<= 4 floor((D+2)/2)` (degree 3). The sole surviving positive-term description is the infinite-dimensional vector-valued sheet gas, conditional on the weighted all-order tail lemma.
- **Local/profile ceilings:** the 78-cube conflict graph contains induced claw, `C_4`, `C_5`, and `P_4`, excluding claw-free/line-graph/chordal/perfect/cograph/real-rooted shortcuts; its unordered triangle count is `5,458`. The regular-tree threshold `w_tree = 77^77/76^78` is optimal for all degree-`<= 78` criteria and stops at `beta_tree <= 2.144940249228 < 2.2`. Exact profile certificates give ceilings `[0.600170, 0.600180]` and `[0.5567, 0.5568]`, tail-rate brackets `[4.51375, 4.515]` (odd) and `[4.635, 4.63625]` (even), and zero-tail entropy-profile ceilings below `0.9` (a factor `2.2/0.9 = 2.4444` below crossover). A positive breach by graph-specific or nonlocal methods remains open.
- **Census:** the `F = 18` one-tripled-plaquette sector has exactly 24 caps, each with 7,776 states, connected weight `2170/81`, total weight `32`, and through-link coefficient `121520/27`; this contributes a new exact positive shell term `(121520/27) a_2 u^15 q_eff^16 Psi^28`. No new same-profile weight split appears; the known 24 anomalous one-doubled caps remain the unique split.

## What remains open

The weighted degree-aware all-order seam/mixed-`k` multi-sheet tail; residual `F = 18` (`k >= 3`, mixed) and higher-shell completeness; certified bounds for the newest tripled-cap and residual low-shell terms; a positive graph-specific/nonlocal criterion reaching crossover `2.2`; actual-Wilson tuned coupling, `(B_tun)`, `(H2)_diag`, `BP_loc`, continuum existence, mass gap, and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
