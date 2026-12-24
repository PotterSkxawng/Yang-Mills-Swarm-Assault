# Campaign ledger audit, seed certification, and scope lock for flux/twist sector thermodynamics

## Integrator card

- **Exact claims and labels.**
  1. **Ledger reconciliation audit (deterministic audit, not a theorem).** At the audit snapshot all 20 campaign lanes had a `CLAIM.md`; 18 had reports (all except the E3 testbed lane and the F1 formalization lane); two had `STATUS.md`. No fixed-target slot claimed work outside its lane assignment. One launch-book assignment conflict (owner column shifted for four ledger items) was flagged and corrected by the Chief, with the lane board now canonical. One substantive duplicate-lane alert remains on C04-L4: three slots declare the same multi-defect/heterogeneous twist-defect LP frontier and two also declare the partial-twist identifiability classification; distinct-method adjudication is requested from the Chief.
  2. **Independent seed constant and LP certification (`PROVED`, finite algebra, re-verified).** Pure stdlib exact rational and 70-digit Decimal checks (97/97 PASS) re-derive: `c = 1/8192`; `delta = e^c - 1`; `L = log(1/delta)`; all nine `GL(3,2)` orbits covering all 127 nonempty twist subsets with exact primal/dual certificates `K_S in {3/2, 5/4, 1, 7/8}` (and `infinity` iff rank < 3); the shape orbit tables for `S3` and `S2`; the `S2` 31-set distribution; all four threshold constants; partial-twist kernel dimensions; and reduced free-rotor theta spot values and switching signs.
  3. **Errata register (`PROVED` exact algebra or arithmetic).** (E1) The seed parenthetical claim that a proper spanning six-twist subset admits a flux-preserving kernel direction fails at `|S| = 6`: exact rank gives dim `ker T_S = 7 - |S|`, dim `ker T_S intersect {sum eta = 0} = max(0, 6 - |S|)`, hence zero at six twists; the unique kernel vector has sum `-1` and changes `p_flux` and `X`. Correct scope for identical-`X` order-flip witnesses is proper spanning `|S| <= 5`; six twists plus `z` or `p_flux` determine the seventh twist and `X`. (E2) The `S2` finite saturated subset count is 20 (4 at 3/2, 4 at 5/4, 11 at 1, 1 at 7/8) plus 11 blind = 31 total, not 15 finite as one seed summary sentence states. (E3) Naive tensoring of an `X = c` orbit kernel with a neutral block of excited trace `z > 0` gives `X = c + log(1 + z) > c`; fixed-`z` sharpness needs an explicit higher-dimensional positive kernel (the bound itself survives). (E4) Single-box trace inequalities must not be labelled with moving-box quantifiers, and continuum transfer of sector-resolved data requires sector-resolved convergence `(P_sec)`, not trace-only `(P)`.
  4. **Ledger status locked from landed reports.** C04-L1: finite-N exact iff theorem, cubic polytope, same-spectrum obstruction and fixed-z repair reported (`PROVED` finite-N algebra; `COUNTEREXAMPLE` positive-kernel class; actual Wilson `OPEN`). C04-L2: strict finite-N spectral flux-vacuum ordering `PROVED`; quantitative `beta_eff = 1` weight hierarchy `OPEN` with an exact holonomy min-max obstruction; multi-time moment/gap sandwich and model-class thermal-switch witness reported and pending red-team adjudication. C04-L3: finite-N shape-resolved LP and cubic reduction certified; actual-Wilson application `OPEN`. C04-L4: identifiability theorem, neutral-spectral collapse, non-box boundary witnesses, and clean-room rerun reported (`PROVED` finite-N algebra; `COUNTEREXAMPLE` positive-kernel class; actual Wilson `OPEN`). C04-L5: toy/reduced-model switching and a reflection-positive positive-twist block witness only; actual Wilson `OPEN`. C04-L6: no landed result; `OPEN`. C04-L7: exact finite-group and reduced-model tables certified; no actual-Wilson claim. C04-L8: two consumer bridge reports supply conditional cards and name missing dynamical inputs; actual-Wilson inputs remain `OPEN`.
- **Scope.** Exact finite-N transfer algebra, positive centre-graded kernels, finite-group/reduced-model testbeds, and consumer implication chains only. No actual 4D SU(2) Wilson principal-box values `z_N`, `r_{k,N}`, sector gaps, `(P_sec)`, `(B_tun)`, Smith `E`, or mass gap are proved; all actual-Wilson targets remain `OPEN`.
- **Constants.** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765e-4`; `L = 9.010852311502157`; `L + log 2 = 9.703999492062`; `L + log 3 = 10.109464600170`; `P = delta/(1+delta) = 1.2206286222e-4`; `r_min = 0.999755874275555`; `r_1c = 0.999918624759`; `r_23 = 0.999902349710`; `r_13 = 0.999877937138`; `r_all = 0.999860499586`; `eta_* = e^(1/2055) - 1 = 4.867364226e-4`.
- **Files.** `seed_checks.py`, `seed_checks.log` (97 PASS / 0 FAIL), `ledger_audit.py`, `ledger_audit.json`, `REPORT.md`, `PROPOSED_DIRECTIVES.md`.
- **One-line public summary.** Independent ledger-officer reconciliation of the flux/twist sector campaign: seed constants and LP tables re-certified, four scope/erratum corrections logged, lane conflicts flagged, and every ledger item locked to its exact label and next decisive test.
- **Opening exploited.** Previous-wave campaign dossier rows C04-01 through C04-11 and the three seed reports (shape-resolved budgets; anisotropic sector calculus; independent twist-subset replication), plus the live lane board, ledger, directives, and all sibling claim and report files.
- **Ledger item moved.** C04-L1 through C04-L8 reconciled with exact seed line credits and scope labels; C04-L4 carries two new errata (E1, E2) and one repaired sharpness proof (E3); C04-L8 and C04-L2/L5 receive landed conditional or model-class reports pending Chief and red-team adjudication; actual-Wilson layers stay `OPEN`.

---

## 1. Sources and replay

Seed references used below:
- **Dossier:** previous-wave campaign dossier rows C04-01 through C04-11 (finite-N Walsh simplex, all-subset LP, thresholds, shape hierarchy, orbit bounds, 2+1D Z2 toy scan, free-rotor switching, partial-twist blindness, FVC shape allocation, rooted-kernel caveat, OPEN actual-Wilson row).
- **Seed A:** "Shape-resolved flux/twist budgets, orbit trace/gap bounds, and exact 2+1D Z2 anisotropy tables" (Theorem 1.1, Theorem 2.1, Proposition 4.1, Section 5).
- **Seed B:** "Anisotropic flux/twist sector calculus, sharp all-shape twist-budget LP, and reduced-model flux-vacuum switching" (Theorems A and B, switching criterion, twisted-ratio identity).
- **Seed C:** "Anisotropic twist-subset budgets and independent replication of flux/twist sector theorems" (Table 1, Section 3 referee card, root-positivity caveat).

Replay from this report's directory:
```
python3 seed_checks.py > seed_checks.log   # SUMMARY PASS=97 FAIL=0, exit 0
python3 ledger_audit.py > ledger_audit.json
```
Both scripts use only Python 3 stdlib (`fractions`, `decimal`, `json`, `re`, `time`). `seed_checks.py` reads no files; `ledger_audit.py` reads only campaign board, slot-mission, and sibling claim files.

## 2. Independent certification results

### 2.1 Constants
All checked to full printed prefixes: `delta`, `L`, `L + log 2`, `L + log 3`, `P`, `r_min`, `r_1c`, `r_23`, `r_13`, `r_all`, and `eta_*`. Exact polynomial identities `r_req = 1 - delta/(K(1+delta))` verified to 60 decimal digits for `K = 3/2, 5/4, 1, 7/8`.

### 2.2 Twist-subset LP (all 127 nonempty subsets)
The 168 matrices of `GL(3,2)` generate nine disjoint orbits covering all 127 subsets exactly:

| Representative | Orbit size | Rank | `K_S` | Primal/dual certificate |
|---|---:|---:|---:|---|
| `{1}` | 7 | 1 | infinity | nonzero perpendicular sector |
| `{1,2}` | 21 | 2 | infinity | nonzero perpendicular sector |
| `{1,2,3}` | 7 | 2 | infinity | nonzero perpendicular sector |
| `{1,2,4}` | 28 | 3 | 3/2 | checked exact |
| `{1,2,3,4}` | 28 | 3 | 5/4 | checked exact |
| `{1,2,4,7}` | 7 | 3 | 1 | checked exact |
| `{1,2,3,4,5}` | 21 | 3 | 1 | checked exact |
| `{1,2,3,4,5,6}` | 7 | 3 | 1 | checked exact |
| `{1,...,7}` | 1 | 3 | 7/8 | checked exact |

Rank census: 7 rank-1, 28 rank-2 (21 pairs + 7 lines), 92 rank-3; 35 blind subsets. For every spanning representative, primal sum and feasibility (`2 sum_{e: k.e=1} x_e <= 1` on `S`), dual sum and feasibility (`2 sum_{k in S: k.e=1} y_k >= 1` for every `e != 0`), and equality to `K_S` pass in exact `Fraction` arithmetic. Threshold evaluations at `A = 0` match `r_1c`, `r_23`, `r_13`, `r_all` to 60 digits.

### 2.3 Shape orbits and S2 counts
- `S3` twist orbit sizes: 3, 3, 1. Saturated unions give `K`: axial class 3/2; weight-2 and weight-3 classes blind; axial plus weight-2 or weight-3 gives 1; weight-2 plus weight-3 gives 5/4; all seven gives 7/8.
- `S2` twist and sector orbit sizes: 2, 2, 1, 1, 1. Over the 31 nonempty orbit unions, `K` distribution is: infinity = 11, 3/2 = 4, 5/4 = 4, 1 = 11, 7/8 = 1. Thus 20 finite saturated subsets and 11 blind, total 31. The four minimal size-3 subsets with `K = 3/2` are present.

### 2.4 Partial-twist kernel dimensions
For spanning `S`:
- Unnormalized map `eta -> (sum_{e: k.e=1} eta_e)_{k in S}` has kernel dimension `7 - |S|` for `|S| = 3,4,5,6,7` (4, 3, 2, 1, 0).
- Flux-preserving kernel (`sum_e eta_e = 0`) has dimension `max(0, 6 - |S|)` = 3, 2, 1, 0, 0.
- At `|S| = 6` the unique unnormalized kernel vector has nonzero sum (explicitly `eta_e = chi_e(k_missing)` with sum `-1`), so it changes `p_flux = (1/8) sum_{k != 0} d_k` by changing the unmeasured twist `d_{k_missing}`. Hence no two probability vectors with the same six measured twists can keep both `p_flux` and `X` fixed while flipping a dominant-sector ordering. Six twists plus `z` (or `p_flux`) fix the seventh twist.

### 2.5 Reduced-model spot checks
With exact 70-digit theta series: at shape `(2,2,1)`, `beta = 1`, `x = (1/4,1/4,1/16)`: `theta_0^exc = 5.069480103`, `theta_001^exc = 4.928680709`, thin flux cheaper. At shape `(2,1,1)`, `beta = 1/2`: `theta_0^exc = 1.128673865`, `theta_010^exc = 1.090826017`, thin flux cheaper. At shape `(2,1,1)`, `beta = 1`: zero sector cheaper (`3.494037229` vs `3.525837059`). All match Seed B to stated precision.

## 3. Errata and adjudications

- **E1 (seed parenthetical kernel claim at six twists; exact linear algebra).** Detail in Section 2.4. Adopt the corrected quantifier: flux-preserving order-flip witnesses require proper spanning `|S| <= 5`; at `|S| = 6`, six twists plus `z` or `p_flux` are determined for `X`, while six twists alone leave a one-parameter flux-changing ambiguity. Several sibling reports independently found the same issue; the ledger should record the corrected statement.
- **E2 (S2 saturated count).** Seed A summary says 15 saturated subsets; its own Section 1 table and this audit give 31 total = 20 finite + 11 blind. Use 20 finite / 31 total.
- **E3 (fixed-z orbit sharpness proof).** Tensoring a kernel with `X = c` with a neutral block of excited trace `z > 0` yields total trace `(1+z)e^c`, so `X = c + log(1+z) > c`. The trace/gap bound `Z_O <= (delta-z)/g` and its sharpness remain valid, but need an explicit positive kernel that keeps total `X = c` (reported by two sibling lanes); naive tensoring must not be cited as the sharpness construction.
- **E4 (quantifier and naming discipline).** A single-box implication `X_T <= c` is not the moving-box statement `(B^o)`; continuum transfer of sector-resolved data requires `(P_sec)`, not trace-only `(P)`. The necessary twist bound `r >= 0.99817518` from the consumer side is strictly weaker than the all-seven sufficient threshold `r_all = 0.99986050` and must not be cited as supplying it.
- **No other seed mathematical erratum found** in constants, LP values, primal/dual certificates, shape orbits, or reduced-model spot values.

## 4. Ledger item verdict table

| Item | Exact target | Seed line-locked evidence and exact content | Label at audit | Actual-Wilson status | Next decisive test | Owner lanes |
|---|---|---|---|---|---|---|
| C04-L1 | actual Wilson twisted ratios and neutral trace at principal box | Dossier C04-01..C04-03; Seed A Theorem 1.1; Seed C Table 1. Walsh identities, finite-N exact criterion, cubic polytope and same-spectrum obstruction reported. | `PROVED` finite-N algebra; `COUNTEREXAMPLE` positive-kernel class | `OPEN` | Produce any fixed principal box with certified `z_N <= A` and spanning twist bound, or prove fixed-lattice ceiling / no-bound theorem; failing lemma `D_L1` named. | P1, E1 |
| C04-L2 | actual Wilson sector gaps and flux-vacuum ordering at `beta ~ 1` | Dossier C04-05; Seed A Theorem 2.1; Seed C eq. (1.2); landed finite-volume moment/gap report. Strict `p_0 > p_e` identity, orbit gap lower bound conditional on `X <= c`, finite-N spectral vacuum ground state. | `PROVED` finite-volume ordering and conditional orbit floors; quantitative `beta_eff = 1` hierarchy `OPEN`; model-class switching `COUNTEREXAMPLE` | `OPEN` for actual values | Certified actual-Wilson ground-gap bracket or multi-time sector trace at the principal box; resolve holonomy min-max obstruction `Omega >= L + log 3 - x = 9.859...`. | P2, E2, wildcard H1 |
| C04-L3 | apply shape-resolved LP thresholds to actual finite boxes | Dossier C04-02/C04-04; Seed A Theorem 1.1 and shape table; Seed B Theorem B; Seed C Table 1. Exact `S3/S2/generic` thresholds and orbits. | `PROVED` finite-N LP algebra; `PROVED-CONDITIONAL` on actual-Wilson inputs | `OPEN` | Supply actual finite Wilson box data `(z_N, d_k)` satisfying a shape-saturated threshold, or prove strict asymptotic slack/attainment in a shape class. | P3, E3 |
| C04-L4 | twisted-ratio constraints with `z/A`/neutral input; partial-twist blindness and sharp witnesses | Dossier C04-03/C04-08/C04-10; Seed A Proposition 4.1; Seed C Theorem and Table 1; landed identifiability, collapse, non-box witness, and clean-rerun reports. | `PROVED` finite-N algebra; `COUNTEREXAMPLE` positive-kernel class; E1/E2 errata; independently re-certified | `OPEN` | Close actual-Wilson `z_N <= A` input; adjudicate duplicate-lane overlap; adopt corrected `|S| = 6` statement. | P4, X1, formal F1, repro F2, theory exploitation, Chief |
| C04-L5 | anisotropic boxes and flux-vacuum switching; symmetry vs thermal switching | Dossier C04-06/C04-07; Seed A Section 3; Seed B Section 0(3); landed model-class switching witness. Shortest-cycle toy dominance; only aspect-crossing ties; free-rotor threshold switch `T1/T2`; block-class thermal switch witness. | `NUMERICAL` toy; `PROVED` reduced model; `COUNTEREXAMPLE` reduced/block class | `OPEN` | Certify actual-Wilson anisotropic box sector traces across coupling/aspect; distinguish exact symmetry ties from rank-driven switching. | X3, E1 secondary |
| C04-L6 | sector-resolved `(P_sec)/(B_tun)` and four-torus FVC slack allocation | Dossier C04-09; Seed A Section 5. Conditional weighted slack `sum_i w_i 2 log(1+q_i*) <= 2/137`; `eta_* = 4.867364226e-4`; per-torus `delta_i = D_*/w_i` invalid. | `PROVED-CONDITIONAL` finite algebra; no landed report at snapshot | `OPEN` | Deliver exact four-torus allocation theorem with exhaustive profile enumeration and certified constants; then supply actual Wilson sector bounds. | computation exploitation claimed, no fixed proof lane |
| C04-L7 | exact 2+1D Z2 / free-rotor / 2D SU(2) tables and separators | Dossier C04-06/C04-10; Seed A Section 3; Seed B Section 0/1; Seed C Section 3. Exact 2D Z2 / Zq / SU(2) thresholds; 2+1D Z2 tables; free-rotor calculus; rooted pure-A iff `T <= 9`. | `PROVED` finite/exact testbeds; `NUMERICAL` toy tables | outside actual Wilson (no overclaim in seeds) | Extend exact tables only as testbed/separator; keep scope tags adjacent. | E1, E3, X2, F2 support |
| C04-L8 | bridge to consumers with exact missing dynamical input named | Dossier Section 3 and C04-11; landed bridge reports. Parametric twist cover to trace; calibrated consumer DAG; theorem cards for `E`, mass gap, `H2`; non-arrows; exact missing inputs. | `PROVED` finite-N algebra bridge; `PROVED-CONDITIONAL` continuum consumer chain (`OPEN` actual Wilson) | `OPEN` | Adjudicate two bridge reports; freeze consumer-ready theorem cards and missing-input list into campaign dossier. | B1, B2 |

## 5. Lane reconciliation and conflict register

Snapshot: all 20 campaign slots have `CLAIM.md`; 18 have reports (all except the E3 testbed lane and the F1 formalization lane); two have `STATUS.md`. Progress visibility relies on claims and reports until status files are adopted campaign-wide. Report presence is not acceptance; Chief and red-team adjudication is still required.

- **Assignment conflict (resolved).** The launch ledger owner column was seeded one slot off for four items (`L5` named the E1 slot, `L6` the E2 slot, `L7` the E3 slot, `L8` the X1 slot). The Chief recorded the lane board as canonical and replaced the owner column with role-based owners. Independent audit confirms every non-cross-cutting owner named in the corrected ledger targets that item in the lane board or slot mission; zero assignment mismatches remain.
- **Duplicate-lane alert on C04-L4 (open).** Three slots declare the same multi-defect/heterogeneous twist-defect LP frontier across all nine orbits (Chief, theory exploitation, P4); theory exploitation and P4 also both declare the partial-twist identifiability classification. Recommended resolution: Chief owns the multi-defect frontier; P4 owns identifiability plus neutral-spectral collapse with the corrected six-twist statement; redirect theory exploitation to a distinct quantitative exploit (heterogeneous-threshold gain on toy/reduced tables or an independent witness catalogue); keep adversarial (X1, X2) and formal/repro (F1, F2) as independent checks.
- **Coverage.** C04-L6 had no fixed-target lane at launch; computation exploitation declared it primary. C04-L7 has no primary proof lane and is supported by four lanes. C04-L8 has two complementary bridge lanes. No active slot is idle at snapshot.
- **Scope audit.** No out-of-lane fixed-target claim found. One slot's scope sentence needs manual review (robustness theorem wording in a boundary-case lane); its claim explicitly labels actual Wilson `OPEN`. One claim lacks the literal word "opening" in its field list but has an opening sentence. All checked reports keep actual-Wilson targets `OPEN` and label toy/reduced/model-class results separately.
- **Freshness.** The live dossier still carries its launch placeholder at snapshot; the ledger and directives were updated by the Chief. Proposed amendments and verdict-card text are delivered in `PROPOSED_DIRECTIVES.md` (Chief remains sole writer of ledger, directives, and dossier).

## 6. Consumer consequences and next-wave target

1. C04-L4 finite-N algebra, partial-twist blindness, and sharp witnesses are independently reproducible; the corrected six-twist statement should be propagated to every consumer that quotes "any proper subset leaves dominant-sector order ambiguous".
2. C04-L8 consumer cards are conditional on actual-Wilson `z_N <= A`, spanning twist data, and `(P_sec)`; no toy, finite-group, or positive-kernel result may be cited as supplying them.
3. Next-wave decisive target remains actual 4D SU(2) Wilson at one fixed principal box: either certified `(z_N, r_{k,N})` satisfying a shape-saturated threshold or an exact fixed-lattice ceiling/impossibility theorem; plus actual sector gap brackets at `beta_eff = 1`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
