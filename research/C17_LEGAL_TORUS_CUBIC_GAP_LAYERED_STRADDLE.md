# Integrator card - Cubic-torus gap for unitary maximal-torus critical values, anisotropic layered 2-straddle, and exact complex two-link constant classification

- **Exact claims / labels.**
  1. `PROVED` (finite-lattice theorem, untwisted periodic links): on every cubic 4-torus `Λ_L=(Z/LZ)^4`, `L≥2` (hence every legal `L≥8` cubic torus), **no critical point of the unitary U(1) Wilson action has action exactly 2**; more strongly every U(1) critical action lies in `{0} ∪ [c_6,∞)` with `c_6=(23−5√5)/4 = 2.9549150281…`. The proof is a cocycle-winding/flux argument: any nonzero cube-boundary winding costs at least `c_6` (six-angle cube-jump lemma), any nonzero coordinate 2-torus period costs at least `8` (Cauchy + `1−cos x ≥ 2x²/π²`), and in the zero-winding sector the pairing identity `Σ_P c_P sin c_P = 0` forces every plaquette curvature into `{0,π}`, where weight 1 is excluded by cube parity.
  2. `PROVED` (SU(2) corollary): the same statement holds for every `SU(2)` configuration whose links all lie in a common maximal torus `T` (all diagonal, possibly nonconstant and noncentral links), because off-torus first variations of `tr U_P` vanish identically and the SU(2) critical equations reduce exactly to the U(1) equations.
  3. `PROVED` / `COUNTEREXAMPLE` (sharp anisotropic ceiling, periodic links): the explicit layered configuration on the legal anisotropic shape `(8,8,8,L)`, `L≥8`, with `U_1(x)=diag(e^{−2π i x_3/L},e^{2π i x_3/L})` and other links `I`, is an exact real critical point of the full SU(2) Wilson action with `A(L)=512 L (1−cos(2π/L))`. Rational interval certificates give `A(5053)=2.00009372739…>2` and `A(5054)=1.99969798279…<2`; the family never equals 2 (rational-algebraic-integer/Niven obstruction) and `A(L)→0`; already `A(5054)<c_*=3π²/11`. Thus no shape-uniform floor at 2 (or at `c_*`) exists on legal anisotropic tori, while exact 2 is never hit by this family.
  4. `PROVED` (complex `SL(2,C)` constant-link sector, two active links): for constant links `(g_1,g_2,I,I)` on any torus of volume `V`, Fricke's identity `tr[g_1,g_2]=x²+y²+z²−xyz−2` (`x=tr g_1,y=tr g_2,z=tr(g_1g_2)`) reduces criticality to `2x−yz=2y−xz=2z−xy=0`. The solutions are `(0,0,0)` (per-site critical value `f=2`) and the four sign patterns in `{±2}` with `xyz=8` (`f=0`). Hence total critical actions are exactly `{0,2V}` (`V>1`), so `2∉V_crit` in this complex sector for every torus of volume `V>1`, including legal `V≥4096`.
  5. `OPEN` (explicitly not claimed): general real noncentral-curvature `SU(2)` criticals on cubic `L≥8`; nonconstant complex `SL(2,C)` criticals; four-active-link complex constant links (including the exact status of the numerical `A_C=0` non-flat witness); general untwisted anisotropic U(1) exact-2 membership; twisted nonconstant sectors; nonlinear H2 convolution/collision at 2; all actual 4D continuum SU(2) Wilson `H2/O4c/Wall-II/existence/mass-gap` targets.
- **Scope.** Exact finite 4D lattice torus statements: cubic `L^4` for claims 1-2, anisotropic legal `(8,8,8,L)` (`L≥8`) for claim 3, constant-link `SL(2,C)` two-active-link reduction for claim 4. Claim 1 is for periodic (untwisted) link fields. No continuum/Wilson-millennium theorem is claimed; the anisotropic family does not solve the exact-2 membership question.
- **Constants.** `c_6=(23−5√5)/4=2.954915028125…`; quadratic bound `1−cos x ≥ 2x²/π²` on `[−π,π]`; nonzero cubic period floor `8k²≥8`; layered `A(L)=512L(1−cos(2π/L))`, certificates at `L=5053` (`>2`) and `L=5054` (`<2`, `<c_*=2.6917102912…`), limit `0`; complex two-link per-site critical values `{0,2}`, total `{0,2V}`; two-link explicit action-2 pair `g_1=diag(i,−i)`, `g_2=[[0,i],[i,0]]`, `tr[g_1,g_2]=−2`.
- **Files.** `CLAIM.md`, `checks.py` → `checks.log` (**76 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction`/Gaussian-rational arithmetic with rational Taylor interval certificates), `REPORT.md`, `explore.py`, `explore.log`.
- **One-line public summary.** A winding/cocycle argument excludes action 2 for all unitary abelian (common maximal-torus) critical points on cubic tori with barrier `(23−5√5)/4`, an explicit periodic layered family on legal anisotropic tori straddles 2 and accumulates at 0, and complex two-active-link constant links have exact critical actions `{0,2V}`.
- **Opening exploited.** earlier report excluded only the projective-flat/central-plaquette sector (`2∉V_crit`, floor 12); earlier report/earlier report covered finite-subgroup 2D tests and 2D complexified-U(1) lifts; earlier report handled constant abelian flux and anisotropic straddling in the constant-curvature formula; earlier report left complex constant-link classification open/numerical; earlier report/earlier report recorded the `t=2` Borel and atypical-infinity context. None gave a general noncentral diagonal/maximal-torus exclusion or a periodic-link anisotropic straddle family.
- **Ledger item moved.** `C17-L3`: from “projective-flat only; general noncentral/complex OPEN” to (i) a `PROVED` cubic-torus gap for the **entire unitary common-maximal-torus sector** (nonconstant noncentral links included), (ii) a `PROVED`/`COUNTEREXAMPLE` anisotropic ceiling and exact straddle certificates independent of twisted-flux conventions, and (iii) a `PROVED` exact complex `SL(2,C)` two-active-link constant-link classification. The remaining open leaf is narrowed to genuine noncentral plaquette curvature (`SU(2)`/nonconstant `SL(2,C)`) and the listed residual sectors. Actual 4D SU(2) Wilson targets remain `OPEN`.

---

## 1. Opening → result → ledger status change

The previous wave left `C17-L3` at: projective-flat/central-plaquette sector excluded on all-side-`≥2` tori with action floor 12 (earlier report); finite-subgroup `Q8/2T` 2D testbeds and 2D complexified-U(1) lifts excluded (earlier report); constant abelian flux excluded algebraically on all shapes `V>4`, with anisotropic flux values `1.99889` on `(79,8,8,8)` and `2.00842` on `(37,17,8,8)` straddling 2 (earlier report); complex constant-link classification left open after numerical `A_C=0` and `A_C=−2L⁴` witnesses (earlier report). No seed treated arbitrary nonconstant diagonal/maximal-torus configurations, and the anisotropic straddle construction was tied to the constant-curvature formula `2πn/(L_μL_ν)`.

Here a different method - integer-lift cocycle winding, a six-angle cube-jump bound, a quadratic flux bound, and pairing of the critical equation with an exact lift - produces a theorem over the whole unitary abelian sector on cubic tori and an explicit periodic-link anisotropic counterexample to any uniform floor. A separate exact trace/Fricke computation settles the two-active-link complex constant-link sector. The ledger moves as recorded in the Integrator card; no claim is made on general noncentral plaquette curvature or actual 4D SU(2) Wilson.

## 2. Cubic-torus U(1) theorem

### 2.1 Curvature cochain and critical equation

Let `Λ_L=(Z/LZ)^4`, `L≥2`, with periodic U(1) link angles `θ_e∈R/2πZ`. Choose link representatives and define the real plaquette lifts `Θ_P=Σ_{e∈∂P}±θ_e` and their principal representatives `c_P∈(−π,π]` (`c_P≡Θ_P mod 2π`). The Wilson action and its first variation depend only on `c_P`:
\[
 A=\sum_P(1-\cos c_P)=\sum_P(1-\cos\Theta_P),\qquad
 \frac{\partial A}{\partial\theta_e}=\sum_{P\ni e}s_{P,e}\sin c_P=0 .
\]
Thus `s_P:=\sin c_P` is coclosed: `d^*s=0`. The principal curvature is closed mod `2π`: around every 3-cube the oriented sum of the six `c_P` is `2π m_C`, `m_C∈Z`, because the six face holonomies multiply to `I`.

### 2.2 Lemma 1 (cube-jump bound, `PROVED`)

If six angles `c_i∈[−π,π]` satisfy `Σ|c_i|≥2π`, then
\[
 \sum_{i=1}^6 (1-\cos c_i)\;\ge\; c_6:=\frac{23-5\sqrt5}{4}=2.954915028125\ldots>2 .
\]
*Proof.* Set `y_i=|c_i|∈[0,π]`; `f(y)=1−cos y` is increasing on `[0,π]`, so reducing some coordinates to make `Σy_i=2π` can only lower the sum, and it suffices to minimize `Σf(y_i)` on `{0≤y_i≤π, Σy_i=2π}`. At an interior point Lagrange multipliers give `sin y_i=λ`, hence `y_i∈{β,π−β}`. At the boundary `y_i∈{0,π}`. Enumerating the integer multiplicities `(n_0,n_π,n_β,n_{π−β})` with total 6 and sum `2π` (the full candidate table is machine-checked in `checks.py` §A) leaves the minimum at one `π` and five `π/5`:
\[
 \sum f = 2 + 5\bigl(1-\cos(\pi/5)\bigr)
 =2+\frac{5(3-\sqrt5)}4=\frac{23-5\sqrt5}{4}.
\]
The other candidates are `3` (six `π/3`), `2+5(1-\cos(\pi/4))=3.17157…` (five `π/4` and one `3π/4`), and `4` (two `π`). Since `(23-5\sqrt5)/4>2 ⇔ 15>5\sqrt5 ⇔ 3>\sqrt5`, the bound follows. ∎

### 2.3 Lemma 2 (quadratic bound, `PROVED`)

For `|x|≤π`, `1−cos x ≥ (2/π²)x²`.
*Proof.* `h(x)=(1−cos x)/x²` is even and decreasing on `(0,π]` because its derivative has the sign of `x sin x−2(1−cos x)≤0`; hence `h(x)≥h(π)=2/π²`. ∎

### 2.4 Theorem 1 (cubic-torus gap, `PROVED`)

Let `L≥2` and let `U` be a periodic U(1) configuration on `Λ_L` critical for the Wilson action. Then its action lies in `{0}∪[c_6,∞)`; in particular **`A(U)≠2`**.

*Proof.* Let `A=Σ(1−cos c_P)`.

**Step 1 (cube sums).** If some cube has `m_C≠0`, its six oriented face angles sum to `2πm_C`, so the sum of their absolute values is `≥2π`; Lemmas 1 gives `A≥c_6`.

**Step 2 (assume `A<c_6`).** Then every cube has `m_C=0`, so `c` is a real closed 2-cochain on the cubical 4-torus. For each coordinate 2-plane `μν` and each transverse slice `S`, the product of the `L²` face holonomies on that 2-torus telescopes to `1`; hence `K_{μν}(S)=Σ_{P∈S}c_P ∈ 2πZ`. Since `c` is closed over `R`, `K_{μν}` is independent of the slice; write `K_{μν}=2π k_{μν}`, `k_{μν}∈Z`.

If some `k_{μν}≠0`, sum over all plaquettes of that plane. There are `V=L⁴` such plaquettes; each transverse slice contributes `2πk_{μν}`, and there are `L²` slices, so `Σ_{plane}c_P=L²(2πk_{μν})`. Lemma 2 and Cauchy-Schwarz give
\[
 A_{\text{plane}}\ge \frac{2}{\pi^2}\sum_{\text{plane}}c_P^2
 \ge \frac{2}{\pi^2}\frac{\bigl(L^2\cdot 2\pi k_{\mu\nu}\bigr)^2}{L^4}
 =8k_{\mu\nu}^2\ge 8>c_6,
\]
contradicting `A<c_6`. Therefore all `k_{μν}=0`.

**Step 3 (zero periods).** A real closed 2-cochain on `T^4` with zero periods on the six coordinate 2-tori is exact: `c=d\tilde\theta` for a real periodic 1-cochain `\tilde\theta`. Pair the critical equation `d^*(\sin c)=0` with `\tilde\theta`:
\[
 0=\sum_e\tilde\theta_e\,(d^*\sin c)_e
 =\sum_P(d\tilde\theta)_P\sin c_P
 =\sum_P c_P\sin c_P .
\]
For `c_P∈(−π,π]`, `c_P\sin c_P≥0`, with equality iff `c_P∈{0,π}`. Hence every plaquette has curvature `0` or `π`, and `A=2·wt` where `wt` is the number of `π` faces. If `A<c_6` and `wt≥1`, then `2·wt<c_6<6` forces `wt=1` or `2`. Weight 1 is impossible because the unique cube containing the single `π` face and no other selected face would have nonzero cube sum (the opposite transverse face exists as `L≥2`); weight 2 gives `A=4>c_6`. Hence `A=0`. ∎

*Remark on sharpness of the method.* The constants `c_6` and `8` are barriers of the proof; we do not claim `c_6` is attained by a critical configuration. The theorem already excludes `A=2` with a robust margin.

## 3. Extension to all common-maximal-torus SU(2) configurations (`PROVED`)

Let `T={diag(e^{iθ},e^{−iθ})}⊂SU(2)` be a fixed maximal torus and let `U_μ(x)∈T` for every link (all links diagonal in the same basis; they may vary arbitrarily with `x` and need not be central). Write `U_μ(x)=diag(e^{iθ_μ(x)},e^{−iθ_μ(x)})`. Every plaquette holonomy is diagonal.

Consider a right variation `U_e↦U_e e^{εX}`, `X∈su(2)`. The derivative of `tr U_P` is `tr(X D_e)` where `D_e` is a diagonal matrix (the cyclic product around `P`). For `X` off-diagonal, `tr(XD_e)=0`; for `X=iσ_3`, the derivative is the U(1) variation of the same `θ_e`. Therefore all off-torus first variations vanish identically, and `U` is SU(2)-critical iff its angles `θ` are U(1)-critical. The actions coincide. Theorem 1 gives:

**Corollary.** For every `L≥2`, every SU(2)-critical configuration on `Λ_L` whose links lie in a common maximal torus has action in `{0}∪[c_6,∞)`; in particular `A≠2`.

This covers nonconstant and noncentral diagonal-link configurations, a sector not treated by earlier report (projective-flat) or earlier report (finite subgroups / 2D lifts). It does **not** cover links that do not simultaneously lie in one maximal torus; that is the remaining noncentral-curvature leaf.

## 4. Sharp anisotropic ceiling: periodic layered critical family

### 4.1 Construction and exact criticality (`PROVED`)

Let `Λ=(Z/8Z)^3×Z/LZ` with `L≥8` (all sides `≥8`, `V=512L`). Write `x=(x_0,x_1,x_2,x_3)` and define
\[
 U_1(x)=\operatorname{diag}\bigl(e^{-2\pi i x_3/L},e^{2\pi i x_3/L}\bigr),\qquad
 U_0(x)=U_2(x)=U_3(x)=I .
\]
All links are diagonal, so by §3 it suffices to check U(1) criticality. Every plaquette in plane `(1,3)` has holonomy
\[
 U_1(x_3)\,U_1(x_3+1)^{-1}
 =\operatorname{diag}\bigl(e^{2\pi i/L},e^{-2\pi i/L}\bigr)
\]
(with the wrap `x_3=L−1→0` giving the same value mod `2π`); all other plaquettes are `I`. The number of `(1,3)` plaquettes is `V`, hence
\[
 A(L)=V\bigl(1-\cos(2\pi/L)\bigr)=512L\bigl(1-\cos(2\pi/L)\bigr).
\]
Criticality: each `U_1` link lies in two `(1,3)` plaquettes with opposite incidence and equal `sin(2π/L)`, and each `U_3` link likewise in two `(1,3)` plaquettes with opposite incidence; the remaining identity links see only zero-curvature plaquettes. Thus all forces vanish, and by §3 the configuration is critical in full SU(2). The direct plaquette/force enumeration is machine-checked for shapes `(8,8,8,8)`, `(8,8,8,9)`, `(8,8,8,17)` in `checks.py` §D.

### 4.2 Exact 2-straddle (`PROVED`, rational interval certificates)

Using a rational bracket `π∈[π_lo,π_hi]` (width `10^{-50}`) and alternating Taylor bounds for `cos` on `(0,1)` (`checks.py` §D), exact `Fraction` intervals certify
\[
 A(5053)=2.00009372739\ldots>2,\qquad
 A(5054)=1.99969798279\ldots<2,\qquad
 A(5054)<c_*=\frac{3\pi^2}{11}=2.691710291\ldots .
\]
Thus on legal anisotropic tori - already in the untwisted periodic-link sector - a real SU(2)-critical value lies below `2` and below `c_*`, and neighboring shapes straddle `2`. This is a `COUNTEREXAMPLE` to any statement that every known real critical value on legal shapes lies above `2`/`c_*`; it is not an exact hit at `2`.

### 4.3 Non-equality and accumulation (`PROVED`)

If `A(L)=2`, then `2\cos(2\pi/L)=2−4/(512L)=2−1/(128L)`. The left side is an algebraic integer (sum of roots of unity) and rational, hence an integer; the right side is a rational strictly between `1` and `2` for `L≥1`, contradiction. (Equivalently Niven's theorem applied to the rational value `1−1/(256L)`.) Therefore `A(L)≠2` for every `L`. As `L→∞`,
\[
 A(L)=512L\Bigl(\frac{2\pi^2}{L^2}+O(L^{-4})\Bigr)
 =\frac{1024\pi^2}{L}+O(L^{-3})\longrightarrow 0 .
\]
So exact real critical values on legal anisotropic tori accumulate at `0`, and no shape-uniform lower bound above `2` can hold. On the cubic torus the same construction at `L=8` has action `1200`, consistent with Theorem 1's cubic gap.

### 4.4 Scope note on constant-curvature conventions

earlier report's constant abelian-flux value `V(1−cos(2πn/(L_μL_ν)))` uses the constant-field-strength/twisted-bundle angle `2πn/(L_μL_ν)`. For strictly periodic single-valued links, a constant plaquette curvature `c` in a plane of sides `L_μ,L_ν` must satisfy the row-sum quantization `L_μ c,L_ν c∈2πZ`, which is stronger than `L_μL_ν c∈2πZ`. The layered family above does not depend on that convention: it is an explicit periodic-link configuration and independently proves the anisotropic straddle/accumulation ceiling. The earlier earlier report arithmetic (`A(632)=1.99889…`, `A(629)=2.00842…`) is reproduced only as quoted arithmetic in `checks.py` §F, not used as a premise.

## 5. Complex `SL(2,C)` two-active-link constant links (`PROVED`)

Let `g_1,g_2∈SL(2,C)` and `g_3=g_4=I` be constant links on any 4D torus of volume `V` (periodic links); let `x=tr g_1`, `y=tr g_2`, `z=tr(g_1g_2)`. By the Fricke trace identity (verified exactly on Gaussian-rational matrices in `checks.py` §E),
\[
 \operatorname{tr}[g_1,g_2]=x^2+y^2+z^2-xyz-2=:F(x,y,z),\qquad
 f:=\text{action per site}=1-\frac12 F(x,y,z).
\]
The total action is `A=V f`. For noncentral `g_1,g_2`, the functionals `tr(g_1X)`, `tr(g_2g_1X)` on `sl(2,C)` are linearly independent, so `(x,z)` are local coordinates on variations of `g_1` (and `(y,z)` for `g_2`). Criticality is therefore equivalent to
\[
 F_x=2x-yz=0,\qquad F_y=2y-xz=0,\qquad F_z=2z-xy=0 .
\]
If one of `x,y,z` vanishes, all three vanish. Otherwise multiplying `yz=2x`, `xz=2y`, `xy=2z` gives `(xyz)^2=8xyz`, hence `xyz=8`; then `2x^2=xyz=8` gives `x^2=4`, similarly `y^2=z^2=4`, and the only sign solutions satisfying all three equations are `(2,2,2)`, `(−2,−2,2)`, `(−2,2,−2)`, `(2,−2,−2)`. At `(0,0,0)`, `F=−2` and `f=2`; at the four `±2` solutions `F=2` and `f=0`. If either `g_i=±I`, the commutator is trivial and `f=0`. Hence the complete per-site critical value set is `{0,2}`; the total-action critical value set is `{0,2V}`. For every torus with `V>1` (in particular legal `V≥4096`), `2` is not a critical value in this complex constant-link sector.

Realizations: `(x,y,z)=(0,0,0)` is attained by `g_1=diag(i,−i)`, `g_2=[[0,i],[i,0]]` (in SU(2)⊂SL(2,C)), giving `tr[g_1,g_2]=−2` and `f=2`; the commuting pair `g_1=g_2=diag(i,−i)` gives `f=0`. The result covers nonunitary complex matrices as well because the algebraic elimination is over `C`.

This does not classify four-active-link complex constant links or nonconstant `SL(2,C)` configurations; earlier report's non-flat `A_C=0` witness remains `NUMERICAL` and is not used as a premise.

## 6. Exact boundary: what remains OPEN

1. **General real noncentral-curvature SU(2)** on cubic `L⁴`, `L≥8`: configurations whose links do not lie in one maximal torus; `2∈V_crit` remains undecided.
2. **General complex SL(2,C)**: nonconstant configurations and four-active-link constant links; exact status of non-flat `A_C=0` and absence/presence of `A_C=2`.
3. **General untwisted anisotropic U(1)/maximal-torus** exact-2 membership (the layered family hits neither; our bounds can drop below 2 there, so the cubic theorem does not extend).
4. **Twisted boundary/twisted-bundle sectors** beyond the quoted constant-curvature algebra and our periodic-link family.
5. **Nonlinear H2 convolution, Borel zeros, atypical infinity and physical Stokes** at `t=2` (atypical values at infinity are all `C` by earlier report; no finite-torus theorem here addresses convolution/zeros).
6. **Actual 4D continuum SU(2) Wilson**: `H2`, `O4c`, `Wall-II`, existence and mass gap remain `OPEN`; no toy/finite-torus/lattice statement above transfers to them.

## 7. Reproducibility and audit

`python3 the working archive/earlier report/checks.py > the working archive/earlier report/checks.log` gives **SUMMARY: 76 PASS / 0 FAIL**, `EXIT:0` (deterministic; runtime < a few seconds). Sections:

- **A:** KKT candidate enumeration for the six-angle lemma, exact constant `c_6=(23−5√5)/4`, exact `c_6>2`, quadratic inequality spot checks.
- **B:** cubic plane Cauchy bound `8k²` for `L=2..8`, cube-jump barrier.
- **C:** exact Gaussian-rational `SU(2)` diagonal configuration arithmetic: all plaquettes diagonal, action real exact, cyclic right-variation coefficient diagonal, `tr(X_off D)=0` exact, torus variation `tr(X_diag D)=i(d−d^{−1})` exact.
- **D:** exact plaquette/curl/force enumeration of the layered critical configuration for `(8,8,8,8)`, `(8,8,8,9)`, `(8,8,8,17)`; rational `π` bracket and alternating Taylor interval certificates for `A(5053)>2`, `A(5054)<2`, `A(5054)<c_*`; exact non-equality certificates `2−1/(128L)∉Z`.
- **E:** exact Fricke identity on ten Gaussian-integer `SL(2,C)` pairs; solution verification; explicit action-2 pair; total-action `{0,2V}` absence of `2`.
- **F:** inherited constants `c_*`, central link-star weight 6/action 12, earlier report twisted-flux arithmetic and algebraic-integer check, layered `<c_*` check.

Read-only credits: earlier report (projective-flat exclusion, action-12 central floor), earlier report/earlier report (finite-subgroup/2D testbeds and lift scaling), earlier report (constant abelian flux algebraic-integer obstruction and anisotropic arithmetic), earlier report/earlier report (legal-torus status and `c_*`), earlier report (complex constant-link witnesses and Fricke context), earlier report (atypical infinity and Borel context). New material: the cube-jump lemma, cubic flux/cochain/pairing theorem, maximal-torus SU(2) extension, periodic layered anisotropic straddle family and rational certificates, and the exact complex two-active-link classification.

## 8. Label ledger

| Item | Label | Evidence |
|---|---|---|
| Cube-jump six-angle lemma and `c_6` | `PROVED` | §2.2; `checks.py` §A |
| Cubic-torus U(1) critical gap `A∈{0}∪[c_6,∞)` (periodic links) | `PROVED` | §2.4; `checks.py` §B |
| Common-maximal-torus SU(2) critical gap (noncentral diagonal links) | `PROVED` | §3; `checks.py` §C |
| Layered legal anisotropic critical family, straddle and accumulation | `PROVED` / `COUNTEREXAMPLE` to uniform floor | §4; `checks.py` §D |
| Complex `SL(2,C)` two-active-link constant critical values `{0,2}` per site | `PROVED` | §5; `checks.py` §E |
| General noncentral-curvature SU(2), nonconstant complex SL(2,C), four-link complex constant, untwisted anisotropic exact 2, twisted nonconstant, H2 convolution | `OPEN` | §6 |
| Actual 4D SU(2) Wilson H2/O4c/Wall-II/existence/mass gap | `OPEN` | §6 |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
