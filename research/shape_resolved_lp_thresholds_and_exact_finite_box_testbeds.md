# Integrator card

- **Exact claims and labels.**
  1. `PROVED` (finite-N algebra): exact rational LP constants `K_S` on Z2^3 for every nonempty twist subset `S` (all 127 subsets certified via 9 GL(3,2) representatives with explicit primal vertices and dual multipliers); complete shape-saturated tables for cubic S3, rectangular S2 and generic boxes; exact thresholds `d_k <= (delta-A)/(K_S(1+delta))` with `z<=A`, and exact rational boundary/just-outside kernels at `X=c` and `X>c`.
  2. `PROVED` (exact finite-group testbeds, not SU(2) Wilson): exact 4D Z2 lattice-gauge transfer traces at rational `t=tanh(beta/2)` on four shape types - cubic `(1,1,1)` (S3), rectangular `(2,2,1)` (S2, equal longer sides), `(1,1,2)` (S2, equal shorter sides), generic `(1,2,3)`. All Walsh identities, zero-flux dominance, shape symmetries and orbit trace bounds are verified in exact rational arithmetic; the shape-resolved LP thresholds are actually applied at certified `X<=c` and `X>c` points (`checks.log`, 502 PASS / 0 FAIL).
  3. `PROVED` (combinatorial leading-order ratio) + `PROOF SKETCH WITH GAPS` / `PROVED-CONDITIONAL` (actual SU(2) Wilson interpretation on standard strong-coupling expansion): the sharp LP constants are asymptotically saturated only for the cubic axial class (`K=3/2`, ratio `3/2`) and two S2 equal-shorter sets (`{(1,2,5,6)}` and `{(1,2,4,5,6)}`, `K=1`, ratio `1`); S2 equal-longer and generic boxes are strictly slack (ratio `1/2` for all spanning sets; generic minimal basis ratio `1/2` vs `K=3/2`).
  4. `COUNTEREXAMPLE` (strictly positive centre-graded kernels, not actual Wilson): exact rational witnesses for single-twist blindness on generic/S2 boxes, cubic weight-2 class blindness to the singlet sector, S2 twist-orbit blindness, and violation of a wrongly applied cubic orbit factor `g=3` on an S2 singlet (`Z_e=delta > delta/3`; correct factor `g=1`).
- **Scope.** Finite-N/finite-group algebra and exact finite-box testbeds are proved. No finite-β actual 4D SU(2) Wilson principal-box data are claimed; the continuum transfer remains `OPEN` under sector convergence. 2+1D Z2, 2D SU(2) and free-rotor models are testbeds only. The actual-Wilson strong-coupling saturation statement is asymptotic and conditional on the standard leading-order strong-coupling flux-concentration lemma; its non-asymptotic finite-β version is `OPEN`.
- **Constants.** `c=1/8192`; `delta=e^c-1=1.220777633837710765...e-4` (exact rational enclosure width `<1e-150`); `L=log(1/delta)=9.010852311502...`; `L+log2=9.703999492062...`; `L+log3=10.109464600170...`; `r_req(A=0)`: `0.999918624758518...` (`K=3/2`), `0.999902349710222...` (`K=5/4`), `0.999877937137777...` (`K=1`), `0.999860499586031...` (`K=7/8`).
- **Files.** `lp_engine.py`, `z2_exact.py`, `checks.py`, `checks.log` (all pure Python 3 stdlib, deterministic, no file reads).
- **One-line public summary.** Exact testbeds and rational certificates for shape-resolved flux/twist LP thresholds on cubic, rectangular and generic finite boxes, with sharpness/slack and toy-to-Wilson scope audit.
- **Opening exploited.** Shape-resolved Walsh-simplex LP thresholds and orbit trace/gap budgets from the prior flux/twist campaign, plus exact finite-box Z2 transfer machinery.
- **Ledger item moved.** Shape-resolved LP thresholds applied to finite boxes (cubic S3, S2, generic): finite-N statement certified with exact testbeds and asymptotic sharpness map; actual non-asymptotic 4D SU(2) Wilson data remain `OPEN`.

---

## 1. Shape-resolved LP thresholds (exact rational certification)

For finite-N Wilson transfer data on a rectangular spatial 3-torus with centre-flux sectors `e in Z2^3`, set `p_e=Z_e/Z`, `z=Z_0-1`, `d_k=1-r_k=2 sum_{e: k.e=1} p_e`, `X=log Tr(R^T)`. For a nonempty twist set `S`, let

`K_S = max { sum_{e!=0} p_e : p_e>=0, 2 sum_{e:k.e=1} p_e <= 1 for all k in S }`.

If `span S != Z2^3` then `K_S=+infinity` (blind: put mass on a nonzero sector in `S^perp`). For spanning `S`, exact primal vertices and dual multipliers prove

| `S` type | count | `K_S` |
|---|---:|---:|
| spanning basis (3 twists) | 28 | 3/2 |
| 4-set containing a Fano line | 28 | 5/4 |
| 4-cap / 5-set / 6-set | 7 / 21 / 7 | 1 |
| all 7 twists | 1 | 7/8 |
| rank <= 2 | 35 | +infinity |

The 9 GL(3,2) orbit representatives and all 127 transported certificates were verified exactly (`lp_engine.py`, `checks.py` section S1). Shape-saturated specializations:

- **Cubic S3** (twist orbits `{1,2,4}`, `{3,5,6}`, `{7}`): 7 saturated subsets; `K(axial)=3/2`, weight-2 and weight-3 classes blind, `K(axial+w2)=K(axial+w3)=1`, `K(w2+w3)=5/4`, `K(all)=7/8`.
- **Rectangular S2** (twist orbits `(1,2),(5,6),(3),(4),(7)`): 31 saturated subsets - 4 with `K=3/2` (the four size-3 bounded sets `(1,2,4)`, `(1,2,7)`, `(4,5,6)`, `(5,6,7)`), 4 with `K=5/4`, 11 with `K=1`, 1 with `K=7/8`, 11 blind. No single twist orbit controls flux.
- **Generic**: all 127 subsets; minimal bounded sets are the 28 bases (`K=3/2`).
- **2D Z2^2 analogue** (for square/rectangular low-D testbeds): 3 basis pairs `K=1`, all three twists `K=3/4`, singles blind.

**Threshold theorem (finite-N).** If `z<=A<=delta` and `d_k <= (delta-A)/(K_S(1+delta))` for every `k in S`, then `X<=c`. Equivalently `r_k >= 1-(delta-A)/(K_S(1+delta))`. Boundary and just-outside exact rational kernels for all four finite `K_S` values are verified in `checks.py` S1b: at `A=0,z=0` they realize `X=c` with active `d_k=eps`; replacing `eps` by `1.5 eps` keeps `d_k<=1.5 eps` while giving `X>c`. These are positive group-circulant kernels, not actual Wilson transfer matrices.

**Orbit trace/gap budgets (quoted for audit).** Under `X<=c`, for each sector orbit of size `g` (`S3`: `g in {3,3,1}`; `S2`: `{2,2,1,1,1}`; generic `{1^7}`), `Z_e <= (delta-z)/g` and `sE_{e,0} >= L + log(g m_e)`. The guaranteed factor is the orbit size `g`, never 7; singlets have `g=1`. In the exact testboxes the orbit trace bounds are verified exactly whenever `X<=c` (`checks.py` S2).

---

## 2. Exact 4D Z2 finite-group testboxes across shape types

Exact cycle-space Z2 transfer matrices (`T=Chat diag(K_h) Chat/D1`, exact integer traces, certified Collatz-Wielandt eigenvalue intervals) were built on four spatial boxes covering cubic S3, both S2 orderings and generic shape. All arithmetic for traces, sector probabilities, Walsh identities and shape symmetry is exact rational; eigenvalue intervals are rigorous rational bounds.

| box (shape) | `t` | `X/c` | `z` | threshold outcome at minimal sets |
|---|---:|---:|---:|---|
| `(1,1,1)` cubic S3 | `1/100000` | 0.4915 (`<=`) | `0` | axial `K=3/2` APPLIES (`R=0.492`); all-7 APPLIES (`R=0.860`) |
| `(1,1,1)` cubic S3 | `1/20000` | 2.458 (`>`) | `0` | axial and all-7 FAIL |
| `(2,2,1)` S2 equal-longer | `1/100000` | 0.6554 (`<=`) | `2.4e-9` | all four minimal `K=3/2` FAIL (slack; `R=1.966`); all-7 FAIL (`R=1.147`) |
| `(2,2,1)` S2 equal-longer | `1/50000` | 1.311 (`>`) | `9.6e-9` | all FAIL |
| `(1,1,2)` S2 equal-shorter | `1/100000` | 0.6554 (`<=`) | `8.0e-10` | two minimal sets `(1,2,4)`,`(4,5,6)` APPLY (`R=0.983`); `(1,2,7)`,`(5,6,7)` FAIL (`R=1.966`); all-7 FAIL (`R=1.147`) |
| `(1,1,2)` S2 equal-shorter | `1/20000` | 3.277 (`>`) | `2.0e-8` | all FAIL |
| `(1,2,3)` generic | `1/200000` | 0.4915 (`<=`) | `1.5e-9` | all 28 basis `K=3/2` FAIL (`R=1.475`); all-7 APPLIES (`R=0.860`) |
| `(1,2,3)` generic | `1/50000` | 1.966 (`>`) | `2.4e-8` | all FAIL |

Observations certified by the exact testboxes:

1. The threshold is **sufficient, not necessary**: at `(2,2,1)`, `t=1/100000`, `X=0.655c<=c` while every listed threshold fails. The ordering of useful twist packages is non-monotone in the required defect: on generic `(1,2,3)` at the passing point, 28 basis triples (`K=3/2`) fail while all-7 (`K=7/8`) applies; on `(1,1,2)` two minimal S2 sets apply while all-7 fails.
2. Every time `X>c` is certified in these boxes, every sufficient threshold is certified to fail (consistency of the finite-N theorem).
3. Exact Walsh identities `d_k=2 sum_{e:k.e=1}p_e`, `p_flux=(1/8)sum_k d_k`, and strict zero-flux dominance `p_0>p_e` hold in every exact box row.

---

## 3. Strong-coupling saturation and slack by shape

In the strong-coupling limit, flux concentrates on the sectors `D` with minimal electric-loop length `N(e)=sum_{i:e_i=1} L_i`, equally weighted among symmetry-degenerate minimizers; a twist `k` has leading defect `d_k ~ 2 p * c_k` where `c_k=#{e in D: k.e=1}` and `p_flux ~ |D| p`. Thus the leading ratio is `R_lead(S;L)=|D|/(2 max_{k in S} c_k)`.

Exact combinatorial table (`checks.py` S3):

- Cubic `(2,2,2)` (and all cubic boxes): `D={1,2,4}`, `|D|=3`. The unique saturated spanning set with equality `R_lead=K_S` is the axial class `S={1,2,4}`, `K=3/2`, `R_lead=3/2`. All other cubic sets are slack (e.g. all-7 ratio `1/2` vs `7/8`).
- S2 equal-longer `(2,2,1)`: `D={4}`, `|D|=1`; `R_lead=1/2` for every spanning set - no equality among the 20 saturated spanning sets.
- S2 equal-shorter `(1,1,2)`: `D={1,2}`, `|D|=2`; equality exactly for `S=(1,2,5,6)` and `S=(1,2,4,5,6)` (`K=1`, ratio `1`); all four minimal `K=3/2` sets are slack (ratio `1` or `1/2`).
- Generic `(1,2,3)`: `D={1}`, `|D|=1`; `R_lead=1/2` for every spanning set (basis sets ratio `1/2` vs `K=3/2`), no equality among 92 saturated spanning sets.

Exact rational finite-box ratios (`checks.py` S2b, `T=1`) confirm the convergence:

- cubic `(1,1,1)` axial: `1.499970001` (`99.998%` of `3/2`);
- S2 equal-shorter `(1,1,2)`, `S=(1,2,5,6)`: `0.999975001` (vs `K=1`);
- S2 equal-longer `(2,2,1)` all-7: `0.5000000008` (vs `7/8`);
- generic `(1,2,3)` all-7: `0.5000000002` (vs `7/8`).

**Interpretation for actual 4D SU(2) Wilson (`PROOF SKETCH WITH GAPS`, conditional).** For fixed finite spatial box and fixed Euclidean-time extent, the small-`beta` transfer operator `T=D^{1/2}KD^{1/2}` has `D` weights `c_n=2I_{n+1}(beta)/beta ~ beta^n` and `K -> I`; leading flux weights are therefore ordered by minimal electric-loop length `N(e)` with equal weights on symmetry-degenerate minimal sectors, giving the same `R_lead` values. This sketch uses the standard strong-coupling leading-order concentration lemma and does not control the non-asymptotic correction/uniform tail. Consequences in true scope: the cubic single-axial constant `K=3/2` is asymptotically sharp on actual cubic Wilson boxes; on generic boxes the `K=3/2` basis threshold is asymptotically slack by a factor `3` (`R_lead=1/2`); on S2 equal-longer boxes all minimal `K=3/2` sets are asymptotically slack by factor `3`; on S2 equal-shorter boxes the `K=1` sets `(1,2,5,6)` and `(1,2,4,5,6)` are asymptotically sharp while the `K=3/2` minimal sets are slack.

---

## 4. Shape-mismatch counterexamples and toy-to-Wilson overclaim audit

Exact strictly positive centre-graded kernels (`checks.py` S4; rational `delta` surrogate verified inside the rigorous enclosure):

1. Generic/S2 single twist `S={1}`: `p_2=2D0/(1+2D0)` gives `r_1=1`, `d_1=0`, `X>c`; `K=infinity` (blind). A cubic axial `K=3/2` threshold cannot be used without cubic orbit symmetry.
2. Cubic weight-2 class `K2={3,5,6}`: atom at singlet `e=7` gives `r_k=1` for all three twists and `X>c`; blind (`K=infinity`).
3. S2 twist orbit `{1,2}`: atom at `e=4` gives `r_1=r_2=1` and `X>c`; blind.
4. S2 singlet `e=4` at `X=c`: `Z_e=delta > delta/3`; applying the cubic orbit factor `g=3` to S2 singlets is false, the correct factor is `g=1`.
5. Cubic axial `K=3/2` is an orbit-class statement; without cubic symmetry a single twist has `K=infinity`.

**Overclaim audit.**

- Threshold sharpness kernels are strictly positive centre-graded group-circulant kernels, **not** actual Wilson transfer matrices. No boundary sharpness at finite `beta` is claimed for actual SU(2) Wilson.
- 4D Z2 and 2+1D Z2 tables are finite-group/low-D **testbeds**, not 4D SU(2) Wilson. 2D SU(2) and free-rotor models are reduced models only.
- The only actual-Wilson asymptotic sharpness claim (cubic axial `K=3/2`; S2 equal-shorter `K=1`; S2/generic slack) is conditional on the standard strong-coupling leading-order lemma; finite-`beta` actual-Wilson values `z_N,r_k,E_{e,0}` and continuum sector convergence remain `OPEN`.
- Orbit trace/gap bounds carry `g` = actual shape orbit size; never 7 on a cubic box and never 3 on S2 singlets.

---

## 5. Reproducibility

From the report directory: `python3 checks.py > checks.log`. Output: `SUMMARY: PASS=502 FAIL=0`, `ALL CHECKS PASSED`. Pure Python 3 stdlib (`fractions`, `decimal`, `math`, `itertools`), deterministic, reads no files, no network. Sections: S0 exact `delta` enclosure and constants; S1 all-127 LP/shape tables with explicit primal/dual certificates; S1b exact boundary kernels; S2 exact 4D Z2 testboxes across shapes; S2b exact rational strong-coupling ratios; S3 leading strong-coupling saturation/slack table; S4 positive-kernel mismatch counterexamples.

**Final labels.** `PROVED`: exact finite-N LP/shape tables, threshold sufficiency, boundary kernels, exact Z2 testbox arithmetic and Walsh/symmetry/orbit-bound checks, combinatorial strong-coupling ratio table. `PROOF SKETCH WITH GAPS` / `PROVED-CONDITIONAL`: actual-Wilson asymptotic strong-coupling saturation/slack interpretation. `NUMERICAL`: printed decimal constants/ratios (backed by exact rational computations). `COUNTEREXAMPLE`: positive centre-graded kernels in section 4. `OPEN`: non-asymptotic actual 4D SU(2) Wilson values, continuum sector convergence, any finite-`beta` actual-Wilson sharpness.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
