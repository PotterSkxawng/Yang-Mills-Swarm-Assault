# Constructive Osterwalder-Schrader route to 4D SU(2) Wilson theory: finite-lattice plaquette erratum, analyticity scope correction, and open terminal estimate

## Summary

This report line-audits the constructive Osterwalder-Schrader (OS)/AQFT proof chain for four-dimensional SU(2) Wilson lattice gauge theory. The chain's surviving content is a reduction to one open terminal lemma, the **Uniform Continuum Estimate (UCE)**: uniform UV-OS tightness along cutoffs with lattice spacing `a(beta)->0`, together with a volume-uniform positive physical mass gap `a(beta)^{-1} m_Lambda(beta) >= m_* > 0`, clustering of the limit, and nontriviality. Every other node is either proved or obstructed in a named model class. The audit corrects two inherited claims with exact arithmetic.

1. **Finite-lattice plaquette erratum (exact counterexample).** The inherited chain claimed that character orthogonality makes `<tr U_p> = t_{1/2}(beta)` and `Var(tr U_p) = 1 + t_1(beta) - t_{1/2}(beta)^2` exact on any finite lattice. This is false for the interacting lattice measure; those are single-plaquette-model identities. On the actual 4D SU(2) Wilson periodic lattice with `L=2` (16 sites, 64 links, 96 plaquettes, weight `exp((beta/2) sum_p tr U_p)`), the exact strong-coupling expansion is

   `<tr U_p> = beta/2 - (5/384) beta^3 + O(beta^5) = t_{1/2}(beta) + beta^3/128 + O(beta^5)`,

   whereas `t_{1/2}(beta) = 2 I_2(beta)/I_1(beta) = beta/2 - beta^3/48 + beta^5/768 + O(beta^7)`. The `beta^3` coefficients `-5/384` and `-1/48` differ by the exact nonzero constant `1/128`. The correction is the unique 2x2 coordinate-torus cluster through the plaquette, whose exact SU(2) surface integral is `1/16`, contributing `(1/2)^3 (1/16) = 1/128`. An independent exact character-series computation on the 2x2 torus gives `<tr U_p> = beta/2 - (5/384) beta^3 - (1/1536) beta^5 + ...`, matching the cluster decomposition `-1/48 + 1/128 = -5/384` at order `beta^3`.
2. **Strong-coupling analyticity scope correction.** The normalized SU(2) single-plaquette coefficients `t_j(beta) = (2j+1) I_{2j+1}(beta)/I_1(beta)` are meromorphic with nearest poles at `beta = +/- i j_{1,1}`, where `3.8317059 < j_{1,1} < 3.8317060` is certified by exact rational enclosures. Hence the Taylor series of `t_j` at `beta=0` has radius `j_{1,1} < 4`. This does **not** prove that every Taylor, strong-coupling or Mayer expansion of the full lattice free energy or observables converges only for `|beta| < j_{1,1}`: finite-lattice `Z_Lambda(beta)` is entire in `beta` and the branch points of `log Z_Lambda` are complex zeros of `Z_Lambda`, not zeros of `I_1`. The no-go is valid only for closures that analytically continue the single-plaquette coefficients `t_j(beta)` from `beta=0` to the continuum window `beta -> infinity`.
3. **Exact closed-surface evaluations.** For SU(2) fundamental characters, the 2x2 torus surface and the boundary of an elementary 3-cube both evaluate to `1/16` (corner-loop model `2^{V-E}`: torus `2^{4-8}`, cube `2^{8-12}`). Connected cumulant coefficients are `1/128` for the 4-cycle at order `beta^3`, `1/512` for one elementary cube at order `beta^5`, and `4/512 = 1/128` for the four elementary 3-cubes containing a fixed plaquette on tori of side `L>=3`.

**Scope.** The new results are exact statements about the actual finite-lattice 4D SU(2) Wilson model at small coupling (strong-coupling coefficients) and exact finite-group integrals, plus a scope correction to a proof claim. They do not prove actual 4D SU(2) Wilson existence, uniqueness of the infinite-volume limit, or a mass gap. UCE and the Clay problem remain open.

## 1. Corrected finite-lattice plaquette expansion

On the single plaquette (`U` Haar), with character expansion `exp(beta P) = sum_j c_j(beta) chi_j(U)`, `P = (1/2) tr U`, `chi_{1/2}=tr U`, `c_j(beta)=2(2j+1) I_{2j+1}(beta)/beta`, orthogonality gives `<tr U> = c_{1/2}/c_0 = t_{1/2}(beta)`. Exact rational power-series division gives `t_{1/2}(beta)=beta/2-beta^3/48+beta^5/768-beta^7/11520+...`, `t_1(beta)=3I_3/I_1=beta^2/8-beta^4/128+...`, and `Var(tr U)=1-beta^2/8+5beta^4/384+...` in the single-plaquette model.

On the interacting lattice, write `S = sum_q P_q`, `P_q = chi_q/2`, and expand the connected cumulants:

`<chi_p>_beta = sum_{n>=0} (beta^n/n!) sum_{q_1,...,q_n} kappa(chi_p, P_{q_1}, ..., P_{q_n})`.

Two elementary facts control the order-3 term:

- If two plaquettes `p,q` share exactly one link, then `chi_p = tr(U A)` and `chi_q = tr(U^{-1} B)` with `U,A,B` independent Haar elements; conditioning on `U` shows `chi_p` and `chi_q` are independent random variables. All mixed cumulants vanish.
- On the 4D `L=2` torus, each link lies in 6 plaquettes; each plaquette has exactly 2 other plaquettes sharing two links with it (its same-plane neighbours in the 2x2 coordinate torus), 16 sharing one link, and 77 sharing none. Exact enumeration of order-3 support triples whose link multiplicities are all even and at least 2 yields only: the single-plaquette term `-1/48`, the unique closed 4-face 2x2 torus through `p`, and pair terms sharing two links. The latter sum to zero at order `beta^3`, as shown by the exact character series below.

For the 2x2 torus in a coordinate plane (4 faces, 8 links, 4 vertices), each closed surface with all faces in representation `j` evaluates to `d_j^{V-E}=d_j^{-4}` (`d_j=2j+1`), so

`Z = sum_j (c_j/d_j)^4`,

`N = sum_j c_j [ c_{j+1/2}^3 / d_{j+1/2}^4 + c_{j-1/2}^3 / d_{j-1/2}^4 ]`, `<tr U_p> = N/Z`.

Exact rational series to order `beta^14` give `Z=1+beta^2/2+...`, `N=beta/2 + 91 beta^3/384 + ...`, hence

`<tr U_p>_{2x2} = beta/2 - (5/384) beta^3 - (1/1536) beta^5 + ...`,

and `<tr U_p>_{2x2} - t_{1/2}(beta) = (1/128) beta^3 - (1/512) beta^5 + ...`.

The exact surface integral for the closed 4-cycle is computed independently by the corner-loop model: integrating each link gives `(1/2) delta delta` identifications of face corners at each vertex, yielding `2^{V-E}`. The 2x2 torus gives `2^{4-8}=1/16`; the elementary 3-cube boundary sphere gives `2^{8-12}=1/16` (verified in all consistent orientations). The 4-cycle cumulant contributes `(1/2)^3 (1/16) = 1/128`. On the actual 4D `L=2` torus this unique 4-cycle is the only order-3 closed support through `p`; the one-link neighbours are independent, and the two-link pair contribution is zero as in the exact 2x2 character series. Therefore

**Theorem.** On the actual 4D SU(2) Wilson periodic `L=2` torus, `<tr U_p> = beta/2 - (5/384) beta^3 + O(beta^5) = t_{1/2}(beta) + beta^3/128 + O(beta^5)`. Hence `<W_{1x1}>_beta = t_{1/2}(beta)` is false on finite 4D SU(2) Wilson lattices; the exact statement holds only in the single-plaquette model. The companion single-plaquette variance formula is likewise not an identity of the interacting finite-lattice measure.

For `L>=3`, exact-cover enumeration of closed cycles through a fixed plaquette of weight at most 6 finds exactly the four elementary 3-cube boundaries (6 faces each); no shorter closed cycle exists. Each cube gives `(1/2)^5 (1/16) = 1/512` at order `beta^5`, so the four cubes containing `p` give a nonzero omitted connected contribution `4/512 = 1/128` (the complete `beta^5` coefficient is not claimed here).

## 2. Corrected analyticity statement

`I_1` has the Hadamard product `I_1(z) = (z/2) prod_{n>=1}(1+z^2/j_{1,n}^2)`, where `j_{1,n}` are the positive zeros of `J_1`; these are simple and purely imaginary. `I_2` has no common zero with `I_1`, so every `t_j(beta) = (2j+1) I_{2j+1}(beta)/I_1(beta)` has genuine poles at `+/- i j_{1,1}`. Exact rational alternating-series enclosures give `J_1(3.8317059)>0` and `J_1(3.8317060)<0`, hence `3.8317059 < j_{1,1} < 3.8317060 < 4`, and the Taylor series of `t_j` at `0` has radius exactly `j_{1,1}`.

What is **not** proved is the stronger claim that every Taylor, strong-coupling or Mayer expansion in `beta` around `0` for the full lattice converges only in `|beta| < j_{1,1}`. For a finite lattice, `Z_Lambda(beta) = integral exp((beta/2) sum_p tr U_p) dU` is entire; `log Z_Lambda` has branch points at complex zeros of `Z_Lambda`, whose moduli are not controlled by zeros of `I_1`. Linked-cluster convergence is governed by polymer and complex-zero bounds independent of the `t_j` poles. Thus the inherited analyticity obstruction is valid only for the closure that analytically continues the single-plaquette coefficients `t_j(beta)`; general full-lattice `beta`-expansions require their own convergence analysis.

## 3. Status of the OS/AQFT chain

- L0 finite-lattice reflection positivity: standard Osterwalder-Seiler theorem for compact groups and positive-definite single-plaquette weights (inherited).
- L1 OS Hilbert space, transfer matrix, finite-lattice gap `m_Lambda(beta) = -log(lambda_1/lambda_0) > 0` at every finite `beta` (inherited).
- L2 single-plaquette character data: exact as single-plaquette coefficients (corrected as above).
- L3 strong-coupling infinite-volume OS theorem: standard convergent polymer expansion for sufficiently small `beta` (blueprint, no quantitative threshold used).
- L4 single-plaquette exponential exact-RG closure: exact model-class no-go for every finite coupling number `N`; leading mismatch `-mu_{N+1} != 0`, `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000` (re-verified exactly).
- L5 Gaussian/free-Maxwell closure: reflection-positive 4D lattice free Maxwell has exact finite-torus photon gap `omega_L = 2 asinh(sin(pi/L)) -> 0`; Gaussianization cannot supply a mass gap (model-class no-go).
- L6 single-plaquette analytic continuation from `beta=0`: scope-corrected above.
- L7 **Uniform Continuum Estimate (open terminal lemma).** There exist `beta_0 < infinity`, `m_* > 0`, uniform bounds `C` and a sequence `beta_k -> infinity` with `a(beta_k) -> 0` such that: (1) smeared cutoff Schwinger functions of gauge-invariant Wilson-loop observables are uniformly bounded and converge subsequentially to nonzero functions satisfying OS axioms (E0)-(E3); (2) uniformly in spatial volume `L` in the zero-center-flux gauge-invariant sector, `a(beta)^{-1} m_Lambda(beta) >= m_* > 0` for `beta >= beta_0`, and the limit satisfies exponential clustering with rate at least `m_*` and a unique translation-invariant vacuum; (3) the limit is nontrivial and satisfies the 4D SU(2) gauge-invariant Wightman axioms.

The reduction `L0-L3 + UCE => nontrivial 4D SU(2) Wightman QFT with mass gap >= m_*` survives unchanged. Without UCE no actual 4D SU(2) continuum existence or mass-gap theorem is obtained; the Clay problem remains open.

## 4. Reproducibility

The companion `public_checks.py` (pure Python 3 standard library, exact `fractions.Fraction`, deterministic, no file or network reads) verifies 31 statements: inherited single-plaquette constants, certified `j_{1,1}` bracket, `mu_1..mu_4`, `kappa(1/16,1)=675/3619`, mixed kernel `1/8`; exact 2x2 torus series and deviation `+beta^3/128`; exact surface integrals `1/16` for the 2x2 torus and 3-cube boundary; cluster constants `1/128`, `1/512`; combinatorial counts on the 4D `L=2` torus (96 plaquettes, 6 plaquettes per link, 2 two-link neighbours, unique weight-4 cycle through a plaquette, 24 weight-4 cycles total, order-3 support classification); and the `L=3,4` cube-cycle enumeration. Running it yields `TOTAL PASS=31 FAIL=0`; the companion log also records a clean rerun of the inherited certificate (`TOTAL PASS=41 FAIL=0`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
