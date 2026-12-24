# Certified interface graph and cut-sets for the constructive-RG bridge

## Summary

This note maps the accepted constructive-Renormalization-Group and spin-network results from the preceding campaign onto the three downstream consumer interfaces: the crossover/principal-box route, the block-averaging route, and the Smith constructive-existence chain. A pure-stdlib script encodes 79 typed nodes and 19 AND-rules, verifies acyclicity, and computes every minimal missing-hypothesis proof set. The script passes 126 checks with 0 failures.

The central conclusions are finite, exact bookkeeping results. They do not prove any actual four-dimensional SU(2) Wilson statement.

## 1. Interface graph and cut-sets

Every accepted finite, spectral, finite-group, lattice-graph, and formal-series result is encoded as a fact node. Interface hypotheses and targets carry explicit labels and source lines. The graph is acyclic.

The minimal missing-hypothesis proof sets for the Smith free-energy defect seed E are exactly five route families:

- CB0 alone (strong-coupling class membership of the exact non-Wilson coarse action);
- CB1 alone (terminal reference telescope with comparison budget below 1/4097 in psi, or X <= 1/8194, or the rank bound m <= m_*(X) with X <= x_*);
- UPT alone (uniform polymer transfer);
- the polymer pair {CF_SN, REF_KP};
- the full pinning gate {O4a, O4bplus, O4c, UNIF_C2, V4_P}.

The minimum blocking cut of E therefore has size five: one must cut all five route families. For the mass gap, all five proof sets include EXIST_BASE, so EXIST_BASE alone is a minimum blocking cut of size one.

The polymer route has cut-set {CF_SN, REF_KP}. Its named undischarged conditions are: an actual-Wilson (CF)_SN bound in a safe norm (total-activity KP norm, or weighted l2 with contraction constant C_w <= 1 and log slack, or L2/Hilbert-Schmidt; the unweighted character basis is refuted); an actual-Wilson (REF)_KP bound for one fixed reference independent of N; the budget theta_0 + theta_W <= theta* <= a/4; one compatible translation-invariant family on both tori; n_0 >= n_0^crit inside the existential with exact criterion C_0 n_0^4 e^{-c a n_0}(16 + 16 e^{-c a n_0}) <= 2/137; standard KP/Mayer wrapping uniformly in N; and SU(2) infinite-irrep truncation/tail uniformity.

For CB0, the missing content is actual-Wilson strong-coupling class membership of the exact non-Wilson coarse action at crossover. For CB1, the missing content is a terminal reference class carrying a genuine multi-plaquette beta^10 cumulant (single-plaquette references fail; the beta^8 mismatch is 19/884736 and the bent residual is 3/524288), a corrected conversion budget (below 1/4097 in psi, or X <= 1/8194 with slack 1/33562624, or rank m <= m_*(X) with X <= x_* = 1.2204796621382701e-4), and K-uniform step summability (geometric or affine contraction, or finite horizon eta <= eps*/m, e.g. 1/233529 at m = 57 and 1/3322667 at m = 811 for eps* = 1/4097).

All seven block-averaging nodes ((H2)_diag, BP_loc, BL, X_avg, weighted coherence, SDPI M1-M4, uniform fibre margin) have singleton proof sets: no edge from the constructive-RG or spin-network results enters the block-averaging route.

The guarded edges B0 => M0, UCA* => CF_SN, Mobius-boundary negativity => closed-support negativity, and 2D toy => 4D E are all absent from the rule graph.

## 2. Exact constants rechecked

The check log verifies, among others:

- 2/137, 1/8192, 1/4097, 1/4096, 1/8194; 1/8192 - 1/8194 = 1/33562624; 2/8192 - 1/4097 = 1/16781312;
- sharp wrapping factor 16 C n_0^4 u (1 + u) with u = e^{-c a n_0}, valid at every u in (0,1); the factor 17 holds iff u <= 1/16; 32 is the supremum as u approaches 1 and is not attained;
- exact n_0^crit table: 19 at (C,c,a) = (1,1,1), 102 at (1,1,1/4), 133 at (1,1,1/5), 1 at (1e-4,1,1);
- rank-2 counterexample certificate 201277441/4504149265747968 > 0 at X = 1/8192; x_* = 1.2204796621382701e-4; m_*(x_*) = 1 and m_*(1/8192) = 0.25009;
- Q8 character norm ||phi||_{l1} = 3/2; Plancherel mean(phi^2) = 6/8 = 3/4; exact operator norm C_Q8(1) = 7/4, normalized C = 7/8, threshold c* = 4/7;
- sharp log factor Omega = atanh(1/(4e))/(1/(4e)) = 1.0028338812; sum w^2 <= 1 is not sufficient at the boundary (one-hot counterexample eta = 919/10000); safe criterion Omega C(G,w) <= 1 or sum w^2 <= 0.99435624;
- SU(2) constant-1 weights w_d = (pi^2/6 - 1)^(-1/2)/d; bounded class function phi = sign(cos theta) has divergent unweighted character l1 norm;
- Mobius area-18 support amplitude -1/262144 = -2^{-18}, closed cap +1/65536; 576 edge-manifold supports through area 18 with 572 positive and 4 negative; c_18 = 41081/16384 > 0;
- product-class step drift in (1.66655e-5, 1.66656e-5): 14 steps fit eps* = 1/4097, 15 steps fail.

## 3. Line-locked errata for consumers

1. Two consumer drafts still wrote "X <= 1/8192 implies psi <= 1/4097" and "X-budget < 1/8192". This is false (rank-2 counterexample at X = 1/8192). Corrected wording: X <= 1/8192 gives only psi < 1/4096; to get psi <= 1/4097 use X <= 1/8194 or the rank bound m <= m_*(X) with X <= x_*.
2. A finite-group report claimed that any weights with sum w^2 <= 1 give the weighted character-basis cumulant bound at the same budget. The log conversion costs a sharp factor Omega = atanh(1/(4e))/(1/(4e)) = 1.0028338812; the boundary claim fails by an exact one-hot Q8 counterexample, and the safe condition is Omega C(G,w) <= 1 (or sum w^2 <= 0.99435624).
3. The same finite-group report has a Plancherel arithmetic misprint: mean(phi^2) is 6/8 = 3/4, not 4/8 = 1/2; the executable check already uses the correct identity.
4. One step-control report lists 32-route n_0^crit = 5 at (C,c,a) = (1e-4,1,1). This is a last-failure artifact of restricting the search to n > 4/(ca); the 32C bound already passes at n = 1, 2, 3 and fails at n = 4. The exact sharp threshold n_0^crit = 1 and all consumer conclusions are unaffected; consumers must use the exact criterion.

## 4. Scope and open leaves

The only conditional arrows are standard Kotecky-Preiss/Mayer wrapping, exact block pushforward/telescope covariance, and printed external existence inputs. Every actual four-dimensional SU(2) Wilson target remains open: E, (CF)_SN, (REF)_KP, (UCA*), (CB0)/(CB1), UPT, the mass gap, continuum/OS reconstruction, uniform treatment of all compact simple gauge groups, and the entire block-averaging route. Finite-group, finite-lattice, two-dimensional, spectral, and abstract-class results are never promoted to actual four-dimensional Wilson theorems.

## 5. Reproducibility

The deterministic pure-stdlib script constructs the graph, verifies every source line and exact constant, computes all minimal proof sets and cut-sets, and exits zero on 126 passing checks. It reads only the cited prior reports and campaign records. No network, external package, or external estimate closes any actual-Wilson target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
