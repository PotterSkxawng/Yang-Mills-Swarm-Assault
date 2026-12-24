# Coherence/Fibre Cavalry Audit: Product-Gaussian C=1 Proof Gap, Exact Gram Tables, Weighted Coherence, Fibre-Margin and Seam/Common-Mode Counterexamples

**Scope and labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every product-Gaussian, weighted-coherence, fibre-block, seam and reflection-positive-Gaussian result below is an exact finite/model-class statement or certified computation; none is an actual 4D SU(2) Wilson theorem. Actual 4D SU(2) Wilson coherence, fibre margin, weighted M2, seam/common-mode hypotheses and the Clay mass gap remain `OPEN`.

## 1. Product-Gaussian coherence: C=1 is not proved

The sign-Gram proof of full-space `R_coh≤n'^3` used the false identity `⟨W_{A,σ},W_{A',σ'}⟩=0` for `A≠A'`. The exact Gram identity for coarse Hermite multi-index `α=(m_e)` with `p_e=2^{-m_e}`, `p_A=∏_{e∈A}p_e` is
\[
\frac{\langle W_{A,\sigma},W_{A',\sigma'}\rangle}{\alpha!}
= \mathbf 1_{\{\sigma=\sigma'\text{ on }A\cap A'\}}\,p_{A\cup A'}-p_Ap_{A'}.
\]
For `α=(1,1)`, `A={e}⊂A'={e,f}` gives `+1/8` (agreeing shared sign) and `−1/8` (disagreeing sign), with norms `1/4` and `3/16`. Disjoint cut sets are orthogonal; overlapping ones are not. Hence the inherited "`C=1` PROVED" is downgraded to `PROOF SKETCH WITH GAPS` (residual parallel-slice lemma PS). The proved range is
\[
1\le C_*^{\rm prod.Gauss}\le 2,
\]
lower bound attained exactly by adjacent collinear pairs (`R_coh=n'^3`), upper bound by monomial support. The claimed `C=2` and `C=10/9` remain refuted.

## 2. Certified exact computations (55/55 checks PASS, pure stdlib exact Fractions)

Corrected aligned transverse-pair values `R_coh/n'^3` (full Gram, cross-`A` terms included):

| `(m1,m2)` | `n'=4` | `n'=6` | `n'=8` | limit |
|---|---|---|---|---|
| `(1,1)` | `1/11` | `4/21` | `9/34` | `2/3` |
| `(2,2)` | `55/111` | `92/189` | `143/282` | `14/15` |
| `(1,2)` | `11/35` | `8/21` | `43/98` | `6/7` |
| `(3,3)` | `73/137` | `100/219` | `951/2170` | `62/63` |

The previously circulated no-cross values `13/37,20/63,95/282` for `(2,2)` omitted the cross-`A` term and are wrong (they coincide with the full value only for `(1,1)`, where the cross coefficient `1−p1−p2` vanishes). The `(1,1)` closed law is `2(n'−2)^2/[n'(3n'+10)]→2/3`.

**Exact pure parallel-bundle reduction.** For parallel coarse paths sharing a common longitudinal base, with transverse cut boxes `B_e` (products of three length-`n'` intervals), `p_A=∏_{e∈A}p_e`, `w(t)=p_{G(t)}`, `W_F=∏_{e∈F}(2^{m_e}−1)`, `Φ_F=Σ_{t∈B_F}w(t)`, `V_F=Σ_{t∈B_F}w(t)^2`, summing the exact Gram over the two longitudinal slices gives
\[
R_{\rm coh}=\frac{\sum_{\emptyset\ne F\subseteq G}\big(W_F+(-1)^{|F|}\big)\Phi_F^2}{\sum_{\emptyset\ne F\subseteq G}W_F V_F}.
\]
The residual lemma PS is precisely numerator `≤n'^3×` denominator jointly over `F`. Per-`F` bounds fail: at `n'=8,m=(1,1)`, the `F={e,f}` term alone has numerator `36864`, denominator `48`, ratio `768>n'^3=512`; singleton denominators `112+112=224` restore the exact total `R=N/D=36864/272=9/34·512<n'^3`. Moreover the signed quadratic form `n'^3D−N` on arbitrary weights is not PSD (exact `n'=4,m=(1,1)` LDL pivot `−4096`), so any repair must exploit positivity/box geometry, not arbitrary-weight Cauchy-Schwarz. All exact finite screens remain consistent with `C_*=1`; sharp `C_*` is `OPEN` in `[1,2]`.

## 3. Weighted coherence

For the four-direction star `g=∏_{μ=0}^{3}c_{e_μ}` (`α=(1,1,1,1)`), exact enumeration gives `R_coh=(n'^6+15/256)/(n'^3+15/256)→n'^3` and
\[
R_w=n'^2 W=\frac{n'^6+15/256}{n'^6+2n'^5-n'^2/16}\longrightarrow 1,
\]
with `R_w=1048591/1572608` at `n'=4`. Hence `K_W≥1` (`PROVED`, non-gauge product-Gaussian) and the single-edge benchmark `K_W=1/4` is refuted. The upper `K_W=1` is conditional on Lemma L (`D(g)≤n'^3A(g)`, `PROOF SKETCH WITH GAPS`) and repaired `C=1`. From proved inputs alone (`C≤2`), transport gives `κ≤α_D C/n'≤α_D/n_{j-1}` (`n'=2n_{j-1}`), a factor 2 weaker than the unproved `C=1` form `κ≤α_D/(2n_{j-1})`. Diagonal `R_coh≤Cn'^3` alone does not imply the weighted `Λ_coh≤K/n'^2` scale; product-Gaussian collinear/single-edge channels have `Λ_coh=Θ(n'^{-2})`.

## 4. Fibre margin (`α_D`, `D_block`)

For positive block `T=[[A,C],[C*,D]]` with `Λ=‖C*A^{-1/2}‖^2`, `W=n'^2Λ`, `κ=‖A^{-1/2}CD^{-1}C*A^{-1/2}‖`, `τ=λ_max(D)`, `α_D=λ_min(D)^{-1}`:
\[
\frac{W}{\tau}\le\frac{W}{c_0}\le n'^2\kappa\le\alpha_D W\le\alpha W.
\]
Sharp scalar blocks attain equality: S1 (`A=1,C=1/n',D=1/n'^2`: `W=1,κ=1,α_D=n'^2,τ=1/n'^2`); S2 (`A=1,C=1,D=n'^2`: `W=n'^2,κ=n'^{-2},α_D=n'^{-2},τ=n'^2`). The S2 upper-edge failure `α_D→0` is not realizable by `T=L'` in the cube-Dirichlet class (`λ_max(D)≤c_0=(L/n)^4` automatic); only lower-edge `α_D→∞` is realizable there. A local product-Wilson `SU(2)×Z2` hidden-layer counterexample (`E'_{n'}(f_γ)≤48rn'^4(1−tanh β_2)≤96rn'^4e^{−2β_2}`) yields `λ_min(D_block)→0` while leaving `W/κ` unchanged; gauge invariance, locality, reflection positivity and Wilson form on a forgotten factor are therefore insufficient for a uniform fibre margin. Actual 4D SU(2) Wilson `λ_min(D_block)≥λ_0>0` is `OPEN`.

## 5. Seam and common-mode counterexamples

In the dense reflection-positive all-to-all Gaussian `G=I_{2N}+N^{-1}J_{2N}` on `N` blocks, the constant coarse mode `g_c=Σ_y c_y` over `M` cubes of block-volume `V` has exact
\[
R_{\rm coh}(g_c)=M\,\frac{3(N-V)}{3N-V}.
\]
Values: `N=4,V=1,M=4 →36/11`; `N=16,V=1,M=16 →720/47`. On 4D block-cube tori (`N=L^4`, `V=n^4`, `M=L^4`, bounded aspect `L∼n'=2n`) this is `∼(45/47)L^4=Θ(n'^4)`, so `R_coh/n'^3→∞`. Thus incidence counting, translation covariance, reflection positivity and bounded positive-definite covariance alone cannot yield `O(n'^3)`; common-mode elimination `(CM)` or summable seam Gram `(SO)` is essential. This is a nonlocal/non-Wilson model, not a Wilson counterexample.

Corrected seam arithmetic (`PROVED`): closed-link fixed-cube row sum `W_actual=64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831` at `n'=2,4,6,8`); per-offset `R_w=(n'−1)^4−(n'−2)^4=4n'^3−18n'^2+28n'−15` (`65` at `n'=4`); raw union gives `2145` at `n'=4` and is not the fixed-cube row sum.

## 6. Status summary

| Item | Status |
|---|---|
| Cross-`A` Gram `±1/8`; `A`-seam orthogonality false; `C=1` proof gapped | `PROVED` exact / `COUNTEREXAMPLE` / erratum |
| Corrected aligned-pair table; pure-bundle two-slice identity; per-`F` `768>512` with joint `9/34`; non-PSD signed witness | `PROVED` exact finite computation |
| Product-Gaussian all-chaos `C_*=1`; weighted `K_W=1`; actual Wilson coherence/weighted/M2/SO/CM | `PROOF SKETCH WITH GAPS` / `OPEN` |
| `1≤C_*≤2`; 4-star `R_w→1`, `K_W≥1`, refutation of `K_W=1/4`; RP common-mode `720/47`; seam constants; S1/S2 sandwich | `PROVED` (model-class/exact) |
| Hidden-layer `SU(2)×Z2` → `λ_min(D_block)→0`; S2 non-realizability; SDPI bridge `α_SDPI≥α_D` | `COUNTEREXAMPLE` (non-Wilson) / `PROVED` / `PROVED-CONDITIONAL` |
| Actual 4D SU(2) Wilson all-`g` `R_coh≤Cn'^3`, uniform `α_D`, `(W)`, M2, `(SO)`, `(CM)`, mass gap | `OPEN` |

All exact arithmetic is reproducible with pure Python 3 stdlib (`Fraction`); 55/55 checks pass. Internal credits: prior coherence, fibre-margin, seam and synthesis reports cited in the private slot report. External context only, no unlicensed copying: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim Yang-Mills Lean package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only); Alpöge-Sussman (cite only, no licence); Goldstein-Guevara 3D abelian Higgs (Apache-2.0, Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0); Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0, unrefereed); Piazza-Shen arXiv:2610.35286 (2D). No external 4D weak-coupling input; Clay problem remains unsolved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
