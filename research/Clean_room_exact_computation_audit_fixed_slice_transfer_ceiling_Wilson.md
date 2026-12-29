# Clean-room exact computation audit: fixed-slice transfer ceiling, Wilson-specific Fourier-band bound, and weighted-coherence constants

## Summary card

- **Purpose.** Independently re-derive from printed definitions the strongest exact-rational, outward-interval, and spectral computations landed for the first-wave Wilson transfer/coherence campaigns, using exact `Fraction` arithmetic and no imports from the original scripts.
- **Result 1 - fixed-slice beta=1 interval certificate (reproduced, one printed-constant erratum).** On the fixed spatial `(1,1,1)` slice at `beta=1`, the clean-room audit reproduces the degree-6 Chebyshev-Bessel envelope tail `0.000548070599279...`, state expectations `E_000 in [0.176173221662287, 0.177269362860846]` and `E_100 in [0.252448107853446, 0.253544249052004]`, sector bounds `U=(6.279606331929, 2.039730949434, 3.412511284389, 2.017847896698)`, trace lower bound `L_lo=12.643831475282`, eigenvalue upper bound `U_hi=6.279606331929`, ratio `L_lo/U_hi=2.013475177734298`, and
  `X(1) > 0.699862173313987 = 5733.270924 c > 0.699 > c`, with `c=1/8192`.
  **Erratum:** the original report's integrator-card constants line prints `c_3 = 2 I_4(1) = 0.005823...`; exact recomputation gives `2 I_4(1)=0.005474240442...`. This is a printed-constant typo only: the certificate script evaluates exact Bessel intervals and all load-bearing outputs above are unchanged.
- **Result 2 - Wilson-specific Fourier-band tail bound (reproduced).** Independent interval Bessel/exp/square-root arithmetic reproduces `B_8^W <= 7.2314526877e-5 < delta = e^{1/8192}-1 >= 1.22077763384e-4` at `beta=1`, while the old two-sided-class bound at `N=8` gives `U_C>=3.192980e-4>=delta` and norm-only sharp bound `3.200914e-4>=delta`. Every row of the `beta=1` table `N=1..12`, all nine canonical-grid first cutoffs `N_BW=4,6,7,8,10,11,13,16,19` (old cutoffs `5,6,8,9,10,12,15,17,20`), first-beat values `4,4,4,5,6,7,8,10,11`, and `L=10..14` truncation stability pass with no discrepancy. The sufficient cutoff at `beta=1` is certified at `8` instead of `9`.
- **Result 3 - leading-order weighted-coherence constants and cube-touch erratum (confirmed).** Clean-room exact arithmetic reproduces `R_coh^(1)(g_P)=n'(7n'^2+8)/(5n'+8)` with values `120/7, 780/19, 76, 3540/29, 3048/17, 520` at `n'=4,6,8,10,12,20`. Independent brute-force anchor enumeration confirms the BASE positive-direction link-base touch count `N_touch=n'^2(n'+1)(n'+3)` (`60,216,560,1200,2268` at `n'=2..6`), while the 8-vertex count is `n'^2(n'+2)^2` (`64,225,576,1225,2304`); the difference is exactly `n'^2`. The corrected leading-order weighted coefficients are
  `L(g_P;beta_W)=beta_W^2 (5n'+8)/[16n'(n'+1)(n'+3)]+O(beta_W^3)`,
  `W(g_P;beta_W)=beta_W^2 (7n'^2+8)/[16n'^2(n'+1)(n'+3)]+O(beta_W^3)`,
  with table `L/beta^2=1/80, 19/3024, 1/264, 29/11440, 17/9360` and `W/beta^2=3/224, 65/9072, 19/4224, 177/57200, 127/56160` at `n'=4,6,8,10,12`, and `sup W/beta^2=3/224` at `n'=4`. Leading limits `7/5, 5/16, 7/16` are unchanged. The earlier vertex-touch `n'^2(n'+2)^2` finite-size values are superseded. Dense reflection-positive Gaussian limits `W/n'^2 -> 675/69184` and `L -> 345/33856=15/1472` are reproduced.
- **Scope.** All audited statements retain their landed finite-slice, leading-order one-trial, or non-Wilson model-class scope. No actual 4D SU(2) Wilson moving-box, all-order, continuum, or mass-gap claim is made or upgraded; those remain open.
- **Reproducibility.** Exact rational arithmetic and rational interval endpoints, pure Python 3 standard library, deterministic. Companion script `research/w51_certified_computation_audit.py` and log `research/w51_certified_computation_audit.log` reproduce all checks; an independent sphere-polynomial recomputation verifies the exact moments `S'^0..S'^6`.
- **One-line summary.** A clean-room exact-rational audit reproduces the fixed-slice beta=1 transfer ceiling, the Wilson-specific Fourier-band cutoff table, and the corrected leading-order weighted-coherence constants, flagging one non-load-bearing printed Bessel-constant typo and confirming the corrected cube-touch count.

---

## 1. Audit method

The audit re-implements each computation from the mathematical definitions in a single pure-standard-library script:

- exact rational interval helpers (`Fraction` endpoints) for positive-series Bessel `I_n`, exponential series, rational square roots, and atanh logarithm;
- an independent Chebyshev polynomial recurrence for `e^{-2s}` on `[0,3]` mapped to `x=(2s-3)/3`;
- an independent sphere-polynomial engine for moments `E[S'^k]`, `k=0..6`, using the sphere moment formula
  `E[x_1^{2p_1}...x_4^{2p_4}] = prod_i (2p_i-1)!! / (2^P (P+1)!)`;
- an independent brute-force anchor enumeration for cube-touch counts;
- an independent triple grouping for the Fourier-band tail sum with geometric tail majorant.

Floating point is used only to print decimals; no certificate assertion depends on a float.

## 2. Fixed-slice interval certificate

For the spatial `(1,1,1)` slice at `beta=1`, `c_n(beta)=2 I_{n+1}(beta)/beta`. Recomputing `I_n(3)` by positive series and `T_n((2s-3)/3)` by recurrence gives the degree-6 tail `2 e^{-3} I_7(3) (16/13)=0.000548070599279...` and an envelope that contains `e^{-2s}` at `s=0,1,3`. Using independently recomputed moments:
```
m000 = (1, 9/8, 25/16, 1895/768, 5453/1280, 16107/2048, 2194473/143360)
m100 = (1, 7/8, 95/96, 1007/768, 14917/7680, 6413/2048, 442341/81920)
```
the expectation intervals are `E_000 in [0.176173221662287, 0.177269362860846]` and `E_100 in [0.252448107853446, 0.253544249052004]`.

Sector bounds:
```
mu_000 = 1.137757549615   U_000 = 6.279606331929
mu_100 = 0.273282222703   U_100 = 2.039730949434
mu_110 = 0.065640674739   U_110 = 3.412511284389
mu_111 = 0.008104609090   U_111 = 2.017847896698
```
Thus `L_lo=12.643831475282`, `U_hi=6.279606331929`, `L_lo/U_hi=2.013475177734298`, and `X(1)>0.699862173313987=5733.270924c`. The certificate clears `e^c U_hi` by margin `6.363458543`, and `X(1)>0.699>c`.

**Printed-constant erratum.** The card lists `c_3 = 2 I_4(1) = 0.005823...`; the exact value is `0.005474240442...`. The exact-arithmetic script uses `c_3` from the Bessel series, so the sector bound and all outputs above are unaffected. The printed `9`-digit expectation display also rounds inner endpoints to nearest; use the full-precision outward endpoints above.

## 3. Fourier-band tail bound

With `beta_k=(k+1)^2 c_k(beta)`, `b=sqrt(c_{N+1} c_0^2)`, `r_*(k,N)=max(0,N+1-2 max(k1+k2,k1+k3,k2+k3))`, and geometric majorant on triples with any `k_i>12`, the audit reproduces:
- `B_8^W <= 7.2314526877e-5 < delta >= 1.22077763384e-4`;
- `U_C(1,8) >= 3.192980e-4 >= delta`, `sharp(1,8) >= 3.200914e-4 >= delta`;
- `sharp(1,9) <= 6.817870e-5 < delta`, confirming the old cutoff `9`;
- beta=1 rows `N=1..12` match the published table; `B_N^W<U_C` holds for `N=5..12`;
- canonical grid first certified cutoffs `N_BW=4,6,7,8,10,11,13,16,19` at `beta=1/4,1/2,3/4,1,5/4,3/2,2,5/2,3`, first-beat `4,4,4,5,6,7,8,10,11`;
- `L=10,11,12,13,14` all certify `beta=1,N=8`.

No erratum found.

## 4. Leading-order weighted-coherence constants

Exact sums `N_1=n'^2(7n'^2+8)/16`, `S_1=n'(5n'+8)/16` give `R_coh^(1)=N_1/S_1=n'(7n'^2+8)/(5n'+8)` and the table `120/7, 780/19, 76, 3540/29, 3048/17, 520`.

For the touch count, `g_P` has 7 distinct positive-direction fine-link bases. Brute-force cube-anchor enumeration gives BASE counts `60,216,560,1200,2268` (`n'=2..6`) matching `n'^2(n'+1)(n'+3)`; counting all 8 vertices gives `64,225,576,1225,2304` matching `n'^2(n'+2)^2`, with difference exactly `n'^2`. The corrected weighted coefficients are therefore:
```
L(g_P;beta_W) = beta_W^2 (5n'+8)/[16 n'(n'+1)(n'+3)] + O(beta_W^3)
W(g_P;beta_W) = beta_W^2 (7n'^2+8)/[16 n'^2(n'+1)(n'+3)] + O(beta_W^3)
```
with table:
| `n'` | `L/beta_W^2` | `W/beta_W^2` |
|---:|---:|---:|
| 4 | `1/80` | `3/224` |
| 6 | `19/3024` | `65/9072` |
| 8 | `1/264` | `19/4224` |
| 10 | `29/11440` | `177/57200` |
| 12 | `17/9360` | `127/56160` |

The maximum `W/beta_W^2` over even `n'>=4` is `3/224` at `n'=4`; limits `R/n'^2 -> 7/5`, `n'^2 L/beta_W^2 -> 5/16`, `n'^2 W/beta_W^2 -> 7/16` are unchanged. The dense-RP Gaussian tower limits `W/n'^2 -> 675/69184` and `L -> 345/33856 = 15/1472` also reproduce exactly in the non-Wilson model class.

## 5. Scope guard

All positive results audited here are exact finite-slice, exact finite-algebra, leading-order one-trial, or non-Wilson model-class statements. In particular the fixed-slice `beta=1` ceiling and the Fourier-band bound do not prove the moving principal-box criterion, and leading-order weighted coherence does not prove an all-order actual-Wilson weighted bound. No actual 4D SU(2) Wilson continuum or mass-gap statement is claimed; those remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
