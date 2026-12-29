# Consumer Card Pack for E, Mass Gap, and (H2): Exact Constants, Scope, and Overclaim Corrections

**Status:** wave synthesis card pack (Bridge/Consumer 2 lane). **Standing verdict:** no actual 4D SU(2) Wilson theorem is proved or refuted here. Every actual-Wilson input named below remains OPEN; all exact non-OPEN statements are algebra, finite/constrained model-class theorems, or conditional implications. Labels use: PROVED, PROVED-CONDITIONAL, PROOF SKETCH WITH GAPS, NUMERICAL, COUNTEREXAMPLE, OPEN.

## 1. card E-1: exact-optimal dyadic E-to-gap contract

**Object.** For SU(2) on the periodic 4-torus with spacing `a_N = L^{-N}` (odd `L >= 13`), exact-shooting bare coupling `beta_N(h)`, and admissible side `ell_0`, set
`D_N(h;ell_0) = 16 log Z_N(ell_0) - log Z_N(2 ell_0)`.

**E_SEED (OPEN for actual Wilson).** There exist admissible `ell_0` and `K` with `D_N(h;ell_0) <= 2/137` for all `N >= K`, plus dyadic sides `ell_N = 2^{j_N} ell_0` with `N 2^{-j_N} -> 0`.

**Theorem E-1 (PROVED-CONDITIONAL on E_SEED and the existence/OS package; arithmetic PROVED).** Put `s_* = 2/137` and let `C_opt` be the exact minimum of Smith's four-step scalar-envelope constant (Lemma 10.75 Step 5). Then:
- `C_opt = 68.182209174104400744783602...` is an exact rational (1449-digit numerator, 1447-digit denominator), with `681822091741/10^10 < C_opt < 681822091742/10^10` and `C_opt < 426149/6250 < 1708/25`.
- `q_opt = 2 C_opt / 137 = 0.9953607178701372371501... < 1`; `1 - q_opt = 0.0046392821298627628498... > 463/100000`.
- For all `N >= K`, `j >= 0`: `delta_{j+1} <= C_opt delta_j^2`, `0 < delta_j <= C_opt^{-1} q_opt^{2^j}`, and
  `gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_opt) > 93/(20000 ell_0) = 0.00465/ell_0`.
- Valid weaker clean bounds: `29/(6250 ell_0) = 0.00464/ell_0 > 23/(5000 ell_0) = 0.0046/ell_0 > ell_0^{-1} log(3425/3416)` with `log(3425/3416) = 0.0026311958...`.
- Excited trace: `theta(2^{j-1} ell_0/a_N) <= 2 C_opt^{-1} q_N^{2^{j-1}}`, `q_N = C_opt delta_0(N)`.
- Sharp self-consistent threshold: `s_opt = 0.014658165750861829...` is bracketed by `14658165750861829/10^18 < s_opt < 14658165750861830/10^18`; ordering `2/137 < 25/1708 < s_opt < 6250/426149`.
- Fallback (Smith printed constants, still valid): `C_* = 1708/25`, `q = 3416/3425`, `1 - q = 9/3425`, `gap >= ell_0^{-1} log(3425/3416) > 0.002631195/ell_0`. Do not mix `C_*` with `C_opt` inside `q`.

**Existence frontier.** The expanded sufficient package is
`OS_BASE = {BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47, UV_FEAS}`.
`UV_FEAS` is PROVED-CONSTRUCTIBLE (choose `beta_B = 1/7`, then `0 < gamma^2 <= 15/(49 D')`); the remaining audit cut is `{BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47}`. The compressed display `{BAL, R47}` is valid only when `BAL` explicitly abbreviates the four printed/reading obligations and `UV_FEAS` is discharged.

**Missing actual-Wilson input:** E_SEED itself at one admissible `ell_0`; plus the existence/OS package. **Label:** PROVED-CONDITIONAL; actual-Wilson E and mass gap OPEN.

## 2. card C01: tuned-box to E and exact block-class ceiling

**Master finite-box equivalence (PROVED, exact algebra).** For the normalized positive transfer spectrum, with `c = 1/8192`, `delta = e^c - 1`, `a_* = log(1/delta)`:
`X_T <= c  <=>  theta_T <= delta  <=>  q_T - log M_eff >= a_*`.
Constants: `c = 1/8192 = 1.220703125e-4`; `delta = 1.2207776338377107...e-4`; `a_* = 9.010852311502157...` (the older `9.010852311503` is off by `8.4e-13`).

**Tuned-box consumer criterion.** For `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`:
- `Phi_*(1/8192) = 2.7942523523e-5 < 2/137`.
- `x_*^E`, the positive root of `Phi_*(x) = 2/137`, satisfies `x_*^E in (0.00271157,0.00271158)`; the rational `x_0^E = 13/5000` is a certified sufficient alternative (`Phi_*(13/5000) < 2/137`); `e^{x_*^E} - 1 in (0.002715249,0.002715260)`.
- `Phi_MAC(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{2^{3+i} x} - 1)^2)` is a different function: `Phi_MAC(1/8192) = 2.3014909716e-4`; do not identify it with `Phi_*`.
- Wall-I dyadic window: `delta10_max = (25/1708)(3416/3425)^{1024} = 9.8926626483e-4`; `delta11_max = (25/1708)(3416/3425)^{2048} = 6.6861e-5`; exact ordering `delta11_max < 1/8192 < delta10_max < 13/5000 < x_*^E`. The inherited `delta10_max < 1/8192` is FALSE; the repair is `j = 11`.

**Exact block-class ceiling (PROVED, finite-dimensional one-sided block/PSD class).** For the 4D SU(2) Wilson spatial `(1,1,1)` slice at any `beta > 0`, cutoff `N >= 1`, and integer `T >= 1`, over the block/PSD class `0 <= K <= e^{3 beta} I`:
`sup_K X_T(D^{1/2} K D^{1/2}) = log dim H_N`,
attained by `K* = e^{3 beta} D_min D_P^{-1}` on the retained block and `0` on the omitted block. Exact dimensions: `dim H_N = 15, 99, 421, 1359, 3633, 8470, 17802, 34497, 62623, 107745, 177255, 280735` for `N = 1..12`; `log 15 = 2.708050201102...`, `log 1359 = 7.214504414151...`, `log 280735 = 12.545166442856...`, all `> c`. The extremal spectrum has `q_T = 0`, `M_eff = dim H_N - 1 >= 14`, so `q_T - log M_eff < 0 < a_*`.
**Scope:** `K*` is diagonal in the electric basis, not the actual Wilson multiplication operator, and violates `K >= e^{-3 beta} I`. This is an exact obstruction to block/PSD-only proofs, not a counterexample to actual Wilson.

**Missing actual-Wilson input:** an actual-Wilson bound `X_T <= c` at one pinned tuned box (or `(B_*)`), the continuum lifting `(P)_s`, and floor/tuning identification. No implication to `(H2)_diag` follows. **Actual-Wilson tuned-box target OPEN.**

## 3. card H2-1: diagonal (H2)/BP_loc-to-gap contract and compression frontier

**Quoted coarse input (H1, Corollary 166 range).** For `k >= 12`, `b = 2^k`, `0 <= beta_k <= k + 2`, `n_0 >= 2`, even `L_{0,k}` with `2 n_0 + 4 <= L_{0,k} <= exp(2^k/(17 k))`, the SU(2) Wilson straight-path block-variable law satisfies `BP(n_0, 1/2)`.

**(H2)_diag (OPEN for actual Wilson).** On the dyadic tower `(mu^{(j)}, c_j)` with `n_j = 2^j n_0`, for all real `f in A^{(j)}`:
`mu^{(j)}(Var(f | c_j)) / C_{A,j} + E^{c_j}_{n_{j-1}}(F_f) / C_{B,j} <= E^{(j)}_{n_j}(f)`,
with uniform `C_{A,j} <= C_A < infinity`, `Gamma >= 1`, and `prod_{i=j}^k C_{B,i} <= Gamma`. Physical `(H2)` is stated on the gauge-invariant space `A'`.

**Theorem H2-1 (PROVED-CONDITIONAL; arithmetic PROVED).** Assume H1, `(H2)_diag(C_A, Gamma)`, a diagonal Def.-44 limit that exists and is nontrivial (`H != C Omega`), and uniform Z/AC regularity. Then:
- `BP(n_k, varpi)` holds with `varpi = min(1/2, 1/C_A) / Gamma`.
- The repaired Theorem A'/B2 gives the continuum spectral gap
  `m_*^imp = varpi / (16 e^2 ell) = min(1/2, 1/C_A) / (16 e^2 Gamma ell)`.
- The older general rate is `m_* = 16 varpi / (625 e^2 ell)`; exact ratio `m_*^imp / m_* = 625/256 = 2.44140625`.
- Route ceiling: `varpi <= 1/2`, with equality iff `C_A <= 2` and `Gamma = 1`; hence `m_*imp <= 1/(32 e^2 ell) = 0.004229228.../ell` and `m_* <= 8/(625 e^2 ell) = 0.001732292.../ell`. Increasing `C_A` past 2 cannot help; `Gamma > 1` loses linearly.
- Corollary 102 literal ceiling: `8/(625 e^2) = 0.001732... < log(3425/3416) = 0.002631...`, so the literal Corollary-102 constant cannot reproduce the Smith direct-chain coefficient; the repaired constant exceeds it only if `varpi > 16 e^2 log(3425/3416) = 0.31107...`. This is a ceiling of the quoted conditional theorem, not a Wilson sharpness claim.

**Gauge-compression frontier (PROVED, finite-torus operator algebra).** Let `Pi` be the fine gauge average, `A' = Ran Pi`. Then `L^2(mu') = A' oplus A'^perp` is reducing, and
`S^{full}(n',n; C_A, C_B)  <=>  S^{gi}(n',n; C_A, C_B) and C_A >= 1/lambda_min^perp`.
Hence `C_A^{min,full} = max(C_A^{min,gi}, 1/lambda_min^perp)`, `C_B^{min,full}(C_A) = C_B^{min,gi}(C_A)` above the floor, and `lambda_min^perp <= 1` universally. At product Haar `lambda_min^perp = 1`, so at zero coupling the full-space inflation is exactly `(n'+2)/n'` in `C_A` only (`C_B` unchanged). `C_B^{min} = 1` is a uniform large-torus infimum, not a fixed-torus lower bound (exact 2D Z2 `4x4 -> 2x2` fixed-torus value is `1/4`).

**Missing actual-Wilson inputs:** `(H2)_diag` (uniform in `k,j,L_0`, including every intermediate non-Wilson law), all-tori `(H1)` or the quoted diagonal-range audits, existence/nontriviality of the Def.-44 diagonal limit, and observable regularity. **Neutrally separated from E:** no implication `E -> (H2)_diag` or `(H2)_diag -> E` is proved. **Actual-Wilson (H2)_diag, BP_loc, mass gap OPEN.**

## 4. card BP-1: corrected layered BP_loc, (H2) separators, and actual-Wilson avoiding property

**Theorem BP-1 (PROVED, constrained pure-link layered class; arbitrary compact group G, real central mean-zero g, 0 < m ||g||_inf < 1).** With the exact latent-posterior phase rule and exterior-sector orthogonality, the all-lines layered measure satisfies
`BP_loc(n', varpi)` with `varpi = 1 - m^2 beta_{n'}(g)^2`, contraction exponent `(1 - m^2 beta_{n'}(g)^2)(n_0/L_0)^4`, where
`beta_n(g) = max_{rho: c_rho != 0} |c_rho| / d_rho^{(n+1)/2}`, `c_rho = int_G g(h) conj(chi_rho(h)) dHaar(h)`.
- SU(2) classes: `beta_{n'}(g)^2 <= v / 2^{n'+1}`, giving `BP_loc(n', 1 - m^2 v / 2^{n'+1})`; at `m = 1/2, n' = 4`, `g = Tr_fund`, `varpi = 127/128`. Sign character (`beta = 1`): `varpi = 1 - m^2 = 3/4` at `m = 1/2`.

**Refuted inherited constant (COUNTEREXAMPLE, exact finite model).** The inherited odd-set phase cancellation and per-cube bound `||P_x phi||^2 <= m^4` are false. At `m = 1/2`, one hit line with two non-hit lines (`K_t = 2`) gives `||P_x phi||^2 = m^2 E[delta_out^2] = (1/4)(2/5) = 1/10 > 1/16 = m^4`. Every legal 4D geometry has `K_t = M^2 - n'^2 >= 240` non-hit lines per cube slice (>= 176 in the non-path model), where `E[delta_out^2] > 0.999999`; the true per-cube ceiling is `m^2 beta_{n'}(g)^2`, sharp as `K_t -> infinity`. The proof and citations of `BP_loc(n', 15/16)` are WITHDRAWN; the two-line toy (`K_t = 1`) was degenerate (`m^2 E[delta^2] = m^4`).

**Separator (PROVED/COUNTEREXAMPLE, constrained pure-link class).** General non-path real-class-function forward separator: `Var(f_4) >= m^2 v^2`, `E'_{n'}(f_4) <= v b^4 n_0 / ((b^2 - 1)^2 L_0)`, so every split forces
`C_A >= ((b^2 - 1)^2 / b^4) m^2 v L_0 / n_0 -> infinity`.
Coefficients at `b = 2, 4, 8`: `9/16, 225/256, 3969/4096`; at `b = 2, m = 1/2, v = 1`: `C_A >= (9/64) L_0/n_0`. The all-lines sign model gives `C_A >= (9/16) m^2 L_0/n_0` (`9 L_0/(64 n_0)` at `m = 1/2`), independently of the withdrawn phase bound. The deterministic common-mode model has `BP_loc(n', 1)`, `E' = 0`, `Var > 0`, `C_A = +infinity`. Hence `E + FVC + (H1) + RP/rank-one transfer + BP_loc(n',1) does NOT imply (H2)_diag` in this class.

**What avoids the separators (not a proof).** Actual finite-beta 4D SU(2) Wilson has isotropic temporal-spatial plaquette curvature coupling `exp(beta_W Re tr U_p)`, full 4D Gibbs locality, non-rank-one transfer, and no decoupled wrapping-line holonomy. The separators have independent time layers, no temporal plaquettes, rank-one transfer, and free wrapping-line labels. **Actual-Wilson BP_loc, (H2)_diag, E remain OPEN.**

## 5. card M0: the one-cube route

**M0-GAP (PROVED abstract short core; PROVED-CONDITIONAL on the v4 chain; actual inputs OPEN).** On `Lambda_1(T) = (2T)^3 x T` and `Lambda_2(T) = (2T)^4`, let `psi_T = 2 log Z_{Lambda_1(T)} - log Z_{Lambda_2(T)} >= 0`. If `(M°)`: `psi_T <= 1/4097` holds along the tuning with `T_0 <= N t_0` and `t_0 > 0`, then the vacuum is unique and `spec H subset {0} union [Delta, infinity)` with `Delta = t_0^{-1} log(63/32) > 0.677/t_0` (`log(63/32) = 0.6773988...`). The v4 Theorem 1 chain derives `(M°)` from `(W) + Z*` or the pressure ladder `(P)`. `1/4097 < 2/137` is only a scalar ordering (`8194/137` ratio), not a strength comparison; `(M°)` is a different observable from `E` and `(H2)`. **`(M°)`, `(P)`, `(W)`, actual existence and mass gap OPEN.**

## 6. selected other results relevant to E / mass gap / (H2)

- **B_eff residual logic (PROVED algebra; COUNTEREXAMPLE in exact analytic model class).** Under the conditional existence-side bundle, with `Delta0 = c_2^0 - B_L` and `Delta_fb = L(V_inf) + Q(V_inf,V_inf)`, `B_eff - B_L = Delta0 + Delta_fb`; hence `B_eff = B_L` iff `Delta0 + Delta_fb = 0`, and `B_eff <= B_L` iff `Delta0 + Delta_fb <= 0`. The inherited "`B_eff = B_L` iff (R1) and (R3)" is FALSE as an equivalence; `(R1)` and `(R3)` are sufficient but not necessary. Exact compensation witness: `u' = u - A - (B_0 + ell R)/u`, `R' = lambda R + mu`, `lambda = 1/2`, `mu = 1/50`, `ell = 5/8` gives `R_* = 1/25`, `ell R_* = 1/40`, `B_eff = B_0 + 1/40`; at `B_0 = B_L - 1/40`, `B_eff = B_L` while both clauses fail. Pinned single-plaquette/Gaussian cancellation roots: `tau_pm = 167/96 +/- 4 sqrt(D)` with `c_2^pure = 1507/6144`, `L = -167/384`, `Q = 1/8`, `||F||_inf = 5/8 < 1`, `ell((I-F)^{-1}) = 400/529`; `tau_1 = 0.2370469982...`, `tau_2 = 3.2421196684...`. Minimal missing lemma for the existence-side route is the single scalar `(M0)`: `Delta0 + Delta_fb = 0` (or `(M<=)` for containment). **No edge to E, (H2), or the mass gap; actual-Wilson inputs OPEN.**
- **n^{-2} finite-horizon SDPI optimizer (PROVED algebra; PROVED-CONDITIONAL consumer rates; actual inputs OPEN).** For the `n^{-2}` closure `C_B^{**}(n_j;m) = (1 + K_0/n_j)(1 + r K_1/(n_j^2 - K_1))`, exact finite-horizon threshold formulas hold: `K_1^{(1,2)} = n_0^2(1-a)^2/u_0^2`, `K_1^{(2,2)} = n_0^2(sqrt(73)-5)/6` at `a = 0`; benchmark `(K_0,K_1,n_0,a) = (0,1,2,0)` gives `Phi_1 = 3/10`, `Phi_2 = 9/34`; `K_1^{(k,2)} downarrow K_1^{**} in (2.08344886, 2.08344887)`. Using the infinite-horizon optimizer at finite scale is strictly suboptimal: at `K_1 = 11/5`, `k = 2` the finite optimizer is the boundary `m = 1` while the infinite optimizer is interior `m in (1.033,1.034)` (`Phi_2` gap `> 1.15e-4`). All actual-Wilson `(M1)-(M4)`, all-tori `(H1)`, and A' side conditions remain OPEN.
- **weight-6 OPE multiplicity (PROVED finite B4 computation; non-load-bearing for E/H2).** Actual `B4` first-order multiplicity is `889` in `V_6` of dimension `500`; `1048` is the exact bosonic-quotient value in `V_6bos` of dimension `590`; `1373` is the ambient `V_6big` value of dimension `780`. Splits: `1373 = 36 + 632 + 705`, `1048 = 36 + 632 + 380`, `889 = 36 + 473 + 380`, `1373 - 889 = 484 = 159 + 325`, `780 - 500 = 280 = 90 + 190`. Any nonzero actual value forces `sigma = 1`, `kappa < 1`; actual-Wilson OPE/density/Ward inputs remain OPEN.

## 7. Errata and overclaim register

| # | Inherited / conflicting statement | Verdict | Corrected consumer statement |
|---:|---|---|---|
| 1 | `BP_loc(n', 15/16)` proved from "even matched sets only" and `||P_x phi||^2 <= m^4` | COUNTEREXAMPLE to proof/constant; PROVED replacement in constrained layered class | Exact witness `1/10 > 1/16` at `m = 1/2`; per-cube ceiling `m^2`; corrected `BP_loc(n', 1 - m^2)` (general `1 - m^2 beta_{n'}(g)^2`; SU(2) `127/128` at `m = 1/2, n' = 4`); `15/16` citations withdrawn. |
| 2 | Wording "full gauge-invariant `BP_loc(n', 1 - m^2)` remains OPEN" | Scope correction | The constrained pure-link layered-class theorem is PROVED (sign-character and general real-class-function/SU(2)-class versions). Only the actual finite-beta 4D SU(2) Wilson `BP_loc` remains OPEN. |
| 3 | `K_W = 1`, `K_W >= 1`, `K_W >= 5/6`, Lemma L `L(g) <= 1/n'` | REFUTED in product-Gaussian testbed | `K_W >= 2` (sup, from 8-star `R_w = 2n'/(n'+8) -> 2`); `K_W = 1/4` and `K_W = 1` refuted; sharp `K_W` OPEN in `[2, infinity)`; `L = 2/(n'+8) > 1/n'` for `n' > 8`; 4-star corrected to `R_coh = (n'^6 - n'^3/4 + 15/256)/(n'^3 + 15/256)`, `R_w = (n'^6 - n'^3/4 + 15/256)/(n'^6 + 2n'^5 - n'^2/16)` (at `n' = 4`: `1044495/16399`, `1044495/1572608`). Stale C06 sample arithmetic using `K_W = 1` is superseded. |
| 4 | Stale tuned-box constants: `a_* = 9.010852311503`; `delta10_max < 1/8192`; `Phi_vol` mixed with `Phi_*`; `O(864)`; `T_cert(2) = 32` | ERRATUM / stale constants | Use `a_* = 9.010852311502157...`; `delta10_max = 9.8926626483e-4 > 1/8192`, repair `j = 11` (`delta11_max = 6.6861e-5 < 1/8192`); `Phi_*(1/8192) = 2.7942523523e-5` versus `Phi_MAC(1/8192) = 2.3014909716e-4` (distinct); `O(864)` has zero seed occurrences; canonical `T_cert(2) = 30` supersedes `32`; `T_cert(1.5) = 17`; `x_*^E = 2.7115718183e-3`; `delta = 1.2207776338377107e-4`. |
| 5 | E-card v1 only quotes Smith printed `C_* = 1708/25`, gap `> 0.0026312/ell_0` | SHARPENED, not refuted | Quote v2 exact optimum `C_opt = 68.1822091741044...`, `q_opt = 0.9953607178701...`, gap `> 93/(20000 ell_0) = 0.00465/ell_0`; keep Smith `1708/25`, `3416/3425`, `0.0026311958/ell_0` as valid fallback. Do not mix `C_*` and `C_opt` in `q`. |
| 6 | `m_*`, `m_*^imp`, Corollary 102 constants conflated or `e^2` dropped | Statement-fidelity correction | `m_* = 16 varpi/(625 e^2 ell)`; `m_*imp = varpi/(16 e^2 ell) = min(1/2,1/C_A)/(16 e^2 Gamma ell)`; ratio `625/256`; route ceiling `varpi <= 1/2` (iff `C_A <= 2, Gamma = 1`); literal Cor-102 coefficient `8/(625 e^2) = 0.001732... < log(3425/3416) = 0.002631...`; repaired coefficient exceeds it only for `varpi > 0.31107...`. |
| 7 | Full-space `(H2)` treated as physical without the compression floor; `C_B^{min} = 1` treated as fixed-torus bound | COUNTEREXAMPLE / clarification | Full `(H2)` iff gauge-invariant `(H2)` and `C_A >= 1/lambda_min^perp >= 1`; state physical `(H2)` on `A'`; `lambda_min^perp <= 1`; product Haar gives `= 1`; fixed 2D Z2 `4x4 -> 2x2` has `C_B^{min} = 1/4`; `1` is only a large-torus infimum. |
| 8 | Cross-route implications `E => (H2)_diag`, `(H2) => E`, `M°` comparable to `E` | No implication proved | `E + FVC + (H1) + RP/rank-one + BP_loc(n',1) not=> (H2)_diag` in constrained pure-link layered class; `(H2) + BP_loc not=> E` in flat-coarse finite-group laws; `(M°)` is a distinct observable; `1/4097 < 2/137` is only scalar ordering. |
| 9 | Existence frontier `{BAL, R47}` | ERRATUM (collapsed frontier) | Expanded frontier `OS_BASE = {BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47, UV_FEAS}`; `UV_FEAS` PROVED-CONSTRUCTIBLE; audit cut `{BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47}`. |
| 10 | `B_eff = B_L` iff `(R1)` and `(R3)` | FALSE as equivalence; PROVED correction | `B_eff - B_L = Delta0 + Delta_fb`; equality iff `Delta0 + Delta_fb = 0`; `(R1)` and `(R3)` sufficient not necessary; exact compensation witnesses; minimal missing lemma `(M0)`. |
| 11 | Non-load-bearing existence-side constants: `M = 32` normal-form remainder; `kappa_V = min(kappa0/2, delta0/16)`; `p0 = 6` | Superseded / erratum | Row-sum gives `M = 20`; torus split `kappa_V = min(kappa0/2, 3 delta0/16)` with `O(ell^8)` inside ball; fixed-rate six-leg optimum `p0 = 24`; `T1/T5` thresholds are NUMERICAL proof-route thresholds, not Wilson dynamical bounds. None changes any E/H2 constant. |
| 12 | External full-claim artifacts read as 4D SU(2) mass-gap proofs | Source-level verdicts (from external synthesis) | The strongest external Lean package excludes mass gap and uniqueness (subsequential); 3D scalar-QED, 3D SU(2), 2D LSI, 4D Z2 heat-bath and 4D SU(3) plaquette interval are not 4D SU(2) Wilson theorems; the full-claim finite-tori Lean repo states its first strip beyond `beta = 0.3626` is not proved, so treat as conditional; restricted deposits are log-only; cite-only for unlicensed repos. No external result closes any actual-Wilson leaf. |
| 13 | Weight-6 multiplicity values `1373`, `1048`, `889` used interchangeably | Adjudicated finite values | `889` actual B4 dictionary (dim 500); `1048` bosonic quotient V6bos (dim 590); `1373` ambient V6big (dim 780). Non-load-bearing for E/H2. |

## 8. Final actual-Wilson status statement

Actual 4D SU(2) Wilson existence, uniqueness, continuum construction, mass gap, and Clay remain OPEN. The exact targets E (`D_N(h;ell_0) <= 2/137`), `(B_*)`, `(B_tun)`, `(H1)` all tori, `(H2)_diag`, `BP_loc`, `(M°)`/`(P)`, coherence `R_coh`, fibre margin `alpha_D`, SDPI Gram `(M1)-(M4)`, `(O4c)`, `(SI+)`, `B_eff = B_L`, `(I1)`, `(I2)`, Wightman/OS reconstruction, and every named actual-Wilson bridge input are OPEN. No result in this wave promotes a model-class, finite-group, finite-dimensional, constrained pure-link, or conditional statement to an actual 4D SU(2) Wilson theorem.

**Exact checks.** Accompanying pure-stdlib deterministic check script recomputes the exact rational constants (`C_opt`, `q_opt`, `s_opt` bracket, `C_*`, `q`, `Phi_*`, `Phi_MAC`, `x_*^E`, delta thresholds, `m_*` ceilings, `beta` rates, separator coefficients, coherence formulas, wave delta arithmetic) and ends `SUMMARY PASS=72 FAIL=0 TOTAL=72`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
