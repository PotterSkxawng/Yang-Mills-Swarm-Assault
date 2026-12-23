# report - Weighted coherence in the 4D product-Gaussian testbed: sharp constant ≥ 1, refuting K_W = 1/4

**Scope:** exact non-gauge 4D straight-path block-average testbed (`b=2`, coarse side `n`, cube side `n'=2n`); no actual 4D SU(2) Wilson claim. All arithmetic exact (`fractions.Fraction`), pure Python 3 stdlib.

## 1. Setup and exact weighted-coherence formula

For mean-zero coarse `g`, `w_x(g)=P P'_x Jg`, `A(g)=E'_{n'}(g\circ c)=n'^{-4}\sum_x\|R_xJg\|^2`, `D(g)=\sum_x\|w_x(g)\|^2`, `L(g)=D(g)/(n'^4 A(g))`, and `W(g)=R_{\rm coh}(g)L(g)/n'^4=||\sum_x w_x(g)||^2/(n'^6A(g))`. Weighted coherence `(W)_K` is `R_w(g):=n'^6 W(g)=||\sum_xw_x(g)||^2/(n'^6A(g))\le K` for all coarse `g`.

In the product-Gaussian testbed (`c_e,d_e` iid standard normal per coarse path), take `g=He_\alpha(c)`, support `S`, `\lambda_e=2^{-\alpha_e/2}`, `p_A=\prod_{e\in A}\lambda_e^2=2^{-m_A}`, `m_A=\sum_{e\in A}\alpha_e`. Let `N_I` be the number of cube anchors with `I(x)\cap S\ne\emptyset` and `N_{A,\sigma}` the number with `C(x)\cap S=A`, `I(x)\cap S=\emptyset`, outside signs `\sigma`. Exact Gaussian Wick orthogonality gives

`R_w(He_\alpha)=\frac{\sum_{A\ne\emptyset}\big(p_A\sum_\sigma N_{A,\sigma}^2-p_A^2 N_A^2\big)}{n'^2\big(N_I+\sum_{A\ne\emptyset}(1-p_A)N_A\big)}`, `R_{\rm coh}=\frac{\sum_A(p_A\sum N_{A,\sigma}^2-p_A^2N_A^2)}{\sum_A(p_A-p_A^2)N_A}`, `L=\frac{\sum_A(p_A-p_A^2)N_A}{N_I+\sum_A(1-p_A)N_A}`,

with `N_A=\sum_\sigma N_{A,\sigma}` and identity `R_w=R_{\rm coh}L/n'^2`. Different `\alpha` are orthogonal in both numerator and denominator, so `sup_g R_w(g)=sup_\alpha R_w(He_\alpha)`.

## 2. Main certified result: `K_W ≥ 1` and failure of `K_W = 1/4`

Let the **4-star** monomial be `g=\prod_{\mu=0}^{3} c_{e_\mu}` on the four coarse paths in the four coordinate directions sharing one coarse vertex (all `\alpha=1`). Exact enumeration gives for every `n'\ge4`:
- `N_I=n'^4-1`; for each `\mu`, one sign with `N_{\{e_\mu\},\sigma}=n'^3`; and one all-four cut cube `N_{\{0,1,2,3\},\sigma_0}=1`.
- Hence exact fractions
  `R_{\rm coh}=\frac{n'^6+15/256}{n'^3+15/256}`, `L=\frac{n'^3+15/256}{n'^4+2n'^3-1/16}`, and
  `\boxed{R_w=\frac{n'^6+15/256}{n'^6+2n'^5-n'^2/16}\xrightarrow[n'\to\infty]{}1.}`

Equivalently `R_w=1-2/n'+O(n'^{-2})`. Values: `n'=4: 1048591/1572608=0.666785`; `n'=6: 0.750028`; `n'=8: 0.800010`; `n'=256: >63/64`. Simultaneously `R_{\rm coh}/n'^3\to1` (saturating the product-Gaussian `C=1` sign-Gram bound) and `n'L\to1` (saturating the candidate `L≤1/n'`). Thus the single-edge quadratic benchmark `R_w=n'/(4n'+2)\to1/4` (quoted as `K=1/4` in earlier bridges) is **not** the full-space sharp constant: `K_W\ge1`, a factor ≥4 larger.

Two further exact families: adjacent collinear pair `g=c_{e_0}c_{(0,(1,0,0,0))}` gives for `n'\ge4` `R_w=n'/(2(n'+2))\to1/2`, `R_{\rm coh}=n'^3`, `L=1/(2(n'+2))`; perpendicular shared-vertex pair gives `R_w=(n'^6/2+3n'^4/16)/(n'^6+n'^5-n'^4/4)\to1/2`. All are `>1/4` for large `n'`.

## 3. Upper side and conditional sharpness

**Lemma L (geometric cut-charge bound; verified on all scanned supports, proof sketch only).** In the 4D straight-path geometry, `D(g)=\sum_x\|w_x(g)\|^2\le n'^3A(g)` for every mean-zero coarse `g`, equivalently `L(g)\le1/n'`.

On the monomial block, `L\le1/n'` is exactly `n'\sum_Ap_A(1-p_A)N_A\le N_I+\sum_A(1-p_A)N_A`. Charging each cut cube `x` with cut set `A` to the shifted anchor `x\pm e_\mu` (`\mu\in A`) containing both halves of an edge gives a cube-anchor injection with bounded neighbour count, and `p_A(1-p_A)\le\max_m2^{-m}(1-2^{-m})=1/4`; the sharp constant `1` is attained by the 4-star (4 directions per vertex, `p_A=1/2`). The multi-edge charging argument is not written out in full.

**Conditional theorem.** If Lemma L holds for all `g`, then `R_w=R_{\rm coh}L/n'^2\le n'^3\cdot(1/n')/n'^2=1` using the `PROVED` product-Gaussian sign-Gram bound `R_{\rm coh}\le n'^3`; combined with the 4-star lower bound this gives the sharp constant `K_W=1`. Via the exact fibre-factor sandwich `\kappa\le\alpha_D K_W/n'^2` this yields the sharp weighted coherence/M2 transport upper constant `K_W=1` in the testbed (single-edge trial `1/4` is not sharp).

## 4. Common-mode and seam audit

The 4-star is common-mode-free (product Gaussian, `Cov(c_f,d_g)=0`); it is not related to the dense all-to-all reflection-positive Gaussian counterexample `R_{\rm coh}\sim(180/47)n'^4`, which remains the exact obstruction to RP/incidence-only arguments. It does show that the seam/patch multiplicity bound `N(A,\sigma)\le n'^3` can be saturated simultaneously in 4 coordinate directions, and that weighted coherence consumes both `R_{\rm coh}\le n'^3` and `L\le1/n'`. No actual 4D SU(2) Wilson bound follows.

## 5. Reproduction

`python3 checks.py` (pure stdlib, deterministic): exact enumeration validates single-edge, collinear, perpendicular, 4-star formulas for `n'=2..12`, incidence counts, identities, monotone approach to 1, and `K_W>1/4`; output `TOTAL PASS=112 FAIL=0`, `ALL report CHECKS PASSED`.

**Labels:** Exact product-Gaussian formula, exact 4-star/collinear/perpendicular formulas, `K_W\ge1`, and refutation of the claimed sharp `K_W=1/4` are `PROVED`/`COUNTEREXAMPLE` (in the non-gauge product-Gaussian testbed). Lemma L (`L≤1/n'`) and the sharp upper constant `K_W=1` are `PROOF SKETCH WITH GAPS`/`PROVED-CONDITIONAL` on Lemma L. Actual 4D SU(2) Wilson weighted coherence `(W)`/M2 is `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
