# Product-Gaussian coherence C=1 does not lift to SU(2) Wilson: exact failure lemma and a signed-channel conditional theorem

**Scope and labels.** `PROVED` below refers either to the non-gauge 4D product-Gaussian straight-path testbed or to exact algebraic/geometric statements stated explicitly; it is **not** a proof of actual 4D SU(2) Wilson coherence, mass gap, or Clay problem. Actual-Wilson `R_coh <= C (n')^3` remains `OPEN`.

## 1. Result summary

1. **Product-Gaussian sharp C=1 chain (audited).** In the 4D straight-path product-Gaussian block-average testbed, for every mean-zero coarse `g` and all chaos orders,
   \[
   R_{\rm coh}(g)=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2}\le (n')^3 ,
   \]
   and `C=1` is sharp. The proof rests on six carried properties: pathwise product coordinates; Hermite conditional scaling; cut-state sufficiency; exact product-coordinate Gram with signed-cut capacity `n'^3`; bounded-occurrence cylinder variance (or signed-tag absorption); and sector orthogonality. Exact independent checks confirm the inherited constants: cross-`A` inner product `+1/8`, single-edge ratio `(2^m-2)/(2^m-1)`, aligned transverse pairs `1/11, 4/21`, collinear pair `R=(n')^3` for `n'>=3` and `3/11` at `n'=2`, Wilson `V_2` ratio `1-(n'-1)/(n'(2n'-1))`, and the dense reflection-positive Gaussian value `720/47`.

2. **Exact Wilson failure lemma (`PROVED` obstruction).** The product-Gaussian `C=1` mechanism does **not** lift to actual 4D SU(2) Wilson block averages.
   - At `β_W=0` (product Haar), where the fine variables are independent across coarse paths, Haar/Peter-Weyl averaging over an inside half kills every nontrivial representation: `∫ D^j(U) dU = δ_{j0}`. Consequently for every cube `x` and every mean-zero coarse gauge-invariant `g`, `P'_x Jg` is either `0` or coarse-measurable, so `w_x(g)=P P'_x Jg ≡ 0` and `R_coh` is `0/0`. The only product-coordinate point is degenerate.
   - At `β_W ≠ 0`, Wilson plaquettes couple fine links lying on distinct coarse paths, so pathwise product coordinates fail; and the coarse cut state `(A_x, σ_x)` does not determine `w_x(g)`. Exact `b=2` geometry still gives exactly `(n')^3` cutting cubes per signed cut `(e,σ)` (`8,27,64` verified at `n'=2,3,4`), but admissible anchors in the same coarse cut state have different numbers of boundary-crossing fine plaquettes meeting a coarse-plaquette support. For `n'=4`, state `A=(0,), σ=(+)` has 16 anchors with counts `{11,12,13}`; anchors `(-2,-3,-2,-2)` and `(-2,-3,-3,-3)` give counts `11` and `13` (same phenomenon at `n'=6`). At first order in `β_W`, `w_x^{(1)}(g)=P_0 Cov_0(Jg,F_1|ext_x)` is built from those fine plaquettes, so no function of `(A,σ)` can equal `w_x(g)`.
   - The product-Gaussian sharp lower-bound families (single-path `He_m`, collinear open pairs) are not gauge-invariant and cannot be tested in the gauge-invariant coarse algebra; nevertheless the gauge-invariant Wilson `V_2` channel gives `R_coh^{(2)}/(n')^3 = 1-(n'-1)/(n'(2n'-1)) -> 1^-`, so `C>=1` remains necessary.

3. **Signed cut-channel conditional theorem (`PROVED`, conditional for Wilson).** Suppose actual Wilson leakage admits a signed cut-channel factorization
   \[
   w_x(g)=\sum_{(e,\sigma)\in\mathcal S(x)} T_{x,e,\sigma}(g),
   \qquad T_{x,e,\sigma}(g)\in K_{e,\sigma},
   \]
   with subspaces `K_{e,σ}` mutually orthogonal across signed tags `(e,σ)`. Then for every `g`,
   \[
   \Big\|\sum_x w_x(g)\Big\|^2 \le (n')^3\sum_x\|w_x(g)\|^2,
   \qquad R_{\rm coh}(g)\le (n')^3.
   \]
   Without splitting by sign the bound is `R_coh <= 2(n')^3`. The constant is attained in the scalar channel model. Verification of the factorization for actual Wilson is the named missing input and remains `OPEN`; the theorem is a sufficient condition, not a claim that product-Gaussian uses it.

## 2. Exact verification

A self-contained pure-Python standard-library script (exact `Fraction` arithmetic, deterministic, no file or network reads) performs 69 checks, all passing:

- SU(2) character orthogonality from exact Chebyshev moments `E[x^{2k}]=Catalan(k)/4^k`, including `∫χ_j=δ_{j0}`, `∫χ_jχ_k=δ_{jk}`, and fusion `χ_{1/2}^2=χ_0+χ_1`;
- exact product-Gaussian anchor/Gram enumeration for cross-`A` entries, single-edge, aligned-pair, collinear-pair, Wilson `V_2`, and dense reflection-positive Gaussian constants;
- pair-certificate grid checks and tightness of the bounded-occurrence variance lemma;
- actual `b=2` signed cut counts `(n')^3` and the cut-state fine-plaquette witness at `n'=4,6`;
- a rational scalar test of the signed-channel Cauchy-Schwarz bound.

## 3. Consequence

The product-Gaussian `C=1` theorem cannot be cited as evidence for actual SU(2) Wilson coherence. Actual-Wilson `R_coh <= C(n')^3` remains open; it would follow with `C=1` from the signed cut-channel factorization (or `C=2` unsigned), which is now isolated as the precise Wilson-specific input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
