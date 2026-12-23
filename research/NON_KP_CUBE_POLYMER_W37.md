# Non-KP cube-polymer frontier: exact 78-neighbour compatibility polynomial, support-data audit, and `(G2-rest)` local ceiling

**Scope:** strong-coupling / polymer-method frontier for 4D SU(2) lattice Wilson theory; fixed-coupling conditional statements only. **No actual 4D SU(2) Wilson mass-gap or weak-coupling step is proved; the Clay problem remains open.**

**Labels:** `PROVED` (exact finite/interval arithmetic here), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `CEILING` (method/profile ceiling, not a universal no-go).

## 1. Exact cube compatibility graph (`PROVED`)

A unit 3-cube in `Z^4` has **78** distinct unit-cube neighbours sharing at least one of its 12 links: 18 share a 2-face (4 links) and 60 share one link. The induced incompatibility graph on the 78 neighbours has **1062 edges**, degree distribution `{22:12, 24:48, 34:6, 42:12}`, 12 link-cliques of size 11 among neighbours (12 including the central cube), **356 maximal cliques** with size distribution `{3:8, 7:96, 9:240, 11:12}`, independence number **8**, and exact independence polynomial

`P(w)=1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸`

(532,956 independent sets).

**New exact root certificate (`PROVED`):** the rational Sturm sequence of `P(-x)` gives 8 distinct real roots on the negative axis (all roots of `P` are simple real negative). The smallest root magnitude is `0.024190252494` (bracketed exactly); the full ordered magnitudes are `0.024190252494, 0.050278407361, 0.116575467321, 0.236287481279, 0.495271478973, 0.761361339748, 2.539749778106, 4.250917545946`.

## 2. Shearer / clique / uniqueness thresholds (`PROVED` interval arithmetic)

With `u=I_2(β_W)/I_1(β_W)` and cube activity `w_cube=4u^6` (`β_W=4β` in the standard Wilson convention):

| threshold | exact value | β bracket where `w_cube(β)=threshold` |
|---|---:|---:|
| Kotecký-Preiss `1/(78e)` | `0.004716403092` | `[1.402595540, 1.402595550]` |
| Shearer `77^77/78^78` | `0.004746864429` (`1.006458595×` KP) | `[1.404348140, 1.404348150]` |
| clique surrogate `(12/11)^12/121` | `0.023478879146` (`4.97813×` KP) | `[1.948815230, 1.948815240]` |
| hard-core Δ-tree uniqueness `77^77/76^78` | `0.036001918164` (`7.633342075×` KP) | `[2.144940240, 2.144940250]` |
| smallest local polynomial zero `|w₀|` | `0.024190252494` | `[1.961620400, 1.961620500]` |

At `β_W=2.2`: `u=0.464479025270`, `w_cube=0.040165819655`, `P(w_cube)=8.78612423`; the physical activity exceeds the nearest local zero magnitude by factor `>1.6604`. All degree-only, Shearer, clique-surrogate, local-zero and regular-tree uniqueness obstructions remain below crossover `β_W≈2.2`. Local zeros alone do not prove a lattice singularity; overlap-aware/resummed non-KP methods remain `OPEN`.

## 3. Support data through area 14-16 (`PROVED` row-audit; completeness `OPEN`)

Audit of the exact finite local `Z^4` support table (4810 rows, fillings by `≤5` unit cubes, deduplicated by boundary) verifies:

- Embedded counts through a fixed plaquette orientation `(0,1)`: `N_p(6,10,12,14,16)=(4,60,90,1092,2772)`. The quoted v4 values `(4,60,80,1092,2728)` differ by `+10` at 12 and `+44` at 16 (5-cube completions).
- Non-embedded first occurs at 12 plaquettes: 120 isolated-seam classes `(6,6)`; **no seam classes at 14**; at 16: 2880 isolated seams `(6,10)` plus 216 meeting-seam classes (`192` `(6,10)`, `24` `(1,5,5,5)`).
- Seam-rooted through a fixed seam link: `30` at weight 12; `720` isolated plus `120` meeting at weight 16 (`840` total), matching v4 Prop. A32.
- Exact positive activities: `ΣB_exact=1920` at 12 isolated seams; `46080+44800/9` at 16 seams; `ΣB_pos_conn=640` at 12 isolated seams, `15360+30464/9` at 16.
- Completeness against fillings with `≥6` cubes (`S16`/`S24`) remains **OPEN**. Prior support-search pruning bugs (missing closed supports at area 11) are repaired without changing the minimum admissible sheet weight `F≥12`.

## 4. Multi-sheet counting gap (`COUNTEREXAMPLE`, `PROVED` count)

The bound `#components through a link ≤ 3·5^{F-1}` used for the `F≥18` non-embedded tail is false for multi-sheet components:

- weight `F_K=6`: `12·2^12 = 49,152 > 3·5^5 = 9,375` (ratio `5.2429`);
- weight `F=18`: `12·(6·3·2^5)·6^12 = 15,045,919,506,432 > 3·5^17 = 2,288,818,359,375` (ratio `6.5736`).

Therefore the conditional `(G2-rest)` hybrid certificate at `β_W=0.539` (and descendants using the same tail) is **`PROOF SKETCH WITH GAPS`**, requiring a weighted multi-sheet entropy bound keeping the `ρ(k)`/`c(m)` suppression; the unweighted count overcounts multi-sheet families by large factors though their actual weights are tiny.

## 5. Exact profile boost and local ceiling (`PROVED` arithmetic; method-scoped)

For the optimistic hybrid profile (exact embedded/support and `n=12,16` seam terms through `F≤16`, plus the optimistic 5-choice tail from `F≥18`), exact `Fraction` Bessel enclosures certify:

| β_W | F_s | q_s | total upper bound | margin | exact first T0 (wrap holds at T0, fails at T0−1) |
|---:|---:|---:|---:|---:|---:|
| `0.5390` | `61/4000` | `1001/1000` | `0.0148206456` | `4.294e-4` | `11613` |
| `0.5395` | `3771/250000` | `1251/1250` | `0.0148634380` | `2.206e-4` | `14816` |
| `0.5400` | `7483/500000` | `10003/10000` | `0.0148652587` | `1.007e-4` | `43047` |
| `0.5402` | `14919/1000000` | `10001/10000` | `0.0148660970` | `5.290e-5` | `140984` |

All satisfy the exact wrapping condition `128 F_s T^4 4097 ≤ q_s^{4T}`; these certify the stated profile scalar at those rational parameters (subject to the multi-sheet/support gaps above; not actual-Wilson results).

**Local ceiling (`PROVED` for this profile family):** an outward-rounded integer-interval argument certifies the optimistic hybrid profile infeasible for every `F_s∈(0,1)` and `q_s>1` at `β_W=0.54036` (also at `0.54037-0.5404`). Hence the profile maximum lies rigorously in `[0.5402, 0.54036]`, below the first-strip endpoint `0.600203` and factor `≈4.07` below crossover `2.2`.

**What moves it:** exact support/activity data at `F=18,20,22`, a repaired weighted multi-sheet entropy bound, and a proved all-order growth bound `μ≤4.64` (observed finite `≈2.43`; endpoint needs `n_0=24` exact seam data); crossover `2.2` needs a genuinely nonperturbative / block-exact / signed nonlocal input (`OPEN`).

## 6. External context and credits

From the 2026-12-23 external survey: no external result closes or directly bounds the 4D SU(2) weak-coupling steps (`E/H1/H2/P`), and no external non-KP cube compatibility polynomial calculation was found. External strong-coupling/LSI windows are far below the internal frontier (rStation papers `#2` `β_W<1/8`, `#11` `<9/56`, `#10` `<1/9`, `#4` purity `1/69`, gap `≥1.658/β0` at `1/450`, AI-generated/unrefereed; cite URLs only). Shen-Zhu-Zhu give `β_W<1/12`; Piazza-Shen arXiv:2610.35286 give 2D SU(N) Wilson volume-uniform LSI at all coupling; Misumi arXiv:2612.00849 treats SU(2) on `R²×T²` with 't Hooft flux, not `R⁴`. Random-cluster/Potts and Higman searches give no Yang-Mills mass-gap input.

Reusable Lean/method context (not 4D pure-YM proofs): `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; machine-checked strong-coupling Wilson area law/exponential clustering, `4n|β_W|<1`, zero `sorry`, explicitly not Clay); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`) and Armstrong `balaban-lean` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0) and `scottnarmstrong/yang-mills-informalization` (Apache-2.0). Existence/statement context: an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no uniqueness or mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, do not copy); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (`V-2`,`V-5`) verification protocol; KITP Working Group statements 3-4.

**Credits:** internal campaign prior calculations referenced above (support enumeration, hybrid profile, multi-sheet counterexamples) are from the same private research programme; external credits and licences as listed. No unlicensed material is copied. All claims remain fixed-coupling/profiled; the 4D SU(2) Wilson mass gap is `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
