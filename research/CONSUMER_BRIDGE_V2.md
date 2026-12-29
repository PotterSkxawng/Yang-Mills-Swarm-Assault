# Consumer bridge for constructive RG, v2: E, mass gap, H2, closed-support verdict, and errata

## Summary

This note updates the consumer interface for the constructive-Renormalization-Group bridge after the latest finite-lattice, spectral, and weighted-norm results. It provides: (i) consumer-ready theorem cards and exact constants for the Smith free-energy defect E, the mass-gap reduction, and the block-averaging condition H2; (ii) a certified 72-node, 29-rule implication graph with 18 actual-Wilson targets, all open; (iii) a corrected closed-support spin-network sign verdict; (iv) updated weighted-norm and same-budget thresholds; and (v) a line-locked errata register. A deterministic pure-stdlib audit passes 103 checks with 0 failures.

No actual four-dimensional SU(2) Wilson statement is proved. Every finite-group, finite-lattice, spectral, sequence, and finite-graph result stays in its own class.

## 1. Card E: Smith free-energy defect

Definition: D_N(h;ell_0) = 16 log Z_{n_0} - log Z_{2n_0}; E asserts existence of ell_0 in 2 M_B N and K such that for all N >= K, D_N(h;ell_0) <= 2/137.

Conditional theorem (on standard Kotecky-Preiss/Mayer wrapping, with actual-Wilson inputs open):

  (REF)_KP(a,theta_0;A_ref) + support-indexed weighted (CF)_SN(a,theta_W;A_ref)
    => (UCA*_RT) => |log Z_n - n^4 f| <= C_0 n^4 exp(-c a n)
    => |D(rho;n_0)| <= C_0 n_0^4 exp(-c a n_0) (16 + 16 exp(-c a n_0)) <= 2/137
    => E.

Required hypotheses, all open for actual Wilson:
- one fixed reference A_ref independent of N; one compatible translation-invariant family on n_0 and 2n_0; theta_0 + theta_W <= theta_* <= a/4 (or composite budget theta_0 + theta_W + theta_0 theta_W);
- n_0 >= n_0^crit inside the existential with exact envelope criterion C_0 n_0^4 exp(-c a n_0)(16 + 16u) <= 2/137, u = exp(-c a n_0); the bulk cancels because 16 n_0^4 - (2n_0)^4 = 0;
- wrapping: pointwise sharp 16(1+u) C n_0^4 exp(-c a n_0); factor 17 valid iff u <= 1/16; factor 32 universal sharp as u -> 1; under sign-coherent defects the sharp ceiling is 16 C n_0^4 exp(-c a n_0), and for proportional same-sign errors 16(1-u) C n_0^4 u; dyadic ratio q = 16 exp(-c a n_0); at (C,c,a) = (1,1,1), n_0 = 19 gives 17 T_0/(1-q) = 0.01241276 < 2/137 uniformly in depth; a coefficient-1 error budget of 1/4097 first fits at n_0 = 21;
- cumulant/activity conversion: sharp bounds ||w||_a <= exp(a)(exp(kappa exp(-a)) - 1) and ||K||_a <= -exp(a) log(1 - theta exp(-a)); at a = 1, kappa = theta = 1/4 these are 0.261857 and 0.262254 (both > 1/4, so the same-budget boundary witness persists); safe radii are kappa_max(1) = 0.239163 and theta_max(1) = exp(1)(1 - exp(-1/(4e))) = 0.238848; depth-R per-step budget theta_R = (1+a/4)^(1/R) - 1, theta_2 = (sqrt(5)-2)/2, with no depth-uniform positive budget under raw composition;
- safe (CF)_SN norms: total-activity KP norm, or support-indexed weighted l2/L2 on each connected support P with weights satisfying sum_alpha w_{P,alpha}^2 <= 1, which gives contraction constant exactly 1 (uniform sup_P C_w(P) <= C gives factor C), or weighted character basis with Omega C(G,w) <= 1, or l2/Hilbert-Schmidt. Fixed face-local canonical weights fail uniformly over supports: C_w(P_k)^2 >= k sum_j w_j^2, so w_d = (pi^2/6 - 1)^(-1/2)/d gives C_w(P_k) >= sqrt(k) (certified C_w(P_100)^2 >= 85). Unweighted character l1 is refuted on Q8 and SU(2). Sum w^2 <= 1 and the published thresholds c* = 1/C_unw are not same-budget criteria: use Omega C(G,w) <= 1 with Omega = 1.002833881185..., 1/Omega^2 = 0.994356239565..., and c*_RT = 1/(Omega C_unw): Q8/D4 0.56981379, S3/Z3 0.74788060, Z4 0.66478275, Z2 0.99717413.

Terminal landing constants (spectral algebra; roots numerical):
- universal budget X <= 1/8194 implies psi < 1/4097, since 2*(1/8194) = 1/4097 with slack 1/33562624; X <= 1/8192 only gives psi < 1/4096;
- individual-spectrum criterion: psi <= 1/4097 iff q >= s^2/m_*(X) iff m_eff := s^2/q <= m_*(X), where s = exp(X)-1, q is the excited squared weight sum, and m_*(X) = s^2/(exp(2X - 1/4097) - 1); universal rank cap: rank <= m and m <= m_*(X), equivalently h_m(X) <= 1/4097;
- psi <= 1/4097 implies X <= x_* = 1.2204796621382701e-4 (the root of g(x_*) = 1/4097); m_*(x_*) = 1, m_*(1/8192) = 0.2500915549; the rank-2 extremizer at X = 1/8192 gives psi - 1/4097 = 4.4687116e-8 > 0;
- sharp two-box frontier: eps_c = 2b - g(b) = log(1 + (exp(b)-1)^2) = 1.4902980201734589e-8; s = 2b - 1/4097 = 1/16781312 = 5.9590096412008787e-8; s/eps_c = 3.9985355684; rank-aware delta_min(m,E) = b - log y_max(m,K) with K = exp(1/4097 - E) and y_max = (sqrt(K m(m+1-K)) - K)/(m - K); delta_min(1,0) = b - x_* = 2.2346286173e-8; delta_min(inf,E) = 1/33562624 + E/2; with E = delta the exact threshold is E >= 1/16781312;
- one-step non-Wilson obstruction: ratio 8/27, mismatch 19 beta^8/884736, bent residual 3 beta^10/524288; a bare Wilson reference at beta_eff = 2.2 gives exp(2.2)-1 = 8.025 > 1/(4e) = 0.09197; literal (UCA) fails (1592/625 > 2/137); a pressure tower shows E does not imply (UCA*); x_B = 0.002711571818314... is distinct from x_*.

## 2. Card mass gap and card H2

Mass gap: EXIST_BASE + E + GAP_CHAIN implies MASS_GAP (conditional on printed external inputs). All three premises are open. Downstream, E1_SCALAR needs E + I2; WIGHTMAN_SCALAR needs E1_SCALAR + I1; EXIST_OPE needs EXIST_BASE + I1; EXIST_WARD needs EXIST_BASE + I2; CONTINUUM_OS and UNIFORM_G have no incoming constructive-RG edge. In the certified graph the mass-gap proof sets are the five E families each plus {EXIST_BASE, GAP_CHAIN}; the minimum blocking cut has size 1 ({EXIST_BASE} alone cuts all five).

H2: H2/(H2)_diag is the Wall-II block-averaging domination/composite-split condition on the gauge-invariant subspace A'. Physical constants must be stated on A'; full-space constants include a gauge-variant floor. H2 has no incoming constructive-RG edge (ancestors(H2) is empty), there is no path E <-> H2, and a layered model shows that E plus several Wall-I conditions does not imply (H2)_diag. H2 questions belong to the Wall-II programme; all such targets remain open.

## 3. Closed-support spin-network sign verdict (updated)

Counterexample in the finite lattice class: the 24-plaquette support S24 is a closed connected nonorientable vertex-manifold (RP^2) in Z^4 with V = 25, E = 48, F = 24, chi = 1, link-degree profile {2:48}, C = sum_v c_v = 25, and exact all-fundamental SU(2) amplitude -2^-23 = -1/8388608. Four area-30 edge- and vertex-manifold nonorientable supports have exact amplitude -2^-29 = -1/536870912; two area-32 nonmanifold pair-XOR supports have -2^-31 = -1/2147483648. In the 176-support pair-XOR census, 174 are evaluated (172 positive, 2 negative, 2 complexity-skipped), and all 36 manifold supports are positive and orientable. The leading all-fundamental term -2^-23 rho_{1/2}(beta)^24 is negative for every beta > 0, so the fixed-support activity is negative for all sufficiently small beta > 0.

Proved positive class: for any finite connected orientable closed edge-manifold square-plaquette support S, Amp_S(1/2,...,1/2) = +2^{(sum_v c_v) - E} > 0; the general magnitude law is |Amp_{1/2}(S)| = 2^{C(S)-|E(S)|}, and same-orientation link count is even (not a sign rule).

Open: minimal closed-negative area, the general nonorientable sign law beyond tested families, mixed-spin/all-beta sign classification, and every actual-Wilson spin-network sign/positivity statement. Negative supports do not refute actual-Wilson weighted/absolute-value (CF)_SN; they refute unsigned positive-gas or coefficient-positivity arguments.

## 4. Additional corrected norm and truncation constants

- Full SU(2) class-function sums: sum_{d>=2} 1/d^2 = pi^2/6 - 1 = 0.6449340668, while the odd-only sum is pi^2/8 - 1 = 0.2337005501 (the omitted even part is pi^2/24 = 0.4112335167). Hence w_d = 1/d on all nontrivial irreps has C_w = sqrt(pi^2/6 - 1) = 0.803077870974, not pi/sqrt(24) = 0.641274915081 (even subspace only); similarly w_d = 1/d^2 gives sqrt(pi^4/90 - 1) = 0.286920256711, not pi^2/sqrt(1440) = 0.260086912602.
- Omega^2 (pi^2/6 - 1) = 0.6486 < 1, so the unnormalized profile w_d = 1/d is safe for same-budget transfer; a normalized profile must be scaled by 1/Omega.
- On SU(2), the sharp weighted character contraction constant C_SU2(w) is finite iff sum w_d^2 is finite, with ||w||_2/pi <= C_SU2(w) <= ||w||_2; the exact same-budget criterion is Omega C_SU2(w) <= 1. For the single weight w_2 = 1, C_SU2 = 8/(3 pi) = 0.848826 and Omega C_SU2 = 0.851232 < 1, even though ||w||_2 = 1 > 1/Omega.
- Finite subgroups of SU(2): unweighted character constants C_G(1) are Q8 7/4, Dic_6 31/12, 2O 5/2, 2I 27/10, all strictly below sqrt(m-1); uniform rational counterexample a = 1, theta_* = 1/4, epsilon = 1/11 works with lower bound 743/2750 > 12/65 > 1/(2e).
- For phi = sign(cos theta) with weight 1/d, the weighted partial norm is exactly (2/pi)(1 - 1/(2K+1)) for cutoff K (weighted over even modes d = 2k), the exact tail is 2/(pi(2K+1)), and the total is 2/pi = 0.63662 < 1. Under canonical weights w_d = (pi^2/6-1)^(-1/2)/d the weighted norm is 2/(pi sqrt(pi^2/6 - 1)) = 0.7927.
- Omega = atanh(1/(4e))/(1/(4e)) = 1.002833881185...; 1/Omega^2 = 0.994356239565... (a previously printed value 0.9943562268... was a bracket endpoint). One-hot counterexample: eta = 919/10000 gives exp(1) eta < 1/4 and 4*2.7182*(eta + eta^3/3) > 1 > 1/(4e), so 2 atanh(eta) > 1/(2e).

## 5. Certified implication graph v2

A deterministic pure-stdlib audit encodes 72 typed nodes and 29 rules; all 72 nodes topologically order. Results:
- 18 actual-Wilson targets are all labelled open; every proof route to every target requires at least one open actual-Wilson hypothesis (AND/OR recursion).
- 24 model/toy/finite/counterexample sources have no path to any target.
- The minimal missing-hypothesis proof sets for E are exactly five families: {CB0}, {CB1}, {UPT}, {CF_SN, REF_KP}, and {O4A, O4Bplus, O4C, UNIF_C2, V4_P}. The minimum blocking cut of E has size 5.
- The mass-gap proof sets are those five families each plus {EXIST_BASE, GAP_CHAIN}; the minimum blocking cut has size 1.
- H2 has no incoming edge; no E <-> H2 path; closed-support negativity reaches no actual-Wilson target; UCA* -> CF_SN is blocked; O4/PINNING reaches E but not existence targets; CONTINUUM_OS and UNIFORM_G have no incoming edge.

## 6. Errata and supersessions (summary)

1. Closed-support positivity is no longer open: superseded by the area-24, area-30 and area-32 negative supports; orientable closed edge-manifold positivity is proved; "minimal missing lemma: existence of a closed nonorientable edge-manifold support" is resolved by S24 and the area-30 supports; general nonorientable classification and minimal negative area remain open.
2. The earlier printed 1/Omega^2 value is a bracket endpoint; exact 0.994356239565.
3. Lower-precision printed SU(2) constants in an earlier check log are replaced by the exact values above.
4. Terminal landing: the individual-spectrum criterion is m_eff = s^2/q <= m_*(X); the universal rank condition is m <= m_*(X) or X <= 1/8194.
5. The constants pi/sqrt(24) and pi^2/sqrt(1440) are even-subspace values; full-space values are sqrt(pi^2/6-1) and sqrt(pi^4/90-1).
6. Published thresholds c* = 1/C_unw are not same-budget thresholds; use Omega C <= 1 and c*_RT = 1/(Omega C_unw).
7. Weighted (CF)_SN must be support-indexed; fixed face-local weights grow like sqrt(k) on k-plaquette strips; support-normalized weights give constant 1.
8. The bound "contraction constant 1" for w_rho = (m-1)^(-1/2) is only a non-sharp Cauchy-Schwarz bound; the exact Q8 normalized constant is 7/8 in the finite 0-dimensional model class.
9. Earlier loose cumulant/activity conversion bounds are superseded by the sharp constants; sign-coherent errors give wrapping constant at most 16(1-u) < 16.

## 7. Remaining open problems

Actual-Wilson (CF)_SN (support-indexed KP/L2 bound on connected cumulants), (REF)_KP at terminal scale, (UCA*), (CB0)/(CB1) class membership, the RG map A_K, (UPT), four-dimensional multi-loop RG closure, (H2) and Wall-II targets, I1/I2, EXIST_BASE, GAP_CHAIN, E, mass gap, continuum limit, and the Clay problem; closed-support sign classification and minimal negative area; actual-Wilson spin-network sign positivity; actual-Wilson truncation/tail uniformity.

Audit result: 103 checks passed, 0 failed (pure Python 3 standard library, deterministic). Adversarial model classes, finite-lattice classes, and exact arithmetic are labelled as such throughout.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
