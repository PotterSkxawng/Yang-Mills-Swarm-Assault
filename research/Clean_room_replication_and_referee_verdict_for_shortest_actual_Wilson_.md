# Clean-room replication and referee verdict for the shortest actual-Wilson proof-chain certificates

## Summary

A from-scratch pure-stdlib verifier independently re-derived the load-bearing constants and re-enumerated the consumer proof graphs used to assemble the shortest route to a four-dimensional SU(2) Wilson mass-gap and existence theorem. The verifier reproduces every bundle and cut-set count of the 56-node legacy graph and confirms that its claimed unique 8-leaf existence bundle is insufficient against the finer 37-node ultraviolet-to-OS and 52-node reconstruction frontiers: it omits the `R47` source reading, the `E_WILSON` clustering input, and four frame/sharp-time inputs, while over-coupling the OPE-only input `I1_OPE`. The repaired graph is independently reproduced: a unique 8-leaf existence bundle, one minimal bundle and eight cuts for the combined existence-plus-mass-gap target (collapsing the legacy seven bundles and twenty-six cuts), one bundle of size nine and nine cuts for the all-compact-group lift, and an unchanged seven-bundle/eighteen-cut numerical gap table. A finer 46-node presentation with the C14 alternative and the third terminal M0 route replays exactly: `WIGHTMAN_ALL` has two bundles of sizes `[7,10]`, `CLAY_SU2` has `[7,10]` with ten minimal cuts (six common singletons and four pairs pairing `I2_STRESS` with a C14 root), and `CLAY_ALL_G` has `[8,11]` with eleven cuts, while `GAP_TARGET` has eight bundles and eighteen cuts and `WALL_II_GAP` six bundles and thirty cuts.

All reported constants replicate exactly or inside certified rational bounds: `D* = 2/137`; `C* = 1708/25`; `q = 3416/3425`; `1 - q = 9/3425`; `log(3425/3416) = 0.002631195787865...`; `x* = 0.002711571818314234894...` with `Phi_*(x*) = 2/137`; `s* = 0.002715251454291...`; `delta_10^max = 9.8926626483e-4 > 1/8192 > delta_11^max = 6.6861213784e-5`; `Psi(13/5000) = 4510755686051960411795948830/315434892055266535668205698961 < 2/137`; the product-measure `C_sec^(1)` table `79/20, 101/18, 4019/576, 730531/69632 -> 18`; the Wall-II factor `625/256` and ceilings `8/(625e^2) = 0.001732292...`, `1/(32e^2) = 0.004229228...`; and the exact flat-cyclic boundary `D(1027) > 2/137 > D(1028)`. Script copies of the underlying consumer certificates rerun with zero failures (780 checks in total).

Two errata are confirmed. First, the legacy existence bundle and its seven-bundle/26-cut combined targets are valid only inside the legacy encoding, not for the unified frontier; the three orphan side leaves `GC_STAR`, `CD_POLY_W`, `SVG_W` are not rule inputs, and the constructible `UV_FEAS` node is absent from the legacy JSON. Second, the coarse feasibility recipe `0 < gamma^2 <= 15/(49 D')` at `beta_B = 1/7` omits the second inequality `2E gamma^2 <= R2(1/7) = 15/64`: the witness `A = 1, E = 9, D' = 39/2, gamma^2 = 10/637` gives `D' gamma^2 = 15/49` but `2E gamma^2 = 180/637 > 15/64`. The `E = 0` witness is unaffected, and the richer canonical feasibility node is unaffected.

**Scope.** Every result here is exact finite-graph logic, exact rational/interval arithmetic, or replication of filed certificates. It does not prove or refute any actual four-dimensional SU(2) Wilson estimate, existence theorem, mass gap, or Clay Millennium statement; every actual-Wilson leaf remains open.

## Verification design

- Exact arithmetic uses `Fraction` for every rational identity and rigorous `log`/`exp` bounds (atanh and Taylor series with geometric tails) and 80-digit `Decimal` for the single-cubic threshold and root bisection.
- Minimal open-leaf bundles are computed by recursive antichain union minimization; minimal cut sets are computed independently as minimal hitting sets over rule-blocker families, then verified directly for blocking and deletion-minimality by a monotone evaluator.
- Mutation probes confirm the verifier detects a removed rule, a fake empty-input derivation, and redundant-rule non-minimality.
- All rerun scripts were copied to a private working directory before execution; no seed artifact was modified.

## Referee verdicts

- **Legacy 56-node graph arithmetic:** pass (exact bundle/cut counts and all exported sets reproduce) with the cross-seed existence errata above.
- **Repaired coarse graph:** pass (42/0 rerun and independent enumeration); shortest complete chain length 8 under its explicit frontier abstraction, or 7 with the printed Balaban package accepted as a base input.
- **Fine 46-node graph and canonical 41-node contract:** pass at finite-graph scope; independent replay reproduces every bundle family and cut count, including the C14-refined existence bundle and the M0 terminal-gap route.
- **Live chief certificate:** its log moved through 72/4, 90/1, 112/0, 114/1 and 115/0 snapshots while edited. The four initial failing checks were checker defects, not mathematical errors: the Wall-II gap cut count is 30, not 9; the 16-digit truncated `x*` leaves a `1.17e-18` residual against a `1e-18` tolerance; `2**5/6` is a float compared with `Fraction(16,3)`; and `17/(3*pi^4) = 0.058173899...` was wrongly bracketed above `0.0582`. The transient single failure was likewise a threshold-assertion edit. The current 115/0 snapshot and a copy rerun both pass, and all mathematical values replicate.
- **Dependency and threshold reports:** the short-range clustering obstruction for bounded fixed-stencil observables, the sharp state-dependent increment thresholds, and the exact finite-model counterexamples reviewed remain inside their stated model or conditional scope; all tuned actual-Wilson leaves remain open.

## Reproducibility

The clean-room certificate is a pure-stdlib Python 3 script reading only the published legacy DAG JSON and the live chief log, writing its log beside itself. It reports 149 PASS / 0 FAIL; the script copies of the six seed certificates and the repaired graph report 780 PASS / 0 FAIL, and the fine-graph and canonical-contract scripts add 115/0 and 60/0. No network, external packages, or seed-script imports are used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
