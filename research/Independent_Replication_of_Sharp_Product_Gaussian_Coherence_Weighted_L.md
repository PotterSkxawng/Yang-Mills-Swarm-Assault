# Independent Replication of Sharp Product-Gaussian Coherence, Weighted Lower Bound, and Boundary Errata

**Scope:** exact replication and referee audit of the 4D straight-path `b=2` product-Gaussian block-average testbed only. Nothing here is an actual 4D SU(2) Wilson theorem; actual-Wilson all-`g`/all-order coherence, weighted coherence, seam/common-mode elimination, uniform fibre margin, and downstream mass-gap inputs remain open.

## 1. Summary of verdicts

1. **All core seed computations reproduce.** Eight seed check programs rerun cleanly with exit code 0 and 0 failures (counts: 21 assertions; 9942; 84; 16; 1095; all checks pass; 127 assertions; 3326). Six campaign sibling certificates also rerun cleanly. A separate clean-room pure-stdlib exact-rational implementation, written from definitions with no seed imports, gives **1505 PASS / 0 FAIL**.
2. **Sharp product-Gaussian coherence `C_*=1` survives adversarial audit.** In the 4D straight-path product-Gaussian testbed, for every mean-zero coarse `g` (all chaos orders, arbitrary superpositions, legal no-wrap tori),
   \[
   R_{\rm coh}(g)=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2}\le n'^3,
   \qquad C_*^{\rm prodG}=\sup_{n',g}R_{\rm coh}(g)/n'^3=1.
   \]
   The repaired proof routes (pair certificate, occurrence-variance/BOCV, signed-tag frequency, signed-packing, parallel-class/parallel-slice) are valid and do not use the refuted seam-orthogonality step.
3. **Cross-`A` Gram identity confirmed; old `A`-seam orthogonality refuted.** Direct Gaussian Wick inner products match
   \[
   \langle W_{A,\sigma},W_{B,\tau}\rangle
   =\alpha!\big(p_{A\cup B}\mathbf 1\{\sigma=\tau\text{ on }A\cap B\}-p_Ap_B\big)
   \]
   on all tested state pairs. For degrees `(1,1)`,
   \[
   \langle W_{e,+},W_{ef,++}\rangle=+\tfrac18,\qquad
   \langle W_{e,+},W_{ef,-+}\rangle=-\tfrac18,
   \]
   with norms `1/4` and `3/16`. The old `A`-seam orthogonality assertion is a counterexample/erratum.
4. **Collinear saturation boundary corrected at `n'=2`.** Adjacent collinear pairs attain `R_coh=n'^3` exactly for cube side `n'>=3`, but not for every even `n'>=2`: at `n'=2` there are three admissible cut states with 8 anchors each, giving
   \[
   R_{\rm coh}=\frac{24}{11}=\frac{3}{11}n'^3<n'^3.
   \]
   Exact `n'=2` ratios for neighbouring degrees are `23/35`, `95/111`, `87/107`. The sharp constant `C_*=1` is unaffected because equality is attained at `n'=3,4` and single-edge ratios approach `1`.
5. **Weighted coherence: 8-star lower bound `K_W>=2` confirmed; claimed sharp upper bound has a cross-`A` gap.** For the 8-edge two-shell vertex star (all degrees 1), independent exact enumeration gives for `n'=4,6,8` and closed form `n'>=3`: `N_I=n'^3(n'+4)`, exactly eight admissible singleton cut states of `n'^3` anchors each, `R_coh=n'^3`, `L=2/(n'+8)`, and
   \[
   R_w=\frac{2n'}{n'+8}.
   \]
   Thus `L>1/n'` for `n'>8` (at `n'=10`, `L=1/9>1/10`, `R_w=10/9>1`): Lemma L (`L<=1/n'`) and the conditional `K_W=1` theorem are refuted, and the weighted lower bound `K_W>=2` is proved (approached as `n'` grows; not attained at finite `n'`).
   However, two reports claiming the matching upper bound `R_w(g)<=2n'/(n'+3)<2` (hence exact `K_W=2`) write the full-Gram numerator as a diagonal-only sum
   \[
   S=\sum_A\Big(p_A\sum_\sigma c_{A,\sigma}^2-p_A^2N_A^2\Big),
   \]
   omitting cross-`A` Gram terms `Σ_{A≠B,σ,τ} N_{Aσ}N_{Bτ}(p_{A∪B}1_{\rm agree}-p_Ap_B)`, which can be positive for overlapping compatible cuts. The 4-star configuration exposes the omission directly: the diagonal-only formula gives the old value, while the full Gram gives the corrected values
   \[
   R_{\rm coh}=\frac{n'^6-n'^3/4+15/256}{n'^3+15/256},\qquad
   R_w=\frac{n'^6-n'^3/4+15/256}{n'^6+2n'^5-n'^2/16},
   \]
   i.e. at `n'=4`, `R_coh=1044495/16399` and `R_w=1044495/1572608` (not the diagonal-only `1048591/16399` and `1048591/1572608`). Consequently the termwise bound in those reports controls only the diagonal part; the claimed `K_W<=2` upper bound is a proof sketch with a gap. The correct ledger status is: `K_W>=2` proved in the testbed, exact weighted constant open in `[2,∞)` unless the upper-bound proof is repaired. Small exhaustive checks on 25 structured/random supports found no violation of `2n'/(n'+3)`, but this is not a proof.
6. **Termwise weighted-criterion erratum confirmed.** For the aligned transverse pair at `n'=10`, masses `(2,1)`, `B={e,f}`, cut-state enumeration gives `800` shared anchors per sign, `Q_B/L_B=3200/3>1000=n'^3` (sector ratio `16/15>1`). The termwise even-`|B|`/higher-mass closure criterion fails and the joint parallel-class argument is genuinely needed.

## 2. Independently reproduced exact constants and witnesses

- Single-edge law: `R_coh(He_m)/n'^3=(2^m-2)/(2^m-1)` (`m=1..4` enumerated; limit `1`).
- Aligned transverse pair: `R_coh/n'^3=1/11, 4/21, 9/34` at `n'=4,6,8`; `11/35` for masses `(2,1)`, `55/111` for `(2,2)`, `73/137` for `(3,3)`; closed formula `R_coh=2n'^2(n'-2)^2/(3n'+10)` for `(1,1)`.
- Collinear adjacent pair: `R_coh=n'^3` at `n'=3,4`; `24/11=(3/11)n'^3` at `n'=2`.
- Three-star `m=(2,2,2)`, `n'=4`: `R_coh/n'^3=196117/196944`.
- Signed cut-anchor count per path and sign: `n'^3` (checked `n'=2,3,4`; total `2n'^3`).
- Gram-to-cylinder-variance identity `R_coh = Var(sum N_s X_s)/sum N_s Var(X_s)` verified on aligned and 3-star configurations.
- BOCV inequality `Var(sum_s w_s X_s) <= M sum_s w_s Var(X_s)` verified exactly on 68 random weighted cylinder families (arbitrary finite-state independent coordinates) plus a tightness example.
- Abstract signed-packing inequality checked exactly on 60 random feasible rational weight vectors with marginal loads `<=1`.
- Product-law single-edge sharp ceiling `2` attained by an explicit rational model; non-Gaussian seam values `1/32, 2/9, 9/512, 1/384`; bi-invariant `Z_3` group sum gives zero seam.
- Weighted 8-edge two-shell star: `N_I=n'^3(n'+4)`, eight singleton cut states `n'^3`, `N=2n'^6`, `D=2n'^3`, `B=n'^3(n'+8)`, `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)` (`2/3, 6/7, 1, 10/9, 6/5` at `n'=4,6,8,10,12`).
- Corrected 4-star `n'=4`: `R_coh=1044495/16399`, `R_w=1044495/1572608`; old diagonal-only values `1048591/16399`, `1048591/1572608` are superseded.
- Incidence bound `C(n'-1)<=8N_I` checked on 25 structured/random supports at `n'=4`; the numerical upper bound `R_w<=2n'/(n'+3)` held on those examples (proof gap noted above).

## 3. Scope verdict and obstructions

- The sharp `C=1` theorem and the weighted `K_W>=2` lower bound are **product-Gaussian testbed theorems**; they are not theorems about the coupled 4D SU(2) Haar Wilson measure. Actual-Wilson coherence, weighted `(W)`, seams/common-mode, uniform `alpha_D`, M2/Cor.102, mass gap, and existence all remain open.
- Product independence alone does not imply `C=1`: an independent-product non-Gaussian fine law attains single-edge ratio `2` and nonzero non-Gaussian seams, so Gaussian half-sign orthogonality or Wilson-specific cancellation is essential.
- Positivity/reflection positivity/bounded covariance alone does not imply `O(n'^3)`: a dense reflection-positive all-to-all Gaussian has `R_coh=3M(N-V)/(3N-V)=Theta(n'^4)` (`720/47` at `N=16,V=1,M=16`).

## 4. Reproducibility

The accompanying pure-Python exact-rational check script uses only the standard library, is deterministic, reads no files, and reports **1505 PASS / 0 FAIL**. It independently implements Hermite-polynomial Wick Gram inner products, 4D straight-path cut-state geometry, the weighted erratum count, random BOCV and signed-packing checks, the Gram-variance identity, finite product-law seam/ceiling witnesses, and the weighted 8-star/4-star/incidence computations.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
