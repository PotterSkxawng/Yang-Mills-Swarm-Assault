# Certified fixed-box impossibility for the 4D SU(2) Wilson `(1,1,1)` slice at crossover

**Scope.** Finite exact theorem and rational-interval certificate for the actual untruncated 4D SU(2) Wilson transfer operator on the fixed spatial torus `(1,1,1)`. No continuum, growing-box, thermodynamic-limit, or mass-gap claim is made. Accompanying pure-stdlib reproducibility script: `research/fixed_box_n1_certificate.py` (exact `Fraction` arithmetic and 160-bit outward-rounded dyadic rational intervals; no floating point enters any comparison).

## 1. Main result

Let `T = D^{1/2} K D^{1/2}` be the transfer operator on the spatial `(1,1,1)` torus of three self-loop Wilson links `U,V,W`, with `K = omega([U,V]) omega([V,W]) omega([W,U])`, `omega(g) = exp(beta cos theta_g)`, Haar measure on `SU(2)^3`, simultaneous-conjugation gauge invariance, and `D` acting with eigenvalue `c_n(beta) = 2 I_{n+1}(beta)/beta` on link representation label `n`. Put `X(1) = log Tr T - log lambda_max(T)` and `c = 1/8192 = 1.220703125e-4`.

**Theorem (certified finite-box impossibility).** For every real `beta in [0.05, 0.80]`,
```
X(1) > 0.0016920312... = 13.8611... c > 1/600 > c = 1/8192.
```
Thus the fixed spatial `(1,1,1)` box fails the fixed-box trace criterion `X(1) <= 1/8192` throughout `[0.05,0.80]`, with an exact certified margin. Selected rigorous lower bounds (exact interval endpoints are produced by the certificate script; decimals are display):
```
beta   L(beta)_lo    U(beta)_hi    X(1)_lower   X_lower/c
0.05   1.080145447   1.042453981   0.035518175   290.96
0.10   1.171544873   1.095568445   0.067049926   549.27
0.20   1.394821468   1.239762192   0.117846846   965.40
0.30   1.686099379   1.449346418   0.151305093  1239.49
0.40   2.067341680   1.751699918   0.165676871  1357.22
0.50   2.568323607   2.190723333   0.159021615  1302.71
0.70   4.106510247   3.795043344   0.078877747   646.22
0.80   5.275146855   5.236400466   0.007372191    60.39
```
Here `L(beta) <= Tr T` and `U(beta) >= lambda_max(T)` are exact rational interval bounds. Adaptive bisection with a monotone box test certifies the whole interval `[0.05,0.80]` in 30 boxes (maximum depth 9; worst box `(0.70625,0.7296875)`, minimum raw margin `0.0065417 > 0`); the uniform certified lower bound is `X(1) > 0.0016920312... = 13.8611... c`.

## 2. Independent second method

The proof works in the exact `N=1` link-representation compression `B_1 = P_1 T P_1` (15 gauge-invariant states) and avoids all floating-point matrix entries.

1. **Exact quaternion/sphere moments.** Identify `SU(2)` with unit quaternions `q = a + bi + cj + dk in S^3`; then `Tr(D^{1/2}(g_1)...D^{1/2}(g_m)) = 2 Re(q_1...q_m)` and, for unit quaternions with vector parts `u,v`,
   `Re(q_1 q_2 q_1^{-1} q_2^{-1}) = 1 - 2 |u x v|^2`.
   Hence `K = exp(3 beta) exp(-2 beta S')` with `S' = |u x v|^2 + |v x w|^2 + |w x u|^2 >= 0`. On normalized `S^3`, even monomial moments are `E[prod x_i^{e_i}] = prod (e_i-1)!! / (2^P (P+1)!)`, `P = sum e_i/2`; all `SU(2)^3` integrals factor into exact rationals.
2. **15-state exact Gram/moment table.** Gauge-invariant multilinear trace states for parity patterns `(n_1,n_2,n_3) in {0,1}^3` have exact rational Gram ranks `1,1,2,5`, total `1+3*1+3*2+5 = 15`, and exact first moments `r = <S'>`:
   ```
   pattern   dim   r values
   (000)      1    9/8
   (100)      1    7/8
   (110)      2    2/3, 10/9
   (111)      5    1/2, 5/6, 5/6, 5/6, 5/3
   ```
   Each state in pattern `k = #{i: n_i=1}` has `D`-eigenvalue `c_1^k c_0^{3-k}`.
3. **Trace lower bound (Jensen).** For normalized gauge-invariant `psi`, `|<psi|K|psi>| = exp(3 beta) E[exp(-2 beta S')] >= exp(3 beta - 2 beta r_psi)`. Summing the 15 states gives the rational-exponent lower bound `L(beta) <= Tr(B_1) <= Tr(T)`.
4. **Top-eigenvalue upper bound.**
   - Trivial block `(000)` (one-dimensional): Holder's inequality gives `int K <= P(3 beta) := (exp(3 beta) - I_0(3 beta))/(3 beta)`, so `lambda_max(B_1|_000) = c_0^3 int K <= c_0^3 P(3 beta)`.
   - Other blocks: positivity gives `lambda_max(B_1|_pat) <= Tr(B_1|_pat) <= dim(pat) c_1^k c_0^{3-k} exp(3 beta)`.
   - Sharpened positive-block compression lemma: for `T = [[B,C],[C*,E]] >= 0` in `P + Q`, `lambda_max(T) <= lambda_+([[lambda_B, ||C||],[||C||, ||E||]]) = (lambda_B + ||E|| + sqrt((lambda_B - ||E||)^2 + 4||C||^2))/2`, with `||C|| <= exp(3 beta) c_0^{3/2} eta_1`, `||E|| <= exp(3 beta) eta_1^2`, `eta_1 = sqrt(c_2 c_0^2)`. This quadratic improvement over the linear Weyl norm tail `2||C|| + ||E||` is what makes the `N=1` compression sufficient across `[0.05,0.80]`.
5. **Continuous certification.** Each `c_n(beta) = sum_{k>=0} beta^{n+2k}/(2^{n+2k} k! (n+k)!)` has positive coefficients, hence is increasing. Every term of `L(beta)` has positive logarithmic derivative on `(0,9)` using the `r` table and `c_1'/c_1 >= 1/beta` (explicit lower bounds `3/4`, `5/4+1/beta`, `7/9`, `3/beta-1/3`); `lambda_+` is nondecreasing in its three nonnegative arguments, so the upper bound `U(beta)` is increasing. On each box `[a,b]` it therefore suffices to compare exact rational intervals `L(a)_lo > exp(c)_hi U(b)_hi`. Bessel, exponential, square-root, and log intervals use positive-term series with rational geometric majorants and integer square roots, outward-rounded to 160-bit dyadic rationals.

## 3. Exact truncation-ceiling audit and erratum

For the relative tail radius `rho_N(beta) = 2 sqrt(c_{N+1}/c_0) + c_{N+1}/c_0`, exact outward-rounded Bessel intervals give:
```
beta                         0.05  0.10  0.20  0.30  0.50  1.00  2.00
N_min(beta, 1e-4)              4     4     5     5     6     8    10
N_min(beta, 1e-6)              5     6     7     8     9    11    14
```
This reproduces the report table and confirms `N_min(1, 1e-6) = 11` (small exact check: `N=10` fails, `N=11` passes), correcting a minor `12` printed in a report opening-3 report. At crossover `beta in [0.05,0.5]` the cutoff ceilings are `N <= 9`; the finite-box failure is not a truncation-rank artifact. The `N=1` compression plus certified tail already certifies it.

## 4. Consistency, limits, and labels

- **Consistency.** Small-coupling check at `beta = 1/1000`: exact bound interval `L/lam000 in [1.000749530935, ...]` agrees with the report `n_max=1` normalized trace `Z_1 = 1.00075075021` to `1.2e-6` (Jensen/Holder slack). At `beta = 0.1, 0.3, 0.5` our rigorous lower bounds `0.0670, 0.1513, 0.1590` lie below the inherited conditional earlier working reports brackets `[0.0808,0.0809]`, `[0.270,0.274]`, `[0.456,0.501]`, as expected from the `N=1`/Jensen/Holder relaxation.
- **Limits.** No claim is made outside `[0.05,0.80]`; at `beta >= 0.82` the crude `N=1` bounds lose margin, and for very small `beta` the actual fixed-slice trace does cross `1/8192` (positive trace near `1.2e-3`). This is a fixed `(1,1,1)`-slice theorem only; it neither proves nor refutes principal/growing-box `X_cont <= 1/8192`, `(B_tun)`, `(CTL)_s`, `(P)`, Smith `E`, mass-gap route/II, or any 4D continuum mass gap.
- **Reproduction.** `python3 fixed_box_n1_certificate.py` (pure Python 3 stdlib, deterministic, no file reads) returns `ALL CERTIFICATE CHECKS PASSED`; it verifies the exact commutator identity, exact moment table, 15-state ranks, small-beta cross-check, all point margins, continuous 30-box certification, monotonicity derivative signs, and the `N_min` table.

**Labels.** `PROVED`: quaternion identity, exact `N=1` Gram/moment table, Lemmas (Jensen trace bound, Holder trivial-block bound, quadratic compression eigenvalue bound, monotonicity), the uniform bound `X(1) > 0.0016920312... = 13.8611... c > c` for all real `beta in [0.05,0.80]` on the actual fixed `(1,1,1)` 4D SU(2) Wilson slice, and the exact `N_min` table (plus the minor `N_min` erratum above). `OPEN`: principal/growing-box `X_cont <= 1/8192`, `(B_tun)`, `(CTL)_s`, `(P)`, thermodynamic/continuum limits, Smith `E`, mass-gap route/II, 4D continuum mass gap, and all couplings outside `[0.05,0.80]` or other boxes.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
