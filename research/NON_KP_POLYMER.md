# report - B1 Breach-Direct: Opening 11 (R12 non-KP polymer frontier)

**Slot:** report · **Role:** B1 Breach-Direct · **Wave:** report · **Status:** complete (fixed-β strong-coupling / exact-combinatorics results only; actual 4D SU(2) Wilson mass gap untouched and `OPEN`).

**Scope and labels.** `PROVED` = exact finite integer/rational computation or exact algebra verified in this slot with reproducible pure-stdlib code; `PROVED-CONDITIONAL` = exact arithmetic conditional on explicitly named imported v4 tree/sheet identities and finite-count inputs; `NUMERICAL` = float diagnostics; `CEILING` = no-go/upper bound for a named method family, not a theorem about actual Wilson. No top-tier/a candidate result or Clay claim.

---

## 0. Verdict at a glance

1. **Exact 78-neighbour cube compatibility polynomial independently rebuilt and extended (`PROVED`).** The unit 3-cube in `Z^4` has 78 link-sharing cube neighbours (18 face-sharing with 4 shared links, 60 single-link), 1062 edges, degree distribution `{22:12, 24:48, 34:6, 42:12}`, independence polynomial
   `P_78(w) = 1 + 78w + 1941w² + 19624w³ + 88479w⁴ + 183258w⁵ + 170107w⁶ + 62136w⁷ + 7332w⁸`
   (total 532,956 independent sets, independence number 8, clique number 11 among neighbours / 12 with the central cube). New exact data: the **bivariate compatibility polynomial** in face-sharing `x` and single-link `y` (all coefficients in `tables/cube_compat_bivar.csv`; e.g. `x`-degree ≤2), 356 maximal cliques with size distribution `{3:8, 7:96, 9:240, 11:12}`, the 12 link-cliques `K_11` cover 606 edges (not 792; they overlap) and leave 456 extra edges, and edge type counts `LL=480, FL=456, FF=126`.
2. **Sturm-certified local roots and sharpened local Shearer/clique ceilings (`PROVED` exact arithmetic + rational enclosures).** All 8 roots of `P_78` are real negative (exact rational Sturm sequence; 8 positive roots of `P_78(-x)`), with nearest zero modulus `r_0 ∈ [0.024190252494, 0.024190252495]` (bracket width `10^-14` in the root bisection). Exact rational enclosures give:
   `β_KP = 1.402595540094`, `β_Shearer = 1.404348147438` (`w_S=77^77/78^78=1.00645859 w_KP`), clique-tree surrogate `w_c=(12/11)^12/121` → `β_c = 1.948815232292`, and the **exact local-zero ceiling** `β_loc = 1.961620460494`. All local/degree/clique refinements are strictly below the crossover `2.2` (gap `0.23838`); degree-only Shearer raises the cube-KP ceiling only by `+0.00175`.
3. **Support/count audit through areas 6-16 (`PROVED` exact re-aggregation; independent BFS check).** Independent re-aggregation of all 4,810 rows of the report `Z^4` mod-2 support enumeration reproduces every stored class count, `Lsum`, `seam_axis0`, `plaq01`, `B_exact`, `B_pos_conn`, `B_pos_all` exactly: classes `6:4`, `10:36`, `12:45+120`, `14:468`, `16:1041+2880+216`; through-fixed-link counts `12, 180, 960, 3276, 32256`; through-fixed-plaquette `N_p = (4,60,90,1092,2772)`. Corrected rooted BFS (`search_corrected.py 11`) independently reproduces report's `n≤11` closed-support counts (`2` at 6, `26` at 10, `0` at 7/8/9, `17` at 11; no prune). **New correction to the low-F list used by the hybrid certificate:** report's `F≤16` list omits the non-mod-2 `n=11, F=12` family (26 translation classes, profile `16×deg2 + 4×deg3`, witness `k=(1,1,2)`, min admissible `F=12`). Using the proved universal weight bound `4x^F`, the total omitted contribution through a fixed link is at most `520·4·x^12 = 1.21×10^-7` at `β_W=0.5402` (only `1.4%` of the new certificate margin `8.49×10^-6`). Other non-mod-2 `F=14,16` families are not fully classified in report; see OPEN caveat in §4.
4. **New exact hybrid `(G2-rest)` / `(M°)` certificate at `β_W = 0.5402` (`PROVED-CONDITIONAL`).** With `β_W = 2701/5000 = 0.5402`, `F_s = 119/8000 = 0.014875`, `q_s = 4001/4000 = 1.00025`, `q_eff = 1.030684818…`, `Ψ = 1.010015992…`, `u_hi = 0.1334373044…`, `x = 0.1403006359…`, exact Fraction evaluation of the report hybrid bounds gives
   `S_emb = 0.0012579533048`, `R_non = 0.0136085546644`, total `= 0.0148665079692 < F_s` (margin `+8.492031×10^-6 > 0`), and exact first wrapping integer **`T_0 = 52439`** (`wrap` holds at `52439`, fails at `52438`; `g(1)>1` and `T_0` lies in the decreasing tail). Thus `(M°)` holds for all `T ≥ 52439` with lattice gap `≥ log(63/32)/52439 = 1.29178×10^-5`, **conditional** on the quoted v4 Lemma A37/Prop. A27/Round-3 sheet→support tree identities and on the `F≤16` finite completeness input `(FC≤16)` (including the corrected low-F list above). This pushes the certified hybrid window beyond report's `0.539`.
5. **Certified local ceiling of the hybrid profile at `β_W = 0.5404` (`PROVED` exact interval subdivision).** For every `F_s ∈ (0,1)` and `q_s > 1`, the hybrid necessary condition `S_emb+R_non ≤ F_s` fails at `β_W = 5404/10000 = 0.5404`: exact rational interval subdivision on `F_s` using `u_lo(0.5404)` and monotonicity in `q_s` proves `S_lower(F_s) > F_s` everywhere (`317` subintervals; `F_max ≈ 0.115124` where `5x=1`). Hence the hybrid profile ceiling lies in `(0.5402, 0.5404]` (float maximum ≈ `0.5403`), far below the first-strip endpoint `0.600203` and crossover `2.2`. The report crossover no-go (embedded-only profile cap `0.684128 < 2.2`) remains the sharp profile statement; pushing to `0.600203` needs a proved non-embedded growth `μ ≤ 3.816` from `F=12` or exact/bounded non-embedded terms through `F_0=27` with the `μ=5` map count.

---

## 1. Exact cube compatibility graph and polynomial (`PROVED`)

Code: `src/cube_compat.py` → `logs/cube_compat.log`, `tables/cube_compat.json`, `tables/cube_compat_bivar.csv`.

- 78 neighbours verified independently in `Z^4` (18 share a 2-face/4 links, 60 share 1 link); 12 links per cube; 78 distinct cubes containing a link with the fixed cube; 1,062 edges; degree distribution `{22:12,24:48,34:6,42:12}`; independence number 8; max clique among neighbours 11 (12 including central cube).
- Independence polynomial coefficients `[1,78,1941,19624,88479,183258,170107,62136,7332]` (sum 532,956) reproduced exactly by exact recursion.
- Bivariate refinement `P_78(x,y)` (x = face-sharing, y = single-link): exact coefficients in `tables/cube_compat_bivar.csv`. Example slices: x-coefficients from 0 to 2 only; e.g. `[x^2] = 27 + 300y + 1458y^2 + 3468y^3 + 3339y^4`, `[x^1] = 18 + 624y + 6864y^2 + 30144y^3 + 57294y^4 + 44592y^5 + 10368y^6`, `[x^0] = P_60(y)` with coefficients `[1,60,1290,12460,56877,122496,122176,51768,7332]`.
- Maximal cliques: 356 total, sizes `{3:8, 7:96, 9:240, 11:12}`; the 12 link-cliques `K_11` cover 606 distinct edges, leaving 456 extra edges; edge types `LL=480, FL=456, FF=126`.

## 2. Shearer/clique refinements and local ceilings (`PROVED` arithmetic; see `src/shearer_clique.py`)

- Exact rational interval Bessel module `src/exact_bessel.py` (positive-term series + geometric tail).
- Exact Sturm certificate on `P_78(-x)` over `Q`: 8 positive roots, i.e. all roots of `P_78` are real negative; root brackets (midpoints): `0.024190252494, 0.050278407361, 0.116575467321, 0.236287481279, 0.495271478973, 0.761361339748, 2.539749778106, 4.250917545946`. Nearest-zero modulus `r_0` bracketed to `10^-14`.
- Exact ceiling brackets (`w_cube(β)=4u(β)^6`, `u=I_2/I_1`, monotone bisection + exact Bessel enclosures):
  | refinement | threshold `w` | `β_W` ceiling |
  |---|---:|---:|
  | KP degree-78 (`1/(78e)`) | `0.004716403092` | `1.402595540094` |
  | Shearer (`77^77/78^78`) | `0.004746864429` | `1.404348147438` |
  | clique-tree surrogate `(12/11)^12/121` | `0.023478879146` | `1.948815232292` |
  | exact local zero modulus `r_0` | `0.024190252494` | `1.961620460494` |
  All ceilings are `< 2.2` (local-zero gap `0.238380`). Combined with report's cube+box refined KP no-go `β_W^‡ = 1.3888205932 < 1.4`, any local/degree/clique-only refinement fails at crossover `2.2`; degree-only Shearer cannot even pass `1.4` by more than `0.00435`.

## 3. Support search / enumeration audit (`PROVED` exact re-aggregation; corrected BFS)

Code: `src/support_audit.py` → `logs/support_audit.log`, `tables/support_audit.json`; `src/search_corrected.py` → `logs/search11_w37.log`.

- All 4,810 report rows re-aggregate exactly to `classes_by_n_cat`; counts/weights verified: classes `4, 36, 45, 468, 1041` embedded at `n=6,10,12,14,16`, plus `120` isolated seams at 12, `2880+216` seams at 16; `B_exact` totals `16,144,180,1920,1872,4155,46080,44800/9`; `B_pos_conn` totals `16,144,180,640,1872,4155,15360,30464/9`.
- Through-fixed-link counts (`Lsum/4`): `n=6:12, 10:180, 12:960, 14:3276, 16:32256`; through-fixed-plaquette `N_p`: `4,60,90,1092,2772`; `n=18` `≤4`-cube counts from report: `11568` total (`6476` emb + `8872` seam) - not used as exact weights.
- Corrected search without the report `+1` prune (`N=11`) gives `closed: n=6:2, n=10:26, n=11:17` (0 at 7,8,9), matching report; combined cube/box-superset search gives 26 classes at `n=11`, all profile `16×deg2 + 4×deg3`, min admissible `F=12` with witness `(1,1,2)`.
- **New omitted-family bound (`PROVED` using Lemma 1 of report):** the `n=11, F=12` classes are non-mod-2 supports absent from report (mod-2 only) and from report's `F≤16` low list. With 26 classes, `|L|=20` (520 support instances through a fixed link generously), and `4x^12 = 2.327×10^-10` at `β_W=0.5402`, total contribution `≤ 1.21×10^-7`, i.e. `1.4%` of the `8.492×10^-6` margin of the new certificate. Exact pairing weights are far smaller; this is a conservative upper bound.

## 4. Hybrid `(G2-rest)` push and certified local ceiling (`PROVED-CONDITIONAL` / `PROVED` arithmetic)

Code: `src/g2rest_push.py` → `logs/g2rest_push.log`, `tables/g2rest_push.json`.

Exact reproduction of report's hybrid rows:
- `β_W=0.534` (`267/500`, `F_s=61/4000`, `q_s=101/100`): total `0.014776257128`, margin `4.7374×10^-4`.
- `β_W=0.539` (`F_s=61/4000`, `q_s=1001/1000`): total `0.014820645613`, margin `4.2935×10^-4`.
- **New:** `β_W=2701/5000=0.5402`, `F_s=119/8000`, `q_s=4001/4000`: `S_emb=0.0012579533048`, `R_non=0.0136085546644` (`R_dbl=4.2312×10^-10`, `R_s12=2.1195×10^-7`, `R_s16=3.2034×10^-9`, `R_tail=0.013608339087`), total `0.0148665079692 < F_s`, exact margin `+8.492031×10^-6`; exact first winding integer `T_0=52439`, lattice gap `≥ log(63/32)/52439 = 1.291784×10^-5`. Conditional on quoted v4 sheet→support tree identities and `(FC≤16)` including the corrected low-F list; the low-`F` `n=11` omission contributes at most `1.21×10^-7`. The unresolved analytic caveat is that report's exact `F≤16` table does not classify all possible non-mod-2 `F=14,16` components; any completion of `(FC≤16)` must include them (they are bounded heuristically by far less than the margin but not fully enumerated here: `OPEN`).
- **Certified local ceiling:** `prove_ceiling(1351/2500=0.5404)` returns `True` (no `F_s∈(0,1)`, `q_s>1` satisfies the hybrid profile; exact rational interval subdivision 317 boxes, `F_max≈0.1151239`). Hence the hybrid profile has exact certified ceiling in `(0.5402, 0.5404]` (float max `≈0.5403`); it does not reach `0.600203`. Reaching `0.600203` needs `μ_nonembed ≤ 3.816` from `F=12` or exact/bounded terms through `F_0=27` with the 5-choice map count (report `μ_crit`), while the embedded-only profile already caps at `0.684128 < 2.2` and the full profile is proved unable to reach `2.2` (report Result C).

## 5. External survey integration (report) and credits

report (`the working archive`) verified that no external 4D weak-coupling Wilson polymer/H2/E input exists as of 2026-12-23; all external strong-coupling/LSI windows (e.g. rStation `β_W<9/56`, Shoal/an external public claim/Alpöge-Sussman existence-only packages) are far below crossover and do not change R12. `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) has machine-checked strong-coupling Wilson area-law/clustering for `4n|β_W|<1`, potential Lean template only; no weak-coupling input. No random-cluster/Higman external paper supplies a usable 4D YM polymer bound. Credits: report external survey; Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8/#11; an external public claim/YM pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); internal prior work report, report, report/049/050/053/055. No external files copied.

## 6. Files and reproduction

```sh
cd [redacted]/yang-mills/the working archive
/opt/homebrew/bin/python3.12 src/cube_compat.py > logs/cube_compat.log
/opt/homebrew/bin/python3.12 src/shearer_clique.py > logs/shearer_clique.log
/opt/homebrew/bin/python3.12 src/support_audit.py > logs/support_audit.log
/opt/homebrew/bin/python3.12 src/search_corrected.py 11 w37n11 > logs/search11_w37.log
/opt/homebrew/bin/python3.12 src/g2rest_push.py > logs/g2rest_push.log
```
Files: `REPORT.md`; `src/{exact_bessel,cube_compat,shearer_clique,support_audit,search_corrected,g2rest_push,explore_hybrid,explore_qs,test_cert,test_ceiling}.py`; logs in `logs/`; tables/json in `tables/`.

## 7. Open items / blockers

- **OPEN:** complete classification of non-mod-2 admissible sheet components with `F=14,16` (the `F=12` `n=11` family is now bounded); needed to make the `0.5402` hybrid certificate fully unconditional on `(FC≤16)`. Exact enumeration of closed supports `n=12..16` (non-mod-2/mixed-sheet) is the natural next search.
- **OPEN:** prove non-embedded growth `μ ≤ 3.816` from `F=12` (or enumerate through `F_0=27`) to reach `0.600203`; prove/impossibility for crossover `2.2` beyond profile no-go (already local ceiling `β_loc=1.96162<2.2`, profile ceiling `≤0.5404`, embedded-only cap `0.684128`).
- **OPEN (actual Wilson):** no actual 4D SU(2) Wilson mass gap, tuning, or weak-coupling theorem is proved here; all statements are fixed-`β_W` certificate/ceiling results.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
