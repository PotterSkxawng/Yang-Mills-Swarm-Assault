# Coherence-to-M2 Transport and Seam-Offset Audit: Base-in-Cube Seam Constant and Non-Lift of the Gaussian C=1 Mechanism

**Scope.** Exact audit of two claims in the 4D straight-path block-average coherence programme: (i) the coherence-to-M2 transport bound `kappa <= alpha_D C / n'` and its seam-offset inputs; (ii) the sharp product-Gaussian coherence theorem `R_coh(g) <= n'^3` (`C=1`) and its claimed lift to actual 4D SU(2) Wilson block averages. All positive finite results are exact model-class or abstract Hilbert-space statements; actual 4D SU(2) Wilson all-order coherence, weighted coherence, uniform fibre margin `alpha_D`, seam orthogonality, and mass gap remain open.

## 1. Transport algebra: conditional survival

Let `T = n'^{-4} sum_x R_x = [[A,C],[C^*,D]]` on mean-zero coarse/fibre spaces, `w_x(g)=P P'_x Jg`, `D_coh(g)=sum_x ||w_x(g)||^2`, `A(g)=n'^{-4} sum_x ||R_x Jg||^2`, `L(g)=D_coh(g)/(n'^4 A(g))`, `W=||A^{-1/2} C C^* A^{-1/2}||`, `kappa=||A^{-1/2} C D^{-1} C^* A^{-1/2}||`, `alpha_D=||D^{-1}||`, `tau=||D||`.

- `L(g) in [0,1]`: for mean-zero `g`, `P Jg=0`, hence `P R_x Jg = -w_x(g)` and `||w_x(g)|| <= ||R_x Jg||`; summing gives `D_coh(g) <= n'^4 A(g)`.
- `W(g) = ||sum_x w_x(g)||^2/(n'^8 A(g)) = R_coh(g) L(g)/n'^4` and the sharp sandwich `W/tau <= kappa <= alpha_D W`.
- Therefore `R_coh <= C_R n'^3` plus `L<=1` gives `W <= C_R/n'` and
  \[
  \kappa \le \alpha_D C_R/n' = (\alpha_D C_R/2)/n_{j-1}\qquad(n'=2n_{j-1}).
  \]
  The stronger scale `kappa <= alpha_D C_R C_L/n'^2` requires the independent input `L <= C_L/n'` (equivalently weighted coherence); diagonal coherence alone cannot supply it.
- Sharpness: scalar blocks `T=[[1,1/n'],[1/n',2/n'^2]]` (`W=1/n'^2`, `kappa=1/2`, `alpha_D=n'^2/2`) and `T=[[1,1],[1,n'^2]]` (`kappa=1/n'^2`, `W=1`, `tau=n'^2`) show neither `alpha_D` nor `tau` can be dropped. These are abstract PSD blocks, not claimed realizable Wilson laws.
- Product-Gaussian quadratic trial `g=c^2-1`: `R=(2/3)n'^3`, `A=2+1/n'`, `L=3/[4(2n'+1)]`, `W=1/[2n'(2n'+1)]`, `kappa=1/(2n'+1)^2`, saturating `C_R C_L=1/4`.
- Wilson flat-face `V_2` arithmetic: `R^{(2)}=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3`, `R^{(2)}/n'^3=1-(n'-1)/(n'(2n'-1))`, `A_0=(n'+1)(n'+3)/n'^2`, `q_2=(2n'^2-2n'+1)/(128(n'+1)(n'+3))<1/64 -> 1/64`, `L_2=(2n'-1)/(128(n'+1)(n'+3)) <= 1/(64n')`. This is a coefficientwise order-`beta_W^2` benchmark, not an all-`g` all-order Wilson bound; the stale factor-4 value `1/16` is rejected.

**Quantifier notes.** The identities are stated on the full mean-zero coarse space. If coherence is only established for coarse gauge-invariant `g`, `kappa` must be read as the compression to that subspace (or coherence extended to all mean-zero coarse `g`). Some earlier sources normalize `W` by an extra `n'^2`; the target inequality `||sum_x w_x||^2 <= K n'^6 A` is identical under both normalizations, so constants must always state the normalization.

## 2. Seam-offset convention erratum

Two cube conventions coexist for the straight-path `b=2` block map (`n'=2n`): **closed-link (SITE)**, where `V'_x` consists of fine links with both endpoints in the site cube `x+{0,...,n'-1}^4`; and **base-in-cube (BASE)**, where `V'_x` consists of fine links whose base site lies in that box. A coarse path has fine links based at `2y` and `2y+e_mu`; it is cut when exactly one link lies in `V'_x`.

Exact fixed-cube cut-overlap row sums (`#{x': C(x) cap C(x') nonempty}`, all 16 offsets counted):

| convention | representative cube | `|C(x)|` | values at `n'=2,4,6,8` | exact polynomial | maximum at `n'=4` |
|---|---|---:|---|---|---:|
| SITE (closed-link) | `(0,0,0,0)` | `4(n'/2)^3` | `47,1535,7439,20831` | `64 n'^3 - 216 n'^2 + 248 n' - 97` | `1535` (all offsets equal) |
| BASE (base-in-cube) | `(1,1,1,1)` | `8(n'/2)^3` | `79,2399,11439,31807` | `96 n'^3 - 312 n'^2 + 344 n' - 129` | `2399` (unique all-odd cube) |

- SITE diagonal: `R_w=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15` (`65` at `n'=4`); `16R_w=64n'^3-288n'^2+448n'-240`; `T_full-16R_w=72n'^2-200n'+143>0`.
- BASE per-offset Hamming counts from the all-odd cube: `a_0=12n'^3-42n'^2+52n'-23` (`9,281,1369,3849`), `a_1=9n'^3-30n'^2+34n'-13`, `a_2=6n'^3-19n'^2+20n'-7`, `a_3=3(n'-1)^3`, `a_4=0`; sum `a_0+4a_1+6a_2+4a_3=D_BASE`. At `n'=4`, other BASE offsets have row sums `0,648,1260,1842`.
- The SITE values are finite/exact for all enumerated `n'`; the BASE polynomial is certified by exact enumeration at `n'=2,4,6,8` and shows leading constant **96**, not 64 (a 1.5x asymptotic correction). The `n'=4` discrepancy `1535` vs `2399` is an exact counterexample to using the closed-link polynomial in the base-in-cube convention.

**Consequence for the seam route.** The row-sum coherence criterion with the cut-overlap indicator kernel requires seam support orthogonality (`G_xy=0` for disjoint cut sets) and then yields only `R_coh <= max_x #{x': C(x) cap C(x') nonempty}`, i.e. `< 64 n'^3` in SITE or `< 96 n'^3` in BASE. Thus seam offsets cannot prove sharp `C=1`; they give at best `C=64` (SITE) or `C=96` (BASE), and for Wilson `beta_W>0` the required support orthogonality/decay is itself open because plaquette interactions couple disjoint cubes.

## 3. Product-Gaussian `C=1` survives; its lift to Wilson does not

- **Product-Gaussian theorem.** Multiple independent proofs of `R_coh(g) <= n'^3` (`C=1`) survive adversarial checks: the exact cross-`A` Gram `alpha!(p_{A cup B} 1[agree] - p_A p_B)`, the pair certificate (`C_ij >= 2K_ij`, 224 exact compatible pairs with positive margins, minimum `31/1536`; `[1,1]` `3/32`), signed-tag frequency/SIG-PACK algebra, bounded-occurrence cylinder variance (25 exact random finite-product checks), and the parallel-class/parallel-slice alternating-sum cancellation. Exact values: cross-`A` `+1/8`; aligned transverse pair `1/11, 4/21` at `n'=4,6`; collinear pair `R=n'^3` for `n'>=3`, `R=(3/11)n'^3=24/11` at `n'=2`; single-edge `(2^m-2)/(2^m-1) -> 1`.
- **Non-lift obstruction.** The proofs use pathwise product coordinates, Gaussian/Hermite conditional scaling, and cut-state sufficiency. Actual Wilson fails these: at `beta_W=0`, Haar averaging over an inside half-link makes the coarse link uniform and independent of the exterior, so `P'_x Jg` is coarse-measurable and `w_x(g)=0` (trivial `0/0`); at `beta_W!=0`, a plaquette couples coarse and fibre variables across distinct coarse paths, and cube anchors with the same cut set/sign have different boundary-plaquette incidence, so `w_x(g)` is not determined by the cut state. The geometric count `n'^3` per signed cut survives in either cube convention (the longitudinal anchor is `2y_mu-n'+2` in SITE and `2y_mu-n'+1` in BASE), but the Gaussian proof mechanism has no domain of application. A conditional signed cut-channel factorization would give `C=1` (unsigned `C=2`); its verification for Wilson is open.
- **Class-level obstruction.** The dense reflection-positive all-to-all Gaussian with `N` blocks, cube touching `V` blocks, `M` cubes, and constant coarse mode has exact `R_coh=3M(N-V)/(3N-V)`; at `(N,V,M)=(16,1,16)` this is `720/47`; on 4D block-cube tori (`L=n'+2`, `N=M=L^4`, `V=n^4`) `R_coh/n'^3 = 20.08, 24.95, 69.67` at `n'=4,16,64` (`Theta(n'^4)` total). This refutes any positivity/reflection-positivity/bounded-covariance-only proof of `O(n'^3)`, not actual Wilson.

## 4. Reproducibility

A self-contained pure-Python 3 standard-library exact (`fractions.Fraction`) audit script accompanies this report and returns `TOTAL PASS=165 FAIL=0`, covering the seam polynomials and exact enumerations at `n'=2,4,6`, transport scalar blocks, S1/S2, the product-Gaussian trial and `V_2` arithmetic, pair-certificate/BOCV spot checks, collinear/aligned finite successes, and the dense Gaussian counterexample. No external code or data is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
