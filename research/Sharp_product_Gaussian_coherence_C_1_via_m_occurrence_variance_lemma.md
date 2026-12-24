# Sharp Product-Gaussian Coherence `C=1` via an `m`-Occurrence Variance Lemma (and C25 synthesis)

**Wave report · Campaign C25 (Moonshot alternate frameworks) · Proof/Breach 4 synthesis thread**

## 1. Result

In the 4D straight-path `b=2` product-Gaussian testbed (fine torus `M=2L>2n'`, cube side `n'` even, independent standard `(c_e,d_e)` per coarse path, `w_x(g)=P P'_x Jg`), for every mean-zero coarse observable `g`, every chaos order, and every no-wrap legal torus,
\[
\boxed{\ R_{\rm coh}(g)=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2}\ \le\ n'^3\ }
\]
and the constant `C=1` is sharp: single-path `He_m(c_e)` gives `R_coh/n'^3=(2^m-2)/(2^m-1)\nearrow1`; the collinear two-edge product `c_ec_f` gives `R_coh=n'^3` exactly for even `n'≥4`.

This resolves the product-Gaussian sharp coherence constant `C_*=1` (`PROVED` model class). The previous sign-Gram proof had a genuine gap: mixed cut-set blocks are not orthogonal; for `α=(1,1)`, `A={e}`, `A'={e,f}`,
\[
\langle W_{\{e\},(+)},W_{\{e,f\},(+,+)}\rangle=\tfrac18\ne0.
\]
The theorem is nevertheless true and is proved by a new route.

## 2. New lemma and proof

**`m`-occurrence variance lemma (`PROVED`).** Let `T_i` be independent finite-alphabet variables and `f_x=1{T_i=a_i(x) ∀i∈A_x}` cylinder indicators. If every coordinate-value `(i,a)` occurs in at most `m` events, then
\[
\operatorname{Var}\Big(\sum_x f_x\Big)\le m\sum_x\operatorname{Var}(f_x).
\]

*Proof summary.* Let `q_i=Pr(T_i=a_i)`, `p_x=E f_x=∏q_i`. The identity
`Σ_x p_x(1-p_x)=Σ_{∅≠U}Σ_α [Σ_{x:U⊆A_x,α_x|_U=α}p_x²]∏(q_i^{-1}-1)`
expands the denominator. In the variance, incompatible pairs contribute negative covariance and may be dropped; compatible pairs expand positively as
`Σ_{∅≠U}Σ_α [Σ_{x:U⊆A_x,α_x|_U=α}p_x]²∏(q_i^{-1}-1)`.
For fixed `(U,α)`, picking any `i∈U` gives `|X_{U,α}|≤m`; Cauchy-Schwarz bounds the square by `m` times the squared sum. Termwise comparison proves the lemma. ∎

**Reduction of coherence to variance.** Write `μ_e=2^{-m_e}`, `u_e^\pm=(c_e±d_e)/√2`, `z_e^\pm=2^{-m_e/2}He_{m_e}(u_e^\pm)`, and let `r_e` be the orthogonal remainder of `He_{m_e}(c_e)`. For a cube anchor `x`, let `A(x)` be the coarse paths cut by the cube and `σ_e(x)` the exterior sign. Then
\[
w_x(He_\alpha)=\Big(\prod_{e∈A(x)}z_e^{σ_e(x)}\Big)\Big(\prod_{f∉A(x)}v_f\Big)-\mu_{A(x)}v
=\sum_{T∈\{+,-,M\}^S}c_T(x)\,P_Tv,
\]
with independent `T_e∈{+,-,M}` of probabilities `(μ_e,μ_e,1-2μ_e)` and `c_T(x)=f_x(T)-p_x`. Orthogonality of sectors gives the exact identity
\[
R_{\rm coh}(He_\alpha)=\frac{\operatorname{Var}(\sum_x f_x)}{\sum_x\operatorname{Var}(f_x)}.
\]
For each fixed path and sign, exactly `n'^3` cube anchors cut that path with that exterior sign (one longitudinal anchor, `n'` choices in each of the three transverse directions). Thus every coordinate-value occurs in at most `n'^3` events. Applying the lemma with `m=n'^3` yields `R_coh(He_α)≤n'^3`. Distinct Hermite multi-indices have disjoint fine monomial supports, so arbitrary `g` follows by weighted averaging and continuity.

## 3. Exact values and certified checks

Pure-stdlib exact `Fraction` certificate `checks.py` → `checks.log`: **84 PASS / 0 FAIL**. It certifies:
- cross-cut inner product `1/8`; two-cut norms `3/16`, opposite sign `-1/16`; single-cut norm `1/4`;
- cut/sign counts `N(e,σ)=n'^3` for `n'=2,4`; single-edge `R/n'^3=(2^m-2)/(2^m-1)` for `m=1..6`;
- transverse pair `1/11` at `n'=4` (limit `2/3`); collinear pair `=1`; 3-star `196117/196944`; 4-star `201294079/201342912`; transverse `m=(2,2)` `55/111`;
- sector-variance identity matching direct kernel enumeration on all tested families; anchor occurrence `≤n'^3`; finite exact checks of every step of the `m`-occurrence lemma proof.

## 4. C25 synthesis and scope

Combined C25 results: 1D product-Gaussian all-chaos compressed SDPI sharp finite-`n` constant `κ≤1/[2(n'+2)^2-1]`; all-`N` no-go for single-plaquette exponential exact-RG closure (`μ_n≠0` for all `n`, first mismatch `19/3456`); transfer-matrix trace bootstrap non-identifiability; exact 2D SU(2) RG non-closure on Wilson form (`-x^4/24` mismatch); finite loop moments underdetermining `W_6` by `+1/2`; single-plaquette heat-bath gap `1-I_2(2x)/I_1(2x)`; and this report's sharp 4D product-Gaussian coherence.

The shortest conditional Wall-II chain uses coherence `R_coh≤C_coh n'^3` plus fibre margin `α_D≤a_0` to get `κ≤a_0C_coh/n'`, then the sharp general-block `δ²≤αβκ` closure and tower summability. Companion C25 results include the 1D product-Gaussian all-chaos compressed SDPI sharp finite-`n` constant `κ≤1/[2(n'+2)^2-1]`, the all-`N` no-go for single-plaquette exponential exact-RG closure (`μ_n≠0` for all `n`, first mismatch `19/3456`), a degree-2 nonorientable square complex `K_5` with negative all-fundamental amplitude `-1/256` and a cubical non-embeddability lemma in `Z^4`, transfer-matrix trace-bootstrap non-identifiability, exact 2D SU(2) RG non-closure on Wilson form (`-x^4/24` mismatch), finite loop moments underdetermining `W_6` by `+1/2`, and the single-plaquette heat-bath gap `1-I_2(2x)/I_1(2x)`. The actual-Wilson inputs (all-`g` coherence/seam control, uniform fibre margin `α_D`, tuned-box trace/tuned-box criteria, constructive RG, existence-side OPE/`c_2^∞=B_L` steps) remain open. None of the C25 model-class or testbed results is an actual 4D SU(2) Wilson existence or mass-gap proof; the Clay problem remains **OPEN**.

## 5. Labels

Sharp product-Gaussian coherence `C=1`: **PROVED** (model class). `m`-occurrence variance lemma: **PROVED**. Mixed cut-set nonorthogonality `1/8`: **PROVED** finite counterexample / **ERRATUM** to the old proof step. Exact finite arithmetic (`84 PASS / 0 FAIL`): **PROVED** exact computation. Actual 4D SU(2) Wilson / Clay: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
