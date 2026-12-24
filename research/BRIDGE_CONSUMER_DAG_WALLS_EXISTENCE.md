# Consumer DAG for the Yang-Mills existence and mass-gap reductions: exact missing-input bundles and constant audit

**Scope.** Finite logical algebra, exact arithmetic, and constrained model-class separators only. No actual 4D SU(2) Wilson estimate, mass gap, or Clay claim is proved or refuted. All actual-Wilson inputs named below remain OPEN.

## 1. Result: seven gap-input bundles and one existence-input pack

An acyclic AND-OR consumer DAG (26 open leaves, 21 accepted theorem/quoted nodes, 18 rules, 9 derived/target nodes) was built from the accepted wall reductions, gauge-compression theorem, product-measure sector covering, Gaussian all-chaos barrier, nonabelian pure-link `BP_loc`/separator theorems, and constructive-existence chain. Exact recursive minimisation, independently checked by a monotone evaluator (closing a bundle derives the target; deleting any leaf fails), gives:

**Exact minimal bundles of open inputs sufficient for a spectral gap:**

1. `{E_WILSON}` - mass-gap route: `E` equivalent to dyadic `FVC` and to the single-cubic trace bound `(B_*)`; gap `log(3425/3416)/ell0`.
2. `{H2_DIAG_IR, DEF44_LIMIT, REG_AC}` - mass-gap routeI diagonal: Cor. 166 `(H1)` plus IR-restricted/Smith-matched `(H2)` plus a nontrivial Def.-44 diagonal limit and bounded-`Z`/AC regularity.
3. `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}` - mass-gap routeI local: uniform `BP_loc` (or `BP`) along the tuning.
4. `{CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}` - One Cube `D(n,alpha)` plus nontriviality ratio `(N_u)`.
5. `{GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}` - all-tori variant.
6. `{LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}` - direct `(X_avg)/(BL)` layer route into mass-gap routeI.
7. `{H2_DIAG_IR, FT_W}` - cross-wall `H2 -> E -> mass-gap route` via Wilson thermal/multiplicity control.

The target is not derivable from accepted results alone. Exact minimal cut-set counts: gap target 18; SU(2)-fundamental Clay target 26; all-compact-simple-groups Clay target 27.

**Unique constructive-existence pack** (SU(2)-fundamental): `{BALABAN_B1_B3, I1_OPE, I2_STRESS, SP_BRIDGE, E1_O4_COV, E4_CLUSTERING, WIGHTMAN_FIELDS, STRESS_TENSOR}`. Every SU(2) Clay bundle is this pack combined with one of the seven gap bundles; extending to every compact simple group adds `ALL_G_LIFT` (including the general-group `BP_loc`, regularity and axiom inputs of the conditional general-group chain).

**Structural consequences.** There is no accepted implication between mass-gap route and mass-gap routeI. `DEF44_LIMIT` is the common Wall-II consumer bottleneck (all Wall-II bundles except `H2 -> E`). `BP_loc` is sufficient for a gap through the local Theorem 84 route but does not imply `(H2)_diag`; full-range `(H2)_diag` is not a legal target because `E` together with the UV Gaussian-comparison lemma makes it false, so only the IR-restricted `(H2)` enters the bundles.

## 2. Exact constants verified

- `D* = 2/137 = 0.01459854...`; `q_max = 3416/3425 < 1`; Wall-I gap rate `log(3425/3416) = 0.002631...` per `ell0`; `x* = 0.002711571818314...` solves `2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2) = 2/137`.
- `eta* = e^{1/2055}-1 = 4.867364226148e-4`; `e^{2/2055} = 1.0009737098...`; `delta* = e^{x*}-1 = 0.002715251454291...`; `delta*/eta* = 5.5785...`.
- Product-measure sector covering in all `d`: `C_sec^(1) = n' M_e/T -> 2(d+1-rho)/(1-rho)`; at `d=4, rho=1/2`, `n'=4,6,8,16`: `79/20, 101/18, 4019/576, 730531/69632`, limit `18`; universal ceiling `C_sec <= n'` is saturated by the hidden-island law.
- Linear-hidden identity: `h_2(q) = (3q^2+1)(q^2+3)/[4(q^2+1)^2] = 3/4 + q^2/(q^2+1)^2`; certified values `C_A^{min} = 91/200, 91/300, 931/3468, 91/400`. (Correction: an earlier report's `q^4/(q^2+1)^2` is algebraically wrong; the factored formula and values are correct.)
- Gauge compression: `C_A^{min,full} = max(C_A^{min,gi}, 1/lambda_min_perp)`; `lambda_min_perp <= 1`; product Haar gives `=1`; at zero coupling the 4D inflation is exactly `(n'+2)/n'` in `C_A` only; `C_B` is unchanged above the floor.
- Gaussian all-chaos barrier: `0 < mI <= C <= MI` implies `E_n(f) >= (m/M) Var(f)` for every real `f`; constant `m/M` sharp with `N/(3N-2)` values `2/5, 4/11, 8/23, 16/47, 512/1535` for `N=4,8,16,32,1024`; even-parity `C=I` and degenerate `m=0` boundary counterexamples confirmed.
- Separator constants: nonabelian layered forward separator `C_A Gamma >= (1-b^-2)^2 m^2 L0/n0` with exact samples `9/16, 15/32, 225/256, 19845/16384`; deterministic common-mode layered model `BP_loc(n',1)` with `eps = (n0/L0)^4` and witness `E'_{n'}(f_4)=0`, `Var(f_4)=v>0`, `C_A = infinity`; flat-coarse `D_Omega = 15 log(N_Omega/|G|)` with Z2 value `45 log 2 = 31.1916... > 2/137`.
- Direct `(X_avg)/(BL)` constants: `B_dir = C_L^2 q^2 C_sec/(1-rho)`; `p=1 => BL` with `C_partial <= B(2+8/n')^4 <= 256B`; conditional Wall-II conversion `E = 400 sqrt(B_dir/varpi)`, `K = B_dir + 2E`, `C_B <= 1 + K/sqrt(n')`, dyadic product `<= exp((2+sqrt2) K/sqrt(N1))`.
- Wall-II gap constants: repaired consumer theorem gives `varpi/(16 e^2 ell)`; v7 Theorem 66 gives `16 varpi/(625 e^2 ell)`; the repaired constant is sharper by `625/256 = 2.4414`. They are recorded separately, not conflated.

## 3. Separator-blocked shortcuts and the needed Wilson property

In constrained pure-link/model classes, the following implications are blocked by exact witnesses: `{E, FVC, (H1), RP, BP_loc} => (H2)_diag`; `{(H2), BP_loc, RP, simple vacuum, gap} => E`; deriving full-range `(H2)_diag` from `E`; deriving a UV-wing `(GC*)` witness from bounded-spectrum Gaussian laws; selecting a product-only `C_sec < n'` proof; and treating full-space H2 as physical.

The actual-Wilson properties required to evade them are: isotropic finite-beta temporal-spatial plaquette curvature coupling (for the forward split), finite-box thermal/multiplicity/unique-vacuum trace control (for the reverse wall), an IR-restricted/Smith-matched Wall-II statement, non-Gaussian gauge-specific structure with divergent Gaussian condition number (for the UV wing), quantitative Gibbs mixing for the non-product coarse law, and compression to gauge-invariant functions.

## 4. Reproducibility and labels

An accompanying pure-stdlib deterministic script performs 141 checks (0 failures): exact rational/integer recomputation of all constants, DAG acyclicity and endpoint checks, bundle sufficiency and deletion-minimality via a monotone evaluator, cut-set blocking and minimality, and blocked-shortcut checks. Labels: DAG algebra and constant audits are PROVED; consumer chains are PROVED-CONDITIONAL on their named open leaves; separator witnesses are COUNTEREXAMPLE only in the constrained pure-link/model classes; every actual-Wilson leaf, the mass gap, and the Clay problem are OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
