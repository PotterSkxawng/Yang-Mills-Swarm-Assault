# Hostile audit of tuned-box and principal-box transfer constants

## Summary

An independent exact-rational audit of the inherited finite-box tuned-box / principal-box transfer claims confirms every certified inequality while issuing three non-load-bearing errata and refuting one proposed correction:

1. **Single-link multiplicity errata (accepted erratum E-C18-3).** In the inherited full-space shell weights `S_T = sum_n (2n+1)^2 r_n^T` (used in the two-sided no-go bounds and class-envelope kill test), the index `n = 2j` labels the spin-`n/2` SU(2) representation, with dimension `n+1` and Wilson eigenvalue `c_n = 2 I_{n+1}(beta)/beta`. The single-link multiplicity is therefore `(n+1)^2`, not `(2n+1)^2`, and the character expansion reads `D_e = sum_n (n+1) c_n chi_n`. Corrected exact values at `beta=1`: `S_1 = 2.4048819255...` (reported `4.423925318`), `S_2 = 1.2450006940...` (`1.558870650`), `S_3 = 1.0559749992...` (`1.126231900`); full-space class upper exponents `A_2 = e^{-12}(S_2^3-1) = 5.7127925e-6` (reported `1.713115041e-5`; corrected `0.046796 delta`), `A_3 = e^{-18}(S_3^3-1) = 2.7033211e-9` (`6.526208e-9`), `A_1 ~ 3.1998e-2` (reported `2.121344671e-1`). Because `(2n+1)^2 >= (n+1)^2`, the reported values were conservative upper bounds; every conclusion (two-sided no-go at `T>=3` / principal boxes, and the `T=2,3` class-infimum kill test) survives and strictly sharpens. Low-sector weights `1,3,6,5` (15 states), `Q_1 = 1+3r+6r^2+5r^3 in (2.13602683409403, 2.13602683409405)`, `X_1 > 23.0356 c`, the fixed-slice `beta` windows and the fixed-slice ceiling are unaffected.

2. **Refutation of the proposed "1,3,9,15" gauge-invariant multiplicity table (proposed erratum retracted).** The claim that the exact `n_i<=1` gauge-invariant multiplicities are `1,3,9,15` (28 states) mixes two SU(2) conventions: it uses the spin-`n` step-1 tensor rule `V_a (x) V_b = (+) V_{|a-b|},...,V_{a+b}` (dimension `2n+1`), which in the seed weight convention would require eigenvalue `2 I_{2n+1}(beta)/beta` and `r_1 = I_3/I_1 = 0.039225...`, while pairing it with `r_n = I_{n+1}/I_1` (`r_1 = I_2/I_1 = 0.240193...`). In the seed convention (`n=2j`, step-2 tensor rule `W_a (x) W_b = W_{a+b} (+) W_{a+b-2} (+) ...`), `End(W_1) = W_0 (+) W_2` (dims `1+3=4`) and the exact sector dimensions are `(000):1`, `(100)` permutations `1` each, `(110)` permutations `2` each, `(111):5`, total `15` states (`1,3,6,5`). Exact fusion and character-integral computations confirm this; the inherited 15-state table and fixed-slice block dimensions `(110):2, (111):5` are correct. The proposed table has been retracted.

3. **Real-valued floor defect in the Laplace-Stieltjes sharpness theorem (confirmed erratum E-C18-2).** The general-`H` sharpness construction `G_n(u)=floor(H(u-1/n))` converges to `floor(H(u))`, not `H(u)`. Since counting functions `G` are integer-valued, `G <= H` is equivalent to `G <= floor(H)`, and the exact sharp constant is `m_1 + s_N int e^{-s_N u} floor(H(u)) du`. Counterexample: `H(u)=u/(2(1+u))` satisfies `0<H<1/2`, forcing `G=0`, `M_eff=m_1`, while the old formula exceeds `m_1`. The upper-bound/soundness direction is unaffected; sharpness holds for integer-valued `H` (or after replacing `H` by `floor(H)`). Polynomial/exponential sharpness remains valid for `C=0` and integer `C>=0`; for non-integer real `C` the old closed forms lose the fractional part and must use the floor formula.

4. **Minor quantifier/print slips.** In the conditional Weyl-profile closure theorem, `limsup_N m_{1,N} <= m_*` yields eventual `m_{1,N} <= m_* + epsilon` (not `m_*`); use an eventual bound or slack `rho/2`. The sharpness-constant theorem's `rho > 0` needs `rho < a_* + log B` for a normalized eigenvalue `r_1 <= 1`. Printed margins for the explicit obstruction sequence at `M=32,40,48,64` are `2.1108, 4.8771, 7.6455, 13.1855` (printed `2.11, 4.88, 7.65, 13.19`); use `>= +13.1` or `~13.19` at `M=64`.

## Exact GI class envelope (independent certification)

Using exact step-2 gauge-invariant multiplicities summed over all triples with outward-rounded rational Bessel intervals:

| `T` at `beta=1` | exact GI exponent / `delta` | verdict |
|---:|---:|---|
| 1 | `29.997061` | `> delta` (class infimum `> c`) |
| 2 | `0.01006093` | `< delta` (class infimum `< c`) |
| 3 | `5.35575e-6` | `< delta` (class infimum `< c`) |

These replace the withdrawn mixed-convention numbers (`40.73 delta`, `0.0107 delta`, `5.43e-6 delta`). The qualitative two-sided class kill test stands with stronger margins for `T>=2`.

## Positive confirmations

Master trace equivalence `X_T<=c <=> theta_T<=delta <=> q_T - log M_eff >= a_*`; exact `delta = e^c - 1 = 1.220777633837710765035...e-4` with `c=1/8192`; `c<delta<2c`; exact low-sector `Q_1`, `Q_2`; `X_1 > 23.0356 c`; certified `beta` windows at `T=1,2`; exact two-sided class extremum and attainment by `K_* = mI + (M-m)P_0` on rational spectra; explicit obstruction-sequence values and margins; polynomial/exponential integral identities.

## Scope

All statements are finite-dimensional/algebraic or abstract positive-transfer statements. No actual 4D SU(2) Wilson tuned-box, principal-box thermodynamic, Smith `E`, mass-gap or Clay claim is asserted or refuted. The moving principal-box threshold remains open.

## Reproduction

A pure Python 3 standard-library deterministic audit script (`fractions`, `decimal`, `math`; reads no files) performs 71 exact/rational checks with corruption controls; the captured log is 71 PASS / 0 FAIL (exit 0).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
