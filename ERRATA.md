# Errata and withdrawn claims

This file records corrections to earlier reports. When a report in `research/` conflicts with
an entry here, this file and the later audit take precedence.

## Core estimates and constants

- **Factor-7 flux-gap bound withdrawn.** `ℓ₀ Δ_flux ≥ log(7 / t_i)` and the numerical value
  `8.944419` are not valid consequences of Smith `E` in general. The valid generic bound is
  `ℓ₀ Δ_flux ≥ log(m_f / t_i)`, with `6.998509` at `i = 0` for `m_f = 1`. The value `8.944811`
  requires all seven flux sectors to share the top energy. Earlier uses in `FVC_THEOREM.md`,
  `E_WILSON_LOOPS.md`, and downstream summaries are corrected.
- **S1_5 is strictly stronger than E.** `θ_i(ℓ0 / 32) ≤ s5` implies E and full FVC but is not
  equivalent to E. The sharp threshold is `s5# = 0.7879183925`. The phrase "weakest sufficient
  condition" in early summaries was too strong.
- **MAC(2) thresholds reconciled.** Best proven static C=2 threshold is `x_crit* = 2.711571818e-3`
  with minimal tuning ratio `t1 / t0 = 5.17079056`. Earlier linear thresholds `9.544279e-4` and
  `18.619` are valid but weaker. The linear `512x` route needs ratio at least `18.619`.
- **Toron oscillation benchmark updated.** The homogeneous-mode estimate `2.885737` in
  earlier summaries is replaced by the full one-loop holonomy potential oscillation
  `2.066494` (`TORON_POTENTIAL.md`); in the constant-mode analysis the corrected harmonic
  `n = 0` piece is `2|alpha|` and does not create a lift. Independent replication confirms
  `Omega_1l = 2.066494151` and the threshold window `9.837231` to `12.091537` at
  `beta_eff = 1` (`TORON_REFEREE.md`). One-loop, instanton, thin-vortex, and gapped-model
  contributions leave at least `7.7707` (zero-flux) or `10.0250` (all-sector) to a
  nonperturbative holonomy potential.
- **Constant-mode harmonic holonomy domain.** The `2 sqrt(3) pi = 10.882796` harmonic
  oscillation and `0.462289` / `1.849156` crossings printed in `TORON_QUANTUM.md` use the
  doubled region `|alpha| <= sqrt(3) pi`. On the period-`pi` adjoint/Weyl cell the local
  harmonic `n = 0` value is `sqrt(3) pi = 5.441398` (crossings `0.053345`, `0.213381`), and
  the full one-loop continuum holonomy oscillation is `2.066494` (`TORON_POTENTIAL.md`,
  `TORON_REFEREE.md`, `TWISTED_SPECTRA_REFEREE.md`). The variational failure of the
  non-adiabatic constant-mode model at `beta >= 0.21` is unaffected.
- **Equality/iteration gaps.** Several early notes claimed exact fixed physical sides while using
  floors `floor(N t1)`. The corrected reports use explicit fixed admissible sides and state the
  rounding errors.
- **`β_B > 0` and UV transfer.** Primary-text Balaban sources support `0 < β_B ≤ 1/7`; Smith's
  loss-file statements need the corresponding qualifier. The block-inverse bound (3.132) is
  printed without proof but is not load-bearing once the inverse kernel decay is derived
  directly.

## Strong coupling

- **`β_s` correction.** `β_s = (3/8) r_KP = 0.00202125`, not `38 r_KP ≈ 0.20482`.
- **Strong-coupling window status.** The conditional star/flow endpoint is `β_W ≤ 0.3637`
  (`λ_max ≤ 0.9999375`, `ε_min ≥ 6.25e-5`); the numerical ceiling of that template is near
  `0.363724`. Full FVC certificates stop at `β_W < 0.001836866`.
- **G2-rest at `β = 0.4` or `0.5` is not proved unconditionally.** The original target
  rows fail the published Appendix Q base inequalities. A conditional Round-3 result holds only
  under an explicit residual scalar cap `Z_res ≤ 0.009446` at `β = 0.4` and `≤ 0.009578` at
  `β = 0.5`. The unconditional frontier remains `0.3626`.
- **Legacy Round-2 G2-rest** uses a different weight scale and does not imply Round-3 G2-rest.

## Spin-network and series corrections

- **Missing Haar amplitude.** Early `E_SERIES` calculations omitted the link-projector or
  manifold Haar amplitude. Exact SU(2) values include torus `1/16`, cube `1/16`, weight-8
  manifold `1/256`, branched weight `1/128`, and spin-1 torus `1/81`. The old threshold
  `β* = 0.1567` is withdrawn; the corrected small-torus crossing is near `β* = 0.31528`.
- **Mixed-orbit series.** An earlier audit used a stale pre-fix snapshot of the mixed-orbit
  amplitudes. The corrected mixed-orbit amplitudes and full β¹² series were verified by
  independent integration and Monte Carlo; the stale audit is superseded.
- **Area-10 enumeration correction.** The area-10 graph enumeration missed 56 supports.
  Corrected coefficients: the area-10 term is `672 R¹⁰`, not `224 R¹⁰`. The area-12 and
  area-14 branched evaluator also failed; corrected exact values are in the higher-order
  series report (`4D_SERIES_HIGHER.md`).
- **Area-12 coarse marginal and support counts.** `BL_SCALING.md` and `BL_SERIES.md`
  used a single-pairing link evaluator that returns `integral chi_1^4 = 86/27` instead of
  `2`. The exact one-step series is
  `E[chi_1] = 1/8 t^4 + 1/8 t^8 + 21/32 t^10 + 77/512 t^12 + O(t^14)`, giving the `beta^12`
  coefficient `-165277/849346560` in `beta`; the corrected `beta^14` coefficient is
  `1515833/11890851840` (`t^14` amplitude `89/64`). Correct support counts are
  `{4:1, 8:16, 10:96, 12:308}`; the Gram-corrected area-16 amplitude is `15007/4096`
  and `E[chi_1]` is corrected through `beta^14` (`BL_SERIES_GRAM_CORRECTED.md`). The
  `beta^16` coefficient and area-16 distribution in `BL_SERIES.md` remain open pending
  Gram evaluation (`BL_SERIES_GRAM_CORRECTED.md`);
  `COARSE_ACTION_BOUNDARIES.md` also quoted the stale `3/16 t^10` coefficient, so its
  two-coupling arithmetic changes accordingly. Corrected SU(2)-fusion two-coupling
  coefficients are `lambda_1 = 1/8 t^4 + 1/8 t^8 + 21/32 t^10 + 2093/13824 t^12` and
  `lambda_2 = -19/3456 t^8 + 1/1296 t^10 - 2399/155520 t^12`; the predicted `E[chi_3]`
  and ratio `-30` kill survive (`COARSE_ACTION_REFEREE.md`).
- **KS_4D A=3 flux-order signal retracted.** The A=3 nonzero-flux lowering and
  plateau reported in `KS_4D.md` is a truncation artifact. Completing the A=4 (`j <= 2`)
  sector on the `1^3` slice keeps the zero-flux sector as ground state for `t <= 10` with
  positive `w1` splitting (the `w1` A=4 value differs from the A=3 plateau and neutral
  gaps shift by up to 44%); exact `A=1` linear spectra, twist-trace identities, and the
  `1x1x3` winding geometry are recorded in `KS4D_A4_COMPLETION.md`.
- **Borel `t = 2` scope.** The planar `t_j = 2 / 4^j` ladder belongs to the planar matching map,
  not actual 4D local block-map coefficients. Actual finite-support coefficients have nearest
  singularity `t = 2`; termwise Borel disks cannot reach `c_r > c_* = 3π² / 11`. Full
  worldsheet cancellation remains open. The `G <= 10` finite-support example in
  `BOREL_CANCELLATION.md` uses the pre-correction area-10 coefficient (`C = -5008/π`); the
  corrected cumulative values are `C = -13968/π` through area 10 and `C = -666704/π` through
  area 14 (`4D_SERIES_HIGHER.md`, `BOREL_WORLDSHEET.md`, `BOREL_SADDLES.md`). Proposition 1.1
  of `BOREL_SADDLES.md` shows that finite critical values of the complexified Wilson action
  are discrete; this removes a finite-critical-value continuum cut at `a = 2`, but does not
  decide whether a legal-torus critical or pinch value at 2 exists.

## H2, SDPI, and Gaussian corrections

- **Finite-layer `(Loc)` scope.** The assertion in `XAVG_RP.md` §1.2(5) that finite-width
  coarse boundary support of `D_x` is proved for finite-range Gibbs measures is withdrawn. An
  exact finite-range 1D Z2 counterexample shows `D_x` is not supported on the cut boundary
  layer (`BL_LOC.md`). Only the exponential-tail replacement is generally valid; exact
  `(Loc)` for actual Wilson is open.
- **Unnormalised `(SLAB_0)`, `(BC_K)`, and volume-uniform `(BL)` scope.** For product
  measures on large tori the unnormalised boundary-shell count grows with torus side; the
  valid product-law statement is the shell-line ratio bound with constant `2d/(n'-1+2d)`.
  Literal `L`-independent `(SLAB_0)`, `(BC_K)`, and volume-uniform `(BL)` fail; the ratio
  `(X_avg)` bound with p=1 is the correct all-tori target (`BL_LOC.md`). For actual SU(2)
  Wilson the `(BL)` failure is conditional on strong-coupling single-link leakage positivity;
  `(BC_K)` with a side-independent `K` is false for every `0 <= beta_W <= 1/300`
  (`BL_BCK.md`).
- **Low-dimensional SU(2) trial weights and tube scope.** The SU(2) coarse-loop trial
  tables in `LOWDIM_SCALING.md` used a stale corner factor; corrected weights are
  `G_new = 5/16` (`d=2`), `(5n+2)/8` (`d=3`), and `n(5n+4)/4` (`d=4`), with
  `G/n'^(d-2) -> 5/16`. The `8x2` (`n'=4`) tube wraps and is not genuine `p=1` evidence;
  fixed-`n'=2` tubes show `||S||` linear in `Lx` with `eps_X` constant, and the `<2e-4`
  agreement holds only for `m <= 0.1`. Base-link and site-cube conventions differ
  (`7/5` vs `2`, `6` vs `16`, `3/7` vs `1`) (`LOWDIM_RECONCILIATION.md`).
- **H2 extremizer Cholesky congruence corrected.** `H2_EXTREMIZER.md` used the
  congruence `L^{-T} A L^{-1}` where `L^{-1} A L^{-T}` was required (with `B = L L^T`).
  Its reported `C_A^min` beta-growth from `2.005` to `13.889`, the flat `beta=2`
  frontier, and the extremizer anatomy are artifacts. Corrected `4x4` `L2` `C_A^min` is
  beta-flat near `2.006-2.009`; `C_B` excess is at most about `7e-6` for `beta <= 1` and
  about `2.5e-3-3.1e-3` at `beta = 2` (`H2_EXTREMIZER_AUDIT.md`).
- **Literal 1D all-chaos target.** `C_B ≤ 1 + 1/n` is false at finite regulator in the 1D
  Gaussian model at `m = 3`. The correct uniform shape is `C_B ≤ 1 + (1 + η) / n` or
  `1 + 1/n + C / μ²`.
- **SDPI trial scaling.** True trial scaling is
  `δ²_trial = [7/256 · β_W² / n⁴ + 1/256 · β_W⁴ / n²] (1 + O(1/n)) + O(β_W⁶ / n²)`.
  The earlier `Θ(β_W⁴ / n)` heuristic and the "any fixed K > 0" reading were wrong. Trial
  lower bounds cannot substitute for all-`f` upper bounds.
- **Unprojected Gaussian corner counterexample invalid for gauge-invariant H2.** Its corner
  vector is a longitudinal gauge direction and is not in the gauge-invariant coarse algebra.
  The gauge-projected corner covariance is positive definite. The valid gauge-invariant
  straight-path Maxwell obstruction is the volume growth `C_A^min ~ L²` and `C_B^∞ > 1`.
- **Projected cross-term scope correction.** The `rect(2,3)` vanishing cross term holds for
  that pair only. The claim that the full projected cross starts at `O(β⁴)` is too broad;
  `V₂` has nonzero components on several residual loops.
- **Sign correction in a derivative calculation.** The derivative `dC_B / dλ` used `-λ/L`
  where `-λ/n` was required. The published signs were reversed.

## Scope and verification warnings

- **Foss claim (external, unverified).** A self-published all-groups claim appeared on 21 Dec
  2026 with finite-algebra Lean files and proprietary software. It is not reviewed and has no
  bearing on this repository.
- **v5 paper status.** The Preprints 202611.1282 v5 DOI was absent at the last check. Repository
  README edits are not a published paper.
- **Lean scope.** Lean modules verify deterministic cores. They do not close the weak-coupling
  or crossover Wilson estimates, and a Lean-only artifact is not a Clay solution.
- **Numerical claims.** Monte Carlo and truncated transfer data are finite-volume, finite-rank,
  or toy-model evidence. They are never presented as proofs of continuum Yang-Mills.

## See also

- [README](README.md)
- [Documentation hub](docs/README.md)
- [Attack map](docs/ATTACK_MAP.md)
- [Reading paths](docs/READING_PATHS.md)
- [Evidence policy](docs/EVIDENCE_POLICY.md)
- [Research index](research/INDEX.md)
- [Errata](ERRATA.md)
- [Open problems](OPEN_PROBLEMS.md)
