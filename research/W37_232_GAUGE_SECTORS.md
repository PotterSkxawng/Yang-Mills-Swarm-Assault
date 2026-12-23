# Gauge-invariant sectors, toron duality, and exact 2D Z2 compression testbeds

**Slot:** report (E1 Exploit-Recent, Opening 26) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` for prior/external statements; `TOY` for sub-legal finite-torus geometry (never promoted to actual 4D SU(2) Wilson).

---

## 0. Verdict at a glance

1. **No actual 4D SU(2) Wilson step is closed here; Clay status unchanged (`OPEN`).** All new results below are exact finite-lattice algebra or exact-orbit-sum + floating-eigensolve (`NUMERICAL`) statements on sub-legal 2D `Z_2` gauge toy tori and on exterior graphs. They sharpen Opening 26's compression/toron/testbed map and close two concrete sub-questions (sector decomposition of the coarse BL/X_avg operators; distinction between holonomy/toron support and 1-form charge sectors), while leaving actual-Wilson `(H2)`, `(BL_gi)`, `(X_avg)`, `(CTL)_s`, `(B°)` and mass gap `OPEN`.

2. **New exact finite-group structure theorem (`PROVED`, finite abelian `Z_2` testbed).** On a `d`-dimensional torus with a plaquette-factorized (Wilson/random-plaquette) gauge-invariant measure, the link-cocycle (1-form) symmetry `Γ = H^1(T^d; Z_2) ≅ Z_2^d` preserves the measure and the straight-path coarse map (`c(U·c_χ)=c(U)·c_χ^c`), commutes with every cube/coarse/leakage operator `P'_x, Q, L', T_c, M_x, D_x, S, A`, and decomposes both `A'` and `A^c` into orthogonal reducing sectors `A'_χ`, `A^c_χ`. All gauge-invariant Schur/BL/X_avg constants are extrema over these 1-form charge sectors; cross-charge blocks vanish identically. (§2.)

3. **Toron/holonomy-support decomposition is NOT the invariant one (`PROVED` finite abelian duality + `NUMERICAL` illustration).** On the same tori the gauge-orbit space is (noncanonically) `curvature × H` with `H=Hom(π_1(T^d),Z_2)≅Z_2^d`; `Γ` acts by translation on the holonomy coordinate `H`. Hence **1-form charge sectors are the Fourier transform of pointwise holonomy/toron support subspaces**. An operator commuting with `Γ` is diagonal in the charge basis but has nonzero cross-holonomy blocks in the pointwise toron-support basis. In our exact 4×4→2×2 testbed (`m=tanhβ`), the coarse leakage operator `S` has cross-holonomy block `max|S_off|=0.580032` at `m=0.8` (diagonal-block `S_max=4.812878` vs full `S_max=6.458667`), and in 4×2→2×1 at `m=0.8` cross-block `0.883669` vs diagonal-block `0.936352`, full `2.077379`. So "restricting to a fixed toron/flat-holonomy sector" is the wrong decomposition for H2/BL/X_avg; use 1-form charge sectors. (§2.2, §3.4.)

4. **New nondegenerate 4×4→2×2 exact-orbit computation (`NUMERICAL`, exact integer orbit sums; pure stdlib).** On the 2D `Z_2` Wilson testbed fine `4×4` → coarse `2×2`, `b=2`, `n'=2`, `n=1` (131072 fine orbits; 32 coarse gauge orbits; sub-legal `TOY`), on the gauge-invariant coarse algebra `A^c`:
   - `S_gi = Σ_x D_x` max eigenvalue: `0, 0.246502911, 1.746385026, 6.458666726, 8.946641050` at `m=0,0.2,0.5,0.8,0.95`; `ε_X(gi)=max S/A`: `0, 0.017607427, 0.125707828, 0.445349115, 0.637465297`.
   - Validation: 4×2→2×1 reproduces report to 9 digits (`S=0.468864469` / `0.117216` ratio `0.25`; `ε_X=0.058608059` at `m=0.5`; `2.077379127` / `ε=0.259672391` at `m=0.8`); 4×4 weak-coupling values reproduce report's series `6m²+4m⁴` (`0.2464` vs `0.246503` at `m=0.2`; `1.75` vs `1.746385` at `0.5`) and `(3/7)m²+(2/7)m⁴` (`0.0176` vs `0.017607`; `0.125` vs `0.125708`).
   - Exact 1-form sector projectors sum to identity with error `≤1.1e-16`; sector dims `[8,8,8,8]` (mean-zero `[7,8,8,8]`), and full extrema equal sector extrema: at `m=0.8`, `S_max` is attained in the trivial charge sector `s=(0,0)` (`6.458667`), while `ε_X` is attained in `s=(1,1)` (`0.445349`); at `m=0.5` both `S_max` and `ε_X` are attained in `s=(1,1)`. Different charge sectors dominate different norms. (§3.)
   - This is the first **sector-resolved BL/X_avg** computation on a nondegenerate 2D gauge torus; report did sector-resolved **H2 forms** and report did unsectored 4×2 BL/X_avg. (§3.4.)

5. **Exterior-loop σ-field ranks (`PROVED` exact graph count).** For the base-link cube `n'=2` in 4D `M^4` (`M≥4`) the exterior graph is connected in 2 components and has first Betti number `r = 3M^4 - 62` (`r=10` for 2D 4×4, `706/12226/62146` for 4D `M=4/8/12`; 2D square formula `M²-6`; 4×2 degenerate toy `r=3` agrees with report). Thus the exterior-loop conditioning of `H2_GAUGEPROJ` Lemma 2 carries `r` independent `Z_2` exterior loop bits growing like the full `O(M^4)` volume, not a fixed local list. (§4.)

6. **Full-space vs gauge-invariant status (audited, not overturned).** report/204/206/208 are consistent with each other: exact compression holds on `A'`/`A^c`; full-space H2 adds the independent `C_A ≥ 1/λ_min^⊥` condition (exact counterexamples); `‖S_gi‖≤‖S_full‖` always, while equality `‖S_⊥‖≤‖S_gi‖` remains `OPEN` (verified `NUMERICAL` on 4×2 Wilson and orbit-mixed measures only) - our 4×4 computation is on `A^c` only and does not test `A^{c⊥}`. report's orbit-mixed measure has `ε_X(full)≠ε_X(gi)` and, importantly, breaks the 1-form symmetry `Γ`, so it lies outside the sector-decomposition hypothesis of §2. (§5.)

7. **External adaptation / sector definitions (`CLAIMED`, no input).** We keep four distinct notions explicit: (i) toron/holonomy value (flat connection mod gauge), (ii) 1-form charge (`Γ` character), (iii) centre-twist / magnetic-flux sector (insertion of a centre 2-cocycle; Fourier dual to (ii) in finite abelian toy), (iv) transfer-matrix spatial centre sector (e.g. report's 2+1D `Z_2` `(s_x,s_y)`). Misumi `arXiv:2612.00849` fixes unit 't Hooft magnetic flux through compact `T²` on `R²×T²` (fixed compact `N`, weak coupling; not `R⁴`); Francescato Hexagon `2612.00919v3`/`2612.03348v2` proves a 3D SU(2) transfer gap under arithmetic/implementation certificates (3D, unrefereed; not 4D). Neither supplies a 4D Wilson estimate; both are used only as comparator conventions. (§6.)

---

## 1. Settled state inherited from earlier working reports (verified reading, not new here)

All of the following are preserved; no conflict found in the primary reports we read:

| Item | Statement | Label / source |
|---|---|---|
| Exact gauge compression | For gauge-invariant `μ'` and equivariant straight-path `c`, `A'=U A^c ⊕ H_⊥`; `P'_x,Q,L',T_c,P_T,M_x,D_x,S,A` commute with gauge averaging; v7 Def. 99 is stated on `A'`; pure-gauge modes drop out exactly; physical fibre kernel `135 L^4` (linearized flat tangent), `45 L^4` pure gauge | `PROVED`, report / report/201/204/205/207/208 |
| Full-space vs invariant H2 | Full-`L²` H2 ⇔ gauge-invariant H2 on `A'` **and** `C_A ≥ 1/λ_min(L'|_{A'^⊥})`; "equivalence/frontier unchanged" false; exact Q8/`Z_2` counterexamples | `PROVED`/`COUNTEREXAMPLE`, report/204/206/208; Q8 toy report §5 |
| BL/X_avg compression | `‖S‖_full=max(‖S_gi‖,‖S_⊥‖)`, `ε_X^full=max(ε_X^{gi},ε_X^⊥)`; `‖S_⊥‖≤‖S_gi‖` is not proved by commutation (`OPEN` lemma) and held numerically in tested 4×2 `Z_2` Wilson/random and orbit-mixed measures; report found explicit positive-density `ε_X^{full}≠ε_X^{gi}` for orbit-mixed measure (`0.54719` vs `0.31343`) | `PROVED` split; `OPEN` dominance; `COUNTEREXAMPLE` to general `ε_X` equality (report/206/208) |
| Physical low-K | Corner `K_*=(π,π,π,π)`: `C_c(K_*)=2/(8+m²)(I-J/4)`, null vector pure gauge; co-closed `(2/(8+m²))I_3` (erratum: `≤1/4` for `m²>0`); massless `m²=0` projected `λ_min/L²→1/(4π²)` (physical transverse mode); massive saturates. Massless `L²` growth is a free-Maxwell benchmark, not a massive/Wilson statement | `PROVED` rational + `NUMERICAL`, report/204/206/207/208 |
| Physical torons | Constant commuting links zero action, nontrivial Polyakov traces; straight-path `c` preserves length-`2L` winding holonomies; on exact flat-supported law `Q=I`, fibre vacuous; fluctuations around torons `OPEN`; one-loop `Ω_1l=2.066494`, harmonic `10.882796` not additive, corrected `Ω_cr^0=9.837231` / `Ω_cr=12.091537` | `PROVED` algebra + `QUOTE`; report/204/208, report/320 |
| Sector-split H2 on 4×4 `Z_2` | report: H2 split constants split by 1-form/centre sector; at `m=0.5` `C_A^min=0.52436` in `(0,1)/(1,0)`, `C_B^sep=1.11450` and `S(1,1)` violation `-0.41731` in `(1,1)`; at `m=0.8` `C_A=0.60795` in `(1,0)`, `C_B=1.74341`, `S11=-1.22921` in `(1,1)` | `NUMERICAL`/`TOY`, report `EXACT_GAUGE_SPECTRA.md` §3.1 (exact orbits, Lanczos) |
| Exact product-Haar H2 (4D) | `C_A^min=n/(n+1)=n'/(n'+2)`, `C_B^min=1`, `S(n',n;n/(n+1),1)` holds at `β_W=0` (4D block average, legal tori) | `PROVED`, report `H2_REP.md` |
| 3D `Z_2` BL/X_avg 2×2×2→1×1×1 `n'=1` | `‖S‖=6m²+24m⁴+…`, `ε_X=2m²+6m⁴+…`, `C_A^sep=1/2+(2+√2)m²+…`, `C_B^sep=1/2+4/3 m²+…` | `NUMERICAL`/`TOY`, report `GAUGE_TESTBED.md` |
| Actual 4D SU(2) Wilson | `(H2)`, `(BL_gi)`, `(X_avg)`, `H1`, `(CTL)_s`, `(B°)`, mass gap | `OPEN` (no change) |

**Audit note on 4×4 vs 4×2:** report's exact 4×2 → 2×1 coarse torus `2×1` is **degenerate** (`L_y=1`); its exact `0.25` ratio `‖S_⊥‖/‖S_gi‖` and sector degeneracies (four holonomy sectors isospectral) are tube artefacts. Our new 4×4 → 2×2 computation is the smallest nondegenerate 2D `Z_2` coarse torus (`2×2`) and shows generic sector splitting (`s_0` vs `s_1=s_2` by rotation vs `s_3`).

---

## 2. Theorems: 1-form charge sectors and holonomy duality (`PROVED`, finite abelian testbed)

### 2.1 Setup

Let `G=Z_2` (all statements below also hold verbatim for finite abelian `G=Z_q`; nonabelian `G` will be commented separately), `Λ_M=(Z/MZ)^d` fine torus, `M=2L`, straight-path `b=2` coarse map `c` to `Λ_L`. Gauge orbits are `Ω/G^{V}`; the gauge-invariant algebra `A'=L²(μ')^{G^V}` has orthonormal character basis labelled by 1-cycles `Z_1(Λ_M;Z_2)`, dimension `E-V+1` (`=2^{17}` on 4×4 fine). `A^c` similarly on coarse `Λ_L` (dim `2^5=32` on coarse 2×2).

Let `μ'` be a **plaquette-factorized** (Wilson or arbitrary positive random-plaquette weight `∏_p w_p(δU_p)`) gauge-invariant measure, so `μ'(U) ∝ w(curl U)` depends only on plaquette fluxes. Let `Γ = Z^1(Λ_M;Z_2)/B^1(Λ_M;Z_2) ≅ H^1(T^d;Z_2) ≅ Z_2^d` be the group of flat link cocycles (1-form symmetry), acting by `U ↦ U·c_χ` (componentwise XOR).

### 2.2 Lemma (equivariance and commutation) - `PROVED`

1. **Measure preservation.** For every `χ∈Γ`, `(U·c_χ)` has the same plaquette products as `U`, hence the same weight; and `c_χ` commutes with gauge transformations since `G` is abelian. Thus `U↦U·c_χ` is a measure-preserving automorphism of `(Ω,μ')` and of `(Ω_c,μ^c)`.
2. **Coarse equivariance.** For the straight-path map, `c(U·c_χ) = c(U)·c_χ^c`, where `c_χ^c` is the coarse flat cocycle in the same homotopy class: each coarse link is a product of `b=2` fine links, and the product of `c_χ` over the two fine links equals the coarse cocycle evaluated on the coarse link (since `c_χ` is closed, its parallel transport along the straight path depends only on endpoints). Hence `Γ` acts on `L²(μ^c)` and `U(L²(μ^c))⊂A'` is `Γ`-equivariant.
3. **Commutation with cube conditioning.** A cube's link set `V'_x` is mapped to itself by multiplying every link by a fixed cocycle (the set does not move); the exterior set is preserved too. Measure preservation and the bijection `(interior links)↦(interior links·c_χ)` give `P'_x (f∘τ_χ) = (P'_x f)∘τ_χ` for all `f`, where `τ_χ` is the unitary action. The same holds for `Q=UU^*`, `T_c=UL_cU^*`, `L'=n'^{-d}Σ(I-P'_x)`, and therefore for `P_T,M_x,D_x,S,A` on the coarse side.
4. **Sector decomposition.** Let `A'_χ={f∈A': f∘τ_χ' = χ'(χ) f ∀χ∈Γ}` be the character isotypic components (`χ'∈Γ̂`; for `Z_2`, real sign labels `s∈{0,1}^d`). Since `Γ` is finite abelian and unitary, `A'=⊕_{χ'} A'_χ` is orthogonal and each `A'_χ` is reducing for all operators in (3). Consequently:
   - For `H2` on `A'`: the sharp constants `(C_A^{min}, C_B^{min}(C_A))` are the `(C_A^{min}, C_B^{min}(C_A))` extrema over the sectors `A'_{χ,0}` (mean-zero per sector; constants live in the trivial sector).
   - For BL/`X_avg` on `A^c`: `‖S_gi‖ = max_{χ'} ‖S|_{A^c_{χ'}}‖` and `ε_X(gi)=max_{χ'} ε_X(A^c_{χ'})`.
   ∎

**Proof remark.** (1)-(3) are direct from the definitions; (4) is finite-dimensional orthogonal decomposition (each operator is self-adjoint and commutes with the `Γ` projectors `Π_{χ'}=|Γ|^{-1}Σ_χ χ'(χ)τ_χ`). `H2` Def. 99 is on gauge-invariant `f`; `Γ` acts only on gauge-invariant variables near plaquettes, so its sectors refine `A'`. ∎

**Hypothesis necessity (`COUNTEREXAMPLE` to dropping plaquette factor).** report's orbit-mixed gauge-invariant measure `μ_ε=(1-ε)Haar+εδ_O` (single fine gauge orbit `O`) is gauge-invariant and positive density, but not `Γ`-invariant unless `δ_O` is averaged over the cocycle orbit of `O`; it exhibits `ε_X(full)≠ε_X(gi)`. Thus `Γ`-invariance (automatic for Wilson/plaquette weights, not for arbitrary gauge-invariant measures) is a real hypothesis for §2.2(4).

### 2.3 Theorem (Fourier duality with holonomy/toron support) - `PROVED` finite abelian

For `G=Z_2` on `Λ_M`, the abelianization/cycle space of link configurations modulo gauge has dimension `E-V+1`. The map
`Φ : Ω/G^{V} → im(curl) × H,  H := Hom(π_1(T^d),Z_2) ≅ Z_2^d`, `Φ([U]) = (curl U, hol U)`
is a linear bijection over `F_2`: injectivity is `curl U=0` and `hol U=0` ⇒ flat connection with trivial holonomy ⇒ gauge-equivalent to trivial (`Z_2` on torus); dimensions agree (`dim Ω/G = E-V+1`, `dim im(curl)=E-V+1-d`, `dim H=d`). Since `μ'∝w(curl)`, the measure factorizes on orbit space as
`μ' = μ_curv ⊗ Unif(H)`.
The `Γ` action `U↦U·c_χ` shifts the holonomy coordinate `(curl U, hol U) ↦ (curl U, hol U + χ)` (for each homotopy class `χ∈H`). Therefore:

1. `L²(A') = L²(im(curl), μ_curv) ⊗ L²(H)` with `Γ` acting only on the second factor by regular translations.
2. The pointwise **holonomy-support (toron) decomposition** `A'=⊕_{h∈H} A'_h`, `A'_h = {f supported on hol=h}`, is the tensor decomposition `L²(curv)⊗δ_h`; it is **not** invariant under any operator commuting with `Γ` unless the operator is diagonal in the holonomy basis.
3. The invariant **1-form charge sectors** `A'_χ'` are the Fourier basis `L²(curv)⊗e_{χ'}` of the same `H` factor. For a `Γ`-commuting operator `T` on `A'` with kernel `K_T(h,h')` in the holonomy basis, off-diagonal holonomy blocks vanish iff `K_T` is diagonal in `h`; in general `T` is diagonal in `χ'` and has nonzero cross-holonomy blocks.
4. In particular, a **fixed toron/holonomy value `h`** or a **single flat orbit** (one gauge orbit per `h`, all plaquettes `+1`) is not a reducing subspace of `P'_x`, `L'`, `S` or `A`; restricting quadratic forms to functions supported at fixed `h` computes diagonal blocks of an operator in the wrong basis and gives neither upper nor lower bounds for the true (charge-sector) constants. The dimension of a charge sector is `dim A^c_χ = dim im(curl_c) = 2^{E_c - V_c + 1 - d}` (`=8` on coarse 2×2 with `E_c=8,V_c=4,d=2`; `=2` on coarse 2×1 with `E_c=4,V_c=2,d=2`), matching the computed sector dimensions `[8,8,8,8]` and `[2,2,2,2]` (including the constant in the trivial charge sector). ∎

**Nonabelian scope.** For compact nonabelian `G` (SU(2) target), `H=Hom(π_1(T^d),G)` is not a group coordinate and the fundamental group cycle moduli are continuous (flat torons `(SU(2)^d)/conj`, 4 continuous angles plus 16 central orbifold points for `d=4`); the center 1-form symmetry `Z_2^d` is smaller than the toron moduli and acts by left/right multiplication of flat connections, not by translation on a finite abelian group. Thus §2.3's exact Fourier duality is a finite-abelian (`Z_2`/`Z_q`) testbed statement; for SU(2) only the subgroup `Z_2^d` gives discrete charge sectors (magnetic/electric centre flux), while toron holonomies are continuous moduli. No continuous-SU(2) conclusion beyond the `Z_2` center is claimed. ∎ (`PROVED` for finite abelian; `OPEN`/`QUOTE` for SU(2) extension).

---

## 3. New exact-orbit computation: 2D `Z_2` Wilson on 4×4 → 2×2 (`TOY`, `NUMERICAL`)

### 3.1 Method and validation

We enumerate fine gauge orbits by tree-gauge free bits (`E-V+1`: 9 for 4×2, 17 for 4×4), compute Wilson orbit weight `w(f)=∏_{p}(1+m p_p)` with integer scaling `m=p/q` (`q=1000`; `wp=q+p`, `wm=q-p`), coarse orbit via coarse tree-gauge free bits (`norb`: 8 for 2×1, 32 for 2×2), and the exterior-loop cycle bits `s_x(f)` for each cube anchor `x` (number of bits = cycle rank `r`: 3 for 4×2, 10 for 4×4; §4). For gauge-invariant coarse functions `F`, `P'_x F` depends only on exterior-loop invariants (`H2_GAUGEPROJ` Lemma 2), so the coarse operator is built exactly from the exact integer tables `D_x(s,o)=Σ_{f: s_x(f)=s, coarse orbit o} w(f)`:
`K_x(o,o') = Σ_s [D_x(s,o)/W(o)] [D_x(s,o')/Z_x(s)]`,
`P_T` is the exact conditional expectation given coarse links outside `T(x)` with uniform pushforward weights `W` (checked gauge-invariant: max deviation `≤5.6e-17`), `S=Σ_x(K_x-P_T)`, `A=Σ_x(I-P_T)`. Our 4×2 run reproduces report's full-space invariant values to 9 digits (`S_gi` at `m=0.2,0.5,0.8,0.95` = `0.012779520, 0.468864469, 2.077379127, 2.629637934` vs their `0.012780, 0.468864, 2.077379, 2.629638`; `ε_X` = `0.001597440, 0.058608059, 0.259672391, 0.328704742` vs `0.00159744, 0.05860806, 0.259672, 0.328705`), and matches report's weak-coupling 4×4 series (§3.2), validating the implementation.

### 3.2 Full gauge-invariant coarse constants (4×4 → 2×2, `n'=2,n=1`)

| `m=tanhβ` | `max eig S_gi` | `ε_X(gi)=max S/A` | `min eig A_gi` | `max eig A_gi` |
|---:|---:|---:|---:|---:|
| 0.0 | 0.000000000 | 0.000000000 | 8.000000 | 16 |
| 0.2 | 0.246502911 | 0.017607427 | 7.999953 | 16 |
| 0.5 | 1.746385026 | 0.125707828 | 7.928693 | 16 |
| 0.8 | 6.458666726 | 0.445349115 | 5.183808 | 16 |
| 0.95 | 8.946641050 | 0.637465297 | 0.577387 | 16 |

Sanity against report's weak-coupling formulas for this exact geometry (`4×4→2×2`): `6m²+4m⁴` at `m=0.2,0.5` gives `0.2464, 1.75` vs `0.246503, 1.746385`; `(3/7)m²+(2/7)m⁴` gives `0.0176, 0.125` vs `0.017607, 0.125708`. Agreement at `m=0.2` to `O(m⁶)`; deviations at `m≥0.5` are higher-order terms (as expected).

### 3.3 Sector-resolved 1-form charge blocks (`PROVED` block structure; `NUMERICAL` eigenvalues)

Sector labels `s=(s_x,s_y)∈Z_2^2`; exact projector sum identity error `0.0-1.1e-16`; sector dimensions `[8,8,8,8]` (mean-zero `[7,8,8,8]`; `s=0` contains constants). Full extrema are attained sectorwise, as required by §2.2.

| `m` | sector `s` | dim (mean-zero) | `S_max` | `ε_X=max S/A` | `A_min` |
|---:|---|---:|---:|---:|---:|
| 0.5 | (0,0) | 7 | 1.634358892 | 0.109028129 | 14.9883 |
| 0.5 | (1,0) | 8 | 1.618299021 | 0.108999728 | 7.9287 |
| 0.5 | (0,1) | 8 | 1.618299021 | 0.108999728 | 7.9287 |
| 0.5 | (1,1) | 8 | **1.746385026** | **0.125707828** | 11.8415 |
| 0.8 | (0,0) | 7 | **6.458666726** | 0.441827109 | 14.5791 |
| 0.8 | (1,0) | 8 | 5.097981487 | 0.439937769 | 5.1838 |
| 0.8 | (0,1) | 8 | 5.097981487 | 0.439937769 | 5.1838 |
| 0.8 | (1,1) | 8 | 4.859986497 | **0.445349115** | 7.4252 |

At `m=0` all sector `S=0`, `ε_X=0`; sector `A_min` values `15,8,8,12` (nontrivial even at product Haar). At `m=0.5` the same sector `(1,1)` maximizes both norms; at `m=0.8` the trivial charge sector `(0,0)` maximizes `S_max` while `(1,1)` maximizes `ε_X` - a sector-blind single-sector scan would miss one of them. At `m=0.95` we did not split sectors (full `S=8.946641050`, `ε_X=0.637465297`).

### 3.4 Holonomy/toron-support blocks versus 1-form charge sectors (new 4×4 + 4×2)

For each fixed holonomy `h∈Z_2^2` (8 coarse orbits per `h` on 4×4→2×2; 2 per `h` on 4×2→2×1) we restrict `S,A` to functions supported in that holonomy sector (mean-zero within sector):
- **4×4, `m=0.5`:** all four `h` blocks are isospectral by translation? (computed identical): `dim=8`, diagonal-block `S_max=1.646620143` (`A_min=9.3219`) vs full `S_gi max=1.746385026`; cross-holonomy `max|S_off|=0.063335`, `max|A_off|=1.107882`.
- **4×4, `m=0.8`:** diagonal-block `S_max=4.812878485` (`A_min=7.2301`) vs full `6.458666726`; cross-holonomy `max|S_off|=0.580032`, `max|A_off|=1.480676`. Thus about `25%` of the norm is missed by any fixed-holonomy restriction; the holonomy-support blocks are not reducing.
- **4×2, `m=0.5`:** diagonal-block `S_max=0.177428404` vs full `0.468864469`; `max|S_off|=0.131811`, `max|A_off|=2.249027`.
- **4×2, `m=0.8`:** diagonal-block `S_max=0.936352390` vs full `2.077379127`; `max|S_off|=0.883669`, `max|A_off|=3.403013`. In the degenerate tube more than half of the norm lives in cross-holonomy coherence; on the nondegenerate 4×4 torus the diagonal block is closer to full but still strictly smaller and cross blocks are nonzero. This is exactly the Fourier-duality content of §2.3.

**Interpretation.** "Physical torons retained" (earlier working reports) is an exact statement about zero-action flat connections and holonomy preservation by `c`; it does **not** license a per-toron-sector H2/BL constant. The correct invariant decomposition is by `Γ`-charges, where each sector includes all curvature states (8 orbits on coarse 2×2, including one flat orbit per holonomy value per charge mixture in Fourier). The charge sectors are strictly separated (cross-charge blocks vanish to machine zero); the toron-support blocks are not.

---

## 4. Exterior-loop σ-field ranks (`PROVED` graph count)

`H2_GAUGEPROJ` Lemma 2 rewrites cube conditioning on `A'` as conditioning on the exterior-loop σ-field `B_x^loop` (Wilson-loop characters in the exterior graph `E\V_x`). For finite `Z_2` the number of independent exterior-loop bits is the first Betti number `r_x = E_ext - V + c` of the exterior graph (`c` connected components; all vertices retained). Exact BFS count (`geometry_checks.py`):

| geometry | `V` | `E_ext` | `c` | `r_x` |
|---|---:|---:|---:|---:|
| 2D `4×2` degenerate toy (`n'=2`) | 8 | 8 | 3 | 3 (agrees with report) |
| 2D `4×4` (`n'=2`) | 16 | 24 | 2 | 10 |
| 2D `M×M`, `M≥4` | `M²` | `2M²-8` | 2 | `M²-6` |
| 4D `4^4` (`n'=2`) | 256 | 960 | 2 | 706 |
| 4D `8^4` (`n'=2`) | 4096 | 16320 | 2 | 12226 |
| 4D `M^4`, `M≥4` (`n'=2`) | `M^4` | `4M^4-64` | 2 | `3M^4-62` |

Thus on 4D tori the exterior-loop conditioning uses `Θ(M^4)` independent loop bits per cube, growing with volume and including noncontractible/toron loops; this is a concrete quantitative reason `P'_x` on `A'` is nonlocal and cannot be replaced by finite local loop truncations (consistent with `H2_GAUGEPROJ` §4). It also explains the exact exterior state count used in §3 (`2^{r_x}` values of `s_x`: `8` for 4×2, `1024` for 4×4).

---

## 5. Full-space vs invariant: what our new run does and does not test; audit of report

- Our §3 computation is exactly the compressed operator on `A^c` (gauge-invariant coarse functions). It does not build `A^{c⊥}`; the open domination lemma `‖S_⊥‖≤‖S_gi‖` and the `ε_X` full-space comparison on the nondegenerate 4×4 torus remain `OPEN` (not computed here). On 4×2→2×1 `Z_2` Wilson/random couplings, report/208 and independent report found full norm = inv norm to numerical precision with `‖S_⊥‖/‖S_gi‖=0.25` (Wilson) and `0.018-0.94` (random), while `ε_X` equality held for Wilson/random but failed for orbit-mixed weights in report (`0.54719` vs `0.31343` at `ε=0.1`). Our 4×4 results give no counterexample to the domination lemma.
- **New observation on report:** their orbit-mixed measure is gauge-invariant but not invariant under the 1-form symmetry `Γ` (a single-orbit mixture is not closed under cocycle flips), so it is outside the hypothesis of §2.2(4). For Wilson/plaquette-factorized measures, `Γ` acts and the sector block decomposition is exact; the open domination lemma concerns the different `A^c` vs `A^{c⊥}` (gauge-average) splitting, not `Γ` sectors.
- Full-space H2 extension condition `C_A ≥ 1/λ_min^⊥` from report/204 is unchanged; our 4×4 `A_gi` minimum (`8` at `m=0`, `5.18` at `m=0.8`, `0.577` at `m=0.95`) is the gauge-invariant `A`-minimum only (`A` is `Σ(I-P_T)` on `A^c`, not `L'`), and is not the `λ_min^⊥` floor.

---

## 6. External adaptation and explicit sector dictionary (`CLAIMED` external; `PROVED` finite-toy)

The opening warns to compare Francescato 3D transfer gap and Misumi flux sectors while keeping quotient and sector definitions explicit. We use the following dictionary and make no claim that the comparators imply 4D Wilson estimates:

| Notion | Definition here | Finite `Z_2` toy (§2-§3) | SU(2)/4D continuum or external comparator |
|---|---|---|---|
| **Toron / holonomy value** | Flat connection class `hol(U)∈Hom(π1(T^d),G)/conj`, gauge-invariant; pointwise support subspace `A'_h` | `H≅Z_2^d`; `L²(H)` factor; not `Γ`-reducing; cross-holonomy blocks of `S` nonzero | SU(2): continuous moduli `(SU(2)^4)/conj` (4 continuous directions plus 16 central orbifold points `α_μ∈{0,π}` per report); earlier working reports flat torons; fluctuations `OPEN` |
| **1-form charge sector** | Character `χ∈Γ̂` of flat-cocycle translations `Γ=H^1(T^d;Z_2)`; exact reducing blocks of all cube/coarse operators for plaquette-factorized measures | `Z_2^2` charges, four blocks dims `8,8,8,8` on coarse 2×2; full extrema = sector extrema; §3.3 | Center 1-form symmetry `Z_2^d` exists for SU(2) (centre `{±1}`), but not all toron moduli; actual-Wilson `Γ`-block(s) would refine H2/BL constants only if charge sectors are defined/controlled (not done) |
| **Centre-twist / magnetic flux sector** | Insertion of a centre 2-cocycle through a closed 2-cycle (twisted boundary condition; 't Hooft flux) | Fourier dual to 1-form charge in finite abelian toy; report Prop. 2.1 aligned-plane intertwining for all `L≥2` (different object: twist unitaries) | Misumi `arXiv:2612.00849`: SU(2) Wilson on `R²×T²` with unit 't Hooft flux through compact `T²`, fixed compact `N`, weak coupling `g0→0`; vacuum, clustering, area-law upper bound, gap→`ω0`, glueball bound state; **not `R⁴`** (`CLAIMED`, unrefereed external) |
| **Transfer-matrix spatial centre sector** | Eigenspace of spatial 1-form centre symmetry on a spatial slice (e.g. `W_x,W_y` eigenvalues in 2+1D `Z_2` transfer matrix) | report: 2+1D `Z_2` transfer on spatial 2×2/2×3, 4 equal-dim sectors `(s_x,s_y)`, non-isospectral gaps; whole `2×2×2` torus H2 trivial `C_A=C_B=1` | Francescato Hexagon `2612.00919v3`/`2612.03348v2`: 3D SU(2) Wilson transfer gap uniform in volume and unique periodic limit in dyadic windows, area law, `0<β≤1.80`, via computer-certified seeds + purity bootstrap under arithmetic/implementation hypotheses; **3D, AI-generated, unrefereed** (`CLAIMED`) |
| **Principal-box flux sector** | 3-form/flux sector `e∈Z_2^3` of the 4D transfer matrix on `T³`; reduced-model thresholds at `β_eff=1` `9.83723, 9.95682, 10.28896, 10.59850` (Hamming wt `0..3`), zero-flux cheapest | Not modeled in our 2D toy | report..034/320; report (in progress). Actual Wilson `OPEN` |

**Consequences for consumer chains (no overclaim):**
- Sector-resolved H2 constants on 4×4 `Z_2` in report are **1-form/centre Fourier sectors**, not per-toron support sectors; the two coincide in dimension only because the toy holonomy group is abelian finite. For actual SU(2), the toron moduli are continuous and the centre 1-form group is only `Z_2^4`; do not transfer "per-toron-sector constants" to SU(2).
- Our §3 BL/X_avg sector splitting shows that a proof/calculation that restricts to one 1-form charge sector can at best bound that sector; full norms are maxima over charge sectors (attained in different sectors for `S` vs `ε_X` at `m=0.8`).
- Neither Francescato (3D) nor Misumi (`R²×T²`) nor our 2D `Z_2`/`Z_2` BL tests supplies an actual 4D SU(2) Wilson step; all actual-Wilson targets remain `OPEN`.

---

## 7. Files and reproducibility

All files in `[redacted]/yang-mills/[internal archive]`; pure Python 3 stdlib, deterministic.

- `checks_orbits.py` - exact-orbit 4×2→2×1 and 4×4→2×2 gauge-invariant computation (`S,A,ε_X`, 1-form charge sector blocks, holonomy-support blocks). Run:
  `python3 checks_orbits.py 4x2` (~1 s), `python3 checks_orbits.py 4x4` (~2 min; logs saved).
  Logs: `log_4x2.txt`, `log_4x4.txt`.
- `geometry_checks.py` - exact exterior-graph components and cycle ranks (§4); output printed/recorded in `REPORT.md` table (run `python3 geometry_checks.py`).
- `checks_4x4.py`, `debug_geom.py` - early exploratory drafts (superseded by `checks_orbits.py`; not used for any claim in this report).
- `checks.py` - self-contained fast assertion driver (4×2 validation, geometry ranks, exact 1-form projector algebra; run `python3 checks.py`; prints `ALL CHECKS PASSED`). Its output is `checks.log`.
- `REPORT.md` - this report.

**Checks summary (from logs):** 4×2 validation against report at 5 couplings; 4×4 exact orbit enumeration `131072` fine orbits / `32` coarse orbits; `PTx` gauge invariance `≤5.6e-17`; 1-form projectors sum to identity `≤1.1e-16`, dimensions `[8,8,8,8]`; full `S_max/ε_X` equal sector extrema; cross-holonomy blocks strictly nonzero (`0.580032` at `m=0.8`); exterior ranks `3,10,706/12226/62146` and formulas `M²-6`, `3M^4-62`. All numeric eigensolves are double precision (not interval-certified); orbit sums/weights are exact integers.

---

## 8. Status table / OPEN items

| Claim | Label | Where |
|---|---|---|
| Exact gauge compression on `A'`, physical fibre kernel `135L^4`, pure-gauge-free H2/BL constants | `PROVED` (inherited, verified reading) | §1; earlier working reports/204/205/207/208 |
| Full-space H2 ⇔ gi H2 on `A'` and `C_A≥1/λ_min^⊥`; "frontier unchanged" false | `PROVED`/`COUNTEREXAMPLE` (inherited) | §1; report/204/206 |
| `‖S_⊥‖≤‖S_gi‖` dominance lemma | `OPEN` (tested 4×2 Wilson/random/orbit-mixed; not tested 4×4 `A^{c⊥}` here) | §1, §5; report/206/208 |
| Plaquette-factorized `Γ=H^1(T^d;Z_2)` symmetry preserves measure, commutes with all cube/coarse/leakage operators, exact charge-sector decomposition of `A'`/`A^c` | `PROVED` finite abelian | §2.2 |
| Fourier duality: 1-form charge sectors = Fourier basis of holonomy/toron coordinate; toron-support blocks not reducing; cross-holonomy blocks nonzero | `PROVED` finite abelian + `NUMERICAL` 4×4/4×2 | §2.3, §3.4 |
| Nondegenerate 4×4→2×2 BL/X_avg `S_gi, ε_X` and sector-resolved values | `NUMERICAL` (exact orbit sums, float eigensolves; `TOY`) | §3.2-§3.3; `log_4x4.txt` |
| Sector-split H2 constants on 4×4 `Z_2` (`C_A` sector `(0,1)`, `C_B/S11` sector `(1,1)`) | `NUMERICAL`/`TOY` (inherited, report) | §1; `EXACT_GAUGE_SPECTRA.md` §3.1 |
| Exterior graph cycle rank formulas (`M²-6`, `3M^4-62`) and `2^{r_x}` exterior loop states | `PROVED` + exact BFS | §4; `geometry_checks.py` |
| Orbit-mixed measure breaks `Γ`-invariance; `ε_X(full)≠ε_X(gi)` counterexample to general equality | `COUNTEREXAMPLE`/audit (report) | §2.2, §5 |
| Actual 4D SU(2) Wilson `(H2)`, `(BL_gi)`, `(X_avg)`, `(CTL)_s`, `(B°)`, `E`, mass gap | `OPEN` (no change) | §5-§6 |

**Explicit OPEN/blockers for next slots:**
1. `A^{c⊥}` dominance lemma `‖S_⊥‖≤‖S_gi‖` and `ε_X` full/gi comparison on a nondegenerate 4×4 (or larger) `Z_2` Wilson torus - exact computation requires handling non-invariant coarse functions (raw exterior gauge frames); our orbit-invariant method does not cover it.
2. Actual-SU(2) analogue of §2.3: only the `Z_2^d` centre subgroup gives discrete 1-form charges; continuous toron moduli have no finite Fourier duality; whether centre charge sectors refine H2/BL estimates at weak coupling is `OPEN`.
3. 3D `Z_2`/SU(2) sector-resolved BL/X_avg and H2 on nondegenerate tori (`4×2×2` has `2^{33}` gauge orbits) remains outside bounded exact enumeration (report §5); our 4×4 2D result does not extend to 3D.
4. External Francescato/Misumi claims are `CLAIMED`, unrefereed, lower-dimensional/twisted-tube; no 4D weak-coupling input.

---

## 9. Credits and licences

- Internal prior work credited above: report/201/202/203/204/205/206/207/208 (Opening 23); report `PURE_GAUGE_MODES`; report `H2_GAUGEPROJ`; report `EXACT_GAUGE_H2`; report `EXACT_GAUGE_SPECTRA`; report `GAUGE_TESTBED`; report `H2_REP`; report route map; report/029-034 toron/flux corrections; report survey; report; report. All internal docs read-only.
- External comparator credits (as in report README/report): Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8, #11; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no gap); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not pure YM); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2), unrefereed, AI-generated); Misumi `arXiv:2612.00849` (SU(2) on `R²×T²` with unit 't Hooft flux); Shen `arXiv:2611.39042`; Piazza-Shen `arXiv:2610.35286`; Nissim `arXiv:2510.22788`; rStation papers no explicit licence (cite only); arhancanli no licence; Yi Yu Zenodo 25530047 no licence. No external files copied; no unlicensed material reproduced.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
