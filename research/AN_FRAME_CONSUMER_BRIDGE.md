# AN_FRAME consumer bridge: the annular frame-list condition to Smith E, mass gap, H2/BP_loc, with exact constants and missing hypotheses

## Summary

`AN_FRAME` is the leaf for Smith's annular condition `(AN)` on lists consisting of one frame insertion plus copies of the scalar field `S` in Section 8 of the Yang-Mills mass-gap manuscript. Exact recomputation of the consumer dependency graph shows that this leaf is load-bearing only for frame covariance and the all-field Wightman existence bundle: deleting it blocks `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, and `CLAY_SU2`, while leaving scalar Wightman reconstruction, Smith's free-energy seed, the spectral-gap target, the Wall-II `(H2)/H1/BP_loc` routes, and all of their minimal bundles and cut sets unchanged. We give source-locked exact statements, the exact bundles and cuts under statement-locked and coarse conventions, the exact constants on the Smith-E and Wall-II gap routes, the finite/continuum compatibility algebra (including the sharp exponent `R^-4`, the annular cutoff transfer inequality, and a nonincreasing witness showing `liminf R^4 E(R)=0` does not imply any uniform rate), and the complete missing-hypothesis register. Every analytic input for the actual four-dimensional SU(2) Wilson measure remains open; no toy, finite-dimensional, or conditional statement is promoted to an actual-Wilson theorem.

## 1. Source-locked statement

In Smith's Section 8 (`s08:def-AN`), for list length `n`, `f in C_c^infinity(D_n; V^{tensor n} tensor C)`, and a bounded set `B` of smooth `Sym^2 R^4 tensor C`-valued tests supported in the closed unit ball,

`E_{f,B}(R) = sup_{|z|>=R} sup_{g in B} | S_{1+n}(tau_z g tensor f) - S_1(tau_z g) S_n(f) |`,

which is nonincreasing in `R`, and `(AN)` holds on lists of length `n` iff

`liminf_{R -> infinity} R^4 E_{f,B}(R) = 0` for all `f, B`.

- **Ward annulus (`s08:annulus`).** Translation invariance, the Ward identity `(W_{K,Q})`, and `(AN)` on length-`n` lists imply the twisted identity `S_n((L_X - K^{(n)}(X)) f) = 0` for every `X in so(4)`. The proof bounds the connected annular term by `c_0 (1+R)^4 E_{f,B_X}(R-1)` along a sequence `R_j = r_j + 1` with `r_j^4 E(r_j) -> 0`.
- **Euclidean covariance (`thm:euclidean(iii)`).** The frame-list covariance theorem assumes `(SD)` on lists with two frame insertions and scalar spectators, the frame-slot Ward identity on lists of one frame insertion plus copies of `S`, and `(AN)` on those one-frame-plus-scalar lists. It concludes covariance for lists of one insertion of the normalized frame and scalar fields, via an invertible hypercubic intertwiner; the all-list extension additionally assumes the Ward identity and `(AN)` on all frame-field lists.
- **Remark (`s08:rem:singleT`).** Scalar-sector clustering and the scalar gap do not supply `(AN)` on the frame lists of the covariance theorem, because neither side of the relevant correlations is a word of the scalar sector. Under `(SD)`, `(AN)` holds on those lists if the reconstruction from words with at most one frame insertion has a spectral gap.

**Terminology and scope correction.** `AN` abbreviates **Annular**, not a chiral or 't Hooft anomaly; no anomaly coefficient or quantization condition occurs in the definition or theorems. The two-frame condition is `(SD)`, a separate leaf. Names such as "two-frame annulus input" should be read as "annular condition on one-frame-plus-scalar lists (the stress-tensor slot adds the second non-scalar insertion)"; `(SD)` covers two frame insertions.

## 2. Consumer graph placement

Exact hypergraph enumeration on three consumer presentations - statement-locked (four reading leaves for the Balaban input), coarse (Balaban input as one leaf), and the coarse `E_WILSON` presentation - gives:

| Target | Statement-locked (`H1` open) | Coarse (`E_HYP`, `H1` open) | Coarse, `H1` supplied |
|---|---|---|---|
| `OS_BASE` | 5 leaves: `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47` | 2: `BALABAN_B1_B3, R47` | 2 |
| `E1_SCALAR` | 7: `OS_BASE + E_HYP + I2` | 4 | 4 |
| `E1_FRAME` | **10**: `E1_SCALAR + SD_FRAME + WARD_FRAME + AN_FRAME` | 7 | 7 |
| `WIGHTMAN_ALL` / `EXIST_AXIOMATIC_SU2` | **1 bundle of 11 leaves, 11 cuts** | **8 leaves, 8 cuts** | 8 / 8 |
| `CLAY_SU2` | same unique 11-leaf bundle, 11 cuts | same 8 / 8 | 8 / 8 |
| `CLAY_ALL_G` | 12 leaves, 12 cuts | 9 / 9 | 9 / 9 |
| `GAP_TARGET` | 7 bundles, **30 minimal cuts** | 7 bundles, 30 cuts | 7 bundles, **18 cuts** |
| `GAP_H2` | 4: `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` | 4 | 3 |

The statement-locked existence bundle is

`{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` (11 leaves).

The `GAP_TARGET` seven bundles are `{E_HYP}`; `{H1, H2_DIAG_IR, DEF44_LIMIT, REG_AC}`; `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}`; `{CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}`; `{GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}`; `{LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}`; and `{H2_DIAG_IR, FT_W}`. Every minimal cut contains the E leaf. The 18-cut count is recovered only when `H1` is supplied on the quoted Corollary 166 tower range; with `H1` kept as an actual-Wilson open leaf there are 30 cuts and the diagonal H2 bundle has four leaves.

**Ablation and non-reachability.** Every minimal bundle of `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2`, and `CLAY_ALL_G` contains `AN_FRAME`; no minimal bundle of `OS_BASE`, `STRESS`, `OPE_WORD`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `GAP_H`, `SPECTRAL_GAP`, `MASS_GAP_QFTCONTENT`, `GAP_TARGET`, `GAP_H2`, `BRIDGE_H2`, or any Wall-II node contains it. Removing `AN_FRAME` makes the frame/existence/Clay chain underivable and leaves the scalar and gap bundles identical. No gap node is an ancestor of `AN_FRAME` or `E1_FRAME`. Starting from the constructible/imported base (`UV_FEAS`, `BAL_PRINT`) alone derives no actual-Wilson target; `AN_FRAME` alone derives only itself; deleting any single leaf of the statement-locked bundle blocks existence; adding `ALL_G_LIFT` gives the all-groups target.

## 3. Exact constants on the gap routes (independent of `AN_FRAME`)

### 3.1 Smith E and mass gap

- Source-faithful one-sided seed `E^+`: `D_N(h; ell0) = 16 log Z_N(ell0) - log Z_N(2 ell0) <= 2/137` for all `N >= K` at an admissible side `ell0`; `E^{+-}` with absolute value is strictly stronger. Terminal clustering `E_HYP` (Hypothesis 10.16) is exactly equivalent to the spectral gap; the seed implies `E_HYP` one way, no converse is proved.
- Printed constants: `C_* = 1708/25 = 68.32`, `s_seed = 2/137`, `q_* = 3416/3425`, `1 - q_* = 9/3425`; `0.002631195 < log(3425/3416) < 0.002631196`; one-cutoff split `3/274 + 1/274 = 2/137`.
- Sharpened constants: fallback `C_new = 426149/6250 = 68.18384`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000`, gap `> 23/(5000 ell0) = 0.0046/ell0`; simpler `29/(6250 ell0)`; exact optimal envelope `C_opt in (681822091741/10^10, 681822091742/10^10)`, exact consequence `q_opt = (2/137) C_opt in (681822091741/685000000000, 681822091742/685000000000) = (0.995360717870072964, 0.9953607178715328)` (the quoted 16-digit value `0.99536071787013723715...` lies inside), `x_lo = 1 - q_opt,hi = 0.004639282128467... > 463/100000`, and `x_lo + x_lo^2/2 + x_lo^3/3 = 0.004650076881... > 93/20000 = 0.00465`, giving gap `> 93/(20000 ell0)`.
- Wall-I single-cubic-torus constants: `E^+` equivalent to `(B_*(x))` for `x in [delta_10^max, x_W1]` with `x_W1 = 2.711571818314235e-3`, `sigma_W1 = e^{x_W1} - 1 = 2.715251454291e-3`, rational `x0 = 13/5000`; `delta_10^max = (25/1708)(3416/3425)^1024 = 9.8926626483e-4 > 1/8192` (so the `j=10` coverage of `1/8192` is false), repaired at `j=11`: `delta_11^max = (25/1708)(3416/3425)^2048 = 6.6861213784e-5 < 1/8192`; `MAC(2)`: `512/35072 = 2/137`.
- Model-class separators (not actual Wilson): `15 log 2 in (10.397205, 10.39722) > 2/137`; `45 log 2 > 30 > 2/137`; inert budget `15(128/137) - 14 = 2/137`, `5/2 < exp(128/137) = 2.545447754... < 3`.

### 3.2 Wall-II `(H2) / H1 / BP_loc`

- `varpi = min(1/2, 1/C_A)/Gamma <= 1/2`, with equality iff `C_A <= 2` and `Gamma = 1`.
- Improved diagonal constant: `m_*^{imp} = varpi/(16 e^2 ell) <= 1/(32 e^2 ell)`, certified `1/(32 e^2 ell) in (0.0042292, 0.0042293)/ell`.
- Older / `BP_loc`-route constant: `m_* = 16 varpi/(625 e^2 ell) <= 8/(625 e^2 ell)`, certified `8/(625 e^2 ell) in (0.0017322, 0.0017323)/ell`; `m_*^{imp}/m_* = 625/256 = 2.44140625`, `(625/256)(16/625) = 1/16`. The two route labels must not be mixed.
- Matched-scale dominance: `1/(32 e^2) > (8/5) log(3425/3416)` (ratio `> 1.6073`); `8/(625 e^2) < 61407/23338112 = 0.0026311897... < log(3425/3416) < 1/(32 e^2)`; `q_n = (2+1/n)^4`, `q_2 = 625/16`.
- Actual-Wilson `GAP_H2` bundle: `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; the three-leaf form is conditional on the quoted Corollary 166 range. No implication between the Smith-E and diagonal-H2 routes is proved.

## 4. Finite/continuum compatibility algebra

- **Finite torus.** The actual Wilson measure on a finite periodic box has discrete translation invariance, exact hypercubic `B_4` covariance, the local Ward identity with lattice contact, reflection positivity, and a fixed-box gap `m(L,a) > 0` that is not uniform in `(L,a)`. There is no continuous `SO(4)` or global periodic affine field `Xy`; the twisted identity is a continuum statement. At finite annular radius `R` on a chart it holds as the exact shell identity with error at most `c_0 (1+R)^4 E_{f,B_X}(R-1)`. Literal periodic `(AN)` fails on any fixed torus with nonzero connected frame correlator.
- **Annular transfer and shell counts.** `(r+2)^4 <= 16 r^4` for all `r >= 2`; the shell of lattice cells `k in (1/2) Z^4` with `R-1 <= |k| <= 2R+1` has `(8R+5)^4 < 4096(1+R)^4` cells; exact counts at `R = 1,2,3` are `6577, 49624, 188864`. An explicit cruder bound is `(8R+5)^4 <= 13^4 R^4 = 28561 R^4`, giving a composed annular error `456976 (R-1)^4 E(R-1)` along `R = r+1`.
- **Critical exponent 4 is sharp.** For `E(R) = C R^{-p}`, `R^4 E(R) = C R^{4-p}`: diverges for `p < 4`, equals `C > 0` at `p = 4` (fails `(AN)`), decays for `p > 4`. The logarithmic gain `E(R) = R^{-4}/(1 + log_2 R)` passes along `R = 2^m` (`R^4 E = 1/(1+m) -> 0`).
- **One-way bridge.** Uniform-in-cutoff bounds `E^{(N),T}_{f,B}(R) <= C_{f,B}(1+R)^{-4-eps}` (`eps > 0`, constants independent of cutoff and volume, on the no-wrap chart `|z| <= ell_N/2 - 4`) or the frame-sector spectral gap `m_frame > 0` under `(SD)` imply limit `(AN)` by the clustering argument; the converse fails. Pointwise cutoff `(AN)` at every finite cutoff does not imply limit `(AN)` (exact rational uniformity-gap witness `E_k(R) = R^{-4}` for `R <= k`, `R^{-5}` for `R > k`: `sup_k liminf_R R^4 E_k = 0 < 1 = liminf_R sup_k R^4 E_k`).
- **Liminf does not yield a uniform rate (exact rational witness).** Let `R_1 = 2`, `R_{j+1} = R_j 2^j` (so `R_j = 2^{1+j(j-1)/2}`, `R_12 = 2^67`), `eps_j = 2^{-j}`, and `E(R) = eps_j R_j^{-4}` on `[R_j, R_{j+1})`. Then `E` is nonincreasing, `R_j^4 E(R_j) = 2^{-j} -> 0` so `liminf R^4 E(R) = 0`, yet the left peaks are `(R_{j+1}/R_j)^4 eps_j = 2^{4j} 2^{-j} = 2^{3j} -> infinity`, so `sup_R R^4 E(R) = infinity`. A consumer may not export a uniform clustering rate from literal `(AN)`.
- **Frame anomaly dimensions (quoted finite facts).** `|B_4| = 384`, `dim Sym^2(Lambda^2 R^4) = 21`, `dim Hom_{B_4}(Lambda^2, End V19) = 10 = 3 + 5 + 1 + 1`, canonical orbit dimension 3, noncanonical gap 7.

## 5. Missing hypotheses (named)

- **For the frame/existence/Clay bundle:** `AN_FRAME` (literal `(AN)` on one-frame-plus-scalar lists, and all frame lists for the all-list extension); `SD_FRAME` (`(SD)` on two-frame lists); `WARD_FRAME` (frame-slot Ward identity with the contact of the stress tensor); `SHARP_TIME` (sharp-time fields and spatial-coincidence contacts); `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47` (Balaban/Smith reading leaves; `UV_FEAS` constructible, `BAL_PRINT` imported); `I2` (increment-birth/stress-tensor input); `E_HYP` (Hypothesis 10.16 terminal clustering, equivalent to spectral gap; `E_WILSON`/`E^+` one-way sufficient seed); and for the all-groups target `ALL_G_LIFT`.
- **Sufficient replacements for the annular leaf:** `L_UAN-exp` (uniform-in-cutoff/volume `E^{(N),T}_{f,B}(R) <= C_{f,B}(1+R)^{-4-eps}` on the no-wrap chart); `L_FRAME-GAP` (spectral gap `m_frame > 0` of the reconstruction from words with at most one frame insertion under `(SD)`, giving `|C_{g,f}(z)| <= C_{f,B} exp(-m_frame |z|/2)` for `|z| >= 2(s+3)` with `C_{f,B} = exp(m_frame(s+3)) c_B ||[F]||`).
- **For the gap routes (no `AN_FRAME` needed):** Smith-E side - `E_HYP` (or the one-way seed `E^+`), with the wall-I torus/dyadic equivalents; Wall-II side - `GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (or the other Wall-II bundles `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}`, `{CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}`, `{GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}`, `{LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}`, `{H2_DIAG_IR, FT_W}`, `{H1, H2_DIAG_IR, DEF44_LIMIT, REG_AC}`); `BP_LOC_WILSON_TUNING` and `(H2)_diag` remain open for actual Wilson.
- Every listed leaf or lemma is open for the actual four-dimensional SU(2) Wilson measure. None of the certified finite-graph, rational-arithmetic, or model-class statements proves or refutes it.

## 6. Verification

A deterministic pure-standard-library certificate recomputes: source anchors and line locks in Section 8 of the manuscript; all graph bundles, cuts, ablations, closures and non-reachability across the three consumer presentations; every constant and bracket above with exact rational arithmetic and explicit rational series for logarithms and exponentials; annular shell counts, transfer inequalities, critical-exponent table, and both witnesses; and six corruption controls (constant mutation, edge removal, exponent misclassification, ratio mutation, inequality flip, source-anchor absence), all detected. Result: 111 checks pass, 0 fail. A machine-readable card records the bundles, constants, missing hypotheses and cross-references. The certificate script, its log and the card accompany this report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
