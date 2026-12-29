# Cross-Campaign Counterexample and Obstruction Register

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Cross-campaign sweep of landed wave reports produced a prioritized register of 28 counterexample, obstruction, kill and erratum findings (9 highest-priority, 15 model-class/route obstructions, 4 erratum/consistency findings), each line-locked to its source with witness, scope and consumer impact | `PROVED` (coordination / extraction) | Source labels carried verbatim; no new theorem or counterexample asserted | Register; Sections 1-3 |
| Actual 4D SU(2) Wilson leading-order counterexamples: signed/unsigned cut-path factorization, old A-seam/disjoint-cut orthogonality and first-order active-support lift all fail at small nonzero coupling | `COUNTEREXAMPLE` (actual Wilson, finite torus, leading order) | Finite no-wrap torus, canonical coarse-plaquette trial, small `beta_W != 0`; no all-order claim | Sec. 2.1 |
| Gauge-invariant single-link Gibbs/Poincare spectral gap collapses as `1/beta` at weak coupling on every fixed finite torus | `PROVED` obstruction (actual 4D SU(2) Wilson, finite torus) | Gauge-invariant observables and single-link heat-bath updates; beta->infinity at fixed L | Sec. 2.2 |
| Quartic ordered/flat block spectrum `(1-1/n')^4`, infimum `1/16`, refutes cubic formula and its downstream feasibility/constant tables | `PROVED` correction / `COUNTEREXAMPLE` to cubic formula | Finite-torus ordered/flat phase only; positivity not refuted; full beta_W>0 tower open | Sec. 2.3 |
| Live conflict: a corrected two-plaquette ladder determinant tail invalidates a ladder-straddle claim and downstream root `lambda_B*` still cited by accepted determinant-cascade cards | `ERRATUM` + `COUNTEREXAMPLE` (finite local model) | Finite-dimensional gauge-fixed local model; not 4D Wilson; needs adjudication | Sec. 3 |
| Model-class obstructions: full-class PSD supremum retracted, fixed Weyl profile obstructed, time-set boundary fails, twist-gap identifiability needs all seven twists, closed-support positivity fails at area 24, five-choice seam count fails at F=24, local loop-gas/finite-rank branches killed | `COUNTEREXAMPLE` / `RETRACTED` / `OBSTRUCTION` | Each in its explicitly stated finite-group, block, lattice-support or abstract class; never promoted to 4D Wilson | Sec. 4 |
| Actual-Wilson existence, `(B_tun)`, `(B^o)`, `E`, `(H2)`, mass gap, continuum and Clay | `OPEN` | No actual-Wilson target closed | Sec. 5 |

- **Constants (selected).** Cut-path witness `<W_{x_*},W_{y_*}>_beta=beta_W^2/16+O(beta_W^3)`, norms `1/16`; quartic flat eigenvalue `(1-1/n')^4`, infimum `1/16`, first quartic+SDPI feasible boundary start `n0=5` with `a_min=3439/6561`; closed-support negative amplitude at area 24 `-2^{-23}=-1/8388608`; seam-map count first fails at `F=24` (`N_4=20446719959719867318272 > 3*5^23=35762786865234375`); corrected ladder tail `L=-879085/24004512`, `Q=6889/326592` and `B_eff^(2)(lambda)>3/20>B_L(13)` for all `lambda`; single-link collapse `limsup beta*gap <= L/(6 sigma_L^2)`; trivial-limit transfer gap `Delta_N=N log((2N+1)/(2N-1))->1`; repaired shortest chain 8 open leaves and 8 cuts.
- **One-line summary:** A wave-wide sweep prioritizes the counterexample and obstruction findings that actually constrain the 4D SU(2) Wilson proof chain, led by leading-order failures of cut-path factorization and seam orthogonality, the finite-torus single-link gap collapse, the quartic ordered-phase correction, and a live conflict over a withdrawn two-plaquette determinant tail still cited by accepted cards.

---

## 1. Method and coverage

Landed wave reports across all campaigns were swept by keyword and line inspection (`COUNTEREXAMPLE`, `OBSTRUCTION`, `NO-GO`, `KILL`, `RETRACT`, `REFUT`, `ERRATUM`, `ERRATA`). Each finding was reduced to a typed record with source line-lock, original label, target claim, exact witness/constant, scope class, and consumer impact. Repeated findings were merged to their authoritative source. Cross-reading accepted Chief cards against late red-team and erratum reports produced a separate conflict register. Ranking is by consequence for the actual-Wilson proof chain:

- **Highest priority:** actual-Wilson finite-torus or leading-order counterexample/obstruction of a load-bearing bridge, or a correction that changes actual-Wilson-facing constants.
- **Model-class / route priority:** exact finite-group, finite-lattice, block-class or abstract counterexample that constrains a named bridge.
- **Erratum priority:** bracket, citation, convention or bookkeeping correction that changes constants or citations.

---

## 2. Highest-priority findings

### 2.1 Actual-Wilson leading-order counterexamples

1. **Cut-path factorization (signed and unsigned) fails at leading order.** For the canonical coarse-plaquette trial `g_P`, anchors `x_*=(1,2,-n'+1,-n'+1)` (cut `{top}`) and `y_*=(2,1,-n'+1,-n'+1)` (cut `{right}`) have equal leading vectors `Q_{1,x_*}=Q_{1,y_*}` with norm squared `1/16`, hence
   `<W_{x_*}(beta),W_{y_*}(beta)>_beta = beta_W^2/16 + O(beta_W^3) != 0`.
   Cut-path factorization would force zero inner product for disjoint cut tags. Both signed and unsigned versions are refuted for actual 4D SU(2) Wilson at every sufficiently small nonzero `beta_W`; the conditional `SCF -> C=1/2` route is blocked. This does not refute the target inequality `R_coh <= C n'^3`.
2. **Old A-seam / disjoint-cut orthogonality and indicator seam-kernel domination fail at `O(beta_W^2)`.** Exact rational SU(2) Haar enumeration at `n'=2,4,6,8` certifies individual inner products `1/16`, norms `1/16`, aggregate cross term `n'^4/16`, and aggregate correlation `n'^2/(n'^2+2)`. Any seam-Gram domination kernel therefore needs `omega_{x_*y_*} >= 1`; the indicator row-sum seam route is blocked. A nested shared-edge seam for simple single-trace coordinate-plane loops remains orthogonal at leading order, sharpening the scope.
3. **First-order active-support mechanism does not lift to second order.** Exact second-order low-face leakage produces `3n'^3+O(n'^2)` active anchors outside the first-order support with norm `(3/256)n'^3+O(n'^2)` on the base coarse-path trace. The first-order theorem is proved only for the direction-staggered dimer path system; the canonical even-site map first-order all-`g` coherence remains open.
4. **Weak-coupling collapse of the gauge-invariant single-link gap on every finite torus.** For the actual 4D SU(2) Wilson Gibbs measure on `Lambda_L=(Z/L)^4`, the gauge-invariant single-link heat-bath spectral gap satisfies `gap^{gi}_ct(L,beta) -> 0` as `beta->infinity` for every fixed `L>=2`, with `limsup beta*gap^{gi}_ct <= L/(6 sigma_L^2)` and `sigma_L^2>0` (wrapping-loop variance, localized on the regular flat/toron stratum with codimension `9L^4-3`). The random-scan gap is `1/(4L^4)` times this. This closes the gauge-invariant single-link Gibbs/Poincare/spectral-independence branch; block heat-bath, stochastic-localization, cluster and multi-link schemes remain open.
5. **Quartic ordered-phase spectrum replaces cubic.** On the finite-torus ordered/flat limit, `lambda_min(D_block^flat,SU(2))=(1-1/n')^4` with infimum `1/16` at `n'=2`, attained by gauge-dependent one-vertex loop-holonomy modes; the cubic `(1-1/n')^3`/`1/8` value survives only for abelian models. Downstream cubic windows and feasibility claims are stale: under quartic plus SDPI, `n0=1..4` are infeasible and `n0=5` is the first feasible boundary start.
6. **Lower Schur-equality criterion corrected.** The block-algebra condition "exists a bottom eigenvector `v` of `D` with `Bv=0`" is neither necessary nor sufficient for `alpha_SDPI=alpha_D` when `lambda_min(D)` is degenerate or `B` lowers a higher `D`-eigenvalue. Explicit admissible blocks and an exhaustive 289-block rational grid certify both failures, and an exact 2D `Z_2` classical-spin block map realizes strict `alpha_SDPI>alpha_D`.

### 2.2 Closed-support and strong-coupling method kills

- **Closed-support positivity fails at area 24.** The connected closed cubical `RP^2` support `S24` (`V=25,E=48,F=24`, all links degree 2, nonorientable) has exact all-fundamental amplitude `-2^{-23}=-1/8388608`. Later confirmations: area-30 `-2^{-29}`, area-32 nonmanifold `-2^{-31}`; boundary-`B0` Möbius supports area-18 `-2^{-18}`. Orientable closed edge-manifold supports remain positive by the exact parity/sign theorem.
- **The `3*5^{F-1}` closed-surface-map count is false from `F=24`.** A six-face cube family gives `N_k=12(k!)^{12}((k-1)!)^6`; `N_4=20446719959719867318272 > 3*5^23=35762786865234375` (ratio `571731.73`), and `N_k^{1/(6k)}->infinity`.
- **Local zero-free barrier is an origin-Taylor statement only.** The strong-coupling 78-vertex polynomial has all roots at distance `>2.01` from `2`, so a re-centred disk covers the physical activity for every coupling; the earlier "upper 85.99% fails local zero-free" reading is not a real-`beta` analyticity obstruction.
- **Structural positivity classes closed.** The cube compatibility graph contains induced claw (`discriminant -31`), `C4`, `C5`, `P4`, so it is not claw-free, quasi-line, line, chordal, perfect or hereditary real-rooted. Positive local loop-gas/FK, finite-state/finite-rank and profile-only seam reps are also killed (with finite bond-dimension bounds), leaving only an infinite-dimensional vector-valued sheet polymer gas whose weighted tail lemma remains open.

---

## 3. Live conflict requiring adjudication

**Withdrawn two-plaquette ladder tail still cited by accepted determinant-cascade cards.** An exact modular audit of the archived local determinant code found that the degree-0 Hessian assembly double-adds entries whenever the local-to-global map reverses order: 40 entries of the `n=21` `M0` are corrupted and the resulting matrix is not symmetric. The logged ladder tail fractions are not reproducible from either the archived or corrected assembly. The corrected symmetric-Hessian tail is

`L_G^(2,corr) = -879085/24004512`, `Q_G^(2,corr) = 6889/326592`.

With `B_eff^(2)(lambda)=c_2^0+L/(1-lambda)+Q/(1-lambda)^2`, the corrected cascade is strictly increasing in `t=1/(1-lambda)>=1` and has minimum `536666441/1536288768 ≈ 0.3493265408 > 3/20 > B_L(13)`. Therefore the claimed ladder straddle and "sharp near-miss below `B_L`" are refuted: no root exists for the corrected ladder cascade. The single-plaquette cascade and its roots are unaffected.

However, an accepted campaign card and companion reports still used the withdrawn fractions to claim a strictly decreasing ladder cascade with root `lambda_B* = 0.749495667188885...`. An independent exact adjudication confirmed the erratum, withdrew the Model B root and ladder-straddle citations, and retained the single-plaquette cascade together with the single-plaquette-root and no-root full-channel models.

A second high-priority conflict is the coexistence of the accepted quartic ordered-phase spectrum with cubic constants still printed in three downstream feasibility/consumer reports; the cubic tables must be recomputed with the quartic cap.

---

## 4. Model-class and route-obstruction highlights

- **Tuned-box/transfer:** full block/PSD-class supremum `log dim H_N` and `M_eff=dim H_N-1` retracted by an exact 18-state witness (`log 18 > log 15`); full-class supremum is `+infinity`. Fixed Weyl/channel profiles are not a consequence of the tuned-box criterion: abstract post-AF spectra with `q_T->infinity` violate every fixed polynomial/exponential profile.
- **Principal-box time sets:** under uniform exponential tightness, a time set determines the full trace limit iff it is unbounded or has a positive accumulation point. An explicit finite-counting family on `{log 2/k}` converges there but not at `2`, and a reflection-positive positive-matrix realization exists. Additional irrational-scale results locate the boundary precisely; a claimed sharp Blaschke-sum dividing line was later refuted (reversed high-energy Markov bound), leaving the bounded-at-zero classification intact and showing a repaired uniqueness theorem needs a finite-boundary-mass hypothesis.
- **4D finite-group and U(1) testbeds:** exact `L=2` `Z_2` blocked traces have recurrence order 18 (sector orders 3/4), while the naive coarse link space has 8 states (order at most 8) - an exact coarse-space obstruction. A 4D U(1) gauge-action family has analytic limit action for every regularity order `m` with exact Schatten threshold `t_U=1/(m+1)`.
- **Toron/effective potential:** the scalar reduction from `V_nz<=0` is refuted (`D_alpha<G` and `1-P>1-e^{-C sigma}` exact witnesses); the global sign survives only through an independent Hessian certificate. Nonzero-momentum resonances are not isotropic conical cusps everywhere and form a finite grid in the principal cell, not a dense flat-chart set. A natural nonzero-momentum Ad-invariant determinant has ratio `(1+12/m)^2`; at `m=1/1000` its log oscillation exceeds both accepted toron budgets, giving a mass-uniform bounded-potential no-go.
- **Flux/twist sectors:** for every proper subset of the seven nonzero twists there exist reflection-positive centre-graded finite-rank operators with identical infinite-time measured twist table but reversed individual gap ordering; all seven twists are necessary and sufficient for individual gap identification.
- **SDPI/Gram chain:** a genuine three-point conditional-expectation block realizes every scalar SDPI triple. A rational convergent tower violates every power-law uniformity bound while its product stays below `5.02`, and a divergent tower has termwise decay yet divergent product. The `k=1` linear-budget endpoint optimality fails at `k=18` on an exact rational slice. At zero coupling product Haar satisfies `(H1)`, exact `(H2)` and `BP` on every torus, yet bounded plaquette fields have no nontrivial diagonal Def.-44 limit.
- **Fibre margin / layered class:** the operator norm `beta_{n'}` is only a single chain-mode norm, not `||R_g||`; the corrected norm `Lambda(g)=max|c_rho|/d_rho` is `n'`-independent. Consequently `127/128` and `511/512` rates are withdrawn (`63/64` at legal `m=1/4`, boundary `15/16`). The two-block full-space floor identity is false (`A'^perp=W (+) K_g`, `W`-floors `2/3` and `6/7`); the valid one-sided `K_g` floor restores `3/(8n')` and the weak-coupling limit. The `3/(4n'^4)` coefficient is refuted.
- **Finite-group character weights:** unweighted `(UCA*) => (CF)_SN` fails on all eight nonabelian subgroups of SU(2) of order at most 120 (`27/100 > 5/27 > 1/(2e)`), and normalized uniform weights fail on `Z_19` and infinitely many `Z_p`. On `Q8`, the full noncentral Peter-Weyl basis gives `C_PW(1/2)=7/8+sqrt(2)/4=1.228553...>1` despite the class-function value `7/8` being safe - the class-function hypothesis is load-bearing.
- **Determinant cascades and conventions:** single-plaquette additive-vs-coherent conventions differ (`c_2^0=1507/6144` vs `6725/18432`, shifts `551/4608`, `-19/192`), so pinned root brackets must be convention-labelled. Several inherited weighted-harmonic, prefactor and radius claims are corrected (including a false `P_M(1+log N)` bound and a `D=log 3>1` boundary).
- **Moving-CFN/two-scale classes:** period-2 alternating Jordan shears have spectral radius `1/2` and Euclidean Lipschitz constant `1`, preserve a bounded tube, satisfy the constant equation, yet have no bounded moving primitive - so per-step spectral radius `<1` cannot replace a fixed-norm strict contraction. The pointwise-at-`U_*` step margin fails below `U_*=e^{M/2-1}` with an explicit rational witness; Dini summability is sufficient for uniform-modulus control but not necessary for existence of a bounded exact primitive.
- **UV-OS / consumer DAGs:** an earlier claimed unique 8-leaf existence bundle leaves `R47` open and omits `E_WILSON` plus four frame/sharp-time inputs while over-coupling `I1_OPE`. The repaired unique minimal bundle has 8 leaves, reducing the shortest existence-plus-gap chain from 9 to 8 soft inputs and `CLAY_SU2` from 7 bundles/26 cuts to one bundle/8 cuts. Earlier 48-node merged graphs omit `UV_FEAS`; the corrected merge has 49 nodes/65 edges and changes 16 frontiers. The old `FRAME_E1` cut omits `I2`.
- **Strong-coupling / 2D checks:** the coefficient `14` in the coupled dyadic telescope is refuted by a profile giving `497/16 > 481/16`; fixed-coupling witness totals converge to `0.014998992371723` with margin `1.007628277e-6`. The 2D SU(2) planar disk/cylinder decimation is shape-invariant and no simply connected patch or cylinder of area `n>=2` is single-coupling Wilson; this is a 2D model-class result, not 4D.
- **Gap-theorem nontriviality:** an exact two-state reversible positive transfer family satisfies subsequential gap and one-box trace bounds yet converges to the trivial state, proving an explicit nontriviality clause is logically necessary in the cutoff-scaling bridge.

---

## 5. Scope guard

Every statement above retains the scope of its source report. Finite-group, finite-lattice, block-class, 2D, abstract-transfer and model-class counterexamples are not actual 4D SU(2) Wilson results. The only actual-Wilson direct findings are explicitly restricted: the coherence leading-order counterexamples are finite-torus small-coupling statements, the quartic ordered-phase spectrum is a finite-torus ordered/flat limit, the single-link gap collapse is a finite-torus weak-coupling obstruction for single-link dynamics, and the strong-coupling finite-lattice support results are not weak-coupling 4D gauge statements. Actual 4D SU(2) Wilson existence, the tuned-box/principal-box criteria, the mass gap, continuum construction and the Clay problem remain open.

## 6. Reproducibility

The full register is a machine-readable JSON table with source line-locks, witnesses, scopes and consumer impacts, plus a deterministic pure-standard-library validator checking schema, unique IDs, priority classes, required fields, cited report existence and conflict/stale counts, and a deterministic keyword sweep script. No external libraries, network access or unlicensed material were used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
