# Exact reconciliation of the three cost-18 strong-coupling `beta18` / Borel leading-log ledgers on the finite `8^4` torus

## Scope and result

This note reconciles three values of the strong-coupling coefficient `[beta^18]` and the cumulative Borel leading-log numerator `K` that circulate for the one-step `b=2` coarse-plaquette activity `E_c1` of the finite `8^4` lattice spin-network expansion. All results are exact rational identities and computer-assisted finite-enumeration audits at finite-lattice formal-series scope. **They do not prove or refute any actual 4D SU(2) Wilson continuum, mass-gap, `(H2)`, `(H1)`, `BP_loc`, UV-OS or Clay-level statement; all such targets remain OPEN.** In particular, finite-order series data do not reach an actual-Wilson H2/Borel consequence without a convergent all-order resummation theorem.

## Three reconciled scopes

Let `D = 547,930,452,787,200 = 2^28 * 2,041,200 = 2^32 * 127,575`.

| Scope | `beta18` | `K` (leading-log numerator) | Inventory |
|---|---:|---:|---|
| Full canonical corrected connected-odd cost<=18 | `-7,963,164,917 / D` | `38,000,400` | 399 orbits / 20,768 supports |
| Corrected-partial single-`275/512`-family ledger | `-8,019,352,517 / D` | `38,500,624` (through-cost-20 partial) | single cost-18 family |
| Corrected-partial ledger with no cost-18 even-spin insertions | `-8,580,682,517 / D` | `34,139,920` | old-support + cost<=16 missing only |

Exact identities:
- `-8,580,682,517 + 561,330,000 = -8,019,352,517`;
- `-8,019,352,517 + 56,187,600 = -7,963,164,917`;
- numerator difference `-7,963,164,917 - (-8,019,352,517) = 56,187,600`;
- `K`: `32,035,216 + 2,104,704 + 3,860,480 = 38,000,400`;
- cost-18 contribution `3,860,480 = 3,379,200` (the `275/512` family) `+ 481,280` (the other four families);
- single-family ledger `38,500,624 = 33,016,720 + 2,104,704 + 3,379,200`, where `33,016,720 = 32,035,216 + 981,504` contains a known cost-20 mixed C/D leading-log base `981,504`;
- `38,500,624 - 38,000,400 = 500,224 = 981,504 - 481,280`.

The full canonical values are therefore `beta18 = -7,963,164,917 / 547,930,452,787,200` and `K = 38,000,400`; the single-family ledger is a corrected-partial, through-cost-20 partial object, not a superseding full cost<=18 value.

## Cost-18 inventory and exact-zero tricube orbits

The complete cost-18 connected-odd inventory is **399 orbits / 20,768 supports**: 393 connected-odd orbits (20,528 supports), 4 disconnected cube-bridge orbits (144 supports), and 2 tricube-bubble orbits (sizes 64 and 32; 96 supports; monomial `((1,16),(2,1))`). Both tricube orbits have exact amplitude `0`, recomputed from face pairs by two independent evaluators (degree-2 link reduction and direct quaternion-moment contraction), so every monomial sum and every `beta18`/`K` constant is unchanged relative to the earlier 397-orbit / 20,672-support count. Exact monomial sums and supports are:

- `rho_{1/2}^8 rho_1^5`: `10/243`, 448 supports, 13 orbits;
- `rho_{1/2}^{10} rho_1^4`: `29/1296`, 240 supports, 6 orbits;
- `rho_{1/2}^{12} rho_1^3`: `7/1152`, 112 supports, 6 orbits;
- `rho_{1/2}^{14} rho_1^2`: `3/32`, 2,304 supports, 44 orbits;
- `rho_{1/2}^{16} rho_1`: `275/512`, 17,664 supports, 330 orbits.

The five leading `[beta^18]` contributions sum to `36,757 / 32,614,907,904 = 617,517,600 / D`; the four non-`275/512` families contribute `56,187,600 / D`; the `275/512` family contributes `561,330,000 / D = 275 / 2^28`. The cost-18 leading-log `K` contributions are `40,960; 37,120; 16,128; 387,072; 3,379,200`, summing to `3,860,480`.

## Cost-grading and the remaining cost-20 sector

From the exact Bessel-ratio expansion `rho_{n/2}(beta) = (n+1) I_{n+1}(beta)/I_1(beta) = beta^n/(2^n n!) + O(beta^{n+2})`, every monomial of activity cost `c = sum n_i k_i` has vanishing coefficients below degree `c` and lowest degree exactly `c`. Consequently any cost-20/higher monomial has:
- exact zero contribution to `[beta^18]` and to all lower powers;
- exact zero contribution to the cumulative cost<=18 leading-log numerator `K_{<=18} = 38,000,400`;
- only higher-scope contributions: `Delta[beta^20] = sum_{m in R} C_m prod_i 1/(2^{n_i} n_i!)^{k_i}` and `Delta K_{<=20} = 2 sum_{m in R} C_m prod_i (n_i+1)^{k_i} N_odd(m)` for the residual set `R` of cost-20 monomials.

Thus the remaining cost-20 sector (including area-20 all-half `A20` and cost-20 even-spin insertions) cannot alter any declared `beta18` scope or `K <= 18`; full cost-20 / `A20` / physical `beta20` / `K <= 20` remain OPEN. The earlier `[beta^20] = 259,582,981,951 / 65,751,654,334,464,000` is the 23-monomial cost<=18 truncated-ledger coefficient, not a full cost-20 value; the corrected-partial `[beta^20] = 264,754,504,951 / 65,751,654,334,464,000` includes known cost-20 mixed C/D terms (`5,171,523,000 / D20` difference, `D20 = 120 D`).

## Kill-test outcome and errata

No genuine mismatch exists at any declared scope. The remaining cost-18 sector consists exactly of two zero-amplitude orbits, and the remaining cost-20 sector has beta-degree 20 and leaves the declared `beta18` and `K<=18` values unchanged. The single-family ledger and the no-cost-18 corrected-partial ledger remain valid at their own declared partial scopes.

Errata adopted:
- The earlier inverted cross-campaign currency note stating that the single-family corrected-partial value supersedes the full canonical cost<=18 value has been deleted and replaced by the corrected canonical statement.
- Inventory count `397 orbits / 20,672 supports` (and `17,568` supports for `(1^16,2^1)`) is superseded by `399 orbits / 20,768 supports` (and `17,664` supports); all constants unchanged.
- A display typo in a corrected-partial source prints `41081 / 2^18`; the correct identity is `-3,455,397,773 / 136,982,613,196,800 + 41081 / 2^32 = -8,580,682,517 / D`, with no value change.
- The phrase "full `beta20`" attached to the 23-monomial truncated-ledger value is a mislabel; cost-20/A20 remains open.
- Misleading consumer statements that treat the corrected-partial single-family ledger as superseding the full canonical value are flagged for correction.

## All-order resummation verdict

Finite-order Borel-Stokes data are consistent with a nearest Borel singularity at `t = 2 < c_* = 3 pi^2 / 11`, a nonzero lateral ambiguity `2 i Q0 e^{-2 beta}` with `2|Q0| = 76,000,800`, and flat-function non-uniqueness. They do not by themselves determine an actual-Wilson H2/Borel statement. The minimal missing lemma is: a convergent all-order lateral/median Borel-resummation theorem for the actual 4D SU(2) Wilson beta function, uniformly controlling the `t = 2` singularity and Stokes data in the thermodynamic/continuum limit, together with a proof identifying the finite one-step coarse-plaquette activity with the actual Wilson beta function. Without it no actual-Wilson H2/O4c consequence may be claimed.

## Verification

All constants and identities above were checked in exact rational arithmetic from pinned input tables (frozen opening ledger sha256 `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`), with independent clean-room spin-network evaluators, full 399-orbit amplitude replays, exact truncated Bessel-ratio series through `beta^20`, corruption controls rejecting perturbed numerators/K values/orbit counts, and a Lean 4 kernel core of axiom-free integer identity theorems (36 theorems, no `sorry` or `native_decide`). All primary verification logs end `FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
