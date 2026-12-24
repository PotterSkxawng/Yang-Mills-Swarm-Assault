# Adversarial audit: coherence-to-fibre transport, seam conventions, and product-Gaussian sharp coherence

## Summary card

- **Scope:** exact abstract Hilbert-space algebra and the 4D straight-path `b=2` product-Gaussian block-average testbed; actual 4D SU(2) Wilson targets are explicitly conditional/open. No actual-Wilson, mass-gap, or Clay claim is made.
- **Transport algebra (`PROVED`; `PROVED-CONDITIONAL` for Wilson):** let `T=n'^{-4} sum_x R_x=[[A,C],[C*,D]]`, `alpha_D=||D^{-1}||`, `kappa=||A^{-1/2} C D^{-1} C* A^{-1/2}||`, and `L=D_coh/(n'^4 A) in [0,1]`. Two distinct weighted norms occur and must not be conflated:
  - `W_op=R_coh L/n'^4=||sum_x w_x||^2/(n'^8 A)`;
  - `R_w=n'^2 W_op=R_coh L/n'^2=||sum_x w_x||^2/(n'^6 A)`.
  Both give `kappa<=alpha_D R_w/n'^2`; the diagonal route `R_coh<=C_R n'^3` with `L<=1` gives `W_op<=C_R/n'` and `kappa<=alpha_D C_R/n'=(alpha_D C_R/2)/n_{j-1}` for `n'=2n_{j-1}` (`K_1=alpha_D C_R/2`). The weighted route `R_w<=K` gives `kappa<=alpha_D K/n'^2=(alpha_D K/4)/n_{j-1}^2` with tight linear conversion `alpha_D K/8`.
- **Quantifier corrections (`PROVED`):** if coherence is proved only for gauge-invariant coarse functions, the transport conclusion applies only to the compression of `kappa` to that subspace, not full `kappa` (exact 2-channel rational block has compressed `kappa=0` and full `kappa=c^2/d>0`). `alpha_D=||D^{-1}||` requires `D>0`; hidden fibre modes make `alpha_D=infinity`. `L<=1` is universal; `L<=2/(n'+3)` is product-Gaussian-specific. There is no circularity: `kappa` consumes coherence, `L`, and `alpha_D` as independent inputs.
- **Seam conventions (`PROVED`, exact all even `n'>=2`):** SITE (closed-link) reference row sum `T_SITE=64n'^3-216n'^2+248n'-97`; BASE (base-in-cube, the straight-path block convention) unique all-odd maximum row sum `D_BASE=96n'^3-312n'^2+344n'-129`; exact difference `D_BASE-T_SITE=32(n'-1)^3`. Setting `t=2(n'-1)`, these are `8t^3-6t^2+4t-1` and `12t^3-6t^2+4t-1`, proved by a slab-union inclusion-exclusion argument. BASE per-offset parity cubics are `a_0=12n'^3-42n'^2+52n'-23`, `a_1=9n'^3-30n'^2+34n'-13`, `a_2=6n'^3-19n'^2+20n'-7`, `a_3=3(n'-1)^3`, `a_4=0`. The indicator seam row-sum criterion gives at best conditional constants 64 (SITE) or 96 (BASE), never sharp `C=1`, and requires seam support orthogonality (open for Wilson at nonzero coupling).
- **Weighted-coherence conflict (`ERRATUM` + `PROVED` repair):** the prior diagonal-only weighted formula `S=sum_A(p_A sum_sigma c_{A,sigma}^2-p_A^2 N_A^2)` omits cross-`A` Gram terms; its termwise bound controls `S`, not the true numerator. Exact witnesses: 4-star at `n'=4` full numerator `1044495/256` vs diagonal `1048591/256` (difference `-16`), full ratio `1044495/1572608`; square at `n'=4` has positive cross term `+320`. The sharp constant nevertheless survives: `D/alpha!<=C/4`, `T_0>=N_I+C/2`, incidence `C(n'-1)<=8N_I` imply `L<=2/(n'+3)`; with `R_coh<=n'^3`, `W<=2n'/(n'+3)<2`, while the 8-edge star gives `W=2n'/(n'+8)->2`. Hence `K_W^*=2` (supremum, not attained at finite `n'`), also sharpening the earlier valid `L<=2/(n'-1)` / `K_W<=12/5` bound.
- **Product-Gaussian coherence `R_coh<=n'^3`, sharp `C=1` (`PROVED`, testbed only):** survives; collinear adjacent pair gives `R_coh=24/11=(3/11)n'^3`, `W=1/10`, `L=11/60` at `n'=2`, and `R_coh=n'^3` for `n'>=3`; single-edge ratios `(2^m-2)/(2^m-1)`. One prior parallel-slice proof has a torus-boundary gap at `L=n'` (e.g. `n'=4, L=4, M=8`, two parallel paths `z=0,2` have identical cut-plane pairs, `|C_F|=128>n'^3=64`, termwise `T^2=1024>512`), though the theorem holds (`R_coh=128/3<64`) and is recovered by the signed-tag proof valid for all non-wrapping `M>n'`. The parallel-slice proof should be stated under the stronger `M>2n'` convention.
- **Actual-Wilson status (`OPEN`):** product-Gaussian `C=1` does not lift: at zero coupling Haar averaging kills the leakage; at nonzero coupling shared plaquettes couple distinct coarse paths and cut-state sufficiency fails. Dense reflection-positive Gaussian models give `R_coh=Theta(n'^4)` (`720/47` at `N=16,V=1,M=16`), showing positivity/RP/bounded covariance alone cannot suffice. The leading Wilson `V_2` channel forces only lower bounds `C_R>=1`, `K_W>=1/64`. Actual-Wilson coherence, weighted coherence, uniform fibre margin, seam/common-mode elimination, M2 transport and mass gap remain open.

## Exact checks

A pure-stdlib exact-rational audit (`47 PASS / 0 FAIL`) verifies: both transport normalizations and scalar S1/S2 sharpness blocks; the gauge-invariant compression counterexample; full-Gram vs diagonal 4-star and square numerators; star8 `n'=4,6,8,10`; the repaired `L`/`W` inequalities on structured and 24 random configurations at `n'=2..8`; all-`n'` seam slab-union counts and BASE parity cubics (including direct enumeration at `n'=2,4`); collinear/aligned/single-edge values; dense RP `720/47`; Wilson `V_2`; and the torus-boundary parallel-slice witness.

## Source-fidelity corrections

1. Diagonal-only weighted identity/proof and its old 4-star value are corrected; the constant `2` is proved by the repaired `L` chain.
2. The earlier valid `L<=2/(n'-1)`, `K_W<=12/5` bound is superseded by `L<=2/(n'+3)`, `K_W^*=2`.
3. The parallel-slice proof's two-point cut-plane uniqueness requires `M>2n'`; its weaker stated non-wrapping hypothesis allowed the explicit `L=n'` boundary counterexample, while the theorem remains true via the signed-tag proof.
4. A prior normalization line mixing `W_op=R_coh L/n'^4` with `||sum w||^2/(n'^6 A)` is corrected to the two conventions above.

## Credits

Internal read-only inputs are prior-wave exact product-Gaussian Gram/weighted-coherence audits, seam-convention enumeration, transport/fibre-margin reports, and the Wilson non-lift/signed-tag analyses. All code and calculations here are pure Python 3 standard library exact arithmetic. No external material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
