# report - R12 polymer / independence-polynomial frontier: mixed-sheet erratum, repaired hybrid certificates to 0.5403, and exact cube-graph Shearer/clique thresholds

**Slot:** report (Reserve 3; Opening 11 / R12 non-KP polymer frontier)
**Date:** 2026-12-23
**Labels:** `PROVED` (exact finite combinatorics or exact rational interval arithmetic here), `PROVED-CONDITIONAL` (named imports), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

## 0. Verdict at a glance

| # | Result | Label |
|---:|---|---|
| 1 | **Exact 78-neighbour cube compatibility graph re-derived independently:** 1062 edges, neighbour degrees `{22:12,24:48,34:6,42:12}`, shared links with central cube `{1:60,4:18}`; 12 link-cliques of 11 neighbours; 356 maximal cliques `{3:8,7:96,9:240,11:12}`; independence polynomial `1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸` (532,956 independent sets, α=8). Sturm sequence proves 8 simple positive roots of `P(-x)`, smallest modulus `∈(0.02419025249351126, 0.02419025249351127)`. | `PROVED` |
| 2 | **Exact Shearer/clique threshold chain** (rational Bessel enclosures, outward-rounded interval arithmetic): `β_KP∈[1.40259554,1.40259555]`, `β_Shearer∈[1.40434814,1.40434815]`, `β_Dobrushin(w=1/77)∈[1.71788964,1.71788965]`, `β_local-zero∈[1.96162046,1.96162047]`, clique-tree surrogate `β_*∈[1.94881523,1.94881524]`, tree uniqueness `β_U∈[2.14494024,2.14494025]`; `w_cube(2.2)=0.04016581965518684`, local `P(w_cube(2.2))=8.786124232...`. | `PROVED` exact brackets; surrogate/ceilings are method-relative (`OPEN` as general no-go) |
| 3 | **New `COUNTEREXAMPLE`/erratum to report's "exact F≤16 low terms":** the hybrid `(G2-rest)` list omits mixed-sheet supports. Complete F=12 mixed family: all 36 translation classes of 10-plaquette mod-2 supports each have exactly one admissible extra doubled plaquette (`k_q=2`, others `k=1`), 11 plaquettes, 20 links, exact sheet-weight total coefficient `12` (connected `260/27`), Prop A26 bound `72`. Through a fixed link: 180 supports, aggregate coefficient **2160** `a_1 u^10`; through fixed plaquette coefficient `792`. Missing term `R_mixed=2160 a_1 u^10 q_eff^11 Ψ^20` (`≈7.8×10^-8` at `β_W=0.539`). | `PROVED` exact enumeration/weights |
| 4 | **Second missing-family witness at F=16:** the 3-cube rod (`3×1×1` box boundary, n=14, L=28) has two interior equator plaquettes; each lift (`k_q=2`) has 15 plaquettes, 32 states, total coefficient `12` (`260/27` connected). Thus report's F=16 list is also incomplete (this family is tiny, `≈2×10^-11` per through-link aggregate). F=14: no admissible extra lift found on cube/box supports and none on the explored n=12 classes; exhaustive F=14/16 classification remains `OPEN`. | `PROVED` witness; completeness `OPEN` |
| 5 | **Exact interval certificates for the repaired hybrid profile beyond 0.539** (same profile as report, plus `R_mixed`; `u,a_1` rational Bessel enclosures; exact wrapping): `β_W=0.5395, 0.5400, 0.5402, 0.5403` pass with exact first `T_0=14816, 43047, 140984, 296881`, margins `2.205e-4, 1.007e-4, 5.282e-5, 1.362e-5`, gap lower bounds `4.57e-5, 1.57e-5, 4.80e-6, 2.28e-6`. | exact arithmetic `PROVED`; window conclusion `PROOF SKETCH WITH GAPS` (Lemma-3 count) and `PROVED-CONDITIONAL` on v4 tree identities + `(FC≤16)` + low-order completeness |
| 6 | **Exact profile-ceiling bracket:** `T(F_s,q_s=1)` is increasing in `F_s∈(0,1)`, so `T(a)>b` on `[a,b]` certifies `T(F_s)>F_s` throughout. Exact interval subdivision proves infeasibility for all `F_s∈(0,1)` at `β_W=0.5404` (162 distinct rational evaluations) and `0.5405`; numerical maximum of the repaired profile is `β_W≈0.5403515`. Hence `[0.5403,0.5404]` brackets the exact profile ceiling. | `PROVED` arithmetic; ceiling for this profile only |
| 7 | **OPEN blockers (explicit):** the `F≥18` tail `(12/5)(5x)^18/(1-5x)` still uses the refuted report Lemma-3 map count (`3·5^{F-1}`; report counterexamples A/B ratios 5.24, 6.57); F=14/16 mixed-sheet completeness is not finished; no crossover and no actual 4D Wilson weak-coupling/mass-gap consequence is claimed. | `OPEN` |

No actual 4D SU(2) Wilson theorem, no breakthrough claim is made, and no Clay mass-gap claim is made here. Everything is finite strong-coupling combinatorics/conditional arithmetic.

---

## 1. Exact local cube graph, clique data and Shearer thresholds

`src/cube_graph_shear.py` (independent pure stdlib; `logs/cube_graph_shear.log`, `tables/cube_graph_shear.json`) builds the 78 unit 3-cubes sharing a link with a fixed cube in `Z⁴`, the induced incompatibility graph (share a link), maximal cliques by Bron-Kerbosch with pivot, the exact independence polynomial by deletion-contraction with memoisation, a rational Sturm sequence for `P(-x)`, and exact Bessel-interval root brackets.

- Graph: 78 vertices, 1062 edges, degree histogram `{22:12,24:48,34:6,42:12}`, shared-link histogram with central cube `{1:60,4:18}` (incidence `12·11=60+4·18=132`).
- Cliques: 12 link-cliques of size 12 including the central cube (11 neighbours each), covering all 78 neighbours; all maximal cliques: 356, sizes `{3:8,7:96,9:240,11:12}`.
- Independence polynomial: `P(w)=1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸`; total 532,956; α=8.
- Sturm: 8 positive roots of `Q(x)=P(-x)`; smallest magnitude in `(0.02419025249351126, 0.02419025249351127)`.
- Thresholds for `w_cube(β)=4(I_2/I_1)^6` (exact rational enclosures, M=28 Bessel series):

| threshold | `w` | `β` bracket |
|---|---:|---:|
| KP degree-only `1/(78e)` | `0.00471640309...` | `[1.40259554,1.40259555]` |
| Shearer `77^77/78^78` | `0.00474686443...` | `[1.40434814,1.40434815]` |
| Dobrushin `1/77` | `0.01298701299...` | `[1.71788964,1.71788965]` |
| clique-tree surrogate `(12/11)^12/121` | `0.02347887915...` | `[1.94881523,1.94881524]` |
| local independence root | `0.02419025249...` | `[1.96162046,1.96162047]` |
| regular-tree uniqueness `77^77/76^78` | `0.03600191816...` | `[2.14494024,2.14494025]` |

Scope: these sharpen the positive link-disjoint cube/box polymer KP route and its degree/Shearer/local-zero limits. The exact clique cover shows why a degree-only KP majorant has `78e w=8.516>1` at `β=2.2` and why the local polynomial zero still stops below `1.9617`; they are not a no-go for arbitrary signed/non-KP resummations, and we do not claim a general local-polynomial zero-free theorem for the full lattice gas (`OPEN`). The clique-tree surrogate is a heuristic probe, not a proved zero-free criterion.

## 2. Mixed-sheet F=12 erratum and exact repair term

### 2.1 The omission

report's hybrid `R_non^hyb` exact low-order terms are: doubled cube `108 a_1^6 q_eff^6 Ψ^12` (F=12), mod-2 seams n=12 `3680 u^12 q_eff^12 Ψ^23` (F=12), n=16 seams, then the F≥18 tail `(12/5)(5x)^18/(1-5x)`. This list has **no F=14/16 mixed multi-sheet term** and, at F=12, omits the **two-cubes-sharing-a-face mixed support**: a 10-plaquette box boundary with `k=1` on its 10 faces plus the interior equatorial plaquette with `k=2` (total sheet weight F=12). report's `multisheet_counts.csv` only counted uniform multi-sheet lifts (`k=2` on a whole cube), so this mixed pattern escaped the report import.

### 2.2 Exact enumeration (`src/mixed_box.py`, `src/mixed_lifts.py`)

- Single-support exact v4 sheet formula (`G2REST_ATTACK` / `SC_SERIES_ROUND2`):
  `w(K)=∏_p[(k_p+1)a_{k_p/2}/(k_p!2^{cyc μ_p})]·∏_l c(m_l)·2^{χ(K)}`, `c(m)=2^m/(m+1)!`, `χ=V−E+F`.
- Mixed-box support: 11 plaquettes, 20 links (16 degree-2, 4 degree-4), admissible (total link occurrences 2 or 4; max sheet ≤ half total); 32 admissible `(π,μ)` states; total coefficient `12` (`a` factors omitted), connected part `260/27` (20 states `(1,2)`, 10 `(1,0)`, 2 `(2,4)`); Prop A26 bound `4∏ρ(k_p)∏C_{m_l}=72`.
- Full F=12 lift classification (`src/mixed_lifts.py`): all 36 translation classes of 10-plaquette mod-2 closed supports (independently re-enumerated, matching report counts `36, Lsum=720, through_link=180, plaq01=60`) each have exactly one plaquette `q` whose four links lie in the support. Every lift `S∪{q}` with `k_q=2` is admissible and has total coefficient `12`. Aggregate through a fixed link: `Lsum_lift/4=180` supports, direct axis-0 sum confirms coefficient **2160** (through fixed plaquette coefficient 792). The 12 explicit box-orientation classes are a subset (60 supports, coefficient 720); the remaining 24 non-box 10-plaquette cubical spheres contribute 1440.
- **Exact corrected term:** `R_mixed = 2160 a_1 u^10 q_eff^11 Ψ^20`.

### 2.3 report baseline and repaired check at `β_W=539/1000`

Exact intervals (`src/profile_audit.py`, `logs/profile_certs.log`), `F_s=61/4000`, `q_s=1001/1000`:
- report baseline total `0.0148206456...`, margin `4.294e-4`, `T0=11613`;
- repaired total (adding `R_mixed`) `0.0148207238...`, margin `4.293e-4`; the missing term is `≈7.8×10^-8`, so the 0.539 window still passes with the same `T0=11613` and gap `≥5.833e-5`.

### 2.4 F=16 witness and F=14/F=16 status

- F=16 witness: the 3-cube rod boundary (`3×1×1` box, 14 plaquettes, 28 links) has two interior cross-section plaquettes whose 4 links all lie on the boundary; either `k=2` lift gives a 15-plaquette support with 32 states, total coefficient `12` (`260/27` connected). Aggregate for this rod family: 24 lift shapes, 168 supports through a fixed link, coefficient `2016 a_1 u^14` (`≈2.6×10^-11` in the repaired total at β≈0.54). Thus report's F=16 list is also incomplete, though numerically negligible.
- F=14: brute force over all multiplicity vectors on cube (6 faces) and box (10 faces) supports finds no admissible F=14 configuration except the single-sheet embedded table; no candidate lift was found on explored n=12 classes. A complete F=14/F=16 classification (including seam n=12 supports and pure-even supports of size 7-8) is `OPEN`.

## 3. Hybrid profile certificates and exact ceiling

`src/profile_audit.py` implements outward-rounded interval arithmetic (grid `10^-45`), rational Bessel enclosures, exact wrapping `128 F_s T^4 4097 q_s^{4T} ≤1`, and `src/ceiling_proof.py` proves infeasibility by monotone interval subdivision at `q_s=1` (which is the minimal-total point since `q_s>1` increases `q_eff`, `x` and every positive term).

| row | `β_W` | `F_s` | `q_s` | `total_hi` | margin | exact `T0` | `gap≥ln(63/32)/T0` |
|---|---:|---:|---:|---:|---:|---:|---:|
| report baseline | 0.539 | 61/4000 | 1001/1000 | 0.0148206456 | 4.294e-4 | 11613 | 5.833e-5 |
| repaired | 0.539 | 61/4000 | 1001/1000 | 0.0148207238 | 4.293e-4 | 11613 | 5.833e-5 |
| repaired | 0.5395 | 3771/250000 | 1251/1250 | 0.0148635165 | 2.205e-4 | 14816 | 4.572e-5 |
| repaired | 0.5400 | 14966/1000000 | 10003/10000 | 0.0148653372 | 1.007e-4 | 43047 | 1.574e-5 |
| repaired | 0.5402 | 14919/1000000 | 10001/10000 | 0.0148661755 | 5.282e-5 | 140984 | 4.805e-6 |
| repaired | 0.5403 | 15/1000 | 20001/20000 | 0.0149863842 | 1.362e-5 | 296881 | 2.282e-6 |

Ceiling: numerical maximum of the repaired profile is `0.5403515...` (`NUMERICAL`). Exact interval subdivision proves infeasibility for all `F_s∈(0,1)` at `β_W=0.5404` (`logs/ceiling_proof.log`), so the exact bracket is **`0.5403 ≤ β_profile^ceil ≤ 0.5404`** for this profile. This is a profile ceiling only: it is not a no-go for a different entropy/surgery profile or a non-polymer continuation, and it remains far below the first-strip endpoint `0.600203` and crossover `2.2`.

**Dependency labels (strict).** The rational certificate arithmetic and mixed-sheet enumeration are `PROVED` here. The conclusion `(G2-rest)` / `(M°)` at these windows is `PROOF SKETCH WITH GAPS` because the F≥18 tail imports the refuted Lemma-3 map count (`3·5^{F-1}`; report counterexamples A/B at F_K=6 and F=18), and is `PROVED-CONDITIONAL` on the quoted v4 tree/sheet identities, the `(FC≤16)` finite support list, and an eventual F=14/F=16 mixed-sheet completion. In particular, **do not cite the 0.539-0.5403 windows as unconditional or as proved without these named gaps**; the valid new progress beyond 0.539 is the exact repaired profile arithmetic and the exact ceiling bracket, not a closed Lemma 3.

## 4. Relation to lineage and external work

- Internal inputs audited/used read-only: report, report, report, report, report, report, report, report, report (`G2REST_ATTACK`), report (`SEAM_ENUMERATION`, `z4_mod2_final.json`), and v4 sheet/polymer identities as quoted there.
- The v4 multi-sheet wedge weights and Prop A26/Catalan algebra were checked independently on the cube, mixed box and 3-box examples; no unlicensed external code was copied. report's external survey (`the working archive`) confirms no external 4D weak-coupling polymer/independence-polynomial input is available; strong-coupling Lean templates (`bharathsrivats/fisher-lorentz-formalization`, Apache-2.0) and random-cluster/Higman literature have no 4D mass-gap theorem. No external work is claimed as proved here.

## 5. Files and reproduction

All writes under `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib.

```sh
cd [redacted]/yang-mills/the working archive
python3 -u src/cube_graph_shear.py      # ~5 s  -> logs/cube_graph_shear.log, tables/cube_graph_shear.json
python3 -u src/mixed_box.py             # <1 s  -> logs/mixed_box.log, tables/mixed_box.json
python3 -u src/enumerate_mod2.py 10     # ~9 s  -> tables/mod2_classes_10.json
python3 -u src/mixed_lifts.py           # ~6 s  -> logs/mixed_lifts.log, tables/mixed_lifts_n10.json
python3 -u src/profile_audit.py certs   # ~7 s  -> logs/profile_certs.log
python3 -u src/profile_audit.py cert5403 # ~33 s -> logs/profile_cert_05403.log
python3 -u src/ceiling_proof.py         # ~1 s  -> logs/ceiling_proof.log
```

- `src/cube_graph_shear.py` - exact local cube graph, independence polynomial, Sturm roots, threshold brackets.
- `src/mixed_box.py` - single-support exact sheet enumeration; `src/mixed_lifts.py` - complete F=12 lift aggregate and F=16 witness check.
- `src/enumerate_mod2.py` - mod-2 support exploration. For n≤10 it is complete and matches report exactly (4 cube classes, 36 box classes, Lsum 48/720, through_link 12/180, plaq01 4/60); at n=12 the first-odd-link BFS stops at closed sub-supports and reaches 118/165 classes, so only n=10 is used for the complete lift classification.
- External baseline context (not used as mathematical input): Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (<https://shoal.club/shoal/yang-mills-mass-gap>); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence; no files copied); report external survey `the working archive`.
- `src/profile_audit.py`, `src/ceiling_proof.py` - exact interval certificates and exact ceiling infeasibility.
- `logs/*.log`, `tables/*.json` - captured reproducible outputs.

**Structured summary:** `PROVED`: exact cube graph/clique/independence/Sturm data; exact F=12 mixed-lift enumeration and corrected coefficient 2160; exact repaired hybrid interval certificates 0.5395-0.5403 and exact infeasibility at 0.5404. `COUNTEREXAMPLE`/erratum: report F≤16 "exact" low-order list omits mixed F=12 supports (and F=16 rod lifts). `OPEN`: valid all-order multi-sheet tail, complete F=14/16 classification, pure-even supports, crossover 2.2, actual Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
