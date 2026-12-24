# C09 Bridge/Consumer 2: consumer-ready theorem boxes and corrected constants for E, the lattice mass gap, and (H2)_diag

## Integrator card

- **Exact claims / labels:**
  1. **Corrected conditional fixed-coupling `(M°)`/lattice-gap certificate - `PROVED-CONDITIONAL` (exact `Fraction` arithmetic).** At `β_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000`, using the boundary-deduplicated counts `N_p(12,16)=(80,2728)`, all three exact cap shells `R_caps12+R_caps16+R_caps18`, quoted `N_p(18,20,22)=(23508,80480,551408)`, the Lemma-117 `n≥24` tail and the even `μ=5` tail: `total=0.014991710658 < 0.015`, exact margin `8.289342×10^{-6}`, `T_0=11608`, lattice transfer gap `≥5.8356204651×10^{-5}`. The legacy certificate `total=0.014991719078`, margin `8.280922×10^{-6}` uses stale `(90,2772)` and omits `R_caps16,R_caps18`; the corrected certificate is strictly stronger and still passes.
  2. **Corrected profile endpoints/tail brackets - `PROVED` arithmetic / `CEILING` for the named formal profile.** With corrected counts and all three cap shells, the even `μ=5` profile remains infeasible at `β_W=557/1000` (129 exact intervals), so the formal profile ceiling bracket is still `[0.55615,0.557]` (conditional on quoted `N_p(18,20,22)` and a weighted all-order tail). At `β_0=600203/1000000`: odd `μ_crit∈(9/2,91/20)`, even `μ_crit∈(23/5,47/10)`; finite-low zero-tail infeasibility at `β=11/10` persists (89 intervals).
  3. **E-portal consumer box - `PROVED-CONDITIONAL`.** If the SU(2) Wilson character polymer gas at `β_N(h)/4` satisfies KP with `224 α_N n_N^4 e^{-r_N n_N}≤2/137` eventually, then Smith `E` holds. Exact `β≤0.09` SU(2) constants `(α_*,r_*)=(17/50,9/200)` give `n_crit=783` (`U(783)=0.014269472333<2/137=0.014598540146<U(782)=0.014850159882`). Along the Smith trajectory `β_eff≥e^{20}/8=6.064565×10^7`; every fixed-`β` C09 threshold `≤2.2` has `β_eff/β_*≥2.756620×10^7`. Missing lemma: uniform-in-`N` polymer/KP bound (M1), `OPEN`.
  4. **Mass-gap / `(H2)_diag` scope box - `PROVED` obstruction arithmetic.** `(H2)_diag` quantifies over `k≥12`, `0≤β_k≤k+2`, including the edge `k=12,β_k=14`; exact `w_cube(14)≥2.0547957` exceeds `r_min≤0.02419025249` by `≥84.9431×`. Fixed-`β` C09 positivity cannot supply `(H2)_diag`; missing multiscale/tower inputs (M1)-(M4) remain `OPEN`.
  5. **`(H2)_diag`/Borel series ledger box - `PROVED` finite algebra / `PROVED-CONDITIONAL` on `A20`.** `[β^{20}]E_{c1}=57453578057/21917218111488000+A20/2^{20}` (`known=2.621390076274574×10^{-6}`); Borel `t=2` cumulative known numerator `−33016720`, missing `−41943040·A20`. Leading-log negativity holds iff `A20>−412709/524288=−0.787180`; `β^{20}` positivity iff `A20>−57453578057/20901888000=−2.748727`. `A20` is `OPEN`; actual-Wilson `(H2)` is `OPEN`.
  6. **Unweighted multi-sheet count no-go - `COUNTEREXAMPLE`.** `N_F≥12(m!)^{12}` at `F=6m` gives `sup_F N_F^{1/F}=∞`; no unweighted exponential count bound exists. Weighted bounds remain tiny but do not close the all-order weighted seam/mixed-`k` tail.
  7. **Actual 4D SU(2) Wilson scope verdict - `OPEN`.** No box asserts an actual-Wilson theorem: `E`/FVC/`(B°)`, `(H2)_diag`/`BP_loc`, physical/crossover lattice mass gap, continuum existence/mass gap and Clay remain `OPEN`. Crossover separation `2.2/0.55615=3.9558`.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics and exact series arithmetic only; every actual-Wilson conclusion is either conditional on named premises or `OPEN`.
- **Constants:** corrected certificate `total=0.014991710658`, `margin=8.289342×10^{-6}`, `T0=11608`, `gap≥5.8356204651×10^{-5}`; `β=0.556` corrected `margin=5.334611×10^{-5}`, `T0=11626`; ceiling `[0.55615,0.557]`; `n_crit=783`; `min β_eff/β_*=2.756620×10^7`; `w_cube(14)/r_min≥84.9431`; Borel numerator `−33016720`; `A20` thresholds `−412709/524288`, `−57453578057/20901888000`.
- **Files:** `REPORT.md`, `src/bessel.py`, `src/consumer_cert.py`, `src/scope_audit.py`, `tables/consumer_cert_table.json`, `tables/consumer_bundle.json`, `logs/consumer_cert.log`, `logs/scope_audit.log` (pure Python 3 stdlib; `consumer_cert.py` ends `SUMMARY: ALL ASSERTIONS PASS`; `scope_audit.py` exits 0 with all PASS).
- **One-line public summary:** Re-certified consumer-ready theorem boxes for strong-coupling polymer positivity: the corrected fixed-coupling lattice-gap certificate at `β_W=0.55615` passes with margin `8.289342×10^{-6}`, while Smith `E`, `(H2)_diag`, the physical mass gap, and Clay remain conditional or open; seven stale-constant/profile overclaims are line-locked and corrected.
- **Opening exploited:** prior C07 seed package - conditional `(M°)` certificate at `β_W=55615/100000` (legacy margin `8.280922×10^{-6}`), boundary-deduplication correction `N_p(12,16)=(80,2728)`, complete `F=14/16/18` one-doubled cap census (`R_caps16`, `R_caps18`), anomalous-cap profile counterexample, C07→mass-gap route portal (`n_crit=783`, coupling separation), mass-gap routeI `(H2)_diag` quantifier obstruction, parity ceilings, unweighted entropy no-go, and the cost-20 mixed-spin/`β^{20}`/Borel ledger.
- **Ledger item moved:** **C09-L8** (bridge to C03/C10/C11 and actual-Wilson construction), with C09-L5 scope accounting: `OPEN` → B2 consumer bundle delivered - corrected theorem boxes/constants for fixed-coupling lattice gap, Smith `E`, mass gap, and `(H2)_diag`; overclaim register closed; actual-Wilson targets stay `OPEN`.

---

## 1. Consumer-ready theorem boxes

### Box B2-1 - Corrected conditional `(M°)` / lattice-gap certificate (`PROVED-CONDITIONAL`)

**Hypotheses.** (H_tree) v4 sheet→support tree identities; (H_fin) corrected finite-support census through `F≤16` (boundary-deduplicated `N_p(12,16)=(80,2728)`, `F=12/16/18` exact caps) plus quoted `N_p(18,20,22)=(23508,80480,551408)` and the Lemma-117 `n≥24` tail; (H_tail) a valid weighted majorant `R_{G2}≤S_emb^{emb3}+R_low+R_tail(5,even)` for all `K∉E_{1/2}` (equivalently a valid degree-aware weighted all-order seam/mixed-`k` multi-sheet tail). No `(B°)`/`E`/`(H1)`/`(H2)`/`BP_loc`/UV-OS/OPE/continuum input is assumed.

**Conclusion.** At `β_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000`, `(M°)` holds for all `T≥T_0=11608`, and the SU(2) lattice transfer gap is at least `T_0^{-1}\log(63/32)≥5.8356204651×10^{-5}` in lattice units. Exact outward Bessel/cap/Fraction bounds give

```
x = 0.144509753819
S_emb = 0.000521527713   (N_p(12,16)=(80,2728), quoted N_p(18,20,22))
R_base + caps12 + caps16 + caps18 = 3.079087e-7 + 8.980e-8 + 1.352e-9 + 1.990e-10
R_tail = 0.014469783683
total = 0.014991710658 < 0.015,   margin = 8.289342e-6
wrapping holds at T0=11608 and fails at 11607; monotonicity q_s^4(T/(T+1))^4>1 for T>1000
```

This is fixed-coupling only; it is not a crossover, actual-Wilson weak-coupling, or continuum theorem.

### Box B2-2 - Smith `E` portal (`PROVED-CONDITIONAL`)

Let `D_W(β;n)=16 log Z_{T_n}(β)−log Z_{T_{2n}}(β)`. If for some `K` and every `N≥K`, the Wilson character polymer gas at `β=β_N(h)/4` satisfies KP with `λ_N>α_N>0`, `r_N=λ_N−α_N`, and `224 α_N n_N^4 e^{-r_N n_N}≤2/137` (`n_N/ℓ_0 L^N`), then `|D_N(h;ℓ_0)|=|D_W(β_N(h)/4;n_N)|≤2/137` for all `N≥K`, hence Smith `E` holds. Uniform `α_N≤α_*<∞`, `r_N≥r_*>0` suffice. Exact `β≤0.09` SU(2) constants `(α_*,r_*)=(17/50,9/200)` give the exact threshold

```
U(n)=224*(17/50)*n^4*exp(-(9/200)n)
U(783)=0.014269472333 < 2/137=0.014598540146 < U(782)=0.014850159882
n_crit = 783
```

The only missing C09→E lemma is uniform-in-`N` KP/multiscale control along `β_N(h)/4→∞` (M1), `OPEN`. A fixed-`β` `(M°)` certificate does not imply this without an extra lemma (M1′).

### Box B2-3 - Mass gap / `(H2)_diag` quantifier obstruction (`PROVED` arithmetic)

Smith exact shooting gives `β_N(h)≥e^{20}/2=2.425826×10^8`, hence `β_eff=β_N/4≥e^{20}/8=6.064565×10^7`. For every fixed-`β` C09 threshold, the coupling separation survives:

| fixed-`β` threshold `β_*` | `β_N/β_* ≥` | `β_eff/β_* ≥` |
|---|---:|---:|
| local-zero `1.961620460494…` | `1.236644×10^8` | `3.091610×10^7` |
| Fernández-Procacci `1.454086143788…` | `1.668282×10^8` | `4.170705×10^7` |
| cube-KP `1.402595540094…` | `1.729526×10^8` | `4.323816×10^7` |
| first-strip `0.600203` | `4.041676×10^8` | `1.010419×10^8` |
| crossover `2.2` | `1.102648×10^8` | `2.756620×10^7` |

`(H2)_diag` quantifies over all `k≥12`, `0≤β_k≤k+2`, all diagonal even `L_{0,k}`, and all intermediate non-Wilson pushforwards `μ^(j)`. At the edge `k=12`, `β_k=14`: exact `w_cube(14)=4u(14)^6≥2.0547957` while `r_min≤0.02419025249`, a certified ratio `≥84.9431×` (and `w_cube(2.2)=0.040165819655` already exceeds `r_min` by `1.660413×`). C09 fixed-`β` positivity cannot supply `(H2)_diag`; missing inputs (M1) uniform polymer/KP, (M2) intermediate-law split, (M3) uniform `C_A,Γ`, (M4) diagonal limit/nontriviality/AC regularity remain `OPEN`. The continuum implication `(H1)+(H2)_diag⇒BP⇒gap` is quoted, conditional on M4; no actual-Wilson mass-gap theorem is claimed.

### Box B2-4 - `(H2)_diag`/Borel `t=2` series ledger (`PROVED` finite algebra; `PROVED-CONDITIONAL` on `A20`)

The cost-20 mixed-spin classification (families A-D, no cost 17-19 mixed terms, no other cost-20 mixed term) gives the exact known `β^{20}` coefficient

```
[β^20]E_c1 = 57453578057/21917218111488000 + A20/2^20
known part = 57060613457/21917218111488000 + 641/130459631616
             + 413/64424509440 + 35/14495514624 + 9/2147483648
           = 57453578057/21917218111488000 = 2.621390076274574e-6
```

Borel `t=2` leading-log numerators through cost 20: all-half area≤18 `−32012944`, mixed A `−11520`, mixed B `−10752`, mixed C `−483840`, mixed D `−497664`; cumulative known `−33016720`; missing area-20 all-half term `−41943040·A20`. Hence:

- cumulative leading-log negativity through cost 20 holds iff `A20 > −33016720/41943040 = −412709/524288 = −0.787180`;
- `[β^{20}]E_{c1}>0` holds iff `A20 > −57453578057/20901888000 = −2.748727`.

`A20` is `OPEN`; finiteness of this termwise ledger does not yield actual-Wilson `(H2)`, a lateral Borel-Laplace remainder, or a continuum limit.

### Box B2-5 - Unweighted multi-sheet count no-go (`COUNTEREXAMPLE`)

For each `m≥2`, the unit-cube support with `k_p=m` on all six faces and `m`-cycle monodromies on each face admits at least `N_F≥12(m!)^{12}` connected sheet components through a fixed link with `F=6m`. Since `sup_F N_F^{1/F}=∞`, no unweighted exponential count bound `N_F≤Cμ^F` with finite `C,μ` exists; the `3·5^{F-1}` tail count is false at every order. Weighted cube-family upper bounds are tiny (e.g. `m=2`: `1.40×10^{-7}` at `β=0.55`), so this is an obstruction to unweighted counting/proof architecture, not to a weighted tail lemma.

### Box B2-6 - Actual 4D SU(2) Wilson scope verdict (`OPEN`)

None of Boxes B2-1-B2-5 closes, for actual 4D SU(2) Wilson: Smith `E`/FVC/`(B°)`/tuned-box limit; `(H2)_diag`/`BP_loc`; a physical/crossover lattice mass gap; continuum existence, mass gap, or Clay. The fixed-coupling window `β_W≤0.55615` is separated from crossover `≈2.2` by `2.2/0.55615=3.9558` and from `β_eff≥6.064565×10^7` by `>10^8`.

---

## 2. Corrected certificate arithmetic and checks

`src/consumer_cert.py` uses outward rational Bessel enclosures (`src/bessel.py`, positive series + geometric tail) and exact `Fraction` arithmetic. All floats are display only; PASS/FAIL decisions use exact rational comparisons.

### 2.1 Same-coupling rows

| row | counts | caps | total | margin | T0 | gap lower |
|---|---|---:|---:|---:|---:|---:|
| `β=55615/100000` legacy | `(90,2772)` | 12 | `0.014991719078` | `8.280922e-6` | 11608 | `5.8356204651e-5` |
| `β=55615/100000` counts only | `(80,2728)` | 12 | `0.014991709106` | `8.290894e-6` | 11608 | `5.8356204651e-5` |
| **`β=55615/100000` corrected** | `(80,2728)` | 12+16+18 | **`0.014991710658`** | **`8.289342e-6`** | **11608** | **`5.8356204651e-5`** |
| `β=556/1000` legacy | `(90,2772)` | 12 | `0.015946662623` | `5.333738e-5` | 11626 | `5.8265854429e-5` |
| `β=556/1000` counts only | `(80,2728)` | 12 | `0.015946652271` | `5.334773e-5` | 11626 | `5.8265854429e-5` |
| **`β=556/1000` corrected** | `(80,2728)` | 12+16+18 | **`0.015946653895`** | **`5.334611e-5`** | **11626** | **`5.8265854429e-5`** |

The legacy row reproduces the prior C07 B2 report to all displayed digits (`total=0.014991719078`, margin `8.280922e-6`, `T0=11608`), confirming the engine; an independent Bridge/Consumer 1 recomputation also agrees with the corrected row `total=0.014991710658`, margin `8.289342e-6`, `T0=11608`. Replacing `(90,2772)` by `(80,2728)` reduces `S_emb` by `9.972×10^{-9}`; adding the exact `F=16` and `F=18` one-doubled cap shells raises `R_low` by `1.551×10^{-9}`; net margin improves by `8.42×10^{-9}`. At `β=0.556`, the counts-only row reproduces the prior audit margin `5.334773e-5` exactly; including `R_caps16+R_caps18` gives the consumer-ready `5.334611e-5`.

### 2.2 Formal profile ceiling and tail brackets re-checked with corrected terms

Exact interval subdivision (`prove_infeasible`, monotonicity of `g` and positivity of every term, lower Bessel enclosures at `q_s=1`) with corrected counts and all three cap shells certifies:

- `β_W=557/1000`, even `μ=5`: infeasible for every `F_s∈(0,1)`, `q_s>1` (129 certified intervals); with Box B2-1 this keeps the formal profile ceiling bracket `[0.55615,0.557]` (conditional on quoted `N_p(18,20,22)` and a weighted all-order tail).
- `β_0=600203/1000000`: odd `μ=9/2` feasible (witness `F_s=3/200,q_s=1001/1000`, margin `6.141×10^{-4}`), `μ=91/20` infeasible (33 intervals) ⇒ `μ_crit^{odd}∈(4.50,4.55)`; even `μ=23/5` feasible (margin `1.759×10^{-3}`), `μ=47/10` infeasible (27 intervals) ⇒ `μ_crit^{even}∈(4.60,4.70)`.
- `β=11/10`, explicit finite-low terms alone exceed `F_s` for all `F_s,q_s` even with zero tail (89 intervals): no profile of this entropy form reaches crossover `≈2.2`.

---

## 3. Overclaim / erratum register (line-locked)

Every entry below is checked against the quoted seed line by `src/consumer_cert.py:source_line_checks()` (22/22 pass); machine-readable records are in `tables/consumer_bundle.json`.

| # | Source (file:line) | Issue | Corrected consumer treatment |
|---|---|---|---|
| OC-1 | prior C07 B2 report:35 and `src/profile.py`:31 | Certificate engine uses stale `N_p(12,16)=(90,2772)` and omits `R_caps16,R_caps18` | Use `(80,2728)` and caps12+caps16+caps18: total `0.014991710658`, margin `8.289342e-6`; still PASS. |
| OC-2 | prior C07 boundary-dedup audit:28 | `β=0.556` corrected margin `5.334773e-5` includes counts+caps12 only | With caps16+caps18: total `0.015946653895`, margin `5.334611e-5`, `T0=11626`; still PASS. |
| OC-3 | C07 chief report:17,86; C07 parity report:9 | `0.539/0.5398/0.5402` certificates cannot be `PROVED-CONDITIONAL`; `3·5^{F-1}` tail count is refuted | Keep them `PROOF SKETCH WITH GAPS`; `3·5^{F-1}` is `COUNTEREXAMPLE`; require a weighted tail. |
| OC-4 | prior C07 B2 report:49; C07 parity report:26; cost-20 report:151 | `N_p(18,20,22)=(23508,80480,551408)` is quoted, not independently enumerated; `(FC≤16)` completeness is `OPEN`; `A20` is `OPEN` | Every box lists quoted shells, `(FC≤16)`/shells-through-24 completeness, and a valid weighted seam/mixed-`k` tail as explicit hypotheses. |
| OC-5 | C07 cap-census report:21 | Link-degree-profile-only/degree-2-factor weight formulas fail (24 anomalous `F=18` caps weight `3` vs `260/27`) | Retain full vector `k` at each link and cap incidence topology; profile-only scalars are refuted. |
| OC-6 | cost-20 report:25,39,143,151 | `β^{20}` is partial and Borel negativity conditional on `A20`; not actual-Wilson `(H2)` | Quote the full coefficient with `A20/2^{20}`, `A20` `OPEN`; thresholds `−412709/524288` and `−57453578057/20901888000`; actual-Wilson `(H2)` `OPEN`. |
| OC-7 | C07 bridge/consumer 1 report:17,20,66,166,172 | Fixed-`β` C07 positivity/portal does not discharge Smith `E` or `(H2)_diag`; raw `β_N/β_*` ratios omit `D²=4` | Use `β_eff=β_N/4` (factor 4 smaller); `E`/`(H2)_diag` need missing uniform-in-`N`/multiscale inputs (M1)-(M4); both `OPEN`. |

Additional overclaim guards: no Box B2-1-B2-5 is an actual 4D SU(2) Wilson theorem; `scope_audit.py` asserts `actual_wilson_theorem=False` for every box and requires an explicit `OPEN` scope box. report sibling representation verdict is consistent with this bundle (same conditional gap constant; its profile ceilings are method ceilings, not Wilson no-gos).

---

## 4. Reproduction and files

Pure Python 3 stdlib; run from this directory:

```
python3 src/consumer_cert.py    # exact Bessel/profile/portal/Borel arithmetic; writes logs/consumer_cert.log, tables/consumer_cert_table.json
python3 src/scope_audit.py     # consumer boxes + line-locked overclaim audit; writes logs/scope_audit.log, tables/consumer_bundle.json
```

Expected final lines: `SUMMARY: ALL ASSERTIONS PASS` (`22/22` source line-locks PASS) and all scope-audit checks PASS with exit code 0.

**Final labels (stated once):** `PROVED` - exact Bessel/Fraction certificate arithmetic at `β=55615/100000` and `β=556/1000`, corrected profile infeasibility at `0.557`, tail-rate brackets at `β_0`, zero-tail low-part infeasibility at `11/10`, E-portal threshold `n_crit=783`, coupling-separation/`β=14` arithmetic, exact cost-20 `β^{20}` decomposition and Borel `t=2` numerators, all line-locks. `PROVED-CONDITIONAL` - Box B2-1 `(M°)`/lattice-gap conclusion conditional on `(H_tree),(H_fin),(H_tail)`; Box B2-2 E portal conditional on uniform-in-`N` KP; Borel negativity conditional on `A20>−412709/524288`. `CEILING` - formal parity-profile ceiling `[0.55615,0.557]` and local criteria below `2.2` (method-scoped). `COUNTEREXAMPLE` - unweighted `3·5^{F-1}`/finite-`μ` count bounds, profile-only weights. `OPEN` - weighted degree-aware all-order seam/mixed-`k` tail, `(FC≤16)`/shells-through-24 completeness, independent `N_p(18,20,22)`, `A20`/full `β^{20}`, crossover `2.2`, Smith `E` for actual Wilson, `(H2)_diag`/`BP_loc`, actual 4D SU(2) Wilson mass gap/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
