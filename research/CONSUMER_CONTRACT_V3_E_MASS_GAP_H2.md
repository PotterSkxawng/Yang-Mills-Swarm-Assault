# Scope-enforced consumer contract v3 for E, the mass gap and (H2): certified constants, fresh toron replay, and overclaim corrections

## Summary

This note delivers the version-3 consumer contract for the three load-bearing targets of the 4D SU(2) Wilson programme: the finite-volume defect target E, its mass-gap consequence, and the block-averaging target (H2). Every harvested opening is mapped to a typed statement with its true scope, exact constants, named hypotheses and open leaves. The v3 contract folds the latest corrections: the 15/16 local cube-chain gap is restored by an averaged proof while the old per-cube bound stays false; the canonical reduced-model toron leader is now K=420 at shape a=21/20; first-order actual-Wilson coherence and the leading O(beta_W^2) disjoint-cut inner product enter the record; the effective-range fibre margin replaces the exact fibre-margin criterion; the residual for B_eff = B_L is a single scalar equation; and the real-class/SU(2) layered separator has sharp ceiling 9/16 at b=2. A fresh exact recomputation from the published rational cluster endpoints certifies the toron trace, Omega and all-beta brackets. All actual 4D SU(2) Wilson targets remain OPEN.

## Scope verdict

- PROVED: the consumer equivalences and constants quoted from finite-volume inputs; finite/local algebra; reduced constant-mode toron Ritz statements; constrained pure-link layered model statements; product-Gaussian and finite-dimensional block-class theorems; actual-Wilson coherence at first order in beta_W and its O(beta_W^2) cross-cut inner product.
- OPEN for actual 4D SU(2) Wilson: E, (B_*), (B_tun), (H2)_diag, BP_loc, mass gap, finite-beta all-order coherence, weighted (W)/M2, uniform fibre margin, B_eff <= B_L or B_eff = B_L, (O4c), (SI+), (I1), (I2), (CTL)_s/P, (CF)_SN/(UCA*), the Def.-44 diagonal limit, observable regularity, continuum existence and uniqueness, Clay.

## 1. Consumer contract for E (mass-gap route)

Fix G=SU(2), odd block factor L >= 13, odd localization modulus M_B, terminal h >= h_F, spacing a_N = L^{-N}, and exact-shooting bare coupling beta_N(h). With D_N(h;S) = 16 log Z_N(S) - log Z_N(2S), E is: there exist ell_0 in 2 M_B N and K such that D_N(h;ell_0) <= 2/137 for all N >= K. Its truth for actual Wilson is OPEN.

- Equivalence: E <=> (B_*): theta_N^cub(s) <= s_* = e^{x_*^E} - 1 = 0.002715251454291... eventually, where x_*^E = 0.002711571818314... is the unique positive root of Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2) = 2/137.
- Wider window: E <=> theta_N^cub(s) <= e^x - 1 eventually for every x in [delta10_max, x_*^E], delta10_max = (25/1708)(3416/3425)^1024 = 9.89266264832659e-4. The ordering delta11_max < 1/8192 < delta10_max covers the standard seed 1/8192. Rational alternative x_0^E = 13/5000 is certified by an exact rational bound Phi_*(13/5000) < 2/137.
- FVC package: with w = (8,4,2,1), b_i = 2 log(1+theta_i(ell0)) - log(1+theta_i(2 ell0)) >= 0 and D_N = sum_i w_i b_i, E is equivalent to sum_i w_i b_i <= 2/137. Sufficient single-time thresholds t_i = f^{-1}(2/(137 w_i)) for f(t) = 2 log(1+t) - log(1+t^2): t_0 = 0.000913242517, t_1 = 0.001828157642, t_2 = 0.003663036489, t_3 = 0.007353207196; uniform flux/thermal threshold eta_* = e^{1/2055} - 1 = 4.867364226e-4.
- Statement fidelity: Phi_* and Phi_MAC are distinct certified functions. Phi_MAC(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{2^{3+i} x} - 1)^2) has Phi_MAC(1/8192) = 2.301490971685e-4 and root x_crit_MAC = 9.544279026589e-4. They must never be identified. The trace-branch constant x_FT = 0.000486854994... (root of f(x) = 2/2055) is a third distinct constant.

## 2. Mass-gap consequence (not an equivalence)

E at admissible ell_0 and K implies, on the dyadic family ell_N = 2^{j_N} ell_0 with N 2^{-j_N} -> 0, a uniform transfer gap >= m_{ell0} = ell_0^{-1} log(1/q), where q = C_*^{Smith} sup_{N>=K} D_N(h;ell_0) <= 3416/3425, together with the thermal condition. Via Prop. 10.76 and Thm 10.18 this yields ker H = C Omega and spec H contained in {0} union [m_{ell0}, infinity). This is PROVED-CONDITIONAL on the Smith existence inputs. The converse (a spectral gap implies E) is NOT proved; never state "Clay mass gap iff (B_*)". The constant C_*^{Smith} = 1708/25 is distinct from the coherence constant C_* = 1 and the two-loop coefficient c_* = 17/(3 pi^4).

## 3. Consumer contract for (H2) (block-averaging route)

Let (H2)_diag be the dyadic split inequality S(n_j, n_{j-1}; C_{A,j}, C_{B,j}) for all real f in A^(j), with uniform C_{A,j} <= C_A < infinity and prod C_{B,i} <= Gamma < infinity. With coarse (H1) BP(n0,1) (or BP(n0,1/2) on diagonal tori), Cor. 102 gives BP(n_k, varpi), varpi = min(varpi_0, 1/C_A)/Gamma. Repaired Theorem A'/B2 then gives the continuum spectral gap m_*^imp = varpi/(16 e^2 ell) = min(1/2, 1/C_A)/(16 e^2 Gamma ell) for canonical smeared observables, conditional on the Def.-44 diagonal limit (existence and nontriviality) and uniform Z/AC regularity. Since 118 < 16 e^2 < 119, 1/(16 e^2) = 0.008457.... All of (H2)_diag, BP_loc, the Def.-44 limit and observable regularity are OPEN for actual Wilson.

## 4. Certified constants (v3)

| Constant | Value / exact certificate | True scope |
|---|---|---|
| c, delta, a_* | c = 1/8192; delta = exp(1/8192)-1 = 1.220777633837710765e-4; a_* = log(1/delta) = 9.010852311502157306... | universal |
| M_inf, r_min | M_inf = 1-e^{-2c} = 2.441108251027834869e-4 in (1/4097,1/4096); r_min = 0.9997558742... | universal |
| 2/137, C_*^Smith, q_max | 2/137 = 0.0145985401459854...; C_*^Smith = 1708/25; q_max = 3416/3425 | Smith finite-volume target |
| x_*^E, s_*, x_0^E | 0.002711571818314...; 0.002715251454291...; 13/5000 | E single-cubic threshold |
| Phi_*(1/8192), Phi_MAC(1/8192) | 2.794252352322e-5 and 2.301490971685e-4; roots x_*^E and 9.544279026589e-4 | statement fidelity |
| delta10_max, delta11_max | 9.89266264832659e-4; 6.6861e-5 | E dyadic window |
| eta_*, t_i | 4.867364226e-4; [0.000913242517, 0.001828157642, 0.003663036489, 0.007353207196] | FVC |
| x_FT | 0.000486854994... | trace-branch boundary |
| BP_loc restored | varpi = 1 - m^4 = 15/16 at m=1/2 (averaged cube-overlap proof) | constrained sign-character layered model |
| BP_loc per-cube erratum | E[delta_out^2] at m=1/2: K=1 -> 1/4, K=2 -> 2/5, K=3 -> 29/56, K=4 -> 124/205, K=6 -> 10942/14965; m^2 E: 1/10, 29/224, 31/205, 5471/29930; per-cube ceiling m^2 | constrained layered erratum |
| CA layered bound | [m^2 v (b^2-1)^2/b^4] L0/n0, sharp ceiling (1-b^-2)^2 = 9/16 at b=2; sign case 9L0/(64 n0) | constrained layered class |
| SU(2) Tr_fund | uniform BP_loc 15/16 over m < 1/2 (63/64 at m=1/4), Lambda = 1/2; v_1 = 101/256 | constrained layered class |
| first-order Wilson coherence | R_coh^(1)(g) <= 3 n'^2 (BASE) / 5 n'^2 (SITE), beta_W -> 0 | actual Wilson, first order only |
| Wilson cross-A | <Q_{1,x*},Q_{1,y*}>_0 = 1/16; aggregate n'^4/16 at O(beta_W^2); 5 n'^2 anchors | actual Wilson, leading order |
| product-Gaussian testbed | C_* = 1; aligned pair 1/11, 4/21, 9/34; dense RP 720/47; K_W^* = 2 (sup); L <= 2/(n'+3); W <= 2n'/(n'+3) < 2; 4-star R_w = 1044495/1572608, R_coh = 1044495/16399; perpendicular R_w = 99/316, R_coh = 1584/35 | testbed only |
| effective-range margin | kappa <= rho W/n'^2, rho = ||(P_R D^{-1}P_R)|_R||; uniform (W) => M2 iff sup rho < infinity; Schur ceiling a0/(1 - a0 K_W/n'^2) iff a0 K_W < n'^2 | finite-dimensional block class |
| scalar coefficients | c_G = 11/(3 pi^2) = 0.3715110067...; c_* = 17/(3 pi^4) = 0.0581738994...; gamma2 = 51/121; q_new = 426149/428125 = 0.9953845255... | one-loop/two-loop/engine |
| B_eff residual | B_eff - B_L = Delta0 + Delta_fb, equality iff single scalar (M0) Delta0 + Delta_fb = 0; "iff (R1) and (R3)" is FALSE; c_2(tau) = 1507/6144 - (167/384) tau + (1/8) tau^2, roots 0.237046998... and 3.242119668... | conditional algebra / model class |
| linear estimators | ideal (sum c/u)/(sum 1/u); observable (u0 - uN - N A_L)/(sum 1/u); no outer A_L factor; max(E-j) = -1 | conditional algebra |
| flat-support NO-GO | finite-group D_full = 15 log(N_G/|G|) >= 45 log 2 >> 2/137; SU(2) mu_beta(F) = 0 at finite beta; retention <= 1001/8000 | finite-volume lattice |
| restricted-flat 1027/1028 | 1027 < q = 1/(e^{2/2055}-1) < 1028; D(1027) > 2/137 > D(1028); excess 1.152e-9, deficit 1.419e-5 | restricted-flat pure-link only |

## 5. Fresh toron replay and the canonical leader

Exact integer/`Fraction` fixed-point Taylor enclosures (60 decimal digits) recompute excited trace lower and upper bounds directly from the published rational cluster endpoints.

| Model / shape | Ratio bracket B/delta | Omega_allow(1) | All-beta failure | Ritz upper sheet |
|---|---|---|---|---|
| K=420 a=21/20 (leader; 72 clusters, 420 states) | [697.351845805, 697.351915540] | (6.547290, 6.547291) | beta >= 1e15/11340125438148963 = 0.088182446, X=224667/100000, ratio 1.000061690 > 1 | beta <= 1e12/11340579721563 = 0.088178914, X=22467/10000, ratio 0.999913217 < 1 |
| K=238 a=21/20 (44 clusters, 238 states) | (694.443767102, 694.444114324), outward (694.443767, 694.444115) | (6.543111, 6.543112) | beta >= 441/5000 = 0.0882, ratio 1.000637414 > 1; refined Omega=0: beta >= 8819/100000, ratio 1.000682334; Omega <= 27/8: beta >= 127/500 | beta <= 1763/20000 = 0.08815, X=112347/50000, ratio 0.998607192 < 1 |
| K=238 a=1 | (692.795200283, 692.795546681) | (6.540734, 6.540735) | beta >= 353/4000 = 0.08825, ratio 1.001623745 > 1 | beta <= 441/5000, ratio 0.999542056 < 1 |
| K=238 a=6/5 | tight lower 684.829186971 (chief bound 684.827802) | > 6.528 | threshold 8839/100000 | - |
| K=210 a=1 | > 680.3155 (conservative X=10001/10000); level bracket (680.711432, 680.711773) | > 6.5225 | beta >= 883/10000 = 0.0883 | - |

Notes: shape tags (K, trial width a, full vs even-only clusters) are mandatory and ratios never compare across shapes. The K=420 a=11/10 record is quarantined: only upper endpoints of its 71/72 chained brackets are tight, and its threshold 0.088206 is weaker than 0.0882. Consumer thresholds sharpened from the K=238 a=21/20 certificate: Omega <= 27/8 failure beta >= 1587/6250 = 0.25392; gap threshold beta >= 30979/50000 = 0.61958; escape factors > 0.504857 and > 0.788668. Omega_nz = 3.374903941762 < 27/8. E_harm = 2 sqrt(3) pi = 10.882796 exceeds every flat-chart allowance. Compact W_c > 7.79 is a separate compact-model constant never mixed with the flat-chart numbers. cW threshold is leader-dependent: 3 pi^4 * 0.0224 = 6.545891 is inside the K=420 leader allowance 6.547290-6.547291 and escapes only the older 6.543111 (K=238 a=21/20) allowance; with the leader the flat-chart crossover is about 0.0224048.

## 6. Coherence v3 (actual Wilson at leading order, testbed for all-order)

Actual 4D SU(2) Wilson: at first order in beta_W (exact beta_W -> 0 limit), R_coh^(1)(g) <= 3 n'^2 (base-in-cube) or 5 n'^2 (closed-link) for every mean-zero coarse g. At O(beta_W^2) for the coarse-plaquette trial, disjoint cut states have nonzero inner product <Q_{1,x*},Q_{1,y*}>_0 = 1/16 and aggregate <S_{T0},S_{R1}>_0 = n'^4/16 (81 at n'=6), with 5 n'^2 nonzero anchors, single-edge norm squared n'^2(n'^2+2)/16, and aggregate correlation n'^2/(n'^2+2) = 18/19 at n'=6. Thus the old A-seam orthogonality is false for actual Wilson at small beta_W > 0, while finite-beta all-order R_coh <= C n'^3 remains OPEN.

Product-Gaussian testbed: R_coh <= n'^3 with sharp C_* = 1; aligned transverse pair 1/11, 4/21, 9/34; dense reflection-positive Gaussian 720/47; weighted K_W^* = 2 (supremum, not attained) with 8-star R_w = 2n'/(n'+8) -> 2, L <= 2/(n'+3), W <= 2n'/(n'+3) < 2; corrected 4-star and perpendicular formulas as in the table. Finite-dimensional block class: kappa <= rho W/n'^2 with effective-range margin rho; uniform (W) => M2 holds iff sup rho < infinity, and the sharp Schur ceiling is a0/(1 - a0 K_W/n'^2) when a0 K_W < n'^2. None of this closes actual-Wilson weighted (W), M2 or uniform fibre margin.

## 7. Overclaim register (28 entries, 13 topics)

Key corrections, each with source and scope in the machine-readable register:

1. Coherence C=1 is product-Gaussian testbed only; old A-seam orthogonality is false; 4-star and perpendicular formulas must use the corrected cross-A values; K_W = 1/4 and K_W = 1 are refuted.
2. The 1027/1028 boundary is restricted-flat pure-link only; finite-beta SU(2) Wilson gives flat event probability zero, finite-group Wilson forces the full flat sector with D_full >= 45 log 2 >> 2/137; the lift is a proved NO-GO.
3. Pure-link separators never prove or refute actual-Wilson cross-route implications; real-class/SU(2) ceiling is 9/16 at b=2; qualitative temporal coupling and isotropic plaquette positivity at strength ~ L0^-4 still separate.
4. BP_loc 15/16 is restored by the averaged cube-overlap proof; the per-cube m^4 bound is false (1/10 > 1/16 witness); citing "15/16 withdrawn" or the per-cube proof is stale; the weak rate 3/4+ is superseded.
5. Toron: the canonical leader is K=420 a=21/20; K=238 a=21/20 outward endpoint 694.444115; K=210 a=1 outward endpoint 680.711432; K=420 a=11/10 is quarantined; a lower-bound ratio < 1 is not non-failure; single-box failure does not refute (B_tun) or E.
6. Estimators have no outer A_L factor; max(E-j) = -1; the frontier T_N^h ~ (c/A)(ln N)^{1-q} has no 1/(1-q) factor.
7. B_eff - B_L is a single scalar (M0) Delta0 + Delta_fb = 0; the claimed equivalence with (R1) and (R3) is false; compensation counterexamples and pinned c_2(tau) roots realize all cases.
8. Phi_* and Phi_MAC are distinct; q_new = 426149/428125 not 0.995397; scalar extremizer S = 81/1000 with D_A = 1; rounded table endpoints are not strict bounds.
9. The mass gap is not equivalent to E or (B_*); only the forward conditional consequence is proved; escape-window thresholds 0.25392 and 0.61958 sharpen 0.254 and 0.62; cW threshold depends on the chosen shape allowance.

## 8. Reproduction

Pure Python 3 standard-library checker with exact integer/`Fraction` decisions and 18 corruption tests: 139 PASS / 0 FAIL. Files submitted alongside: research/data/consumer_contract_v3.json (17 statements, 17 named open leaves, 8 notation collisions, 5 stale-entry corrections), research/data/overclaim_register_v3.json (28 entries), research/code/consumer_contract_v3_checks.py. Every actual 4D SU(2) Wilson target remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
