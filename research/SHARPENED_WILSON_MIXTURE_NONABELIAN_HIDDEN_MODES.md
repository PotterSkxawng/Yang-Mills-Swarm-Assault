# earlier report - Exact certification for C16-L5: sharpened Wilson-mixture bound and non-abelian SU(2)-embedded hidden-mode counterexample

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact 4D-torus combinatorial sharpening of the Wilson-mixture witness).** On the 4D torus `Λ_L` (`N=L^4` sites, `|E|=4N` links, `|P|=6N` plaquettes) with site-block link neighbourhoods `V_x` of side `n<L` and anchor multiplicity `m=n^3(n+1)`:
     - the uncertain plaquette set `U_x={p: p shares a link with V_x}` has exact size `a_x=6n^2(n+1)^2` for every anchor `x` (hence `|V_x|=4n^3(n+1)`);
     - for any gauge measure and plaquette density `f=|P|^{-1}Σ_p P_p` with `P_p∈[0,R]` (`R>0`), `E_n(f) ≤ (R^2/4) n(n+1)^3/L^4`. For the SU(2) plaquette action density (`R=2`), `E_n(f) ≤ n(n+1)^3/L^4`;
     - for the `1/2`-`1/2` mixture `μ=1/2 μ_0+1/2 μ_∞` of product-Haar links and the flat-connection limit, `Var_μ(f) ≥ 1/4` (exact `Var_μ(f)=1/4+1/(48L^4)`), so `E_n^μ(f)/Var_μ(f) ≤ 4 n(n+1)^3/L^4`, with refined exact bound `48 n(n+1)^3/(12L^4+1)`. This strictly improves the earlier report bound `128(n/L)^4` for every `n≥1`, by the exact factor `32 n^3/(n+1)^3 → 32`. On the UV-wing sequence `L_k=2^{3k/2}`, `n_k=2^{k+1}` (`n_0=2`), the new bound is the exact rational `(2^{k+1}+1)^3/2^{5k-3}` versus the old `2^{11-2k}`; at `k=12` this is `8193^3/2^57 = 549957165057/144115188075855872 ≈ 3.816094×10^{-6}` versus `1/8192 ≈ 1.220703×10^{-4}` (ratio `31.988284…`).
  2. **`COUNTEREXAMPLE` (non-abelian SU(2)-embedded hidden-mode Wilson-loop observable; model class only) + `PROVED` exact identities.** For two disjoint Wilson loops `C_1,C_2` separated so that no cube `V_x` of side `n` meets links of both, impose the gauge-invariant constraint `tr W_{C_1}=tr W_{C_2}` on the product-Haar (or finite-subgroup uniform) lattice-gauge links. Then `f=ReTr W_{C_1}` is a bounded gauge-invariant Wilson-loop observable with `E_n(f)=0` (hence `λ_n=0`) while `Var(f)` is strictly positive and exact rational: `4/5` for SU(2) Haar trace-equality, `1` for matrix equality `W_{C_1}=W_{C_2}`, `4/19` for `Q_8⊂SU(2)` and `68/83` for the binary tetrahedral group `2T⊂SU(2)` under trace equality (matrix equality gives `1` for both). Exhaustive 2D `Q_8` loop-link enumeration (`2432/4096` constrained configurations) gives exactly `E_1=0`, `Var=4/19`; the unconstrained control gives `E_1=Var=1`, ratio `1`. This extends earlier report Theorem C1 from abelian U(1) to the non-abelian SU(2)-embedded finite-subgroup class and to the scalar trace-equality constraint.
  3. **Scope / audit.** These are certified model-class results: a Wilson-mixture witness and an abstract constrained non-abelian lattice-gauge hidden-mode testbed. Neither is a pure finite-`β` 4D SU(2) Wilson Gibbs measure. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`; no pure-Wilson barrier is contradicted (`a/b→0` for the mixture; the constrained law is singular/hidden-label).
- **Scope:** Wilson-mixture class (`C16-L5`, `C16-L1` model class) and abstract finite-subgroup/SU(2)-Haar constrained lattice-gauge testbeds (`C16-L5` hidden modes). Not actual 4D SU(2) Wilson.
- **Constants:** `a_x=6n^2(n+1)^2`; `m=n^3(n+1)`; `|V_x|=4n^3(n+1)`; `E_n ≤ n(n+1)^3/L^4` (SU(2), `R=2`); `E_n/Var ≤ 4n(n+1)^3/L^4`; refined `48n(n+1)^3/(12L^4+1)`; `Var_mix=1/4+1/(48L^4)`; UV-wing new `(2^{k+1}+1)^3/2^{5k-3}` vs old `2^{11-2k}`; hidden-mode variances `4/5, 1, 4/19, 68/83`; unconstrained 2D `Q_8` control `E_1=Var=1`.
- **Files:** `the working archive/earlier report/CLAIM.md`, `REPORT.md`, `checks.py` → `checks.log` (`SUMMARY: PASS=165 FAIL=0`), `tables.json`.
- **One-line public summary:** Exact 4D-torus plaquette counting sharpens the gauge-invariant Wilson-mixture covariance witness to `E_n/Var ≤ 4n(n+1)^3/L^4` (over 31× below the previous constant), and exact enumeration of finite SU(2) subgroups and Weyl integrals shows the hidden-mode Wilson-loop counterexample survives non-abelian trace constraints with exact variances `4/5`, `4/19`, `68/83`.
- **Opening exploited:** earlier report §1 uncertain-plaquette bound `a_x ≤ 2(d-1)|V_x|` left a loose factor in the 4D Wilson-mixture constant `128(n/L)^4`; earlier report Theorem C1 left open whether non-abelian holonomy non-commutativity breaks the U(1) Wilson-loop hidden mode.
- **Ledger item moved:** `C16-L5` primary (Wilson-mixture witness constant sharpened with exact combinatorial certificate; hidden modes extended from U(1) to non-abelian SU(2)/`Q_8`/`2T` trace-constrained Wilson loops with exact rational variances); relays `C16-L1` model-class covariance witness (`E_n/Var→0`). Actual-Wilson leads unchanged `OPEN`.

---

## 1. Setting and normalization

Use the earlier report/earlier report normalization. `Λ_L=(Z/LZ)^4`, `N=L^4` sites, `|E|=4N` links, `|P|=6N` position-labelled plaquettes. For `1≤n<L` and anchor `x∈Λ_L`, let `B_x=x+{0,…,n-1}^4` and let `V_x` be the set of links with at least one endpoint in `B_x`. For a gauge-invariant observable `f` (hence a function of plaquette variables and holonomies),
```
E_n^μ(f) := m^{-1} Σ_{x∈Λ_L} E_μ[ Var_μ(f | F_{V_x^c}) ],
```
where `m` is the number of anchors `x` whose `V_x` contains a given link (computed below as `m=n^3(n+1)`). This is the earlier report normalization used in earlier report: `m=n^{d-1}(n+1)` with `d=4`. For `n=1`, `m=2` in 2D and `m=2` in 4D (`n^3(n+1)=2`). The earlier report general bound is `E_n(f) ≤ 8R^2(n/L)^4` for the plaquette density, and for `R=2`, `α=1/2`, `Δm=1` its 4D SU(2) Wilson-mixture corollary is `E_n/Var ≤ 128(n/L)^4` (`=128 n^4/L^4`).

## 2. Exact 4D torus combinatorics and the sharpened bound (`PROVED`)

### 2.1 Lemma (anchor multiplicity and uncertain plaquettes)

**Lemma 2.1 (`PROVED`).** For every `L≥3` and `1≤n<L`:
1. Every link of `Λ_L` lies in exactly `m=n^3(n+1)` of the blocks `V_x`, and `|V_x|=4n^3(n+1)` for every `x`.
2. The number of plaquettes sharing at least one link with `V_x` is exactly `a_x=6n^2(n+1)^2`, independent of `x`.

*Proof.* (1) Fix the link `e=(u,u+e_i)`. An anchor `x` has `e∈V_x` iff `B_x` contains `u` or `u+e_i`. There are `n^4` anchors `x` with `u∈B_x`, and `n^4` with `u+e_i∈B_x`; the intersection consists of boxes containing both endpoints of a unit edge, so the anchor coordinate `i` lies in the intersection of two length-`n` intervals shifted by 1 (`n-1` choices) and the other three coordinates have `n` choices each: `n^3(n-1)` anchors. Hence `m=2n^4-n^3(n-1)=n^3(n+1)`. Double counting incidences `(x,e)` with `e∈V_x` gives `Σ_x|V_x|=m|E|=n^3(n+1)·4N`; translation invariance makes `|V_x|` independent of `x`, so `|V_x|=4n^3(n+1)`.

(2) A plaquette in the coordinate plane `(i,j)` shares a link with `V_x` iff it has a vertex in `B_x` (a link in `V_x` has an endpoint in `B_x`; conversely a plaquette with a vertex in `B_x` has both its edges at that vertex in `V_x`). Fix the plane `(i,j)` and the two complementary coordinates `(k,l)`. The plaquette's fixed coordinates `(x_k,x_l)` must lie in the `n×n` box (`n²` choices). In the `(i,j)` plane, the position-labelled unit plaquette with base `a` has vertices `{a,a+e_i,a+e_j,a+e_i+e_j}`; it meets the `n×n` box iff `a_i∈{-1,0,…,n-1}` and `a_j∈{-1,0,…,n-1}`, giving `(n+1)²` bases (`n<L` makes these residues distinct: `n+1≤L`). Thus each plane contributes `n²(n+1)²`, and the six coordinate planes are disjoint labelled plaquette classes: `a_x=6n²(n+1)²`. ∎

**Certified enumeration (`checks.py` S0).** The closed forms were checked against explicit 4D-torus enumeration for all 20 pairs `(L,n)` with `L=3,4,5,6,7`, `1≤n<L`: plaquette count `6L^4`, distinct vertex sets, `a_x`, `|V_x|`, `m` all match exactly. All-anchor scans for `(L,n)=(3,1),(3,2),(4,1),(4,2)` give a single `a_x` value equal to `6n²(n+1)²` at every anchor. The symbolic identity `(N/m)(R²/4)(a_x/(6N))² = (R²/4)n(n+1)³/L^4` was checked exactly for `(n,L)=(1,5),(2,7),(3,8),(5,11)`.

### 2.2 Theorem (sharpened plaquette-density bound)

**Theorem 2.2 (`PROVED`).** In the setting above, for any gauge measure `μ` and `f=|P|^{-1}Σ_p P_p` with each `P_p` ranging in an interval `[0,R]` (or any interval of length `R`),
```
E_n^μ(f) ≤ (R²/4) · n(n+1)³ / L⁴.
```
*Proof.* Fix `x`. Given the links outside `V_x`, every plaquette not in `U_x` has all its boundary links outside `V_x`, hence is determined. The sum `S_x=Σ_{p∈U_x}P_p` is measurable with respect to the inside links and takes values in an interval of length `R a_x`; by Popoviciu's inequality its conditional variance is at most `(R a_x)²/4` for every fibre. Therefore
```
Var_μ(f | F_{V_x^c}) = |P|^{-2} Var_μ(S_x | F_{V_x^c}) ≤ |P|^{-2}(R a_x)²/4
```
pointwise, so
```
E_n(f) = m^{-1} Σ_x E Var(f|F_{V_x^c})
       ≤ m^{-1} N · (R²/4) · (6n²(n+1)² / (6N))²
       = (R²/4) · [N/(n³(n+1))] · n⁴(n+1)⁴/N²
       = (R²/4) n(n+1)³/L⁴. ∎
```
For `R=2` this reads `E_n(f) ≤ n(n+1)³/L⁴`. This is strictly smaller than earlier report's `8R²(n/L)^4 = 32n⁴/L⁴` for every `n≥1`; the gain comes from replacing the union bound `a_x ≤ 2(d-1)|V_x|=24n³(n+1)` by the exact `a_x=6n²(n+1)²` (and exact `a_x/|P|` in place of `4m/N`).

### 2.3 Corollary (Wilson-mixture witness constant)

**Corollary 2.3 (`PROVED`).** Let `μ_0` be the product-Haar link measure (`β=0` Wilson measure on the torus), `μ_∞` the flat-connection limit, and `μ=1/2 μ_0+1/2 μ_∞`. Let `f=|P|^{-1}Σ_p P_p` with `P_p=1-(1/2)ReTr U_p∈[0,2]` (`R=2`). Then `m_0=E_{μ_0} f=1`, `m_∞=E_{μ_∞} f=0`, `Δm=1`, and
```
Var_μ(f) = 1/2 Var_0(f) + 1/4 ≥ 1/4,
E_n^μ(f)/Var_μ(f) ≤ 4 n(n+1)³ / L⁴.
```
Moreover `Var_0(f)=1/(4|P|)=1/(24L⁴)` exactly, so `Var_μ(f)=1/4+1/(48L⁴)` and
```
E_n^μ(f)/Var_μ(f) ≤ 48 n(n+1)³ / (12L⁴+1).
```
*Proof.* The first bound is Theorem 2.2 with `R=2`, `E_n≤n(n+1)³/L⁴`, divided by `Var≥1/4`. For the exact variance, under `μ_0` the links are iid Haar, `E_0 P_p=1`, and `P_p=1-(1/2)χ(U_p)` with `χ=ReTr` the fundamental character. By SU(2) character orthogonality `E_0[χ(U_p)²]=1`; for distinct plaquettes `p≠q` they share at most one link in 4D, and averaging over a link belonging only to `p` (or belonging to neither) gives `E_0[χ(U_p)χ(U_q)]=0` (for a shared link each plaquette has a unique other Haar link). Hence `Var_0(f)=(1/4)|P|^{-2}Σ_p Eχ(U_p)²=1/(4|P|)=1/(24L⁴)`. Then `Var_μ = 1/2 Var_0 + 1/4` and dividing `n(n+1)³/L⁴` by `1/4+1/(48L⁴)` gives `48n(n+1)³/(12L⁴+1)`. ∎

**UV-wing exact table (`checks.py` S1; `tables.json`).** On `L_k=2^{3k/2}`, `n_k=2^{k+1}` (`n_0=2`):
- new bound `4n_k(n_k+1)³/L_k⁴ = (2^{k+1}+1)³/2^{5k-3}`;
- earlier report bound `128n_k⁴/L_k⁴ = 2^{11-2k}`;
- exact improvement ratio `old/new = 2^{3k+8}/(2^{k+1}+1)³`.

| `k` | `n_k` | `L_k` | old `128(n/L)^4` | new `4n(n+1)^3/L^4` | exact `old/new` |
|---:|---:|---:|---|---|---:|
| 12 | 8192 | 262144 | `1/8192 ≈ 1.220703e-4` | `549957165057/144115188075855872 ≈ 3.816094e-6` | `31.988284…` |
| 14 | 32768 | 2097152 | `1/131072 ≈ 7.629395e-6` | `35187593412609/147573952589676412928 ≈ 2.384404e-7` | `31.997070…` |
| 16 | 131072 | 16777216 | `1/2097152 ≈ 4.768372e-7` | `2251851353686017/151115727451828646838272 ≈ 1.490150e-8` | `31.999268…` |
| 18 | 524288 | 134217728 | `1/33554432 ≈ 2.980232e-8` | `144116012711149569/154742504910672534362390528 ≈ 9.313279e-10` | `31.999817…` |
| 20 | 2097152 | 1073741824 | `1/536870912 ≈ 1.862645e-9` | `9223385231000600577/158456325028528675187087900672 ≈ 5.820774e-11` | `31.999954…` |

The refined bound `48n(n+1)³/(12L⁴+1)` was checked exact for all rows and is strictly below `4n(n+1)³/L⁴`. The strict constant inequality `4n(n+1)³ < 128n⁴` was verified exactly for `1≤n≤199` (it holds for all `n≥1` since `(n+1)³≤8n³`). This is a sharpening of the same mechanism/observable and constant in earlier report; it is not a new witness class.

## 3. Non-abelian SU(2)-embedded hidden modes (`COUNTEREXAMPLE`, model class)

### 3.1 Construction and the hidden-mode lemma

Let links take values in `G=SU(2)` (product Haar) or a finite subgroup `H≤SU(2)` (uniform iid), on the 4D torus `Λ_L`. Let `C_1,C_2` be two disjoint closed oriented loops (e.g. two winding loops in the `e_1` direction at transverse planes `(y,z,w)` separated by torus distance at least `n`) such that no cube `V_x` of side `n` meets links of both. Write `U=W_{C_1}`, `V=W_{C_2}` for their holonomies, and impose the gauge-invariant constraint
```
tr U = tr V          (real traces; tr=ReTr for SU(2)).
```
For finite `H`, this is conditioning the uniform product law on the positive-probability gauge-invariant event `{tr U=tr V}`. For `SU(2)` Haar, impose the trace-equality conditioning as the weak limit of conditioning `{|tr U-tr V|≤ε}` (or, for matrix equality, `||U−V||≤ε`); the trace map has a continuous positive density on `(-2,2)`, so the limiting law of the common trace is well-defined.

**Lemma 3.1 (`PROVED`, hidden mode).** Under the constrained law, `f=ReTr W_{C_1}` is a bounded gauge-invariant loop-product observable satisfying `E_n(f)=0` for every `n` below the loop separation. If in addition `Var(f)>0`, then `λ_n=0` and `E_n(f)/Var(f)=0`.

*Proof.* Fix an anchor `x`. If `V_x∩C_1=∅`, then `W_{C_1}` is a function of links in `V_x^c`, so `f` is measurable with respect to `F_{V_x^c}` and the conditional variance is `0`. If `V_x∩C_1≠∅`, separation gives `V_x∩C_2=∅`, so `W_{C_2}` is `F_{V_x^c}`-measurable; the constraint `tr U=tr V` then makes `f=ReTr U=ReTr V` measurable, so the conditional variance is again `0`. Averaging gives `E_n(f)=0`. If `Var(f)>0`, `f` is a nonconstant bounded gauge-invariant observable with `E_n(f)=0`, so `λ_n=0`. ∎

Gauge invariance: each trace `tr W_C` is invariant under conjugation at its basepoint, hence under lattice gauge transformations; the constraint `tr W_{C_1}=tr W_{C_2}` and `f` are gauge invariant. This was checked exhaustively for `Q_8` on the `2×2` torus (all `8^4=4096` gauge transformations for three link configurations: loop traces and the equality indicator are invariant) and the loop-cube separation was checked exhaustively on the 4D torus for `(L,n)=(3,1)` (81 anchors) and `(L,n)=(6,2)` (1296 anchors), with zero cubes meeting both loops.

### 3.2 Exact SU(2) Haar moments (`checks.py` S2)

The SU(2) Haar law of `x=Re(a)` for `U=(a,b;-\bar b,\bar a)` is the semicircle density `p(x)=(2/π)√(1−x²)` on `[-1,1]`, and `tr U=2x`. Exact rational integrals give `E_Haar[x²]=1/4`, `E_Haar[x⁴]=1/8`, and `E_Haar[(tr U)²]=4E[x²]=1` (character orthogonality). The two constraints on independent `U,V`:

- **Matrix equality `U=V` (`W_{C_1}=W_{C_2}` at a shared basepoint).** The common holonomy is Haar on SU(2). Then `E f=0` by symmetry and `Var(f)=E[(tr U)²]=1`.
- **Trace equality `tr U=tr V`.** The joint density of `(x,y)` is `p(x)p(y)`; conditioning on `x=y` gives density proportional to `p(x)² ∝ (1−x²)` on `[-1,1]`. Hence
  `E[x² | x=y] = ∫ x²(1−x²)dx / ∫(1−x²)dx = (4/15)/(4/3)=1/5`, so `Var(f)=4·(1/5)=4/5`.

Thus `Var(f)=1` (matrix equality) and `4/5` (trace equality), both strictly positive, so Lemma 3.1 gives `E_n(f)=0`, `λ_n=0` in both SU(2) Haar-constrained testbeds.

### 3.3 Finite subgroups `Q_8` and `2T` of SU(2): exact enumeration (`checks.py` S3, S4)

Both groups were represented as unit quaternions with exact `Fraction` coordinates (`Q_8={±1,±i,±j,±k}`, `2T=Q_8 ∪ {1/2(±1±i±j±k)}`), with `tr(q)=2 Re(q)`. Closure, inverses, associativity sample, trace distributions, and character orthogonality `(1/|G|)Σ(tr g)²=1` were verified exactly:
`Q_8`: `tr` values `2:1, -2:1, 0:6`; `2T`: `2:1, -2:1, 0:6, 1:8, -1:8`.

| model / constraint | exact law | `Var(f)` | proof/enumeration |
|---|---|---:|---|
| SU(2) Haar, matrix equality `U=V` | common Haar | `1` | Weyl integral / orthogonality |
| SU(2) Haar, trace equality `tr U=tr V` | diagonal density `∝p(t)²` | `4/5` | exact rational integrals |
| `Q_8`, matrix equality | diagonal uniform | `1` | 8 diagonal pairs |
| `Q_8`, trace equality | uniform on `38/64` equal-trace pairs (`P=19/32`) | `4/19` | exact enumeration, mean `0`, `E f²=4/19` |
| `2T`, matrix equality | diagonal uniform | `1` | 24 diagonal pairs |
| `2T`, trace equality | uniform on `166/576=83/288` equal-trace pairs | `68/83` | exact enumeration, mean `0`, `E f²=68/83` |

All constrained variances are strictly positive; Lemma 3.1 gives `E_n(f)=0`, `λ_n=0`.

**Exact 2D `Q_8` loop-link enumeration (`checks.py` S4).** On the `2×2` torus with four horizontal loop links `h_{00},h_{10},h_{01},h_{11}∈Q_8`, `C_1=h_{00}h_{10}`, `C_2=h_{01}h_{11}`, the trace-equality constraint selects `2432/4096` link configurations. Exhaustive exact `Fraction` averaging gives `E[f]=0`, `Var(f)=4/19`, and conditional variances `[0,0,0,0]` at the four anchors (`E_1=0`, `λ_1=0`). As a negative control, the unconstrained product law gives conditional variances `[1,1,0,0]`, `E_1=1`, `Var=1`, ratio `1>0`: the constraint/label is essential.

## 4. Relation to the ledger, scope, and compatibility

**Ledger status change for `C16-L5` (and relay `C16-L1`).**
- Before: earlier report recorded the Wilson-mixture witness with the coarse constant `128(n/L)^4`; earlier report Theorem C1 recorded a gauge-invariant Wilson-loop hidden mode only in the abelian U(1) testbed with constraint `W_{C_1}=W_{C_2}`.
- After: `C16-L5` gains (i) the exact 4D-torus uncertain-plaquette count `a_x=6n²(n+1)²` and the sharpened Wilson-mixture bound `E_n/Var ≤ 4n(n+1)³/L⁴` (strictly better for every `n≥1`, 32× asymptotically, exact UV-wing values `(2^{k+1}+1)³/2^{5k-3}`), with exact `Var_mix=1/4+1/(48L⁴)` and refined bound; (ii) a non-abelian SU(2)-embedded hidden-mode counterexample for trace-constrained Wilson loops with exact rational variances `4/5` (SU(2) Haar), `4/19` (`Q_8`), `68/83` (`2T`), `1` (matrix equality), and an exhaustive 2D `Q_8` certificate `E_1=0<Var=4/19`. `C16-L1` receives the same model-class covariance-witness sharpening. Actual pure 4D SU(2) Wilson remains `OPEN`.

**Why no barrier is contradicted.** In Corollary 2.3 the density ratio `a/b` of the mixture tends to `0` (earlier report's theorem gives only `λ_n≥a/b`, vacuous here), and the variance is carried by the hidden component label (Haar vs flat) which is nearly determined by every cube complement. In Section 3 the constrained law is singular (or a positive-probability discrete conditioning for finite `H`), not absolutely continuous with respect to product Haar with a uniform positive lower bound; its density ratio degenerates, so earlier report does not apply. Neither construction is a single finite-`β` Gibbs measure: every finite-`β` Wilson measure on a fixed torus has strictly positive density ratio to product Haar and satisfies `λ_n≥a/b>0`. No claim is made about actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`, `(H2)`, mass gap, or the Clay problem.

## 5. Reproducibility and exact checks

Run from `the working archive/earlier report/`:
```
python3 checks.py > checks.log 2>&1; echo $?
```
Exit `0`; `checks.log` ends `SUMMARY: PASS=165 FAIL=0`; `tables.json` is written with exact `Fraction` strings and display-only floats. No floats or Decimal decide any assertion; all decisions are exact integer/`Fraction` comparisons. Sections:
- **S0 (78 checks):** 4D-torus plaquette counts and distinct vertex sets for `L=3..7`; exact `a_x=6n²(n+1)²`, `|V_x|=4n³(n+1)`, `m=n³(n+1)` for all 20 pairs `(L,n)`; all-anchor uniformity for `(3,1),(3,2),(4,1),(4,2)`; symbolic bound identity.
- **S1 (49 checks):** new bound vs earlier report bound for `k=12,14,16,18,20,24`; closed forms `(2^{k+1}+1)³/2^{5k-3}` and `2^{11-2k}`; exact improvement ratio; exact `Var_mix=1/4+1/(48L⁴)`; refined bound `48n(n+1)³/(12L⁴+1)`; strict constant inequality for `n=1..199`; product-Haar variance identity.
- **S2 (8 checks):** SU(2) Weyl density normalization and moments; trace-equality `4/5` and matrix-equality `1`.
- **S3 (18 checks):** `Q_8`, `2T` quaternion closure, inverses, associativity sample, trace distributions, character orthogonality, diagonal/trace-equality conditional variances `4/19`, `68/83`, `1`.
- **S4 (8 checks):** `2×2` `Q_8` constrained count `2432/4096`; gauge invariance under all 4096 transformations; constrained `E_1=0`, `Var=4/19`; unconstrained control `E_1=Var=1`.
- **S5 (4 checks):** 4D torus loop-cube separation geometry `(L,n)=(3,1),(6,2)`.

**Credits and inputs.** earlier report (Wilson-mixture hidden-component bound, normalization, UV-wing sequence and constant `128(n/L)^4`), earlier report (Theorem C1 abelian U(1) Wilson-loop hidden mode), earlier report (bounded-density barrier and `E_n` normalization), earlier report (Haar/Gaussian barriers and UV-wing sequence), report/C16 ledger and report/C16 ledger/directives. No seed code imported; pure Python 3 stdlib `fractions`; no external material copied.

*End of earlier report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
