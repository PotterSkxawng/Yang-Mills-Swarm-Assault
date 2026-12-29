# earlier report - X3 Boundary-Case and Counterexample Audit for C09-L5 (Threshold → Crossover / Constructive-RG / Wilson Tuning)

## Integrator card

- **Exact claims / labels.**
  1. **COUNTEREXAMPLE (finite-graph analytic; decisive).** The polynomial `P_78(w)` has 8 simple negative real roots, none in `(-1/100,0)`. Therefore `log P_78` is analytic on the closed disk `|w−2| ≤ 201/100` (centre 2, radius 2.01): every root lies at distance `> 2+1/100 = 2.01` from 2, `P_78(2)>0`, and `[0,4]` lies in that disk. Since `w_cube(β)=4(I₂/I₁)^6 ∈ [0,4)` for every `β≥0`, a single re-centred expansion at `w=2` covers the physical activity for **all** couplings, including `β=2.2` and `β=14`. This refutes, as literally written, `the working archive/earlier report/REPORT.md:116` ("At `β≥14` … All local zero-free criteria fail there") and the unqualified `the working archive/earlier report/REPORT.md` claim (5)/§6 ("local zero-free fails on the upper 85.99% `(β_loc,14]`"). Those statements are true only for disks centred at the origin (radius `r_min`). Even at `β=2.2`, the tiny shifted disk centre `1/100`, radius `31/1000` is zero-free and covers `w_cube(2.2)` (`0.0301658 < 0.031`, nearest root distance `>0.0341902`). earlier report already scopes `β_localzero` as "origin-Taylor radius only"; the counterexample shows the `(H2)_diag` coverage fractions (14.01/4.29/3.97%) cannot be read as a local-analyticity obstruction. Finite-star polynomial statement only - **not** an actual 4D SU(2) Wilson theorem.
  2. **PROVED (exact arithmetic robustness).** At `β=11/10`, the zero-tail entropy profile is infeasible using **only** the independently certified shells `N_p(6,10,12,14)=(4,60,80,1092)`:
     `12 Σ_{n∈{6,10,12,14}} N_p(n) x^n > F_s` for all `F_s∈(0,1)`, `q_s>1`, `x=u q_s/((1−F_s)(1−2F_s/3))^2`, outward `u=I₂/I₁` lower enclosure. Exact rational interval certificate: 117 cells. Hence the no-profile-to-crossover conclusion is **independent of all quoted shells `N_p(16,18,20,22)` and all cap shells** - the worst plausible downward correction of those quoted counts cannot affect it.
  3. **COUNTEREXAMPLE (sharp boundaries of the profile claim).** (i) *Normalization is load-bearing:* replacing through-fixed-plaquette `N_p(10)=60` by embedded-class `36` admits the explicit feasible witness `F_s=111/2500`, `q_s=1001/1000` with exact upper total `0.04357331158 < 0.0444` (slack `8.26688×10⁻⁴`). (ii) *Minimality:* within the 4-shell certificate, dropping any one of `n=6,10,12,14` admits feasible witnesses with `q_s=10001/10000` at `F_s=161/2000, 101/2000, 11/250, 89/2000` respectively (exact upper slacks `0.05519, 0.004906, 1.143×10⁻⁴, 2.773×10⁻⁴`). (iii) A uniform `0.98` amplitude rescaling of the four shells breaks the certificate numerically near `F_s≈0.044` (display only).
  4. **ERRATA (non-load-bearing rounding; exact list in §4).** 28 exact erratum records: printed lower-bound assertions in `the working archive/earlier report/REPORT.md` and `the working archive/earlier report/REPORT.md` were rounded to nearest rather than floored and are false as strict inequalities (e.g. `14/β_loc>7.137`; `14/2.2>6.364`; `β_FP≤1.454086143788`; `U(782)≥0.014850159882`; `w_cube(14)≥2.054804000623`; `w_cube(14)/r_min≥84.943471`; 14 separation-table cells plus 6 in earlier report's §4 table). All coarse load-bearing assertions remain true (e.g. raw `β_N/2.2>1.10×10⁸`, witness `>4.36×10⁸`, first-strip `>4.04×10⁸`); corrected floors are listed in §4.
  5. **PROVED / ERRATUM (normalization conflict adjudicated).** `TRAJECTORY_PINNING.md:96` (`D_N(h;S)=D_W(β_N/D²;n)=:D_W^{std}(β_N;n)`) and the standard weight `exp(β_W Σ[1−D⁻¹ReTr])` show the threshold ladder (`u=I₂(β_W)/I₁(β_W)`, D=2) is in standard `β_W=β_N(h)`. Thus the matched ratio is **raw** `β_N/β_*`; earlier report's erratum against earlier report is correct. `the working archive/earlier report/REPORT.md` OC-7 ("use `β_eff=β_N/4`; raw omits `D²=4`") is conceptually wrong, although `β_eff/β_*` is a valid 4× smaller conservative lower bound. earlier report should label the `effective` column "conservative only", not matched coupling ratio. No separation conclusion changes.
  6. **OPEN.** Actual 4D SU(2) Wilson crossover, `E`, `(B°)`, `(H2)_diag`, mass gap and continuum status are unchanged and remain **OPEN**.
- **Scope:** exact fixed-coupling finite-star polynomial analysis (`P_78` / `w_cube`) and exact rational entropy-profile arithmetic. No actual-Wilson threshold/crossover theorem is claimed; no finite-graph statement is promoted beyond its scope.
- **Constants:** `P_78(w)=1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸` (`P_78(1)=532956`, `P_78(2)=28162081>0`; exact Sturm root count 8 negative, none in `(-0.01,0)`); nearest root `s₁∈(27889462301638531/2⁶⁰, 278894623016385311/(10·2⁶⁰))` = `0.024190252493511258…`; shifted disk centre 2 radius `201/100`; `w_cube(2.2)∈(0.0401658196551868,…)`, `w_cube(14)∈(2.05480400062278,…)`; profile witness constants in §3; separation exact values in §4.
- **Files:** `CLAIM.md`, `redteam.py`, `logs/redteam.log`, `logs/redteam.json`, `REPORT.md` (pure Python 3 stdlib; exact `int`/`Fraction`; run from this directory: `python3 redteam.py`). `explore.py`, `subset_probe.py`, `fp_probe.py` are scratch probes, not load-bearing.
- **One-line public summary:** Adversarial boundary audit of the strong-coupling threshold-to-crossover card: a shifted zero-free disk refutes the literal local-zero barrier at and beyond crossover, the β=11/10 no-profile bound is proved robust using only the four lowest certified shells, sharp normalization/minimality counterexamples are exhibited, and exact rounding errata plus the raw-vs-effective coupling normalization are line-locked.
- **Opening exploited:** earlier report boundary audit; earlier report Chief C09-L5 boundary card; earlier report Thm 2/3; earlier report/earlier report consumer boxes; earlier report re-centered local-zero correction; earlier report shell census; `TRAJECTORY_PINNING.md` Lemma 1.1.
- **Ledger item moved:** **C09-L5** - moves the boundary card from "reproduced" to a red-teamed status: one exact finite-graph counterexample to the literal local-zero/`(H2)_diag` coverage reading, one robustness theorem removing all quoted-shell dependence from the β=11/10 profile no-go, five sharp boundary witnesses, 28 line-locked erratum records with corrected floors, and adjudication of the raw-vs-effective coupling conflict. Actual-Wilson crossover remains OPEN.

---

## 1. Opening → result → ledger change

The C09-L5 card (earlier report; reproduced and extended by earlier report) rests on (a) a ladder of local scalar thresholds all below `β=2.2`, (b) zero-tail profile infeasibility at `β=11/10` ruling out profile majorants at crossover, (c) coupling-separation numbers against Smith's trajectory, (d) linear-tuning and `(H2)_diag` boundary statements. This audit attacked each boundary and every printed inequality with exact arithmetic. The ladder numbers and coarse separations survive; the main structural corrections are the shifted-disk counterexample (local-zero is not a real-`β` analyticity barrier) and the robustness/minimality results for the profile no-go, plus rounding and normalization errata. No sibling lane duplicated this attack (earlier report=L1, earlier report=L4/L1, earlier report=L6, earlier report=L8, earlier report Chief card).

## 2. Shifted zero-free disk: exact counterexample to the literal local-zero barrier

`P_78` has all 8 roots simple and negative real (exact Sturm on `Q(s)=P_78(−s)`: 8 roots in `(0,∞)`, 0 in `(0,1/100)`, 8 in `(0,100)`). Hence every root `w` satisfies `w ≤ −0.01`. For the disk centred at `2` with radius `201/100`:

- any root `w` has `|w−2| = 2 + |w| > 2.01 = 201/100`, so the disk is zero-free;
- `P_78(2)>0` (positive coefficients), so `log P_78` has a convergent Taylor series at `w=2` on that disk;
- every `w ∈ [0,4]` satisfies `|w−2| ≤ 2 < 2.01`, so the disk contains the entire physical range `w_cube(β)=4(I₂/I₁)^6 ∈ [0,4)`.

Therefore one fixed re-centred expansion covers `w_cube(β)` **for every β≥0**, including `β=2.2` (`w≈0.0401658`) and `β=14` (`w≈2.0548040`). Consequences:

- `earlier report` Thm 2 ("At β≥14 … All local zero-free criteria fail there") is **false as stated** for zero-free disks not centred at 0.
- `earlier report` claim (5)/§6 ("local zero-free fails on the upper 85.99% `(β_loc,14]`") must read **origin-centred radius fails**; the `(H2)_diag` coverage percentages 14.01/4.29/3.97% concern only disks centred at 0. earlier report already labels `β_localzero` "origin-Taylor radius only", which is accurate.
- Even for `β=2.2`, a tiny shift already suffices: disk centre `1/100`, radius `31/1000` contains `w_cube(2.2)` (`|0.0401658−0.01| = 0.0301658 < 0.031`) and excludes all roots (`0.01+s₁ > 0.0341902 > 0.031`).
- This does **not** refute the finite-radius statements: the origin-centred disk radius `r_min` indeed stops at `β_loc≈1.96162046`, and the listed KP/Shearer/FP/Dobrushin/clique/tree criteria still stop below 2.2. It refutes only the reading of those numbers as a general local-analyticity/no-go barrier at crossover or at `β≥14`. Scope: finite star graph `P_78`; not actual-Wilson.

## 3. β=11/10 zero-tail profile: quoted-shell independence and sharp boundaries

Let `u_lo` be the exact outward lower bound for `I₂(11/10)/I₁(11/10)` and `L_sub(x)=12 Σ_{n∈sub} N_p(n) x^n`. Using only `sub={6,10,12,14}` with `N_p=(4,60,80,1092)`, the exact rational interval bisection certifies `L_sub(x(F_s)) > F_s` for all `F_s∈(0,1)` (at `q_s=1`, which is a lower bound for `q_s>1`), in **117 exact cells**. This proves:

- **Robustness:** the earlier report/earlier report statement "no profile of this form reaches crossover 2.2" does not use the unverified quoted counts `N_p(18,20,22)=(23508,80480,551408)`, nor `N_p(16)=2728`, nor any cap shell. Setting all of them to 0 preserves infeasibility; in particular no plausible downward boundary-deduplication correction of the quoted counts can invalidate it.
- **Boundary counterexample (counting normalization):** replacing the through-fixed-plaquette count `N_p(10)=60` by the embedded-class count `36` (the ambiguity flagged in earlier report §3) opens a feasible pocket: at `F_s=111/2500=0.0444`, `q_s=1001/1000`, exact outward **upper** Bessel evaluation of `12Σ_{n∈{6,…,22}} N_p^{(36)}(n)x^n` gives `0.04357331158 < 0.0444` (slack `8.26688×10⁻⁴`). Thus the through-fixed-plaquette normalization is load-bearing.
- **Minimality of the 4-shell subset:** dropping any one shell from `{6,10,12,14}` admits explicit feasible witnesses (`q_s=10001/10000`): drop 6 → `F_s=161/2000` slack `0.0551903`; drop 10 → `101/2000` slack `0.0049058`; drop 12 → `11/250` slack `1.1434×10⁻⁴`; drop 14 → `89/2000` slack `2.7730×10⁻⁴`. (These are upper-Bessel exact bounds; they show the restricted certificate needs all four.)
- **Sensitivity (display only):** multiplying the four-shell `L` by 0.98 makes `min(L−F_s)≈−4.25×10⁻⁴` near `F_s≈0.044`; the true all-shell margin near the minimizer is `~8.1×10⁻⁴` (earlier report) / `~4.5×10⁻⁴` for the four-shell subset. So the claim is not a huge-margin accident but the low shells it relies on are independently certified.

## 4. Exact rounding / lower-bound errata (non-load-bearing)

All exact values below come from exact `Fraction` enclosures in `logs/redteam.log`. "False" means the printed strict lower/upper bound is rounded the wrong way; corrected floors keep the load-bearing coarse assertions true.

| Source | Printed claim | Exact value | Status / corrected |
|---|---|---|---|
| earlier report §2 KP | margin `>0.79740446` | `0.797404459905` | false → `>0.79740445` |
| earlier report §2 KP | relative `>36.25%` | `36.245657%` | false → `>36.24%` |
| earlier report §2 Shearer | margin `>0.79565185` | `0.795651852562` | true |
| earlier report §2 Shearer | relative `>36.17%` | `36.165993%` | false → `>36.16%` |
| earlier report §2 Clique | margin `>0.25118477` | `0.251184767707` | false → `>0.25118476` |
| earlier report §2 Clique | relative `>11.42%` | `11.417489%` | false → `>11.41%` |
| earlier report §2 LocalZero | margin `>0.23837954` | `0.238379539505` | false → `>0.23837953` |
| earlier report §2 LocalZero | relative `>10.84%` | `10.835434%` | false → `>10.83%` |
| earlier report §2 Tree | margin `>0.05505975`, rel `>2.50%` | `0.055059750771`, `2.502716%` | true |
| earlier report §7 | `14/β_loc>7.137` | `7.13695655298539` | false → `>7.136` |
| earlier report §7 | `14/2.2>6.364` | `70/11=6.363636…` | false → `>6.363` |
| earlier report | `β_FP≤1.454086143788` | `β_FP≈1.45408614378835` | false → `≤1.454086143789` |
| earlier report | `w_cube(14)≥2.054804000623` | `2.054804000622781` | false → `≥2.054804000622` |
| earlier report | `w_cube(14)/r_min≥84.943471` | `≤84.9434705642` | false → `≥84.9434705` |
| earlier report | `0.014850159882≤U(782)` | `U(782)=0.0148501598818677…` | false → `0.014850159881<U(782)` |
| earlier report | `U(783)≤0.014269472333` | `0.0142694723328358…` | true |
| earlier report table tree raw/eff | `1.130953e8` / `2.827382e7` | `1.130952705e8` / `2.827381763e7` | false → `1.130952e8` / `2.827381e7` |
| earlier report table localzero raw/eff | `1.236644e8` / `3.091610e7` | `1.236643900e8` / `3.091609751e7` | false → `1.236643e8` / `3.091609e7` |
| earlier report table FP raw/eff | `1.668282e8` / `4.170705e7` | `1.668282163e8` / `4.170705408e7` | true |
| earlier report table KP raw/eff | `1.729526e8` / `4.323816e7` | `1.729526373e8` / `4.323815932e7` | raw true; eff false → `4.323815e7` |
| earlier report table firststrip raw/eff | `4.041676e8` / `1.010419e8` | `4.041675861e8` / `1.010418965e8` | false → `4.041675e8` / `1.010418e8` |
| earlier report table witness raw/eff | `4.361820e8` / `1.090455e8` | `4.361819612e8` / `1.090454903e8` | false → `4.361819e8` / `1.090454e8` |
| earlier report table crossover raw/eff | `1.102648e8` / `2.756620e7` | `1.102648171e8` / `2.756620428e7` | true |

earlier report §4's own raw/effective table has the same pattern (localzero raw/eff, KP eff, firststrip raw/eff, conditional raw are rounded up and false; KP raw, conditional eff, crossover raw/eff are true). The exact code checks in both reports used strictly coarser thresholds and all pass; these are presentation errors only. **Ledger effect:** corrected floors; no separation conclusion changes.

## 5. Coupling-normalization conflict: raw vs effective

`TRAJECTORY_PINNING.md:96` (Lemma 1.1) gives
`D_N(h;S)=D_W(β_N(h)/D²;n)=:D_W^{std}(β_N(h);n)`,
where `D_W^{std}` is the defect of `exp(β_W Σ_p[1−D⁻¹ReTr U_p])`; for SU(2) fundamental (`D=2`) this is `exp(β_W Σ cos θ_p)`, exactly the weight used to define `u=I₂(β_W)/I₁(β_W)` and the C09 ladder. Hence the matched comparison is raw `β_N(h)/β_*`; `β_eff=β_N/4` is the v4 action coupling, and `β_eff/β_*` is a valid but 4× weaker conservative number (both are true lower bounds, `raw=4·eff`). earlier report's normalization erratum against earlier report is correct; earlier report OC-7's "use `β_eff=β_N/4`; raw omits `D²=4`" is conceptually wrong. earlier report's table lists both without this label; relabel the effective column "conservative only". No numerical separation claim is refuted (corrected floors in §4).

## 6. Reproduction, scope, and residual OPEN items

Run from `the working archive/earlier report/`: `python3 redteam.py` → `logs/redteam.log`, `logs/redteam.json`; summary `PASS=21 ERRATUM=28 INFO=2` (errata are intentional red-team findings, not script failures). All decisive comparisons use exact `Fraction`/`int`; floats appear only as display in INFO/sensitivity lines.

**Residual OPEN (actual 4D SU(2) Wilson):** weighted all-order seam/mixed-k tail, finite-support completeness, `(H2)_diag`/`BP_loc`, crossover `β≈2.2`, Smith `E`/`(B°)`, mass gap, continuum and Clay remain OPEN. The shifted-disk counterexample lives on the finite 78-vertex neighbourhood polynomial and does not assert any actual-Wilson analyticity region.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
