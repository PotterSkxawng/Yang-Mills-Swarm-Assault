# earlier report - Certified Computation 1: independent support/spin-network audit and a missing `E_c1` sector

**Role:** independent certified-computation audit of exact series/support/spin-network and combinatorial data.
**Labels:** `PROVED` (finite exact algebra / computer-assisted enumeration), `COUNTEREXAMPLE` (explicit refutation of an inherited exact-series formula), `OPEN` (scope caveats and all actual 4D SU(2) Wilson statements). All results are exact finite strong-coupling graph/spin-network statements; no actual 4D SU(2) Wilson existence, `(H2)`, `(BL)`, or mass-gap theorem is claimed.

---

## 0. Verdict at a glance

1. **Independent support enumeration reproduces the earlier working reports area-16 data exactly.** A new symmetry-reduced boundary-XOR enumerator (`enum_sym.c`, 64-element stabilizer of the coarse 2×2 loop, canonical visited memo) found **433 orbit representatives**, expanding to **20,413 connected supports** with area histogram `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568}` and orbit counts `{4:1, 8:1, 10:4, 12:12, 14:76, 16:339}`. Every support passes boundary and connectivity checks; the expanded set is set-equal to both `earlier report` and `earlier report` area-16 lists (0 differences). An independent exact SU(2) evaluator (`myspin.py`, Weingarten/J-pairing with rollback mod-4 DSU, validated against direct S³ quaternion-moment contraction `moments.py`) re-evaluated all 433 all-half orbit representatives and reproduced every distribution and sum exactly: `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096` (`tables/allhalf_orbits.csv`).
2. **`COUNTEREXAMPLE` - the inherited "exact connected-surface series through β¹⁶/β¹⁸" omits even-spin faces with nonzero mod-2 boundary.** The old expansion sums only over supports `S` with `∂S = ∂P` and assigns higher spins to patches inside `S`. It misses valid spin networks with odd-spin faces `O` satisfying `∂O = B0` and even-spin (integer-spin) faces `E` satisfying **`∂E ≠ 0`**, attached along links of `O`. Minimal instance at activity cost 10: 16 area-8 supports `O` plus one spin-1 face `Q` whose four boundary links lie in the link set of `O`; each amplitude is `1/128` (verified by two independent evaluators), total coefficient of `ρ_{1/2}^8 ρ_1` is **`1/8`** (old formula predicts 0). Exhaustive cost≤10 search confirms these are the only missing configurations at order 10.
3. **Corrected exact series through β¹² and connected-support corrections through β¹⁶.** Accounting for all connected-odd configurations with cost≤16 changes:
   - `β¹⁰`: `509/1105920 → 1153/2211840` (`+1/16384`; exact, exhaustive cost≤10);
   - `β¹²`: `−165277/849346560 → −185797/849346560` (`−19/786432`; exact: no additional cost-12 missing configurations found; disconnected minimal-cube bridges vanish/absent);
   - `β¹⁴`: `1515833/11890851840 → 1692667/11890851840` (`+12631/849346560`);
   - `β¹⁶`: `−3427667/11415217766400 → +51396613/11415217766400` (sign flip; all connected-odd configurations cost≤16 exhaustively enumerated; residual disconnected closed components of area≥8 not fully classified - see §4 caveat).
   The β⁴, β⁶, β⁸ coefficients are unchanged. The Borel leading-log cumulative cost≤16 changes from `−8,372,560/π` to `−10,477,264/π` (`missing total K = 2,104,704`).
4. **Secondary inherited-text erratum:** `earlier report`'s "cumulative corrected leading-log coefficient through cost 16 = `−688,976/π`" omits the area-16 all-half target `7,683,584/π = 2·16·240112/π`; the two totals sum to the correct old-support cumulative `8,372,560/π` (confirmed by `earlier report/earlier report/earlier report`).
5. **224/224 exact combinatorial checks pass** (`combinatorial_cert.py`, pure stdlib): seam `W_actual=64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831`), `R_w=4n'^3−18n'^2+28n'−15` (`1,65,369,1105`; corrected from stale typo), Krawtchouk eigenvalues `(1535,−91,−25,5,−1)`; 2D SU(2) torus raw `Z_1=1+β/4+β²/6+5β³/192+β⁴/120` and `D_n=2/137` roots `0.0145898005, 1.0255995853, 2.7251055970` for `n=1,2,3`; product-Gaussian aligned-pair formula `2(1−2/n')²/(3+10/n')→2/3`; R9 `/4` vs `/16` optimizer; channel exponent `σ=max(7−w,7−d+κ)`; 463 monomials / 23 pairings; finite-group defect; Wilson `W_n=0` centre mixtures.

---

## 1. Independent support/orbit audit

- Enumerator: `src/enum_sym.c` (C stdlib). Uses 64 symmetries preserving the target 2×2 boundary loop: `D4` on the base plane around center `(1,1)` times signed swaps of the two transverse coordinates. It performs boundary-XOR DFS with closed-bubble continuation, memoising canonicalised plaquette sets. Output: 433 canonical orbit representatives, 433 closures, `visited=7,747,615`.
- Expansion/verification: `src/expand_and_verify.py` expands orbits under the 64-element group and verifies every support: 20,413 unique supports, 0 boundary failures, 0 connectivity failures, set-equal to both prior area-16 enumerations; orbit sizes sum exactly 20,413 and orbits are disjoint. Tables: `tables/orbit_table.csv`, `tables/area_counts.csv`, `data/supports_16.txt`.
- Exact evaluator: `src/myspin.py` expands characters in the fundamental character `t=χ_{1/2}` and integrates fundamental link entries by SU(2) pairing sums with J/ε constraints mod 4. `src/moments.py` is a separate S³ quaternion-moment tensor-contraction evaluator (exact rational moments, min-fill contraction). Cross-checks include `∫χ_{1/2}⁴=2`, area-4 `1/8`, cube `1/16`/`1/81`, and all listed spot checks.
- All-half re-evaluation (`src/eval_allhalf.py` → `tables/allhalf_orbits.csv`, `logs/eval_allhalf.log`): all 433 orbit representatives evaluated; weighted distributions match expected exactly at every area (`area16: 7160×1/32768 + 3136×1/8192 + 6272×1/2048 = 15007/4096`).

---

## 2. Missing even-spin sector (counterexample to old `E_c1` formula)

### 2.1 Minimal explicit counterexample at cost 10

Take `O` = any of the 16 area-8 connected supports with `∂O = B0` (each is the 2×2 block with one face replaced by a 5-face cap) and `Q` = the missing block face (all four boundary links of `Q` lie in the link set of `O`). Label all 8 faces of `O` with spin `1/2` (`twoj=1`) and `Q` with spin `1` (`twoj=2`), plus the external boundary loop (`twoj=1`). At every link the SU(2) fusion condition holds (`[2,1,1]` or `[2,2]`). The exact spin-network integral is

\[
A = \int \chi_{1/2}(V_P)\prod_{f\in O}\chi_{1/2}(U_f)\,\chi_1(U_Q)\,dU = \frac{1}{128}
\]

for every pair (verified with `myspin.py` and independently with `moments.py`); 16 pairs sum to `1/8`. Thus the coefficient of `ρ_{1/2}^8 ρ_1` is `1/8`, omitted by the old `∂S=∂P` support expansion.

Exhaustive cost≤10 search (`src/missing_cost10.py`, `logs/missing_cost10.log`): over all 275 odd-face configurations of cost≤10 (all supports area≤10 with odd labels), all even-face insertions of total cost≤10 give **exactly these 16 configurations**. Hence the true β¹⁰ coefficient is `509/1105920 + [β¹⁰](1/8 t1^8 t2) = 509/1105920 + 1/16384 = 1153/2211840`.

### 2.2 Exhaustive connected-support enumeration through cost 16

`src/esearch.c` (forced-frontier growth on exposed/failing links, canonical visited states) covered all 16,530 odd-face configurations with cost≤16 and budget≥2 (out of 131,542 connected-odd label configurations total), producing 4,488 valid even-face insertions. Removing insertions with `∂E=0` (which are exactly the old-support configurations: only the 80-support case A `(1,4),(2,6)` family at cost 16) leaves **4,408 missing configurations with `∂E≠0`**, splitting into **106 symmetry orbits** (sum of orbit sizes 4,408; every image lies in the list). All orbit-representative amplitudes were evaluated exactly (`src/eval_missing16.py`, `tables/missing_even_orbits.csv`; heavy `(1,3),(2,5),(3,1)` orbit evaluated by S³ moments, giving `1/648` per config). Weighted sums by spin monomial:

| monomial `∏ ρ_j` | total cost | orbit sizes sum | configs | amplitude sum |
|---|---:|---:|---:|---:|
| `ρ_{1/2}^8 ρ_1` | 10 | 16 | 16 | `1/8` |
| `ρ_{1/2}^{10} ρ_1^2` | 14 | 48 | 48 | `1/32` |
| `ρ_{1/2}^{12} ρ_1` | 14 | 576 | 576 | `9/32` |
| `ρ_{1/2}^4 ρ_1^5` | 14 | 16 | 16 | `2/81` |
| `ρ_{1/2}^{10} ρ_1^3` | 16 | 16 | 16 | `1/144` |
| `ρ_{1/2}^{12} ρ_1^2` | 16 | 320 | 320 | `7/48` |
| `ρ_{1/2}^{14} ρ_1` | 16 | 3368 | 3368 | `349/256` |
| `ρ_{1/2}^8 ρ_1^4` | 16 | 32 | 32 | `1/108` |
| `ρ_{1/2}^3 ρ_1^5 ρ_{3/2}` | 16 | 16 | 16 | `2/81` |

No additional missing configurations occur at total cost 12 (searches over all connected odd supports with budget≤8 and all minimal closed-cube bridges found none; all 4488 connected insertions have total cost 10, 14, or 16). Note the old case-A and case-B mixed terms are correctly reproduced by the old-support part (case A appears among `∂E=0` configs; case B has no even faces).

### 2.3 Corrected series (`src/series_cert.py`)

Exact Fraction Bessel-ratio expansion (independent reimplementation) reproduces all old coefficients through β¹⁸ and adds the missing monomials:

```
power   old coefficient             missing correction       corrected (connected-odd)
4       1/128                       0                        1/128
6       -1/768                      0                        -1/768
8       1/1536                      0                        1/1536
10      509/1105920                 1/16384                  1153/2211840
12      -165277/849346560           -19/786432               -185797/849346560
14      1515833/11890851840         12631/849346560          1692667/11890851840
16      -3427667/11415217766400     65267/13589544960        51396613/11415217766400
18*     -2733896513/136982613196800 -12025021/2283043553280  -3455397773/136982613196800
```

`*` β¹⁸ row contains only cost≤16 monomial contributions; full β¹⁸ also requires missing cost-18 insertions (not enumerated here). The old β¹⁶ value is refuted: the old supporting expansion omits the explicit cost-10 term, and the connected-support enumeration gives a sign flip at β¹⁶.

Borel leading-log `C_log = −K/π` (t=2) adds the missing monomials with total `K = 2,104,704` (largest: `ρ_{1/2}^{14}ρ_1` `K=1,876,224`; `ρ_{1/2}^{12}ρ_1^2` `K=129,024`; `ρ_{1/2}^{12}ρ_1` `K=82,944`; etc.). Old-support cumulative `K=8,372,560`; connected-support corrected `K=10,477,264`, still strictly positive (no cancellation).

---

## 3. Inherited errata reconciliation

- **New (this slot, `COUNTEREXAMPLE`):** old boundary-support `E_c1` series misses even-spin faces `E` with `∂E≠0` (first at cost 10, 16 configs, `+1/8 ρ_{1/2}^8 ρ_1`); all old β¹⁰…β¹⁶/β¹⁸ `E_c1` values and Borel cumulative through cost 16 must be updated as above.
- **`earlier report` Borel cumulative erratum:** `earlier report` lists scaled targets `16,512,13440,14784,637952,11520,10752` summing to `688,976`, and calls `−688,976/π` the "cumulative through cost 16"; it omits area-16 all-half `7,683,584/π = 2·16·240112/π`. Correct old-support cumulative is `−8,372,560/π`, matching `earlier report`, `earlier report`, `earlier report`, `earlier report`.
- **Clean inherited data:** old earlier report/earlier report/earlier report area≤16 support/orbit/amplitude data, all-half distributions, and old mixed cost-16 amplitudes are independently confirmed; `W_actual`/`R_w` polynomials confirmed (R_w stale printed values flagged in `earlier report` are already corrected); 2D SU(2) normalization and thresholds confirmed.

---

## 4. Scope caveats / OPEN

- β¹⁰ and β¹² corrections are exhaustive over all spin configurations (including the disconnected odd-support check at cost≤12).
- β¹⁴ and β¹⁶ corrections are exhaustive over all **connected** odd-face supports (the standard support universe of the old expansion) and all even insertions attached to them. Disconnected odd components (main support plus a disjoint closed odd 2-cycle bridged only through even faces) were checked explicitly for the minimal cube: 928 link-disjoint cubes near the block with budget≤6 give 0 valid bridging insertions; closed odd components of area≥8 and other disconnected combinations remain a residual scope caveat for β¹⁴/β¹⁶ (they cannot affect β¹⁰/β¹²).
- The old-support (connected-surface) Borel conclusions remain structurally unchanged: every finite missing term still has nearest singularity t=2 and positive cumulative K; actual 4D SU(2) Wilson `(H2)`, `(BL)`, continuum/mass gap remain `OPEN`.

---

## 5. Files and reproducibility (all under `the working archive report/`)

- `src/enum_sym.c` (compile `cc -O2 -o src/enum_sym src/enum_sym.c`; run `./src/enum_sym 16 data/orbit_reps_16.txt`) → `data/orbit_reps_16.txt`; `src/expand_and_verify.py` → `tables/orbit_table.csv`, `tables/area_counts.csv`, `data/supports_16.txt`, `logs/expand_verify.log`.
- `src/myspin.py`, `src/moments.py`; `src/eval_allhalf.py` → `tables/allhalf_orbits.csv`, `logs/eval_allhalf.log` (all 433 orbits, all match).
- `src/missing_cost10.py` → `logs/missing_cost10.log` (cost≤10 exhaustive: 16 configs, sum `1/8`).
- `src/gen_ocfg.py 16` → `data/o_configs_16.txt`, map; `src/esearch.c` (`cc -O2 -o src/esearch src/esearch.c`; run `./src/esearch data/e_configs_16.txt < data/o_configs_16.txt 2> logs/esearch16.log`) → `data/e_configs_16.txt`; `src/gen_gmap.c` → `data/gmap.bin`; `src/eval_missing16.py` → `tables/missing_even_orbits.csv`, `logs/eval_missing16_light.log` (plus heavy orbit `(1,3),(2,5),(3,1)` amplitude `1/648` by `moments.py`).
- `src/series_cert.py` → `tables/series_corrected.csv`, `data/missing_monomial_sums.json`, `logs/series_cert.log`.
- `src/combinatorial_cert.py` → `logs/combinatorial_cert.log` (224 PASS / 0 FAIL).
- `REPORT.md` - this report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
