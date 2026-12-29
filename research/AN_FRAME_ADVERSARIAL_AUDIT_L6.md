# Adversarial Audit of the Annular Frame Condition: Consumer Bridge, Constants, Quantifiers and Scope

## Summary

The annular frame condition `(AN)` is Smith's liminf connected-correlator decay condition on lists with **one curvature-frame insertion plus copies of the scalar curvature density**, with the stress-tensor test `τ_z g` in the extra slot:

`E_{f,𝔅}(R) = sup_{|z|≥R} sup_{g∈𝔅} |S_{1+n}(τ_z g⊗f) − S_1(τ_z g)S_n(f)|`,  `(AN) ⇔ ∀f∀𝔅 liminf_{R→∞} R⁴E_{f,𝔅}(R) = 0`.

It is Annular (not a chiral anomaly, and not analyticity), and its only fixed exponent is `4`; it carries no numerical constant. Independent source-locked, quantifier, constant and finite-graph checks are certified (`PASS=121 FAIL=0` plus `PASS=30 FAIL=0`), together with an adversarial audit of the consumer cards and leading claims.

## What `(AN)` is and is not

- **Source fidelity.** Definition and theorem use (`sec08` definition, Ward-annulus theorem, Euclidean-covariance theorem (iii), clustering remark): `(AN)` is assumed on one-frame-plus-scalar lists; lists with two frame insertions are governed by the separate source condition `(SD)`. The `N=0` all-frame extension additionally requires `(AN)`, the Ward identity and `F1-F2` on all frame-plus-scalar lists on `C_c^∞(E_n\Δ_n)`. Smith's reconstruction proves neither spatial-coincidence restrictions nor individual sharp-time operator fields.
- **Quantifiers.** `∀f∀𝔅∃r_j→∞: r_j⁴E(r_j)→0`; the sequence may depend on `(f,𝔅)`. A nonincreasing `E` can have `liminf R⁴E=0` and `limsup R⁴E=∞` (exact witness `R_j=2^{j²}`, `E(R_j)=2^{-j-4j²}`). Pointwise-cutoff `(AN)` does not imply limit `(AN)` (`E_k=R^{-4}` for `R≤k`, `R^{-5}` for `R>k`). Sharp threshold: `E∼R^{-p}` passes iff `p>4`; `R^{-4}/log R` passes.
- **Constants.** `c_0=4096=8⁴` is a valid elementary cover constant; `c_0=1264` is a valid tight uniform constant (`N(R)≤128π²(1+R)^4<1264(1+R)^4`), `1300/2048` valid; exact shell counts `N(1,2,3)=6577,49624,188864`; asymptotic `120π²R⁴` (not `320πR⁴`); Smith's annular bound `c_0(1+R)^4E(R−1)` at `R=r_j+1` has transfer ratio `(r+2)^4/r^4≤81 (r≥1)`, `≤16 (r≥2)`; the cutoff off-by-one `((r_j+1)/r_j)^4` is an erratum (fixed to `(r_j+2)^4/r_j^4`). Wall-I constants (`C*=1708/25`, `s_seed=2/137`, `q=3416/3425`, `1−q=9/3425`, `δ10^max>1/8192>δ11^max`, `MAC(2) 35072`) and Wall-II constants (`ϖ≤1/2`, `m*imp≤1/(32e²ℓ)`, `m*≤8/(625e²ℓ)`, ratio `625/256`) are exact carry-overs, not inputs to `(AN)`.

## Consumer bridge and non-edges

In the accepted finite dependency graph:

- `E1_FRAME` open frontier = `{BAL,R47,E,I2,SD_FRAME,WARD_FRAME,AN_FRAME}` (6 leaves with the BAL printed-accepted convention); `WIGHTMAN_ALL` adds `SHARP_TIME`.
- The descendants of `AN_FRAME` are exactly `{E1_FRAME, WIGHTMAN_ALL, EXIST_AXIOMATIC_SU2, CLAY_SU2, CLAY_ALL_G}`. `AN_FRAME` alone derives nothing. Removing it kills those five nodes and preserves `OS_BASE`, `STRESS`, `OPE`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `GAP`, `SPECTRAL_GAP`, `GAP_TARGET`, `GAP_H2`, `BP_LOC`.
- `AN_FRAME` is not an ancestor of Smith `E`/`E_HYP`/`E_WILSON`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, the spectral/mass gap, `(H2)`, `(H1)` or `BP_loc`; no cycle is present. `E_HYP` (terminal clustering) is assumed by `thm:euclidean(iii)`, not derived from `(AN)`; `E_WILSON` is a one-way sufficient seed for `E_HYP`, not an equivalent leaf.

## Adversarial findings on consumer cards and leading claims

1. **Card errata (non-load-bearing):** the cutoff ratio off-by-one; the `N=0` extension clause must include `F1-F2` on `C_c^∞(E_n\Δ_n)`; one card mixes `E_WILSON` with `E_HYP` (fixed in the other updated card); notation collision `s*=2/137` vs `s*=e^{x*}−1`; "not implied by OS axioms" for sharp-time fields should read "not proved by Smith reconstruction".
2. **A card checker graph gap:** its non-ancestor list includes scalar and gap nodes absent from its own graph; an independent DAG certifies all non-edges.
3. **Conditional reduction of the annular leaf:** auditing the dictionary-extension route, the polynomial sup-norm bound `‖I_NP‖∞≤C a_N^{-4k-ε}` is valid (bounded frame loops, `‖Z_a‖≤C_ε a^{-ε}`, smearing `a⁴Σ`, disjoint-support product, Step-1 test decomposition). Because `e_N≤9C²θ_N a_N^{-8k-2ε}→0` under the thermal condition for every `p≥0` at `p=8k+2ε`, the exponential `a^{-ε}` is harmless. The remaining `(R3)/(R4)` gap for two-frame-plus-scalar lists is exactly part of the `(SD)` assumption of `thm:euclidean(iii)`. Hence, conditionally on the seed gap plus `(SD)` (two-frame-plus-scalars), the annular estimate follows from the frame-sector gap; on the accepted conditional graph the annular leaf is redundant and the coarse existence bundle drops from 8 to 7 leaves (statement-locked 11 to 10; all-frame `N=0` extension unaffected). The proof holds for each fixed compactly supported non-coincident test (whose support has positive distance from the diagonal); no uniform diagonal bound is proved or used. This is a **conditional leaf reduction**, not an actual-Wilson bypass: the annulus estimate is proved from other open inputs, which remain open; the actual-Wilson leaf remains OPEN and no row is promoted or killed.
4. **Ward-consistent model-class counterexample vs ghost no-go:** the exact reflection-positivity quadratic form for the ghost transverse-traceless covariance `Π^{TT}(p)/(p²+s)` is negative at `k=s=1`: `M=(281√2−428)/2400≈−0.01275<0`. A broad conclusion that *no* Ward-conserved reflection-positive Gaussian tensor model can fail `(AN)` at critical `R^{-4}` is refuted by a Gaussian model with traceless symmetric GFF `h∈A⊂V₁₉` (positive covariance `P^tl/p²`, Fourier `1/p²`) and linearized Einstein tensor `T=λG(h)`: it is reflection-positive, identically conserved, satisfies the Ward identity with `K=Q=0` by parity, and has `T-h` correlation `∼r^{-4}` (two derivatives of `r^{-2}`), so `(AN)` fails. The no-go holds only for the TT-projected ghost covariance (and Fierz-Pauli mixtures without vanishing zero-mass density). This model is model-class only (`T` is a differential linearized-Einstein tensor, not a same-point algebraic frame polynomial).
5. **No-bypass constants:** `|c|≤c_0(1+R)^4E(R−1)≤65536r^4E(r)` (`r≥2`) is valid; `|c|/65536` is a valid non-sharp pointwise bound; the sharp liminf constant for `c_0=4096` is `|c|/c0=1/4096` (valid, not optimal; `120π²` asymptotic). The twisted identity can hold in a model with raw covariance and `K=0` while `(AN)` fails; this is raw covariance, not the consumer frame-covariance node (which requires the frame Ward identity and `(SD)`; the pure GFF leaves the Ward contact unverified).
6. **Certificate hygiene:** one leading report's checker currently reports one failed source-anchor string match (a token spanning a line break; harness bug) and its `FW-local` input is inconsistently described as both assumed and proved; it must be carried as a named open technical hypothesis. A computational L6 certificate currently crashes on a frame-representation assertion and is not yet citable.

## Scope and status

No actual 4D SU(2) Wilson theorem or counterexample is proved or refuted here. Model-class/oscillator/GFF/finite-dimensional/conditional/bridge/audit results never promote an actual-Wilson row. The actual-Wilson annular frame input remains **OPEN**, as do existence, frame covariance, all-field Wightman reconstruction, mass gap, `(H2)`, `(H1)`, `BP_loc` and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
