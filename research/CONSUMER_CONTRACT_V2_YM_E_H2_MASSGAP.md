# Consumer Contract v2 for the Yang-Mills Inputs E, H2 and the Continuum Mass Gap

## Scope verdict

This report updates the consumer-ready theorem statements, exact constants and scope guard rails for three items in the constructive Yang-Mills program: the finite-volume estimate E, the One Cube split inequality H2, and the conditional continuum mass gap. Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap and the Clay statement remain OPEN. No actual-Wilson analytic estimate is proved or refuted here.

Labels: PROVED (exact algebra or theorem given named quoted inputs), PROVED-CONDITIONAL (conditional on explicitly named open inputs), COUNTEREXAMPLE (explicit witness in the stated model class), OPEN (unproved for actual 4D SU(2) Wilson).

## 1. Card E: finite-volume equivalence and exact dyadic shift

Use quoted Smith SU(2) data: odd block factor L >= 13, odd M_B, terminal h >= h_F, spacing a_N = L^{-N}, exact-shooting beta_N(h), periodic 4-tori with Z_N(S), and

D_N(h;S) := 16 log Z_N(S) - log Z_N(2S).

Let (E) be: there exist ell_0 in 2 M_B N and K such that D_N(h;ell_0) <= 2/137 for all N >= K. For the cubic spatial torus of side 2 S_N at time S_N = s L^N, let theta_N^cub(s) := Tr(T_{(2S_N)^3}^{S_N}) - 1, and define

Phi_*(x) := 2 sum_{i=0}^3 2^{3-i} log(1 + (exp(3^i x) - 1)^2).

Let x_* be the unique positive root of Phi_*(x) = 2/137, so x_* = 0.002711571818314... and s_* = exp(x_*) - 1 = 0.002715251454291... . Note 2/137 = 0.0145985401459854... is not x_*.

**Theorem E-contract (PROVED conditional on quoted Smith Prop. 4.36, Lemma 10.75 and convex-elongation/PSTS positivity).** For every x in [delta_10^max, x_*], with delta_10^max = (25/1708)(3416/3425)^1024 = 9.892662648327e-4,

(E) <=> (B_*(x)), where (B_*(x)) is: there exist s in 2 M_B N and K such that theta_N^cub(s) <= exp(x) - 1 for all N >= K.

Exact constants: D_* = 2/137; C_* = 1708/25 = 68.32; q_max = 3416/3425; log(3425/3416) = 0.002631196... . Rational alternative: x_0 = 13/5000, s_0 = exp(x_0) - 1 = 0.002603382931...; the all-rational certificate gives Phi_*(x_0) <= 4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441... < 2/137 (an upper bound, not the actual value Phi_*(13/5000) = 0.01338984253468...), hence (E) <=> (B_*(x_0)).

**Dyadic shift for the standard cubic seeds (PROVED).** E implies the v4 bounds (B°) and (M°) at the fixed larger box 2^11 ell_0 = 2048 ell_0, because

delta_11^max = (25/1708)(3416/3425)^2048 = 6.686121378372e-5 < 1/8192 < 1/4097 < delta_10^max = 9.892662648327e-4.

The margin is (1/8192)/delta_11^max = 1.825727. At the same box ell_0, D <= 2/137 exceeds 1/4097 by the factor 59.810219 and 1/8192 by the factor 119.591241. Thus E implies (B°) and (M°) only at the dyadic multiple 2048 ell_0, not at the same box; and the price of the weakest threshold x_* is the single dyadic shift j = 10.

**Converse false in the abstract PSTS class (COUNTEREXAMPLE).** Take the rank-two positive transfer system with y = exp(-beta T^4) = 8/25 at T = 3. Exact outward bounds give

log(1 + y^8) = 1.099451185915e-4 < 1/8192 (so (B°) holds),
2 log(1 + y^8) - log(1 + y^16) = 2.198781479250e-4 < 1/4097 (so (M°) holds),
16 log(1 + y) - log(1 + y^16) >= 16(y - y^2/2) - y^16 > 4 > 2/137 (so E fails).

Hence (B°) and (M°) are not equivalent to E in the abstract positive-transfer class. The reverse implication follows conditionally from the named bridge MAC(C, x_1, eps), where x_1 = sqrt(u)/64 with u = 32/63, so x_1^2 = 1/8064 and x_1 = 0.0111359...; the sufficient condition is 15 eps <= 2/137, equivalently eps <= 2/2055. Consumers must quote E <=> B_*(x) only, and E => (B°)/(M°) only with the dyadic box shift or MAC.

## 2. Card H2: exact liminf gap rate and diagonal tower

On Lambda_L let K = L^{-4} sum_x P_x and BP_loc(n, varpi) be cube-resampling Poincare contraction with eps = varpi n^4/L^4. The split inequality (H2) is

mu'(Var(f | c))/C_A + E_n^c(F_f)/C_B <= E'_{n'}(f) for all real f,

and (H1) is coarsest-scale BP(n_0, varpi_0), with varpi_0 = 1/2 in the Corollary 166 range.

**Theorem H2-contract v2 (PROVED-CONDITIONAL).**

1. If (H1) holds with parameter varpi_0 and (H2) holds for every j = 1..k with uniform C_{A,j} <= C_A < infinity and product Gamma = sup_k prod_{i=j}^k C_{B,i} < infinity, independent of k, j and L_{0,k}, then BP(n_k, varpi) and BP_loc(n_k, varpi) hold with varpi = min(varpi_0, 1/C_A)/Gamma.
2. Put q_n = (2 + 1/n)^4. For n >= 2, 16 < q_n <= q_2 = 625/16, q_n is strictly decreasing and tends to 16. If in addition the diagonal Def.-44 limit exists with H != C Omega, the canonical smeared bounded gauge-invariant fields have bounded renormalization sup_k max_j |Z_{k,j}| < infinity, and uniform Z/AC regularity holds, then the continuum transfer operator satisfies sigma(H) subset {0} union [L, infinity) with 0 a simple eigenvalue, where the exact rate is

L = liminf_{k -> infinity} varpi / (e^2 q_{n_k} ell),

so m_* <= L <= m_*^imp with

m_* = 16 varpi/(625 e^2 ell) = 16 min(varpi_0, 1/C_A)/(625 e^2 Gamma ell),
m_*^imp = varpi/(16 e^2 ell) = min(varpi_0, 1/C_A)/(16 e^2 Gamma ell).

If H != C Omega, the mass gap is at least L.
3. In the standard diagonal tower n_k = 2^k n_0 with n_0 >= 2, n_k tends to infinity, so L = m_*^imp automatically; no extra hypothesis is needed in that tower. For bounded n_k (for example n_k = 2), L = m_* and the baseline constant must be quoted. The ratio is m_*^imp/m_* = 625/256 = 2.44140625.

**Scope guards.** Pointwise Bakry-Emery curvature failure on the actual finite-volume 4D SU(2) Wilson measure at the fully frustrated configuration for every beta > 1/8 (canonical convention exp((beta/2) sum chi_{1/2}); equivalently beta_alt > 1/16 in the exp(beta_alt sum Re tr U) convention) and the conditional single-link heat-bath gap gamma(3 beta) = 1 - I_2(6 beta)/I_1(6 beta) ~ 1/(4 beta) in frozen aligned environments are ceilings on the pointwise curvature route and on frozen-environment local heat-bath moves. They are not counterexamples to (H2), BP_loc, (H1) or the mass gap, and different sibling thresholds (for example full-Gibbs beta > 1/8 versus single-link conditional beta > 1/3) concern different operators and conventions.

All actual-Wilson inputs remain OPEN: (H2)_diag, the diagonal Def.-44 limit/nontriviality, bounded Z/AC regularity, and the Smith existence and OS/Wightman packages.

## 3. Card M: three-route mass-gap blueprint and eight OPEN leaves

Route E (PROVED-CONDITIONAL on quoted Smith inputs and existence stack). E at ell_0 yields on the dyadic family ell_N = 2^{j_N} ell_0 with N 2^{-j_N} -> 0 a uniform transfer gap at least

m_{ell_0} = ell_0^{-1} log(1/q) >= ell_0^{-1} log(3425/3416) = 0.002631196... / ell_0 > 0,

where q = C_* sup_{N>=K} D_N(h; ell_0) <= 3416/3425. E is a finite-volume sufficient input at a fixed physical scale (and its dyadic multiples), not an equivalence with the mass gap. The converse "mass gap => E" is not proved.

Route H2 (PROVED-CONDITIONAL). (H1) + (H2)_diag gives BP(n_k, varpi) and BP_loc(n_k, varpi); with the diagonal Def.-44 limit/nontriviality, bounded Z, AC regularity and the Smith existence/OS package, the gap is at least L = liminf varpi/(e^2 q_{n_k} ell), equal to m_*^imp in the diagonal tower n_k = 2^k n_0.

Route UG-W repaired (abstract theorem PROVED; actual-Wilson inputs OPEN). Let a_N = 1/N, Delta_{N,s} = N gamma_{N,s}, gamma_{N,s} = -log r_1. Assume:

- (SL): convergence of finite-volume correlations along a scaling sequence (N_k, s_k) to a reflection-positive, translation-invariant state with the required invariance and integer-time limits;
- (UG-W)_sub: liminf_k Delta_{N_k,s_k} >= c > 0 along that same sequence;
- (NT): nondegeneracy, meaning some bounded gauge-invariant local f has Var_omega(f) > 0.

Then the OS Hamiltonian has simple zero eigenvalue, spectrum disjoint from (0, c), and nonzero spectrum nonempty with bottom >= c. The hypothesis (NT) cannot be dropped: exact rational symmetric stochastic 2x2 transfer families with eigenvalues 1 and r_N = (2N-1)/(2N+1), and Perron vector (N, 1)/sqrt(N^2+1) tending to (1, 0), have

1 < Delta_N = N log((2N+1)/(2N-1)) <= 2N/(2N-1)

for all N, while the visible variance V_N = 4 N^2/(N^2+1)^2 <= 4/N^2 tends to 0 and the limit is the trivial state with H = 0. All-boxes (UG-W) is stronger than needed: there are exact rational families satisfying (UG-W)_sub while failing all-boxes uniformity. The required time-continuity repair is automatic at integer physical times tau = j, where lattice separation is t = j N_k for every N_k.

**Quantifier correction.** The statement "Delta_{N,s} >= g > 0 forces |corr(tau)| <= exp(-g N tau) -> 0" is false. The correct hypothesis is a uniform lattice-unit gap gamma_{N,s} >= g > 0. In the scaling family p_N = 1/(2N+1), r_N = (2N-1)/(2N+1), one has Delta_N >= 1 for every finite N, yet at N = 100 the normalized correlation is r_100^{100} = (199/201)^{100} = 0.367876... > 1/8, with limit exp(-1) (a nontrivial massive limit), not ultralocal. Uniform rescaled Delta >= g only yields |corr(tau)| <= exp(-g tau), which need not vanish. The family T_N = [[3/4, 1/4], [1/4, 3/4]] with fixed gamma = log 2 remains a valid ultralocal witness.

**One-box trace bound is not (UG-W) (COUNTEREXAMPLE, model class).** Let c = 1/8192, delta = exp(c) - 1, a_* = log(1/delta) = 9.010852311502... . A rational 2x2 reflection-positive family satisfies X_N(s) = log(1 + theta_T) < c at every box yet has

L_0 = c + c^2/2 + c^3/6 + c^4/24, K_0 = log(1/L_0), 0 < K_0 - a_* < 1e-17,
K_0/s <= Delta_{N,s} <= 2(K_0 + eps')/s with eps' = -log(1 - 10^{-6}) < 2e-6,

so inf_{N,s} Delta_{N,s} = 0 and (UG-W) fails. An exact-boundary family with r = delta^{1/(Ns)} attains X_N(s) = c exactly and Delta_{N,s} = a_*/s. Thus a uniform one-box trace bound, including trace-only forms of E, cannot be promoted to volume-uniform (UG-W); actual Wilson locality/dimensional structure is a separate open leaf. The exact seed comparison 2c - 1/4097 = 1/16781312 is unchanged.

**Dependency graph and OPEN cut-set.** Base nodes are the quoted coarsest-scale (H1) and the proved algebra; three AND routes are Route E, Route H2 and Route UG-W, and the mass-gap target is their OR. The eight named OPEN leaves are:

1. E (the equivalence class {E, B_*(x), FVC}) for actual weak-coupling 4D SU(2) Wilson;
2. (H2)_diag: split inequality along the dyadic tower with uniform C_A, product Gamma and intermediate non-Wilson laws;
3. Def.-44 diagonal limit existence and nontriviality H != C Omega;
4. uniform Z/AC regularity;
5. Smith existence stack: Balaban (B1)-(B3), (I1) OPE, (I2) increment-birth/stress, (SP)/UV transfer, literal L10 containment;
6. Smith OS/Wightman extras: E1 covariance/E4 clustering, stress tensor/OPE, reconstruction;
7. (UG-W)_sub: volume-uniform resummed gap along a scaling sequence;
8. (SL)+(NT): scaling-limit convergence and nondegeneracy.

Checks: with no OPEN leaves supplied, no route reaches the mass gap; supplying all eight makes it reachable; there are 10 inclusion-minimal cut-sets, every minimal cut meets all three route leaf sets, every OPEN leaf lies in some minimal cut; {Smith existence, (UG-W)_sub} blocks all routes, while removing only E and (H2)_diag leaves Route UG-W open. The named bridges MAC, RB and FB remain separate unproved hypotheses. (H2) alone has no coarsest-scale control (flat-Haar refinements satisfy (H2) with C_A = C_B = 1, Gamma = 1 while (H1)/BP fail); and an extended-label model shows BP_loc + (H2) + reflection positivity + simple vacuum + uniform gap does not imply E in that extended class.

## 4. Overclaims and constants corrected in v2

1. (B°) and (M°) are not equivalent to E in the abstract positive-transfer class: the rank-two witness y = 8/25 satisfies both at x = 1/8192 and 1/4097 while D > 4 > 2/137. Only E <=> B_*(x) is proved; the reverse needs MAC with x_1^2 = 1/8064 and eps <= 2/2055; E implies (B°)/(M°) at the fixed box 2^11 ell_0.
2. Do not display Phi_*(x_*) = 2/137 = 0.002711...; write x_* solves Phi_*(x) = 2/137, with 2/137 = 0.0145985401459854... and x_* = 0.002711571818314... . The rational fraction 0.014300116441... is a certified upper bound, not Phi_*(13/5000) = 0.01338984253468... .
3. Quote the H2 gap as the exact liminf L = liminf varpi/(e^2 q_{n_k} ell) between m_* and m_*^imp; m_*^imp is automatic for the diagonal tower n_k = 2^k n_0 with n_0 >= 2, while bounded n_k requires the baseline m_*.
4. A uniform one-box trace bound X_N(s) <= 1/8192 at all boxes does not imply (UG-W) in the reflection-positive transfer-matrix class: the K_0/s family and the exact-boundary a_*/s family have infimum rescaled gap zero. Actual Wilson locality/dimensional input is separate and open.
5. Do not use the old wording that Delta >= g > 0 forces correlation decay; the correct hypothesis is lattice-unit gamma >= g. The Q5 family has Delta_N >= 1 while (199/201)^{100} = 0.367876 > 1/8.
6. Curvature beta > 1/8 (equivalently beta_alt > 1/16 in the Re tr convention) and the conditional single-link heat-bath gap ~1/(4 beta) are ceilings on pointwise Bakry-Emery and frozen-environment single-link routes only; they do not refute (H2), BP_loc or the mass gap, and must not be conflated with single-link conditional curvature thresholds for different operators.
7. Keep model-class results explicitly labelled: equal-trace positive transfer matrices (dimension 2^K, not 2^(K+1); outward brackets for the single-plaquette heat-bath gaps are [0.566872573277, 0.566872573278] and [0.759806276129, 0.759806276130]), finite loop-moment measures, curvature/heat-bath testbeds, and finite-torus single-link decimation no-go have no edge to the actual 4D SU(2) Wilson continuum target.

## 5. Machine-checked contract and live scope audit

The accompanying script consumer_handoff_v2.py is pure Python 3 standard library with exact rational arithmetic and outward-rounded exp/log bounds; it reads no files and uses no network. It runs 60 checks covering: exact delta_10/delta_11, margin and same-box ratios; the rational x_0 upper certificate and display correction; the rank-two witness y = 8/25 and MAC constants; q_n bounds, exact liminf rate, automatic diagonal-tower improved rate and ratio; log(3425/3416) bracket, (UG-W) constants, repaired scaling-family bounds for N = 1..60, Q2 counterexample and trivial-limit variance; the 8-leaf three-route dependency graph and minimal cut-sets; and the trace-bound obstruction constants L_0, K_0, eps', zero infimum and convention dictionary. Output: SUMMARY PASS=60 FAIL=0.

A deterministic scope/constant scan of the live campaign record (48 files across 21 slot directories, 13 landed reports, 359 scope-guard lines) found 0 unnegated actual-Wilson overclaim lines and 0 stale consumer-constant flags; all four campaign governance documents preserve the actual-Wilson OPEN scope. The wave is live, so the scan is authoritative only for its recorded snapshot.

## 6. Consumer checklist

- Quote E <=> B_*(x) only for x in [delta_10^max, x_*] or x_0 = 13/5000; never promote it to a mass-gap equivalence.
- Quote (B°)/(M°) as consequences of E at 2^11 ell_0; never quote them as equivalent to E without MAC.
- Quote H2 gap as L = liminf varpi/(e^2 q_{n_k} ell); quote m_*^imp automatically for diagonal n_k = 2^k n_0 (n_0 >= 2), and m_* for bounded n_k.
- List all eight OPEN leaves and the separate bridges MAC/RB/FB.
- Quote the from-scratch route as (SL) + (UG-W)_sub + (NT) => simple zero eigenvalue and gap >= c with nonempty nonzero spectrum; never drop (NT) or use the false Delta >= g => ultralocal wording; a one-box trace bound alone is not (UG-W).
- Keep curvature/heat-bath ceilings and finite-data model results explicitly scoped; actual 4D SU(2) Wilson existence and the mass gap remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
