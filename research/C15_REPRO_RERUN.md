# F2 Formalization/Reproducibility 2: independent rerun package, exact 1D full-space BL collapse, and C15 audit

**Role:** Campaign C15, Formalization/Reproducibility 2 · **Date:** 2026-12-23
**Package:** `rerun.py` + local pure-stdlib modules `probe_2x2.py`, `probe_bracket.py`, `probe_bl.py`, `probe_misc.py`; outputs `outputs/rerun.log`, `outputs/results.json`; manifest `MANIFEST.json`; report `REPORT.md`.
**Labels used once, strictly:** `PROVED` (exact finite/compact-group algebra and certified rational computations under stated hypotheses), `NUMERICAL` (float-only benchmark/exploration), `COUNTEREXAMPLE`, `OPEN` (actual 4D SU(2) Wilson targets). No toy/testbed result is presented as an actual 4D SU(2) Wilson theorem.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`; no breakthrough result and Clay unchanged.** The exact compression of Def. 99 H2 to `A'`, the full-vs-invariant floor, kernels/torons, and 1D/2D/3D Z2 testbeds are finite/rational algebraic results; they supply no weak-coupling estimate for actual Wilson `(H2)`, `(BL_gi)`, `(X_avg)`, `(H1)`, toron fluctuations, or the mass gap.
2. **New `PROVED` theorem (1D pure-link class-weight BL collapse on the full coarse space).** Let `G` be any compact group, `M=2L` links on a 1D circle, `c` the straight-path `b=2` map, `mu'` any gauge-invariant pure-link law with class weight `w(h)` of the total holonomy `h=U_0...U_{M-1}` (a toron/flux weight), and `P'_x` a contiguous cube of `n'` links. Then the BL pullback operator `M_x=U^*P'_xU` equals the coarse coordinate conditional expectation `P_T(x)` **on all of `L^2(mu^c)`**, not merely on `A^c`, for every anchor `x`. Hence `S=sum_x(M_x-P_T(x))=0` identically on full coarse `L^2`, so `S|_{A^c}=0`, `S|_{B^c}=0`, and `||S||_full=||S_gi||=0`. This extends a prior report's `A'`-only statement and supplies the symbolic proof missing from the 9-sample check in prior reports. It also explains the prior reports scratch observation `S=0` and shows that the 1D pure-link testbed is degenerate for the open universal BL norm-equality question (`||S_B|| <= ||S_gi||` remains `OPEN` in `d>=2`).
3. **Exact certified rational rerun of the campaign's 2D Z2 `2x2 -> 1x1` gauge-invariant H2 frontiers.** Independent `Fraction` construction and exact integer-Bareiss PSD certificates reproduce all nine a prior report upper endpoints and all three flat fractions: `m=0`: `(C_A,C_B^inf,C_B(1))=(1/2,1/2,1/2)`, flat `1/8`; `m=1/2`: `0.7571866541, 1.0305446623, 1.7371331616`, flat `81/136`; `m=4/5`: `0.9732842316, 8.3484484673, 196.1854490611`, flat `6561/7048`, with tighter rational lower witnesses (width `<=1e-5`).
4. **Exact certified rerun of the 2D Z2 `2x4 -> 1x2` (`m=1/2`) BL norm split.** Independent exact operator construction reproduces prior reports: `T(x)=[(0,1),(0,1),(1,2,3),(1,2,3),(2,3),(2,3),(0,1,3),(0,1,3)]`, `W_c in {1183744,921600}`, `R^2=R`, `RS=SR`, `RA=AR`, exact two-sided rational PSD certificates `||S|_{A^c}||=128/273`, `||S|_{B^c}||=32/273`, `||S||_full=||S_gi||=128/273`. Thus `D_x|_B=0` is false while norm equality holds in this nondegenerate toy; universal equality remains `OPEN`.
5. **Exact finite-`beta` full-space separation table reproduced.** On 2D Z2 `4x2 -> 2x1` (`n'=2,n=1`) with non-path single-link character `f=(-1)^{U_e}`, `E[f|c]=0` and the exact/vetted table is `beta=0,0.5,1,2,3`: `E'(f)=1, 0.891454832, 0.662490682, 0.504432188, 0.500081909`; full-space floors `1/E'=1, 1.121761826, 1.509455193, 1.982427021, 1.999672417`. Hence `1/E'>1` at every tested `beta>0` (prior reports, a prior report exact rational exactifications agree at `m=1/2`).
6. **Exact 3D Z2 cycle census, low-K constants, and toron shells reproduced.** 3D `2^3` product-Haar cycle enumeration: `131072` cycles; raw base-vertex weight histogram `{0:1, 2:24, 3:152, 4:1306, 5:7056, 6:26432, 7:50904, 8:45197}`; subtracting seven toron representatives of weights `(2,2,2,3,3,3,4)` gives a prior report's non-torus histogram `{2:21,3:149,4:1305,5:7056,6:26432,7:50904,8:45197}`. Low-K axial free-Maxwell covariance: exact series `L^2/(4pi^2)+31/96-103pi^2/(11520 L^2)+O(L^-4)` and massive limits `98/195, 152/1155, 374540/133947`; direct 16-alias check agrees to `1.42e-14`. Toron rotor shell table `m<=12` and zero-flux gap `m_min(0)=4=4*m_min(1)` reproduced.
7. **Reproducibility package and audit flags.** `python3 rerun.py` runs all checks in ~108 s on Python 3.9.6 with **29 PASS / 0 FAIL**, pure stdlib, no third-party packages, no network, no reads outside the campaign inventory paths. `MANIFEST.json` records exact dependencies, commands, outputs, and SHA-256 hashes. Two audit items for consumers: (i) a prior report's four-sector correction shows the prior report T1/a prior report prose assertion `Q=0,T_c=0` on all of `A'^perp` is false for the *natural* full-coarse extension (the `UB^c` block has `Q=I`, `T_c!=0` and adds `C_B>=r_B`; in the 1D `p`-family `r_B(p)<1` is dominated, and in the `2x4` toy `r_B=273/269>1`), so full-space statements must specify whether `U` is restricted to `A^c` or extended to all coarse `L^2`; (ii) the C15 dossier/chief report text "no child C15 slots landed" is stale at the current snapshot (all `prior reports` directories and the dossier are present); this is a documentation flag, not a missing artifact.

---

## 1. New theorem: 1D pure-link class-weight BL collapse on full coarse `L^2` (`PROVED`)

### 1.1 Setting

Let `G` be a compact (or finite) group, `M=2L` a 1D periodic lattice, links `U_e in G`, and `c` the straight-path `b=2` coarse map
`c_y = U_{2y} U_{2y+1}` for `y in Z_L` (so `prod_{y=0}^{L-1} c_y = h := U_0 U_1 ... U_{M-1}` in cyclic order).
A pure-link 1D gauge-invariant probability law has density `w(h)` with respect to Haar (`w` a class function; finite groups: weight on conjugacy classes), because the only gauge-invariant observable is the conjugacy class of `h`. For a cube anchor `x`, let `V'_x={x,x+1,...,x+n'-1 mod M}` and let `T(x)` be the set of coarse links `y` whose 2-link path `{2y,2y+1}` meets `V'_x`. Denote by `P'_x` conditional expectation given fine links outside `V'_x`, by `P_T(x)` coarse conditional expectation given coarse links outside `T(x)`, and `U^*` the coarse pushforward (`(U^* g)(c)=E[g|c]`). The BL leakage operators are
`M_x=U^* P'_x U`, `D_x=M_x-P_T(x)`, `S=sum_x D_x`.

### 1.2 Theorem (1D collapse)

**Theorem 1 (`PROVED`).** In the setting above, for every anchor `x`,
`M_x = P_T(x)` as bounded operators on **all** of `L^2(mu^c)` (not only on `A^c`). Consequently `D_x=0` for every `x`, `S=0` on full `L^2(mu^c)`, and `||S||_full=||S|_{A^c}||=||S|_{B^c}||=0`.

### 1.3 Proof

Fix a coarse configuration `V=(V_y)` and an anchor `x`. Let `T=T(x)`, and let `T^c` be the complementary coarse links. Since `V'_x` is a contiguous fine segment, `T` is a contiguous block of coarse indices (possibly all of `Z_L` if the cube meets every block); its complement is also contiguous. Exterior fine links outside `V'_x` determine:

1. every coarse link `V_y=c_y` for blocks disjoint from `V'_x`, i.e. all `y in T^c`;
2. at most one boundary fine link in each of the (at most two) boundary blocks of `T` that are cut by the cube boundary; call the ordered product of all these known exterior fine links `L_ext` (left) and `R_ext` (right).

Because the fine links in the blocks of `T` are concatenated in their natural order,
`prod_{y in T}^{cyclic} c_y = L_ext * g_int * R_ext`,
where `g_int = prod_{e in V'_x} U_e` is the ordered product of all `n'>=1` fine links inside the cube. As the interior links vary independently with law `w(h)` and exterior fixed, `g_int` is Haar-distributed on `G` (product of `n'` independent Haar variables is Haar; `w(h)` depends on the total product `h = (prod_T c_y)(prod_{T^c} c_y)`, not on the individual factorisation). There are exactly `|G|^{n'-1}` interior assignments for each value of `g_int`, independently of exterior. Hence the conditional law of `prod_T c_y` given exterior is proportional to
`w( (prod_T c_y) * c_{T^c} )`, with constant `|G|^{n'-1}`, where `c_{T^c}:=prod_{T^c} c_y` is determined by exterior. This is exactly the conditional law of the coarse block `T` given the coarse links in `T^c`: the coarse marginal is `W_c(V) proportional to w(prod_y V_y)` (each coarse configuration has `|G|^L` fine lifts with equal weight), and conditioning on `V_{T^c}` gives the same density `w(V_T c_{T^c})/sum`. For a coarse function `F` and fine `U` with `c(U)=V`, `(M_xF)(V)=E[P'_x(UF)|c(U)=V]=P_T F(V)` because `P'_x(UF)(U')` depends only on `c(U')_{T^c}` and on the same density. Thus `M_x=P_T` on all coarse functions. Summing over `x` gives `S=0`. The proof uses neither `A^c` nor any Riesz representation of `P'_x` on gauge-invariant functions; `B^c` is killed automatically because `M_x` and `P_T` coincide as full coarse-space operators. ∎

### 1.4 Consequences and exact finite checks

- **Invariant sector H2:** in 1D, `Q=I` on `A'` (`c` preserves the holonomy `h` and reconstructs the class), `P=0`, and for any class function `F(h)` every cube conditional expectation equals the mean (the interior product is Haar/independent), so `L'=(M/n')I` and `T_c=(L/n)I` on mean-zero `A'`. Hence `C_A^{min,gi}` is unconstrained (no fibre term) and `C_B^{min,gi}=E^c/E'=(L/n)/(M/n')=n'/(2n)`; canonical `n'=2,n=1` gives `C_B=1`, reproducing prior reports. Arbitrary class weight does not change this.
- **Full-space BL:** Theorem 1 says `S=0` on full coarse `L^2`; therefore the BL leakage block `B^c` is inactive in 1D pure-link class-weight models. The universal norm equality question is not refuted in 1D because both sides vanish; nontrivial `S|_B` requires 2D curvature (prior reports).
- **Exact Z2 checks (`rerun.py` S1):** `M=4 -> L=2`, `n'=1,2`, weights `(p0,p1)=(1,1),(10,1),(1,10)`: exact `Fraction` matrices verify `M_x=P_T` on all 4 coarse states for all 4 anchors, `S=0`, `E'=(4/n')Var`, `E^c=2Var`, `C_B^min=n'/2`; e.g. `p0=p1=1`: `Var=1`, `(E',E^c)=(4,2)` for `n'=1` and `(2,2)` for `n'=2`; `(10,1)`: `Var=40/121`, `(E',E^c)=(160/121,80/121)` for `n'=1` and `(80/121,80/121)` for `n'=2`.
- **Exact S3 check:** `M=4 -> L=2`, `n'=2`, all 1296 fine configurations and 36 coarse states, class weights `(w_id,w_trans,w_3cycle)=(1,1,1),(3,1,1),(1,2,4)`: `M_x=P_T` exactly for every anchor and `E'=E^c=2 Var`; transposition-class variance `1/4, 15/64, 6/25` respectively (with `E'=E^c=1/2,15/32,12/25`). This is the nonabelian finite check of the compact-`G` proof.

---

## 2. Certified independent rerun tables

All exact computations are pure Python `fractions.Fraction` (and integer arithmetic); floats are used only to propose rational witnesses/brackets and for the explicitly `NUMERICAL` 4x2 `E'(f)` table and free-Maxwell alias cross-check. Every PSD upper certificate is an exact rational Sylvester/PSD check; every lower bound is a rational witness evaluated exactly.

### 2.1 2D Z2 `2x2 -> 1x1`, `n'=n=1`: gauge-invariant H2 brackets (`S2`)

Constants `m=tanh beta` with plaquette weight `W(U)=prod_p(q+p sigma_p)`; `m=0,1/2,4/5`; orbit dimension 32, `A'_0` dimension 31. `[lo,hi]` exact rational brackets; `lo` from rationalized eigenvector (denominator `10^6`), `hi` from exact Bareiss positive-definiteness of `C L' - P` (respectively `C L'-T`, `C(L'-P)-T`).

| `m` | `C_A^{min,gi}` bracket | `C_B^{min}(inf)` bracket | `C_B^{min}(C_A=1)` bracket | flat weight fraction | `W_c` |
|---:|---|---|---|---:|---|
| `0` | `[1/2, 50001/100000]` | `[1/2, 50001/100000]` | `[1/2, 50001/100000]` | `1/8` | `64` each |
| `1/2` | `[156436834267/206602735904, 75719/100000]` | `[8759884304401/8500247131992, 20611/20000]` | `[253340166597/145838081027, 86857/50000]` | `81/136` | `1088` each |
| `4/5` | `[282538522515613/290293949405924, 97329/100000]` | `[314080105283212639/37621374524611560, 166969/20000]` | `[2635727966168178229/13434880091358357, 3923709/20000]` | `6561/7048` | `56384` each |

The upper endpoints reproduce a prior report exactly; the lower witnesses are tighter than a prior report's published lower brackets. Decimal centers: `0.5/1.0305446623/1.7371331616/8.3484484673/196.1854490611` match all printed a prior report centers. (Independent peer prior reports full-space and twisted-sector tables use the same operator definitions but are not re-derived in this slot; see §4 audit.)

### 2.2 2D Z2 `2x4 -> 1x2`, `m=1/2`: exact BL norm split (`S3`)

Exact enumeration over `2^16=65536` fine configs, `16` coarse states, weights `W_c in {1183744,921600}`. Exact checks:

- `T(x)` list = `[(0,1),(0,1),(1,2,3),(1,2,3),(2,3),(2,3),(0,1,3),(0,1,3)]` (matches a prior report).
- `R^2=R`, `RS=SR`, `RA=AR` exactly; `dim A^c=dim B^c=8`.
- Exact rational upper certificates `(128/273)G_A - H_A >=0`, `(32/273)G_B - H_B >=0` and lower certificates `+H` PSD; exact null witnesses attain `128/273` on `A^c` and `32/273` on `B^c`. Therefore `||S||_full=128/273=||S_gi||`, `||S|_B||=32/273>0` (`S|_B` has a 4-dimensional top eigenspace). This independently certifies a prior report and the norm/geometry part of a prior report; a prior report's additional coarse-form ratios `r_B=273/269`, `r_A=273/257` are consistent with the same `W_c,T(x),R,S,A` matrices (not separately re-certified here).

### 2.3 2D Z2 `4x2 -> 2x1`: positive-`beta` full-space single-link floor (`S4`)

`f=(-1)^{U_e}` for non-path link `e=(1,0),mu=1`; exact enumeration over `2^16` configurations, double-precision sums (table values are `NUMERICAL`, matching a prior report and a prior report rational exactifications at `m=1/2`):

| `beta` | `E'(f)` | full-space floor `1/E'` | `max_c |E[f|c]|` |
|---:|---:|---:|---:|
| `0` | `1.000000000` | `1.000000000` | `0` |
| `0.5` | `0.891454832` | `1.121761826` | `6.7e-18` |
| `1` | `0.662490682` | `1.509455193` | `1.6e-17` |
| `2` | `0.504432188` | `1.982427021` | `6.9e-17` |
| `3` | `0.500081909` | `1.999672417` | `1.8e-17` |

`E[f|c]=0` makes `Qf=0`, `Pf=f`, `T_c f=0`, so any full-space H2 (A'-extended or natural-on this single-link vector `UB^c`/`W` contributions vanish because `U^*f=0`) requires `C_A>=1/E'(f)>1` for `beta>0`, while the gauge-invariant frontier at `4x2, m=1/2` is `C_A^{min,gi}=1` (`NUMERICAL`/a prior report). This is a strict positive-`beta` full-vs-invariant separation in a sub-legal local toy, not 4D SU(2) Wilson.

### 2.4 3D Z2 `2x2x2` product-Haar cycle census (`S5`)

GF(2) incidence nullspace dimension 17 (`24` links, `8` vertices); enumerate all `2^17=131072` cycles. Raw base-vertex weight histogram:
`{0:1, 2:24, 3:152, 4:1306, 5:7056, 6:26432, 7:50904, 8:45197}`.
The zero cycle contributes `1`; seven toron representatives contribute weights `(2,2,2,3,3,3,4)`; deleting them gives a prior report's non-torus histogram `{2:21,3:149,4:1305,5:7056,6:26432,7:50904,8:45197}` (sum `131064`). Minimum nontrivial weight is `2`, so `C_A^{min,gi}=1/2` at `beta=0`; all checks exact.

### 2.5 Free-Maxwell axial low-K covariance: exact formula and constants (`S6`)

For `K=(2pi/L,0,0,0)`, `A=4 sin^2(pi/(2L))`, `B=4-A`, `f(u)=1/(u+m^2)+2/(u+4+m^2)+1/(u+8+m^2)`:
`lambda_T(L,m^2)=(1/4)[f(A)+f(B)]`. Exact rational series in `u=t^2` gives massless
`lambda_T=L^2/(4pi^2)+31/96-103 pi^2/(11520 L^2)+O(L^-4)`; exact massive limits `98/195 (m^2=1)`, `152/1155 (m^2=10)`, `374540/133947 (m^2=1/10)`. Direct 16-alias complex sum agrees with the closed formula for `L=8,12,16,24,32,64` and `m^2=0,1,10` to `1.42e-14`; `lambda_T(64,0)=104.075787254920`. Scope: free-Maxwell Gaussian benchmark; multiplying by gauge-invariant field-strength factor `|s(K)|^2=4 sin^2(pi/L)` gives `O(1)` (`1+31 pi^2/(24L^2)+...`), so the `L^2` growth is a gauge-variant connection artifact (prior reports); actual compact-`A'` Wilson low-K is `OPEN`.

### 2.6 Toron rotor shell/parity table (`S7`)

Weyl-even plane-wave shell census `m=|k|^2<=12`: `{1:{1:6}, 2:{2:12}, 3:{3:8}, 4:{0:6}, 5:{1:24}, 6:{2:24}, 8:{0:12}, 9:{1:30}, 10:{2:24}, 11:{3:24}, 12:{0:8}}`; minimal `|k|^2` by flux-sector Hamming weight `w=|k mod 2|`: `w=0:4, 1:1, 2:2, 3:3`; zero-flux gap is `4x` the all-sector gap. Model statement only; actual Wilson toron `V_eff,beta_eff` remains `OPEN`.

---

## 3. Reproducibility package and manifest

**Commands** (from `the working archive`, Python >=3.8; tested 3.9.6):
```sh
python3 rerun.py           # writes outputs/rerun.log and outputs/results.json
python3 make_manifest.py   # writes MANIFEST.json with sha256 hashes
```
**Results:** `outputs/rerun.log` final line `this report RERUN SUMMARY: 29 PASS / 0 FAIL`, elapsed ~108 s; no random seeds, no network, no third-party modules. Standard-library imports: `fractions`, `itertools`, `math`, `json`, `os`, `sys`, `time`, `platform`, `datetime`, `hashlib`. Local module dependencies: `probe_2x2.py`, `probe_bracket.py`, `probe_bl.py`, `probe_misc.py`; all are in this slot. Outputs/hashes recorded in `MANIFEST.json`; exact SHA-256 of every packaged file included.

**Artifact inventory snapshot (`S8`).** All `prior reports` directories and `campaign notes` exist at snapshot; peer key artifacts include `a prior report/{REPORT.md,z2_2x2_full_exact.py,z2_2x2_twist_exact.py,z2_4x4_haar_frontier.py,...}`, `a prior report/{REPORT.md,exact_2d_cert.py,...}`, `a prior report/{REPORT.md,z2_2x2_full.py,...}`, `a prior report/{REPORT.md,exact_1d.py,exact_2d.py,exact_3d_flux.py,...}`, `a prior report/{GaugeCompressionCore.lean,certify_core.py,certify_extra.py,...}`, `a prior report/{REPORT.md,checks.py,...}`. No artifact required by this slot is missing; the C15 dossier text "no child C15 slots landed" is stale relative to the current directories and should be refreshed by the chief/integrator (documentation flag only). Peer artifacts are read-only inventory entries; this slot did not import or execute sibling code in `rerun.py`.

---

## 4. Red-team audit, scope adjudication, and errata

1. **New theorem vs inherited claims.** A prior report proved `S=0` on coarse `A^c` for 1D class weights; prior reports checked `S=0` on finitely many rational weight samples; Theorem 1 here proves `M_x=P_T` and `S=0` on **full** coarse `L^2`, for every compact `G`, all `M=2L`, all contiguous cubes `n'`, and all class weights `w(h)`. It does not assert anything about 2D/4D BL norms; in particular the prior report search (`||S_B||/||S_gi||<=1` on 132 test measures, maximum 1, Wilson ratio 1/4) and a prior report exact norm equality leave the universal equality `OPEN`.
2. **Four-sector correction to full-space H2 prose (a prior report vs a prior report T1/a prior report Theorem 1).** For the *natural* full-space extension of Def. 99 with `U:L^2(mu^c)->L^2(mu')` on all coarse functions, `UB^c subset A'^perp` has `Q=I`, `P=0`, and `T_c=U L_c^{B^c}U^* != 0`. A prior report gives an exact 1D counterexample (`f_B=(-1)^{U_0+U_1}`: `Qf_B=f_B`, `<f_B,T_c f_B>=1`) and the 4x2 toy ratios `r_B=273/269>1`, `r_A=273/257`. Thus the sentence "on `A'^perp`, `Q=0` and `T_c=0`, so full-space H2 adds only `C_A>=1/lambda_min^perp`" is **invalid as written** for the natural extension; the valid statement is: (a) exact Def. 99 H2 on `A'` compresses exactly; (b) if one takes the A'-restricted pullback (`U` from `A^c` only, zero-extending `Q_gi,T_{c,gi}`) then the only added condition is the `W`-sector floor `C_A>=1/lambda_min^W`; (c) for the natural full-coarse extension the feasible set is the four-sector intersection of a prior report Theorem 1.2, adding `C_B>=r_B` and `C_A>=1/lambda_min^W`. In 1D `p`-families `r_B(p)=(2-2p_*)/(2-p_*)<1` is dominated and the frontier stays `(C_A=1,C_B=1)` (a prior report), consistent with prior reports; in the 2D `2x4` toy `r_B>1` is active, so consumers must not quote "`C_B` unchanged" for the natural extension without the four-sector qualification. Our `S2` table is gauge-invariant `A'` only and is unaffected.
3. **1D normalization and flat-law errata.** Our independent exact S1/S2/S3 checks agree with the corrected v7 normalization `L'=(1/n'^d)sum_x(I-P'_x)`: A prior report's `/4` scaling is wrong (canonical 1D `4->2,n'=2` gives `E'(h)=2`, not 1); a prior report's `4x2` single-link `E'=1` (not 1/2) and full `C_A>=1` (not 2); flat-law `2x2->1x1` (sub-legal) is the valid `Q=I` but `S(1,1)`-failure toy. Low-K `c0` is exactly `31/96` (not the finite-`L=128` decimal `0.322911`), and massive limits are `98/195, 152/1155, 374540/133947`. All are consistent with prior reports.
4. **Scope of numerical/analytic claims.** `S4` and free-Maxwell alias checks are `NUMERICAL` (double precision) but match exact rational peers where available; `S2`/`S3` and the exact series/limits/cycle census are `PROVED` finite/rational computations; Theorem 1 and its finite Z2/S3 checks are `PROVED`. Nothing here is an actual 4D SU(2) Wilson `beta>0` theorem.
5. **Credits/external.** All internal predecessors used are credited inline (prior reports, prior reports, prior reports, a prior report, prior reports). No external repository or paper was fetched/copied in this slot; external comparators remain as recorded in prior reports (Shoal issues #8/#11; the external public package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman cite-only/no licence; Francescato Hexagon `2612.00919v3`/`2612.03348v2` CC-BY-4.0 3D only; Misumi arXiv:2612.00849 `R^2xT^2` flux only, both compact center symmetries unbroken; Goldstein-Guevara Apache-2.0 3D abelian Higgs; `balaban-lean` Apache-2.0; rStation/arhancanli/Yi Yu cite-only). No unlicensed material copied.

---

## 5. Consumer bridge and exact labels

| Consumer / target | What this slot establishes | Status |
|---|---|---|
| Def. 99 H2 on `A'` / gauge compression | independent exact `A'` orbit operators and brackets at `2x2->1x1` reproduce a prior report upper bounds to `1e-5` with tighter witnesses; compression to `A'` exact | `PROVED` finite toy |
| Full-space extension | `A'`-restricted extension adds only `W` floor; natural full-coarse extension is a prior report four-sector intersection; 1D `p`-family `r_B<1` dominated, `2x4` toy `r_B=273/269>1` | `PROVED` finite; prose erratum flagged |
| 1D pure-link class-weight BL testbed | `M_x=P_T` on all coarse `L^2`, `S=0` full; `C_B^{min,gi}=n'/(2n)`, `C_A` unconstrained on `A'`, full adds `C_A>=1/lambda_min^perp` | `PROVED` any compact `G` |
| 2D Z2 `2x4->1x2` BL norm | exact `||S_B||=32/273`, `||S_gi||=||S||=128/273`; `D_x|_B=0` false; universal norm equality open | `PROVED` toy / `OPEN` universal |
| Positive-`beta` full-vs-invariant separation | `4x2->2x1` single-link `E'(f)` table `1,0.89145,0.66249,0.50443,0.50008`; floors `1,1.12176,1.50946,1.98243,1.99967` | `PROVED` exact rational at `m=1/2` (a prior report); `NUMERICAL` beta table |
| 3D/2D product-Haar testbeds | 3D `2^3` raw cycle histogram and non-torus split exact; toron shells `m<=12` and zero-flux gap `4x` | `PROVED` finite/model |
| Free-Maxwell low-K | exact `L^2/(4pi^2)+31/96-103pi^2/(11520L^2)` and massive limits; field-strength covariance `O(1)`; `L^2` growth gauge-variant connection artifact | `PROVED` Gaussian benchmark |
| Actual 4D SU(2) Wilson `(H2)`, `(BL_gi)`, `(X_avg)`, `(H1)`, toron fluctuations, mass gap | no weak-coupling estimate; no Wilson counterexample; all remain `OPEN`; no breakthrough | `OPEN` |

**Final labels:** Theorem 1 (1D full-space BL collapse), exact compression identities, exact rational `2x2` H2 brackets, exact `2x4` BL norm certificates, exact low-K series/limits, exact 3D cycle census, exact toron-shell census: `PROVED` (finite/rational/model statements under stated hypotheses). Double-precision 4x2 `E'(f)` table and alias cross-check: `NUMERICAL`. Inherited a prior report T1/a prior report prose zero-block claim for the natural full-coarse extension: `COUNTEREXAMPLE` (a prior report; flagged). Actual 4D SU(2) Wilson `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, nonperturbative toron control, mass gap, Clay: `OPEN`. no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
