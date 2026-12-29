# Certified consumer interface graph and cut-sets for the constructive-RG bridge

## Summary

This note maps the accepted constructive-renormalization-group and spin-network results onto the three downstream consumer interfaces: the crossover/principal-box route, the block-averaging route, and the Smith constructive-existence chain. A deterministic pure-standard-library script encodes 45 typed nodes, 21 AND-rules, and 30 labelled facts, verifies acyclicity and source-line locks, and checks 300 exact rational, high-precision Decimal, and graph assertions with 0 failures.

The central conclusions are finite exact bookkeeping and constant certificates. They do not prove any actual four-dimensional SU(2) Wilson statement.

## 1. Interface graph and cut-sets

Every accepted finite, spectral, finite-group, lattice-support, and formal-series result is encoded as a labelled fact with its scope, exact constants, and source line. Interface hypotheses and targets carry explicit `OPEN` status. The graph is acyclic. No fact node is a logical premise: facts supply evidence for rules, while every logical leaf is a named open actual-Wilson or existence hypothesis.

The minimal missing-hypothesis proof sets for the Smith free-energy defect E are exactly five route families:

- CB0 alone (strong-coupling class membership of the exact non-Wilson coarse action);
- CB1 alone (terminal reference telescope with rank-aware slack, or X <= 1/8194, or the effective-rank bound);
- UPT alone (uniform polymer transfer);
- the polymer triple {CF_SN, REF_KP, TAIL_UNIFORM};
- the full pinning gate {O4a, O4bplus, O4c, UNIF_C2, V4_P}.

The minimum blocking cut of E has size 5 (for example CB0, CB1, UPT, CF_SN, O4a). Every mass-gap proof set additionally contains EXIST_BASE, so its minimum blocking cut has size 1: {EXIST_BASE}. Ten block-averaging nodes have no incoming rule and no premise role; their proof sets are singleton self. Fourteen guarded direct edges are certified absent, including dense-to-tuned one-box transfer, (UCA*) to unweighted CF_SN, model/2D edges into 4D targets, and signed-support counterexamples into absolute-value CF_SN failure.

## 2. Exact constants carried on the interface edges

- Thresholds: 2/137; 1/8192, 1/4097, 1/4096, 1/8194; X-slack 1/33562624 = 1/8192 - 1/8194; psi-slack 1/16781312 = 2/8192 - 1/4097 = 1/4096 - 1/4097; 2/8194 = 1/4097.
- Sharp spectral envelope: g(X) <= psi <= h_m(X), with g(x) = 2x - log(1 + (e^x - 1)^2) and h_m(x) = 2x - log(1 + (e^x - 1)^2 / m). Rank-2 counterexample at X = 1/8192 has rational margin 201277441/4504149265747968 > 0. The certified root of g(x) = 1/4097 is x_* = 0.0001220479662138270111..., with m_*(x_*) = 1 and m_*(1/8192) = 0.2500915549.
- Rank-aware terminal budget: with b = 1/8192, tau = 1/4097, K = exp(tau - E), y_max(m,K) = (sqrt(K m (m + 1 - K)) - K)/(m - K), the sufficient and sharp condition is delta >= delta_min(m,E) = b - log y_max(m,K). The rank-free limit is delta_min(inf,E) = 1/33562624 + E/2; using the same number for delta and E gives E >= 1/16781312; delta_min(1,0) = b - x_* = 2.2346286173e-8.
- Two-box endpoint collapse and frontier: eps_c = log(1 + (e^x - 1)^2) = 1.4902980201734589e-8; s = 1/16781312 = 5.9590096412e-8; s/eps_c = 3.9985355684.
- Wrapping: the sharp finite-t factor is 16(1 + u) with u = exp(-c a n_0); 17 is valid iff u <= 1/16; 32 is the least uniform supremum, not attained. Canonical thresholds at C = c = a = 1 are n_exact = n_17 = 19 and n_32 = 20. The dyadic telescope has ratio q = 16 exp(-c a n_0) and sum bound T_0/(1 - q) when c a n_0 > log 16; n_0 = 19 gives the 17-budget 0.0124127557 < 2/137, and a summed CB1 coefficient-1 budget of 1/4097 is met from n_0 = 21.
- Norms: Omega = 1.002833881185...; 1/Omega^2 = 0.9943562395647447. Same-budget transfer requires Omega C(G,w) <= 1. Sharp finite-group constants: Q8 unweighted 7/4, normalized 7/8, c* = 4/7, mean-zero 3/2, Plancherel 3/4. Corrected same-budget thresholds c*_RT = 1/(Omega C_unw): Q8 0.5698137869, S3 0.7478805953, Z4 0.6647827513, Z2 0.9971741270. On SU(2), C_SU2(w) is finite iff w is in l2, with ||w||_2/pi <= C_SU2(w) <= ||w||_2. The full-space w = 1/d constant is sqrt(pi^2/6 - 1) = 0.8030778709, and w = 1/d^2 gives sqrt(pi^4/90 - 1) = 0.2869202567.
- Non-Wilson terms and strong coupling: a2 = beta^8/110592 versus Wilson a2 = beta^8/32768, ratio 8/27, mismatch 19 beta^8/884736, bent residual 3 beta^10/524288; exp(2.2) - 1 = 8.0250135 > 1/(4e) = 0.09197; 20 e u = 40.2352465; strong-coupling ratios 6.0673 and 51.8371.
- Lattice spin-network amplitudes: Mobius boundary bands -2^-18; closed nonmanifold pair-XOR supports -2^-31; closed edge-manifold RP^2 supports -2^-29 (area 30) and -2^-23 (area 24); orientable closed edge-manifold amplitude +2^{(sum c_v) - E} > 0.

## 3. Interface corrections

1. Closed-support positivity is false, not open. The rectified examples are an area-32 nonmanifold pair-XOR support, an area-30 edge-manifold RP^2 support, and an area-24 cubical RP^2 support. The orientable closed edge-manifold class remains positive. Remaining open: mixed-spin all-beta sign, minimum closed-negative area below 24, and classification of negative closed cycles. Negative supports refute unsigned positive-gas arguments but do not break weighted absolute-value spin-network norms.
2. The SU(2) class-function weighted-norm constant previously quoted as pi/sqrt(24) sums only even-dimensional irreps. The full nontrivial SU(2) sum gives sqrt(pi^2/6 - 1) = 0.8030778709. The unnormalized 1/d weight profile remains safe because Omega^2 (pi^2/6 - 1) < 1; a normalized sum w^2 = 1 profile needs scaling by 1/Omega or the exact criterion Omega C <= 1.
3. The uniform threshold c* = 1/C_unw is not the same-budget threshold. Because Omega > 1, Omega C = Omega > 1 at c*, and adapted-reference counterexamples fail at every published c*; use c*_RT = 1/(Omega C_unw). The criterion Omega C <= 1 is necessary and sufficient, including boundary equality.
4. The displayed old root 0.0001220479661001864 gives g(x) - 1/4097 = -2.2725347781e-13, which rounds to but is not strictly less than -2.273e-13. The non-root conclusion stands; the certified root is 0.0001220479662138270111....
5. For an individual spectrum, psi <= 1/4097 holds iff m_eff = s^2/q <= m_*(X), not iff the number of excited modes m <= m_*(X). The universal statement over all spectra of rank <= m holds iff m <= m_*(X).
6. Proposed checks-only updates without complete reports, and updates whose current checks fail, are excluded from load-bearing evidence.

## 4. Scope and open targets

All model-class results (finite groups, SU(2) one-site class functions, 2D SU(2) strips/tori, finite lattice supports, and abstract positive-transfer towers) are labelled by scope and never used as actual-Wilson premises. The actual four-dimensional SU(2) Wilson targets remain open: CF_SN, REF_KP, UCA*, UPT, R0, E, CB0, CB1, B_tun, B0 one-box, M0 one-box, A_K, X_N tuned, principal-box limit, truncation/tail uniformity, the full O4 pinning gate, literal L10, all block-averaging targets, EXIST_BASE, I1, I2, OPE, Ward, scalar E1, Wightman scalar, mass gap, continuum/OS, and uniform gauge-group bounds.

## 5. Reproduction

The certificate uses only the Python 3 standard library and is deterministic; it reads the cited source reports read-only. It emits 300 passing checks with 0 failures and exits 0.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
