# Sharp-Tail Weyl Gap Ceilings for Wilson Character Truncation

**Scope and labels.** `PROVED` (exact algebra + outward-rounded certified computation for the truncation/tail certificate class), `COUNTEREXAMPLE` (rank-one sharpness witness for the norm-only class). No actual 4D SU(2) Wilson gap, principal-box trace bound, `(B°)`/`(B_tun)` or Clay claim is made; those remain `OPEN`.

## Result

Let `T = D^{1/2} K D^{1/2}` be a positive truncated transfer operator with `0 <= K <= M I`, `D = D_P + D_Q` diagonal in the character basis, and `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b = a sqrt(r)`, `0 < r <= 1`. The sharp compression-tail theorem gives
`delta_sharp := ||T - PTP|| <= M a^2 sqrt(r)/(2 - sqrt(r))`.
For a Wilson `(1,1,1)` slice, `M = e^{3 beta}`, `a^2 = c_0^3`, `b^2 = c_0^2 c_{N+1}`, and `r = r_N(beta) = c_{N+1}/c_0 = I_{N+2}(beta)/I_1(beta)`.

**Theorem 1 (sharp-tail Weyl ceiling).** Put `K_N := M a^2` (an upper bound for `||PTP||`). Any positive spectral-gap certificate obtained from Weyl's inequality using only the bound `||T - PTP|| <= delta` requires `K_N > 2 delta`. With the sharp tail this necessary condition is
`K_N > 2 M a^2 sqrt(r)/(2 - sqrt(r))  <=>  4 - 4 sqrt(r) - 3r > 0  <=>  sqrt(r) < 2/3  <=>  r < 4/9`.
The equivalence is exact because `4 - 4s - 3s^2 = (2 - 3s)(2 + s)` with `s = sqrt(r) > 0`. The old report operator-norm tail gave the weaker threshold `r < (5 - 2 sqrt(6))/2 = 0.0505102572...`; the sharp tail increases the admissible `r` by a factor `(4/9)/((5 - 2 sqrt(6))/2) = (40 + 16 sqrt(6))/9 = 8.799...`.

**Proof.** `K_N = M a^2` bounds `lambda_0(PTP) <= ||PTP|| <= M a^2`. Weyl's inequality gives `lambda_0(T) - lambda_1(T) <= lambda_0(PTP) - lambda_1(PTP) + 2 delta <= K_N - 0 + 2 delta`, since `lambda_1(PTP) >= 0`. Thus `lambda_0(T) - lambda_1(T) > 0` cannot be forced by this certificate unless `K_N > 2 delta`. Substituting the sharp tail and cancelling `M a^2 > 0` yields the displayed exact equivalence. (The rank-one two-state extremizer of the sharp compression theorem shows the bound cannot be improved inside the norm/positivity class.)

**Theorem 2 (certified ceilings).** `r_N(beta)` is strictly increasing in `beta > 0` for every `N >= 1`. Indeed, for `u = I_n`, `v = I_1` (`n = N+2 > 1`), `W = u'v - uv'` satisfies `(xW)' = (n^2 - 1)uv/x > 0` and `xW -> 0` as `x -> 0`, so `W > 0` and `(I_n/I_1)' > 0`. Hence there is a unique root `beta_cert^sharp(N)` of `r_N(beta) = 4/9`; above it no Weyl-only positive-gap certificate from the sharp tail can work for any matrix entries of the truncated operator. Outward-rounded rational/Decimal Bessel-series arithmetic (100-digit directed rounding, pure stdlib) certifies:

| `N` | `beta_cert^sharp(N)` certified bracket | midpoint | old report ceiling | factor |
|---:|---|---:|---:|---:|
| 1 | `[5.275821000, 5.275821008]` | 5.275821004 | 1.145004 | 4.608 |
| 2 | `[9.605600990, 9.605600998]` | 9.605600994 | 2.414087 | 3.979 |
| 3 | `[15.158446334, 15.158446342]` | 15.158446338 | 3.963842 | 3.824 |
| 4 | `[21.942328952, 21.942328960]` | 21.942328956 | 5.825226 | 3.767 |
| 5 | `[29.958627924, 29.958627932]` | 29.958627928 | 8.012964 | 3.739 |
| 6 | `[39.207750268, 39.207750276]` | 39.207750272 | 10.531733 | 3.723 |
| 7 | `[49.689853825, 49.689853832]` | 49.689853828 | 13.383295 | 3.713 |
| 8 | `[61.405011095, 61.405011103]` | 61.405011099 | 16.568491 | 3.706 |
| 9 | `[74.353259467, 74.353259474]` | 74.353259470 | - | - |
| 10 | `[88.534619905, 88.534619913]` | 88.534619909 | - | - |
| 11 | `[103.949104995, 103.949105002]` | 103.949104998 | - | - |
| 12 | `[120.596722648, 120.596722655]` | 120.596722651 | - | - |

At the crossover `beta = 2`, `r_1(2) < 4/9` is certified, so the sharp tail yields a Weyl positive-gap certificate already at `N = 1`; the old tail has ceiling `1.145` at `N=1` and fails at `beta=2`. Minimal certified levels `N_min(beta)` for `r_N(beta) < 4/9` are `1` for `beta in {0.05,0.5,1,1.5,2,3,5}`, `3` at `beta=10`, `4` at `beta=20`, and `8` at `beta=50`. Thus the sharp tail extends the certified Weyl gap-decay regime by factors `3.7-4.6` in `beta` at `N=1..8` and cuts `N_min` at `beta=10` from `6` to `3`.

## Audit and reproducibility

The constant agrees across the independent sharp-tail statements: `(2 sqrt(r)+r)/(4-r) = sqrt(r)/(2 - sqrt(r))`, and the improvement factor over the old report radius `2 sqrt(r)+r` is exactly `4-r`. The ceiling is a statement about the Weyl/compression certificate class, not a claim that the actual Wilson operator has no gap above the threshold; the sharpness witness uses a rank-one two-state `K` that need not be a Wilson kernel. The `beta=2` trace-certificate bounds that use truncated entries and trace tails are unaffected. All arithmetic is deterministic pure Python 3 standard library (`decimal` directed rounding + `fractions`), no file reads: `python3 sharp_ceiling.py > sharp_ceiling.log`. Internal inputs: the sharp compression-tail theorem, its independent PSD-compression/red-team checks, the prior operator-norm ceiling table, and the earlier report/earlier report/earlier report/earlier report truncation corpus. No external unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
