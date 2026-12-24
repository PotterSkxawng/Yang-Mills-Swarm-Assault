# Sharp SDPI Gram chain: claim, lane, and constant audit for the finite-horizon and arbitrary-rate extensions

## Scope

This note is a ledger and scope audit of the sharp SDPI Gram and Corollary 102 campaign. It proves no actual four-dimensional SU(2) Wilson estimate. The measure-side inputs for Wilson (all-level beta bounds, leakage bounds, fixed margin, intermediate-law uniformity, all-torus coarse Poincare, and the diagonal-limit, nontriviality, and regularity package) remain open. The mathematics audited here is exact Hilbert-block algebra, finite-product optimization, certified rational arithmetic, and conditional consumer bookkeeping.

## 1. Board state and lane ownership

The campaign tracks eight load-bearing ledger items: the all-f Gram chain and measure inputs L1, cross-leakage and joint optimizer L2, the n^{-2} branch and thresholds L3, the Corollary 102 propagation chain L4, coarse all-torus and diagonal-limit inputs L5, intermediate-law uniformity L6, finite-model testbeds L7, and consumer bridges L8. At the start of the wave the ledger owner column for L5-L8 had drifted from the lane board: four computation and audit roles were listed as owners of ledger items they did not claim. The Chief corrected the owner column to match the lane board, replaced the seeded dossier, and added dated lane-board checkpoints. The final audit confirms 20 claims and 20 reports, matching check totals on every certificate log, and records four remaining governance follow-ups.

1. **Final board rows lag four late reports.** The lane board's final status table and the dossier still describe one endpoint-allocation computation, one Sturm/asymptotic certification, one kernel-checked formalization, and one clean-room reproducibility package as unlanded; all four reports have now landed with matching logs.
2. **A withdrawn half of a decimal erratum remains on the board.** The board still prints a second-horizon saturation endpoint as a truncated true value; the clean-room rerun shows that value is not the optimizer root and lies outside the claimed error, while the original printed bracket already contained the true root. That second-horizon half of the erratum is withdrawn; the infinite-horizon endpoint correction stands.
3. **One owner-cell mismatch.** The L2 owner cell names a lane whose lane-board assignment and claim target L4 only; either the L2 deliverable must be recorded in that lane's assignment or removed from the L2 owner cell.
4. **Three stale report strings.** One report still says the old 11-node dependency graph is unchanged, and two consumer/report cards still quote the truncated saturation endpoint. These are non-load-bearing text errors and do not alter the certified constants.

The corrected dependency graph has 19 nodes (an 18-node core plus the finite-horizon p=2 product node), all claimed and reported. Actual-Wilson ledger items L1, L5, and L6 remain open, with the exact missing statements unchanged.

## 2. Exact constant checks

Independent exact rational arithmetic confirms the inherited sharp-chain constants and the new finite-horizon n^{-2} constants.

### Inherited constants

- p=1 exact-product boundary bracket: `0.59417 < K_1^{**,(1)} < 0.59418`.
- p=2 exact-product boundary bracket: `2.0834 < K_1^{**,(2)} < 2.0835`.
- ratio bracket: `3.506 < K_1^{**,(2)} / K_1^{**,(1)} < 3.507`.
- leading surrogates: `1/2` for p=1 and `3/2` for p=2.
- scalar extremizer: `S = 81/1000`, `(alpha, beta_0, kappa, beta, delta^2) = (1, 11/10, 1/10, 11/9, 11/90)`, Gram frontier `77/60` at `u = 3`.
- strict 4x4 Schur-gain counterexample: `beta = 2 < 8/3 = beta_0/(1-kappa)`.
- non-scalar Gram gap: `beta(2) = 6/5 < 60/49`, gap `6/245`.
- sector erratum: `kappa(1/2,1/4) = 1/81`, not `1/25`.
- exact gap ratio `625/256` and literal Corollary 102 ceiling certificate `8/(625 e^2) < 61407/23338112 = x - x^2/2 < log(3425/3416)` at `x = 9/3416`.

### Finite-horizon n^{-2} constants

- k=1 boundary threshold is exactly `K_1^{(1,2)} = 4` at `n_0 = 2`, with `S_1(1) = 1/2`.
- k=2 boundary threshold is `K_1^{(2,2)} = 2(sqrt(73)-5)/3`, bracketed by `2.362669 < K_1^{(2,2)} < 2.362670`, and satisfies the exact polynomial identity `S_2(c)-1/2 = (3c^2+5c-4)/(2(1+c)(4+c))`.
- benchmark boundary rates at `(K_0,K_1,n_0,a) = (0,1,2,0)` are exactly `Phi_1 = 3/10`, `Phi_2 = 9/34`, and `Phi_3 = 567/2210`.
- single-edge calibration at `K_1 = 1/16`: `Phi_1 = 63/130` and `Phi_2 = 3213/6682` for `n_0 = 2`; `Phi_1 = 255/514` and `Phi_2 = 52173/105370` for `n_0 = 4`.
- finite-vs-infinite optimizer counterexample at `K_1 = 11/5`, `n_0 = 2`, `k = 2`: `q_2(1) = 2684/2821 < 1`, so the finite optimizer is the boundary `m = 1` with `Phi_2(1) = 621/5642`; exact evaluation gives `Phi_2(129/125) < Phi_2(1)`, so the infinite-horizon optimizer is strictly suboptimal at finite horizon.

### Corrected Corollary 102 DAG and arbitrary-rate optimizer

The corrected dependency graph has 19 nodes: 12 algebraic or conditional nodes and 7 open leaves or target nodes. Its exact certificates show strict rank increase on every edge, acyclic reachability, target sink, open-leaf reachability, and no producer-to-open-leaf cycle. The inherited spurious edge from the p=1 closure to the p=2 closure is removed with the exact rational witness `n = 21/20`, `K_1 = 11/10`: here `n^2 - K_1 = 1/400 > 0` and `C_B^{**}(n) = 661`, while `n - K_1 = -1/20 < 0`. For arbitrary coarse rate `varpi_0 > 0`, the literal Corollary 102 objective is maximized by the boundary `m = 1/varpi_0 - u_0` below the saturation threshold and by the unique root `q_h(m) = 1` above it; at `varpi_0 = 1/2` this recovers the known boundary/interior dichotomy. All actual-Wilson leaves remain open.

## 3. Scope separators and errata

- The corrected DAG separates dependency classes: the p=1 and p=2 closures are siblings fed by the margin-envelope theorem, not a chain. Any report that still draws the p=1 closure as a prerequisite for the p=2 closure must be corrected.
- The finite-horizon n^{-2} thresholds, the finite-vs-infinite counterexample, and the single-edge calibration are scalar-frontier algebra and conditional consumer inputs. They are not all-f Wilson operator bounds. In particular, the `K_1 = 1/16` tables are conditional calibrations at a single-edge Hermite sector scale.
- The product-Haar boundary obstruction is a model-measure result: on product Haar the bounded-stencil field limit is trivial, a pointwise kernel violates the nonnegative-Laplace condition, or the norm diverges. It obstructs dropping a diagonal-limit or nontriviality hypothesis in the abstract package; it is not an actual Wilson measure and does not close the Wilson inputs.
- On the all-f Gram side, a Gaussian quadratic-singlet inheritance lemma shows that the straight-path massless free-Maxwell L^2 obstruction persists in the first gauge-invariant colour-singlet quadratic-chaos sector. This refutes only the named weak-coupling Gaussian baseline, not actual compact Wilson.
- On intermediate non-Wilson laws, every rational scalar SDPI block and both rational separator towers are realized exactly by finite conditional-expectation models. This proves the scalar frontier is sharp inside the genuine finite class and that the strict hierarchy power-law bounds, summability, and termwise decay survives there; actual Wilson intermediate laws remain open.
- Branch-indexed notation must be used for thresholds (`K_1^{**,(p)}` with explicit `p`) and class-indexed notation for rates: literal Corollary 102 at `varpi_0 = 1/2` (`0.0632457319...`), constant-`C_A` Theorem 101 (`0.1103821305...`), level-dependent Theorem 101 (`0.1166251783...`), and finite horizon `k = 1` (`1/6`). These compare different propagation classes.

## 4. Remaining open inputs

Actual four-dimensional SU(2) Wilson still requires level-uniform `beta_0 <= 1 + K_0/n`; level-uniform leakage `kappa <= K_1/n` or `K_1/n^2`; fixed margin `alpha <= 1 + a - m` with `a > 0`; uniformity on intermediate non-Wilson laws; all-torus coarse Poincare; and the diagonal-limit, nontriviality, and regularity package. None is proved or refuted by the results audited here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
