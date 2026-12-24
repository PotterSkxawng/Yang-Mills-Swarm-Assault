# Four-block gauge compression, exact W-block C_B floors, and erratum to the two-block full-space H2 formula

**Scope:** Campaign C15/C14 exploitation report (gauge compression, physical kernels, higher-chaos testbeds).
**Code/log:** `checks.py` -> `checks.log` (**27 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction`/integer arithmetic, deterministic).
**Labels:** `PROVED` = complete finite/exact algebra or exact rational computation; `NUMERICAL` = float power iteration, not a proof; `COUNTEREXAMPLE` = exact finite-model witness; `OPEN` = actual 4D SU(2) Wilson target.

---

## 0. Result card

1. **Four-block compression theorem (`PROVED`; independent re-derivation and application).** For any finite-lattice gauge-invariant probability measure `mu'`, equivariant surjective block map `c` with induced coarse action `rho`, lift `U`, `Q=UU^*`, `P=I-Q`, and gauge-invariant subspace `A'=L^2(mu')^G`, the orthogonal splitting is **four blocks**
   \[
   L^2(\mu')=U A'^c\oplus H_\perp\oplus W\oplus K_g,\qquad
   A'=U A'^c\oplus H_\perp,\qquad A'^\perp=W\oplus K_g,
   \]
   with `W=U((A'^c)^\perp)`, `K_g=A'^\perp\cap\ker U^*`, `H_\perp=A'\cap\ker U^*`, and
   \[
   Q=I,\ P=0,\ T_c=U L_c U^*\ \text{on }W;\qquad Q=0,\ P=I,\ T_c=0\ \text{on }H_\perp\oplus K_g .
   \]
   Hence `Q` and `T_c` are **not** generally zero on `A'^perp`; the repeated two-block statement `Q=P-1=T_c=0` on `A'^perp` in the C15 dossier item C15-2 and in several C15 reports is false. On `A'^perp=W\oplus K_g` the exact full-space H2 condition is the coupled Schur criterion of earlier report: with `L'=[[L_WW,L_WK],[L_KW,L_KK]]`,
   \[
   \frac1{C_A}P+\frac1{C_B}T_c\preceq L'
   \iff
   \begin{cases}
   S_{gi}(C_A,C_B),\\
   L_{KK}-C_A^{-1}I\succeq0,\\
   C_B^{-1}T_c|_W\preceq L_{WW}-L_{WK}(L_{KK}-C_A^{-1}I)^{-1}L_{KW}.
   \end{cases}
   \]
   In particular, even when `L_WK=0`, the `W` block adds the independent `C_B` floor
   \[
   C_B\ \ge\ \max_{F\in(A'^c)^\perp}\frac{E^c_n(F)}{E'_{n'}(F\circ c)} .
   \tag{W-floor}
   \]
   The two-block formulas `S_full ⇔ S_gi ∧ C_A ≥ 1/λ_min^⊥` and `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` therefore require the missing hypotheses `L_WK=0` **and** `(W-floor) ≤ C_B^{min,gi}(C_A)`; neither is part of the general compression theorem.

2. **New exact positive-beta W-block computation (`PROVED`, exact rational; finite 2D Z2 Wilson toy).** In the `4×2 -> 2×1`, `n'=2,n=1` Z2 Wilson testbed with weight `∏_p(q+p s_p)` at `m=tanh beta=p/q=1/2` (`q=2,p=1`), the lifted coarse non-invariant character `F=0110` (`h_1 v_0`) has exactly
   \[
   Z=16842752,\quad E^c_1(F)=\frac{131074}{66049},\quad E'_{2}(F\circ c)=\frac{45918}{23387},
   \]
   so its W-block `C_B` floor is
   \[
   \frac{E^c_1(F)}{E'_2(F\circ c)}=\frac{5963867}{5900463}=1.010745597\ldots>1 .
   \]
   In the twisted one-plaquette flux sector `eta=(-1,1,1,1,1,1,1,1)` the exact values are
   \[
   Z=16711680,\quad E^c_1(F)=2,\quad E'_2(F\circ c)=\frac{538}{273},\quad
   \text{W floor}=\frac{273}{269}=1.014869888\ldots>1 .
   \]
   At `m=0` (product Haar) the same character gives `E^c=E'=2` and floor `1`. Thus a positive-beta, finite-volume, **non-product** gauge-invariant family exists in which the `W`-block `C_B` floor is strictly above `1`; this is an exact counterexample to the blanket claim that pure-gauge/coarse-noninvariant modes "never add a `C_B` cost". The exact single-link value `E'_2(χ_e)=20389/23387` independently reproduces earlier report's positive-beta full-space `C_A` floor `23387/20389=1.14704...`.

3. **Exact `Q`/`T_c` witness and comparison with GI frontier (`PROVED` finite + `NUMERICAL`).** In the same 2D toy the coarse character `g=χ_{fmask(0110)}` is a lift (`g(U)=χ_{0110}(c(U))`), hence `Qg=g, Pg=0`, while `E^c>0` and `E'>0` show `T_c g≠0` and `L'g≠0`: `g` is a concrete vector in `W⊂A'^perp` on which the old `Q=T_c=0` assertion fails. Numerically (float power iteration, not a proof) the gauge-invariant `C_B` optimum in this toy is about `1.0969` (untwisted, 30 iterations) and `1.0805` (twisted, 40 iterations), both **above** the exact W-block floors `1.0107`/`1.0149`. Hence in these tested toys the final `C_B` frontier value happens to be dominated by the GI block; the exact W-floor is a new constraint but not the active maximum. Whether the W-block constraint can dominate GI in another measure/geometry, or in actual 4D SU(2) Wilson, remains `OPEN` (the strict coupling `[Q,L']≠0` is numerically nonzero in the 2D toy, so the Schur term is present but small on tested vectors).

4. **1D Polyakov exact check (`PROVED`).** On the 1D Z2 cycle `M=4 -> 2`, `n'=2`, with Polyakov weight `1+m h`, `m=1/2`, full 16-dimensional exact matrices give `[L',Π]=[T_c,Π]=[Q,Π]=0`, `Qg=g, Pg=0` for the coarse non-invariant character `g=χ_{c_0}`, with `⟨g,L'g⟩=11/8`, `⟨g,T_cg⟩=3/4`, and W-block generalized floor `6/7<1`; the GI `C_B` ratio is exactly `1`, and the K_g single-link `C_A` floor is `1`. Thus in 1D the W block is nonzero but never dominates GI; this is a clean separation between "nonzero block" and "active frontier".

5. **Erratum / correction to C15 consumer statements.** C15 dossier C15-1/C15-2 and the earlier report/earlier report transfer formulas must be read with the four-block criterion above; the proof step "`Q=T_c=0` on `A'^perp`" and the resulting general reduction `S_full ⇔ S_gi ∧ C_A≥1/λ_min^⊥` are `COUNTEREXAMPLE`; the exact statement is the block system in item 1. The positive-beta 4D small-beta strict `C_A` separation of earlier report remains valid because the single-link vector lies in `K_g` (exact residual-gauge argument), but its `C_B` equality clause is not proved by the old two-block identity and in general requires the W-floor and Schur conditions. For actual 4D SU(2) Wilson, `(H2)` on `A'`, uniform fibre/Schur constants, active W-dominance, and the mass gap remain `OPEN`; no breakthrough claim is made.

---

## 1. Proof of the four-block lemma

Let `U:L^2(mu^c)->L^2(mu')`, `UF=F∘c`. `U` is an isometry because `c_*mu'=mu^c`:
`<UF,UG>_{mu'}=<F,G>_{mu^c}`. Gauge equivariance `c(g·U)=rho(g)·c(U)` with surjective `rho` gives `F∈A'^c ⇔ UF∈A'`, hence `U A'^c⊂A'` and `U^*A'⊂A'^c` (for `f∈A'`, `U^*f` is coarse invariant after changing variables by `g`). Therefore
`A'=U A'^c⊕H_\perp` with `H_\perp=A'∩ker U^*`, and `Range U=U A'^c⊕W` with `W=U((A'^c)^\perp)` is orthogonal to `A'`:
for `F∈(A'^c)^\perp` and `h∈A'`, `<UF,h>=<F,U^*h>=0` as `U^*h∈A'^c`. The orthogonal complement of `A'` is `A'^perp=W⊕K_g`, `K_g=A'^perp∩ker U^*=A'^perp∩ker Q`; both direct sums are orthogonal by `U^*U=I`.

`Q=UU^*` is the orthogonal projection onto `Range U`. Hence `Q=I,P=0` on `Range U` (in particular on `W`), and `Q=0,P=I` on `ker U^*` (in particular on `K_g` and `H_\perp`). `T_c=U L_c U^*`: on `W=U(A'^c)^⊥`, `T_c=U L_c U^*` is unitarily equivalent to `L_c|_{(A'^c)^⊥}` and nonzero in general; on `ker U^*`, `T_c=0`. Gauge equivariance makes `A'` reducing for gauge-averaging `Π=Pi` and for all gauge-covariant conditionals `P_x,L'`, so `L'` has the block form on `A'⊕(W⊕K_g)`. On `A'`, `S_gi` is exactly the compressed H2 inequality; on `W⊕K_g`, `Q` and `T_c` are block diagonal with `Q=0` on `K_g`, `P=I` there, `Q=I` on `W`, `P=0` there. Positivity of the 2×2 block form gives the displayed necessary and sufficient Schur criterion. In an Abelian Walsh basis with `L'` diagonal (e.g. product-Haar Z2 tori), `L_WK=0` and the quadratic form is character-wise:
`C_A^{-1}1_{S∉im U}+C_B^{-1}E^c(A)1_{S∈im U}≤E'_{n'}(S)`, whose maxima are the two displayed floors. ∎

For `F∈(A'^c)^⊥`, `g=UF` has `||g||^2=||F||_{mu^c}^2` and
`<g,L'g>_{mu'}=E'_{n'}(UF)||g||^2`, `<g,T_cg>_{mu'}=E^c_n(F)||F||^2`, so the W-block condition reads `(1/C_B)E^c_n(F)≤E'_{n'}(UF)`, giving `(W-floor)`.

---

## 2. Exact 2D Z2 Wilson computation

Geometry and conventions follow the positive-beta 2D Z2 testbed of earlier report/earlier report: fine torus `4×2` has `E=16` links, coarse torus `2×1` (`L_x=2,L_y=1`), straight `b=2` coarse paths based at even coordinates (`h_0,h_1,v_0,v_1`), fine cubes side `n'=2` based at all 8 sites, coarse cubes `n=1`. The Wilson weight is `∏_{p}(q+p s_p)` with `s_p=(-1)^{Σ_{e∈p}U_e}` (constant `q^8` dropped), `m=p/q`; at `m=1/2`, `q=2,p=1`. For a coarse character `F=(-1)^{c·mask}` lifted to fine character `χ_{fmask}`, `E'_{n'}(F∘c)=(1/n'^d)Σ_x E Var(F∘c | exterior_x)` and `E^c_n(F)=(1/n^d)Σ_y E_c Var(F | exterior_y)`; both are computed by exact integer enumeration of all `2^{16}=65536` configurations and exact sums `tw - sf^2/tw`, then exact `Fraction` division.

The eight coarse non-invariant characters (masks with exactly one of `h_0,h_1`) split into three exact values at `m=1/2` untwisted: masks `0001,0010,0101,1010` give `E^c/E'=2/3`; masks `0110,1001,1101,1110` give the exact maximum
`E^c=131074/66049`, `E'=45918/23387`, ratio `5963867/5900463>1`. In the twisted sector `eta=(-1,1,1,1,1,1,1,1)`, the same four masks give `E^c=2`, `E'=538/273`, ratio `273/269>1`; the other four remain `2/3`. At `m=0` all eight W ratios are `≤1` (max `1` on the four `0110`-type masks). All values are verified in `checks.py` (`27 PASS / 0 FAIL`); `checks.log` records exact integers and fractions.

For `g=χ_{fmask(0110)}`, the script checks for all 65536 configurations that `g(U)=(-1)^{c(U)·0110}`, i.e. `g` lies in `Range U`; since it is coarse gauge-variant it lies in `W=Range U∩A'^perp`. Thus `Qg=g,Pg=0` exactly, while `E^c=131074/66049>0` gives `<g,T_cg>>0` and `E'=45918/23387>0` gives `<g,L'g>>0`. This is an explicit exact witness to `Q≠0`, `T_c≠0` on `A'^perp`, refuting the two-block assertion.

**Numerical GI comparison (`NUMERICAL`, not certification):** using the exact orbit-space operators of the earlier report implementation with matrix-free generalized power iteration and CG (floating arithmetic; `gi_cb` logs), the GI `C_B` optimum at `m=1/2` is approximately `1.0969` (untwisted, 30 iterations) and `1.0805` (twisted, 40 iterations), while GI `C_A` is approximately `1.0` (consistent with the wrapping-cube identity in this sub-legal geometry). Therefore the exact W-floor exceeds `1` but is below the GI optimum in these two toys; the final `C_B` frontier value is not changed by the W block there. This is stated explicitly to avoid claiming an active-frontier counterexample where only the block identity/floor witness is proved.

## 3. 1D Polyakov exact check

On the 1D Z2 cycle of length `M=4`, coarse `2` (`b=2`), `n'=2`, weight `w(U)=1+m h(U)` with `h=(-1)^{ΣU_e}`, `m=1/2`, the full 16-dimensional exact matrices (`checks.py` Part A) satisfy the four-block identities. The vector `g=χ_{c_0}` has `Πg=0`, `Qg=g`, `Pg=0`, `<g,L'g>=11/8`, `<g,T_cg>=3/4`; the W-block generalized maximum over the `W` pair is `6/7` (vector `g_0-g_1`), below the exact GI `C_B` ratio `1`; the single-link `K_g` vector has `Qk=0` and `C_A` floor `1`. Thus 1D gives exact `Q≠0` on `A'^perp` while W never dominates the frontier.

## 4. Consumer bridge and exact status

- **C15/H2 consumers:** replace the two-block reduction by the four-block system of §0.1. On `A'`, use only compressed `(C_A^{gi},C_B^{gi})`; full-space adds `K_g` `C_A` and `W` `C_B`/Schur conditions. The exact W-floor is an additional constraint even when `L_WK=0`; its numerical dominance in general is unknown.
- **Positive-beta 4D theorem:** earlier report's strict `C_A` separation remains valid (the single-link trial vector `χ_{1/2}(U_e)-E` is in `K_g` by residual odd-site gauge invariance in `b=2` straight-path geometry; its exact `L'` quotient `1-(3/(4n'^4))β²+O(β³)` gives `C_A^{min,full}≥1+3β²/(4n'^4)+O(β³)`), but the clause `C_B^{min,full}=C_B^{min,gi}` does not follow from the old two-block formula and requires `L_WK=0` plus W-floor control.
- **Actual 4D SU(2) Wilson:** `(H2)` on `A'`, uniform `α_D`, active W-dominance, `(BL)`, `(X_avg)`, `P`, `E`, mass gap remain `OPEN`; Clay remains `OPEN`; no breakthrough claim is made.
- **Files:** `checks.py`, `checks.log` (27 PASS/0 FAIL); exploratory exact scripts `explore_wblock.py`, `active_wblock.py`, `toy1d_full.py`, `check_Lwk*.py`, and numerical `gi_cb*.py` with logs. Internal inputs credited: earlier report/236 (2D Z2 orbit operators, single-link testbed), earlier report/234 (compression and product-Haar frontiers), earlier report/243/249/250/251 (C15 reports and red-team correction); this report independently re-derives the four-block lemma, adds exact positive-beta W-block floors `5963867/5900463` and `273/269`, the exact lifted `Q/T_c` witness, and the 1D exact comparison. Actual 4D Wilson remains untouched.

**Labels:** four-block theorem and exact rational identities/tables `PROVED` (finite algebra/exact computation); `Q=T_c=0` on `A'^perp` and the general two-block reduction `COUNTEREXAMPLE`; exact W-floor `>1` in positive-beta 2D Z2 toy `PROVED`; GI optimum comparison `NUMERICAL`; active W-dominance in other measures or actual 4D SU(2) Wilson `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
