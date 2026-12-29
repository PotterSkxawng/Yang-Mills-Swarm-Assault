# M=20 master-transfer closure, corrected observable finite-depth estimator, and sharp scalar frontiers for the O4c/L10/CFN chain

**Type:** Conditional chain closure at the sourced row-sum exponent `M=20`; exact algebra/model-class theorems and errata; all actual 4D SU(2) Wilson inputs remain open. No existence, mass-gap, or Clay claim is made.

**Companion verification:** pure Python 3 stdlib deterministic check script, **48 PASS / 0 FAIL** (exact rational interval constants, exact `Fraction` algebra and orbits, rational-bound threshold witness).

## Summary

We combine the row-sum `M=20` O4c-to-L10/CFN reduction with the master multi-scale moving-CFN theorem, repair the threshold-unimodality gap at `M=20`, correct the observable finite-depth estimator (removing a misplaced `A_L` prefactor and repairing its consumer propagation), prove logarithmic-rate sharpness for the corrected estimator, separate the exact/tolerance/weighted scalar frontiers, and state the corrected minimal missing lemma for actual 4D SU(2) Wilson.

1. **M=20 master transfer (`PROVED-CONDITIONAL` on named Smith/Balaban readings, row-sum `(LOC2*)`, and uniform-in-ball `(O4c)`).** The row-sum Wick coefficient sum `1+3+1/2+3+15/2=15` gives `O4b+` remainder `N_b^3g^4` (`a=3`) and exponent `M(a)=4a+2+6=4a+8`, so `M(3)=20` (canonical) and `M(6)=32` (fallback). On a tube `u_k≥U_*`, `δ_k=R_k−R_*^G∈B_r`, with bounded leading primitive `α_k` (`α_{k+1}−α_k=η_k`), scalar forcing primitive `σ_k` (`σ_{k+1}−σ_k=ε_k`), bounded moving coboundary `a_k` with tolerance `|θ_k|≤C_θ u_k^{-1}(1+\log u_k)^{20}`, and pathwise-bounded signed state-dependent forcing `S_{k+1}=S_k−\tildeε_k(δ_k)/u_k`, set
   \[
   w_k=u_k+\alpha_k+\frac{a_k(\delta_k)+\sigma_k}{u_k}-S_k,\qquad
   \Delta=E+C_a+F,\quad D=C_a+C_c+F,
   \]
   \[
   K=A_L+2E+\frac{C_c+2F}{U_*}+2F_w+C_rU_*^{-2}(1+\log U_*)^{20},
   \]
   \[
   C_w=\frac{16}{9}\Big[2DK+4|B_1|(K+\Delta)+(1+\log(4/3))^{20}(C_r+2C_\theta)\Big]+2|B_1|F_w.
   \]
   Under the repaired threshold
   \[
   U_*\ge\max\{1,e^{9},4E,4(C_a+F),4\Delta,4(\Delta+F_w),4F_w,3A_L,2K\}
   \]
   (or `Φ(U_*)=sup_{u≥U_*}u^{-2}(1+\log u)^{20}` in place of `U_*^{-2}(1+\log U_*)^{20}`) and margin `2E+(C_c+2F)/U_*+2F_w+C_rU_*^{-2}(1+\log U_*)^{20}≤A_L/2`, one obtains `β_{k+1}∈[A_L/2,K]`, `w_k≥u_k/2`, and
   \[
   w_{k+1}=w_k-A_L-\frac{B_1}{w_k}+e^w_k,\qquad |e^w_k|\le C_w\,w_k^{-2}(1+\log w_k)^{20}.
   \]
   `B_1` is unique on depth-uniform exact-shooting tubes. Consequences: forward containment if `B_1≤B_L`; two-sided normal-form window if `B_1=B_L`; exit if `B_1>B_L`. Literal physical `(E1)` requires additionally both the raw leading lock `b_k=A_L` and the orbitwise transient `c_k(F_k\cdots F_1δ_0)=B_L` for all `k≥0` (or centered `δ_0=0` with `c_2(R_*^G)=B_L`).

2. **Exact M=20 threshold-repair witness.** With `M=20`, `A=1`, `U_*=4`, `C_r=11/10^9`, `u_0=16`, `r_0=-3` and all other constants zero, exact rational bounds `\log4<7/5`, `\log16>5/2` give `C_r f(4)<0.02764<1/2`, `2K<4`, and `C_r f(16)>3.269>3=|r_0|`, so every old threshold/margin inequality holds; yet `β_1=-2<1/2` and `|u_0-u_1|=2>K<1.028`. Adding `U_*≥e^9≈8103` (or using `Φ`) repairs the theorem.

3. **Corrected observable finite-depth estimator (`PROVED-CONDITIONAL`; algebra exact).** Define `Σ_N=Σ_{j<N}1/u_j` and **without any `A_L` prefactor**
   \[
   \hat B_N^{\mathrm{obs}}=\frac{u_0-u_N-N A_L}{\Sigma_N}.
   \]
   Then
   \[
   \hat B_N^{\mathrm{obs}}-B_1=\frac{\alpha_N-S_N+\sum_{j<N}\varepsilon_j/u_j+\sum_{j<N}(c_j(\delta_j)-B_1)/u_j+R_N}{\Sigma_N},
   \]
   with `|R_N|≤C_r C_h^{(20)}`, `C_h^{(M)}=K(h)+(2/A_L)I_M(h)`, `K(v)=v^{-2}(1+\log v)^M`, `I_M(h)=h^{-1}M!\sum_{k=0}^M(1+\log h)^k/k!`, and
   \[
   |\hat B_N^{\mathrm{obs}}-B_1|\le\frac{E+F_w+(2F+C_{\mathrm{avg}}^{\mathrm{corr}})/U_*+C_r C_h^{(20)}}{\Sigma_N},
   \]
   \[
   C_{\mathrm{avg}}^{\mathrm{corr}}=3C_a+C_\theta\Big(\frac{2}{A_L}+\frac{1}{U_*}\Big)P_M(1+\log U_*),\qquad
   P_M(t)=\sum_{k=0}^M\frac{M!}{k!}t^k.
   \]
   In the stationary/moving case (`E=F=F_w=0`) the error is `O(1/(U_*\log N))`; using summation by parts directly gives the sharper terminal-`h` numerator bound `2C_a/h+C_\theta C_h^{(20)}`. A residual `Δ=|B_1-B_L|` is detectable at depth `\log N\gtrsim [E+F_w+(2F+C_{\mathrm{avg}}^{\mathrm{corr}})/U_*+C_r C_h^{(20)}]/\Delta`.

4. **Erratum: misplaced `A_L` estimator.** The earlier observable and idealized estimators printed with an outer factor `A_L`-`A_L(u_0-u_N-NA_L)/Σ_N` or `A_L(Σ c/u)/(Σ1/u)`-tend to `A_L B_1`, not `B_1`, and carry bias `(A_L-1)B_1`. An exact rational counterexample (`A_L=B_1=1/2`, constant `c≡B_1`, `u_{k+1}=u_k-A_L-B_1/u_k`, `u_0=4`, `N=5`) gives printed value `1/4` versus correct `1/2`, with printed error bound `0` versus actual error `1/4`. The same prefactor also propagated into a downstream consumer table even though its own errata row states the corrected idealized formula; consumers must use `\hat B_N^{\mathrm{obs}}` and `C_{\mathrm{avg}}^{\mathrm{corr}}` above.

5. **Sharpness of the logarithmic rate (model class).** For stationary alternating scalar feedback `c_k(δ)=B+\eta(-1)^k`, `F(δ)=λδ`, `Ψ=r=0`, exact-shooting histories with terminal `h` satisfy, for all large `N,h`,
   \[
   |\hat B_N^{\mathrm{obs}}-B|\ge c\,C_a/(h\log N),\qquad c=1/16\ \text{works},
   \]
   so the `O(1/(U_*\log N))` rate cannot be improved uniformly to `o(1/\log N)`. (This is a model-class statement, not a Wilson lower bound.)

6. **Frontier and consumer corrections at M=20.** For scalar defects with tolerance `t_k=C_\theta u_k^{-1}(1+\log u_k)^M`, the exact moving-coboundary condition `(E)` (bounded partial sums), tolerance condition `(T)`, and weighted summability `(W)` satisfy `(E)⊊(T)⊊(W)`. On positive power-log defects along a linear tail at `M=20`: `(E)` holds iff `α>1` or `(α=1,β<-1)`; `(T)` iff `α>1` or `(α=1,β≤20)`; `(W)` iff `α>0` or `(α=0,β<-1)`. Thus `M=20` (not `M=32`) is the sourced currency, and the tolerance scalar condition is `(T)`, not bounded partial sums. For signed harmonic forcing `T_N^h(ε)=Σ_{m=0}^{N-1}ε_{N-1-m}/(h+Am)`, the Abel class and termwise-absolute class are incomparable strict subclasses of bounded `T_N^h`; `ε_k=(-1)^k+1/(k+2)` has `|T_N|≤2` while both its partial sums and its termwise absolute weighted sum diverge. On a nonlinear orbit, bounded actual forcing `sup_N|S_N|<∞` is the exact master-theorem criterion; bounded `T_N^h` is a sufficient comparison criterion for nonnegative/Abel/termwise-absolute classes. Fixed-Banach-norm contraction cannot be weakened to per-step spectral radius `<1` (period-2 alternating Jordan shears in `R^2` give `(C_const)` with `M_0=0`, invariant tube, and no bounded moving primitive).

7. **Minimal missing lemma for actual 4D SU(2) Wilson.** The constructive chain closes conditionally on: (C1) print-level Smith/Balaban readings `(B1)-(B3)(d)`, `(B5′)`, `(F1-lin)`, `(CH2)`, `(W),(H),(A),(TL)`, row-sum `(LOC2*)`, uniform-in-`R` ball `(O4c)`/norm embedding, and the two-loop one-step expansion at canonical `M=20` (printed Smith text gives only one-loop `b_j` and `O(g^2\log^{20}(1/g))`, not `c_{2,k}` or autonomy); (C2) the bounded leading primitive/raw lock; (C3) fixed-Banach-norm tail contraction with `O(1/u_k)` generation; (C4) scalar heterogeneity at one of the exact/tolerance/weighted/autonomy levels (weakest coarse sufficient condition: signed state-dependent weighted forcing, strictly weaker than bounded coboundary by the non-Dini separator); (C5) the coefficient comparison `B_1≤B_L`, `=B_L`, or `>B_L` (the sign is independent of structural bounds; periodic models with identical constants realize all three); and (C6) for literal physical `(E1)` both raw leading lock `b_k=A_L` and orbitwise transient `c_k(F_k\cdots F_1δ_0)=B_L`. Independent inputs `E`, `(I1)/(I2)`, UV/OS transfer, mass gap, and existence are untouched and remain `OPEN`.

## Scope

Every actual 4D SU(2) Wilson input-unconditional `(O4c)/(LOC2*)`, the two-loop expansion and `c_{2,k}`, fixed-norm contraction, scalar heterogeneity/forcing, coefficient matching `B_1≤B_L`/`=B_L`, raw lock, orbitwise transient, `E`, `(I1)/(I2)`, UV/OS transfer, existence, and mass gap-remains **OPEN**. All model-class counterexamples (periodic, alternating, saturated block/Gaussian, non-Dini, Jordan-shear, scalar) are abstract finite-dimensional or scalar models, never 4D SU(2) Wilson counterexamples. Numerical threshold constants are proof-envelope constants, not dynamical Wilson bounds.

## Credits

Internal synthesis reports were read as data; external inputs are inherited context only and no unlicensed material was copied. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979 (CC-BY-4.0; unrefereed; conditional); Balaban RG papers 1982/1984-88; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit or mass gap); Alpöge-Sussman (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification only); da Silva Jr Zenodo 25508176 (MIT); lower-dimensional comparators as recorded in the prior corpus (cite-only/CC-BY-4.0/Apache-2.0).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
