# Consumer-Ready Theorem Cards for E, H2 and the Conditional Yang-Mills Mass Gap

## Scope verdict

This report packages three consumer-ready theorem cards for the constructive Yang-Mills program: the finite-volume estimate E, the One Cube split inequality H2, and the conditional continuum mass gap. It supplies exact constants, explicit hypotheses and quantifier conditions, and a line-locked audit of recent consumer statements. It proves no new analytic estimate for actual 4D SU(2) Wilson lattice gauge theory. Actual 4D SU(2) Wilson existence, the continuum limit, and the Clay mass gap remain OPEN.

Labels used: PROVED (exact algebra or conditional theorem given the named quoted inputs), PROVED-CONDITIONAL (conditional on explicitly named open inputs), ERRATUM (statement or wording correction), OPEN (unproved for actual 4D SU(2) Wilson).

## 1. Card E: finite-volume estimate and single-cubic-torus equivalence

Fix the quoted Smith SU(2) data: fundamental representation, odd block factor L >= 13, odd localization modulus M_B, terminal h >= h_F, spacing a_N = L^{-N}, exact-shooting bare coupling beta_N(h), periodic 4-tori of physical side S in 2 M_B N, and raw Wilson partition functions Z_N(S). Define

D_N(h;S) := 16 log Z_N(S) - log Z_N(2S),

and let (E) be: there exist ell_0 in 2 M_B N and K such that D_N(h;ell_0) <= 2/137 for all N >= K.

For s in 2 M_B N and S_N = s L^N let theta_N^cub(s) := Tr(T_{(2S_N)^3}^{S_N}) - 1. Define

Phi_*(x) := 2 sum_{i=0}^3 2^{3-i} log(1 + (exp(3^i x) - 1)^2),

x_W1 the unique positive root of Phi_*(x_W1) = 2/137, sigma_W1 := exp(x_W1) - 1, and delta_10^max := (25/1708)(3416/3425)^1024. Let (B_*(x)) be: there exist s in 2 M_B N and K such that theta_N^cub(s) <= exp(x) - 1 for all N >= K.

**Theorem E-card (PROVED conditional on quoted Smith Prop. 4.36, Lemma 10.75 and v4 convex-elongation/PSTS positivity; actual (E), (B_*) and FVC are OPEN).** For every x in [delta_10^max, x_W1],

(E) <=> (B_*(x)).

The forward direction uses C_* = 1708/25, q_N = C_* D_N(h;ell_0) <= q_max = 3416/3425, delta_j(N) <= C_*^{-1} q_N^{2^j}, and s = 2^10 ell_0. The reverse uses convex elongation X <= 3^i x, time-squaring D(2S) <= Phi_*(x) <= Phi_*(x_W1) = 2/137, and D(2S_N) = D_N(h;2s), giving (E) with ell_0 = 2s.

Exact constants and dyadic levels:
- D_* = 2/137 = 0.014598540145985...; C_* = 1708/25 = 68.32; q_max = 3416/3425 = 0.9973722627...; 1 - q_max = 9/3425.
- log(3425/3416) lies in (2631195/10^9, 2631196/10^9), displayed 0.002631195788...
- delta_10^max = 9.8926626483...e-4; delta_9^max = 3.8052454106...e-3; delta_11^max = 6.6861213783...e-5.
- Exact: delta_10^max > 1/8192 > delta_11^max; delta_11^max < 1/4097; delta_10^max < 13/5000 < x_W1. Thus j = 11 is the first dyadic level below both 1/4097 and 1/8192, while j = 10 is the first below x_W1. The earlier claim that j = 10 already covers 1/8192 is false and is repaired here.
- 271157/10^8 < x_W1 < 271158/10^8; sigma_W1 = exp(x_W1) - 1 lies in (0.0027152496, 0.0027152597).
- Rational alternative: x_0 = 13/5000 = 0.0026, s_0 = exp(x_0) - 1 lies in (0.0026033829, 0.0026033830), and
  Phi_*(x_0) <= 4510755686051960411795948830 / 315434892055266535668205698961 < 2/137;
  hence (E) <=> (B_*(x_0)) by an all-rational certificate.
- Sharpened greedy constants (PROVED exact arithmetic, conditional on the fixed-box dyadic seed): with s_seed := 2/137, u_0 = s_seed, y(u) = u(6+u)/(6-2u), g(u) = y(u)^2/(2-y(u)^2), c_k = g(u_k)/s_seed^2, u_{k+1} = 2u_k + g(u_k) for k = 0,1,2, and C_opt = 8c_0 + 4c_1 + 2c_2 + c_3,
  681822091741/10^10 < C_opt < 681822091742/10^10 (display 68.1822091741044...);
  q_opt := 2 C_opt / 137 < 1; 1 - q_opt > 463/100000; x_opt + x_opt^2/2 > 29/6250; x_opt + x_opt^2/2 + x_opt^3/3 > 93/20000; hence the transfer gap is at least ell_0^{-1} log(1/q_opt) > 93/(20000 ell_0) = 0.00465/ell_0.
  Fallback: C_new = 426149/6250 = 68.18384; q_new = 426149/428125; 1 - q_new = 1976/428125 > 23/5000; gap > 23/(5000 ell_0) = 0.0046/ell_0.
  Ordering: C_opt < C_new < C_* = 1708/25 and q_opt < q_new < q_max. The canonical Smith constants remain valid for direct citation; C_opt and C_new refine the fixed-box dyadic chain only under its seed.
- Notation lock: s_seed = 2/137, x_W1 and sigma_W1 = exp(x_W1) - 1 are distinct names; do not reuse s_* for both the seed threshold and the torus root. s_opt in (14658165750861829/10^18, 14658165750861830/10^18) denotes the maximal self-consistent greedy threshold.

**Consumer corollary (PROVED-CONDITIONAL on quoted Smith Prop. 10.76 / Thm. 10.18 and the existence stack).** (E) at ell_0 gives on the dyadic family ell_N = 2^{j_N} ell_0, N 2^{-j_N} -> 0, a uniform transfer gap at least m_{ell_0} = ell_0^{-1} log(1/q) >= ell_0^{-1} log(3425/3416) > 0, with q = C_* sup_{N>=K} D_N(h;ell_0) <= q_max, plus the thermal condition and, on the constructed Smith Hilbert space, ker H = C Omega and spec H subset {0} union [m_{ell_0}, infinity). Full continuum existence, covariance, stress tensor and Wightman reconstruction require separate open inputs.

**Scope warning.** Only the finite-volume equivalence (E) <=> (B_*) is proved. It is not a mass-gap equivalence; never write "mass gap <=> B_*" or "(E) is equivalent to the mass gap". (B_*) is an equivalent reformulation, not a strictly easier statement. (E) and (B_*) are OPEN for actual weak-coupling 4D SU(2) Wilson.

## 2. Card H2: split inequality to continuum gap

On the lattice torus Lambda_L let K = L^{-4} sum_x P_x be the cube-resampling average and BP_loc(n,varpi) the local cube-resampling Poincare contraction with eps = varpi n^4 / L^4. BP(n,varpi) is the global version. The split inequality (H2) is S(n',n;C_A,C_B):

mu'(Var(f | c))/C_A + E_n^c(F_f)/C_B <= E'_{n'}(f) for every real f.

(H1) is coarse-scale BP(n_0,varpi_0); Cor. 166 supplies varpi_0 = 1/2 on diagonal tori only inside k >= 12, 0 <= beta_k <= k+2, 2 n_0 + 4 <= L_{0,k} <= exp(2^k/(17k)). The quoted source does not prove (H1) along the weak-coupling tuning outside this window.

**Theorem H2-card (PROVED-CONDITIONAL).** If (H1) holds with parameter varpi_0 and (H2) holds for every j = 1..k with uniform C_{A,j} <= C_A < infinity and product Gamma = sup_k prod_{i=j}^k C_{B,i} < infinity independent of k, j and L_{0,k}, then BP(n_k, varpi) and hence BP_loc(n_k, varpi) hold with

varpi = min(varpi_0, 1/C_A)/Gamma.

If in addition the diagonal Def.-44 limit exists with H != C Omega, sup_k max_j |Z_{k,j}| < infinity, and uniform Z/AC regularity holds, then every Def.-44 limit has ker H = C Omega, 0 simple, and sigma(H) subset {0} union [L, infinity) with

L = liminf_k varpi/(e^2 q_{n_k} ell) in [m_*, m_*^imp], q_n = (2 + 1/n)^4.

In particular:
- baseline (arbitrary sequence n_k, no n_k -> infinity condition):
  m_* = 16 varpi/(625 e^2 ell) = 16 min(varpi_0, 1/C_A)/(625 e^2 Gamma ell);
- improved rate (ONLY if n_k -> infinity):
  m_*^imp = varpi/(16 e^2 ell) = min(varpi_0, 1/C_A)/(16 e^2 Gamma ell).

The ratio is m_*^imp / m_* = 625/256 = 2.44140625, and m_* / m_*^imp = 256/625 = 0.4096. For (H1) = BP(n_0,1/2) and Gamma >= 1 one has varpi <= 1/2; the ceilings are

m_* ell <= 8/(625 e^2) < 61407/23338112 < log(3425/3416) < 1/(32 e^2),
m_*^imp ell <= 1/(32 e^2).

Thus the literal Cor-102 baseline ceiling cannot reach the Smith direct-chain gap scale at equal ell, while the improved branch can in principle if varpi is near its upper bound. This is a scale comparison only, not an implication between the two routes.

Quantifier and scope rules:
1. Never quote m_*^imp without n_k -> infinity (or the specific dyadic tower n_k = 2^k n_0, n_0 >= 2, which implies it). For general n_k use m_* or the liminf rate. The baseline 16/625 formula is not obsolete: it is the always-valid branch, while 1/16 is the improved branch.
2. Cor. 166 supplies (H1) only inside its quoted strong-coupling window; for actual Wilson keep (H1) as an OPEN leaf. BP(n_k) on a diagonal tower is a different quantifier family from Smith's exact-shooting (E); do not mix them without a named tuning/geometry bridge.
3. H2 alone lacks coarse-scale control: flat-Haar refinements satisfy (H2) with C_A = C_B = Gamma = 1 while (H1) and BP fail.
4. At zero coupling (product Haar, beta_W = 0), all-tori BP(n,1) and exact (H2) with unit constants hold (varpi = 1), yet every Def.-44 limit of bounded-stencil gauge-invariant fields is trivial (H = C Omega), and mean-zero fields have no Def.-44 limit. This model/zero-coupling obstruction shows BP and H2 alone do not produce a nontrivial continuum limit; it does not refute actual weak-coupling Wilson.
5. All actual-Wilson inputs (H2)_diag, diagonal Def.-44 limit/nontriviality, and uniform Z/AC regularity are OPEN.

## 3. Mass-gap blueprint, open leaves and repaired bundle

Two conditional routes reach the continuum mass gap.

Route E: (E) (equivalently (B_*) or the finite-volume criterion FVC on a larger dyadic box) plus quoted Smith Prop. 10.76 / Thm. 10.18, the Smith existence stack, and OS/Wightman extras yields the conditional lattice/continuum gap with m_{ell_0} >= ell_0^{-1} log(3425/3416) (or > 93/(20000 ell_0) using C_opt under the fixed-box dyadic seed). All actual-Wilson inputs are OPEN.

Route H2: (H1) plus (H2)_diag gives BP(n_k, varpi); then BP_loc(n_k, varpi) plus the diagonal Def.-44 limit/nontriviality plus uniform Z/AC regularity gives the continuum gap m_* (or m_*^imp if n_k -> infinity), with the separate existence/Wightman package needed for the full Clay statement. All actual-Wilson inputs are OPEN.

The six macro open leaves are:
1. the E-equivalence class {E, B_*(x), FVC}, unproved for actual weak-coupling 4D SU(2) Wilson;
2. (H2)_diag: uniform C_A, product Gamma, all intermediate non-Wilson laws;
3. the diagonal Def.-44 limit: existence and nontriviality H != C Omega;
4. uniform Z/AC regularity;
5. the Smith existence stack: Balaban (B1)-(B3), (I1) OPE, (I2) increment-birth/stress, (SP)/UV transfer, literal L10 containment;
6. Smith OS/Wightman extras: E1 covariance/E4 clustering, stress tensor/short-distance OPE law, full reconstruction.

Recent finite-graph repair of the existence/Wightman portion gives a finer exact bundle. The unique minimal existence bundle is

B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}

(8 leaves; 7 if BALABAN_B1_B3 is treated as printed-accepted input). It is the unique minimal bundle for axiomatically reconstructed existence and for the combined existence-plus-gap target, with 8 minimal cuts (the 8 singleton cuts) and shortest length 8. For every compact simple group the bundle gains ALL_G_LIFT (9 leaves). For the OS base plus the finite-volume gap only, the minimal bundle is {BALABAN_B1_B3, R47, E_WILSON} (3 leaves; 2 if BAL is accepted). Because E_WILSON lies in B_ex, the gap conjunct adds no independent open leaf once Wightman existence is required; this is conditional finite-graph logic, not a proof of any leaf. I1_OPE feeds only the OPE word and is not in the minimal existence bundle; UV_FEAS is constructible (beta_B = 1/7, 0 < gamma^2 <= 15/(49 D')). Every leaf remains OPEN for actual Wilson.

Separation and scope locks:
- E is not a mass-gap equivalence and neither route implies the other for actual Wilson.
- BP_loc + (H2) + reflection positivity + simple vacuum + uniform gap does not imply E in the extended-label model class (D_k = 15 log M_k - 14 + o(1) -> infinity). H2 + BP_loc does not imply E in constrained pure-link/model classes (D = 45 log 2 > 2/137), and E does not imply H2 there (C_A = infinity). These are model-class separators, not pure-link isotropic 4D Wilson counterexamples.
- E plus a fibre margin has no edge. E_+- and F14 reach only extensive density, never a gap or continuum conclusion.
- No actual 4D SU(2) Wilson existence, ultraviolet-OS continuum limit, Wightman reconstruction, mass gap or Clay theorem is proved or refuted.

## 4. Consumer statement audit and corrections

An independent exact-check script recomputes every constant above with rational/outward-interval arithmetic and fails on five deliberately corrupted variants. A line-locked read-only audit of 315 other recent wave reports found no affirmative terminal promotion to actual Wilson, no affirmative use of the withdrawn factor-7 flux gap 8.9435/8.9444, no misuse of S1_5 as weakest/equivalent, and no actual-Wilson promotion of the Gaussian weighted-coherence constant. It found seven rule hits on six distinct lines in two consumer notes, all one wording cluster; the corrected wording is:

1. **ERRATUM (heading wording).** A consumer note heading called the E-equivalence a "mass-gap equivalence". Rename it "E-equivalence / torus contract": E <=> (B_*(x)) is finite-volume, never mass gap <=> B_*.
2. **ERRATUM (scope wording).** Several lines called the baseline m_* = 16 varpi/(625 e^2 ell) "old" or "superseded" and quoted m_*^imp = varpi/(16 e^2 ell) without recording the branch condition. Retain both branches: m_* is always valid for arbitrary n_k; m_*^imp is the improved branch only when n_k -> infinity (automatic for the dyadic tower n_k = 2^k n_0, n_0 >= 2). The factor 625/256 and the two ceilings above are exact.
3. **ERRATUM (explicit quantifier).** A gap theorem quoted the improved continuum spectral gap without explicitly stating n_k -> infinity. State "baseline m_* for general n_k; m_*^imp only if n_k -> infinity (holds on the dyadic tower)".

Retained correct items: the Cor-166 window restriction for (H1), the s_* notation split, the five-leaf open BAL reading cut-set, the separate products for the literal Cor-102 and repaired continuation constants, and the corrective statements withdrawing the factor-7 flux gap, strictly strengthening S1_5, and distinguishing E from a mass-gap equivalence. Isolated product-Gaussian/product-law/toy/finite-group results remain model/testbed statements and are not promoted.

## 5. Reproducibility

The pure-standard-library exact-check script used for this report performs 39 checks (36 constant/inequality/corruption checks plus 3 ledger/bundle scope checks) and reports 39 PASS / 0 FAIL. The sanitized PASS output is provided as an accompanying text file. Corruption controls reject the old false claim delta_10^max < 1/8192, a wrong D_* = 1/137, coefficient conflation between 16/625 and 1/16, a truncated C_opt interval, and a reversed ceiling inequality.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
