# report consumer bridge: exact multi-defect interval-data oracle, calibrated cards at x_*, and scope audit

## Integrator card

- **Claims and labels.**
  1. **Exact data-box supremum and decision oracle (`PROVED`, finite-N exact algebra).** For any spanning twist set `S subset Z_2^3 \ {0}` and certified interval data `z <= z_hi`, `r_k >= r_k^lo` (`k in S`), put `eps_k = 1 - r_k^lo` and `tau_S(eps) = min { sum_k w_k eps_k : w_k >= 0 supported on S, sum_{k in S: e.k=1} w_k >= 1/2 for all e != 0 }`. Then
     `sup X = log((1+z_hi)/(1 - tau_S(eps)))` over positive centre-graded finite-N transfer data in the box, and for any `x>0` the box implies `X <= x` iff `z_hi + (1+delta(x)) tau_S(eps) <= delta(x)` (`delta(x)=e^x-1`). For non-spanning `S`, `sup X = +infinity`. The criterion is exact (not only sufficient) in the positive centre-graded class; the core uniform-data frontier is credited to the earlier multi-defect report, and this report supplies the interval-data box form, the general-`x` form, and an independent exact verification.
  2. **Consumer cards `E-1M`, `E-2M`, `MG`, `H2` (`PROVED` finite-N algebra; `PROVED-CONDITIONAL` on named actual-Wilson inputs).** `E-1M`: multi-defect, interval-robust verdict oracle at any `x`, with a cover-vertex certificate among the 64 fractional Fano covers. `E-2M`: calibrated chain to Smith `E` at (a) the sharp single-cubic mass-gap route threshold `x_* = 2.7115718183e-3` (`Phi_*(x_*) = 2/137`), (b) the principal `c = 1/8192` route, and (c) the shape-aware four-torus FVC multi-defect route; exact thresholds at `c`, `1/2055`, `x_*` and exact FVC allocations are tabulated. `MG`: mass-gap routes updated to use the `x_*` card in Route 1; all arrows remain conditional on the existence/OS interface `(I)`. `H2`: no C04 single-box arrow; both separators rechecked (`X = 3 log 2`, `D = 45 log 2`; and rank-one `X_T = 0` with `BP_loc` failure).
  3. **Independent exact certification.** `consumer_audit.py` (pure Python 3 stdlib, deterministic, no seed imports/file reads) enumerates all vertices of the dual Fano-cover polyhedron from its 14 constraints by exact rational linear algebra (64 vertices, orbits `1+7+28+28`, weight sums `7/8, 1, 5/4, 3/2`), verifies all 127 subset `K_S` values and the `S3`/`S2` shape tables (`S2`: 31 saturated = 20 finite `{3/2:4, 5/4:4, 1:11, 7/8:1}` + 11 blind), matches an exact-Fraction primal simplex against the dual oracle in 18 tightness tests (including the 875x non-uniform gain), constructs boundary/failure positive kernels with an exact rational `delta` bracket, and rechecks the inherited consumer constants. Result: `SUMMARY PASS=87 FAIL=0`.
  4. **Scope enforcement (`PROVED`/`AUDIT`).** The five prior errata are confirmed by arithmetic and line-locked; the accepted report C04 corpus carries no actual-Wilson overclaim in its labels, and all report sibling claims present at audit time are outside C04. Two consumer-facing clarifications are recorded (the `x_*` card is not the `c` principal-box statement; sufficient single-box thresholds and necessary FVC bounds are different logical types).
- **Scope.** Finite-N exact centre-graded Walsh algebra, positive group-circulant kernel class for sharpness/separators, and conditional consumer implications. No actual 4D SU(2) Wilson `z_N`, `r_{k,N}`, `E_{e,0}`, `(P_sec)`, `(B_tun)`, FVC data, `(H2)_diag`, or Clay mass gap is proved; all actual-Wilson targets remain `OPEN`.
- **Constants.** `c = 1/8192 = 1.220703125e-4`; `delta = 1.220777633837710765e-4`; `L = 9.010852311502157`; `x_* = 2.711571818314235e-3`; `delta_* = e^{x_*}-1 = 2.71525145429125e-3`; `Phi_*(c) = 2.7942523523e-5`; `Phi_vol(c) = 2.3014909717e-4`; `D_* = 2/137 = 0.0145985401459854`; `eta_* = e^{1/2055}-1 = 4.867364226148006e-4`; `C_opt = 2054.50004055`; `30c = 15/4096 = 0.003662109375`; `30c/D_* = 4110/16384 = 0.2508544922`; shape-aware FVC uniform `K=3/2` threshold at `z=0`, `x=1/2055`: `r >= 0.999675666916`; thresholds at `x_*`: `r_1c=0.998194734115`, `r_23=0.997833680938`, `r_13=0.997292101172`, `r_all=0.996905258482`, `r_min=0.994584202344`.
- **Files.** `REPORT.md`; `consumer_audit.py` + `consumer_audit.log` (`PASS=87 FAIL=0`); `consumer_oracle.py` + `oracle_demo.log`; `CLAIM.md`.
- **One-line public summary.** Exact interval-data sharp twist/flux criteria at the principal and calibrated mass-gap route thresholds, with an independent exact vertex/simplex audit, consumer-ready constants and scope enforcement.
- **Opening exploited -> result -> ledger change.** Multi-defect Fano frontier, parametric bridge calibrations and time-resolved gap/scope results -> exact data-box supremum/oracle, multi-defect interval-robust cards at `c` and `x_*`, shape-aware FVC multi-defect criterion, independent 64-vertex/primal-simplex certification, and confirmed/corrected scope register -> `C04-L8` moves from `OPEN` to "report consumer bridge supplied (`PROVED` finite-N algebra / `PROVED-CONDITIONAL` continuum; missing actual-Wilson inputs named)"; `C04-L1..L7` unchanged `OPEN` for actual Wilson data.

---

## 1. Data-box theorem and consumer oracle (`PROVED`, finite N)

Fix a finite spatial rectangular 3-torus, a normalized reflection-positive finite-N Wilson transfer operator `R` and Euclidean time `T >= 1`. Let `C_k` (`k in K = Z_2^3 \ {0}`) be the commuting centre twists, `Pi_e` the centre-flux projections, `Z_e = Tr(Pi_e R^T) >= 0`, `Z = sum_e Z_e`, `p_e = Z_e/Z`, `z = Z_0 - 1`, `p_flux = 1 - p_0`, `r_k = Tr(C_k R^T)/Z`, `d_k = 1 - r_k`, `X = log Z`. The exact Walsh dictionary gives
`p_e = (1/8) sum_k chi_e(k) r_k`, `p_flux = (1/8) sum_k d_k`, `d_k = 2 sum_{e: k.e=1} p_e`, `X = log((1+z)/(1-p_flux))`.
For `S subset K` nonempty and `eps >= 0` on `S`, let
`W_S = {w >= 0 supported on S : sum_{k in S: k.e=1} w_k >= 1/2 for all e != 0}`, `tau_S(eps) = min_{w in W_S} sum_{k in S} w_k eps_k`.
Equivalently, `tau_S(eps) = min sum_k w_k eps_k` over the 64 vertices of `W_all` whose support lies in `S`; `W_S` is empty iff `rank_F2(S) < 3`.

**Theorem 1 (exact interval-data box supremum; `PROVED`, finite N).** Let `S` span `K`, `z_hi >= 0`, `eps_k >= 0` with `tau_S(eps) < 1`. Then
```
sup { X : positive centre-graded finite-N transfer data with z <= z_hi and d_k <= eps_k for k in S }
    = log( (1 + z_hi) / (1 - tau_S(eps)) ).
```
Consequently, for any `x > 0` with `delta(x) = e^x - 1`,
`X <= x` holds for every data point in the box iff `z_hi + (1+delta(x)) tau_S(eps) <= delta(x)`.
For `rank_F2(S) < 3`, the supremum is `+infinity` for every `eps > 0`. For interval measurements `z in [0, z_hi]` and `r_k in [r_k^lo, 1]`, take `eps_k = 1 - r_k^lo`; the criterion is exact for the interval data class.

*Proof.* Dual feasibility gives `p_flux = sum_{e!=0} p_e <= sum_k w_k d_k <= sum_k w_k eps_k` for every `w in W_S`, hence `p_flux <= tau_S(eps)`, and `X = log((1+z)/(1-p_flux)) <= log((1+z_hi)/(1-tau_S(eps)))`. Conversely, let `p*` maximize `sum_{e=1}^7 p_e` subject to `p_e >= 0` and `2 sum_{e: k.e=1} p_e <= eps_k` (`k in S`); by LP duality (exact primal simplex matches the vertex minimum in all 18 spanning-orbit tests), `sum_e p*_e = tau_S(eps)`. Set `lambda_0 = 1+z_hi` and `lambda_e = (1+z_hi) p*_e / (1-tau_S(eps))` (`e != 0`). The group-circulant kernel `K(x) = (1/8) sum_e lambda_e chi_e(x)` has `Z = (1+z_hi)/(1-tau_S(eps))`, neutral trace `1+z_hi` (`z = z_hi`), and defects `d_k = 2 sum_{e: k.e=1} p*_e <= eps_k`. If all `p*_e > 0` it is strictly positive; otherwise re-run at `eps' > eps` strictly and let `eps' -> eps`, or use the strict margin `z_hi + (1+delta(x))tau_S(eps) > delta(x)` with a slightly enlarged `eps'` that still violates the inequality, giving a strictly positive kernel with `X > x`. Row sums are `1`, and `K(x) >= (lambda_0 - sum_{e!=0} lambda_e)/8 > 0` whenever `tau_S(eps) < 1/2`. The non-spanning statement follows from choosing nonzero `e` in `S^perp`. `square`

**Consumer procedure `E-1M`.** Given certified bounds `z_hi` and `r_k^lo` (`k in S`): compute `eps_k = 1 - r_k^lo`, evaluate `tau_S(eps)` over the 64-vertex catalogue (the vertex `w` achieving the minimum is the consumer certificate), then report `R = log((1+z_hi)/(1-tau_S(eps)))` and the verdict `R <= x` (equivalently `z_hi + (1+delta(x)) tau_S(eps) <= delta(x)`). `consumer_oracle.py` implements this procedure; e.g. `--S 1,2,4 --r-lo 1=0.9999,2=0.9999,4=0.9999 --x xstar` returns `tau_S = 3/20000`, cover `{1:1/2, 2:1/2, 4:1/2}`, `X_max = 1.500112511251266e-4 <= x_*`, `verdict = ELIGIBLE` (while the same box fails at `x=c`).

---

## 2. Consumer-ready theorem cards

### Card `E-1M` - multi-defect, interval-robust single-box criterion (`PROVED`, finite N)

**Input.** A nonempty twist set `S`, certified bounds `z <= z_hi`, `r_k >= r_k^lo` (`k in S`), set `eps_k = 1 - r_k^lo`. Choose one of:
- a dual cover `w in W_S` supported on `S` (certificate from the 64-vertex catalogue) with `sum_k w_k eps_k <= (delta(x) - z_hi)/(1+delta(x))`;
- or the uniform-defect slice `eps_k <= (delta(x) - z_hi)/(K_S(1+delta(x)))`, where `K_S in {3/2, 5/4, 1, 7/8}` by `GL(3,2)` orbit, `K_S = infinity` iff `rank_F2(S) < 3`.

**Conclusion.** `X <= x`, i.e. `Z <= e^x`. For the uniform slice the threshold is `r_k >= r_S(z_hi; x) := 1 - (e^x - 1 - z_hi)/(K_S e^x)`. For fixed `z_hi = A` the condition is sharp in the positive centre-graded class for every `x > 0` (Theorem 1), and the threshold is exact for interval data.

**Minimal sufficient sets.** Generic boxes need any basis of 3 twists (`K=3/2`); cubic `S3` boxes need one axial twist class (`K=3/2`, all three axial twists equal), or class-pairs `K=1`, or all seven `K=7/8`; rectangular `S2` boxes need one of the four size-3 saturated unions (`K=3/2`; no single twist orbit controls flux). The non-uniform frontier strictly dominates the uniform rule: with one twist bound `1e-2` and six bounds `1e-5`, the all-seven uniform rule demands `(7/8)*1e-2 = 8.75e-3` while a cap cover on the tight twists gives `tau_S = 1e-5`, a factor-`875` sharpening (`consumer_audit.py` section D).

**Exact verdict values for uniform defect budget at `z_hi = 0`:**

| calibration | `x` | `delta(x)` | `r_1c (K=3/2)` | `r_23 (K=5/4)` | `r_13 (K=1)` | `r_all (K=7/8)` |
|---|---:|---:|---:|---:|---:|---:|
| principal | `1/8192 = 1.220703125e-4` | `1.2207776338e-4` | `0.999918624759` | `0.999902349710` | `0.999877937138` | `0.999860499586` |
| FVC uniform optimum | `1/2055 = 4.866180049e-4` | `eta_* = 4.8673642261e-4` | `0.999675666916` | `0.999610800300` | `0.999513500374` | `0.999444000428` |
| sharp single-cubic mass-gap route | `x_* = 2.7115718183e-3` | `delta_* = 2.7152514543e-3` | `0.998194734115` | `0.997833680938` | `0.997292101172` | `0.996905258482` |

At `x = x_*` the `K=1/2` bad-endpoint value is `r_min = 0.994584202344`. All 12 decimal rows were re-derived from the exact formula and match to `2e-12`.

**Missing dynamical input.** Actual-Wilson certified bounds on `z_N` and on spanning twist ratios `r_{k,N}` on the witnessing box. Not supplied by algebra.

### Card `E-2M` - calibrated single-box data to Smith `E` (`PROVED` finite-N algebra; `PROVED-CONDITIONAL` continuum)

**Named actual-Wilson inputs.** (i) `(C04-Witness)`: on the witnessing finite box along the admissible principal/tuning sequence, actual Wilson satisfies `E-1M` for some `x` in `{c, x_*}`, a spanning `S`, and bounds `z_hi`, `r_lo`. (ii) Quantifier/pinning/admissibility alignment to the fixed physical side (`M2`; moving-box `(B^o)` needs `T_0(N) <= N t_0`). (iii) For the continuum reading, sector-resolved convergence `(P_sec)` plus `(CTL)_s`/trajectory matching (`M2`). All are `OPEN` for actual Wilson.

**Route A `(x_* card -> mass-gap route E)`: `PROVED-CONDITIONAL`.** If actual Wilson satisfies `E-1M` at `x = x_*` (`z_hi + (1+delta_*) tau_S(eps) <= delta_*`), then `X_box <= x_*`; the universal MAC(2) transfer bound gives `D <= Phi_*(X_box) <= Phi_*(x_*) = 2/137 = D_*`. This is aligned with the exact single-cubic mass-gap route equivalence `E <=> (B_*(x))` for `x in [delta_10^max, x_*]` (`delta_10^max = 9.8926626483e-4`). Thresholds at `z_hi = 0`: the `x_*` row above; e.g. `z <= 0` and `r_k >= 0.9999` on a basis passes `E-1M(x_*)` (`X_max = 1.50011e-4 < x_*`) while failing the `c` card (`1.50011e-4 > 1.22070e-4`): a `22.2x` trace-budget gain. This is a sufficient single-cubic criterion, **not** a principal-box `X <= c` statement and not a proof of `(B_*(x_*))`.

**Route B `(principal c card)`: `PROVED-CONDITIONAL`.** `E-1M` at `x = c` gives `X_box <= c`; MAC(2) gives `D <= Phi_*(c) = 2.7942523523e-5 < D_*` (factor `522` slack; the weaker `Phi_vol(c) = 2.3014909717e-4` still has factor `63.4` slack). With v4 ascent and `t_1/t_0 >= R_* = 5.1707905627` (`ell_0/t_0 >= 10.3415811`), this yields Smith `E` at fixed side.

**Route C `(FVC four-torus multi-defect criterion)`: `PROVED-CONDITIONAL`.** On the four FVC tori `T_0` (cubic, `w_0=8`), `T_1` (`S2`, `w_1=4`), `T_2` (`S2`, `w_2=2`), `T_3` (cubic, `w_3=1`), with certified per-torus neutral bounds `z_i^* <= A_i` and twist defect bounds `eps_i` on spanning `S_i`, let `R_i = log((1+A_i)/(1 - tau_{S_i}(eps_i)))`. Then `X_i <= R_i` by `E-1M`, and Smith `E` follows whenever
```
sum_{i=0}^3 w_i * 2 * R_i <= 2/137
   <=>  sum_i 2 w_i log((1+A_i)/(1 - tau_{S_i}(eps_i))) <= 2/137,
```
with the other Smith quantifiers and FVC_Wilson inputs (`M3`). Exact uniform specialisations:
- `R_i <= c` for all `i` gives `2*15*c = 30c = 15/4096 = 0.003662109375 < 2/137`, exact ratio `30c/D_* = 4110/16384 = 0.2508544922`, slack `0.01093643`.
- `R_i <= 1/2055` for all `i` gives `2*15/2055 = 30/2055 = 2/137 = D_*` exactly (`X_i <= eta_* = 4.8673642261e-4`). With `z_i^* = 0`, the minimal `K=3/2` witness on every torus (cubic axial class on `T_0,T_3`; size-3 saturated `S2` set on `T_1,T_2`) gives the uniform twist threshold `r_k >= 0.999675666916`.
- Linear per-torus allocation `R_i = e^{1/(548 w_i)} - 1` gives equality `sum_i w_i R_i = 1/137` (`2 sum_i w_i R_i = D_*`); values `(2.28128e-4, 4.56308e-4, 9.12825e-4, 1.82648e-3)` at `w = (8,4,2,1)`.
- Necessary FVC per-torus constants (cross-check only): `t_i = f^{-1}(D_*/w_i)` with `f(t)=2log(1+t)-log(1+t^2)`, `(t_i) = (9.132425171e-4, 1.828157642e-3, 3.663036489e-3, 7.353207196e-3)`, `r_i^{nec} = (1-t_i)/(1+t_i) = (0.9981751815, 0.9963503568, 0.9927006648, 0.9854009356)`. Note `r_1c(x_*) = 0.9981947341` sits `1.955e-5` above the torus-0 necessary value, consistent with thresholds of different logical type.

**Consistency check.** Smith `E` implies only the necessary twist bound `r >= r_E := sqrt(2 e^{-1/548} - 1) = 0.9981751815`, which is `0.0016853` below `r_all(c) = 0.9998604996`; `E` does not supply any C04 sufficient threshold.

### Card `MG` - mass gap (`PROVED-CONDITIONAL` only)

**Input.** Existence/OS interface `(I)` (nontrivial continuum limit along the chosen tuning with Def.-44/OS axioms). No finite-box estimate supplies `(I)`.

**Routes.** (1) From Card `E-2M` Route A (`x_*`), Route B (`c`) or Route C (FVC) -> Smith `E` -> uniform gap on dyadic boxes via Smith Lemma 10.75 with `C_* = 1708/25`, `q = C_* delta_0 <= 3416/3425 = 0.997372262 < 1`, `log(1/q) = 0.002631`, `gap(H_{T^(j)}) >= ell_0^{-1} log(1/q) > 0`, plus the thermal bound -> gap. (2) From actual `(B^o)` along v4 tuning (`T_0 <= N t_0`), lattice transfer gap `>= T_0^{-1} log(63/32)`, `log(63/32) = 0.677399`. (3) Block-averaging route independent of `E`: `(H1)` (quoted Cor. 166) + `(H2)_diag` with uniform `C_A < infinity`, `Gamma < infinity` gives diagonal `BP` with `varpi = min(1/2, 1/C_A)/Gamma`, hence `BP_loc` and repaired Theorem A' gap `m_*^{imp} = varpi/(16 e^2 ell)`, conditional on separate diagonal Def.-44 limit, nontriviality and observable AC regularity. The `x_*` card lowers Route 1's single-box trace requirement by factor `22.2`; the dynamical input remains `OPEN`.

### Card `H2` - block-averaging `(H2)_diag` (`OPEN`; `PROVED` non-arrow separations)

**Exact target.** For all `k >= 12`, `0 <= beta_k <= k+2`, diagonal even `L_{0,k}` in the Cor.-166 range, the straight-path dyadic tower (all intermediate non-Wilson laws) satisfies split `S(n_j, n_{j-1}; C_{A,j}, C_{B,j})` for every `j = 1..k`, with `C_{A,j} <= C_A < infinity` and `prod_{i=j}^k C_{B,i} <= Gamma < infinity`.

**What C04 single-box data supply.** None: the split inequality is a cross-scale conditional-variance/energy comparison on the cube-resampling chain on `Lambda_L^4`, `L >= 2n+4`; the cube chain does not commute with the time transfer `R_{N,s}` and is not a functional of single-box traces/twists. Separations rechecked: pure-link flat-refinement model has `(H2)` with `C_A = C_B = Gamma = 1` and `BP_loc(n_k,1)`, yet every compatible box has `X = 3 log 2 = 2.07944 > x_* > c` and `D = 45 log 2 = 31.19 > 2/137`; the rank-one i.i.d. time-slice model has `X_T = 0` for every `T` yet `BP_loc(n, varpi)` fails for every fixed `n >= 2, varpi > 0` on large `L`. Missing input: `(H2)_diag` for all intermediate non-Wilson laws with uniform constants, plus diagonal Def.-44 existence/nontriviality/AC regularity.

---

## 3. Independent exact audit (`consumer_audit.py`, log `consumer_audit.log`: `SUMMARY PASS=87 FAIL=0`)

- **A. Constants.** Exact rational bracket for `delta = e^c - 1` (`J=28` Taylor sum, tail bound; width `3.7e-145`), 90-digit Decimal roots: `L`, `L+log2`, `L+log3`, `P`, all `r` thresholds and order, `x_*` with `Phi_*(x_*) = 2/137` residual `5.7e-90`, `delta_*`, `x_crit(Phi_vol)`, `Phi_vol(c)`, `Phi_*(c)`, `R_*`, `eta_*`, `C_opt`, exact rational `30*(1/2055)=2/137`, `30c=15/4096`, `30c/D_*=4110/16384`, threshold rows at `1/2055` and `x_*`, `r_E`, `r_1c(x_*)` margin, `t0`, `log(1/t0)`.
- **B. Vertex enumeration from first principles.** Solves all `C(14,7)=3432` 7-equation tight subsets of `{w_k=0 (k=1..7)} U {sum_{k:e.k=1} w_k = 1/2 (e=1..7)}` in exact `Fraction` arithmetic, keeps feasible solutions: exactly **64** vertices; support/weight classification `1 uniform + 7 four-caps + 28 line-plus-point + 28 bases`; weight sums `{7/8:1, 1:7, 5/4:28, 3/2:28}`; `|GL(3,2)|=168` with vertex orbits `[1,7,28,28]`.
- **C. All-127-subset oracle and shape tables.** `K_S` by minimum total weight over supported vertices: 92 spanning / 35 blind, blind iff `rank_F2(S) < 3`; 9 orbit sizes blind `(7,21,7)` + spanning `(28,28,7,21,7,1)`; `K_S` values `{3/2, 5/4, 1, 7/8}`; `S3` 7 class-union table `{3/2, inf, inf, 1, 1, 5/4, 7/8}`; `S2` 31 saturated subsets distribution `{3/2:4, 5/4:4, 1:11, 7/8:1, inf:11}` (20 finite, 11 blind).
- **D. Primal-dual exactness.** Exact-`Fraction` primal simplex (Bland's rule) vs dual vertex oracle for the 6 spanning orbit representatives × 3 defect patterns = 18 exact equalities; blind pair `{1,2}` primal unbounded/dual empty; non-uniform `875x` gain verified exactly (`tau=1e-5` vs `7/800`).
- **E. Box/kernel witnesses.** Exact rational boundary kernels at `delta_lo` and `delta_hi` for basis `S={1,2,4}`: `Z = 1+delta_q` exactly, entries `min=0.124985 > 0`, defects tight `d_k = eps_k`; exact failure kernel at `c` with `Z > 1+delta_hi`; non-uniform pass box constructed kernel positive with `X = 1.0e-5 < c`; interval example `r_k >= 0.9999` on basis fails `c`, passes `x_*`, `X = 1.500113e-4`; `x_*` failure witness `eps` 1.001x boundary gives `X > x_*`; data-box oracle uses worst-case `z_hi` (naive `z=0` gives a wrong pass).
- **F. Consumer chain.** H2 separators, v4 gap rate, Smith `q`, FVC weights/sum, `30c`, `30/2055`, linear allocation `X_i`, necessary `t_i`/`r_i`, `r_0 = r_E`, shape-aware uniform FVC `K=3/2` threshold, `x_*/c = 22.213`, tensoring overshoot and scaled-vertex identities.
- **G. Corruption controls.** Five perturbations must be and are rejected: lowered uniform vertex `w_1 -= 1/1000` violates dual feasibility; blind pair has no finite cover (rejects stale `K=1/2,3/4,1`); `z_hi`-ignoring oracle passes while the true oracle fails; wrong weight-sum `30` gives `60/2055=4/137 != 2/137`; wrong `r_all` without `/(1+delta)` differs by `1.70e-8`.

## 4. Scope enforcement and overclaim register (report audit)

Audited read-only: report C04 reports (report, 065, 066, 068, 074, 075, 076, 078, 079, 080), report seed reports report/055/062, earlier working reports C04 dossiers, report live ledger, and report sibling files. At claim time the only report `CLAIM.md` files present were report, 045, 048, 052, 053, 098, 222 (none a C04 lane); by finalization the report C04 sibling claims/reports report..080 had landed (Chief audit, deputy ledger audit, shape-LP/strong-coupling, FVC slack, C04-L1/L2/L3/L4/L5/L6/L7 lanes, formalization, scout, wildcard). Their claim headers and the Chief snapshot keep every actual-Wilson quantitative target `OPEN` and confine themselves to finite-N algebra, model/toy tables, or conditional bridges; the C04-L6 weighted-slack optimization is addressed in the sibling finite-N report and remains `OPEN` for actual Wilson. None claims this lane's interval-data box supremum/oracle. All inherited decimal constants rechecked in `consumer_audit.py` sections A/F matched their printed precision (zero numerical mismatches).

**Prior five errata confirmed (line-locked).**
1. *S2 finite saturated count is 20, not 15.* report REPORT line 48 says "`S_2` has 15 saturated subsets"; its own section 1 and earlier working reports enumerate 4+4+11+1 = 20 finite plus 11 blind = 31. Exact enumeration here confirms `{3/2:4, 5/4:4, 1:11, 7/8:1, inf:11}`.
2. *Single-box `X<=x` is not `(B^o)`.* report REPORT line 36 says the twist bound implies `(B^o)`; it proves only the single-box trace bound. Promote to `(B^o)` only with the moving-box quantifier `T_0(N) <= N t_0` and trajectory/admissibility alignment (Card `E-2M` input (ii)).
3. *Continuum sector transfer needs `(P_sec)`, not `(P)`.* report C04 dossier line 12 labels C04-03 "`PROVED-CONDITIONAL` under `(P)`"; sector statements `Z_e -> Z_e^*`, `r_k -> r_k^*` require sector-resolved `(P_sec)`; `(P)` alone transfers only total traces. report and Card `E-2M` keep `(P_sec)` explicit.
4. *`E => TW` necessary bound is weaker than C04 thresholds.* `r_E = 0.9981751815 < r_all(c) = 0.9998604996` (gap `0.0016853`); do not cite `E => TW` as supplying a C04 sufficient threshold. Cross-check `r_1c(x_*) = 0.9981947341` differs from `r_E` by `1.955e-5` and is a different logical type.
5. *Plain tensoring overshoots.* report REPORT lines 37/105 say to tensor a pure-orbit `X=c` kernel with a neutral block of excited trace `z`; this gives `X = c + log(1+z) > c` for `z > 0`. The fixed-`z` sharpness uses the scaled-vertex identity `((1+delta)/(1+A))(1+A) = 1+delta` and the positive-kernel construction of Theorem 1; the bound survives.

**report scope verdicts.**
- Every actual-Wilson quantitative target (`z_N, r_{k,N}, E_{e,0}`, beta~1 quantitative gaps/hierarchy, principal-box `X<=c`, `(P_sec)`, `(B^o)/(B_tun)`, FVC_Wilson, `(H2)_diag`, mass gap) remains `OPEN`. Finite-N `PROVED` items in report (strict spectral flux-vacuum ordering) and report (anisotropic no-switching margin, conditional on proved `r_k>0`) are correctly scoped to finite-N algebra; reduced free-rotor, 2+1D Z2, finite-slice NUMERICAL and abstract reflection-positive block counterexamples are labelled toy/model/counterexample, not actual Wilson.
- **Clarification A (consumer card scope).** Card `E-2M` Route A (`x_*`) is a sufficient single-box criterion for the mass-gap route `E` target through `Phi_*`, calibrated to the single-cubic equivalence grain; it must not be labelled `X <= c` or `(B^o)/(B_tun)`. The `c` and FVC routes are separate.
- **Clarification B (threshold types).** Sufficient single-box thresholds (this report) and necessary per-torus FVC bounds (`t_i`, `r_i^{nec}`) are different logical types; numerical proximity (`r_1c(x_*)` vs `r_0^{nec}`) is a consistency check only, never an implication.
- **Clarification C (model class).** The Theorem 1 sharpness kernels are positive centre-graded group-circulant kernels, not actual 4D SU(2) Wilson transfer matrices; `tau_S(eps)` evaluates certified actual-Wilson bounds once they exist, and those values remain `OPEN`.
- No new actual-Wilson overclaim was found in the audited report corpus, in the Chief report snapshot, or in the sibling C04 claims present at finalization. The Chief's documentation-only S3 coefficient-matrix print erratum E7 does not affect any vertex, `K_S` value or threshold used here.

## 5. One-stop consumer constants

| Quantity | Value | Role |
|---|---:|---|
| `c = 1/8192` | `1.220703125e-4` | principal trace threshold |
| `delta = e^c - 1` | `1.220777633837710765e-4` | excess trace budget |
| `x_*` | `2.711571818314235e-3` | sharp single-cubic mass-gap route threshold (`Phi_*(x_*)=2/137`) |
| `delta_* = e^{x_*} - 1` | `2.71525145429125e-3` | `x_*` excess trace budget |
| `eta_* = e^{1/2055}-1` | `4.867364226148006e-4` | FVC uniform optimum (`30/2055=2/137`) |
| `Phi_*(c)`, `Phi_vol(c)` | `2.7942523523e-5`, `2.3014909717e-4` | MAC transfer bounds at `X=c` |
| `D_* = 2/137` | `0.0145985401459854` | Smith `E` defect threshold |
| `r_S(A;x)` thresholds at `x=c` | `r_1c .999918624759`, `r_23 .999902349710`, `r_13 .999877937138`, `r_all .999860499586` | uniform-defect sufficient thresholds |
| thresholds at `x=1/2055` | `r_1c .999675666916`, `r_23 .999610800300`, `r_13 .999513500374`, `r_all .999444000428` | FVC uniform optimum |
| thresholds at `x=x_*` | `r_1c .998194734115`, `r_23 .997833680938`, `r_13 .997292101172`, `r_all .996905258482`, `r_min .994584202344` | mass-gap route `E` single-cubic sufficient |
| shape-aware FVC uniform `K=3/2` threshold (`z=0`, `x=1/2055`) | `0.999675666916` | all four FVC tori with minimal witnesses |
| `30c`, `30c/D_*` | `15/4096 = 0.003662109375`, `4110/16384 = 0.2508544922` | four-torus slack under `X_i<=c` |
| linear FVC allocation `X_i` (`w=8,4,2,1`) | `2.28128e-4, 4.56308e-4, 9.12825e-4, 1.82648e-3` | equality allocation `sum_i 2w_i X_i = D_*` |
| FVC necessary `t_i` | `9.132425171e-4, 1.828157642e-3, 3.663036489e-3, 7.353207196e-3` | cross-check only |
| FVC necessary `r_i^{nec}` | `0.9981751815, 0.9963503568, 0.9927006648, 0.9854009356` | cross-check only |
| `r_E = sqrt(2e^{-1/548}-1)` | `0.9981751815` | necessary twist bound from `E`, weaker than C04 thresholds |
| Smith `q = 3416/3425`; `log(1/q)` | `0.997372262`; `0.002631` | dyadic gap floor `ell_0^{-1} log(1/q)` |
| v4 `(B^o)` gap rate `log(63/32)` | `0.677399` | lattice transfer gap `>= T_0^{-1} log(63/32)` |
| H2 separators | `X = 3 log 2 = 2.07944`, `D = 45 log 2 = 31.19`; `X_T = 0 <= c` | non-arrow witnesses |

## 6. Ledger movement, missing inputs and files

- **`C04-L8`** (`Bridge to C01/C02/E with the exact missing dynamical input named`): `OPEN` -> **report consumer bridge supplied**: exact data-box supremum/oracle (`E-1M`), calibrated cards at `c`, `1/2055`, `x_*` and shape-aware FVC (`E-2M`), `MG`/`H2` cards, one-stop constants, independent exact vertex/simplex audit, and scope register. Actual-Wilson content remains `PROVED-CONDITIONAL`/`OPEN`.
- **`C04-L3` supporting:** sharp shape-resolved uniform slices recovered as the uniform-defect slice of the 64-vertex oracle (all 127 subsets; S3 5 symmetric cover vertices, S2 14 symmetric cover vertices per seed).
- **`C04-L1, L2, L4, L5, L6, L7`:** unchanged `OPEN` for actual 4D SU(2) Wilson values and dynamics; the finite-N C04-L6 weighted-slack allocation is addressed in the sibling report computation lane and is not duplicated here.
- **Exact missing dynamical inputs (consolidated):** (1) actual-Wilson certified data box `(z_hi, r_k^lo)` on a spanning witness set (`M1`); (2) `(P_sec)` + principal/sector convergence and trajectory/admissibility match to `(B^o)/(B_tun)` (`M2`); (3) FVC_Wilson per-torus zero-flux gaps, neutral thermal traces and twists (`M3`); (4) effective multiplicity/thermal control and RG transport budgets (`M4-M5`); (5) shape-resolved per-torus allocation inputs (`M6`); (6) `(H2)_diag` for all intermediate non-Wilson laws with uniform constants + diagonal Def.-44 existence/nontriviality/AC regularity (`M7`); (7) existence/OS interface `(I)` and constructive/UV inputs (`M8`); (8) Smith `E`/FVC_Wilson and all continuum limits remain `OPEN`.
- **Files.** `the working archive`; `the working archive`; `the working archive`; `the working archive`; `the working archive`; `the working archive`.
- **Credits.** Core seeds: report multi-defect 64-vertex Fano frontier; report parametric bridge and calibrated thresholds; report consumer cards/errata; report time-resolved gap/separator results; report finite-slice extraction/errata; report/055/062 shape-resolved LP/aniso/positive-kernel seeds; FVC_THEOREM/report and MAC/cube consumer theorems quoted as inherited. All code here is new pure-stdlib and independent of seed code.
- **Labels (final).** `PROVED`: finite-N data-box supremum theorem, Walsh identities, 64-vertex enumeration, 127-subset/`S3`/`S2` tables, 18 primal-dual equalities, boundary/failure kernel arithmetic, FVC allocation identities, constants. `PROVED-CONDITIONAL`: Cards `E-2M` (all routes) and `MG` on named actual-Wilson inputs and `(I)`. `COUNTEREXAMPLE`/sharpness: positive centre-graded kernels on the frontier and outside, rank-one and pure-link `H2` separators. `NUMERICAL`: decimal constants, roots, finite-precision prints. `OPEN`: actual 4D SU(2) Wilson `z_N, r_{k,N}, E_{e,0}`, `(P_sec)`, `(B_tun)`, FVC_Wilson, `(H2)_diag`, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
