# Independent red-team audit of the fixed-slice beta=1 Wilson transfer-trace ceilings and truncation/tail bounds

## Summary

On the fixed spatial `(1,1,1)` four-torus at `beta = 1`, the actual 4D SU(2) Wilson transfer operator `T = D^{1/2} K D^{1/2}` (`K = omega([U,V]) omega([V,W]) omega([W,U])`, `omega(g) = exp(beta cos theta_g)`, `D = diag(prod_i c_{n_i})`, `c_n = 2 I_{n+1}(beta)/beta`) satisfies the certified trace-defect bounds

- `X(1) := log Tr T - log lambda_max(T) > 0.219015881060... = 1794.178097... / 8192`,
- `X(1) > 0.699862173313... = 5733.270923... / 8192`,

the second being a sharpening of the first. Both are unconditional exact rational interval certificates, valid for the untruncated operator on the fixed slice. An independent clean-room audit with separate arithmetic (60-digit directed-rounding Decimal intervals, a fresh exact quaternion/sphere-moment engine, and an independent uniform-grid certificate of the exponential envelope) reproduces every exact endpoint, moment, Gram rank and bound to at least 17 significant digits. The audit also confirms the exact symmetry-block reduction, exact `beta=1` sector/block tail constants, the conditional all-time truncation certificate `T_cert(1)=10` on the stored truncated spectrum, and a Wilson-specific Fourier band-shift tail bound giving `B_8^W <= 7.231452688e-5 < e^{1/8192}-1`.

All results are finite-slice statements at pinned `beta = 1`. They do not address the moving principal box `(2T)^3 x T` as `T -> infinity`, weak-coupling tuning, thermodynamic/continuum limits, or any mass-gap implication; those remain open.

## 1. Fixed-slice ceiling audit

The operator is positive self-adjoint trace class. Writing `K = e^{3 beta} exp(-2 beta S')` with `S' = |u x v|^2 + |v x w|^2 + |w x u|^2 in [0,3]` (quaternion vector parts of `U,V,W`), exact rational integration over `(S^3)^3` gives the moments of `S'` in the trivial state and the single-wrap `(100)` state up to degree 6:

- `m000 = [1, 9/8, 25/16, 1895/768, 5453/1280, 16107/2048, 2194473/143360]`,
- `m100 = [1, 7/8, 95/96, 1007/768, 14917/7680, 6413/2048, 442341/81920]`.

The 15-dimensional `n_i <= 1` gauge-invariant space splits by center parity into blocks of dimensions `1, 1, 2, 5` with first-moment values `<S'> = 9/8; 7/8; (2/3, 10/9); (1/2, 5/6, 5/6, 5/6, 5/3)`.

For the first ceiling, a degree-4 rational polynomial `POLY` with uniform error `0.016` on `[0,3]` (independently certified on 1200 uniform subintervals by the mean-value theorem with interval derivative bounds; certified error range inside `[-0.0145, 0.0129]`) gives `Tr T >= L_lo = 11.836057684379...`. The compression bound `lambda_max(T) <= (lambda_B + ||E|| + sqrt((lambda_B-||E||)^2+4||C||^2))/2`, with parity-block trace bounds `lambda_B <= 5.565284045...`, `||C|| <= 5.744704198...`, `||E|| <= 1.137757550...`, gives `lambda_max(T) <= U_hi = 9.508011196684...`, hence `X(1) > 0.219015881060...`.

For the sharpened ceiling, the positive PSD-index compression bound `lambda_k(T) <= lambda_k(P T P) + ||Q T Q||` (valid also at `k=0`, by `T = A+C`, the nonzero-spectrum identity for `T^{1/2}PT^{1/2}` and `PTP`, and Weyl's inequality) removes the cross-term `||C||`. Sectorwise omitted-block bounds are `mu_000 = 1.137757550`, `mu_100 = 0.273282223`, `mu_110 = 0.065640675`, `mu_111 = 0.008104609`, giving `U_hi = 6.279606331929...`. A degree-6 Chebyshev-Bessel expansion of `e^{-2s}` on `[0,3]` with tail `2 e^{-3} I_7(3) * 16/13 = 0.000548070599...` gives `E_000[e^{-2S'}] in [0.176173221662..., 0.177269362861...]`, `E_100[e^{-2S'}] in [0.252448107853..., 0.253544249052...]`, trace lower bound `L_lo = 12.643831475282...`, and `X(1) > log(L_lo/U_hi) = 0.699862173314...`.

Display-only errata identified in the audited reports: several decimals were rounded to nearest rather than outward - e.g. an upper bound printed as `6.279606331` should be `6.279606332`; outward 9-decimal expectation intervals are `[0.176173221, 0.177269363]` and `[0.252448107, 0.253544250]`; one product display printed `9.509171813` where the true value is `9.509171913`. The exact rational/interval endpoints in the underlying certificates are correct and no claim changes.

## 2. Symmetry blocks, exact tails and conditional truncation certificate

Independent character-trace enumeration reproduces exact block dimensions for cutoffs `N=1..5`: totals `15, 99, 421, 1359, 3633`; at `N=4` center sectors `(285, 3x192, 3x134, 96)` split into 10 real-symmetric blocks of sizes `64, 37, 92, 21, 15, 30, 100, 92, 76, 58` with `21,842` distinct parameters versus `924,120` full (`42.31x` reduction; `N=1..5` parameters `10, 180, 2282, 21842, 148603`).

Exact Bessel/exponential enclosures at `beta=1, nmax=4` give sector tail constants `mu_e = 8.207721668e-5, 1.154193158e-3, 2.772299527e-4, 6.658889472e-5` and `delta_e = 3.139998436e-4, 1.572353425e-3, 1.426337740e-3, 1.321461616e-3` for sectors `(000), (100), (110), (111)`. All ten block-resolved tail bounds reproduce; standard-representation block values are full isotypic traces (twice the per-copy block trace), and block tails sum to sector tails.

Using the stored truncated `beta=1, nmax=4` spectrum (1359 eigenvalues, padded `+/-1e-10` relative), the PSD-index `theta_T` bound gives `theta_9^up = 1.8632808675e-4 > delta = 1.2207776338e-4 > theta_10^up = 6.3509335319e-5` (47.98% margin), so `T_cert(1) = 10 = T_min(1)`. The stored spectrum itself gives `theta_9 = 1.852484e-4 > delta > theta_10 = 6.310056e-5`. Stability at padding `1e-8` and `1e-12` and corruption controls hold. This remains conditional on the stored double-precision spectrum: exact interval enclosures of the 10 symmetry-reduced blocks are still open.

## 3. Wilson-specific Fourier-band tail bound

Using the exact character expansion `omega(g) = sum_{k>=0} (k+1) c_k chi_k(g)`, `chi_k([U,V])` lies in Peter-Weyl blocks `a in {0,2,...,2k}` in each variable, so the `(k1,k2,k3)` term of `K` shifts link labels by `A_U = 2(k1+k3)`, `A_V = 2(k1+k2)`, `A_W = 2(k2+k3)`. Splitting `T - P_N T P_N` into diagonal `Y` (`||Y|| <= e^{3 beta} b^2`, `b = sqrt(c_{N+1} c_0^2)`) and off-diagonal `X` (`||PT_k Q|| <= b c_0 sqrt(c_{r_*}) prod(k_a+1)`, `r_* = max(0, N+1-2M_k)`) yields an explicit bound `B_N^W(beta)`. An independent grouped triple-sum evaluation with a rigorous triple tail majorant reproduces the published table:

- at `beta=1`: `B_7^W = 5.807397e-4 > delta > B_8^W = 7.231452688e-5`, `B_12^W = 8.940520e-9`, while `U_C(1,8) = 3.192980275e-4` and `delta_8^sharp = 3.200914374e-4`; `B_N^W < U_C` for `N=5..12`;
- the first cutoffs with bound `< delta` on the grid `beta = 1/4, 1/2, 3/4, 1, 5/4, 3/2, 2, 5/2, 3` are `N_BW = 4, 6, 7, 8, 10, 11, 13, 16, 19`, below the range-only cutoffs `5, 6, 8, 9, 10, 12, 15, 17, 20`.

Table decimals are nearest-rendered rather than strictly outward; the load-bearing inequalities `B_8^W <= 7.231452688e-5 < delta`, `U_C(1,8) >= 3.192980275e-4`, and `delta_8^sharp >= 3.200914e-4` were checked against exact interval endpoints and hold. The bound is an operator-norm truncation budget, not a direct proof of `X_N(s) <= 1/8192` and not a moving-box result.

## 4. Reproduction

All checks are implemented in pure Python 3 standard library (`fractions.Fraction` plus directed-rounding `decimal.Decimal` intervals) in the accompanying author check script; the 27-check audit log is deterministic and exits 0 only when all checks pass. The only stored input read is the truncated `beta=1, nmax=4` spectrum used for the explicitly conditional `T_cert(1)=10` replication.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
