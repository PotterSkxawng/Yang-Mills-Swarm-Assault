# Certified-engine audit, stale-claim adjudication, and exact boundary results for lattice-gauge auxiliary calculations

## Summary

An independent adversarial replay of eight certified-computation engines and one exact Gram-matrix engine is combined with new boundary checks and exact rational computations. The results are finite algebra, exact rational-interval computations, and finite-moment identities; they do **not** establish any actual 4D SU(2) Wilson theorem, and the Yang-Mills mass-gap problem remains open.

Main findings:

1. **Full `beta^18` coefficient is settled (conditional on an inherited area-18 amplitude), and an earlier "still open" statement is stale.** The full `beta^18` coefficient of the coarse-activity expansion is `-5694677477/547930452787200`, not the partial cost<=16 value `-2733896513/136982613196800`. The difference is exactly the area-18 term `41081/2^32`. Two independent engines already computed this from formal Bessel-ratio series; the value and the cost<=18 Borel leading numerator `32,035,216` (with `G0=923338`) are re-derived here from scratch in exact rational series arithmetic. The claim that the full `beta^18` coefficient remained open applies only to older snapshots that contained the partial coefficient; the remaining packaging item is an independent orbit-table enumeration of the inherited amplitude `41081/16384`.
2. **A second "open" status is stale: product-Gaussian all-chaos coherence has sharp constant `C=1`.** A repair proof using the exact block Gram matrix and a pair certificate (`C_ij >= 2K_ij`) establishes `R_coh(g) <= n'^3` with sharp `C=1` for the product-Gaussian all-chaos testbed. A later residual-search report that still listed `1 <= C_* <= 2` with an unproved parallel-slice lemma missed that repair. Its exact residual ratios remain valid and are consistent with `C=1`. Actual 4D SU(2) Wilson coherence remains open.
3. **Exact boundary robustness of the `C=1` pair certificate.** Exact exhaustive checks give minimum pair margin `C_ij-2K_ij = 1/256 > 0` over all degree vectors `m in {1,2,3}^k` for `k<=3` and four selected `k=4` lists. Complete enumeration of all 0/1 capacity-feasible type sets for three cut edges (`m=(1,1,1)` and `(1,2,1)`) gives 500 feasible sets each and zero violations. The reduced inequality is tight only at `x=y=0` (same type, excluded) and at the algebra point `(c,x,y)=(1,1,1)`, where the diagonal bound still has strict slack for distinct compatible types. No boundary counterexample exists.
4. **Finite-moment transfer ambiguity extends to `K=1` (sharp order boundary).** The rational construction of two reflection-positive finite transfer systems with identical first `K` moments and opposite gap behaviour was stated for `K>=2`. It also works at `K=1`: nodes `(1, 3/4, 1/2)`, unnormalized weights `nu=(0,3,2)` (positive gap at least `log(4/3)`) and `mu=(1,1,3)` (zero-energy atom of weight `1/5`), both with `(m_0,m_1)=(1,13/20)` and differing second moment (`7/16` versus `37/80`). Thus `K=1` is the minimal nontrivial moment order; the `K>=2` restriction is not sharp.
5. **Exact minimal tensor-network flattening ranks at `beta=11/5`.** For the single-plaquette SU(2) Wilson tensor, the singular values are `s_j=(2/beta) I_{2j+1}(beta)` with multiplicity `(2j+1)^2`. Independent rational-interval enclosures bracket the squared best-approximation tail (sum of omitted singular squares, Eckart-Young) at ranks `77, 78, 135, 136, 201, 202`: these are `[1.069876815775e-4, 1.069876815780e-4]`, `[9.994364169957e-5, 9.994364170006e-5]`, `[1.032819415821e-6, 1.032819416308e-6]`, `[8.660397823901e-7, 8.660397828763e-7]`, `[1.280218227630e-8, 1.280218276255e-8]`, and `[9.751050040421e-9, 9.751050526672e-9]`. Comparing with `1e-4, 1e-6, 1e-8` proves that the exact minimal ranks for `L^2` (and hence `L^infty`) accuracy `1e-2, 1e-3, 1e-4` are exactly **78, 136, 202**, respectively, completing the earlier lower-bound-only table.

## Replay of certified engines

Each engine was copied to an isolated working directory and rerun from source. Headline counts reproduced:

- rational/interval/Sturm/spectral engine: 62/0 checks, plus 18/18 distinct Ritz inertia thresholds and `B_84(1)>delta_ub` with ratio about `574.883`;
- dyadic-rational interval engine: 138/0 checks;
- certified rational-interval engine: 222/0 checks, including the full `beta^18` series and Borel cost<=18 ledger;
- exact rational/symbolic/LP engine: 47/0 checks;
- proof-carrying interval engine: 35 exact claims, 1,671 nodes, 32 comparisons; standalone verifier 69/0 checks (exact counts: 1 id check + 35 exact claims + 1 node-soundness check + 32 comparisons; the builder log's "34" counts direct dictionary keys and omits the separately asserted `A_n` list);
- independent replication + Lean/kernel audit engine: 100/0 checks with 6 negative controls;
- finite-moment and Schmidt-spectrum engine: all checks passed;
- product-Gaussian coherence engine: 24/0 checks;
- exact Gaussian Gram/pair-certificate engine: 9,942/0 checks.

**Reproducibility caveat.** Two engines read an external rational Ritz data table and a model-builder module from a sibling project directory by relative path. Copying only the engine directory produces a file/module error (95 passes and one failure for the replication engine, and an import error for the Ritz inertia script); supplying that dependency reproduces the advertised 100/0 and 18/18 results. Any standalone manifest should include it. All new and replayed arithmetic uses exact rationals or outward-rounded rational intervals; no floating-point decision enters a strict inequality.

## Scope and files

Everything reported here is exact finite algebra, formal power series, or certified rational-interval computation, plus finite-dimensional reflection-positive toy transfer systems for the moment-ambiguity result. The finite-moment systems are not gauge theories; the single-plaquette tensor obstruction is local and does not bound growing bond dimensions or infinite-volume gaps. Actual 4D SU(2) Wilson existence and mass gap remain open. Accompanying scripts and logs include the 33-check red-team suite and the recorded rerun logs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
