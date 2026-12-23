# E3 Computation/Certification 3: exact full-space vs gauge-invariant H2, twisted gauge-character sectors and magnetic-flux-sector testbed

**Campaign C15:** Gauge compression, physical kernels, torons, and gauge-invariant testbeds · **Role:** E3 Computation/Certification 3 · **Date:** 2026-12-23
**Reproducibility files:** this `REPORT.md`; `exact_full_2d.py` → `exact_full_2d.log`, `exact_full_2d_results.json`; `verify_checks.py` → `verify_checks.log` (**16 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic). No auxiliary workers, no shared-file edits, `the public repository` untouched.
**Labels:** `PROVED` (exact finite algebra/computation with rational certificates), `NUMERICAL` (floating proposal only, always bracketed here), `COUNTEREXAMPLE`, `OPEN`; all finite statements are sub-legal 2D Z2 toys (`M=2, L=1, n'=n=1`), never actual 4D SU(2) Wilson theorems.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** No actual-Wilson `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, toron-fluctuation, principal-box or mass-gap claim. Everything new below is exact finite-matrix/testbed algebra on 2D Z2 gauge, with rational PSD/witness certificates.
2. **Exact gauge-character decomposition of the full space and certified `lambda_min^perp` (`PROVED` finite toy, new).** On `2x2 -> 1x1` Z2 gauge (`256` link configs, free gauge group `G=(Z2)^3` acting with `32` orbits of size `8`), `L^2(mu')` splits orthogonally into `8` gauge-character sectors `H_chi`: one trivial sector `= A'` (dimension 32) and `7` nontrivial sectors whose direct sum is `A'^perp`. By the exact decomposition `L' = L'_{A'} oplus L'_{A'^perp}` and a prior report T1, full-space H2 is `gi H2` plus the pure-sector floor `C_A >= 1/lambda_min^perp` with `lambda_min^perp = min_{chi != 0} lambda_min(L'_{chi})`. Exact rational brackets computed independently:
   - `m=0`: `lambda_min^perp = 1` **exactly** (all seven `B_chi - D` PSD, some singular; confirms a prior report T2 equality), full `C_A^{min}=1`.
   - `m=1/2`: `lambda_min^perp in [991/2000, 619299/1249537]` (`=0.4956205838...`), attained in the six weight-2 character sectors; the weight-4 sector has min `0.6666666667` (float, not needed for the min). Full-space `C_A^{min} = 1/lambda_min^perp in [1249537/619299, 2000/991] = [2.01767..., 2.01817...]`.
   - `m=4/5`: `lambda_min^perp in [767/10000, 22223283/288936382]` (`=0.0768832905...`), six weight-2 sectors; weight-4 sector `0.0952380952` (float). Full-space `C_A^{min} in [288936382/22223283, 10000/767] = [13.0014..., 13.0378...]`.
   Since these `1/lambda_min^perp` values strictly exceed the certified gauge-invariant `C_A^{min,gi}` (`0.5`, `0.757187`, `0.973284`), the full-space frontier is **strictly larger than the gauge-invariant frontier at every tested finite `m`** (`m=1/2`: factor `2.67`; `m=4/5`: factor `13.36`).
3. **Sharpening/correction of a prior report's single-link floor (`PROVED` exact toy).** A prior report proved the full-space floor is at least `1/E'(f)` for the single non-path link character `f` (`119/75 = 1.5867` at `m=1/2`, `376187/45387 = 8.2884` at `m=4/5`). That character is **not the minimizer** of `L'` on `A'^perp`: `E'(f)=0.63025` (`m=1/2`) and `0.4111` (`m=4/5`) are strictly above the true `lambda_min^perp = 0.49562` and `0.076883`. The exact full floor is `2.0177` and `13.0067` - much stronger than the single-link bound (and matching/refining a prior report's floating values `2.017672`, `13.005698`; our bracket `[13.0014,13.0378]` contains both a prior report's `13.005698` and the float `13.00672`, flagging prior reports' printed `13.0066` as float-level only).
4. **New exact magnetic-flux-sector non-uniformity table (`PROVED` finite toy).** On the same geometry compare the periodic measure `eta=(+,+,+,+)` with a frustrated cocycle representative `eta=(-,+,+,+)` whose product `-1` is the nontrivial class `w in H^2(T^2,Z2)` (weights `prod_p(1+m eta_p sigma_p)`; exact partition ratios `Z_frust/Z_per = 15/17` at `m=1/2`, `369/881` at `m=4/5`; both measures have equal four holonomy/toron sector weights `Z/4`). Exact rational brackets:

   | `m` | measure | `C_A^{min,gi}` bracket | `C_B^{min}(inf)` bracket | `C_B^{min}(C_A=1)` bracket | `S(1,1)` |
   |---:|---|---|---|---|---|
   | `1/2` | periodic | `[187911759/248171236, 7573/10000] = [0.757187, 0.7573]` | `[6114072223/5932887936, 10307/10000] = [1.03054, 1.0307]` | `[108020304/62183255, 17373/10000] = [1.73713, 1.7373]` | **FAILS** (exact witness `-2598859/9734385 < 0`) |
   | `1/2` | frustrated `w=1` | `[1137381357/1750125950, 13/20] = [0.649887, 0.65]` | `[37030063/58261072, 6357/10000] = [0.635593, 0.6357]` | `[46870691/72910141, 643/1000] = [0.642857, 0.643]` | **HOLDS** (exact LDL `L'-P-Tc > 0`) |
   | `4/5` | periodic | `[28257962873/29034361102, 4867/5000] = [0.973284, 0.9734]` | `[11366066317525/1361500943382, 41743/5000] = [8.34845, 8.3486]` | `[460846334822083/2349062135829, 122616/625] = [196.185, 196.186]` | **FAILS** (exact witness `-81614964401/12164282055 < 0`) |
   | `4/5` | frustrated `w=1` | `[214466338149/291719496470, 3677/5000] = [0.735207, 0.7354]` | `[213967250301/292169329528, 293/400] = [0.732356, 0.7325]` | `[18000516779/24520081882, 7343/10000] = [0.734192, 0.7343]` | **HOLDS** (exact LDL `L'-P-Tc > 0`) |

   The periodic table independently reproduces a prior report's certified brackets (`0.757187 / 1.03054 / 1.73713` at `m=1/2`; `0.973284 / 8.34845 / 196.185` at `m=4/5`). In the frustrated sector both H2 constants drop below `1`, `C_B^{min}(inf) < 1`, and `S(1,1)` is restored, while in the periodic vacuum sector `C_B^{sep}>1` and `S(1,1)` fails. Thus **H2 constants are not determined by the trivial/vacuum flux sector**; the sector-uniform quantifier `sup_w` (a prior report) is load-bearing already in this exact 2D Z2 toy. This is a discrete benchmark for twisted-sector selection (e.g. Misumi's fixed 't Hooft-flux tube cannot be substituted for the zero-flux sector).
5. **Criterion separating gauge artifacts from physical obstructions.** (i) The floor `1/lambda_min^perp` lives entirely in the seven nontrivial gauge-character sectors `A'^perp`: it is a **pure gauge-variant penalty** of phrasing H2 on full `L^2(mu')`, removed by physical gauge compression (at `m=1/2` full floor `2.0177` vs physical `0.757`; at `m=4/5` `13.0067` vs `0.973`). (ii) The periodic `S(1,1)` failure and `C_B^{sep}>1` occur inside `A'` and are not removed by gauge averaging; they are physical fibre/correlation obstructions of that measure - and the frustrated measure proves they are **measure/sector-specific**, not universal. (iii) Flat toron/holonomy observables are `c`-measurable (`Q=I`), so flat-law H2 is vacuous; only curved-fibre fluctuations around torons are physical. Criterion: any constant dominated by nontrivial `G`-character sectors is gauge-variant and must not be quoted; gauge-invariant H2 constants computed in one flux/twist sector are insufficient unless `sup_w` is controlled.
6. **Consumer bridge.** Confirms a prior report T1 frontier formula on a finite torus with exact rational certificates: `full H2 iff gi H2 and C_A >= 1/lambda_min^perp`; at `m=0` full frontier `C_A=1, C_B(C_A=1)=1/2`; at `m>0` full `C_A` floor is strictly larger than gi `C_A^{min}` and `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` only above the floor. Supplies exact toy values for Opening 14/15/16/26 consumers and the the current campaign C15 testbed/reproduction suite. No input to actual 4D SU(2) Wilson; `(H2)`, `(BL)`, `(X_avg)`, `||S||` full/invariant equality, toron potential and the mass gap remain `OPEN`.

---

## 1. Exact setup and method

Fine `2x2` Z2 torus, `E=8` links (`256` configs), `V=4` sites, `b=2` straight-path map to coarse `1x1` (`2` winding holonomy bits `c=(w_x,w_y)`), `n'=n=1`. Gauge group effective `G=(Z2)^4/{0,1111} ≅ (Z2)^3`; free action: `32` orbits of size `8`, represented by `reps[o]` with unique group labels `v(o,U) in (Z2)^3` (`U = rep[o] xor Gmask[v]`). Characters `chi in Hom(G,Z2) ≅ (Z2)^3` (`8` chars; in even 4-site labels: trivial, six weight-2, one weight-4). Twisted basis `b_{o,chi}(U)=chi(v(o,U))` on orbit `o`; in coefficient space `a_o=f(rep[o])` the operators `P'_x^chi` and `L'_chi = sum_x (I - P'_x^chi)` are exact rational `32x32` matrices (twisted equivariance and idempotence verified; for `chi != 0`, `Q=T_c=0` because coarse observables are gauge invariant). Symmetric weighted forms `B = sym(L_chi, W_o)` are built with exact `Fraction`; extreme generalized eigenvalues are proposed by float shifted power iteration and then **certified exactly**: upper bound from exact rational Rayleigh quotient of a rounded witness, lower bound from exact rational `LDL^T` positivity of `B - lambda D` (`D=diag(W_o)`; `31x31` mean-zero restriction for `chi=0`). All brackets are exact; no floating assumption enters a claimed inequality. `verify_checks.py` independently re-checks orbit counts, character weights, exact PSD at `m=0`, exact LDL signs for `S(1,1)`, partition ratios and equal holonomy-sector weights (`16 PASS / 0 FAIL`).

## 2. Full-space twisted-sector table

| `m` | `Z` periodic | `lambda_min^perp` bracket (float) | sectors attaining min | full `C_A^{min}` bracket | gi `C_A^{min}` bracket |
|---:|---:|---|---:|---|---|
| `0` | 256 | exact `1` | six weight-2 (all PSD, singular) | exact `1` | `[1/2, 2501/5000]` |
| `1/2` | 4352 | `[991/2000, 619299/1249537]` (`0.4956205838`) | six weight-2 (weight-4: `0.6666667`) | `[1249537/619299, 2000/991]` (`2.0177`) | `[187911759/248171236, 7573/10000]` |
| `4/5` | 225536 | `[767/10000, 22223283/288936382]` (`0.0768832905`) | six weight-2 (weight-4: `0.0952381`) | `[288936382/22223283, 10000/767]` (`13.0067`) | `[28257962873/29034361102, 4867/5000]` |

At `m=0`, exact PSD of `B_chi - D` for all seven nontrivial characters with singular attainment proves `lambda_min^perp=1` exactly (a prior report T2 equality). At `m>0`, the minimizer is a genuine linear combination in the six-dimensional weight-2 character space, strictly below the single-link Rayleigh value; full floor `1/lambda_min^perp` is therefore strictly bigger than a prior report's `1/E'(f)` lower bound.

## 3. Twisted magnetic-flux measure and sector non-uniformity

Frustrated cocycle `eta=(-,+,+,+)`: product `-1`, nontrivial `H^2(T^2,Z2)`; weights `w_eta(U)=prod_p(q + p eta_p sigma_p)` (`m=p/q`) and partition `Z_eta`; periodic `eta=+`. Exact partition ratios `15/17` (`m=1/2`), `369/881` (`m=4/5`); holonomy sectors `c in (Z2)^2` have equal weight `Z/4` in both measures. Exact rational brackets and exact `S(1,1)` signs are in the §0 table; the frustrated measure has `C_A^{min}, C_B^{min}<1` and exact `L'-P-T_c>0`, whereas periodic has `C_B^{sep}>1` and exact negative rational witnesses for `S(1,1)`. This is a clean exact counterexample to inferring twisted-sector H2 from the trivial sector; no statement about actual SU(2) flux sectors is made beyond the `sup_w` quantifier.

## 4. Files and reproducibility

- `exact_full_2d.py` - exact orbit/twisted-sector builder, exact rational brackets and witnesses; run `python3 exact_full_2d.py` → `exact_full_2d.log` (~70-140 s depending on load), `exact_full_2d_results.json`.
- `verify_checks.py` - independent exact verification; run `python3 verify_checks.py` → `verify_checks.log` (`SUMMARY: 16 PASS, 0 FAIL`).
- Both pure Python 3 stdlib; deterministic; all writes in this slot.
- **Limitations:** finite sub-legal toy (`M=2, L=1, n'=n=1`), not actual 4D SU(2) Wilson, not legal v7 geometry; only 2D Z2; brackets are exact rational intervals, not single algebraic numbers for `m>0`; 4D actual-Wilson `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, toron fluctuations, principal-box and mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
