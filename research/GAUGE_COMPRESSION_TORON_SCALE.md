# Gauge-invariant compression, physical kernels, torons, and scale thresholds

**Date:** 2026-12-23

**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All floating-point values are double precision, not interval-certified; exact GF(2) ranks are exact integer computations. Nothing here proves or refutes actual 4D SU(2) Wilson `(H2)`, `(BL)`, `(X_avg)`, `(B°)` or the mass gap; no breakthrough claim is made is made.

---

## 0. Verdict at a glance

1. **All-scale gauge compression is exact (`PROVED`; `NUMERICAL` exact finite-group check).** For every compact group, every finite torus/graph, every gauge-invariant probability measure (all finite Wilson `0 ≤ β_W < ∞`, and every intermediate gauge-invariant tower law `μ^(j)`), every equivariant block map and every legal cube `n'`/`n`, the group average `R'` commutes with `P'_x, Q=UU^*, L', T_c, P_T, M_x, D_x, S, A`; the vertices `A'=Ran R'`, `A^c=Ran R` are reducing, and the gauge-invariant decomposition `A'=UA^c ⊕ H_⊥` has no pure-gauge coordinate. Compression is parameter-free: **no threshold in n, n', L, β or tower depth j** for exactness. The exact 2D `Z_2` gauge toy `4×2→2×1` (`n'=2`) has full `L²` dimension `65536` (`512` gauge orbits, `512` invariant functions); `max||R'P_x-P_xR'||=3.5e-17`, `max||R'Q-QR'||=1.7e-16`, equivariance `0/20` mismatches.

2. **Quantifier correction to report Thm. 2.1(3) (`PROVED` logical objection; `OPEN` repair).** Reducing only gives block diagonality: `||S||_full = max(||S|_{A^c}||, ||S|_{A^c⊥}||)`. report claimed equality of the full coarse-space BL norm with the gauge-invariant compression `||S_{gi}||`; its proof does not establish `D_x=0` on `A^c⊥` (and `D_x=(I-P_T)M_x(I-P_T)≥0` need not vanish there). What is `PROVED` and sufficient for gauge-invariant H2 is the **restricted** statement: full `(BL)`/`(X_avg)` implies `(BL_{gi})`/`(X_avg on A^c)`, and H2 Def. 99 is already posed on `f∈A'`. A full-`L²` H2 extension would also require `L' ≥ (1/C_A)I` on `A'⊥`, which is not automatic. We therefore use only restricted norms below and flag the full-space equality as unproved.

3. **Kernel decomposition holds for all L and all tower levels (`PROVED` formulas; exact GF(2) for L=2,3,4 and the two-level tower).** On a `d`-dimensional torus side `M=2L`, per colour: `ker curl = im d_0` (dim `M^d-1`) `⊕` harmonic torons (dim `d`), and `ker B` has dimension `d(M^d-L^d) = (M^d-L^d)` pure-gauge `+ (d-1)(M^d-L^d)` physical. In 4D SU(2): `ker B=12(M^4-L^4)=3(...)+9(...)`; the physical fraction is **exactly `3/4` for every L**, and torons (`3d=12` real modes) map injectively, never lying in `ker B`. At level `j` the new physical fibre kernel has dimension `9(M_j^4-M_{j+1}^4)`; summing levels telescopes to `9(M_0^4-M_j^4)`. Exact GF(2): `L=2,3,4` give `phys ker = 720, 3645, 11520 = 135 L^4`; two-level `M=8→4→2` gives composite `phys=12240=11520+720`, `gauge=4080=3840+240`.

4. **Physical low-K covariance: exact leading law, tower UV excess, and the mass threshold (`NUMERICAL`; algebraic formula `PROVED`).** In the gauge-projected straight-path free-Maxwell benchmark, the projected covariance at `K=(2π/L)e_1` obeys
   `λ_min(C_c^{tr})/L² = 1/(4π²) + c(b)/L² + o(L^{-2})`, `b=2^j` (`j` block steps, `j=0` no blocking). At fixed `j`, `L=8,16,32` gives `c(b) → 3.34, 12.7, 31.5, 71.1, 150.8` for `b=1,2,4,8,16` (independent of `L`); at `L=8`, `j=5` gives `c(32)=310.5`. Thus the continuum coefficient is universally `1/(4π²)` at fixed `j`, but the raw straight-path product-field covariance has an extra **UV/perimeter alias excess** `c(b)≈10 b` growing linearly with block factor `b=2^j` (tower depth). A genuine mass `m²` in the precision cuts the `L` growth: for `j=1`, `λ_min` saturates in `L` (`m²=0.1`: `1.286→2.102→2.576→2.737` for `L=8,16,32,64`; `m²=1`: `0.469→0.502`), with crossover `L≈2π/m`; a bound `λ_max(C_c)≤4/m²` is `PROVED` for one block. The raw tower excess persists with mass (`m²=10`, `L=8`: `λ_min/b→0.0641`).

5. **Physical torons are retained at every L, β and tower level; their background covariance is also critical (`PROVED` algebra; `NUMERICAL` covariance).** Flat torons have holonomy moduli `Hom(π¹(T⁴),SU(2))/conj ≅ (U(1)⁴)/Z₂` (4 continuous directions, 16 central orbifold points `α_μ∈{0,π}`), zero action and full weight at every finite `β`. The straight-path block map sends fine link angle `θ_f=α/(2L)` to coarse `θ_c=α/L`, preserving the physical holonomy `α` exactly at every level (`M=8→4→2` Polyakov traces agree to `5.6e-16`); on the flat gauge-invariant sector `Q=I` (`P=0`) and all torons survive gauge projection. Around a toron of holonomy `α`, the neutral Cartan colour is unchanged (`λ_min/L²→0.02533`), and the charged colours with covariant shift `q_f=k±α/L`, `q_c=K±2α/L` have positive `L²` coefficient for every tested `α`: generic `α=(0.17,-0.31,0.22,0.43)` gives `(0.02221,0.02737)` (signs `±`) at `L=64`; `α=π` gives `(0.00369,0.00851)`. Uniform grid average over `α∈[0,π]⁴` and both signs gives `0.01781` (`L=64`, N=4; `0.01804` at `L=32`, N=5): **toron averaging does not remove the L² growth**.

6. **Gauge projection cannot rescue BL/X_avg by symmetry alone (`PROVED` lift obstruction, extended to towers).** Tensoring any scalar Gaussian block model violating `(BL)` (`||S||=Θ((n')^4)`) or having `p=1` sharpness `ε_X≥d/n'+o(1/n')` with an independent gauge theory that acts trivially on the scalar fields embeds the failure as an invariant direct summand in `A'`/`A^c`. The same tensor construction at every tower level yields a gauge-invariant tower with the same failure. Actual-Wilson proofs must still use fine-link locality/dynamics, physical fibre control and boundary-layer depth decay.

7. **No breakthrough.** Actual SU(2) Wilson H2/BL/X_avg, the physical mass gap and the nonperturbative toron potential remain `OPEN`. The scale audit identifies exactly what is uniform (gauge compression, kernel dimensions, flat toron survival, Gaussian leading coefficient) and what is not (physical low-K covariance `∝L²`, straight-path tower UV excess `∝b`, missing mass gap).

---

## 1. Scope and conventions

We use the v7 / One Cube conventions quoted in `MAP_CONVENTIONS.md`: fine torus `Λ_M=(Z/MZ)^d`, coarse `Λ_L` with straight-path `b=2` block map `c_{y,μ}(U)=U_{2y,μ}U_{2y+e_μ,μ}`, base-link cube `V'_x = {links (z,μ): z∈x+[0,n')^d}`, conditional expectations `P'_x` given exterior links, `Qf=E[f|c]`, `U:L²(μ^c)→L²(μ')`, `U F=F∘c`, and
`M_x=U^*P'_xU`, `D_x=M_x-P_T`, `S=ΣD_x`, `A=Σ(I-P_T)`, `L'=n'^{-4}Σ(I-P'_x)`,
`T_c=U L_c U^*`. H2 is Def. 99 on real `f∈A'`:
`(1/C_A)Var(f|c)+(1/C_B)E^c_n(E[f|c]) ≤ E'_{n'}(f)`.
The gauge-invariant algebra is `A'=L²(μ')^{G^{V'}}`, `A^c=L²(μ^c)^{G^V}`. On a fine torus with `M=2L`, the linearised straight-path map is `(BA)_{y,μ}=A_{2y,μ}+A_{2y+e_μ,μ}`; Fourier multiplier `M_μ(k)=1+e^{ik_μ}`. The free-Maxwell benchmark is the gauge-invariant transverse Gaussian with `C_f(k)=P(k)/(\hat k^2+m^2)`, `P(k)=I-s(k)s(k)^*/\hat k^2`, `s_μ(k)=e^{ik_μ}-1`, `\hat k^2=|s(k)|^2` (`QUOTE` `MAP_CONVENTIONS` §2.1; an earlier working report §1.1). All new toy computations are in the listed scripts; no shared file changed.

---

## 2. All-parameter gauge compression and its exact scope

### 2.1 Compression theorem across parameters - `PROVED`

Let `G` be a compact group with bi-invariant Haar measure (in particular `SU(2)`), `Λ_M` a finite torus (more generally a finite connected lattice graph), `μ'` any `G^V`-invariant probability measure with full support (Wilson at every finite `β_W≥0`, or any gauge-invariant intermediate tower law `μ^(j)`), `c` a block map equivariant under a surjective gauge homomorphism `ρ: G^{V'}→G^V`, and `n'` any legal cube side. Let `R'` and `R` be the fine and coarse group averages.

**Theorem 2.1 (all-scale compression).**
1. `P'_x`, `Q`, `L'`, `T_c`, `P_T`, `M_x`, `D_x`, `S`, `A` commute with the appropriate group average `R'` or `R`; `A'` and `A^c` are reducing for all of them. Consequently the decomposition `A'=UA^c⊕H_⊥` (`H_⊥=A'∩ker U^*`) is preserved by every operator, and no pure-gauge coordinate occurs in either summand.
2. H2 (Def. 99) on `A'` restricts exactly to `UA^c` and `H_⊥`: `Q` and `T_c` vanish on `H_⊥`, and the fibre form splits `E'_{n'}=U^*E'_{n'}U + E'_{n'}|_{H_⊥}`. No pure-gauge state enters any gauge-invariant quadratic form.
3. The restricted BL and X_avg operators `S_{gi}=Π_{A^c}SΠ_{A^c}`, `A_{gi}=Π_{A^c}AΠ_{A^c}` are the gauge-invariant compressions: full `(BL)` (`||S||≤C_∂n'^3`) implies `(BL_{gi})`, and full `(X_avg)` on coarse mean-zero `L²(μ^c)` implies `(X_avg)` on `A^c_0`. The converse equality of norms is **not** proved by reducing-subspace algebra (see §2.3).
4. The theorem holds verbatim at every level `j` of a gauge-invariant renormalization tower `μ^(0)→μ^(1)→…`, with `U_j,L_j,T_{c,j},…` and `R_j`; the pullbacks `U_j` map `A^(j)` isometrically into `A^(j-1)` and intertwine the coarse conditional expectations.
5. **Parameter ranges:** no threshold in `0≤β_W<∞`, `L` (any finite torus), `n,n'` (any legal cube), group rank/colour or tower level `j`. The only β-dependent input is positivity of the density used for `ker L'={constants}` and `ker A={constants}` on mean-zero spaces (Lemma 3.1 of report), which holds at every finite `β_W≥0`; at `β_W=∞` (flat law) the measure is singular and extra flat/toron kernel appears (see §5).

*Proof.* For `P'_x`: a site-gauge transformation at the fine graph preserves the set of link coordinates with base outside `V'_x`, so left/right Haar multiplication leaves `P'_x` invariant; hence `R'P'_x=P'_xR'`. For `Q`: `c(g·U)=ρ(g)·c(U)` and `ρ` is surjective; invariance of `μ'` and `μ^c` gives `R'Q=QR'` (equivariant conditional expectation). `T_c=UL_cU^*` and `L'` are functions of `P'_x,Q`; `P_T` is conditional expectation onto a coarse link set preserved by `G^V`; hence it commutes with `R`. `M_x,D_x,S,A` are polynomials in these commuting operators. A bounded self-adjoint operator commuting with the orthogonal projection `R'` is block diagonal on `Ran R'⊕ker R'`, so all quadratic forms split. Applying the same argument at each tower level and using `U_j R_j = R_{j-1} U_j` (because `ρ_j` is surjective) gives (4). ∎

### 2.2 Finite-group check (`NUMERICAL`, exact enumeration)

On the 2D `Z_2` gauge torus `4×2→2×1` with `n'=2` and 8 base-link cubes of 8 links each:
- full fine `L²` dimension `2^{16}=65536`; `512` gauge orbits, so `dim A'=512`, `dim A'⊥=65024`;
- block-map equivariance `c(g·U)=ρ(g)c(U)`: `0/20` mismatches on random configurations;
- random full-space vector: `max_x ||R'P'_x-P'_xR'||∞ = 3.47e-17`, `||R'Q-QR'||∞=1.73e-16`;
- for invariant `f` (after `R'`), every `P'_x f` is invariant to `4.51e-17`.

This confirms the exact algebra in a case with a nontrivial cube (`n'=2<M_x=4`, exterior nonempty), including the non-invariant sector.

### 2.3 Quantifier audit and correction to report Thm. 2.1(3) - `PROVED` logical point; `OPEN` repair

report Theorem 2.1(3) asserts `||S||_{L²(μ^c)} = ||S|_{A^c_0}||` and `||A||` similarly. The proof given only uses that `R` commutes with `S,A`, which yields
`||S||_full = max(||S|_{A^c_0}||, ||S|_{A^c_0⊥}||)`, `||A||_full = max(||A|_{A^c_0}||, ||A|_{A^c_0⊥}||)`.
There is no identity `D_x|_{A^c⊥}=0`: `D_x=(I-P_T)M_x(I-P_T)` and `M_x=U^*P'_xU` is the heat-bath innovation kernel, which is not zero on coarse gauge-variant functions in general. Likewise if one extends H2 to all of `L²(μ')`, then on `A'⊥` one has `Q=0`, `T_c=0`, `P=I`, so the extension would require the additional inequality `L' ≥ (1/C_A)I` on `A'⊥`; nothing in the definitions implies it. What is needed for gauge-invariant H2 is only the restriction to `A'` (on which H2 is defined) and the restricted coarse inequality on `A^c_0`; these are `PROVED`. We do not use the full-space norm equality anywhere in this report. Repairing the equality would require proving `S|_{A^c⊥}` is uniformly smaller than `S|_{A^c}` (or zero); this is `OPEN` and should not be assumed in scale audits of `(BL)`/`(X_avg)`.

The exact `Z_2` toy above is too small to test this point (`T(x)` is all coarse links for every cube, so `D_x=0`); we flag it as an algebraic proof gap rather than a counterexample.

---

## 3. Kernel decomposition across L and tower levels

### 3.1 Linearised kernels - `PROVED`

On a `d`-dimensional torus `Λ_M`, `M=2L`, per colour:
`ker d_1 = im d_0 ⊕ H^1`, `dim im d_0=M^d-1`, `dim H^1=d` (harmonic torons). The straight-path tangent map `B` is surjective (`rank B=dL^d`), `B d_0=d_0^c ρ` with `ρ` surjective, so `rank(B|im d_0)=L^d-1`. Hence
`dim ker B = d(M^d-L^d) = (M^d-L^d)_gauge + (d-1)(M^d-L^d)_physical`.
For `SU(2)` (three colours) in 4D:
`ker B = 12(M^4-L^4) = 3(M^4-L^4)_gauge + 9(M^4-L^4)_physical = 45L^4 + 135L^4` (for `M=2L`).
The physical fraction of `ker B` is `(d-1)/d=3/4` for every `L`, independent of `L`; the gauge fraction is `1/4`. Constant-link torons map to `B A = 2A` and are injective; they are never in `ker B`. The `12=3×4` harmonic tangent modes are physical and untouched by gauge projection.

### 3.2 Exact GF(2) ranks for L=2,3,4 and a two-level tower (`NUMERICAL` exact integers)

| `M→L` | `V` | `E` | `rank d_0` | `rank curl` | `rank B` | `rank(Bd_0)` | `ker curl` | `ker B` | gauge | physical |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `4→2` | 256 | 1024 | 255 | 765 | 64 | 15 | 259=255+4 | 960 | 240 | 720 |
| `6→3` | 1296 | 5184 | 1295 | 3885 | 324 | 80 | 1299=1295+4 | 4860 | 1215 | 3645 |
| `8→4` | 4096 | 16384 | 4095 | 12285 | 1024 | 255 | 4099=4095+4 | 15360 | 3840 | 11520 |

All equal the formulas `d(M^d-L^d)`, `M^d-L^d`, `(d-1)(M^d-L^d)`, `ker curl=(M^d-1)+4`, and `physical=135L^4` (`720=135·16`, `3645=135·81`, `11520=135·256`).

**Two-level 4D tower `M=8→4→2`.** Composite straight-path map over four fine links: `rank B_comp=64=L^4`, `rank(B_comp d_0)=15`, `ker(B_comp)=16320=16320`; gauge kernel `4095−15=4080=M^4-L^4`, physical `12240=3(M^4-L^4)=135·2^4`. Level decomposition: level 0 (`8→4`) gauge/physical `(3840,11520)`, level 1 (`4→2`) `(240,720)`; sums `(4080,12240)` match the composite exactly. Thus the physical fibre kernel telescopes across tower levels:
`⊕_{i=0}^{j-1} ker_phys(B_i)` has dimension `Σ_i 9(M_i^4-M_{i+1}^4)=9(M_0^4-M_j^4)`, while the pure-gauge kernel dimensions sum to `3(M_0^4-M_j^4)`.

For finite `β_W` (and `β_W=0`), Lemma 3.1 of report gives `ker L'|A'_0={0}` and `ker A|A^c_0={0}`; the failure of uniform H2/BL is therefore a **small-eigenvalue/uniformity** phenomenon, not an exact null mode. Gauge projection removes only the pure-gauge part of the linearised kernel and leaves the growing physical fibre sector intact.

---

## 4. Physical low-K covariance across tower depth, volume and mass (`NUMERICAL` free-Maxwell benchmark)

### 4.1 Iterated covariance formula

With `j` straight-path block steps on a final coarse torus `Λ_L` (`M=2^j L` fine links per direction), the coarse covariance at final momentum `K` is
`C_c^{(j)}(K)=b^{-4}Σ_{n∈{0,…,b-1}^4} M^{(j)}(k_n) C_f(k_n) M^{(j)}(k_n)^*`, `b=2^j`, `k_n=(K+2πn)/b`, `M^{(j)}_μ(k)=Π_{r=0}^{j-1}(1+e^{i2^r k_μ}) = (1-e^{i b k_μ})/(1-e^{i k_μ})` (`j=1` is the report formula; `M` identity gives a useful exact check). The gauge-invariant projected covariance is `C_c^{tr}=B_c(K)^*C_c B_c`, `B_c` an orthonormal basis of `ker s(K)^*`; we report `λ_min(C_c^{tr})` at `K=(2π/L)e_1`. The code validates the optimized axis sum against the direct `16^j`-alias sum (max difference `<1e-14`, `j=1,2`, `m²=0,1`).

### 4.2 Tower depth: universal leading coefficient plus growing raw alias excess

`λ_min(C_c^{tr})/L²` at `K=(2π/L)e_1`, massless `m²=0`:

| `L` | `j=0 (b=1)` | `j=1 (2)` | `j=2 (4)` | `j=3 (8)` | `j=4 (16)` | `j=5 (32)` |
|---:|---:|---:|---:|---:|---:|---:|
| 8 | 0.02667354 | 0.03035943 | 0.03778191 | 0.05345988 | 0.08502793 | 0.14820513 |
| 16 | 0.02565834 | 0.02659042 | 0.02843845 | 0.03235634 | 0.04024808 | - |
| 32 | 0.02541183 | 0.02564556 | 0.02610706 | 0.02708642 | 0.02905934 | - |

Writing `λ_min/L² = 1/(4π²)+c(b)/L²+o(L^{-2})`, `c(b)` is independent of `L` at fixed `b`:

| `b=2^j` | 1 | 2 | 4 | 8 | 16 | 32 |
|---:|---:|---:|---:|---:|---:|---:|
| `c(b)` (from L=8; L=16 agrees to <0.03) | 3.394 | 12.707 | 31.461 | 71.073 | 150.833 | 310.458 |
| `c(b)/b` | 3.394 | 6.353 | 7.865 | 8.884 | 9.427 | 9.702 |

Readings:
- For any **fixed** tower level `j`, `L→∞` recovers the same continuum coefficient `1/(4π²)`; the excess is a finite-lattice artifact `c(b)/L²` at fixed `b`.
- But at **fixed final torus `L`**, increasing tower depth `j` makes the raw product-field covariance grow: `c(b)/b` approaches `≈10` (`3.39,6.35,7.87,8.88,9.43,9.70` for `j=0..5`), i.e. `c(b)≈10·2^j`. This is the Gaussian/linearised signature of the straight-path composite link being a bare Wilson line of fixed physical length with `b` segments: its product-field covariance carries a UV/perimeter alias excess proportional to `b` (the iterative `M_μ(k)=s(K)_μ/s(k)_μ` identity shows the high-momentum aliases are not suppressed by the straight-path map). It is a statement about the raw product field, not about compact Wilson loops (whose endpoints cancel); any H2/BL proof that directly bounds coarse covariance or uses the coarse field without field-strength renormalization must either subtract/renormalize this `O(b)` excess or work with closed gauge-invariant loops. Actual Wilson dynamics on compact links is `OPEN`.

### 4.3 Genuine mass threshold

Putting a genuine mass `m²` in the fine covariance denominator (not merely deleting `K=0`), for `j=1`:

| `L` | `m²=0` | `0.001` | `0.01` | `0.1` | `1` |
|---:|---:|---:|---:|---:|---:|
| 8 | 1.9430 | 1.9322 | 1.8412 | 1.2862 | 0.4689 |
| 16 | 6.8071 | 6.6421 | 5.4633 | 2.1018 | 0.4931 |
| 32 | 26.2611 | 23.8191 | 13.0366 | 2.5765 | 0.5001 |
| 64 | 104.0758 | 73.6354 | 20.4480 | 2.7373 | 0.5020 |

- `m²=0`: `λ_min≈L²/(4π²)` grows for all `L` - the physical transverse/coexact critical mode (`QUOTE` report `C_A^{min}(K_L)=29/(24π² C_n)L²+o(L²)`).
- `m²>0`: for one block (`j=1`) the operator inequality `C_f(q)≤(n²+m²)^{-1}I≤m^{-2}I` and `|M_μ|≤2` give `C_c^{tr}≤4m^{-2}I` uniformly in `L` (`PROVED` for the Gaussian toy). Numerically, `λ_min` stops growing when `m L/2π≳1` (`m²=0.1`: `m L/(2π)=0.403,0.805,1.611,3.221` for `L=8,16,32,64`, `λ_min` plateaus `≈2.7`; `m²=1`: plateaus `≈0.502`). Crossover scale is `L≈2π/m`.
- However, the tower raw alias excess persists even with mass: at `L=8,16`, `m²=10`, `λ_min(j=1,2,3)=0.131,0.256,0.512` and `λ_min/b≈0.0641`; at `m²=1`, `λ_min=0.469,0.695,1.364` (`λ_min/b≈0.171` for `j≥2`). A nonzero mass cuts the IR `L²` growth at fixed `j` but not the `O(b/m²)` UV alias growth in tower depth.

**Uniformity threshold:** massless Gaussian (and hence the free-Maxwell benchmark) has no `L`-uniform projected bound; a positive physical mass `m>0` restores `L`-uniformity for fixed tower depth, with crossover `m L~2π`. For actual 4D Wilson the corresponding requirement is precisely a uniform physical mass gap; our Gaussian scaling identifies the threshold but does not prove it for Wilson (`OPEN`).

---

## 5. Physical flat torons and twisted-background covariance

### 5.1 Flat toron sector at all L, β and levels - `PROVED` algebra; `QUOTE`

A flat `SU(2)` connection on `T^4` is a commuting quadruple; up to conjugation it is diagonal, `U_{x,μ}=exp(iθ_μτ_3)`, with physical holonomy angles `α_μ=Mθ_μ mod 2π` (fundamental), `M` the fine torus side. The moduli are `(U(1)^4)/Z_2` with `4` continuous directions and `16` central orbifold points `α_μ∈{0,π}` (adjoint holonomy trivial). Every plaquette is `I`, Wilson action is zero, and the Wilson density gives positive weight to a neighbourhood of every toron at every finite `β_W`; flat-law gauge-invariant observables are generated by Polyakov loops `Tr W_μ = 2cos α_μ`.

Under the straight-path block map, a fine constant link `e^{iθ_fτ_3}` (`θ_f=α/(2L)`) maps to `e^{2iθ_fτ_3}=e^{iα/Lτ_3}`; the coarse torus side is `L`, and the coarse holonomy is `L·(α/L)=α`. Thus `c` **preserves `α` identically at every tower level**; `M=8→4→2` Polyakov traces agree to `5.55e-16` (`checks.log` §4a). On the pure flat law, the coarse data determines all fine gauge-invariant holonomy content (`Q=I`, `P=0`; `QUOTE` v7 Prop. 132(iii) via `H2_REDTEAM` §3.3, an earlier working report §3.4); flat torons are benign for H2 on the flat law. They are retained by gauge projection at every level (`12` linearised harmonic modes, never in `ker B`, §3), and at finite `β_W` they are exactly the constant-mode toron sector analysed in `TORON_QUANTUM` (report) and `TORON_POTENTIAL` (report).

### 5.2 Twisted-background charged covariance - `PROVED` algebra; `NUMERICAL`

Around a toron of holonomy `α`, the adjoint fluctuates as a neutral Cartan colour (zero twist) and two charged colours. For a charged colour with sign `±`:
`C_f^{±}(q)=P(q)/|s(q)|²`, fine covariant momentum `q_f=k_ν±α/L` (`k_ν=(K+2πν)/2`, `L` coarse side, fine `2L`), coarse block multiplier `M_μ(q_f)=1+e^{iq_{f,μ}}`, coarse adjoint covariant momentum `q_c=K±2α/L`, and projection onto `ker s(q_c)^*`. At `α=0` this reduces exactly to the neutral free benchmark (max difference `0.00`). Numerical `λ_min(C_c^{tr,charged})/L²` at `K=(2π/L)e_1` (`sign +, sign -`):

| `L` | `α=0` | generic `α=(0.17,-0.31,0.22,0.43)` | `α=(π,π,π,π)` |
|---:|---|---|---|
| 8 | (0.030359, 0.030359) | (0.027091, 0.032242) | (0.007726, 0.012738) |
| 16 | (0.026590, 0.026590) | (0.023376, 0.028535) | (0.004718, 0.009555) |
| 32 | (0.025646, 0.025646) | (0.022443, 0.027604) | (0.003899, 0.008724) |
| 64 | (0.025409, 0.025409) | (0.022210, 0.027371) | (0.003689, 0.008514) |

Every fixed `α` tested has a positive `L²` coefficient; generic `α` converges to `(0.02214,0.02730)`, `α=π` to `(0.00362,0.00845)` (rows `L=128,256` in `checks.log` §4b; `L=64` shown above). Thus **all three adjoint colours retain a critical `L²` covariance at every toron**, not just the zero-toron free benchmark.

Averaging the charged projected covariance uniformly over the Weyl chamber `α∈[0,π]⁴` and both signs (deterministic midpoint grids):

| N | `L=8` | `L=16` | `L=32` | `L=64` |
|---:|---:|---:|---:|---:|
| 4 | 0.022139 ± 0.001050 | 0.018863 ± 0.001049 | 0.018018 ± 0.001049 | 0.017805 ± 0.001049 |
| 5 | - | 0.018883 ± 0.000721 | 0.018038 ± 0.000721 | - |

(`±` is the standard error of the grid mean.) The toron-averaged charged coefficient converges to `≈0.0178±0.001`, still positive; the neutral colour is independent of `α` with `λ_min/L²→0.02533`. Toron moduli integration therefore does not cancel the physical critical mode. This is a free-Maxwell/twisted-Gaussian computation, not a Wilson mass calculation; the actual Wilson toron fluctuation determinant/effective potential remains `OPEN` (`TORON_QUANTUM` §5, an earlier working report).

---

## 6. What gauge projection cannot do; low-momentum thresholds

1. **Gauge-invariant lift obstruction (`PROVED`, all levels).** Let `(X_f,μ_f)` be any scalar fine/coarse Gaussian block model with equivariant block map failing `(BL)` at `Θ((n')^4)` or having `(X_avg)` `p=1` sharpness `ε_X≥d/n'+o(1/n')` (`QUOTE` `BL_BOUND`, `XAVG_RP`). Tensor with an independent gauge theory `(G^{E'},μ_W)` acting only on gauge links: `μ'=μ_W⊗μ_f` is gauge invariant, `c=(c_g,c_f)` equivariant, and every scalar function lies in `A'`; hence `S,A` contain the scalar operators as an invariant direct summand (`COUNTEREXAMPLE` to any gauge-invariance-only rescue). Repeating this tensor at every level of a scalar tower gives a gauge-invariant tower with the same failure at every level. Only Wilson-specific fine-link locality/curvature coupling can exclude this.
2. **Physical low-momentum no-go and threshold (`QUOTE` report; `NUMERICAL`).** In 4D gauge-invariant straight-path massless Maxwell, fixed cube size `n`:
`C_A^{min}(K_L)=29/(24π²C_n)\,L²+o(L²)`, `K_L=(2π/L)e_1`, with `C_n>0` for every `n` (`PROVED` leading asymptotic, report §3.1; `C_n` known exactly numerically at `n=2`, `C_2=0.15498105`). Thus any uniform bound `C_A≤C_A^0` forces
`L ≤ L_max(C_A^0)=sqrt(24π² C_n C_A^0/29)`: `C_A^0=48,100,500,1000` give `L_max=7.80,11.25,25.16,35.58` at `n=2`. Our covariance computation shows this mode survives gauge projection at every tower level (`λ_min/L²→1/(4π²)` at fixed `j`), so gauge projection cannot produce an `L`-uniform `C_A`; only a genuine mass/nonperturbative gap can cut it off (§4.3).
3. **No removal of the physical fibre kernel.** After gauge projection, the linearised fibre kernel `135L^4` (`ker_phys(B)`), the `12` harmonic torons, the compact holonomy/Polyakov sector, and the twisted charged covariance all remain. Gauge compression gives no estimate on `λ_⊥`, `PL'U`, `S(α)`, `(BL_{gi})` or the fibre/toron response.

---

## 7. Uniformity-threshold summary across all parameters

| Object / statement | n, n' | L | β_W | Tower level j | Threshold / uniformity verdict |
|---|---|---|---|---|---|
| Commutation / reducing compression | any legal | any finite | any `0≤β<∞` | any `j` | **Exact**, no threshold; `PROVED` (+ Z2 toy) |
| H2 on `A'` (Def. 99) | any legal | any finite | any `0≤β<∞` | any `j` | Lossless on its domain; restricted coarse forms sufficient |
| Full-space BL/X_avg norm = compressed `S_{gi},A_{gi}` | - | - | - | - | **Not proved**; reducing only gives block diagonal; use restricted forms (`OPEN`) |
| `ker curl` = gauge + torons | any | any | - | any | dims `3(M^4-1)+12`; exact all L |
| `ker B` gauge/physical | any | any | - | any | `3(M^4-L^4)` gauge `+9(M^4-L^4)` physical; physical fraction `3/4`; exact GF(2) L=2,3,4 |
| Finite-β null modes of `L',A` | any legal | any finite | finite (incl. 0) | any | `ker={constants}` on mean-zero; `PROVED` |
| Gaussian projected low-K covariance | all n (independent) | `L→∞` | `m=0`: grows `L²/(4π²)`; `m>0`: saturates | fixed `j`: `1/(4π²)` leading; raw excess `≈10b/L²` | mass crossover `L≈2π/m`; tower raw excess `∝2^j` |
| Toron holonomy `α` | - | any | all finite | all `j` | Preserved identically; `Q=I` on flat sector; 12 modes retained |
| Twisted charged covariance | - | `L→∞` | Gaussian `m=0` | fixed `j` | Positive `L²` coefficient for every tested `α`; avg `≈0.0178` |
| Actual Wilson H2/BL/X_avg, gap, toron potential | any legal | any | all `β>0` | any | **OPEN**; no top-tier/a breakthrough |

---

## 8. Connections to openings and next steps

- **Opening 23 / report (seed):** we confirm and scale the exact compression/kernel/toron decomposition, correct the full-vs-restricted BL/X_avg norm quantifier (§2.3), and push covariance/torons to all tower levels, volumes, masses and toron moduli.
- **Opening 23 P2 / O4 toron-spectrum openings:** flat torons are physical, all 12 harmonic modes survive projection, and the twisted charged covariance is critical (`L²`) around every toron; any toron-sector truncation that drops charged colours or averages over `α` misses a physical critical mode. The actual Wilson toron effective potential/oscillation (`TORON_QUANTUM` report: fails `(B°)` for `β≥0.21` in the constant-mode model; `TORON_POTENTIAL` report: one-loop `Ω_{1ℓ}=2.066` vs thresholds `9.84-12.09`) remains `OPEN`.
- **H2 openings O9/O14/O15:** gauge projection is already exact; the missing H2 inputs are the physical fibre Schur data `λ_⊥`, `PL'U`, `S(α)` and a genuine mass gap cutting the `L²` transverse covariance. The `L_max(C_A)` threshold gives the explicit volume limit any uniform `C_A` must satisfy in the Gaussian core.
- **BL/X_avg openings O10/O17/O18:** use the restricted operators `S_{gi},A_{gi}`; the unresolved Wilson inputs remain `(UFD)_ξ,(LSF),(WLE)_ξ` / `(D2-op),(GΣ)` (report §4.3); our lift obstruction shows gauge invariance or positivity alone cannot supply them. The `O(b)` straight-path tower excess reinforces that coarse-field covariance bounds must be reformulated with closed loops/renormalization.
- **Low-dimensional/testbed openings O8:** exact 2D `Z_2` toy and the `d=2,3,4` codim-2 scaling (`LOWDIM_SCALING`) are consistent with the 4D compression; no lower-dimensional escape from the physical low-K mode or mass threshold is found.

---

## 9. Checks, files and limitations

- `checks.py` - pure Python 3 stdlib, deterministic; run `python3 checks.py > checks.log` (~16 s). Sections:
  1. exact 2D `Z_2` gauge `4×2→2×1` compression toy (65536 configs, 512 orbits, 8 cubes; equivariance and commutators);
  2. exact GF(2) ranks `M→L=4→2,6→3,8→4` and two-level `8→4→2`;
  3. free-Maxwell iterated covariance (`fast axis` validated against direct alias sum), tower-depth/mass tables, massive tower;
  4. flat-toron holonomy check (`M=8→4→2`), twisted-background charged covariance fixed-`α` and grid-averaged tables;
  5. report `L_max(C_A)` table.
- `checks.log` - captured output; final line `ALL report CHECKS COMPLETED`.
- **Limitations:** all floating-point results are double precision, not interval-certified; the fast axis covariance uses the exact product identity and was validated at `j=1,2`; grid toron averages are deterministic quadrature with reported standard errors, not a theorem about the exact Wilson toron weight; `α=π` values are still drifting slowly at `L=64` (L=128,256 also in log, positive). The Gaussian benchmark is not actual SU(2) Wilson; the compact gauge dynamics, mass gap, toron effective potential, and uniform Wilson `(H2)/(BL)/(X_avg)` remain `OPEN`. Shared inputs were read-only; no public repo files were edited.

---

## 10. Final status table

| Claim | Label | Where |
|---|---|---|
| All-scale gauge compression (all compact G, L, n, β, tower levels); `A'=UA^c⊕H_⊥` reducing | `PROVED` | Thm 2.1; §2.1 |
| Exact 2D Z2 toy equivariance/commutators (4×2→2×1, n'=2) | `NUMERICAL` (exact enumeration) | §2.2; `checks.log` §1 |
| report full vs restricted BL/X_avg norm equality | `OPEN` / proof gap flagged | §2.3 |
| `ker curl` and `ker B` dimensions; physical fraction 3/4; torons injective; tower telescoping | `PROVED` + exact GF(2) `NUMERICAL` | §3; checks.log §2 |
| Iterated free-Maxwell projected covariance: `1/(4π²)` leading fixed j; raw excess `c(b)≈10b`; massive crossover `L≈2π/m`; `≤4/m²` bound at j=1 | `NUMERICAL` (Gaussian toy); bound `PROVED` | §4; checks.log §3 |
| Flat torons: moduli `(U(1)^4)/Z2`, 16 central points, holonomy preserved all levels, `Q=I` on flat sector | `PROVED` algebra + `QUOTE` | §5.1 |
| Twisted-background charged covariance positive `L²` coefficient for fixed α and toron average `0.0178±0.001` | `NUMERICAL` (Gaussian toy) | §5.2; checks.log §4 |
| Gauge-invariant lift preserves Gaussian BL/X_avg failures at every tower level | `PROVED` + `COUNTEREXAMPLE` (non-Wilson) | §6.1 |
| report `C_A^min~L²`, `L_max(C_A)` table | `QUOTE`/`PROVED` report; table computed | §6.2; checks.log §5 |
| Actual 4D SU(2) Wilson H2/BL/X_avg/gap/toron potential | `OPEN`; no breakthrough claim is made | throughout |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
