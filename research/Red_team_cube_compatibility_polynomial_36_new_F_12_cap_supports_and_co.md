# report (R1 Red-Team) - Opening 11: R12 non-KP polymer frontier

**Slot:** report · **Role:** R1 Red-Team · **Opening 11:** R12 non-KP polymer frontier
**Scope:** independent audit of the 78-neighbour cube compatibility polynomial, Shearer/clique refinements, corrected support search through area 14-16, and the `(G2-rest)` hybrid certificates beyond `0.539`.
**External survey integrated:** `the working archive` (snapshot 2026-12-23 04:20Z). No external result closes `E/H1/H2/P`; external strong-coupling windows (SZZ `β_W<1/12`, rStation `#2` `1/8`, `#11` `9/56`, `#10` `1/9`) and purity constants (`1/69`, `1/450`) are fixed-spacing/strong-coupling comparators only. `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) proves Wilson area law/exponential clustering for `SU(N)`, `d≥2`, `4n|β_W|<1` in Lean - a reusable strong-coupling template, not a weak-coupling gap input. Random-cluster/Potts gauge papers and the Higman search in report §5.4 give no Yang-Mills input (no Higman YM paper found).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`, `VERIFIED`, `ERROR`, `CEILING`.

---

## 0. Verdict at a glance

1. **78-neighbour cube compatibility polynomial independently reproduced (`PROVED` finite).** A unit 3-cube in `Z⁴` has 78 link-sharing unit-cube neighbours (60 share 1 link, 18 share 4); induced neighbour graph has 1062 edges and degree distribution `{22:12, 24:48, 34:6, 42:12}`; 12 link-cliques of size 11 among neighbours; independence number 8; exact independence ("compatibility") polynomial
   `1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸` (532,956 independent subsets). All report coefficients, `Z_N(w_cube(2.2))=8.786124232388…`, and the root list match; exact Sturm arithmetic upgrades “all roots numerically real negative” to `PROVED`: 8 simple strictly negative roots, nearest modulus `0.024190252494…` (bracket `[0.0241902524939,0.0241902524941]`). Thresholds `β_KP=1.402595540094…`, `β_S=1.404348147438…`, `β_clique=1.948815232292…`, `β_U=2.144940249228…` all `<2.2`; at `2.2`, `w_cube/w_KP=8.516197`, `w_cube/w_S=8.461548`. No stale constant or arithmetic error found in report's cube data.
2. **`S16` as stated in earlier working reports is FALSE (`COUNTEREXAMPLE` + repair).** The `F≤16` non-embedded classification omits a new family: **36 translation classes** of 11-plaquette supports (26 rooted canonical classes, 66 rooted supports through a fixed plaquette, 180 through a fixed link), each = an embedded 10-plaquette sphere plus its unique cap plaquette `q` (all four links of `q` lie in the sphere), with admissible sheet vector `k_q=2`, `k_p=1` on the other ten plaquettes, total sheet weight `F=12`. Each class has exact connected sheet weight `(260/27) a_1 u^{10}` (32 `(π,μ)` states; total weight `12 a_1 u^{10}`; cross-checked against the report evaluator). Per-link contribution is `(5200/3) a_1 u^{10} q_eff^{11} Ψ^{20}`. At the report/052 certificates this adds only `6.21×10⁻⁸` (β=0.534), `6.28×10⁻⁸` (0.539), `9.02×10⁻⁸` (0.55) per link, so the numeric inequalities survive with the same margins (e.g. 0.55 margin `5.604×10⁻⁴` after repair); the classification statement must be amended to include these 36 classes (and `F=14/16` analogues of caps on larger spheres remain to be enumerated).
3. **Exact arithmetic of the hybrid certificates independently reproduced, and a valid even-`F` tail improvement verified (`PROVED` arithmetic).** All non-embedded total sheet weight `F=Σ k_p` is even (odd-multiplicity plaquettes form a mod-2 2-cycle, whose size is even), so the 5-choice single-sheet tail should use `(12/5)(5x)^{18}/(1-(5x)^2)` rather than report's `1-5x`; this lowers the 0.534/0.539 tail by factor `1/(1+5x)≈0.588`. report rows reproduce exactly (`0.0147762571278…` at 0.534; `0.0148206456132…` at 0.539 odd/even-form as printed); report's 0.55 `emb3` certificate reproduces exactly (`0.0154395028561…<0.016`, margin `5.60497×10⁻⁴`, repaired with caps `5.60407×10⁻⁴`). With the even tail and repaired caps, `β=0.539` has total `0.0092283946918 < 0.01525` (margin `6.0216×10⁻³`), and a new exact conditional certificate passes at **`β=0.556`, `F_s=2/125`, `q_s=1001/1000`**: total `0.0159466626229 < 0.016`, margin `5.3337×10⁻⁵` (`PROVED-CONDITIONAL` arithmetic).
4. **But the `(G2-rest)` certificates above remain `PROOF SKETCH WITH GAPS` on the all-order tail (`COUNTEREXAMPLE` to the cited Lemma 3; no new repair).** The `3·5^{F-1}` map count bounds only single-sheet square-face maps; report's explicit doubled-cube (`F=12`, 49,152 components through a link vs bound 9,375) and tripled-cube (`F=18`, 15.0e12 vs 2.29e12) counterexamples refute it for multi-sheet components. The crude `5^n` support count with one doubled plaquette scales as `~0.48×` the single-sheet crude tail at `β=0.55`, so it cannot be absorbed in the `~5.6×10⁻⁴` margins without a genuinely sharper all-order multi-sheet count (observed support growth `μ≈2.43` is unproved). Hence report `0.539`, report `0.50/0.55`, and our `0.556` remain conditional on a new multi-sheet tail lemma (and on the finite-support completeness inputs `(FC≤16)` / `S16'`).
5. **`0.600203` remains unverified and conditional (`OPEN`).** report certificate D requires exact seam data through `n0=24` (`S24`, not present in report data; only `n=6,10,12,14,16` rows exist) and the quoted Round-3 embedded table `N_p(18,20,22)=(23508,80480,551408)`. The exact16 hybrid profile ceiling with all available exact low-weight data is `≈0.556737` (`q_s→1`) / `0.551084` (`q_s=1.01`), so no certificate above `0.557` is reachable without new seam data; no unconditional `(G2-rest)` extension beyond the star/flow frontier is proved. Local ceilings remain `1.4026` (cube KP), `1.404348` (Shearer), `1.9488/2.1449` (clique-tree/tree-uniqueness surrogates), all `<2.2`.
6. **Minor erratum found:** report §4 states the exact embedded `n=16` weighted through-link sum is `33216`; direct re-aggregation of `z4_mod2_final.json` gives **33240** (`Σ B_pos_conn=4155`, all `L=32`), while the S_emb formulas of report/052 use `12·2772=33264` (an overestimate of `24x^{16}≈2×10⁻¹³`; conservative, no effect on pass). Use `33240` in future certificates.

---

## 1. Cube graph, independence polynomial, roots, thresholds (`PROVED` / `NUMERICAL` roots)

Scripts: `src/cube_audit.py` → `logs/cube_audit.log`, `tables/cube_audit.json`; `src/roots_sturm.py` → `logs/roots_sturm.log`, `tables/cube_roots_sturm.json`.

Independent enumeration in `Z⁴` (`cube_links(axis, base)`) gives:
- 78 distinct unit cubes sharing ≥1 link with a fixed unit cube `C`; shared-link histogram `{1:60, 4:18}`; incidence `12·11=132=60+18·4`.
- 1062 edges; degrees `{22:12, 24:48, 34:6, 42:12}` (sum 2124).
- Link-cliques through `C`: 12 of size 11 among neighbours (12 including `C`); other lattice-link cliques among neighbours have sizes `{1:108, 2:96, 4:48, 7:24, 9:16, 11:12}`.
- Exact independence counts by size `(1, 78, 1941, 19624, 88479, 183258, 170107, 62136, 7332)`, total 532,956, `α=8` - identical to report.
- `u(2.2)=I₂/I₁=0.464479025270420310654…`; `w_cube=4u⁶=0.040165819655186841542…`; `Z_N(w_cube)=8.7861242323880368039…`.
- Sturm chain degrees `[8,7,6,5,4,3,2,1,0]`, gcd degree 0 (squarefree), 8 roots in `(-∞,0]`, 0 in `(0,∞)`. Isolated roots: `-4.250917545946, -2.539749778106, -0.761361339748, -0.495271478973, -0.236287481279, -0.116575467321, -0.050278407361, -0.024190252494`. Nearest-to-zero modulus `0.024190252494…`; `w_cube(2.2)/0.02419025=1.6604`.
- Thresholds (80-digit Decimal bisection; root values `NUMERICAL`, matching report): `β_KP=1.402595540094249…`, `β_S=1.404348147437776…` (`w_S/w_KP=1.006458594989…`), `β_clique=1.948815232292359…` (`w_*=(12/11)^12/121=0.023478879146…`), `β_U=2.144940249228308…` (`w_U/w_KP=7.633342075011…`). At `2.2`: `w_cube/w_KP=8.516197380…`, `/w_S=8.461547671…`, `/w_U=1.115657768…`.

**Assessment:** the polynomial and local data are `PROVED`; Shearer/degree/clique refinements are quantitatively far from `2.2` (Shearer improves the cube ceiling by `+0.00175` only; even the optimistic tree-uniqueness surrogate `2.1449` and clique-tree `1.9488` stay below `2.2`). These are method ceilings, not no-gos for non-KP/resummed gases; the local zero modulus `0.02419` shows the local hard-core gas is far from dilute at `2.2` but does not by itself prove lattice divergence.

---

## 2. Support search / `S16` audit: new 36-class `n=11`, `F=12` counterexample family

Scripts: `src/supports11.py`, `src/count_n11.py`, `src/rooted_counts.py`, `src/n11_weights.py`, `src/multicap_examples.py` → logs `multicap.log`, `rooted_counts.log`; tables `n11_caps.json`, `n11_weights.json`.

### 2.1 Construction and exact counts (`PROVED` finite enumeration)

Starting from the 26 canonical rooted 10-plaquette supports in `the working archive`, applying all 24 axis permutations and translation canonicalization gives **36 translation classes** of embedded 10-plaquette spheres (`L=20` links; all links degree 2), matching report's `n=10 embedded classes=36`. For each sphere `γ`, enumerate plaquettes `q∉γ` whose 4 links all lie in `γ`:
- every one of the 36 spheres has **exactly one** such cap `q` (cap-count histogram `{1:36}`);
- `γ∪{q}` gives **36 distinct translation classes** of 11-plaquette supports, link profile `(16 links of degree 2, 4 links of degree 3)`; through fixed plaquette orientation `(0,1)`: 66 rooted supports; **26 rooted canonical classes** (matching report's `check_nonprime3` count 26); through fixed link: 180 (`L/4=5` per class).
- The 10-sphere rooted counts check report: 36 translation classes, 60 rooted supports containing the fixed root plaquette, 26 rooted canonical classes.

**Caveat:** the 36 cap classes exhaust all caps on all known 10-spheres; whether any closed 11-plaquette support exists with no 10-sphere sub-support is not settled here (report's exposed-link BFS finds 17 rooted supports, all among the 26; its check_nonprime3 finds 26 among cube/box-containing). This does not affect the counterexample; it affects completeness of any repaired `S16'`.

### 2.2 Exact admissible sheet weights (`PROVED` finite, independently cross-checked)

For each cap support `γ∪{q}`, the only admissible sheet assignment with `F≤16` that uses `q` is `k_q=2` (the 4 degree-3 links balance `2+1+1=4`; all other plaquettes have `k=1`), total `F=12`. My independent evaluator (surface `Σ(π,μ)` cycles, admissible pairings, monodromies, `χ`) and the report `sheet_surgery.enumerate_components` cross-check agree:
- 32 `(π,μ)` states per class (16 pairing patterns × 2 monodromies at `q`);
- **connected weight `conn_w=260/27` for every one of the 36 classes**; total weight `tot_w=12`;
- actual activity `w_0(K)=(260/27) a_1 u^{10}` per class, where `u=I₂/I₁`, `a_1=I₃/I₁`; per-link sum `Σ_classes (L/4)w_0(K) = 36·5·(260/27) a_1 u^{10} = (5200/3) a_1 u^{10}`; with `q_eff, Ψ` from `(G2-rest)`: `R_caps=(5200/3) a_1 u^{10} q_eff^{11} Ψ^{20}` (equivalently `≈(41600/27) h(2) x^{12} Ψ^{-4}/q_eff` with `a_1 ≤ (8/9)h(2)u²`).

At certificate parameters (exact Fraction Bessel enclosures, `src/recertify.py`):
| β | `R_caps` | comparison |
|---|---:|---|
| 0.534 | `6.2091×10⁻⁸` | margin `4.7374×10⁻⁴` (`7629×` larger) |
| 0.539 | `6.2769×10⁻⁸` | margin `4.2935×10⁻⁴` (`6839×` larger) |
| 0.55 | `9.0163×10⁻⁸` | margin `5.6041×10⁻⁴` (`6216×` larger) |

**Verdict:** report §2.1 (`R_non^hyb` lists only doubled cube + n=12/n=16 seams) and report Assumption `S16` (“...or one of the four spin-1 doubled-cube classes; no higher-sheet/multi-sheet component at `F≤16` is missed”) are **false as stated** (`COUNTEREXAMPLE`: these 36 classes are non-embedded multi-sheet `F=12` components). Repair: add `R_caps` as above; the numeric certificates survive. `F=14/16` caps on larger embedded spheres are not enumerated here (`OPEN`; likely similarly `≤10⁻⁷` total).

### 2.3 Re-aggregation of report data and minor errata

Exact `Σ (links/4)·B_pos_conn` through-link activity weights from `data/z4_mod2_final.json`:
`n=6 emb 48`; `n=10 emb 720`; `n=12 emb 1080, seam_isolated 3680`; `n=14 emb 13104`; `n=16 emb 33240, seam_isolated 119040, seam_meeting 224000/9 (=62720/9+17920)`.
- report's `n=16 meeting` split matches report/052 terms `62720/9 Ψ^{28}` (24 classes) + `17920 Ψ^{30}` (192 classes); `n=12` `3680 Ψ^{23}`; `n=16 isolated` `119040 Ψ^{31}` - all `VERIFIED`.
- report §4's `33216` is an arithmetic slip; exact is `33240`; report/052 `S_emb` formulas use `33264` (`+24x^{16}≈2×10⁻¹³` overestimate, conservative). Not material.
- report data contain no `n=11,13,15` rows and no non-mod-2 multi-sheet rows; the v4 vs report embedded discrepancy `N_p(12,16): (80,2728)` vs `(90,2772)` is faithfully flagged and the larger values are used (conservative) in report; `N_p(18,20,22)` in the Round-3 table remain `QUOTE`, not independently enumerated. `(FC≤16)` completeness for 6-cube fillings remains `OPEN`.

---

## 3. Audit of `(G2-rest)` hybrid certificates and the tail gap

Scripts: `src/recertify.py` → `logs/recertify.log`, `tables/recertify.json`.

### 3.1 Independent exact reproduction (`PROVED` arithmetic)

Exact Bessel `I_n` enclosures (positive Fraction series + geometric tail, `M=32`) reproduce:
- report row `β=0.534, F_s=61/4000, q_s=101/100`: `x=0.14025774933…`, `S_emb=0.001252099876`, `R_dbl=3.94407×10⁻¹⁰`, `R_s12=2.111214×10⁻⁷`, `R_s16=3.186792×10⁻⁹`, `R_tail(odd)=0.013523942550`, total `0.014776257128` (matches report `0.014776257`), margin `4.7374287×10⁻⁴`.
- report row `β=0.539, F_s=61/4000, q_s=1001/1000`: total odd `0.014820645613`, margin `4.2935439×10⁻⁴`, matches report `0.014820646`.
- report cert C `β=0.55, F_s=2/125, q_s=101/100` with upgraded `emb3` embedded profile `12 Σ_{n∈{6,10,12,14,16,18,20,22}} N_p(n)x^n + 12κ(μx)^{24}/(1-(μx)^2)`: `S_emb=0.000528604580`, `R_low=3.127…×10⁻⁷`, `R_tail(even)=0.014910585051`, total **`0.015439502856 < 0.016`**, margin `5.6049714×10⁻⁴` (matches report `0.01543950`); repaired with caps total `0.015439593019`, margin `5.6040698×10⁻⁴`.

### 3.2 Even-`F` tail and a new conditional `β=0.556` certificate (`PROVED-CONDITIONAL` arithmetic)

Every admissible component has `F=Σ k_p` even: the odd-multiplicity plaquettes form a mod-2 2-cycle (even number of links at each link), hence the boundary of a 3-chain, whose mod-2 plaquette count is even; extra even sheets add 2. Therefore the single-sheet 5-choice tail starts at even `F≥18` and is `(12/5)(5x)^{18}/(1-25x²)` (also used by report cert C; report's `1-5x` is a valid but weaker conservative form). With the repaired cap term:
| β | `F_s` | `q_s` | `x` | total (even + caps) | margin | pass |
|---:|---:|---:|---:|---:|---:|---|
| 0.534 | 61/4000 | 101/100 | 0.14025775 | 0.009201610787 | 6.0483892×10⁻³ | yes |
| 0.539 | 61/4000 | 1001/1000 | 0.14027887 | 0.009228394692 | 6.0216053×10⁻³ | yes |
| 0.55 | 2/125 | 101/100 | 0.14472468 | 0.015439593019 | 5.6040698×10⁻⁴ | yes |
| 0.55 | 2/125 | 1001/1000 | 0.14343506 | 0.012937603271 | 3.0623967×10⁻³ | yes |
| **0.556** | 2/125 | 1001/1000 | 0.14496072 | **0.015946662623** | **5.3337377×10⁻⁵** | **yes** |
The `β=0.556` row is a new exact conditional certificate (emb3 profile + exact low-weight terms + caps + even single-sheet tail), extending the conditional frontier past `0.539/0.55`. It is **not** unconditional and does not reach `0.600203`.

### 3.3 The decisive remaining gap: multi-sheet `F≥18` tail (`PROOF SKETCH WITH GAPS` / `OPEN`)

- The bound `(12/5)(5x)^{18}/(1-25x²)` is valid only for single-sheet square-face maps `3·5^{F-1}` (report §2; `3·5^{F-1}` counterexamples at `F=12` doubled cube and `F=18` tripled cube). In every hybrid certificate above the tail term includes this invalid multi-sheet count; report §2 already flagged the literal map-count gap, and report constructed explicit counterexamples.
- Multi-sheet components at `F≥18` cannot simply be dropped: with the crude `5^n` support count, one doubled plaquette on an `n=F-1` support gives (1/5 support factor)·`h(2)≈0.755`·`(4/3)^4≈3.16` ≈ `0.48×` the single-sheet crude term (at β=0.55), exceeding the `5.6×10⁻⁴` margin; a repair must replace the crude `5^n` growth by a proven weighted count (observed `μ_rest≈2.43`, but `μ≤4.6`-type all-order bounds are `OPEN`, report §3/§6).
- `0.600203` additionally needs `S24` exact seam data through `n=24` (not in report data; only `n≤16` exact rows exist) and `N_p(18,20,22)` quote; that certificate is therefore `OPEN`/unverified here. The exact16 hybrid profile ceiling is `≈0.556737` (`q_s→1`, `NUMERICAL`), so `0.600203` is unreachable with present exact data.
- **Bottom line:** no unconditional `(G2-rest)` step beyond the star/flow frontier is proved by report/052 or here; the honest frontier is: exact arithmetic `0.534/0.539/0.55/0.556` conditional on repaired `S16'` + a new all-order multi-sheet tail lemma (+ `S24` for `0.600203`). report's original `0.539` should be downgraded from `PROVED-CONDITIONAL` to `PROOF SKETCH WITH GAPS` until those two inputs are supplied.

---

## 4. Opening 11 target status

| Target | Status | Audit verdict |
|---|---|---|
| Exact 78-neighbour cube compatibility polynomial | `PROVED` | Independently reproduced exactly; Sturm proves 8 simple negative roots, nearest modulus `0.02419025`; thresholds `1.4026/1.4043/1.9488/2.1449 < 2.2`. |
| Sharpen Shearer/clique independence refinements | `PROVED`/`NUMERICAL` | Shearer ceiling `1.404348` (`+0.00175` over KP); clique-tree surrogate `1.948815`; tree-uniqueness `2.14494`; none reach `2.2`; no non-KP local bound reaching crossover is proved. |
| Correct support search through area 14-16 | `PROVED` (n≤11 caps) / `OPEN` (14-16 completeness) | 36 new `n=11,F=12` classes (26 rooted canonical, 66 rooted, 180 through-link) constructed and exactly weighted; refutes `S16` as stated; `n=12/14/16` counts from report re-aggregated and `33240`-corrected; `(FC≤16)` 6-cube completeness and `F=14/16` cap families remain `OPEN`. |
| Push `(G2-rest)` beyond `0.539` toward `0.600203` | `PROVED-CONDITIONAL` through `0.556`; `OPEN` at `0.600203` | Even-`F` tail + repaired caps gives exact conditional `0.556` (margin `5.33×10⁻⁵`) and wide-margin `0.55`; all remain conditional on an unproved all-order multi-sheet tail count; `0.600203` needs unprovided `S24` seam data. |
| Local ceiling for the hybrid entropy profile | `CEILING`/`NUMERICAL` | Exact16 data ceiling `≈0.556737` (`q_s→1`), `0.551084` (`q_s=1.01`); `0.600203` needs new shells; crossover `2.2` far. |

---

## 5. Files and reproduction

All files under `the working archive`:
- `src/cube_audit.py` - independent 78-neighbour graph, independence polynomial, thresholds; `logs/cube_audit.log`, `tables/cube_audit.json`.
- `src/roots_sturm.py` - exact Sturm isolation of the degree-8 polynomial; `logs/roots_sturm.log`, `tables/cube_roots_sturm.json`.
- `src/supports11.py`, `src/count_n11.py`, `src/rooted_counts.py` - cap construction, rooted counts, reconciliation with report; `tables/n11_caps.json`, logs.
- `src/n11_weights.py` - exact `Σ(π,μ)` evaluator for the 36 cap supports (`conn_w=260/27`, 32 states) with report cross-check; `tables/n11_weights.json`.
- `src/multicap_examples.py` - one-cap-per-sphere proof data and report weighted-sum re-aggregation; `logs/multicap.log`.
- `src/recertify.py` - exact Fraction Bessel enclosures and all hybrid certificates (odd/even tail, with/without repaired caps); `logs/recertify.log`, `tables/recertify.json`.

Reproduce (pure stdlib Python 3; `python3 src/<script>.py`): `cube_audit.py` (~80 s due to 80-digit Bessel bisections), `roots_sturm.py` (~30 s), `supports11.py` (<1 s), `count_n11.py`, `rooted_counts.py`, `n11_weights.py` (<1 s), `multicap_examples.py`, `recertify.py` (~slow under load, exact).

**Public submission:** report `the working archive` submitted to the private integrator inbox via `the release process/submit_public.py --wave report --slot report --theme block` (no direct `the public repository` edits). Integrator notification: session `ses_d61cdc912ffefxY4f4L6SYnedJ` (per report README; cross-session message tool not available here).

**Label summary:** `PROVED`: 78-neighbour polynomial/counts, Sturm root structure, 36 cap supports and weights `260/27`, report weighted-sum re-aggregation (`33240`). `PROVED-CONDITIONAL`: exact 0.534/0.539/0.55/0.556 certificates conditional on repaired `S16'` + new multi-sheet tail lemma. `COUNTEREXAMPLE`: `S16` as stated; `3·5^{F-1}` multi-sheet Lemma 3 (quoted report; confirmed gap). `OPEN`: all-order multi-sheet tail count, `(FC≤16)`/`S24`, `F=14/16` cap families, `0.600203`, non-KP local bound to `2.2`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
