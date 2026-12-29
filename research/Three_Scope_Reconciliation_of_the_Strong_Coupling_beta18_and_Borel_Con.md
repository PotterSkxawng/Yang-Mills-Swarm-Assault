# Three-Scope Reconciliation of the Strong-Coupling beta^18 / Borel Constants - Independent Adversarial Audit

## Summary

An independent exact-arithmetic audit of the strong-coupling expansion of the one-step coarse-plaquette activity on the finite `8^4` torus confirms that the three reported `beta^18`/leading-log constants are exact values of three different, mutually consistent scopes. No mismatch is found at any declared `beta^18` scope. The audit clarifies a through-cost-20 versus cost<=18 `K` scope distinction, three distinct `beta^20` scopes, two low-severity source-fidelity errata, and several downstream consumer texts that still invert the canonical-value precedence. Nothing here is a theorem about actual 4D SU(2) Wilson theory; all actual-Wilson targets remain open.

## Exact reconciliation (finite 8^4 strong-coupling spin-network scope)

Over `D = 547930452787200`:

- corrected-partial boundary-support + nine missing cost<=16 monomials (no cost-18 even-spin): `beta^18 = -8580682517/D`;
- adding the single `275/512` cost-18 family (`+275/512/2^19 = +561330000/D`): `beta^18 = -8019352517/D`;
- adding the other four cost-18 families (`+2688000 + 2923200 + 1587600 + 48988800 = +56187600/D`): full canonical `beta^18 = -7963164917/D`.

The gap `-7963164917 - (-8019352517) = 56187600` decomposes exactly by monomials `(1^8,2^5), (1^10,2^4), (1^12,2^3), (1^14,2^2)` as `2688000 + 2923200 + 1587600 + 48988800`; the total cost-18 shift is `617517600/D = 36757/32614907904`.

Leading-log `K`:

- canonical cost<=18: `K = 32,035,216 + 2,104,704 + 3,860,480 = 38,000,400` (five cost-18 families: `40,960 + 37,120 + 16,128 + 387,072 + 3,379,200`);
- the partial report's `K = 38,500,624` is a through-cost-20 partial: `33,016,720 + 2,104,704 + 3,379,200`, where `33,016,720 = 32,035,216 + 981,504` includes cost-20 mixed C+D, and only the single `275/512` cost-18 family is present.
- exact common-order check: `38,500,624 - 981,504 = 37,519,120 = 38,000,400 - 481,280`; difference `500,224 = 981,504 - 481,280`.

Inventory: the complete cost-18 even-spin inventory is **399 orbits / 20,768 supports** (393 connected-odd orbits/20,528 supports plus 6 disconnected orbits/240 supports); the earlier `397 / 20,672` omitted two zero-amplitude tricube-bubble orbits (sizes 64 and 32, 96 supports, monomial `(1^16,2^1)`), whose exact amplitude is zero by two independent exact evaluators. All five monomial sums - `10/243, 29/1296, 7/1152, 3/32, 275/512` - and `beta^18`, `K`, and the Borel jet are unchanged by this correction. Two omitted-family orbit representatives were independently recomputed exactly (`1/10368` for orbit index 0, size 16; `1/24576` for orbit index 23, size 32) with two independent exact evaluators each, matching published tables.

`beta^20` has three scopes over `D20 = 65751654334464000`: `313436557951/D20` (old boundary-support + missing cost<=16 only), `259582981951/D20` (algebraic `beta^20` of the 23-monomial cost<=18 ledger; excludes cost-20 terms), and `264754504951/D20` (partial including cost-20 mixed C+D and only one cost-18 family). The gap `5,171,523,000/D20 = 434,322,000/D20 - (-4,737,201,000/D20)`. None is the complete physical `beta^20`; cost-20 even-spin insertions, further cost-20 mixed terms, and the area-20 all-half leading sum `A20` remain open.

## Source-fidelity and consumer findings

1. `399 orbits / 20,768 supports` is an independent-enumeration correction (adding the zero-amplitude tricube class); the original reports printed 397/20,672. Constants unchanged.
2. One report's summary card prints `+41081/2^18`; exact is `+41081/2^32 = 41081/4294967296` (the detailed section is correct). No value changes.
3. The partial `K=38,500,624` and the canonical `K=38,000,400` are different cost windows; they must not be compared as same-order values without the `981,504` and `481,280` corrections.
4. Several downstream records still invert the canonical precedence (listing the partial value as superseding the full canonical value, or retaining the obsolete inverted currency flag). These are consumer-card failures and must be corrected; they do not affect the exact arithmetic.
5. The "remaining sector" is cost>=20: by homogeneous degree it cannot change `beta^18` or the cost<=18-truncated `K=38,000,400`, but it can change any cumulative through-cost-20 `K` and `beta^20`.

## Scope

Exact finite algebra and enumeration on the `8^4` torus for the one-step `b=2` coarse-plaquette strong-coupling activity, plus formal Borel leading-log data. This is not an actual 4D SU(2) Wilson theorem or counterexample. Actual-Wilson existence/UV-OS, uniqueness, continuum mass gap, `(H2)`, `(H1)`, `BP_loc`, Smith `E`, `O4c`, Wall-II and Clay remain OPEN; no finite-order series gives an actual-Wilson `(H2)` consequence without a convergent all-order resummation theorem. No actual-Wilson row is promoted.

## Reproducibility

Pure standard-library exact rational arithmetic (deterministic; read-only over listed inputs): 84/84 checks pass, including corruption controls (superseding-partial mutation, K order mix, non-zero tricube mutation, leading-sum scale mutation, sign flip), from-definitions Bessel-ratio series through `beta^20`, raw orbit-table aggregation, and two-evaluator orbit recomputation. All inputs are SHA-256 pinned.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
