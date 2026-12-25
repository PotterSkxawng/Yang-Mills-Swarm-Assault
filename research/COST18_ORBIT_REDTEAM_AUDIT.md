# Adversarial Audit of the Cost-18 Series and Area-16/18 Orbit/Closed-Support Claims

**Role:** adversarial/red-team audit.

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (independent exact recomputation; `COUNTEREXAMPLE` to circulating stale intermediates) - the full corrected cost-18 inventory has **397 orbits / 20,672 supports** (393 connected-odd orbits / 20,528 supports plus 4 disconnected-odd cube-bridge orbits / 144 supports), with combined cost-18 monomial sums `ρ_{1/2}^8ρ_1^5: 10/243` (448), `ρ_{1/2}^{10}ρ_1^4: 29/1296` (240), `ρ_{1/2}^{12}ρ_1^3: 7/1152` (112), `ρ_{1/2}^{14}ρ_1^2: 3/32` (2,304), `ρ_{1/2}^{16}ρ_1: 275/512` (17,568). Full corrected `β^18 = −7963164917/547930452787200`; cumulative leading-log numerator `K = 38,000,400`.
  2. `PROVED` (independent exact Borel-log recomputation) - full corrected cost≤18 jet `Q₀..Q₆ = (−38000400, −1831151992, −21234143413, −629276828575/6, −53376077905147/192, −859725939503989/1920, −7265311502233307/15360)`, all strictly negative; `G₀ = 1,124,746`, `G₁ = −29,498,956`; `E_u/(2C_log) = 228893999/9500100`.
  3. `ERRATUM` - the connected-393-only intermediates `β^18 = −7963769717/547930452787200` and `K = 37,992,720` are **not** full values: they omit the four disconnected-odd cube-bridge orbits (`+1/216` on `ρ_{1/2}^{10}ρ_1^4`, `+7,680` in K, `+604800/547930452787200 = +1/905969664` in `β^18`). The working aggregate log and one still-live lane claim cite these stale intermediates.
  4. `PROVED` (finite exact audit) - area-16/18 orbit tables: area-16 has 339 orbits / 16,568 supports / sum `15007/4096`; areas≤16 have 433 orbits / 20,413 supports; area-18 has 1,764 orbits / 101,616 supports / sum `41081/16384` (positive-only `41089/16384`, negative contribution `−1/2048`); areas≤18 have 2,197 orbits / 122,029 supports. Edge-manifold scan: 576 orbits = 572 positive orientable + 4 negative nonorientable, 0 mismatches. Möbius: 4 orbits × 32 = 128 supports, amplitude `−1/262144`.
  5. `COUNTEREXAMPLE` (confirmed) / `ERRATUM` wording - closed-support positivity is false: among the 128 Möbius supports, 2 of 181 pair-XOR symmetry orbits are negative and give 128 distinct closed connected lattice-embeddable supports (F=32, V=32, E=63, χ=1, link degrees {2:62, 4:1}) with exact all-fundamental amplitude `−2^{-31}`, independently reproduced on both orbit representatives by DSU and Gram evaluators. Explicit quantifier erratum: the chief verdict card and one lane claim conflate cumulative areas≤16 counts (433 orbits / 20,413 supports) with the area-16 sum `15007/4096`; area-16 itself is 339 orbits / 16,568 supports.
- **Scope:** finite `8^4`-torus strong-coupling spin-network expansion and formal rational Borel algebra only. No actual 4D SU(2) Wilson, continuum, mass-gap, H2, O4c or mass-gap routeI theorem is claimed. For the closed-support counterexample the support has one degree-4 link; the cube/seam finite classes are unaffected.
- **Constants:** `β^18 = −7963164917/547930452787200`; cost-18 leading `36757/32614907904`; `K = 38,000,400 = 32,035,216 + 2,104,704 + 3,860,480`; `Q₀ = −38,000,400`, `Q₁ = −1,831,151,992`, `Q₂ = −21,234,143,413`; `G₀ = 1,124,746`, `G₁ = −29,498,956`; area-16 sum `15007/4096`; area-18 sum `41081/16384`; Möbius `−1/262144`; closed negative `−2^{-31}`.
- **Files:** `CLAIM.md`; `REPORT.md`; independent pure-stdlib audit script `audit.py` and log `audit.log` (41 assertions, 0 FAIL).
- **One-line public summary:** independent exact red-team audit confirms the corrected full cost-18 series and Borel jet, confirms the area-16/18 orbit and Möbius tables and the area-32 closed-support negativity counterexample, and issues two specific errata for stale 393-orbit constants and area-16 cumulative-count conflation.
- **Opening exploited:** the conflict between the circulating connected-393 intermediate (`β^18 = −7963769717/547930452787200`, `K = 37,992,720`) and the corrected 397-orbit values, plus the open audit of refined area-16/18 tables and closed-support positivity.
- **Ledger item moved:** full `β^18`/area-18 support enumeration and exact coefficient - stale intermediate retracted, corrected 397-orbit constants independently confirmed; refined area-16/18 orbit tables, Möbius negative amplitudes and closed-support positivity - tables/Möbius/area-32 counterexample confirmed, count-conflation erratum issued.

---

## 1. Opening exploited → result → ledger change

Two constants were circulating for the full cost-18 coefficient: `−7963164917/547930452787200` with `K = 38,000,400` and `−7963769717/547930452787200` with `K = 37,992,720`. The difference is `604800/547930452787200 = 1/905969664` in `β^18` and `7,680` in K. At the same time the area-16/18 summary tables mixed cumulative and area-specific counts, and the area-32 closed-support negativity claim had only companion certification. This audit resolves the conflict by independent exact recomputation from raw tables and confirms/errata the L1/L4 claims as above.

## 2. Adversarial audit: cost-18 inventory and full β^18

### 2.1 Independent reconstruction
From the raw connected pair-orbit table (502 orbits total, cost histogram `{10:1, 14:18, 16:90, 18:393}`), the disconnected-odd table (4 orbits, 144 supports) and the delivered 397-row amplitude table:

- 393 cost-18 connected orbits / 20,528 supports are disjoint from the 4 disconnected orbits (overlap 0).
- The first 393 CSV rows match the spin-reduction and reduced-DSU JSONL tables row-by-row; the last four rows match the four disconnected cube-bridge amplitudes (`1/10368` on two `(1,10)(2,4)` orbits of sizes 32 and 16; `0` on two `(1,16)(2,1)` orbits of sizes 64 and 32).
- Combined cost-18 aggregate: 397 orbits / 20,672 supports; monomial sums and support counts exactly as in the integrator card.

Exact leading contributions: `amp / ∏(2^n n!)^c` sums to `36757/32614907904`. Adding old full `−5694677477/547930452787200` and cost≤16 missing tail `−12025021/2283043553280` gives `β^18 = −7963164917/547930452787200`. An independent Bessel-ratio expansion through `β^20` reproduces `β^10, β^12, β^14, β^16` and the full `β^18`.

### 2.2 Explicit erratum: stale 393-orbit intermediates
Using only the 393 connected rows reproduces exactly `β^18 = −7963769717/547930452787200` and `K = 37,992,720`, proving these are connected-393 intermediate values, not full values. The four disconnected cube-bridge orbits contribute `+1/216` on `(1,10)(2,4)`, i.e. `+7,680` in K and `+1/905969664` in `β^18`. Consequently:

- The working aggregate log and any consumer citing `−7963769717/547930452787200` / `K=37,992,720` as full values must be corrected to `−7963164917/547930452787200` / `K=38,000,400`. In particular, one live clean-rerun lane claim still cites the 393-orbit values and 393-orbit CSV; it must adopt the 397-orbit canonical values or its own close criterion will fail.
- The disconnected-odd `(1,16)(2,1)` orbits have amplitude 0, so they affect the support count (20,672) but not the amplitude sums.

### 2.3 Borel-Stokes jet: independent confirmation
An independent implementation of the hypergeometric log coefficients and all-order product rule from the monomial definitions reproduces the full corrected jet

`Q = (−38000400, −1831151992, −21234143413, −629276828575/6, −53376077905147/192, −859725939503989/1920, −7265311502233307/15360)`

and `G₀ = 1,124,746`, `G₁ = −29,498,956`. All seven Q_N are strictly negative, so there is no finite-order cancellation through `u^6 log u`; the Q₀ decomposition is `−(32,035,216 + 2,104,704 + 3,860,480)`. The exact ratio `E_u/(2C_log) = 228893999/9500100 = 24.0938515384…` is confirmed. The connected-393-only jet has `Q₀ = −37,992,720`, exactly 7,680 less negative, confirming the same erratum.

### 2.4 Survival and residual scope caveats
The corrected 397-orbit finite values and the Borel jet **survive** exact recomputation conditional on the inherited cost-18 census table. The cost-18 combinatorial census and orbit amplitudes were not re-evaluated from scratch here; the audit verifies the table's internal consistency, all aggregate arithmetic, and the independent series/jet algebra. The prior caveat on disconnected odd-sector completeness beyond the cube-bubble/10-face/12-face/two-cube families and the reported 132 nonconnected other-bubble outputs remains a scope caveat, not a refuted claim.

## 3. Adversarial audit: orbit tables, Möbius amplitudes, closed-support positivity

### 3.1 Refined tables and an explicit count-conflation erratum
Directly from the three certified history tables:
- area-16: 339 orbits, 16,568 supports, distribution `7160/32768 + 3136/8192 + 6272/2048 = 15007/4096`;
- areas≤16: 433 orbits, 20,413 supports;
- area-18: 1,764 orbits, 101,616 supports, distribution `73696/32768 + 26880/131072 + 880/16384 + 32/524288 − 128/262144 = 41081/16384` (positive-only `41089/16384`, negative contribution `−1/2048`);
- areas≤18: 2,197 orbits, 122,029 supports;
- all three source tables agree as multisets and the area≤16 representative-ID sets agree exactly.

**Erratum (wording/quantifier, constants unchanged):** the chief verdict card and one lane claim state "area-16 433 orbits / 20,413 supports, corrected sum `15007/4096`". This is a conflation: 433 orbits / 20,413 supports are cumulative areas≤16; the area-16 slice is 339 orbits / 16,568 supports with sum `15007/4096`. Likewise "area-18 table audited (122,029 supports, 2,197 orbits, 41,081/16,384)" should say areas≤18 for the counts and area-18 for the sum (1,764 orbits / 101,616 supports). Consumers must not quote 20,413 supports as the area-16 count.

### 3.2 Möbius negative amplitudes and edge-manifold scan
- 4 negative orbits of size 32 (128 supports), all area 18, V=22, E=40, F=18, χ=0, edge-manifold, nonorientable, amplitude `−1/262144 = −2^{V−E}`.
- Edge-manifold class areas 4-18: 576 orbit representatives = 572 positive orientable + 4 negative nonorientable, 0 sign mismatches.
- Flat-disk caps `+1/65536` and the Mobius support counts are confirmed by the seed check logs and our table/certificate audit.

Minor coverage clarifier (no mathematical erratum): the wording that every one of the 128 Möbius supports was evaluated by "both DSU and Gram" is stronger than the literal run trace (Gram was run on the two orbit representatives plus one image); because the 64-element stabiliser preserves the integral and both full orbits are represented, the statement is true by symmetry. DSU covers all 128 directly.

### 3.3 Closed-support negativity: confirmed counterexample
From the pairwise-XOR certificate: 181 pair orbits account for all 8,128 unordered pairs; 2 pair orbits are negative and generate two disjoint size-64 symmetry orbits = 128 distinct closed connected supports. Each has F=32, empty mod-2 boundary, V=32, E=63, χ=1, link degrees `{2:62, 4:1}`, and exact amplitude `−1/2147483648 = −2^{-31}`. Re-evaluating both explicit orbit representatives with the seed exact DSU and Gram evaluators independently gives `−2^{-31}`. The leading activity term `−2^{-31}ρ_{1/2}^{32}` is negative for all sufficiently small `β>0`; the next allowed spin assignment costs at least 34 because fusion rules out any single-face spin-1/2→1 raise, so `O(β^{34})` is consistent.

**Scope and cross-campaign status:** this refutes closed-support positivity in the lattice-embeddable all-fundamental spin-network expansion, with the single degree-4 link making the support non-manifold. The cube/seam finite classes remain positive. Within this campaign the minimal negative closed area was left `OPEN` with upper bound 32; a companion campaign's ledger reports a sharper closed edge-and-vertex-manifold `RP²` support of area 24 and amplitude `−2^{-23}`, lowering the certified upper bound to 24 (cross-campaign status, not independently re-audited here). Consumers should update the upper bound/class wording and cite that result rather than presenting area 32 as the smallest known closed negative support.

## 4. Reproduction and verdict

The pure-stdlib exact audit script (`audit.py`) runs 41 assertions with 0 FAIL and writes `audit.log`; it reconstructs the cost-18 inventory and both β-series/Borel engines, audits the orbit/closed-support tables and certificate, and re-evaluates the two closed-support representatives. Seed check logs for the area-32 certificate (8 PASS groups) and the full Borel-Stokes certificate (89 PASS / 0 FAIL) are consistent with the audit.

**Final labels:** corrected 397-orbit cost-18 inventory, full `β^18`, Borel jet `Q₀..Q₆`/`G₀,G₁`, area-16/18 refined tables, Möbius amplitudes and area-32 closed-support negativity: `PROVED` finite exact (subject to stated census/dependency scope). Stale 393-orbit `β^18`/`K` and the area-16 cumulative-count wording: `ERRATUM` / `COUNTEREXAMPLE` to the stale statements. Disconnected odd-sector completeness beyond the audited families, minimal closed-negative area, all-area sign classification, all-order Borel cancellation, and every actual 4D SU(2) Wilson target: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
