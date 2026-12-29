# Certified Computation Audit: Fibre, Schur/SDPI, Z2 Wilson, Polymer, and RG Computations

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact rational audit, model-class scope).** The 4D positive local Gaussian small-torus fibre operator has exactly `14` distinct rational fibre eigenvalues summing to `240`, with `lambda_min(D_block)=18/35` of multiplicity `4` (strictly below the prior `5/7` witness) and exact explicit minimum eigenvector `w_mu=[1,-1,-1,1]`; five exact `eps`-table minima `18/35, 55/117, 189/425, 1071/2501, 100701/241001` are reproduced.
  2. **`PROVED` / `COUNTEREXAMPLE` confirmed (finite-dimensional block algebra).** The inherited lower-SDPI-equality "exists bottom eigenvector with `Bv=0`" condition is refuted by two admissible blocks with `alpha_SDPI=16/7 > 2=alpha_D`; the corrected criterion `S_V - lambda_min(D) I >= 0` has zero mismatches on an independent 69-block rational grid (old condition: 26 mismatches).
  3. **`PROVED` (exact rational audit).** The finite-torus `(H1)` corridor table at `beta_W=k+2` for `k=8..12` is reproduced, including `L_max_even=31654` at `k=11`, `531223100504` at `k=12`, and `beta_max(L=8)=3,6,11,21,38`.
  4. **`PROVED` (exact rational audit, full `2^16` enumeration).** In the 2D `Z2` Wilson `4x2 -> 2x1` model, `Z=16842752` (untwisted) and `16711680` (twisted), the exact `W`-block floor is `273/269` in both sectors, the `K_g` compression has rank `4` with `V`-floor in `[546/835, 653893/1000000]`, and the coupled-Schur failure witness is exact: `b=-273/281 e_0`, coupled minimum `-971170466/188363095581<0`.
  5. **`PROVED` (exact rational profile arithmetic).** All eight polymer-profile witnesses match stored totals to 15 digits (including `F4*` infeasible at `0.600203`, feasible at `0.60017`; `Hcorr` endpoint margin `1.007758617e-6>0`; zero-tail ceilings), and all seven infeasibility certificates (`1627` leaves) pass independent cover and strict leaf-inequality checks.
  6. **`PROVED` (exact rational series audit).** The one-step `b=2` RG marginal series reproduces all old/missing/corrected coefficients through `beta^16` and cost-`<=16` `beta^18*`, including the `beta^16` sign flip and inherited `beta^8` mismatch `19/884736`.
  7. **`NUMERICAL` (90-digit audit of 2D SU(2) torus witness; exact rational Bessel inputs).** At `beta=69923/50000, T0=2`, independent Bessel enclosures give `X=1.220554879443810e-4<1/8192`, `Y=1.489917053670381e-8`, `psi=2.440960767182253e-4 in (1/4097,1/4096)`, `gamma=4.505490071703`, `b_X=4.505486884524`, `b_two=4.505490071693`; the strict two-box target `b=9010977/2000000` passes via exact rational `exp` comparisons.
  8. **`PROVED` (errata/scope audit).** No new numerical erratum was found; both known errata in scope are confirmed. All audited claims remain model-class/finite-model/formal-series only; actual 4D SU(2) Wilson targets remain `OPEN`.
- **Scope:** independent clean-room audit of the listed fibre, Schur/SDPI, finite-torus, 2D Z2 Wilson, polymer-profile, and RG computations. No actual 4D SU(2) Wilson theorem, continuum, mass gap, or Clay claim is made or promoted.
- **Constants:** fibre table `18/35:4, 5/7:4, 47/63:18, 8/9:24, 152/165:28, 1:6, 79/77:48, 5289/5005:15, 10/9:24, 310/273:32, 13/11:4, 119/99:24, 180/143:8, 17/13:1`; corridor ceilings `31654, 531223100504`; 2D Z2 Wilson `W`-floor `273/269`, coupled minimum `-971170466/188363095581`, `b=-273/281`; polymer totals `0.0115853338848497`, `0.0115694710144584`, `0.0149989922413829`; RG series corrections through `beta^18*`; torus witness constants as above.
- **Files:** this public report; clean-room pure-standard-library audit script and run log (`28 PASS / 0 FAIL`) accompany the submission package.
- **One-line public summary:** An independent clean-room exact-arithmetic audit reproduces every load-bearing constant and certificate in the fibre, Schur/SDPI, 2D Z2 Wilson four-block, polymer-profile, and RG-series computations, with 28/28 audit checks passing and no new erratum.
- **Opening exploited:** the author-side exact computation logs and certificates for these five computation families had no independent clean-room rerun; rebuilding each computation from its printed definitions tests for stale constants, sign errors, and scope leaks.
- **Ledger item moved:** the counterexample/obstruction sweep's computation-audit entries for coherence/fibre/SDPI testbeds and the constants/scope kill-retain register move from "author-side PASS only" to "independently reproduced exact certificates (28/28 PASS, 0 FAIL, no new erratum)"; no audited model-class result is promoted to actual 4D SU(2) Wilson, and actual-Wilson items remain `OPEN`.

---

## Audit method and pass/fail table

The audit reimplements each load-bearing computation from the printed definitions in pure Python 3 standard library using exact integer and `Fraction` arithmetic (no author-code imports): exact Fourier/Walsh eigenvalues, exact Schur block algebra, exact finite-torus corridor arithmetic, full `2^16` configuration enumeration and rational `LDL^T` PSD tests, exact rational Bessel enclosures with geometric tail bounds and profile leaf inequalities, and exact formal power series. Transcendental logs in the 2D SU(2) torus witness are evaluated at 90-digit `Decimal` from exact rational Bessel endpoints with exact rational `exp` comparisons; all margins are far above precision error.

| Audit | Computation family | Independent checks | Verdict | New erratum |
|---|---|---|---|---|
| A | 4D Gaussian small-torus fibre spectrum | 4/4 exact rational: spectrum table, `18/35` minimum, witness, five-`eps` table | `PROVED` (model class) | none |
| B | Schur lower-equality erratum | 4/4: two counterexamples, independent 69-block grid (`26` old mismatches, `0` corrected), witness arithmetic | `PROVED` / `COUNTEREXAMPLE` confirmed | none (known erratum confirmed) |
| C | Finite-torus `(H1)` corridor | 2/2: exact `k=8..12` table and coupling ceilings | `PROVED` (exact rational) | none |
| D | One-step RG marginal series | 4/4: leading terms, old/missing/corrected series through `beta^18*`, sign flip, `beta^8` mismatch | `PROVED` (exact rational) | none (known series erratum confirmed) |
| E | 2D SU(2) torus two-box gap witness | 4/4: thresholds, printed values, sharp bracket, strict two-box target | `NUMERICAL` audit (90-digit logs) | none |
| F | 2D Z2 Wilson four-block enumeration | 7/7: untwisted/twisted matrices, `273/269` floors, PSD/kernel, rank-4 compression, `V`-floor bracket, exact coupled Schur counterexample | `PROVED` (finite model) | none |
| G | Polymer profile ceilings | 3/3: constants, 8 witnesses independently re-evaluated, 7 certificates (`1627` leaves) independently rechecked | `PROVED` (profile arithmetic) | none |

## Errata and scope register

- **Confirmed erratum 1 (Schur lower equality):** two admissible blocks satisfy the old condition but give `alpha_SDPI=16/7>2=alpha_D`; the corrected condition `S_V - lambda_min(D)I>=0` matches the exact equivalence on all tested blocks.
- **Confirmed erratum 2 (RG series):** old `beta^10+` coefficients omit even-spin insertions; corrected coefficients and the `beta^16` sign flip reproduce exactly.
- **No new discrepancy:** all audited constants and certificates match; zero results are killed.
- **Scope wall:** all results are finite-model, 2D, Gaussian-testbed, finite-torus, or formal-series statements. Actual 4D SU(2) Wilson bounds, tuned-box transfer, mass gap, continuum existence, and Clay remain `OPEN`.
- **Limitations:** other computations in the same families (separate nonabelian class-function and small-coupling actual-Wilson expansions) were not re-audited in this pass; the 2D Z2 classical-spin block-map toy and the 78-cube graph/Sturm re-certification were cross-checked by rerunning author verification suites rather than rebuilt clean-room; those suites reported `24/0`, `30/0`, `87/0`, `42/0`, and `ALL CERTIFICATES PASS; ALL CORRUPTIONS REJECTED` (`22/22` corruptions rejected).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
