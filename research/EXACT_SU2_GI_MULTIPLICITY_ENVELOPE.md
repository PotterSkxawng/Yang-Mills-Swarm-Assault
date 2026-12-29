# Exact SU(2) Weyl-integral multiplicities, gauge-invariant class envelope at beta = 1, and corrected full-space link multiplicities

## Summary

On the one-site spatial `(1,1,1)` torus of the 4D SU(2) Wilson transfer operator (`T=D^{1/2}KD^{1/2}`), let `n=2j` be the link representation label (`V_n` has dimension `n+1`, `c_n(beta)=2 I_{n+1}(beta)/beta`, `r_n=I_{n+1}(beta)/I_1(beta)`). Exact rational/outward-interval computation and the exact SU(2) Weyl character integral give the following results.

1. **Exact gauge-invariant multiplicities (15 states, not 28).** For a triple of link labels `(a,b,c)`, the gauge-invariant subspace of `End(V_a) (x) End(V_b) (x) End(V_c)` has dimension
   `m(a,b,c) = (2/pi) int_0^pi sin^2(theta) chi_a(theta)^2 chi_b(theta)^2 chi_c(theta)^2 dtheta = sum_k (N^k_{abc})^2`,
   where `chi_n(theta)=sin((n+1)theta)/sin(theta)` and the SU(2) Clebsch-Gordan rule is the step-2 rule `V_a (x) V_b = V_{|a-b|} (+) V_{|a-b|+2} (+) ... (+) V_{a+b}`. The exact Weyl integral agrees with the step-2 sum for all `0<=a,b,c<=4`; in particular `m(1,1,0)=2`, `m(1,1,1)=5`. Aggregated over the `n_i<=1` sectors gives ranks `(000):1`, `(100):3`, `(110):6`, `(111):5`, total **15 states**. A step-1 tensor rule wrongly gives `m(1,1,0)=3`, `m(1,1,1)=15` (28 states); it is rejected by the Weyl integral and is not used. Consequently the fixed-slice block dimensions `(110):2`, `(111):5` used in the beta=1 Wilson slice certificate are correct.

2. **Exact gauge-invariant two-sided class envelope at beta=1.** For the relaxed two-sided class `mI<=K<=MI` with `m=e^{-3 beta}`, `M=e^{3 beta}` on the one-site slice (`P=3`), the exact class minimum is `min_K X_T = log(1 + e^{-6T}(Z_GI(1,T)-1))` where `Z_GI(1,T) = sum_{a,b,c>=0} m(a,b,c) (r_a r_b r_c)^T` and `X_T = log Tr R^T - log lambda_max(R)^T`. Certified outward rational intervals with a proved factorial/Bessel tail bound give:
   - `T=1`: `e^{-6}(Z_GI-1)/delta in [29.997060.., 29.997061..]` and class infimum `> 29.8 c` (in fact `[29.889438c, ...] > c`);
   - `T=2`: ratio `in [0.010060932.., 0.010060933..]`, class infimum `<= 1.22821622e-6 = 0.0100615 c < c`;
   - `T=3`: ratio `in [5.3557527e-6, 5.3557528e-6]`, class infimum `<= 6.53818319e-10 = 5.35608e-6 c < c`.

3. **Corrected full-space link multiplicity and low-sector check.** The full Peter-Weyl link multiplicity for label `n` is `(n+1)^2`, not `(2n+1)^2`; hence `S_T = sum_{n>=0} (n+1)^2 r_n^T`. Certified intervals at beta=1 are `S_1 in [2.404881925,2.404881926]`, `S_2 in [1.245000694,1.245000694]`, `S_3 in [1.055974999,1.055974999]`. The previously tabulated `(2n+1)^2` sums (`4.423925318`, `1.558870650`, `1.126231900`) are strictly larger loose upper bounds; the corrected `A_2=e^{-12}(S_2^3-1)≈5.712793e-6` and `A_3≈2.703321e-9`, so the T>=2 class-envelope kill only strengthens. The low-sector subset `Q=1+3r+6r^2+5r^3` satisfies `Q < Z_GI` and `e^{-6}(Q-1)/delta in [23.066682,23.066682]`.

4. **Robustness of the fixed-slice beta=1 ceiling.** Exact outward-interval recomputation gives `U_000=6.279606365` (conservative), exact 15-state block bounds `U_110=3.412511284`, `U_111=2.017847897`, and even hypothetical 28-state trace bounds `U_110=5.085946589`, `U_111=6.037334472`, all strictly below `U_000`. The neutral `(000)` sector therefore dominates `lambda_max(T)` and the fixed-slice certificate `X(1)>0.699862173 = 5733.27 c > c` stands without any dimension patch.

## Scope and labels

- `PROVED / CERTIFIED` (exact finite representation algebra and exact rational/outward-interval arithmetic): Weyl-integral multiplicities, exact gauge-invariant class-envelope intervals at beta=1 for `T=1,2,3`, corrected full-space `S_T` intervals, and fixed-slice block-bound robustness.
- `OPEN`: the actual 4D SU(2) Wilson moving principal-box/tuned-box transfer criterion `X_N(s)<=1/8192` along a principal/post-asymptotic-freedom sequence, the unscaled principal-box Floquet/transfer lemma, thermodynamic/continuum limits, Smith `E`, and the mass gap. No finite-slice, relaxed-class, or abstract result is presented as an actual-Wilson moving-box proof or counterexample.

## Reproducibility

A pure Python 3 standard-library checker (exact `fractions.Fraction`, 180-bit outward dyadic intervals, deterministic, no file reads, no third-party packages) certifies the Weyl-integral multiplicities, Bessel enclosures, factorial tail bounds, class-envelope intervals, corrected `S_T`, and block bounds, with corruption controls (rejecting the step-1 28-state table, the `(2n+1)^2` multiplicity convention, a +5% perturbed Bessel value, a 1%-inflated threshold, and fail-open truncation). It exits 0 iff all assertions pass: **34 PASS / 0 FAIL**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
