# report - Campaign C22 synthesis: `BP_loc` for full-support nonabelian layered forward separators, and a sharp obstruction to mass-gap route ⇒ mass-gap routeI

**Slot:** report (Campaign C22, C00 Campaign Chief; also covers the P1-P4/E1-E4/X1-X3/B1-B2/F1-F2/S1 functions in this report). **Wave:** report. **Date:** 2026-12-23.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All separator/obstruction theorems below are in constrained pure-link classes (layered measures with no temporal plaquettes); no statement below is an actual finite-β 4D SU(2) Wilson proof, top-tier/a candidate result, or Clay mass-gap claim.

---

## 0. Verdict at a glance

1. **Actual finite-β 4D SU(2) Wilson:** `SC-W*` (`E/FVC ⇒ (H2)`), `FT-W*` (`(H2)+BP_loc+trace budgets ⇒ E/FVC`), `E`, `(H1)`, `(H2)_diag`, `BP_loc`, and the Clay mass gap remain `OPEN`. No actual-Wilson input is closed or refuted here. All new theorems are exact proofs in constrained pure-link classes and finite-dimensional operator algebra.

2. **Main theorem (`PROVED`, new; closes the report open item "`BP_loc` for these layered full-support laws" for groups with a Z2 quotient).** Let `G` be any finite group admitting a nontrivial homomorphism `χ:G→{±1}` (e.g. nonabelian `S3`, `D8`, `S4`, or any finite abelian group with `Z2` factor). Fix `b=2^k≥2`, `n0≥2`, even `L0≥2n0+4`, `M=bL0`, `n'=bn0`, and `0<m<1`. In the full-support layered pure-link `G`-model of report with class function `g=χ` (latent `τ∈{±1}` tilted line holonomies, product over independent time slices, temporal links Haar, no temporal plaquettes):
   - all report properties hold: full support with `(1-m)^{|S|}≤dµ/dU_Haar^{(4D)}≤(1+m)^{|S|}` (`|S|=M²−L0²` per slice), exact product-Haar marginals on every contractible box (hence on every fine cube / local box of side `≤M/2`), coarse pushforward product Haar so `(H1)` `BP(n0,1)` holds, rank-one time transfer, reflection positivity in time, exact `E/FVC` (`θ_i≡0`, `D≡0`);
   - **`BP_loc(n',ϖ)` holds on the fine torus for every local real gauge-invariant `f`, with the explicit level-uniform constant**
     \[
     \boxed{\ \varpi=1-m^4\ } \qquad\text{(at }m=\tfrac12:\ \varpi=\tfrac{15}{16}=0.9375\text{),}
     \]
     i.e. `||K^t f − µ(f)||_2 ≤ (1 − (1−m^4) n'^4/M^4)^t ||f−µ(f)||_2` for all `t≥0` (equivalently `E_{n'}(f) ≥ (1−m^4) Var_µ(f)`);
   - nevertheless every composite split `S(n',n0; C_A, C_B)` in this model forces
     \[
     C_A\ \ge\ \frac{9}{16}\,m^2\,\frac{L_0}{n_0}\qquad
     (m=\tfrac12:\ C_A\ge \tfrac{9}{64}\tfrac{L_0}{n_0}),
     \]
     which diverges along `L0=2^j` with fixed `n0`; no finite uniform `(C_A,Γ)` satisfies `(H2)_diag`.
   Hence, already with `BP_loc(n',15/16)` in the hypothesis,
   \[
   \boxed{\ E+\mathrm{FVC}+(H1)+\mathrm{RP/rank\text{-}one\ transfer}+BP_{\rm loc}(n',\tfrac{15}{16})
   \ \not\Rightarrow\ (H2)_{\rm diag}\ }
   \]
   in the constrained pure-link class, for nonabelian `G=S3, D8, S4` (and all groups with a Z2 quotient) as well as finite abelian groups with a Z2 quotient. `BP_loc` is not the missing bridge input.

3. **Mechanism / new exact algebra (`PROVED`).** For these models, the cube conditional expectation obeys an exact phase-selection rule. In the Fourier basis of the local box (Peter-Weyl link matrix coefficients for general finite `G`, characters for abelian `G`), for every basis mode `φ` with nonempty support `A` and every cube translate `V_x`:
   - if `V_x∩A=∅`, then `P_xφ=φ`;
   - if `V_x∩A≠∅`, then `P_xφ=0` unless `A∩V_x` is exactly the union of the full inside segments of `V_x` on an even set `S` of direction-1 lines, each link carrying the one-dimensional representation `χ`; in that unique matched case `||P_xφ||_2²=m^{2|S|}≤m^4` (`|S|≥2`).
   Consequently, for each cube, splitting `f=f_{\rm out}+f_{\rm in}` into modes supported outside/intersecting `V_x`, orthogonal projection gives `||f−P_x f||² ≥ (1−m^4)||f_{\rm in}||²`; summing over the `L^4` lattice translates and using that every fixed link lies in exactly `n'^4` cubes (and every nonempty support meets at least one link) gives `E_{n'}(f) ≥ (1−m^4)Var(f)`. This is exactly the product-Haar `BP_loc` mechanism up to the pair-correlation loss `m^4`, and it is tight in the two-line toy (`checks.py` §D: max `||P f_A||²=1/16=m^4`).

4. **Sharpness / constants (`PROVED`/verified).**
   - The matched-term coefficient is `m^{2|S|}` with `|S|` even and `≥2`; the worst case `|S|=2` gives `m^4`. At `m=1/2`, `m^4=1/16`, `ϖ=15/16`.
   - The forward split constant uses `v=1, Gmax=1` for `χ`: `C_A ≥ (9/16)m²(v/Gmax²)L0/n0 = (9/64)L0/n0` at `m=1/2`; this matches report's table row `v/Gmax²=1` for `S3,D8,S4` and the report `Z2` `9L0/(64n0)` constant.
   - Sign-character tables checked exactly: `S3 (|G|=6)`, `D8 (8)`, `S4 (24)`: `χ` is a homomorphism, class function, mean `0`, `v=1`, `Gmax=1` (checks B1-B4). Density bounds at `m=1/2` are `2^{-|S|}≤ρ≤(3/2)^{|S|}`. Both homological conditions `n'<M/2` and `M−n'>M/2` hold for all legal `b,n0` (checks A7-A8), so the outside segment of every hit direction-1 line is never covered by a local box of side `≤M/2`.

5. **Errata / inherited-constant audit.**
   - report Theorem 1's `BP_loc` status was recorded as `OPEN` in report §0 item 5 (and report's theorem only proved coarse `(H1)` and exact failure of `(H2)`). This report resolves it for all groups with a Z2 quotient by adding `BP_loc(n',1−m^4)`; for general non-±1 class functions `g` (e.g. `2·Re quaternion` on `Q8`/`2T`, `Re ω` on `Z3`) the analogous phase bound has higher tensor coefficients and remains `OPEN` for our proof (the report separator itself still holds there).
   - report's `BP_loc` rate convention (`Def. 83`: `ε=ϖ n^4/L^4`) is used; our `ϖ=1−m^4` is the `ϖ` in `E_{n'}(f)≥ϖ Var(f)` and `K` contraction `ε=ϖ n'^4/M^4`. No factor-of-`n'` mismatch: `⟨f,(I−K)f⟩=(n'^4/L^4)E_n(f)` re-derived and used.
   - report's `Var(f_4)≥m²v²=1/4` at `m=1/2,v=1` and `E'≤(16/9)(n0/L0)v` are reproduced; the resulting `C_A≥(9/16)m² v L0/n0` is exact. `C_B` is unconstrained by the forward obstruction (split fails through `C_A→0`, i.e. `f_4` has `E'_{n'}(f_4)/Var→0`).
   - No conflict with report/347/342 finite-group reverse separators: those use flat-coarse constraints (`D=15log(N_G/|G|)`); ours is the forward (rank-one, `D=0`) separator. The two directions remain distinct: `(H2)+BP_loc ⇏ E` (flat family, `(H1)` fails) and `E+FVC+(H1)+RP+BP_loc ⇏ (H2)` (layered family, our theorem).

6. **Consumer/bridge ledger after this report.** The proof of `E+FVC+(H1)+RP/rank-one+BP_loc ⇏ (H2)_diag` shows that any proof of the forward bridge `SC-W*` must use the finite-β isotropic local plaquette structure beyond transfer purity, RP, `(H1)` and fine-scale `BP_loc`. The reverse bridge `FT-W*` is unaffected: the repaired total-trace/full-gap/FVC budgets and multiplicity bounds of report/341/342 remain the only proved consumers of mass-gap route, and their Wilson dynamical inputs remain `OPEN`. In pure-link classes, `(H1)+(H2)_diag+BP_loc ⇒ E` remains `OPEN`/unrefuted: multi-class flat laws fail `(H1)`, single-class flat laws have `D≤0` (report Thm 2), and our layered law fails `(H2)`.

7. **Reproducibility.** `python3 checks.py` from the work directory prints 335 PASS and exits 0; full output in `checks.log`. The exact two-line Z2 toy in checks §D independently enumerates all `2^8=256` link configurations for `M=4`, verifies density normalisation, local orthonormality, the phase-selection bound `max ||P f_A||²=m^4=1/16`, and Gershgorin `||P||²≤1/16`. All arithmetic is exact `Fraction`.

---

## 1. Pinned statements and setting

### 1.1 Layered full-support finite-group measure (report; `QUOTE`/`PROVED`)

Let `G` be finite, `|G|>1`, `g:G→R` a nonconstant real class function with `E_Haar g=0`, `Gmax=max|g|`, `v=E_Haar g²`. Fix `0<m<1/Gmax`, `b=2^k≥2`, `n0≥2`, even `L0≥2n0+4`, `M=bL0`, and `n'=bn0`. On the 4D torus `Λ_M^4` with direction-1 (spatial) lines `ℓ_{y,t}` at fixed transverse `y∈(Z_M)^2` and time `t∈Z_M`:

1. On each time slice `t`, draw latent `τ_t∈{±1}` uniformly; conditional on `τ_t`, draw `σ_y∈G` independently with density `q_{τ_t}(h)=(1+τ_t m g(h))/|G|` relative to Haar; conditional on `σ_y`, draw the `M` links on `ℓ_{y,t}` i.i.d. Haar subject to the single product constraint `∏_{e∈ℓ_{y,t}}U_e=σ_y`; all other spatial links are i.i.d. Haar. Time slices are independent copies (independent `τ_t, σ_y` per slice).
2. Temporal links are i.i.d. Haar independent of everything; no temporal plaquette weights.

report Theorem 1 proves: `µ` is gauge invariant, full support with density bounds, any link set meeting each `ℓ_{y,t}` in a proper subset has exact product-Haar law (so all contractible boxes of side `≤M/2` have product-Haar marginals), `c_b^4` pushforward is product Haar, coarse `(H1)` `BP(n0,1)` holds, time transfer is rank one, `D≡0` and RP in time; for the hidden-mode test `f_4(U)=|S|^{-1}Σ_{y∈S}g(σ_y(U_{t=0}))` (fixed `t=0`, `S` the previously defined complement set), `Var(f)≥m²v²` and `E'_{n'}(f_4)≤(16/9)(n0/L0)v`, forcing `C_A≥(9/16)m²v L0/n0`.

### 1.2 Definition of `BP_loc` (`QUOTE` v7 Def. 83/Thm 84)

On `Λ_M^4`, let `P_x` be conditional expectation given links outside the cube `V_x` of side `n'`, `K=M^{-4}Σ_{x∈X}P_x`, `E_{n'}(f)=n'^{-4}Σ_x µ|f−P_x f|²`. `BP_loc(n',ϖ)` is
\[
\|K^t f-\mu(f)\|_2\le(1-\varpi n'^4/M^4)^t\|f-\mu(f)\|_2\quad(t\ge0)
\]
for every local real gauge-invariant `f` (support box side `≤M/2`); equivalently `E_{n'}(f)≥ϖ Var_µ(f)` for every such `f`, since `⟨f,(I−K)f⟩=(n'^4/M^4)E_{n'}(f)`.

---

## 2. Theorem and proof

**Theorem 2.1 (`PROVED`; layered `BP_loc` + forward obstruction).** Let `G` be finite and let `χ:G→{±1}` be a nontrivial homomorphism. Set `g=χ` in §1.1 (then `Gmax=1`, `v=1`, mean `0`, class function). For every admissible `(b,n0,L0,M,n')` and every `0<m<1`:

1. `BP_loc(n',ϖ)` holds on `µ` at the fine scale `n'` with `ϖ=1−m^4` (uniform in `b,n0,L0,M,n'`; at `m=1/2`, `ϖ=15/16`).
2. Every composite split `S(n',n0;C_A,C_B)` forces `C_A≥(9/16)m² L0/n0` (`=9L0/(64n0)` at `m=1/2`). Consequently `(H2)_diag` fails along `L0=2^j`, and the class implication `E+FVC+(H1)+RP/rank-one+BP_loc(n',15/16) ⇒ (H2)_diag` is false (`COUNTEREXAMPLE` in the constrained pure-link class; nonabelian examples `S3,D8,S4` and abelian `Z2,Z2^d` etc. included).

### Proof of (1): phase-selection lemma

**Lemma 2.2 (Haar orthogonality / local basis).** On `Λ_M^4`, let `B` be a local box of side `≤M/2` and `f` a real mean-zero gauge-invariant function of links with base points in `B`. Expand `f` in the product-Haar orthonormal Peter-Weyl basis of `L²(G^{links(B)})`: for each link `e`, either the constant `1` or a matrix coefficient `√d_ρ ρ_{ij}(U_e)`. Because the `µ`-marginal of the links in `B` is product Haar (any `B` of side `≤M/2` meets each line `ℓ_{y,t}` in a proper subset, so `ρ=1+` full-line terms integrates to `1` against every basis product supported in `B`), the basis is orthonormal under `µ` too:
\[
\langle\phi_A,\phi_{A'}\rangle_\mu=\delta_{AA'},\qquad \|f\|_\mu^2=\operatorname{Var}_\mu(f)=\sum_{\phi}|c_\phi|^2.
\]
(The same holds for finite abelian `G` with character expansion.)

**Lemma 2.3 (cube phase rule).** Fix a cube `V_x` of side `n'` (`2≤n'<M/2`) and a basis element `φ=∏_e φ_e` with nonempty support `A={e:φ_e≠1}`. Let `H` be the set of direction-1 lines `ℓ_{y,t}` meeting `V_x` (there are `n'^3` such lines; each intersects `V_x` in a proper segment of length `n'<M`). Then:
\[
P_x^\mu\phi=\begin{cases}
\phi, & V_x\cap A=\varnothing,\\[2mm]
m^{|S|}\,\Psi_S, & A\cap(\text{links of }V_x)
  =\bigcup_{\ell\in S}(\text{all }n'\text{ links of }\ell\cap V_x),\ \ S\subset H\ \text{even},\ S\ne\varnothing,\\
&\qquad\text{and every }\phi_e,\ e\in A\cap V_x,\ \text{is the 1D rep }\chi;\\[1mm]
0, & \text{otherwise,}
\end{cases}
\]
where the matched set `S` is unique if it exists and `\Psi_S` is supported in exterior links with `\|\Psi_S\|_{2,\mu_{\rm out}}=1`. In particular, for every cube intersecting `A`, either `P_xφ=0` or `\|P_xφ\|_2^2=m^{2|S|}≤m^4`.

*Proof.* Under `µ`, all non-direction-1 links (directions 2,3,4) are i.i.d. Haar independent of the direction-1 links and of the latent variables; conditional on all direction-1 links, the density of the interior links of `V_x` given exterior equals
\[
w_E(U_{\rm in})=\rho(U)=\sum_{S\subset \text{all lines},\ |S|\text{ even}} m^{|S|}
  \prod_{\ell\in S}\chi\!\big(P_\ell(U_{\rm in})\,D_\ell(U_{\rm out})\big),
\qquad
\chi(\sigma)=1+\text{even subset expansion}:\quad
\tfrac12[\textstyle\prod_\ell(1+m\chi(\sigma_\ell))+\prod_\ell(1-m\chi(\sigma_\ell))],
\]
with `P_\ell` the product of the inside segment and `D_\ell` the exterior product. (No denominator issue: the normalising factor `Z(U_{\rm out})` is the even-subset sum over lines not met by `V_x`, and multiplies identically every nonzero exterior factor.)

Averaging the numerator `E_{\rm Haar}[φ\,\rho]` over the interior links of `V_x` gives zero for every term `S` except when, link by link:
- for every `ℓ∈S∩H`, every one of the `n'` inside links of `ℓ∩V_x` carries the 1D representation `χ` in `φ` (Haar orthogonality `∫\overline{\phi_e(U)}\chi(U)\,dU=1` iff `φ_e=χ`), and there is no other link of `A` inside `V_x` not in `S` (otherwise `∫\overline{\phi_e}=0` requires trivial representation); and
- for `ℓ∈H\S`, no link of `A` inside `V_x` (otherwise mean-zero integral).

Thus `A∩V_x` must equal exactly the union of the full inside segments of the lines in `S∩H`, all carrying `χ`; the set `S∩H` is forced equal to `S` (lines in `S` outside `H` contribute factors only in the exterior normalisation) and is even since `ρ` only contains even `|S|`. There is at most one such `S`: two distinct subsets would give different inside link sets. The outside factor `\Psi_S=∏_{e∈A\setminus V_x}\phi_e·\prod_{\ell∈S}\chi(D_\ell)` lies in the exterior variables; under the exterior marginal the direction-1 segments outside `V_x` on lines in `H` are proper subsets of their lines, hence i.i.d. Haar and independent of the non-hit full lines, and the non-hit-line terms of `ρ` cancel between numerator and denominator. Haar/Peter-Weyl orthonormality gives `\|\Psi_S\|_{2,\mu_{\rm out}}=1` (and `\Psi_S,\Psi_{S'}` orthogonal for `S≠S'`, and for distinct matched basis elements with the same `S` by exterior product-Haar orthonormality on `B\setminus V_x`). Since `ρ` has only even `|S|` and `S≠∅`, `|S|≥2`, so `\|P_xφ\|²=m^{2|S|}≤m^4`. ∎

**Proof of `BP_loc`.** Let `f` be mean-zero local gauge-invariant supported in `B` (side `≤M/2`), `f=Σ_φ c_φφ`. For a cube translate `V_x`, split `f=f_{\rm out}^x+f_{\rm in}^x`, where `f_{\rm out}^x` collects modes with `A_φ∩V_x=∅` (these are functions of exterior links, `P_x f_{\rm out}=f_{\rm out}`) and `f_{\rm in}^x` the rest. Since `P_x` is the `L²(µ)` orthogonal projection onto exterior-measurable functions,
\[
\|f-P_xf\|_\mu^2=\|f_{\rm in}^x-P_x f_{\rm in}^x\|_\mu^2
=\|f_{\rm in}^x\|_\mu^2-\|P_x f_{\rm in}^x\|_\mu^2.
\]
By Lemma 2.3 and exterior product-Haar orthonormality,
\[
\|P_x f_{\rm in}^x\|_\mu^2=\sum_{\phi:\,A_\phi\cap V_x\ne\varnothing,\ \text{matched}}m^{2|S_\phi|}|c_\phi|^2
\le m^4\sum_{A_\phi\cap V_x\ne\varnothing}|c_\phi|^2
=m^4\|f_{\rm in}^x\|_\mu^2
\]
(using `m<1`, `|S_\phi|≥2`). Hence
\[
\|f-P_xf\|_\mu^2\ge(1-m^4)\sum_{\phi:\,A_\phi\cap V_x\ne\varnothing}|c_\phi|^2.
\]
Summing over all `M^4` cube translates `x∈X`:
\[
E_{n'}(f)=\frac1{n'^4}\sum_x\|f-P_xf\|_\mu^2
\ge\frac{1-m^4}{n'^4}\sum_\phi|c_\phi|^2\,\#\{x:V_x\cap A_\phi\ne\varnothing\}.
\]
Every nonconstant basis element has nonempty `A_φ`, and every fixed link belongs to exactly `n'^4` translated cubes (check C1; equivalently, for each coordinate there are `n'` translates of an interval of length `n'` containing a given base point). Hence the count is `≥n'^4`, so
\[
E_{n'}(f)\ge(1-m^4)\sum_\phi|c_\phi|^2=(1-m^4)\operatorname{Var}_\mu(f).
\]
This is `BP_loc(n',1−m^4)`. ∎

**Proof of (2): (H2) obstruction.** This is report Theorem 1 items 4-5 with `v=Gmax=1`: `f_4` (at `t=0`) is mean-zero gauge-invariant, `Var(f_4)≥m²v²=m²`, and `E'_{n'}(f_4)≤(16/9)(n0/L0)v=16n0/(9L0)`. For `S(n',n0;C_A,C_B)`,
\[
\frac{\operatorname{Var}(f_4)}{C_A}\le \frac{\mu'({\rm Var}(f_4|c_b))}{C_A}\le E'_{n'}(f_4),
\]
so `C_A≥Var/E'≥(9/16)m² L0/n0`; at `m=1/2` this is `9L0/(64n0)`, which tends to infinity along `L0=2^j,n0` fixed. `C_B` does not enter this bound. ∎

### Remark 2.4 (why `m<1` and why `1−m^4` is the natural constant)
The latent-mixture density `ρ=½[∏(1+mg)+∏(1−mg)]` has even-order line correlations; a single-line mode is killed by `τ→−τ`, a pair of lines surviving with amplitude `m²`, and the squared norm of the matched exterior function is `m^4`. Hence `m^4` is the exact maximal predictability of a cube-intersecting mode; the two-line Z2 toy (`M=4`, `k=2`, `m=1/2`) attains `1/16=m^4` for the full-segment pair and `0` for every other mode (checks D3-D4). The bound is tight at `|S|=2`.

### Remark 2.5 (scope)
- For `G=S3,D8,S4`, `χ` is the sign character; these are genuinely nonabelian layered models with `v=Gmax=1`, so the theorem answers the "nonabelian layered systems / `BP_loc`" objective.
- For general real class functions `g` not of the form `χ∈{±1}` (e.g. `Q8,2T` quaternion trace, `Z3` real part), `ρ` contains higher tensor components of `g`; the same phase-selection idea applies but the single-link orthogonality is a convolution operator rather than a sign match, and a uniform `ϖ` requires a separate operator-norm calculation (open here; not needed for the report separator itself). We do not claim `ϖ=1−m^4` for those `g`.

---

## 3. Certification (`checks.py`, 335 PASS / 0 FAIL)

- §A: exact `m=1/2`, `ϖ=1−m^4=15/16`, `9/16·m²=9/64`, `D*=2/137`, density bounds, `n'<M/2` and `M−n'>M/2` for all `b∈{2,4,8}, n0∈{2,3,4}`.
- §B: exact enumeration of `S3` (6), `D8` (8), `S4` (24): `χ` homomorphism, class function, mean `0`, `v=1`, `Gmax=1`.
- §C: exact count of 4D cube translates containing a fixed link equals `n'^4` for `n'=2,3,5`.
- §D: exact two-line layered Z2 toy (`M=4`, `N=2` lines, 256 configurations, `m=1/2`): normalised density, local character orthonormality for `k=1,2`, `max ||P f_A||² = m^4 = 1/16`, Gershgorin bound `||P||²≤1/16`, `1−m^4>0`.
- §E: inherited report table `v/Gmax²=1` for `S3,D8,S4` and rate `15/16`.

Run from this directory: `python3 checks.py > checks.log` (exit 0).

---

## 4. Red-team audit and consumer bridge

1. **Hostile checks on the proof.** (i) Did we confuse local marginal with conditional law? No: Lemma 2.3 uses the conditional density `ρ` relative to interior Haar and keeps the exterior normalisation `Z(Uout)`; the matched phase term is `m^{|S|}` after `Z` cancels against the even-subset sum over non-hit lines. (ii) Could an unmatched outside factor have norm larger than `1` under `µ_out`? No: basis products supported on `B\setminus V_x` are orthonormal by product-Haar marginal on `B`; the full-line character factors `χ(D_\ell)` are ±1 and independent of non-hit lines because hit-line exterior segments are proper subsets and hence product Haar independent of `τ`. (iii) Could a matched mode have `|S|=1`? No: `ρ` has even subsets only (`τ`-average kills odd terms), so `|S|≥2` and `m^{2|S|}≤m^4`. (iv) Does `P_x` map different matched modes to non-orthogonal outputs? Different `S` have orthogonal full-line characters; same `S` and distinct local basis elements reduce to exterior product-Haar orthonormality of their outside factors. (v) Is `#translates containing a link = n'^4` correct with periodic cube indexing? Yes, checked exactly; `n'^4` equals the normalisation in `E_{n'}`.
2. **What fails to follow / where the bound is tight.** `BP_loc` at rate `ϖ=1−m^4` does not imply any positive rate for global (nonlocal) line-holonomy observables: `f_4` is supported on wrapping lines, has `E'_{n'}/Var→0` as `L0/n0→∞`, and is invisible to local cubes. Thus the theorem does not contradict the failure of full `BP(n',ϖ)` or `(H2)_diag`.
3. **Consumer bridge.** `FT-W*` (repaired total-trace/full-gap/FVC budget) and `SC-W*` (level-uniform Gram/SDPI) conclusions of report/340/341/342/344 stand. The new theorem removes `BP_loc` as a candidate extra hypothesis for `E+FVC+(H1)+RP ⇒ (H2)_diag` in pure-link classes: any such implication needs a hypothesis sensitive to the fine-scale *nonlocal* or isotropic Wilson structure (e.g. local plaquette coupling and its control of wrapping modes), not merely fine-scale local Poincaré.
4. **Open remaining cell.** `(H1)+(H2)_diag+BP_loc ⇒ E` remains unrefuted in pure-link classes: report Thm 2 gives `D≤0` for every single-class flat law; multi-class flat laws fail `(H1)`; our layered model fails `(H2)`. Also actual-Wilson `SC-W*`, `FT-W*`, `BP_loc`, `E`, `(H2)_diag` remain `OPEN`.
5. **Next-wave targets.** (a) Extend the phase lemma to arbitrary real class functions `g` (e.g. `Q8`, `2T`, `A4`, `A5`) via convolution-operator norms and find the sharp `ϖ(g,m)`. (b) Decide whether `BP_loc` can be made to hold in a multi-class flat model by mixing an independent full-support gauge-noise layer, and whether that yields a pure-link counterexample inside `(H1)+(H2)+BP_loc` (currently open). (c) Propagate the `ϖ=1−m^4` constant into any consumer that uses `BP_loc` together with `(H1)+(H2)_diag`.

---

## 5. Labels (final)

- **`PROVED`**: Theorem 2.1 (phase-selection Lemma 2.2-2.3, `BP_loc(n',1−m^4)`, `C_A≥(9/16)m² L0/n0`), all exact checks in `checks.py` (335 PASS), exact finite-group sign-character tables and density bounds.
- **`COUNTEREXAMPLE` (constrained pure-link class only)**: `E+FVC+(H1)+RP/rank-one transfer+BP_loc(n',15/16) ⇏ (H2)_diag` for groups with a nontrivial Z2 quotient (nonabelian `S3,D8,S4` and abelian `Z2^d`); layered full-support measures with no temporal plaquettes.
- **`OPEN`**: actual 4D SU(2) Wilson `E`, `(H1)`, `(H2)_diag`, `BP_loc`, `SC-W*`, `FT-W*`, Clay mass gap; extension of `ϖ=1−m^4` to general non-±1 class functions; pure-link `(H1)+(H2)_diag+BP_loc ⇒ E`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
