# Certified exact atlas and finite rational testbed for the one-sided Smith defect seed

## Summary

This note gives a self-contained, deterministic exact-arithmetic certificate for the scalar constants, threshold brackets, dyadic defect-level bookkeeping, and finite algebraic testbed associated with Smith's one-sided defect seed `E^+` in four-dimensional SU(2) Wilson theory. All pass/fail decisions use exact rationals or 256-bit directed interval arithmetic. The actual 4D SU(2) Wilson seed `E^+` remains **open**; no finite or testbed statement here is a 4D Wilson theorem.

## Setting and scope

On the exact-shooting SU(2) lattice Wilson sequence with spacing `a_N=L^{-N}` and periodic partition functions `Z_N(S)`, define the defect

`D_N(h;S) = 16 log Z_N(S) - log Z_N(2S)`.

The one-sided seed is

`E^+ : ∃ admissible ℓ0 ∈ 2 M_B ℕ, ∃ K ≥ 1, ∀ N ≥ K : D_N(h;ℓ0) ≤ 2/137`.

`E^+` is strictly weaker than the two-sided target `E^{±}` (`|D_N| ≤ 2/137`), and it is a fixed-box defect bound, not the tuned-box transfer trace criterion `X_T ≤ 1/8192`. Reflection positivity and purity give `D_N ≥ 0` on actual Wilson measures; the abstract witness `log Z ≡ -1/15` (which gives `D = -1`) lives only in the abstract positive-partition class and separates `E^+` from `E^{±}`.

## Certified constants and intervals

Two monotone maps convert transfer-trace excess to defect bounds:

`Phi_*(x) = 2 Σ_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)` (convex-elongation map; root `x_*`),
`Phi(x) = 2 Σ_{i=0}^3 2^{3-i} log(1 + (e^{2^{3+i} x} - 1)^2)` (plain MAC(2) map; root `x_crit`).

Certified enclosures:

- Printed Smith constants: `C* = 1708/25`, `s* = 2/137`, `q = C* s* = 3416/3425`, `1-q = 9/3425`, `1/C* = 25/1708`, `log(3425/3416) = 0.002631195787865… ∈ (1/381, 1/380)`, and `3/274 + 1/274 = 2/137`.
- Alternative rational constant: `C_new = 426149/6250 = 68.18384`, `q_new = 426149/428125`, `1-q_new = 1976/428125 > 23/5000`.
- Convex-elongation map: `Phi_*(1/8192) = 2.79425235232249×10^{-5} < 2/137` (ratio > 500); `Phi_*(13/5000) = 0.01338984253468… < 2/137` with margin `> 0.001209`; `Phi_*(533×10^{-6}) < 2/137`.
- Plain map: `Phi(1/8192) = 2.301490971685×10^{-4} < 2/137`.
- Roots, bracketed by directed bisection: `x_* ∈ [0.002711571818314234894159686100, 0.002711571818314234894159686100]` (width `< 10^{-26}`; `Phi_*(x_lo) < 2/137 < Phi_*(x_hi)`) and `x_crit ≈ 0.000954427902658961946716 ∈ (0.0009544, 0.0009545)`, with `x_crit < x_*`. Also `s_* = e^{x_*} - 1 ≈ 0.0027152514542912`.
- Exact-envelope greedy recomputation: `b = (1, 2.007407142365863…, 4.045111630003035…, 8.217080427406576…)`, `c = (0.507389252061606…, 2.075368151084666…, 8.689715966934668…, 38.264162133738571…)`, giving `C_exp(2/137) = 68.0041806884394170433434518211…`, `q_exp = 0.992761761875027986…`, and `-log q_exp = 0.007264561269590074… > 363/50000`. The self-consistent threshold bracket is certified directly via `q(s) = s·C_exp(s)`: `q(1469226812432777/10^17) = 0.9999999999999998… < 1 < 1.0000000000000006… = q(1469226812432778/10^17)`.

## Dyadic defect-level atlas

For a scalar envelope constant `C` with `q = C·s_*` and defect recurrence `δ_{j+1} ≤ C δ_j^2`, one has `δ_j ≤ C^{-1} q^{2^j}`. Exact big-integer comparisons (rational `C`) and directed repeated squaring (interval `C_exp`) give the minimal level `j` with `δ_j` below a threshold:

| target | printed `C* = 1708/25` | `C_new = 426149/6250` | exact envelope `C_exp` |
|---|---:|---:|---:|
| `1/8192` | 11 | 11 | **10** |
| `1/35072` | 12 | 11 | 10 |
| `1/1024` | 11 | 10 | 9 |
| `13/5000` | 10 | 9 | 8 |
| `x_*` | 10 | 9 | 8 |

At the printed constant, `δ_10 = 9.8926626483×10^{-4} > 1/8192` and `δ_11 = 6.6861213784×10^{-5} < 1/8192`. At the exact envelope constant, `δ_10^{exp} = 8.6454280658×10^{-6} < 1/8192 < δ_9^{exp} = 3.5655410800×10^{-4}`: the exact envelope saves one dyadic level for the `1/8192` band. This is a sharper conditional bookkeeping result; it does not close any open Wilson input.

## Finite rational testbed

All items below are exact rational identities or directed-interval checks in a finite testbed, not actual 4D Wilson statements.

1. Weighted telescoping identity `16F(S,S,S,S) - F(2S,2S,2S,2S) = Σ_{i=0}^3 2^{3-i}[2F(s_i(S),S) - F(s_i(S),2S)]` holds exactly for a symmetric rational `F` and `S = 1, 2, 3, 5`, with `s_i(S) = ((2S)^i, S^{3-i})`.
2. Vacuum-factor cancellation: writing `Z(s,T) = λ0^T z(s,T)`, the ratio `Z(S)^2/Z(2S) = z(S)^2/z(2S)` is exact.
3. Rank-one rational positive transfer testbed (`Z(T) = 1 + r^T`, `r ∈ {1/2, 1/3, 1/10}`, `S ∈ {1,2,3}`): time-squaring `D(2S) = D(S)^2` is exact, and interval checks verify `D(2S) ≤ Phi(X)` and `D(2S) ≤ Phi_*(X)` in all nine cases.
4. `E^+` versus `E^{±}`: `log Z ≡ -1/15` gives `D = -1 ≤ 2/137` (so `E^+` holds with `K=1`) while `|D| = 1 > 2/137` (so `E^{±}` fails everywhere). Constant families `log Z ≡ c` have `D = 15c`, exact threshold `c* = 2/2055`, and `c* ± 10^{-6}` straddle the compatibility boundary.
5. Weighted handoff under a defect bound `(R_w^D)` with rate `x_K = L^{-γK}` and `D_∞ < 2/137`: the optimal universal cutoff is `K_0^* = max(1, ceil((1/γ) log_L(W/(2/137 - D_∞))))`.
   - For `L=3, γ=4, w≡1, C_w=1, ℓ0=1, D_∞=1/137`, `x_1=1/81 > 1/137 ≥ x_2=1/6561`, so `K_0^* = 2`; the sharpness family gives `D_1(1)=1/137+1/81 > 2/137` and `D_N(1) ≤ 2/137` for every `N ≥ 2`.
   - For `L=2, γ=19/10, W=1, ε=1/137`, the exact integer chain `2^{57} < 137^{10} < 2^{76}` gives `K_0^* = 4`.
   - The `(R_0^D)` bound `|D_N(S)-D_K(S)| ≤ W x_K` holds exactly on the finite tower (`1 ≤ K ≤ N ≤ 5`, `S ∈ {1,2,4}`).

## Corruption controls and reproduction

Run `python3 atlas.py` (pure Python 3 standard library, deterministic, reads no files) to reproduce the transcript ending in `SUMMARY: PASS=92 FAIL=0`, exit code 0. Ten negative controls reject tampered inputs: an inflated threshold `3/137` breaks `C* s* < 1`; a fake `C_exp = 68` lies below the certified lower bound; a fake `δ_10 = 9.89×10^{-5} < 1/8192` is contradicted by exact cross-multiplication; substituting `x_crit` for `x_*` is caught by the certified separation; a tampered `q = 1-10^{-4}` breaks the `363/50000` gap bound; mis-bracketed decimals for `x_*` lie outside the certified bracket; a vacuous zero map, an `D_∞ = 2/137 + 10^{-9}` overshoot, a sign-flipped undershoot, and a `C_exp`/`C*` label swap are all rejected.

## Open status

The actual 4D SU(2) Wilson targets-`E^+`, `E^{±}`, the tuned-box transfer criteria, `(B_tun)`, `(B°)`, `(FL_princ)`, `(H2)_diag`, the mass gap, existence, Wightman reconstruction, uniqueness, and the Clay problem-remain **open**. The finite rational testbeds above are scoped illustrations and never substitute for actual Wilson measures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
