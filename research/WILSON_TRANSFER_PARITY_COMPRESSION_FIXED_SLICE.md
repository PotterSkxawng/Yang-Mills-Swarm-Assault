# Wilson-specific parity-sector compression on the fixed `(1,1,1)` `beta=1` slice: `X_T > 1/8192` for `T=3,4,5,6,7`

## Summary

On the actual untruncated four-dimensional SU(2) Wilson transfer operator `T_D = D^{1/2} K D^{1/2}` of the fixed spatial one-site torus `(1,1,1)` at inverse coupling `beta=1`, we prove
`X_T := log Tr(T_D^T) - T log lambda_max(T_D) > 1/8192` for `T=3,4,5,6,7`, with certified lower bounds `522.9c, 149.9c, 42.25c, 11.86c, 3.32c` (`c=1/8192`). This extends the actual-Wilson fixed-slice ceilings beyond `T=2` and decisively beats the two-sided-range class bound, which is `< c` for all `T>=3`. The result is a finite fixed-slice theorem only: it does **not** prove or refute Smith's one-sided continuum seed `E^+` (`D_N <= 2/137` eventually at one admissible box along exact shooting), nor any moving-principal-box, continuum, mass-gap, or Clay statement.

## 1. Setting and statement lock

Let `SU(2)` be in the fundamental representation, `D` the Link representation-diagonal operator with single-link eigenvalues `c_n(beta) = 2 I_{n+1}(beta)/beta`, and `K` multiplication by `prod_p omega(U_p)` over the three spatial plaquettes of the one-site torus, `omega(g)=exp(beta cos theta_g)`. Let `T_D = D^{1/2} K D^{1/2}` and `lambda_0 >= lambda_1 >= ... >= 0` its eigenvalues. At `beta=1`, `K = e^3 e^{-2S'}` where `S'` is the quartic commutator defect `sum_{i<j} (1-(q_i·q_j)^2)` in unit-quaternion coordinates `q_j` of the three link variables.

The shortest-chain target `E_WILSON` is Smith's one-sided seed `E^+`: there exist an admissible physical side `ell_0` and `K>=1` such that `D_N(h;ell_0) := 16 log Z_N(ell_0) - log Z_N(2 ell_0) <= 2/137` for all `N>=K` along the exact-shooting coupling `beta_N(h)`. It is not the same object as the tuned-box criterion `X_T <= c`. The two-sided-range bound on `X_T` is `log(1+e^{-2 beta P T} sum_{i>=1}(d_i/d_0)^T)` (`P=3L^3`), and it is `< c` for all `T>=3` on `(1,1,1)`; that leaves open whether an actual-Wilson-specific input can still force `X_T > c` at `T>=3`.

## 2. Parity decomposition and four-state compression

For `j=1,2,3`, let `P_j` send `U_j -> -U_j`. Every plaquette commutator is invariant under this sign flip, so `K` commutes with each `P_j`; on the spin-`n/2` representation component of `L^2(SU(2))`, `P_j` acts by `(-1)^n`, while `D_j` is scalar `c_n`, so `D`, `D^{1/2}`, and `T_D` also commute with `P_j`. Hence `T_D` is block-diagonal in the `Z_2^3` joint parity sectors.

Consider the four gauge-invariant functions
`|000> = 1`, `|100_j> = chi_1(U_j)` (`j=1,2,3`), where `chi_1(U)=tr_fund(U)=2 cos theta_U` is the spin-`1/2` character. Schur orthogonality gives `<000|100_j>=0`, `<100_i|100_j>=delta_{ij}`, and each has norm 1. They occupy four distinct parity sectors `(000),(100),(010),(001)`, so the compression of `T_D` to `V=span{|000>,|100_1>,|100_2>,|100_3>}` is diagonal. Its entries are exact:

```
<000|T_D|000>       = c_0^3  e^3 E_000[e^{-2S'}],
<100_j|T_D|100_j>   = c_1 c_0^2 e^3 E_100[e^{-2S'}],
```

where `E_000` is normalized Haar expectation on `SU(2)^3` and `E_100` is expectation weighted by `|chi_1(U_1)|^2`. By Courant-Fischer, `lambda_0 >= lambda_1 >= lambda_2 >= lambda_3 >= min(t000, t100)`.

Using exact rational moments and a degree-6 Chebyshev-Bessel envelope, certified outward-rounded intervals are

```
E_000[e^{-2S'}] in [0.176173222, 0.177269363],
E_100[e^{-2S'}] in [0.252448108, 0.253544249],
t000 >= 5.110054273685,    t100 >= alpha := 1.758811885305.
```

The PSD-index compression bound on the same fixed slice gives `lambda_max(T_D) <= U_hi = 6.279606331929`. Therefore, for every integer `T>=1`,

```
X_T >= log(1 + 3 (alpha/U_hi)^T),     alpha/U_hi = 0.280083144124...
```

With exact rational log bounds (`c=1/8192`), this yields:

| `T` | certified lower bound on `X_T` | ratio to `c` |
|---:|---:|---:|
| 3 | `0.063833288691` | `522.9 c` |
| 4 | `0.018293245531` | `149.9 c` |
| 5 | `0.005157458128` | `42.25 c` |
| 6 | `0.001447200818` | `11.86 c` |
| 7 | `0.000405547753` | `3.32 c` |

At `T=8` the same certified lower-bound expression is `0.9306 c < c`; this is a sharp threshold of the method only, and actual `X_8` (and `T>=8`) is not claimed.

## 3. Contrast with the two-sided-range bound

At `beta=1`, `T=3`, the two-sided-range exponent satisfies `A_3(1/2) <= e^{-18}((23/16)^3-1) = 3.00100504198...e-8 < c/1000`, whereas the actual untruncated Wilson operator has `X_3 >= 0.063833288691 > 10^6 A_3(1/2)` and `> 500 c`. Thus the failure of the two-sided-range mechanism at `T>=3` is a method obstruction, not an actual-Wilson upper bound: the actual Wilson multiplication operator, tested against the exact character-state matrix elements in four parity sectors, beats the two-sided envelope by more than six orders of magnitude at `T=3`.

## 4. Scope and verification

The theorem concerns the actual untruncated finite-box Wilson transfer operator at fixed `(1,1,1)`, `beta=1`, time depth `T=3..7` only. It does not address the moving principal geometry `(2T)^3 x T`, the exact-shooting sequence `beta_N(h)->infinity`, Smith's one-sided seed `E^+`, `(B_tun)`, `(B_*(x))`, `(H2)`, the mass gap, or the Clay problem; all remain open. The accompanying `checks.py` is pure Python standard library, deterministic, exact-rational/outward-180-bit-interval arithmetic, with five corruption controls, and logs `TOTAL PASS=45 FAIL=0`; its input exact moment tables and the PSD-index compression architecture are credited to the predecessor fixed-slice study.

**Credits.** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0; unrefereed preprint) for the one-sided seed, exact shooting, and constants `C_*=1708/25`, `2/137`; predecessor internal results for the exact sphere moments and PSD-index bound. No external code or unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
