# Cross-Campaign Obstruction Map for the 4D SU(2) Wilson Program

**Scope.** This note synthesizes the documented cross-campaign dependencies of the 4D SU(2) Wilson proof program. All actual Wilson existence, mass-gap, coherence, Gram/SDPI, constructive-renormalization and OPE targets remain OPEN. Finite arithmetic, finite graph checks, abstract positive-transfer counterexamples and conditional transfer algebra are labelled as such.

## 1. Exact bridge break between 1/8192 and 1/4097

Let `c = 1/8192`. For a positive terminal transfer spectrum, the sharp positive-transfer envelope is

`g(X) = 2X - log(1 + (e^X - 1)^2) <= psi <= 2X`.

Using `e^x - 1 <= x/(1 - x/2)` for `0 < x < 2` and `log(1+q) <= q` for `q >= 0` gives `g(x) >= 2x - x^2/(1 - x/2)^2`. At `x = c`:

`2c - c^2/(1 - c/2)^2 - 1/4097 = 201277441 / 4504149265747968 > 0`.

Therefore `g(1/8192) > 1/4097` with exact margin `4.468711606221057864e-8`. The rank-2 transfer spectrum `(1, e^c - 1)` has `X = 1/8192` and `psi = g(1/8192) > 1/4097`. Hence:

- `X <= 1/8192` never implies `psi <= 1/4097`, even at rank 2.
- The universal repair is `X <= 1/8194`, tightening `X` by `1/8192 - 1/8194 = 1/33562624 = 2.97950482060044e-8`.
- At `X = 1/8192` the multiplicity window is `m <= m_*(1/8192) = (e^c-1)^2 / (e^(2c - 1/4097) - 1) <= 67125248 / 268402689 = 0.2500915630 < 1`, so no nonempty spectrum satisfies the terminal target at this trace bound.
- The terminal thermal-trace threshold is bracketed exactly as `epsilon_c = log(1 + (e^(1/8192) - 1)^2) in (1.4902980201734585981e-8, 1.4902980201734589290e-8)`.

Consequence: the tuned-box trace target `X <= 1/8192` alone cannot feed the terminal landing target `psi <= 1/4097`. Consumers need either the tightened trace bound `X <= 1/8194`, or a direct `psi` bound, or an explicit rank/multiplicity condition. The naive implication is killed and repaired at exact rational precision.

## 2. Cross-campaign circularity audit

At campaign granularity the documented dependency graph has two apparent strongly connected pairs. One is spurious, one is genuine.

**Spurious pair, resolved by lemma splitting.** The uniform fourth-order background estimate campaign and the moving-coboundary / long-chain campaign appear mutually dependent at campaign level. The actual causal order is acyclic: the uniform background estimate gives uniform coefficients `c_2^(k)`, step homogeneity collapses them to a single limiting `c_2^infinity`, capacity contraction then gives `B_eff = c_2^infinity` and the chain normal form, and the literal long-chain relation consumes that output. There is no circular path from the background estimate to `B_eff`. Consumers must cite this lemma-level split rather than treating the two campaigns as mutual closures.

**Genuine circularity: weighted coherence and the compressed SDPI bound.** Let `T = L' = [[A, C], [C*, D]]`, `D = D_block = P T P`, `alpha_D = ||D^{-1}||`, `d_min = lambda_min(D)`, `d_max = lambda_max(D) <= c_0`. Let weighted coherence be `Lambda <= K_W / n'^2` and the compressed SDPI bound be `kappa <= K_M / n'^2`. The exact block inequalities are

`Lambda / d_max <= kappa <= alpha_D Lambda`, and `n'^2 d_min kappa <= C_wc <= n'^2 d_max kappa`.

Thus `M2(K_M)` implies weighted coherence with constant `c_0 K_M`; weighted coherence with `alpha_D <= a_0` implies `M2(a_0 K_W)`; and conversely `M2` forces weighted coherence. The two criteria differ only by fibre spectral factors. Treating weighted coherence as an independent weaker input and proving one from the other without a uniform fibre margin is circular. The genuine load-bearing content is one direct all-order bound on `Lambda` (or on `kappa`) together with the fibre margin `alpha_D`. Local hidden-layer counterexamples show `alpha_D` is sufficient but not necessary for weighted coherence or the compressed bound; it is conservative for the forward implication only. In the product-Gaussian testbed the sharp weighted constant is `2`, with the previously claimed constant `1` refuted; actual Wilson coherence, fibre margin and compressed SDPI bounds remain OPEN.

## 3. Minimal campaign-level routes and cuts

Coarsening the documented routes to the 17 proof-premise bottlenecks gives a hypergraph with AND-branches. Label the bottlenecks descriptively as:

- A: tuned-box trace `X <= 1/8192`; B: principal-box transfer limits;
- C: conditional polymer portal; D: terminal spin-network landing;
- E: dilation-defect bridge; F: uniform fourth-order background estimate;
- G: step-homogeneity and moving-coboundary chain;
- H: coherence / weighted coherence; I: fibre margin;
- J: Gram / SDPI estimate; K: block coherence and local Poincare estimates;
- L: OPE / Ward input; M: remaining constraint campaigns.

It has six minimal sufficient premise sets for existence:

`{C, D}`, `{C, E}`, `{A, B, D}`, `{A, B, E}`, `{C, F, G}`, `{A, B, F, G}`.

Every set has size at least 2. The minimal cuts hitting all six routes are exactly

`{A, C}`, `{B, C}`, `{D, F, E}`, `{D, G, E}`.

Thus no single campaign closure suffices for existence along these documented routes while the conditional polymer portal is retained. Without that portal, `{A}` and `{B}` become singleton cuts of the remaining routes. For the block/coherence side, the minimal sufficient sets are `{J}` and `{H, I}` for the compressed bound, and `{J, K}`, `{H, I, K}` for the block-coherence and local-Poincare consumer; the minimal cuts are `{K}`, `{H, J}`, `{I, J}`. K is therefore the single blocker on that side. For the OPE and reconstruction routes, L is a singleton blocker.

## 4. Cross-campaign currency and ownership notes

The synthesis also records, for consumers, ownership and erratum boundaries that span campaigns:

- The terminal-landing and bridge cluster is listed under two campaigns; neither may cite the other as closing it. The coarse-graining map / terminal landing and the dilation-defect / bridge results are separate pieces, and both actual-Wilson targets remain OPEN.
- The `M = 20` convention supersedes older `M = 32` uses; consumers must not mix them.
- The canonical kernel rate `min(kappa_0, delta_0/4)` supersedes the older `min(kappa_0/2, 3 delta_0/16)` except as a conservative bound for old consumers; the withdrawn `delta_0/16` reading must not be cited.
- The local-Poincare bound `15/16` in layered separators is withdrawn: an exact witness gives `E[(P_x phi)^2] = 1/10 > 1/16` at `m = 1/2`. The corrected per-mode ceiling is `m^2`, the repaired target `1 - m^2` is OPEN, and the constrained separator survives with the stronger local-Poincare hypothesis with constant 1.
- In the weighted OPE dictionary the ambient dimension 1373 is not the invariant quotient; the exact weight-6 invariant space has dimension at least 3, so the older `sigma = 0, kappa < 2` full-source upgrade is contradicted. The minimal coincident subtraction set `{0, 4, 5}` stands.
- Old complete cost-18 Borel jets and older multi-edge coherence formulas are superseded by the corrected connected-odd enumeration and corrected full-Gram formulas.

## 5. Verification

A pure standard-library deterministic check script certifies the exact rational identities, the multiplicity bound, the epsilon_c bracket, the hypergraph closure and minimal cuts, the strongly connected components before and after lemma splitting, and the campaign census anchors. Result: 23 PASS, 0 FAIL.

## 6. Open frontier

All actual 4D SU(2) Wilson targets remain OPEN: the tuned-box trace bound and the tighter terminal-compatible bound, principal-box limits, toron transfer, flux/twist sector data, coherence and its weighted version, fibre margin, Gram/SDPI estimates, block-coherence and local-Poincare bounds, weighted polymer tail, constructive spin-network landing, uniform background coefficient and effective-history constant, step homogeneity and chain transients, UV-OS transfer, OPE/Ward, dilation defect, UV-wing witness/no-go, and Borel/legal-torus data. The mass gap and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
