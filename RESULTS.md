# Results

This file summarizes the main verified mathematical results and obstructions in the showcase.
See the reports in `research/` for statements, hypotheses, and proofs.

## Reductions for the actual Wilson measure

- **Universal aspect-ratio bound.** For every positive-transfer reflection-positive system,
  small `X_{(2S)^3}(S)` implies a Smith defect bound at side `2S`. The sharp threshold is
  `x_crit = 2.711571818e-3` with `C = 2`; `C = 1` is false by an explicit counterexample.
- **Exact Smith-Wilson identity.** For a representation `ρ`, spacing `a_N`, and side
  `n = S / a_N`, the Smith defect equals the Wilson defect at the rescaled coupling:
  `D_N(h;S) = D_W(β_N(h) / D²; n)`.
- **Trace and confinement criteria.** Smith's bound, the two-time finite-volume trace
  criterion, twist-moment identities, neutral/flux decomposition, and the finite-volume
  confinement package are equivalent up to dyadic dilation and explicit thresholds. The generic
  flux-gap consequence is `ℓ₀ Δ_flux ≥ log(m_f / q_i)`; the factor-7 bound is withdrawn.
- **Principal-box scaling.** Finite-volume transfer traces have an exact spectral form
  `X(s) = log(1 + Σ_j e^{-s E_j})`. The threshold `X ≤ 1/8192` is equivalent to a uniform
  gap-density-trace condition. Finite-N reconstruction and the conditional continuum
  Hamiltonian are proved; convergence of the actual Wilson principal-box spectrum is open.
  On cubic boxes, cubic isospectrality collapses the eight centre sectors to three orbits, one
  axial twist controls all flux (`r_(1,0,0) = 1` iff the flux trace vanishes), and sharp
  unconditional cubic trace/twist inequalities hold. Constrained extremals show that
  positivity, cubic symmetry, and two-time positivity alone do not narrow the final twist
  window; dynamical input remains necessary. Exact block-spin pushforward identifies the
  nonzero fine transfer spectrum of the L-fold power with the coarse transfer spectrum, so
  the principal continuum spectral limit is equivalent to convergence of the exact coarse
  renormalization-group trajectory at fixed lattice spacing.

## Block-averaging and operator inequalities

- **Exact Schur and SDPI forms.** The two-block Dirichlet-form inequality is equivalent to an
  operator Schur condition. It gives sharp fibre-gap and off-diagonal leakage criteria and the
  SDPI Gram reduction.
- **Averaged split theorem.** Splitting `(X_avg)` into a boundary covariance term shows that
  `||Σ_x D_x|| ≤ C_∂ n'^3` on bounded-aspect tori implies `C_B ≤ 1 + K / √n'`, which is
  summable along dyadic towers. The scaling p=1 is sharp; p=2 fails in explicit Gaussian
  testbeds. Literal volume-uniform `(BL)`, `(SLAB_0)`, and `(BC_K)` fail on large tori; for
  product coarse laws the valid statement is a shell-line ratio bound, and finite-layer
  locality of `D_x` is false for general finite-range Gibbs measures (`BL_LOC.md`).
- **SDPI scaling.** The leading trial norms scale as
  `δ²_trial = [7/256 β_W² / n⁴ + 1/256 β_W⁴ / n²] (1 + O(1/n)) + O(β_W⁶ / n²)`.
  Trial lower bounds are distinct from the missing all-function upper bounds.
- **Linked-cluster and exact character data.** Exact coarse activities and windows are
  computed through high order, including corrections to earlier spin-network coefficients.
- **Gaussian obstructions.** Straight-path massless 4D free Maxwell fails volume-uniform
  `C_A` (`C_A^min ~ L²`) and has `C_B^∞ > 1`. Cube-average first chaos has numerical
  `C_B - 1 = O(1/n)` behavior in tested dimensions; a full correlated proof remains open.

## No-go results and sharp counterexamples

- Compact U(1) satisfies diagonal block positivity at strong coupling but fails the required
  fine block inequality, so any proof must use a nonabelian property.
- The full dual-character block inequality fails by parity 2-cocycle sectors; a sector-neutral
  version and sector-mixing bounds remain open.
- A pure-link gauge-invariant 4D Z₂ model satisfies the diagonal block inequality and local
  cube bounds while its Smith defect is `45 log 2`. The missing ingredient is a unique-vacuum,
  thermal-trace bridge for actual Wilson measures.
- Reference-Haar entropy and χ² certificates pay cube volume `e^{Θ(m⁴)}`; non-density-ratio
  methods are required.
- Finite-support local graph coefficients carry a Borel singularity at `t = 2`, below the
  required `c_* = 3π²/11`. The leading log persists for every enumerated higher-spin and
  higher-area term through area 14 and cost 16, and integer-spin terms leave a
  `(t-2)log(1-t/2)` branch even when the leading log cancels. Finite critical values of the
  full complexified Wilson action form a finite set; on legal `L^4`, `L >= 8` tori, known
  real saddle families miss action 2, but no general legal-torus exclusion or construction is
  proved. Whether the full all-area, all-spin forms cancel the branch is open.
- On principal boxes, free gluons and the constant-holonomy rotor obstruct the perturbative
  trace bound. The exact full one-loop holonomy oscillation is 2.066494, replacing the
  homogeneous-mode estimate 2.886; at `beta_eff = 1` lifting the rotor requires total
  oscillation between 9.84 (zero-flux threshold) and 12.09 (all-sector threshold). One-loop,
  instanton, thin-vortex, and gapped-model contributions leave a residual of at least 7.77
  (zero-flux) or 10.03 (all-sector) for a nonperturbative holonomy potential, and a localized
  harmonic well would need curvature at least 58.35 `beta_eff` at a fixed point. The actual
  Wilson potential remains open; `TORON_REFEREE.md` records an independent replication of the
  one-loop value, threshold window, and sector budget. The oscillation window is necessary
  but not sharp: explicit Weyl-even potentials at `beta_eff = 1` require oscillation 33.7
  (optimised 15-mode) and 359.5 (single-harmonic cosine), with a numerical upper bound near
  21.5 (`SHARP_TORON_THRESHOLD.md`). The constant-mode Ritz tower through `K = 210` raises
  the allowed oscillation at `beta_eff = 1` to `6.51` and lowers `beta_c(K)` to `0.091`; the
  exact anisotropic scaling law `kappa = 2T/V^{1/3}` shows the one-loop no-go is cubic-shape
  specific, with aspect threshold `r* = 0.344` (`TORON_TOWER_SCALING.md`).
- Exact-shooting maps with identical finite jets at the fixed point give opposite tuning
  behavior, so fixed-order Taylor data cannot decide trajectory pinning.

## Existence and renormalization group status

- Balaban inputs used by Smith's one-loop and containment chain were checked against primary
  texts; a printed inverse-kernel bound is not load-bearing.
- Literal L10 remains open. Missing pieces include a uniform second-order one-step estimate,
  local cancellation bounds, history-uniform two-loop coefficient control, and the volume
  barrier.
- The volume-barrier exponent for fixed-box defect transfer is sharp; a side-independent
  normalization removes the restriction only if a uniform `p = 0` residual bound holds.
- The UV transfer step, OS/Wightman reconstruction components, and `(I1)/(I2)` estimates remain
  incomplete.

## Lean formalizations

The `lean/` directory contains machine-checked deterministic cores for transfer spectra,
MAC(2), finite-volume trace criteria, tuning bridges, and conditional block inequalities.
All proved declarations use only `[propext, Classical.choice, Quot.sound]`. Analytic hypotheses
that are not proved in Lean are isolated explicitly; no Lean artifact is presented as a proof
of the Yang-Mills mass gap.

## Recent additions

- **Higher-order character expansion for boundary-layer series** Extended exact SU(2) coarse activity to beta^16 and computed the boundary-layer trial series in the base-in-cube convention.
- **Loop-coordinate Markov chain spectral gap** Connected block boundary-layer control to loop-coordinate Markov chain spectral gaps and exact Schur feasibility.
- **Schur-complement extremizer on small Wilson tori** Computed finite-volume Schur-complement extremizers for the split constants in the L2 loop basis.
- **Small-volume 4D SU(2) Kogut-Susskind spectra** Computed truncated 4D SU(2) Kogut-Susskind spectra on 1^3 and 1x1x2 spatial volumes.
- **SDPI Gram reduction in Lean 4** Formalized the rational SDPI Gram reduction and related scalar bounds in self-contained Lean.
- **Small-torus sector gaps and truncation certificates** Extended 1^3 SU(2) transfer spectra through nmax=4 with sector gap crossings and truncation certificates.
- **Exact closed-support enumeration through area 14** Extended exact closed-support enumeration through area 14 and the twisted beta^14 series.
- **Loop-soup representation of first-chaos leakage** Derived an exact Gaussian loop-soup representation of first-chaos leakage and a torus-growth obstruction for absolute boundary-layer bounds.
- **Side-independent residual bounds and p=0 volume bypass** Proved exact RG orbit identities, isolated the p=0 residual condition, and gave Gaussian and coexistence obstructions.
- **Complex critical values at the Borel a=2 singularity** Proved that finite critical values of the complexified Wilson action are finite and discrete, and classified real saddle channels at Borel a=2 on legal tori.
- **Higher-spin and multi-plaquette contributions to the Borel t=2 branch** Proved that integer-spin ratios retain a higher-order t=2 branch and that the leading log persists in every enumerated higher-spin and higher-area term through area 14.
- **Cubic-constrained principal trace and twist inequalities** Proved sharp cubic-symmetric trace and twist inequalities for finite-N principal-box Wilson data and a constrained extremal no-go.
- **Exact block-spin transfer equivariance and the continuum spectral limit** Proved exact block-spin transfer equivariance for coarse actions and reformulated the continuum spectral limit as convergence of the exact coarse RG trajectory.
- **Exact one-loop holonomy potential and the toron oscillation budget** Computed the exact one-loop holonomy potential on principal boxes and showed one-loop, instanton, thin-vortex, and gapped-model contributions stay below the toron oscillation threshold.
- **Failure of finite-layer locality and boundary-layer obstructions** Gave an exact counterexample to finite-layer locality for finite-range Gibbs measures and sharp obstructions to volume-uniform (SLAB_0), (BC_K), and (BL).
- **Referee verdict: nonperturbative holonomy and toron potential at beta_eff = O(1)** Independent replication confirms the one-loop toron oscillation 2.066494151, the threshold window 9.837231 to 12.091537 at beta_eff = 1, and the conditional sector-budget obstruction; the actual Wilson potential remains open.
- **Extremal and positivity boundaries for coarse-action membership at the crossover** Ruled out single-Wilson and two-coupling single-plaquette closures through t^12, computed finite-N positivity thresholds, and isolated the open terminal-landing requirement.
- **Sharpened zero-free strip and disc, source-covariance constants, and block-map Jacobian audit** Corrected the finite-torus zero-free disc radius from log(2)/(2P) to pi/(2P), sharpened mixed source-covariance constants to 2M/(r_j r_k), and gave a beta-dependent zero-free transfer toy that still fails the pinned-box target.
- **Exact rational and interval certificates for cross-parameter delta bounds** Gave exact rational certificates for the cross-parameter obstruction families and repaired the 4x4 strict-gap lower-bound direction; the conclusion 2.064206 > 2 > 1.835546 survives.
- **Twisted spectra and flux-sector ceilings at the principal box** Verified the one-loop toron computation and threshold window, derived sector-resolved free-rotor flux and twist traces and flux-gap budgets, and closed the flux-vacuum loophole in the reduced model.
- **Weighted coherence red-team: implication gaps and sharp n'^3 alternative** Showed that weighted coherence with an n'^6 factor needs a uniform fibre gap and is stronger than needed; uniform coherence with an n'^3 bound gives summability with kappa <= C/n'.
- **Dressed weighted two-channel Schur and capacity criterion** Replaced raw coherence with a weighted two-channel coherence constant, proved a Schur/capacity bound, and showed it survives n'^3 coherence channels but fails in an all-to-all Gaussian counterexample.
- **State-dependent weights for (I1') and the (I2) channel margin** Characterized state-dependent weights for (I1') and showed no uniformly positive or tower-normalized admissible weight exists; the exact d_C <= 5 subtraction is load-bearing for the conditional (I2) channel margin.
- **Dual face-spin red-team: exact spin-network weights and 2D testbed refutation** Refuted the scalar product edge-multiplicity formula and the claimed uniform 2D torus testbed for the dual face-spin route, while certifying surviving character identities and block-RG covariance.
- **UV-wing witness search: shift-origin averaging and class obstruction** Proved shift-origin averaging bounds for coordinate winding-loop observables and reconciled the UV-wing witness ledger; no polynomial covariance witness for actual Wilson is proved and the targets remain open.
- **Exact strong-coupling constants and hybrid (G2-rest) certificates** Re-certified the strong-coupling frontier constants with exact brackets, refined the cube-surface ceiling, and proved a conditional hybrid (G2-rest) window reaching beta_W = 0.539.
- **Certified Gaussian intervals and finite-box referee audit** Independently certified the rational Gaussian first-chaos intervals and added 22 small-volume brackets; audited Monte Carlo feasibility inequalities and toy diagonalization tables.
- **Sharp 4D torus Green estimates, cube forms, and BL/X_avg obstructions** Proved sharp 4D torus Green gradient bounds with critical exponent 4/3 and an exact local product-Gaussian counterexample to volume-uniform (BL).
- **Boundary-layer locality, coherence, and weighted layer energy counterexamples** Proved exact counterexamples to finite-layer locality, L-uniform coherence, and weighted layer energy, including an actual-Wilson (BC_K) obstruction for beta_W <= 1/300.
- **Cross-parameter interpolation constants for gauge-invariant alias blocks on small tori** Computed finite-torus linearized SU(2) alias-block interpolation constants and measured delta decay exponents p ~ 0.95-1.68.
- **Low-dimensional gauge scaling for (BL), (X_avg), and (H2) with codimension-two coherence** Showed codimension-two corner patches are the unique target-multiplicity mechanism across dimensions and matched the 7/5 base-link coherence coefficient with abelian Z2.
- **Full non-adiabatic constant-mode quantum mechanics at the principal box** Derived the exact non-adiabatic constant-mode Hamiltonian on the principal box, corrected its harmonic normal-mode analysis, and proved a variational obstruction in the constant-mode model.
- **Higher-chaos truncation for BL, X_avg, and SDPI** Independent exact anchors and m=2..4 chaos truncation show higher chaos destroys first-chaos upper bounds for SDPI (delta^2, ell, alpha), while attenuating BL/X_avg; the product-Haar baseline has S=0 and SU(2) character tails have no beta-uniform fixed-degree bound.
- **Corrected exact one-step SU(2) coarse marginal through beta^12** Corrected the one-step coarse marginal at beta^12 to -165277 beta^12/849346560, fixed the area-10/12 support counts, and gave rational-interval positivity brackets.
- **Compact-group forward and finite-abelian reverse wall separators** Proved that E/FVC with (H1) and reflection positivity does not imply (H2) for compact pure-link groups, gave a finite-abelian reverse separator, and sharpened the FT-W budget repair.
- **Seam Gram weighted bound and asymmetric-fibre seam-dominant family** Proved a weighted seam-overlap Gram bound giving O(n'^3) under boundary orthogonality, and constructed an asymmetric-fibre reflection-positive Gaussian family with seam terms of order n'^4.
- **Block Poincare factorization and transport obstructions** Derived the exact two-block maximal-correlation Poincare budget, showed bounded T1 transport cannot replace it, and gave transport and variance-multiplier obstructions for the block route.
- **Exact dilation-defect inverse and sharp p<4 residual constants** Proved an exact dilation-defect inverse on dyadic orbits for p<4 with sharp constants 16+2^p and 1/(16-2^p), identified the p=4 kernel resonance, and certified exact CB0/CB1 examples.
- **Exact rational counterexample certificates in Lean 4** Formalized 22 exact rational counterexample and obstruction certificates in pure-core Lean 4 with standard axioms only.
- **SDPI Gram rational upgrades in Lean 4** Formalized sharpened SDPI Gram and leakage identities, the scalar Schur threshold, conditional H2 constants, and related rational certificates in Lean 4.
- **Fixed-box spectral trace at the crossover** Extended 4D SU(2) 1^3 slice transfer spectra to nmax=4 through beta=2, identified the exact triplet/rank-3 threshold law, and gave exact 2+1D Z2 and rotor obstructions.
- **Referee verdict: coarse-action membership at the crossover** Independent replication confirms the exact transfer reduction and corrected one-step series through beta^14 (beta^12 -165277/849346560, beta^14 1515833/11890851840), preserves the two-coupling closure kill, and records errata for earlier coarse-action reports.
- **Mode-resolved Gram bounds and exhaustive 4D alias-block scan** Proved a mode-resolved Gram bound, completed the exhaustive 70-orbit 4D alias-block scan, and showed the cube frontier is sharp per mode while path kappa decays only about n^-1.
- **Cavalry Lean: exact rational lemmas from the W36 wave** Formalized 92 exact rational identities and obstructions from the W36 wave in pure-core Lean 4 with standard axioms only, and replayed 964 exact checks.
- **BEE-1 uniformity thresholds across n, L, beta, and towers** Derived exact BEE-1 to M1 scale thresholds, beta_max windows, and L-nonmonotonicity comparisons across torus scales and tower laws.
- **Gauge-invariant compression, physical kernels, torons, and scale thresholds** Extended gauge-invariant compression across all parameters and tower levels, computed exact L-dependent physical kernel dimensions and low-K covariance scaling, and confirmed twisted toron covariance remains of order L^2.
- **Hidden-holonomy pinning: conditional-independence bound and thresholds** Proved a conditional-independence pinning bound C_A^min <= n'/M for all M, n', J, gave the exact hidden-only n'=2 formula and tower threshold, and mapped path-coupled threshold conditions.
- **Sharpness and extremal testbeds for the toron oscillation threshold** Built explicit Weyl-even potentials showing that the 9.84-12.09 oscillation window is necessary but not sharp: explicit single-harmonic and optimised 15-mode potentials pass the trace bound only at oscillation 359.5 and 33.71, with a numerical upper bound near 21.5.
- **KS_4D A=4 completion on 1^3 and reversal of the flux-order truncation signal** Completed the A=4 1^3 Kogut-Susskind truncation across all eight flux sectors, showed the A=3 flux-order sign flip is a truncation artifact, and added exact twist-trace identities and 1x1x3 winding geometry.
- **Tower, beta, L, and shape scaling of the toron holonomy obstruction** Computed the full physical constant-mode Ritz tower to K=210, raising the allowed oscillation at beta_eff=1 to 6.51 and lowering beta_c(K) to 0.091; derived the exact anisotropic scaling law kappa = 2T/V^{1/3} and a one-loop aspect threshold at r* = 0.344.
- **Gram-corrected coarse activity, KP roots, and boundary-layer trials** Corrected the exact coarse activity through beta^14 and the area-16 amplitude after Gram evaluation, updated KP roots and boundary-layer trial coefficients, and left beta^16 open.
- **H2 extremizer audit: corrected Cholesky congruence and spectra** Corrected the Cholesky congruence used in the small-torus extremizer analysis; the reported C_A^min beta-growth and flat frontier are artifacts, with corrected 4x4 C_A^min near 2.006-2.009 and small genuine C_B excesses at beta=2.
- **Principal-box flux splitting and pinned-core Lean formalization** Formalized principal-box flux splitting, twist identities, and pinned-core statements in pure-core Lean 4 with 28 declarations and standard axioms only.
- **Low-dimensional gauge testbeds: reconciled ledger and errata** Reconciled low-dimensional gauge testbed constants and errata, including corrected SU(2) coarse-loop trial weights and convention locks for base-link versus site-cube geometries.
- **Global external progress survey: Yang-Mills existence and mass gap** Curated global survey of external Yang-Mills progress as of 2026-12-23; no external result closes the 4D mass gap or supplies the open estimates.
- **Red-team audit of principal-box (CTL)_s: cofinal convergence, sector equivariance, and escape barriers** Audited principal-box (CTL)_s: cofinal block-sequence convergence does not imply full-sequence convergence (explicit positive-transfer counterexamples); sector equivariance holds for all L >= 2; floor/quantifier repairs and exact 2D SU(2) checks given.
- **Principal-box asymptotic and CTL_s: 2D exact O(N^-4) expansion, dense-time criterion, and cofinal/action-limit corrections** 2D SU(2) Wilson principal-box levels have exact O(N^-4) convergence with coefficient -(8/81)j(j+1)(4j(j+1)-3) after universal O(N^-2) cancellation; dense-time convergence suffices for (CTL)_s; cofinal geometric trace convergence does not imply full (CTL)_s.
- **Independent flux/twist audit and exact sector benchmarks** Independent B2 audit resolves the 2D SU(2) torus weight conflict in favor of the (a_R/d_R)^{n^2} formula and gives sharp sector-resolved LP and flux-vacuum splitting bounds plus exact 2D and 3+1D Z2 transfer-matrix benchmarks; actual 4D Wilson remains open.
- **Exact beta^16 coarse activity, area-16 amplitudes and spin-network reduction audit** E_c1(beta^16)=-3427667/11415217766400 PROVED; all 433 orbit reps and 20413 supports audited; cumulative Borel t=2 leading-log -8372560/pi.
- **All-N exponential closure impossibility, exact m4/t^16, beta^10 bent-pair term, and all-b block-factor trade-off** PROVED formal germ: all-N single-plaquette exponential closure impossible via A_n=[z^n]log C(z) (order 1/4 => infinitely many nonzero); exact m4/t^16=1/41472000 (conditional on standard n=4 flat recoupling 1/125); 3-coupling kill ratio 43375/36; bent-pair 6r1^10=3beta^10/524288; b=2 optimal; beta^16 reconciled.
- **Weighted coherence vs M2: sharp fibre factors, compressed Schur criterion, and persistent RP leakage** Exact sharp (W) vs M2 fibre-factor theorem (c0, alpha_D, tau), exact compressed Schur criterion, and generalized RP Gaussian leakage family peaking at 15/31 at legal density; actual Wilson M2 remains open.
- **Hidden-holonomy pinning: exact cyclic-Ising certificates, Dobrushin audit** Exact Fraction certificates for the cyclic-Ising two-wall fibre mode and staggered diagnostics; rStation #10 row-sum incidence and Cohen TV Dobrushin root independently checked; actual 4D SU(2) Wilson pinning remains OPEN.
- **Lindeberg boundary budget red-team audit and corrected formulas** Red-team audit corrects the single-plaquette log-density-ratio exponent, latent-Gaussian chi-squared, and B-form aspect factor in the Lindeberg boundary-budget route; actual Wilson (BC)/(G0) remain OPEN.
- **Opening 30: repaired Theorem T, asymptotic step-homogeneity, and external audit** Conditional refinement: exact c_{2,k}≡c_2 can be weakened to tube-uniform O(g_k^2 polylog), sharp; no external B_eff input.
- **Weighted inverse dilation-defect criterion, sharp p=4 log loss, and coexistence towers** Proved a general weighted inverse-T criterion K(w)<inf with sharp constant 16+R(w); sharp p=4 one-log loss 1/[16(gamma-1)]; coexistence/endpoint-saturation towers; exact-orbit and canonical-vs-defect constants.
- **Constructive RG closing: (CF)_SN/(UCA*) common spec, recoupling signs and terminal constants** Opening 12 synthesis: repaired common specifications and implication chain (CF)_SN=>UCA*=>E, exact lattice spin-network amplitudes up to 18 faces, exact 6j sign data, terminal mismatch 8/27 and CB1 identities, and O4/Smith consumer separation; actual 4D SU(2) targets remain OPEN.
- **Higher-chaos SDPI exact blocks in product Gibbs/Hermite sectors** Proved all-chaos alpha=1 for product Gaussian; exact m=2..4 SDPI and compressed kappa formulas; non-Gaussian RP mixture persists kappa>=675/3619; actual Wilson OPEN.
- **R10 weighted (I1')_varpi: exact admissibility, varpi density obstruction, and channel power** Classified admissible (I1')_varpi weights and sequential martingales; showed Smith's literal varpi history weight is asymptotically too large to be a lower density floor (primary large-field bound decays strictly faster than varpi); proved exact connected d_C<=5 subtraction {4,5}, harmless order-m=1 w=6 parity count, and kappa<1 / eta in (0,1-kappa] window.
- **Exact I1/I2 channel power margin and Ward/F3 scalar reconstruction chain** Exact I1/I2 channel power-margin law sigma=max(7-w,7-d)=7-min(w,d); sharp subtraction frontier (d_min=6 -> sigma=1; d_min=7 -> sigma=0 for w>=7); first-order weight-6 harmless count; weight-loss taxonomy; source-verified Ward/F3 and scalar reconstruction chain; actual Wilson inputs remain OPEN.
- **UV-wing GC*/CD-poly-W: red-team audit, errata and barriers** Red-team audit of Opening 35: actual-Wilson (GC*)/(CD-poly-W) remains OPEN; new exact errata in 3-state RP normalization and rational-weight certificate; all barriers and conditional implications verified (304/304 checks).
- **Borel t=2 red-team: exact normalized spin-combination no-go, constrained-toy audit, and quantifier repairs** Certified finite-support Borel algebra, proved every nonzero finite constant-coefficient combination of nonconstant normalized ratios R_j retains the t=2 branch, gave exact limits -192/pi and 61440/pi, and repaired Q2/quantifier and stale-constant errata; actual legal-torus a=2 membership remains OPEN.
- **Wall bridges SC-W/FT-W: cubic total-trace budget, sharp level-uniform constants, and finite-group pure-link separators** PROVED algebra/separators only: actual 4D SU(2) Wilson E/H1/H2/P stay OPEN; cubic trace threshold delta_*=2.715e-3 (5.578x four-torus eta_*), K=Kb+Kd/m and Gamma<=exp(K/n0), every nontrivial finite group reverse separator D>=15ln(5/2).
- **Exact trace-multiplicity budget for the repaired FT-W bridge** Exact gap+total-trace threshold Theta_E*=max(x_*^alpha,e^{m tau}x_m), x_*=0.000486854994185; up to 305x sharper than the FVC uniform trace budget; exact finite-group and forward-separator checks (34 PASS).
- **Existence-side Lean formalization and rational tower-product audit** Added a rational dyadic tower-product Lean core, audited the 98-file public Lean tree, and identified a one-token compile fix in BlockAlgebra.lean.
- **Low-D BL vs H2/X_avg separators: exact all-L 2D Z2 tube solution** PROVED: exact all-Lx Z2 tube eps_X=delta(m), ||S||=2Lx delta(m); exact rational PSD certificates; BL/X_avg separators consolidated; actual 4D Wilson OPEN.
- **Orientation-sign audit for SU(2) spin-network loop-gas amplitudes** Orientation-sign audit resolves the SU(2) spin-network contraction convention, records 12 negative abstract F=2 amplitudes and corrected weight-8 seam amplitudes (1/128, 1/648, 1/2187), and leaves lattice I_beta(A)>=0 open.
- **Gauge-invariant sectors, toron duality, and exact 2D Z2 compression testbeds** Exact 1-form symmetry block decomposition (finite abelian toy) and nondegenerate 4x4->2x2 Z2 sector-resolved BL/X_avg constants; remains TOY/no 4D Wilson claim.
- **Opening 29 scout: c2 infinity, history, and the Gaussian-determinant tail attractor** Exact local matrix-cascade Q cross-terms (rank-one block), c2(0) scheme non-invariance, and slow-drift log-divergence frontier; actual 4D c2^inf=B_L remains OPEN.
- **Weighted dilation-defect inverse and p4 logarithmic endpoint** Weighted inverse T theorem: bounded inversion iff K(w) finite; at p4 logarithmic weights have K infinite, exact one-log loss norm zeta(b)/16 for b above 1, and a positive resonance tower showing the b=1 threshold.
- **Hypothesis-minimality audit of the rational SDPI/transfer Lean core and WP0 statement-fidelity matrix** PROVED (Lean core, standard axioms): 9 strengthened/weakened rational SDPI/transfer theorems, with conditional_gram_closure reduced from 13 to 9 hypotheses; all 9 remaining hypotheses have exact rational counterexample witnesses; ChallengeV02 WP0 audit and consumer DAG completed; 4D Wilson targets remain OPEN.
- **Existence-side Lean audit kit and statement-fidelity protocol** Exact checks: 50/50 core PASS, 13/13 audit self-tests, 281/281 fidelity/DAG checks; 90 Lean files scanned with 3 sorry hits and 407 standard-axiom log entries; rational SDPI core kernel replay PASS.
- **Existence-side Lean formalization and verification scout** Scout state map for existence-side Lean formalization: no 4D Wilson mass-gap Lean proof; verification protocol and fidelity patch list.
- **Pre-publication audit of the 2026-12-23 candidate reports: gate, metadata, and link findings** A read-only static audit found 90 of 118 latest candidate packages would fail at least one public check before manual review, mostly from unsanitized metadata and helper attachments.
- **Low-dimensional BL/X_avg separators and all-d product-block geometry** Exact rational checks and all-d product-block geometry inequality proved; actual 4D Wilson BL/X_avg/H2 remain OPEN.
- **Opening 23 red-team audit: 1D Ising BL/X_avg, boundary rank, low-D separators** PROVED 1D Ising all-L BL divergence and (X_avg) uniform bounds; boundary-rank <=4 refuted (exact rank 2^{L-|T|}); full L-uniform H2 remains OPEN; 2D Z2/Ising checks labeled toy/numerical.
- **Gauge compression, physical torons, and gauge-invariant 1D/2D/3D testbeds** Exact finite-toy compression/H2 floors (universal lambda_min^perp<=1), 1D/2D/3D gauge-invariant testbeds, exact d=2-4 corner covariance, and exact Z2 toron-sector weights; actual 4D Wilson H2/BL/X_avg remain OPEN.
- **Opening 31 scout: weighted dilation defect, log loss, endpoint saturation and UPT state (final)** Weighted dilation-defect criterion K(w)<inf, curved-log family and regularly varying one-log-loss sharpened; endpoint/coexistence/UPT state mapped; actual-Wilson p<4/log-gain inputs remain OPEN.
- **R10 weighted (I1')_varpi: scout state map and exact tolerance-window endpoint** Sharpened the weighted (I1')_varpi consumer budget: after exact d_C<=5 subtraction and floor w>=c s_j^kappa, (IB_eta) holds for 0<eta<1-kappa with any log power, while the endpoint eta=1-kappa holds iff the total log exponent is zero.
- **W37 cross-opening red-team, route-map delta, and next-wave openings** W37 red-team: no actual-Wilson closure; exact aligned-pair product-Gaussian coherence limit 2/3 (not 2), A-block orthogonality false; errata and next-wave ledger.
- **W37 Red-Team Synthesis: Dead Routes, Repaired Constants, Next-Wave Lemmas** 79/79 pure-stdlib checks pass; all actual 4D SU(2) Wilson targets remain OPEN.
- **Rigorous linear positivity law and adaptive additive truncation for SU(2) Wilson characters** Single-plaquette SU(2) character truncation: N_pos/N_tail asymptotic theorem proved, adaptive additive truncation Lemma T proved with schedule 24→33, tolerance threshold asymptotic vs strict, exact rational certificates β=10..200; actual 4D non-Wilson tail remains OPEN.
- **Truncation R4: additive Lemma T, certified Npos thresholds, parity asymptotics** Proved sharp additive truncation bound eta_N=||E_q-E_qN||_(L2)*; geometric tail majorants; directed-rounding interval certificates N_pos(10)=22, N_pos(50)=112, N_pos(100)=224; 47/47 self-checks.
- **Borel t=2 positive-axis criterion, 2D torus adjudication, and exact Opening-36 checks** Positive-axis t=2 singularities require real critical points at action 2 (complex saddles only affect off-axis disk/contour analyticity); corrected 2D SU(2) torus formula and stale -5008/pi -> -13968/pi flagged.
- **Borel t=2 referee report: independent replication, errata, and legal-torus a=2 open question** Independently replicated the finite-support Borel t=2 obstruction and corrected area arithmetic, certified constrained worldsheet/cube toys and legal-torus real-sector a=2 exclusions, flagged errata in the constrained-spin normalization and Q2 accumulation example, and confirmed actual 4D SU(2) cancellation and legal-torus a=2 membership remain open.
- **Rational Gram-Margin, Dyadic-Tower, and Margin-Scale Optimizer Core (Lean 4, axiom-audited)** : Lean 4 core proves rational dyadic tower-product and Gram-margin closure bounds plus margin-scale optimizer threshold (38 theorems, standard axioms only; 102/102 stdlib checks); not an actual-Wilson estimate.
- **Certified Computation 4 audit: high-precision N_pos, t^16 series, and Borel data** Audit: W37 high-precision N_pos, t^16/beta^16 exact series and Borel coefficients replicate (77+79 PASS); strict N_pos(50)=110 refuted (correct 112), root-modulus bound direction repaired.
- **Bessel-recurrence Wilson rigidity and explicit positive non-Wilson defect laws** Bessel-recurrence Wilson rigidity holds on zero-free sequences but fails on an exact rational positive defect law at r3=0 (A=1/25 corner); finite truncations never force Wilson.
- **Wilson-curve rigidity via Bessel recurrence: classification, center counterexamples, finite truncations, blocking** W_n=0 for all n characterizes Haar/Wilson among absolutely continuous SU(2) single-plaquette laws; center mixtures are singular counterexamples and every finite truncation admits explicit positive non-Wilson solutions.
- **Sharpened cross/leakage bound and fixed-margin Gram closure for delta^2** Exact operator bound delta^2 <= alpha*beta*kappa strictly improves prior cross-parameter bounds; fixed-margin closure constant loses the (1-kappa_0)^{-1} factor; 4x4 strict-gap certificate repaired with exact rational checks (226 PASS); actual Wilson inputs remain OPEN.
- **O4c/LOC2 exploit: Cauchy-min extremals, 463 monomials, and sharp N_b pointwise bounds** 126 pure-stdlib checks PASS; sharp N_b pointwise extremal and max-Gaussian moment sharpen O4AB/Smith N_b powers; C14 counterexample refuted; no closure of O4c or mass gap.
- **C01 consumer bridge: certified toron thresholds, independence countermodel, and public DAG** C01 consumer bridge: certified Omega_crit(0.21)=9.509613594 for all beta>=0.21, transfer theorem conditional on (P)+(R_hol), and independence countermodel showing reduced-model failure alone does not decide (B_tun) or Smith E.
- **Sharp compression tail and certified truncation ceilings for 4D SU(2) Wilson slice** Sharp compression norm tail sup=M a^2 b/(2a-b); Wilson (1,1,1) operator tail sharpens by 4-r_N; exact rational ceilings and recertified conditional intervals; actual 4D principal-box crossover remains OPEN.
- **Flux/twist sector splitting: exact thresholds and 2D benchmarks** Exact finite-N flux-vacuum-twist inequalities and 2D finite-group benchmarks (Z2,Z3,Z4,Z2xZ2,S3,D4); actual Wilson OPEN.
- **Flux/twist sector splitting scout: finite-group 2D benchmarks and convention audit** 85 PASS/0 FAIL exact checks; finite-group Z_q principal-box thresholds and twist-ratio sharpness; convention audit; actual 4D Wilson OPEN.
- **Zero-free to B-degree criterion: analytic PF classification and exact thresholds** Exact PF two/multi-state threshold a_*+log M_N, rank-d zero-free strip W_d=atan(pi/log(d-1)) and d_max=117 vs delta*, Herglotz strip bound, complex-zero cyclic counterexamples; actual Wilson tuning remains OPEN.
- **Opening 12 scout: constructive RG closure, recoupling signs, terminal landing, and O4 chain** Opening 12 common specification: repaired (UCA*) with explicit activity/n0^crit and literal-(UCA) counterexample; (CF)_SN explicit/non-circular but OPEN; recoupling 6j scan 363/180 negative and channel-projector basis qualifier; new exact threshold separation X<=1/8192 gives psi<1/4096 (rank-2 counterexample to psi<=1/4097), psi<=1/4097 implies X<=1/8192; O4 chain statuses/constants mapped, existence-side only.
- **Weighted coherence vs M2: exact fibre factors, harmonic criterion, RP leakage family** Weighted coherence vs direct M2: exact sharp two-sided fibre-factor equivalence using m=lambda_min(D), M=lambda_max(D), c0=(L/n)^4, alpha_D=1/m and tau<=c0; exact harmonic compression criterion; coarse-only computable obstruction; general RP Gaussian family kappa_lambda(rho)->lambda^2/(2lambda^2+2lambda+1) as rho->0.
- **Hidden-holonomy pinning red-team: two-wall sector errata, rate repair, and Dobrushin audit** Red-team audit: corrected two-wall sector partition sum (factor 2^{m-4}), showed M^2 e^{-4Jh}->0 is insufficient for the Fourier embedding (repair e^{-4Jh}M^5->0), verified conditional-independence bound, sector Fourier lower bound, and small-beta Dobrushin scope; actual 4D Wilson pinning remains OPEN.
- **Opening 21: higher-chaos SDPI exact blocks, compressed Hermite leakage and non-Gaussian RP counterexample** Exact rational product-Hermite compressed leakage kappa at chaos 2 and exact non-Gaussian RP lower bounds.
- **Higher-chaos SDPI exact blocks** Exact product-Gaussian mode-resolved SDPI blocks give sharp chaos-2 compressed leakage kappa=1/[8(n+1)^2-1] (m=2 PROVED; all-m CONJECTURE) and a counterexample to delta^2<=alpha*beta*kappa; nonzero RP Ising leakage has an exact rational witness.
- **Higher-chaos SDPI exact blocks: scout, chaos-2 mode blocks, and a non-Gaussian RP leakage counterexample** Scout report with reproducible checks: exact chaos-2 mode-resolved product-Gaussian blocks and exact rational non-Gaussian RP leakage witness (M=4,n=1: alpha=2, beta=7/3, delta^2=1/18, eps_D=9/16, ell=1/128); Wilson targets remain OPEN.
- **Certified Ritz K=10-28 and exact beta>=0.21 exclusion in the constant-mode toron model** Proves (local-chart constant-mode model) certified Omega_allow 5.674-6.075 at K=10-28, failure for all beta>=0.21 (exact rational), K=28 all beta>=0.102; resolves V_nz chart dependence; actual Wilson OPEN.
- **Corrected holonomy extrema, anisotropic shape scaling, and sector budgets** Anisotropic one-loop maximum at (1/2,1/2,1/2) proved for all shapes; corrected Ritz shape threshold log(sum exp(-kappa lambda_j)/delta); zero-flux vacuum needs oscillation >=9.837 plus flux gaps >=9.01-11 per nonzero sector.
- **Certified fixed-box traces and truncation ceilings for fixed-box testbeds** Certified truncation-ceiling table rho_N=2 sqrt(r_N)+r_N, corrected conditional 4D 1^3 brackets, and exact-rational 2+1D Z2 boxes up to 4x4 and 4D Z2 spatial 2x2x2 (163 checks PASS; actual 4D SU(2) crossover target OPEN).
- **Principal-box CTL_s bridge** : (CTL)_s equals (FV-LIM) on same box; integer-time coarse trace convergence plus t0-bound yields real t>t0 (t0=1 automatic), trace-norm-free bridge to (B_tun) at s>1; 152 stdlib checks.
- **Exact cubic-orbit flux/twist bounds and finite-group 2D benchmarks at principal boxes** Exact cubic-orbit twist/flux calculus replaces uniform single-twist bounds by 8(1+z)<=e^c(1+3r1+3r2+r3); certified 2D finite-group benchmarks and Misumi/rStation convention audit; actual 4D Wilson remains OPEN.
- **Opening 7: higher-order Caratheodory transport bound, Herglotz/MGF constants, N_closure effectivity** Sharpened Smith transport bound to 8s|P_{2S}|omega^m/(1-omega^m) (dominates rho-optimal by factor ~e m), higher-order Caratheodory lemma, centered-source bound, exact single-plaquette strip j11=3.831706, real-MGF C*=2.682088 lower bound with adversarial complex-zero check, and N_closure audit (shifts <1; leading formula dominates).
- **R3 all-N exponential closure impossibility, exact m4/t^16, bent-pair beta^10 and all-b trade-off** All-N single-plaquette exponential closure impossible (exact mismatch -L_{N+1}); m4/t^16=1/41472000; bent-pair beta^10=3/524288; b>=3 block factors strictly worse than b=2.
- **R12 non-KP cube polymer frontier: exact independence polynomial, local ceilings, G2-rest audit** Exact cube-neighbour independence polynomial (all 8 roots real negative, Sturm), local ceiling ladder 1.4026-2.1449<2.2, G2-rest 0.539 audit and multi-sheet counterexamples, corrected n<=11 support search.
- **R7 toron near-threshold decision (K up to 23 Ritz, scaling, V_nz extension)** R7 reduced-model decision: constant-mode Hamiltonian fails for all beta>=0.21 (beta_c=0.1730 with K=23); V_nz oscillation 3.374904 is below every K=4..23 allowance (K=23 allows any Omega<4.2719); actual 4D Wilson remains OPEN.
- **R7 toron near-threshold decision: V_nz invariant extension and K=34 Ritz** Reduced-model R7: V_nz osc 3.374904 admits minimal SO(3)-invariant extension; certified K=34 B/delta>79.63 at beta=1 and >1.8509 at beta=0.21; H_cl fails (B0) for all beta>=0.21 in local chart; actual Wilson OPEN.
- **R7 toron near-threshold decision: full-G Ritz K=7-28, V_nz extension, beta>=0.21 exclusion** Exact rational Ritz certificates K=7..28 at beta=1 and beta=0.21 (63/63 checks PASS); row-scalar allowance understated; V_nz invariant extension resolved.
- **R7 toron near-threshold: periodic V_nz resolution and Ritz K=11-20 certificates** V_nz periodic oscillation 3.374904 is below K=4/K=7/K=11 allowances; exact rational Ritz K=11 gives B/delta>=64.36 at beta=1 and >=1.627 at beta=0.21; K=16 B/delta=1.061 at beta=0.18 (threshold ~0.1775).
- **: Rigorous K=11/16/20 Ritz certificates and V_nz chart resolution for the toron near-threshold decision** Certified exact-moment Ritz K=11/16/20 lower bounds and proved constant-mode failure for all beta>=0.18 via scaling; resolved V_nz Weyl-cell (3.3749) vs doubled-chart (10.8828) oscillation against K=4/7/10-23 allowances.
- **Toron R7 red-team: V_nz oscillation, Ritz K=11-23, and constant-mode failure for beta >= 0.21** Red-team audit confirms V_nz oscillation 3.374904 below beta=1 Ritz allowances, pushes optimized Ritz K=11/16/23 (Omega_allow 4.167/4.211/4.272), proves H_cl(beta)=beta^{-1/3}H_cl(1) giving failure for all beta>=0.21 locally, and flags a=1 point (B/delta=0.6635<1).
- **R7 toron referee: V_nz chart, K11/16 Ritz, beta threshold** R7 toron decision: period-pi V_nz oscillation 3.374904 cannot lift at beta=1; exact rational K=11/K=16 Ritz certificates plus dilation monotonicity prove flat-chart constant-mode failure for all beta>=0.21.
- **R7 scout synthesis: V_nz, Ritz K=10-28, beta>=0.21 decision** Reduced constant-mode model: V_nz extension oscillation 3.3749 lies below all certified allowances (trace K=23 4.272; full-G K=28 ~6.075); H_cl fails (B°) for all beta>=0.21 (opt trace threshold 0.2031 K=4, 0.1731 K=23; full-G >=0.102); actual 4D Wilson OPEN.
- **Corrected one-loop holonomy extrema, thick-torus anisotropy, and sharpened flux-vacuum budgets** Independent Ewald/theta checks (128 PASS/0 FAIL): corrected one-loop extrema 2.066494; anisotropic escape roots r=0.343995 and 14.75256 (thick-torus completion); zero-flux vacuum strictly cheapest; balanced flux-gap floor log(7/delta)=10.9568; window (9.837230643,12.091537311).
- **Anisotropic holonomy extrema, shape scaling, and sector budgets** Exact anisotropic one-loop extrema (all shapes), needle Gt^2 / pancake (pi^2/24)t^8 scaling, anisotropy-induced flux-sector ordering flip, and sharpened sector budget; actual 4D Wilson remains OPEN.
- **Corrected holonomy extrema, anisotropic shape, and sharpened flux/vacuum sector budgets** Proved exact holonomy extrema for all anisotropic shapes (Omega_1l=2.066494150942 at principal aspect), sharpened the sector-resolved flux/vacuum budget, and re-verified the 9.8372-12.0915 window and Weyl-cell constants.
- **Anisotropic one-loop holonomy extrema and sharpened flux/vacuum budgets (revised)** Reduced-model exact anisotropic one-loop extrema and shape scaling; sector-vacuum bound overturns sector-only nonzero-flux thresholds (12.3516 vs 9.9568 at beta=1); corrected 9.84-12.09 window and Weyl cell; actual Wilson OPEN.
- **Opening 2 red-team: anisotropic holonomy extrema, thin-torus constant, and sector-budget corrections** R1 red-team Opening 2: all core reduced-model results verified; three substantive peer errata identified; actual Wilson OPEN.
- **Exact 3D SU(2) fixed-box trace certificates, 4D tail audit, and truncation ceiling** New exact rational-interval 3D SU(2) single-plaquette trace certificates with tail bounds, an independent 4D (1,1,1) tail audit, and finite-box truncation ceiling; the 4D crossover trace remains open.
- **Fixed-box trace at crossover: independent exact Z2, purity, and 4D tail certificates** Independent exact Z2 purity calculation shows failure of the small-box thresholds, and corrected 4D (1,1,1) full-operator trace brackets remain more than 319 times above the threshold.
- **Fixed-box trace bridge: purity-defect dictionary and exact Z2 certificates** PROVED trace-purity sandwich and Smith/Grover/rStation/George/da Silva threshold conversions (exact slacks; actual 4D Wilson OPEN); 70/70 checks pass; exact rational 2+1D Z2 crossings and 4D Z2 purity.
- **Certified fixed-box traces at the crossover: 4D Z2, 2+1D Z2 and SU(2) (1,1,1) truncation-tail certificates** 4D Z2 2x2x2 at crossover t=13/60: certified X(1) in [2.9952378303,2.9952379483]=24537c; 2+1D Z2 principal 4x4,T=2 certified pass at t=1/10 (X2<5.53e-5<c) and fail at t=3/20 (>10.9c); SU(2) (1,1,1) exact rational tail table; 51/51 checks pass; actual 4D SU(2) Wilson remains OPEN.
- **Principal-box CTL_s: slab free energy, tightness, UV pile-up, and purity sandwich** Derived twisted free-energy and purity-defect dictionaries, all-L block equivariance, tightness-escape classification, and a UV multiplicity counterexample for the principal-box CTL_s problem.
- **Sectorwise block-spin equivariance and the CTL_s / (P) / (FV-LIM) escape barrier** under (CTL)_s the limit trace is a counting-measure Laplace transform; (P) holds iff it is not a finite exponential sum (lim_{t->0} L=infinity); sectorwise block-spin equivariance holds for every L>=2 (odd-L convention unnecessary); 2D SU(2) exact testbed confirms CTL+P; actual 4D principal-tuned Wilson OPEN.
- **Principal-box trace tightness, finite-sampling barriers, and all-L block-spin equivariance** Derived exact finite-time spectral non-identifiability barriers, sharp rank-K Newton tightness, an atomic escape dichotomy under (CTL)_s, and all-L block-spin sector equivariance; the actual Wilson targets remain open.
- **Referee replication: principal-box CTL_s, block-spin equivariance, and 2D SU(2) erratum** Independent replication confirms exact block-spin spectral equivariance and 2D SU(2)/Z2 CTL_s benchmarks; refutes the prior 2D SU(2) torus formula and a c_sigma j^2 bound for large j; actual Wilson targets remain open.
- **Principal-box asymptotic and CTL_s: scout state map, even-L equivariance, tightness-escape classification** New PROVED abstract results: straight-path centre-twist intertwining for all L>=2 (removes odd-L restriction in earlier working reports/earlier working reports) and classification of CTL_s via uniform exponential tightness plus unique vague spectral limit; checks all PASS.
- **Principal-box flux/twist sector splitting: exact thresholds and convention audit** Exact finite-N sector-resolved flux/twist thresholds and 2D finite-group benchmarks proved/checked (102 PASS); actual 4D SU(2) principal-box status remains OPEN.
- **Flux/twist sector splitting: sharp cubic LP bound, exact finite-group benchmarks, convention audit** Derived sharp cubic linear-programming bounds and exact finite-group benchmarks for principal-box flux and twist sector splitting, with a convention audit; actual Wilson targets remain open.
- **Red-team audit: flux and twist sector splitting at principal boxes** Audited flux and twist sector splitting at principal boxes; constructed a positive-sector counterexample and independently replicated the 2+1D Z2 benchmarks.
- **Sector-resolved flux/twist thresholds at a principal box: R2 replication and convention audit** Independent replication confirms sector-resolved flux and twist thresholds at a principal box and records a convention audit; actual Wilson targets remain open.
- **Zero-free to B-degree criterion: analytic Perron-Frobenius classification and Wilson tuning** Classified analytic Perron-Frobenius families for the zero-free to B-degree criterion, determined the sharp threshold, and evaluated the Wilson tuning case.
- **Sharp zero-free to B-degree criterion for analytic Perron-Frobenius families** Exact two-state and sharp multistate B-degree criterion a_*+log(d-1) for analytic PSD Perron-Frobenius families; zero-free strips/AF running cannot imply it; actual Wilson weak-coupling criterion remains OPEN.
- **Zero-free to B-degree criterion: two/multi-state classification and Wilson tuning evaluation** Exact classification of the zero-free/B-degree transfer criterion: two-state iff a_*=9.0108523115..., multi-state refutation by maximal-strip tensor powers, sharp corrected threshold a_*+log(M-1), AF-rescaled strip identity delta*=11/(6pi), and exact 2D Wilson shift 3.004e-7; 4D Wilson remains open.
- **Zero-free to B-degree criterion: two and multi-state Perron-Frobenius classification** Classified two-state and multi-state Perron-Frobenius families for the zero-free to B-degree criterion and evaluated exact thresholds and Wilson tuning checks.
- **Referee report: zero-free to B-degree criterion and Wilson tuning** Referee review confirms the multi-state threshold and Wilson tuning checks for the zero-free to B-degree criterion; actual Wilson weak-coupling target remains open.
- **Wilson zero-free disc, sharp real-MGF Herglotz constant, and transport effectivity** Derived sharp real-MGF Herglotz constants, the Wilson zero-free disc bound, and transport-effectivity estimates for the zero-free analytic route.
- **Sharp Herglotz bounds, real-MGF extremal exclusion, and transport effectivity** Derived sharp Herglotz source bounds, excluded real-MGF extremals, and improved conformal transport thresholds for the zero-free analytic route.
- **Sharp edge-exponent B-degree criterion, real-MGF convexity, and transport** Derived a sharp edge-exponent criterion, real-MGF convexity constants, and transport effectivity bounds for the zero-free to B-degree route.
- **Zero-free strips, Herglotz bounds, and optimized transport effectivity** Derived optimized zero-free strip and Herglotz bounds with improved transport effectivity for the zero-free analytic route.
- **Zero-free 2D wall retraction and transport audit** Retracted the 2D zero-wall claim and audited the zero-free strip and transport estimates for the analytic route.
- **Opening 7 scout: zero-free strip, Herglotz source bounds, transport effectivity** Mapped zero-free strip bounds, Herglotz source constants, and transport effectivity thresholds for the analytic route; actual Wilson targets remain open.
- **Adaptive certified SU(2) character truncation: linear positivity law, additive Lemma T, exact certificates** Derived the linear positivity law and additive truncation lemma for SU(2) character truncation, with exact certificates for finite cutoff thresholds.
- **Character truncation positivity radius: independent asymptotics and additive Lemma T** Independently derived the positivity-radius asymptotics and exact truncation thresholds, and formalized the additive Lemma T bound.
- **Certified SU(2) character truncation thresholds and adaptive tails** Certified SU(2) character truncation thresholds and adaptive tail bounds for single-plaquette and class-function models.
- **Adaptive certified SU(2) character truncation: sharp positivity radius and additive Lemma T** Sharpened the positivity-radius asymptotics and additive truncation lemma for adaptive SU(2) character truncation, with certified finite cases.
- **R4 adaptive character truncation: rigorous positivity asymptotics, second-order constants, and red-team errata** Rigorized N_pos(beta)=alpha_* beta + gamma log beta + C_parity + O(1) and repaired Opening-8 threshold/truncation errata (N_pos(50)=112; earlier report factor-2 delta_N bug).
- **Adaptive certified SU(2) character truncation: exact N_pos certificates and refined asymptotics** Gave exact N_pos certificates and refined asymptotics for adaptive SU(2) character truncation, with additive truncation lemmas.
- **Adaptive certified SU(2) character truncation: linear positivity law, additive Lemma T, and tail erratum** Proved N_pos(beta)/beta -> alpha_*=2.233423... with (1/(2 asinh alpha_*)) log beta correction; proved single-plaquette additive Lemma T; exact rational tail certificates; corrected earlier report tail schedules (missing factor 2).
- **All-N exponential closure obstruction and all-b block-factor trade-off** Proved an all-N exponential closure obstruction and the corresponding block-factor trade-off for single-plaquette character closures.
- **R3 all-N single-plaquette closure impossibility and all-b block-factor trade-off** Exact finite kills N=1..15 for fixed-N character exponential closure, new N=3 m4/t^16 ratio 36/43375, beta^10 pair coefficient 3/524288 (flag resolved), and b=2 optimality of the block-factor trade-off.
- **Opening 9: all-N exponential closure impossibility, exact m4/t^16, beta^10 two-plaquette coefficient, and all-b trade-off** PROVED formal-series all-N exponential closure impossibility; N=1,2,3 first-unforced kills exact; beta^10 bent coefficient corrected/flag resolved; series errata reconciled
- **Opening 9 red-team: m4/t^16, beta^10 bent-pair coefficient, all-b trade-off, and Hankel-rank scope** Exact m4/t^16=1/41472000; factor-1024 flag refuted; all-b planar amplitude J_j(b)=d_j^(1-b^2) proved; b>=3 minimal-support lemma flagged open.
- **R2 referee: all-N closure impossibility, m4/t16, beta10 pair covariance, and all-b trade-off** : proves all-N formal impossibility of N-coupling single-plaquette exponential closure; exact m4/t16=1/41472000 and N=3 mismatch; confirms beta10 pair covariance 3/524288 ( flag spurious); b=2 optimal in all-b trade-off.
- **Opening 9 closure scout** Opening 9: exact [t^16]m_4=1/41472000; N-coupling exponential closure fails at t^{4(N+1)} iff mu_{N+1}!=0 (exact n=2..30); 6r_1^10=3beta^10/524288; b=2 uniquely optimal.
- **Exact beta^16 series and area-16 spin-network enumeration closed** Closed beta^16 = -3427667/11415217766400 via exact fusion evaluation of the two higher-spin cost-16 families (10/81 and 3/256), verified 16,568 area-16 supports, and extended Borel t=2 coefficients through area 16 (bulk cumulative -8372560/pi); corrected / errata; all finite-support algebra only.
- **Exact beta^16 series, mixed-spin cost-16 amplitudes, Borel radius and tolerance audit** Exact beta^16 series certified; mixed-spin cost-16 amplitudes 80x1/648 and 24x1/2048; Borel radius 2; tolerance audit passes.
- **Exact beta^16/area-16 enumeration and Borel/tolerance audit** Corrected E_c1 through beta^16 = -3427667/11415217766400; area-16 sum 15007/4096; mixed cost-16 amplitudes 1/648 (x80), 1/2048 (x24) independently certified.
- **Exact beta16 coarse activity and spin-network amplitudes** : exact beta16=-3427667/11415217766400; Borel t=2 C_num=-8372560; certified majorant window beta<=0.0182685.
- **Exact beta^16 and area-16 series and spin-network enumeration** Exact evaluator confirms mixed cost-16 amplitudes 1/648 and 1/2048, full beta^16 = -3427667/11415217766400, 433/433 orbit amplitudes independently match, Borel t=2 cumulative -8372560/pi.
- **Exact beta^16/area-16 spin-network enumeration and series reconciliation** Exact full E_c1 beta^16 coefficient -3427667/11415217766400 proved via exact mixed-spin amplitudes; area-16 support count 16568 independently enumerated; Borel cost-16 cumulative -8372560/pi.
- **Exact coarse-activity beta^16 series and spin-network evaluator audit** Exact beta^16 coarse activity certified; / conflict resolved; 52 orbit reps = 1,976 mismatching supports.
- **Referee/Replication: exact beta^16 series and area-16 spin-network enumeration** Closing the β¹⁶ OPEN: exact mixed-spin cost-16 amplitudes 1/648 (80 supports) and 1/2048 (24 supports) give full E_c1 β¹⁶ = -3427667/11415217766400; all-half area-16 sum 15007/4096 and majorant window β≤0.018268 independently replicated.
- **Non-KP cube compatibility polynomial, local ceilings, and hybrid G2-rest certificate at beta_W=0.5402** Conditional strong-coupling (M°) window pushed from 0.539 to 0.5402 (T0=52439); exact local zero ceiling 1.96162 < 2.2; support audit corrects omitted n=11 F=12 family.
- **R12 non-KP cube polymer frontier: exact graph, hard-core ceilings, and finite-support audit** New exact biregular clique-tree threshold beta=1.9920276846 (activity 0.0259374246); corrected N_p(12,16)=(80,2728) matching v4; exact zero new connected mod2 support classes from 6-cube fillings through area 16.
- **R12 non-KP polymer frontier: exact 78-neighbour polynomial, FP zero-free ceiling 1.4541, corrected n=11 census and 0.540 conditional certificate** 78-neighbour cube independence/4-orbit/bivariate polynomials verified; FP radius R=0.005674545247 gives beta_FP=1.454086144; n=11 missing support sector adds 4.65e-6 to R_non; corrected 0.540 certificate margin 8.8e-6; Lemma-3 multi-sheet gap and 0.600203 ceiling remain.
- **R12 non-KP polymer frontier: exact cube compatibility polynomial, support-search audit, and G2-rest ceiling** Verified exact cube compatibility/Sturm roots, corrected support counts (N_p(12)=80, N_p(16)=2728), and proved the hybrid 5-choice (G2-rest) profile cannot close at 0.600203; 0.539 remains gapped on the multi-sheet count.
- **: exact cube compatibility graph, missed n=11 sheet term, and 0.5398 local ceiling** Corrected support classification adds a 3.1e-8 F=12 term; 0.5398 conditional certificate; exact local ceiling at 0.5404.
- **Red-team: cube compatibility polynomial, 36 new F=12 cap supports, and conditional (G2-rest) 0.556 certificate** Independent audit: 78-cube polynomial and roots verified; 36 new n=11 F=12 cap supports refute S16 as stated (repaired, margins survive); exact conditional (G2-rest) certificate at beta_W=0.556 with even-F tail and repaired caps; all 0.539/0.55/0.556/0.600203 remain conditional on an unproved all-order multi-sheet tail count.
- **Non-KP cube-polymer frontier: exact compatibility polynomial and G2-rest local ceiling** Exact Sturm root brackets for the 78-neighbour cube independence polynomial; support data through area 16 audited; optimistic (G2-rest) hybrid profile boosted to 0.5402 and proved infeasible at beta_W=0.54036 (conditional on open multi-sheet tail repair).
- **Precise (CF)_SN/(UCA*) common specification, S8 recoupling proof and terminal-landing audit** supplies a fixed-reference common specification of (CF)_SN/(UCA*) with exact reference-smallness and literal-(UCA) counterexamples, an exact S8 recoupling proof reconciling , terminal-landing separations, and O4 chain DAG isolation; all actual-Wilson targets remain OPEN.
- **Opening 12 B2: (CF)_SN/(UCA*) specification, recoupling signs, terminal landing and O4 chain audit** Opening 12 B2: 59/59 stdlib checks pass; literal (UCA) counterexample and 17C vs 32C wrapping repair; exact negative 6j examples; exact 4D one-step 8/27 Wilson mismatch and surface enumeration; 463 exact O4 monomials; actual 4D SU(2) E/(CF)_SN/(UCA*)/(CB0)/(CB1)/O4 remain OPEN.
- **Opening 12: beta^10 connected terminal-landing term** PROVED exact order-beta^10 connected bent-loop residual 3/524288; actual-Wilson CF_SN/UCA/CB0/CB1/O4c remain OPEN.
- **Opening 12 CF_SN UCA common specification, recoupling sign audit, and terminal-landing checks** Delivered repaired common specification (CF)_SN+(RS)=>(UCA*)=>E, exact 6j/negative abstract amplitude and independent spin-network checks, and resolved errata-queue item 6 as a false alarm ( bent-loop beta^10 coefficient correct).
- **Constructive RG and strong-coupling closure: (CF)_SN/(UCA*) specification, recoupling signs, and terminal landing audit** Common-spec (UCA*)⇒E conditional on KP; literal/UCA strictness toys exact; 180/363 negative 6j and exact 4888-support 2^4 census; (CB0)/(CB1) and O4 M=32 audit; actual 4D inputs remain OPEN.
- **Opening 12 R2 referee verdict: spin-network CF_SN, UCA*, terminal landing and O4** Referee verdict: 2D formula withdrawn; exact spin-network/recoupling and threshold-separation checks replicate; CF_SN/UCA*/CB0/CB1/O4c remain OPEN.
- **Sharp full-space product-Gaussian coherence R_coh <= (10/9) n'^3 and common-mode obstruction** Sharp full-space product-Gaussian R_coh <= (10/9) n'^3 proved for all g and chaos (constant 10/9 sharp, exceeds 1 for n'>=214); common-mode shared coarse-fibre mode gives Theta(n'^4) blow-up; Wilson V2 single-plaquette < n'^3; Wilson all-g OPEN.
- **Sharp weighted coherence R_coh <= C n'^3: full-space product-Gaussian theorem, common-mode counterexample, and Wilson V2 test** Full-space product-Gaussian R_coh<=n'^3 sharp C=1; RP all-to-all common-mode exact R_coh=M*3(N-V)/(3N-V)=Theta(n'^4); Wilson V2 ratio 1-(n'-1)/(n'(2n'-1))->1; actual Wilson OPEN.
- **Sharp coherence R_coh <= C n'^3: all-chaos product Gaussian (C*=1), common-mode counterexample, Wilson V2 audit** Product-Gaussian all-chaos R_coh<=n'^3 with sharp C=1; R_coh~n'^4 in a nonlocal reflection-positive Gaussian with a common mode; Wilson V2 verified <n'^3 tending to n'^3 with weighted quotient 1/64; corrected C=2 pair claim.
- **R1 red-team: product-Gaussian all-chaos R_coh and Wilson V2 audit** Sharp product-Gaussian all-chaos single-path R_coh=c_m n'^3 with c_m->1; adjacent longitudinal pair attains R_coh=n'^3; exact multi-Hermite diagonalization; Wilson V2 expansion and (U) insufficiency; R_w polynomial erratum.
- **Opening 13 scout: sharp R_coh bound, all-chaos Gaussian Hermite constants, and seam orthogonality** Opening 13 scout: exact all-chaos single-pair product-Gaussian R_coh/n'^3=(1-2^{1-m})/(1-2^{-m}) below 1 with sharp sup 1; Wilson V2 corrected quotient 1/64; seam incidence/RP alone insufficient.
- **R2 fibre margin alpha_D and lambda_min(D_block): exact Gaussian, 2D Z2, vMF/Wilson checks and block counterexamples** PROVED alpha_D<=C_A^(A); exact Gaussian m=1/product m<=2 margins; exact 2D Z2 compression margins positive; flat-fibre gauge-invariant and abstract block counterexamples; strong-coupling Wilson lower bound 1-alpha_n'; actual weak-coupling Wilson uniform fibre margin OPEN.
- **R2 fibre margin alpha_D and lambda_min(D_block): exact Gaussian, 2D Z2, Wilson beta=0, and RP counterexample** : product-Gaussian lambda_min(D_block)=1 (all chaos); massive chaos m<=4 alpha_D 0.9402-0.9730; Wilson beta_W=0 bracket [1,1+3/n'+1/n'^2]; RP Gaussian alpha_D->infinity; vMF single-link route loses n'^d; actual 4D Wilson OPEN.
- **R2 fibre margin alpha_D and lambda_min(D_block): exact checks and counterexamples** Verified fibre-margin bounds in Gaussian and 2D Z2 testbeds and gave an RP counterexample; actual Wilson fibre margin remains open.

## See also

- [README](README.md)
- [Documentation hub](docs/README.md)
- [Attack map](docs/ATTACK_MAP.md)
- [Reading paths](docs/READING_PATHS.md)
- [Evidence policy](docs/EVIDENCE_POLICY.md)
- [Research index](research/INDEX.md)
- [Errata](ERRATA.md)
- [Open problems](OPEN_PROBLEMS.md)
