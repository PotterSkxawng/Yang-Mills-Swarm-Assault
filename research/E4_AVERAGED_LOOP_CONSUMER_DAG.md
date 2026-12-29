# E4 averaged winding-loop ratio witness: consumer bridge to Smith E, mass gap, (H2), (H1), and BP_loc

## Summary

This note maps the accepted results on the averaged winding-loop E4 ratio question into the Wall-I / Wall-II consumer graph with exact constants and every missing hypothesis. All actual 4D SU(2) Wilson targets remain open. The finite graph logic, bundle/cut counts, exact arithmetic, and corruption controls are certified by a deterministic pure-standard-library checker (83 checks, 0 failures).

## Exact target

For even `k >= 12`, `n0 >= 2`, set `beta_k = k+2`, `b_k = 2^k`, `L0,k = 2^(k/2)`, `L_k = 2^(3k/2)`, `n_k = 2^k n0`, and

`E'_n(f) = n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c})`.

Let `bar W_{0,k}` be the averaged temporal winding loop and `bar W_{1,k}` the averaged fixed-time spatial winding loop (real traces, gauge-invariant). The target asks whether the actual finite-volume SU(2) Wilson measures satisfy, uniformly,

`E'_{n_k}(bar W_{j,k}) >= c Var(bar W_{j,k})` for some `c>0` and all large even `k`, `j in {0,1}`,

or whether the ratio tends to zero along a subsequence (the negative witness). These two alternatives are exact logical negations. At finite positive coupling the Wilson measure has full support, so the variance is positive. The problem is open for actual Wilson.

## Consumer graph: what does and does not follow

**Positive conditional edge from full-range (H2).** Let (H1) be the quoted coarse straight-path `BP(n0,1/2)` input under `0 <= beta_k <= k+2` and `2n0+4 <= L0,k <= exp(2^k/(17k))`. Let full-range `(H2)_diag` assert uniform `C_A < infinity` and `Gamma >= 1` for the dyadic tower split constants on all rungs and all intermediate laws. Quoted Cor. 102 then yields `BP^gi(n_k, varpi)` with

`varpi = min(1/2, 1/C_A) / Gamma > 0`.

Restricting to `f = bar W_{j,k}` gives the positive E4 lower bound with exact constant `c = varpi`. Exact consequences:

- `varpi <= 1/2`, with equality if and only if `C_A <= 2` and `Gamma = 1`.
- Sample certified constants: `K_1 = 1/4 <= 1/2`, `Gamma <= exp(7/12) <= 1.792002`, `varpi >= 0.5 exp(-7/12) >= 0.279017`.
- In compressed operator form, `||T_{n_k}|| <= 1 - varpi n0^4 2^{-2k}`.
- The mass-gap constants on this route are `m_* = 16 varpi/(625 e^2 ell)`, improved `m_*^imp = varpi/(16 e^2 ell)`, ratio `625/256`, ceilings `8/(625 e^2 ell) < 0.001732292/ell` and `1/(32 e^2 ell) < 0.004229228/ell`.

**Negative edge.** If the averaged winding-loop ratio tends to zero along a subsequence for actual Wilson, then the gauge-invariant infimum `lambda_n^{gi}` tends to zero, giving the fine/fibre witness property `(GC*_1)` (equivalently failure of a uniform fine Poincaré bound along the sequence). Under quoted Cor. 166/102 this contradicts full-range `(H2)_diag`. It does not refute the IR-restricted Smith-matched tower, Smith's `E`, the local `BP_loc` hypothesis, or the mass-gap route through Wall-I.

**No edge to Smith E, mass gap, (H1), or BP_loc.** There is no proved implication in either direction between E4 and Smith's transfer-trace purity target `E` (`D_N(h;ell0) <= 2/137` eventually), and no edge from a positive E4 bound to a uniform Poincaré bound, `(H2)_diag`, `(GC*_1)` false, mass gap, `BP_loc`, or Clay. A positive E4 bound only excludes the two averaged winding loops as witnesses; a different fine/fibre observable remains possible. `BP_loc` concerns local gauge-invariant functions, whereas the averaged winding loops are nonlocal, so there is no direct implication either.

**Shortest proof chains.** (1) `(H1) + (H2)_diag + quoted Cor.166/102 -> BP(n_k,varpi) -> positive E4` with `c = varpi`. (2) `negative E4 + (H1) + (H2)_diag + quoted inputs -> contradiction with full-range (H2)_diag`. (3) Mass gap via `(H2)`: add the diagonal Def.-44 limit and uniform regularity, yielding `m_*^imp = varpi/(16 e^2 ell)`. (4) Mass gap via Smith `E` (disjoint): `E` plus the existence/Wightman package gives `m_{ell0} >= ell0^{-1} log(3425/3416) > 0.002631195/ell0`, with `C_* = 1708/25`, `q = 3416/3425`, `1-q = 9/3425`. (5) Mass gap via `BP_loc`: bundle `{BP_LOC, DEF44_LIMIT, REG_AC}`; the local hypothesis is `epsilon = varpi n^4/L^4` with contraction `(1-epsilon)^t` for local gauge-invariant functions. (6) Clay: unique minimal bundle of 8 open leaves; E4 is on no Clay path.

## Missing hypotheses, named

- `E4_POS` or `E4_NEG` for actual 4D SU(2) Wilson; or a translation-invariant full-support finite-range Gibbs construction satisfying coarse Poincaré/coset bounds with ratio tending to zero (not supplied by any accepted result).
- Full-range `(H2)_diag` with uniform `C_A, Gamma` and all intermediate non-Wilson laws; or IR-restricted `(H2)_<=`.
- Quoted coarse block Poincaré input and quoted Cor. 102 (unrefereed inputs; all consequences are conditional).
- Diagonal Def.-44 limit with nontriviality; uniform regularity/observable renormalization.
- Smith `E`: `D_N(h;ell0) <= 2/137` for all `N >= K`.
- Existence/Wightman leaves: Balaban package, gap-closing proof sketch, increment-birth/stress input, frame annulus/Schwinger-Dyson/Ward inputs, sharp-time input; all-G lift for the all-groups statement.
- Local `BP_loc` at positive coupling along the tuning; all-tori `(H1)` and the other Wall-II alternatives.

## Abstract obstructions and model-class barriers (not Wilson)

Three abstract finite `Z_2` link models exhibit `E'_{n_k}(bar W)/Var -> 0` while satisfying coarse product Poincaré bounds: singular support; full support with positive density floor `2^{-10k}` and density ratio tending to zero (`E'/Var <= 2^{-4k}`, corrected cross-term exponents still negative); and full gauge invariance with singular support. These are not Gibbs measures, not finite-range, not SU(2), and not Wilson counterexamples. The bounded-density barrier (`E_n >= (a/b) Var` for product references) and bounded-spectrum Gaussian barrier (`E_n >= (m/M) Var`) show any density-comparison witness must be degenerate; Wilson relative to product Haar has density ratio `exp(-12 beta_W L^4)`, which degenerates along the sequence. At zero coupling product Haar is full-support finite-range and gives exact ratio `L_k/n_k = 2^{k/2}/n0 -> infinity` for both loops, so product measures are not counterexamples. A relaxed two-sided-class extremum for the separate tuned-box Wall-I quantity is not an E4 or actual-Wilson result.

## Verification and limits

The checker performs exact rational and rational-interval arithmetic for all constants, constructs the finite consumer hypergraph, verifies acyclicity, enumerates minimal bundles and cuts (`GAP_TARGET`: 7 bundles, 18 cuts, every cut contains `E`; `CLAY`: one 8-leaf bundle, 8 singleton cuts; all-groups: 9 leaves), confirms no E4-to-Clay path, and rejects all tampered constants, deleted leaves, shortcut edges, and cycles. The checks establish finite graph logic and arithmetic only; they do not prove any open actual-Wilson statement and do not independently validate the unrefereed quoted inputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
