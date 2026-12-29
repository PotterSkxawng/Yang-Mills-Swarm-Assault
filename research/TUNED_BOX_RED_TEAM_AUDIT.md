# Hostile audit of the certified tuned-box constant table: exact floor-sharpened energy-shell majorants, corrected link and gauge-invariant multiplicities, and beta=1 class-envelope constants

## Summary

An independent pure-rational audit harness (exact `fractions.Fraction` arithmetic only; deterministic; no file reads; 116 checks, 0 failures, 13 corruption controls) verifies the finite constant layer supporting the tuned-box/principal-box transfer program and finds one genuine sharpness defect in the general energy-shell majorant theorem plus two minor display slips. All statements are finite-box, abstract positive-transfer, relaxed-class, or representation-theoretic; actual 4D SU(2) Wilson tuned/principal-box transfer remains open.

## 1. Floor defect in the general energy-shell majorant sharpness

In the energy-shell formulation (`G(u) = #{j>=1: 0<u_j<=u}`, integer-valued, nondecreasing, right-continuous, `G(0)=0`), the majorant inequality

`M_eff <= m_1 + s_N * integral_0^inf e^{-s_N u} H(u) du` for `G <= H`

is sound. The claimed sharpness for arbitrary real-valued nondecreasing right-continuous `H` is false as written: because `G` is integer-valued, `G <= H` is equivalent to `G <= floor(H)`, and the exact supremum is

`m_1 + s_N * integral_0^inf e^{-s_N u} floor(H(u)) du`

(attained by `G = floor(H)` when finite; `+infinity` otherwise). The floor correction costs at most `1` in `M_eff` relative to the printed `H`-integral.

Explicit counterexample: `H(u) = u/(2(1+u))` satisfies `H(0)=0` and `0<H(u)<1/2` for `u>0`, so every admissible `G<=H` vanishes and `M_eff=m_1`; yet for `s_N=1`, `integral_0^inf e^{-u}H(u) du >= e^{-1}/8 > 0.045`, contradicting the claimed sharpness at `epsilon=0.01`. For `H_2(u)=u/2`, `s=1`, the `H`-integral is `1/2` while the exact floor-sharp supremum is `1/(e^2-1)<0.16` (gap `>0.34`).

Soundness and conditional closure theorems using only the majorant direction are unaffected. Sharpness for integer-valued `H` survives; the atomic sharpness constructions for polynomial majorants with `C=0` or integer `C` and exponential majorants with `C=0` or integer `C` are direct constructions and survive. Non-integer additive constants in the polynomial/exponential majorants require the same floor correction.

## 2. Corrected single-link multiplicity `(n+1)^2` in `S_T`

With link label `n=2j` (spin `n/2`, link representation dimension `n+1`, `c_n(beta)=2 I_{n+1}(beta)/beta`, `r_n=I_{n+1}(beta)/I_1(beta)`), the single-link Peter-Weyl multiplicity is `(n+1)^2`, not `(2n+1)^2`. Hence `S_T = sum_{n>=0}(n+1)^2 r_n^T`. Certified outward rational brackets at `beta=1`:

- `S_1 in [2.404881925, 2.404881926]` (old `4.423925318` is a strictly larger loose upper bound);
- `S_2 in [1.245000694, 1.245000695]` (old `1.558870650`);
- `S_3 in [1.055974999, 1.055975000]` (old `1.126231900`).

Consequently `A_2 = e^{-12}(S_2^3-1) in [5.71279250e-6, 5.71279252e-6]` (old `1.713115e-5`) and `A_3 = e^{-18}(S_3^3-1) in [2.70332110e-9, 2.70332112e-9]` (old `6.526208e-9`); `A_1/delta ≈ 262.104`. Because the corrected `S_T` is smaller, the inherited upper bounds survive and the `T>=2` relaxed-class kill only strengthens. The low-sector polynomial `Q_1 = 1+3r_1+6r_1^2+5r_1^3` is unaffected: `r_1 in (0.24019,0.24020)`, `e^{-6}(Q_1-1)=2.815928987762e-3`, ratio `23.06668` to `delta`, and the lower bound `X_1 >= log(1+x) > 23.035611 c` (the quoted `23.0357 c` in one earlier summary is a display rounding slip).

## 3. Exact gauge-invariant `1,3,6,5` table (15 states) and beta=1 class envelope

In the doubled-label convention `n=2j` the SU(2) tensor coupling steps by 2. Exact dimensions of the gauge-invariant subspace of `End(V_{a/2}) (x) End(V_{b/2}) (x) End(V_{c/2})` are `m(a,b,c)=sum_k (N^k_{abc})^2`; for `n_i<=1`: `m(0,0,0)=1`, `m(1,0,0)=1` (3 permutations -> 3 states), `m(1,1,0)=2` (3 permutations -> 6 states), `m(1,1,1)=5`, total **15 states**. The step-1 integer-spin rule gives `1,3,9,15` (28 states) and is inconsistent with the seed weights; it is rejected as a corruption. Further certified values: `m(2,1,0)=2, m(2,1,1)=6, m(2,2,0)=3, m(2,2,2)=15`. The fixed-slice block dimensions `(110):2`, `(111):5` are correct and require no patch.

With `Z_GI(beta,T)=sum_{a,b,c>=0} m(a,b,c)(r_a r_b r_c)^T`, the relaxed two-sided class minimum on the one-site slice is `min_{mI<=K<=MI} X_T = log(1+e^{-6T}(Z_GI-1))`. Certified at `beta=1` using exact rational Taylor enclosures for the Bessel functions and a full-space factorial tail bound:

- `T=1`: `e^{-6}(Z_GI-1)/delta in [29.99706103, 29.99706110] > 1`, so the class infimum is `> c`;
- `T=2`: ratio `in [0.0100609331, 0.0100609332] < 1`, class infimum `< c`;
- `T=3`: ratio `in [5.35575277e-6, 5.35575278e-6] < 1`, class infimum `< c`.

The qualitative conclusion (class infimum above `c` at `T=1`, below `c` at `T>=2`) is certified; the old `(2n+1)^2` and 28-state envelopes are rejected.

## 4. Other certified constants and corruption controls

The harness also certifies: `c=1/8192`; `delta=e^c-1` to width `<1e-60`; `a_*=log(1/delta)=9.01085231150215730609...` to width `<1e-30`; exact rational discrete Stieltjes/shell-duality summation by parts on test spectra and the equivalence `theta_T <= delta <=> q_T-log M_eff >= a_*`; the abstract obstruction sequence at `M=32,40,48,64` (`theta_M=1.478933e-5, 9.301217e-7, 5.837547e-8, 2.292205e-10 < delta`, margins `2.1108, 4.8771, 7.6455, 13.1855` over `a_*`, `u_64 in (0.0156,0.0157)`, `R_64=2^32` violating sample Weyl profiles); independent bisection certification of the fixed-slice windows `T=1` on `[1/5000,8/5]` (21 leaves) and `T=2` on `[1/30,12/25]` (20 leaves) with endpoint ratios `1.2274, 1.1764, 408.6794` and `1.1441, 1.1254, 5.7810` to `c`; the one-site `T>=3` and `L>=2,T>=3` no-go constants `0.85153292, 0.52826461, 0.00438004, 0.10895133` times `delta` and `e^{-230}<delta`; and exact attainment of the two-sided class extremum by `K_*=mI+(M-m)P_0` on rational spectra. Thirteen corruption controls reject lowered `delta`, out-of-window endpoints, scaled obstruction spectra, the `(2n+1)^2` table, the step-1 `1,3,9,15` table, retracted envelopes, and stale/retracted constants.

## Scope

`PROVED / CERTIFIED`: exact finite representation algebra, exact rational/outward-interval constant brackets, abstract positive-transfer and relaxed two-sided class statements, exact fixed-slice arithmetic. `OPEN`: actual 4D SU(2) Wilson tuned/principal-box transfer criterion `X_N(s)<=1/8192` along the moving principal/post-asymptotic-freedom sequence, the unscaled principal-box Floquet/transfer lemma, thermodynamic/continuum limits, Smith `E`, and the mass gap. Fixed-slice and relaxed-class results are not moving-box theorems. A pure Python 3 standard-library checker reproduces every assertion (`116 PASS / 0 FAIL`, exit 0).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
