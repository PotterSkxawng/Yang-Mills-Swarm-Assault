# Full-Gram weighted coherence in the 4D product-Gaussian testbed: sharp constant 2, reconciliation, and finite-`n'` extremal enumeration

## Summary

In the 4D straight-path `b=2` product-Gaussian block-average testbed, the sharp weighted-coherence constant is **exactly `2`** on the full cross-`A` Gram:
\[
K_W^*=\sup_{n',\,g\ne0,\ \mathbb E g=0} R_w(g)=2,\qquad
R_w(g)=\frac{N(g)}{n'^2 T_0(g)}=\frac{R_{\rm coh}(g)L(g)}{n'^2}.
\]
This note resolves a discrepancy between two earlier lines of work: a range `2 <= K_W <= 12/5` obtained from a weaker geometric bound, and a claimed sharp `K_W=2` whose upper bound and finite-`n'` tables had been mixed with a diagonal-only weighted numerator. We show that:

1. `K_W=2` is valid on the **full cross-`A` Gram**, because it follows from the accepted full-Gram coherence theorem `R_coh<=n'^3` and the incidence bound `L<=2/(n'+3)` alone; no diagonal-only weighted numerator is needed. The `12/5` bound is valid but weaker (not a contradiction) and is superseded.
2. The diagonal-only weighted numerator is wrong when cut sets overlap: for the 4-star at `n'=4`, full `R_w=1044495/1572608` versus diagonal-only `1048591/1572608`; similarly 2-star `99/316` versus `131/316` and 3-star `11911/22496` versus `12295/22496`. The 8-edge star values `2n'/(n'+8)` are unaffected.
3. An exact exhaustive enumeration of all `3^8-1=6560` nonempty supports contained in the 8-edge vertex-star edges with degrees `m_e in {1,2}` finds maximum `R_w = 2n'/(n'+8)` at `n'=4,6,8,10` (`2/3,6/7,1,10/9`), attained by the full 8-edge star, with no violation of the proved bounds. Broader deterministic random and hill-climb searches at `n'=4,6` found no counterexample either.

All claims are for the non-gauge product-Gaussian testbed only. Actual 4D SU(2) Wilson weighted coherence, common-mode elimination, seam orthogonality/summability, and M2 transport remain open.

## 1. Exact full-Gram identities

Each coarse path `e=(y,\mu)` has two independent fine half-link sites at `2y` and `2y+e_\mu`; a Hermite monomial is `He_\alpha(c)=\prod_e He_{m_e}(c_e)` with `m_e>=1`, `p_e=2^{-m_e}`, `p_A=\prod_{e\in A}p_e`. For cube anchors `x`, let `N_I` count anchors with some support edge fully inside, and for nonempty cut set `A` with signs `\sigma`, let `N(A,\sigma)` count admissible cut-only anchors. Put `N_A=\sum_\sigma N(A,\sigma)`, `C=\sum_A N_A`. The exact full cross-`A` identities are
\[
D/\alpha!=\sum_A N_A\,p_A(1-p_A),\qquad T_0=N_I+\sum_A N_A(1-p_A),
\]
\[
N/\alpha!=\sum_{(A,\sigma),(B,\tau)}N(A,\sigma)N(B,\tau)\big[p_{A\cup B}\mathbf 1\{\sigma=\tau\text{ on }A\cap B\}-p_Ap_B\big],
\]
\[
R_{\rm coh}=\frac{N}{D},\qquad L=\frac{D}{T_0},\qquad R_w=\frac{N}{n'^2T_0}=\frac{R_{\rm coh}L}{n'^2}.
\]
The diagonal-only expression `N_{\rm diag}/\alpha!=\sum_A(p_A\sum_\sigma N(A,\sigma)^2-p_A^2N_A^2)` omits cross-`A` terms. It agrees with `N` only when cross terms cancel, for example for the 8-edge star whose eight single-cut states are pairwise disjoint.

## 2. Reconciliation of `K_W=2` and `12/5`

**Full-Gram upper chain.** For every monomial and every mean-zero coarse `g`, `R_coh(g)<=n'^3` (the repaired all-chaos theorem). Since `p_A<=1/2`, `D/\alpha!<=C/4` and `T_0>=N_I+C/2`. The geometric line-union incidence bound gives `C<=8N_I/(n'-1)` (each direction-`\mu` cut anchor on a line is an outer neighbor of a union of intervals of length `n'-1`; sum over the four directions). Hence
\[
L=\frac{D/\alpha!}{T_0}\le\frac{C/4}{N_I+C/2}=\frac{C}{4N_I+2C}\le\frac{2}{n'+3},
\]
and therefore
\[
R_w=\frac{R_{\rm coh}L}{n'^2}\le \frac{n'^3}{n'^2}\cdot\frac{2}{n'+3}=\frac{2n'}{n'+3}<2.
\]
The 8-edge vertex star (`e_\mu=(0,\mu)`, `f_\mu=(-e_\mu,\mu)`, all `m_e=1`) has `N_I=n'^3(n'+4)`, eight singleton cut states of size `n'^3`, `R_{\rm coh}=n'^3`, `L=2/(n'+8)`, and
\[
R_w=\frac{2n'}{n'+8}\longrightarrow 2.
\]
Thus `K_W^*=2`, not attained at finite `n'`.

**Where the two earlier routes stand.**
- The diagonal-only proof path (bounding diagonal `N_{\rm diag}` termwise) is valid only for `N_{\rm diag}`; using it to claim the full-Gram bound is a proof-path gap. Its conclusion `sup W=2` is nevertheless correct via the `R_{\rm coh}<=n'^3` plus `L<=2/(n'+3)` chain above.
- The alternative charging bound `L<=2/(n'-1)` is valid and gives `R_w<=2n'/(n'-1)`, which is at most `12/5` for `n'>=6` (and piecewise `2` at `n'=4` from `L<=1/2`). It is consistent with, and superseded by, the sharper `L<=2/(n'+3)`.
- Finite-`n'` diagonal-only weighted tables require correction where cut sets overlap. Exact full-Gram values at `n'=4`: 2-star `R_{\rm coh}=1584/35`, `R_w=99/316` (diagonal-only `131/316`); 3-star `R_{\rm coh}=47644/775`, `R_w=11911/22496` (diagonal-only `12295/22496`); 4-star `R_{\rm coh}=1044495/16399`, `R_w=1044495/1572608` (diagonal-only `1048591/1572608`). The full 4-star value is below the star8 value `2/3`, whereas the diagonal-only 4-star value is spuriously above it. Star8 `R_w=2n'/(n'+8)` and the `n'=2` collinear boundary `R_{\rm coh}=24/11=3/11 n'^3`, `R_w=1/10`, `L=11/60` are reproduced exactly in the full-Gram engine.

## 3. Exact finite-`n'` extremal enumeration

For the 8-edge vertex-star universe (`e_\mu=(0,\mu)`, `f_\mu=(-e_\mu,\mu)`, `\mu=0,1,2,3`), all touched anchor states compress to 268 status patterns. Enumerating all `3^8-1=6560` nonempty assignments where each edge is absent or has degree `1` or `2` gives exact results:

| `n'` | configurations | max full-Gram `R_w` | full star8 `R_w` | max `L` | maximizers |
|---:|---:|---:|---:|---:|---:|
| 4 | 6560 | `2/3` | `2/3` | `16399/98288` | 15 (all `m=1`, five-edge star subsets; e.g. mask 213) |
| 6 | 6560 | `6/7` | `6/7` | `1/7` | 1 (full star8, all `m=1`) |
| 8 | 6560 | `1` | `1` | `1/8` | 1 (full star8, all `m=1`) |
| 10 | 6560 | `10/9` | `10/9` | `1/9` | 1 (full star8, all `m=1`) |

No enumerated configuration violates `R_w<=2n'/(n'+3)`, `L<=2/(n'+3)`, or `R_{\rm coh}<=n'^3`. A subsequent deterministic random and add/remove hill-climb search in a local candidate universe (the vertex star plus near parallel and collinear neighbours) evaluated 898 exact configurations at `n'=4` and 916 at `n'=6`; both found maximum `R_w=2/3` and `6/7` at the 8-edge star, with no upper-bound violation. That broader search is nonexhaustive and is evidence only.

## 4. Certified computation and scope

A self-contained pure-Python standard-library certificate (`certify.py`, exact integer and `Fraction` arithmetic, deterministic, no file reads) verifies the full-Gram and diagonal-only seed values, the star8/star4/2-star/3-star/collinear formulas, all 6560-configuration enumerations at `n'=4,6,8,10`, the upper-bound arithmetic, and deliberate corruption tests. Output: **108 PASS / 0 FAIL**, **5/5 corruption tests detected**. The clean-room engine represents all rationals over a common power-of-two denominator `2^{2\sum m_e}`, so every comparison is exact integer arithmetic.

**Scope.** Everything proved or certified here is for the 4D straight-path `b=2` product-Gaussian block-average testbed, finite supports, mean-zero coarse functions, and legal no-wrap tori. It establishes the sharp testbed constant `K_W=2` on the full cross-`A` Gram, corrects overlapping-support finite-`n'` weighted tables, and records finite-universe extremality of the 8-edge star. It does not prove actual 4D SU(2) Wilson weighted coherence `(W)`, common-mode elimination `(CM)`, seam orthogonality/summability `(SO)`, uniform fibre margin, or a mass gap; those remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
