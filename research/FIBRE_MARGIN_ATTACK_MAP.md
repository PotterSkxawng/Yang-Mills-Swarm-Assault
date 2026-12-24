# Fibre margin alpha_D, D-block spectrum, and weighted M2: newest opening map and five concrete attacks

**Scope.** This is a scouting report for the uniform 4D SU(2) Wilson fibre-margin problem: prove or refute a uniform lower bound on lambda_min(D_block), resolve weighted coherence (W) versus M2, and close or obstruct the fibre-margin bridge to the Gram/SDPI consumer chain. Every counterexample or spectrum quoted below is a finite-algebra or model-class result, never an actual 4D SU(2) Wilson theorem. Actual-Wilson uniform fibre margin, (W), M2, and the SDPI margin remain open.

## 1. Bottom line

1. The exact operator algebra is now independently overdetermined: with T = [[A,C],[C*,D]] on coarse/fibre blocks, D = D_block, alpha_D = 1/lambda_min(D), kappa = ||A^{-1/2} C D^{-1} C* A^{-1/2}||, and W = n'^2 ||C* A^{-1/2}||^2, one has tau^{-1} W <= n'^2 kappa <= alpha_D W and alpha_D <= alpha_SDPI <= alpha_D/(1-kappa), sharp on scalar blocks.
2. Every generic non-Wilson route to a uniform fibre margin is now obstructed: local finite-range reflection-positive Gaussians, local full-support fixed-aspect Gaussians, local Ising/Gibbs hidden phases in bounded aspect and in four dimensions, hidden product-layer symmetries, and layered pure-link separators with hidden holonomy all allow lambda_min(D_block) to collapse while keeping varying combinations of coherence, reflection positivity, locality, or full support.
3. The product-Gaussian all-chaos coherence constant is proved sharp (C_* = 1) by four independent proofs. Conditional on a uniform fibre margin this improves the transport constant to kappa_j <= alpha_D/(2 n_{j-1}); weighted coherence remains open.
4. Five inherited errata or adjudication items must be fixed before further citation: the beta=0 gauge-invariant product-Haar fibre count is n'^2 + 2n' (not (n'+1)^2), with the equality verdict itself contested between two parallel reports; the S1 scalar block is singular and inadmissible at c0 = 1; the six-link residual-loop count is 1 + 3/n' + 1/n'^2; the inherited 2D Z2 small-torus table has a rectangular-index bug and convention mismatch; and a beta-scaling no-go inference was withdrawn while a separate report argues for rung-dependent alpha_D(beta_W) instead of a single uniform-in-beta constant.

## 2. Newest opening map

- **Exact algebra and spectra:** sharp sandwich and two-alpha bounds; active-subspace factor beta_R = ||P_R D^{-1} P_R|| (the naive alpha_{D,R} is refuted); scalar dictionary with S1' positive variant; product-Gaussian spectrum 1, 1 + 2^{1-m}/n', and 1 + 1/n' (multiplicity m - 2); exact 1D Fourier first-chaos reduction; uniform 4D Gaussian first-chaos bound lambda_min >= max(1/8, m^2)/(m^2 + 16) >= 1/129; 2D massless Gaussian value 10/11 at n' = 4.
- **Model-class counterexamples:** local critical-slope and antiferromagnetic reflection-positive Gaussians; full-support fixed-aspect Gaussian with lambda_min <= 2(L^2 + 2L + 2)/(L^2(L + 2)) <= 3/L; bounded-aspect hidden-phase Ising with lambda_min <= 1/(2M^2); four-dimensional low-temperature Ising block-product coarse algebra with lambda_min <= C(K,d)/M^d and exact 4x4 rational Rayleigh value 478389323477537/303760467227186177; hidden SU(2) x Z2 product layer with lambda_min <= 96 r n'^4 exp(-2 beta_2); deterministic common-mode pure-link separator with a hidden holonomy mode satisfying E' = 0 and C_A = infinity.
- **Consumer and Gram closures:** fibre-margin-only closure C_B^fib = beta0/(1 - r kappa), valid for kappa < 1/r = u/m, differing from the sharp SDPI closure only by beta0 r(r - 1)x^2/[(1 - r x)(1 - x)] = O(K1^2/n0^2); weighted branch C_B^W(n) = (1 + K0/n)/(1 - r K2/n^2) with K2 = u0 K_W/4, K1* = n0(1 - a)^2/[4(1 + a)], K2* = 3 n0^2(1 - a)^2/[8(1 + a)]; sample constants log Gamma <= 7/12, varpi >= 0.279018, weighted log Gamma <= 1/16; the Schur identity beta = beta0/(1 - kappa) is only an inequality; a non-scalar block shows eta = kappa/(1 - alpha_D/C_A^0) < 1 is sufficient but not necessary.
- **External watch:** no new 4D SU(2) weak-coupling fibre-margin input. Comparators only: a 4D SU(3) disproof of nonabelian Griffiths inequalities and beta-monotonicity (do not import nonabelian Griffiths; ferromagnetic Z2 GKS use is unaffected), 4D Z2 heat-bath Knabe bounds, SU(N) axial correlation-length divergence, 2D torus LSI for all compact connected groups, certified SU(3) plaquette interval bounds, an SO(3)/adjoint box counterexample, and a GF(2) topological sector count.

## 3. Five concrete attacks

### Attack 1. Wilson curvature-coupled lower bound via O(beta_W^2) fibre eigenvalues

Target: actual-Wilson uniform lambda_min(D_block) >= lambda0 > 0, or a certified small-torus obstruction. First compute the exact O(beta_W^2) shift of D_block on the all-fibre unit-plaquette orbit-sum trial (1 + 2/n' at beta = 0) and on the six-link residual loop (1 + 3/n' + 1/n'^2) in one declared base-site convention. Then decompose T into a flat-fibre part plus a Wilson curvature commutator controlled by plaquette holonomy, without nonabelian Griffiths inequalities. Close by proving a uniform lower bound or by certifying a finite-torus drop; otherwise keep open.

### Attack 2. Spectator-factorization and hidden-mode exclusion for SU(2) Wilson

Target: prove that any finite-range reflection-positive Gibbs tower with lambda_min(D_block) -> 0 has an approximately decoupled spectator sector, local order parameter, or soft staggered mode. Classify all known counterexamples against it: hidden Z2 layer, Ising hidden phases, local AR(1)/antiferromagnetic/staggered Gaussians, and layered hidden holonomy. Then verify that actual SU(2) Wilson has no such factor: on an even torus the global SU(2) centre acts trivially on every closed gauge-invariant loop, the straight-path block map resolves all links, and no spectator algebra is forgotten. Explicitly test the SU(2) centre 1-cocycle and character-truncated small-torus modes. Close by theorem or by an actual-Wilson hidden mode.

### Attack 3. Active-subspace beta_R and fibre-margin-only Gram constants

Target: replace global alpha_D by beta_R = ||P_R D^{-1} P_R|| on R = closure of Ran(C*) (the naive restriction of D is insufficient), prove the sharp sandwich on the active range, and decide when beta_R < alpha_D strictly for the flat SU(2) plaquette, Z2, and non-scalar blocks. Pair this with the fibre-only Gram closure C_B^fib and weighted branch C_B^W, reconcile S1/S1'/S2 normalizations and the S1 c0 admissibility slip, and test whether a uniform beta_R bound is strictly weaker than a uniform alpha_D bound for Wilson. Close by sharp theorem or explicit separation.

### Attack 4. Clean-room base-site small-torus spectra at positive beta_W

Target: build one self-contained exact small-torus engine in a single base-site cube convention. First rerun the 2D Z2 4x2 -> 2x1 benchmark with the corrected rectangular edge index and a corruption test, settling the reported mismatch. Then compute 4D Z2 ordered-phase and SU(2) character-truncated transfer/D-block spectra at small torus and small beta_W, including the O(beta_W^2) unit-plaquette shift, and adjudicate whether the beta = 0 gauge-invariant value is exactly 1 + 2/n' or only bracketed in [1, 1 + 2/n']. Close by an exact certificate and at least one resolved convention erratum.

### Attack 5. Actual-Wilson missing-estimate DAG and necessity/sufficiency verdict

Target: assemble the line-locked DAG from operator hypotheses to consumer constants, distinguishing fibre margin alone (C_B^fib, C_B^W), SDPI margin (C_B*), active-subspace beta_R, and coherence R_coh <= n'^3 (sharp product-Gaussian C = 1, transport kappa <= alpha_D/(2 n_{j-1})). State explicitly: fibre margin is sufficient for Gram closure when r kappa < 1; it is not necessary for M2 or W because a hidden Z2 layer leaves W and kappa unchanged while alpha_D diverges; it is conservative relative to the exact SDPI margin because alpha_D <= alpha_SDPI with strict separation in 2D Z2 and higher-chaos massive Gaussian models. Include the rung-dependent alpha_D(beta_W,j) quantifier and the withdrawn beta-scaling inference, and record that no external 4D SU(2) weak-coupling estimate transfers. Close by a complete DAG with every open actual-Wilson edge named and no unproved edge marked proved.

## 4. Errata and open adjudications

1. Gauge-invariant product-Haar beta = 0 fibre count: three link-base sites imply planar union n'^2 + 2n', so the ratio is 1 + 2/n', not (1 + 1/n')^2; old minus new is 1/n'^2. One report claims equality is proved; a parallel report proves only 1 <= lambda_min <= 1 + 2/n' and calls equality open. Both reject the old value.
2. S1 scalar block A = 1, C = 1/n', D = 1/n'^2 has determinant zero and lambda_max(T) = 1 + 1/n'^2 > 1, so it is inadmissible as a positive block with c0 = 1; the positive S1' variant D = 2/n'^2 has kappa = 1/2, alpha_D = n'^2/2, alpha = n'^2.
3. Six-link residual loop: corrected count 1 + 3/n' + 1/n'^2; the older +2/n'^2 formula is off by one base point.
4. The inherited 2D Z2 4x2 table is not certified: a rectangular edge-index bug and a base-site versus edge-interior mask mismatch are reported, and an independent rerun did not match the reference.
5. A beta-scaling no-go inference (alpha_D scaling like beta_W^{-2}) was withdrawn because Gaussian covariance scaling is unitary and leaves the D_block spectrum invariant; a separate report recommends rung-dependent alpha_D(beta_W,j) with dyadic summability instead of a single uniform-in-beta constant.
6. The Schur relation beta = beta0/(1 - kappa) holds only as an inequality except on scalar or aligned blocks; all closure constants survive.
7. Nonabelian Griffiths inequalities fail in 4D SU(3); only ferromagnetic Z2 GKS bounds are used here.
8. Layered pure-link separator results with hidden holonomy are not finite-beta 4D SU(2) Wilson Gibbs measures.

## 5. Credits and reproducibility

All numerical constants above were re-derived with exact rational arithmetic in a pure-stdlib check script: 40 checks pass and 0 fail. Provenance is internal campaign work on fibre-margin spectra, exact fibre-factor algebra, local Gaussian and Ising counterexamples, sharp active-subspace and Gram closures, product-Gaussian coherence, and layered pure-link separators; external comparators are cited as unrefereed watch items and are not inputs to any proof. No external unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
