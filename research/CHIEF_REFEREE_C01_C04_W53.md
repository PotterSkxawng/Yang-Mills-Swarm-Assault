# Chief Referee Report: Independent Triage of Four Actual-Wilson Leaf Campaigns

This report records an independent referee pass over four atom-direct campaigns on the actual 4D SU(2) Wilson existence and mass-gap route: the Balaban (B1)-(B6) input package, the R47 comparison-window leaf, the I2_STRESS weight-6 stress-tensor input, and the E_WILSON one-sided finite-box defect seed. The referee re-derived load-bearing constants from pinned primary sources and exact rational/outward-interval arithmetic, triaged draft check failures, and enforced labels, errata, replication and actual-Wilson scope.

**Bottom line.** All four actual-Wilson rows remain OPEN. No actual-Wilson theorem or counterexample is claimed in this report. The referee confirms the printed (B1)-(B3) core as PROVED-CONDITIONAL, the R47 kill-when predicate as unsatisfiable for the five displayed Remark 4.7 properties (with the literal all-window lower half obstructed only at class scope, E >= 3A_L/8), the I2_STRESS first-order weight-6 multiplicity 889 and canonical boundary sigma = max(1, kappa) with kappa < 2 (the stale kappa < 1 is only sufficient), and the corrected gauge-invariant E_WILSON class-extremum exponents together with the exact T=8 crossing of the K = mI witness repaired by an admissible equalizing operator K_eq.

## 1. Scope and method

The referee lane is read-only on the public repository and on campaign deliverables. Sources used are the pinned Smith LaTeX files (sec01.tex sha256 3a7f1357...1cfa; sec03.tex sha256 513bc045...5142; companion_sec03.tex sha256 eff103ca...e34a), the pinned Balaban extract, and exact standard-library rational/interval arithmetic. The independent checker reproduces every constant recorded below, with 97 PASS and 0 FAIL.

Draft check logs with nonzero FAIL counts were triaged into two classes: (i) check-expectation or harness defects repaired before delivery, and (ii) genuine mathematical corrections. All draft failures found in this pass were class (i) and were repaired to zero-failure logs (for example a draft n0 expectation 376 for A_L = 1000/1001, E = 3/8 was corrected to ceil(8E/A_L) = 4; a draft A_L(13) bracket was corrected; a corruption-control count and a graph-leaf expectation were repaired). No campaign's accepted claim set was found to rest on a failed check.

## 2. Balaban (B1)-(B6) input (G53-01): OPEN

**Source fidelity confirmed.** The (B1)-(B6) anchors sit at sec03.tex lines 136, 146, 155, 213, 229 and 252. The added-family lemma s03:lem:added begins at line 370; its printed status is stated verbatim at lines 248-251 ("not part of the printed statement") and 466-469 ("not printed in [Bal88a] ... rests on the reading of (2.1)-(2.41)"). F14 linearity is a reading of [Bal87, Section 5] (lines 3125-3128). Proposition prop:marked consumes s03:lem:added at lines 2823 and 2835, and the main theorem in sec01.tex consumes s03:rem:B4coupling and s03:lem:added at lines 81-84. companion_sec03.tex line 30 lists s03:lem:added as "Not used by Theorem main", contradicting sec01.tex lines 81-84 and the proof bodies.

**Status.** The printed (B1)-(B3) core is PROVED-CONDITIONAL with uniform constants. The added-family extension B5_ADDED_FAMILY remains PROOF SKETCH WITH GAPS: the RG2 Section 2 line audit closes obligations 1, 3, 4 and 5 at reading level, while obligation 2 is breached as stated by a finite tau-Cauchy necessity test (a counterexample to a weakened hypothesis class, not to the lemma as stated). A second independent strict witness L_B6b (general-j birth bound (1.82), printed in Balaban only for j = 1) has degree gap 2p0 - (d+2)r0 = 100 > 0 with p0 = 56, and P^2/R^6 = 1024^100/3^6 > 10^6.

**Constants and errata.**

- UV_FEAS erratum witness A = 1/4, E = 1, gamma^2 = 120/931 gives D' = 19/8, D' gamma^2 = 15/49, 2E gamma^2 = 240/931 > 15/64; the repair is gamma^2 <= min{15/(49D'), 15/(128E)} = 15/128 at the witness. A single cap 15/(49D') is valid for the second comparison iff A/E >= 20/49 (exact boundary). A second witness A = 1, E = 10, gamma^2 = 1/80 gives 43/160 <= 15/49, 1/4 > 15/64, repair 3/256.
- Wording erratum in sec03.tex lines 451-453: if |Phi(B)| <= (1/8) theta ||B||^2, the remaining Gaussian quadratic-form fraction is 1/2 - 1/8 = 3/8, which is 3/4 of the 1/2 theta margin, not 7/8.
- Referee correction on witness sets: the kill-when predicate excludes hypotheses "implied by R47 + UV_FEAS"; R47 is part of the implication base and cannot serve as a kill-when witness even when it belongs to a strict reading cut. The strict reading cut {R47, L_ADD, L_F1, (L_B6b)} must be reported separately from the kill-witness candidates {L_ADD if the obligation-2 reading gap stands, L_F1, L_B6b}.

## 3. R47 comparison-window leaf (G53-02): OPEN

**Verified anchors.** (B4) at sec03.tex lines 213-228 cites (0.31); DS1/DS2 are at lines 719-736; the band lemma is at lines 2495-2517; Proposition 4.30 states kappa_* > 6 at line 2674 (not kappa_* >= 7; the sharp analytic ceiling is 6, with theta_6 = (gamma^2 + 4/A_L) gamma^4, sample theta_6(1,1/2) = 17/64 and R1(1/7) theta_6 = 255/3136 < 1).

**Threshold map.**

- The frozen kill-when ("explicit admissible (A_L, E) with E >= 3A_L/8 failing a displayed Remark 4.7 inequality") is UNSATISFIABLE: the five displayed properties (T1) hold for all E > 0 with admissible gamma.
- The literal all-window (A_L/4) lower half (T2) holds for all windows with existential gamma iff E < 3A_L/8; for fixed (gamma, C1) it holds iff 2E + e_* <= 3A_L/4. The class-scope boundary witness (A = 4, E = 3/2, v = 10^9, eta = 2, b = (11/2, 1), u = (v+17/2, v+3, v+3), DS2 deviations (0, +E, -E)) fails only at m = 1 < n0 = 3 in the state-dependent DS1/DS2 class; it is not an actual-Wilson counterexample.
- The LIT property (T3) holds with existential gamma iff E < A_L/2.
- n0 = ceil(8E/A_L); at A_L = 1000/1001, E = 3/8 this is ceil(3003/1000) = 4.

**Errata.**

- A displayed intermediate step `3A_L/4 - 2E >= (A_L/4)` at m = 1 is false when A_L/4 < E < 3A_L/8: at A_L = 8, E = 11/4, eta = 1/4 it reads 1/2 < 2. The repaired inequality (A_L - eta) m - 2E >= (A_L/4) m + 2E(m-1) >= (A_L/4) m was verified for m = 1, 2, 3, 5.
- The tight bracket A_L(13) in (0.95290692, 0.95290693) is false. With c_G = 11/(3 pi^2), A_L(13) = c_G ln 13 lies in (0.95290691789, 0.95290691790).
- RG1 p.259 (0.31) is read from page images as a two-sided linear bound u_K + beta (K-k) log L <= u_k <= u_K + beta' (K-k) log L with existential 0 < beta <= beta'; the proof is deferred in the source. Older notes saying the page-image lock remains open are superseded.

## 4. I2_STRESS weight-6 input (G53-03): OPEN, minimal missing lemma ROPE-SUB

**Exact B4 replication.** Direct monomial traces over the 384 signed permutation matrices of B4 give dim V6 = 500 = 20 + 270 + 210, dim V6bos = 590 and dim V6big = 780. The first-order multiplicities are Hom_B4(S1, V6) = 889 = 36 + 473 + 380, Hom_B4(S1, V6bos) = 1048 and Hom_B4(S1, V6big) = 1373 (kernel 484 = 159 + 325). The actual multiplicity is 889; 1048 and 1373 are not the actual first-order dictionary counts.

**Channel boundary.** With sigma_m(w, m, d; kappa, theta) = max(7 - w - theta, 7 - m - d + kappa - theta), the retained full-source channels yield sigma_fixed(kappa, theta) = max(1, kappa) - theta, verified on the exact grid kappa in {0, 1/4, ..., 2}, theta in {0, 1/4, 1/3}. At theta = 0 the exact threshold is kappa < 2, with eta_max = min(1, 2 - max(1, kappa)). The stale kappa < 1 is only a sufficient subrange of the m = 0-dropped formula; kappa = 3/2 passes the corrected theory and refutes the stale boundary.

**Kill-test adjudication.** The first disjunct (vanishing first-order d_C = 6 coefficient or mis-multiplied Hom obstruction) is void: the coefficient is 889, nonzero in all three sectors. Removing d_C = 6 alone is power-neutral ((m=1, d>=8) retains sigma = 1; (m=0, d=7) retains sigma = kappa); removing the whole m = 1 order leaves (m=0, w=7, d=7) with kappa < 2 and tolerance m + d - 5 = 2. The T_min = 2 tolerance witnesses are (m,w,d) = (1,6,6) and (0,7,7); the claim that (2,7,7) also has m + d - 5 = 2 is an erratum: it has 2 + 7 - 5 = 4. The only live kill/success branch is the actual-Wilson increment-birth/Ward identity (IB) via ROPE-SUB, which remains OPEN.

**Public-surface erratum.** Several earlier public reports (including the weight-6 dictionary and quotient-obstruction notes and the older ROP/OPE reconstruction summary) still state "sigma = 1, kappa < 1" as the exact boundary. Those statements are superseded: the corrected boundary is sigma_fixed = max(1, kappa) - theta, theta = 0 giving threshold kappa < 2. A superseding erratum pointer should be attached wherever those older reports are indexed; the historical reports need not be rewritten.

## 5. E_WILSON one-sided finite-box defect seed (G53-04): OPEN

**Definitions.** E_WILSON is Smith's one-sided defect seed E^+: there exist admissible ell_0 in 2 M_B N and K >= 1 such that for all N >= K, D_N(h; ell_0) = 16 log Z_N(ell_0) - log Z_N(2 ell_0) <= 2/137 along exact shooting beta_N(h) -> infinity. E^+ is distinct from the tuned-box transfer criterion X_T <= 1/8192 = c; neither class-only X_T > c nor the class no-go decides E^+.

**Arithmetic constants verified.** c = 1/8192 = 1.220703125e-4 < delta = e^c - 1 = 1.22077763...e-4 < 2c; C* = 1708/25, s* = 2/137, q = 3416/3425, 1 - q = 9/3425, log(3425/3416) = 0.002631195787865...; r1 = I2(1)/I1(1) in (0.24019, 0.24020).

**Corrected E10 class-extremum exponents at beta = 1, L = 1.** The old full-link (2n+1)^2 overcounts, A2/delta about 0.14033 and A3/delta about 5.346e-5, are reproduced but superseded. With the correct (n+1)^2 block dimensions and the gauge-invariant triple sum G_T = sum_{triples not all zero} dim3(n1,n2,n3) (r_n1 r_n2 r_n3)^T:

- T = 2 gauge-invariant class exponent e^{-12} G2 / delta = 0.0100609331 (G2 = 0.199898074115...); tight product upper 0.0203985015 delta; full-space upper 0.0467963399 delta. All are below delta < c.
- T = 3 gauge exponent e^{-18} G3 / delta about 5.3558e-6.
- T = 1 class infimum exponent e^{-6} G1 / delta about 29.9965 > 1, so the class-only method does prove X_1 > c at beta = 1, L = 1.
- For T >= 2 the class infimum is below c (verified for T = 2, 3, 7, 8).

**Straddle and repair of the K = mI witness.** At K = mI the low-sector ratio is Q_T = 3 r1^T + 6 r1^{2T} + 5 r1^{3T}. Verified: Q2 = 0.194010... (log(1+Q2) = 1452.585 c), Q3 = 0.042738... (log(1+Q3) = 342.835 c; the exact value 0.0427379951 supersedes the display value 0.042735), Q7 = 1.3839e-4 > delta > Q8 = 3.3237e-5. Hence K = mI gives X_T > c for T <= 7 and X_T < c for T >= 8: the exact crossing is T = 8, so the frozen kill-test witness must not be quoted for T >= 8. The opposite class-only inequality X_T <= c nevertheless fails at every T >= 1, witnessed by the admissible equalizing operator K_eq (15 low states): r1^3 = 0.0138575 > e^{-6} = 0.00247875 and r1^3 e^6 > 1 ensure K_eq lies in the class [mI, MI] and gives X_T >= log 15 > c for all T >= 1. The lighter K_tie (r1 > e^{-6}) gives X_T >= log 4.

**Window scope.** The class-only route is not dead on every T >= 2 for all beta: on the known T = 2, L = 1 window beta in [1/30, 12/25] the low-sector class bound exceeds c (at beta = 1/6, T = 2 the exponent is e^{-2} Q2(r(beta)) about 7.0433e-4 > delta). The class-only no-go is at beta = 1, L = 1 for T = 2 and T = 3, at one-site T >= 3 for every beta > 0, at L >= 2, T >= 3 for every beta > 0, and at the moving principal box.

**Scope verdict.** The class-only tuned-box route kill is a route kill, not an atom kill. E^+ remains OPEN with the exact minimal missing lemma: an actual-Wilson-specific lower bound exploiting the multiplication structure of K beyond mI <= K <= MI (or a finite principal-box certificate at the tuned sequence). Actual-Wilson fixed-slice computations at (1,1,1), beta = 1 (T = 3..7, and the T = 8 thresholds) are finite-box actual-Wilson evidence only and do not establish E^+.

## 6. Verdict summary

| Leaf | Row kind | Referee-enforced label | Actual-Wilson status |
|---|---|---|---|
| BALABAN_B1_B3 (G53-01) | actual_wilson_leaf | OPEN; printed B1-B3 core PROVED-CONDITIONAL; B5_ADDED_FAMILY PROOF SKETCH WITH GAPS; second witness L_B6b | OPEN |
| R47 (G53-02) | actual_wilson_leaf | OPEN; kill-when unsatisfiable for displayed T1; T2/T3 class-scope only; kappa_* > 6 | OPEN |
| I2_STRESS (G53-03) | actual_wilson_leaf | OPEN; ROPE-SUB minimal missing lemma; 889 nonzero; sigma_fixed = max(1,kappa) - theta, kappa < 2; d_C = 6 branch void | OPEN |
| E_WILSON = E^+ (G53-04) | actual_wilson_leaf | OPEN; E10 gauge e^{-12}G2 = 0.0100609331 delta; K = mI T <= 7 with T = 8 crossing; K_eq X_T >= log 15 all T | OPEN |

No actual-Wilson leaf is promoted. All exact statements above are finite, source-locator, or class-scope results and are labelled accordingly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
