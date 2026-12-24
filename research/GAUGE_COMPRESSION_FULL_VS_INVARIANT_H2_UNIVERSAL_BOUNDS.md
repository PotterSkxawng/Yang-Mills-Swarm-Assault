# Gauge Compression Kernels, Full-vs-Invariant H2, and Universal Pure-Sector Bounds

## Integrator card

- **Exact claims / labels:**
  1. Four-sector compression reconciliation for gauge-invariant measures: `PROVED` (exact finite algebra; physical Def. 99 H2 lives on `A'`; natural full-coarse pullback has an independent `UB^c` block).
  2. The claim that on all of `(A')^perp` one has `Q=0, T_c=0` (so full-space H2 adds only `C_A >= 1/lambda_min^perp`) is valid for the `A'`-restricted pullback but `COUNTEREXAMPLE` as written for the natural full-coarse extension: on `UB^c`, `Q=I, P=0, T_c != 0`; exact 1D witness `Qf_B=f_B`, `q_A=0`, `q_B=1`, `q_L=3/2`.
  3. Universal density-ratio sandwich: for any gauge-invariant law on a finite torus with `0<a <= dmu/dHaar <= b`, `a/b <= lambda_min^perp <= 1`; `PROVED` (finite-volume). For actual 4D SU(2) Wilson on a side-`M` torus in the normalization `dmu_β ∝ exp((β/2) sum_p chi_{1/2}(U_p))`, this gives `exp(-12 β M^4) <= lambda_min^perp <= 1`.
  4. Sharpened small-`β` actual 4D SU(2) Wilson bound: `lambda_min^perp(β) <= 1 - (3/(16 n')) β^2 + O(β^3)`, hence `C_A^{min,full}(β) >= 1 + (3/(16 n')) β^2 + O(β^3)`; `PROVED` (finite-volume perturbative). This corrects a factor-4 Weingarten-bookkeeping slip and sums all boundary-exposed cubes in the earlier single-cube estimate `3/(4 n'^4)`.
  5. Actual 4D SU(2) Wilson physical `(H2)` on `A'` and a uniform-in-`(β,L,n')` lower bound on `lambda_min^perp` remain `OPEN`.
- **Scope:** exact finite-torus / finite-group algebra and finite-volume perturbative actual 4D SU(2) Wilson statements as marked; no infinite-volume, thermodynamic, mass-gap, or Clay claim; finite/toy 2D Z2 and 1D Z2 statements are never promoted to actual Wilson theorems.
- **Constants:** `a/b`; `exp(-12 β M^4)` (`P = 6 M^4` plaquettes in 4D); `3/(16 n')` (4D leading coefficient) and `3/(16 n'^4)` (single-corner-cube corrected coefficient); 2D Z2 `4x2 -> 2x1` at `m=1/2`: `r_B = 273/269`, `r_A = 273/257`, `||S_B|| = 32/273`, `||S_gi|| = 128/273` (inherited exact certificates); 1D Z2 `4 -> 2` witness `(q_A,q_B,q_L)=(0,1,3/2)`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, exact `Fraction` arithmetic; all checks pass).
- **One-line public summary:** Exact four-sector reconciliation of gauge compression, a counterexample to the natural full-space zero-block claim, and new two-sided universal `lambda_min^perp` bounds including a sharpened small-beta 4D Wilson estimate.
- **Opening exploited:** gauge-compression seed theorem and exact 2D Z2 full-space table; four-sector correction and exact `UB^c` witness; positive-beta 4D finite-torus small-beta separation; audit/reproducibility reports on the same compression algebra.
- **Ledger item moved:** gauge compression physical kernels, full vs invariant H2, and universal `lambda_min^perp` bounds - moved from a single combined OPEN item to exact closed algebra + an explicit broken natural-extension claim + explicit finite-volume universal kernels, with the remaining actual-Wilson uniform lower bound isolated as the minimal missing lemma.

---

## 1. Setting and operator dictionary

Let `μ'` be a `G^{V'}`-gauge-invariant probability law on the links of a finite `d`-torus `Λ_M`, `c` an equivariant straight-path coarse map (`b=2` in the exact tests), `μ^c = c_* μ'`, and `U F = F ∘ c` the pullback isometry `L^2(μ^c) -> L^2(μ')`. Write `Π'` for the fine gauge average, `A' = Ran Π'`, `A'^⊥ = ker Π'`, and on the coarse side `Π`, `A^c = Ran Π`, `B^c = (A^c)^⊥`. Define

\[
Q = U U^*,\qquad P = I-Q,\qquad T_c = U L_c U^*,\qquad
L' = \frac{1}{n'^d}\sum_{x\in\Lambda_M}(I-P'_x),
\]

where `P'_x f = E[f | links outside cube V_x]`, `L_c = n^{-d}\sum_y(I-P_y^c)`, and Def. 99 H2 on the physical space `A'` is the compressed inequality

\[
\frac{1}{C_A}P + \frac{1}{C_B}T_c \preceq L' \qquad\text{on } A'_0
\]

(mean-zero gauge-invariant functions). All operators `P'_x`, `L'`, `Q`, `T_c` commute with `Π'`; hence `L^2(μ') = A' ⊕ A'^⊥` is reducing for `L'` and the Def. 99 problem compresses exactly to `A'`.

### 1.1 Four-sector decomposition (`PROVED`)

With `H_⊥ := A' ⊖ U A^c` and `W := (A')^⊥ ⊖ U B^c`, one has the orthogonal decomposition

\[
L^2(\mu') = (U A^c) \oplus H_\perp \oplus (U B^c) \oplus W .
\]

`Q = U U^*` is the orthogonal projection onto `UA^c ⊕ UB^c` (it equals `I` on both `UA^c` and `UB^c`, and `0` on `H_⊥ ⊕ W`), whereas `P = I-Q` is `I` on `H_⊥ ⊕ W` and `0` on `UA^c ⊕ UB^c`. `T_c = U L_c U^*` is `U L_c^{A^c} U^*` on `UA^c`, `0` on `H_⊥` and `W`, and `U L_c^{B^c} U^* ≠ 0` on `UB^c`. `L'` preserves the coarse grouping `A' = UA^c ⊕ H_⊥` and `(A')^⊥ = UB^c ⊕ W`, but may couple `UA^c`-`H_⊥` and `UB^c`-`W`.

This is the exact block table of the four-sector compression theorem; our checks reproduce its 1D exact witness below.

### 1.2 What is true about full-space H2

There are two distinct "full-space" extensions, and conflating them caused an inherited prose error.

**(a) Physical Def. 99 H2.** Only `f ∈ A'` is tested. The exact criterion on `A'` is

\[
C_A^{\min,gi} = \frac{1}{\lambda_{\min}(D)},\qquad
C_B^{\min,gi}(C_A) = \Big[\lambda_{\min}\big(L_c^{-1/2} S(1/C_A)L_c^{-1/2}\big)\Big]^{-1},
\]
\[
S(\alpha) = A - C(D-\alpha I)^{-1}C^*,\qquad
A = U^*L'U,\quad D = P L'P,\quad C = P L'U ,
\]

with `α = 1/C_A < λ_min(D)` (boundary cases by limiting Schur complement). This is exact compression algebra; physical kernels are the `A'`-blocks `(L'|_{A'}, P|_{A'}, T_c|_{A'})` and the Schur complement `S(α)`. Pure-gauge / coarse-variant modes in `A'^⊥` are artifacts for Def. 99.

**(b) `A'`-restricted pullback extension (`PROVED`).** If `U` is replaced by its compression `U Π` from `A^c` only (zero on `B^c`), then on all of `A'^⊥` one indeed has `Q=0, P=I, T_c=0`, and

\[
S^{\text{full}}_{A'\text{-restricted}}(C_A,C_B)
\iff S^{gi}(C_A,C_B)\ \wedge\ C_A \ge 1/\lambda_{\min}^{\perp},
\qquad
C_A^{\min,\text{full}} = \max\!\big(C_A^{\min,gi}, 1/\lambda_{\min}^{\perp}\big),
\]

with `λ_min^perp = inf σ(L'|_{A'^⊥})` and `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` above the floor. This is the valid core of the inherited penalty theorem; `λ_min^perp>0` on every finite torus at finite `β` and `≤1` universally (single-link trial).

**(c) Natural full-coarse extension (`COUNTEREXAMPLE` to the zero-block claim; exact structure).** For the literal Def. 99 pullback `U` defined on all of `L^2(μ^c)` (including `B^c`), `U B^c ⊂ (A')^⊥` has `Q=I`, `P=0`, and `T_c = U L_c^{B^c} U^* ≠ 0`. Testing the full inequality on `U F`, `F ∈ B^c`, gives the necessary condition

\[
C_B \ge r_B := \sup_{F\in B^c} \frac{E^c_n(F)}{E'_{n'}(UF)},
\]

and testing on `w ∈ W` gives `C_A \ge 1/\lambda_{\min}^W(L')`; cross blocks `U B^c ↔ W` add a coupled Schur condition. Hence the natural full-space feasible set is **not** in general the gauge-invariant feasible set intersected with `{C_A ≥ 1/λ_min^perp}` as stated in the earlier penalty formula.

**Exact 1D witness (checked in S4).** On the Z2 chain `M=4 -> L=2`, `n'=2, n=1`, with uniform gauge-invariant weights, let `f_B(U)=(-1)^{U_0+U_1}`, the pullback of the coarse function `F(W)=(-1)^{W_0}`. Then `f_B` is in `U B^c ⊂ (A')^⊥`, and

\[
Q f_B = f_B \quad(q_A = \|(I-Q)f_B\|^2 = 0),\qquad
q_B = \langle f_B, T_c f_B\rangle = E^c(F) = 1,\qquad
q_L = \langle f_B, L' f_B\rangle = 3/2.
\]

Thus `Q f_B = f_B` and `T_c f_B ≠ 0`, directly refuting the zero-block assertion for the natural extension (the inequality at `(1,1)` is saved only by the inequalities `q_L ≥ q_B`, not by `q_B=0`).

**Exact 2D finite-`β` data (inherited exact certificates).** On the 2D Z2 `4x2 -> 2x1` Wilson torus at `m=tanh β=1/2`:

\[
\|S|_B\| = \frac{32}{273},\quad
\|S_{gi}\| = \frac{128}{273},\quad
r_B = \frac{273}{269}>1,\quad
r_A = \max_{F\in A^c_0}\frac{E^c(F)}{E'_2(UF)} = \frac{273}{257}.
\]

These exact `Fraction` certificates show explicitly that `UB^c` is active and imposes `C_B ≥ 273/269 > 1` in the natural extension. They do not by themselves decide whether the final numerical frontier differs from `gi frontier ∩ {C_A floor}` (that requires comparing `r_B` with `C_B^{min,gi}(∞)=r_A` and the cross-block condition; the Wilson toy has `r_B < r_A`, and the general comparison remains `OPEN`).

### 1.3 Full vs invariant: verdict

- **Physical Def. 99 H2 on `A'`:** exact compressed criterion; unchanged, `PROVED` finite algebra.
- **`A'`-restricted pullback extension:** formula `gi ∧ C_A ≥ 1/λ_min^perp` holds; `PROVED`.
- **Natural full-coarse extension:** `Q=0,T_c=0` on all of `A'^⊥` is `COUNTEREXAMPLE`; replace it by the four-sector block table, the necessary `r_B` and `W`-floor conditions, and the cross-block LMI.
- **Scope:** all statements in this section are exact finite-lattice algebra and exact finite-group computations (1D/2D Z2 testbeds), not actual 4D SU(2) Wilson theorems.

---

## 2. Universal `lambda_min^perp` bounds

Recall `A'^⊥` is the orthogonal complement of the fine gauge-invariant subspace in `L^2(μ')`; `L' = n'^{-d}\sum_x (I-P'_x)`.

### 2.1 Density-ratio sandwich (`PROVED`, all gauge-invariant laws)

**Theorem 1.** Let `μ'` be any gauge-invariant probability law on a finite torus with product-Haar reference `ν`, and suppose its density `g = dμ'/dν` satisfies `0<a ≤ g ≤ b < ∞` a.e. Then

\[
\boxed{\ \frac{a}{b} \le \lambda_{\min}^{\perp}(\mu') \le 1\ } .
\]

**Proof.**

1. *Gauge subspaces do not depend on the gauge-invariant law.* The fine gauge average `R'f(U) = ∫_{G^V} f(φ·U)dφ` is the pointwise group average and is the orthogonal projection onto `A'` for every gauge-invariant `μ'`. Since `g` is gauge invariant and `ν` is product Haar, for `f ∈ A'`-orthogonality one has `E_{μ'}[f|A'] = R'f`: indeed `E_ν[f g | A'] = g R'_ν f` and `E_ν[g|A'] = g`, so `R'_{μ'} f = R'_ν f`; hence `A' = Ran R'` and `A'^⊥` are the same closed subspaces for `μ'` and `ν`.
2. *Dirichlet comparison.* For `f ∈ A'^⊥` and each cube anchor `x`,

   \[
   E_{\mu'}[(f-P_x^{\mu'} f)^2]
   = \min_{h\in\sigma(\text{ext})} E_\nu[(f-h)^2 g]
   \ge a \min_{h\in\sigma(\text{ext})} E_\nu[(f-h)^2]
   = a\,E_\nu[(f-P_x^\nu f)^2].
   \]

   Summing over `x` and dividing by `n'^d`:

   \[
   \langle f,L'_{\mu'}f\rangle_{\mu'} \ge a\,\langle f,L'_\nu f\rangle_\nu \ge a\|f\|_\nu^2,
   \]

   where the last inequality uses the exact product-Haar pure-sector value `λ_min^perp(ν)=1` (single-link characters attain `1`, and every nonempty matrix-coefficient support has `L'` eigenvalue `|∪ An(e)|/n'^d ≥ 1`). Also `‖f‖_{μ'}^2 = E_ν[f^2 g] ≤ b‖f‖_ν^2`. Therefore

   \[
   \frac{\langle f,L'_{\mu'}f\rangle_{\mu'}}{\|f\|_{\mu'}^2} \ge \frac{a}{b}.
   \]
3. *Upper bound.* Any mean-zero function `f(U_e)` of one fine link `e` satisfies `R'f=0` (under the pointwise group average of `U_e -> g_x U_e g_y^{-1}`) and `<f,L'f>/‖f‖² ≤ 1` because exactly `n'^d` cubes contain `e` and each `(I-P'_x)` is a contraction; hence `λ_min^perp ≤ 1`. ∎

**Corollary 2 (actual 4D SU(2) Wilson, finite volume).** On `Λ_M^4` with Wilson measure in the normalization

\[
d\mu_\beta(U) = Z(\beta)^{-1}\exp\Big(\frac{\beta}{2}\sum_p \chi_{1/2}(U_p)\Big)\,dU ,
\]

there are `P = 6 M^4` plaquettes and `|χ_{1/2}| ≤ 2`, so `g` ranges between `e^{-βP}/Z` and `e^{βP}/Z`; hence `b/a ≤ e^{2βP}=e^{12βM^4}` and

\[
\boxed{\ e^{-12\beta M^4} \le \lambda_{\min}^{\perp}(\beta) \le 1\ } .
\]

Equivalently, for the `A'`-restricted full-space floor, `1 ≤ 1/λ_min^perp(β) ≤ e^{12βM^4}`. At `β=0` this is exactly `λ_min^perp=1`. For other Wilson normalizations replace `β` by the corresponding `2γ` if `exp(γ sum χ_{1/2})` is used.

**Scope and limitation.** This is an explicit universal finite-volume bound with no nonperturbative smallness assumption; it is not uniform on a dyadic tower because `12βM^4` grows with the volume.

### 2.2 Sharpened small-`β` bound for actual 4D SU(2) Wilson (`PROVED`, finite-volume perturbative)

**Theorem 3.** In the same normalization on a fixed legal 4D torus `Λ_M^4`, let `n'=2n ≥ 2` be a proper cube side and take `e` a fine link in direction `1`. Then as `β ↓ 0`,

\[
\boxed{\ \lambda_{\min}^{\perp}(\beta) \le 1 - \frac{3}{16n'}\beta^2 + O(\beta^3),\qquad
C_A^{\min,\mathrm{full}}(\beta) \ge 1 + \frac{3}{16n'}\beta^2 + O(\beta^3).\ }
\]

**Proof.**

1. Take `f = h_e - E_μ h_e` with `h_e = tr U_e = χ_{1/2}(U_e)`, normalized `‖h_e‖_{L^2(Haar)}² = 1`. Since `R' h_e = 0`, `f ∈ A'^⊥`. Only the `n'^d` cubes containing `e` contribute to the Rayleigh quotient:

   \[
   \frac{\langle f,L'f\rangle}{\|f\|^2}
   = 1 - \frac{1}{n'^d\|f\|^2}\sum_{x\ni e}\|P'_x f\|^2 .
   \]

2. Expand the conditional numerator in `β`: `exp((β/2)χ_p)=1+(β/2)χ_p+O(β^2)`. To order `β`, a plaquette contributes to `P'_x h_e` iff it contains `e` and no other link with base in cube `x` (otherwise an interior-link Haar integral vanishes). For such a plaquette with exterior product `A_p`, the exact SU(2) Weingarten identity gives

   \[
   \int_{SU(2)} \mathrm{tr}(U)\,\mathrm{tr}(U A_p)\,dU = \frac{1}{2}\mathrm{tr}(A_p),
   \]

   so the amplitude per only-`e` plaquette is `(β/2)·(1/2) = β/4`, with squared norm coefficient `β²/16` (using `E|tr A_p|²=1` for the disjoint exterior Haar products; cross terms vanish by disjointness/orthogonality). Denominator and `E_μ h_e` corrections start at `β²`, contributing only `O(β³)`.

3. *Cube count.* Write `e` with base `p` in direction `0` (coordinates `1..d-1` transverse). A cube anchor `x` containing `e` exposes an only-`e` plaquette in plane `(0,ν)` precisely when `x_ν = p_ν` (base at the lower transverse face; the plaquette at base `p-e_ν` has its other three link bases outside the cube). For each transverse direction `ν`, there are `n'` choices of `x_0` and `n'` choices for each of the other `d-2` transverse coordinates, i.e. `n'^{d-1}` anchors; summing over the `d-1` transverse directions gives `(d-1)n'^{d-1}` only-`e` plaquettes over all cubes containing `e`. Equivalently, for `d=4`, `Σ_{x∋e}|T(x)| = 3 n'^3`.

4. Therefore

   \[
   \sum_{x\ni e}\|P'_x f\|^2 = \frac{\beta^2}{16}(d-1)n'^{d-1} + O(\beta^3),
   \]

   and dividing by `n'^d` yields, for `d=4`,

   \[
   \frac{\langle f,L'f\rangle}{\|f\|^2}
   = 1 - \frac{3}{16n'}\beta^2 + O(\beta^3).
   \]

   Since `λ_min^perp` is an infimum of Rayleigh quotients, `λ_min^perp ≤` this quotient. Finally `1/λ_min^perp ≥ 1 + (3/(16n'))β² + O(β³)`, and for the `A'`-restricted full-space floor `C_A^{min,full} ≥ 1/λ_min^perp`; together with the invariant trial giving `C_A^{min,gi}<1` at small `β>0`, the frontier is strictly separated. ∎

**Audit note on the earlier estimate.** The earlier one-cube calculation quoted `(3/(4n'^4))β²` for the cube with `e` at a corner. Re-deriving from its own stated expansion `exp((β/2)χ)=1+(β/2)χ+...` and `∫tr(U)tr(UA)=1/2 trA` gives per-plaquette squared coefficient `(β/2 · 1/2)² = β²/16`, so the one-corner-cube coefficient is `3/(16n'^4)`, and summing all `3n'^3` boundary-exposed cubes (not just one corner cube) upgrades the bound to `3/(16n')`. In 4D the corrected sharpened coefficient is larger than the quoted one by `n'^3/4` (e.g. at `n'=2`, `3/32` versus `3/64`; at `n'=4`, `3/64` versus `3/1024`). The qualitative positivity/separation conclusion is unchanged; the exact finite combinatorial counts and Weingarten identities are verified in `checks.py` (S1, S2).

---

## 3. Ledger verdict and minimal missing lemma

| Item | Status after this report | Evidence |
|---|---|---|
| Gauge compression physical kernels | `PROVED` exact algebra: physical data live on `A'`; compressed critical criterion via `S(α)`, `D=PL'P`; `A'^⊥` artifacts separated | four-sector decomposition; exact 1D/2D witness checks |
| `A'`-restricted full extension | `PROVED`: `gi H2 ∧ C_A ≥ 1/λ_min^perp`; `C_B` unchanged above floor | block table; product-Haar exact floor 1 |
| Natural full-coarse extension zero-block claim | `COUNTEREXAMPLE`: `Q=I, P=0, T_c≠0` on `UB^c`; exact witness `(q_A,q_B,q_L)=(0,1,3/2)`; extra `r_B` / `W` / cross-block constraints | S4 exact; 2D `r_B=273/269` exact certificates |
| Universal `λ_min^perp` upper bound `≤1`; `=1` at `β=0` | `PROVED` | single-link trial; Walsh/character diagonalization |
| Universal density-ratio lower bound `a/b`; Wilson `e^{-12βM^4}` | `PROVED` finite-volume | Theorem 1 and Corollary 2; S3 exact test on 2D Z2 brackets |
| Small-`β` actual 4D Wilson bound `1 - (3/(16n'))β² + O(β³)` | `PROVED` finite-volume perturbative | Theorem 3; S1/S2 exact Weingarten/count checks |
| Actual 4D SU(2) Wilson `(H2)` on `A'` | `OPEN` | no new Wilson dynamics estimate |
| Uniform lower bound on `λ_min^perp` in `(β,L,n')` | `OPEN` (minimal missing lemma) | density-ratio bound decays as `e^{-12βM^4}` |
| Natural full frontier equals `gi frontier ∩ {C_A floor}`? | `OPEN` (cross-block LMI; comparison `r_B` vs `C_B^{min,gi}(∞)`) | `r_B=273/269` active, `r_A=273/257`; general equality not proved |

**Minimal missing lemma (precise).** For actual finite-`β` 4D SU(2) Wilson on the dyadic tower, none of the exact compression algebra bounds the physical constants: one needs a nonperturbative lower bound

\[
\lambda_{\min}^{\perp}(\beta_W;L,n') \ge \ell_0(\beta_W,\ldots) > 0
\]

uniform along the tower (the universal density-ratio bound gives only `e^{-12βM^4}`), together with the physical fibre/leakage estimates `λ_min(D) ≥ λ_0` and a Schur-complement bound `S(α)` on `A'`, and, for the natural full-space extension, a cross-block `UB^c ↔ W` LMI control. Until then the physical `(H2)` and any uniform full-space frontier for actual 4D SU(2) Wilson remain `OPEN`; all finite-dimensional/toy results above are exact algebra or finite-volume perturbative statements, not infinite-volume or mass-gap claims.

---

## 4. Reproducible checks

All checks are pure Python 3 stdlib with exact `Fraction` arithmetic; run `python3 checks.py` (log in `checks.log`):

- **S1a:** exact SU(2) Weingarten identity `∫ tr(U) tr(U A)dU = (1/2)tr A` on rational test matrices - PASS.
- **S1b-S1c:** amplitude bookkeeping `(β/2 · 1/2)² = β²/16`; corrected coefficients and exact comparison with the earlier formula for `d=2,3,4`, `n'=2..5` (4D: `n'=2 -> 3/32` vs `3/64`; `n'=3 -> 1/16` vs `1/108`; `n'=4 -> 3/64` vs `3/1024`; `n'=5 -> 3/80` vs `3/2500`) - PASS.
- **S2:** exact count of cubes containing `e` and only-`e`-interior plaquettes: sum equals `(d-1)n'^{d-1}`, maximum per cube `d-1`, for `d=2,3,4`, `n'=2..5` - PASS.
- **S3:** density-ratio arithmetic on the exact 2D Z2 `2x2` table brackets: at `m=1/2`, `a/b=1/81 <= λ_min^perp ∈ [12500/25221, 938571609723/1893730083728]`; at `m=4/5`, `1/6561 <= λ_min^perp ∈ [100000/1300673, 3705962776082388/48202447525863379]` - PASS.
- **S4:** exact 1D Z2 `4 -> 2` witness `f_B=(-1)^{U_0+U_1}`: `Q f_B=f_B`, `q_A=0`, `q_B=1`, `q_L=3/2` - PASS.

Final line: `ALL CHECKS PASS`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
