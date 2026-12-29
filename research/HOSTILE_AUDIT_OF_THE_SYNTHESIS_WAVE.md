# Hostile audit of a synthesis wave and its next-wave atom-direct opening ledger

**Scope.** This note is a hostile audit of a synthesis-and-opening package for a lattice-gauge-theory research program: line-locked ledger censuses, exact rational recomputation of the load-bearing constants, a scope-leak and source-fidelity screen, and a schema-plus-meaning check of the proposed next-wave opening ledger. It proves no theorem about actual four-dimensional SU(2) lattice Wilson theory. Every actual-Wilson global target (existence/UV-OS, uniqueness, continuum mass gap, Clay problem, global H1/H2/BP_loc, Smith E) remains **OPEN**. Labels below use the standard scale `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`.

## 1. The class-extremum kill test: sign of the inequality (`PROVED`, correction)

A seed opening ledger proposed the following kill test for a tuned-box route: "a claimed proof of `X_T ≤ c` at any `T ≥ 2` that uses only `mI ≤ K ≤ MI` and the spectrum of `D` is refuted by the exact class extremum `K_* = mI + (M−m)P_0`, whose value is `< c`." This is **reversed**.

Let `D` be the positive diagonal link-representation operator (top eigenvalue `d_0`), `m = e^{−βP}`, `M = e^{βP}` with `P = 3L³`, `T_D = D^{1/2} K D^{1/2}`, and `X_T = log(Tr(T_D^T)/λ_max(T_D)^T)`. Then for every admissible `K`:

```
min_{mI ≤ K ≤ MI} X_T = log(1 + e^{−2βPT} Σ_{i≥1} (d_i/d_0)^T),
```

attained by `K_* = mI + (M−m)P_0`. On the one-site slice `L = 1` at `β = 1`, exact rational enclosures give `A_T = e^{−6T}(S_T³ − 1)` with `A_2 = 1.713115041×10⁻⁵ = 0.14033 δ` and `A_3 = 6.526208×10⁻⁹ = 5.346×10⁻⁵ δ`, where `c = 1/8192` and `δ = e^c − 1`. Hence the class infimum `log(1 + A_T)` is below `c` for `T = 2, 3`. This refutes a class-only proof of the **ceiling** `X_T > c` (the obstruction direction), not of `X_T ≤ c`.

Conversely, the class also contains `K = mI`, for which `T_D = mD` and `X_T = log(Tr D^T/d_0^T) ≥ log(1 + Q_T)` with `Q_2 = 3r² + 6r⁴ + 5r⁶ ≈ 0.194` and `Q_3 ≈ 0.0427` (`r = I_2(1)/I_1(1) ≈ 0.24019372`), so `X_2 ≥ 0.177 > c` and `X_3 ≥ 0.0418 > c`. Thus the two-sided class straddles `c`: class-only arguments can prove neither `X_T > c` (refuted by `K_*`) nor `X_T ≤ c` (refuted by `K = mI`) at `T = 2, 3`. At `T = 1` the low-sector bound `e^{−6}Q_1 > δ` (ratio about 23.07) puts the class infimum above `c`. The exact class extremum also says nothing about the actual Wilson multiplication operator `K`, and it does not address the fixed-box defect criterion `E^+` (`D_N ≤ 2/137`), which is a different object. The corrected version is now in the canonical opening ledger; the earlier seed wording remains annotated by this erratum.

## 2. Exact constant and census audit (`PROVED`, exact rational arithmetic)

All numbers below were independently recomputed with exact `Fraction` arithmetic (positive Taylor series for Bessel values with geometric tails, outward-rounded `exp` and `log` enclosures), with digit-flip and bound-tamper corruption controls:

- `c = 1/8192 = 1.220703125×10⁻⁴`, `δ = e^c − 1 = 1.220777633837710765×10⁻⁴`, `c < δ < 2c`.
- `r_1 = I_2(1)/I_1(1) ∈ [0.24019372387008974]`, `r_3 < r_2 < r_1 < 1`; `e^{−6}Q_1 ∈ [2.81592898776×10⁻³] > δ` (ratio `23.0667`); `log(1 + e^{−6}Q_1) ≥ 0.00281196425973 = 23.0356c`; `e^{−12}Q_2 ∈ [1.1920394843×10⁻⁶]`.
- `S_2 ∈ [1.5588706502731934, 1.558870650273194]`, `S_3 ∈ [1.1262319001847633]`; `A_1 ∈ [0.21213440, 0.21213450] > δ`; `A_2 = 1.7131150406×10⁻⁵`, `A_2/δ ≤ 0.14033`; `A_3 = 6.5262080586×10⁻⁹`, `A_3/δ ≤ 5.346×10⁻⁵`.
- Fixed-slice trace bound: `ln(12.643831475/6.279606331) = 0.6998621734396099 > 0.699862173314`, i.e. `5733.2709c`, ratio `3.195483` to `1794.18c`.
- Scale/condensation constants: `(1708/25)(2/137) = 3416/3425`, `1 − 3416/3425 = 9/3425`; `ln(3425/3416) = 0.0026311957878651`; `93/20000 > 29/6250 > 23/5000 > ln(3425/3416)`; `(1/2)ln(63/32) = 0.3386994117959030`; `77^77/76^78 = 0.036001918164431`; `536666441/1536288768 = 0.349326540803 > 3/20`; `1/(e^{2/2055} − 1) ∈ (1027, 1028)`; `Φ_* < 2/137` with ratio `522.45`; `23,086 − 2,112 = 20,974`.
- Ledger census: the last three global boards line-lock to `20 + 24 + 24 = 68` bottleneck rows, all 68 OPEN, 0 closed. The new wave's global board declares "72 actual-Wilson G-rows" as a policy sentence but enumerates zero of them across its 24 campaign ledgers; the canonical next-wave opening ledger replaces this with 24 explicit rows, all OPEN.

## 3. The next-wave opening ledger: one atom, one kill test (`PROVED` for the snapshot, with two errata)

The canonical opening ledger (sha256 prefix `c9c2759e…`, 38,551 bytes) was checked for one atom and one falsifiable kill test per campaign:

- 24 campaigns, 24 unique campaign identifiers, 24 unique atoms, zero schema errors, zero missing required fields, zero synthesis-only or survey-only campaigns.
- 24 explicit rows `G53-01..G53-24`, every one `label: OPEN` and `actual_wilson_status: OPEN`.
- All eight leaves of the accepted shortest-chain bundle are covered: `BALABAN_B1_B3`, `R47` (as `R47_REMARK_4_7`), `I2_STRESS` (as `I2_STRESS_D6`), `E_WILSON` (as `E_WILSON_WALL_I`), `AN_FRAME` (as `AN_FRAME_ANNULUS`), `SD_FRAME` (as `SD_FRAME_WARD`), `WARD_FRAME` (as `WARD_FRAME_DIV`), `SHARP_TIME` (as `SHARP_TIME_COINCIDENCE`).
- Row kinds: 18 actual-Wilson leaves; one each all-group lift (not on the SU(2) cut), proof-chain structural cut, kinematic exact algebra, external kernel replay, actual-Wilson scope audit, and adjacent-dimension transfer. Only the 18 actual-Wilson leaves can move actual-Wilson rows.
- Corruption controls: missing kill test, two atoms in one campaign, duplicate atom, and direction-reversed kill-test wording are all detected by the validator.

Two errata remain open in the canonical ledger and should be fixed before adoption:

1. **β18 reconciliation campaign.** The target frames one corrected-partial series value (`−8019352517/547930452787200`, integer `K = 38,500,624`, from a single cost-18 family) as superseding the full value (`−7963164917/547930452787200`, `K = 38,000,400`), and its kill test asks for a computation showing "either is wrong". Exact arithmetic shows the two numerators differ by `56,187,600/547930452787200`, exactly the omitted-family gap recorded when the partial value was superseded by the full connected-odd inventory. The reconciliation campaign should compare scopes (full `−7963164917`, corrected-partial `−8019352517`, and a second corrected-partial `−8580682517` with no cost-18 even-spin) and remove the inverted "stale token" penalty.
2. **Moving/principal-box campaign.** The atom bundles `(B_tun)`, `(FL_princ)`, `(P)_s` and the tuned-box floor into one campaign, which strains the one-atom rule; it should be split or reduced to a single atom (for example, the uniform trace bound `X_N(s) ≤ 1/8192`). Its kill test also over-generalizes the class-extremum theorem: the theorem refutes only a class-only proof of the `X_T > c` ceiling at `β = 1, L = 1, T ≥ 2` for the trace ratio `X_T`; it does not refute every class-only statement about `(P)_s` or the tuned-box floor, and it does not refute `X_T ≤ c` (that is refuted by `K = mI`).

Two further clarifications from audit: the seed wildcard's "Synthesis Fixed-Point No-Go" is a correct finite Horn-closure tautology whose corollary is label discipline (a genuinely new proof would enter as a new atom), so the 68/68 OPEN census is a line-locked ledger parse, not a theorem; and the earlier 13-campaign opening ledger was not one-atom per campaign (two support gates and one bundled eight-leaf campaign), which the canonical 24-campaign ledger fixes.

## 4. Scope screen and public-card hygiene (`PROVED` for the snapshot)

- A conservative scope-leak detector (with positive and negative controls) scanned 283 report report cards; 11 strict flags were reviewed, and the sampled scope fields of all flagged reports carry explicit finite-box, abstract, first-order, or fixed-slice guards. No confirmed toy-to-Wilson promotion was found in the report cards at snapshot time.
- Anchor fidelity: 1,998 internal anchors checked; zero seed/opening target files missing and zero out-of-range line numbers; 26 anchor-like mentions in corpus reports point to not-yet-existing files (mostly pending artifacts/templates).
- Public-card hygiene: 113 public candidate reports were scanned; two files contain internal identifiers (a build command with an internal slot directory in one, internal report identifiers in another). They should be sanitized before any public commit.

## 5. Bottom line

The canonical next-wave opening ledger survives the one-atom/one-falsifiable-kill-test test for its 24 campaigns, covers all eight shortest-chain leaves, and keeps every row OPEN. The main load-bearing constants are exact. The hostile audit corrects a direction-reversed class-extremum kill test (now fixed), flags an inverted series-currency framing and a multi-target moving-box atom for correction, and confirms that no synthesis-only route closes an actual-Wilson row: all actual 4D SU(2) Wilson targets remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
