# Exact rational 4D Z2 anisotropic twisted-ratio table, cubic-threshold obstruction, and crossing/ordering certificates

## Integrator card

- **Exact claims and labels:**
  1. `PROVED` (finite exact, 4D Z2 lattice gauge transfer model; **not** actual 4D SU(2) Wilson): independent cycle-space/homology construction produces exact integer positive transfer blocks on spatial `2x1x1`, `3x1x1`, `2x2x1` (tetragonal `S_2` boxes) and a `1x1x1` cubic control. For rational `th = tanh(beta/2)` in `{1/10, 1/5, 1/3, 1/2}` and time depth `n`, all 7 twist ratios `r_{k,n}` and 8 sector probabilities `p_{e,n}` are exact rationals; the neutral trace `z_n`, total normalized trace `X_n = log Tr R^n`, and Perron brackets are certified rational intervals. 154 rows pass exact Walsh identities/inversion, `p_e > 0`, strict zero-flux dominance `p_0 > p_e` (`e != 0`), and `z`/`Z` consistency. Cross-checks: exact brute-force 4D partition function on `2x1x1x1`; exact equality with an independently written free-link gauge-fixed transfer construction on `2x1x1` and `3x1x1` (both `p_e` and `r_k`); exact agreement with inherited published rational samples to 12 digits; inherited constants `c`, `delta`, `r_min`, `r_all`, `r_13`, `r_23`, `r_1c(0)` reproduced.
  2. `COUNTEREXAMPLE` (finite exact 4D Z2 `S_2` anisotropic box; **not** actual SU(2)): the cubic `S_3` single-axial sufficient threshold does not transfer to an anisotropic `S_2` box using the long-axis twist alone. Headline row `(2x1x1, th=1/10, n=4)`: `z_4 <= A = 2.408128154e-6 < delta`, `r_{100,4} = 10828541456280801/10828592656280801 = 0.999995271777078... >= r_1c(A) <= 0.999920229981325`, and even `r_{100,4} >= r_all(0) <= 0.999860499586`, yet `Z_4 in [1.011406224460600, 1.011406224460600] > e^c in [1.000122077763383, 1.000122077763383]`, i.e. `X_4 > c = 1/8192`. The unconstrained short-axis twists remain far below threshold (`r_010 = r_001 = 0.98869517... < r_min <= 0.999755874276`). There are 46 such certified witness rows in the grid (29 on `2x1x1`, 17 on `3x1x1`), all passing the stronger `r_all(0)` bound. Cubic `1x1x1` control: 0 violations among all `X > c` rows.
  3. `PROVED` (finite exact certified crossing table, 4D Z2 model): first certified `X_n <= c` time depths are `1x1x1`: `n=16 (th=1/5)`, `32 (1/3)`, `64 (1/2)`; `2x1x1`: `n=8 (1/10)`, `24 (1/5)`, `96 (1/3)`, `384 (1/2)` (certified `X>c` at `n=383` and `X<=c` at `n=384`); `3x1x1`: `n=32 (1/5)`, no crossing by `n=64` for `th=1/3, 1/2`; `2x2x1`: no crossing by `n=8` for `th=1/3, 1/2`. All earlier scanned depths are certified `X > c`.
  4. `PROVED` on the certified grid (finite exact, 4D Z2 model): no flux-vacuum switching (`p_0 > p_e` strictly, all 154 rows); the dominant nonzero sector is the short-direction doublet `{(0,1,0),(0,0,1)}` for `2x1x1` and `3x1x1`, the short singleton `(0,0,1)` for `2x2x1`, and the symmetry-degenerate weight-1 triplet for cubic `1x1x1`; exact symmetry-protected equalities hold on every row; no genuine sector switching occurs across the scanned time depths or couplings. Only symmetry-protected ties are present.
  5. `OPEN`: actual 4D SU(2) Wilson principal-box `z_N`, `r_{k,N}`, sector gaps `E_{e,0}`, anisotropic switching, `(P_sec)`, `(B_0)`, continuum sector budgets and mass gap. The finite-group Z2 results are a benchmark and shape-scope obstruction, not a proof of any SU(2) statement.
- **Scope:** finite exact 4D Z2 lattice gauge transfer matrices on small spatial tori (`1x1x1`, `2x1x1`, `3x1x1`, `2x2x1`), rational couplings, integer time depths; exact rational arithmetic and certified rational Collatz-Wielandt intervals. Actual 4D SU(2) Wilson dynamics are untouched and remain open.
- **Constants:** `c = 1/8192`; `delta = e^c - 1 = 1.220777633837711e-4` bracketed to width `< 1e-45`; `r_min = (1-delta)/(1+delta) <= 0.999755874276`; `r_all = (7-delta)/(7(1+delta)) <= 0.999860499586`; `r_13 <= 0.999877937138`; `r_23 <= 0.999902349710`; `r_1c(0) <= 0.999918624759`; witness exact `r_long = 10828541456280801/10828592656280801`, `z_4 <= 2.408128154e-6`, `Z_4 > 1.01140622`, `e^c > 1.000122077763383`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS = 37, FAIL = 0`; pure Python 3 stdlib, deterministic, no file reads, no floating point in certified assertions).
- **One-line public summary:** Exact rational 4D Z2 anisotropic transfer tables (154 certified rows) expose a sharp obstruction: the cubic single-axial twist threshold fails on an `S_2` anisotropic box even when the long-axis twist passes every cubic bound, while the exact crossing-time and sector-ordering tables show no flux-vacuum or genuine switching and isolate symmetry-protected ties; actual 4D SU(2) Wilson remains open.
- **Opening exploited -> result -> ledger status change:** the anisotropic 4D Z2 exact rational transfer reduction and short-direction factorization, shape-resolved LP thresholds, the cubic principal-box reduction `(B_0)` with sharp one-axial threshold `r_1c(A)`, and the unfinished earlier exact-table attempt (which crashed before completing its threshold/witness analysis) -> complete independent exact table, exact anisotropic `S_2` counterexample to transferring the cubic single-axial threshold, sharp crossing certificates and exact ordering classification -> **ledger items moved:** C04-L5 (anisotropic boxes and switching, finite-group certified layer) from seed factorization/partial rational samples to a complete certified table + shape-scope obstruction + no-switching/ordering verdict on the grid; C04-L1 (twisted ratios `r_{k,N}` and neutral trace `z_N`) from unfinished finite-group table to completed certified benchmark/obstruction, while the actual-Wilson principal-box target remains `OPEN`; C04-L3 supporting shape-scope obstruction (a single axial twist is insufficient on anisotropic `S_2` boxes).

---

## 1. Setting and exact construction (`PROVED`, finite exact)

Consider the 4D Z2 Wilson lattice gauge model on a spatial 3-torus `L_x x L_y x L_z` with one time direction, equal spatial and temporal rational coupling `th = tanh(beta/2)` (so `s = e^beta = (1+th)/(1-th)` and `t = tanh(beta) = 2th/(1+th^2)`). The transfer matrix on gauge-invariant spatial link configurations is represented in the cycle-space/homology basis:

- Vertex set `V = L_x L_y L_z`, edge set `E = 3V` (positive coordinate directions only), plaquette set `P = 3V` (three coordinate planes at each site, with degenerate length-1 plaquettes contributing zero boundary).
- `Z_cycles`: all edge subsets with zero boundary, `|Z_cycles| = 2^{E-V+1}`; cycle-space homology `h : Z_cycles -> (Z_2)^3` is computed by reduction modulo the plaquette-boundary span with wrap-loop representatives for the three directions. Each homology sector `h` contains `2^{E-V+1}/8` cycles.
- For twosided/thickened cellular boundary maps, `D[k] = sum_{S : boundary(S)=k} q^P th^{|S|} = sum p^{|S|} q^{P-|S|}` (`th=p/q`) and `K[c] = A^{|c|} B^{K_max-|c|}` with `t = A/B` and `K_max = max_c |c|`. The sector block is the symmetric integer matrix
  `M_h[i,j] = sum_c D[gamma_i xor gamma_c] K[gamma_c] D[gamma_c xor gamma_j]`, where `gamma_1, ..., gamma_n` are the cycles of sector `h`.
- A direct brute-force check of the 4D partition function on `2x1x1x1` at `th=1/10` gives exact equality `Z_brute * 2^{E_4} = raw Tr T` (`E_4 = 8`, `P_4 = 12`, `Z_brute = 0.016477466029...`), fixing all scalar normalizations. The relative scalar cancels in `p_e`, `r_k`, `z_n` and `X_n = log Z_n`.

In this basis, for each integer time depth `n >= 1`, with `m_h(n) = Tr(M_h^n)` and `m_tot(n) = sum_h m_h(n)`:

- sector probabilities `p_h(n) = m_h(n)/m_tot(n)` are exact rationals;
- twist ratios `r_k(n) = sum_h (-1)^{h.k} p_h(n)` are exact rationals for all 7 nonzero `k in (Z_2)^3`;
- the Perron root `rho` of the full transfer matrix is bracketed by exact rational Collatz-Wielandt bounds `rho_lo <= rho <= rho_hi` (positive integer power vector, exact quotient `(Av)_i/v_i`), so `Z_n = m_tot(n)/rho^n` and `z_n = m_h0(n)/rho^n - 1` lie in certified rational intervals;
- `X_n <= c` is certified iff `m_tot/rho_lo^n <= e^c_lo`, and `X_n > c` iff `m_tot/rho_hi^n > e^c_hi`, using the exact rational Taylor bracket `e^c in [E_LO, E_HI]`.

**Structure checks (`checks.py` S1):** `2x1x1`: `V,E,P = 2,6,6`, 32 cycles in 8 sectors of 4; `3x1x1`: `3,9,9`, 128 cycles in 8 sectors of 16; `2x2x1`: `4,12,12`, 512 cycles in 8 sectors of 64; `1x1x1`: `1,3,3`, 8 one-dimensional sectors. All blocks are symmetric and entrywise strictly positive; exact coordinate-swap symmetries (y<->z on `2x1x1`, `3x1x1`; x<->y on `2x2x1`) are verified on exact traces of powers.

**Independent cross-check (`checks.py` S2):** a second, gauge-fixed free-link transfer construction (`T[a,b] = K[a xor b] s^{-2 pneg(b)}` on gauge-fixed link representatives, flux blocks by orbit sums) was written independently. On `2x1x1` at `th=1/5` and `th=1/3` and on `3x1x1` at `th=1/5`, for `n=1,2`, the exact rational sector probabilities and all 7 twist ratios agree **identically** with the cycle-space construction. Exact rational samples also match the inherited published 12-digit values (e.g. `2x1x1 th=1/5 n=1`: `r_100 = 0.742268041237...`, `r_010 = 0.197530864198...`, `r_111 = 0.028962142746...`; `3x1x1 th=1/5 n=1`: `r_100 = 0.89233419466...`, `r_010 = 0.0877914951989...`, `r_111 = 0.00687752894738...`), and `Z_n` intervals contain `exp(X_n)` of the published table.

---

## 2. Certified exact table (`PROVED`, finite exact; 4D Z2 benchmark, not actual SU(2) Wilson)

`checks.log` contains the complete 154-row table (every row printed for `2x1x1`, `2x2x1`, `1x1x1`; selected depths for `3x1x1`), with exact Walsh checks on every row. Representative rows (decimals display certified rationals; `X>c` / `X<=c` are exact decisions):

| shape | `th` | `n` | `X` verdict | `Z_n` interval | `z_n` interval | `r_100` | `r_010=r_001` | `r_011` | `r_110=r_101` | `r_111` |
|---|---:|---:|---|---|---|---:|---:|---:|---:|---:|
| 2x1x1 | 1/10 | 1 | X>c | [2.1157193325, 2.1157193325] | [0.0673482817, 0.0673482817] | 0.92453542 | 0.44812512 | 0.20081613 | 0.41430755 | 0.18566162 |
| 2x1x1 | 1/10 | 4 | X>c | [1.0114062245, 1.0114062245] | [0.0000024081, 0.0000024081] | 0.99999527 | 0.98869517 | 0.97751815 | 0.98869050 | 0.97751353 |
| 2x1x1 | 1/10 | 8 | X<=c | [1.0000598128, 1.0000598128] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99994018 | 0.99988038 | 0.99994018 | 0.99988038 |
| 2x1x1 | 1/5 | 1 | X>c | [3.6722260159, 3.6722260159] | [0.1469059800, 0.1469059800] | 0.74226804 | 0.19753086 | 0.03901844 | 0.14662084 | 0.02896214 |
| 2x1x1 | 1/5 | 16 | X>c | [1.0005533387, 1.0005533387] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99944689 | 0.99889408 | 0.99944689 | 0.99889408 |
| 2x1x1 | 1/5 | 24 | X<=c | [1.0000092020, 1.0000092020] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99999079 | 0.99998159 | 0.99999079 | 0.99998159 |
| 2x1x1 | 1/3 | 1 | X>c | [5.2852090818, 5.2852090818] | [0.0967841112, 0.0967841112] | 0.47058823 | 0.06250000 | 0.00390625 | 0.02941176 | 0.00183823 |
| 2x1x1 | 1/3 | 64 | X>c | [1.0002636288, 1.0002636288] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99973642 | 0.99947291 | 0.99973642 | 0.99947291 |
| 2x1x1 | 1/3 | 96 | X<=c | [1.0000030264, 1.0000030264] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99999697 | 0.99999394 | 0.99999697 | 0.99999394 |
| 2x1x1 | 1/2 | 16 | X>c | [2.7816584514, 2.7816584514] | [0.0000000000, 0.0000000000] | 0.99841669 | 0.19963759 | 0.03985516 | 0.19932150 | 0.03979206 |
| 2x1x1 | 1/2 | 383 | X>c | [1.0001240816, 1.0001240816] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99987592 | 0.99975187 | 0.99987592 | 0.99975187 |
| 2x1x1 | 1/2 | 384 | X<=c | [1.0001209823, 1.0001209823] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99987902 | 0.99975807 | 0.99987902 | 0.99975807 |
| 3x1x1 | 1/5 | 1 | X>c | [5.7859427026, 5.7859427026] | [0.6194714523, 0.6194714523] | 0.89233419 | 0.08779149 | 0.00770734 | 0.07833935 | 0.00687752 |
| 3x1x1 | 1/5 | 16 | X>c | [1.0067425414, 1.0067425414] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99329136 | 0.98662773 | 0.99329136 | 0.98662773 |
| 3x1x1 | 1/5 | 32 | X<=c | [1.0000226547, 1.0000226547] | [0.0000000000, 0.0000000000] | 0.99999999 | 0.99997734 | 0.99995469 | 0.99997734 | 0.99995469 |
| 2x2x1 | 1/3 | 1 | X>c | [7.7504322473, 7.7504322473] | [0.2704855864, 0.2704855864] | 0.13787962 | 0.13787962 / 0.00390625 | 0.00053859 | 0.03053389 | 0.00011927 |
| 2x2x1 | 1/2 | 8 | X>c | [5.4736824800, 5.4736824800] | [0.0000000000, 0.0000000000] | 0.20608376 | 0.20608376 / 0.00122153 | 0.00025173 | 0.04758824 | 0.00005813 |
| 1x1x1 | 1/5 | 1 | X>c | [2.6545289030, 2.6545289030] | [0, 0] | 0.44444444 | 0.44444444 / 0.44444444 | 0.19753086 | 0.19753086 | 0.08779149 |
| 1x1x1 | 1/5 | 16 | X<=c | [1.0000006879, 1.0000006879] | [0, 0] | 0.99999954 | 0.99999954 / 0.99999954 | 0.99999908 | 0.99999908 | 0.99999862 |

(For `2x2x1`, columns `r_010=r_001` do not hold: `r_010=r_100` by x<->y symmetry and `r_001` is separate; the table entry lists `r_010 / r_001`. Exact values are in `checks.log`.)

All 154 rows satisfy exact inverse Walsh identities `p_e = (1/8) sum_k chi_e(k) r_k`, `p_0 = (1/8)(1 + sum_{k != 0} r_k)`, `p_flux = (1/8) sum_k (1-r_k)`, `p_e > 0`, `p_0 > p_e` strictly, and `z = p_0 Z_n - 1` interval consistency.

---

## 3. Anisotropic obstruction to the cubic single-axial threshold (`COUNTEREXAMPLE`, finite exact 4D Z2; not actual SU(2))

The cubic principal-box reduction proves: on a cubic spatial box (`S_3` symmetry), if `z_N <= A < delta` and the axial twist class satisfies `r_1 >= r_1c(A) = 1 - (delta-A)/((3/2)(1+delta))`, then `X_N <= c`. The proof uses the cubic symmetry identification of the three axial twist classes and the shape orbit LP constant `K_{S3}({1}) = 3/2`.

On the anisotropic `2x1x1` `S_2` box, the three axial twists are not tied: only `r_010 = r_001` holds (short axes), while `r_100` (long axis) is independent. The certified row `(2x1x1, th=1/10, n=4)` gives:

- `A := z_hi = 0.000002408128154 < delta` (certified `z_4 <= A`);
- `r_100 = 10828541456280801/10828592656280801 = 0.999995271777078...`;
- `r_1c(A) <= 1 - (2/3)(delta_lo - A)/(1+delta_lo) = 0.999920229981325...`;
- even the strictest cubic all-seven threshold `r_all(0) <= 0.999860499586...` is passed by `r_100`;
- nevertheless `Z_4 in [1.011406224460600, 1.011406224460600] > e^c in [1.000122077763383, 1.000122077763383]`, hence `X_4 > c`.

The remaining twists certify why no contradiction arises: `r_010 = r_001 = 0.98869517... < r_min <= 0.999755874276`, `r_011 = 0.97751815...`, `r_110 = r_101 = 0.98869050...`, `r_111 = 0.97751353...`. On a `S_2` box a spanning set of twists including the short direction is indispensable; one axial class alone is blind to the other directions. In total 46 witness rows are certified (29 on `2x1x1`; 17 on `3x1x1`), all strong (`r_long >= r_all(0)`). On the cubic `1x1x1` control there are **0** violations among all `X > c` rows, consistent with the cubic theorem.

This is a shape-scope obstruction inside exact 4D Z2 gauge theory, not an actual SU(2) counterexample. It proves that any shape-uniform invocation of the cubic single-axial threshold on anisotropic `S_2` boxes is invalid already in a positive finite-group 4D lattice gauge model, and it gives the exact mechanism (missing short-axis twist input).

---

## 4. Certified crossing-time table and sector ordering (`PROVED` finite exact on the grid)

**Crossing times (`checks.py` S5).** For each `(shape, th)`, the table gives the first scanned `n` with certified `X_n <= c`; every earlier scanned `n` is certified `X_n > c`:

| shape | `th=1/10` | `th=1/5` | `th=1/3` | `th=1/2` |
|---|---:|---:|---:|---:|
| `1x1x1` | - | 16 | 32 | 64 |
| `2x1x1` | 8 | 24 | 96 | 384 (`n=383` still `X>c`) |
| `3x1x1` | - | 32 | >64 | >64 |
| `2x2x1` | - | - | >8 | >8 |

For `2x1x1, th=1/2`, the extended consecutive scan pins the crossing sharply: `Z_383 = 1.0001240816... > e^c = 1.0001220778...` (`X>c`) and `Z_384 = 1.0001209823... <= e^c` (`X<=c`). Finite-group boxes at moderate coupling require large time depth; nothing here is a principal-box `N -> infinity` statement.

**Sector ordering and switching separation.** On every one of the 154 rows, exact rational arithmetic gives `p_0 > p_e` for every nonzero sector `e`: no flux-vacuum sector-probability switching exists in this anisotropic 4D Z2 model, matching the general finite-`N` actual-Wilson no-switching theorem under twist positivity. For nonzero sectors:

- `2x1x1` and `3x1x1` (`y<->z` symmetry): dominant nonzero sector is always the short-direction doublet `{(0,1,0),(0,0,1)}`, with exact symmetry-protected equality `p_010 = p_001`; it strictly beats the long-direction sector `(1,0,0)` on every row (e.g. at `2x1x1, th=1/2, n=16`: `p_001 = p_010 = 0.23984618... > p_100 = 0.00028482...`).
- `2x2x1` (`x<->y` symmetry, short `z`): dominant nonzero sector is always the short singleton `(0,0,1)`, strictly beating the long-direction pair `(1,0,0),(0,1,0)`.
- Cubic `1x1x1`: weight-1 sectors form the exact symmetry-protected `S_3` triplet.

Within the scanned grid the dominant symmetry orbit never changes with `n` or `th`; all ties are exact symmetry-protected equalities. No genuine thermal switching is observed. Actual 4D SU(2) anisotropic principal-box switching remains `OPEN`; the finite-group verdict is a clean exact benchmark for the symmetry-protected/thermal distinction.

---

## 5. Reproducibility, scope, and remaining `OPEN` items

Run from this directory:
```
python3 checks.py > checks.log 2>&1
```
Output: `PASS = 37, FAIL = 0`, `ALL CHECKS PASSED` (pure Python 3 stdlib; deterministic; reads no files; no floating-point value enters any certified assertion). Sections: S0 constants/thresholds; S1 model structure + exact brute-force 4D partition check; S2 independent free-link exact cross-check + inherited decimal samples; S3 certified 154-row table with exact Walsh checks; S4 anisotropic obstruction witnesses + cubic control; S5 crossing-time table + exact sector ordering; summary.

**Labels (final):** `PROVED`: finite exact 4D Z2 transfer construction, rational table, Walsh identities, certified Collatz-Wielandt `z`/`X` intervals, crossing certificates, exact symmetry-protected sector equalities and no-switching verdict on the grid. `COUNTEREXAMPLE`: 46 anisotropic `S_2` witness rows where the cubic single-axial sufficient criterion holds on the long-axis twist yet `X > c`, in the finite-group 4D Z2 model only. `OPEN`: all actual 4D SU(2) Wilson principal-box quantities `z_N(s)`, `r_{k,N}(s)`, `E_{e,0}`, anisotropic Wilson switching, sector-resolved `(P_sec)`, `(B_0)`, continuum sector budgets, Smith `E`, and the mass gap.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
