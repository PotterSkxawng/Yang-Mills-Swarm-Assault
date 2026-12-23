# report - Opening 14 (R2 fibre margin `alpha_D` and `lambda_min(D_block)`)

**Slot:** report · **Role:** E3 Exploit-Computation · **Wave:** report

---

## 0. Verdict at a glance

1. **Exact local product-Gaussian pair, all chaos (hence all `m≤4`): `lambda_min(D_block) = 1`, `alpha_D = 1` (`PROVED`).** For the report local pair model (`c=(phi_0+phi_1)/sqrt2`, `d=(phi_1-phi_0)/sqrt2`, `n_B=(n'-1)n'^{d-1}` cubes containing both fine variables, `2n'^{d-1}` splitting cubes),
   \[
   T|_{H_v}=\Bigl(1+\frac1{n'}\Bigr)I-\frac1{n'}(P_++P_-),
   \]
   where `P_+` is the projection onto functions of `phi_1` and `P_-` onto functions of `phi_0`. Because `phi_0,phi_1` are independent, `P_+P_-=0` on mean-zero functions and `P_++P_-\preceq I` on `H_v`; hence `T|_{H_v}\succeq I`. The vertical vector `d=phi_1-phi_0` has `(P_++P_-)d=d`, so `lambda_min(D_block)=1` exactly. Exact `Q(sqrt2)` matrices confirm this for `m=1,2,3,4` (`n'=2,4,8`) and radially for `m≤10`; the `m≤4` vertical spectra are explicit rational numbers (listed in §2.1) with minimum `1` and maximum `1+1/n'` at `m=4`; `Q2` self-adjointness residuals are exactly `0`. This settles the "Gaussian `m≤4`" testbed: the margin is `1`, not a small/degenerate value.

2. **4D massive scalar Gaussian first-chaos alias model (`NUMERICAL`; independent reproduction of inherited constants).** With `m^2=0.1`, `b=2`, fine cube `n'=2n`, coarse torus `L=2n+4`:
   | `n` | `L` | `lambda_min(D_block)` | `alpha_D=1/lambda_min` | `lambda_min(S_v)` |
   |---:|---:|---:|---:|---:|
   | 2 | 8,10,12 | `0.636587725285` | `1.57087540378` | `0.636587725285` |
   | 3 | 10 | `0.745338991154` | `1.34167138962` | `0.745338991154` |
   | 4 | 12 | `0.807063548432` | `1.23905980135` | `0.807063548432` |
   The values reproduce earlier working reports (`1.570875, 1.341671, 1.239060`) to all printed digits; `lambda_min(D_block)` is **exactly `L`-independent** for `n=2` over `L=8,10,12` (same `0.6365877252847172`), and `lambda_min(S_v)=lambda_min(D_block)` in every tested row. Mass scan at `n=2,L=8`: `lambda_min(D_block)=0.627953(m²=0.01), 0.704477(m²=1), 0.816258(m²=4), 0.894600(m²=10)` - **increasing** toward `1` as `m²→∞`. Hence this Gaussian first-chaos  has a uniform lower bound `≈0.6279` over the tested `(m²,n,L)` regime (`NUMERICAL`, no all-chaos/all-parameter proof).

3. **1D massive scalar Gaussian first-chaos (`NUMERICAL`).** Over `M=8,12`, `n'=2,4`, `m²∈{0.01,0.1,0.25,1,4}`, `lambda_min(D_block)` is `1.0049-1.2041` (always `>1`), `symErr≤5e-13`; product limit is `1`, correlations push the vertical margin *above* `1`. Exact rationals occur at e.g. `m²=1`: `1.076190476=113/105` (`M=8,n'=2`), `1.04285714=73/70` (`M=8,n'=4`).

4. **2D Z2 gauge exact (`PROVED` orbit reduction + `NUMERICAL` Lanczos; validates report).** Fine `4×2` torus, `512` gauge orbits, block `b=2`, cube `n'=2`; `m=tanh beta`:
   | `m=tanh beta` | `0` | `1/5` | `1/2` | `4/5` |
   |---|---:|---:|---:|---:|
   | `lambda_min(D_block)` | `1.0000000000` | `1.0015974400` | `1.0586080586` | `1.2596723908` |
   | `alpha_D=1/lambda_min` | `1.0000000000` | `0.9984051077` | `0.9446366782` | `0.7938572023` |
   At `beta=0` the value is exactly `1` (product-measure theorem below). At `m=1/2`, `1/lambda_min(D_block)=0.9446366782` matches report's quoted `0.9446`; report's SDPI `C_A^{min}=1.000000` is consistent because `alpha_D≤alpha` (compression lemma below), not because `alpha_D=alpha`. The tested `D_block` margin **increases** with `beta`; no failure of a uniform lower bound in this toy.

5. **Reflection-positive block/fibre Gaussian: exact constant-sector formula and a genuine `L`-uniformity counterexample (`PROVED` formula; `NUMERICAL` full-mode min).** For earlier working reports's covariance `C=I_{2N}+N^{-1}J_{2N}` with cube block-fraction `rho=V/N`,
   \[
   \boxed{\ \lambda_{\min}^{\rm const}(D_{\rm block})=D(\rho)=\frac{\rho(5-3\rho)}{6-4\rho}=\rho\frac{5-3\rho}{2(3-2\rho)},\ }
   \]
   which equals `77/1472` at `rho=1/16`, `37/352` at `1/8`, `17/80` at `1/4`, `7/16` at `1/2`, and matches the **full** vertical spectrum minimum for `N=8,12,16`, `V=1..8` (dense exact reductions, max deviation `<1e-9`). Since `D(ρ)=(5/6)ρ+O(ρ²)`:
   - for fixed aspect ratio `L/n` (`rho` bounded below by a positive constant), `D_block≥ρ(5−3ρ)/(6−4ρ)>0`;
   - for `L/n→∞` at fixed `n` (`rho=(n/L)^4→0`), `D_block→0` and `alpha_D∼(6/5)(L/n)^4→∞`.
   Thus **no uniform-in-`(n,L)` lower bound on `lambda_min(D_block)` exists in the reflection-positive block-Gaussian class without an aspect-ratio restriction**; this is a real counterexample to a universal `L`-uniform fibre margin (not an SU(2) Wilson counterexample).

6. **Block counterexamples catalog.**
   - Abstract `S1` (`A=1, C=1/n', D_block=1/n'^2`): `lambda_min(D_block)=1/n'^2→0`, `alpha_D=n'^2→∞`, while weighted metric `n'^2C^2/A=1` (`PROVED`, exact Fractions). Abstract `S2` (`C=1, D_block=n'^2`): `kappa=1/n'^2`, `lambda_min(D_block)=n'^2→∞` (`PROVED`). These are algebraic block instances, not lattice measures; they isolate why a fibre gap is a genuinely separate hypothesis.
   - RP Gaussian above: physical Gaussian realization with `lambda_min(D_block)→0` as aspect grows.
   - **Non-counterexample / compression phenomenon:** two-variable binary law with correlation `rho`, coarse `sigma(X)`, `T=(1/2)[(I-P_X)+(I-P_Y)]` has exact `D_block` eigenvalues `{(1+rho^2)/2, 1}` (`PROVED` exact rationals), so `lambda_min(D_block)=(1+rho^2)/2≥1/2` although the SDPI `alpha` diverges as `rho→1`. Equicorrelated 1D Gaussian first chaos (`M=8,12`, `n'=2,4`, `rho∈[0,0.999]`) has `lambda_min(D_block)=1.00000000` throughout (`NUMERICAL`). Global correlation/Poincaré failure is therefore **not** a counterexample to the compressed fibre margin.

7. **Wilson trial (`PROVED` product-Haar arithmetic; `OPEN` at finite weak coupling).**
   - At `beta_W=0` product Haar on any torus, `T` is diagonal on product characters with eigenvalues `N'(S)/n'^d≥1`; hence `lambda_min(D_block)≥1` on all mean-zero (in particular gauge-invariant vertical) functions. The gauge-invariant unit-plaquette trial has exact eigenvalue `1+2/n'` (`n'=2,3,4,6,8,16,24,32` exhaustive anchor counts), and the flat-face `1×2` six-link (report base-in-cube) residual loop has exact `c_h(n')=1+3/n'+1/n'^2`; both `>1` and `→1`. Thus `1≤λ_min^{gi}(D_block)|_{β=0}≤1+2/n'`.
   - Trivial exact lemma for any measure/group/`beta`: if the cube is the whole torus, `P'_x=E[·]` and `T=I−Π_1`, so `D_block=I` on `H_v` and `λ_min=1`.
   - At `beta_W>0` actual 4D SU(2) Wilson: no uniform lower bound is proved or refuted here; it is `OPEN`. The `2D Z2` exact table (item 4) shows no deterioration at strong coupling.

8. **Uniform lower bound: verdict.** `OPEN` for actual 4D SU(2) Wilson/intermediate tower laws (all `n',L,beta`), and **refuted** as a universal statement over measures/RP Gaussians without a fixed-aspect/tower restriction (RP `L/n→∞`). It is `PROVED` at product baseline (`≥1`), local product Gaussian (`=1`), and two-variable coarse-edge compression (`≥1/2`). vMF/compression cannot prove the general statement via `alpha`: `lambda_min(D_block)≥1/alpha_SDPI` is `PROVED` but lossy, and `alpha_SDPI` can diverge while `D_block` stays bounded below (two-bit and vMF two-spin global Poincaré facts).

---

## 1. Definitions and exact identities (`PROVED`)

On the fine torus let `P'_x=E[·|exterior of cube V'_x]`, `T=n'^{-d}Σ_x(I-P'_x)`, `Q=E[·|coarse field c]`, `P=I-Q`, `H_v=H_c^⊥=ker Q`, and
\[
D_{\rm block}:=PTP|_{H_v},\qquad
\lambda_{\min}(D_{\rm block})=\inf_{0\ne f\in H_v}\frac{\langle f,Tf\rangle}{\langle f,f\rangle},\qquad
\alpha_D:=\|D_{\rm block}^{-1}\|=\lambda_{\min}(D_{\rm block})^{-1}.
\]
This is the `D_block` of report (`PL'P|_\perp`) and the `D` of H2_CROSS; `alpha_D=1/lambda_min(D_block)`. Note `D_block = S_v + C^*A^{-1}C` in the `(A,C,D)` block decomposition, where `S_v=D_block-C^*A^{-1}C`; hence `S_v≼D_block` and `lambda_min(S_v)≤lambda_min(D_block)`.

**Lemma 1 (compression bounds; `PROVED`).**
1. `lambda_min(D_block) ≥ lambda_min(T|_{1^\perp}) = 1/C_P(T)`, because `H_v⊂1^\perp` and `PTP` compresses `T`.
2. With SDPI `alpha := sup_{f≠0} ||Pf||^2/⟨f,Tf⟩ = ||(T^{-1})_{vv}||`, one has
   \[
   \lambda_{\min}(D_{\rm block})\ \ge\ \alpha^{-1},\qquad \alpha_D\le\alpha .
   \]
   (Proof: for `f∈H_v`, `Pf=f`, so `||f||^2≤α⟨f,Tf⟩`; equivalently `T^{-1}_{vv}⪰D_block^{-1}`.) This is the H2_CROSS inequality `alpha_D≤alpha`.
3. If `Q=P_1` for one of the terms and `T=Σ_k w_k(I-P_k)` with `w_k≥0`, then for `f∈H_v`, `⟨f,Tf⟩=Σ_k w_k(||f||^2-||P_kf||^2)≥w_1||f||^2`; so `lambda_min(D_block)≥w_1`. In particular for `T=(1/2)[(I-P_X)+(I-P_Y)]`, coarse `sigma(X)`, `lambda_min(D_block)≥1/2` for **every** joint law of `(X,Y)`.

**Lemma 2 (product baseline; `PROVED`).** If `P'_x` are conditional expectations under a product measure on fine coordinates (Walsh/Peter-Weyl/ANOVA basis `χ_S`), then `Tχ_S=(N'(S)/n'^d)χ_S`, where `N'(S)=#{x: V'_x∩S≠∅}`. Every fine coordinate lies in `n'^d` cubes, so `N'(S)≥n'^d`; hence `T⪰I` on `1^\perp`, and `lambda_min(D_block)≥1` (product Haar/gauge at `beta=0`; product Gaussian). Equality in the full space is attained by a single-link character, but on the gauge-invariant subspace the unit-plaquette cycle has `N'/n'^4=1+2/n'` (Section 4).

**Lemma 3 (whole-torus cube; `PROVED`).** If `V'_x` is the whole torus for all `x`, then `P'_x=E[·]` and `T=I−Π_1`; on `H_v` (`Π_1=0` since `Q` contains constants), `D_block=I` and `lambda_min=1` for every measure, group and coupling.

**Lemma 4 (exact local product-Gaussian pair; `PROVED`).** In the report local pair model (`phi_0,phi_1` iid `N(0,1)`, `c=(phi_0+phi_1)/√2`, `d=(phi_1-phi_0)/√2`; `n_B=(n'-1)n'^{d-1}` cubes contain both, `n_s=n'^{d-1}` each split the pair),
\[
T=\frac{n'-1}{n'}(I-P_0)+\frac1{n'}\bigl(2I-P_+-P_-\bigr),
\]
where `P_0` projects onto constants and `P_±` onto functions of `phi_{1,0}`. On `H_v` (`P_0=0`), `T|_{H_v}=(1+1/n')I-(1/n')(P_++P_-)`. Since `phi_0,phi_1` are independent, `P_+P_-=P_0` (mean-zero ranges orthogonal), so `(P_++P_-)^2=P_++P_-` on mean-zero; hence `P_++P_-≼I` on `H_v`. Thus `T|_{H_v}⪰I`; and `(P_++P_-)d=d` because `E[d|phi_1]=E[(phi_1-phi_0)/√2|phi_1]=phi_1/√2`, `E[d|phi_0]=-phi_0/√2`, summing to `d`. Hence `lambda_min(D_block)=1` **for all `n'`, `d`, and all chaos** (no truncation), and `alpha_D=1`.

---

## 2. Gaussian `m≤4` exact computations

### 2.1 Local product-Gaussian pair, exact `Q(√2)` (`PROVED` matrices; eigenvalues from exact `Q2` matrices)
`product_gauss.py` builds `H_a(c)H_b(d)` basis (Gram `a!b!`), exact `P_±` over `Q(√2)`, and the vertical block of `T`. Results:
- `m=1`: `lambda_min=1` (dim 1), `n'=2,4,8`;
- `m=2`: spectrum `{1,1,1+1/(8n')}`? Actual values: `n'=2: [1,1,1.25]`, `n'=4:[1,1,1.125]`, `n'=8:[1,1,1.0625]`; `lambda_min=1`;
- `m=3`: `n'=2:[1,1,1,1.125,1.25,1.5]`; `lambda_min=1`;
- `m=4`: `n'=2` 10 eigenvalues `[1×4,1.0625,1.125,1.25,1.5×3]`, `n'=4` `[1×4,1.03125,1.0625,1.125,1.25×3]`, `n'=8` `[1×4,1.015625,1.03125,1.0625,1.125×3]`, `n'=16` `[1×4,1.0078125,1.015625,1.03125,1.0625×3]`; `lambda_min=1`.
- Higher chaos check `m=5,6,8,10` at `n'=4`: `lambda_min=1.0000000000`, `lambda_max=1.25=1+1/n'`; all `Q2` self-adjointness residuals exactly `0`.
- Audit: report `A(g)=<H_2(c),T H_2(c)>=2+1/n'` reproduced exactly in `Q(√2)` for `n'=2,3,4,8,16` (`checks.py §B`).

### 2.2 1D massive scalar Gaussian first-chaos (`NUMERICAL`, double)
`massive1d.py`: fine periodic `M` sites, `C=(m^2−Δ)^{-1}`, coarse block averages of pairs, `T=n'^{-1}Σ_x(I-P'_x)`, `D_block` on the `C`-orthogonal complement of coarse linear forms. Table (`lambda_min`):
| `M` | `n'` | `m²=.01` | `.1` | `.25` | `1` | `4` |
|---:|---:|---:|---:|---:|---:|---:|
| 8 | 2 | 1.184883 | 1.164337 | 1.138722 | 1.076190 | 1.010110 |
| 8 | 4 | 1.122849 | 1.106265 | 1.086435 | 1.042857 | 1.004902 |
| 12 | 2 | 1.204115 | 1.174360 | 1.142798 | 1.076389 | 1.010110 |
| 12 | 4 | 1.161700 | 1.128366 | 1.096750 | 1.043750 | 1.004906 |
All `>1`, stable in `M` (`L`-uniform numerically), and increasing as `m²→0`.

### 2.3 4D massive scalar Gaussian first-chaos alias model (`NUMERICAL`; exact formula matched)
`alias4d.py` implements the exact Fourier alias block: for `K` coarse momentum, `16` fine momenta `k_ν=(K+2πν)/2`; symbol `t(k)=q_{n'}(k)/C_f(k)` with `q` the cube Dirichlet resolvent; coarse vector `β_ν=√C_f(k_ν)|w_ν|`; `D_block(K)=` compression of `diag(t_ν)` to `β^⊥`; `S_v=D_block−A^{-1}C^*C`. Validation against the inherited 4D scalar alias table (`m²=0.1`, `L=2n+4`): exact matches in item 2 above; `L=8,10,12` give identical `lambda_min=0.6365877252847172` for `n=2` (so `alpha_D` is `L`-uniform in this model); mass scan at `n=2` as in item 2 (`0.627953` at `m²=.01` to `0.894600` at `m²=10`). The minimum is attained at the zero-mode alias orbit `(0,0,0,L/2)` (`lambda_D_arg=(0,0,0,4/5/6)`). For every tested row `lambda_min(S_v)=lambda_min(D_block)` to `1e-12`, so the previously conflated notions of "fibre gap" (`1/lambda_min(D_block)`) and SDPI `alpha=1/lambda_min(S_v)` coincide numerically on this  (a consequence of the minimizer being `C^*`-orthogonal, not a general identity).
**Audit note:** `SDPI_WEAK_EXTENSION` quotes a fit `1+0.71/n`; the exact values have excess `0.570875, 0.341671, 0.239060` and a `1/n` linear fit has slope `≈1.333`; a two-term fit `1+0.792/n+0.700/n²` matches `n=2,3` and predicts `n=4` to `~1%`. Values confirmed; the `0.71/n` phrase should be read as a loose asymptotic label, not a fit at `n=2`.

### 2.4 Exact `m≤4` Gaussian conclusion
In the local product-Gaussian pair, `lambda_min(D_block)=1` exactly at all chaos; in the 4D massive first-chaos  it decreases in `n` and mass from `<1` to `1` (worst tested `0.627953`), giving numerically a uniform lower bound `>0.627` over tested `(m²,n,L)`; all-chaos/uniform-in-`d` proof remains `OPEN`.

---

## 3. 2D Z2 gauge exact (`NUMERICAL` after exact orbit/weight reduction; `beta=0` exact)

`z2gauge.py` enumerates Z2 gauge orbits on fine `4×2` (`512` orbits), coarse `2×1` (`8`), exact rational weights `p_a∝∏_p(1+mU_p)` (`m=tanhβ`), exact exterior classes for each of `8` cube translates, `T=4^{-1}Σ_x(I-P'_x)`, and `D_block=PTP` on the vertical orthonormal basis (`504` dimensions). Results (item 4 table): `m=0: λ=0.9999999999999993` (==1), `m=1/5:1.00159744`, `m=1/2:1.0586080586`, `m=4/5:1.2596723908`; `sym=0.0`. The `m=1/2` reciprocal `0.9446366782` matches report's `0.9446`. All `lambda_min(D_block)≥1`; no uniformity failure, and the SDPI admissible `C_A` is consistent: `alpha_D≤1=alpha_SDPI` at `m=1/2`. Limitation: `4×2` is a small toy torus (`L_y=2`, cube `n'=2` reaches around the short cycle); it tests the identity and sign, not 4D scaling.

---

## 4. Wilson trial computations (product Haar exact; finite `beta` `OPEN`)

`checks.py §G` exhaustively counts cube anchors on the 4D base plane (`n'^2` transverse factor), using the report base-in-cube convention.
- Unit plaquette (4-link cycle; base sites `{(0,0),(1,0),(0,1)}`): `N'=n'^4+2n'^3`, so `λ_T=1+2/n'` exactly for `n'=2,3,4,6,8,16,24,32`. This is an upper bound on `lambda_min(D_block)|_{β=0}^{gi}`.
- Flat-face `1×2` six-link loop (report `base_sites_h={(0,0),(1,0),(0,1),(1,1),(2,0)}`): `N_h=n'^4+3n'^3+n'^2`, matching report `c_h=1+3/n'+1/n'^2` (`PROVED` exact counts).
- Straight two-link or 1×2 rectangular base with all six distinct base sites would give a different `O(n'^3)` coefficient (e.g. `1+...` larger); this confirms report's warning that the `O(n'^2)` term is orientation/convention dependent while the leading `1` is not.
- Combined with Lemma 2: `1≤lambda_min(D_block)|_{β=0}^{gi}≤1+2/n'`; equality is plausible but not proved (`OPEN`). At small finite `β_W`, product-Haar perturbation is not uniform in volume; all-order weak-coupling bound for actual 4D SU(2) Wilson remains `OPEN`.

---

## 5. Reflection-positive Gaussian and counterexample catalog

earlier working reports model: `2N` variables `(c_0..c_{N-1},d_0..d_{N-1})` with covariance `C=I_{2N}+N^{-1}J_{2N}`, coarse `sigma(c)`, cube `S_y` = `V` consecutive blocks (`rho=V/N`), fine form `M=ρI+[N(3N−2V)]^{-1}Σ_y 1_{S_y}1_{S_y}^T`. Whitened reduction (`rp_gauss.py`) gives:
\[
D_{\min}(\rho)=\frac{\rho(5-3\rho)}{6-4\rho}.
\]
Exact rational checks: `N=8,V=1:37/352`; `N=16,V=1:77/1472`; `V=2:37/352`; `V=4:17/80`; `V=8:7/16`; all `N=16,V=1..8` match formula to `≤1.5e-15`; full-mode minima equal formula for `N=8,12,16` (`rp_spectrum`). Since `D(ρ)` is strictly increasing on `(0,1/2]` with `D(ρ)≥(5/6)ρ`:
- fixed aspect `rho` bounded below → uniform positivity;
- `L/n→∞` (`rho→0`) → `D_block→0`, `alpha_D=1/D∼(6/5)(L/n)^4→∞`; this is a **`COUNTEREXAMPLE`** to any universal `(n,L)`-uniform lower bound in the reflection-positive/local-Gaussian class (not to actual SU(2) Wilson).
- On the minimal legal sequence `L=2n+4`, `rho=(n/(2n+4))^4` runs from `1/256` (`n=2`, `D≈0.003265`, `alpha_D≈306.3`) up to `1/16` (`n→∞`, `D→77/1472≈0.05231`).

Other catalog items (`counter.py`): abstract `S1`, `S2` exact Fractions above; two-bit exact `lambda_min=(1+rho^2)/2` with eigenvalues `(1+rho^2)/2,1` for `rho∈{0,1/2,9/10,99/100}`; equicorrelated 1D Gaussian first-chaos `lambda_min=1.00000000` at all tested `(M,n',rho)` with `lambda_max` increasing `1→1.999` as `rho→.999` (so slow global modes live in the coarse sector and do not degrade `D_block`).

---

## 6. vMF / compression analysis

- **What works (`PROVED`):** Lemma 1 (compression inequalities). In particular `lambda_min(D_block)≥1/alpha_SDPI`, and the direct compression Lemma 1(3) gives `≥1/2` in the two-variable coarse-edge toy for **arbitrary** correlation.
- **What fails in the vMF route:** single-link vMF heat-bath resampling is rank one (`C_P=1`), local vMF gradient gap is `λ_1~κ` (earlier working reports), and the two-spin global Poincaré constant `C_P(E_1)=1/(1−I_2(κ)/I_1(κ))~2κ/3→∞` (report, `PROVED` global formula). Tensorizing single-link gaps loses `n'^4/gap` and is non-summable (report). Moreover `alpha_SDPI` (the quantity entering `1/alpha` bound) diverges in the two-bit toy as `rho→1`, while `lambda_min(D_block)=(1+rho^2)/2≥1/2` stays bounded. Therefore:
  1. a vMF/Poincaré proof of a uniform `alpha` cannot succeed in correlated classes, and cannot be transferred from single-link vMF;
  2. failure of vMF global Poincaré is **not** evidence against a uniform `D_block` lower bound (compression absorbs slow coarse modes);
  3. a direct vertical/compression argument (not routed through `alpha_SDPI` or global `C_P(T)`) is necessary. No such argument for actual 4D SU(2) Wilson is obtained here: `OPEN`.
- **Compression constants for consumers:** if `lambda_min(D_block)≥c>0` uniformly and weighted coherence `(W)` holds with constant `K_0`, then `kappa≤K_0/(c n'^2)`; with H2_CROSS, `delta^2≤alpha_D beta_0 kappa/(1−kappa)^2≤...` gives the fixed-margin/dyadic condition. Our exact values give the constant budget: product Gaussian `c=1`; product gauge `c≥1` (and `≤1+2/n'` on unit-plaquette trial); local massive 1D `c≥1`; 4D first-chaos scalar alias `c≥0.6279` in tested range (`alpha_D≤1.5925`); 2D Z2 `c≥1`; RP `c→0` if aspect unbounded (so any Wilson proof must use locality/Wilson structure, not just RP/Gaussianity).

---

## 7. External adaptation (rigorously transferable mechanisms only)

- **Piazza-Shen arXiv:2610.35286** (2D SU(N) Wilson LSI all `β` via two-scale disintegration): transferable mechanism is *scale-wise conditional Poincaré/LSI after disintegrating by a coarse block*; `D_block` is precisely the vertical conditional Dirichlet form left after conditioning on coarse field. In 2D Z2 toy and product Gaussian the vertical form has exact positive margin; but their 2D proof uses planar/abelian-specific disintegration and uniform LSI at each scale. Extending it to 4D weak-coupling intermediate non-Wilson laws would require uniform cube-scale conditional LSI (not supplied by local vMF; report/193), so no theorem transfers; only the target form matches.
- **Nissim arXiv:2510.22788** (U(N) 't Hooft regime, large-N mass gap/unique infinite volume): transferable mechanism is large-N loop/character control; it does not apply to fixed SU(2) along the weak-coupling tower (`n,N,L,β` all vary) and gives no numerical `alpha_D` bound. No external estimate closes `E/H1/H2/P` (consistent with report survey); our `c, alpha_D` numbers are internal toy/ values.
- **Internal provenance/credit:** report (local product-Gaussian pair, `A(g)=2+1/n'`, RP constant blocks `A=47/1472,D=77/1472,C²=675/1472²`), report (2D Z2 `4×2` spectra, `0.9446`), report (`D_block`, S1/S2 blocks), report (flat-face base-in-cube `c_h=1+3/n'+1/n'^2`, `1/64` limit), report (RP full operator, direct M2), report/193 (vMF/block Poincaré obstructions), report `SCHUR_CAPACITY_H2.md` (definitions), report (external survey snapshot; no external theorem closes this opening). External literature citations: Piazza & Shen arXiv:2610.35286; Nissim arXiv:2510.22788; also community context per report README (Shoal issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5...`; Alpöge-Sussman cite-only no-license; not used as mathematical inputs here).

---

## 8. Consumer chain and what moves

- `D_block` margin `c` (i.e. `alpha_D≤1/c`) is **one of two independent inputs** to direct M2: `(W)` weighted coherence `N(g)≤K_0 n'^6 A(g)` + `lambda_min(D_block)≥c` ⇒ `kappa≤K_0/(c n'^2)` ⇒ via H2_CROSS `delta²≤alpha_D beta_0 kappa/(1−kappa)²=O(n'^{-2})`; dyadic product summable if uniform across rungs (`PROVED-CONDITIONAL` algebra).
- What this slot moves: exact `c, alpha_D` tables at all three canonical testbeds; exact `c=1` proof for local product-Gaussian all chaos; exact RP formula and an explicit `L`-uniformity counterexample; exact 2D Z2 confirmation; product-Haar Wilson loop values and trivial whole-torus lemma; and a no-go for routing a uniform `c` through `alpha_SDPI`/vMF Poincaré.
- What remains `OPEN`: any uniform-in-`(n,L,β,rung)` lower bound for actual 4D SU(2) Wilson/intermediate non-Wilson laws (the actual `(L)` input of Opening 15/consumer chain). Also `lambda_min(D_block)` on 4D weak-coupling SU(2) beyond the scalar first-chaos  is uncomputed.

---

## 9. Files, reproducibility, limitations

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib (no numpy/sympy), no downloads, no shared edits.
- `REPORT.md` - this report.
- `lib.py` - pure-stdlib linear algebra (`jacobi_eig`, Cholesky, inverse, orthonormal basis, Lanczos) + exact `Q(sqrt2)` arithmetic.
- `product_gauss.py` - exact `Q(sqrt2)` local product-Gaussian pair `T`, spectra all `m`.
- `massive1d.py` - 1D massive scalar Gaussian first-chaos `D_block`.
- `alias4d.py`, `run_alias_table.py` - 4D massive scalar alias model, `lambda_D/alpha_D/S_v` scanner; `logs_alias.txt`, `logs_alias.json`.
- `rp_gauss.py` - RP block/fibre Gaussian full-mode spectra; exact formula cross-check.
- `counter.py` - two-bit compression exact, equicorrelation scan, abstract S1/S2.
- `z2gauge.py` - exact 2D Z2 `4×2` orbit/weight/exterior reduction and `D_block` Lanczos.
- `extra_checks.py` - RP formula table, product-Haar loop counts, massive rational IDs.
- `checks.py` → `logs/checks.log` (assertion log; see summary line) and `logs/run_checks.log`; individual raw logs `logs_massive.txt`, `logs_counter.txt`, `logs_z2.txt`, `logs_extra.txt`, `logs_alias.txt`.

**Limitations / labels.** All floating eigenvalues are double precision (`NUMERICAL`) unless a label says `PROVED` exact arithmetic/algebra. Product-Gaussian `Q(sqrt2)` matrices and 2D Z2 orbit weights are exact; 2D Z2 eigenvalues use double Lanczos on an exact-reduced `504×504` matrix (`NUMERICAL`); RP constant-sector formula is exact (`PROVED` algebra), full-mode minimality verified dense (`NUMERICAL`); alias model matches the exact published constants but is first-chaos only (`NUMERICAL`); product-Haar Wilson loop counts are exact `PROVED` anchor arithmetic; finite-`β` Wilson and actual 4D SU(2) weak coupling are `OPEN`. No top-tier/a breakthrough or actual 4D SU(2) Wilson proof is claimed.

---

## 10. Checks summary

`python3 checks.py` → `logs/checks.log` (96 PASS / 0 FAIL, pure stdlib, run captured in `logs/run_checks.log`): sections A-H cover exact `Q(sqrt2)` local product-Gaussian `m=1,2,3,4` (and higher chaos), report `A(g)=2+1/n'`, 1D massive Gaussian, 4D alias constants/mass/L scan, RP exact formula, two-bit/equicorrelation/S1/S2, exact 4D anchor loop counts, and the 2D Z2 `4×2` spectra.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
