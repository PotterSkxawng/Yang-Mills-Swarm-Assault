# Exact Rational and Lean 4 Reconciliation of the Three Cost-18 Strong-Coupling Series Scopes

## Summary card

- **Exact claims and labels:**
  1. `PROVED` (Lean 4 kernel, `import Init` only, 23 theorems, no axioms, no `sorry`, no `native_decide`): all integer numerator and leading-log identities of the three declared cost-18 scopes. Verified identities: `8019352517 = 7963164917 + 56187600`; `8580682517 = 8019352517 + 561330000`; `8580682517 = 7963164917 + 617517600`; `-5694677477 - 2886005040 + 617517600 = -7963164917`; `32035216 + 2104704 + 3860480 = 38000400`; `33016720 + 2104704 + 3379200 = 38500624`; `32035216 + 981504 = 33016720`; `38500624 - 38000400 = 500224 = 981504 - 481280`; `393+4+2 = 399`; `20528+144+96 = 20768 = 448+240+112+2304+17664`.
  2. `PROVED` (exact rational expansion from definitions): expanding `rho_{n/2}(beta) = (n+1) I_{n+1}(beta)/I_1(beta)` through `beta^20` reproduces the nine missing even-spin monomial corrections at `beta^10..beta^18` (`1/16384`, `-19/786432`, `12631/849346560`, `65267/13589544960`, `-12025021/2283043553280`), the five cost-18 family leading coefficients summing to `36757/32614907904 = 617,517,600/547930452787200`, and the exact decomposition `old18 + missing16 + cost18 = -7963164917/547930452787200`. The three scopes are: full canonical `beta^18 = -7963164917/547930452787200` with `K = 38,000,400`; corrected-partial single-family `beta^18 = -8019352517/547930452787200` with `K = 38,500,624`; corrected-partial no-cost-18-even-spin `beta^18 = -8580682517/547930452787200`. The full-minus-single-family numerator gap is exactly `56,187,600 = -7963164917 - (-8019352517)`.
  3. `PROVED-REPRODUCED` (pinned inventory, structural validation): the complete cost-18 connected-odd inventory is **399 orbits / 20,768 supports** (`393 + 4 + 2` orbits; `20,528 + 144 + 96` supports). All 399 representatives pass fusion, boundary parity, connectedness, cost and monomial checks. Monomial supports are `448, 240, 112, 2304, 17664`; monomial orbit counts `13, 6, 6, 44, 330`; amplitude sums `10/243, 29/1296, 7/1152, 3/32, 275/512`. The two added tricube-bubble orbits (sizes 64 and 32) have exact amplitude 0 and change no coefficient; `(1,16)(2,1)` supports change `17,568 -> 17,664` (+96).
  4. `PROVED` (selected exact orbit recomputation): eight cost-18 orbits re-evaluated from spin configurations with an exact character-expansion evaluator, seven also with an independent spin-reduction evaluator: one orbit from each of the five families (`1/10368`, `1/13824`, `1/18432`, `1/24576`, `1/32768`), one cube-bubble orbit (`1/10368`), and both new tricube-bubble orbits (`0`, `0`).
  5. `ERRATUM` / currency adjudication: the full canonical cost<=18 values are `beta^18 = -7963164917/547930452787200`, `K = 38,000,400`. The `-8019352517/547930452787200`, `K = 38,500,624` entry is a corrected-partial single-family ledger (`275/512` family only) that additionally includes the cost-20 mixed C/D leading-log shift `981,504`; its K differs from the full cost<=18 value by `500,224 = 981,504 - 481,280`. The `-8580682517/547930452787200` entry is corrected-partial with no cost-18 even-spin insertions. An earlier cross-campaign currency flag claiming the single-family entry supersedes the full value is inverted and should be deleted.
  6. `OPEN`: no actual 4D SU(2) Wilson H2/Borel/O4c consequence is claimed from finite-order series; a convergent all-order resummation theorem is missing. The cost-20/`A20` sector remains OPEN and does not affect `beta^18` or the canonical cost<=18 `K` by order truncation.
- **Scope:** finite `8^4` lattice strong-coupling spin-network series and exact rational/Borel leading-log arithmetic only; no actual-Wilson theorem or Clay claim.
- **Constants:** `D = 547930452787200`; `beta18_full = -7963164917/D`; `beta18_partial_single = -8019352517/D`; `beta18_partial_no18 = -8580682517/D`; gaps `56,187,600/D`, `561,330,000/D`, `617,517,600/D`; `K_full = 38,000,400`; `K_partial_single = 38,500,624`; inventory `399 / 20,768`.
- **One-line public summary:** Exact rational and Lean 4 kernel checks reconcile the three cost-18 series/Borel scopes, certify the 399-orbit/20,768-support inventory with two zero-amplitude tricube orbits, recompute representative orbit amplitudes with two independent exact evaluators, and correct an inverted currency flag.

## 1. Three scopes and exact reconciliation

| scope | beta^18 numerator over `547930452787200` | K |
|---|---:|---:|
| corrected-partial, no cost-18 even-spin | `-8,580,682,517` | cost<=16 `10,477,264`; partial cost<=18 `34,139,920` |
| corrected-partial, single `275/512` family | `-8,019,352,517` | `38,500,624` |
| **full cost<=18 canonical** | **`-7,963,164,917`** | **`38,000,400`** |

Exact component decomposition: old boundary-support `beta^18 = -5,694,677,477/D`, missing cost<=16 `-12,025,021/2,283,043,553,280 = -2,886,005,040/D`, five cost-18 families `+36757/32614907904 = +617,517,600/D`; sum `-7,963,164,917/D`. `K`: old `32,035,216` + missing `2,104,704` + cost-18 `3,860,480` = `38,000,400`; five-family split `275/512` family `3,379,200` + other four `481,280`; `38,500,624 = (32,035,216 + 981,504) + 2,104,704 + 3,379,200`; `38,500,624 - 38,000,400 = 500,224 = 981,504 - 481,280`.

## 2. Inventory and orbit recomputation

The cost-18 inventory is `399 orbits / 20,768 supports = 393 connected + 4 cube-bubble + 2 tricube-bubble`. The seed 397 orbits equal `393 connected + 4 cube-bubble`; the two new tricube orbits (sizes 64, 32) have exact amplitude 0. All 399 representatives pass fusion, boundary parity, connectedness, cost and monomial validation; monomial supports `448, 240, 112, 2304, 17664`; amplitude sums `10/243, 29/1296, 7/1152, 3/32, 275/512`. Selected exact recomputations from configurations agree with stored amplitudes: family orbits `1/10368`, `1/13824`, `1/18432`, `1/24576`, `1/32768`; cube `1/10368`; tricube `0`, `0`.

## 3. Reproducibility and scope

The rational certificate is deterministic pure-stdlib arithmetic with SHA-256-pinned inputs and eight corruption controls (wrong numerator, inverted precedence, dropped tricube orbit, nonzero tricube amplitude, K off-by-one, altered monomial sum, stale 397 count, wrong denominator), all rejected. The Lean 4 core imports only `Init`, proves 23 integer theorems by kernel `decide`, and `#print axioms` reports no axioms for every theorem. Every label above is finite-scope; actual 4D SU(2) Wilson H2/Borel and cost-20/`A20` remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
