# Certified class-extremum table and a sharper fixed-slice Wilson transfer bound extending `X_T > 1/8192` to `T = 1..9`

## Summary

Exact rational/outward-interval computation on the actual untruncated 4D SU(2) Wilson transfer operator of the fixed one-site spatial torus at inverse coupling 1 gives two results.

1. **Two-sided class extremum (operator class `mI <= K <= MI`).** Enumerating the exact gauge-invariant Peter-Weyl multiplicities (`1, 3, 6, 5` in the lowest sectors) and enclosing the Bessel ratios `I_{n+1}(1)/I_1(1)` gives a certified table for `T = 1..6`. The class infimum, attained at `K_* = mI + (M-m)P_0`, is `29.944...c > c` at `T=1` and `<< c` at `T >= 2` (`0.0100609... delta` at `T=2`, `5.356e-6 c` at `T=3`), while the admissible operator `K=mI` gives `1452.6c` at `T=2` and `342.8c` at `T=3` (`c = 1/8192`, `delta = e^c-1`). Thus the class straddles the threshold: no argument using only `mI <= K <= MI` and the spectrum of `D` can decide the tuned-box inequality. Earlier numbers based on the `(2n+1)^2` link multiplicity sum are reproduced and shown to be overcounts.
2. **Sharper fixed-slice actual-Wilson bound.** On the actual untruncated 4D SU(2) Wilson transfer operator of the fixed spatial `(1,1,1)` torus at coupling 1, a new four-state compression in the `(000)` link-parity sector built from the spin-1 character `chi_spin1(U) = 4x_0^2 - 1` and exact quaternion/polynomial moments (up to sixth order) cuts the certified upper bound on the top eigenvalue from `6.279606...` to `5.307133...`. Combined with three excited states `chi_1(U_j)` it certifies `X_T = log(Tr T^T / lambda_max(T)^T) > 1/8192` for `T = 1,...,9`, extending the previously certified fixed-slice range `T = 3,...,7` to `T = 8, 9` (`X_8 >= 0.000436417 = 3.575 c`, `X_9 >= 0.000144652 = 1.185 c`). At `T = 10` the same certified bound is `0.393 c < c`, so `T >= 10` stays open on this slice.

All arithmetic is exact rational interval arithmetic with outward rounding (180-bit dyadic endpoints); an integer-polynomial sphere-moment engine reproduces the pinned exact moment tables exactly. Twelve corruption controls (inflated threshold, zero tail, tampered envelope, halved excitation bound, old top-eigenvalue bound, wrong multiplicity, tampered moment, sign flip, etc.) are all rejected.

## Scope

The class-extremum table is an exact finite-dimensional operator-algebra statement about the relaxed class `mI <= K <= MI`, not an actual-Wilson ceiling or a counterexample. The fixed-slice theorem is an actual 4D SU(2) Wilson finite-box statement on the non-principal fixed one-site spatial torus `(1,1,1)` at the single pinned coupling 1, finite time extent `T <= 9`; it is not the moving principal geometry `(2T)^3 x T`, not the continuum limit, and not Smith's one-sided defect seed `E_WILSON` (which remains open), nor a mass-gap or Clay claim.

## Method and checks

- **Class table:** exact character multiplicities `dim_3(n_1,n_2,n_3)` counting invariant integer-spin triples; positive Bessel series with geometric tail (`K=80`); certified tail `r_n <= (57/50) 2^{-n}/(n+1)!`; truncation at `n_i <= 10` with certified tail; exact `atanh` interval for logarithms. Rational testbed: on `D = diag(1,1/2,1/4)`, `m=1`, `M=3`, `K_* = diag(3,1,1)` attains `Tr/λ^T = 5/4, 149/144, 193/192` at `T=1,2,3`.
- **Fixed-slice compression:** the four functions `1, chi_spin1(U_1), chi_spin1(U_2), chi_spin1(U_3)` are orthonormal gauge-invariant states in the even `(000)` parity sector; their operator matrix is permutation-symmetric with entries computed from exact expectations of `K = e^3 e^{-2S'}`. Enclosing `e^{-2S'}` by its degree-6 Chebyshev-Bessel expansion (uniform error `<= 5.48e-4`) and integrating against exact moments gives `lambda_max(P_2 T P_2) <= 5.262504616`; the PSD-index tail on the remaining even labels is `e^3 c_2^2 c_0 <= 0.044628659`, so `lambda_max(T) <= 5.307133275`. Three orthonormal states `chi_1(U_j)` in distinct parity sectors each have expectation `>= 1.758811885`; Courant-Fischer/interlacing then gives `X_T >= log(1 + 3(alpha/U_hi)^T)`.
- **Reproduction:** pure Python 3 standard library, deterministic, no file or network reads. The main checker exits 0 with 64 checks passed and 0 failed; an auxiliary script prints the full exact moment tables.

## Final status

Certified exact computation and a new actual-Wilson fixed-slice finite-box bound; the moving-box atom `E_WILSON` remains open. Credits: internal prior results for the sphere-moment/Chebyshev-Bessel/PSD-index architecture, the parity-sector compression idea, and the class-extremum framework; no external code copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
