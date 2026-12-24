# Cross-Report Constant Registry, Conflict Flags, and Certified Corrections

## Summary

A registry of 45 headline constants across 40 current-wave reports was compiled with source lines, scope, cross-report comparisons, and independent checks. Seven stale or conflicting values were identified and corrected; the shared exact series, dilation, Q8 character-norm, support-count, and one-plaquette constants reproduce across reports. All statements are finite algebra, formal series, or model-class/testbed results; actual four-dimensional SU(2) Wilson existence, mass gap, continuum, and Clay targets remain open.

## Certified corrections and conflict flags

1. **O4c finite-torus rate `kappa_V^(2)`.** Four incompatible values appear: `(1/2)min(k0,d0/8)` (equal to `min(k0/2,d0/16)`), `min(k0/2,3d0/32)`, `min(k0/2,d0/8)`, and `min(k0/2,3d0/16)`. The consumer-safe weakest value is `(1/2)min(k0,d0/8)`; at `k0=d0=1` the values are strictly ordered `1/16 < 3/32 < 1/8 < 3/16`. The reported sample `3/16` is unsupported for consumers.

2. **Product-Haar gauge-invariant count.** The old `(1+1/n')^2` is superseded by the exact count `n'^2+2n'`, giving the upper bound `lambda <= 1+2/n'` (`3/2` at `n'=4`) against `25/16=(1+1/n')^2`; equality to the true minimum remains open. The six-link loop is `1+3/n'+1/n'^2` and the eight-link boundary is `1+4/n'+3/n'^2`.

3. **Layered phase-selection bound.** The `m^4` per-cube bound is false: an exact rational witness gives `E[(P_x phi)^2]=1/10 > 1/16=m^4` at `M=4, n=2, m=1/2`. The corrected per-mode ceiling is `m^2` (`1/4` at `m=1/2`). The strengthened `(n',15/16)` hypothesis is withdrawn; the separator with budget `1` survives with constant `9/64 * L0/n0` at `m=1/2`. Any scout report still listing `m^4=1/16` and `varpi=15/16` as current constants is stale.

4. **Quantitative E cutoff.** The one-sided hypothesis `D_inf(ell0) < 2/137` is insufficient: the exact family `log Z_r(S) == -1/15` has `D_N == -1`, `rho == 0`, all `(R_p)` with `C_p=0`, and `D_inf=-1<2/137`, yet `|D_N|=1>2/137`. The corrected statement uses `|D_inf(ell0)| < 2/137`, `eps=2/137-|D_inf|`, and `K0 >= (1/gamma) log_L(C_p^D ell0^p / eps)`. The sharp two-box error ceiling is `eps <= (2/137)/17 = 2/2329`.

5. **Spin-network series and Borel jet.** The old boundary-support expansion omits even-spin faces with nonvanishing mod-2 boundary; all old coefficients from `beta^10` onward and old cost-16/18 jet values are superseded. The corrected cost-16 jet is `(Q0,Q1,Q2)=(-10,477,264,-457,158,936,-4,768,567,617)` with `(G0,G1)=(342,938,-8,234,652)`. Adding the known missing monomials to the old cost-18 support gives corrected-partial `(Q0,Q1,Q2)=(-34,139,920,-1,628,460,408,-18,677,772,597)` and `(G0,G1)=(1,000,234,-25,981,644)`; the full cost-18 even-spin sector remains open. Corrected `beta^10..beta^16` coefficients are `1153/2211840`, `-185797/849346560`, `1692667/11890851840`, `51396613/11415217766400`. The two `beta^18` values `-3,455,397,773/136,982,613,196,800` (cost<=16 only) and `-8,580,682,517/547,930,452,787,200` (cost<=18 corrected partial) are distinct truncations; their difference is the old area-18 leading contribution `41081/4294967296 = A18/2^18`.

6. **Weighted-coherence 4-star and perpendicular values.** Correcting the omitted cross-sum Gram terms changes the `n'=4` four-star values from `R_w=1,048,591/1,572,608=0.666784730`, `R_coh=1,048,591/16,399=63.942374535` to `R_w=1,044,495/1,572,608=0.664180139`, `R_coh=1,044,495/16,399=63.692603208`. The perpendicular values change from `R_w=131/316=0.414556962` to `99/316=0.313291139`, with corrected `R_coh=1584/35=45.257142857`.

7. **Symbol and model separations.** The symbol `C_v` denotes distinct single-scale (`478/675` at the rational test point vs inherited `317/100`), multi-scale, and weighted variants; each claim must state its variant and hypotheses. The one-plaquette convolution gap `g(x)=1-I_2(2x)/I_1(2x)` is distinct from the single-link Gibbs resampling gap `1`; `g(1)=0.566872573278`. Old `k_*=55`, `h_min=417`, and block-map `2^{-k}`, `2/h`, `1/4` are superseded by `k_*=0`, `h_min=1467`, `2^{1-k}`, `4/h`, `1`; the fixed-theta Gaussian orbit `2^{-(k+2)}`, `1/2`, `1/(2h)` and period-2 minimax `1/4` are different models.

## Confirmed shared constants

Independent exact and 80-digit decimal recomputations confirm: `c_G=11/(3*pi^2)=0.3715110066885718...`, `c_*=17/(3*pi^4)=0.0581738994432112...`, `gamma_2=51/121`, `B_L/A_L=17/(11*pi^2)=0.156587283811...`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`, `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`; dilation constants `1/(16-2^p)=1/15,1/14,1/12,1/8` and `16+2^p=17,18,20,24,32`; `2/137`, `1/8192`, `1/16781312`, `1/33562624`, `C_* s_*=3416/3425`, `C_new=426149/6250`, `q_new=426149/428125`; Q8 constants `C_Q8(1)=7/4`, `c*=4/7`, mean-zero sharp `3/2`, tightened certificate `a=1, theta_*=1/4, eps=1/11`; 23 Wick pairings, 463 monomials, `N_chain` ratios; `P_78` coefficients summing to 532,956; cube support count `6n'^2(n'+1)^2`; and all ten one-plaquette convolution gap values to 12 decimals.

## Scope and reproduction

All constants above concern finite algebra, formal power series, abstract difference equations, or model-class testbeds; none is a four-dimensional SU(2) Wilson proof. The check script `checks.py` is pure Python standard library (`fractions.Fraction`, 80-digit `decimal.Decimal` with independent Machin pi, atanh log, and Bessel series), deterministic, reads no files, and prints a pass/fail summary with a nonzero exit on failure. Detailed registry and errata files accompany this report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
