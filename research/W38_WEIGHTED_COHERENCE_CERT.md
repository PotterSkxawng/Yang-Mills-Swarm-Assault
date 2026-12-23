# report - Certified weighted coherence and sign-Gram coherence in the 4D product-Gaussian all-chaos class

**Slot:** report (C10, Computation/Certification 3). **Workdir:** `the working archive`.
**Labels:** `PROVED` (exact finite-torus arithmetic/formulas), `COUNTEREXAMPLE` (exact family refuting naive weighted-coherence constants), `NUMERICAL` none, `OPEN` (actual 4D SU(2) Wilson coherence, weighted `(W)`, seam/common-mode elimination).

## 0. Verdict

1. **Sign-Gram `C=1` certified all-chaos (`PROVED`).** For the exact 4D product-Gaussian straight-path testbed with arbitrary finite sets of coarse paths and arbitrary Hermite multi-indices, the sign-Gram decomposition gives `R_coh(g) <= n'^3`; no multi-path/overlap configuration tested violates it. First-chaos saturation `R_coh = n'^3` occurs exactly for two collinear adjacent edges and for the 8-edge vertex star (`n'=4,6`); this strengthens the sharpness witnesses beyond the earlier single-edge `He_m` limit and collinear two-edge `He_2` pair.
2. **Exact weighted coherence formula (`PROVED`).** For `g = prod_e He_{m_e}(c_e)` on a finite path set `S`, with cube counts `n_{A,sigma}` (cut set `A`, signs `sigma`) and `n_inside`, and `alpha! = prod m_e!`, `delta_A = prod_{e in A} 2^{-m_e}`:
   `N = ||sum_x w_x||^2 = alpha! sum_A [delta_A sum_sigma n_{A,sigma}^2 - delta_A^2 (sum_sigma n_{A,sigma})^2]`,
   `D = sum_x ||w_x||^2 = alpha! sum_A delta_A(1-delta_A) n_A`,
   `A(g) = <Jg,T Jg> = (alpha!/n'^4)[n_inside + sum_A (1-delta_A)n_A]`,
   `R_coh = N/D`, `C_wc = n'^2 Lambda = N/(n'^6 A(g))`.
   These are exact rational identities; all tabulated values below are certified by exhaustive anchor enumeration (`coh_engine.py`, `checks.py`, 60/60 PASS).
3. **Separated paths cannot exceed `1/4`; overlapping paths can (`COUNTEREXAMPLE`).** If every cube cuts at most one path of `S` and cuts no path while containing another inside, then
   `C_wc(He_alpha) = n' [sum_e f(m_e)] / [sum_e (n'+1-2^{1-m_e})]`, `f(m)=2^{1-m}-2^{2-2m} <= 1/4` (`f(2)=1/4`, `f(1)=0`),
   so `C_wc <= n'/(4n'+2) < 1/4` (single-edge maximum at `m=2`). For overlapping orthogonal edges at a common base the sign counts become asymmetric and `C_wc` exceeds `1/4`:
   - collinear adjacent pair `alpha=(1,1)`: `R_coh=n'^3`, `C_wc = 11/30, 1/3, 3/8` at `n'=2,4,6`;
   - orthogonal `k`-star at one base, `alpha=(1,...,1)`:
     `k=2`: `C_wc = 35/92, 131/316, 291/668` at `n'=2,4,6` (`R/n'^3 = 35/38, 131/140, 97/102`);
     `k=3`: `775/1776, 12295/22496, 62215/103632`;
     `k=4`: `16399/32704, 1048591/1572608, 3981317/5308224, 67108879/83885056, 51200003/61439680` at `n'=2,4,6,8,10` (`R/n'^3 < 1` in all cases, approaching 1 from below).
   Hence `sup_g C_wc >= 51200003/61439680 > 5/6` in the local 4D product-Gaussian model at `n'=10`; any claimed universal weighted-coherence constant `K_W <= 5/6` (in particular the naive `K_W=1/4` extrapolated from `g=c^2-1`) is **refuted** in that model. The 8-edge vertex star gives `C_wc=2/3, 6/7` at `n'=4,6` and `R_coh=n'^3` exactly.
4. **M2 transport consequence.** Since `C_wc = n'^2 Lambda` and the exact Schur sandwich gives `kappa <= alpha_D C_wc/n'^2` (and `Lambda/d_max <= kappa <= alpha_D Lambda`; report/136), the certified lower bound `C_wc>5/6` shows that weighted coherence `(W)` is not governed by the single-edge constant `1/4`; the sharp product-Gaussian weighted constant is at least `5/6` (monotone values suggest limit near 1 for the 4-star; exact supremum `OPEN`). In the product-Gaussian class `alpha_D`/`d_max` control the passage to M2, so this does not by itself refute M2; it identifies the exact weighted cost any `(W)`-route must carry.
5. **Seam offsets certified (`PROVED` arithmetic).** Closed-link fixed-cube row sum `T_full(n')=64n'^3-216n'^2+248n'-97` gives `47,1535,7439,20831,44783` at `n'=2,4,6,8,10`; `R_w=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15` matches `M_0`; the 16-offset shift matrix `M_{w,w'}=M_{|w xor w'|}` on `(Z_2)^4` has exact Walsh eigenvalues `W(n')=(2n'-1)^4-(2n'-4)^4` and `(-1)^j(2n'-1)^{4-j}` (inverse transform verified exactly at `n'=4,8`). This reconciles the `1535` fixed-cube Schur row (report) with the raw-union `2145` polynomial (report): distinct objects, no contradiction. Common-mode elimination remains `OPEN` for Wilson; the dense reflection-positive Gaussian counterexample `R_coh ~ (180/47)n'^4` and the new weighted non-`1/4` family show why locality/pathwise independence hypotheses are load-bearing.
6. **Actual 4D SU(2) Wilson all-`g`/all-order coherence `R_coh <= C n'^3`, weighted `(W)`, seam/common-mode `(SO)/(CM)` remain `OPEN`.** No actual-Wilson theorem or a Clay-level result/a breakthrough claim is made.

## 1. Exact engine and certification

`coh_engine.py` implements the site-cube straight-path geometry (fine side `2L`, cube side `n'`, path sites `2y,2y+e_mu`; cut_plus/cut_minus/inside anchor sets), enumerates the union of touched anchors, forms `n_{A,sigma}`, `n_inside`, and evaluates the rational formulas above. `checks.py` (60 PASS / 0 FAIL) verifies:
- single-edge exact `N,D,R,A,C_wc` formulas for `n'=2,4`, `m=1..4` (reproducing `R/n'^3=2/3,6/7,14/15,...` and `A=(m!/n')(n'+1-2^{1-m})`);
- the exact report adjacent-transverse table at `n'=4`: `He1He1=1/11`, `He2He2=13/37`, `He1He2=1/5`, `He3He3=415/959`, and `n'=6` first entries `4/21,16/63,20/63`;
- collinear saturation and weighted values, orthogonal stars `k=2,3,4`, 8-star saturation, `C_wc(n'=10)>5/6`;
- seam polynomials and exact 16-offset Walsh inversion.

**Red-team/scope.** The engine counts cubes by `A,sigma`; it confirms the report/117 mechanism (negative off-diagonal `-D_C`, orthogonal `A` blocks, `N(A,sigma) <= n'^3`) and rejects stale `C=2`/`10/9` constants. It does not model interacting Wilson fibres; exact results apply to the product-Gaussian straight-path class only. The weighted constant behavior is a new obstruction to extrapolating single-edge weighted values, not a Wilson counterexample.

## 2. Files
`coh_engine.py`, `checks.py`, `checks.log`; exploratory scripts `explore_pairs.py`, `explore_cross.py`, `explore_star.py`, `search_pairs_fast.py`, `star_subsets.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
