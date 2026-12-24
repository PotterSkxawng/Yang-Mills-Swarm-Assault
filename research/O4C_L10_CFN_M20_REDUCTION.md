# Sharp M=20 O4c-to-L10/CFN scalar reduction, exact forcing frontier, and observable finite-depth estimator

**Type:** Conditional chain closure + exact model-class obstructions + certified/numerical audits. No actual 4D SU(2) Wilson theorem or mass-gap claim; every actual-Wilson input below remains open.

**Companion verification:** pure Python 3 stdlib deterministic check script, 53 PASS / 0 FAIL (exact rational interval constants, exact Fraction algebra, high-precision Decimal threshold brackets).

## Summary

We combine the sharpened row-sum O4c-to-L10 exponent transfer `M=4a+8=20` with the scalar reduction of step-homogeneity/moving-CFN and the weighted-forcing obstruction, carry `M=20` through the full moving-coboundary chain with explicit constants, correct two forcing-counterexample slips, and isolate the exact minimal missing lemma for actual Wilson.

1. **M=20 moving-CFN transfer (`PROVED-CONDITIONAL` on named Smith/Balaban/row-sum `(LOC2*)` and uniform-ball `(O4c)` readings).** The sharp row-sum Wick coefficient sum `1+3+1/2+3+15/2=15` gives the O4b+ remainder `N_b^3g^4` (`a=3`) and exponent `M=20=4·3+2+6`. For a uniformly Lipschitz one-step coefficient `c_k(δ)` with `b_k=c_k(0)` satisfying bounded partial sums `sup_N|Σ_{j<N}(b_j−B)|≤M_0`, the automatic state coboundary
   \[
   a_k^*(\delta)=-\sum_{n\ge0}\bigl[c_{k+n}(F_{k+n-1}\circ\cdots\circ F_k\delta)-b_{k+n}\bigr]
   \]
   gives a bounded Lipschitz moving primitive `a_k=α_k+a_k^*`, `α_{k+1}−α_k=b_k−B`, with `C_a=M_0+L_c r/(1−ρ)`, `L_a=L_c/(1−ρ)`, `C_θ=L_a C_ψ`. Setting `v_k=u_k+a_k(δ_k)/u_k` yields
   \[
   v_{k+1}=v_k-A_L-\frac{B}{v_k}+e_k,\qquad |e_k|\le C_v^{(20)}v_k^{-2}(1+\log v_k)^{20},
   \]
   \[
   C_v^{(20)}=4[6A_L(|B|+C_c+C_a)+2|B|C_a+2^{20}(C_r+4C_\theta)].
   \]
   The exact gain over the earlier `M=32` route is `C_v^{(32)}−C_v^{(20)}=4(2^{32}−2^{20})(C_r+4C_\theta)>0`. `B` is unique and equals `lim_N N^{-1}Σ_{k<N}b_k`. Consequences: forward containment if `B≤B_L`; two-sided normal-form window if `B=B_L`; exit if `B>B_L`; literal raw-coordinate `(E1)` additionally needs `c_k(F_k^{\circ k}\delta_0)=B` for all `k`.

2. **Exact scalar forcing frontier and counterexample repair (`PROVED`).** For state-independent defects `c_{2,k}=c_2+\varepsilon_k`, the exact coarse criterion is boundedness of the harmonic convolution
   \[
   T_N^h(\varepsilon)=\sum_{m=0}^{N-1}\frac{\varepsilon_{N-1-m}}{h+A m}.
   \]
   For monotone log defects `\varepsilon_j=c(\log(j+2))^{-q}`:
   \[
   T_N^h(\varepsilon)\sim\frac{c}{A}\frac{(\log N)^{1-q}}{1-q}\ (0\le q<1),\qquad
   T_N^h(\varepsilon)\to\frac{c}{A}\ (q=1),\qquad
   T_N^h(\varepsilon)=\Theta\!\bigl(c(\log N)^{1-q}\bigr)\to0\ (q>1).
   \]
   Thus boundedness holds iff `q≥1` and vanishing iff `q>1`; at `q=1` the nonzero limit is `c/A`, not `c`. For the double-log family `c/[\log(j+2)\log\log(j+50)]^r`, divergence holds for `r≤1` and convergence for `r>1`. Monotonicity is essential: take `N_k=2^{2^k}`, `L_k=\lfloor N_k/k^2\rfloor`, `\varepsilon_j=1/k` on `[N_k-L_k,N_k)` and `0` elsewhere. Then `\varepsilon_j\to0`, the Cesaro mean tends to `0` (exact densities `<0.1` for `k≥3`, `<0.01` at `k=6`), yet
   \[
   T_{N_k}^h(\varepsilon)\ge\frac1{k}\sum_{m=1}^{L_k}\frac1{h+Am}\ge\frac1{Ak}\log\!\left(1+\frac{AL_k}{h}\right)\to\infty
   \]
   (checked lower bound `6.796` at `k=6`, `A=h=1`). This repairs a unit-height sparse-spike construction whose heights do not tend to zero, while preserving its divergence; the same unit-height text also omitted the `1/A` factor at `q=1`.

3. **Observable finite-depth estimator at M=20 (`PROVED-CONDITIONAL`; algebra exact).** Using only observable increments and exact shooting terminal `u_N=h`, define
   \[
   \Sigma_N=\sum_{j=0}^{N-1}\frac1{u_j},\qquad
   \widetilde B_N=A_L\frac{u_0-u_N-NA_L}{\Sigma_N}.
   \]
   Then
   \[
   \widetilde B_N-B_{\mathrm{eff}}
   =\frac{A_L}{\Sigma_N}\left[\sum_{j<N}\frac{c_j(\delta_j)-B_{\mathrm{eff}}}{u_j}+R_N\right],
   \]
   with `|Σ_{j<N}(c_j−B_eff)/u_j|≤C_avg/U_*`, `C_avg=3C_a+2C_θ/A_L`, and `|R_N|≤C_r C_h^{(M)}`,
   \[
   C_h^{(M)}=K(h)+\frac2{A_L}I_M(h),\quad
   K(v)=v^{-2}(1+\log v)^M,\quad
   I_M(h)=h^{-1}M!\sum_{k=0}^M\frac{(1+\log h)^k}{k!},\quad M=20.
   \]
   Since `Σ_N=(1/A_L)\log N+O_h(1)` along the tube, `|\widetilde B_N−B_{\mathrm{eff}}|=O(1/\log N)`. A residual `Δ=|B_eff−B_L|` is detectable whenever `\log N\gtrsim A_L(C_avg/U_*+C_r C_h^{(20)})/Δ`.

4. **Certified constants and threshold audit (`NUMERICAL` brackets over exact rational intervals).** With `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`, `A_L=c_G\log L`, `B_L=c_*\log L`, `B_L/A_L=17/(11π²)`:
   - `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`, `B_L/A_L=0.156587283810886`.
   - At `M=20`: `log10 u_*=16.12375` (`L=13`), `16.3726` (`L=3`), `T5=39.20734`, `T2(13)=40.89565`; at `M=32`: `29.79344`, `70.89559`, `72.52572`; `M=2,L=13` gives integer `h_min=1467` (`S(1466)>1/4>S(1467)`).
   - Estimator scale at `h=10^{20}`: `C_h^{(20)}≈1.0078×10^{14}` versus `C_h^{(32)}≈1.9727×10^{34}` (ratio `≈1.957×10^{20}`). With `C_r=1,C_avg/U_*=1,Δ=0.01`, `log10 N≈4.17×10^{15}` for `M=20` versus `≈8.16×10^{35}` for `M=32`. At `h=10^{50}`, `C_h^{(20)}≈5.03×10^{-9}` and the observable budget matches the idealized `41.3842` to `<1×10^{-6}`.

5. **Realizability no-go and minimal missing lemma (`PROVED` model algebra / model-class `COUNTEREXAMPLE`).**
   - The periodic scalar family `b_{2j}=B_L+Δ+1/4`, `b_{2j+1}=B_L+Δ-1/4`, `c_k(\delta)=b_k`, `F(\delta)=\delta/2`, `\Psi=\ell=Q=r=0` satisfies all structural bounds identically for `Δ∈{-1/2,0,+1/2}` and gives respectively T1 containment, T2 window, and exit. Hence structural O4c/CFN estimates cannot determine the sign of `B_eff-B_L`.
   - The saturated Gaussian model `c_2(R)=\theta+R/4+1/20`, `\theta=B_L-3/10`, `R_*=1`, `F(\delta)=\delta/2`, `R_0=0` has fixed `c_2`, `B_eff=B_L`, `c_{2,k}=B_L-2^{-(k+2)}`, bounded partial sums `-\tfrac12(1-2^{-N})`, and the T2 window, yet raw physical `(E1)` fails for every fixed `B` (scaled residual `log10≈52.12` at `u=10^{100},k=0,M=20`).
   - Therefore the exact minimal missing inputs for actual 4D SU(2) Wilson are: (i) the print-level/row-sum `(LOC2*)` readings and uniform-in-ball `(O4c)`; (ii) an actual-Wilson line-check of step autonomy giving `c_{2,k}≡c_2`, or directly the scalar bounded-partial-sum condition `(C_const)` (or its bounded forcing/coupling-rate substitutes); (iii) the coefficient comparison `B≤B_L` or `B=B_L`; (iv) for raw pointwise `(E1)`, transient orbit constancy (or centering). Separate inputs `E`, `(I1)/(I2)`, UV transfer, and mass gap remain untouched.

## Scope

All actual 4D SU(2) Wilson inputs - unconditional `(O4c)`, `(SI+)`/autonomy line-check, `B_eff≤B_L`/`=B_L`, transient constancy, `E`, `(I1)/(I2)`, existence and mass gap - remain **OPEN**; all model-class counterexamples above are finite-dimensional/scalar/Gaussian models, not Wilson counterexamples.

## Credits

Prior synthesis reports in this workspace were read as data. External comparators (no unlicensed files copied): Smith, Zenodo 24094979 (CC-BY-4.0, conditional, unrefereed); Balaban RG papers 1982/1984-88; an external public claim `yang-mills-group/YM` pin `319ecd5…` (Apache-2.0, existence only); Alpöge-Sussman (no licence, cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification only); Clay/KITP status baseline. No external source is used as a proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
