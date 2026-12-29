# Mixed power-log two-weight theorem for the C15 dilation-defect target and certified C15-L1 constant tables

## Integrator card

- **Ledger item moved:** C15-L1, "Actual-Wilson (R_p) p < 4 or log-defect b > 1; prove or refute", operator/weight sub-lane. Related: C15-L3 weight constants; C15-L5 arithmetic relay only (no new C15-L5 theorem).
- **Opening exploited:** the stalled prior-wave E1 mixed power-log checkpoint (claim plus prototype only, no report or PASS log), the absolute-log two-weight theorem and target reduction of the report C15 proof report, the envelope inversion and log threshold of the C20 corpus, and the exact weighted dilation operator classification of the report operator report.
- **Result -> ledger status change:** C15-L1 stays `OPEN` for actual 4D SU(2) Wilson, but its operator/target-weight sub-lane is completed and sharpened: the mixed power-log two-weight theorem is proved for all p, with exact boundary constants, exact polylog (R_p)-inversion constants, and certified rational tables. This completes the stalled checkpoint and supplies the exact constants needed by the actual-Wilson terminal-response chain.
- **Labels:** `PROVED` (mixed two-weight theorem and corollaries, abstract operator theory); `CERTIFIED` (exact rational/interval tables, 0 FAIL); `OBSTRUCTION` (infinite-norm rows in the abstract weighted class); `OPEN` (actual 4D SU(2) Wilson (R_p) p < 4, log-defect b > 1, (R_0), (UPT), (CB0)/(CB1), E, mass gap).
- **Scope:** exact operator algebra on dyadic rays of the abstract positive-partition class. No toy, finite-model, or abstract tower is presented as an actual Wilson theorem.
- **Exact constants:** for w_{p,b}(S) = S^p / [log_2(2S)]^b, r = 2^{p-4}, n = log_2(2S):
  - p < 4: K(w_{p,c}, w_{p,b}) = (1/16) sup_{n >= 1} n^c sum_{m >= 0} r^m (n+m)^{-b}; finite iff c <= b; boundary c = b (b >= 0) equals 1/(16 - 2^p) = 1/15, 1/14, 1/12, 1/8 for p = 0,1,2,3; c = 0 (b >= 0) equals Li_b(2^{p-4}) / (16 * 2^{p-4});
  - p = 4: K finite iff b > 1 and c <= b - 1, with exact norm zeta(b)/16; c = b infinite;
  - p > 4: K infinite for every real b, c;
  - forward power constants 16 + 2^p = 17, 18, 20, 24; q = 3 table 81 + 3^p = 82, 84, 90, 108 and inverses 1/80, 1/78, 1/72, 1/54;
  - sharp comparison constants c_p^*(b) = max(1, 2^{4-p} e^{-b} [b/((4-p) ln 2)]^b), samples c_0^*(3) = 1.009122626436235..., c_3^*(1) = 1.061475690846086..., c_0^*(6) = 4.073313900742259...
  - C15-L5 relay: 2/8192 - 1/4097 = 1/16781312; eps_c = log(1+(e^{1/8192}-1)^2) = 1.4902980201734589e-8...; g(1/8192) - 1/4097 > 0 with exact slack 1/(4096*4097) - eps_c = 4.46871162e-8...
- **Files:** `REPORT.md` (this file), `checks.py`, `checks.log`, `CLAIM.md`.
- **One-line public summary:** On dyadic rays the mixed power-log dilation weights have an exact two-weight inverse classification: below p = 4 no logarithm is lost at the boundary with sharp constant 1/(16 - 2^p), at p = 4 the exact norm is zeta(b)/16 iff b > 1 and c <= b - 1, and a defect bound with any log gain b > 0 inverts to (R_p) with the exact polylog constant Li_b(2^{p-4})/(16*2^{p-4}).
- **Reproducibility:** `python3 checks.py` is pure Python 3 stdlib, deterministic, reads no files; `checks.log` records `SUMMARY: PASS=156 FAIL=0` including ten negative controls.

## 1. Setting and the mixed weights

Fix a dyadic orbit S_j = 2^j S_0 with S_0 in [1, 2), j >= 0, and write

    n := log_2(2 S_j) = j + 1 + log_2 S_0 in [1, infinity),
    w_{p,b}(S) := S^p / [log_2(2S)]^b = 2^{-p} 2^{p n} n^{-b}.

Since S = 2^{n-1}, every n >= 1 is attained by exactly one pair (S_0, j) with S_0 in [1, 2) (take lambda = 1 + frac, j = floor). The dilation operator on sequences is

    (T rho)(S) := 16 rho(S) - rho(2S), i.e. (T rho)_j = 16 rho_j - rho_{j+1}.

On the weighted sup space X_{p,b} = {f : sup_j |f(S_j)| / w_{p,b}(S_j) < infinity}, the canonical right inverse of T is the tail series

    (U g)_j = sum_{m >= 0} 16^{-(m+1)} g_{j+m}.

Its exact cross-weight norm from w_{p,b} to w_{p,c} is

    K(w_{p,c}, w_{p,b})
      := sup_{S_0 in [1,2), j >= 0} (1 / w_{p,c}(S_j)) sum_{m >= 0} 16^{-(m+1)} w_{p,b}(S_{j+m})
      = (1/16) sup_{n >= 1} n^c sum_{m >= 0} r^m (n+m)^{-b},       (1.1)

where r := 2^{p-4}. Indeed w_{p,b}(S_{j+m}) / w_{p,c}(S_j) = 2^{pm} n^c (n+m)^{-b}, and 2^{pm} 16^{-m} = r^m. Define

    Phi_{p;b,c}(n) := n^c sum_{m >= 0} r^m (n+m)^{-b},     K = (1/16) sup_{n >= 1} Phi_{p;b,c}(n).

The canonical class used in the defect-to-residual transfer is rho = o(S^4); on it T is injective and U is the unique inverse. The transfer statement is exact: if |(T rho)(S)| <= C_D w_{p,b}(S) x_K for all S in the doubling-closed side class and all K, then iterating rho = (1/16)(T rho) + (1/16) rho(2S) and using rho = o(S^4) gives

    |rho(S)| <= C_D K(w_{p,c}, w_{p,b}) w_{p,c}(S) x_K.        (1.2)

Thus K < infinity is exactly the criterion for a defect bound in w_{p,b} to invert to a residual bound in w_{p,c}, with constant K.

## 2. Theorem 1 (mixed power-log two-weight classification, PROVED)

Fix real p, b, c and let r = 2^{p-4}.

1. **(p < 4: no logarithm lost at the boundary.)** If p < 4 then 0 < r < 1 and

       K(w_{p,c}, w_{p,b}) < infinity   <==>   c <= b,              (2.1)

   for every real b and c. For c <= b the exact norm is K = (1/16) sup_{n >= 1} Phi_{p;b,c}(n). Moreover:
   - if b >= 0 and c <= 0, the supremum is attained at n = 1 and

         K(w_{p,c}, w_{p,b}) = Li_b(r) / (16 r),     Li_b(r) = sum_{m >= 1} r^m / m^b;        (2.2)

     in particular at c = 0 this is exact for every b >= 0;
   - if b >= 0 and c = b, the supremum is the limit n -> infinity and

         K(w_{p,b}, w_{p,b}) = 1 / (16 (1 - r)) = 1 / (16 - 2^p);  (2.3)

     the supremum is not attained at any finite n, and it is the sharp boundary between c <= b and c > b;
   - for b >= 0 and 0 < c < b, the exact norm is the row supremum above and satisfies

         Li_b(r) / (16 r) <= K(w_{p,c}, w_{p,b}) <= 1/(16 - 2^p).  (2.4)

   For b < 0 and c = b the boundary norm is instead the row value at n = 1, (1/16) sum_{m >= 0} r^m (1+m)^{|b|}; the finiteness criterion c <= b is unchanged.

2. **(p = 4: exact log threshold and one-log loss.)** If p = 4 then r = 1 and

       K(w_{4,c}, w_{4,b}) < infinity   <==>   b > 1 and c <= b - 1,   (2.5)

   and in that case K(w_{4,c}, w_{4,b}) = zeta(b)/16, attained at n = 1. At c = b the norm is infinite for every b; for b <= 1 the row n = 1 already diverges for every c. This recovers and embeds the absolute-log two-weight theorem of the report target-reduction report.

3. **(p > 4: universal divergence.)** If p > 4 then r > 1 and for every fixed n >= 1 the m-series in (1.1) diverges, so K(w_{p,c}, w_{p,b}) = infinity for every real b and c.

### Proof

**Case p < 4.** Then 0 < r < 1 and sum_{m >= 0} r^m = 1/(1-r).

If c > b, the m = 0 term of Phi is n^{c-b} -> infinity as n -> infinity, so K = infinity. If c <= b, write n^c (n+m)^{-b} = n^{c-b} (1 + m/n)^{-b}. Then n^{c-b} <= 1. If b >= 0, (1+m/n)^{-b} <= 1, so Phi(n) <= 1/(1-r) for every n. If b < 0, put beta = -b > 0; then (1+m/n)^{beta} <= (1+m)^{beta} (because n >= 1), so Phi(n) <= sum_{m >= 0} r^m (1+m)^{beta} < infinity, uniformly in n. Thus c <= b implies K < infinity, proving (2.1).

For b >= 0 and c <= 0: Phi(n) = n^c sum r^m (n+m)^{-b}. Both factors are nonnegative and nonincreasing in n (n^c is nonincreasing because c <= 0, and each (n+m)^{-b} is nonincreasing because b >= 0), so the supremum is at n = 1 and equals

    sum_{m >= 0} r^m / (1+m)^b = (1/r) sum_{m >= 0} r^{m+1}/(m+1)^b = Li_b(r)/r,

giving (2.2). At c = 0, b = 0 this is Li_0(r)/(16r) = (r/(1-r))/(16r) = 1/(16(1-r)) = 1/(16-2^p), consistent with (2.3).

For b > 0 and c = b: Phi_{p;b,b}(n) = sum_{m >= 0} r^m (n/(n+m))^b. For every m >= 1, n/(n+m) increases strictly to 1 as n -> infinity; for m = 0 the term is 1. Each term is < 1 for m >= 1, so the sum increases strictly to sum_{m >= 0} r^m = 1/(1-r) as n -> infinity, and Phi(n) < 1/(1-r) for every finite n. Hence the supremum is the limit 1/(1-r), giving (2.3). For b = 0 and c = b = 0 every term equals 1, so the value is exactly 1/(1-r) for every n. For 0 < c < b and b >= 0, the bound Phi(n) <= 1/(1-r) holds by c <= b, while monotonicity of Phi in c (n >= 1) and the c = 0 row give Phi(n) >= Phi_{p;b,0}(1) = Li_b(r)/r; hence (2.4). The remaining statement for b < 0, c = b follows by substituting n = 1 in the definition of Phi and using the same monotonicity (for b < 0 each term (1+m/n)^{|b|} is decreasing in n, so n = 1 is the maximum).

**Case p = 4.** Here r = 1 and Phi_{4;b,c}(n) = n^c sum_{m >= 0} (n+m)^{-b}. If b <= 1 the series diverges for every n and every c. Let b > 1. With h_b(n) := n^{b-1} sum_{m >= 0} (n+m)^{-b}, one has Phi_{4;b,c}(n) = n^{c+1-b} h_b(n). The integral/Laplace representation h_b(n) = Gamma(b)^{-1} integral_0^infinity u^{b-2} e^{-u} phi(u/n) du with phi(x) = x/(1-e^{-x}) strictly increasing shows h_b is strictly decreasing on [1, infinity), with h_b(1) = zeta(b) and limit 1/(b-1). If c <= b - 1, then n^{c+1-b} <= 1, so Phi(n) <= h_b(n) <= zeta(b) with equality at n = 1; hence K = zeta(b)/16. If c > b - 1, the integral comparison sum_{m >= 0} (n+m)^{-b} >= integral_n^infinity x^{-b} dx = n^{1-b}/(b-1) gives Phi(n) >= n^{c+1-b}/(b-1) -> infinity as n -> infinity, so K = infinity. At c = b this covers the divergence n^{1}/(b-1) -> infinity.

**Case p > 4.** Here r > 1. For fixed n >= 1 choose M with n >= 1 and b + c arbitrary; the m-th term of Phi_{p;b,c}(n) is n^c r^m (n+m)^{-b}. If b <= 0 the terms tend to infinity with m; if b > 0, r^m (n+m)^{-b} >= r^m (M)^{-b} for m large with r^m growing exponentially in m, so the series diverges. Hence K = infinity for every b, c. QED.

## 3. Corollaries for C15-L1 and the forward direction

**Corollary 1 (log gain improves the (R_p) inversion constant without changing the threshold).** Let 0 <= p < 4, b >= 0, and suppose a positive canonical family satisfies the mixed defect bound

    |D_N(S) - D_K(S)| <= C_D w_{p,b}(S) x_K

for all N >= K and all sides S in a doubling-closed class. Then it satisfies (R_p) with the exact constant

    C_p = C_D * Li_b(2^{p-4}) / (16 * 2^{p-4}) <= C_D / (16 - 2^p).   (3.1)

The constant is sharp on the real side class at j = 0, S_0 = 1 (the row g = w_{p,b} at n = 1). In particular:
- for b = 0 this is the power-weight inversion (R_p^D) => (R_p) with sharp constant 1/(16 - 2^p);
- for b > 0 the threshold remains p < 4, no logarithm is lost, and the exact constant is strictly smaller than 1/(16 - 2^p) because Li_b(r) is strictly decreasing in b;
- at p = 4 the same formula at c = 0 requires b > 1 and gives C_0 = C_D zeta(b)/16 (the r -> 1 limit Li_b(1) = zeta(b)); for 1 < b and c <= b-1 the residual bound is (L_c) with the same constant.

**Corollary 2 (forward map for mixed weights).** If a positive canonical family satisfies (R_p) with constant C_p for p < 4, then |rho(S)| <= C_p S^p x_K and |rho(2S)| <= C_p (2S)^p x_K give directly

    |D_N(S) - D_K(S)| <= (16 + 2^p) C_p S^p x_K.

Since S^p = [log_2(2S)]^b w_{p,b}(S), this yields (R_p) => (L_{p,b}^D) with constant (16 + 2^p) c_p^*(b) C_p for all b > 0, where c_p^*(b) = max(1, 2^{4-p} e^{-b} [b/((4-p) ln 2)]^b) is the sharp comparison constant of the report target reduction. For a residual bound (L_{p,c}) with c >= 0, the same triangle estimate reads |(T rho)(S)| <= 16 C w_{p,c}(S) x_K + C w_{p,c}(2S) x_K = C w_{p,c}(S) x_K [16 + 2^p (L/(L+1))^c] <= (16 + 2^p) C w_{p,c}(S) x_K, with supremum 16 + 2^p as L -> infinity (not attained for c > 0; attained at c = 0).

Thus for 0 <= p < 4 the round-trip constant between (R_p) and (L_{p,0}^D) is exactly 1/(16-2^p) in the inverse direction and 16+2^p in the forward direction, and the mixed c = 0 constant (3.1) interpolates monotonically from 1/(16-2^p) at b = 0 to 0 as b -> infinity.

## 4. Certified rational tables

All tables below are certified by `checks.py` with exact `Fraction` arithmetic and rational intervals. Widths are below 1e-18 for the displayed 12-digit tables and below 1e-22 for zeta values. The log/exp/root routines are self-contained: ln 2 and ln 3 use atanh series with geometric tails, zeta(b) uses the Euler-transformed eta series with exact tail bound 2^{-(K+1)} from the integral representation, polylog uses exact series with geometric tail, and rational powers use exact integer isqrt / binary search bracketing.

### 4.1 c = 0 polylog constants K = Li_b(2^{p-4}) / (16 * 2^{p-4})

| p | b=0 | b=1/2 | b=1 | b=3/2 | b=2 | b=3 |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.066666666667 | 0.065411172239 | 0.064538521138 | 0.063930049733 | 0.063504682793 | 0.062997569831 |
| 1 | 0.071428571429 | 0.068656830176 | 0.066765696312 | 0.065466843105 | 0.064569930055 | 0.063514770490 |
| 2 | 0.083333333333 | 0.076433732600 | 0.071920518113 | 0.068925127161 | 0.066913159771 | 0.064615348949 |
| 3 | 0.125000000000 | 0.100765840380 | 0.086643397570 | 0.078104627602 | 0.072780065808 | 0.067151649201 |

At b = 0 the entries are exactly 1/15, 1/14, 1/12, 1/8; at p = 3, b = 1 the entry is exactly ln 2 / 8 = 0.086643397570...; at p = 3, b = 2 it is Li_2(1/2)/8 = 0.072780065808....

### 4.2 p = 4 boundary norm K = zeta(b)/16

| b | 3/2 | 2 | 5/2 | 3 | 4 | 5 |
|---:|---:|---:|---:|---:|---:|---:|
| zeta(b)/16 | 0.16327345929284 | 0.10280837917801 | 0.08384295357818 | 0.07512855644747 | 0.06764520210695 | 0.06480798469646 |

At b = 2, 3, 4 these agree with the known rational brackets zeta(2)/16 in (0.10280, 0.10282), zeta(3)/16 in (0.0751, 0.0752), zeta(4)/16 in (0.06764, 0.06765). The certified h_b(n) samples decrease from zeta(b) at n = 1 for n = 1, 2, 3, 5, 10; at b = 1 the harmonic lower bound H_{2^r} >= 1 + r/2 is checked exactly for r = 1..10, and at b = 1/2 the integral lower bound exceeds 98 by m = 2500, confirming divergence.

### 4.3 Interior sample table for 0 < c < b and p < 4

The exact norm is the row supremum in (1.1); in every displayed sample it is attained at n = 1 and certified as follows.

| p | b | c | sup_n Phi(n) | K = sup/16 |
|---:|---:|---:|---:|---:|
| 0 | 2 | 1 | 1.016074924687 | 0.063504682793 |
| 0 | 3 | 1 | 1.007961117290 | 0.062997569831 |
| 0 | 3 | 2 | 1.007961117290 | 0.062997569831 |
| 1 | 2 | 1 | 1.033118880880 | 0.064569930055 |
| 1 | 3 | 1/2 | 1.016236327835 | 0.063514770490 |
| 2 | 3/2 | 1/2 | 1.102802034579 | 0.068925127161 |
| 2 | 2 | 1 | 1.070610556331 | 0.066913159771 |
| 3 | 2 | 1 | 1.164481052930 | 0.072780065808 |
| 3 | 3 | 2 | 1.074426387216 | 0.067151649201 |
| 3 | 3/2 | 1/2 | 1.249674041640 | 0.078104627602 |

For every p = 0,1,2,3 and b = 1, 2, the boundary limit (1/16)/(1-r) = 1/(16-2^p) is checked against Phi(n) at n = 1, 2, 10, 100 (all below the limit) and at n = 10^4 (strictly above 99 percent of the limit), confirming that the supremum is a non-attained limit. Divergence witnesses are checked at c > b (the m = 0 term n^{c-b}/16 exceeds 50 at n = 10^6), at p = 4 with b = 1 (harmonic), b = 1/2 (integral lower bound), and c = b with b = 2 (integral lower bound n/(b-1) > 10 zeta(3) at n = 1000), and at p = 5 (partial sum of 2^m/(m+1) exceeds 1.5e4 by m = 17).

### 4.4 Finite-horizon matrix identities and target-reduction constants

For q = 2 and J = 0..6 the exact matrix identity (T rho) = g is checked with g_j = w_{2,1}(2^j), S_0 = 1, and the right-inverse row rho_0 = sum_{m=0}^{J} 16^{-(m+1)} g_m; all exact Fractions agree. Finite rows at n = 1 are strictly increasing in J and stay below 1/(1-r), while the c = b supremum is the n -> infinity limit. The power tables are exact: q = 2 forward 16+2^p = 17, 18, 20, 24 and inverse 1/(16-2^p) = 1/15, 1/14, 1/12, 1/8; q = 3 forward 81+3^p = 82, 84, 90, 108 and inverse 1/80, 1/78, 1/72, 1/54. The comparison constant c_p^*(b) brackets all p = 0..3, b = 1..6 at width < 1e-12; selected checks: c_0^*(1) = 1 exactly, c_0^*(3) in [1.009122626436235, 1.009122626436236], c_3^*(1) in [1.061475690846086, 1.061475690846087], c_0^*(6) in [4.073313900742259, 4.073313900742260].

### 4.5 Negative and corruption controls

Ten mutated assertions are checked and rejected: 1/15 replaced by 1/16; the c = 0 polylog formula with the factor 1/16 instead of 1/(16r); zeta(2)/16 falsely placed in (0.103, 0.104); swapped interval endpoints; p = 4, b = 1 falsely bounded by 3; p = 4, c = b bounded by zeta(2); p < 4, c > b bounded by 100; p = 5 decaying row; boundary constant mutated from 1/15 to 1/14; and c_0^*(1) mutated above 1.

### 4.6 C15-L5 arithmetic relay (inherited constants only)

As a side arithmetic check, not a new C15-L5 theorem: 2/8192 - 1/4097 = 1/16781312 exactly; 4093/274945015808 > 0 exactly; with x = 1/8192, eps_c = log(1 + (e^x - 1)^2) is bracketed between 1.4902980201734589e-8 and 1.4902980201734590e-8; g(x) = 2x - eps_c lies in [2.441257220198e-4, 2.441257220198e-4] > 1/4097 = 2.440810349036e-4, with exact slack 1/(4096*4097) - eps_c >= 4.468712e-8. All exact budget identities pass.

## 5. Inherited-claim audit and scope

- The report absolute-log theorem (p = 4) is recovered exactly: K(w_{4,c}, w_{4,b}) < infinity iff b > 1 and c <= b - 1, with norm zeta(b)/16. No change to its constants.
- The report target-reduction constant c_p^*(b) = max(1, 2^{4-p} e^{-b} [b/((4-p) ln 2)]^b) is re-derived with rational enclosures; the four published sample brackets are confirmed.
- The stalled prior-wave E1 claim is completed. Its displayed c = 0 formula Li_b(2^{p-4})/(16*2^{p-4}) is confirmed for p < 4 and b >= 0, and extends by continuity to p = 4, b > 1 (where 2^{p-4} = 1 and Li_b(1) = zeta(b)). One qualification is recorded: for b < 0 and c = b the boundary row supremum is the n = 1 value (1/16) sum_{m >= 0} r^m (1+m)^{|b|}, not 1/(16-2^p); the finiteness criterion c <= b is unaffected, and all boundary formulas in Theorem 1 state b >= 0 where needed.
- The report Chief check log contains FAIL lines for C15-L4 coexistence and pressure-erratum tests, outside this lane; they do not touch the C15-L1 constants certified here. The C15-L5 relay checks above independently pass.
- **Actual-Wilson scope:** actual 4D SU(2) Wilson (R_p) for p < 4, log-defect b > 1, (R_0), (UPT), (CB0)/(CB1)/(UCA), E, and the mass gap remain `OPEN`. The theorem is exact operator algebra on dyadic rays of the abstract positive-partition class. It supplies sharp weight constants and the exact mixed-weight inversion criterion; it does not supply the actual-Wilson terminal response or any Wilson measure estimate.

## 6. Ledger status change and next targets

- **C15-L1:** OPEN (actual Wilson) -> OPEN (operator sub-lane completed and sharpened). New certified content: mixed power-log two-weight theorem (Theorem 1), exact log-gain (R_p) inversion constant (Corollary 1), forward mixed-weight map (Corollary 2), and certified rational tables with 156 PASS / 0 FAIL including ten negative controls. The actual-Wilson task remains the terminal response `(TR_{4,b}^D)` for some b > 1 (equivalently `(TR_p^D)` for some p < 4), exactly as isolated in the report target-reduction report.
- **C15-L3:** weight/operator constants refined: the exact dyadic row supremum (1.1) and boundary limits cover all mixed power-log weights, including the non-attained c = b boundary and the exact polylog c = 0 constant.
- **C15-L5:** only the arithmetic relay above; no new theorem claimed.
- **Next targets:** instantiate the mixed-weight theorem in any actual-Wilson terminal-response estimate with a log-saving defect bound; prove or obstruct `(TR_{4,b}^D)` or `(TR_p^D)`; keep all actual-Wilson targets `OPEN`.

**Credits and limits.** All inputs are internal operator-theory and positive-partition results from the C15 corpus, read only; no external source was fetched or copied. The theorem and tables are exact in the displayed abstract class; no toy, finite-model, conditional, or abstract tower result is presented as an actual 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
