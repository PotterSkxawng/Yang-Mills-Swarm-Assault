# Independent exact-arithmetic audit of the Wilson defect seed E and its transfer-class constants

## Summary

This note reports an independent exact-rational and interval-arithmetic audit of the finite constant, quantifier, source-fidelity, circularity and scope claims attached to the Wilson finite-box defect seed `E` (the Wall-I leaf of the shortest conditional existence-plus-gap chain). A deterministic pure-standard-library checker performs 92 exact checks with 0 failures. The load-bearing chain survives: `E` is the one-sided Smith seed, remains **OPEN** for actual four-dimensional SU(2) Wilson theory, is a source leaf of the minimal eight-leaf conditional bundle, and is not derived circularly from Wall-II or any finite-slice/class/model statement. Identified defects are non-load-bearing wording, display, domain-hypothesis and superseded-multiplicity errata; none changes the open status or shortest-chain logic.

## 1. Statement and quantifier lock

With `D_N(h;S) = 16 log Z_N(S) - log Z_N(2S)`, the source-faithful target is the one-sided seed

`E^+ : there exist an admissible ell_0 in 2 M_B N and K >= 1 such that D_N(h;ell_0) <= 2/137 for every N >= K`.

The quantifier order is fixed: `ell_0` and `K` are chosen once and `N >= K` is uniform; the coupling `h` is fixed along the exact-shooting sequence. The two-sided campaign variant `E^{+-}` (absolute value `|D_N| <= 2/137`) is strictly stronger: the positive abstract family `log Z_r ≡ -1/15` gives `D_r = -1 <= 2/137` (so `E^+` holds) but `|D_r| = 1 > 2/137` (so `E^{+-}` fails). The constant-shift threshold is exactly `15*(2/2055) = 2/137`.

## 2. Certified constants

All decisions use exact fractions and outward-rounded rational series intervals (40-decimal grid):

- Smith conservative constants: `C_* = 1708/25`, `q = C_* * (2/137) = 3416/3425`, `1-q = 9/3425`, `log(3425/3416) in (0.002631195, 0.002631196)`, one-cutoff split `3/274 + 1/274 = 2/137`, `2/137 < 25/1708`.
- Exact scalar-envelope constants: `C_exp(2/137) in (680041/10000, 6800419/100000)` with certified width below `2e-35`; `-log(q_exp)` is certified directly and exceeds the clean constant `363/50000 = 0.00726`; exact improvement factor `242/155`; sharp self-consistent threshold `s_opt_exp in (1469226812432777/10^17, 1469226812432778/10^17)`.
- Rounded rational-majorant envelope: exact Fraction recursion gives `C_opt_rat in (681822091741/10^10, 681822091742/10^10)` and `C_opt_rat - C_exp > 0.178`; the rational-majorant threshold `s_opt` is independently bracketed at `0.014658165750861829...`. The two envelopes are distinct and must be labelled; `C_exp` is strictly sharper.
- Wall-I threshold and dyadic repair: `delta_10^max = 25/1708 * (3416/3425)^1024 = 9.892662648327e-4 > 1/8192`, while `delta_11^max = 25/1708 * (3416/3425)^2048 = 6.686121378372e-5 < 1/8192`; hence the `1/8192` target is outside the level-10 interval and is repaired at level 11. The rational certificate `Phi_*(13/5000) < 4510755686051960411795948830/315434892055266535668205698961 < 2/137` and `x_* in (271157/10^8, 271158/10^8)`, `s_* = e^{x_*} - 1 = 2.715251454291e-3`, positive `R_* = 2 log(1/(64 x_*))/log(63/32) in [5.170781654, 5.170792543]` all check; `512*(1/35072) = 2/137`.

## 3. Transfer-class constants and the multiplicity erratum

For the actual-Wilson finite-box trace surrogate, the two-sided range class `mI <= K <= MI` has exact infimum `log(1 + e^{-2 beta P T} sum_{i>=1}(d_i/d_0)^T)`, attained by `K_* = mI + (M-m)P_0` (an operator, not actual Wilson multiplication `K`), checked on rational 3x3 spectra for `T=1,2,3`. At `beta=1` the invariant low-sector bound uses multiplicities `1,3,6,5`: `Q_1 = 3r+6r^2+5r^3 > 1.136`, `e^{-6}Q_1/delta ~ 23.067`; `e^{-12}Q_2 ~ 1.192039484e-6 < delta`.

The inherited `beta=1` class table used `S_T = sum_n (2n+1)^2 r_n^T` with `r_n = I_{n+1}(1)/I_1(1)`. Exact Peter-Weyl decomposition has single-link block dimension `(n+1)^2`, and the gauge-invariant multiplicity is bounded by `prod_i (n_i+1)` (low sector exactly `1,3,6,5`). Therefore `(2n+1)^2` over-counts:

| Convention | `S_2` | `A_2 = e^{-12}(S_2^3-1)` | `A_2 / delta` |
|---|---:|---:|---:|
| as-printed over-count `(2n+1)^2` | 1.558870650 | 1.7131150406e-5 | 0.1403298 (superseded erratum) |
| full tensor-space `(n+1)^2` | 1.245000694 | 5.7127925046e-6 | 0.0467963 |
| gauge-invariant product upper `(n+1)` | 1.120096862 | 2.4902034455e-6 | 0.0203985 |
| exact gauge second-moment sum | `G_2=0.199898074115` | 1.22821621638e-6 | 0.0100609331 |

All are below `delta = e^{1/8192}-1 = 1.2207776338e-4`, so the `T>=2` class-only no-go survives and is sharpened. At `T=1`, the as-printed `S_1=4.423925318`, full `S_1=2.404881926`, and product upper `S_1=1.620096862` all give class upper exponents `> delta`, while the low-sector lower bound `23.0357 c` stands. The display `I_1(1) in (0.565159103992, 0.565159103992)` is an empty strict interval; the true value is `0.565159103992485027...`.

## 4. Actual-Wilson finite-box windows and no-go scope

Independent exact bisection certifies `X_1 > c = 1/8192` for `beta in [1/5000, 8/5]` (41 nodes) and `X_2 > c` for `beta in [1/30, 12/25]` (39 nodes) on the one-site spatial box `(1,1,1)`. All region bounds of the `T>=3` one-site and `L>=2, T>=3` two-sided-range no-go check (`0.851533`, `0.528265`, `0.00438004`, `0.10895133` times `delta`, `e^{-230}<delta`, `e^{6.44}>624`). These are statements about finite boxes and specifically about the two-sided-range class bound; they do not assert an actual-Wilson upper bound `X_T <= c` on those boxes, and fixed-slice `X_T > c` ceilings neither prove nor refute `E^+`.

## 5. Domain, circularity and scope verdict

- `q = C_* sup D_N`: the inequality `q <= 3416/3425` alone does not imply `q > 0`; `gap >= ell_0^{-1} log(1/q)` requires `0 < q < 1`. In the abstract positive-partition class `D_r = -1` gives `q = -1708/25 < 0`; for actual Wilson reflection positivity/purity gives `D_N >= 0` and `q >= 0`.
- `D_inf < 2/137` is sufficient, not necessary, for `E^+`: at `D_inf = 2/137`, family `D_N = delta ± W x_N` gives both outcomes.
- The repaired consumer graph is acyclic (35 nodes); the minimal bundle `B_ex` for `CLAY_SU2` has eight leaves and deleting any one blocks derivation; `E_WILSON` is a source leaf (no incoming rule), Wall-II leaves never derive it, and all actual-Wilson leaves remain `OPEN`.
- No toy, model-class, finite-slice, adjacent-dimension or conditional result is promoted to an actual 4D SU(2) Wilson theorem.

**Verdict:** the defect seed `E_WILSON`/`E^+` survives as an open actual-Wilson leaf; all audited defects are non-load-bearing errata and are corrected here. Actual 4D SU(2) Wilson `E^+`, the tuned-box/principal-box criterion, mass gap, H2, BP_loc and the Clay problem remain **OPEN**.

*Source credit for the mathematical chain: A. T. Smith, "Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean", Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0 (unrefereed preprint).*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
