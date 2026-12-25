# Reflection positivity alone does not repair mass-gap routeI ⇒ mass-gap route: an RP layered non-flat separator with `D = 14L log(|G|/|Z(G)|) > 2/137`

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (finite-group orbit algebra, constrained pure-link class). Let `G` be a finite nonabelian group with trivial/nontrivial centre `z=|Z(G)|`, let `a,b` be a generating pair with `[a,b]≠e`, and let `L≥2`. On the 3-torus `Λ_L^3` let `V0` carry `a` on one direction-1 link through the origin, `b` on one direction-2 link through the origin, and `e` on every other spatial link; let `V_h` replace the direction-3 link `e0` at the origin by `h∈G`. The gauge orbits `O_h=G^{Λ_L^3}·V_h` are pairwise disjoint, have common stabilizer the constant central transformations (`|O_h|=|G|^{L^3}/z`), and `V_h` is non-flat for every `h` (`[a,b]≠e` on a plaquette).
  2. `PROVED` (layered reflection-positive model; constrained pure-link class). Put on the 4-torus `Λ_L^4` the product unnormalized weight `W(U)=∏_{t∈Λ_L^0} 1{U^{(t)}∈O}`, `O=∪_{h∈G}O_h`, with temporal links arbitrary. Its normalized law is a pure-link, gauge-invariant, time-translation-invariant model with independent spatial slices and iid Haar temporal links; hence it is reflection-positive in time with rank-one positive transfer (no temporal plaquettes, `θ_i≡0` in the normalized transfer). Its exact Wall-I defect in the unnormalized-indicator convention of the constrained-class ledger is
     `Z_4(L)=|G|^{L(1-2L^3)} z^{-L}`, `Z_4(2L)=|G|^{2L(1-16L^3)} z^{-2L}`,
     `D=16 log Z_4(L) − log Z_4(2L) = 14 L log(|G|/z)`.
     For every nonabelian `G`, `|G|/z ≥ 4`, so `D ≥ 14L log 4`; at `L=2`, `D ≥ 28 log 4 ≈ 38.816` (`S3: 28 log 6 ≈ 50.166`), vastly above `2/137 ≈ 0.0145985`. For abelian `G`, `z=|G|` and `D=0`.
  3. `PROVED` (locality survives; `(H1)` and `BP_loc`). The layered model satisfies full `BP(n,1)` at every `1≤n≤L` for every real gauge-invariant `f`: `E_n(f)≥Var(f)`, hence coarse `(H1)` with `ϖ0=1`, and `BP_loc(n,1)` with `ε=(n/L)^4`. Proof: condition on temporal links, split `f` orthogonally into temporal-fluctuation part `g=f−E_T[f|U]` (product-Haar ANOVA on temporal links; each temporal link lies in `n^4` 4-cubes) and slice-label part `f̄=E_T[f|U]` (gauge-invariant on the orbit space; labels `h_t` are iid uniform; each fixed defect link lies in `n^4` cubes; ANOVA over nonempty label subsets gives `E_n(f̄)≥Var(f̄)`).
  4. `PROVED` (consistent dyadic pushforward). The side-2 block pushforward maps the normalized layered model at side `2L` onto the normalized layered model at side `L`: coarse spatial links at coarse time `T` read only the even fine slice `2T`, carrying `O_h→O_h` label-preservingly; odd slices and temporal fibre products integrate to Haar. Thus it is a consistent dyadic tower.
  5. `COUNTEREXAMPLE` (constrained pure-link class; kills the "RP alone repairs the bridge" proposal). Since `D>2/137` for every `L≥2` and nonabelian `G`, the model fails `E` while satisfying reflection positivity, rank-one positive transfer, `(H1)`, full `BP(·,1)`, `BP_loc`, and dyadic consistency. Hence `(H1)+BP_loc+RP+dyadic consistency` does NOT imply `E`. Reflection positivity alone is not the missing input behind the non-RP non-flat separator; any repaired Wall-II ⇒ Wall-I proof must use the quantitative split `(H2)_diag`/conditional-budget hypothesis (or an equivalent), not RP alone.
  6. `OPEN`: whether this model (or another RP model) satisfies exact dyadic splits `S(n',n;C_A,C_B)` with uniform constants, i.e. `(H1)+(H2)_diag+BP_loc+RP ⇒ E` is **not** refuted here; actual 4D SU(2) Wilson `E`, `(H1)`, `(H2)_diag`, `BP_loc`, `SC-W*`, `FT-W*`, mass gap, Clay remain `OPEN`.
- **Scope:** exact finite-group constrained pure-link layered class only; singular orbit-supported weight (not a finite-β Wilson Gibbs measure). No actual-Wilson claim.
- **Constants:** `D=14L log(|G|/z)`; `L=2`: `S3 28 log 6=50.1659`, `Q8/D4 28 log 4=38.8162`, `A4 28 log 12=69.5688`, `S4 28 log 24=89.0443`, `2T 28 log 12=69.5688`; `2/137=0.0145985401`; `z(S3)=1`, `z(Q8)=2`, `z(D4)=2`, `z(A4)=1`, `z(S4)=1`, `z(2T)=2`.
- **Files:** `REPORT.md`; `checks.py` → `checks.log` (pure Python 3 stdlib, deterministic, reads no files, **155 PASS / 0 FAIL**, exit 0), including exact rational logarithm bounds, group centres, toy orbit-stabilizer enumeration for `S3`/`Q8`, cube-incidence counts, exact label-sector `E_n/Var` fractions, and corruption tests.
- **One-line public summary.** A reflection-positive layered non-flat finite-group separator satisfies time-reflection positivity, `(H1)`, full `BP(n,1)` and `BP_loc`, yet its exact partition-function defect is `14L log(|G|/|Z(G)|) > 2/137`; reflection positivity alone therefore does not repair the Wall-II ⇒ Wall-I (`E`) bridge.
- **Opening exploited.** The non-reflective non-flat single-defect-link separator and its open attack P1 ("reflection-positive/local-Gibbs bridge with positivity of defect") together with the rank-one/RP layered pure-link architecture.
- **Ledger item moved.** C18-L6 (separator/mass-gap route-II bridge kill/repair): the proposal that time reflection positivity is the extra hypothesis excluding the non-flat separator and forcing `E` is refuted in the constrained pure-link class; the RP bridge is narrowed to `(H1)+(H2)_diag+BP_loc+RP ⇒ E`, which stays `OPEN` (exact split not proved for this model). Actual-Wilson ledger items unchanged (`OPEN`).

**Opening -> result -> ledger change.** Opening: earlier report's `(H1)+(H2)+BP_loc ⇏ E` non-flat separator is non-reflective, and attack P1 proposed that adding time reflection positivity forces `E`. Result: an explicit reflection-positive, rank-one-transfer layered non-flat pure-link model with `(H1)`, full `BP(n,1)`, `BP_loc`, consistent dyadic pushforward, and exact defect `D=14L log(|G|/z)>2/137`. Ledger change: C18-L6 "RP alone repairs mass-gap routeI ⇒ mass-gap route" moves from an open repair hope to a proved class-level `COUNTEREXAMPLE`; the remaining RP bridge requires `(H2)_diag` and is explicitly `OPEN`; actual 4D SU(2) Wilson remains `OPEN`.

---

## 1. Setting and construction

Let `G` be a finite nonabelian group, `z=|Z(G)|`, and fix a generating pair `a,b∈G`. (For `S3` take `a=(12)`, `b=(123)`; for `Q8` take `a=i`, `b=j`; for `D4` the standard rotation/reflection pair; for `A4,S4,2T` any generating pair. Since `G` is nonabelian and `⟨a,b⟩=G`, `[a,b]≠e`.) Let `L≥2`, `Λ_L=(Z/LZ)^3` be the spatial 3-torus with `V=L^3` vertices and `3V` oriented spatial links, and let `Λ_L^4` be the 4-torus with `L` time slices and `L^4` temporal links.

**3D base and defect.** Let `V0` be the spatial connection with `V0(e_1)=a` on one direction-1 link through the spatial origin, `V0(e_2)=b` on one direction-2 link through the origin, and `V0(e)=e_G` on every other spatial link. Let `e0` be the direction-3 link at the origin, and for `h∈G` let `V_h` agree with `V0` off `e0` and set `V_h(e0)=h`. The plaquette in the `(1,2)` plane at the origin has holonomy `a b a^{-1} b^{-1}=[a,b]≠e`, so every `V_h` is non-flat. Let `G^V` act by `(g·U)_e=g(x)U_e g(y)^{-1}` and `O_h=G^V·V_h`, `O=∪_{h∈G}O_h`.

**4D layered weight.** On `Λ_L^4`,
`W(U)=∏_{t=0}^{L-1} 1{U^{(t)}∈O}`, where `U^{(t)}` is the spatial slice at time `t`; temporal links are unrestricted. Define the partition function by the unnormalized Haar integral `Z_4(L)=∫ W dHaar_{4D}` (the convention of the constrained-class ledger, in which a constrained indicator weight is kept unnormalized, as in the flat-constrained defect and the non-flat single-defect separator). The normalized probability law `μ_L=W dHaar/Z_4(L)` is the layered pure-link measure: spatial slices iid with the uniform orbit law `ν_L` on `O`, temporal links iid Haar, no temporal plaquettes.

## 2. Theorem 1: orbit geometry (`PROVED`)

For every `h∈G`: (i) `Stab_{G^V}(V_h)={(z_x≡z): z∈Z(G)}`, size `z`, so `|O_h|=|G|^V/z`; (ii) the orbits `O_h`, `h∈G`, are pairwise disjoint; (iii) `|O|=|G|·|G|^V/z`.

**Proof.** If `g·V_h=V_h`, then on every edge `e≠e0` we have `g(x)V0(e)g(y)^{-1}=V0(e)`. The graph on `Λ_L^3` with the single link `e0` removed is connected (`L≥2`), and the loops through the direction-1 and direction-2 links avoiding `e0` have holonomies `a` and `b`; the identity edges force `g` constant along paths not using the special `a,b` links, and the `a`- and `b`-edge constraints then force `g(root) a g(root)^{-1}=a`, `g(root) b g(root)^{-1}=b`. Since `⟨a,b⟩=G`, `g(root)∈Z(G)` and `g` is constant central. Conversely a constant central gauge transformation fixes every link. If `g·V_h=V_{h'}`, restriction to edges `e≠e0` again forces `g` constant central, and at `e0` centrality gives `h=h'`. ∎

(Exactly as in the 4D single-defect construction; the only change is the dimension of the torus, `V=L^3` and `3V` spatial links.)

## 3. Theorem 2: exact defect (`PROVED`, certified)

One slice has `|O|/|G|^{3V}=(|G|^{V+1}/z)/|G|^{3V}=|G|^{1-2V}/z`. Hence
`Z_4(L)=(|G|^{1-2L^3}/z)^L=|G|^{L-2L^4}z^{-L}`.
Replacing `L` by `2L` (spatial volume `8L^3`, time length `2L`) gives
`Z_4(2L)=|G|^{2L-2(2L)^4}z^{-2L}`. Therefore
`D=16 log Z_4(L) − log Z_4(2L) = [16L−32L^4 −2L+32L^4] log|G| + [−16L+2L] log z = 14L log(|G|/z)`.

For every finite nonabelian group `|G|/z≥4` (the centre is a proper normal subgroup; the smallest quotient of a nonabelian group by a central subgroup has order 4 or 6; direct centre computation for the table groups gives the stated `z`). Hence `D≥14L log 4 ≥ 28 log 4 > 2/137` for every `L≥2` and every nonabelian `G`. `checks.py` certifies `D>2/137` by exact rational lower bounds for `ln(|G|/z)` on `S3,Q8,D4,A4,S4,2T`; abelian `G` has `z=|G|` and `D=0`.

## 4. Theorem 3: reflection positivity, `(H1)`, full `BP(n,1)` and `BP_loc` (`PROVED`)

**(a) RP / rank-one transfer.** The normalized measure `μ_L` is a product of identical spatial slice laws and iid Haar temporal links with no temporal plaquettes. Under reflection of the time coordinate, temporal links map pairwise with iid Haar weights and distinct spatial slices are independent, so the transfer matrix between slices is the rank-one operator `|1⟩⟨ν_L|`, which is positive; the OS reflection inner product is `⟨f,Θ f⟩=∫(E_T f)^2 dμ≥0`. Hence time-reflection positivity holds and the transfer has a single eigenvalue with all excited traces `θ_i≡0` (in the normalized-transfer convention).

**(b) `BP(n,1)` for all `n`.** Let `f` be any real gauge-invariant function on the support and let `E_T` be conditional expectation over all temporal links given the spatial slices; put `f̄(U)=E_T[f|U]`, `g=f−f̄`. Because the measure is a product of the spatial law and Haar temporal links, `E_T` commutes with every cube conditional expectation `P_x`, so the cube energy splits orthogonally:
`E_n(f)=n^{-4}Σ_x E[(f−P_x f)^2]=E_n(g)+E_n(f̄)`.
For `g`, condition first on the spatial field `U`: `P_x` conditions on fewer variables than conditioning on all spatial links and the temporal links outside the cube, so orthogonal-projection contraction gives
`E[(g−P_x g)^2] ≥ E[(g−E[g|U,\{T_e:e∉V_x\}])^2]`. For fixed `U`, `g_U(T)` is a function of product-Haar temporal links. Expanding in the orthogonal ANOVA basis over the `L^4` temporal links, `(I−P_x^T)` removes exactly the components whose support is contained in the cube; every nonempty support meets at least one fixed link and is therefore counted in at least `n^4` cube translates (each temporal link belongs to exactly `n^4` 4-cubes). Thus `E_n^T(g_U)≥Var_T(g_U)`, and averaging over `U` gives `E_n(g)≥E_U Var_T(g_U)=Var(g)`.

For `f̄`: `f` and Haar temporal averaging are invariant under independent spatial gauge transformations at each time slice, so on the orbit space `f̄` is a function of the slice labels `(h_0,…,h_{L-1})∈G^L` alone (the orbits `O_h` are the gauge orbits, so a gauge-invariant function is constant on each `O_h` and is an arbitrary function of `h`). The labels are iid uniform on `G`. For a cube translate `x∈Λ_L^4`, `P_x f̄` averages precisely the labels `h_t` whose spatial defect link `e0` at time `t` lies in `V_x` (all other labels are revealed by the complement, and conditioned on the complement a hidden label is uniform by Theorem 1's common-fibre argument). Let `H(x)⊆{0,…,L−1}` be that hidden set. For each fixed nonempty label subset `S`, `H(x)∩S≠∅` for at least `n^4` translates `x` (each fixed slice's defect link lies in exactly `n^4` cubes). By the product-uniform ANOVA over the coordinates `h_t`, `E_n(f̄)=n^{-4}Σ_S Var(f̄_S)·#{x:H(x)∩S≠∅} ≥ n^{-4}·n^4·Σ_S Var(f̄_S)=Var(f̄)`. Adding the two pieces gives `E_n(f)≥Var(f)` for every real gauge-invariant `f` and every `1≤n≤L`. In particular `(H1)` holds with `ϖ_0=1` uniformly in `L`, and the standard `BP⇒BP_loc` implication gives `BP_loc(n,1)` with `ε=(n/L)^4`. `checks.py` verifies the cube-incidence counts, all label-subset counts, and exact rational `E_n/Var≥1` on sample label-sector functions for `(L,n)=(4,1),(4,2),(8,2),(8,4)`.

## 5. Theorem 4: dyadic pushforward (`PROVED`)

Let `c_2:Λ_{2L}^4→Λ_L^4` be the side-2 straight-path block map. On one spatial slice, `c_2(V_h)=V_h^{coarse}` (product of two fine links along each direction: the single `a`-link, `b`-link and defect `h`-link survive with all partner links `e`). On gauge transformations `c_2(g·U)=g^{(2)}·c_2(U)` at even block vertices; every coarse gauge transformation lifts, and the kernel has constant size. Hence `ν_{2L}` pushes forward onto `ν_L`, label-preservingly (`h↦h`). In 4D, temporal coarse links are products of iid Haar pairs (Haar again) and coarse spatial links at coarse time `T` depend only on the even fine slice `2T`; odd slices marginalize to a constant. Therefore the normalized layered laws satisfy `(c_2)_* μ_{2L}=μ_L` for every `L≥2`: the family is a consistent dyadic tower. (This is the analogue of the single-step pushforward consistency of the non-flat 4D separator; we do not claim the exact split inequality with uniform constants.)

## 6. What this kills, what survives, and scope

- **Killed proposal (C18-L6):** "The non-flat separator fails `E` only because it is non-reflective; adding time reflection positivity forces `E`." The layered model is reflection-positive with rank-one positive transfer, satisfies `(H1)` and full `BP(n,1)`/`BP_loc`, is consistent under dyadic pushforward, and still has `D=14L log(|G|/z)>2/137` for every nonabelian finite `G`; so `(H1)+BP_loc+RP+dyadic consistency ⇏ E`.
- **Repair direction left open:** the remaining RP bridge `(H1)+(H2)_diag+BP_loc+RP ⇒ E` is not refuted: we prove dyadic pushforward consistency, but not the uniform split `S(n',n;C_A,C_B)` of the dyadic tower. Whether the layered orbit model satisfies the exact split with uniform constants (or another RP model violates `E` while satisfying it) is `OPEN`.
- **Scope:** constrained pure-link finite-group layered class with singular orbit support and unnormalized indicator weight; no continuum, finite-β Gibbs, or actual 4D SU(2) Wilson claim. Actual Wilson `E/FVC`, `SC-W*`, `FT-W*`, `(H1)`, `(H2)_diag`, `BP_loc`, mass gap, Clay remain `OPEN`.

## 7. Reproduction and files

- `checks.py` (pure Python 3 stdlib, deterministic, no file reads): exact group centres for `S3,Q8,D4,A4,S4,2T,Z2,Z3`; exact exponent algebra for `Z_4(L)`, `Z_4(2L)`, `D=14L log(|G|/z)`; rational `atanh`-series lower bounds proving `D>2/137`; toy orbit-stabilizer enumeration (`S3`: orbit size `36=6^2/1`; `Q8`: `32=8^2/2`) and non-flat commutator check; cube-incidence and subset-hiding counts for `(L,n)=(4,2),(8,2),(8,4),(12,6)`; exact rational `E_n/Var` for label-sector functions on `S3^L`; corruption tests. Run `python3 checks.py > checks.log`; expected `SUMMARY: 155 PASS, 0 FAIL`.
- `checks.log` is the saved output (155 PASS / 0 FAIL).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
