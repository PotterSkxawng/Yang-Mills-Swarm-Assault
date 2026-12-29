# Corrected gauge-invariant class-extremum table, fixed-slice transfer-trace table, exact T=8 threshold, and a finite rational multiplication-vs-class testbed

## Summary

This note records a deterministic exact-arithmetic certificate for four finite-scope objects associated with the one-sided Smith defect seed `E^+` and the tuned-box transfer trace defect `X_T` in four-dimensional SU(2) Wilson theory: (1) the corrected gauge-invariant class-extremum table at inverse coupling `beta=1` on the one-site spatial torus `L=1` for time depths `T=1..8`, using exact SU(2) Peter-Weyl multiplicities; (2) an independent recomputation of the fixed `(1,1,1)`, `beta=1` actual-Wilson four-state parity-compression bounds showing `X_T > c = 1/8192` for `T=1..7` and a sharp drop to `0.9306 c` at `T=8`; (3) exact threshold brackets for the failing `T=8` compression bound; and (4) a rational finite-dimensional multiplication-vs-class testbed. All pass/fail decisions use exact rational numbers or outward-rounded 180-bit dyadic intervals. The actual 4D SU(2) Wilson seed `E^+` remains **open**; no finite-slice or testbed statement here is a 4D continuum or mass-gap theorem.

## Setting and scope

On the exact-shooting SU(2) lattice Wilson sequence with spacing `a_N = L^{-N}` and periodic partition functions `Z_N(S)`, the defect is

`D_N(h;S) = 16 log Z_N(S) - log Z_N(2S)`,

and the one-sided seed is `E^+ : exists admissible ell_0 in 2 M_B N, exists K >= 1, forall N >= K : D_N(h;ell_0) <= 2/137`, with printed constants `C* = 1708/25`, `s* = 2/137`, `q = 3416/3425`, `1-q = 9/3425`, and conservative gap floor `ell_0^{-1} log(3425/3416)`.

Separately, the transfer trace defect on a finite spatial torus is `X_T = log(Tr T_D^T / lambda_max(T_D)^T)` for `T_D = D^{1/2} K D^{1/2}` with `mI <= K <= MI`. A class-only argument using only `mI <= K <= MI` and the spectrum of `D` cannot certify `X_T > c` for `T >= 2`, because the exact class extremizer `K_* = mI + (M-m)P_0` attains the class infimum below `c`. Fixed-slice actual-Wilson statements below are finite-box facts at pinned `(1,1,1)`, `beta=1`; they neither prove nor refute `E^+` or the moving principal box.

## 1. Corrected gauge-invariant class-extremum table (`beta=1`, `L=1`)

On the one-site spatial torus `L=1` (`P=3`) at `beta=1`, the one-link transfer eigenvalue is `c_n = 2 I_{n+1}(1)` on the spin-`n/2` Peter-Weyl block of dimension `n+1`; set `r_n = c_n/c_0 = I_{n+1}(1)/I_1(1)` and

`dim_3(n_1,n_2,n_3) = #{(j_1,j_2,j_3): 0 <= j_i <= n_i, |j_1-j_2| <= j_3 <= j_1+j_2} <= prod_i (n_i+1)`.

The exact low-sector values are `dim_3(100)=1` (three permutations), `dim_3(110)=2` (three permutations), `dim_3(111)=5` (total 15). Define `G_T = sum_{n != 0} dim_3(n) prod_i r_{n_i}^T`. The class infimum is `log(1 + e^{-6T} G_T)`, attained at `K_*`; the admissible point `K=mI` gives `log(1+G_T)`, with low-sector lower bound `log(1+Q_T)`, `Q_T = 3 r_1^T + 6 r_1^{2T} + 5 r_1^{3T}`.

Exact enumeration on the cube `0 <= n_i <= 5` plus a rigorous exterior bound (`dim_3(n) <= prod_i(n_i+1)` and the full-space cube tail with the proved ratio `r_{m+1}/r_m <= 1/(2(m+2))`), cross-checked against `N=6`, certifies:

| `T` | `G_T` enclosure | class infimum vs `c=1/8192` | `log(1+Q_T)/c` at `K=mI` | `log(1+G_T)/c` at `K=mI` |
|---:|---|---|---:|---:|
| 1 | `[1.477319969827, 1.477498217902]` | `> c` (`29.94-29.95 c`; exponent `29.9965 delta`) | 6217.3 | 7431.6-7432.2 |
| 2 | `[0.1998980740846, 0.1998980742972]` | `< c` (`0.0101 c`) | 1452.585 | 1492.9 |
| 3 | `0.04292969064211` | `< c` (`5.36e-6 c`) | 342.835 | 344.34 |
| 4 | `0.01005931135638` | `< c` | 81.936 | 81.994 |
| 5 | `0.002402560767518` | `< c` | 19.656 | 19.658 |
| 6 | `5.763233526390e-4` | `< c` | 4.720 | 4.720 |
| 7 | `1.383866672459e-4` | `< c` | 1.134 (`Q_7 > delta`) | 1.134 |
| 8 | `3.323719308461e-5` | `< c` | 0.2723 (`Q_8 < delta`) | 0.2723 |

where `delta = e^c - 1 = 1.2207776338377...e-4`. In particular `e^{-12}G_2/delta = 0.010060933...` and `e^{-18}G_3/delta = 5.35575...e-6`. For comparison, the earlier full-link `(2n+1)^2` overcount gives `0.1403298...delta` at `T=2` and `5.3459...e-5 delta` at `T=3`: the no-go direction is unchanged and sharpened by roughly one order of magnitude at `T=2`. At `T=8`, both the class infimum and the `K=mI` value fall below `c`; hence the `K=mI` witness for the opposite class-only inequality is valid for `T=2..7` (in particular `T=2,3`) but not at `T=8`.

## 2. Fixed `(1,1,1)`, `beta=1` actual-Wilson four-state compression table

On the actual untruncated transfer operator of the fixed spatial one-site torus at `beta=1`, the orthonormal states `|000> = 1` and `|100_j> = chi_1(U_j)` lie in four distinct link-parity sectors. Exact rational moments of the quartic commutator defect and a degree-6 Chebyshev-Bessel envelope (tail `<= 0.000548071`) give `E000[e^{-2S'}] in [0.176173222, 0.177269363]`, `E100[e^{-2S'}] in [0.252448108, 0.253544249]`, diagonal compression entries at least `t000 = 5.110054273685` and `alpha = t100 = 1.758811885305`, and PSD-index upper bound `lambda_max(T_D) <= U_hi = 6.279606331929`. Courant-Fischer yields `X_T >= log(1 + 3(alpha/U_hi)^T)`:

| `T` | certified lower bound for `X_T` | `X_T/c` | outcome |
|---:|---:|---:|---|
| 1 | `0.6099011235` | 4996.31 | `> c` |
| 2 | `0.2113459953` | 1731.35 | `> c` |
| 3 | `0.06383328869` | 522.922 | `> c` |
| 4 | `0.01829324553` | 149.858 | `> c` |
| 5 | `0.005157458128` | 42.250 | `> c` |
| 6 | `0.001447200818` | 11.856 | `> c` |
| 7 | `0.0004055477529` | 3.3222 | `> c` |
| 8 | `0.0001136036722` | 0.9306 | lower-bound expression `< c` |
| 9 | `0.0000318197749` | 0.2607 | lower-bound expression `< c` |

The exact rational moments `k=0..6` were independently rebuilt from the quaternion/sphere-moment engine (14 exact values), matching the stored table; the 97-check certificate is byte-identical with and without this rebuild. At `T=3` the actual-Wilson lower bound exceeds `10^6` times the exact gauge class exponent, so the class no-go is strictly a method obstruction. Actual `X_8` remains unknown.

## 3. Exact `T=8` threshold brackets

Using the same certified `alpha = 1.758811885305...`, `U_hi = 6.279606331929...`, directed bisection gives:

- `lambda_max` upper threshold: `X_8 > c` follows if a certified `lambda_max(T_D)` upper bound is `<= Ucrit`, with `6.223432422402 < Ucrit < 6.223432422403` (current `U_hi` exceeds it by `0.05617391`, relative shortfall `8.95e-3`);
- excited lower-eigenvalue threshold: at current `U_hi`, `X_8 > c` follows if the certified excited lower eigenvalue is `>= alpha_crit`, with `1.774687262912 < alpha_crit < 1.774687262913` (current `alpha` is short by `0.01587538`);
- sector barrier: every vector in parity sector `(110)` has Rayleigh quotient at most `e^3 c_1^2 c_0 = 1.673435305... < alpha`, and every vector in `(111)` has quotient at most `e^3 c_1^3 = 0.401948658... < alpha`. Thus no vector in those product sectors can improve the minimum certified eigenvalue `alpha`; the remaining exact inputs for `T=8` are a sharper `lambda_max` upper bound or a non-product test vector in an allowed sector.

## 4. Rational finite-group multiplication-vs-class testbed

On a 3-point space with uniform measure, let `D` be the symmetric circulant matrix with first row `(2/5, 3/10, 3/10)` (eigenvalues `1, 1/10, 1/10`) and let `K = diag(316/17, 1, 1)` be a positive multiplication operator (`m=1`, `M=316/17`). Then:

- the characteristic polynomial of `DK` factors exactly as `(x - 1343/170)(x - 4/17)(x - 1/10)`, with `trace(DK) = 140/17`;
- the full class `mI <= K <= MI` has extremum `2(m/M)^2(1/10)^2 = 289/4992800`, class infimum `5.78817e-5 = 0.4742 c < c`, attained at `K_* = mI + (M-m)P_0` (exact attainment identity verified for `T=1,2,3`);
- the multiplication operator `K` gives `X_2 = log(((1343/170)^2 + (4/17)^2 + (1/10)^2)/(1343/170)^2) = 1.046773e-3 = 8.575 c > c`, beating the class infimum by `18.08x`.

This is a finite rational model only, not an actual Wilson operator and not a claim about all multiplication operators; it illustrates how multiplication structure of `K` can beat the unrestricted class extremum.

## 5. Corruption controls and reproduction

Ten negative controls were run: stale full-link overcount separation; inflated threshold `c=10^-6` destroying the `T=2` class no-go; corrupted `r_1=1/200`; `T=8` threshold sensitivity to a `-2%` or `+1%` change in `U_hi`; zeroed Chebyshev tail breaking the `s=0` envelope; inflated `c=1` rejecting the `T=7` bound; zeroed `N=5` tail contradicting the `N=6` cube lower bound; replacing `K` by `K_*` in the testbed; and dropping the low-sector multiplicity. All behaved as required.

A deterministic pure-standard-library checker performs all 97 checks with exact rationals and 180-bit directed intervals, makes no floating-point pass/fail decision, reads no external files, and exits 0 only at `0` failures. A second run with the moments recomputed from scratch takes about 5.5 minutes and produces an identical transcript. Pin hashes of 23 source inputs are recorded alongside the checker.

## Scope

All certified statements are finite arithmetic, finite-dimensional operator algebra, or finite-box actual-Wilson fixed `(1,1,1)`, `beta=1` transfer statements. No statement here proves or refutes the actual 4D SU(2) Wilson seed `E^+`, the moving principal-box bound, existence, UV-OS, Wightman reconstruction, uniqueness, the continuum mass gap, or any Clay target; all remain open. The rational testbed is not a 4D Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
