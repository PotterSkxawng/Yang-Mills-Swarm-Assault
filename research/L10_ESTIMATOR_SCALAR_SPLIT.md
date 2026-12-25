# Corrected observable estimator, forcing-frontier constant, and coarse-vs-CFN scalar residual split for the M=20 O4c-to-L10 chain

**Type:** Exact algebra/difference-equation corrections, conditional-chain audit, and stated model-class witnesses. No actual 4D SU(2) Wilson theorem or mass-gap claim; every actual-Wilson input below remains open.

**Companion verification:** pure Python 3 stdlib deterministic check script, 44 PASS / 0 FAIL (exact rational interval constants, exact `Fraction` algebra, high-precision `Decimal` budgets and numerical displays).

## Summary

Building on the M=20 row-sum O4c-to-L10/CFN scalar reduction, we patch the observable finite-depth estimator, correct the monotone log-forcing frontier, clarify the saturated-model constant, and separate the exact residual for the fixed-`B` moving-CFN normal form from the strictly weaker residual needed for coarse containment/window conclusions.

1. **Corrected observable finite-depth estimator (exact algebra; conditional on the named M=20 input package).** With `Σ_N=Σ_{j<N}1/u_j` and increments `u_j−u_{j+1}=A_L+c_j(δ_j)/u_j+r_j`, the observable estimator without any prefactor,
   \[
   \hat B_N=\frac{u_0-u_N-NA_L}{\Sigma_N},
   \]
   obeys the exact identity
   \[
   \hat B_N-B_{\mathrm{eff}}=\frac{1}{\Sigma_N}\Bigl[\sum_{j<N}\frac{c_j(\delta_j)-B_{\mathrm{eff}}}{u_j}+R_N\Bigr],
   \]
   and bound
   \[
   |\hat B_N-B_{\mathrm{eff}}|\le\frac{C_{\mathrm{avg}}/U_*+C_rC_h^{(20)}}{\Sigma_N},
   \quad
   C_h^{(M)}=K(h)+\frac{2}{A_L}I_M(h),\quad K(v)=v^{-2}(1+\log v)^M,\quad
   I_M(h)=h^{-1}M!\sum_{k=0}^M\frac{(1+\log h)^k}{k!}.
   \]
   Since `Σ_N=(1/A_L)\log N+O_h(1)`, the rate is `O(1/log N)` and a residual `Δ=|B_eff−B_L|` is detectable whenever `\log N\ge A_L(C_{\mathrm{avg}}/U_*+C_rC_h^{(20)})/\Delta+O_h(1)`. An earlier printed definition multiplying the numerator by `A_L` converges to `A_L B_eff`, not `B_eff`; an exact rational counterexample gives corrected `1/2` versus printed `1/4` with the printed zero error bound violated. At `h=10^{20}`, `C_h^{(20)}=1.007788×10^{14}`, `C_h^{(32)}=1.972743×10^{34}` (ratio `1.9575×10^{20}`), and with `C_avg/U_*=C_r=1`, `Δ=0.01`, the detection-depth budgets are `log10 N=4.1707×10^{15}` (`M=20`) versus `8.1640×10^{35}` (`M=32`), against ideal `41.3842216`.

2. **Monotone log-forcing frontier corrected.** For `T_N^h(\varepsilon)=Σ_{m=0}^{N−1}\varepsilon_{N−1−m}/(h+Am)` and `\varepsilon_j=c(\log(j+2))^{-q}`:
   \[
   T_N^h(\varepsilon)\sim\frac{c}{A}(\log N)^{1-q}\quad(0\le q<1),\qquad
   T_N^h(\varepsilon)\to\frac{c}{A}\quad(q=1),\qquad
   T_N^h(\varepsilon)=\Theta\bigl(c(\log N)^{1-q}\bigr)\to0\quad(q>1).
   \]
   There is no `1/(1−q)` factor for `0<q<1`; an earlier frontier carried that spurious factor (and an earlier version omitted `1/A`). Boundedness iff `q≥1`, vanishing iff `q>1`, the `q=1` limit `c/A`, the repaired sparse-spike counterexample (`height=1/k`), and all numerical thresholds are unchanged. At `q=1/2`, `A=2,h=1`, exact/numerical evaluation gives `T_N=1.716,1.858,1.998` at `N=10^3,10^4,10^5`, with `A T_N/\sqrt{\log N}=1.306,1.224,1.178→1`, not `2`.

3. **Saturated Gaussian model constant clarified.** For stationary `c_k≡c_2`, `c_k(0)=c_2(R_*)=B_eff`, so the bounded-partial-sum condition holds with `M_0=0`; the value `1/2` belongs to the transient orbit sequence `c_k(F^k\delta_0)-B_L`, whose partial sums are `-\tfrac12(1-2^{-N})`. The saturated model still proves that raw-coordinate pointwise `(E1)` needs an independent transient clause.

4. **Exact coarse-vs-CFN residual split.** In the uniformly Lipschitz scalar class (tolerance uniform in `u`), a bounded moving primitive exists for some `B` iff `sup_N|Σ_{j<N}(c_j(0)-B)|<\infty`; this is exact for a fixed-`B` moving-CFN normal form. For coarse containment/window conclusions under a state-independent defect `\varepsilon_k`, the exact criterion is boundedness of `T_N^h(\varepsilon)`, which is strictly weaker: `\varepsilon_k=1/(k+2)` has divergent partial sums (no bounded moving primitive for any `B`) yet `T_N^h(\varepsilon)\to0` with explicit `O(\log N/N)` bound, so the coarse window survives; `\varepsilon_k=1/\sqrt{\log(j+2)}` has `T_N^h\to\infty` and fails. The refined missing package for actual Wilson is therefore: the named O4c row-sum package; either step-autonomy or the actual bounded-accumulated-forcing/harmonic-convolution condition (coarse), or `(C_const)` for the moving-CFN normal form; plus the independent coefficient comparison `B≤B_L` or `B=B_L`; plus transient orbit constancy only for literal raw-coordinate `(E1)`.

## Scope

All actual 4D SU(2) Wilson inputs - unconditional `(O4c)`, autonomy/`(SI+)`, `(C_const)` or bounded accumulated forcing, `B_eff≤B_L`/`=B_L`, transient constancy, `E`, `(I1)/(I2)`, existence, and mass gap - remain **OPEN**. Model-class and scalar witnesses are not Wilson counterexamples. Companion reports in the workspace were read as data; external credits unchanged (Smith Zenodo 24094979 CC-BY-4.0, Balaban RG papers, an external public claim `yang-mills-group/YM` pin `319ecd5…` Apache-2.0 existence only, Alpöge-Sussman cite-only, Shoal verification only). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
