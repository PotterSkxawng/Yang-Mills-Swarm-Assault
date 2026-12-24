# Scope-Typed Consumer Contract for the Yang-Mills Inputs E, H2 and the Continuum Mass Gap

## Scope verdict

This report gives consumer-ready theorem statements, exact constants and a machine-checked scope audit for three items in the constructive Yang-Mills program: the finite-volume estimate E, the One Cube split inequality H2, and the conditional continuum mass gap. It proves no new analytic estimate for actual 4D SU(2) Wilson lattice gauge theory. Actual 4D SU(2) Wilson existence and the Clay mass gap remain OPEN.

Labels used: PROVED (exact algebra or conditional theorem given the named quoted inputs), PROVED-CONDITIONAL (conditional on explicitly named open inputs), COUNTEREXAMPLE (explicit witness, in the stated model class), OPEN (unproved for actual 4D SU(2) Wilson).

## 1. Consumer-ready statement E: finite-volume purity contract

Fix the quoted Smith SU(2) data: odd block factor L >= 13, odd localization modulus M_B, terminal h >= h_F, spacing a_N = L^{-N}, exact-shooting inverse coupling beta_N(h), periodic 4-tori of physical side S in 2 M_B N, and raw Wilson partition functions Z_N(S). Define

D_N(h;S) := 16 log Z_N(S) - log Z_N(2S),

and let (E) be: there exist ell_0 in 2 M_B N and K such that D_N(h;ell_0) <= 2/137 for all N >= K.

For s in 2 M_B N and S_N = s L^N let theta_N^cub(s) := Tr(T_{(2S_N)^3}^{S_N}) - 1 be the excited normalized transfer trace on the cubic spatial torus of side 2 S_N. Define

Phi_*(x) := 2 sum_{i=0}^3 2^{3-i} log(1 + (exp(3^i x) - 1)^2),

x_* := the unique positive root of Phi_*(x_*) = 2/137 = 0.002711571818314...,
s_* := exp(x_*) - 1 = 0.002715251454291...,
delta_10^max := (25/1708) (3416/3425)^1024 = 9.8926626483...e-4.

Let (B_*(x)) be: there exist s in 2 M_B N and K such that theta_N^cub(s) <= exp(x) - 1 for all N >= K.

**Theorem E-contract (PROVED conditional on quoted Smith Prop. 4.36, Lemma 10.75 and v4 convex-elongation/PSTS positivity).** For every x in [delta_10^max, x_*],

(E) <=> (B_*(x)).

Forward: Smith dyadic doubling gives delta_j(N) <= C_*^{-1} q_N^{2^j} with C_* = 1708/25 and q_N = C_* D_N(h;ell_0) <= q_max = 3416/3425. At j = 10, s = 2^10 ell_0 gives X_{(2S)^3}(S) <= b_3(S) <= D_N(h;2^10 ell_0) <= delta_10^max < x_*. Reverse: convex elongation gives X <= 3^i x on the i-fold doubled tori; time-squaring gives D(2S) <= Phi_*(x) <= Phi_*(x_*) = 2/137; the exact coupling identity D(2S_N) = D_N(h;2s) gives (E) with ell_0 = 2s.

Exact constants and dyadic levels:
- D_* = 2/137 = 0.0145985401459854..., C_* = 1708/25 = 68.32, q_max = 3416/3425, log(3425/3416) = 0.00263119...
- delta_10^max = 9.89266e-4, delta_11^max = 6.68612e-5, delta_9^max = 3.805e-3.
- 271157/10^8 < x_* < 271158/10^8; delta_10^max < 13/5000 < x_*; delta_11^max < 1/8192 < 1/4097 < delta_10^max. Thus j = 11 is the first dyadic level below the standard cubic seeds 1/4097 and 1/8192, while j = 10 is the first below x_*.
- Rational alternative: x_0 = 13/5000 = 0.0026, s_0 = exp(x_0) - 1 = 0.002603382931..., and Phi_*(x_0) <= 4510755686051960411795948830 / 315434892055266535668205698961 = 0.014300116441... < 2/137; hence (E) <=> (B_*(x_0)) by an all-rational certificate.

Scope warning: (E) and (B_*) are OPEN for actual weak-coupling 4D SU(2) Wilson. (B_*) is an equivalent reformulation, not a strictly easier statement. The proved equivalence is (E) <=> (B_*), never "mass gap <=> (B_*)".

Consumer corollary (PROVED-CONDITIONAL on quoted Smith Prop. 10.76 / Thm. 10.18 and the existence stack): (E) at ell_0 yields on the dyadic family ell_N = 2^{j_N} ell_0, N 2^{-j_N} -> 0, a uniform transfer gap at least m_{ell_0} = ell_0^{-1} log(1/q) >= ell_0^{-1} log(3425/3416) > 0, with q = C_* sup_{N>=K} D_N(h;ell_0) <= 3416/3425, plus the thermal condition and, on the constructed Hilbert space, ker H = C Omega and spec H subset {0} union [m_{ell_0}, infinity). Full continuum existence, covariance, stress tensor and Wightman reconstruction require separate open inputs.

## 2. Consumer-ready statement H2: split inequality to continuum gap

On the lattice torus Lambda_L let K = L^{-4} sum_x P_x be the cube-resampling average and BP_loc(n,varpi) the cube-resampling Poincare contraction with eps = varpi n^4 / L^4. The split inequality (H2) is S(n',n;C_A,C_B):

mu'(Var(f | c))/C_A + E_n^c(F_f)/C_B <= E'_{n'}(f) for every real f,

where E[f | c] = F_f composed with c. (H1) is the coarsest-scale bound BP(n_0,1/2); Cor. 166 supplies it on diagonal tori for k >= 12, 0 <= beta_k <= k+2 in the Cor-166 range and 2 n_0 + 4 <= L_{0,k} <= exp(2^k/(17k)).

**Theorem H2-contract (PROVED-CONDITIONAL).**
1. If (H1) holds and (H2) holds for every j = 1..k with uniform C_{A,j} <= C_A < infinity and product Gamma = sup_k prod_{i=j}^k C_{B,i} < infinity, independent of k, j and L_{0,k}, then BP(n_k, varpi) and hence BP_loc(n_k, varpi) hold with varpi = min(1/2, 1/C_A)/Gamma. More generally, if (H1) has parameter varpi_0, replace 1/2 by varpi_0: varpi = min(varpi_0, 1/C_A)/Gamma.
2. If in addition the diagonal Def.-44 limit exists with H != C Omega and uniform Z/AC regularity holds, then the continuum transfer operator satisfies sigma(H) subset {0} union [m_*, infinity) with 0 a simple eigenvalue and
   baseline (no condition on n_k): m_* = 16 varpi/(625 e^2 ell) = 16 min(1/2,1/C_A)/(625 e^2 Gamma ell);
   improved rate (ONLY if n_k -> infinity): m_*^imp = varpi/(16 e^2 ell) = min(1/2,1/C_A)/(16 e^2 Gamma ell).

The ratio is m_* / m_*^imp = 256/625 = 0.4096; the improved rate is 625/256 = 2.44140625 times larger than the safe baseline and must not be quoted without the condition n_k -> infinity. Quantifiers matter: (H1) is quoted on diagonal tori/couplings in the Cor-166 range, while E lives on the exact-shooting family beta_N(h) and BP_loc lives on all large tori at each cutoff with n_k a_k <= ell. A consumer needs a named tuning/geometry bridge before mixing cutoff families. H2 alone has no coarsest-scale control: flat-Haar refinements satisfy (H2) with C_A = C_B = 1 and Gamma = 1 while (H1) and BP fail.

All actual-Wilson inputs here, namely (H2)_diag, the diagonal Def.-44 limit and nontriviality, and uniform Z/AC regularity, are OPEN.

## 3. Mass-gap blueprint and the six OPEN leaves

Two conditional routes reach the continuum mass gap.

Route E: (E) (equivalently (B_*) or the finite-volume criterion FVC on a larger dyadic box) plus quoted Smith Prop. 10.76 / Thm. 10.18, the Smith existence stack, and OS/Wightman extras yields the conditional lattice/continuum mass gap with m_{ell_0} >= ell_0^{-1} log(3425/3416).

Route H2: (H1) plus (H2)_diag gives BP(n_k, varpi); then BP_loc(n_k, varpi) plus the Def.-44 diagonal limit/nontriviality plus uniform Z/AC regularity gives the continuum gap m_* (or m_*^imp if n_k -> infinity), with the separate Smith existence/Wightman package needed for the full Clay statement.

The six named OPEN leaves (complete cut-set; machine-checked acyclic graph):
1. the E-equivalence class {E, B_*(x), FVC}, unproved for actual weak-coupling 4D SU(2) Wilson;
2. (H2)_diag: uniform C_A, product Gamma, all intermediate non-Wilson laws;
3. the diagonal Def.-44 limit: existence and nontriviality H != C Omega;
4. uniform Z/AC regularity;
5. the Smith existence stack: Balaban (B1)-(B3), (I1) OPE, (I2) increment-birth/stress, (SP)/UV transfer, literal L10 containment;
6. Smith OS/Wightman extras: E1 covariance/E4 clustering, stress tensor and short-distance OPE law, full reconstruction.

No path from PROVED/quoted nodes reaches the continuum mass-gap target. Closing exactly these six leaves completes the conditional blueprint. E and H2 are not known to imply each other for actual Wilson. The extended-label model with Hilbert space H_k = H_{link,k} tensor C^{M_k}, M_k -> infinity, has reflection positivity, simple vacuum, uniform gap, BP_loc(n,1) and (H2) exact, yet D_k = 15 log M_k - 14 + o(1) -> infinity, so E fails; this is a COUNTEREXAMPLE in an extended class, not a pure-link Wilson measure. BP_loc alone does not imply E, and E does not imply BP_loc without a resampling/aspect bridge; BP_loc + (finite-box thermal bridge) implies E conditionally.

## 4. Overclaims and constant corrections

1. Factor-7 flux gap: the universal bounds 8.9435 and 8.9444 are withdrawn. The generic inequality is ell_0 Delta_flux >= log(m_f/q_i) >= log(1/q_i) = 6.998509... for i = 0, where q_* = f^{-1}(1/548) = 0.000913242517... and f(t) = 2 log(1+t) - log(1+t^2). A cubic non-singlet orbit gives log(3/q_*) = 8.097121...; the exact sevenfold degeneracy gives log(7/q_*) = 8.944419.... The old inequality direction summed over all nonzero sectors as if all sat at the minimum energy; only states at the actual minimum count.
2. S1_5 is strictly stronger than E, not equivalent and not the weakest single-time target. A positive two-mode neutral transfer spectrum with L_0 = 2 and exp(-ell_0 E_ex) = eta_*/2, eta_* = exp(1/2055) - 1 = 4.86736e-4, has D = 15 [2 log(1+eta_*) - log(1+eta_*^2/2)] = 0.0145967633... < 2/137 (so E holds) while theta(ell_0/32)/s_5 = 2^{31/32} = 1.9571... > 1 (theta = 1.54206 > 0.787912 = s_5, so S1_5 fails). S1_5 is also thermodynamically over-strong at V T^3 = 32^3 and is retired as a target.
3. Do not state "mass gap <=> E" or "mass gap <=> B_*": only E <=> B_* is proved; E is a sufficient finite-volume input for the conditional mass-gap chain and the converse is open.
4. Do not quote the improved H2 gap m_*^imp = varpi/(16 e^2 ell) without n_k -> infinity; the safe baseline is m_* = 16 varpi/(625 e^2 ell), smaller by the factor 256/625.
5. Do not present H2 or BP_loc as implying E, or E as implying H2, or use (H1) with parameter 1/2 when the actual coarsest-scale parameter is varpi_0. The general Cor. 102 coefficient is min(varpi_0, 1/C_A)/Gamma.
6. The terminal landing function g(X) = 2X - log(1 + (exp(X)-1)^2) has g'(X) = 2(2 - exp(X))/(1 + (exp(X)-1)^2), positive only for X < ln 2; it is not increasing on the whole interval [0,1]. Main threshold uses X <= x_M = 1.2204796621e-4 < ln 2 and are unaffected, but the wording must be corrected.
7. The displayed (CB1) in X form is false for 0 <= eps_* < eps_c = log(1 + (exp(1/8192)-1)^2) = 1.49029802017e-8. Use the repaired forms: (CB1-psi) terminal psi <= 1/4097 - C, or (CB1-X sharp) 2 delta - C >= eps_c. Also (B°) does not imply (M°) at the same box.
8. Four exact model-class results (equal-trace positive 4x4 transfer matrices with spectra {0,3,5,6} and {1,2,4,7}, traces 14 and 70, cubes 368 vs 416, gaps log(6/5) and log(7/4); a 2D SU(2) exact-RG mismatch at order x^4 with coefficient -1/24; a single-plaquette loop-moment measure matching through winding 5 and differing at winding 6 by +1/2; single-plaquette heat-bath gap brackets) are PROVED/COUNTEREXAMPLE only in their model classes and have no edge to the actual 4D SU(2) Wilson continuum target.

## 5. Machine-checked contract

The accompanying script consumer_contract_ym_e_massgap_h2.py is pure Python 3 standard library with exact rational arithmetic and outward-rounded exp/log interval bounds; it reads no files and uses no network. It runs 45 checks covering: exact E constants and rational inequalities; the root bracket for x_* and the rational x_0 certificate; delta_j levels; log(1/q_max); H2 varpi and gap-constant ratio; q_* root bracket and flux log bracket; the S1_5 counterexample and s_5 bracket; g'(1) < 0 and eps_c bracket; the extended-label growth bound; the model trace pair; and the acyclicity and OPEN cut-set properties of the scope-typed graph. Output: SUMMARY PASS=45 FAIL=0.

## 6. Consumer checklist

- Quote E <=> B_* as a finite-volume equivalence under quoted inputs, with exact x_* and s_* or the rational x_0 alternative; never promote it to a mass-gap theorem.
- Quote H2 gap as 16 varpi/(625 e^2 ell), and add the improved varpi/(16 e^2 ell) only with n_k -> infinity.
- List all six OPEN leaves; do not bypass them with reflection positivity, a uniform gap, or a bare area law.
- Use log(m_f/q_i) with the actual lowest-sector degeneracy m_f for flux gaps; never the withdrawn factor-7 value as universal.
- Retire S1_5 as a target; use the repaired terminal or X-form CB1 inequalities; restrict monotonicity of g to [0, ln 2] and keep the standard thresholds below x_M.
- Keep model-class and testbed results explicitly labelled; actual 4D SU(2) Wilson existence and mass gap remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
