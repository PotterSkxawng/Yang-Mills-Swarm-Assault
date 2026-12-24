# Actual-Wilson scope lock and consumer-ready theorem constants for E, mass gap, and H2

**Role:** Bridge/Consumer 2 - actual-Wilson scope enforcement and consumer interface.
**Artifacts:** this report, `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log`.

**Labels (strict):** `PROVED` = complete finite/exact/abstract proof or exact rational/algebra check; `PROVED-CONDITIONAL` = complete implication from explicitly named inputs; `COUNTEREXAMPLE` = finite/abstract/constrained-class counterexample (never an actual 4D SU(2) Wilson counterexample unless stated); `ERRATUM` = correction of an inherited overclaim or constant; `OPEN` = actual-Wilson input unresolved.

---

## Integrator card

- **Exact claims and labels.**
  1. **Consumer Scope Theorem SC-1 (`PROVED`, exact scope/definition audit).** Every statement on the E / mass-gap / H2 interface exports with a fixed four-level label and its exact hypothesis list; all actual-Wilson instances of `(I1)`, extended `(I1)`, repaired `(H-OPE-ext)`, atom/density/operator-representative floor, `(I2)`, `E`, `(H2)`/`(H2)_diag` on `A'`, `BP_loc`, seed `D_N≤2/137`, mass gap and Clay remain `OPEN`. No top-tier/a candidate result actual-Wilson result.
  2. **E-card (`PROVED-CONDITIONAL` on the seed; `PROVED` inside Smith's conditional chain).** `q=C_* sup_{N≥K}D_N`, `C_*=1708/25`, `s_*=2/137`, so `q≤3416/3425`, `1−q≥9/3425`; spatial-torus gap `≥m_{ℓ0}=ℓ0^{-1}log(1/q)≥ℓ0^{-1}log(3425/3416)`, with certified rational bracket `26311/10^7<log(3425/3416)<26312/10^7` (`=0.002631195787865213…`); single-cutoff form `D_K≤3/274` and `C_B(ℓ0,h)e^{-dK}≤1/274` ⇒ `D_N≤2/137` for all `N≥K`; dyadic sides `ℓ_N=2^{j_N}ℓ_0`, `N2^{-j_N}→0` give `H=hyp:terminal`. `E` is independent of `(I2)`: `(I2)` does not imply `E`.
  3. **Mass-gap card (`PROVED-CONDITIONAL`).** Two independent sufficient routes: (a) `H` (`E`, Hyp. 10.16, rate `m>0`) gives `ker H=CΩ`, `spec H⊂{0}∪[m,∞)` and coordinate clustering at rate `m/2`; `H+(I2)` adds the joint spectrum and scalar Wightman reconstruction on `H_0` (scalar sector `D_0` only); (b) Wall-II via H2/BP: `(H2)_diag`/`BP(n0,ϖ0)` + suffix products `∏_{i=j}^k C_{B,i}≤Γ` + splitting constants + Def.-44 diagonal limit + nontriviality + uniform `Z_k`/AC regularity ⇒ gap `m*=16ϖ/(625e²ℓ)` (official), improved `m_imp=ϖ/(16e²ℓ)` for `n_k→∞`, ratio `625/256=2.44140625`, with `ϖ=min(ϖ0,1/C_A)/Γ`; the sharp level-uniform SDPI route gives `K=Kβ+Kδ/m`, `Γ∞≤e^{K/n0}`, `ϖ=min(1/2,1/u)e^{-K/n0}`, optimizer `Kδ*=n0(1−a)²/2`, boundary `u_opt=2, m_opt=1−a`, interior `m*=(c+√(c²+4c(1+a)))/2`; `q_n=(2+1/n)^4`, `q_2=625/16`, `q_n>16`, `q_n≤625/16` for `n≥2`, and `q_n n≤(625/16)ℓ` for `2≤n≤ℓ`. All actual-Wilson inputs `OPEN`.
  4. **H2-card (`PROVED` finite/abstract compression; `COUNTEREXAMPLE` constrained pure-link classes).** The physical H2 inequality lives on `A'=Ran Π`: `L'≥C_A^{-1}P+C_B^{-1}T_c`; full-space H2 ⇔ compressed H2 on `A'` ∧ `C_A≥1/λ_min^⊥`; `C_A^{min,full}=max(C_A^{min,gi},1/λ_min^⊥)`, `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` for `C_A≥1/λ_min^⊥`, Schur data unchanged; `λ_min^⊥≤1`, hence every full-space pair has `C_A≥1`; at product Haar `λ_min^⊥=1`, and the 4D `β=0` proper-cube inflation is exactly `(n'+2)/n'` in `C_A` and nothing in `C_B`. Constrained separators: `E+FVC+(H1)+RP+rank-one transfer ⇏ (H2)_diag` for every finite group, `C_AΓ≥(1−b^{-2})²m²(L0/n0)` (`9L0/(64n0)` at `b=2,m=1/2`; survives adding `BP_loc(n',15/16)` in layered models); `(H2)_diag+BP_loc ⇏ E` for every nontrivial finite `G`, with `D(G)=15log(N_G/|G|)≥15log(5/2)=13.7439…>2/137`; `(H1)+(H2)+BP_loc⇒E` is unrefuted. All boundary testbed constants (`4×4→2×2` Z2 `(1/2,1/4)`, twisted flux table, Gaussian) are `TOY`/finite, never actual Wilson. `C_B^{min}=1` is a uniform large-torus infimum, not a fixed-torus lower bound (`4×4` Z2 has `1/4`).
  5. **Errata/scope ledger E-B2-1..E-B2-11 (`ERRATUM`/scope locks).** Corrections of the `sigma=0, κ<2` upgrade, full-frame reconstruction, `(I1)` over-coupling, full-space H2 equivalence, fixed-torus `C_B^{min}=1`, toy-to-Wilson H2 promotion, `E` from `(I2)`, pointwise `κ(m)<1`, positivity-only density floor, `BP_loc`/H2 bridge claims, and the boundary `K`-formula factor of two.
- **Scope:** exact finite/abstract/kinematic/conditional statements only. Actual 4D SU(2) Wilson `(I1)`, `(H-I1-ext)`, repaired `(H-OPE-ext)`, atom/density/operator-representative floor, exact coincident subtraction of all `d_C≤5`, `(I2)`, `E`, `(H2)`, the seed `D_N≤2/137`, leap to a mass gap, and Clay are `OPEN`.
- **Constants:** `C_*=1708/25`; `s_*=2/137`; `q_max=3416/3425`; `1−q_max=9/3425`; `26311/10^7<log(3425/3416)<26312/10^7`; `m_{ℓ0}≥ℓ0^{-1}log(3425/3416)`; `3/274+1/274=2/137`; `σ(w,d;κ)=max(7−w,7−d+κ)`; `η_max=m−4+θ−κ` (`=1−κ` at `m=5,θ=0`); `m*=16ϖ/(625e²ℓ)`; `m_imp=ϖ/(16e²ℓ)`; `m_imp/m*=625/256=2.44140625`; `q_n=(2+1/n)^4`; `q_2=625/16`; `K=Kβ+Kδ/m`; `Kδ*=n0(1−a)²/2`; `C_A^{min,full}=max(C_A^{min,gi},1/λ_min^⊥)`; separator coefficients `9/64,225/1024,3969/16384` at `b=2,4,8, m=1/2`; flat defect `15log(N_G/|G|)≥15log(5/2)>2/137`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`.
- **One-line public summary:** Consumer-ready scope-locked statements and exact constants for the E-seed, the two mass-gap routes (E and Wall-II H2/BP), and the H2 compression frontier, with an erratum ledger correcting eleven inherited actual-Wilson and constant overclaims.
- **Opening exploited:** the C19 seed synthesis (conditional chain, channel/seed constants, order-zero vs first-order weight-6 adjudication), the weighted-I1/OPE synthesis, the consumer-DAG report, the H2 compression report, and the Wall-II bridge/separator reports. **Result:** one complete consumer card, eleven scope/erratum locks, and certified exact checks. **Ledger item moved:** C14-L8 (bridge to C11/C12/C15/E/mass gap), with scope locks propagated to C14-L1/L2/L3/L4/L5 consumer labels.

---

## 1. Consumer Scope Theorem SC-1

For the consumer interface, every node carries a pair `(label, scope)` and may not be quoted without its named open inputs.

| Node | Consumer-ready statement (short) | Label | Scope | Open input for actual Wilson |
|---|---|---|---|---|
| `(E)`/`H` | terminal clustering/gap seed Hyp. 10.16, rate `m>0` | `OPEN` | Smith conditional root | terminal clustering, gap |
| E-seed | `D_N≤2/137` on admissible side ⇒ `H` with `m_{ℓ0}≥ℓ0^{-1}log(3425/3416)` | `PROVED-CONDITIONAL` | Smith conditional on seed | `D_N(h;ℓ0)≤2/137` |
| Mass gap via `H` | `H` alone: `ker H=CΩ`, `spec H⊂{0}∪[m,∞)`, coordinate clustering rate `m/2`; `H+(I2)`: joint spectrum, scalar Wightman on `D_0` | `PROVED-CONDITIONAL` | Smith conditional | `E`, `(I2)`, seed |
| Mass gap via H2/BP | `(H2)_diag`/`BP(n0,ϖ0)` + `Γ` + splitting + Def.-44 limit + nontriviality + regularity ⇒ gap `m*`/`m_imp` | `PROVED-CONDITIONAL` | Wall-II conditional | `(H2)` on `A'`, `BP_loc`, limit/nontriviality |
| `(H2)` compression | `L'≥C_A^{-1}P+C_B^{-1}T_c`; full-space floor `C_A≥1/λ_min^⊥`; `C_A^{min,full}=max(gi,1/λ_min^⊥)`; `λ_min^⊥≤1` | `PROVED` | finite/abstract | finite-`β_W` Wilson `(H2)` on `A'` |
| H2 testbeds | Z2 `4×4→2×2` `(1/2,1/4)`, twisted 2D table, Gaussian all-chaos | `PROVED` (`TOY`/finite) | low-dim/testbed only | never actual Wilson |
| H2 separators | `E+FVC+(H1)+RP ⇏ (H2)_diag`; `(H2)_diag+BP_loc ⇏ E`; `(H1)+(H2)+BP_loc⇒E` unrefuted | `COUNTEREXAMPLE` (constrained class) | pure-link constrained | actual-Wilson bridge open |
| OPE/subtraction | `σ(w,d;κ)=max(7−w,7−d+κ)`; `{0,4,5}` minimal at `κ=0`; after `d_C≤5`, `σ=1<2`; threshold `κ<1` | `PROVED` (kinematic) | exact algebra | actual OPE/subtraction |
| Ward/F3/reconstruction | `(I2)` ⇒ `(FT)` ⇒ stress/Ward ⇒ `F3`; `+H` ⇒ scalar `E1` and scalar Wightman on `H_0` | `PROVED-CONDITIONAL` | Smith conditional | `(I2)`, `H`, scalar sector only |

**Scope rule (SC-1).** Any downstream use must name: (i) the exact label above; (ii) every open input in the arrow; (iii) the physical space, `A'` rather than full `L²(μ')` for H2; and (iv) the scalar sector `D_0` rather than a full-frame statement for reconstruction. Finite/testbed/model results never promote to actual-Wilson theorems.

---

## 2. E-card and mass-gap cards

### 2.1 E-card (`PROVED-CONDITIONAL` on the seed; seed `OPEN` for Wilson)

**Statement.** Let `ℓ_0` be an admissible side, `h` the Wilson trajectory. Assume either (i) `D_N(h;ℓ_0)≤2/137` for all `N≥K`, or (ii) `D_∞(h;ℓ_0)<2/137`, or (iii) the single-cutoff pair `D_K≤3/274` and `C_B(ℓ_0,h)e^{-dK}≤1/274`. Set `q=C_* sup_{N≥K}D_N(h;ℓ_0)` with `C_*=1708/25`. Then `q≤(1708/25)(2/137)=3416/3425<1`, `1−q≥9/3425`, every spatial torus `(a_N Z/2^jℓ_0 Z)^3` has spectral gap

```
m_{ℓ0} = ℓ_0^{-1} log(1/q) ≥ ℓ_0^{-1} log(3425/3416) > 0,
```

and on dyadic sides `ℓ_N=2^{j_N}ℓ_0` with `N2^{-j_N}→0`, `H=hyp:terminal` holds. Exact rational bracket:

```
26311/10^7 < log(3425/3416) < 26312/10^7,   log(3425/3416)=0.002631195787865213…
```

certified by the alternating series for `log(1+x)`, `x=9/3416`, with even partial sum at `K=8` and next-term remainder (checks A1-A8).

**Proof/arithmetic.** `3/274+1/274=4/274=2/137`; `C_*s_*=(1708/25)(2/137)=3416/3425`; `1−3416/3425=9/3425`. Monotonicity of `log` gives `log(1/q)≥log(3425/3416)`. The dyadic propagation to `hyp:terminal` is the seed proposition quoted from the source. The seed and `H` are `OPEN` for actual Wilson; this card certifies the constants and the exact conditional arrow only.

**Independence.** In the source DAG `(I2)` does not imply `E`: `E` enters only downstream (`F4` scalar gap, clustering `(AN)`, annulus + F3, spin form, scalar `E1`). `(I1)` is needed only for the OPE branch and is not a prerequisite of Ward/F3/reconstruction.

### 2.2 Mass-gap card, Route A (via `E`/`H`; `PROVED-CONDITIONAL`)

- `H` alone: `ker H=CΩ`, `spec H⊂{0}∪[m,∞)` on `H` (and `H_0`), coordinate-direction clustering, translates at rate `m/2`, and equivalence of `H` with the mass gap.
- `H+(I2)`: adds the spectrum condition in `D_3`, the joint spectrum in `{0}∪{p_0≥√(|p|²+m²)}`, the remaining clustering statements, and scalar-sector Wightman reconstruction on `H_0` (strongly continuous unitary representation of the universal cover of the restricted Poincaré group, operator-valued tempered fields `O(x)` for `O∈D_0`, Poincaré covariance, locality, spectrum condition, cyclicity, unique invariant vector; time translations generated by `H|_{H_0}`).
- **Scope lock:** scalar sector `D_0` and test lists `S_{n,≠}` only; no sharp-time operator fields, no restriction across spatial coincidences. Frame covariance `thm:euclidean(iii)` and nonscalar/frame `E1` require extra two-frame `(SD)`, Ward identity on frame lists, `(AN)` on those lists, and `N=0`/list hypotheses; they do not follow from `I2+H` alone.
- **Constants:** all E-card constants above. The gap `m` is the `H` rate or the seed rate `m_{ℓ0}≥ℓ0^{-1}log(3425/3416)`; no numerical Wilson gap is claimed.

### 2.3 Mass-gap card, Route B (Wall-II via H2/BP; `PROVED-CONDITIONAL`)

**General Wall-II form.** Assume `(H2)_diag`/`BP(n_0,ϖ_0)` with constants `C_A` and suffix bound `∏_{i=j}^k C_{B,i}≤Γ<∞`, splitting constants, Def.-44 diagonal limit, nontriviality `H≠CΩ`, and uniform `Z_k`/AC regularity. Then `(H2)_diag`/`BP` gives `BP⇒BP_loc` with

```
ϖ = min(ϖ_0, 1/C_A)/Γ,
```

and the repaired Theorem A′/B2 gives the spectral gap

```
m* = 16ϖ/(625 e² ℓ)      (official),
m_imp = ϖ/(16 e² ℓ)     (improved for n_k→∞),
m_imp/m* = 625/256 = 2.44140625.
```

The constants are certified by checks C7-C10.

**Sharp level-uniform SDPI constants (`PROVED-CONDITIONAL` on the displayed rate bounds).** Suppose at every dyadic level `n_j=2^j n_0` and every intermediate law there are level-uniform constants `C_A^0=u=1+a+m` (`a≥0`, `m>0`), `K_β,K_δ<∞` with

```
α_j ≤ u−m,    β_j ≤ 1+K_β/n_j,    δ_j² ≤ K_δ/n_j.
```

Then `S(n_j,n_{j−1};u,1+K/n_j)` holds with the sharp Gram constant `K=K_β+K_δ/m`, and

```
Γ_∞ = ∏_{j=1}^∞ (1+K/(2^j n_0)) ≤ exp(K/n_0),
ϖ = min(1/2, 1/u) exp(−K/n_0),     m_imp = ϖ/(16 e² ℓ).
```

Optimization over `u=1+a+m`: the boundary threshold is `K_δ*=n_0(1−a)²/2`; if `K_δ≤K_δ*` (or the boundary regime) then `u_opt=2`, `m_opt=1−a`, `K=K_β+K_δ/(1−a)`, `ϖ_max=(1/2)e^{−K/n_0}`; otherwise with `c=K_δ/n_0`,

```
m* = (c+√(c²+4c(1+a)))/2,  u_opt=1+a+m*,  K=K_β+K_δ/m*,  ϖ_max=(1/u_opt)e^{−K/n_0}.
```

If the rate bounds are quoted at the coarse scale `n_{j−1}` instead of `n_j`, replace `n_j` by `n_{j−1}` in the three bounds; `K` is unchanged and the exponent becomes `2K/n_0`. Checks C11-C24 certify the rational identities, the quadratic-field optimizer equations at boundary and interior samples (`K_δ=4,10` at `n_0=2,a=0`), and exact rational upper bounds for `exp(K/n_0)` dominating the partial products for `n_0∈{2,3,4}`, `K∈{1/2,1,5/2,10}`, `k≤10`.

**Constants `q_n`.** `q_n=(2+1/n)^4`: `q_2=625/16`, `q_n>16` for all `n≥1`, `q_n≤625/16` for `n≥2`, `q_n` strictly decreasing for `n≥2`, `q_n n` strictly increasing for `n≥2`, hence `q_n n≤(625/16)ℓ` for `2≤n≤ℓ`; therefore `m_n=ϖ/(e²q_n n)≥16ϖ/(625e²ℓ)=m*` when `2≤n≤ℓ`. (At `n=1`, `q_1=81>625/16`; the `n≥2` restriction is load-bearing.) Checks C1-C6 certify these exact inequalities on a representative grid plus the algebraic monotonicity; the full proofs are the elementary derivative/difference identities stated above.

**Scope.** This route is independent of `E`; no equivalence `E⇔H2` is proved. Every input (`(H2)_diag` on `A'`, `BP_loc`, level-uniform SDPI bounds, Def.-44 limit, nontriviality, regularity) is `OPEN` for actual Wilson. No actual-Wilson gap is claimed.

### 2.4 H2-card (`PROVED` compression; `COUNTEREXAMPLE` constrained classes)

**Compression theorem.** Let `Π=R'` be the fine gauge average on a finite torus with a gauge-invariant probability law and an equivariant straight-path block map. Then `L²(μ')=A'⊕A'^⊥` with `A'=Ran Π` reducing, and `L'=L'_{gi}⊕L'_⊥`, `Q=Q_{gi}⊕0`, `P=P_{gi}⊕I`, `T_c=T_{c,gi}⊕0`. The full-space H2 inequality

```
L' ≥ C_A^{-1} P + C_B^{-1} T_c
```

is equivalent to the compressed inequality on `A'` together with `C_A≥1/λ_min^⊥`, where `λ_min^⊥=inf σ(L'|_{A'^⊥})`. Hence

```
C_A^{min,full} = max(C_A^{min,gi}, 1/λ_min^⊥),
C_B^{min,full}(C_A) = C_B^{min,gi}(C_A)  for C_A≥1/λ_min^⊥,
```

below which no `C_B` works; the Schur data `ε_parallel=inf σ(U*L'U)` and `ℓ=||P L'U||` are unchanged. Checks D1-D3 certify the max/floor arithmetic.

**Universal floor.** `λ_min^⊥≤1`: any mean-zero single-link function `f(U_e)` satisfies `Πf=0` and `<f,L'f>≤||f||²` since each cube operator `(I−P'_x)` is a contraction and at most `n'^d` cubes contain a fixed link; at product Haar `L'` is diagonal on link-character products with eigenvalue `|∪An(e)|/n'^d`, and a single nontrivial link attains `1`, so `λ_min^⊥=1`. Consequently every full-space H2 pair satisfies `C_A≥1`. At 4D `β=0` product Haar on a proper cube, `C_A^{min,gi}=n'/(n'+2)` and `1/λ_min^⊥=1`, so the full-space inflation is exactly `(n'+2)/n'` in `C_A` and nothing in `C_B` (checks D4-D6). This is a `β=0` product-Haar statement, not a finite-`β` Wilson theorem.

**Definition scope of `(H2)_diag`.** The diagonal tower version carries constants `(C_{A,j},C_{B,j})` and suffix products `∏_{i=j}^k C_{B,i}≤Γ<∞`. Physically it must be stated on `A'`; the full-space alternative differs by the exact additive floor `1/λ_min^⊥` in `C_A` only. `(H2)` is a Wall-II coherence input, not a consequence of `E/FVC/(H1)/RP/rank-one transfer`, and without `(H1)` it does not imply `E`.

**Separators (constrained pure-link classes only; `COUNTEREXAMPLE` there, not actual Wilson).**

1. **Forward separator.** For every nontrivial finite group `G`, the full-support layered pure-link `G`-model satisfies `E=0` (`E/FVC` exact), coarse `(H1) BP(n_0,1)`, rank-one temporal transfer and reflection positivity, yet composite splits force

```
C_A Γ ≥ (1−b^{-2})² m² (L_0/n_0);
b=2, m=1/2: 9L_0/(64n_0);  b=4: 225L_0/(1024n_0);  b=8: 3969L_0/(16384n_0),
```

which diverges along dyadic `L_0=2^j`. Adding `BP_loc(n',15/16)` in the layered `S_3,D_8,S_4`/Z2-quotient models does not help: `BP_loc` is not the missing forward bridge input. Checks D7-D8 certify the three coefficients.

2. **Reverse separator (without `(H1)`).** For every nontrivial finite `G`, the flat-coarse Haar-refinement law has `(H2)` constants `(1,1,1)`, `BP_loc(n_k,1)`, and exact defect

```
D(G)=15 log(N_G/|G|),   N_G=|Hom(Z⁴,G)| ≥ 4|G|−3,
D(G) ≥ 15 log(4−3/|G|) ≥ 15 log(5/2) = 13.7439… > 2/137.
```

The rational bracket `13.74<15log(5/2)<13.75` is certified via the atanh series `y=3/7` (checks D9-D13). Thus `(H2)_diag+BP_loc ⇏ E`.

3. **`(H1)`-augmented direction.** `(H1)+(H2)_diag+BP_loc⇒E` is unrefuted; in the flat family `(H1)` forces a single holonomy conjugacy class, giving `D=15log(|C|/|G|)≤0<2/137`.

**Testbed constants (`TOY`/finite, never actual Wilson).** Exact 2D Z2 `4×4→2×2` product-Haar frontier `(C_A^{min},C_B^{min})=(1/2,1/4)`; twisted 2D Z2 `2×2→1×1` brackets `C_A=0.6498873537`, `C_B^∞=0.6355932203`, `C_B(1)=0.6428571429` at `m=1/2`; Gaussian/product-model all-chaos constants; low-dimensional `2×2→1×1` and `2×2x2` tables. `C_B^{min}=1` is a uniform large-torus infimum, not a fixed-torus lower bound: the exact `4×4` Z2 testbed has `C_B^{min}=1/4<1` (checks D14-D15).

**Actual-Wilson H2.** `(H2)` on `A'` at `β_W>0`, uniform `λ_min^⊥`, `PL'U`, `S(α)`, `α_D^{gi}`, compact-`A'` low-momentum `(GI-LM)`, uniform `sup_w` flux-sector H2 constants, and near-flat toron fluctuation control are all `OPEN`.

---

## 3. Overclaim / erratum ledger (B2)

| ID | Target / inherited claim | Verdict and corrected statement | Evidence (exact checks) |
|---|---|---|---|
| E-B2-1 | `sigma=0, κ<2` upgrade from the order-zero selection rule | **ERRATUM.** Holds only for the order-zero residual. At first Taylor order `m=1, w=6, d_C=6`, `Hom_{B4}(Sym¹R⁴⊗R⁴⊗V₄,V_{6,big})=1373≠0`; raw factor `a^{-1}L(1−a)/(L−1)` equals the `m=0,w=7,d_C=6` raw factor exactly. Correct full-source margin `σ=1`, threshold `κ<1`, endpoint `η_max=1−κ` at `m=5,θ=0`, subtraction `{0,4,5}` (or `{4,5}` only when connectedness kills `d_C=0`; multi-field/contact terms keep `d_C=0`). | C19 synthesis §2; checks B1-B13, E1-E4 |
| E-B2-2 | Full-frame Wightman reconstruction from `I2+H` | **ERRATUM.** Reconstruction is scalar sector `D_0` only (tests `S_{n,≠}`). Frame covariance and frame `E1` need extra two-frame `(SD)`, Ward on frame lists, `(AN)`, `N=0`/list extension. | consumer-DAG report A4; checks E1-E4 scope |
| E-B2-3 | `(I1)` as a prerequisite of Ward/F3/reconstruction | **ERRATUM.** Source uses `(I1)` only for OPE; Ward/F3 use `(I2)`, reconstruction uses `(I2)+H`. OPE/subtraction route is only an optional sufficient proof of `(I2)`. | consumer-DAG report A1 |
| E-B2-4 | Full-space H2 equivalence with the gauge-invariant frontier; quoting full-space `C_A` as physical | **ERRATUM.** Only `A'` is physical; full-space H2 adds exact floor `C_A≥1/λ_min^⊥`; `C_B` unchanged above the floor; Schur data unchanged. | H2 compression report Theorem 1; checks D1-D3 |
| E-B2-5 | `C_B^{min}=1` as a fixed-torus lower bound | **ERRATUM.** It is a uniform large-torus infimum only; exact fixed `4×4` Z2 testbed has `C_B^{min}=1/4`. | H2 compression errata E8; checks D14 |
| E-B2-6 | Quoting toy/testbed H2 constants (2D Z2 flux table, `4×4→2×2`, Gaussian/chaos) as actual Wilson | **ERRATUM/scope lock.** All are `TOY`/finite; actual-Wilson `(H2)` is `OPEN`. | C15/C14 scope ledgers; checks D15 |
| E-B2-7 | `E` follows from `(I2)` or from the OPE refinement | **ERRATUM.** `E` is independent and not implied by `(I2)`; keep Route A (E) and Route B (H2/BP) separate. | weighted-I1/OPE synthesis §5 |
| E-B2-8 | Pointwise `κ(m)<1` sufficient for `(IB_η)` | **ERRATUM.** Need `sup_m[m(κ(m)+η−1)+(P−K)log_L(1+m log L)]<∞`; e.g. `κ(m)=1−1/m<1` gives `mη−1→∞` for every fixed `η>0`. | consumer-DAG report Theorem S/A2; checks E5-E6 |
| E-B2-9 | Finite-volume positivity density floor `exp(−768βn'^4)` supplies a `κ<1` Wilson floor | **ERRATUM.** It has `κ=∞` and is an obstruction to positivity-only floors, not a Wilson floor; actual RG floor `OPEN`. | weighted-I1/OPE synthesis Theorem 2; checks E7-E8 |
| E-B2-10 | `BP_loc` closes the H2 bridge; or `(H2)+BP_loc⇒E` without `(H1)` | **REFUTED in constrained pure-link classes** (`COUNTEREXAMPLE`): full-support layered models have `BP_loc(n',15/16)` yet `C_AΓ≥9L_0/(64n_0)→∞`; flat-coarse models have `(H2)=(1,1,1)`, `BP_loc(n_k,1)` yet `D≥15log(5/2)>2/137`. `(H1)+(H2)+BP_loc⇒E` unrefuted. | Wall-bridge/separator reports; checks D7-D13 |
| E-B2-11 | Boundary optimizer constant printed as `4K_1(1+a)/(1−a)` | **ERRATUM.** Correct is `8K_1/(1−a)` (factor 2 at `a=0`); impact numerical table was already computed with correct `K`. | Wall-bridge report Prop. 2.1; checks E9 |

**Confirmed with no erratum:** primary seed constants `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1−C_*s_*=9/3425`, `3/274+1/274=2/137`, the rational log bracket `26311/10^7<log(3425/3416)<26312/10^7`, and the channel/tail constants certified in checks A-B.

---

## 4. Reproducible checks

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and exits nonzero on any failure. Run `python3 checks.py`; `checks.log` records every PASS/FAIL line and ends with `TOTAL PASS=475 FAIL=0`. Certification coverage:

- **A (E-card):** `C_*`, `s_*`, `q_max`, `1−q_max`, `3/274+1/274`, certified rational bracket for `log(3425/3416)`, and gap lower bounds for sample `ℓ_0`.
- **B (channel/floor):** exact `d_C=6` raw identity and `m=1,w=6` equality over `L∈{2,3,5,7,16}`, `N≤6`; weighted raw sums at quarter `κ`; `σ` table and `{0,4,5}` threshold; tail constant; `(IB_η)` endpoint ratios at `η=1/2`, `η=1`, `η>1`, and `P>0`.
- **C (mass-gap Route B):** `q_n` inequalities and monotonicity, `m_imp/m*=625/256`, Wall-II `ϖ` reduction, `K=K_β+K_δ/m`, rational `exp` upper bounds for the partial product `≤e^{K/n0}`, boundary/interior optimizer identities in quadratic fields, and float sanity on `K`.
- **D (H2-card):** compression floor grid, product-Haar `β=0` inflation `(n'+2)/n'`, separator coefficients `9/64,225/1024,3969/16384`, rational bracket `13.74<15log(5/2)<13.75` and `>2/137`, fixed-torus `C_B=1/4<1`, and toy bracket sanity.
- **E (scope locks):** `sigma=0, κ<2` correction, `κ(m)=1−1/m` failure, finite-volume density `κ=∞` comparison, and the boundary `K`-formula factor-of-two correction.

**Limitations.** Checks certify finite rational/algebraic identities, exact arithmetic bounds, and the stated finite implication bookkeeping. The analytic theorems are quoted from the cited source theorems at their exact scope; no actual-Wilson estimate is verified or refuted here.

---

## 5. Final exact labels

- **PROVED (finite/abstract/kinematic):** SC-1 scope map; H2 compression theorem on `A'` (`C_A^{min,full}=max(C_A^{min,gi},1/λ_min^⊥)`, `C_B` unchanged above floor, Schur data unchanged); `λ_min^⊥≤1`; product-Haar `λ_min^⊥=1` and `β=0` inflation `(n'+2)/n'`; constrained-class separator coefficients and `D(G)` lower bound; all exact rational checks A-E; seed and channel constants confirmed.
- **PROVED-CONDITIONAL:** E-seed ⇒ `H`/gap with exact constants; mass gap via `H` (with `I2` for joint spectrum and scalar Wightman reconstruction on `D_0`); mass gap via Wall-II `(H2)_diag`/`BP`/`BP_loc` with `m*`, `m_imp`, `q_n`, `K=K_β+K_δ/m`, `Γ∞≤e^{K/n0}`, optimizer constants; OPE/subtraction/Ward/F3/scalar reconstruction chain.
- **COUNTEREXAMPLE (constrained pure-link/testbed only):** `E+FVC+(H1)+RP+rank-one transfer ⇏ (H2)_diag` (even with `BP_loc(n',15/16)` in layered models); `(H2)_diag+BP_loc ⇏ E`; fixed-torus `C_B^{min}=1`; toy-to-Wilson H2 promotions; `κ(m)=1−1/m` pointwise floor; positivity-only density floor.
- **ERRATUM:** E-B2-1..E-B2-11 above.
- **OPEN (actual 4D SU(2) Wilson):** `(I1)`, `(H-I1-ext)`, repaired `(H-OPE-ext)`, exact coincident subtraction of all `d_C≤5` (including `d_C=0` for multi-field/contact probes), atom/density/operator-representative floor with `κ<1`, `(I2)`, `E`/Hyp. 10.16, seed `D_N≤2/137`, `(H2)`/`(H2)_diag` on `A'`, `(H1)`, `BP_loc`, `(H1)+(H2)+BP_loc⇒E`, uniform flux-sector H2 constants, toron fluctuations, scalar/frame `E1` extra inputs, sharp-time fields, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
