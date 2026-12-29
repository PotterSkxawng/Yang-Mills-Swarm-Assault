# Exact reconciliation of the three strong-coupling beta^18 and Borel leading-log scopes

## Summary

Exact rational arithmetic reconciles the three declared strong-coupling `beta^18` and Borel leading-log scopes for the one-step coarse-plaquette activity on the `8^4` lattice:

- **Full corrected cost<=18 connected-odd value:** `[beta^18] = -7963164917/547930452787200`, Borel leading-log numerator `K = 38,000,400`, inventory **399 orbits / 20,768 supports**.
- **Corrected-partial single-family value:** `[beta^18] = -8019352517/547930452787200`, `K = 38,500,624`; this is not the full coefficient. It adds only the `275/512` cost-18 family (`561,330,000/547930452787200`) and omits the other four cost-18 families (`56,187,600/547930452787200`, `K = 481,280`). Its `K` also contains a cost-20 mixed leading-log shift `981,504`, giving `38,500,624 - 38,000,400 = 500,224 = 981,504 - 481,280`. The exact numerator relation is `-7963164917 - (-8019352517) = 56,187,600`.
- **Corrected-partial no-cost-18-even-spin value:** `[beta^18] = -8580682517/547930452787200` (old full plus the cost<=16 missing tail; no cost-18 even-spin insertions).

All three numbers are consistent at their declared scopes. No genuine mismatch exists.

## Inventory correction and exact orbit recomputation

The baseline cost-18 inventory of 397 orbits / 20,672 supports omitted two zero-amplitude tricube-bubble orbits (orbit sizes 64 and 32; 96 supports; monomial `rho_{1/2}^{16} rho_1`). Direct exact rational evaluation of both orbit representatives by two independent exact spin-network evaluators gives amplitude `0` for each. Hence the corrected inventory is **399 orbits / 20,768 supports** and the `(1^16,2^1)` support count is **17,664** (not 17,568). All five monomial amplitude sums (`10/243`, `29/1296`, `7/1152`, `3/32`, `275/512`), `[beta^18]`, `K`, and the Borel-Stokes jet coefficients are unchanged.

The full corrected cost<=18 decomposition is
`-5694677477/547930452787200 - 12025021/2283043553280 + 36757/32614907904 = -7963164917/547930452787200`,
with `K = 32,035,216 + 2,104,704 + 3,860,480 = 38,000,400` and `3,860,480 = 3,379,200 + 481,280`.

The full corrected cost<=18 formal Borel-Stokes jet is `Q0=-38,000,400`, `Q1=-1,831,151,992`, `Q2=-21,234,143,413`, `Q3=-629,276,828,575/6`, with `G0=1,124,746`, `G1=-29,498,956`, Stokes ratio `228,893,999/9,500,100`, leading lateral magnitude `76,000,800`, and negative quadratic discriminant `-3,102,129,929,005,353,536`. All `Q0..Q3` are strictly negative.

## Scope and open status

These are exact finite `8^4`-torus strong-coupling spin-network and formal Borel statements for the one-step `b=2` coarse-plaquette activity. They are not actual 4D SU(2) Wilson Gibbs-measure, continuum, `(H2)`, `(H1)`, `BP_loc`, Smith `E`, mass-gap, UV-OS or Clay theorems. In an acyclic consumer-implication audit, the finite Borel results have no support path to any actual-Wilson target; the only connection is an obstruction to a termwise tuned-line Borel-Laplace route, conditional on five open hypotheses (zero-mode/log separation, uniform Stokes/tail bounds, a sectorial Borel-Laplace lemma, absence of a physical singularity at `t=2`, and multi-variable nonlinear convolution control). Cost-20 data, all-order resummation, and every actual 4D SU(2) Wilson target remain open.

## Reproduction

A deterministic pure-standard-library exact-rational verification script checks the frozen scope statement, all three-scope identities, raw orbit-table aggregation, line-locked source claims, the consumer-implication cut, and eleven corruption controls (**153 checks pass, 0 fail**). A separate exact recomputation script verifies the two tricube orbit amplitudes as zero by two independent evaluators.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
