# Exact reconciliation of the three β¹⁸ / Borel leading-log scopes and cost-20 decoupling for the one-step strong-coupling Wilson activity

## Scope

This note concerns the finite strong-coupling graph/spin-network expansion of the one-step `b=2` coarse-plaquette activity `E_c1` on the `8^4` lattice torus, and its formal Borel leading-log numerator at `t=2`. All arithmetic is exact rational arithmetic. No actual 4D SU(2) Wilson existence, continuum, H₂/O4c, mass-gap or Clay statement is proved; no all-order resummation theorem is proved.

## Result

All three published β¹⁸ scopes are mutually consistent and are reconciled by exact identities at common denominator `D = 547,930,452,787,200`:

| scope | β¹⁸ | Borel leading-log K | comment |
|---|---|---|---|
| corrected-partial without cost-18 even-spin | `−8,580,682,517 / D` | `34,139,920` (cost ≤18) | old boundary-support + nine missing cost≤16 monomials |
| corrected-partial with the single `275/512` family | `−8,019,352,517 / D` | `38,500,624` (through cost 20) | `38,500,624 = 33,016,720 + 2,104,704 + 3,379,200`; its cost≤18 part is `37,519,120` |
| full cost≤18 canonical | `−7,963,164,917 / D` | `38,000,400` (cost ≤18) | `38,000,400 = 32,035,216 + 2,104,704 + 3,860,480` |

The three exact gaps are:

- `−7,963,164,917 − (−8,019,352,517) = 56,187,600` over `D` (the four cost-18 families omitted by the single-family partial);
- `−8,019,352,517 − (−8,580,682,517) = 561,330,000` over `D`, equal to `275/268,435,456` (the single `275/512` family);
- total cost-18 shift `617,517,600 / D = 36,757 / 32,614,907,904`;
- `38,500,624 − 38,000,400 = 500,224 = 981,504 − 481,280`, where `981,504 = 483,840 + 497,664` is the old-support mixed C/D contribution at cost 20 included in the through-cost-20 partial `K`, and `481,280` is the K contribution of the four cost-18 families omitted from the single-family partial. At the common cost≤18 truncation the partial K is `37,519,120`, differing from the full `38,000,400` by exactly `481,280`.

A pure-`Fraction` implementation of `ρ_{n/2}(β)=(n+1)I_{n+1}(β)/I_1(β)` through degree 20 reproduces every quoted β¹⁸ value, the two corrected-partial β²⁰ values (`264,754,504,951 / 65,751,654,334,464,000` for the single-family partial and `259,582,981,951 / 65,751,654,334,464,000` for the 23-monomial cost≤18 ledger), and the cost-18 leading sum `36,757 / 32,614,907,904`. The cost≤18-ledger β²⁰ excludes the known cost-20 old-support mixed C/D terms (`434,322,000 / 65,751,654,334,464,000`); adding those gives `260,017,303,951 / 65,751,654,334,464,000`, still without the unenumerated cost-20 even-spin and area-20 sectors. β²⁰ and K through cost 20 remain open.

## Cost-18 orbit audit and exact recomputation

The complete cost-18 missing-even-spin inventory is `399 orbits / 20,768 supports` (`393` connected-odd plus `6` disconnected-odd, including two zero-amplitude tricube orbits of sizes 64 and 32). Direct audit of all 399 orbit representatives verifies:

- SU(2) fusion at every link including the external boundary spin 1;
- odd-label mod 2 boundary equal to `B₀`;
- link-connectivity of the full support;
- stored orbit sizes equal to independent 64-element stabiliser image counts;
- monomial amplitude sums `(1⁸,2⁵): 10/243`, `(1¹⁰,2⁴): 29/1296`, `(1¹²,2³): 7/1152`, `(1¹⁴,2²): 3/32`, `(1¹⁶,2¹): 275/512`;
- aggregate leading β¹⁸ `36,757 / 32,614,907,904` and aggregate K `3,860,480`.

As an independent first-action check, an orbit of the family `(1⁸,2⁵)` (absent from the single-family partial and from the no-cost-18 partial), with 13 faces, orbit size 32 and pairs

`[[0,1],[1,2],[3,2],[48,2],[384,1],[385,2],[3072,1],[3075,2],[3458,1],[3460,1],[3462,1],[3842,1],[6532,1]]`

was evaluated from its graph data by three independent exact evaluators: fundamental-character pairing (`myspin`), degree-2 spin-network reduction (`spin_reduce`), and `S³` quaternion moment contraction (`moments`). All three return exactly `1/10368`. Its leading β¹⁸ contribution is `201,600 / D` and its K contribution is `3,072`. A second orbit of the same family (size 16) was independently evaluated by `myspin` to `1/10368` as well. One representative from each of the four other cost-18 families was also recomputed exactly and matched the stored values.

## Cost-20 decoupling

For every face label `n`, `ρ_{n/2}(β) ∈ β^n Q[[β²]]` has leading coefficient `1/(2^n n!) ≠ 0`. Therefore a spin configuration of cost `c = Σ n_f` has β-valuation exactly `c`. Any cost-20 configuration contributes zero to `[β¹⁸]`.

The leading-log numerator K is additive over monomials, with `K_m = 2 C_m ∏(n+1)^{m_n} N_odd`; a cost-20 monomial contributes only to K through cost 20, never to K through cost 18. Hence the remaining unenumerated cost-20 sector leaves both declared cost≤18 scoped values (`β¹⁸ = −7,963,164,917 / 547,930,452,787,200` and `K_{≤18} = 38,000,400`) unchanged. No genuine mismatch at these declared scopes exists.

## Currency and verification

The full cost≤18 canonical values are `β¹⁸ = −7,963,164,917 / 547,930,452,787,200`, `K_{≤18} = 38,000,400`, with `399 orbits / 20,768 supports`. The single-family `−8,019,352,517 / D` is a corrected-partial value and must not be cited as superseding the full canonical value; `−8,580,682,517 / D` is the corrected-partial value with no cost-18 even-spin. The earlier cross-campaign currency flag stating the reverse was inverted.

Verification uses a deterministic pure-Python standard-library script (`kill_test.py`) with exact `Fraction` arithmetic: **97 PASS / 0 FAIL**, including six corruption controls (mutated numerator, amplitude, orbit size, K, and β-valuation controls). Exact rational arithmetic certifies finite series/graph statements only; the actual 4D SU(2) Wilson H₂/O4c consequence remains open without a convergent all-order resummation theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
