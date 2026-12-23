# Fixed-margin cross/leakage and interpolation delta: sharpened defect-excess bound, scalar extremals, and repaired 4x4 certificates

**Date:** 2026-12-23. **Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

## 0. Verdict

- **Actual 4D SU(2) Wilson target `delta_j^2 = O(m K2/n_{j-1})` remains `OPEN`.** No unconditional proof (and no actual-Wilson counterexample) exists in the audited corpus. The missing input is a Wilson-specific all-`f`, all-order, all-scale cross/leakage estimate, not interpolation algebra.
- **New exact result (`PROVED`): sharpened defect-excess interpolation**
  `delta^2 <= alpha_D (eta_- + eps)(1+eps)/(1-eta_-)`, where `eta_- = max(0, 1 - lambda_min(A^{-1/2} B_c A^{-1/2}))`, `eps = max(0, beta - 1)`, `alpha_D = ||D^{-1}||`.
  It strictly improves the earlier `delta^2 <= alpha_D beta_0 (eta_- + eps)(1+eps)/(1-eta_-)^2` (ratio old/new `= beta_0/(1-eta_-) >= 1` always; equality on scalar `T_x`), and gives an explicit conditional `K2` if `eta_- + eps = O(m/n)` with `eta_- <= eta_0 < 1`.
- **Scalar extremal classification (`PROVED`):** scalar blocks have `delta^2 = q alpha beta`, `q = C^2/(AD)`, feasible under `0 < T <= tau I` iff `q < 1 - 1/(alpha tau)`. Hence under `alpha <= C_A^0 - m`, `beta <= B`, `0 < T <= tau I`, `sup delta^2 = B(C_A^0 - m - 1/tau)` (closure). For normalized `T <= I`, `beta <= 1`, `(C_A^0, m) = (2, 1/2)`: `sup delta^2 = 1/2` (rational points `3/10, 17/38, 97/198 -> 1/2`). No scalar/single-block argument can give `O(m/n)`, even with fixed `C_A^0 > 1` margin.
- **4x4 strict-gap certificate repaired and independently re-certified (`PROVED`, exact rationals, two checkers + corruption tests):** `alpha in [1.640941713623, 1.640941713623]`, `beta in [1.514255450019, 1.514255450020]`, `delta^2 in [0.197464392095, 0.197464392096]`, `C_B^min(2) in [1.835546043943, 1.835546043944] < 2`, true Gram bound `beta + delta^2/(2-alpha) in [2.064206250730, 2.064206250734] > 2`. Old value `2.067735755` uses an upper bound `alpha_U` in an increasing expression and is an upper comparison, not a lower bound. A valid Rayleigh lower bound gives `beta_L + delta^2_L/(2-alpha_lo) = 973010003330674/472311916536031 = 2.060100474... > 2` with `alpha_lo = 691160/421219`.
- **Fixed-margin quantifier audit (`PROVED`):** fix `C_A^0 > 1`, `m = C_A^0 - alpha_j > 0`, and `K2 = K2(m)` independent of `j,n,L`. The scalar family `alpha_n = n/(n+1)`, `beta_n = 1`, `delta_n^2 = 4n/(9(n+1))` obstructs `O(m/n)` for **every fixed `C_A^0 > 1`** (margin `C_A^0 - 1 > 0`, required `K2*(n) ~ [(4/9)/(C_A^0-1)] n -> infinity`), so its failure does not require shrinking `m_n`. Shrinking `m_j -> 0` makes the target strictly stronger, not equivalent. Public repair items are listed in Section 5.

## 1. Setup and cross-bound ladder

At one dyadic step (`n' = 2n`), on `H_c oplus H_v`, let `T = [[A,C],[C*,D]] > 0`, `S = A - C D^{-1} C* > 0`, `T_c = U B_c U*` supported on `H_c`, `0 < T <= a I`:
`alpha = ||(T^{-1})_{vv}||`, `alpha_D = ||D^{-1}||`, `beta = ||B_c^{1/2} S^{-1} B_c^{1/2}||`, `beta_0 = ||A^{-1/2} B_c A^{-1/2}||`, `kappa = ||A^{-1/2} C D^{-1} C* A^{-1/2}|| < 1`, `delta^2 = ||D^{-1} C* S^{-1} B_c^{1/2}||^2`.

| Bound | Statement | Status |
|---|---|---|
| Resolvent/Gram | `C_B^min(C_A) <= beta + delta^2/(C_A - alpha)`; equality scalar; strict when `dim H_v >= 2` | `PROVED` |
| Sharp cross bound | `delta^2 <= alpha_D beta kappa/(1-kappa)` | `PROVED` |
| Old cross bounds | `delta^2 <= alpha_D beta_0 kappa/(1-kappa)^2` and `delta^2 <= alpha beta kappa/(1-kappa)` | `PROVED`; not globally ordered |
| Lower converse | `B_c >= c_0 A`, `tau >= ||T||` implies `delta^2 >= (c_0/tau) kappa`; standalone equivalence needs bounded `alpha_D,beta_0` | `PROVED` |
| Fibre excess | `0 < T <= a I` implies `delta^2 <= beta(alpha - 1/a)` | `PROVED` |
| Defect-excess | `kappa <= (eta_- + eps)/(1+eps)`, `delta^2 <= alpha_D beta_0 (eta_-+eps)(1+eps)/(1-eta_-)^2` | `PROVED` |
| **Sharpened defect-excess** | `delta^2 <= alpha_D (eta_-+eps)(1+eps)/(1-eta_-)` | **`PROVED` (new)** |
| Fractional Stein | `C_theta = (1/2)[(1-s)^theta + (1+s)^theta] in (2^{theta-1},1]` while `C_B^min(2) = 1+x -> 2` | `PROVED`; endpoint-only route dead |

**Proof of the sharpened bound.** `B_c >= (1-eta_-)A` and `beta <= 1+eps` (i.e. `B_c <= (1+eps)S`) give `S >= B_c/(1+eps) >= [(1-eta_-)/(1+eps)]A`. With `K = A^{-1/2} C D^{-1} C* A^{-1/2}`, `lambda_max(K) = kappa`, so `kappa <= (eta_-+eps)/(1+eps)`. Combining with the sharp cross bound and monotonicity of `kappa/(1-kappa)`:
`delta^2 <= alpha_D (1+eps) kappa/(1-kappa) <= alpha_D (eta_-+eps)(1+eps)/(1-eta_-)`. QED.

Conditional target reductions (`PROVED-CONDITIONAL`):
- Leakage `(B2)`: `alpha_D <= a0`, `beta <= b1`, `kappa <= kappa_0 < 1`, `kappa <= K1/n` imply `delta^2 <= m K2/n` with `K2 = a0 b1 K1/[m(1-kappa_0)]`.
- Sharp coherence: `(X)` with `rho <= rho_0 < 1` and `R_coh <= C n'^3` imply `kappa <= alpha_D C rho_0^2/[2(1-rho_0^2) n]`. Raw `R_coh <= C n'^2` is dead: the exact flat-face channel has `R_coh^(2,odd6) = n'^2(2n'^2 - 2n' + 1)/(2n' - 1) ~ n'^3`.
- Weighted leakage: `||sum_x w_x(g)||^2 <= K n'^6 A(g)` for all coarse gauge-invariant `g` implies `kappa <= alpha_D K/n'^2` (with uniform fibre gap).
- New defect-excess: `alpha_D <= alpha <= C_A^0` (automatic under the margin) and `eta_- <= eta_0 < 1`, `eps <= eps_0`, `eta_- + eps <= m K1/n` imply `delta^2 <= m K2/n` with `K2 = C_A^0 K1 (1+eps_0)/(1-eta_0)`.

All-`f`/all-order bounds on `kappa`, `eta_- + eps`, `R_coh`, or the weighted leakage for actual Wilson and the intermediate non-Wilson tower laws remain `OPEN`.

## 2. Scalar extremals and obstruction families

For a scalar block `T = [[A,C],[C,D]] > 0`, `T_c = diag(B,0)`, `Delta = AD - C^2`, `q = C^2/(AD) in [0,1)`: `alpha = A/Delta = 1/[D(1-q)]`, `beta = BD/Delta = B/[A(1-q)]`, `delta^2 = q alpha beta`. Given `alpha, beta > 0`, `q in (0,1)`, there exist `A,B,C,D > 0` with `0 < T <= tau I`, `0 < B <= 1` and these parameters iff `q < 1 - 1/(alpha tau)`. Thus `sup delta^2 = B_0(alpha_max - 1/tau)` for `alpha <= alpha_max`, `beta <= B_0` (closure).

Normalized `T <= I`, `beta <= 1`, `C_A^0 = 2`, `m = 1/2` (`alpha_max = 3/2`): `sup delta^2 = 1/2`. Exact boundary-family points: `d = 5/6` gives `delta^2 = 3/10`; `d = 19/20` gives `17/38`; `d = 99/100` gives `97/198`; limit `1/2`.

Exact counterexamples to abstract endpoint/Gram-only routes (not actual Wilson):
- Normalized 2x2 pair: `T = [[3/10,1/5],[1/5,4/5]]`, `B_c = 1/4`: `alpha = 3/2`, `beta = 1`, `delta^2 = 1/4`, `C_B^min(2) = 3/2`; needs `C_A^0 > 3/2`, e.g. `C_A^0 = 2`, `m = 1/2`, `K2*(n) = n/2`.
- `alpha < 1` pair: `T = [[1/2,2/3],[2/3,2]]`, `B_c = 5/18`, `0 < T <= 3I`: `alpha = 9/10`, `beta = 1`, `delta^2 = 2/5`; at `C_A^0 = 3/2`, `m = 3/5 > 0`, `C_B^min = 5/3 > 1`, `K2*(n) = 2n/3`.
- Shrinking-margin family: `T_n = [[5n/(4(n+1)),1],[1,9(n+1)/(5n)]]`, `T_{c,n} = diag(25n/(36(n+1)),0)`: `0 < T_n <= 4I`, `alpha_n = n/(n+1)`, `beta_n = 1`, `delta_n^2 = 4n/(9(n+1))`. For **any fixed `C_A^0 > 1`**, `m_n = C_A^0 - alpha_n -> C_A^0 - 1 > 0`, `C_B^min(C_A^0) -> 1 + (4/9)/(C_A^0 - 1) > 1`, and `K2*(n) = n delta_n^2/m_n ~ [(4/9)/(C_A^0 - 1)] n -> infinity`. This family is therefore an obstruction even with fixed `C_A^0 > 1` margin; the shrinking `m_n ~ 1/n` reading is unnecessary (and in general shrinking `m` makes the target stronger).
- Reflection-positive all-to-all Gaussian constant sector: `alpha = 47/2`, `beta = 77/62`, `delta^2 = 675/124` independent of `n`, `C_B^min >= 77/62`.

## 3. Repaired 4x4 certificate and erratum

For `T` with `40T = [[23,6,4,-3],[6,27,-5,3],[4,-5,29,-4],[-3,3,-4,28]]` and `B_c = diag(3/5,7/10)`: `40(I-T) = [[17,-6,-4,3],[-6,13,5,-3],[-4,5,11,4],[3,-3,4,12]]`, `T > 0`, `I - T > 0`, `S_0 > 0`; explicit inverse witness `V = 421219 T^{-1}` verified (`T V = 421219 I`); `R_perp = (T^{-1})_{vv} = (1/421219)[[632880,60360],[60360,628720]]`.

Exact certified brackets (checked at exact rational endpoints by positive definiteness / non-positive-definiteness and independently by bisection):
- `alpha in [1.640941713623, 1.640941713623]`, `beta in [1.514255450019, 1.514255450020]`, `delta^2 in [0.197464392095, 0.197464392096]`;
- `C_B^min(2) in [1.835546043943, 1.835546043944] < 2` (`Sa - Bc/2` and `2Sa - Bc` positive definite);
- `beta + delta^2/(2-alpha) in [2.064206250730, 2.064206250734]`, lower endpoint `> 2`;
- valid Rayleigh monotone lower: `alpha_lo = 691160/421219` (`v = (1,1)` on `R_perp`), `beta_L = 5174/3421`, `delta^2_L = 453682205760/2306530797493`, giving `beta_L + delta^2_L/(2 - alpha_lo) = 973010003330674/472311916536031 = 2.060100474... > 2`.

Direction erratum: `alpha_U = 693240/421219` is an **upper** bound on `alpha`. Since `alpha -> 1/(2-alpha)` is increasing, `alpha <= alpha_U` gives `1/(2-alpha) <= 1/(2-alpha_U)`; the old displayed value `5174/3421 + (453682205760/2306530797493)/(2 - 693240/421219) = 412794956616986/199636223159659 = 2.067735755...` exceeds the true Gram value `2.064206251...` and is not a lower bound. The strict-gap conclusion `C_B^min(2) < 2 < beta + delta^2/(2-alpha)` survives.

Packaging: two independent exact `Fraction` checkers (Gaussian Sylvester minors vs recursive permutation determinants), exact endpoint brackets, and six corruption tests (bad `T`, bad off-diagonal, corrupted inverse witness, corrupted `alpha` upper, corrupted `B_c`, and old-as-lower claim); all rejected as intended. Exact `Fraction` script and log are attached (`checks.py`, `checks.log`, 190 PASS / 0 FAIL).

## 4. Quantifier audit

Correct target: `C_A^0 > 1` fixed, `m = C_A^0 - alpha_j > 0` fixed, `K2 = K2(m)` finite and independent of `j, n, L`; then `delta_j^2 <= m K2/n_{j-1}` and `C_B,j <= 1 + (K1 + K2)/n_{j-1}` give `prod_j C_B,j <= exp(2(K1+K2)/n_0)`. `K2` may depend on `m` but not on `j,n,L`. If `m_j -> 0` the pointwise target is stronger. Under the margin, `alpha_D <= alpha <= C_A^0` and `beta_0 <= beta` are automatic; the standalone equivalence `delta^2 = O(m/n) <=> kappa = O(m/n)` additionally needs `kappa <= kappa_0 < 1` and `B_c >= c_0 A` for the lower direction.

## 5. Public repair items (integrator action; not edited here)

- **Already correct:** `research/H2_CROSS_CERTIFICATES.md` (repaired erratum and interval certificate), `RESULTS.md` recent addition, and the repaired lemmas in `lean/YM/W36Cavalry.lean`.
- **Stale invalid lower bound:** `research/LEAN_COUNTEREXAMPLE_CERTIFICATES.md` Section 2.4 still presents `beta_L + delta^2_L/(2 - alpha_U) = 412794956616986/199636223159659 > 2` as the exact strict-gap certificate. Replace with the valid Rayleigh lower bound `973010003330674/472311916536031 = 2.060100474... > 2` and the exact interval value `2.064206251...`.
- **Stale checker:** `research/report.py` (around lines 154-158) and `report.txt` still assert `gram_L = beta_L + delta^2_L/(2 - alpha_U) > 2`. Replace the assertion with the valid `alpha_lo = 691160/421219` lower bound (retain `alpha_U` only as an upper-bound diagnostic) and regenerate output.
- **Lean comment/naming:** `lean/YM/report/Counterexamples.lean` theorem `strict_gap_gram_gt_two` has docstring "Rational strict-gap arithmetic: `2 < beta_L + delta2_L/(2 - alpha_U)`". The arithmetic is true, but the name/docstring suggest a valid Gram lower bound; rename/annotate as the old-direction value (or add the `alpha_lo` bound) without deleting downstream-used names unless checked.
- **Stale target:** `OPEN_PROBLEMS.md` item 8 asks for `R_coh <= C n'^2` (killed by the exact `n'^3` flat-face channel and the weighted-coherence analysis). Replace by the weighted leakage `||sum_x w_x(g)||^2 <= K n'^6 A(g)` (or dressed `kappa <= K1/n`) and/or the sharp `R_coh <= C n'^3` route. Item 9 should state fixed `m = C_A^0 - alpha_j > 0`, `C_A^0 > 1`, and `K2 = K2(m)`. `docs/GLOSSARY.md` still lists `R_coh <= C n'^2`; update similarly.
- **Internal-only stale values:** `research/H2_CROSS_BOUND.md` Section 2 still carries the old `2.0677` certificate; do not export it; use the repaired certificate above.

## 6. External calibration

- **rStation paper 2** (01 Dec 2026, AI-generated by `u/claude_ospina_2`, unrefereed, no explicit licence found; cite URL only): corner inequality for unitary `V` and anti-Hermitian `Y_1..Y_4`,
  `|Re Tr[(sum_i Y_i^2 + 2 sum_{i<j} Y_i Y_j)V]| <= ||Y_1+Y_2||^2 + ||Y_2+Y_3||^2 + ||Y_3+Y_4||^2 + ||Y_4 + V Y_1 V^{-1}||^2`,
  proved via a `4x4` Hermitian circulant with eigenvalues `4(1+cos tau)(1+rho cos tau)`, `4(1+sin tau)(1-rho sin tau)`, `4(1-cos tau)(1-rho cos tau)`, `4(1-sin tau)(1+rho sin tau) >= 0`. Summing over vertices gives `|Hess sum_p ReTr U_p| <= 4d` vs Shen-Zhu-Zhu `8(d-1)` (ratio `3/2` at `d = 4`), Bakry-Emery/LSI at `beta_W < 1/8` vs `1/12`; sharp for SU(2)/groups containing `-I`. Independent stdlib complex check: 500 random `U(2)/U(3)` samples (including `V = -I`), 0 violations, max `|H|/sum||sigma||^2 = 0.697109965`; 8241 `(tau,rho)` grid points, min circulant eigenvalue `0`. Fixed-lattice-spacing strong-coupling BE input only; no cross/leakage or weak-coupling input.
- **rStation paper 11** (05 Dec 2026, same AI author, unrefereed, no explicit licence found; cite URL only): linkwise forced Hessian `sum_a |Hess f(E_{e,a},.)|^2 >= (2/(2d-1)) |grad_e f|^2` (SU(2)), `K_inv = N/2 + N/(2d-1) - 4dN|beta|` in the SZZ normalization `beta` with `beta_Wilson = 4|beta|` (check: `1/(16(d-1))` gives `1/12`; zero at `|beta| = 9/224` gives `beta_Wilson < 9/56 = 0.160714`). Fixed-spacing strong-coupling LSI only; no weak-coupling input.
- **Yi Yu, Zenodo 25530047** (2026-12-22, no licence listed; cite only; fixed `beta = 6`, SU(3), AI agents, no human peer review, no Lean): certified plaquette bounds `0.262983 <= P <= 0.721948` for all translation-invariant Gibbs states via exact rational dual certificates, two independently implemented checkers, PSD Gram pairings, and residual bounds. Style template for certificate + two checkers + corruption tests only; fixed spacing, no continuum/gap.
- **Shoal** (`shoal/yang-mills-mass-gap`, issues #8 and #11), an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0), Alpoge-Sussman (cite only, unlicensed, do not copy), KITP statements 3/4, and the report external survey: no external 4D pure Yang-Mills mass-gap proof and no external bound on `delta`, `kappa`, or the cross/leakage terms.

## 7. Open problems

Prove (or find an actual-Wilson obstruction to) any of: (i) all-`f`/all-order/all-scale weighted leakage `||sum_x w_x(g)||^2 <= K n'^6 A(g)`; (ii) sharp coherence `R_coh <= C n'^3` with contraction `(X)`; (iii) defect-excess smallness `eta_- + eps = O(m/n)` with `eta_- <= eta_0 < 1`; or (iv) directly `kappa_j <= K1/n_{j-1}` for actual 4D SU(2) Wilson and every intermediate non-Wilson tower law. All remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
