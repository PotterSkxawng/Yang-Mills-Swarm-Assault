# Strong-Coupling Polymer Positivity: Consumer-Ready Theorem Boxes for E, the Lattice Mass Gap, and (H2)_diag (v3, all known F<=18 low shells)

## Integrator card

- **Exact claims / labels:**
  1. **Corrected fixed-coupling `(M°)`/lattice-gap certificate (v3) - `PROVED-CONDITIONAL` on named hypotheses and exact rational arithmetic.** At `beta_W=11123/20000=0.55615`, `F_s=3/200`, `q_s=1001/1000`, including boundary-deduplicated `N_p(12,16)=(80,2728)`, the one-doubled cap shells `R_caps12+R_caps16+R_caps18`, the non-mod-2 `n=11` term `R_n11=4x^12*4800+4x^16*39,321,600`, the complete `F=18` two-doubled shell `R_caps18_2d`, and all four known `F=16/18` self-supporting/doubled low shells `R_caps16^(2)`, `R_caps18^(3a)`, `R_caps18^(3b)` with exact outward rational Bessel bounds: `total=0.014998992371723 < 0.015`, exact `margin=1.007628277e-6 > 0`, `T_0=11608`, lattice transfer gap `>= 5.835620465125828e-5` (in lattice units, `T_0^{-1} log(63/32)`). The four added prior-wave two-doubled/low-shell terms sum to `1.303401e-10` (`R_caps16^(2)=9.813575e-11`, `R_caps18_2d=2.916580e-11`, `R_caps18^(3a)=1.100113e-12`, `R_caps18^(3b)=1.938394e-12`), ~7730x below the margin; `R_n11=7.281583584e-6`. The exact witness is tight: any omitted positive `F=18+` shell with upper bound above `1.007628277e-6` kills the witness.
  2. **Row inventory and sensitivity - `PROVED` arithmetic.** Legacy `(90,2772)`+caps12: `total=0.014991719078345`, margin `8.280921655e-6`. Corrected counts+caps12/16/18 without `R_n11`: `total=0.014991710657799`, margin `8.289342201e-6`. With `R_n11` (v2): `total=0.014998992241383`, margin `1.007758617e-6`. With `R_n11` + all known low shells (v3, consumer-ready): `total=0.014998992371723`, margin `1.007628277e-6`. Other witnesses (v3): `beta=0.556` total `0.015954287087158`, margin `4.571291284e-5`, `T_0=11626`, gap `>=5.8265854429e-5`; `beta=0.539` total `0.008384601286812`, margin `6.865398713e-3`, `T_0=11613`, gap `>=5.8331079273e-5`. The `1.00931e-6` headline (`total=0.014998990690`) is a narrower-row value omitting `R_caps16+R_caps18=1.5514e-9` and the prior-wave two-doubled/low-shell terms; it must not be quoted as the all-known-terms consumer margin.
  3. **Profile/tail certificates with all known positive terms - `PROVED` / `CEILING`.** Even `mu=5` profile is infeasible at `beta=0.557` (129 certified intervals); at `beta_0=600203/1000000` the frontier brackets are odd `mu in (9/2, 91/20)` (feasible margin `5.916e-4`; `91/20` infeasible, 33 intervals) and even `mu in (23/5, 47/10)` (feasible margin `1.736e-3`; `47/10` infeasible, 27 intervals); finite-low zero-tail profile is infeasible at `beta=11/10` (89 intervals). All use corrected counts, all cap shells, `R_n11`, and the four new low shells for the upper profiles.
  4. **Smith `E` portal - `PROVED-CONDITIONAL`.** If the Wilson character polymer gas at `beta_N(h)/4` satisfies KP with `lambda_N>alpha_N>0`, `r_N=lambda_N-alpha_N`, and `224 alpha_N n_N^4 exp(-r_N n_N) <= 2/137` eventually, then Smith `E` holds. Exact `beta<=0.09` SU(2) constants `(alpha_*,r_*)=(17/50,9/200)` give `U(783)=0.014269472333 < 2/137=0.014598540146 < U(782)=0.014850159882`, `n_crit=783`. Along Smith's trajectory `beta_N>=e^20/2=2.425826e8`, conservative `beta_eff=beta_N/4>=e^20/8=6.064565e7`; sharp standard ratios `beta_N/beta_*` are `>=1.102648e8` at crossover `2.2`, `>=4.361820e8` at the witness `0.55615`, `>=4.041676e8` at first strip `0.600203`, `>=1.729526e8` at cube-KP, `>=1.668282e8` at FP, `>=1.236644e8` at local-zero, `>=1.130953e8` at tree; conservative effective column `beta_N/(4 beta_*)` is `>=2.756620e7` at crossover and `>=1.090455e8` at the witness. Missing lemma: uniform-in-`N` polymer/KP bound `M1`, `OPEN`.
  5. **Mass gap / `(H2)_diag` quantifier obstruction - `PROVED` arithmetic / `OPEN` actual Wilson.** `(H2)_diag` quantifies over all `k>=12`, `0<=beta_k<=k+2`, all diagonal even `L_{0,k}`, and all intermediate non-Wilson pushforwards. At the edge `k=12, beta_k=14`, exact `w_cube(14)>=2.054796` exceeds `r_min<=0.024190252494` by `>=84.9431x` (current tighter Bessel evaluation `>=84.943471x`); at crossover `w_cube(2.2)>=0.040165820` exceeds `r_min` by `>=1.660413x`. Fixed-beta positivity cannot supply `(H2)_diag`; missing `M1`-`M4` remain `OPEN`.
  6. **`(H2)_diag`/Borel cost-20 ledger - `PROVED` finite algebra.** `A20=65974697/5308416`; partial known `beta^20` coefficient `57453578057/21917218111488000`; full `[beta^20]E_c1=634457894989/43834436222976000`; `C_log^{<=20}(t=2)=-44898160400/(81*pi)`. The stale "A20 OPEN" branch and its `-412709/524288`, `-57453578057/20901888000` thresholds are superseded; actual-Wilson `(H2)` and all-order Borel remain `OPEN`.
  7. **Unweighted multi-sheet count no-go - `COUNTEREXAMPLE`.** Unit-cube supports with `k_p=m` on six faces give `N_F>=12(m!)^12` at `F=6m`; `N_2=49152`, `N_3=1671768834048`, `N_4=20446719959719867318272 > 3*5^23`; `sup_F N_F^{1/F}=inf`. This kills unweighted `C*5^F` tails at all orders, not weighted tails; the closed all-degree-2 sector support bound is repaired separately (current-wave closed-support result), while the seam/mixed-`k` weighted tail stays `OPEN`.
  8. **Actual 4D SU(2) Wilson scope verdict - `OPEN`.** No box asserts an actual-Wilson theorem: `E`/FVC/`(B°)`/tuned box, `(H2)_diag`/`BP_loc`, physical/crossover lattice mass gap, continuum existence/mass gap and Clay remain `OPEN`. Fixed-coupling beta `0.55615` is separated from crossover `2.2` by `2.2/0.55615=3.955767` and from `beta_eff>=6.064565e7` by `>10^8`.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics, exact outward rational Bessel/Fraction arithmetic, and consumer scope accounting only. Every actual-Wilson conclusion is conditional on named premises or `OPEN`.
- **Constants:** v3 `total=0.014998992371723`, `margin=1.007628277e-6`, `T0=11608`, `gap>=5.8356204651e-5`; `beta=0.556` margin `4.571291284e-5`; `beta=0.539` margin `6.865398713e-3`; `n_crit=783`; sharp min raw ratio `>1.10e8`, conservative min effective `>2.75e7`; `w_cube(14)/r_min>=84.9431`; `A20=65974697/5308416`; full `[beta^20]E_c1=634457894989/43834436222976000`; `C_log^{<=20}(t=2)=-44898160400/(81*pi)`.
- **Files:** `REPORT.md`, `CLAIM.md`, `src/consumer_cert.py`, `src/scope_audit.py`, `src/bessel.py`, `tables/consumer_cert_table.json`, `tables/consumer_bundle.json`, `logs/consumer_cert.log`, `logs/scope_audit.log` (pure Python 3 stdlib; exact checks `41 PASS/0 FAIL`, scope audit `90 PASS/0 FAIL`; 69/69 source line-locks and 20 overclaim entries).
- **One-line public summary:** The all-known-low-shell fixed-coupling lattice-gap certificate passes with exact margin `1.007628277e-6` at `beta_W=0.55615`, consumer-ready theorem boxes for Smith `E`, the mass gap, and `(H2)_diag` are stated with explicit hypotheses, and every actual 4D SU(2) Wilson target is enforced `OPEN` with twenty line-locked overclaim corrections.
- **Opening exploited:** unfinished prior-wave consumer-certificate engine (`R_n11`-inclusive v2 row: total `0.014998992241`, margin `1.007758617e-6`, `T0=11608`, no report or scope audit); current-wave Chief boundary/ledger-card computation adding the prior-wave two-doubled/low-shell terms (`v3`: total `0.014998992372`, margin `1.007628277e-6`); prior-wave source reconciliations (`R_n11`, corrected counts `(80,2728)`, exact `A20`, `0.600203` withdrawal); normalization and local-zero errata; and live current-wave sibling reports (bridge/consumer DAG and errata audit, weighted-tail, structural-ceiling, and representation reports).
- **Ledger item moved:** **bridge to downstream constructions**, with **threshold-to-crossover scope accounting**: `OPEN ->` B2 consumer bundle delivered - corrected theorem boxes/constants for fixed-coupling lattice gap, Smith `E`, mass gap, and `(H2)_diag`; v3 all-known-low-shell margin `1.007628277e-6`; twenty-entry overclaim register; actual-Wilson targets stay `OPEN`.

---

## 1. Opening -> result -> ledger change

The prior-wave B2 bundle left three consumer blockers: (i) its corrected fixed-coupling row omitted `R_n11`, so its margin `8.289342e-6` was stale by `7.28e-6`; (ii) a partial `R_n11` revision computed v2 margin `1.007758617e-6` but had no report, no scope audit, and still omitted the prior-wave two-doubled shell and low-shell terms; (iii) the `A20 OPEN`, `beta_eff/beta_*`, local-zero, and profile-only overclaims still circulated across seed reports. In the current wave the Chief boundary/ledger card computed v3 `total=0.014998992371723`, margin `1.007628277e-6`; Bridge/Consumer 1 mapped the consumer DAG and independently flagged the `1.00931e-6` headline as omitting `R_caps16+R_caps18`.

**Result.** We rebuilt the consumer certificate from scratch with exact outward rational Bessel/exp enclosures and integer-exact wrapping, reproducing the legacy `8.280922e-6`, corrected `8.289342e-6`, v2 `1.007758617e-6`, and v3 `1.007628277e-6` rows; all `41` exact checks pass. We then re-derived profile infeasibility/tail-rate/zero-tail certificates with every known positive term, the E-portal and coupling-separation table (both sharp and conservative columns), the `(H2)_diag` endpoint obstruction, and the complete cost-20 `A20`/Borel ledger. Finally we built a 90-check scope audit enforcing `actual_wilson_theorem=False` on every conditional/finite box, requiring the explicit actual-Wilson-`OPEN` box, and line-locking twenty overclaims/errata (including the `1.00931e-6` narrow-row headline, the stale pre-`R_n11` row, the stale `A20 OPEN` box, and current-wave stale repeats).

**Ledger change.** Bridge-to-construction bundle updated from partially landed engine to complete consumer-ready theorem boxes with v3 constants and a closed overclaim register; threshold-to-crossover scope accounting updated to the v3 margin. No actual-Wilson target is closed.

---

## 2. Consumer-ready theorem boxes

### B2-1 - Conditional fixed-coupling `(M°)`/lattice-gap certificate (`PROVED-CONDITIONAL`)

**Hypotheses.** (H_tree) v4 sheet-to-support tree identities; (H_fin) corrected boundary-deduplicated `N_p(12,16)=(80,2728)`, exact one-doubled caps12/16/18, `R_n11`, the prior-wave two-doubled shell `R_caps18_2d`, the prior-wave low shells `R_caps16^(2)`, `R_caps18^(3a,3b)`, quoted `N_p(18,20,22)=(23508,80480,551408)` and Lemma-117 `n>=24` tail; (H_tail) a valid weighted degree-aware all-order seam/mixed-`k` multi-sheet tail majorant for all `K notin E_{1/2}`. No `(B°)`/`E`/`(H1)`/`(H2)`/`BP_loc`/UV-OS/OPE/continuum input is assumed.

**Conclusion.** At `beta_W=11123/20000`, `F_s=3/200`, `q_s=1001/1000`, `(M°)` holds for all `T>=T_0=11608`, with SU(2) lattice transfer gap at least `T_0^{-1} log(63/32) >= 5.8356204651e-5`. Exact outward enclosures give `x=0.144509753819`, `S_emb=0.000521527713`, `R_base=3.079087e-7`, `R_caps12=8.980e-8`, `R_caps16=1.352e-9`, `R_caps18=1.990e-10`, `R_n11=7.281583584e-6`, `new_sum=1.303401e-10`, `R_tail=0.014469783683`, `total=0.014998992371723`, `margin=1.007628277e-6`. Wrapping holds at `T0=11608` and fails at `11607`.

**Scope caveat.** Fixed-coupling only; not a crossover, actual-Wilson weak-coupling, or continuum theorem. `N_p(18,20,22)`, full finite-shell completeness beyond known classes, and the weighted tail remain explicit hypotheses.

### B2-2 - Smith `E` portal (`PROVED-CONDITIONAL`)

If the Wilson character polymer gas at `beta=beta_N(h)/4` satisfies KP with `lambda_N>alpha_N>0`, `r_N=lambda_N-alpha_N`, and `224 alpha_N n_N^4 exp(-r_N n_N) <= 2/137` for all large `N` (with `n_N/ell_0 L^N`), then `|D_W(beta_N(h)/4;n_N)|<=2/137`, hence Smith `E`. Uniform `alpha_N<=alpha_*<inf`, `r_N>=r_*>0` suffice. Exact `beta<=0.09` constants `(alpha_*,r_*)=(17/50,9/200)` give `U(783)=0.014269472333 < 2/137=0.014598540146 < U(782)=0.014850159882`, `n_crit=783`. Missing lemma: uniform-in-`N` KP/multiscale control `M1`, `OPEN`. A fixed-beta certificate does not imply it without `M1′`.

### B2-3 - Mass gap / `(H2)_diag` quantifier obstruction (`PROVED` arithmetic / `OPEN`)

Smith shooting gives `beta_N(h)>=e^20/2=2.425826e8`, `beta_eff=beta_N/4>=e^20/8=6.064565e7`. Sharp standard separations `beta_N/beta_*`: crossover `2.2` `>=1.102648e8`; witness `0.55615` `>=4.361820e8`; first strip `0.600203` `>=4.041676e8`; cube-KP `1.40260` `>=1.729526e8`; FP `1.45409` `>=1.668282e8`; local-zero `1.96162` `>=1.236644e8`; tree `2.14494` `>=1.130953e8`. Conservative effective column `beta_N/(4 beta_*)`: crossover `>=2.756620e7`, witness `>=1.090455e8`. `(H2)_diag` includes `k=12, beta_k=14`, where `w_cube(14)>=2.054796` exceeds `r_min<=0.024190252494` by `>=84.9431x`; at crossover `beta=2.2`, `w_cube(2.2)>=0.040165820` exceeds `r_min` by `>=1.660413x`. C09 fixed-beta positivity cannot supply `(H2)_diag`; missing `M1` uniform polymer/KP, `M2` intermediate-law split, `M3` uniform `C_A,Gamma`, `M4` diagonal limit/nontriviality/AC regularity remain `OPEN`. No actual-Wilson mass-gap theorem is claimed.

### B2-4 - `(H2)_diag` / Borel cost-20 series ledger (`PROVED` finite algebra)

`[beta^20]E_c1 = 57453578057/21917218111488000 + A20/2^20`, with `A20=65974697/5308416=12.428320802288`; decomposition `57060613457/21917218111488000 + 641/130459631616 + 413/64424509440 + 35/14495514624 + 9/2147483648` matches the known part; full `[beta^20]E_c1=634457894989/43834436222976000=1.447396042147444e-5>0`. Borel `t=2` cumulative through cost 20: `-33016720 - 41943040*A20 = -44898160400/81`, i.e. `C_log^{<=20}(t=2)=-44898160400/(81*pi)=-176438621.318340`; component sum `-32035216 - 981504 - 42223806080/81 = -44898160400/81` matches. The stale `A20 OPEN` branch and thresholds are superseded by the exact rational `A20`; actual-Wilson `(H2)` and all-order lateral Borel-Laplace remainder remain `OPEN`.

### B2-5 - Unweighted multi-sheet count no-go (`COUNTEREXAMPLE`)

For `m>=2`, the unit-cube support with `k_p=m` on all six faces and `m`-cycle monodromies has at least `N_F>=12(m!)^12` connected components through a fixed link with `F=6m`, so `sup_F N_F^{1/F}=inf`; no unweighted exponential count `C mu^F` exists. Exact values `N_2=49152`, `N_3=1671768834048`, `N_4=20446719959719867318272 > 3*5^23=35762786865234375`. This obstructs unweighted counting frameworks only; weighted bounds remain tiny. The closed all-degree-2 support count is repaired separately (`N_closed(n)<=6*5^{n-1}`, `B_deg2<=1.538812106e-5` at `beta=0.539`), while weighted seam/mixed-`k` tails remain `OPEN`.

### B2-6 - Actual 4D SU(2) Wilson scope verdict (`OPEN`)

None of B2-1..B2-5 closes, for actual 4D SU(2) Wilson: Smith `E`/FVC/`(B°)`/tuned-box limit; `(H2)_diag`/`BP_loc`; a physical/crossover lattice mass gap; continuum existence, mass gap, or Clay. The fixed-coupling window `beta_W<=0.55615` is separated from crossover `~2.2` by `2.2/0.55615=3.955767` and from `beta_eff>=6.064565e7` by `>10^8`.

---

## 3. Arithmetic, certificates, and checks

`src/consumer_cert.py` uses pure Python 3 stdlib and exact `Fraction` arithmetic; Bessel/exp bounds are outward positive-series enclosures with geometric tails; wrapping uses integer-exact powers. Floats are display only. Final log: `SUMMARY: PASS=41 FAIL=0`, `SUMMARY: ALL ASSERTIONS PASS`.

### 3.1 Fixed-coupling rows

| row | counts | caps | R_n11 | new shells | total | margin | T0 | gap lower |
|---|---|---|---:|---:|---:|---:|---:|---:|
| legacy | `(90,2772)` | 12 | no | no | `0.014991719078345` | `8.280921655e-6` | 11608 | `5.8356204651e-5` |
| corrected no-R_n11 | `(80,2728)` | 12+16+18 | no | no | `0.014991710657799` | `8.289342201e-6` | 11608 | `5.8356204651e-5` |
| v2 (`R_n11`) | `(80,2728)` | 12+16+18 | yes | no | `0.014998992241383` | `1.007758617e-6` | 11608 | `5.8356204651e-5` |
| **v3 (consumer-ready)** | `(80,2728)` | 12+16+18 | yes | yes | **`0.014998992371723`** | **`1.007628277e-6`** | **11608** | **`5.8356204651e-5`** |
| `beta=0.556` v2 | `(80,2728)` | 12+16+18 | yes | no | `0.015954286951175` | `4.571304882e-5` | 11626 | `5.8265854429e-5` |
| `beta=0.556` v3 | `(80,2728)` | 12+16+18 | yes | yes | `0.015954287087158` | `4.571291284e-5` | 11626 | `5.8265854429e-5` |
| `beta=0.539` v2 | `(80,2728)` | 12+16+18 | yes | no | `0.008384601207185` | `6.865398793e-3` | 11613 | `5.8331079273e-5` |
| `beta=0.539` v3 | `(80,2728)` | 12+16+18 | yes | yes | `0.008384601286812` | `6.865398713e-3` | 11613 | `5.8331079273e-5` |

v3 component separation at `beta_W=0.55615`: `S_emb=0.000521527713`, `R_base=3.079087e-7`, `R_caps12=8.980e-8`, `R_caps16=1.352e-9`, `R_caps18=1.990e-10`, `R_n11=7.281583584e-6`, `new_sum=1.303401e-10` (`R_caps16^(2)=9.813575e-11`, `R_caps18_2d=2.916580e-11`, `R_caps18^(3a)=1.100113e-12`, `R_caps18^(3b)=1.938394e-12`), `R_tail=0.014469783683`. Corruption controls: adding any positive omitted shell above `1.007628277e-6` flips the witness to FAIL; dropping `R_n11` and the four new shells shifts the margin exactly back to `8.289342201e-6`; `R_caps18_2d` at `0.556` reproduces the certified `3.055953e-11 <= 3.0560e-11`.

### 3.2 Profile ceilings, tail-rate brackets, zero-tail no-go

All certificates use corrected counts, caps12/16/18, `R_n11`, and the four new low shells. `beta=557/1000`, even `mu=5`: infeasible, 129 intervals. `beta_0=600203/1000000`: odd `mu=9/2` feasible margin `5.916e-4`, odd `mu=91/20` infeasible 33 intervals; even `mu=23/5` feasible margin `1.736e-3`, even `mu=47/10` infeasible 27 intervals. `beta=11/10` finite-low zero-tail: infeasible, 89 intervals. (The current-wave certified computation lane further tightens these brackets to `[0.5567,0.5568]` for the R_n11 profile and `[0.600170,0.600180]` for the corrected 0.600203 ceiling; adding the positive v3 low terms cannot restore feasibility, and the feasibility witnesses have margins `~1e-5`, far above `1.3e-10`.)

### 3.3 E portal and `(H2)_diag` arithmetic

`U(782)=[0.014850159882,0.014850159882] > 2/137`, `U(783)=[0.014269472333,0.014269472333] < 2/137`, `n_crit=783`. `beta_N>=2.425826e8`, `beta_eff>=6.064565e7`. `w_cube(14)>=2.054795745719`, `r_min<=0.024190252494`, ratio `>=84.943129` (tighter current-wave Bessel evaluation `>=84.943471`); `w_cube(2.2)>=0.040165819655`, ratio to `r_min` `>=1.660413`.

### 3.4 Scope audit and overclaim register

`src/scope_audit.py` exits 0 with `SUMMARY: PASS=90 FAIL=0`. Checks: 6 boxes, `actual_wilson_theorem=False` on every box, exactly one explicit `OPEN` scope box (B2-6), box constants consistent with the certificate table, 20 overclaim entries line-locked to source lines, 8 current-wave dependency line-locks, and the prior-wave delivery-gap record. Key register entries:

| # | Item | Erratum | Corrected consumer treatment |
|---|---|---|---|
| OC-1 | prior corrected box | omits `R_n11`; margin `8.289342e-6` stale | v2 `1.007758617e-6`; v3 `1.007628277e-6` |
| OC-2 | prior Borel box | `A20 OPEN` stale | exact `A20=65974697/5308416`; full `beta^20` and `C_log` as above; actual `(H2)` OPEN |
| OC-3 | scout reconciliation headline | `1.00931e-6` / `0.014998990690` omits `R_caps16+R_caps18` and new shells | consumer v3 `1.007628277e-6`; non-breaking, witness PASSES |
| OC-4 | closeout dossier bridge line | repeats `1.00931e-6` as final box | use v3; two-doubled shell Bessel insertion no longer pending |
| OC-5/6 | legacy fixed-coupling box | `(90,2772)` overcount; omits `R_n11`/caps16/18/new shells | corrected `(80,2728)` and full v3; legacy kept only as historical check |
| OC-7 | profile tail claim | `3*5^{F-1}` count false; 0.539-0.5402 certificates cannot be conditional | keep PROOF SKETCH WITH GAPS; unweighted count is COUNTEREXAMPLE (B2-5) |
| OC-8 | profile-only cap weights | link-degree-profile-only/degree-2 factor weights fail (24 anomalous F=18 caps weight 3 vs 260/27) | retain full vector `k` at each link |
| OC-9/10 | raw separation and E portal | raw `beta_N/beta_*` conflated with effective; portal is not an E theorem | report sharp raw (min `>1.10e8`) and conservative effective (min `>2.75e7`); E conditional on M1 OPEN |
| OC-11 | local-zero ceiling | `1.96162` is origin-Taylor radius only, not finite-box no-go | sharp local ceiling tree `2.1449402492<2.2`; re-centered series converge across 2.2 |
| OC-12 | degree-2 support count | `6*5^{n-1}` false at n=2 (`105>30`) | closed all-degree-2 sector repaired in current wave (`N_closed(1..6)=0,0,0,0,0,12`, `B_deg2<=1.538812106e-5`); unrestricted count and seam/mixed-k tail OPEN |
| OC-13 | representation profile labels | base/full-link-degree profiles swapped | base `{2:32}`, full `{2:28,3:4}`; weights/counts unaffected |
| OC-14 | linear-tuning example | `c>=0.05` touches `k=12` at `beta_*=0.600203` | sharp condition `c>beta_*/12=0.0500169166...` |
| OC-15 | ratio rounding | `beta_eff/2.2=2.756620428e7` is below `2.76e7` | use `>2.75e7` or `2.756620e7` |
| OC-16 | two-doubled endpoint sentence | pre-`R_n11`; shell previously uncertified | certified bound `<=3.0560e-11` at 0.556, `<=9.1653e-11` endpoint; v3 margin positive |
| OC-17 | prior-wave low shells | left without Bessel bounds | exact outward bounds inserted: `new_sum=1.303401e-10`; v2 margin lowered by exactly this to v3 |
| OC-18 | scope wall | any actual-Wilson crossover/mass-gap/continuum/Clay theorem claim is overclaim | enforced: B2-1..B2-5 `actual_wilson_theorem=False`; B2-6 explicit OPEN |
| OC-19 | current-wave scout item 2 | repeats `0.014998990690` / `1.00931e-6` as current corrected row | superseded by v3; current-wave Bridge/Consumer 1 independently flags the same `1.551e-9` omission |
| OC-20 | current-wave cube structural report | inherited `triangles=16,374` is 3x unordered triangle count | unordered triangles `T=5,458`; no threshold/constant depends on it |

A prior-wave delivery gap (engine/log present, no report and no scope audit) is recorded; this bundle supplies the consumer boxes and scope audit.

---

## 4. Consumer bridge and wall accounting

Every accepted C09 result maps to a consumer with explicit missing hypotheses; no C09 result node derives Wall-I (`E`, `(B_tun)`, gap), Wall-II (`(H2)_diag`, `BP_loc`, gap), constructive existence, or Clay. Minimal open cut sets remain Wall-I `{(B_tun)}` or `{CTL_s, X_cont<1/8192}` or portal `{M1_uniform_KP}` (+ `M1′` for the fixed-beta certificate); Wall-II `{(BL),(BP_f)}` or `{M1,M2}` or `{BorelRem}`; existence `{Balaban, O4c, L10, (I1)/(I2)}` plus Wightman/OS and a gap route. The current-wave Bridge/Consumer 1 machine-readable DAG (64 nodes, 16 AND-hyperedges, 24 constraint/obstruction relations, acyclic) confirms the no-edge verdict; our B2 boxes supply the theorem statements/constants it consumes. The only positive Wall-I arrow remains the portal contract `M1_uniform_KP => WallI_E`, with `n_crit=783`. Actual 4D SU(2) Wilson targets stay `OPEN`.

---

## 5. Reproduction

Pure Python 3 stdlib, run from this directory:

```
python3 src/consumer_cert.py    # exact Bessel/Fraction rows, profile/tail, portal, Borel, line-locks; writes logs/ and tables/consumer_cert_table.json
python3 src/scope_audit.py      # box scope enforcement + overclaim register; writes logs/scope_audit.log and tables/consumer_bundle.json
```

Expected summaries: `consumer_cert.py` -> `SUMMARY: PASS=41 FAIL=0` / `SUMMARY: ALL ASSERTIONS PASS`; `scope_audit.py` -> `SUMMARY: PASS=90 FAIL=0` / `SUMMARY: ALL ASSERTIONS PASS`. Source line-locks: 69/69 PASS. Overclaim entries: 20, all line-locked. Actual-Wilson scope: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
