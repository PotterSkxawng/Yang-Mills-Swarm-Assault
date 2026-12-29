# Campaign C09-L5: Strong-Coupling Threshold-to-Crossover Boundary Card and Chief Ledger Constant

## Integrator card

- **Exact claims / labels:**
  1. **C09-L5 boundary-to-crossover card - `PROVED` exact arithmetic + `PROVED-CONDITIONAL` fixed-coupling box; actual-Wilson crossover `OPEN`.** All listed local scalar criteria stop strictly below crossover: `beta_KP <= 1.402595540095`, `beta_Shearer <= 1.404348147438`, `beta_FP <= 1.454086143788`, `beta_localzero <= 1.961620460495` (origin-Taylor radius only), `beta_tree <= 2.144940249229 < 2.2`; exact gap `2.2 - beta_tree >= 0.055059750771` (2.50%). Crossover/witness ratio `2.2 / 0.55615 = 44000/11123 = 3.955767...`. Certified separations with `e^20 in [4.851651954e8, ...]`: at crossover raw `beta_N/2.2 >= 1.102648e8`, effective `>= 2.756620e7`; at the witness `0.55615` raw `>= 4.361820e8`, effective `>= 1.090455e8`; first strip `0.600203` raw `>= 4.041676e8`. Portal `U(783) <= 0.014269472333 < 2/137 < 0.014850159882 <= U(782)` gives `n_crit = 783`. Edge `w_cube(14)/r_min >= 84.943471` (`r_min` rational inside the earlier report bracket `[0.024190252493510478, 0.024190252493511366]`), and at `beta=2.2`, `w_cube(2.2)/r_min >= 1.660413`. The `0.600203` crossing is independently re-confirmed withdrawn: at `x=0.153691448195`, `R_n11 = 4x^12*4800 + 4x^16*39,321,600 = 1.857857449e-5`, flipping the earlier report margin `+3.2453e-6` to `-1.533327449e-5`. Linear-tuning boundary: `beta_*/12 = 0.0500169167... > 0.05`, so the `c >= 0.05` example is false.
  2. **Chief ledger constant, re-decided witness at `beta_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000` - `PROVED-CONDITIONAL` on inherited shell census/tail; `PROVED` exact rational arithmetic.** Including corrected `N_p(12,16)=(80,2728)`, all one-doubled cap shells, `R_n11`, the complete `F=18` two-doubled shell `R_caps18_2d`, and all new earlier report low terms `R_caps16^(2)`, `R_caps18^(3a)`, `R_caps18^(3b)`: `total = 0.014998992371723... < 0.015`, exact margin `1.007628277e-6 > 0` (exact rational in `chief_checks.json`). The four added low terms sum to `1.303401e-10`, i.e. ~7730x below the margin; they reduce the `R_n11`-only margin `1.007758617e-6` by exactly `1.303401e-10`. `beta=0.556` margin `4.571291284e-5`; `beta=0.539` margin `6.865398713e-3`. `T_0=11608`; lattice transfer gap `>= 5.835620465125828e-5`.
  3. **Inherited arithmetic / representation audit - `PROVED` exact finite algebra.** `L(k,k)=2^k/(k+1)` (`k=1..6`); `L(2,2,2)=8/3`, `L(2^4)=8`, `L(2^6)=4832/63`, `L(1,2,3)=2`, `L(1,1,4)=0`; degree-3 closed form equals brute-force `nadm` on all admissible `(a,b,c)` with `a+b+c<=18`; earlier report triangular minor has zero entries below the diagonal, diagonal `L(2r,r,r)=2^{2r}/(2r+1)`, and exact `4x4` determinant `1048576/945 != 0`; cap sums `7362320/81 + 646816/81 = 889904/9`, `538720/9 + 557600/81 = 5406080/81`, full `F=18` aggregate `1182320096/2187`; support-count erratum `C(6,2)+6*15 = 105 > 30`.
- **Scope:** Fixed-coupling strong-coupling polymer/sheet arithmetic and finite graph/local-method ceilings only. No actual 4D SU(2) Wilson theorem at crossover `2.2`, no mass-gap, continuum, or Clay claim. The `0.55615` witness remains conditional on the inherited shell counts/tail lemmas and on the finite-shell completeness being re-decided by the C09-L6 computation lane.
- **Constants:** `beta_tree <= 2.144940249229`; gap `0.055059750771`; `2.2/0.55615=44000/11123`; separations crossover `1.102648e8` raw / `2.756620e7` eff, witness `4.361820e8` raw / `1.090455e8` eff; `n_crit=783`; `w_cube(14)/r_min>=84.943471`; `w_cube(2.2)/r_min>=1.660413`; `R_n11(0.55615)=7.281583584e-6`; `R_n11(0.600203)=1.857857449e-5`; new low terms `R_caps16_2=9.813575e-11`, `R_caps18_2d=2.916580e-11`, `R_caps18_3a=1.100113e-12`, `R_caps18_3b=1.938394e-12`; witness total `0.014998992371723`, margin `1.007628277e-6`; `T0=11608`; gap `5.835620465125828e-5`.
- **Files:** `REPORT.md`, `chief_checks.py` (pure Python 3 stdlib, exact `int`/`Fraction`, no sibling imports), `chief_checks.log` (57 PASS / 0 FAIL, ~21 s CPU), `chief_checks.json` (exact rationals + 27 source line-locks).
- **One-line public summary:** C09's threshold-to-crossover boundary card is exact and leaves every local scalar criterion below crossover, while the corrected fixed-coupling witness survives all known `F<=18` low shells with margin `1.007628277e-6 > 0` (conditional, fixed-coupling only).
- **Opening exploited:** earlier report `R_n11` reconciliation; earlier report complete two-doubled shell; earlier report uncertified low terms; earlier report threshold/crossover boundary audit; earlier report local-zero reinterpretation; earlier report `R_n11`-complete consumer engine; earlier report infinite-rank seam-link thesis; earlier report/earlier report/earlier report/earlier report/earlier report/earlier report/earlier report/earlier report seeds.
- **Ledger item moved:** **C09-L5** moves from `OPEN` to a line-locked certified boundary/crossover card (`PROVED` arithmetic, `PROVED-CONDITIONAL` fixed-coupling box, actual-Wilson crossover `OPEN`); the C09-L5/L6 conditional witness constant is sharpened from `1.007758617e-6` (`R_n11` only) to `1.007628277e-6` with all known earlier report/earlier report low shells included. **C09-L6** final ownership remains with the dedicated computation and referee lanes; this report supplies the Chief sensitivity audit and line-lock, not a duplicate lane.

---

## 1. Opening -> result -> ledger change

The report closeout left two coupled gaps on the path from strong coupling to crossover (C09-L5): (i) the corrected witness at `beta_W=55615/100000` had margin `1.00931e-6` in the earlier report source-level reconciliation (`1.007758617e-6` once the F=16/F=18 one-doubled cap shells omitted from that reconciliation are included and exact outward Bessel enclosures are used), while earlier report and earlier report supplied four new positive low-shell terms with no combined certified re-decision; (ii) the threshold-to-crossover arithmetic (ladder, `beta_eff/beta_*` separations, portal, edge ratio, endpoint `R_n11` flip, tuning boundary) was spread across earlier report/176/179/180 and earlier report without one line-locked card.

**Result.** `chief_checks.py` independently re-derives every constant from the definitions with outward rational enclosures (no sibling imports): the witness is re-decided including `R_n11`, `R_caps18_2d`, `R_caps16^(2)`, `R_caps18^(3a,b)`, with exact margin `1.007628277e-6 > 0`; the boundary card reproduces the ladder, separations, portal, edge ratios, endpoint flip and tuning boundary exactly.

**Ledger change.** C09-L5: `OPEN` -> certified boundary card + updated conditional witness constant. C09-L6/L5 witness: `1.007758617e-6` (`R_n11` only) -> `1.007628277e-6` (all known low shells). Actual 4D SU(2) Wilson crossover `2.2`, mass gap and continuum remain `OPEN`.

## 2. Fixed-coupling witness re-decision (exact rational)

At `beta_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000`, `q_eff = q_s/(1-F_s)^2`, `Psi = 1/(1-(2/3)F_s)`, `x = u q_eff Psi^2` with `u=I_2(beta)/I_1(beta)` and `a1=I_3(beta)/I_1(beta)` bounded outward by exact Bessel series. Rows (exact `Fraction` arithmetic; floats shown for display):

| Row | Terms included | Total | Margin `F_s - total` |
|---|---|---|---|
| legacy earlier report | stale `N_p=(90,2772)`, caps12 only, no `R_n11` | `0.014991719078345` | `8.280921655e-6` |
| corrected no `R_n11` | `N_p=(80,2728)`, caps12/16/18 one-doubled | `0.014991710657799` | `8.289342201e-6` |
| consumer v2 | + `R_n11 = 4x^12*4800 + 4x^16*39,321,600` | `0.014998992241383` | `1.007758617e-6` |
| **v3 (this report)** | **+ `R_caps18_2d + R_caps16^(2) + R_caps18^(3a,b)`** | **`0.014998992371723`** | **`1.007628277e-6 > 0`** |

Added low-shell terms (same `q_eff^n Psi^L` convention as earlier report; coefficients line-locked to earlier report/earlier report):

- `R_caps16^(2) = (557600/81) a1^2 u^12 q_eff^14 Psi^25 = 9.813575e-11`;
- `R_caps18_2d = a1^2 u^14 q_eff^16 [(7362320/81) Psi^28 + (646816/81) Psi^29] = 2.916580e-11` (at `beta=0.556`, `F_s=2/125`, this gives `3.055953e-11 <= 3.0560e-11`, matching the earlier report certified bound);
- `R_caps18^(3a) = (12938000/2187) a1^3 u^12 q_eff^15 Psi^25 = 1.100113e-12`;
- `R_caps18^(3b) = (275840/27) a1^3 u^12 q_eff^15 Psi^27 = 1.938394e-12`.

Sensitivity and corruption controls: total `v3 = v2 + new_sum` and `v3 margin = v2 margin - new_sum` identically; dropping `R_n11` shifts the margin by exactly `7.281583584e-6`; inflating `R_caps16^(2)` by `20000x` breaks the margin (`F_s - total = -9.549887e-7 < 0`). Other rows: `beta=0.556` total `0.015954287087158`, margin `4.571291284e-5`; `beta=0.539` total `0.008384601286812`, margin `6.865398713e-3`; both pass with all known terms. Wrapping `T_0=11608` (`beta=0.556`: `11626`; `beta=0.539`: `11613`), and `log(63/32)/T_0 >= 5.835620465125828e-5`.

## 3. Threshold-to-crossover boundary card (C09-L5)

| Criterion (upper endpoint) | Value | Gap to `2.2` |
|---|---:|---:|
| KP | `1.402595540095` | `0.797404459905` |
| Shearer | `1.404348147438` | `0.795651852562` |
| Fernandez-Procacci | `1.454086143788` | `0.745913856212` |
| clique | `1.948815232293` | `0.251184767707` |
| local-zero (origin-Taylor radius only, earlier report) | `1.961620460495` | `0.238379539505` |
| regular-tree uniqueness | `2.144940249229` | `0.055059750771` (2.50%) |

Separation table (`raw = (e^20/2)/beta_up`, `eff = (e^20/8)/beta_up`; `e^20` enclosed by exact series):

| `beta_up` | raw lower | effective lower |
|---|---:|---:|
| tree `2.144940249229` | `1.130953e8` | `2.827382e7` |
| local-zero `1.961620460495` | `1.236644e8` | `3.091610e7` |
| FP `1.454086143788` | `1.668282e8` | `4.170705e7` |
| KP `1.402595540095` | `1.729526e8` | `4.323816e7` |
| first strip `0.600203` | `4.041676e8` | `1.010419e8` |
| witness `0.55615` | `4.361820e8` | `1.090455e8` |
| crossover `2.2` | `1.102648e8` | `2.756620e7` |

Additional exact checks: `U(782)_lo = 0.014850159882 > 2/137 = 0.014598540146 > U(783)_hi = 0.014269472333` (`n_crit=783`); at `beta=14`, `w_cube >= 2.054804000623` gives `w_cube(14)/r_min >= 84.943471`; at `beta=2.2`, `w_cube >= 0.040165819655` gives ratio `1.660413`; endpoint `0.600203` has `R_n11=1.857857449e-5`, so `+3.2453e-6 - R_n11 = -1.533327449e-5 < 0` (crossing withdrawn); linear tuning requires `c > beta_*/12 = 0.0500169167...`, refuting the `c >= 0.05` example.

## 4. Independent arithmetic and representation audit

- Link matching: `L(k,k)=2^k/(k+1)` for `k=1..6`; `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L((2)^6)=4832/63`, `L(1,2,3)=2`, `L(1,1,4)=0`; degree-3 closed form equals brute-force `nadm` for every admissible `(a,b,c)` with `a+b+c <= 18` (and returns 0 on triangle-inadmissible triples); `R(1)^2=3`.
- earlier report triangular minor: `L(2r,j,j)=0` for `j<r` and `L(2r,r,r)=2^{2r}/(2r+1)` for `r=1..4`; exact `4x4` determinant `1048576/945 != 0`, confirming the infinite-rank triangular-minor thesis arithmetic. earlier report's own `checks.log` records `31 PASS / 0 FAIL`; this audit re-verifies only the load-bearing algebra and leaves full report acceptance to the dedicated audit lane.
- Cap arithmetic: `7362320/81 + 646816/81 = 889904/9`; `538720/9 + 557600/81 = 5406080/81`; `11491264/27 + 7362320/81 + 646816/81 + 12938000/2187 + 275840/27 = 1182320096/2187`; all nine cap coefficients are strictly positive (so infeasibility at `0.557` and `1.1` is preserved under addition of positive terms).
- Support-count counterexample: `C(6,2) + 6*15 = 105 > 6*5 = 30` (n=2 fixed-link supports), confirming the earlier report erratum against `6*5^{n-1}`.
- 27/27 source line-locks PASS (`chief_checks.log` Section E), including earlier report (`1.00931e-6`, `total=0.014998990690`, `R_n11=7.28158e-6`), earlier report all five new terms and both aggregate sums, earlier report `R_caps18_2d` and `3.0560e-11`, earlier report `R_n11` coefficients, earlier report `R_caps18`, earlier report `T_0=11608` and gap, earlier report `v2` margin `1.007758617e-6`, earlier report ladder, earlier report local-zero correction, earlier report `r_min` bracket, and earlier report minor formula.

## 5. Remaining OPEN items and scope wall

- C09-L5 actual-Wilson tuning/crossover: `OPEN`. The card certifies strong-coupling/local-method arithmetic only; crossing `2.2` requires an actual-Wilson all-order control not supplied by any strong-coupling profile.
- C09-L6 witness completeness: the v3 constant includes every known `F<=18` shell through earlier report; residual `k>=3` / `F<=16` multi-cap / higher-support sectors and the weighted multi-sheet tail remain for the dedicated computation/referee lanes. The v3 margin is ~7730x larger than the newly added shells, so any further shell above ~1.0e-6 would kill the `F_s=3/200` witness.
- C09-L1 weighted all-order seam/mixed-k tail: `OPEN`; C09-L4 infinite-dimensional vector-valued sheet gas remains the sole surviving positive-term branch; actual 4D SU(2) Wilson `E`, mass gap, continuum, Clay: `OPEN`.

## 6. Reproduction

```
python3 chief_checks.py
```

Pure Python 3 standard library; exact `Fraction`/`int` decisions; outputs `SUMMARY: PASS=57 FAIL=0` and rewrites `chief_checks.log` / `chief_checks.json`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
