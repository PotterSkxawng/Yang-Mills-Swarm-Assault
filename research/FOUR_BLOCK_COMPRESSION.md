# earlier report - Exploitation Reserve: Corrected four-block gauge compression, exact W/K block witnesses, and certified 1D/2D toy frontiers

**Slot:** earlier report (Exploitation Reserve, C14/C15) · **Wave:** report · **Date:** 2026-12-23
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every finite/toy statement is separated from actual 4D SU(2) Wilson; there is no breakthrough claim is made and Clay remains `OPEN`.

---

## 0. Verdict at a glance

1. **Adjudication of a live C15 conflict (`PROVED` theorem + `COUNTEREXAMPLE` to the majority derivation).** earlier report's four-block objection is correct; the claimed two-block formula repeated in earlier report §1, earlier report Thm. 1, earlier report Thm. A, earlier report §1 and earlier report §1 is false in general. The error is the sentence "`Ran U ⊂ A'`" (equivalently "`U` has image in `A'`"): only **coarse gauge-invariant** functions `F ∈ A'^c` lift to fine gauge-invariant functions `UF ∈ A'`. A coarse non-invariant function `F ∈ (A'^c)^\perp` has `UF ∈ A'^\perp`, and because `U` is an isometry, `Q(UF)=UF`, `P(UF)=0`, and `T_c(UF)=U L_c F` need not vanish. The exact orthogonal decomposition is
   \[
   L^2(\mu')=(U A'^c\oplus H_\perp)\oplus (W\oplus K_g),\qquad
   A'=UA'^c\oplus H_\perp,\quad A'^\perp=W\oplus K_g,
   \]
   with `W:=U((A'^c)^\perp)`, `H_\perp:=A'\cap\ker U^*`, `K_g:=A'^\perp\cap\ker U^*`.
   On `A'^\perp`: `Q=I, P=0` on `W`; `Q=0, P=I` on `K_g`; `T_c=UL_cU^*` is zero on `H_\perp\oplus K_g` and unitarily equivalent to `L_c|_{(A'^c)^\perp}` on `W`. The correct full-space H2 criterion is a coupled `W-K_g` block inequality (Theorem 1 below), not `GI ∧ C_A≥1/λ_min^\perp`.

2. **Why the 2x2→1x1 Z2 toy never detected the error (`PROVED` exact observation).** On coarse torus `1x1`, a Z2 gauge transformation flips each self-loop link twice and acts trivially: the coarse gauge group is trivial, so `A'^c=L^2(\mu^c)`, `(A'^c)^\perp=0`, and `W=0`. The exact tables of earlier report/243/250/251 use this toy (or its twisted version), so they are valid tables for a special case with `W=0`; they cannot certify the general two-block theorem.

3. **Explicit positive-weight 1D witness that `Q≠0,P=0,T_c≠0` on `A'^\perp` (`PROVED` exact rational).** 1D Z2 cycle `M=4→L=2`, `n'=2,n=1`, Polyakov weight `w(U)=∏(q+p(-1)^{U_e})` with `(q+p,q-p)=(3,1)` (rational `m=p/q=1/2`, full support, gauge-invariant measure). Let `F(V_0,V_1)=(-1)^{V_0}` on coarse configs and `f_0(U)=F(c(U))=(-1)^{U_0+U_1}`. Exact enumeration on the 16 fine configurations gives
   \[
   f_0\in W\subset A'^\perp,\qquad Q f_0=f_0,\quad P f_0=0,\quad T_c f_0\ne0,
   \]
   with `L_c F_0\neq0` (`L_c F_0=(1/2,-3/2,3/2,-1/2)` on coarse configs `(00,01,10,11)`). This is a direct counterexample to "`Q=0,P=I,T_c=0` on `A'^\perp`". In the same model the `W`-block imposes the nonzero `C_B` constraint `C_B≥R_W:=max_W ⟨f,T_cf⟩/⟨f,L'f⟩=6/7`, while `λ_min^\perp=1` and the gauge-invariant `C_B` floor is `1`; the final frontier is `C_A≥1, C_B≥1` because `R_W=6/7<1`. The exact `W` ratio was certified by rational generalized-eigen PSD `(6/7)L'|_W-T_c|_W ⪰0`; exact `λ_min^\perp=1` by PSD of `L'|_{A'^\perp}-I`; exact `L'` invariance of `W` (zero projection residual). Thus the old proof is wrong even though its numerical frontier happens to coincide in this 1D family (the `W` floor is dominated by the GI floor).

4. **First exact physical 2D Wilson computation of both coarse-domain floors (`PROVED` rational; sub-legal/toy `4×2→2×1`).** On the 2D Z2 `4×2→2×1` Wilson model of earlier report (`b=2`, `n'=2,n=1`, `w(U)=∏_p(q+p s_p)` in integer form, `m=1/2`), the coarse gauge group is nontrivial, `dim A'^c=8`, `dim W=8`. Exact `Fraction` construction of the 16×16 coarse forms `F ↦ E^c(F)=⟨F,L_cF⟩` and `F ↦ E'(UF)=⟨f,L'f⟩` gives exact rational generalized eigenvalues with exact rational nullvectors and exact PSD certificates (`certify_2d_exact.py`, `certify_2d_results.json`):
   \[
   \boxed{\ C_B^{\min,gi}(\infty)=\max_{F\in A'^c_0}\frac{E^c(F)}{E'(UF)}=\frac{273}{257}\approx1.0622568093,\qquad
   R_W=\max_{F\in(A'^c)^\perp}\frac{E^c(F)}{E'(UF)}=\frac{273}{269}\approx1.0148698885.\ }
   \]
   Certificates: `(273/257)E'-E^c ⪰0` on the 7-dim mean-zero invariant basis with exact rational nullvector `(0,1,1,0,0,0,0)` in `A'^c`; `(273/269)E'-E^c ⪰0` on the 8-dim `(A'^c)^\perp` with exact nullvector `(-50625/83521,-50625/83521,1,1,0,0,0,0)`. This independently reproduces the product-Haar limits (`m=0: GI=1, R_W=1`; matches earlier report's `1` in 2D and `2/3` in 1D) and shows that in this physical 2D Wilson toy the corrected `W` block exists and is numerically nonzero (`273/269>1`) but is dominated by the GI `C_B` floor (`R_W<GI_CB`). **Residual OPEN:** a non-product gauge-invariant measure with `R_W>GI_CB` (strict activation changing the frontier).

5. **Explicit full-space failure on `W` (`COUNTEREXAMPLE`, exact rational).** In the same `4×2→2×1`, `m=1/2` model take the coarse non-invariant `F=(-1)^{H_0}` (`H_0` horizontal coarse link at site `(0,0)`), lifted to `f=UF` (`f(U)=(-1)^{U_{0,0,0}+U_{1,0,0}}`). Exact evaluation gives `E^c(F)=1`, `E'(UF)=3/2`, and `Qf=f`, `Pf=0`. Since `P f=0` for every finite `C_A`, the full-space H2 inequality on `f` fails whenever `C_B<E'(UF)/E^c(F)=3/2`; e.g. at `C_B=1/2` the exact defect is `E'(UF)-2E^c(F)=3/2-2=-1/2<0` (all `C_A`). This is a concrete nonzero `C_B` constraint inside `A'^\perp` invisible to the two-block formula.

6. **Corrected theorem and consumer impact.** All mass-gap routeI/mass-gap route consumers must use Theorem 1: full-space H2 is strictly stronger than GI H2 whenever `K_g` or `W` adds a constraint; only the compressed `A'` inequality is physical. In particular, (i) statements "only `A'` blocks physical; pure-gauge modes add a `C_A`-only floor and never a `C_B`/`α_D^{gi}`/`κ^{gi}` cost" (earlier report transfer table) are false as operator statements: the `W` sector contributes a `C_B` (and potentially `C_A`) term in the full-space inequality, even when `T_c=0` on `W` (then only `P=0` vs `P=I` matters); (ii) the `α_D`, `κ` full-space splits `max(gi,⊥)` remain true for the torsion/Schur forms because those are built from commuting self-adjoint operators and the four-block split preserves them blockwise; (iii) toron/flux, `1D`, `2D` exact testbed tables computed on `A'` are unaffected; (iv) no actual 4D SU(2) Wilson frontier is proved or refuted.

---

## 1. Theorem 1 - exact four-block compression criterion (`PROVED`)

**Setup.** Let `Ω` be a finite lattice link configuration space with compact/finite gauge group `G`, gauge-invariant probability `μ'`, equivariant surjective straight-path block map `c` with coarse pushforward `μ^c`, `U:L^2(μ^c)→L^2(μ')`, `UF=F∘c`. Then `U` is an isometry; `Q=UU^*`; `P=I-Q`; `L'=n'^{-d}Σ_x(I-P'_x)`; `T_c=UL_cU^*`; `A'=L^2(μ')^G`; `A'^c=L^2(μ^c)^{G_c}`. Gauge invariance of `μ'` implies `P'_x,L',Q,T_c` commute with fine/coarse gauge averages respectively (`QUOTE` earlier report/earlier report..208; rechecked).

**Lemma 1.1 (four-block split).** `A'=UA'^c\oplus H_\perp` and `A'^\perp=W\oplus K_g` orthogonally, with `H_\perp:=A'\cap\ker U^*`, `W:=U((A'^c)^\perp)`, `K_g:=A'^\perp\cap\ker U^*`. On `UA'^c\oplus W`, `Q=I`; on `H_\perp\oplus K_g`, `Q=0`; hence `P=0` on `UA'^c\oplus W` and `P=I` on `H_\perp\oplus K_g`. `T_c=UL_cU^*` vanishes on `H_\perp\oplus K_g` and on `UA'^c` is unitarily equivalent to `L_c|_{A'^c}`, on `W` to `L_c|_{(A'^c)^\perp}`.

*Proof.* `U^*U=I` by change of variables. For `F∈A'^c`, `UF` is fine gauge-invariant by equivariance, so `UA'^c⊂A'`; for `f∈A'`, `U^*f=(U^{-1}U^*f)` is coarse gauge-invariant because `c(g·U)=ρ(g)·c(U)` and change of variables `U→g·U` leaves `μ'` invariant. Thus `U^*A'⊂A'^c`. Therefore `U^*` maps `A'^\perp` into `(A'^c)^\perp`. Since `Q=UU^*` is the orthogonal projection onto `Range U=U A'^c\oplus U((A'^c)^\perp)`, the actions on the four summands follow. `P=I-Q`, `T_c=UL_cU^*` follow. ∎

**Theorem 1 (full-space H2 criterion).** With `M:=L'-C_A^{-1}P-C_B^{-1}T_c` on mean-zero `L^2_0(μ')`, the following are equivalent:
1. Full-space H2 `M⪰0` on `L^2_0(μ')`.
2. The compressed gauge-invariant inequality holds on `A'_0`:
   `C_A^{-1}P+C_B^{-1}T_c ⪯ L'` on `A'_0` (with the four-block restrictions of `P,T_c` on `A'`), **and** the following coupled inequality holds on `A'^\perp` (in the orthogonal basis `W⊕K_g`):
   \[
   \begin{pmatrix}
   L'_{WW}-C_B^{-1}T_c|_W & L'_{WK}\\
   L'_{KW} & L'_{KK}-C_A^{-1}I
   \end{pmatrix}\succeq0.
   \tag{1}
   \]
3. Equivalently, condition (2a) plus: `L'_{KK}-C_A^{-1}I⪰0` and (when `L'_{KK}-C_A^{-1}I≻0`) the Schur inequality
   \[
   C_B^{-1}T_c|_W\preceq L'_{WW}-L'_{WK}(L'_{KK}-C_A^{-1}I)^{-1}L'_{KW}.
   \tag{2}
   \]

*Proof.* `M` preserves `A'` and `A'^\perp` (Lemma 1.1 for `P,T_c`, and `L'` commutes with gauge average). On `A'`, `Q=UU^*` is the coarse conditional expectation composed with `U`, `P` the fibre projection, so `M⪰0` is (2a). On `A'^\perp=W\oplus K_g`, `P=diag(0,I)` and `T_c=diag(T_c|_W,0)`; writing `L'` in blocks `(W,K_g)` gives (1); Schur complement gives (2). ∎

**Special cases and sharpness.**
- When coarse gauge group is trivial (`G_c={1}`), `A'^c=L^2(μ^c)`, `(A'^c)^\perp=0`, `W=0`; then (1) reduces to `L'_{KK}≽C_A^{-1}I` (`K_g=A'^\perp`) and (2a) is GI H2. This is the `2×2→1×1` Z2 toy case.
- If in addition `L'_{WK}=0` (e.g. Abelian Walsh/product-Haar diagonal models), (1) decouples into the `C_A` floor `C_A≥1/λ_min(K_g)` and the `W` `C_B` floor `C_B≥max_W⟨f,T_cf⟩/⟨f,L'f⟩`. This is the exact Abelian case of earlier report Theorem 1.2; the `W` floor is a genuine `C_B` term and is `0` only if `T_c|_W=0` or `W=0`.
- The old two-block formula `full ⇔ GI ∧ C_A≥1/λ_min(A'^\perp)` corresponds to the extra false assumption `W=0` together with `L'` diagonal; it misses both the `W` `C_B` floor and the `W-K_g` cross term.

---

## 2. Exact rational certificates (`certify_1d_exact.py`, `certify_2d_exact.py`)

### 2.1 1D Z2 `M=4→L=2`, `(w_even,w_odd)=(3,1)` (`p/q=1/2`)

Pure-stdlib `Fraction`; matrices 16×16; exact LDL PSD and operator residuals:
- `A'` dim 2; `A'^\perp` dim 14; `W` dim 2; `K_g` dim 12; `H_\perp=0`.
- `λ_min^⊥=1`: exact PSD check `L'-I⪰0` on `A'^\perp`; explicit link character `f(U_0)=(-1)^{U_0}∈A'^\perp` attains `<f,L'f>/<f,f>=1`.
- `W` invariance: exact projection residual of `L'|_{A'^\perp}` off `W` is `0`.
- `W` vector `f_0=(-1)^{U_0+U_1}` (coarse `F_0=(-1)^{V_0}`): `Qf_0=f_0`, `Pf_0=0` exactly; coarse `L_c F_0=(1/2,-3/2,3/2,-1/2)≠0`; `E^c(F_0)=3/4`, `E'(f_0)=11/8`.
- `R_W=max_W T_c/L'=6/7`: exact PSD `(6/7)L'|_W-T_c|_W⪰0`; `R_W=6/7≈0.857142857` (`m=0` product Haar limit `2/3`, matching earlier report; `m=4/5` gives `18/19`, `m=9/10` gives `38/39` in the same exact family).
- GI floor `C_B≥1`; final full frontier `C_A≥1, C_B≥1` (because `R_W<1`). Old formula coincides here but its derivation and block actions are false.

### 2.2 2D Z2 `4×2→2×1` Wilson toy, `m=1/2` (`w(U)=∏(2+s_p)`)

Pure-stdlib exact `Fraction` 16×16 coarse forms built from all `2^{16}` fine configurations (`certify_2d_exact.py`, `certify_2d_results.json`; ~10 s):
- Coarse pushforward orbit weights `wc=(1183744,1183744,921600,921600,...)` total `Z=16842752`; coarse gauge mask flips horizontal links `0,2`; `A'^c_0` dim 7; `(A'^c)^\perp` dim 8.
- **Exact GI `C_B` floor:** `(273/257)E'-E^c⪰0` on `A'^c_0`; exact rational nullvector `(0,1,1,0,0,0,0)` satisfies equality; hence `C_B^{min,gi}(∞)=273/257≈1.0622568093`.
- **Exact `W` floor:** `(273/269)E'-E^c⪰0` on `(A'^c)^\perp`; exact rational nullvector `(-50625/83521,-50625/83521,1,1,0,0,0,0)` satisfies equality; hence `R_W=273/269≈1.0148698885`.
- **Exact witness:** `F=(-1)^{H_0}` is non-invariant (`F(V^5)=-F(V)`), mean zero; `E^c(F)=1`, `E'(UF)=3/2`; defect at `C_B=1/2` is `-1/2<0` for every `C_A` (since `Pf=0`).
- Float cross-check at `m=4/5`: `GI_CB≈1.350753352` (`616161/456161` to 9 digits), `R_W≈1.069425039` (`616161/576161`); exact certification at `m=1/2` is the load-bearing result.
- Twist remark: coarse pushforward for one frustrated plaquette at `m=1/2` is uniform (`wc≡1044480`) yet the same ratios `273/257, 273/269` emerge (checked separately); not used in the theorem.

**Validation against inherited constants.** Product-Haar `m=0`: 1D `R_W=2/3` matches earlier report `gauge_B_ratio=2/3`; 2D `R_W=1` matches earlier report `full_B_ratio=1`; earlier report's explicit 1D witness `S={0,1}` (`E'=3/2,Ec=1`) is the `m=0` version of our `W` witness.

---

## 3. Red-team audit and errata ledger

| Claim / source | Verdict | Evidence |
|---|---|---|
| earlier report §1: "`Ran U ⊂ A'` ... `U^*` vanishes on `A'^\perp`; on `A'^\perp`: `Q=0,P=I,T_c=0`" | `COUNTEREXAMPLE` | `U(L^2(μ^c))` not `⊂A'`; exact `f_0∈W` with `Qf_0=f_0,Pf_0=0,T_cf_0≠0` in 1D `(3,1)`. |
| earlier report Thm.1 / earlier report Thm.A / earlier report Thm.A same line | `COUNTEREXAMPLE` | Same; `2×2→1×1` Z2 toy has trivial coarse gauge group so `W=0`; it cannot validate the general statement. earlier report's exact 1D GI frontier `C_B≥1`, arbitrary `C_A` on `A'` remains valid. |
| earlier report §1 line 51 same `Q=0,P=I,T_c=0` | `COUNTEREXAMPLE` | Same; its twisted/holonomy tables are `A'`-side and remain valid. |
| earlier report Thm.1.1/1.2 four-block theorem | `PROVED` (independently confirmed) | Matches Lemma 1.1/Theorem 1; new certified rational `W` witnesses/values added here. |
| earlier report open search: non-product measure with corrected `W` block strictly active | `OPEN` (partially tested) | 1D/2D product-Haar and 2D Wilson `m=1/2,4/5`, random orbit measures all satisfy `R_W≤GI_CB`; no strict activation found. `W` still contributes nonzero operator constraint. |
| earlier report transfer dictionary: "pure-gauge modes add `C_A`-only floor and never a `C_B` cost" | `COUNTEREXAMPLE` (operator statement) | `W⊂A'^\perp` yields `C_B≥R_W=6/7` (1D) and `273/269` (2D toy), though dominated by GI floor in those families. |
| earlier report "`U` has image in `A'`" used in proof of Thm.1(1) | Erratum | Replace with proper `UA'^c⊂A'` and four-block decomposition; full-vs-GI inequalities corrected by Thm.1. |
| `λ_min^⊥≤1` universal via single-link test | `PROVED` (reconfirmed) | 1D `(3,1)`: exact `λ_min^⊥=1`, single-link `(-1)^{U_0}` attains `1`; 2D earlier report lower bound unchanged. |
| Actual 4D SU(2) Wilson `(H2)`, `(BL)`, `(X_avg)`, `α_D^{gi}`, `κ^{gi}`, toron fluctuations, mass gap | `OPEN` | No 4D claim; all finite results are toy/model-class. |

**Consumer bridge.** Replace every full-space ↔ GI transfer statement in C15/mass-gap routeI consumers by Theorem 1:
- For physical `(H2)` use only the compressed `A'` inequality (2a) and the compressed Schur/fibre data `α_D^{gi}`, `κ^{gi}`, `λ_min(D_block^{gi})`.
- For any full-space statement (Def. 99), include the `(W,K_g)` block (1); in Abelian diagonal models this is `C_A≥1/λ_min(K_g)` **and** `C_B≥R_W=max_W T_c/L'`. Do not quote `λ_min^⊥` over all of `A'^\perp` as the sole extra floor; it mixes `W` and `K_g` and misses `C_B`.
- `BL/X_avg` one-sided inequalities remain one-sided; `Q=0` on `A'^\perp` must not be used to claim `T_c`/`P` vanish.

---

## 4. Files, reproducibility, credits

- `the working archive report/explore_1d.py` - exploratory 1D exact model (finds `R_W=6/7`, validates `m=0` `2/3`).
- `the working archive report/certify_1d_exact.py` - exact `Fraction` 1D `(3,1)` certificates: PSD `L'-I`, link Rayleigh `1`, `Qf=f`, `Pf=0`, `T_cF_0≠0`, `R_W=6/7`, `L'` preserves `W`.
- `the working archive report/explore_2d.py` - 2D `4×2→2×1` coarse-domain forms (`GI_CB`, `R_W`) for untwisted/twisted toy.
- `the working archive report/certify_2d_exact.py`, `certify_2d_results.json` - exact `Fraction` 2D Wilson `m=1/2`: `GI_CB=273/257`, `R_W=273/269` with exact rational nullvectors and PSD checks; witness defect `-1/2`.
- `the working archive report/search_orbits.py` - orbit-weight search (512 fine gauge orbits; no strict `R_W>GI_CB` found).
- Internal credits (read-only): earlier report (four-block objection and 1D/2D product-Haar floors), earlier report/240/243/250/251 (exact `2×2→1×1` tables, 1D GI theorem, 4D finite-`β` Theorem 1), earlier report/234/235/237 (compression and positive-β 2D toy), earlier report/earlier report..208, earlier report. External credits unchanged (context only): Shoal issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Francescato Hexagon CC-BY-4.0 (3D only); Misumi `R²×T²`; Goldstein-Guevara Apache-2.0 (3D); Alpöge-Sussman cite-only. No external code/text copied.

**Final labels:** corrected four-block decomposition/Theorem 1 and exact mathematical statements `PROVED`; exact 1D/2D rational certificates and brackets `PROVED` (finite toy certified computation); false `Q=0,P=I,T_c=0` and "never a `C_B` cost" claims `COUNTEREXAMPLE` (exact model-class); strict frontier activation `R_W>GI_CB` `OPEN`; actual 4D SU(2) Wilson `(H2)`/BL/X_avg/`α_D`/`κ`/toron fluctuations/mass gap `OPEN`; no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
