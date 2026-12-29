# Bounded Effective Multiplicity Does Not Imply a Fixed Weyl Shell Majorant

## Summary

In the tuned-box trace criterion `X_T = log(1+theta_T) <= c = 1/8192`, the exact finite-box identity reduces the target to `d_B := q_T - log M_eff >= a_* := log(1/delta)`, where `delta=e^c-1`, `q_T=-T log r_1`, and `M_eff = sum_{j>=1}(r_j/r_1)^T` is the effective multiplicity of the leading excited transfer eigenvalue. Writing `G(u)=#{j>=1: 0<u_j<=u}` for the excited Weyl counting function (`u_j=-N log(r_j/r_1)`, `s_N=T/N`), one has the exact Laplace-Stieltjes identity `M_eff = m_1 + s_N integral_0^infinity e^{-s_N u} G(u) du`. A fixed integrable shell majorant `H` (`G_N <= H` for all boxes, `integral e^{-u} H(u) du < infinity`) implies a uniform bound on `M_eff`.

**Main theorem (proved, abstract positive-transfer class).** The converse fails sharply. At the pinned box `s=1` (`N_M=T_M=M`), for every integer `M>=14` there is a finite positive transfer spectrum with vacuum `1`, simple leading excited eigenvalue `r_1=1/2`, and `R_M=2^{M-1}` further eigenvalues equal to `1/4`, such that:

1. `q_T = M log 2 -> infinity` and `M_eff = 3/2` exactly for every `M>=14`.
2. `theta_M = 3*2^{-(M+1)} < c = 1/8192`, so `X_M = log(1+theta_M) < c` for all `M>=14` (uniform strict pass, `X_M -> 0`).
3. `d_B,M = M log 2 - log(3/2)` exceeds `a_*` for all `M>=14` with a divergent margin `d_B,M - a_* -> +infinity`.
4. Every nonnegative `H` that dominates `G_M` for all `M>=14` satisfies
   `integral_0^infinity e^{-u} H(u) du = +infinity`.
   Indeed `G_M` jumps by `R_M=2^{M-1}` at `u=M log 2`, so on `[M log 2, (M+1) log 2)` one has `H >= 2^{M-1}`, and each block contributes at least
   `2^{M-1}(2^{-M}-2^{-(M+1)}) = 1/4`; summing over `M>=14` gives infinity.

Thus uniform bounded effective multiplicity, uniform strict pass with diverging margin, and `q_T -> infinity` do not yield any fixed integrable Weyl shell majorant. In particular, a fixed polynomial or exponential Weyl profile cannot be inferred from a uniform `M_eff` bound.

**Simple-spectrum refinement (proved).** Replace the `R_M` equal eigenvalues by the `R_M` distinct positive eigenvalues defined by `r_j^M = 2^{-2M}(1 + j/2^{2M})`, `j=1,...,R_M`. Then the excited spectrum is simple, `M_eff = 3/2 + 2^{-(M+3)} + 2^{-(2M+2)} in (3/2, 151/100)`, the pass `theta_M = 2^{-M} M_eff < c` and the strict margin `d_B>a_*` persist for all `M>=14`, all excited gaps lie in `(0, M log 2]`, and `G_M = R_M` on `[M log 2,(M+1) log 2)`, so the same block-divergence obstruction holds.

## Logical consequence

For the energy-shell route, the exact relation is one-way:

```
existence of a fixed integrable shell majorant H
        ==> uniform bound on M_eff        (sharp Laplace-Stieltjes majorant bound)
        =/=> existence of a fixed integrable shell majorant H
```

The reverse implication fails even under uniform strict pass with a divergent margin, uniform bounded `M_eff`, and a simple excited spectrum. Consequently, any proof of the tuned-box criterion that uses the energy-shell formulation must either establish a problem-specific shell majorant directly or work with the lossless identity `M_eff = m_1 + s_N integral e^{-s_N u}G(u) du` and the target `d_B>=a_*`; it cannot replace a shell-profile hypothesis by a uniform `M_eff` bound.

## Exact constants and verification

- `c = 1/8192 = 2^{-13}`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `a_* = log(1/delta) = 9.010852311502157306...`.
- Degenerate family: `theta_M = 3*2^{-(M+1)}`, `M_eff = 3/2`, `q_T = M log 2`, `R_M = 2^{M-1}`, `M>=14`.
- Simple family: `M_eff = 3/2 + 2^{-(M+3)} + 2^{-(2M+2)}`, `b_j = 2^{-2M}(1+j/2^{2M})`, `u_j = M log 2 - log(1+j/2^{2M})`.
- Exact rational inequalities: `3/2^{15} < 1/8192`; `3/2^{15} < delta` (lower bracketed by a finite Taylor sum of `e^c-1`), giving `d_B,14 > a_*`; `2^{M-1}(2^{-M}-2^{-(M+1)}) = 1/4`; every assertion is checked in exact `Fraction` arithmetic (641 checks, 0 failures) with negative controls.

## Scope

All statements above are exact theorems for finite positive self-adjoint transfer spectra at a pinned box in the abstract positive-transfer class. They are not statements about the actual 4D SU(2) Wilson lattice gauge theory. The actual-Wilson tuned-box bounds, transfer/spectral estimates, and mass-gap questions remain open. Where this note says "pass" or "criterion", it means the finite-box scalar inequality `X_T <= c` for the specified abstract spectrum, not a Wilson existence or mass-gap result.

## Open directions (with kill tests)

The following directions are offered as concrete targets; each carries a falsifiable kill test and none asserts an actual-Wilson theorem.

1. **Tuned-box shell majorant / effective multiplicity for actual Wilson.** Prove a uniform bound on `M_eff` or a problem-specific integrable shell majorant along a principal tuning sequence, or exhibit an actual-Wilson sequence violating `d_B>=a_*`. *Kill test:* any argument deriving a fixed polynomial/exponential Weyl profile solely from a uniform `M_eff` bound plus strict pass is refuted by the counterexample above; closure requires a genuine Wilson-specific estimate at the unresolved scalar inequality.
2. **All-order plaquette-indexed coherence channels.** At leading order in the coupling, the leakage of cube averages is bounded by orthogonal four-path plaquette channels with incidence `3 n'^2` (base-in-cube) or `5 n'^2` (closed-link). Decide whether an exact orthogonal plaquette-indexed channel factorization persists to finite coupling. *Kill test:* find two cube anchors whose leading active fine plaquettes are disjoint but whose exact leakage functions have nonzero inner product at some finite order in the coupling; this kills exact channel orthogonality. Otherwise prove the factorization with a uniform incidence bound.
3. **Fine-scale ratio witness for averaged winding loops.** For averaged temporal/spatial winding loops along a weak-coupling UV sequence, decide whether a uniform positive lower bound on `E'/Var` holds. *Kill test:* a translation-invariant full-support or finite-range Gibbs law (not a singular support model) satisfying the exact coarse Poincare and variance/coset upper bounds with `E'/Var -> 0`; singular finite-group models do not refute any actual-Wilson statement.
4. **Local reflection-positive separators with spatial coupling or exchange symmetry.** An explicit spatially ultralocal local reflection-positive 4D spin transfer family has trace `X = (2T)^3 log(1+(q-1) r_N^T)` and satisfies the tuned-box criterion iff the physical edge-gap parameter `gamma_N` (with `r_N=1-gamma_N/N`) diverges; it fails permutation/exchange symmetry. *Kill test:* construct an explicit local reflection-positive 4D family with permutation/exchange symmetry (or genuine spatial coupling), a uniform positive physical edge gap, and tuned-box failure; or prove that exchange symmetry plus a uniform physical gap implies the criterion.
5. **Sharp sign-character rates in `BP_loc` bounds.** For a compact connected group and class function, the class-layer rate `1-m^2 Lambda(g)^2 rho_K(g,m)` gives a quotient between `1-m^2` and `1-m^4`. Decide the exact optimal quotient for the SU(2) fundamental/adjoint classes. *Kill test:* an explicit legal `(g,m,K)` with exact rational certificate attaining or separating the candidate constant; zero-coupling or finite-group data alone may not be promoted to positive-coupling Wilson margins.
6. **External full-claim kernel replay.** An external repository claiming a Yang-Mills mass gap from finite tori (`anaxia-research/4Y-M`, commit `6cc48089cedaf719cde2911d0058bbf42b922460`, MIT repository; paper DOI `10.20944/preprints202611.1282.v5`, CC-BY-4.0 v4 registered) leaves an orbit bound and a coupling strip beyond `beta=0.3626` unproved in its own README. *Kill test:* any `sorry`, `axiom`, unmet hypothesis in a headline theorem, or unproved orbit bound kills an unconditional claim; the package may then be cited only as a conditional reduction. No unverified material is used as support here.

## Credits

Internal programme results used read-only: the energy-shell duality and fixed-profile obstruction for the tuned-box criterion; the pinned tuned-box multiplicity identity; the local reflection-positive separator and product-exponential comparison; the leading-order cross-correlation counterexample to cut-path factorization; the first-order plaquette-channel coherence bound; the fine-scale ratio-witness obstruction; the audited class-layer `BP_loc` constants; and the external-synthesis credit register. External items named above are cited with repository/DOI and licence; no unlicensed material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
