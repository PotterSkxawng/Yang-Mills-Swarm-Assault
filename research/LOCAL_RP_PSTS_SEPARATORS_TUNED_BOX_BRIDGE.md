# Bridge card: local RP/PSTS separators, the tuned-box gap, and the consumer proof graph

## Summary

This note maps the recent local reflection-positive (RP)/PSTS separator results and the two-sided tuned-box gap kill test onto the repaired existence-plus-mass-gap consumer graph, with exact certified constants and explicit missing hypotheses. Its central findings are:

1. The repaired consumer graph has a unique minimal 8-leaf existence bundle
   `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`
   with 8 minimal cuts; `CLAY_SU2` has the same single bundle and 8 cuts, and `CLAY_ALL_G` has the single 9-leaf bundle `B_ex ∪ {ALL_G_LIFT}`. The pure numerical gap predicate `GAP_TARGET` has 7 minimal bundles and 18 minimal cuts, including the Wall-I singleton `{E_WILSON}` and the Wall-II bundles `{H2_DIAG_IR, DEF44_LIMIT, REG_AC}`, `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}`, `{CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}`, `{GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}`, `{LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}`, `{H2_DIAG_IR, FT_W}`. These counts are recomputed from the rule table.
2. No accepted separator or gap result moves any leaf, bundle or cut. All actual-Wilson leaves remain **OPEN**.
3. Structural axioms do not yield the tuned-box bound: locality + reflection positivity + strict positivity + unique vacuum + uniform positive physical gap fails the tuned-box bound in an explicit ultralocal transfer family; adding nearest-neighbour spatial coupling in all three directions fails in an explicit anisotropic Gaussian family; adding PSTS exchange symmetry (P1/P2) plus all-direction coupling fails in an explicit four-field line-factor family (whose dynamical sector is still spatially ultralocal). Gap-only and zero-free-strip arguments also fail, and at time power T >= 2 the exact two-sided operator-class extremum falls below c, so any proof using only `mI <= K <= MI` and the spectrum of D cannot certify the tuned-box ceiling there.
4. The conditional route from the tuned-box trace bound to Smith's defect bound uses exact constants: with c = 1/8192, H(c) = (2187/512)c + (e^{27c}-1)^2 <= 5.323202511066e-4 < 533e-6 < x_* = 2.7115718183e-3, and Phi_*(533e-6) < 5.3769e-4 < 2/137 with margin > 27.1. Its missing inputs are named below.

All statements are finite consumer-graph logic, exact rational/interval constants, or model-class statements about explicit local transfer families. None is a proof or disproof for actual four-dimensional SU(2) Wilson theory; the tuned-box bound, Smith's E, the mass gap, (H2), BP_loc, existence and the Clay problem remain **OPEN**.

## Consumer graph and constants

- Wall-I (`E_WILSON`): Smith defect bound `D_N(h; ell0) <= 2/137`; `C* = 1708/25`, `q_max = C*(2/137) = 3416/3425 < 1`, `1-q = 9/3425`, gap `>= ell0^{-1} log(3425/3416) = 0.00263119578786518.../ell0`, dyadic doubling `D_N(h; 2^j ell0) <= (25/1708)(3416/3425)^{2^j}`; the threshold `c = 1/8192` lies below `delta_10^max = 9.8926626483e-4` and above `delta_11^max = 6.6861e-5`, so the forward dilation is `j = 11`.
- Wall-II (`BP_loc` / `(H2)` routes): `vartheta = min(1/2, 1/C_A)/Gamma <= 1/2`; `m* = 16 vartheta/(625 e^2 ell)` (v7), improved `m*imp = vartheta/(16 e^2 ell) <= 1/(32 e^2 ell) = 0.004229228.../ell`, `m*imp/m* = 625/256 = 2.44140625`.
- Tuned-box constants: `c = 1/8192`, `delta = e^c - 1 = 1.22077763383771e-4`, `a_* = log(1/delta) = 9.010852311502157...`, `Phi_*(c) = 2.7942523523224948e-5`, `x_* = 0.0027115718183142349`; improved ascent constants `q = 28(e^{27c}-1) = 0.0924374047...`, gap rate `log(1/q) = 2.381223569.../T0` (improving the older `log(63/32) = 0.677398824.../T0` by > 3.5x), relaxed moving-box threshold `5.7e-4`, ascent ratio 1 instead of `5.170790562716...`.
- Multiplicity thresholds: `a_* + log M` for M = 2, 3, 7, 8 equals 9.703999492, 10.109464600, 10.956762461, 11.090293853; the free massive boson benchmark has `mu_* = 12.237453098658...`, `log M_eff = 3.226600787`; the principal torus has `P = 48T^4` plaquettes and zero-free strip half-width `pi/(96T^4) -> 0`.
- Two-sided class extremum: for `T_D = D^{1/2} K D^{1/2}` and `X_T = log(Tr T_D^T / lambda_max(T_D)^T)`, the exact minimum over `mI <= K <= MI` is `log(1 + e^{-2 beta P T} sum_{i>=1}(d_i/d_0)^T)`, attained at `K_* = mI + (M-m) P_0`. At `beta=1, L=1`: `A_1 = 0.212134...`, `A_2 = 1.713115041e-5 < 0.141 delta`, `A_3 in (6.526207878e-9, 6.526223088e-9)`; the invariant low-sector bound gives `e^{-6}Q_1 > delta` with ratio > 23 at T = 1. Thus envelope-only proofs are dead for T >= 2.

## Missing hypotheses

To obtain Smith's E (and the Wall-I mass gap) for actual Wilson one needs:
1. the actual-Wilson tuned-box trace bound `X(T0) <= 1/8192` for some `3 <= T0 <= N t0` at all large N;
2. an exact shooting-trajectory / fixed admissible side match `T1 = N t1`, `t1 >= t0` (floors give only a moving-side defect);
3. principal spectral convergence with strict margin if a continuum criterion is used;
4. the quoted Smith dyadic-doubling, gap/thermal and Osterwalder-Schrader reconstruction inputs.

For `(H2)`, `H1`, `BP_loc` one needs the corresponding open leaves (`H2_DIAG_IR`, `BP_LOC_WILSON_TUNING`, `DEF44_LIMIT`, `REG_AC`, etc.); the tuned-box trace bound neither implies nor is implied by them. A valid proof of the tuned-box bound must supply Wilson-specific structure beyond locality/RP/PSTS/gap/spatial coupling or a uniform multiplicity/tail control; separators exclude the structural-axiom routes but do not touch actual Wilson.

## Reproducibility and scope

A deterministic pure-standard-library checker recomputes the minimal bundles and cuts, verifies all rational/interval constants and errata repairs with exact fractions, parses the machine-readable bridge graph, and rejects injected corruptions. All actual-Wilson targets remain **OPEN**; no finite, model-class, abstract or conditional statement here is a 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
