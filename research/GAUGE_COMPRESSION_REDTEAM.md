# (X2 Red-Team): Corrected gauge-compression block decomposition, exact positive-β rational witness, toron/flux tables, and gauge-vs-physical criterion

**Campaign:** C15 · **Role:** Adversarial/Red-Team 2 (X2)
**Reproduce:** `python3 checks.py` → `checks.log` (**34 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic); `python3 exact_e.py` → `exact_e.log`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every finite/testbed statement is separated from actual 4D SU(2) Wilson.

---

## 0. Verdict card

1. **ERRATUM + corrected theorem (`PROVED` finite algebra; `COUNTEREXAMPLE` to the displayed block identity).** The repeated claim in a prior report §1.1, a prior report §2.2, a prior report §1.1 (and a prior report §2.1 usage) that on the gauge-variant complement `A'^⊥` one has `U^*=0`, `Q=0`, `P=I`, `T_c=0` is **false** in general, already in their own 1D/2D Z2 models. `Range(U)` contains non-gauge-invariant coarse characters `F∘c`; explicitly in the 2D `4×2→2×1` toy, `S={h(0,0),h(1,0)}` (a coarse horizontal link lift) has `χ_S ∈ A'^⊥` and `Qχ_S=χ_S`, `Pχ_S=0`, `T_cχ_S=χ_S≠0`; same in 1D for `S={link0,link1}`. Exact splitting is **four-block**:
   \[
   L^2(\mu')=[U A'^c]\oplus H_\perp\oplus W\oplus K_g,\qquad
   W:=U\bigl((A'^c)^\perp\bigr),\quad K_g:=A'^\perp\cap(\operatorname{Range}U)^\perp ,
   \]
   with `Q=I,P=0,T_c=UL_cU^*` on `W`, and `Q=0,P=I,T_c=0` on `H_⊥⊕K_g`. On `A'^⊥=W⊕K_g` the full-space inequality is the coupled 2×2 Schur inequality (Theorem 1 below); in Abelian Walsh models `L'` is diagonal so it decouples into an extra `C_A` floor and an extra **`C_B` floor** `C_B ≥ max_{F∈(A'^c)^⊥} E^c_n(F)/E'_{n'}(F∘c)`. The earlier one-line formula `full ⇔ GI ∧ C_A≥1/λ_min^⊥` misses this `C_B` constraint (and the `W-K` Schur coupling for non-diagonal `L'`). In the 1D/2D product-Haar tests the extra `C_B` floor is `2/3` (1D) and `1` (2D), so the previously quoted frontiers `(1,1)` survive **for different reasons**; the proof route/formula must be corrected.

2. **Exact rational positive-β separation replicated independently (`PROVED` rational arithmetic; `NUMERICAL`/`OPEN` for GI side).** In the prior report 2D Z2 Wilson toy (`4×2→2×1`, `b=2`, `n'=2,n=1`, `f=(-1)^{U_e}` for non-path link `e=v(1,0)`), `E[f|c]=0`, `T_cf=0`, so full-space H2 needs `C_A≥1/E'(f)`. Exact rational enumeration gives new closed rational values (independent method, exact `Fraction` weights `∏_p(q+p s_p)` at `m=p/q=tanhβ`):
   | `m=tanhβ` | `E'(f)` exact | decimal | `1/E'` (full-space `C_A` floor) |
   |---:|---|---:|---:|
   | 0 | `1` | 1.000000 | 1.000000 |
   | 1/2 | `20389/23387` | 0.871809124727 | 1.147040071 |
   | 2/3 | `41724223/55306321` | 0.754420511898 | 1.325520693 |
   | 4/5 | `58364349907/93689539307` | 0.622954817995 | 1.605252855 |
   | 9/10 | `15948550830413791/29847659753661841` | 0.534331701783 | 1.871496669 |
   Thus `1/E'(m)>1` for every tested `0<m<1`, `E'(m)` decreases to `1/2` (consistent with a prior report's float table `E'(0.5)=0.891454832`, `E'(1)=0.662490682`, `E'(2)=0.504432188`). Combined with a prior report's `C_A^{inv}=1.0000000` (floating power iteration), this is a genuine positive-β local-gauge counterexample to full-vs-invariant equivalence; the invariant value and an all-β proof remain `OPEN`.

3. **Toron/flux sector exact tables recomputed (`PROVED` formulas + `NUMERICAL` evaluation).** For the constant-holonomy rotor on `T^3/Z2` with `(Z_2)^3` flux sectors `e=0..7`, exact Weyl-even sector traces are `θ_e(x)=½ S_0(x)^{3-|e|}S_1(x)^{|e|}+½δ_{e,0}`, `S_0=θ_3(4x)`, `S_1=θ_3(x)-θ_3(4x)`. At `x=0.25`: `(w=0,1,2,3)=(3.28502812, 8.35335594, 8.35162787, 2.78330005)`, sum `22.7733119873=½(θ_3(x)^3+1)`, `p_0=0.14424903`, `Q=6.93245572`, `X=3.125589`, `logQ=1.936214`; at `x=1`: `p_0=0.32175817`, `Q=3.10792421`, `X=1.189375`, `logQ=1.133955`. In all cases `X=log Q+log Z_0^{norm}≥log Q` holds exactly (`Z_0^{norm}=θ_0`); zero-flux excited trace `=½(θ_3(4x)^3−1)`. Parity shell table `m=1..12` verified: `w=1` first at `m=1`, `w=2` at `m=2`, `w=3` at `m=3`, zero-flux `w=0` first at `m=4` (`m=4,8,12` only), confirming the factor-4 zero-flux gap and that `cosα_1` low-K covariance lives only in `w=1` sectors. 2D SU(2) heat-kernel flux sectors (`Z_0=Σ_{even m}e^{-tm(m+2)}`, `Z_1=Σ_{odd m}…`) verify `X=log Q+log Z_0`, `X≥log Q`, twist ratio `r=(Z_0−Z_1)/Z=2p_0−1`; root `s*=2.1225989508` (m=1 root `2.1225989154`) independently reproduced.

4. **Low-K covariance audit: gauge artifact vs physical covariance (`PROVED` algebra + `NUMERICAL` checks).** Free-Maxwell axial coarse covariance has exact transverse eigenvalue `λ_T(L,m^2)=¼[f(A)+f(4−A)]`, `A=4sin²(π/2L)`, `f(u)=1/(u+m²)+2/(u+4+m²)+1/(u+8+m²)`; massless expansion `λ_T=L²/(4π²)+31/96−103π²/(11520L²)+O(L^{-4})`; massive limits `m²=1→98/195`, `m²=10→152/1155`; corner `2/(8+m²)≤1/4`. The `L²/(4π²)` growth is **gauge-variant** link covariance (link `A`); the gauge-invariant field strength `F=dA` covariance is `K²λ_T→1=O(1)` (table: `1.0124,1.0031,1.0008,1.00019` at `L=32,64,128,256`). Thus low-K `L²` growth is not a physical obstruction in `A'`; physical obstructions are gauge-invariant fibre/toron modes (e.g. hidden holonomy cycles, compact holonomy, transverse field-strength covariance not lifted by compression). This sharpens a prior report §2.4/a prior report §3 scope.

5. **Gauge-artifact vs physical-obstruction criterion (Theorem 2, `PROVED` finite algebra).** For `(C_A,C_B)` let `M= L'−C_A^{-1}P−C_B^{-1}T_c` on mean-zero `L²(μ')`. Then the full-space H2 inequality holds iff `M⪰0` on all four blocks; the **physical** H2 inequality (Def. 99) holds iff its compression `M_{A'}⪰0` (equivalently `M` on `A'=UA'^c⊕H_⊥`); a violation is a **gauge artifact** iff `M_{A'}⪰0` but `M` fails on `A'^⊥` (equivalently the negative direction has nonzero component in `A'^⊥`; in Abelian Walsh, a non-cycle character `S`); it is a **physical obstruction** iff `M_{A'}` has a negative direction (fibre `H_⊥` or coarse comparison/leakage in `UA'^c`). In toron/flux diagnostics the same test separates gauge/normal/Weyl-odd modes from physical flux-sector modes: retain only states and observables surviving centre+Weyl projection and restrict trace to `A'`; the `w=0`-only projection is a sector restriction (not gauge), and `P_0 cosα_1 P_0=0` shows zero-flux restriction kills physical low-K covariance rather than removing a gauge artifact.

6. **Actual 4D SU(2) Wilson status unchanged (`OPEN`).** `(H2)` on `A'` at `β_W>0`, `(BL)`, `(X_avg)`, `(H1)`, nonperturbative toron `V_eff`, `(B°)`/`E`, mass gap remain open; no breakthrough claim. External comparators (Francescato 3D SU(2), Misumi `R²×T²` flux sector, Goldstein-Guevara 3D abelian Higgs) remain non-4D/conditional context only.

---

## 1. Theorem 1 - exact four-block compression (proof)

Let `μ'` be a gauge-invariant probability measure on a finite lattice with compact/finite gauge group `G`, `c` a gauge-equivariant surjective block map with `c_*μ'=μ^c`, and let `ρ` be the induced coarse gauge action (`c(g·U)=ρ(g)·c(U)`, `ρ` surjective). Define `U:L^2(μ^c)→L^2(μ')`, `UF=F∘c`, `Q=UU^*` (coarse conditional expectation), `P=I−Q`, `L'=n'^{-d}Σ_x(I−P'_x)`, `L_c=n^{-d}Σ_y(I−P^c_y)`, `T_c=UL_cU^*`. Let `A'=L^2(μ')^{G}` (gauge-invariant functions) and `A'^c=L^2(μ^c)^{G_c}`.

**Lemma 1.1 (`PROVED`).** `U` is an isometry (`U^*U=I`), `U A'^c⊂A'`, `U^*A'⊂A'^c`, and
\[
A'=U A'^c\oplus H_\perp,\quad H_\perp:=A'\cap\ker U^*,\qquad
A'^\perp=W\oplus K_g,\quad W:=U\bigl((A'^c)^\perp\bigr),\quad K_g:=A'^\perp\cap\ker U^* .
\]
Moreover `Q=UU^*` is the orthogonal projection onto `Range(U)=U A'^c\oplus W`; on `H_⊥⊕K_g`, `Q=0,P=I,T_c=0`; on `W`, `Q=I,P=0`, and `T_c=U L_c U^*` is unitarily equivalent to `L_c|_{(A'^c)^\perp}`. Both `A'` and `A'^\perp`, hence `A'`, are reducing for `P,Q,T_c,L',M_x,D_x,S,A`.

*Proof.* `U` is isometric since `⟨F∘c,G∘c⟩_{μ'}=⟨F,G⟩_{μ^c}`. Equivariance plus surjectivity of `ρ` gives `F∈A'^c ⇔ UF∈A'`; and `f∈A' ⇒ U^*f=U^{-1}U^*f` is coarse invariant (change variables `U→g·U` and `c→ρ(g)c`). Hence `U A'^c⊂A'` and `U^*A'⊂A'^c`. Orthogonality `U A'^c ⟂ U(A'^c)^⊥` follows from `U^*U=I`; `H_⊥` and `K_g` are the kernels of `U^*` inside `A'` and `A'^⊥`. `Q=UU^*` is the orthogonal projection onto `Range(U)` because `U` is isometric. The commuting assertions for `P'_x,Q,L',T_c` are the standard equivariance/conditional-expectation identities (`QUOTE`/`PROVED` a prior report). ∎

**Remark (erratum).** Since `U(A'^c)^⊥` is nonzero whenever a coarse non-invariant character has nonzero lift (e.g. a single coarse link on a torus of side `L≥2` whose straight path has nonzero boundary), `Q` is nonzero on `A'^⊥`. Explicit counterexample: 2D `4×2→2×1`, coarse `h`-link `l_0={h(0,0),h(1,0)}`; `χ_{l_0}` depends only on `c`, has fine boundary `{(0,0),(2,0)}≠0`, hence `χ_{l_0}∈A'^⊥`, while `Qχ_{l_0}=χ_{l_0}`, `Pχ_{l_0}=0`, `E^c_n(l_0)=1`, `T_cχ_{l_0}=χ_{l_0}` (`checks.log` §A; 1D witness `S={link0,link1}`). So `Q=T_c=0` on `A'^⊥` is refuted.

**Theorem 1.2 (exact full-space H2 criterion, `PROVED`).** On mean-zero spaces, writing `L'` in the block decomposition `A'⊕A'^⊥` and on `A'^⊥=W⊕K_g` as
\[
L'=\begin{pmatrix}L'_{WW}&L'_{WK}\\L'_{KW}&L'_{KK}\end{pmatrix},
\]
the full-space inequality `(1/C_A)P+(1/C_B)T_c⪯L'` is equivalent to the conjunction of:
1. the gauge-invariant compressed inequality `C_A^{-1}P+C_B^{-1}T_c⪯L'` on `A'` (Def. 99 H2);
2. the pure-fibre/fibre block positivity `L'_{KK}−C_A^{-1}I_{KK}⪰0` on `K_g⊕H_⊥`;
3. the Schur-complement inequality on `W`:
   \[
   \frac1{C_B}T_c\big|_W\ \preceq\ L'_{WW}-L'_{WK}\bigl(L'_{KK}-C_A^{-1}I\bigr)^{-1}L'_{KW}.
   \]
In particular, in any Abelian character basis where `L'` is diagonal (all Z2 product-Haar tori), `L'_{WK}=0` and the three conditions decouple; on `A'^⊥` they give exactly
\[
C_A\ \ge\ \frac{1}{\min_{S\in K_g}E'_{n'}(S)},\qquad
C_B\ \ge\ \max_{F\in(A'^c)^\perp}\frac{E^c_n(F)}{E'_{n'}(F\circ c)} .
\]
*Proof.* `P` and `T_c` are block diagonal on `A'⊕(W⊕K_g)` by Lemma 1.1, with `P=I,T_c=0` on `K_g⊕H_⊥` and `P=0` on `W`. Applying the positivity of the 2×2 block matrix and the Schur complement on `W` yields (2)-(3); on `A'` it is condition (1). In the diagonal Walsh basis the blocks are coordinate subsets, so the quadratic form is the character-wise inequality `1_{S∉im L}/C_A + 1_{S∈im L}E^c(A)/C_B ≤ E'_{n'}(S)`, whose extrema are the displayed floors. ∎

**Exact Walsh testbed tables (`PROVED`, `checks.log` §A).** `1D Z2 4→2` (`E=4,V=4`, cycle dimension 1, `|im L|=4`): GI block cycles not in `imL`: none (`C_A` free); GI `C_B` floor `1`; coarse non-invariant `W` block `C_B` floor `2/3` (`S={0,1}`, `E'=3/2`, `E^c=1`); pure `K_g` `C_A` floor `1`; full frontier `(C_A,C_B)=(1,1)`. `2D Z2 4×2→2×1` (`E=16,V=8`, 512 cycles, `|imL|=16`): GI `C_A` floor `1` (min `E'=1` on cycle not `imL`), `C_B` floor `1`; `W` block `C_B` floor `1` (noncycle coarse lifts can attain `E^c=E'`); `K_g` `C_A` floor `1`; full frontier `(1,1)`. Thus the the prior campaign frontiers happen to be correct in these two toys, but the stated general reduction is not; the `W` block is nonzero and can dominate for other measures/geometries (open search).

---

## 2. Positive-β 2D Z2 Wilson witness: exact rational certification

Model exactly as prior reports: fine `4×2` torus, coarse `2×1`, straight-path blocks based at even coordinates, fine cube `n'=2`, coarse cube `n=1`, Wilson weight `W(U)=∏_p(1+m s_p(U))` (`m=tanhβ`, constant factor dropped), `f=s_e=(-1)^{U_e}` with `e=v(1,0)` non-path vertical link. `E[f|c]=0` and `T_cf=0` by the residual gauge symmetry fixing `c`; `P f=f`. Since `f^2=1`, `E[Var(f|F'_x)]=1−E[(E[f|F'_x])^2]`, and only the four cubes containing `e` contribute; `E'(f)=¼Σ_x E[Var(f|F'_x)]`. Exact enumeration over all `2^{16}` configurations with integer weights `∏_p(q+p s_p)` at `m=p/q` gives the table in §0(2) (`exact_e.log`, `checks.log` §B). Values satisfy `E'(0)=1`, `E'(1/2)<1`, monotone decreasing on tested rationals, all `>1/2`; independent of a prior report's floating code and exact at the five displayed rational points. Full-space H2 on `f` forces `C_A≥1/E'(m)>1` for every `0<m<1` tested (and a prior report's float table shows all `β>0`); GI `C_A^min=1` at `β=0,1,2` remains a numerical power-iteration result (`NUMERICAL`; exact certification for the 512-dim orbit operators would be the next step).

---

## 3. Toron/flux sector diagnostics and parity selection

### 3.1 `T^3/Z2` rotor flux traces (`PROVED` identities; table numeric)

With `θ_3(x)=Σ_{n∈Z}e^{-xn²}`, `S_0=Σ_{n even}e^{-xn²}=θ_3(4x)`, `S_1=Σ_{n odd}e^{-xn²}=θ_3(x)−θ_3(4x)`, the `(Z_2)^3` flux sectors have Weyl-even traces
\[
\theta_e(x)=\tfrac12 S_0(x)^{3-w(e)}S_1(x)^{w(e)}+\tfrac12\delta_{e,0},\qquad w(e)=|e|.
\]
Summing over `e` gives `½(θ_3(x)^3+1)`, the full Weyl-even trace; `e=0` gives `½(θ_3(4x)^3+1)` (vacuum + zero-flux excited `½(θ_3(4x)^3−1)`); `w=1` sectors vanish at `x→0` except through `S_1=O(e^{-x})`, and `m=1` shell lives entirely in `w=1` (`checks.log` §C). Flux-purity identity `X=log Q+log Z_0^{norm}`, `Q=1/p_0`, `Z_0^{norm}=θ_0`, holds to `1e-12` at `x=0.25,1.0`; explicitly `p_0=0.14424903`, `X=3.125589≥logQ=1.936214` at `x=0.25` and `p_0=0.32175817`, `X=1.189375≥logQ=1.133955` at `x=1`. This is a **sector-restriction effect**, not a gauge artifact: physical fundamental-holonomy covariance `⟨0|cosα_1|k=(±1,0,0)cos⟩=1/√2` is carried by `w=1` sectors and zero in the zero-flux projection.

### 3.2 2D SU(2) heat kernel flux sectors (`PROVED` formulas)

Using `χ_m(−h)=(−1)^mχ_m(h)`, even/odd `m` are trivial/nontrivial centre-flux sectors: `Z_0(t)=Σ_{m even}e^{-tm(m+2)}`, `Z_1(t)=Σ_{m odd}e^{-tm(m+2)}`, `Z=Z_0+Z_1`, `p_0=Z_0/Z`, `Q=1/p_0`, twist ratio `r=(Z_0−Z_1)/Z=2p_0−1`. Table: `t=0.5`: `p_0=0.62458710`, `X=0.821456`, `logQ=0.470664`; `t=1`: `p_0=0.69639873`, `X=0.490947`, `logQ=0.361833`; `t=3`: `p_0=0.90504561`, `X=0.102231`, `logQ=0.099770`. `X=logQ+log Z_0` exact; threshold root `s*=2.1225989508` matched the prior campaign's value (m=1 root `2.1225989154`). All flux-purity checks PASS.

---

## 4. Free-Maxwell low-K covariance and gauge-invariant observable test

Axial mode `K=(2π/L,0,0,0)`, `A=4sin²(π/2L)`, `B=4−A`, `f(u)=1/(u+m²)+2/(u+4+m²)+1/(u+8+m²)` gives exact transverse eigenvalue `λ_T(L,m²)=¼[f(A)+f(4−A)]` (`PROVED` algebra, a prior report §3; independently recomputed). Checks: `λ_T(8..128)=1.94300359,6.80714865,26.26105482,104.07578725,415.33447948`; `λ_T/L²→1/(4π²)=0.02533030`; constant extraction `c_0=0.32291633→31/96`; massive `m²=1→98/195=0.50256410`, `m²=10→152/1155=0.13160173`; corner `2/(8+m²)=1/4,2/9,1/9≤1/4`. Crucially `K²λ_T→1.00019` at `L=256` (`1.0124,1.0031,1.0008,1.00019` for `L=32..256`): the gauge-invariant field-strength covariance is `O(1)`, whereas the gauge-variant link covariance grows as `L²/(4π²)`. Classification: link `L²` growth is a **gauge artifact** in `A'^⊥` (longitudinal/pure-gauge); physical low-K obstruction must be sought in `A'` (compact holonomy/toron modes, fibre `H_⊥`) and is `OPEN` for actual Wilson (the `(GI-LM)` tensor-square transfer).

---

## 5. Gauge-artifact vs physical-obstruction criterion (Theorem 2)

For fixed `(C_A,C_B)` define the H2 defect operator `M=L'−C_A^{-1}P−C_B^{-1}T_c` on mean-zero full `L²(μ')`, and its compression `M_{A'}=Π_{A'}MΠ_{A'}`. Then (`PROVED` finite algebra):

- (`PROVED`) Full-space H2 holds iff `M⪰0`; Def. 99 physical H2 holds iff `M_{A'}⪰0`.
- A violation with `M_{A'}⪰0` and `inf σ(M)<0` is a **gauge artifact**: it lives in `A'^⊥` (in Walsh coordinates, a non-cycle `S`; explicit 1D `S={0,1}`, 2D `S={h(0,0),h(1,0)}` with `C_B`-block constraints `2/3`, `1`), and disappears under gauge compression.
- A violation with `M_{A'}` not nonnegative is a **physical obstruction**: either a fibre-direction (`H_⊥`) deficit or a coarse-comparison/leakage deficit on `UA'^c`. In Walsh coordinates it is a cycle character `S`; the positive-β a prior report toy has physical-side `C_A^{full}−C_A^{inv}>0` from `A'^⊥` single-link, i.e. gauge artifact in full space, while the invariant frontier stays `C_A^{inv}=1` (numerical).
- Toron/flux dictionary: retain `A'` (gauge orbits), project to centre+Weyl-even sector; toron/flux zero modes (e.g. `w=1` sectors, hidden vertical winding loops) are **physical** (nonzero in `A'`, visible to gauge-invariant observables). Zero-flux restriction or Weyl-odd projection removes physical covariance (`P_0 cosα_1 P_0=0`), not gauge; pure-gauge longitudinal/normal modes are removed by compression to `A'` and are not physical obstructions.

Application to actual 4D Wilson diagnostics: any claimed H2/BL/toron obstruction computed on full link space must report its projection to `A'`; if the witness is a non-cycle character or uses `Q=T_c=0` on `A'^⊥`, it is a gauge artifact. Conversely, a cycle/toron witness (e.g. plaquette class function, noncontractible holonomy, `w=1` sector) is physical and cannot be removed by compression; its actual Wilson control remains the open problem.

---

## 6. Files, logs, credits, OPEN

- `REPORT.md` - this report.
- `checks.py` → `checks.log`: 34 PASS / 0 FAIL, pure Python 3 stdlib; contains exact Walsh 1D/2D decomposition, exact rational `E'`, rotor/SU(2) flux tables, low-K formulas.
- `exact_e.py` → `exact_e.log`: exact `Fraction` enumeration of `E'(m)` on the 2D Z2 Wilson toy.
- Internal inputs: prior reports reports (read-only), a prior report `H2_GAUGEPROJ`, a prior report, a prior report synthesis; external credit lines follow a prior report (Shoal, the external public package `yang-mills-group/YM` Apache-2.0, Alpöge-Sussman cite-only no licence, Francescato Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0, Misumi arXiv:2612.00849, Goldstein-Guevara Apache-2.0/Hexagon CC-BY-4.0, Piazza-Shen, Shen, Nissim, Smith, da Silva Jr, rStation/arhancanli/Yi Yu cite-only; no unlicensed material copied).
- **Open:** actual 4D SU(2) Wilson `(H2)` on `A'` at `β_W>0`, uniform fibre/Schur data, relative `(X_avg)_gi`/`(BL_gi)`, all-tori `(H1)`, compact-`A'` low-K mode `(GI-LM)`, near-flat toron potential and `(B°)`/`E`/mass gap; a non-product family where the corrected `W`-block `C_B` constraint is strictly active; exact rational certification of `C_A^{inv}` at positive β; universal `‖S‖` full/invariant equality.
- **Labels:** Theorem 1/2 and exact tables `PROVED` (finite algebra/models); E' table `PROVED` exact rationals; positive-β GI `C_A=1` `NUMERICAL`; free-Maxwell low-K `PROVED` algebra/`NUMERICAL` checks; actual 4D Wilson all `OPEN`; no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
