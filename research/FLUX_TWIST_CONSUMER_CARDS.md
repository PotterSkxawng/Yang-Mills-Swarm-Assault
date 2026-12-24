# Flux/twist sector data as consumer input: theorem cards for E, the mass gap, and H2, with scope enforcement and overclaim corrections

## Integrator card

- **Claims and labels.**
  1. **Consumer theorem cards (this report's packaging; all labels inherited and rechecked):** four ready-to-use cards - `E-1` single-box twist-to-trace criterion (`PROVED`, finite-N exact algebra), `E-2` calibrated single-box-to-Smith-E consumer chain (`PROVED` finite-N algebra plus `PROVED-CONDITIONAL` on named actual-Wilson inputs), `MG` mass-gap card (all arrows `PROVED-CONDITIONAL` on the existence/OS interface `(I)`), and `H2` block-averaging card (`PROVED` non-arrow from single-box data; missing inputs named; `OPEN`).
  2. **Scope audit and errata (`PROVED` arithmetic/text audit):** five corrections to seed/campaign text: (a) S2 shape table finite saturated subset count is 20 (4 with K=3/2, 4 with K=5/4, 11 with K=1, 1 with K=7/8), plus 11 blind = 31 total, not 15 finite; (b) a single-box trace implication must not be labelled `(B^o)`, which is a moving-box quantifier statement; (c) continuum transfer of sector-resolved data requires sector convergence `(P_sec)`, not trace-only `(P)`; (d) E's necessary twist bound `r >= 0.99817518` is strictly weaker than the C04 all-seven sufficient threshold `r_all = 0.99986050` and must not be cited as supplying it; (e) plain tensoring of an `X=c` orbit kernel with a neutral block of excited trace `z>0` gives `X = c + log(1+z) > c`, so fixed-`z` sharpness of the orbit trace/gap bound uses an explicit 16-state positive kernel (or rescaled flux trace), not naive tensoring; the bound statement itself survives.
  3. **Separator arithmetic for H2:** the pure-link flat-refinement block model (X = 3 log 2 = 2.0794 > c, D = 45 log 2 = 31.19 > 2/137, C_A = C_B = Gamma = 1) and the rank-one i.i.d. time-slice model (X_T = 0 for every T, BP_loc fails) are verified; they show no single-box flux/twist trace statement implies H2/BP_loc and H2/BP_loc does not imply X <= c.
- **Scope.** Finite-N exact transfer algebra; positive centre-graded kernel class for sharpness/separators; consumer implications conditional on named actual 4D SU(2) Wilson inputs. No actual Wilson `z_N`, `r_{k,N}`, `E_{e,0}`, `(P_sec)`, `(B_tun)`, `(H2)_diag`, or Clay mass-gap value is proved; all actual-Wilson targets stay `OPEN`.
- **Constants.** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765e-4`; `L = log(1/delta) = 9.010852311502157`; `L+log2 = 9.7039994921`; `L+log3 = 10.1094646002`; `r_min = (1-delta)/(1+delta) = 0.999755874275555`; `r_1c = 0.999918624758518`; `r_23 = 0.999902349710222`; `r_13 = 0.999877937137777`; `r_all = (7-delta)/(7(1+delta)) = 0.999860499586031`; `r_c = 0.999837249517037`; `D_* = 2/137 = 0.0145985401459854`; `eta_* = e^{1/2055} - 1 = 4.867364226148e-4`; `C_opt = 2054.50004055`; `t0 = 0.00091324251713`; `log(1/t0) = 6.998509086`; `Phi_vol(1/8192) = 2.3014909717e-4`; `Phi_*(1/8192) = 2.7942523523e-5`; `x_crit(Phi_vol) = 9.5442790266e-4`; `x_* = 2.7115718183e-3`; `R_* = 5.1707905627`; `2R_* = 10.3415811`; `30c = 15/4096 = 0.003662109375`; `30c/D_* = 4110/16384 = 0.2508544922`.
- **Artifacts.** `REPORT.md`, `bridge_audit.py` (pure Python 3 stdlib, deterministic, no seed imports), `bridge_audit.log`, `run_audit.py`.
- **One-line public summary.** Consumer-ready theorem cards and exact constants for E, the mass gap and H2 built from finite-volume flux/twist sector algebra, with actual-Wilson scope enforced and five textual overclaims corrected.
- **Opening exploited -> result -> ledger change.** Shape-resolved twist/orbit algebra and anisotropic sector seeds -> four consumer cards with exact constants and named missing dynamical inputs, five errata/overclaim corrections, and machine-checked separator arithmetic -> `C04-L8` moves from `OPEN` to "bridge cards supplied (`PROVED` finite-N algebra / `PROVED-CONDITIONAL` continuum / exact missing inputs named)"; `C04-L1..L7` stay `OPEN` for actual Wilson data.

---

## 1. Consumer-ready theorem cards

Notation throughout: finite spatial rectangular 3-torus, normalized reflection-positive Wilson transfer operator `R` on the gauge-invariant Hilbert space, time power `R^T`; commuting centre twists `C_k` (`k in Z_2^3 \ {0}`), projections `Pi_e`, `Z_e = Tr(Pi_e R^T)`, `Z = sum_e Z_e`, `p_e = Z_e/Z`, `z = Z_0 - 1`, `p_flux = 1 - p_0`, `q = p_flux/(1-p_flux)`, `r_k = Tr(C_k R^T)/Z`, `d_k = 1 - r_k`, `X = log Z`. All identities below hold for every finite `N, beta, T` with no cubic assumption.

### Card E-1 - Single-box twist-to-trace criterion (`PROVED`, finite-N exact algebra)

**Input.** `A` with `0 <= A <= delta`, a nonempty twist set `S subset Z_2^3 \ {0}`, and defects `d_k <= eps_k` for `k in S` satisfying `sum_k w_k eps_k <= (delta - A)/(1+delta)` for a dual-cover weight `w >= 0` obeying `2 sum_{k: k.e=1} w_k >= 1` for all `e != 0` (uniform defects: `eps_k <= (delta-A)/(K_S(1+delta))`, `K_S in {3/2, 5/4, 1, 7/8}` by GL(3,2) orbit; `K_S = infinity` iff rank(S) < 3).

**Conclusion.** If `z <= A` then `X <= c = 1/8192`. Equivalently `p_flux <= (delta-A)/(1+delta)`; and `X <= c` iff `z + phi <= delta` iff `p_flux <= (delta-z)/(1+delta)`. The constant `K_S` is sharp at `A=0` by pure-orbit kernels and at fixed `A` by the rescaled-vertex kernel (flux trace `(1+delta)/(1+A)`) tensored with a neutral block of trace `1+A`, giving total trace `1+delta` (`X=c`), all entries strictly positive. Plain tensoring of an `X=c` kernel with a neutral block at `z>0` gives `X=c+log(1+z)>c` and is not used.

**Exact thresholds at `A = 0` (uniform defects):** `r_k >= 1 - delta/[K_S(1+delta)]` gives `r_1c`, `r_23`, `r_13`, `r_all` above. Minimal sufficient sets: generic boxes need a spanning triple (a basis, `K=3/2`); cubic boxes need only one axial twist class (all three axial twists equal, `K=3/2`); S2 boxes need a size-3 saturated union with `K=3/2` (no single twist orbit works).

**Missing dynamical input.** Actual Wilson values/bounds of `z_N` and `r_{k,N}` on the witnessing box, with a spanning `S` (or cubic axial class). NOT supplied by algebra.

### Card E-2 - Calibrated single-box data to Smith E (`PROVED` finite-N algebra; `PROVED-CONDITIONAL` continuum)

**Input (named actual-Wilson data).** (i) `(C04-Witness)`: on the witnessing finite box along the admissible principal/tuning sequence, actual Wilson satisfies Card E-1 for some `A <= delta`, spanning `S`, with `z_N <= A` and twist defects below threshold. (ii) Quantifier/pinning and trajectory alignment to the fixed physical side (`M2`/admissibility; the v4 moving-box quantifier `T_0(N) <= N t_1` uses `(B^o)` along tuning). (iii) For the continuum reading, sector-resolved convergence `(P_sec)` plus `(CTL)_s`/trajectory matching.

**Conclusion (two exact consumer routes).**
1. *Single-box route at `c`:* Card E-1 gives `X <= c` on the witness box. Universal MAC(2) for simple positive torus systems (PSTS) then gives on the doubled box
   `D <= Phi_*(c) = 2.7942523523e-5 < 2/137 < D_*` (sharper than `Phi_vol(c) = 2.3014909717e-4 < 2/137`).
   With v4 Theorem 13(a) ascent and fixed enlarged admissible side `t_1/t_0 >= R_* = 5.1707905627` (integer `6` works; `5` fails; `ell_0 = 2 t_1`, `ell_0/t_0 >= 10.34158`), this yields Smith `E` at fixed side (`PROVED-CONDITIONAL` on (ii)).
2. *Four-torus FVC route:* apply Card E-1 on the four FVC tori (`T_0` cubic weight 8, `T_1,T_2` S2 weights 4, 2, `T_3` cubic weight 1) with neutral trace `z_i^* = Theta_i e^{-m_i(ell_0 - t_{0,i})}` and twist threshold at `x_i`: sufficient iff `sum_i w_i 2 log((1+z_i^*)(1+q_i^*)) <= 2/137`. Uniform `X_i <= c` gives `30c = 15/4096 = 0.003662109375 < 2/137` (ratio `4110/16384 = 0.2508544922`, slack `0.01093643`); uniform FVC-optimal `x_i = 1/2055` gives `30/2055 = 2/137` exactly (`X_i <= eta_* = 4.8673642261e-4`). Per-torus defects `delta_i = D_*/w_i` must not be inserted; allocate `x_i` or `log(1+q_i^*)`.

**Label.** `PROVED` finite-N algebra and arithmetic; `PROVED-CONDITIONAL` on (i)-(iii); actual `(C04-Witness)`, FVC_Wilson, `(P_sec)` remain `OPEN`.

**Consistency check (no circularity).** Smith `E` (`D <= 2/137`) implies only the necessary twist bound `r >= sqrt(2e^{-1/548}-1) = 0.9981751815` (torus 0), which is 0.0016853 *below* `r_all = 0.9998604996`. Thus `E` does not imply Card E-1's sufficient threshold; the card is a strictly stronger quantitative witness, not an equivalent restatement.

### Card MG - Mass gap (`PROVED-CONDITIONAL` only)

**Input.** Existence/OS interface `(I)`: a nontrivial continuum limit along the chosen tuning with the Def.-44/OS axioms (Hilbert space, vacuum, `H >= 0`, dense fields, two-point limits, nontriviality). No finite-box estimate supplies `(I)`.

**Conclusion (each route ends in `0 in spec(H)` isolated and `spec(H) subset {0} U [m, infinity)`).**
- **Route 1 (from Card E-2(1)):** actual `(C04-Witness)` at the witness box + ascent/pinning -> Smith `E` -> uniform gap on dyadic boxes via Smith Lemma 10.75: `q = C_* delta_0 <= 3416/3425 = 0.997372262 < 1` with `C_* = 1708/25`, `gap(H_{T^(j)}) >= ell_0^{-1} log(1/q) > 0`, plus thermal bound -> Hypothesis 10.16/Smith Theorem 10.18 -> gap. (`log(1/q) > 0`; exact value from `3416/3425`.)
- **Route 2 (from v4 `(B^o)`):** actual `X <= 1/8192` along a v4 tuning with `T_0 <= N t_0` gives lattice transfer gap `>= T_0^{-1} log(63/32) >= Delta/N`, `Delta = t_0^{-1} log(63/32) > 0`, passed to every Def.-44/OS limit under `(W)`/`(W_lim)` and `(I)`.
- **Route 3 (block-averaging route, independent of E):** for SU(2), `(H1)` (coarse BP) is supplied on diagonal tori by quoted Cor. 166 (`k >= 12`, `0 <= beta_k <= k+2`, `L_{0,k}` in range); then `(H2)_diag` with uniform `C_A < infinity` and product `Gamma < infinity` gives diagonal `BP` with `varpi = min(1/2, 1/C_A)/Gamma`, hence `BP_loc`, and the repaired Theorem A' yields `m_*^{imp} = varpi/(16 e^2 ell)` for canonical smeared observables, conditional on a separate diagonal Def.-44 limit, existence/nontriviality, and observable AC regularity. (Coarser `BP_loc` rate `16 varpi/(625 e^2 ell)` before the `n_k -> infinity` step.)

**Missing dynamical input.** Route 1/2: actual `(C04-Witness)` / `(B^o)` along tuning (equivalently Smith `E`/FVC_Wilson on actual 4D SU(2) Wilson), plus `(P_sec)` for continuum transfer; Route 3: `(H2)_diag` for all intermediate non-Wilson dyadic laws with uniform constants, plus diagonal Def.-44 existence/nontriviality/regularity. All `OPEN`; no unconditional mass-gap claim.

### Card H2 - Block-averaging H2 / `(H2)_diag` (`OPEN`; `PROVED` non-arrow from single-box data)

**Exact target.** `(H2)_diag`: for all `k >= 12`, `0 <= beta_k <= k+2`, diagonal even `L_{0,k}` in the Cor.-166 range, the straight-path dyadic tower (including intermediate non-Wilson laws) satisfies the split inequality `S(n_j, n_{j-1}; C_{A,j}, C_{B,j})` for every `j = 1..k`, with `C_{A,j} <= C_A < infinity` and `prod_{i=j}^k C_{B,i} <= Gamma < infinity`.

**What C04 single-box data supply.** None. The split inequality is a cross-scale conditional-variance/energy comparison on the cube-resampling chain; it is not a functional of a single-box transfer trace or twist ratio. Its geometry acts on the isotropic torus `Lambda_L^4` with `L >= 2n+4`, and the cube chain does not commute with the time transfer `R_{N,s}`.

**Separations (from the companion bridge audit, arithmetic rechecked here).**
- *H2/BP_loc does not imply C04 trace bound:* pure-link flat-refinement model has `(H2)` with `C_A = C_B = Gamma = 1` and `BP_loc(n_k, 1)`, yet every compatible box has `X = 3 log 2 = 2.07944 > c` and `D = 45 log 2 = 31.19 > 2/137`. It fails `X <= c` for every box.
- *C04 trace bound does not imply BP_loc/H2:* i.i.d. time-slice massless scalar has rank-one transfer `X_T = 0` for every `T >= 1` (satisfies any single-box trace bound), yet `BP_loc(n, varpi)` fails for every fixed `n >= 2`, `varpi > 0` on large `L`.

**Missing dynamical input.** `(H2)_diag` (or all-tori `H2-W` with `GS2-W`/`(G0)+(NG)`) for all intermediate non-Wilson laws, plus separate Def.-44 diagonal limit existence, nontriviality `H != C Omega`, and uniform observable renormalization/AC regularity. No implication `E => (H2)_diag` or `(H2)_diag => E` is proved; these are independent lanes.

---

## 2. Scope enforcement and overclaim register

Audited: the three prior-wave flux/twist seed reports (shape-resolved LP/aniso-2+1D tables; anisotropic free-rotor calculus; independent replication), the prior-wave campaign C04 and C02 dossiers, the campaign C04 ledger/dossier/lanes, and the companion reports available at audit time (consumer bridge, time-resolved sector gaps, cubic principal-box reduction, finite-N flux-vacuum ordering, scout map). All scope tags keep actual-Wilson values `OPEN`; the specific new sibling results confirm the discipline and two of the corrections below. Five text-level corrections are required:

| # | Source / location | Issue | Corrected text / label |
|---|---|---|---|
| 1 | Shape-resolved LP seed report, verdict item 3 ("S2 has 15 saturated subsets with constants ...") versus its own section 1 ("31 saturated nonempty subsets; four with K=3/2, four with 5/4, eleven with 1, the full set with 7/8; 11 blind") | Arithmetic inconsistency: 4+4+11+1 = 20 finite, not 15. Exact enumeration in `bridge_audit.py` (S2 element orbits sizes 2,2,1,1,1; all 31 unions; K from the 127-subset table) confirms **31 total = 20 finite + 11 blind**. | S2 has **20** finite saturated subsets: four `K=3/2` (minimal size 3), four `K=5/4`, eleven `K=1`, one all-set `K=7/8`; eleven are blind. Item 3's "15" is withdrawn. |
| 2 | Anisotropic free-rotor seed report, verdict item 2 ("if z <= A and r_k >= 1-eps ... then "(B^o)" holds whenever ...") | Label conflation: the cited inequality proves the single-box trace bound `X <= x` at one finite box; `(B^o)` also carries the moving-box quantifier `T_0(N) <= N t_0` along a tuning. This is the anisotropic free-rotor seed report's item 2 wording. | State "single-box `X <= c` (or `X <= x`) holds"; promote to `(B^o)` only with the v4 moving-box quantifier and trajectory/admissibility alignment (Card E-2). |
| 3 | The prior campaign C04 dossier item C04-03 ("`PROVED-CONDITIONAL` under (P)") and the campaign ledger/continuum shorthand "under (P)" | Sector-resolved statements `Z_e -> Z_e^*`, `r_k -> r_k^*` require sector-resolved convergence `(P_sec)`, not trace-only principal convergence `(P)`. The campaign C04 lane C04-L6 names `(P_sec)` explicitly. | Use `(P_sec)` (plus `(CTL)_s`/trajectory match where needed) for all continuum transfers of `Z_e, r_k, E_{e,0}`; `(P)` alone transfers only total traces `X`, not sector data. |
| 4 | Smith `E => TW` necessary twist bound used near flux/twist discussions (e.g. FVC necessary constants versus C04 sufficient thresholds) | `E` (`D <= 2/137`) forces only `r >= sqrt(2e^{-1/548}-1) = 0.9981751815` (torus 0), which is strictly weaker than C04's all-seven sufficient threshold `r_all = 0.9998604996` and the other thresholds. | Do not cite `E => TW` as implying a C04 twist threshold without the missing quantitative input. C04's threshold strictly strengthens what `E` gives; conversely C04 `X <= c` gives `D <= 2.794e-5 < 2/137` (much stronger defect control at the doubled box). |
| 5 | Shape-resolved LP seed report Theorem 2.1 proof/sharpness ("tensor the pure-orbit kernel at `X=c` with a neutral block of excited trace `z`") | Arithmetic error in the construction: tensoring multiplies traces to `(1+delta)(1+z)`, hence `X = c + log(1+z) > c` for every `z>0`. The trace/gap bound `Z_O <= (delta-z)/g`, `sE_{e,0} >= L + log(g m_e)` itself survives. | Fixed-`z` sharpness is realized by an explicit 16-state strictly positive cubic kernel (accepted from the companion cubic principal-box reduction; also verified here: a rescaled flux trace `(1+delta)/(1+A)` times neutral trace `1+A` gives `X=c` exactly). |

Corroborated during the audit: the cubic principal-box reduction proves `(P)` does not imply `(P_sec)` by an explicit same-spectrum kernel pair (independent support for correction 3) and supplies the fixed-`z` repair (row 5); the finite-N ordering report proves strict finite-N spectral zero-flux dominance unconditionally for every beta>0 and every finite rectangular torus, so only quantitative principal-box beta~1 ordering/gaps stay `OPEN`; the scout map independently reports S2 31 orbit-unions with 20 spanning/11 blind (agrees with correction 1) and records separate blind-row/series errata outside this report's seed set; the time-resolved gap report's genuine switching witness is in the abstract reflection-positive block class, not actual Wilson. Confirmed clean (no correction needed): factor-7 gap factor is absent from all orbit-gap statements (orbit size `g in {1,2,3}` only; `L`, `L+log2`, `L+log3`; `log(7/t_0) = 8.944419` is the old erroneous flux floor, correct generic zero-flux floor `log(1/t_0) = 6.998509`); zero-flux strict dominance `p_0 - p_e > 0` is unconditional; 2+1D Z2 tables, free-rotor switching, and the genuine thermal-switching witness are explicitly labelled toy/reduced/abstract-block class; sharpness kernels are positive centre-graded kernels, not actual Wilson transfer matrices; both companion reports keep actual-Wilson values and continuum transfer `OPEN`.

---

## 3. Independent audit (`bridge_audit.py`, run log `bridge_audit.log`)

Result: `SUMMARY PASS=84 FAIL=0` (pure Python 3 stdlib, deterministic, no seed imports). Sections:
- **A. Constants and consumer arithmetic:** exact rational bracket for `delta` (25-term series, width `< 1e-50`, tail `~1e-128`), `L`, `L+log2`, `L+log3`, `P`, all `r`-thresholds and their strict order, `1-e^{-2c} < 1/4096`, `E=>TW` comparison, `D_*`, `eta_*`, `C_opt`, root `t0` of `2log(1+q)-log(1+q^2)=1/548` (`0.000913242517134`; agrees with printed `0.0009132425` to 10 digits), `log(1/t0)`, `log(7/t0)`, `Phi_vol(c)`, `Phi_*(c)`, both `x_crit` roots, `R_*`, rank-2 `(B^o)`-not-`(M^o)` counterexample margin `4.468712e-8`, and `1/4097 <= 2/8192 - 3/8192^2` exactly.
- **B. Walsh dictionary:** exact rational identities `p_e = (1/8) sum_k chi_e(k) r_k`, `p_flux = (1/8) sum_{k != 0} d_k`, `p_e = (1/4) sum_{k.e=1} d_k - p_flux`, `p_0 - p_e = (1/4) sum_{k.e=1} r_k`, `d_k = 2 sum_{e.k=1} p_e`, on four rational probability vectors.
- **C. All-127-subset LP:** exact `GL(3,2)` orbit decomposition (168 linear maps; orbit sizes 28, 28, 7, 21, 7, 1 covering 92 spanning subsets; rank<3 classes 7 singles + 21 pairs + 7 lines = 35 blind); for every one of the 127 subsets exact transformed primal vertex `x` and dual certificate `y` are checked for feasibility (`x >= 0`, `d_k(x) <= 1` for `k in S`, `2 sum_{k.e=1} y_k >= 1` for all `e != 0`) and equality `sum x = sum y = K_S`; numeric `r_req(S;0)` for all orbits.
- **D. Shape tables:** S3 saturated values `{3/2, inf, inf, 1, 1, 5/4, 7/8}`; S2 31 saturated subsets with distribution `{3/2: 4, 5/4: 4, 1: 11, 7/8: 1, inf: 11}` (20 finite, 11 blind); orbit-gap constants `L`, `L+log2`, `L+log3`; no factor 7.
- **E. Witnesses (positive centre-graded class):** pure weight-1 orbit kernel (`X = c`, entries min `0.124985 > 0`), pure singlet kernel (`X = c`, `r_min` on K1+{7}, twists 1 on K2), all-seven `K_7(delta/7)` kernel (`X = c`, all twists `r_all`), bad endpoint `K_7(delta/(4-3 delta))` (`X = 2.1363282676e-4 > c`, all twists `r_min`, margin `9.156e-5`), fixed-`z` tensoring overshoot `(1+delta)(1+z)>1+delta` and scaled-vertex identity `((1+delta)/(1+A))(1+A)=1+delta`, twist-only neutral-block witness (all twists 1, `theta = 0.01`, `D = 0.15841 > 2/137`, `X = 0.00995 > c`).
- **F. Consumer cards:** `30c = 15/4096 < D_*`; exact ratio `30c/D_* = 4110/16384`; `log(63/32)` in `(0.67, 0.68)`; `q = 3416/3425 < 1`; `x_*/c` in `(22,23)`; H2 separator arithmetic `X = 3 log 2 > c`, `D = 45 log 2 > D_*`, and `X_T = 0 <= c`.

---

## 4. One-stop consumer constants

| Quantity | Value | Role |
|---|---:|---|
| `c = 1/8192` | `1.220703125e-4` | principal trace threshold |
| `delta = e^c - 1` | `1.220777633837710765e-4` | excess trace budget; `X<=c <=> z+phi<=delta` |
| `L = log(1/delta)` | `9.010852311502157` | singlet/generic orbit gap floor; also `(B_tun)` scale |
| `L + log 2` | `9.7039994921` | S2 pair-orbit gap floor |
| `L + log 3` | `10.1094646002` | cubic non-singlet orbit gap floor |
| `r_min = (1-delta)/(1+delta)` | `0.999755874275555` | bad-endpoint equal twist |
| `r_1c, r_23, r_13, r_all` | `0.999918624759, 0.999902349710, 0.999877937138, 0.999860499586` | K=3/2, 5/4, 1, 7/8 thresholds at A=0 |
| `r_c` | `0.999837249517` | cubic class pair threshold |
| `P = delta/(1+delta)` | `1.2206286222e-4` | max `p_flux` under `X<=c` |
| `D_* = 2/137` | `0.0145985401459854` | Smith E defect threshold |
| `eta_* = e^{1/2055}-1` | `4.867364226148e-4` | FVC-optimal per-torus trace threshold |
| `C_opt = 1/eta_*` | `2054.50004055` | FVC optimal constant (replaces 2055) |
| `t0 = f^{-1}(1/548)` | `0.00091324251713` | sharp FVC necessary `t_0` (torus 0) |
| `log(1/t0)` | `6.998509086` | FVC necessary zero-flux gap floor (torus 0) |
| `Phi_vol(c)` | `2.3014909717e-4` | first MAC transfer bound at `X=c` |
| `Phi_*(c)` | `2.7942523523e-5` | best MAC transfer bound at `X=c` |
| `x_crit(Phi_vol)`, `x_* = x_crit(Phi_*)` | `9.5442790266e-4`, `2.7115718183e-3` | sufficient thresholds for `D<=2/137`; `x_*/c ~ 22.2` |
| `R_*`, `2R_*` | `5.1707905627`, `10.3415811` | minimum `t1/t0` and `ell0/t0` for moving-box ascent |
| `30c`, `30c/D_*` | `15/4096 = 0.003662109375`, `4110/16384 = 0.2508544922` | four-torus uniform slack under `X_i<=c` |
| `(B^o) => gap rate log(63/32)` | `~0.6774` | lattice transfer gap `>= T0^{-1} log(63/32)` |
| Smith `q = 3416/3425`, `log(1/q)` | `0.997372262`, `~0.002631` | dyadic gap `>= ell0^{-1} log(1/q)` |

---

## 5. Ledger movement and remaining open items

- **C04-L8 (`Bridge to C01/C02/E with the exact missing dynamical input named`):** moves from `OPEN` to **bridge cards supplied**: `E-1`, `E-2`, `MG`, `H2` with exact constants, all hypotheses named, and concrete `OPEN` leaves. This packaging is complementary to the companion consumer-DAG report (which proves the parametric dual-cover theorem and full edge map); this report adds the standalone `E`/mass-gap/`H2` theorem cards, the scope/overclaim register, and independent all-127/orbit/separator checks. Actual-Wilson content of the bridge remains `PROVED-CONDITIONAL` / `OPEN`.
- **C04-L1, C04-L2, C04-L3, C04-L4, C04-L5, C04-L6, C04-L7:** unchanged `OPEN` for actual 4D SU(2) Wilson quantitative values `z_N, r_{k,N}, E_{e,0}`, beta~1 gap hierarchy and thermal flux-vacuum ordering, principal/sector convergence, anisotropic principal boxes, and FVC inputs. Strict finite-N spectral zero-flux dominance is `PROVED` unconditionally (sibling finite-N ordering report); what is `PROVED` here remains finite-N algebra, positive-kernel sharpness/separators, reduced free-rotor calculus, and toy 2+1D Z2 tables.
- **Exact missing dynamical inputs, consolidated:** (1) actual-Wilson `(C04-Witness)` / FVC_Wilson / `(B^o)` along tuning (equivalently the single-box trace data package); (2) `(P_sec)` and principal-box convergence with trajectory/admissibility match; (3) sector-rank/thermal profile control beyond single-snapshot data; (4) `(H2)_diag` for all intermediate non-Wilson dyadic laws with uniform constants plus diagonal Def.-44 existence/nontriviality/AC regularity; (5) existence/OS interface `(I)` for any mass-gap conclusion; (6) RG transport / UV existence inputs for the constructive route.

## 6. Credits and labels

Seed inputs: shape-resolved LP/anisotropic-2+1D tables, anisotropic free-rotor sector calculus, and independent replication reports; principal-box/fixed-box constants and `Phi`/`Phi_*`/`D_*` consumer theorems from the established FVC/MAC/estimate-relation corpus; companion bridge and time-resolved gap reports. All numeric checks in `bridge_audit.py` are pure-stdlib exact rational or 70-digit Decimal, deterministic, and independent of seed code.

**Labels.** `PROVED`: finite-N Walsh dictionary, dual-cover/threshold algebra, all-127-subset and shape LP tables with exact certificates, orbit gap constants, sharpness/separator kernel arithmetic, rank-2 `(B^o)`-not-`(M^o)` margin, `E=>TW` threshold comparison, H2 separator arithmetic, and the four corrections. `PROVED-CONDITIONAL`: Card E-2 on actual-Wilson inputs `(C04-Witness)`, `(P_sec)`, pinning/admissibility; Card MG on `(I)` and the named route inputs. `COUNTEREXAMPLE`: positive-kernel bad endpoint and neutral-block twist-only witness; rank-2 `(B^o)`-not-`(M^o)`; H2 separators in their stated pure-link/rank-one classes; genuine switching witness (abstract reflection-positive block class). `NUMERICAL`: decimal constants/roots/toy tables cited. `OPEN`: actual 4D SU(2) Wilson `z_N, r_{k,N}, E_{e,0}`, flux-vacuum ordering, `(P_sec)`, `(B_tun)`, FVC_Wilson, `(H2)_diag`, Def.-44 existence/nontriviality, L10/UV inputs, and the Clay mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
