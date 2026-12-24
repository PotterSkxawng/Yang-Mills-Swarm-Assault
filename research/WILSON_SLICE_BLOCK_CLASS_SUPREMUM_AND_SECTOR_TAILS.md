# Exact Block-Class Supremum and Certified Sector Trace Tails for the 4D SU(2) Wilson `(1,1,1)` Slice

## Integrator card

- **Exact claims / labels.**
  1. **PROVED / EXACT (Theorem 1, sharp block-class supremum).** On the character-truncated 4D SU(2) Wilson spatial `(1,1,1)` slice at any coupling `beta > 0`, cutoff `N >= 1`, and integer transfer power `T >= 1`, the one-sided block/PSD class `0 <= K <= e^{3 beta} I` satisfies
     `sup_K X_T(D^{1/2} K D^{1/2}) = log dim H_N`, where `X_T(R) = log(Tr R^T / lambda_max(R)^T)` and `dim H_N` is the gauge-invariant character-cutoff dimension. The supremum is attained by the explicit diagonal contraction `K* = e^{3 beta} D_min D_P^{-1}` on the retained block (`0` on the omitted block), with `D_min = c_N(beta)^3`, giving `T* = e^{3 beta} D_min P_N`, i.e. all `dim H_N` retained eigenvalues equal. The bound is independent of `beta` and `T`, and `K*` commutes with centre sign flips and cubic symmetry.
  2. **PROVED (sharpened unavoidable ceiling).** Consequently `X_T > c = 1/8192` for an admissible block-class `K` at every `beta > 0`, every cutoff `N >= 1`, and every `T >= 1`; the exact ceiling is `log 15 = 2.708050...` at `N=1`, `log 1359 = 7.214504...` at `N=4`, and `log 280735 = 12.545166...` at `N=12` (all `> c` by exact rational intervals). This strictly sharpens the previously reported witness `K=e^3 I => X_1 >= log(2.136026834...) = 0.758947...` at `N=1`.
  3. **PROVED (block-class obstruction to the multiplicity criterion).** The extremal spectrum has normalized eigenvalues `r_0 = ... = r_{dim H_N - 1} = 1`, hence `q_T = 0`, `M_eff = dim H_N - 1 >= 14`, and `q_T - log M_eff = -log(dim H_N - 1) < a_*` at every finite cutoff and every `T`. Thus block/PSD data alone also cannot certify `q_T - log M_eff >= a_*`.
  4. **PROVED / CERTIFIED (Section 3, exact sector trace tails at `beta=1`).** Exact rational enclosures of the centre-sector-resolved character trace tails `tau_e(N) = e^{3 beta} Tr(Q_e D)` at `beta=1`, `N=1..12`, with a rigorous geometric majorant beyond `n_i=22` (`< 6.05e-30` per direction). For `N=4,8,12` these are `4.0x` to `14.8x` below the earlier factorization upper bound (e.g. `N=4, e=000`: `3.1399984365e-4` vs `2.1721055020e-3`, factor `6.9x`; `N=12, e=000`: `4.6426238772e-15` vs `6.8758070728e-14`, factor `14.8x`), and they reproduce the independent printed trace-floor values at `N=1..4`.
  5. **CERTIFIED enumeration.** Exact gauge-invariant dimensions and centre-sector vectors for `N=1..12`: totals `15, 99, 421, 1359, 3633, 8470, 17802, 34497, 62623, 107745, 177255, 280735`, with cubic symmetry verified.
- **Scope:** The supremum theorem is exact finite-dimensional linear algebra for the one-sided block/PSD class `0 <= K <= e^{3 beta} I` containing the Wilson slice's `D` and `K`; the extremal `K*` is diagonal in the electric basis, not the actual Wilson multiplication operator `K = omega([U,V]) omega([V,W]) omega([W,U])`, and is zero on the omitted block, so it does not satisfy the two-sided lower bound `K >= e^{-3 beta} I`. The sector trace tails are exact finite-slice rational-arithmetic bounds at `beta=1`. Actual 4D SU(2) Wilson tuned-box/principal-box `X_N(s) <= 1/8192`, `(B_tun)`, continuum lifting, Smith `E`, and the mass gap remain **OPEN**; no toy-to-Wilson or block-class-to-actual-Wilson upgrade is made.
- **Constants:** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 in [1.2207776338377107e-4, 1.2207776338377109e-4]`; `a_* = 9.010852311502157...`; `c_0(1) = 2 I_1(1) = 1.13031820798497...`; `e^3 c_0^3 = 29.0058513176...`; `log(15) = 2.708050201102...`; `log(1359) = 7.214504414151...`; `log(280735) = 12.545166442856...`.
- **Files:** `REPORT.md` (this report), `CLAIM.md`, `checks.py` (pure Python 3 standard library, deterministic, no seed imports, no file reads, exact Fraction and integer-scaled outward-rounded intervals), `checks.log` (`23 PASS / 0 FAIL`, `ALL CHECKS PASS`, exit 0).
- **One-line public summary:** The worst admissible block/PSD Wilson-slice contraction attains the exact maximal trace ratio `log dim H_N` at every coupling, cutoff and time, and certified sector trace tails tighten finite-slice truncation budgets at `beta=1`.
- **Opening exploited:** the exact `beta=1` slice tables and block-class obstruction witness `K=e^3 I => X_1 >= log(2.136026834...)`; the centre-sector/symmetry reduction and two-sided positivity-shift results for the `(1,1,1)` slice; the transfer factorization `T = D^{1/2} K D^{1/2}` with `D = diag(prod_i c_{n_i})` and gauge-invariant multiplicities; the character trace-tail lemma `Tr(Q T) <= e^{3 beta} Tr(Q D)`.
- **Ledger item(s) moved:** primary tuned-box exact-ceiling item (exact unavoidable ceiling sharpened from `log(2.136...)` to the exact supremum `log dim H_N`, independent of `beta` and `T`, and block-class obstruction to the multiplicity criterion `q_T - log M_eff >= a_*`); secondary finite-box sector truncation item (exact sector trace tails at `beta=1`, replacing a factorization majorant) and sharp-tail item (exact block-class extremizer).

---

## 1. Opening exploited -> result -> ledger status change

The earlier certified `beta=1` analysis of the Wilson `(1,1,1)` slice proved exact rational Bessel tables and a block-class no-go using the particular admissible choice `K = e^3 I`: with `D_P` the electric-basis diagonal block and `c_0 = c_0(1)`,
`X_1 = log(Tr D_P / lambda_max(D_P)) >= log(Tr D_{<=1}/c_0^3) > log(2.136026834...) > c`.
That proved that block-max/PSD-only hypotheses cannot certify `X_1 <= c`, but it did not determine how bad the admissible class can be. The exact finite-dimensional answer is much stronger and completely elementary:

- **Result 1 (Theorem 1):** over the whole admissible class `0 <= K <= M I` (`M = e^{3 beta}`), the exact supremum of `X_T` for every finite cutoff `N >= 1`, every `beta > 0`, every integer `T >= 1`, is `log dim H_N`, attained by an explicit diagonal contraction `K* = M D_min D_P^{-1}` (zero on `Q`). This saturates the trivial dimension bound, is independent of `beta` and `T`, and exceeds the previous witness by a factor `log(15)/log(2.136...) = 3.57` already at `N=1`, growing to `log(280735) = 12.545` at `N=12`.
- **Result 2:** for the same extremal family the normalized transfer eigenvalues are all `1`; in the multiplicity identity `X_T <= c <=> q_T - log M_eff >= a_*` this gives `q_T = 0` and `M_eff = dim H_N - 1`, so the block/PSD class can also never certify the multiplicity form of the criterion.
- **Result 3:** exact sector-resolved trace tails `tau_e(N) = e^3 Tr(Q_e D)` at `beta=1` for `N=1..12`, certified in rational intervals, strictly improve the earlier factorization majorant by `4.0x-14.8x` on the `N=4,8,12` comparison rows, and agree with independent printed trace-floor values from the symmetry-block computation at `N=1..4`.

**Ledger status change:** the exact-ceiling item moves from a one-cutoff witness (`log(2.136...)` at `beta=1`) to the exact, all-`beta`, all-`T`, all-`N` block-class supremum `log dim H_N` (a sharp obstruction theorem for that proof class), and the multiplicity item gains the matching exact block-class counterexample (`q_T=0`, `M_eff=dim H_N-1`). The finite-box truncation item gains exact sector trace-tail intervals at `beta=1`. The actual 4D SU(2) Wilson tuned-box target remains **OPEN**.

---

## 2. Theorem 1: exact block-class supremum `sup_K X_T = log dim H_N`

### 2.1 Setup

On the spatial `(1,1,1)` torus with link representation labels `n_i >= 0`, cutoff `N`, and simultaneous-conjugation invariants, the normalized transfer operator is
```
T = D^{1/2} K D^{1/2},
K = omega([U,V]) omega([V,W]) omega([W,U]),   0 <= omega <= e^{beta},
D = diag( prod_{i=1}^3 c_{n_i}(beta) ),       c_n(beta) = 2 I_{n+1}(beta)/beta > 0,
```
on the gauge-invariant Hilbert space `H_N` of dimension
`dim H_N = sum_{0 <= n_1,n_2,n_3 <= N} d(n_1,n_2,n_3)`,
`d(n_1,n_2,n_3) = #{(j_1,j_2,j_3): 0 <= j_i <= n_i, |j_1-j_2| <= j_3 <= j_1+j_2}`.
Let `P = P_N` be the cutoff projection, `D_P = P D P`, `D_min = min spec(D_P) = c_N(beta)^3 > 0` (the state `n=(N,N,N)` exists with positive multiplicity; `c_n` is strictly decreasing in `n`), and `M = e^{3 beta}`. The block/PSD class used by the sharp compression theorem, the sector ceiling theorem, and the `beta=1` no-go witness is
```
0 <= K <= M I.
```
For an integer `T >= 1` and a positive operator `R`, put `X_T(R) = log(Tr R^T / lambda_max(R)^T)`; for `T=1` this is `log(Tr R / lambda_max(R)) = log(1 + theta_1)`.

### 2.2 Theorem and proof

**Theorem 1 (exact block-class supremum).** For every `beta > 0`, every integer `N >= 1`, and every integer `T >= 1`,
```
sup_{0 <= K <= M I} X_T(D^{1/2} K D^{1/2}) = log dim H_N.
```
Moreover the supremum is attained by `K* = M D_min D_P^{-1}` on `ran P` and `0` on `ran Q`.

**Proof.**
*(Upper bound.)* Let `R = D^{1/2} K D^{1/2} >= 0`. Any nonzero eigenvalue of `R` is an eigenvalue of the compression `P R P`, so `R` has at most `d := dim H_N = rank P` nonzero eigenvalues. Listing them decreasingly, `lambda_max(R)^T >= lambda_j(R)^T >= 0` for `j >= 1`, hence
`Tr R^T = sum_j lambda_j(R)^T <= d * lambda_max(R)^T`, so `X_T(R) <= log d`.

*(Attainment.)* Since `D_P` is positive definite on `ran P` and `D_min = min spec(D_P) > 0`, define `K* = M D_min D_P^{-1}` on `ran P` and `K* = 0` on `ran Q`. Then `K*` is self-adjoint, `K* >= 0`, and `spec(K*) ⊆ [0, M]` because `D_min / D_a <= 1` for every retained eigenvalue `D_a >= D_min`; hence `0 <= K* <= M I`. Compute
`D^{1/2} K* D^{1/2} = D^{1/2} (M D_min D_P^{-1} P) D^{1/2} = M D_min P =: T*`
(the `Q`-block of `D^{1/2} K* D^{1/2}` vanishes because `K* Q = 0`). Thus `T*` is scalar on `ran P` and zero on `ran Q`: it has exactly `d` equal nonzero eigenvalues `M D_min`. Therefore `Tr (T*)^T = d (M D_min)^T = d * lambda_max(T*)^T`, so `X_T(T*) = log d`. This attains the upper bound. ∎

**Structural remarks.**
- `K*` is diagonal in the electric basis, so it commutes with the three centre sign flips and with the cubic lattice symmetry. The obstruction is not removed by imposing centre or cubic symmetry on `K`.
- The construction uses only the spectrum of `D_P` and the one-sided bound `0 <= K <= M I`; it does not claim that `K*` equals the Wilson multiplication operator, and `K*` is zero on `Q` (violating the two-sided `m I <= K` lower bound). It is a sharp obstruction to the block/PSD proof class, not a counterexample to the actual-Wilson target.
- For `K = e^3 I` at `beta=1` the previously reported witness gives `X_1 = log(Tr D_{<=1}/c_0^3) = log(2.136026834094...) = 0.758947483797...`, strictly below the exact supremum `log 15 = 2.708050201102...` at `N=1` and far below the `N=4` supremum `log 1359 = 7.214504414151...`.

### 2.3 Consequence for the multiplicity criterion

For the spectrum of `T*`, all `d` retained eigenvalues coincide, so in the normalization `r_0 = 1` one has `r_1 = ... = r_{d-1} = 1`, edge exponent `q_T = -T log r_1 = 0`, and effective multiplicity
`M_eff = sum_{j>=1} (r_j/r_1)^T = d - 1 >= 14` for every `N >= 1`.
Hence `q_T - log M_eff = -log(d-1) <= -log 14 < 0 < a_* = 9.010852...`. The equivalence `X_T <= c <=> q_T - log M_eff >= a_*` therefore fails at every `T >= 1` for this admissible block-class operator; any proof of the multiplicity criterion using only block/PSD data is impossible.

### 2.4 Certified table `N=1..12`

Exact enumeration (independent reimplementation of the gauge-invariant multiplicity formula, pure integer arithmetic) reproduces all dimensions and centre-sector vectors `N=1..12`; `log dim H_N` is enclosed by exact rational `atanh`-series intervals.

| `N` | `dim H_N` | `log(dim H_N)` lower | `log(dim H_N)/c` lower | `a_* + log(dim H_N - 1)` lower |
|---:|---:|---:|---:|---:|
| 1 | 15 | 2.708050201102 | 22184.347 | 11.649909641 |
| 2 | 99 | 4.595119850135 | 37643.222 | 13.595819790 |
| 3 | 421 | 6.042632833682 | 49501.248 | 15.051107023 |
| 4 | 1359 | 7.214504414151 | 59101.220 | 16.224620620 |
| 5 | 3633 | 8.197814032221 | 67156.493 | 17.208391051 |
| 6 | 8470 | 9.044285787646 | 74090.789 | 18.055020028 |
| 7 | 17802 | 9.787066089519 | 80175.645 | 18.797862226 |
| 8 | 34497 | 10.448627642717 | 85595.158 | 19.459450966 |
| 9 | 62623 | 11.044887901749 | 90479.722 | 20.055724245 |
| 10 | 107745 | 11.587522603177 | 94924.985 | 20.598365633 |
| 11 | 177255 | 12.085344652741 | 99003.143 | 21.096191323 |
| 12 | 280735 | 12.545166442856 | 102770.003 | 21.556015192 |

The last column records the block-class multiplicity threshold `a_* + log(dim H_N - 1)`; the extremal spectrum has `q_T = 0`, so even the `N=1` threshold `11.6499 > a_*` is violated. The `log(dim)/c` ratio exceeds `2.2e4` at `N=1` and `1.0e5` at `N=12`.

---

## 3. Exact sector-resolved trace tails at `beta=1`

For cutoff `N` and centre sector `e in Z_2^3`, define
```
tau_e(N) = e^{3 beta} Tr(Q_e D) = e^{3 beta} sum_{n: max_i n_i > N, n_i mod 2 = e_i} d(n_1,n_2,n_3) prod_{i=1}^3 c_{n_i}(beta).
```
This bounds `||Q_e T_e Q_e||` and the sector trace tail `Tr(Q_e T_e) <= tau_e(N)`. At `beta=1`, exact rational Bessel intervals and integer-scaled outward-rounded interval arithmetic compute `tau_e(N)` for `N=1..12`. Terms with `n_i <= 22` are summed exactly; for `n > 22` the rigorous majorant `(n+1)c_n <= 2 (1/2)^{n+1}/n! e^{1/4}` and the bound `d(n) <= prod_i (n_i+1)` give an omitted contribution below `10^{-26}` in every sector (the printed intervals below agree to shown digits).

Selected exact values (`tau_e` intervals; endpoints agree to shown precision, full 96-row data are produced by `checks.py`):

| `N` | `e=000` | `e=100` | `e=110` | `e=111` |
|---:|---:|---:|---:|---:|
| 1 | 3.8944856738 | 1.3853301479 | 5.6536047308e-1 | 1.5368966426e-1 |
| 2 | 5.3296638618e-2 | 1.9572554333e-1 | 1.7151642465e-1 | 1.5368966426e-1 |
| 3 | 5.3296638618e-2 | 1.8295243233e-2 | 6.7160258645e-3 | 1.3214616157e-3 |
| 4 | 3.1399984365e-4 | 1.5723534251e-3 | 1.4263377398e-3 | 1.3214616157e-3 |
| 5 | 3.1399984365e-4 | 1.0564936153e-4 | 3.7484995915e-5 | 5.8472362375e-6 |
| 6 | 1.0822488792e-6 | 6.8564334557e-6 | 6.2783708601e-6 | 5.8472362375e-6 |
| 7 | 1.0822488792e-6 | 3.5967418027e-7 | 1.2496845634e-7 | 1.6146681056e-8 |
| 8 | 2.4478275161e-9 | 1.8762710180e-8 | 1.7283252993e-8 | 1.6146681056e-8 |
| 9 | 2.4478275161e-9 | 8.0675617176e-10 | 2.7625630578e-10 | 3.0458581375e-11 |
| 10 | 3.9095623937e-12 | 3.5169865248e-11 | 3.2531973020e-11 | 3.0458581375e-11 |
| 11 | 3.9095623937e-12 | 1.2807953227e-12 | 4.3391228325e-13 | 4.1717960909e-14 |
| 12 | 4.6426238772e-15 | 4.7945987880e-14 | 4.4486785604e-14 | 4.1717960909e-14 |

Because `K` commutes with centre flips, each of the three single-wrap sectors `(100),(010),(001)` has the same tail, as do the three pair sectors `(110),(101),(011)`; the `000` sector has multiplicity one and `(111)` has multiplicity one. Exact total trace tails `e^3 Tr(Q_N D) = sum_e tau_e(N)`:

| `N` | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `e^3 Tr(Q_N D)` | 9.9002472 | 1.3087122 | 1.2965191e-1 | 1.0631535e-2 | 7.4925015e-4 | 4.6333898e-5 | 2.5523235e-6 | 1.2673240e-7 | 5.7273235e-9 | 2.3747366e-10 | 9.0954032e-12 | 3.2365891e-13 |

**Certified improvement over the previous factorization majorant.** The earlier sector table used `d(n) <= prod_i (n_i+1)` separately per coordinate, overcounting sector tails. Exact comparison against its 12 reported rows at `N=4,8,12` gives strict certified inequalities `tau_e(N) < tau_e^{prev}` in every row: improvement factors `6.9x, 6.0x, 5.6x, 4.0x` at `N=4` (`000,100,110,111`), `10.9x, 9.9x, 9.3x, 6.6x` at `N=8`, and `14.8x, 13.8x, 13.0x, 9.2x` at `N=12`. The exact values at `N=1..4` also agree with the independently printed unconditional trace-floor values of the symmetry-block computation, and the sequence is strictly decreasing in `N` by non-overlapping certified intervals.

---

## 4. Independent checks and reproducibility

`checks.py` uses only Python 3 standard library (`fractions.Fraction`, `math`), is deterministic, reads no files, and exits `0` on `23 PASS / 0 FAIL` (`checks.log` contains `ALL CHECKS PASS`). Components:

1. Positive-series Bessel `I_n(beta)` with geometric tail bound; `c_n`, `e^3`, `e^c-1`, `log` intervals; exact outward rounding at `10^-50`.
2. Exact multiplicity enumeration `d(n_1,n_2,n_3)` and centre-sector vectors `N=1..12`; all totals and vectors match the independent table; cubic symmetry verified.
3. Theorem 1 checks: universal dimension bound, exact rational extremizer model (`D=(1,1/2,1/8)`, `K=D_min D^{-1}`, `T` scalar, ratio exactly `3`), centre/cubic commutation, reproduction of the weaker `K=e^3 I` witness `log(2.136026834094)` and strict separation `log 15 > log 2.137`.
4. Exact block-class ceiling table `N=1..12`: all `log(dim H_N) > c` by exact rational interval comparisons; multiplicity extremal `q_T=0, M_eff=dim H_N-1`.
5. Exact sector trace tails: integer-scaled interval products/sums, rigorous geometric tail majorant, strict comparison against all 12 previous majorant rows, strict decrease in `N=1..12`, total trace-tail table.

To reproduce:
```
python3 checks.py > checks.log
```
The script ends with `SUMMARY: 23 PASS / 0 FAIL` and `ALL CHECKS PASS`.

---

## 5. Labels, scope, and remaining open items

- **PROVED / EXACT:** Theorem 1 (`sup_K X_T = log dim H_N` and its diagonal extremizer `K* = M D_min D_P^{-1}`), the exact dimension/log table `N=1..12`, the block-class multiplicity obstruction `q_T=0, M_eff=dim H_N-1`, and the sector trace-tail `tau_e(N)` enclosures with tail majorant.
- **CERTIFIED NUMERICAL/ARITHMETIC:** printed decimal tables are renderings of exact rational intervals in `checks.log`; comparisons against the previous factorization majorant and the independent printed trace-floor values are certified on exact interval endpoints.
- **Scope limitations:** The extremizer lies in the one-sided block/PSD class `0 <= K <= e^{3 beta} I` (zero on the omitted block), not in the actual Wilson multiplication class and not in the two-sided class `e^{-3 beta} I <= K <= e^{3 beta} I`. The sector trace tails are exact only for the finite spatial `(1,1,1)` slice at `beta=1`. Actual 4D SU(2) Wilson `X_N(s) <= 1/8192` at one pinned tuned box, `(B_tun)`, `(P)`, Smith `E`, and the mass gap remain **OPEN**; no actual-Wilson counterexample or proof is claimed.
- **Next use:** any finite-box certificate must use Wilson-specific structure of `K=omega([U,V]) omega([V,W]) omega([W,U])` beyond `D` block data and `0 <= K <= M I`; the exact sector trace tails tighten adaptive-truncation and trace-power budgets at `beta=1`.

---

## 6. Credits and lineage

Internal inputs only (read-only): the sharp two-block compression and trace-tail reports; the `(1,1,1)` slice transfer factorization and gauge-invariant multiplicity reports; the `beta=1` exact rational ceiling/dimension report and its factorization majorant; the symmetry-block decomposition and unconditional trace-floor report; the two-sided Wilson compression and centre-sector ceiling reports. All proofs, enumeration, interval code, tables, and checks in this report are original for this work. No external files, third-party packages, network, or borrowed code were used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
