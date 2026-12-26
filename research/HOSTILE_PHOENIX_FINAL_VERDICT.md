# Hostile Phoenix: Conditional Clay Blueprint, Local No-Go Theorems, and Decisive Obstruction List

## Summary

This campaign attacked the Yang-Mills mass gap and existence problem from scratch with a hostile, independent, scope-typed verification standard. **The Clay problem remains open.** No complete proof of actual 4D SU(2) Wilson existence, continuum limit, or mass gap was produced, and no actual-Wilson counterexample was produced.

The campaign delivers five concrete results:

1. A rigorous conditional constructive-QFT blueprint whose exact unproved analytic inputs are a subsequential volume-uniform rescaled transfer gap `(UG-W)_sub`, scaling-limit convergence `(SL)`, and nondegeneracy `(NT)`. Dropping `(NT)` is refuted by an exact rational transfer family, and a uniform one-box trace bound `X <= 1/8192` is proved insufficient for `(UG-W)_sub`.
2. An exact local no-go: the single-link marginal of the actual 4D SU(2) Wilson weight on a finite torus of side at least 4 is not single-plaquette Wilson form for any sufficiently small nonzero coupling. The local six-plaquette star kernel also has certified finite-coupling connected cumulants with a sign change of the four-point cumulant at canonical coupling in `[1.263165886, 1.263165888]`. A proposed Clebsch-Gordan triangle-contraction bridge is refuted by exact rational one-plaquette counterexamples.
3. Exact local curvature and optimization obstructions on actual finite-volume 4D Wilson: the linkwise Bakry-Emery curvature lower bound is `2 - 6 beta` with threshold `beta = 1/3`; at the fully frustrated background the exact curvature operator has minimum `2 - 16 beta` (gauge-horizontal staggered mode), so pointwise curvature-dimension fails for every `beta > 1/8`, while the ordered background is positive; global curvature-dimension holds for `beta < 1/15`. The conditional single-link heat-bath gap decays like `1/(4 beta)` at weak coupling. The proposed Schur-complement gap-persistence lemma is false with a sharp scalar repair.
4. Sharp finite-data no-go boundaries: trace data determine the mass gap only with a matching rank/dimension bound, and single-plaquette loop moments require `ceil((N+1)/2)` atoms; the even-cutoff next-winding range is exactly `[-(r+1)/r, +(r+1)/r]`. Both are model-class results and neither is a load-bearing bottleneck for actual Wilson.
5. A verified external triage showing that the newest finite-torus proof claim is conditional above coupling `0.3626` and cannot discharge `(UG-W)_sub`.

All actual 4D SU(2) Wilson existence, uniqueness, continuum-limit, mass-gap, and Clay statements remain **OPEN**.

## 1. Final verdict card

| Item | Adjudicated status | Decisive evidence | Open leaf |
|---|---|---|---|
| Constructive-QFT proof route | `PROVED-CONDITIONAL` repaired blueprint | Cutoff-scaling gap theorem, two lemmas, five killed weaker quantifiers, necessary nondegeneracy | `(SL)`, `(UG-W)_sub`, `(NT)` |
| Refutation of load-bearing bridge | `PROVED` local finite-torus no-go + local star certificate | 6 incident plaquettes, 15 six-link loops, coefficient `beta^2/8`; star cumulants and C4 threshold | global RG tail, continuum |
| Alternate formulations | `PROVED` model/local obstructions | Curvature spectrum thresholds, Schur B1 counterexample, Clebsch-Gordan counterexample, finite Z2 testbeds | continuum and non-canonical formulations |
| Adversarial audit | `PROVED` audit plus errata | Independent replications and reruns, all 0 failures | none after errata |
| Cross-framework synthesis | `PROVED` model-class boundaries | Sharp trace dimension and atom boundaries; even-cutoff range `(r+1)/r` | actual-Wilson estimate cut |
| Numerical finite-box exploration | `OPEN` (partial local data only) | Local curvature and local star cumulants only | finite-box transfer, toron |
| External proof triage | `PROVED` triage, no external proof accepted | Primary-source check of v5 README and Crossref record | five ranked attacks |
| Final verdict | `PROVED-CONDITIONAL` blueprint plus obstruction list | Synthesis of the above | actual Wilson / Clay `OPEN` |

## 2. Constructive-QFT chain

Let the finite-volume Wilson measure give a reflection-positive transfer operator `T` with normalized simple Perron eigenvalue 1, second eigenvalue `r_1`, and gap `gamma = -log r_1` at lattice spacing `a_N = 1/N`.

- Clustering lemma: `|omega(f tau_t g) - omega(f) omega(g)| <= ||f||_infty ||g||_infty r_1^t`.
- Laplace-gap lemma: exponential decay at rate `m` of diagonal temporal correlations forces no OS Hamiltonian spectrum in `(0, m)`.
- Cutoff-scaling gap theorem (repaired): if along a scaling sequence `(N_k,s_k)` one has scaling-limit convergence `(SL)`, a subsequential rescaled gap bound `(UG-W)_sub`: `liminf_k Delta_{N_k,s_k} >= c > 0` with `Delta_{N,s} = N gamma_{N,s}`, and nondegeneracy `(NT)`: nonzero limit variance for some local gauge-invariant observable, then the OS Hamiltonian has simple zero eigenvalue, no spectrum in `(0,c)`, and nonzero spectrum bottom at least `c`.

Constants: `c = 1/8192 = 2^-13 = 1.220703125e-4`; `delta = e^c - 1 = 1.2207776338377108e-4`; `a_* = log(1/delta) = 9.0108523115...`; `2c - 1/4097 = 1/16781312`; `eps_c = log(1 + delta^2) = 1.4902980201734588e-8`; `x_M = g^{-1}(1/4097) = 1.22047966213827e-4` with `g(X) = 2X - log(1 + (e^X - 1)^2)` and margin `2.2346286e-8`; `g'(1) = -0.3634576607 < 0` (g is increasing only on `[0, ln 2]`).

`(NT)` cannot be dropped: exact rational symmetric positive `2x2` transfer matrices with eigenvalues `1` and `r_N = (2N-1)/(2N+1)` have `Delta_N = N log((2N+1)/(2N-1))` in `(1, 2N/(2N-1)] -> 1` for every box, yet Perron vector `(N,1)/sqrt(N^2+1) -> (1,0)` converges to the trivial state with zero variance and zero Hamiltonian. A balanced Perron vector with the same spectrum gives a nontrivial limit with correlation `r_N^{jN} -> e^{-j}`. All-boxes uniformity is unnecessary; the subsequential bound suffices, and a diagonal/off-diagonal rational family shows it is strictly weaker. Evaluating at integer physical times `tau = j` removes the earlier time-continuity step.

A uniform one-box trace bound does not imply the gap bound. Explicit rational reflection-positive stochastic `2x2` transfer matrices satisfy `X_N(s) <= c = 1/8192` for every large box while `Delta_{N,s}` lies between `K_0/s` and `2(K_0+eps')/s` with `L_0 = c + c^2/2 + c^3/6 + c^4/24`, `K_0 = log(1/L_0) = 9.0108523115021573`, `0 < K_0 - a_* < 1e-17`, so the infimum of `Delta` is zero. A boundary family attains `X_N(s) = c` exactly with `Delta = a_*/s`.

Five weaker substitutes are killed by exact free-scalar and rational 2x2 transfer families:

1. Finite-box positive gap for each box (massless scalar gap `pi/s -> 0`).
2. Uniform lattice-unit gap (rational family with `gamma = log 2`, physical correlations `2^{-N tau} -> 0`, ultralocal continuum).
3. Fixed-beta strong-coupling uniform gap (wrong quantifier, not principal tuning).
4. One-box trace bound `X <= c` (supplies only `E_1 >= a_*/s`, decaying with box scale).
5. Trace-only transfer spectra (non-identifiable at dimension K+1).

The exact rational family `p_N = 1/(2N+1)` has `Delta_N = N log((2N+1)/(2N-1))` with `1 < Delta_N <= 2N/(2N-1) -> 1`, identifying the correct scaling window.

The binding actual-Wilson missing inputs are `(SL)` (scaling-limit convergence along a sequence), `(UG-W)_sub`: `liminf_k Delta_{N_k,s_k} >= c > 0` with `Delta_{N,s} = N gamma_{N,s}` along principal tuning `a_N = 1/N`, and `(NT)` (positive limit variance for some local gauge-invariant observable). No actual-Wilson counterexample to `(UG-W)_sub` exists.

## 3. Actual-Wilson single-link no-go

On a 4D periodic torus of side L >= 4, each link lies in `2(d-1) = 6` plaquettes. Each of the `C(6,2) = 15` unordered pairs produces a distinct reduced six-link loop avoiding the decimated link. At L = 4 there are 1536 plaquettes, 6 incident, 1530 remaining, and every remaining plaquette intersects a six-link loop in at most 2 edges.

For the actual Wilson weight `prod_p exp((beta/2) chi_{1/2}(U_p))`, integrating one link gives, in `log W_beta`, the leading contribution `x^2/2 = beta^2/8` per six-link loop (`x = beta/2`), with next single-pair coefficient `-x^4/6`. The Fourier projector onto a six-link fundamental matrix-coefficient mode vanishes on constants and on all remaining four-link plaquette characters, while it is nonzero on the six-link loop character.

Therefore for every sufficiently small nonzero beta the single-link marginal is not of single-plaquette Wilson form, even with arbitrary per-plaquette couplings. This is an actual finite-torus 4D SU(2) Wilson local theorem. It does not address continuum existence, thermodynamic limits, mass gaps, or general non-Wilson RG interactions.

At finite coupling, the central six-plaquette star kernel in canonical convention `w_beta = exp((beta/2) chi_{1/2})`, `x = beta/2`, has connected cumulants `C2 = 4x^2 - (100/3)x^4 + ...`, `C4 = -16x^4 + (640/3)x^6 - ...`, `C6 = 320x^6 - ...`. Certified rational intervals give `C2 > 0`, `C6 > 0` at beta = 1, 2, 4; `C4 < 0` at beta = 1 and `C4 > 0` at beta = 2, 4; the four-point cumulant changes sign at a root `x4 in [0.631582943, 0.631582944]`, canonical `beta4 in [1.263165886, 1.263165888]`. This is local finite-torus star-kernel data only.

A proposed Clebsch-Gordan triangle-contraction bridge (claiming SU(2) triangle convolution universally contracts one-plaquette spin marginals relative to U(1) summation) is false: exact rational counterexamples show failure of log-concavity preservation, strictly larger variance, and lower discrete curvature (curvature ratio 4 vs 2), with support-dependent sign flips. The nonlocal intertwiner lemma remains open. Separately, the raw single-link conditional density on an actual 4D torus has `Ric + Hess V = (2 + beta <g,s>)g` and sharp bound `2 - 6 beta`, threshold `beta = 1/3` for raw single-link Langevin dynamics.

## 4. Stochastic and optimization obstructions

On actual finite-volume 4D SU(2) Wilson with the canonical product bi-invariant metric, exact quaternion Hessian and Ricci calculus gives the linkwise bound `(Ric + Hess V_beta) >= (2 - 6 beta)` and this is attained. The exact linkwise threshold is `beta = 1/3`: for every `beta > 1/3`, including beta = 1 and the weak-coupling region, the pointwise Bakry-Emery condition `CD(rho, infinity)` fails for every `rho > 0`. A global correlated Hessian bound gives `Hess V_beta >= -30 beta`, so `CD(2 - 30 beta, infinity)` holds for `0 <= beta < 1/15`, with Poincare lower bound `2 - 30 beta` and log-Sobolev upper bound `2/(2 - 30 beta)`.

The full Hessian operator sharpens the obstruction at the fully frustrated Z2 background on even tori: with `S = beta sum_P cos(theta_P)` and Wilson weight `exp(S)`, the Bakry-Emery operator is `K = Ric - Hess S = 2I - beta M`, where `M = sum_P s_P s_P^T (x) I_3` diagonalizes by lattice Fourier/Hodge decomposition with scalar spectrum `lambda_k = 4 sum_mu sin^2(pi k_mu/L)`. The maximum `lambda_max = 16` occurs at the staggered momentum `(L/2,...,L/2)` with multiplicity 9 (three coexact modes times three colors), so the minimum of `K` is exactly `2 - 16 beta`. The negative eigenvector is divergence-free (gauge-horizontal), so the obstruction is not a gauge artifact. Pointwise `CD(rho, infinity)` fails for every `rho > 0` whenever `beta > 1/8`. At the ordered background all links equal the identity, `K = 2I + beta M >= 2I` is positive for every beta > 0. Pointwise curvature failure above 1/8 does not by itself refute integrated gauge-invariant log-Sobolev inequalities claimed up to beta < 3/16; that comparison remains an open test.

The conditional single-link heat-bath kernel in an arbitrary environment has exact spectrum `I_{2j+1}(2x)/I_1(2x)` with `x = beta|B|/2 in [0, 3 beta]` and gap `gamma(x) = 1 - I_2(2x)/I_1(2x)`. At an aligned environment `x = 3 beta`, `gamma(3 beta) = 1 - 3 beta/2 + 9 beta^3/4 - 81 beta^5/16 + ...` decreases strictly, with `gamma(1) = 0.2372739242508...`, `gamma(2) = 0.1221508714313...`, and `gamma(3 beta) = 1/(4 beta) + O(beta^-2) -> 0`. This is a frozen-environment local-dynamics ceiling, not the global random-scan gap. These are method-class obstructions to canonical-metric curvature routes, not a no-go for all stochastic localization or optimization approaches.

The proposed Schur-complement / Dirichlet-to-Neumann gap-persistence lemma is false: for every `epsilon in (0,1)` and `delta_S in (0,1]`, the infimum of the relative gap over admissible positive semidefinite blocks is exactly zero. In the scalar 2x2 block class the sharp minimum is `rho_min(c) = 2 sqrt(c(1+c)) - 2c`, attained iff `d = s(1+c)`; the claimed `(1-c)` bound holds in that class iff `c >= 1/3`. Wilson-specific cone and transfer lemmas remain open.

Finite Z2 testbeds: exact landscape enumeration on 2D tori and the 3D L=2 torus (48 states with barrier excess 2), and exact local single-link heat-bath gaps at `tanh(beta) = 1/2`: L=2 gap in `(0.07278, 0.07279981378)`, L=3 gap 0.0580684, versus single-plaquette 0.5. The single-plaquette benchmark is not volume-uniform.

## 5. Finite-data boundaries and consumer contract

Trace data: `p_1..p_K` determine the mass gap when at most K eigenvalues are nonzero. At dimension K+1 there exist two strictly positive rational symmetric matrices with equal `p_1..p_K` and different gaps. Explicit witnesses: K=1 trace 3, `Tr T^2 = 5` vs `13/2`, gaps `log 2` vs `log 5`; K=2 traces 14, 70 and `Tr T^3 = 368` vs `416`, gaps `log(6/5)` vs `log(7/4)`; K=3 `Tr T^4 = 25458` vs `24738`, gaps `log(3/2)` vs `log(11/10)`. The sharp minimal dimension is K+1; the Thue-Morse seed construction has dimension `2^K`, not `2^(K+1)`.

Loop moments: matching `W_1..W_N` on a single plaquette at zero coupling needs `r = ceil((N+1)/2)` atoms. At odd cutoff `N = 2r-1` the r-atom Gauss measure is the unique matching measure and its next mismatch is forced to `W_{2r} = -1`. At even cutoff `N = 2r-2`, the sharp range of the next winding is `[-(r+1)/r, +(r+1)/r]`, attained by Gauss-Radau measures; for r=2 the rational measure `(1/5)delta_2 + (4/5)delta_{-1/2}` matches `W_1=0, W_2=-1` and has `W_3 = 3/2`, larger than the Gauss mismatch 1 in magnitude. The trace escape hatch needs a matching dimension bound: m power traces determine the gap only when `rank <= m`; the pair with `p_1=6, p_2=14` and different gaps shows the `(K+1)`-th trace alone is insufficient. A 3-atom measure matches `W_1..W_5 = (0,-1,0,0,0)` and has `W_6 = -1`.

Both results are model-class no-go boundaries, not actual-Wilson bottlenecks. The scope-typed consumer contract gives:

- `E <=> (B_*(x))` for `x in [delta_10^max, x_*]`, with `D_* = 2/137`, `C_* = 1708/25`, `q_max = 3416/3425`, `delta_10^max = (25/1708)(3416/3425)^1024`, `x_* = 0.002711571818...` (root of `Phi_*(x) = 2/137`), `s_* = e^{x_*} - 1 = 0.002715251454...`.
- `(H1) + (H2)_diag` with uniform `C_A` and product `Gamma` implies `BP(n_k, varpi)` with `varpi = min(1/2, 1/C_A)/Gamma`. With local `BP`, Def.-44 diagonal limit and nontriviality, and uniform Z/AC regularity, the safe baseline continuum gap is `m_* = 16 varpi/(625 e^2 ell)`; the improved `m_*^imp = varpi/(16 e^2 ell)` requires `n_k -> infinity` (ratio 625/256).
- `E` is not mass gap; no implication between `E` and H2 is proved for actual Wilson; the S1_5 bound is strictly stronger than `E`.
- Six open leaves remain: E-route equivalence class, `(H2)_diag`, Def44, AC regularity, the existence stack, and the OS/Wightman extras. This campaign adds `(SL)`, `(UG-W)_sub`, `(NT)`, and the general-action RG tail.

## 6. External triage

The newest finite-torus proof claim (MIT repository at commit `3cd8b6b54b`; v4 DOI `10.20944/preprints202611.1282.v4`, CC-BY-4.0) states that its orbit bound is proved only up to coupling `0.3626` on the base box and that the first strip beyond is not proved. It is not an unconditional Clay proof and cannot discharge `(UG-W)_sub`. Source-locked triage records five ranked external attacks with pins, licences, and falsification criteria; it also records the external claim of gauge-invariant logarithmic Sobolev inequality up to beta < 3/16 (with constant `3 - 16 beta`) versus the all-functions range beta < 1/8, comparator ordering `3/16 > 9/56 > 1/8 > 195/1792 > 1/12`, and the exact Yi Yu endpoints `[0.262983..., 0.721947...]`. The 4D GF(2) plateau `2k1 - k2 = 3` is model-class, not SU(2) Wilson. A decimal erratum is recorded for the Yi Yu upper endpoint: the exact fraction gives `0.721947090...`, not `0.721948...`. No external material was copied.

## 7. Errata ledger

1. Trace-bootstrap construction dimension is `2^K` (K=1,2,3 -> 2,4,8), not `2^(K+1)`; conclusions survive.
2. Single-plaquette heat-bath brackets at 12 displayed decimals are rounded; outward brackets are `[0.566872573277, 0.566872573278]` and `[0.759806276129, 0.759806276130]`.
3. `g` is increasing only on `[0, ln 2]`, not `[0, 1]`; derivative at 1 is -0.3634576607. Main thresholds use only `x <= x_M < ln 2`.
4. The constructive gap theorem uses integer physical times `tau = j` to avoid any time-continuity clause; the earlier all-boxes hypothesis is replaced by the subsequential bound.
5. The star-fusion finite-beta coupling convention is corrected: canonical `x = beta/2`, not `beta_W = 4x`; the x-values replicate with corrected labels.
6. The external Yi Yu endpoint decimal is `0.721947090...`, not `0.721948...`.
7. A disconnected 20-digit transcription of `epsilon_c` from a binary double is replaced by the exact decimal `1.490298020173458819628...e-8`.
8. The display equality `x_* = 2/137` is false: `x_* = 0.002711571818314...` is the root of `Phi_*(x) = 2/137`; the rational certificate is an upper bound, not Phi itself.
9. A lower-bound note on gap quantifiers must use a uniform lattice-unit gap `gamma >= g` to force `e^{-g N tau}` decay; a uniform rescaled gap `Delta >= g` gives only `e^{-g tau}`.

## 8. Reproducibility and scope

The accompanying public check script is pure Python 3 standard library, deterministic, reads no files, and reports `SUMMARY PASS=38 FAIL=0`. It re-derives the Thue-Morse dimension and power sums, the K=2 trace pair and gap factor, exact Chebyshev loop moments and the even-cutoff r=2 witness, the threshold constants, `K_0` bracket, `x_M` bracket, `Phi_*` root bracket, curvature constants and L=2 multiplicities, incidence counts, consumer ratios, transfer-family variance, and the Schur scalar witness.

All accepted results are finite algebra, model-class, finite-torus local, or conditional statements. **Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, and the Clay problem remain OPEN.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
