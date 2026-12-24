# Exact Torus Positivity Table for SU(2) Wilson Spin-Network Activities and Exact-RG Character Series Certification

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite computation): clean-room all-fundamental SU(2) spin-network amplitude evaluator passes 139/139 calibration and structural checks (single cube boundary `1/16`, two face-sharing cubes `1/256`, abstract nonorientable `K_5` `-1/256`, exact 2^4-torus cell counts 16/64/96/64/16, 64 cell boundaries each amplitude `1/16`).
  2. `PROVED` (exact finite table, extends the inherited 2^4-torus check): all **2764** lattice-translation-orbit classes of boundaries of subsets of at most **3** of the 64 3-cells on the cubical 2^4 torus have **strictly positive** exact all-fundamental amplitude: **2764 positive, 0 zero, 0 negative, 0 skipped**. Distribution: `1/4096` x 2544, `1/256` x 156, `1/1024` x 32, `1/2048` x 24, `1/16` x 4, `41/165888` x 4. Includes completion of the 4 previously heavy degree-histogram `(2^12, 4^12)` classes (branch `3^12 = 531441`), each exactly `41/165888 > 0`. Orbit counts by cell-subset size: k=1: 4; k=2: +156; k=3: +2604.
  3. `PROVED` (exact rational series, 2D model-class): independent degree-40 character-series certification passes 8/8 checks; reproduces `y(x)=x^2/2-x^4/6+11x^6/144-7x^8/180+241x^10/11520-2809x^12/241920+...`, the j=1 mismatch `-x^4/24 + x^6/24 - 161x^8/5760 + 23x^10/1440 + ...`, the j=3/2 mismatch `-x^6/72 + x^8/60 - 71x^10/5400 + ...`, the exact Peter-Weyl identity through degree 40, and new certified first mismatch coefficients j=2 at `x^8: -13/5760` and j=5/2 at `x^10: -43/172800`.
- **Scope:** finite 2^4-torus cubical spin-network positivity sub-route and exact 2D SU(2) character series only. No result here is an actual 4D SU(2) Wilson continuum, reflection-positivity-plus-gap, or Clay theorem; actual 4D SU(2) Wilson existence and mass gap remain `OPEN`.
- **Constants:** evaluator selftest PASS=139 FAIL=0; 2^4 torus V=16, E=64, F=96, C3=64, C4=16; 2764 translation-orbit boundary classes all positive; amplitude `41/165888` for the four `(2^12,4^12)` classes; exact-RG mismatches `-1/24` (j=1, x^4), `-1/72` (j=3/2, x^6), `-13/5760` (j=2, x^8), `-43/172800` (j=5/2, x^10).
- **Files:** `torus4_cert.py`, `torus4_k3.log`, `exact_rg_series.py`, `exact_rg_series.log` (pure Python 3 stdlib, exact `fractions.Fraction`, deterministic, no file/network reads in the evaluator or series checks).
- **One-line public summary:** An exact rational certification extends the all-fundamental SU(2) Wilson spin-network positivity table to all boundaries of up to three 3-cells on the 2^4 torus with no negative amplitude, and independently re-certifies and extends the 2D exact-RG Wilson-form obstruction series to degree 40.
- **Opening exploited:** the OPEN global lattice-embeddable positivity question recorded in the inherited spin-network certificate (finite positives stopped at 2^4-torus subsets of <=2 3-cells and Z^3 polycubes <=4; the k=3 torus run was unfinished), plus the 2D exact-RG character-series seed constants.
- **Ledger item moved:** C19-L1 (Constructive QFT/AQFT/OS route for 4D SU(2) Wilson), constructive spin-network / connected-support positivity sub-route: status stays `OPEN` for actual 4D Wilson, with a strictly larger certified all-positive exact finite table (k<=3 on 2^4 torus, 2764/2764 positive, 0 skipped) and a sharpened next-open lens (k>=4 torus subsets and general cubical 2-cycles); related 2D exact-RG seed constants independently confirmed and extended.

---

## 1. Exact evaluator and calibration

For a finite closed square complex of SU(2) Wilson faces, the all-fundamental connected-support coefficient is evaluated by the Temperley-Lieb/Weingarten slot formula: each face contributes four slots with signs `(+,+,-,-)`; each link of degree `m=2k` sums over pairings of its `2k` slots with weight `1/(k+1)!` (`m` must be even and <=6); closed alternating loops contribute `2` or `-2` according to loop parity and orientation signs. The clean-room implementation uses exact `Fraction` arithmetic, integer accumulated loop sums, and a fixed rational weight product per link. It reads no files and imports only the standard library.

The deterministic selftest checks 139 assertions, including:

- single unit-cube boundary amplitude `1/16`;
- two face-sharing cubes boundary `1/256`;
- two edge-touching cubes boundary `1/256`;
- abstract nonorientable `K_5` complex amplitude `-1/256`;
- genuine cubical 2^4-torus counts: 16 vertices, 64 positive-direction edges, 96 plaquettes, 64 3-cells, 16 4-cells;
- every 3-cell boundary is a 12-link degree-2 cycle of amplitude `1/16` (64/64);
- face-cell incidence constant 4 and edge-face incidence constant 6.

Result: `SELFTEST ok=139 fail=0` (`torus4_k3.log`).

## 2. Exact boundary positivity table on the 2^4 torus

The 2^4 torus is decomposed with all positive-direction cubical cells. There are 64 3-cells `(x,m)`, `x in Z_2^4`, `m in {0,1,2,3}`. We enumerated all subsets of at most 3 cells modulo the 16 translations of `Z_2^4`, deduplicated their mod-2 boundary masks, and evaluated every representative exactly.

| k (3-cell subset size) | combinations | new translation-canonical boundary classes | cumulative |
|---:|---:|---:|---:|
| 1 | 64 | 4 | 4 |
| 2 | 2016 | 156 | 160 |
| 3 | 41664 | 2604 | 2764 |

All 2764 classes are closed 2-cycles (every link has even degree; degree histograms include `(2,12)`, `(2,16)`, `(2,20)`, `(2,24)`, `(2,28)`, `(2,32)`, `(2,36)`, seam classes with 4-links and the 32 classes `(2^27,4^3,6^1)`). Exact amplitude distribution:

| exact amplitude | number of translation-orbit classes | sign |
|---:|---:|---|
| `41/165888` | 4 | positive |
| `1/4096` | 2544 | positive |
| `1/2048` | 24 | positive |
| `1/1024` | 32 | positive |
| `1/256` | 156 | positive |
| `1/16` | 4 | positive |

Totals: **positive 2764, zero 0, negative 0, skipped 0**; `SUMMARY PASS=139 FAIL=0`. The four `(2^12,4^12)` classes are the previously uncomputed heavy cases with pairing branch `3^12 = 531441`; each evaluated exactly to `41/165888 > 0`. This extends the inherited finite table (which had completed only subsets of at most two 3-cells on this torus) to all subsets of at most three 3-cells, with no negative lattice-embeddable support found. It does not prove global cubical positivity: subsets of four or more 3-cells, general closed cubical 2-cycles on the torus, and arbitrary Z^4 embeddings remain outside this computation.

## 3. Exact-RG character series certification (2D model-class)

Using exact rational power series through degree 40 for `c_j(x) = (2j+1) I_(2j+1)(2x)/x`, `b_j = c_j^2/(2j+1)`, `q(y)=c_(1/2)(y)/c_0(y)`, and formal inverse `y(x)` defined by `q(y(x))=b_(1/2)(x)/b_0(x)`:

- `b_(1/2)/b_0 = x^2/2 - x^4/6 + x^6/18 - 13x^8/720 + 11x^10/1920 + ...`;
- `y(x) = x^2/2 - x^4/6 + 11x^6/144 - 7x^8/180 + 241x^10/11520 - 2809x^12/241920 + 6809x^14/1036800 + ...`;
- mismatch for j=1: `-x^4/24 + x^6/24 - 161x^8/5760 + 23x^10/1440 - 15343x^12/1814400 + 62623x^14/14515200 + ...`;
- mismatch for j=3/2: `-x^6/72 + x^8/60 - 71x^10/5400 + 11x^12/1260 - 229x^14/43008 + ...`;
- new mismatch for j=2: `-13x^8/5760 + 7x^10/2160 - 4363x^12/1451520 + 1343x^14/580608 + ...`;
- new mismatch for j=5/2: `-43x^10/172800 + 103x^12/241920 - 9371x^14/20321280 + ...`;
- Peter-Weyl identity `sum_j c_j(x)^2 = c_0(2x)` holds exactly through degree 40.

All 8 assertions pass (`exact_rg_series.log`: `SUMMARY PASS=8 FAIL=0`). This independently confirms the inherited constants `-1/24` and `-1/72` and extends the certified mismatch table to j=2 and j=5/2; the 4D analogue is not proved.

## 4. Reproducibility and scope

Commands (pure Python 3 standard library, deterministic):

- `python3 torus4_cert.py selftest` -> `SELFTEST ok=139 fail=0`;
- `python3 torus4_cert.py 3` -> table above (`torus4_k3.log`);
- `python3 exact_rg_series.py 40` -> `SUMMARY PASS=8 FAIL=0` (`exact_rg_series.log`).

**Red-team/scope checks.** The evaluator is calibrated at four independent exact values including a negative abstract complex; torus cell counts and incidences are verified; every boundary is checked to be a cycle before evaluation; branch limits are explicit and no class is skipped in the final table. The torus result concerns exact finite 2^4-torus connected-support amplitudes, not the 4D continuum transfer matrix, reflection positivity, mass gap, or 4D SU(2) Wilson existence. The series result concerns 2D SU(2) exact-RG Wilson-form closure, not the 4D six-plaquette fusion problem. Both open leaves are recorded as `OPEN` for the next wave.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
