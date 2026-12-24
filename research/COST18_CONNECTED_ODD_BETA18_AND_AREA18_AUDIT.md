# Integrator Card - C17-L1: Full β¹⁸ / area-18 audit and connected-odd cost-18 completion

- **Claims/labels:** `PROVED` (exact finite enumeration/algebra, computer-assisted where noted): (i) audited area≤18 all-half support table, orbit table, amplitude distribution and total `S18=41081/16384`; (ii) complete connected-odd cost≤18 spin-configuration inventory and exact amplitudes, including the previously unenumerated cost-18 even-spin insertions and the disconnected-odd cube-bubble sector; (iii) full corrected connected-odd `β¹⁸` coefficient `−7963164917/547930452787200`; (iv) corrected Borel leading-log cumulative numerator through cost 18 `K=38,000,400` (`C_log=−38,000,400/π`). `OPEN`: actual 4D SU(2) Wilson continuum/H2/mass-gap consequences and all-area/all-spin Borel cancellation.
- **Scope:** finite 8⁴ torus strong-coupling graph/spin-network expansion of the one-step `b=2` coarse-plaquette activity `E_c1`. Two conventions are kept distinct: the old boundary-support expansion (`∂S=B0`, full `β¹⁸=−5694677477/547930452787200`) and the connected-odd expansion including even-spin faces with `∂E≠0` (earlier report correction; full `β¹⁸` completed here). No actual-Wilson theorem is claimed; toy/adjacent/finite results are not lifted to 4D Wilson.
- **Constants:** area-18: 122,029 supports, 2,197 orbits, `S18=41081/16384`, distribution `128·(−1/262144)+32·(1/524288)+26880·(1/131072)+73696·(1/32768)+880·(1/16384)`; cost≤16 connected-odd validation: 109 pair orbits/4,488 supports (106 missing `∂E≠0` orbits/4,408 supports, matching earlier report); cost-18 new: 397 orbits/20,672 supports (393 connected-O + 4 disconnected-cube-bridge), monomial sums `(1,8)(2,5):10/243`, `(1,10)(2,4):29/1296`, `(1,12)(2,3):7/1152`, `(1,14)(2,2):3/32`, `(1,16)(2,1):275/512`; new cost-18 `β¹⁸` lead `36757/32614907904`; full corrected `β¹⁸=−7963164917/547930452787200`; new cost-18 `K=3,860,480`; corrected cost≤18 cumulative `K=38,000,400`.
- **Files:** `the working archive report/REPORT.md`; `checks.py` → `checks.log` (23 PASS/0 FAIL); `src/audit_area18.py` → `logs/audit_area18.log`; `src/prep_o.py`, `src/esearch.c`, `src/analyze_pairs.py`, `src/eval_cost18_sr.py`, `src/eval_fails_reduced.py`, `src/eval_disc.py`, `src/aggregate18.py`, `src/verify_cost16.py`, `src/gen_disconnected.py`, `src/gen_disc_other.py`, `src/analyze_disc.py`, `src/analyze_disc_other.py` with corresponding `data/`, `tables/`, `logs/`.
- **One-line public summary:** The certified area-18 table is re-audited and the full connected-odd cost≤18 Wilson-activity series is completed: 397 new cost-18 spin configurations (20,672 supports) give five exact monomial amplitudes and full corrected `β¹⁸=−7963164917/547930452787200`, with cumulative Borel leading-log numerator `38,000,400`.
- **Opening exploited → result → ledger change:** earlier report/142/144/147 certified the area-18 table and old-support `β¹⁸`, but earlier report showed the old expansion omits even-spin faces with `∂E≠0` and left cost-18 insertions plus the disconnected-odd caveat open. Result: audited area-18 table; exhaustive cost≤18 connected-odd enumeration returning exactly earlier report's cost≤16 data and adding 397 cost-18 orbits; full corrected `β¹⁸`; disconnected bubble sectors enumerated (minimal cube contributes 4 connected orbits, other all-half bubbles zero). Ledger C17-L1 moved from `OPEN` to `PROVED` finite exact computation (old-support table audited + connected-odd cost-18 completed); actual-Wilson consumer remains `OPEN`.

---

## 1. Area-18 audit (`PROVED`)

`src/audit_area18.py` (pure Python stdlib; `logs/audit_area18.log`, `AUDIT_AREA18 PASS`):
- Three independent area≤18 support lists (earlier report `data18.txt`, earlier report `data18.txt`, earlier report `full_18_clean.txt`) are set-equal: 122,029 supports with area histogram `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568, 18:101616}`.
- Every support has mod-2 boundary exactly `B0` (8 edges): 0 failures.
- Orbit table from earlier report: 2,197 rows; orbit counts by area `1,1,4,12,76,339,1764`; each rep is canonical under our cached 64-element symmetry group action (`pmap.bin`, matching the earlier report/earlier report group convention) and its orbit size equals the number of distinct images; expanding all 2,197 orbits yields exactly the 122,029-support set.
- Orbit-amplitude table: 433 area≤16 + 1,764 area-18 rows; weighted sums reproduce `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`; area-18 distribution matches the certified distribution (`4` negative orbits of size 32, `−1/262144`, 128 supports; 1 orbit `1/524288`; 465 orbits `1/131072`; 1,271 orbits `1/32768`; 23 orbits `1/16384`).
- Independent exact re-evaluation of all 2,197 orbit representatives with earlier report's exact oriented-epsilon DSU evaluator: **0 amplitude mismatches** (4.8 s).

No old-support cost-18 mixed-spin assignments exist (earlier report/141/147 patch census); old-support full `β¹⁸ = −5694677477/547930452787200` is reproduced in `checks.py`.

## 2. Connected-odd cost≤18 completion (`PROVED` exact computer-assisted)

**Universe and search.** `O` is the set of odd-twoj faces; fusion at every link (including the external boundary spin 1 on `B0`) requires `∂O mod 2 = B0`. Connected `O` of area≤16 with `∂O=B0` are exactly the 20,413 old supports; all odd labellings with total cost≤16 number 131,542 (weak compositions over all supports), reduced under the 64-element symmetry group to 3,032 `O` orbits (`prep_o.py`; support orbits 433, stabilizer sizes 1/2/4). For each `O` orbit representative, the forced-frontier C enumerator (`esearch.c`, budget `18−cost(O)` up to 14) exhaustively grows attached even-spin face sets `E` (even twoj≥2) touching active links and records every fusion-valid state.

**Validation against earlier report.** Parsing all valid `(O,E)` outputs (`analyze_pairs.py`), canonicalising full spin configs under the 64-element group, and filtering gives exactly **109 pair orbits / 4,488 supports at total cost≤16** (106 `∂E≠0` orbits / 4,408 supports plus 3 old-support `∂E=0` orbits / 80 supports) - exactly earlier report's independent totals. `verify_cost16.py` independently evaluates all 109 orbit representatives (spin_reduce + reduced-network DSU fallback) and reproduces all nine earlier report missing monomial sums exactly (`2/81, 2/81, 1/8, 1/108, 1/32, 1/144, 9/32, 7/48, 349/256`; `VERIFY_COST16 PASS`).

**New cost-18 connected-O orbits.** 393 orbits / 20,528 supports, all with `∂E≠0` (none is an old-support configuration). Exact amplitudes (`cost18_sr.jsonl`: 376 via earlier report `spin_reduce`; `cost18_fails_reduced.jsonl`: 17 via degree-2 reduction then exact DSU, cross-checked on orbit 0 against full DSU at 1/10368) aggregate to:

| monomial `∏ρ_{n/2}` | orbits | supports | exact amplitude sum |
|---|---:|---:|---:|
| `ρ_{1/2}⁸ ρ_1⁵` | 13 | 448 | `10/243` |
| `ρ_{1/2}¹⁰ ρ_1⁴` | 4 | 192 | `23/1296` |
| `ρ_{1/2}¹² ρ_1³` | 6 | 112 | `7/1152` |
| `ρ_{1/2}¹⁴ ρ_1²` | 44 | 2,304 | `3/32` |
| `ρ_{1/2}¹⁶ ρ_1` | 326 | 17,472 | `275/512` |

**Disconnected-`O` caveat closed.** Closed odd bubbles must have boundary zero. Through cost 16 with `O1` area≥4, closed connected supports of area≤12 are: cubes (area 6), two face-sharing cubes (area 10), and two edge-sharing cubes (area 12); two disjoint cube bubbles are also possible. Because every unequal pair of adjacent bubble faces creates a defect edge that only an even face can compensate, and a face shares at most one link with a bubble, the defect-edge count exceeds the available even-face budget for every non-all-fundamental bubble labelling through cost 18; only all-half bubbles need checking. Exhaustive link-disjoint, link-distance-pruned searches over all bubble positions (quotiented by the `O1` stabilizer; `gen_disconnected.py`, `gen_disc_other.py`, `analyze_disc.py`, `analyze_disc_other.py`) give:
- minimal cube bubble: 4 connected orbits / 144 supports: `((1,10),(2,4))` two orbits (amplitudes `1/10368` each, total `1/216`) and `((1,16),(2,1))` two orbits (amplitude `0`);
- area-10 boxes, area-12 edge-sharing pairs, two-cube bubbles: 132 raw valid E outputs but **0 connected full configs** (all non-connected; `kept connected orbits 0`).

**Cost-18 connected-odd final inventory:** 397 orbits, 20,672 supports; monomial sums:
`(1,8),(2,5): 10/243` (448); `(1,10),(2,4): 29/1296` (240); `(1,12),(2,3): 7/1152` (112); `(1,14),(2,2): 3/32` (2,304); `(1,16),(2,1): 275/512` (17,568).

## 3. Full corrected series and Borel leading log (`PROVED` finite algebra)

Leading `β¹⁸` contribution of the new cost-18 monomials: `Σ C ∏ 1/(2^{n}n!) = 36757/32614907904`. Adding old-support full `β¹⁸`, earlier report's cost≤16 missing-tail correction `−12025021/2283043553280`, and this new term:

\[
[\beta^{18}]E_{c1}^{(\mathrm{connected\text{-}odd,}\le18)}
=-\frac{7963164917}{547930452787200}=-1.453316725962785\times10^{-5}.
\]

`checks.py` independently re-derives the exact Bessel-ratio series through β²⁰ with Fraction arithmetic, reproducing corrected β¹⁰…β¹⁶ (`1153/2211840`, `−185797/849346560`, `1692667/11890851840`, `51396613/11415217766400`), old full `β¹⁸`, the new cost-18 term and the final full coefficient.

For each monomial `C∏ρ_{n/2}`, `πC_log = −2C∏(n+1)^{m}N_odd`. New cost-18 `K=3,860,480`, so corrected cumulative through cost 18 is
`K = 32,035,216 (old full cost≤18) + 2,104,704 (earlier report cost≤16 missing) + 3,860,480 (new cost-18) = 38,000,400`, i.e. `C_log=−38,000,400/π` (strictly negative; no finite-order cancellation). This supersedes the old-series leading-log value `−32,035,216/π` for the connected-odd expansion; higher jet terms are owned by the Borel/Stokes computation lane.

## 4. Reproducibility and scope

Pure Python 3 stdlib + C99 (`esearch.c`, `pmap_build.c`). `checks.py` → `checks.log`: **23 PASS / 0 FAIL**. Logs: `audit_area18.log`, `verify_cost16.log`, `aggregate18.log`, `esearch_heavy.log`, `esearch_rest.log`, `eval_fails_reduced.log`, `analyze_disc.log`, `analyze_disc_other.log`, `gen_disconnected.log`, `gen_disc_other.log`. Tables: `cost18_amplitudes.csv`, `cost18_sr.jsonl`, `cost18_fails_reduced.jsonl`, `disc_amplitudes.json`, `pair_orbits.json`, `disc_pair_orbits.json`.

**Labels:** finite area-18 audit, connected-odd cost≤18 inventory, exact amplitudes, full corrected `β¹⁸`, and corrected leading-log `K`: `PROVED` (exact enumeration/algebra); actual 4D SU(2) Wilson existence, H2, mass-gap, full all-area Borel cancellation, area-20 and higher coefficients: `OPEN`. No toy or finite-graph result is presented as an actual 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
