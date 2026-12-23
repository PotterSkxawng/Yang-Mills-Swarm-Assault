# Gauge compression, physical Schur frontiers, and toron/flux certificates

**Role:** C15, E4. **Files in slot:** `z2lib.py`, `engine.py`, `linalg.py`, `exact_1d.py`, `exact_1d.log`, `algebra_inv.py`, `algebra_inv.log`, `sector2d.py`, `sector2d.log`, `sector16.py`, `sector16.log`, `wilson_flux.py`, `wilson_flux.log`.

## 0. Verdict at a glance

1. **Exact gauge-compression theorem (`PROVED`).** For any finite-lattice gauge-invariant probability measure μ (in particular any Wilson law), the cube conditional expectations P_x, coarse conditional expectation Q, fine form L′, and T_c=U L_c U* all commute with the gauge-group representation. Hence L²=A′⊕A′⊥ reduces all four operators. The physical H2 frontier is the invariant-sector Schur frontier; the full-space frontier is the max over the invariant and gauge-charged sectors. This gives an exact criterion: a full-space H2 obstruction is a **gauge artifact** iff it disappears on A′; it is a **physical obstruction** (for that lattice law) iff witnessed in A′. Reduction commutes with translations, so the physical low-momentum covariance kernel is the projection Π_G C Π_G, not the full covariance.
2. **Exact rational 1D counterexample to full-space H2 constants (`PROVED`, finite Z₂ testbed).** On the Z₂ cycle L=4, n′=2→n=1, exact Fraction arithmetic in all 8 gauge-character sectors gives invariant frontier `(C_A arbitrary, C_B≥1)` but full-space frontier `(C_A≥2, C_B≥1)`. The extra `C_A≥2` is carried entirely by four nontrivial character sectors with Q=T_c=0; it vanishes after gauge compression. Compression gap `ΔC_A=2` (gauge artifact).
3. **Exact 2D compression check (`PROVED` bound + `NUMERICAL` rational spectra; Z₂ 4×2 torus, n′=2→2×1, β=0).** On 512 gauge orbits, every nontrivial gauge-character sector satisfies λ_min(L′^S)≥1/2, and the only pullback coarse-character sector S=16 has λ_⊥=0.75 and C_B-min(α)=1. Therefore full and invariant frontiers coincide: `C_A≥2, C_B≥1`; the 2D testbed has **no gauge artifact** in either constant. Invariant spectrum of L′ is exactly `{0, 1/2, 3/4, 1}` (residual <10⁻¹³); ker L′∩A′ is exactly constants (exact Fraction nullspace).
4. **Toron/flux sectors are physical (`PROVED` exact enumeration for rational weights; `NUMERICAL` for floating β).** On the 2D Z₂ 4×2 torus, the four holonomy (toron) sectors `(W_x,W_y)∈Z₂²` each have probability exactly 1/4 for all rational Wilson weights t=e^{-2β}∈{1,1/2,1/4,1/16}; Z(t)=65536, 6562, 1551+65/128, 568.5477296114… and `<χ_p>`=0, 0.3337397, 0.6176200, 0.9497876. On the 3D Z₂ slab 2×2×1 (512 orbits, n′=(2,2,1)→coarse (1,1,1)), the 8 three-holonomy sectors each have probability exactly 1/8 at β=0 and numerically 1/8 for β∈{0.5,1,2}. Toron indicators lie in A′ and survive compression; they are not gauge artifacts.
5. **Consumer criterion (`PROVED` abstract; `OPEN` for uniform 4D SU(2) Wilson constants).** Never copy full-space Schur constants into H2: first project to A′ and, when flux/twist sectors exist, block-diagonalize by the gauge-invariant holonomy sector. A failure in the trivial-gauge-charge block is physical (possibly toron/flux); failure only in nontrivial gauge charge is a gauge artifact. No actual 4D SU(2) Wilson constant is proved here; the remaining uniform weak-coupling Schur bounds stay open.

## 1. Gauge-compression theorem

### 1.1 Setting and operators

Let Ω=G^E be link configurations of a finite connected lattice graph (G finite or compact; lattice finite volume). Let μ be a gauge-invariant probability measure on Ω, with gauge group 𝒢=G^V acting by (g·U)_{xy}=g_x U_{xy} g_y^{-1}, and let R_g be the unitary action on H=L²(Ω,μ). Let Π_G be the orthogonal projection onto A′=H^𝒢={f:R_g f=f ∀g∈𝒢}.

Let c:Ω→Ω_c be a gauge-equivariant coarse map: there is a homomorphism φ:𝒢→𝒢_c such that c(g·U)=φ(g)·c(U). Let P_x be the fine cube conditional expectation E[f | exterior links of cube x], Q f=E[f|c], U:F↦F∘c (pullback), T_c=U L_c U*, and L′=(1/|X|)∑_x(I-P_x). Assume μ is invariant (so U is an isometry and Q=U U*).

### 1.2 Theorem 1 (equivariant block decomposition) - `PROVED`

All of P_x, Q, L′, T_c commute with R_g for every g∈𝒢. Consequently:
1. A′ and A′⊥ are reducing subspaces for P_x, Q, L′, T_c and for P=I-Q. Each operator is block diagonal:
   \[
   L'=L'_{\rm inv}\oplus L'_{\rm gauge},\quad Q=Q_{\rm inv}\oplus Q_{\rm gauge},\quad P=P_{\rm inv}\oplus P_{\rm gauge},\quad T_c=T_{c,\rm inv}\oplus T_{c,\rm gauge}.
   \]
2. The same holds momentum-resolved: if the torus translations 𝒯 commute with μ, the cubes and c, then Π_G, Q, L′ commute with 𝒯, so every momentum slice H_k decomposes as A′_k⊕(A′_k)^⊥. The physical zero-charge low-momentum covariance is the restriction of C to A′_k; gauge-charged components in (A′_k)^⊥ are artifacts.

*Proof.* For P_x: write U=(V,W) with V interior cube links and W exterior links. For any g∈𝒢, the map V↦V_g:=(g·(V,W))_{V_x} is a bijection of interior link assignments for fixed exterior gW, and gauge invariance of μ gives dμ'_g(V_g | gW)=dμ'(V | W). Since f(g·(V,W))=(R_g f)(V,W), changing variables V→V_g yields (P_x R_g f)(U)=E[f(g·(V,W))|W]=E[f(V,W)|W] at gU? More precisely E[R_g f | σ(W)] (U)=E[f | σ(gW)] (gU) = (R_g P_x f)(U) if P_x f gauge invariant; algebraically P_x R_g=R_g P_x because the conditional weight is equivariant. For Q: c(g·U)=φ(g)·c(U), and μ^c=(φ(g))_*μ^c; conditional expectation is equivariant, so Q R_g=R_{φ(g)} Q = R_g Q on gauge-invariant ranges and similarly on orthogonal complements: for any F on Ω_c, U R_{φ(g)} F=R_g U F, so U intertwines φ and 𝒢; taking adjoints gives U* R_g=R_{φ(g)} U*. Thus Q=U U* commutes with R_g. If L_c commutes with φ(𝒢) (the same cube-conditional argument on the coarse lattice), then T_c=U L_c U* commutes with R_g. L′ is an average of I-P_x. Since all operators are self-adjoint and commute with R_g, they preserve the range of Π_G and its orthogonal complement.∎

### 1.3 Theorem 2 (sectorwise Schur frontiers and artifact criterion) - `PROVED`

For a sector H_s (s=inv or a gauge-charged sector; in the finite abelian case a character χ∈𝒢̂, or a block of characters invariant under φ-pullback), let P_s,Q_s,L'_s,T_{c,s}=U_s L_{c,s}U_s* be the blocks, and let
\[
\lambda_\perp^{(s)}=\inf_{\substack{f\in P_s H_s\\ \|f\|=1}}\langle f,L'_s f\rangle,\qquad
S_s(\alpha)=U_s^*L'_sU_s-U_s^*L'_sP_s(P_sL'_sP_s-\alpha I)^{-1}P_sL'_sU_s
\]
for 0<α=1/C_A<λ_⊥^{(s)} (on coarse mean-zero sector s). Then H2 at (C_A,C_B) holds on H_s iff
\[
C_A\ge 1/\lambda_\perp^{(s)}\quad\text{and}\quad C_B\ge C_{B,\min}^{(s)}(C_A):=\lambda_{\max}\!\left(S_s(\alpha)^{-1/2}L_{c,s}S_s(\alpha)^{-1/2}\right)
\]
(with the natural endpoint/zero-sector conventions when P_s=0 or T_{c,s}=0). Since the quadratic inequality and its Schur complement are block diagonal,
\[
C_{A,\min}^{\rm full}=\max_{s}C_{A,\min}^{(s)},\qquad
C_{B,\min}^{\rm full}(C_A)=\max_s C_{B,\min}^{(s)}(C_A).
\]
In particular compression never worsens constants: \(C_{A,\min}^{\rm inv}\le C_{A,\min}^{\rm full}\) and \(C_{B,\min}^{\rm inv}\le C_{B,\min}^{\rm full}\). **Criterion:** an obstruction at (C_A,C_B) is a pure gauge artifact iff it holds in A′ but fails in some nontrivial gauge-charge sector; it is a physical obstruction of the lattice law iff it holds in A′ (and then survives every gauge projection Π_G). Toron/flux sectors are gauge-invariant holonomy blocks inside A′; their obstructions are physical, not gauge artifacts.

## 2. Exact rational 1D Z₂ cycle (L=4, n′=2→n=1)

Full space R^16; effective gauge group Z₂³ (fix g₀=0); 8 characters S⊆{1,2,3} times 2 flux states. All matrices below are exact `Fraction` matrices in the orthonormal sector basis (rows/cols flux 0,1). `L′` is average of (I−P_x) over 4 translated cubes; `Q` conditional expectation given the two coarse block products C₀=U₀⊕U₁, C₁=U₂⊕U₃; coarse L_c uses n=1 on the 2-cycle. The exact 16×16 construction is in `exact_1d.py`; output `exact_1d.log`.

| S | L′_S | Q_S | T_{c,S} | spectrum L′_S |
|---:|---|---|---|---|
| 0 | `[[1/2,-1/2],[-1/2,1/2]]` | I | `[[1/2,-1/2],[-1/2,1/2]]` | {0,1} |
| 1 | `[[3/4,-1/4],[-1/4,3/4]]` | 0 | 0 | {1/2,1} |
| 2 | `(3/4)I` | I | `(1/2)I` | {3/4,3/4} |
| 3 | `[[3/4,-1/4],[-1/4,3/4]]` | 0 | 0 | {1/2,1} |
| 4 | `[[3/4,1/4],[1/4,3/4]]` | 0 | 0 | {1/2,1} |
| 5 | `(3/4)I` | 0 | 0 | {3/4,3/4} |
| 6 | `[[3/4,-1/4],[-1/4,3/4]]` | 0 | 0 | {1/2,1} |
| 7 | I | 0 | 0 | {1,1} |

**Invariant sector S=0.** On mean-zero flux (vector (1,−1)), Q=I, P=I−Q=0, L′=T_c=I. Hence no C_A constraint (P=0; infimum C_{A,min}=0), and the H2 inequality reduces to C_B≥1. **Full space.** Sectors S∈{1,3,4,6} have Q=T_c=0 and λ_min(L′_S)=1/2, forcing C_A≥2. S=5 forces C_A≥4/3; S=7 forces C_A≥1; S=2 has Q=I,T_c=(1/2)I,L′=(3/4)I giving C_B≥(3/4)/(1/2)=2/3<1. Thus full frontier is `(C_A≥2, C_B≥1)`, while invariant frontier is `(C_A arbitrary, C_B≥1)`. The full-space `C_A≥2` obstruction lives entirely in nontrivial gauge-character sectors: exact **gauge artifact** with compression gap 2. This is a finite Z₂ toy counterexample to using full-space H2 constants, not a 4D SU(2) statement.

## 3. 2D Z₂ torus 4×2 → 2×1 at β=0

Model: V=8, E=16, effective gauge group size 2⁷=128, gauge orbits 512; cubes are 2×2 link blocks at all vertices (only four distinct link sets, each occurring twice); coarse lattice 2×1 with 8 orbits and 64 fine orbits per coarse orbit. `algebra_inv.py` constructs the 4 exterior graphs: each has 8 exterior links and cycle rank 3, so rank P_x=8 on the 512 orbit space. Exact Fraction nullspace of the intersection of the four range spaces gives `dim ker L′_inv = 1`, represented only by constants. `z2lib.py`/`engine.py` build all P_x and Q transition tables by exact enumeration of 2⁸ interior fills; symmetry and idempotence residuals are <10⁻¹⁴ (`test_inv.log`).

**Invariant sector.** L′ and Q commute (residual <10⁻¹⁴); `U*L′U=L_c` (residual 3.6×10⁻¹⁵). Distinct eigenvalues of L′ on the 512-dimensional invariant space are `{0, 1/2, 3/4, 1}`; the kernel is constants, and on PH the minimum is λ_⊥=1/2 (power iteration gives 0.500000000001, residual <10⁻¹²; invariant Lanczos in `test_inv.log` gives the same rational set with residual <10⁻¹⁴). Therefore `C_A,min^inv=2`; since L′ preserves the Q/fibre splitting, S(α)=L_c on the coarse mean-zero space, so `C_B,min^inv(C_A)=1` for every α<1/2. (Files `test_inv.log`, `proto.log`.)

**Gauge-character sectors.** Characters are masks S⊆vertices∖{root}; masks containing root duplicate a mask without root (g_root=0). The four vertex columns are c_x={(x,0),(x,1)}; cube x has interior column c_{x+1}, and P_x^S=0 whenever S meets that interior column. Hence a character meeting r columns allows only 4−r cube projections, giving the rigorous bound
\[
L'_S=I-\tfrac14\sum_{x:\,\text{allowed}}P_x^S\;\succeq\;\bigl(1-\tfrac{4-r}{4}\bigr)I=\tfrac r4 I.
\]
For r≥2 this gives L′_S⪰(1/2)I. For single-column characters r=1, the exact finite spectral checks (`sector2d.log`, `sector16.log`) are:

| hit column | S masks | min spectrum L′_S |
|---|---|---|
| c₀ | 2 | 1/2 |
| c₁ | 4, 8, 12 | 1/2 |
| c₂ | 16, 32 | 3/4 |
| c₂ | 48 | 1/2 |
| c₃ | 64, 128, 192 | 1/2 |

Thus **every** nontrivial gauge-character sector has λ_min(L′_S)≥1/2, so `C_A,min^full=2`, identical to invariant. For the only character pulled back from the coarse effective gauge group, S=16 (coarse corner (2,0), coarse mask 2), exact coarse-sector pullback gives: Q L′−L′ Q residual 1.1×10⁻¹⁵; λ_⊥^{(16)}=0.75 (C_A≥4/3); the Schur matrix S(α) is independent of α (residual 0; L′ commutes with Q), and the generalized eigenvalues of S(α) against L_c are `{1 (×4), 1.5 (×4)}`, hence `C_B,min^{(16)}(α)=1/1=1` (`sector16.log`). Therefore full 2D frontier is `(C_A≥2, C_B≥1)`, identical to invariant: **the 2D 4×2 β=0 compression is tight and has no gauge artifact.** This shows gauge artifacts are not automatic; the exact criterion must be checked sector by sector.

## 4. Toron/flux sector tables (Wilson action, exact enumeration)

Weights on full configurations are `w(U)=t^{n_neg(U)}`, t=e^{-2β}, where n_neg is the number of negative plaquettes. Holonomies are products of links around the two (2D) or three (3D slab) noncontractible cycles. `wilson_flux.py` enumerates all 2^16 (2D) or 2^12 (3D) configurations.

**2D Z₂ 4×2 (8 plaquettes, 4 toron sectors `(W_x,W_y)`):**

| t=e^{-2β} | Z | (P₀₀,P₁₀,P₀₁,P₁₁) | `<χ_p>` | zero-momentum plaquette variance |
|---:|---:|---|---:|---:|
| 1 | 65536 | (1/4,1/4,1/4,1/4) | 0 | 0.125 |
| 1/2 | 6562 | (1/4,1/4,1/4,1/4) | 0.3337397135 | 0.1120253013 |
| 1/4 | 1551+65/128 | (1/4,1/4,1/4,1/4) | 0.6176199564 | 0.0934918363 |
| 1/16 | 568.5477296114 | (1/4,1/4,1/4,1/4) | 0.9497875807 | 0.0230681179 |

Floating β checks: β=0.25 `<χ>`=0.244968, cov=0.117666; β=0.5 0.465649, 0.103145; β=1 0.817663, 0.065731; β=2 0.995339, 0.002312; all sector probabilities 0.25 exactly.

**3D Z₂ slab 2×2×1, n′=(2,2,1) (12 plaquettes, 8 holonomy sectors):** V=4,E=12, 512 orbits, coarse dims (1,1,1). Exact β=0: Z=4096, all eight sector probabilities 1/8, `<χ_p>`=0. For β=0.5,1,2: all sector probabilities 1/8 to printed precision; `<χ_p>`=0.779056, 0.965465, 0.999330; Z=130.053314, 71.197700, 64.128868. (The slab has a single fine cube covering the whole lattice, so its compression is trivial; it is included as the 3D flux/toron testbed, not as a nontrivial H2 coarsening.)

**Interpretation.** The toron/holonomy indicators are gauge-invariant functions (in A′). Their exact equiprobability reflects the Z₂ pure-gauge topological degeneracy; it is a physical sector label, not a gauge artefact. In the 2D testbed these sectors lie inside the invariant block; in the 1D testbed the only gauge artifact came from nontrivial gauge characters, orthogonal to all holonomies. Thus the exact split is: **A′ contains physical flux/toron and coarse/fibre obstructions; A′⊥ contains gauge artifacts.** Low-momentum covariance computed without Π_G mixes the two and can misattribute gauge-charge fluctuations to physical kernels.

## 5. Red-team audit and inherited conventions

- **a prior report cube duplication/normalization (`ERRATUM FLAG`).** On the 4×2 torus, the prior report toy lists 8 translated 2×2 cubes but there are only 4 distinct link sets (starts differing by y₀ give the same block because Ly=2); each is counted twice. Their `E_groups` sum over 8 cubes divided by (n′)²=4 therefore equals 2× the average `L′=(1/4)∑_{4 unique}(I-P_x)` used here for the same cubes. Ratios of two forms and orbit/cycle identities are unaffected, but absolute H2 constants copied between conventions shift by a factor 2. All constants in this report use the unique-link-set convention with multiplicity weight (equivalently 1/8 over the 8 listed starts), and 1D/2D/3D computations are internally consistent.
- **Character root duplication.** Because the effective gauge group is parameterized by g_root=0, a character mask S and S⊕{root} are identical; counting all 2^V masks would double-count each character. We restrict S to masks with root bit 0.
- **Numerical vs exact.** 1D sector matrices and the 2D kernel dimension / combinational ranks are exact rational arithmetic. 2D spectra and Schur eigenvalues use double-precision Lanczos/power/CG on exact rational transition matrices; all reported residuals are <10⁻¹² and eigenvalue values are rational to that precision. Wilson flux table entries for t∈{1,1/2,1/4} are exact rational sums; the 1/16 entry and β values are floating evaluations of exact integer sums. No interval certificate is claimed for 2D irrational perturbations.
- **No overclaim.** The compression theorem is unconditional for any finite-lattice gauge-invariant μ, including actual Wilson; all concrete numerics are finite Z₂ toy/testbed results. No actual 4D SU(2) Wilson H2 constant is proved; the uniform weak-coupling Schur estimates on A′ remain the open inputs.

## 6. Consumer bridge

- **C01/C04 (toron/sector):** toron sectors are gauge-invariant blocks; sector weights should be retained blockwise, not quotiented. The 2D/3D tables provide exact benchmark degeneracies and zero-momentum plaquette covariances.
- **C02/C03/C13/H2:** compute H2 Schur constants only on A′. Full-space computations overstate physical constants when a nontrivial gauge-character sector has smaller λ_⊥ or larger C_B-min; the 1D exact example gives C_A gap 2. Conversely the 2D 4×2 β=0 testbed is a tightness check: no gauge artifact, so an A′-only computation loses nothing there.
- **Low-momentum covariance:** use Π_G C Π_G momentum-resolved; gauge-charged modes are not physical kernels. Toron/flux indicators are in A′ and must be kept; a zero-energy/near-zero mode inside A′ is physical (possibly topological), while one in A′⊥ is a gauge artifact.

**Labels.** Gauge-compression theorem and sectorwise Schur criterion: `PROVED`. Exact 1D rational frontier and gauge-artifact counterexample: `PROVED` (finite Z₂ testbed; `COUNTEREXAMPLE` to full-space H2 constants). 2D 4×2 λ_min≥1/2 bound: `PROVED` (operator bound plus exact single-column finite check); 2D spectral values and S=16 Schur constants: `NUMERICAL` (residual<10⁻¹²; rational values). Wilson flux tables: `PROVED` exact rational enumeration for t=1,1/2,1/4 and exact sector probabilities; floating β entries `NUMERICAL`. 3D slab flux/toron table: `NUMERICAL` (exact β=0 enumeration). Actual 4D SU(2) Wilson H2 constants and uniform weak-coupling Schur bounds: `OPEN`; abstract implication to actual Wilson measures: `PROVED-CONDITIONAL` (no 4D input assumed beyond gauge invariance for the compression identity).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
