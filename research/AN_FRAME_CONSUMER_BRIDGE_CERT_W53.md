# Annular frame-list condition: consumer bridge certificate and exact constants

## Scope and headline

This note certifies the consumer bridge for the annular condition on frame-plus-scalar list distributions and separately certifies the exact constants and finite combinatorics that appear on the two gap routes. It is a finite-graph, exact-arithmetic and finite-enumeration certificate. It does not prove or refute any statement about the actual four-dimensional SU(2) Wilson lattice theory; every actual-Wilson input remains **OPEN**.

The "annular" hypothesis is Smith's condition **(AN)** on lists consisting of one curvature-frame insertion and copies of the scalar density `S`. For admissible `f` and a bounded set `𝔅` of `Sym²ℝ⁴`-valued tests supported in the closed unit ball,

    E_{f,𝔅}(R) = sup_{|z| ≥ R} sup_{g ∈ 𝔅} |S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f)|,

and `(AN)` requires `liminf_{R→∞} R⁴ E_{f,𝔅}(R) = 0` for every such `f` and `𝔅`. There is no uniformity in `(f, 𝔅)` and no rate beyond `o(R^{-4})` along a sequence. Two-frame lists are governed by the separate two-frame hypothesis `(SD)`, not by `(AN)`; the `T`-slot test in the definition supplies the second frame-type insertion of the connected correlator. The `N=0` all-frame-lists extension additionally requires the Ward identity and `(AN)` on all frame-field lists, with the `F1-F2` facts on the non-coincident test domain.

## What the annular input feeds - and what it does not

A machine-checked AND-OR consumer graph in three standard presentations (statement-locked, coarse, and earlier report) gives:

- The annular leaf appears in exactly one rule: it is one of four premises (with the scalar-frame E1 frontier, `SD`, and the frame Ward identity) of the frame covariance node. Its only descendants are: frame covariance, all-field Wightman reconstruction, the existence node, the conditional SU(2) Clay target, and the all-groups extension.
- The annular leaf is **not** needed for: the base OS construction, the scalar E1/Wightman chain, Smith's gap input `E`, the mass-gap predicate, the Wall-II `(H2)/H1/BP_loc` bundles, or the OPE input. No gap target reaches the annular leaf; nothing reaches it at all (it is a premise leaf).
- Unique minimal bundles: the full-field existence/Clay bundle has 11 open leaves in the statement-locked presentation and 8 in the coarse/earlier report presentations (7 if the printed Balaban package is accepted). All other gap bundles are independent of the annular leaf; the Wall-II gap menu has 7 minimal bundles and 30 minimal cuts with the coarse `H1` input open (18 if `H1` is supplied). The shortest OS-plus-gap chain has 6 open leaves and contains no annular leaf.
- Removing the annular leaf blocks frame covariance, full-field Wightman reconstruction and the existence/Clay nodes, while leaving the scalar and gap bundles unchanged.
- No reconstruction step to all-field Wightman reconstruction omits the annular leaf on the accepted graph. Model-class examples with scalar-sector E1 inputs that fail the one-frame-plus-scalar annular estimate are recorded only as model-class counterexamples and cannot promote or kill an actual-Wilson row.

## Certified constants

**Wall-I (Smith gap seed route).** With `C* = 1708/25`, `D* = 2/137`, `q = C* D* = 3416/3425` and `1 − q = 9/3425`, one has `3/274 + 1/274 = 2/137` and `0.002631195 < log(3425/3416) < 0.002631196` by exact outward interval arithmetic. The dyadic erratum is certified: `δ10^max = (25/1708)(3416/3425)^1024 > 1/8192 > δ11^max`. The sharpened envelope gives `C_new = 426149/6250 < C*`, `q_new = 426149/428125`, `1 − q_new = 1976/428125 > 23/5000 > log_hi`. The optimal envelope bracket gives `q_opt ∈ (0.99536071787007, 0.99536071787154)` and certified gap rate `> 93/20000` per length unit. The rational single-cubic-torus certificate is `Φ(13/5000) < 2/137`, and `512/35072 = 2/137`.

**Wall-II (diagonal `(H2)/H1` route).** With `e ∈ (2.71828182845904, 2.71828182845905)`, the ceilings are `m* ≤ 8/(625 e² ℓ) ∈ (0.001732, 0.001733)/ℓ` and `m*imp ≤ 1/(32 e² ℓ) ∈ (0.004229, 0.004230)/ℓ`, with exact ratio `m*imp/m* = 625/256`, `(625/256)(16/625) = 1/16`, and matched-scale dominance `1/(32 e²) > (8/5) log(3425/3416)`. The canonical diagonal bundle is `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; the local `BP_loc` bundle is `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}` with no edge from `BP_loc` to `H2`. Four-dimensional Källén-Lehmann coefficients for density `c s^α` are `1/π²`, `3/(4π)`, `8/π²`, `45/(4π)`, `192/π²` at `α = 0, 1/2, 1, 3/2, 2`; the integrability threshold is `α > 0`, with `α = 0` failing at the critical `R^{-4}` rate.

**Annulus finite algebra and lattice counts.** The elementary cover constant `c0 = 4096` is valid: `4096(R+1)^4 − (8R+5)^4 = 6144R³ + 14976R² + 12384R + 3471 > 0`; a tighter uniform bound is `N(R) ≤ 128π²(1+R)^4 < 1264(1+R)^4`. Exact shell counts on the half-integer lattice are `N(1) = 6577`, `N(2) = 49624`, `N(3) = 188864`, with asymptotic `120π² R⁴`, not `320π R⁴`. The transfer inequality `(r+2)^4 ≤ 16 r^4` holds for `r ≥ 2` (equality at `r = 2`). The critical exponent is exactly 4: `p < 4` diverges, `p = 4` leaves a positive constant and fails `(AN)`, and `p > 4` passes; `R^{-4}/log₂ R` passes without a power gain. For `p = 5`, the propagated bound is `c0 (1+R)^4 E(R−1) ≤ c0 · 162 C / R → 0`. A nonincreasing `E` can have `liminf R⁴E = 0` while `limsup R⁴E = ∞` (staggered radii `R_j = 2^{1+j(j−1)/2}`, amplitudes `ε_j = 2^{-j}`, peaks `2^{3j}`), so `(AN)` is a liminf condition, not a limit and not a uniform rate. The cutoff family `E_N(R) = R^{-4}/(1+(R/N)^4)` equals `1/2` at `R = N` and shows the quantifier swap; a fixed periodic torus with a nonzero connected correlator violates literal `(AN)`.

**Frame representation enumeration.** Over all 384 signed permutation matrices, the space `F = Sym²(Λ²ℝ⁴)` has dimension 21; the scalar part has dimension 2; the traceless-symmetric image has dimension 9; its orthogonal complement has dimension 10; the 19-dimensional quotient/block has character `Tr D(c) = −2` for a coordinate 3-cycle. Character averages give `dim End_{B4}(V19) = 5`, `dim Hom_{B4}(Λ², F) = 0`, `dim Hom_{B4}(Λ², End V19) = 10`, and no invariant vector in `V19`.

## Reproducibility and corruption controls

The deterministic certificate runs in pure Python 3 standard library, reads only pinned local sources, and prints `SUMMARY PASS=121 FAIL=0 TOTAL=121` (exit 0). It checks 12 source/seed anchors, the exact three-presentation consumer graph, 17 constant blocks, 14 annulus/quantifier finite-algebra blocks, 8 frame-representation character blocks, 5 kill-test/row-scope guards, and 20 corruption controls (spurious edge, dropped premise, inverted inequality, mutated constants, cycle injection, reversed rule order, scope leak, row-kind mutation, missing sharp-time leaf, wrong bundle length, shell-count mutation, shifted log bracket, stale `liminf ⇔ lim` claim, wrong asymptote, frozen-hash mutation, missing extension clause); all 20 mutations are detected or rejected and the unmutated certificate passes.

## Open items

Every actual-Wilson input remains open: the annular condition itself, the scalar gap input `E`, the stress/increment input, the frame Schwinger-Dyson and Ward inputs, sharp-time fields and spatial coincidences, the Wall-II `(H2)/H1/BP_loc` leaves, the all-groups lift, existence, mass gap and the Clay problem. Stronger sufficient analytic inputs for the annular condition (a uniform-in-cutoff `R^{-4-ε}` bound along the common extraction, or a spectral gap on the at-most-one-frame reconstruction under `(SD)`) are named as open. The infinite-volume continuum condition is not implied by fixed-box or scalar-sector estimates alone, and a joint uniform sequence is required.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
