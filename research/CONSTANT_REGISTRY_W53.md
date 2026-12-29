# Global headline-constant registry: report reconciliation, conflict adjudication and corrected values

## Summary

This note maintains the global headline-constant registry from the earlier working reports baseline (48 report rows + 45 baseline rows, 16 flags, 117 checks) and the report snapshot (18 rows, 17 flags, 64 checks) through the late-report and report corpora (snapshot 2026-12-25 17:50 UTC: 453 report reports, of which 249 landed after the report snapshot and 229 carry constants; 370 report reports, 97 claims, 116 public reports, 25 errata files, 608 constant-bearing files). A deterministic pure-standard-library audit (`fractions.Fraction`, 100-digit `Decimal`, own Machin pi, atanh logarithm, Taylor exponential and Bessel series) independently checks 105 identities, enclosures and corruption controls. Result: **105 checks passed, 0 failed**.

report introduces certified SU(2) character sums and gauge-invariant class constants, a cube-activity/KP threshold, a backfilled `UV_FEAS` two-comparison correction, a three-scope cost-18 series reconciliation, a corrected weighted-coherence coefficient, and several display/scope errata. All mathematical targets for actual 4D SU(2) Wilson lattice gauge theory remain open; every row is finite algebra, exact computation, a reduced/model-class/testbed statement, or a conditional certificate.

## 1. SU(2) character sums, gauge-invariant class constants, and stale `(2n+1)^2` tokens

With `r_n = I_{n+1}(1)/I_1(1)` and the corrected full-link multiplicity `(n+1)^2` (the seed index `n=2j` labels spin `n/2`, dimension `n+1`), independent Bessel-series recomputation gives

`r_1 = 0.2401937238700897`, `r_2 = 0.0392251045196410`, `r_3 = 0.0048430967522435`,

`S_1 = 2.404881925511`, `S_2 = 1.245000694077`, `S_3 = 1.055974999215` (`S_T = sum_n (n+1)^2 r_n^T`),

`A_2 = e^{-12}(S_2^3 - 1) = 5.7127925046e-6 = 0.04679633986 delta`,

`A_3 = e^{-18}(S_3^3 - 1) = 2.7033211024e-9 = 2.2144254838e-5 delta`.

The exact gauge-invariant sums over three link labels (vacuum excluded; low-sector multiplicities `1,3,6,5`, 15 states) give the class exponents

`e^{-6} G_1/delta = 29.997061037`, `e^{-12} G_2/delta = 0.010060933149`, `e^{-18} G_3/delta = 5.3557527661e-6`,

with `G_1 = 1.477345800827`, `G_2 = 0.199898074115`, `G_3 = 0.042929690642`. The low-sector polynomial `Q = 1 + 3r + 6r^2 + 5r^3` gives `Q(1) = 2.13602683409403`, `Q_2 = 0.19401013763182`, `Q_3 = 0.04273799510101`, with `log(1+Q_2)/c = 1452.585` and `log(1+Q_3)/c = 342.835`. At `T=7,8` the gauge-invariant sums satisfy `G_7 = 1.38386667e-4 > delta > G_8 = 3.3237193e-5`, and `log 15 > c` (`22184.35c`).

Frozen report ledger text and earlier cards still quote the withdrawn single-link `(2n+1)^2` overcount tokens: `S_1 = 4.423925318`, `S_2 = 1.558870650`, `S_3 = 1.126231900`, `A_2 = 1.713115041e-5 = 0.14033 delta`, `A_3 = 6.526208059e-9 = 5.346e-5 delta`, and `40.73 delta` with the retracted `1,3,9,15` table. These are valid only as conservative upper bounds, not exact values. The replacement class witness `K_boost` gives `X_T >= log 15 > c` for every `T >= 1`, whereas the earlier `K=mI` witness fails for all `T >= 8`. The floor/ceil boundary is exact: `1000 a_*/9 in (1001, 1002)`, `9*1001/1000 = 9.009 < a_* < 9.018 = 9*1002/1000`.

## 2. Cube activity and KP threshold

For the single-cube closed polymer activity `w_cube(beta) = 4 u(beta)^6` with `u(beta) = I_2(beta)/I_1(beta)`, the necessary KP majorant bound is `78 w_cube(beta) <= 1/e = 0.367879441...`, i.e. `w_cube <= 1/(78e) = 0.004716403091941568`. Exact outward Bessel evaluation gives

`w_cube(2.2) = 0.04016581965518684` (`78 w_cube e = 8.51619738 > 1`),

`w_cube(14) = 2.0548040006` (factor `435.6718`), and the threshold bracket `beta_KP in [1.402595540094249, 1.402595540094250]`.

Hence the literal uniform-in-`N` character-gas KP hypothesis is refuted for `beta >= beta_KP` and along the Smith trajectory (`beta_eff >= e^20/8 = 6.064565e7`). At the fixed-coupling witness `beta_W = 0.55615`, however, `w_cube = 2.6772911e-5` and `78 w_cube = 0.002088 < 1/e`, so cube-KP holds there by a factor of about `176.2`, and the v6 margin is unaffected. A checkpoint that quoted `w_cube(0.55615) > 0.0401658` was corrected: `0.040165819655` is the value at `beta=2.2`.

## 3. `UV_FEAS`: missing second comparison and repair

The printed `UV_FEAS` recipe `0 < gamma^2 <= 15/(49D')` with `D' = 3A_L/2 + 2E` omits Smith's second displayed inequality `2E gamma^2 <= R2(beta_B) = 1 - (1+beta_B)^{-2} = R1(beta_B)/(1+beta_B)^2`, where `R1(beta) = beta(2+beta)`. At `beta_B = 1/7`, `R1 = 15/49`, `R2 = 15/64`, difference `225/3136`; also `R1(1/10) = 21/100`, `R2(1/10) = 21/121`, `R1(1/100) = 201/10000`.

Exact counterexamples to the single-cap recipe: `(A_L, E, D', gamma^2) = (1/4, 1, 19/8, 120/931)` satisfies `D' gamma^2 = 15/49` but fails `2E gamma^2 = 240/931 > 15/64` (surplus `1395/59584`); `(1, 10, 43/2, 1/80)` fails with `2E gamma^2 = 1/4 > 15/64` (surplus `1/64`); `(1, 9, 39/2, 10/637)` fails with `180/637 > 15/64`. The repair cap is

`gamma^2 <= min{ 15/(49D'), 15/(128E), theta_B/(2(1+C_8)), 1/8, 1/(8E) }`.

At the first witness, `gamma^2 = 15/128` gives `D' gamma^2 = 285/1024 <= 15/49` and `2E gamma^2 = 15/64` exactly; at the second witness the repair is `3/256`. The single cap implies the second inequality if and only if `D' >= 128E/49`, equivalently `A_L/E >= 20/49`. The feasible witness `(A_L, E, gamma^2) = (1, 0, 15/343)` satisfies both bounds and `(gamma^2 + 16/3) gamma^4 = 414975/40353607 <= 1`.

## 4. Cost<=18 series, orbit inventory, and display erratum

Let `D = 547,930,452,787,200 = 240*2,283,043,553,280 = 16,800*32,614,907,904 = 2^28*2,041,200 = 2^32*127,575`. The three declared cost<=18 scopes are reconciled exactly:

- old boundary-support `beta^18 = -5,694,677,477/D`;
- missing cost<=16 `-12,025,021/2,283,043,553,280 = -2,886,005,040/D`;
- corrected-partial earlier report (no cost-18 even-spin insertions) `beta^18 = -8,580,682,517/D`;
- corrected-partial E39-05 `beta^18 = -8,019,352,517/D`, `K = 38,500,624`;
- **full canonical cost<=18 `beta^18 = -7,963,164,917/D`, `K = 38,000,400`**.

The gaps are `561,330,000/D = 275/2^28` and `56,187,600/D`; total cost-18 numerator is `617,517,600 = 36,757*16,800`, giving the new leading term `36,757/32,614,907,904`. The K chains are `32,035,216 + 2,104,704 + (3,379,200 + 481,280) = 38,000,400` and `38,500,624 - 981,504 + 481,280 = 38,000,400`. The cost-18 inventory is `399 orbits / 20,768 supports` (`393` connected `20,528` + `4` cube-bubble `144` + `2` zero-amplitude tricube `64+32 = 96`), with monomial sums `10/243, 29/1296, 7/1152, 3/32, 275/512`.

A display erratum is corrected in earlier report line 10: the printed `-3,455,397,773/136,982,613,196,800 + 41,081/2^18 = -8,580,682,517/D` is false. The correct area-18 all-half leading term is `41,081/2^32 = 41,081/4,294,967,296`, and

`-3,455,397,773/136,982,613,196,800 + 41,081/4,294,967,296 = -8,580,682,517/547,930,452,787,200`

holds exactly (the same report already prints the correct denominator elsewhere). No constant, coefficient, or ledger value changes. The Borel-Stokes jet is `Q0 = -38,000,400`, `Q1 = -1,831,151,992`, `Q2 = -21,234,143,413`, `Q3 = -629,276,828,575/6`, `G0 = 1,124,746`, `G1 = -29,498,956`, Stokes ratio `228,893,999/9,500,100`, leading lateral magnitude `76,000,800`, discriminant `-3,102,129,929,005,353,536`.

## 5. Weighted-coherence leading coefficient and BASE touch count

For the gauge-invariant small coarse-plaquette trace `g_P = Tr_fund(2x2 loop)` in the canonical even-site `b=2` C-map on a finite no-wrap torus, the weighted coherence is even in `beta_W` and begins at `beta_W^2`:

`c2_W(n') = (7n'^2 + 8) / [16 n'^2 (n'+1)(n'+3)]`, `c2_L(n') = (5n' + 8) / [16 n' (n'+1)(n'+3)]`,

`R_coh^(1)(n') = n'(7n'^2 + 8)/(5n' + 8)`, with `c2_W = R_coh^(1) c2_L / n'^2`.

The corrected BASE touch count is `N_touch = n'^2 (n'+1)(n'+3)` (`60, 560, 2268, 6336, 14300, 28080` at `n' = 2,4,6,8,10,12`), not `n'^2 (n'+2)^2` (which overcounts by `n'^2` via vertex-only anchors carrying zero loop-link base). The superseded coefficient `c2_wrong = (7n'^2+8)/[16 n'^2(n'+2)^2]` gives, e.g., `5/384` at `n'=4` instead of the exact `3/224`; the ratio is `(n'+1)(n'+3)/(n'+2)^2 < 1`. Exact `c2_W` values are `3/80, 3/224, 65/9072, 19/4224, 177/57200, 127/56160` at `n'=2,4,6,8,10,12`; `c2_L` values `3/80, 1/80, 19/3024, 1/264`; `R_coh^(1)` values `4, 120/7, 780/19, 76`. The comparison with the single-link coefficient `c2_link = 3/[8n'(n'+1)]` is `c2_W/c2_link = (7n'^2+8)/[6 n'(n'+3)]` (`3/5, 5/7, 65/81, 19/22` at `n'=2,4,6,8`); `g_P` is smaller for `n' <= 16` and larger for `n' >= 18` (sign governed by `n'^2 - 18n' + 8`). The exact deficits are `7/16 - n'^2 c2_W = (28n'+13)/[16(n'+1)(n'+3)]` and `5/16 - n'^2 c2_L = (12n'+15)/[16(n'+1)(n'+3)]` (the latter corrects a parenthetical numerator in an earlier directive). Also `N1 = (7n'^4 + 8n'^2)/16 = 9,120,585,1824` and `S1 = n'(5n'+8)/16 = 9/4, 7, 57/4, 24` at `n'=2,4,6,8`.

## 6. Sharp-time constants and the `9/pi^4` bracket erratum

`c_G = 11/(3 pi^2) = 0.371511006688571828...` lies inside the stated interval `[0.371511006688571, 0.371511006688572]`. By contrast, `9/pi^4 = 9/97.409091034002437236... = 0.09239384029215901670...`: a report report printed the tight bracket `[0.0923938402921589, 0.0923938402921590]` (and a degenerate `[0.0923938402921590, 0.0923938402921590]` in its certificate), whose upper endpoint is below the true value by `1.67e-17`. Valid outward brackets are `(0.0923938402921590, 0.0923938402921591)` at 16 decimals and `(0.092393840292158, 0.092393840292160)` at 15 decimals; the value and the coefficient `9/pi^4` are unchanged.

The 3D/4D contact counts are `56 = 1+3+6+10+15+21` and `70 = 35+20+10+4+1`; symmetry-reduced counts are `3` O(3), `4` B_3, `3` O(4), `4` B_4. The Fourier transform of the equal-time singularity is `FT[Pf|x|^{-8}](p) = -(pi^2/360)|p|^5` with Gaussian pairing `-pi^3/30`. The contact ambiguity `56` holds only for extensions of scaling degree `<= 8` (with the OPE-compatibility qualifier); without that qualifier order-6 scalar contacts count `C(9,3) = 84` (e.g. `Delta^3 delta` has degree 9). The quantity `32n` (`64` at `n=2`, `96` at `n=3`) is only the exponent of the `(E0')` upper-bound ceiling, not a forced sharp-time growth gap; the `64-5=59` "slack" compares unrelated exponents. Consumer naming `WIGHTMAN_STD` should be split into `WIGHTMAN_DIST` (10 leaves/24 cuts), `WIGHTMAN_CONTACT` (11/25) and `WIGHTMAN_CONTACT_OP` (12/26); the two `sec10.tex` hashes (byte vs CRLF-normalized) identify the same file.

## 7. Strong-coupling v6 margin and kill-multiplicity convention

The v6 tightened margin is `1.007596472058e-6` (total `0.014998992403527942`, rounded `0.014998992403528`); the all-known wide v6 margin is `1.007593867782e-6` (`0.014998992406132`); the v4 canonical pre-F20 margin is `1.007627279593e-6` (`0.014998992372720`); older rows `1.007628276998e-6` (v3), `1.007758617055e-6` (v2), rounded-input `1.007758416e-6` and the stale `8.289342201348e-6` are superseded; `R_n11 = 7.281583584e-6` is load-bearing (rows omitting it overstate the margin by `8.2255x`). The F=20 shell cap is `R_caps20 <= 1.648073651897507e-11`, with coefficient `1,672,624 = 172,260*(260/27) + 2,592*(16/3) = 1,658,800 + 13,824`. Since `margin/R_caps20 = 61137.8303`, **61,137 additional copies** of `R_caps20` keep the margin nonnegative and **61,138 additional copies** flip it negative; the **canonical total** count is 61,138 nonnegative / 61,139 negative. Earlier statements of "61137" and "61139" differ only in whether the copy already embedded in the margin is counted. Also `R_tail = 0.014469783683245958 = 96.4652%` of `F_s = 0.015`; the v6 margin is `0.00696%` of `R_tail` (`R_tail/margin = 14360.69`), and the `R_tail` derivation is valid only for embedded `E_{1/2}` (a `3*5^{F-1}` derivation is refuted at `F=24`).

## 8. Other flags: Klein bottle, layered `BP_loc`, all-g constants, stale logarithm

- **Klein bottle sign conflict (open).** Earlier finite edge-manifold work certifies the closed cubical Klein bottle (`F=50, E=100, V=50, chi=0`) fundamental-character amplitude `+2^{-50} = +1,125,899,906,842,624^{-1}`; a later report calls the finite `K50` Klein bottle "negative" without displaying an amplitude, support construction, or computation. The sign is not determined by orientability (`RP^2` `S24` is `-2^{-23}`; the Klein bottle is `+2^{-50}`). Keep `+2^{-50}` at its source scope; the negative claim is unsupported and remains an open conflict. The open-boundary Möbius per-band `-2^{-33}` (`[beta^16]E = -2^{-31}`, derivative `-2^{-27} beta^15`) is an open-loop effect only.
- **Layered `BP_loc` and `H2_DIAG` constants (class scope).** W floors `2/3` (Haar) and `6/7` (weights `(3,1)`); anchor counts `n^3(n+2)` = `32, 135, 384, 875, 1728, 3087, 5120, 8019, 12000, 17303, 24192, 32955, 43904, 57375, 73728` for `n=2..16`; `1+2/n'`; `c2 = 3/(8n')`, `c1 = 3/(16n')`; `K_t(n') = 3n'^2 + 32n' + 64` (`240` at `n'=4`, `140` at `n'=2`), non-path `2n'^2+24n'+48` (`176` at 4, `104` at 2); `F_weak(n') = (n'/(n'-1))^3`: `64/27, 216/125, 512/343, 1728/1331, 4096/3375` at `n'=4,6,8,12,16`, tower `32768/29791, 262144/250047, 2097152/2048383` at `32,64,128`; `C_A' = (n'+1)/(n'+2)`, `C_B' = 3/2`; `lambda = 15/16` at `m=1/2`; `varpi_sup = 3/4 + 3^240/(3^240+1)^2 in (3/4, 15/16)`, chain `3/4 < varpi_sup < 15/16 < 1 < 1+2/n'`; `e_1..e_4 = 1/4, 2/5, 29/56, 124/205`, `m^2 e_2 = 1/10 > 1/16 = m^4`. The `127/128` SU(2) rate is refuted and withdrawn; layered `15/16` is true but non-sharp and does not transfer to positive-coupling actual Wilson.
- **All-g/SU(3) constants.** `kappa_G = h^v/(2 ell_rho)`, `R(G,rho) = D h^v/(29 ell_rho)`; curvature `(2D/29) kappa_G`, BP `D kappa_G/24`, `D kappa_G/21`, ungauged `D kappa_G/16`, `g^2_min = 58 ell_rho/h^v`, `lambda_min = 58D ell_rho/h^v`; SU(3) six-staple witness sum `diag(6,0,0)`; spin-`j` `R = 3/[29j(j+1)]`, ratio `(4/3) j(j+1)(2j+1)^2`; `2D/kappa_G = 4` for SU(3) (not 2), `E8 = 496/(1/4) = 1984`, `Sp(2) = 8/(3/2) = 16/3`. Per-group all-G existence remains open.
- **Stale logarithm in a report report.** A report constants line still prints `log(3425/3416) = 0.002631195787865213...`, the earlier high-by-`3.06e-17` misprint. The exact value is `0.002631195787865182408270...`; use the outward 19-dp bracket `(0.0026311957878651823, 0.0026311957878651825)` or the coarse `0.002631195 < log < 0.002631196`. No constant in that report's finite table changes.

## 9. Certified base constants carried forward

The earlier working reports snapshot constants remain valid except where explicitly updated above: `c = 1/8192`, `delta = e^c - 1 = 1.220777633837710765...e-4`, `a_* = 9.010852311502157306...`, `C_* = 1708/25`, `D_* = 2/137 = 30/2055 = 3/274 + 1/274`, `q = 3416/3425`, `1-q = 9/3425`, `625/256 * 16/625 = 1/16`, `delta_10^max = (25/1708)(3416/3425)^1024 = (25/1708) q^1024 = 9.892662648327e-4 = 8.104069c > c = 1/8192`, `delta_11^max = 6.686121378e-5 = 0.547727c < c`, `delta_10^max < x_*^E = 0.0027115718`, `Phi_*(13/5000) = 0.013389842534680... < U = 0.014300116441340... < 2/137`, `Phi_vol(1/8192) = 2.3014909716850123e-4`, `Phi_*(1/8192) = 2.7942523523224948e-5`, `ln(3425/3416) = 0.002631195787865182408...`, Bessel `Q(1) = 2.13602683409403975786...`, mass-gap route order `log(3425/3416) < 23/5000 < 93/20000 < 363/50000` with `C_exp = 68.004180688439...`, `q_exp = 0.992761761875...`, factor `242/155`; `beta_CD in [1/12, 1/8]` (`beta_CD = 1/12` retracted); `kappa_* >= 6` sharp (`C_6 = 4/A_L`); Fricke identity `tr(ABA^-1B^-1) + tr(ABAB^-1) - tr(A^2) - tr(I) = 0`; cost<=18 full series/inventory above; adaptive K=420 leader `B(1)/delta in [697.639572590785634..., 697.639642603050821...]`; v6/v4 margins above; and the actual-Wilson scope firewall.

## 10. Reproducibility and scope

The independent audit is pure Python 3 standard library, deterministic, no network, no file inputs; it includes corruption controls rejecting the old `(2n+1)^2` sums, `delta_10^max < c`, a one-unit-off `beta^18` numerator, the stale 397/20,672 inventory, `Q_8 > delta`, a wrong `15/128` repair, single-cap `UV_FEAS` acceptance, and the printed `9/pi^4` upper endpoint.

**Scope firewall.** Every actual 4D SU(2) Wilson target - `(B°)`, `(B_tun)`, Smith's `E`, `(H2)_diag`, `(H1)`, SDPI/M2, `BP_loc`, mass gap, continuum, and Clay - remains open. No finite-model, reduced-chart, testbed, or conditional result is presented as an actual 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
