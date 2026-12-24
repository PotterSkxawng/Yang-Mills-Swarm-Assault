# Weak-coupling obstruction for the full-space `(H2)` floor: `lambda_min_perp` drops below 1 on every fixed torus

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (actual 4D SU(2) Wilson, finite torus, weak coupling).** Let `μ_β` be the finite-β SU(2) Wilson measure on `Λ_M^4`, `1 ≤ n' < M`, and let `lambda_min^perp(n',β)` be the bottom eigenvalue of the cube Dirichlet operator `L'=(n'^4)^{-1} Σ_x (I-P'_x)` on the orthogonal complement `A'^perp` of gauge-invariant functions. Then
     `limsup_{β→∞} lambda_min^perp(n',β) ≤ ((n'-1)/n')^3`.
     For `n'=2` this is `limsup <= 1/8`; for `n'=1` it is `limsup = 0`.
  2. **PROVED (actual 4D SU(2) Wilson, full-space `(H2)` floor).** The full-space split constant satisfies `C_A^{min,full}(n',β) ≥ 1/lambda_min^perp(n',β)`. Consequently, on every fixed torus,
     `liminf_{β→∞} C_A^{min,full}(n',β) ≥ (n'/(n'-1))^3 > 1` for `n' ≥ 2` (in particular `≥ 8` at `n'=2`), and `C_A^{min,full}(1,β) → +∞`. At `β=0` (product Haar) the same floor is exactly `1`.
  3. **PROVED (exact finite algebra).** `R'f=0` identically for any single-link function `f(U)=φ(U_e)` of zero Haar mean; exact bad-cube count `n'(n'-1)^3` (fraction `((n'-1)/n')^3`); exact lower-plaquette determination lemma for all non-bad inside links.
- **Scope:** actual finite-β 4D SU(2) Wilson Gibbs measure on a fixed finite torus, asymptotic β→∞ (weak coupling), cube levels `n'≥1`. No claim is made about gauge-invariant `(H2)`, `(H1)`, `BP_loc`, `(BL)`, `(X_avg)`, mass gap, or uniformity in the torus size as β→∞.
- **Constants:** bad fraction `((n'-1)/n')^3`: `1/8` (`n'=2`), `8/27` (`n'=3`), `27/64` (`n'=4`), `0` (`n'=1`); full-space floor `8` at `n'=2` versus `1` at `β=0`; flat single-link marginal `∫(Re Tr U)^2 dU = 1`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (54 PASS / 0 FAIL, pure Python 3 stdlib, deterministic, exit 0).
- **One-line public summary:** On every finite lattice, weak coupling forces the gauge-variant cube-Poincaré eigenvalue `lambda_min_perp` strictly below `1` (at most `1/8` for cube side `2`), so the full-space `(H2)` constant must jump from its `β=0` floor of `1` to at least `8` near `β=0..∞`.
- **Opening exploited:** prior-wave gauge-compression theorem (`C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)`, universal `lambda_min^perp ≤ 1`, product-Haar equality `1`) and its open item "uniform `lambda_min^perp` bounds".
- **Ledger item moved:** C08-L4 (gauge compression physical kernels, full vs invariant H2, universal `lambda_min^perp` bounds): the universal `λ_min^perp=1` value is shown to be unattained at weak coupling, and a sharp-level actual-Wilson lower bound on the full-space C_A floor is proved.

---

## 0. Verdict at a glance

| # | Result | Label |
|---|---|---|
| 1 | `f(U)=φ(U_e)` with `∫φ dU=0` satisfies `R'f=0` identically, hence `f∈A'^perp` for every gauge-invariant law. | `PROVED` |
| 2 | On the flat support, any inside-cube link not incident to a hidden vertex of `D_x=x+{1,...,n'-1}^4` is uniquely determined by three exterior links of a lower plaquette. | `PROVED` + exhaustive finite check |
| 3 | Fixed link lies in `n'^4` cubes and is `D_x`-incident for exactly `n'(n'-1)^3` anchors; fraction `((n'-1)/n')^3`. | `PROVED` + exhaustive exact check |
| 4 | For actual 4D SU(2) Wilson, `limsup_{β→∞} lambda_min^perp(n',β) ≤ ((n'-1)/n')^3`; in particular `≤ 1/8` at `n'=2` and `=0` at `n'=1`. | `PROVED` (actual Wilson, asymptotic) |
| 5 | Full-space `(H2)` floor: `liminf_{β→∞} C_A^{min,full}(n'=2,β) ≥ 8`, versus `C_A^{min,full}(2,0)=1`; for `n'=1` the floor diverges. | `PROVED` (actual Wilson, asymptotic) |
| 6 | 2D Z2 `2x2 -> 1x1` (`n'=1`) testbed: `lambda_min^perp=1, 0.4956206, 0.0768833, 0.0178873, 0.0042800, 0.0001648, 0` at `m=0,1/2,4/5,9/10,19/20,99/100,1`, matching the `n'=1` prediction `0`. | numerical (`NUMERICAL`), reproduces exact brackets |
| 7 | Sharp value of `lim_{β→∞} lambda_min^perp(n'=2,β)` inside `(0,1/8]`; gauge-invariant `(H2)`/`(H1)`/`BP_loc`/`(BL)`/`(X_avg)`/mass gap. | `OPEN` |

---

## 1. Setting and pinned definitions

Let `μ_β` be the finite-β SU(2) Wilson Gibbs measure on a 4D fine torus `Λ_M=(Z/MZ)^4` (`M≥2`), links `e=(x,μ)` based at `x`, Haar product prior,
`dμ_β(U) ∝ exp(β Σ_p (1 - (1/2) Re Tr U_p)) dU`, where the sum is over elementary plaquettes `p` with ordered product `U_p`, and `β=β_W>0`. Write `S(U)=Σ_p (1-(1/2)Re Tr U_p) ≥0`; the zero set is the set of flat connections `F={S=0}`.

For a cube side `n'` with `1≤n'<M`, let `V_x` be the links whose base point lies in `B_x=x+{0,...,n'-1}^4 ⊂ Λ_M` (mod `M`). Let `P'_x f = E_{μ_β}[f | σ(links outside V_x)]`, and
`L' = (1/n'^4) Σ_{x∈Λ_M^4} (I - P'_x)`,
which is self-adjoint and positive on `L^2(μ_β)`. Let `R' f(U) = ∫_{SU(2)^{V(Λ_M)}} f(g·U) dg` be the Haar average over all fine gauge transformations; `A'=Ran R'` is the gauge-invariant subspace and `A'^perp=ker R'` its orthogonal complement (since `μ_β` is gauge invariant). Define
`λ_min^perp(n',β) := inf_{f∈A'^perp, f≠0} <f,L'f>_β / <f,f>_β`.

The full-space `(H2)` inequality of the gauge-compression theorem is
`(1/C_A)P + (1/C_B)T_c ⪯ L'` on full `L^2(μ_β)` (mean-zero). Since `R'` commutes with each `P'_x`, `L'` preserves `A'` and `A'^perp`; on `A'^perp`, the coarse-pullback terms vanish (`Q=0`, `P=I`, `T_c=0`), so the inequality is equivalent to the gauge-invariant inequality on `A'` together with
`C_A ≥ 1/λ_min^perp(n',β)`. This is the only prior-wave input used; we re-derive the necessary floor in §3.

---

## 2. Main theorem - weak-coupling upper bound on `λ_min^perp`

**Theorem 1 (`PROVED`, actual 4D SU(2) Wilson).** For every fixed `M>n'≥1` and every fixed link `e`, the function `f_e(U)=Re Tr(U_e)` satisfies:
1. `f_e ∈ A'^perp` and `E_{μ_β}[f_e]=0` for every `β>0`;
2. `E_{μ_β}[f_e^2] → 1` as `β→∞`;
3. `limsup_{β→∞} <f_e,L'f_e>_β / <f_e,f_e>_β ≤ ((n'-1)/n')^3`.

Consequently `limsup_{β→∞} λ_min^perp(n',β) ≤ ((n'-1)/n')^3`. (For `n'=1` the right side is `0`, and since `λ_min^perp≥0` the limit exists and equals `0`.)

### 2.1 Lemma 1 - exact single-link gauge orthogonality (`PROVED`)

`R' f_e ≡ 0` pointwise. Indeed, for any configuration `U`, integrate over the gauge transformation `g_{v(e)}` at the base vertex of `e`: `U_e ↦ g_{v(e)} U_e g_{\mathrm{tip}}^{-1}`, and by invariance of Haar measure and `∫_{SU(2)} g\,dg = 0` (matrix-valued integral),
`∫ dg_{v(e)} Re Tr(g_{v(e)} U_e g_tip^{-1}) = Re Tr((∫ g\,dg) U_e g_tip^{-1}) = 0`.
The remaining gauge integrals preserve zero. Thus `R' f_e=0 ∈ ker R'=A'^perp`; since `μ_β` is gauge invariant, `E_{μ_β}[f_e]=E_{μ_β}[R'f_e]=0`. ∎

### 2.2 Lemma 2 - flat exterior determination (`PROVED` + finite check S2)

Let `B_x=x+{0,...,n'-1}^4` and define the hidden-vertex block `D_x := x+{1,...,n'-1}^4` (empty if `n'=1`). Let `e=(v,μ)` be a link with `v∈B_x`. If neither endpoint `v` nor `v+e_μ` lies in `D_x`, then there is a coordinate direction `ν≠μ` with `v_ν≡x_ν (mod M)`. Consequently, the plaquette based at `b=v-e_ν` in the `(ν,μ)` plane has three exterior links
`U_{(b,ν)}, U_{(b,μ)}, U_{(b+μ,ν)}` (all their bases have `ν`-coordinate `x_ν-1∉{x_ν,...,x_ν+n'-1}` because `n'<M`) and the fourth link `U_{(b+ν,μ)}=U_e`. Defining the exterior-measurable SU(2)-valued function
`Ψ_x(U) := U_{(b,ν)}^{-1} U_{(b,μ)} U_{(b+μ,ν)}`,
flatness `U_p=I` at this plaquette gives `Ψ_x(U)=U_e` for every `U∈F`. ∎

*Proof of the coordinate claim.* Suppose `v` has no coordinate equal to `x_ν` except possibly `ν=μ`. If `v_μ-x_μ=n'-1` then `v∈D_x`, contradiction; so `v_μ=x_μ`. Then `w=v+e_μ` has `w_μ-x_μ=1` and all other coordinates in `{1,...,n'-1}`, so `w∈D_x`, contradiction. ∎

### 2.3 Lemma 3 - conditional variance bound and summation (`PROVED`)

For any cube `x`, any `f∈L^2(μ_β)` and any exterior-measurable `Y`,
`E_{μ_β}[(f-P'_x f)^2] = E[Var(f | ext)] ≤ E[(f-Y)^2]`
by the orthogonality of `f-P'_x f` to exterior-measurable functions. For a **good** cube `x` (both endpoints of `e` outside `D_x`), apply this with `Y=Re Tr Ψ_x`:
`E_{μ_β}[(f_e-P'_x f_e)^2] ≤ E_{μ_β}[(Re Tr U_e - Re Tr Ψ_x)^2] =: δ_x(β) → 0` as `β→∞`.
Indeed, the integrand is bounded continuous and vanishes on `F` by Lemma 2, and `μ_β` concentrates on `F`: for every continuous bounded `G` vanishing on `F`, choose `ε>0`; the sublevel set `{S<ε/2}` has positive Haar volume (S is real-analytic and nonnegative with nonempty zero set), so
`Z(β)≥ e^{-βε/2} vol{S<ε/2}` while `∫_{S≥ε}|G|e^{-βS} ≤ ||G||∞ e^{-βε} vol`, giving `E_β[G]→0`. Also `E_{μ_β}[f_e^2]→E_{μ_∞}[(Re Tr U_e)^2]=1`: the flat law `μ_∞` is gauge invariant and, averaging over the gauge at the base vertex, the marginal of any fixed link is Haar, so `∫_{SU(2)}(Re Tr U)^2 dU=1` (orthogonality of the fundamental character).

For a **bad** cube `x` (`v∈D_x` or `v+e_μ∈D_x`), the trivial projection bound gives
`E_{μ_β}[(f_e-P'_x f_e)^2] ≤ E_{μ_β}[f_e^2]`.

Now count. The set `{x: e∈V_x}` has cardinality `n'^4` (one condition `v∈x+{0,...,n'-1}^4` per coordinate). The bad anchors are
`{x : v∈D_x} ∪ {x : v+e_μ∈D_x}`.
Each set has `(n'-1)^4` elements; their intersection consists of `x=v-δ` with `δ∈{1,...,n'-1}^4` and `δ+e_μ∈{1,...,n'-1}^4`, i.e. `δ_μ∈{1,...,n'-2}` and `δ_i∈{1,...,n'-1}` for `i≠μ`, of size `(n'-2)(n'-1)^3`. Hence
`|Bad| = 2(n'-1)^4 - (n'-2)(n'-1)^3 = n'(n'-1)^3`,
`|Bad|/n'^4 = ((n'-1)/n')^3`.
For `n'=1`, `D_x=∅`, `|Bad|=0` (formula `1·0^3=0`).

Summing over all cubes containing `e` (cubes not containing `e` give zero conditional variance since `f_e` is exterior-measurable):
`<f_e,L'f_e> = (1/n'^4) Σ_{x} E[(f_e-P'_x f_e)^2] ≤ (1/n'^4)[ |Bad| E f_e^2 + Σ_{x∈Good} δ_x(β) ]`.
Dividing by `E f_e^2 >0` (tends to `1`) and letting `β→∞`, the finite sum of `δ_x(β)` over the `n'^4-|Bad|` good anchors vanishes, yielding
`limsup_{β→∞} <f_e,L'f_e>/<f_e,f_e> ≤ |Bad|/n'^4 = ((n'-1)/n')^3`. ∎

---

## 3. Corollary - full-space `(H2)` floor at weak coupling

**Theorem 2 (`PROVED`, actual 4D SU(2) Wilson).** Let `C_A^{min,full}(n',β)` be the minimum `C_A>0` for which there exists `C_B` satisfying the full-space split inequality `(1/C_A)P+(1/C_B)T_c ⪯ L'` on mean-zero `L^2(μ_β)`. Then on every fixed torus `Λ_M^4` and `1≤n'<M`:
`C_A^{min,full}(n',β) ≥ 1/λ_min^perp(n',β)`.
Hence
`liminf_{β→∞} C_A^{min,full}(n',β) ≥ (n'/(n'-1))^3` for `n'≥2`, and `C_A^{min,full}(1,β)→+∞`.
In particular, for `n'=2` on every fixed legal torus,
`liminf_{β→∞} C_A^{min,full}(2,β) ≥ 8`,
whereas at `β=0` (product Haar) `λ_min^perp(n',0)=1` exactly and `C_A^{min,full}(n',0)=max(n'/(n'+2),1)=1`.

*Proof.* Restrict the full-space inequality to `A'^perp`, which is reducing for `P'_x`, `L'`, `Q`, `T_c`. On `A'^perp`, gauge projection gives `Q=0` so `P=I-Q=I`, and `T_c=U L_c U^*` has range in `A'`, so `T_c=0`. The inequality becomes `L'|_{A'^perp} ⪰ (1/C_A) I`, equivalent to `C_A ≥ 1/λ_min^perp(n',β)`. Combine with Theorem 1. The `β=0` values are classical product-Haar facts (`L'` diagonal on link-character modes; single-link mode has `N'=n'^4`). ∎

**Interpretation and scope.** The physical gauge-invariant `(H2)` problem lives on `A'`; Theorem 2 is about the artificial full-space extension, where the gauge-variant sector adds the floor `1/λ_min^perp`. At `β=0` that floor is `1` (relative inflation `(n'+2)/n'` in `C_A` over the gauge-invariant constant `n'/(n'+2)`). Theorem 2 shows this is not the worst case: on every fixed torus weak coupling forces the full-space floor to at least `8` at level `n'=2` (an 8-fold increase over `β=0`), and to diverge at level `n'=1`. Thus any uniform-in-β full-space `(H2)` constant at level `n'=2` must be at least `8`, and the `β=0` inflation formula does not extend to finite or weak coupling. This does **not** move the gauge-invariant `(H2)`, `(H1)`, `BP_loc`, `(BL)`, `(X_avg)` or mass-gap targets; it shows the non-physical `A'^perp` floor is strictly β-dependent and larger at weak coupling. Whether `λ_min^perp→0` for every fixed `n'≥2` (the single-link bound `((n'-1)/n')^3` tends to `1` as `n'→∞`) and the sharp value of the limit at `n'=2` remain `OPEN`.

---

## 4. Certified checks (`checks.py` → `checks.log`, 54 PASS / 0 FAIL)

Run from this directory: `python3 checks.py > checks.log 2>&1` (Python 3 stdlib; deterministic; exit 0).

1. **S1 exact anchor enumeration** (`d=2,3,4`, `n'=1,2,3,4`, torus side `L=n'+2`): for a fixed link, exhaustive count gives `total=n'^d`, `bad=n'(n'-1)^{d-1}`, `good=n'^d-bad` in every case. In `d=4`: `(n',total,bad,frac)` = `(1,1,0,0)`, `(2,16,2,1/8)`, `(3,81,24,8/27)`, `(4,256,108,27/64)`.
2. **S2 exhaustive lower-plaquette determination** (`d=2,3,4`, `n'=2,3,4`): every inside-cube link with both endpoints outside `D_x` (56 in `d=4,n'=2`; 228 in `n'=3`; 592 in `n'=4`) has a direction `ν≠μ` with a three-exterior-link plaquette; zero failures.
3. **S3 exact finite-group gauge-average identity**: for `S3` sign character (3 link values) and `Z2` character, the gauge average at one endpoint of a single-link zero-mean class function is exactly `0`.
4. **S4 2D Z2 `2x2 -> 1x1` testbed** (`n'=1`, inherited geometry/weights `w(U)=∏_p(q+p s_p)`, `m=p/q`): double-precision full-space sector diagonalization reproduces the inherited exact brackets `m=0: 1`, `m=1/2: 1/λ=2.0176724547`, `m=4/5: 1/λ=13.0067273848`, and continues:
   `m=9/10: λ=0.01788729823 (1/λ=55.90559)`;
   `m=19/20: λ=0.004279968789 (1/λ=233.6466)`;
   `m=99/100: λ=0.0001647857748 (1/λ=6068.485)`;
   `m=1: λ=0` (flat support; exterior of every cube determines the whole flat 2x2 configuration because `n'=1` has no hidden vertices).
   This confirms `λ_min^perp→0` as `m→1` at `n'=1`, matching Theorem 1's `0` bound; deviation from the inherited brackets is `< 1e-8` (asserted at `1e-6`). S4 is `NUMERICAL` (floats); S1-S3 are exact integer/`Fraction`.

---

## 5. Red-team audit

- **R1 (Is `f_e` really in `A'^perp`?)** Yes: `R'` is the Haar average over all gauge transformations; fixing all but the vertex at the base of `e`, `∫dg g=0` kills the single matrix coefficient pointwise. This is independent of the measure; gauge invariance of `μ_β` then makes `R'` the orthogonal projection onto `A'` and `ker R'=A'^perp`.
- **R2 (Bad-cube bound)** On bad cubes we only use `E[(f-P_xf)^2]≤E[f^2]`; no claim that the conditional variance saturates. This is valid because `P_x` is an orthogonal projection in `L^2(μ_β)`.
- **R3 (Does exterior determination require the exterior links to be consistent?)** No: `Ψ_x` is defined from the actual three exterior links for any configuration; flatness gives `Re Tr U_e=Re Tr Ψ_x` on `F`. The bound via `E[(f-Y)^2]` holds for any exterior-measurable `Y`.
- **R4 (Weak-coupling limit on a growing torus)** Concentration on `F` is proved for each fixed finite torus; the β threshold depends on `M`, so we do not claim uniformity in `M`. The exact bad fraction is `M`-independent.
- **R5 (Relation to physical `(H2)`)** The gauge-invariant frontier `C_A^{min,gi}, C_B^{min,gi}` concerns `A'` and is untouched. The full-space inequality is an extension studied in the compression theorem; our result quantifies its gauge-variant floor only.
- **R6 (Nonabelian group)** The proof uses only Haar measure, `∫g\,dg=0` for SU(2) fundamental matrix coefficients, conjugation-invariant trace, and flatness; no abelianness or toy model enters. The 2D Z2 testbed in S4 is only a consistency check of the `n'=1` prediction.
- **R7 (Constants)** `|Bad| = n'(n'-1)^3` verified exactly in S1 for `d=2,3,4`; `d=4` fraction `((n'-1)/n')^3` gives `1/8, 8/27, 27/64` at `n'=1,2,3,4` (`0` at `n'=1`). Product-Haar marginal squared `∫(Re Tr U)^2 dU=1` is the fundamental character orthonormality.

---

## 6. Exploitation record

- **Opening exploited:** gauge-compression frontier theorem of the prior wave (`full-space H2 ⇔ gauge-invariant H2 ∧ C_A ≥ 1/λ_min^perp`; universal `λ_min^perp≤1` with equality at product Haar; open item "uniform `λ_min^perp`"), supported by the exact 2D Z2 weak-coupling brackets as consistency data.
- **Result:** Theorem 1 and Theorem 2 above: exact single-link gauge orthogonality, flat-exterior determination lemma, exact bad-cube count `n'(n'-1)^3`, weak-coupling bound `limsup λ_min^perp ≤ ((n'-1)/n')^3`, and full-space floor `liminf C_A^{min,full}(2,β) ≥ 8` versus `1` at `β=0`; `n'=1` floor diverges.
- **Ledger change:** C08-L4 moves from "universal `λ_min^perp` bounds OPEN; `λ_min^perp=1` at β=0, uniform open" to: `PROVED` strict weak-coupling upper bound and actual-Wilson full-space floor; the only remaining open part of the `λ_min^perp` target is the sharp weak-coupling constant for `n'≥2` and the gauge-invariant sector. Physical `(H2)`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)` stay `OPEN`.

---

## 7. Labels, files, credits

- **Labels:** Theorem 1, Theorem 2, Lemmas 1-3: `PROVED` for actual finite-β 4D SU(2) Wilson, asymptotic `β→∞` on fixed finite tori. Exact enumeration counts (S1-S3): `PROVED` exact finite computation. S4: `NUMERICAL` (float diagonalization reproducing inherited exact brackets). Sharp `n'≥2` weak-coupling constants, gauge-invariant `(H2)`/`(H1)`/`BP_loc`/`(X_avg)`/`(BL)`/mass gap: `OPEN`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`. All writes confined to this directory. Public candidate submitted through the wave release pipeline to `research/WEAK_COUPLING_FULL_H2_FLOOR.md`.
- **Credits (read-only inputs):** prior-wave gauge-compression theorem and 2D Z2 exact full-space computation, the exact gauge-projection compression theorem, and product-Haar `(H2)` constants (all mathematical inputs restated above); no external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
