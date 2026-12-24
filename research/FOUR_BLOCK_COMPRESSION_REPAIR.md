# earlier report - Four-block gauge compression repair, exact Walsh floors, and repaired positive-beta 4D separation

**Slot:** earlier report (Exploitation Reserve, C14/C15: gauge compression/higher chaos) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; finite/testbed and finite-volume perturbative results are separated from actual 4D infinite-volume Wilson claims.

---

## 0. Verdict card

1. **Four-block compression theorem (`PROVED`, replaces the false display `Q=0,P=I,T_c=0` on all of A'^⊥).** For any finite lattice, gauge-invariant probability law `μ'`, and gauge-equivariant block map `c` with surjective `ρ`, define `A'=L²(μ')^G`, `A'^c=L²(μ^c)^{G_c}`, `U F=F∘c`, `Q=UU*`, `P=I−Q`, `T_c=U L_c U*`.
   \[
   A'=U A'^c\oplus H_\perp\ (H_\perp=A'\cap\ker U^*),\qquad
   A'^\perp=W\oplus K_g,\quad W:=U((A'^c)^\perp),\quad K_g:=A'^\perp\cap\ker U^*.
   \]
   On `W`: `Q=I,P=0,T_c=U L_cU*≅L_c|_{(A'^c)^\perp}≠0` in general. On `H_⊥⊕K_g`: `Q=0,P=I,T_c=0`. `L'` reduces `A'⊕A'^⊥` (commutes with gauge averaging) but **does not** preserve `W` or `K_g` separately in general: `L'_{WK}` can be nonzero. The displayed identities in earlier report/240/243/250/251 are `COUNTEREXAMPLE` (exact 1D/2D Z2 Walsh witnesses below; earlier report X2 was right).
2. **Exact corrected full-space frontier (`PROVED`).** On `A'^⊥=W⊕K_g`, with `L'` block matrix `[[A,B],[Bᵀ,C]]` (`A=L_WW>0` for positive laws), full H2 holds iff GI H2 holds on `A'` **and** the `A'^⊥` block matrix
   \[
   \begin{pmatrix}A-C_B^{-1}T_W & B\\ B^T & C-C_A^{-1}I_{K_g}\end{pmatrix}\succeq0.
   \]
   Equivalently, writing `S_{C_A}:=A-B(C-C_A^{-1}I)^{-1}B^T`:
   \[
   C-C_A^{-1}I\succ0,\qquad S_{C_A}-C_B^{-1}T_W\succeq0 .
   \]
   For `C_B→∞` the true `C_A` threshold is `1/λ_min(S)` with `S:=C-B^\top A^{-1}B`; for fixed `C_A` the true `C_B` floor is
   `λ_max(S_{C_A}^{-1/2}T_W S_{C_A}^{-1/2})`. This depends on `C_A` and is absent from the old one-line formula `C_B^{min,full}=C_B^{min,gi}`.
3. **Old λ_min^⊥ floor is structurally wrong whenever `L'_{WK}` couples (`PROVED` algebra).** `λ_min^⊥:=inf σ(L'|_{A'^⊥})` (old quantity) satisfies
   \[
   \lambda_{\min}^\perp\le \lambda_{\min}(S),\qquad
   \lambda_{\min}(S)=\lambda_{\min}\big(C-B^\top A^{-1}B\big),
   \]
   with strict inequality on a minimizing direction whenever `B k_min≠0`. Hence the old `C_A` floor `1/λ_min^⊥` is `≥` the true pure-fibre floor `1/λ_min(S)`, strictly larger under coupling; the old formula can exclude feasible pairs with `C_A` in between. (Old formula may coincide accidentally on special diagonal/decoupled models.)
4. **Exact certified Walsh tables (`PROVED` exact rational computation, `certify_walsh.py`, 11 PASS/0 FAIL).** Independent exact enumeration on 1D Z2 `4→2` and 2D Z2 `4×2→2×1` (`b=2,n'=2,n=1`, product Haar):
   - 1D: cycles incl. 0 = 2, `|imL|=4` (incl. 0), `W=2`, `K_g=12`; `W` witnesses `S=0011,1100` with `Qχ_S=χ_S,Pχ_S=0,T_cχ_S≠0`; `E'` min on `W` = `3/2`, on `K_g` = `1`, `GI C_B=1`, `W C_B=2/3`, exact `(C_A^{min,full},C_B^{min})=` `C_A≥1,C_B≥1` (old formula happens to match because `W_min=3/2>K_min=1`).
   - 2D: cycles incl. 0 = `512`, `|imL|=16`, `W=8`, `K_g=65016`; `W` min `E'=3/2`, `K` min `E'=1`, `GI C_B=1`, `W C_B=1` (witness `S=2577,A=9,E'=2,E^c=2`), exact full frontier `(1,1)`; old λ_min^⊥=`1` coincides here for structural reasons (`W_min≥K_min`, `W_CB≤GI_CB`), **not** because the old block identities hold.
5. **Repaired positive-beta 4D SU(2) Wilson finite-torus separation (`PROVED`, finite-volume perturbative; proof of earlier report repaired).** earlier report's conclusion survives its invalid old-formula step. Key lemma (`PROVED`): in the straight-path `b=2` 4D block map, every single-fine-link class function `f` is exactly in `K_g=A'^⊥∩ker U^*` (an internal-vertex centre gauge transformation in `ker ρ` flips `f` and leaves `c` fixed; for SU(2) take `−I` at the internal vertex of the coarse link pair, product unchanged). For the standard Wilson torus and any proper cubes, the normalized single-link Rayleigh quotient `ρ(β):=⟨f,L'f⟩/‖f‖²` satisfies `ρ(β)=1−(3/(4n'^4))β²+O(β³)<1` for small `β>0`. Since on `K_g`, `P=I,T_c=0`, the pure `K_g` quadratic `⟨f,L'f⟩−C_A^{-1}‖f‖²` is negative for all `C_A<1/ρ(β)` and **every** `C_B>0`; hence
   \[
   C_A^{\min,\mathrm{full}}(\beta)\ge 1/\rho(\beta)=1+\frac{3}{4n'^4}\beta^2+O(\beta^3)>1.
   \]
   Together with the unchanged small-β GI trial (`C_A^{min,gi}<1`, `C_B>1`, analytic positivity on finite-dimensional `A')`, this gives `C_A^{min,gi}(β)<1<1/ρ(β)≤C_A^{min,full}(β)` for `0<β<β_0`, with `C_B^{min,full}=C_B^{min,gi}` only on the GI sector and the exact `W⊕K_g` conditions above. Finite-volume/small-beta only; no thermodynamic, infinite-volume, or mass-gap claim.
6. **Consumer corrections (`PROVED` algebra).** Any mass-gap routeI / `(H2)` / `(BL)` / `(X_avg)` consumer that used `A'^⊥` as all pure-gauge with `Q=0,T_c=0` must replace it by `A'^⊥=W⊕K_g`: only `K_g⊕H_⊥` is `C_A`-only pure-gauge; `W` carries the coarse non-invariant block and `T_c` without `P`. In particular `D(f)=D(Πf)+⟨f_⊥,(L'−C_A^{-1}I)f_⊥⟩` (earlier report Theorem B1-1) is false on `W`; correct split is `D(f)=D_A'(Πf)+D_{W⊕K_g}(f_⊥)`. The `(1,1)` `S_full` equivalence needs the full `W⊕K_g` Schur condition, not `C_A≥1/λ_min^⊥`. Actual 4D Wilson uniform `H2` on `A'`, `(BL)`, `(X_avg)`, `(H1)`, toron fluctuations, `E`, mass gap remain `OPEN`; no breakthrough claim is made.
7. **Conflict adjudication.** earlier report (X2) is correct that `Q≠0,T_c≠0` on `A'^⊥` and that the four-block decomposition is needed; earlier report/240/243/250/251 repeated the false `Q=T_c=0` identity. earlier report's exact `2×2→1×1` toy has trivial coarse gauge action (`L=1`), hence `W=0`, so its own formula is valid there but cannot be quoted as general. earlier report's Theorem 1(1) proof via `λ_min^⊥` was invalid but the theorem is salvaged by the `K_g` single-link lemma above; earlier report Theorem B1-1 needs the same correction. earlier report's open search for a strict non-product `W`-floor crossing remains `OPEN` (our 4×2 Wilson numerical check gave `W_direct=1.014869888<W_schur=1.019536020<GI_true=1.124513619` at `m=tanhβ=1/2`, i.e. Schur coupling is nonzero and active but did not cross GI; `NUMERICAL`, not certified).
8. **Labels final.** Four-block decomposition/corrected frontier/λ_min inequality/Walsh exact tables/repaired 4D finite-torus separation: `PROVED` (finite/exact or finite-volume perturbative). False `Q=T_c=0` on `A'^⊥` and old proof-step formula: `COUNTEREXAMPLE` as displayed block identities; old general frontier formula `OPEN`/not established as an identity (not needed here). 4×2 Wilson `W_direct<W_schur<GI` values: `NUMERICAL`. Actual 4D SU(2) Wilson `(H2)` on `A'`, uniform constants, toron dynamics, mass gap: `OPEN`.

---

## 1. Proof of the four-block theorem (`PROVED`)

Let `Ω=G^E`, `μ'` gauge-invariant, `c:Ω→Ω_c` gauge-equivariant with `ρ:G^V→G_c^{V_c}` surjective, `μ^c=c_*μ'`. `U F=F∘c`; `⟨UF,UG⟩_{μ'}=⟨F,G⟩_{μ^c}` gives `U` isometry, `U^*U=I`, `Q=UU*` orthogonal projection onto `Ran U`.

- `F∈A'^c ⇒ UF∈A'` by equivariance; if `f∈A'`, then `U^*f` is coarse gauge-invariant: for `h∈G_c`, choose `g` with `ρ(g)=h`; invariance gives `⟨U^*f,h·G⟩=⟨f,U(h·G)⟩=⟨f,g·UG⟩=⟨f,UG⟩`. Hence `U^*A'⊂A'^c`.
- `A'=U A'^c⊕H_⊥`: for `f∈A'`, `f=UU^*f+(f-UU^*f)` with first in `U A'^c`, second in `A'∩ker U^*`; orthogonality from `U^*U=I`; uniqueness as `U^*|_{UA'^c}` is inverse of `U`.
- `A'^⊥=W⊕K_g`, `W=U((A'^c)^⊥)`, `K_g=A'^⊥∩ker U^*`: `W⊥A'` because for `F∈(A'^c)^⊥`, `g∈A'^c`, `⟨UF,Ug⟩=⟨F,g⟩=0`, and for `h∈H_⊥⊂ker U^*`, `⟨UF,h⟩=⟨F,U^*h⟩=0`. `W⊥K_g` since `K_g⊂ker U^*`. For `f∈A'^⊥`, write `f=Qf+(I−Q)f`; `Qf=U(U^*f)`, and `U^*f⊥A'^c` (⟨U^*f,g⟩=⟨f,Ug⟩=0), so `Qf∈W`; `(I−Q)f∈A'^⊥∩ker U^*=K_g`; orthogonality gives direct sum.
- `Q,P,T_c`: `Q=I` on `W`, `Q=0` on `K_g⊕H_⊥` (since `W=U((A'^c)^⊥)⊂Ran U` and `K_g,H_⊥⊂ker U^*=Ran U^⊥`). Thus `P=I−Q=0` on `W`, `P=I` on `K_g⊕H_⊥`. `T_c=U L_c U*`: `U*` kills `K_g⊕H_⊥` and maps `A'^⊥` to `(A'^c)^⊥` on `W`; `T_c|_W` is unitarily equivalent to `L_c|_{(A'^c)^⊥}` and `T_c=0` on `K_g⊕H_⊥`. `L'` commutes with fine gauge averaging (conditional expectations `P'_x` commute with site gauge action), so `A'⊕A'^⊥` reduces `L'`; no claim that `W` or `K_g` reduces `L'`. ∎

**Exact frontier.** On `A'`, H2 is Def. 99 (GI inequality on `A'`). On `A'^⊥=W⊕K_g`, with `L'=[[A,B],[Bᵀ,C]]`, `P=diag(0,I_K)`, `T_c=diag(T_W,0)`, positivity of `L'−C_A^{-1}P−C_B^{-1}T_c` is exactly the displayed block condition. For `A≻0`, Schur complement in the `W` block gives `C−C_A^{-1}I≻0` and `A−C_B^{-1}T_W−B(C−C_A^{-1}I)^{-1}Bᵀ⪰0`. For `C_B→∞`, this requires `C_A^{-1}≤λ_min(C−BᵀA⁻¹B)`. By choosing `k` attaining `λ_min(S)`, `w=-A^{-1}Bk`, `f=w+k`, `w⊥k` gives `λ_min^⊥≤fᵀL'f/||f||²≤kᵀSk/||k||²=λ_min(S)`, strict if `Bk≠0`. ∎

---

## 2. Exact rational Walsh certification (`certify_walsh.py` → `certify_walsh.log`)

Pure Python 3 stdlib, exact `Fraction`; deterministic, reads no external files; 11 PASS / 0 FAIL.

| model | `E,V` | cycles incl 0 | `|imL|` | `W` dim | `K_g` dim | GI `C_B` floor | `W` `C_B` floor | `W` min `E'` | `K` min `E'` | old `λ_min^⊥` | true full frontier |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1D Z2 `4→2` | 4,4 | 2 | 4 | 2 | 12 | 1 | `2/3` | `3/2` | 1 | 1 | `C_A≥1,C_B≥1` |
| 2D Z2 `4×2→2×1` | 16,8 | 512 | 16 | 8 | 65016 | 1 | 1 | `3/2` | 1 | 1 | `C_A≥1,C_B≥1` |

Witnesses: 1D noncycle lifts `S=0b11,0b1100` (coarse `A=0b1,0b10`) give `Qχ_S=χ_S`, `Pχ_S=0`, `E'=3/2`, `E^c=1`; 2D noncycle lifts `S=0b10001,0b11011,...` give `Qχ_S=χ_S,Pχ_S=0`; the `W` floor 2D witness is `S=2577,A=9,E'=E^c=2`. These are exact `COUNTEREXAMPLE`s to `Q=T_c=0` on `A'^⊥`. In both product-Haar models the final `(1,1)` frontier agrees with the old formula only because `W_min E'=3/2>1=K_min` and `W_CB≤GI_CB=1`; the old proof/block identity is false.

---

## 3. Repaired 4D positive-β separation proof (`PROVED`, finite-volume perturbative)

Let `Λ_M` legal 4D torus, `b=2`, `n'=2n≥2`, proper cubes, Wilson `μ_β∝exp((β/2)∑_p χ_{1/2}(U_p))`.

**Lemma (`K_g` single-link).** For every fine link `e`, the mean-zero class function `f=h_e−E h_e` (`h_e=χ_{1/2}(U_e)`) lies in `K_g=A'^⊥∩ker U^*`. Indeed `f` is a nontrivial character under the kernel of `ρ`: take the centre gauge element `−I` at the internal vertex of the straight-path fine pair containing `e` (all other vertices `I`); both fine links of the pair flip sign so the coarse product `U₁U₂` is unchanged (`c` fixed), while `h_e→−h_e` changes sign (for every fine edge this vertex is internal to its coarse pair; for non-base fine edges use a kernel vertex in a transverse odd direction). Hence `U^*f=0` and `f⊥A'`; also `E h_e=0` by gauge invariance. ∎

Using earlier report's exact crossing-plaquette computation, the normalized Rayleigh quotient is `ρ(β)=1−(3/(4n'^4))β²+O(β³)<1` for small `β>0`. Since `p∈K_g`, `P f=f`, `T_c f=0`, so for any `C_A<1/ρ(β)` and **every** `C_B>0`,
\[
\langle f,(L'-C_A^{-1}P-C_B^{-1}T_c)f\rangle
=\langle f,L'f\rangle-C_A^{-1}\|f\|^2<0.
\]
Thus full H2 fails and `C_A^{min,full}(β)≥1/ρ(β)=1+3β²/(4n'^4)+O(β³)>1`. The GI side remains as in earlier report §2.3: at `β=0` the form is positive semidefinite at `(n'/(n'+2),1)`, increasing to `C_A'<1,C_B'>1` makes it strictly positive on finite-dimensional mean-zero `A'`; analyticity preserves this for `β<β_0`. Hence `C_A^{min,gi}(β)<1<1/ρ(β)≤C_A^{min,full}(β)`. This uses only the true `K_g` block and repairs the invalid `λ_min^⊥` step. Finite-volume/small-β only.

---

## 4. Files, reproducibility, credit

- `the working archive report/REPORT.md` (this report).
- `the working archive report/certify_walsh.py` → `certify_walsh.log` (pure stdlib exact Fractions, 11 PASS/0 FAIL; run `python3 certify_walsh.py`).
- `the working archive report/explore_4x2.py`, `gi_floor.py`, `finite_floors.py`, `_search.py`, `explore_fourblock.py` - exploratory float/measure scripts; 4×2 Wilson `m=1/2` check (`GI_B^inf=1.124513619`, `W_direct=1.014869888`, `W_schur=1.019536020`; untwisted, `C_A=∞`; `NUMERICAL` only, not public-claimed as exact).
- Internal credits: earlier report (four-block observation/Walsh counterexample), earlier report/234/236/237, earlier report/240/243/250/251 (claims audited/corrected), earlier report synthesis. External comparator credits unchanged from earlier report (Shoal issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5…` Apache-2.0; Francescato Hexagon `2612.00919v3`/`2612.03348v2` CC-BY-4.0 3D; Misumi arXiv:2612.00849; Goldstein-Guevara Apache-2.0; Alpöge-Sussman cite-only). No external code/text copied.

**Final labels:** four-block theorem / corrected frontier / `λ_min^⊥≤λ_min(S)` / exact Walsh tables / repaired 4D finite-torus small-β separation `PROVED`; old displayed `Q=T_c=0` identities `COUNTEREXAMPLE`; 4×2 Wilson Schur numbers `NUMERICAL`; actual 4D SU(2) Wilson uniform `(H2)`, `(BL)`, `(X_avg)`, toron dynamics, mass gap `OPEN`. No breakthrough claim is made; Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
