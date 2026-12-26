# Consumer Dependency Map for the 4D SU(2) Yang-Mills Existence and Mass-Gap Program: Exact Constants and Named Open Hypotheses

## Scope verdict

This report maps the accepted results of the independent hostile-proof campaign onto the two principal consumer targets of the constructive 4D SU(2) Wilson program: the mass-gap/finite-volume route (Smith estimate E and its equivalents) and the block-averaging route (the One Cube split inequality H2 and its Poincare contraction chain), together with the constructive-existence targets. It proves no new analytic estimate for actual 4D SU(2) Wilson lattice gauge theory. Actual 4D SU(2) Wilson existence, uniqueness, the continuum limit, the mass gap and the Clay problem remain OPEN.

Labels used: PROVED (exact finite arithmetic or machine-checked dependency-graph invariants), PROVED-CONDITIONAL (conditional theorem given explicitly named open inputs), COUNTEREXAMPLE (explicit witness in the stated class), KILLED/CORRECTED/RETIRED/WITHDRAWN (shortcut-route register), OPEN (unproved for actual 4D SU(2) Wilson).

## 1. Consumer dependency map at a glance

A pure-stdlib exact-arithmetic script rebuilds the accepted constants and encodes an acyclic consumer dependency graph with 11 actual-Wilson targets, 33 named missing actual-Wilson hypotheses (27 inherited plus 6 new), and typed edges from every accepted result to its consumer node or target. All 11 targets and all 33 hypotheses are OPEN. No accepted result closes any actual-Wilson target. With all open hypotheses unavailable no target is derivable; with all hypotheses supplied every target has at least one complete route; no non-Wilson result has an unconditional edge to a Wilson target.

Targets: AW-BPloc, AW-Btun, AW-E, AW-E1, AW-Existence, AW-H1, AW-H2, AW-M2, AW-MassGap, AW-Wcoh, AW-alphaD.

### 1.1 Six new named missing hypotheses (all OPEN for actual 4D SU(2) Wilson)

| Hypothesis | Exact content | Source result |
|---|---|---|
| M-UGW | Volume-uniform rescaled Wilson transfer gap: -N log(lambda_1/lambda_0) = Delta_{N,s}(beta_N) >= c > 0 for all N >= N_0, s >= s_0 along principal tuning a_N = 1/N | Cutoff-scaling gap theorem |
| M-EOS | Existence/tightness of a subsequential continuum/thermodynamic reflection-positive limit state omega and OS reconstruction (E-OS) | Cutoff-scaling blueprint |
| M-NT | Nontriviality/nondegeneracy: some local gauge-invariant observable has Var_omega(f) > 0. A trivial delta limit with H = 0 satisfies the exponential-clustering bound vacuously; same-gap rational 2x2 transfer families whose Perron vector angle tends to 0 show finite-volume gap bounds do not prevent it | Flagged in a live report proof-lane claim (not yet a filed report) |
| M-RGgen | General-action 4D RG tracking all generated multi-loop and multi-trace couplings with global infinite-volume tail control | Single-link decimation no-go |
| M-Def44 | Existence and nontriviality (H != C Omega) of the Def.-44 diagonal continuum limit | Scope-typed consumer contract, six-leaf cut-set |
| M-ACreg | Uniform Z/AC regularity of observables | Scope-typed consumer contract, six-leaf cut-set |

Inherited named missing roots (27): M-BPloc, M-Beff, M-Btun, M-CFSN, M-CM, M-CTL, M-E1, M-E_seed, M-FB, M-H1, M-H2, M-I1, M-I2, M-L10, M-LiftToron, M-MassGap, M-O4c, M-OSrecon, M-SCW, M-SDPI, M-SI, M-SO, M-Trace, M-Uniq, M-W, M-Wcoh, M-alphaD.

### 1.2 Routes added by the hostile-proof campaign

| Target | Route | Named OPEN requirements |
|---|---|---|
| AW-Existence | Cutoff-scaling existence (E-OS)+(NT) | M-EOS, M-NT, M-OSrecon, M-Uniq |
| AW-MassGap | Cutoff-scaling gap blueprint (UG-W)+(E-OS)+(NT) | M-UGW, M-EOS, M-NT, M-OSrecon, M-Uniq |
| AW-MassGap | H2-contract continuum gap | M-H1, M-H2, M-Def44, M-ACreg, M-OSrecon, M-Uniq, M-MassGap |

Every route keeps at least one named OPEN actual-Wilson root. The mass-gap/finite-volume equivalence E <=> B_*(x) is a finite-volume reformulation only (same open leaf M-E_seed), never a "mass gap iff B_*" statement. E and H2 are not known to imply each other for actual Wilson.

### 1.3 Six-leaf open cut-set mapped onto named roots

| Consumer-contract leaf | Named dependency roots |
|---|---|
| E-leaf (E, B_*, FVC) | M-E_seed |
| (H2)_diag | M-H2 |
| Def.-44 diagonal limit | M-Def44 |
| Uniform Z/AC regularity | M-ACreg |
| Smith existence stack: (I1) OPE, (I2) increment birth, (SP)/UV transfer, literal L10 | M-CFSN, M-I1, M-I2, M-L10 |
| Smith OS/Wightman extras: E1 covariance/E4 clustering, stress tensor/OPE, reconstruction/nontriviality | M-E1, M-OSrecon, M-Uniq, M-NT |

Machine check: with only these leaf roots available, AW-MassGap, AW-Existence and AW-E are not derivable; closing (H2)_diag derives AW-H2 only (AW-E1 is itself part of the OS/Wightman leaf target).

## 2. Accepted results, consumer dispositions, exact constants, missing hypotheses

### 2.1 Cutoff-scaling gap theorem (abstract conditional theorem plus model-class counterexamples)

Disposition: candidate-conditional consumer node feeding AW-MassGap and AW-Existence with (UG-W)+(E-OS)+(NT); five shortcut routes killed.

What is proved: for any reflection-positive positivity-improving transfer family with normalized simple Perron eigenvalue 1, lattice spacing a_N = 1/N and rescaled gap Delta_{N,s} = N gamma_{N,s}, a uniform lower bound Delta_{N,s} >= c together with a reflection-positive OS limit state gives mass gap >= c (abstract). Exact finite-volume clustering constant ||f||_infty ||g||_infty. Five quantifier shortcuts are separated by exact free-scalar or rational-transfer witnesses.

Exact constants:
- c = 1/8192 = 2^-13 = 1.220703125e-4; 2c = 1/4096 > 1/4097, excess 1/16781312.
- delta = e^c - 1 = 1.22077763383771...e-4; a_* = log(1/delta) = 9.0108523115...; eps_c = log(1+delta^2) = 1.490298020...e-8.
- g(X) = 2X - log(1+(e^X-1)^2) has g'(1) < 0 (strictly increasing only on [0, ln 2]).
- One-box trace bound X <= c gives only E_1 >= a_*/s, which decays to 0 as s grows.
- Rational scaling family p_N = 1/(2N+1): gamma_N = log((2N+1)/(2N-1)), 1 < Delta_N <= 2N/(2N-1) -> 1 for all N; Delta_100 in (1, 1.00503).

Missing actual-Wilson hypotheses: M-UGW, M-EOS, M-NT, plus M-OSrecon and M-Uniq for the target clauses. Actual (UG-W) is OPEN.

### 2.2 Single-link decimation no-go (actual finite-torus local theorem)

Disposition: kills the shortcut "4D single-link Wilson-closure RG step"; typed separates edge to AW-E requiring M-RGgen; adds M-RGgen. No base route to AW-E uses single-link Wilson closure, so no existing valid route is removed, and general-action constructive RG is not refuted.

What is proved: for the actual 4D SU(2) Wilson weight on any periodic torus L >= 4, at 0 < |beta| < epsilon, the exact single-link marginal is not of single-plaquette Wilson form, even with arbitrary per-plaquette couplings. The order-beta^2 obstruction is explicit.

Exact constants:
- d = 4: each link lies in n = 2(d-1) = 6 plaquettes; there are C(6,2) = 15 unordered pairs, each generating a distinct six-link loop gamma = B_p B_q^{-1}.
- x = beta/2; c_0 = 1 + x^2/2 + x^4/12 + ..., c_{1/2} = x + x^3/3 + x^5/24 + ..., c_1 = x^2/2 + x^4/8 + ...; fusion sum_j c_j(x)^2 = c_0(2x) through degree 12.
- Per-loop coefficient (c_{1/2}/c_0)^2 / 2 = x^2/2 - x^4/6 + O(x^6) = beta^2/8 + O(beta^4).
- L = 4: 1536 plaquettes, 6 incident, 15 pair loops, 1530 remaining; each loop has 6 distinct links, avoids the decimated link, and every remaining plaquette meets any loop in at most 2 links (misses at least 4).
- Trace monomial counts: 64 in tr(M_1...M_6), 16 in tr(M_1...M_4); nonvanishing Fourier mode Phi_gamma(log W_beta) begins at beta^2/8.
- Scope: local finite-torus theorem, not a continuum, thermodynamic-limit, mass-gap or Clay result.

Missing actual-Wilson hypotheses: M-RGgen (general-action RG with multi-loop/multi-trace couplings and global tail control), M-E_seed.

### 2.3 Sharp finite-data boundaries (model-class)

Disposition: isolated model node; no Wilson edge; corrects two proposed "common bottlenecks".

Exact constants:
- Theorem A: trace moments p_1..p_K determine the gap uniquely when at most K eigenvalues are nonzero, and dimension K+1 is necessary and sufficient otherwise (not 2^(K+1)). K = 1: Tr = 3; Tr^2 = 5 vs 13/2; spectra {1,2} vs {1/2,5/2}; gaps log 2 vs log 5. K = 2: Tr = 6, Tr^2 = 14 both; Tr^3 = 36 vs 11988/343, difference 360/343; gaps log(3/2) vs log(19/17); rational orthogonal H^T H = I. K = 3: Tr = 26, 234, 2366; Tr^4 = 25458 vs 24738, difference 720; gaps log(3/2) vs log(11/10).
- Theorem B: r_N = ceil((N+1)/2) atoms are necessary and sufficient to match W_1..W_N. The r-point Gauss measure matches W_1..W_{2r-1} and differs at W_{2r} by exactly -1. Minimal 3-atom witness nu_3 = (1/4)(delta_{sqrt2} + delta_{-sqrt2}) + (1/2) delta_0 gives W_1..W_5 = 0,-1,0,0,0 and W_6 = -1 vs Haar 0; the 4-atom seed gives W_6 = +1/2. All moments determine Haar uniquely on [-2,2].
- Escape hatches: a priori bound d <= K or the (K+1)-th trace; full moment sequence or one further loop. Model-class only; not actual-Wilson no-go theorems.

### 2.4 Scope-typed consumer contract (interface plus audit)

Disposition: candidate-conditional interface nodes into AW-E, AW-BPloc, AW-MassGap; audit node for the six-leaf cut-set; three errata routes killed/corrected.

Exact constants:
- D_* = 2/137; C_* = 1708/25; q_max = C_* D_* = 3416/3425 < 1; log(3425/3416) in (0.002631195, 0.002631196).
- delta_10^max = (25/1708)(3416/3425)^1024 in (9.892662648e-4, 9.892662649e-4); delta_11^max = (25/1708)(3416/3425)^2048 in (6.68612137e-5, 6.68612138e-5); delta_11^max < 1/8192 < 1/4097 < delta_10^max < 13/5000 < x_*; delta_9^max > x_*.
- Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2); Phi_*(1/8192) = 2.794...e-5 < 2/137; unique root bracket 271157/10^8 < x_* < 271158/10^8; s_* = e^{x_*} - 1 in (0.00271524, 0.00271527).
- Rational alternative x_0 = 13/5000 = 0.0026, s_0 in (0.0026033829, 0.00260338294), with all-rational certificate Phi_*(x_0) <= 4510755686051960411795948830 / 315434892055266535668205698961 < 2/137.
- H2 constants: varpi = min(1/2, 1/C_A)/Gamma; baseline m_* = 16 varpi/(625 e^2 ell); improved m_*^imp = varpi/(16 e^2 ell) only if n_k -> infinity; ratio 256/625 = 0.4096, factor 625/256 = 2.44140625.
- Flux: q_* = f^{-1}(1/548) in (0.0009132425, 0.0009132426) for f(t) = 2 log(1+t) - log(1+t^2); generic gap log(1/q_*) in (6.998, 6.999); orbit-3 log(3/q_*) = 8.097121...; sevenfold log(7/q_*) = 8.944419....
- S1_5 counterexample: eta_* = e^{1/2055} - 1 in (4.867364226e-4, 4.867364227e-4); s_5 = eta_*^(1/32) in (0.7879123, 0.7879125); D = 15[2 log(1+eta_*) - log(1+eta_*^2/2)] = 0.01459676... < 2/137 (E true) while theta(l0/32)/s_5 = 2^(31/32) > 1.9 (S1_5 false).
- Thresholds: x_M = g^{-1}(1/4097) in (1.2204796e-4, 1.2204797e-4), below ln 2; eps_c = 1.49029802017e-8.
- Model trace pair: spectra {0,3,5,6} vs {1,2,4,7}; Tr = 14, Tr^2 = 70 both; Tr^3 = 368 vs 416; gaps log(6/5) = 0.182321... vs log(7/4) = 0.559615....

Missing actual-Wilson hypotheses: M-E_seed for the E-equivalence class; M-H1, M-H2 for BP_loc; M-Def44, M-ACreg, M-OSrecon, M-Uniq, M-MassGap for the continuum gap; the six-leaf cut-set above.

### 2.5 Model-class moonshot seed (isolated)

Exact model-class theorems: trace-only transfer-matrix bootstrap non-identifiability (K=2 positive rational 4x4 pair with spectra {0,3,5,6} vs {1,2,4,7}: Tr = 14, Tr^2 = 70 both, Tr^3 = 368 vs 416, gaps log(6/5) and log(7/4)); 2D SU(2) two-plaquette decimation non-closure with adjoint mismatch first at -x^4/24; single-plaquette loop-moment measure matching five windings and failing the sixth by +1/2; single-plaquette central heat-bath gap (quoted from the seed certificate; not re-derived here). None is an actual 4D SU(2) Wilson estimate; the node is isolated with no edge to any target.

## 3. Killed or corrected shortcut routes

| ID | Claim | Verdict | Exact witness |
|---|---|---|---|
| KR-385-Q1 | finite-box gap for every box implies volume-uniform gap | KILLED | free massless scalar on a spatial torus: Delta_s = pi/s > 0 each box, inf_s Delta_s = 0 |
| KR-385-Q2 | N-uniform or beta-uniform lattice-unit gap implies finite nonzero continuum mass | KILLED | T_N = [[3/4,1/4],[1/4,3/4]]: gamma = log 2, Delta_N = N log 2 -> infinity, correlations 2^(-N tau) -> 0 (ultralocal) |
| KR-385-Q3 | fixed-beta strong-coupling uniform gap implies principal-tuning (UG-W) | KILLED | beta_N changes along a_N = 1/N; a beta-uniform g_0 > 0 gives Delta >= N g_0 -> infinity, ultralocal by Q2 |
| KR-385-Q4 | one-box trace bound X <= c implies mass gap | KILLED | gives only E_1 >= a_*/s, which tends to 0 as s grows; not volume-uniform |
| KR-385-Q5 | wrong scaling (lattice gap bounded independently of N) | KILLED | required gamma ~ c/N; rational family p_N = 1/(2N+1), Delta_N in (1, 2N/(2N-1)] -> 1 |
| KR-386 | 4D single-link Wilson-closure RG step: log W_beta = C(beta) + sum b_P(beta) chi_{1/2}(U_P) | KILLED | 15 six-link pair loops with coefficient beta^2/8; Fourier mode misses every remaining plaquette; L >= 4, 0 < |beta| < eps |
| KR-394-A | trace-moment non-identifiability needs exponential dimension 2^(K+1) and is the common bottleneck | CORRECTED | dimension K+1 is necessary and sufficient; escape d <= K or trace K+1; model-class only |
| KR-394-B | 4-atom loop measure minimal; finite loop moments a structural barrier | CORRECTED | r_N = ceil((N+1)/2) minimal; Gauss witness fails W_{2r} by exactly -1; all moments determine Haar uniquely |
| KR-396-O1 | universal factor-7 flux gap 8.9435/8.9444 | WITHDRAWN | generic log(1/q_*) in (6.998, 6.999); orbit-3 8.097121...; sevenfold 8.944419... only if actual minimum degeneracy is 7 |
| KR-396-O2 | S1_5 is weakest/equivalent single-time target for E | RETIRED | two-mode spectrum: E true (D = 0.01459676 < 2/137) while theta(l0/32)/s_5 = 2^(31/32) > 1.9 (S1_5 false) |
| KR-396-O4 | improved H2 gap m_*^imp = varpi/(16 e^2 ell) without n_k -> infinity | CORRECTED | baseline m_* = 16 varpi/(625 e^2 ell) always; improved only if n_k -> infinity; ratio 256/625 |

No killed or corrected item is used as a requirement of any active route (machine-checked).

## 4. Reproducibility and machine checks

The accompanying internal check script is deterministic pure Python 3 standard library: exact fractions and outward-rounded rational interval arithmetic for exp/log, no file reads, no network. It passes 77 checks with 0 failures:
- 61 checks re-derive every constant in Sections 1-2 (including an independent enumeration of the L=4 four-dimensional torus star: 1536 plaquettes, 6 incident plaquettes, 15 distinct six-link loops, 1530 remaining plaquettes, maximum loop/plaquette overlap 2 links; exact rational power-series fusion through degree 12; the trace pairs with rational orthogonal conjugation; Chebyshev loop moments).
- 16 checks verify the dependency-graph invariants: 55/55 nodes topologically visited (acyclic); every route requirement is a named OPEN actual-Wilson root; 11 targets, 27 base plus 6 new roots; no Wilson target or root is a proved/certified result; zero-root and all-root reachability; six-leaf cut-set blocks AW-MassGap, AW-Existence and AW-E; every non-Wilson edge into a Wilson target is typed and lists a nonempty missing-root set; all six new roots are attached; no killed route is used; every accepted result has a consumer disposition.

## 5. Scope, errata and credits

- Actual 4D SU(2) Wilson existence, uniqueness, the continuum limit, the mass gap and the Clay problem remain OPEN. No accepted result mapped here is a continuum or mass-gap theorem for actual 4D SU(2) Wilson.
- Snapshot note: the live follow-up wave had no filed reports in this campaign at the time of writing; proof-lane and red-team activity existed only as claims, working scripts and clean-rerun logs and carries zero weight in the dependency map.
- Consumer errata: factor-7 flux gap withdrawn; S1_5 retired; improved H2 gap constant requires n_k -> infinity; g is increasing only on [0, ln 2] (all uses at x_M far below ln 2); E <=> B_* is finite-volume only.
- Credits: internal companion reports of this workspace (consumer dependency map, scope-typed consumer contract, cutoff-scaling gap theorem, single-link decimation no-go, sharp finite-data boundaries, model-class moonshot seed, final synthesis). No external material is copied.

Final label ledger: PROVED (exact finite arithmetic and dependency-graph invariants); PROVED-CONDITIONAL (consumer interfaces); COUNTEREXAMPLE (model, free-field and local finite-torus classes only); OPEN (all actual-Wilson targets, all 33 named hypotheses, Clay).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
