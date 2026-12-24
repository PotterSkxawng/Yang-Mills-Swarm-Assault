# earlier report - Exploitation Reserve (C21/C09): bounded-density resampling-Poincaré barrier and independent audit of cost-20 mixed-spin families

**Slot:** earlier report (Exploitation Reserve: UV-wing/Borel/series, C09/C21) · **Date:** 2026-12-23
**Labels (stated once at end):** exact finite algebra / exhaustive enumeration / computer-assisted exact evaluations below are `PROVED`; boundary examples are `COUNTEREXAMPLE` (abstract models only); actual 4D SU(2) Wilson targets remain `OPEN`.

---

## 0. Verdict at a glance

1. **C21 new theorem (`PROVED`, complete proof in §1): bounded-density all-chaos resampling-Poincaré barrier.** Let `ν` be a product probability measure on a finite product space and let `μ` be absolutely continuous with density `ρ=dμ/dν` satisfying `0<a≤ρ≤b<∞`. For any cube family `{V_x}` in which every site lies in exactly `m` anchored cubes and `E_n(f)=m^{-1} Σ_x E_μ Var_μ(f|F_{V_x^c})` (for a 4D torus of side `L` and cube side `n`, `m=n^4`), every `f∈L²(μ)` satisfies
   \[
   E_n^\mu(f)\ \ge\ \frac{a}{b}\,\operatorname{Var}_\mu(f),\qquad\text{hence}\qquad \lambda_n(\mu)\ge\frac{a}{b}.
   \tag{0.1}
   \]
   This bars **all nonlinear, oscillatory, block/fibre, higher-chaos, and random-environment observables** for every bounded-density-ratio measure, Gaussian or non-Gaussian. It extends earlier report's bounded-spectrum Gaussian barrier (`c=m/M`) to arbitrary non-Gaussian measures with bounded density ratio and answers its open item (ii) in that class. More generally, if `ν` has resampling constant `c` (`E_n^ν(f)≥c Var_ν(f)`), then `λ_n(μ)≥c a/b`.
2. **Boundary counterexample (`COUNTEREXAMPLE`, exact finite enumeration §1.4).** The lower density bound `a>0` is essential: for `ν` uniform on `{±1}^N` (`N≥2`), the even-parity measure `μ` with density `ρ=2·1_{∏x_i=1}` (`a=0,b=2`) has `λ_1(μ)=0` for singleton cubes (`f=x_1`: `Var_μ(f)=1`, `E_1^\mu(f)=0`). Thus bounded upper density alone, or second-moment/Gaussianity-free covariance data, cannot give (0.1). Actual SU(2) Wilson is not covered: its UV-wing density relative to product Haar is not bounded uniformly in `(a,b)`.
3. **C09 independent audit (`PROVED` exact, §2): reproduces earlier report cost-20 mixed classification and amplitudes with no erratum.** Independent free-patch census of all 122,029 supports of area `≤18`; independent exhaustive fusion-constraint scan and exact spin-network evaluation give new cost-20 families `C=35/216 ρ_{1/2}^8ρ_1^6` (`1584×1/10368 + 48×1/5184`) and `D=27/1024 ρ_{1/2}^{17}ρ_{3/2}` (`864×1/32768`), and Borel leading-log numerators `C_log^C=-483840/π`, `C_log^D=-497664/π`. These match earlier report Theorem 1.1 exactly. The area-20 all-fundamental sum `A20` remains `OPEN` (earlier report), so full `β²⁰` is not claimed here.
4. **Reproducibility.** `checks.py` → `checks.log`: exact `Fraction` finite checks, **7/7 PASS** (product boundary, two tilted-parity measures on `{±1}²`, two general 3-site tilts, tilted parity on `{±1}³`, parity `a=0` counterexample; PSD verified by exact congruence elimination). `src/census18.py` → `logs/census18.log`; `src/cost20_adm.py` → `tables/candidates20.json`; `src/cost20_eval.py` → `logs/cost20_eval.log`, `tables/cost20_mixed_results.json` (all pure Python 3 stdlib; `cost20_eval.py` ~20 s).

---

## 1. C21 theorem: bounded-density resampling-Poincaré barrier

### 1.1 Setting

Let `Ω=∏_{i∈Λ} Ω_i` be a finite product space with product probability `ν=⊗ν_i`. Let `μ≪ν` have density `ρ=dμ/dν` satisfying `0<a≤ρ≤b<∞` (`ν`-a.e.; since `E_νρ=1`, `a≤1≤b`). For each anchor `x` let `V_x⊆Λ` be a coordinate block (a cube of side `n`) and `F_A=σ(coordinates in A)`. Define
\[
E_n^\mu(f):=\frac1m\sum_{x}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})\right],\qquad
\lambda_n(\mu):=\inf_{\substack{f\ \mathrm{bounded}\\ \mathrm{nonconstant}}}\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)},
\]
where every site `i∈Λ` lies in exactly `m` sets `V_x` (`m=n^4` on the 4D torus of side `L` with `n≤L`, where there are `L^4` anchors). Note `E_n^\mu(f)` is a sum of `m^{-1}` times the minimal residual `L²(μ)` variances; this is the earlier report/earlier report normalization.

### 1.2 Theorem

**Theorem 1.1 (`PROVED`).** Under the hypotheses above, for every real `f∈L²(μ)`,
\[
E_n^\mu(f)\ \ge\ \frac{a}{b}\,\operatorname{Var}_\mu(f).
\tag{1.1}
\]
Consequently `λ_n(μ)≥a/b`. More generally, if the reference measure has `E_n^ν(g)≥c Var_ν(g)` for all `g∈L²(ν)`, then `E_n^μ(f)≥c(a/b) Var_μ(f)`.

### 1.3 Complete proof

**(i) Density comparison of conditional variances.** Fix an anchor `x` and write `P_x^\mu f=E_\mu[f|\mathcal F_{V_x^c}]`, `P_x^\nu f=E_\nu[f|\mathcal F_{V_x^c}]`. For every real `f` and every `F_{V_x^c}`-measurable `g`,
\[
\mathbb E_\mu[(f-g)^2]=\mathbb E_\nu[\rho(f-g)^2]\ \ge\ a\,\mathbb E_\nu[(f-g)^2].
\]
Taking the infimum over `F_{V_x^c}`-measurable `g` gives
\[
\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})\right]
=\inf_{g\ \mathrm{meas.}}\mathbb E_\mu[(f-g)^2]
\ \ge\ a\inf_{g\ \mathrm{meas.}}\mathbb E_\nu[(f-g)^2]
=a\,\mathbb E_\nu\!\left[\operatorname{Var}_\nu(f\mid\mathcal F_{V_x^c})\right].
\tag{1.2}
\]
Averaging over `x` with weights `1/m` yields
\[
E_n^\mu(f)\ \ge\ a\,E_n^\nu(f).
\tag{1.3}
\]

**(ii) Product ANOVA/Efron-Stein lower bound.** Let `ν` be product. Every `f∈L²(ν)` has the orthogonal ANOVA decomposition `f=E_ν f+Σ_{A≠∅} f_A` with `f_A` depending only on coordinates in `A`, orthogonal in `L²(ν)`, and `Var_ν(f)=Σ_{A≠∅}‖f_A‖²`. The product conditional expectation removes exactly the components with `A⊆V_x^c`: `(I−P_x^\nu)f=Σ_{A:\,A∩V_x≠∅}f_A`, so
\[
E_n^\nu(f)=\frac1m\sum_x\sum_{A:\,A∩V_x≠∅}\|f_A\|^2
=\frac1m\sum_{A≠∅}N(A)\|f_A\|^2,\qquad N(A):=\#\{x:V_x∩A≠∅\}.
\]
For every nonempty `A`, choose `i∈A`; every anchor `x` with `i∈V_x` satisfies `V_x∩A≠∅`, and by hypothesis there are exactly `m` such anchors. Hence `N(A)≥m`, so
\[
E_n^\nu(f)\ \ge\ \sum_{A≠∅}\|f_A\|^2=\operatorname{Var}_\nu(f).
\tag{1.4}
\]
The same argument applies to a reference measure `ν` with constant `c` by hypothesis.

**(iii) Variance comparison.** Since `Var_μ(f)=\inf_{c∈\mathbb R}\mathbb E_\mu[(f-c)^2]`,
\[
\operatorname{Var}_\mu(f)\le \mathbb E_\mu[(f-\mathbb E_\nu f)^2]
=\mathbb E_\nu[\rho(f-\mathbb E_\nu f)^2]
\le b\,\operatorname{Var}_\nu(f).
\tag{1.5}
\]
Combining (1.3), (1.4), (1.5):
\[
E_n^\mu(f)\ \ge\ a\,E_n^\nu(f)\ \ge\ a\,\operatorname{Var}_\nu(f)
\ \ge\ \frac{a}{b}\,\operatorname{Var}_\mu(f).
\]
The general statement follows identically with `E_n^\nu(g)≥c Var_ν(g)`. `□`

### 1.4 Consequences, sharp boundary, and exact checks

1. **C21 barrier for non-Gaussian measures (`PROVED`).** Theorem 1.1 rules out any `(GC*_1)` witness `f_k` with `E_{n_k}^{\mu_k}(f_k)/Var_{\mu_k}(f_k)→0` along any sequence with uniformly positive density bounds `a_k/b_k≥c_0>0` relative to a product measure (or relative to a bounded-spectrum Gaussian reference with `c_k=m_k/M_k≥c_0`, using earlier report Theorem 2.1). In particular every bounded-density tilt of a fixed-mass or bounded-spectrum Gaussian  is barred on all chaos, nonlinear, oscillatory, block/fibre and random-environment observables. Any surviving witness must have density-ratio degeneracy `a/b→0` (or fail bounded density/absolute continuity), so a future C21 construction has a sharp necessary target.
2. **Composition with earlier report (`PROVED`).** If `ν` is Gaussian with `mI≼C≼MI` then earlier report gives `E_n^ν(g)≥(m/M)Var_ν(g)`; hence any `μ≪ν` with density ratio `[a,b]` satisfies `λ_n(μ)≥(m/M)(a/b)`. This covers non-Gaussian random-environment measures with bounded density tilt of bounded-spectrum Gaussian fields, closing the Gaussian-tilted part of earlier report §5 open item (ii).
3. **Boundary counterexample (`COUNTEREXAMPLE`, exact).** Let `ν` be uniform on `{±1}^N`, `N≥2`, and let `μ` be uniform on the even-parity subset `{x:∏_i x_i=1}`. Its density is `ρ=2·1_{∏x_i=1}`, so `a=0,b=2` (upper bound holds, lower bound fails). For singleton cubes (`m=1`), take `f(x)=x_1`. Then `E_μ f=0`, `Var_μ(f)=1`. Given the other coordinates, parity determines `x_1` uniquely; hence `P_x^\mu f=f` for every anchor (if `x=1` the complement does not contain `x_1`, but parity determines it; if `x≠1`, `x_1` is already in the conditioning set). Thus `E_1^\mu(f)=0`, so `λ_1(μ)=0`. This shows `a>0` cannot be dropped and bounded upper density/covariance alone is insufficient (cf. earlier report parity example on 3 sites; here every `N≥2`).
4. **Finite exact checks (`PROVED` arithmetic).** `checks.py` exhaustively builds `Q` and `C` on the mean-zero basis for exact `Fraction` weights and verifies `Q−(a/b)C` is PSD by exact congruence diagonalization:
   - product measure `N=2`, `a=b=1/4`, `a/b=1`: PASS (`Q=C`);
   - tilted parity `ρ∝1+εx_1x_2` on `{±1}²`, `ε=1/2` (`a/b=1/3`) and `ε=3/4` (`a/b=1/7`): PASS;
   - general 3-site tilt `ρ∝1+εx_1+(ε/3)x_1x_2+(ε/2)x_2x_3`, `ε=±1/2` (`a/b=1/23`): PASS;
   - tilted parity `N=3`, `ρ∝1+(1/2)x_1x_2x_3` (`a/b=1/3`): PASS;
   - parity `N=2`, `a=0`: `Var=1`, `E_1=0`, ratio `0`: PASS.
   Total **7/7 PASS** (`checks.log`).
5. **Scope.** No actual 4D SU(2) Wilson measure has uniform bounded density ratio to product Haar: at `β_k→∞` the single-link/plaquette density ratio degenerates (the action is unbounded and weight concentrates), and the non-Gaussian parity counterexample shows covariance data alone cannot substitute. Thus actual Wilson `(GC*_1)`, `(CD-poly-W)`, `(SVG-W)` remain `OPEN`; Theorem 1.1 is a model/barrier theorem, not a Wilson theorem or Wilson counterexample.

---

## 2. C09 independent audit: cost-20 mixed-spin families

This section independently reproduces the exact finite claims of earlier report (C09) using separate code paths; **no erratum found**.

### 2.1 Free-patch census through area 18

Reading the certified 122,029-support list `the working archive report/data18.txt` (areas `4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568, 18:101616`) and performing union-find on degree-2 links (with degree≥3 links retained as SU(2) fusion constraints), `src/census18.py` gives the complete structural census:

| area | patch structure `(size,fixed)` : count |
|---:|---|
| 4 | `((4,T))`:1 |
| 8 | `((8,T))`:16 |
| 10 | `((10,T))`:16; `((4,T),(6,F))`:80 |
| 12 | `((12,T))`:308 |
| 14 | `((14,T))`:800; `((4,T),(10,F))`:1016; `((6,F),(8,T))`:1584; `((1,F),(3,T),(5,F),(5,F))`:24 |
| 16 | `((16,T))`:7160; `((4,T),(12,F))`:1280; `((6,F),(10,T))`:1856; `((4,T),(6,F),(6,F))`:6272 |
| 18 | `((18,T))`:27040; `((4,T),(14,F))`:16784; `((6,F),(12,T))`:37264; `((8,T),(10,F))`:19648; `((1,F),(3,T),(5,F),(9,F))`:496; `((1,F),(5,F),(5,F),(7,T))`:368; `((3,T),(5,F),(5,F),(5,F))`:16 |

Counts sum to `1,16,96,308,3424,16568,101616` per area (122,029 total). Free patches relevant to total cost `≤20` occur only at areas 10, 14, 18.

### 2.2 Admissible cost-20 mixed assignments and exact amplitudes

Using exact parity/polygon fusion constraints at every degree≥3 link (`src/cost20_adm.py`, `tables/candidates20.json`):

- **Area 14, structure `((6,F),(8,T))`:** 1,584 supports; the unique admissible cost-20 assignment is `n=2` on the size-6 free patch (extra 6). Canonicalising labeled configurations under the 64-element boundary stabilizer gives 30 orbits; exact evaluation with `spin_reduce.evaluate` (earlier report) gives every orbit amplitude `1/10368`, total `1584/10368=11/72` (`tables/cost20_mixed_results.json`: `11/72`).
- **Area 14, structure `((1,F),(3,T),(5,F),(5,F))`:** 24 supports. On the size-1 patch, `n=3` is admissible (cost 16, reproducing family `B`: `24×1/2048=3/256`); at cost 20 the admissible assignments are `(n1,n5a,n5b)=(2,2,1)` and `(2,1,2)` (48 labeled configs; `(7,1,1)` and `(3,2,1)/(3,1,2)` rejected). They form 2 orbits of size 32,16, each amplitude `1/5184`; total `48/5184=1/108`. Adding to the `11/72` above yields family `C`: `11/72+1/108=35/216`, matching `1584×1/10368+48×1/5184`.
- **Area 18, size-1 free patch structures:** 496+368=864 supports; among `n1∈{1,2,3,4}` only `{1,3}` pass fusion (so `n1=3` is the unique admissible cost-20 assignment; `n1=2` cost 19 rejected). 22 orbits (sizes 16,32,64), every orbit amplitude `1/32768` under exact DSU evaluation (`exact_eval.SpinNetwork`, earlier report); total `864/32768=27/1024`, family `D`.
- **No other cost-20 mixed assignments:** area 10 free size-6 patch admits only `n=2` (cost 16, family A `10/81`), `n=3` costs 22; area 16 free sizes ≥6 give cost ≥22; area 18 free sizes ≥5 give cost ≥23 for `n=2`; lower areas have no free patches.

These exact totals `C=35/216`, `D=27/1024`, counts `1632=1584+48` and `864`, and per-amplitude distributions agree identically with earlier report §0-§1 (`1584×1/10368+48×1/5184=35/216`, `864×1/32768=27/1024`). The Borel leading-log numerators from earlier report's formula `πC_log=-2C∏(n_f+1)^{m_f}Σ_{n_f odd}m_f` are recomputed here:
\[
\pi C_{\log}^C=-2\cdot\frac{35}{216}\cdot3^6\cdot2^8\cdot 8=-483840,\qquad
\pi C_{\log}^D=-2\cdot\frac{27}{1024}\cdot4\cdot2^{17}\cdot18=-497664,
\]
matching earlier report (`C_log^C=-483840/π`, `C_log^D=-497664/π`).

**Remaining C09 gap.** The area-20 all-fundamental amplitude sum `A20` (and hence the closed full `β²⁰` coefficient and unconditional leading-log sign through cost 20) is `OPEN`; earlier report expresses the partial result as `[β²⁰]E_c1 = 57453578057/21917218111488000 + A20/2^20`. No independent area-20 enumeration is claimed here.

---

## 3. Files, reproducibility, credits

- `the working archive report/REPORT.md` - this report.
- `the working archive report/checks.py` → `checks.log` - pure stdlib exact `Fraction` finite checks, 7/7 PASS (Theorem 1.1 boundary cases + parity counterexample).
- `the working archive report/src/census18.py` → `logs/census18.log` - free-patch census of all 122,029 supports area≤18 (run ~54 s).
- `the working archive report/src/cost20_adm.py` → `tables/candidates20.json` - fusion-constraint scan of cost-20 candidates (run ~2 min; server restarts truncated stdout log, JSON output preserved).
- `the working archive report/src/cost20_eval.py` → `logs/cost20_eval.log`, `tables/cost20_mixed_results.json` - 30+2+22 = 54 orbits; exact spin-network evaluation (`spin_reduce` earlier report for A/B, `exact_eval.SpinNetwork` earlier report for C), run ~20 s.
- Read-only inputs: `the working archive report/data18.txt`; earlier report `src/analyze_supports.py`, earlier report `spin_reduce.py`, earlier report `src/exact_eval.py` and symmetry group (copied function `make_syms`/`transform_square` with credit); reports earlier report, earlier report, earlier report, earlier report, earlier report.

**Explicit labels.** Theorem 1.1 (`λ_n(μ)≥(a/b)` for bounded-density product measures), its proof, composition with earlier report, and all exact finite PSD checks: `PROVED`. Even-parity `a=0` boundary: `COUNTEREXAMPLE` (abstract product model, not actual Wilson). Cost-20 free-patch census, admissible-assignment classification, exact amplitudes `C=35/216`, `D=27/1024`, and Borel numerators `−483840/π`, `−497664/π`: `PROVED` (exact computer-assisted, independently matching earlier report). Full `β²⁰` / area-20 all-half sum `A20`, all-area Borel cancellation, legal-torus finite `A_C=2`, and actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/SVG`, `(H2)`, existence, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
