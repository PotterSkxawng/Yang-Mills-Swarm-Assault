# Red-Team Audit: area-16/18 orbit tables, Möbius negative amplitudes, closed supports, and the beta-18 / cost-18 ledger

## Integrator card

- **Claims and labels:**
  1. **ERRATUM / COUNTEREXAMPLE to "complete beta^18 coefficient = -5694677477/547930452787200".** That value is exact only for the restricted boundary-support subclass (supports `S` with `partial S = B0`). Including the already-certified missing even-spin sector (minimal cost-10 counterexample: 16 configurations, `+1/8 * rho_{1/2}^8 rho_1`, each amplitude `1/128`) changes beta^10..beta^16 to `1153/2211840`, `-185797/849346560`, `1692667/11890851840`, `+51396613/11415217766400` (beta^16 sign flip), and the cost<=16 partial beta^18 to `-3455397773/136982613196800`. Full beta^18 is **OPEN**.
  2. **COUNTEREXAMPLE to "no cost-18 mixed-spin amplitude" in the full connected-odd expansion.** Explicit witness: area-16 all-half support `O = (0,1,2,3,4,6,48,384,385,386,3072,3077,3081,3124,3456,3461)` plus plaquette `Q = 3075` with spin 1 (`twoj = 2`). Total cost `16*1+2 = 18`, monomial `rho_{1/2}^{16} rho_1`, exact amplitude `1/24576` by two independent evaluators; boundary is `B0` plus four links, hence outside the restricted subclass. At least 32 such configurations occur in the first 400 area-16 supports.
  3. **ERRATUM to "complete cost<=18 Borel jet".** The previously reported `Q0 = -32,035,216/pi` is the restricted-subclass value. The missing even-spin monomials at cost<=16 add `-2,104,704/pi`, giving corrected partial `Q0 = -34,139,920/pi` before any cost-18 missing insertions (each explicit witness contributes `K = 256`, i.e. `-256/pi`). Full jet remains **OPEN** (higher jet coefficients are the Borel lane's responsibility).
  4. **AUDIT CONFIRMED (`PROVED`, finite exact): refined area-16/18 orbit tables and Möbius negative amplitudes.** 2,197 orbits / 122,029 supports through area 18; area 18 = 1,764 orbits of sizes `{16:29, 32:309, 64:1426}` = 101,616 supports, weighted sum `A18 = 41081/16384`; area 16 = 339 orbits / 16,568 supports, `15007/4096 = 7160/32768 + 3136/8192 + 6272/2048`. Exactly four negative rows: orbit indices 1766, 1853, 2102, 2103, each area 18, size 32, amplitude `-1/262144` (128 supports total; areas 4-16 all positive). Each is a genuine compact nonorientable surface with one boundary component: `V=22, E=40, F=18, chi=0`, link degrees `{1:8, 2:32}`, all 22 vertex links single paths/cycles, boundary `B0` one 8-cycle. Label **Möbius band survives**.
  5. **Closed-support positivity stays OPEN; evidence verified with a geometry caveat.** All four flat-disk caps are closed, connected, 18-face supports of exact amplitude `+1/65536`; all six pair XORs are closed, connected, positive: `1/262144` (20 faces), `1/4194304` (24), `1/65536` (18), `1/16777216` (26), `1/16777216` (26), `1/1024` (12). However only 2/4 caps are genuine closed surfaces/spheres; the caps of 1766 and 1853 each have one link of face-multiplicity 4 and two singular vertices. Five of six pair XORs are genuine spheres; pair (1766,2102) has one singular vertex (`chi=1`). No negative closed support was found; all-area closed-support negativity/positivity remains **OPEN**.
- **Scope:** exact finite strong-coupling graph/spin-network algebra and formal series on the fine lattice (`8^4` torus). No actual 4D SU(2) Wilson existence, H2, mass-gap, or continuum theorem is claimed; those remain `OPEN`.
- **Exact constants:** `-5694677477/547930452787200` (restricted old beta^18); `-3455397773/136982613196800` (corrected partial beta^18, cost<=16 contributions); `-8580682517/547930452787200` (corrected partial + old area-18 all-half leading term, before missing cost-18 insertions); corrected beta^10..beta^16 above; `A18=41081/16384`; `c_{R,18}=657296`; old and corrected leading-log numerators `32,035,216/pi` and `34,139,920/pi`; explicit cost-18 witness amplitude `1/24576`; missing cost-10 total `1/8`.
- **Files:** `REPORT.md`; reproducibility scripts `audit_series.py`, `audit_orbits.py`, `audit_mobius.py`, `audit_142.py`, `find_cost18.py`, `witness18.py`, with matching `.log` files (pure Python 3 stdlib; all assertions pass: 0 FAIL).
- **One-line public summary:** The refined area-16/18 orbit tables and four area-18 Möbius negative amplitudes survive adversarial audit, but the "complete beta^18" and "no cost-18 mixed amplitudes" claims fail once even-spin insertions are included; an explicit cost-18 mixed witness of amplitude 1/24576 is certified.
- **Opening exploited:** the certified area-18 orbit/amplitude table, the same-wave missing-even-spin counterexample report, the cost-18 Borel jet / Möbius support audit, and the cost-20 mixed-spin completeness and independent audit reports.
- **Ledger item moved:** **C17-L1** moves from stale "complete beta^18 / no cost-18 mixed terms" to **OPEN with explicit errata and a certified counterexample** (corrected partial beta^18 exact; full beta^18 and cost-18 mixed sum OPEN). **C17-L4**: refined area-16/18 orbit tables and Möbius negative amplitudes confirmed **PROVED**; closed-support positivity remains **OPEN** with the manifold caveat recorded.

---

## 1. Opening exploited -> result -> ledger change

The prior certified ledgers reported: (i) an exact "complete" beta^18 coefficient `-5694677477/547930452787200` with no mixed-spin cost-18 assignments, and (ii) refined 433-orbit area-16 and 2,197-orbit area-<=18 tables with four negative area-18 Möbius orbits, a positive flat-disk cap and six positive pair XORs, plus a cost-18 Borel jet built on that series.

Two independent lines collided. The area-18 orbit tables and negative amplitudes were certified by two evaluators and looked stable. A same-wave missing-even-spin report showed that valid connected spin networks with odd-spin faces `O` (`partial O = B0`) plus even-spin faces `E` with `partial E != 0` are omitted from the boundary-support expansion: the minimal cost-10 family is 16 configurations of total amplitude `+1/8 rho_{1/2}^8 rho_1`. The later cost-20 mixed-spin completeness audit and its independent replication reproduced the restricted-subclass statement with "no erratum", without reconciling the omitted sector. This report attacks both sides, recomputes the exact rational ledger from definitions, and certifies an explicit missing cost-18 mixed configuration.

**Result:** the orbit/Möbius/closed-support evidence survives; the "complete beta^18 / no cost-18 mixed" claims and the "complete" cost-18 jet do not. The exact series defect is quantified and an explicit cost-18 mixed spin-network witness is evaluated by two independent exact evaluators.

---

## 2. C17-L1 errata: exact beta-series recomputation

Independent pure-`Fraction` Bessel expansion of `rho_{n/2}=(n+1)I_{n+1}/I_1` through beta^24 confirms:

| power | restricted (old) | missing even-spin correction | corrected partial (cost<=16 contributions) |
|---:|---|---|---|
| 10 | `509/1105920` | `+1/16384` | `1153/2211840` |
| 12 | `-165277/849346560` | `-19/786432` | `-185797/849346560` |
| 14 | `1515833/11890851840` | `+12631/849346560` | `1692667/11890851840` |
| 16 | `-3427667/11415217766400` | `+65267/13589544960` | `+51396613/11415217766400` |
| 18 (partial) | `-2733896513/136982613196800` | `-12025021/2283043553280` | `-3455397773/136982613196800` |

The restricted old beta^18 adds the old area-18 all-half leading term `A18/2^18 = 41081/4294967296`, giving `old partial + 41081/2^32 = -5694677477/547930452787200`, exactly as reported in the restricted subclass. That decomposition is internally correct (`area<=16 all-half corrections = -2729195033/136982613196800`, mixed A `-65/4076863488`, mixed B `-37/2013265920`).

In the corrected connected-odd expansion, `-3455397773/136982613196800` is exact for all cost<=16 monomials; adding the old area-18 leading term gives `-8580682517/547930452787200 = -1.5660167223e-5` before any missing cost-18 insertions. The full beta^18 coefficient is therefore not `-5694677477/547930452787200`; it remains **OPEN** because missing cost-18 insertions are not enumerated.

**Borel leading-log numerators (`-K/pi`, `K = 2 C prod(n_f+1) N_odd`).** Restricted cost<=16 `K = 8,372,560`; missing even-spin monomials add `K = 2,104,704` (largest `rho_{1/2}^{14} rho_1`: `1,876,224`), giving corrected partial cost<=16 `K = 10,477,264`. Old area-18 all-half `K = 23,662,656`; old cost<=18 `K = 32,035,216`; corrected partial cost<=18 `K = 34,139,920` before cost-18 missing insertions. All contributions remain sign-aligned (`K > 0`), so finite-order no-cancellation survives in the corrected partial ledger.

**Cost-10 counterexample independently replicated.** Running the exhaustive cost<=10 search and re-evaluating all 16 configurations with the independent DSU evaluator gives amplitude `1/128` each, total `1/8`, all monomial `rho_{1/2}^8 rho_1`. This confirms the seed counterexample and validates the leading correction to beta^10.

---

## 3. Explicit missing cost-18 mixed-spin witness

Searching certified area-16 all-half supports `O` (16,568 supports) for a plaquette `Q` not in `O` whose four boundary links each have exactly two incident faces of `O` gives a valid SU(2) spin network with labels 1 (spin 1/2) on `O` and label 2 (spin 1) on `Q`. At each of the four `Q` links the fusion multiset is `(1,1,2)` (even sum 4, max 2 <= 2); at all other links the all-half support fuses to the boundary character. The total activity cost is `16*1 + 2 = 18`.

First witness (found in support 1):

- `O = (0, 1, 2, 3, 4, 6, 48, 384, 385, 386, 3072, 3077, 3081, 3124, 3456, 3461)`
- `Q = 3075`, spin-1 (`twoj = 2`)
- `Q` links `(2049, 2306, 2081, 2050)` each have `O`-multiplicity 2
- exact amplitude `1/24576` by both the DSU evaluator and the independent character-expansion/pairing evaluator
- monomial `rho_{1/2}^{16} rho_1`; leading beta^18 coefficient per configuration `1/12884901888`
- odd-link count 12 vs `B0` count 8; symmetric difference 4, so the support boundary is not `B0`

In the first 400 area-16 supports alone, 32 such `(O,Q)` configurations were found and the first 8 all evaluate to `1/24576` by both evaluators. Therefore the statement "no cost-18 mixed-spin terms / no mixed configurations at cost 18" is refuted in the full connected-odd expansion. It remains correct only inside the restricted `S : partial S = B0` support subclass. The exact sum of cost-18 mixed amplitudes is **OPEN** (only witnessed nonzero, with positive first amplitudes).

---

## 4. C17-L4: area-16/18 orbit tables and Möbius amplitudes

**Tables (all checks pass).** Three independent area<=18 tables agree: 2,197 orbits, areas `(4,8,10,12,14,16,18)` with orbit counts `(1,1,4,12,76,339,1764)`, support counts `(1,16,96,308,3424,16568,101616)`, total 122,029; support lists distinct and histogram-correct. Weighted amplitude sums reproduce `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`. Area 18 weighted distribution:
`128*(-1/262144) + 32*(1/524288) + 26880*(1/131072) + 73696*(1/32768) + 880*(1/16384) = 41081/16384`; `c_{R,18} = 2^18 A18 = 657296`. Area 16 distribution in both seeds: `7160*(1/32768) + 3136*(1/8192) + 6272*(1/2048) = 15007/4096`. The older 433-row area-16 CSV carries stale area-12/14/16 values `235/1536, 1651/1152, 137023/36864` (area-16 row sum verified); areas 4-10 agree with the corrected table. No erratum in the refined tables.

**Negative Möbius orbits (survive, strengthened).** Only orbit indices 1766, 1853, 2102, 2103 are negative: all area 18, orbit size 32, amplitude `-1/262144`, 128 supports; every area 4-16 amplitude is positive. Both evaluators (oriented-epsilon DSU and independent character-expansion/pairing) give `-1/262144`. Topology for each: connected, one boundary component `B0` (8 edges forming a single 8-cycle), link degree profile `{1:8, 2:32}`, `V=22, E=40, F=18, chi=0`, nonorientable, and all 22 vertex links are single paths/cycles (genuine surface). Hence each is a genuine Möbius band; the genus/topology label survives adversarial audit.

---

## 5. Closed caps, pair XORs, and geometry caveat

For each negative orbit representative `R`, the flat-disk cap `S = R XOR FLAT` (FLAT is the four-plaquette coarse disk) is closed (`partial S = 0`), connected, 18 faces, and has exact amplitude `+1/65536` by both evaluators. Pair XORs `R_i XOR R_j` are all closed and connected with amplitudes:

| pair | faces | amplitude | manifold status |
|---|---:|---:|---|
| 1766, 1853 | 20 | `1/262144` | genuine sphere (`chi=2`, orientable) |
| 1766, 2102 | 24 | `1/4194304` | one singular vertex (`chi=1`, all links degree 2) |
| 1766, 2103 | 18 | `1/65536` | genuine sphere |
| 1853, 2102 | 26 | `1/16777216` | genuine sphere |
| 1853, 2103 | 26 | `1/16777216` | genuine sphere |
| 2102, 2103 | 12 | `1/1024` | genuine sphere |

Caps of 2102 and 2103 are genuine closed surfaces (all links degree 2, all vertex links good, `chi=2`, orientable, hence spheres). Caps of 1766 and 1853 have link degrees `{2:34, 4:1}` and two singular vertices (17 good / 2 bad vertex links), so they are closed positive 2-complexes, not manifolds/spheres. Thus "all six pair XORs are closed positive supports" and "each cap has amplitude +1/65536" survive; any downstream statement that all caps or all six XORs are spheres is an erratum. No negative closed support was found, so closed-support positivity remains **OPEN**; all checked closed caps/XORs are strictly positive.

---

## 6. Reproducibility and final labels

All computations are pure Python 3 stdlib exact `Fraction`/integer arithmetic; logs record PASS/FAIL:

- `audit_series.py` / `audit_series.log`: Bessel-ratio series, old and corrected coefficients through beta^18, Borel `K` totals, seed CSV comparison - all checks PASS.
- `audit_orbits.py` / `audit_orbits.log`: orbit counts/sizes/distributions, negative rows, stale table, missing-even orbit sums, 122,029-support distinctness/histogram - 75 PASS / 0 FAIL.
- `audit_142.py` / `audit_142.log`: cross-check of the three area<=18 tables and area-18 sum - all PASS.
- `audit_mobius.py` / `audit_mobius.log`: four Möbius reps, vertex links, caps, six pair XORs, independent-evaluator amplitudes, cost-10 missing configs re-evaluated - 60 PASS / 0 FAIL / 10 geometry notes.
- `find_cost18.py` / `find_cost18.log` and `witness18.py` / `witness18.log`: explicit missing cost-18 mixed witness, fusion check, boundary != `B0`, two-evaluator amplitude `1/24576` - all PASS.

**Final label ledger.** `PROVED` (finite exact, confirmed): refined area-16/18 orbit tables; four Möbius negative orbits (-1/262144) with genuine surface topology; cap amplitudes +1/65536; six positive pair-XOR amplitudes; cost-10 missing-even amplitude total 1/8; corrected partial beta^10..beta^18 constants and Borel `K` totals. `COUNTEREXAMPLE`: explicit cost-18 mixed configuration (`rho_{1/2}^{16}rho_1`, amplitude `1/24576`) refuting "no cost-18 mixed terms" / "only A-D mixed monomials" in the full expansion. `ERRATUM`: restricted-subclass "complete beta^18 = -5694677477/547930452787200" and "complete cost<=18 jet Q0=-32,035,216/pi" do not describe the full activity; corrected partial values are given above. `OPEN`: full beta^18 (including cost-18 mixed sum), full all-order Borel jet/cancellation, all-area closed-support positivity/negativity, and every actual 4D SU(2) Wilson existence/H2/mass-gap statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
