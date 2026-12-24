# Corrected full-Gram weighted coherence in the 4D product-Gaussian testbed: cross-A erratum, finite threshold, and sharp constant boundary

## Integrator card

- **Claims and labels:**
  1. **ERRATUM / exact finite counterexample (`PROVED`, exact rational).** Prior weighted-coherence tables for overlapping supports omitted the cross-cut-set Gram terms. Recomputing the full Gram shows that the previously reported 4-star value at `n'=10`, `51200003/61439680 > 5/6`, is wrong: the true value is `51187203/61439680 = 0.833129388... < 5/6`. The threshold `C_wc > 5/6` is first crossed at `n'=11` (`453434447/535975792 = 0.845997998...`). All orthogonal star values (`k=2,3,4`) in the prior weighted table are likewise corrected; the corrected `k=4` `R_coh/n'^3` matches the independent full-Gram star formula.
  2. **PROVED (exact algebra and limit).** For the 4-star monomial in the 4D product-Gaussian straight-path block-average testbed,
     \[
     C_{\rm wc}(n')=\frac{n'^6+\frac{15}{256}-\frac{n'^3}{4}}{n'^6+2n'^5-\frac{n'^2}{16}}=1-\frac{2}{n'}+O(n'^{-2}),
     \]
     hence `sup_{n',g} C_wc >= 1`. The single-edge separated-path maximum remains `~1/4`; the collinear pair, aligned transverse pair, and 8-edge star values are corrected/confirmed exactly below.
  3. **PROVED-CONDITIONAL (sharp weighted constant).** If the residual weighted-charge Lemma L (`D(g) <= n'^3 A(g)`, equivalently `L(g)=D/(n'^4 A)<=1/n'`) holds for all coarse mean-zero `g`, then `R_w = R_coh L <= n'^3 * (1/n') = n'^2`, giving the sharp product-Gaussian weighted constant `K_W = sup R_w/n'^2 = 1`. Lemma L is **PROOF SKETCH WITH GAPS** in general; it is certified exactly on all scanned configurations below with no violation (`197 PASS / 0 FAIL`).
  4. **OPEN (actual Wilson).** Actual 4D SU(2) Wilson weighted coherence `(W)`, seam/common-mode elimination `(SO)/(CM)`, uniform fibre margin `alpha_D`, and M2 remain `OPEN`. No testbed statement below is a Wilson theorem.
- **Scope:** exact 4D straight-path `b=2` product-Gaussian block-average testbed (non-gauge, independent Gaussian half-link pairs), plus a boundary statement for actual 4D SU(2) Wilson.
- **Constants:** corrected 4-star `C_wc(10)=51187203/61439680 < 5/6`; `C_wc(11)=453434447/535975792 > 5/6`; 4-star `C_wc=1-2/n'+O(n'^{-2}) -> 1`; corrected `k=2` stars `19/92, 99/316, 243/668` at `n'=2,4,6`; `k=3`: `679/1776, 11911/22496, 61351/103632`; `k=4`: `1044495/1572608, 3976709/5308224, 67076111/83885056, 51187203/61439680` at `n'=2,4,6,8,10`; 8-star `2/3, 6/7` at `n'=4,6`; aligned transverse pair `1/25, 2/25` at `n'=4,6`; collinear pair `1/3, 3/8` at `n'=4,6`.
- **Files:** `REPORT.md` (this file); `certify.py` (pure Python 3 stdlib, exact `Fraction`, deterministic, no reads); `certify.log` (`SUMMARY PASS=197 FAIL=0`).
- **One-line public summary:** Corrected full-Gram weighted coherence in the 4D product-Gaussian testbed: omitted cross-`A` terms fixed, the finite `>5/6` claim at `n'=10` refuted, and sharp `K_W=1` reduced to Lemma L.
- **Opening exploited:** the weighted-coherence 4-star lower bound and conditional sharp-constant Lemma L opened by the prior weighted-coherence report, together with the audit flag that overlapping-path weighted formulas omitted cross-cut-set Gram terms.
- **Ledger item moved:** the campaign weighted-coherence `(W)` item (sharp weighted constant and corrected seam/cross-`A` weighted table): finite `n'=10 > 5/6` claim refuted, exact corrected tables delivered, unconditional lower constant `>=1` established by the exact limit, and the sharp upper constant `1` isolated to Lemma L with finite certification.

---

## 1. Exact setting and full Gram identity

In the 4D straight-path product-Gaussian testbed, each coarse path `e` has two iid standard Gaussians `phi_{e,0},phi_{e,1}`; `c_e=(phi_{e,0}+phi_{e,1})/sqrt2`, `d_e=(phi_{e,1}-phi_{e,0})/sqrt2`. For a coarse Hermite monomial `He_alpha(c)=prod_e He_{m_e}(c_e)` (multiplicities `m_e>=1`), set `p_e=2^{-m_e}`, `p_A=prod_{e in A}p_e`, `alpha! = prod_e m_e!`. For a cube anchor `x`, `A_x` is the set of paths cut by the cube and `sigma_x` the cut signs; valid anchors have no edge fully inside.

The exact cross-`A` Gram (`PROVED`) is
\[
\frac{\langle W_{A,\sigma},W_{B,\tau}\rangle}{\alpha!}
=p_{A\cup B}\,\mathbf 1\{\sigma=\tau\text{ on }A\cap B\}-p_Ap_B
=:G_{(A,\sigma),(B,\tau)}.
\]
Consequently, with state counts `N_{A,sigma}`,
\[
\frac{N}{\alpha!}=\sum_{A,B,\sigma,\tau}N_{A,\sigma}N_{B,\tau}\Big(p_{A\cup B}\mathbf 1_{\rm compat}-p_Ap_B\Big),
\qquad
\frac{D}{\alpha!}=\sum_{A,\sigma}N_{A,\sigma}\,p_A(1-p_A),
\]
\[
\frac{n'^4 A(g)}{\alpha!}=N_I+\sum_{A,\sigma}N_{A,\sigma}(1-p_A)=:E,
\qquad
C_{\rm wc}:=\frac{N}{n'^6 A(g)}=\frac{N/\alpha!}{n'^2 E/\alpha!}.
\]
Also `R_coh=N/D`, `L=D/E`, and `C_wc = R_coh L / n'^2`.

The diagonal-only expression used in prior weighted tables,
\[
\frac{N_{\rm diag}}{\alpha!}=\sum_{A}\Big(p_A\sum_\sigma N_{A,\sigma}^2-p_A^2\Big(\sum_\sigma N_{A,\sigma}\Big)^2\Big),
\]
omits every cross-`A` pair `A!=B`. It equals `N` only when all interacting states have disjoint or mutually incompatible cut sets. For overlapping supports it is not exact.

---

## 2. Corrected 4-star formula and finite-threshold counterexample

For the orthogonal 4-star `g=prod_{mu=0}^3 c_{e_mu}` at one coarse vertex (`m_e=1`), the exact admissible states are:
- for each `mu`, one single-edge cut state `A={e_mu}`, sign `+`, count `N=n'^3`;
- one four-edge cut state `A={e_0,e_1,e_2,e_3}`, sign `(-,-,-,-)`, count `N=1`.

Thus
\[
\frac{N_I}{\alpha!}=n'^4-1,\quad
\frac{D}{\alpha!}=n'^3+\frac{15}{256},\quad
\frac{E}{\alpha!}=n'^4+2n'^3-\frac{1}{16},
\]
\[
\frac{N}{\alpha!}=n'^6+\frac{15}{256}-\frac{n'^3}{4}.
\]
The last `-n'^3/4` is the cross-`A` contribution: the 4 single-edge states and the four-edge state disagree on the shared edge, so each of the `4*2=8` ordered state pairs contributes `(1/2)(1/16)=-1/32` times `n'^3`, totaling `-n'^3/4`. Therefore
\[
\boxed{\ C_{\rm wc}^{(4\text{-star})}(n')
=\frac{n'^6+\frac{15}{256}-\frac{n'^3}{4}}
{n'^6+2n'^5-\frac{n'^2}{16}}\ }.
\]
At `n'=10`:
- omitted-cross-`A` (prior) value: `51200003/61439680 = 0.833337... > 5/6`;
- exact full-Gram value: `51187203/61439680 = 0.833129388... < 5/6`.

Hence the prior finite claim that `sup_g C_wc > 5/6` is already witnessed at `n'=10` is **false** (`COUNTEREXAMPLE` by exact arithmetic). The exact crossing is at `n'=11`: `C_wc(11)=453434447/535975792=0.845998>5/6`. The asymptotic lower bound `K_W>=1` survives because `C_wc(n')=1-2/n'+O(n'^{-2}) -> 1` from below (`n'=20,50,100` give `0.90906, 0.96154, 0.98039`).

---

## 3. Corrected orthogonal-star and pair tables

All tables below are computed from the full cross-`A` Gram by exact `Fraction` anchor enumeration (`certify.py`).

### 3.1 Orthogonal `k`-stars at one coarse vertex, `alpha=(1,...,1)`

| `k` | `n'=2` | `n'=4` | `n'=6` | `n'=8` | `n'=10` |
|---|---|---|---|---|---|
| 2 (`C_wc`) | `19/92` | `99/316` | `243/668` | `11/28` | `723/1756` |
| 3 (`C_wc`) | `679/1776` | `11911/22496` | `61351/103632` | `195079/311232` | `477607/735920` |
| 4 (`C_wc`) | `15887/32704` | `1044495/1572608` | `3976709/5308224` | `67076111/83885056` | `51187203/61439680` |

Corresponding `R_coh/n'^3`: `k=2: 1/2, 99/140, 27/34, 451/536, 723/830`; `k=3: 679/796, 11911/12400, 61351/62460, 195079/197056, 477607/480700`; `k=4: 15887/16504, 1044495/1049536, 3976709/3982392, 67076111/67116544, 51187203/51203000`. The corrected `k=4` values agree with the separately derived full-Gram star formula (`R/n'^3=1044495/1049536=0.99520...` at `n'=4`), confirming both computations.

Prior printed values for `k=2` (`35/92, 131/316, 291/668`), `k=3` (`775/1776, 12295/22496, 62215/103632`), and `k=4` (`1048591/1572608, 3981317/5308224, ...`) are superseded by the full-Gram values above.

### 3.2 Other exact supports

| Support | Exact corrected values |
|---|---|
| single edge `He_m`, `n'=4,6` | `R_coh/n'^3=(2^m-2)/(2^m-1)` (unchanged); `C_wc(m=2)=2/9,3/13`; `C_wc(m=3)=3/19,1/6`; `C_wc(m=4)=7/78,21/220` |
| collinear adjacent pair, `n'=2,4,6` | `R_coh/n'^3=3/11,1,1`; `C_wc=1/10,1/3,3/8`; `L=11/60,1/12,1/16` |
| aligned transverse pair, `n'=4,6` | `R_coh/n'^3=1/11,4/21`; `C_wc=1/25,2/25`; `L=11/100,7/100` |
| 8-edge in+out vertex star, `n'=4,6` | `R_coh/n'^3=1` exactly; `C_wc=2/3,6/7`; `L=1/6,1/7` |

---

## 4. Lemma L status and sharp constant

Prior weighted-coherence work proved `K_W >= 1` from the 4-star limit and reduced the matching upper bound to:

**Lemma L (weighted charge bound).** In the 4D straight-path product-Gaussian testbed, `D(g) <= n'^3 A(g)` for every mean-zero coarse `g`; equivalently `L(g)=D(g)/(n'^4 A(g)) <= 1/n'`.

If Lemma L holds, then with the already-proved product-Gaussian `R_coh <= n'^3`,
\[
R_w(g):=\frac{n'^6\|C^*g\|^2}{A(g)}\text{ normalization}=C_{\rm wc}(g)=R_{\rm coh}(g)L(g)
\le n'^3\cdot\frac1{n'}=n'^2,
\]
so the normalized sharp weighted constant is exactly `K_W=1`. The finite certification here checks:
- all structured supports: single edge, `k=2,3,4` stars, 2x2 parallel bundle, two adjacent 4-stars, collinear pair at `n'=2,4,6`;
- 60 random multi-edge configurations at `n'=4` and 25 at `n'=6` (`k=2..5`, multiplicities `1,2`, mixed directions/offsets, exact `Fraction` enumeration);
- worst scanned `n'L = 165933/221176 = 0.750230586...` at `n'=6` for the 4-star; no violation (`197 PASS / 0 FAIL`). The 4-star saturates `n'L -> 1` as `n' -> infinity` (`n'=4: 16399/24572=0.66739`, `n'=6: 0.75023`).

**Label for Lemma L:** `PROOF SKETCH WITH GAPS` (no full all-configuration proof is claimed). The exact finite certification and the sharp lower bound `K_W>=1` are `PROVED`. Thus the product-Gaussian sharp weighted constant is `PROVED-CONDITIONAL` on Lemma L, with the exact erratum and finite tables unconditional.

---

## 5. Actual 4D SU(2) Wilson boundary

The corrected testbed result does **not** prove actual Wilson weighted coherence `(W)`, seam orthogonality `(SO)`, common-mode elimination `(CM)`, uniform fibre margin `alpha_D`, or M2; these remain `OPEN`. The exact obstructions and missing inputs are:
1. **Pathwise independence is load-bearing.** The product-Gaussian Gram and the full-Gram star/coherence proofs use independent half-link pairs per coarse path. Actual Wilson coarse paths share fibres; Wilson character chaos has correlated block weights and a non-Gaussian Haar fibre law. The dense reflection-positive all-to-all Gaussian counterexample already forces `R_coh=Theta(n'^4)` and weighted `C_wc=Theta(n'^2)`, showing positivity/RP/incidence geometry alone cannot yield `K_W=O(1)` or `(W)`.
2. **Exact transport remains conditional.** The fibre-factor sandwich gives `kappa <= alpha_D K_W/n'^2` (`PROVED-CONDITIONAL`); even with a sharp product-Gaussian `K_W=1`, actual-Wilson use requires uniform `alpha_D=O(1)` (the D-block lower gap), all-`g`/all-order Wilson weighted coherence `(W)`, and seam/common-mode `(SO)/(CM)`. None is proved here.
3. **What changed for the campaign ledger:** the finite `n'=10 > 5/6` claim is refuted and replaced by the exact threshold `n'=11`; all overlapping-support weighted tables are corrected; the sharp weighted constant `1` is isolated to Lemma L with exact finite certification, while actual Wilson `(W)` remains open with the named missing inputs.

---

## 6. Reproduction

Run from this report's directory:

```sh
python3 certify.py > certify.log
```

Pure Python 3 standard library, exact `fractions.Fraction`, deterministic, no file reads, no network. Expected tail: `SUMMARY PASS=197 FAIL=0`.

Internal credits: prior weighted-coherence 4-star/Lemma L report; full-Gram cross-`A` coherence and star-formula reports; weighted-vs-M2 fibre-sandwich reports; dense RP counterexample reports. No external material used or copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
