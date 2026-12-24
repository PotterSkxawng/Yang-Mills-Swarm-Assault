# C15-L1: exact reduction of the actual-Wilson subquartic-or-log-defect target, the absolute-log two-weight theorem, and the failing terminal-response lemma

## Integrator card

- **Ledger item moved:** C15-L1, "Actual-Wilson (R_p) p < 4 or log-defect b > 1; prove or refute."
- **Opening/seed exploited:** the C20 dilation-defect corpus: envelope inversion and the positive nonuniformity tower; adjacent-step and two-box bridges; two-weight power/log theorems; absolute-log critical-box summability and the corrected absolute-log positive tower; the uniform all-level critical tower; and the Smith Prop. 4.32 volume-exponential audit (with the exact-RG defect identity).
- **Result -> ledger status change:** C15-L1 moves from an unanalyzed disjunction to a precise OPEN target: the disjunction is exactly equivalent to the weakest disjunct, the absolute-log defect bound (L_b^D) for b > 1; the complete absolute-log two-weight inversion theorem is proved with exact norm zeta(b)/16 iff b > 1 and c <= b-1; the shortest non-circular actual-Wilson proof chain is written with exact constants; and its single failing lemma, the terminal response (T_{4,b}^D), is isolated. Smith Prop. 4.32(d)'s only available estimate has a volume-exponential constant whose ratio to either target weight diverges on every growing-box schedule. Actual-Wilson (R_p), (L_b^D), (UPT), (CB0)/(CB1), E, and the mass gap remain OPEN; no actual-Wilson refutation is claimed.
- **Labels:** PROVED (operator algebra, target reduction, two-weight theorem, explicit towers); PROVED-CONDITIONAL (shortest actual-Wilson chain); COUNTEREXAMPLE (abstract positive-partition structural class only); ERRATUM (one displayed single-weight formula; one E-definition qualification); OPEN (actual 4D SU(2) Wilson target).
- **Exact constants:** c_p^*(b) = max(1, 2^{4-p} e^{-b} [b/((4-p) ln 2)]^b); forward (R_p)->(L_b^D) constant (16+2^p)c_p^*(b); power constants 16+2^p = 17,18,20,24 and 1/(16-2^p) = 1/15,1/14,1/12,1/8; round-trip 17/15; absolute-log inversion norm zeta(b)/16; residual-to-defect log norm 32 (supremum, not attained); Smith barrier exponent 32 E_* S_K^4 with lower bound 32*81^K - K > 2500 for every K >= 1 in the L=3,s=2,gamma=4,E_*=1,d=1 case.
- **Files:** `REPORT.md` (this file), `checks.py`, `checks.log`, `CLAIM.md`.
- **One-line public summary:** The subquartic-or-log-defect actual-Wilson target reduces exactly to an absolute-log defect bound b > 1; the absolute-log two-weight inverse has exact norm zeta(b)/16; and Smith's only available terminal estimate fails the required terminal-response lemma on every growing-box schedule.
- **Reproducibility:** `python3 checks.py` is pure Python 3 stdlib, deterministic, reads no files; `checks.log` records SUMMARY: PASS=163 FAIL=0.

## 1. Setting, targets, and convention

Let L >= 2, a > 0, 0 <= upsilon < a, gamma := a - upsilon > 0, and x_K := L^{-gamma K}. Let S be a side class in [1,infinity) closed under S -> 2S. For each cutoff depth r and S in S let Z_r(S) > 0, assume the thermodynamic pressure F_r := lim_{S->infinity} S^{-4} log Z_r(S) exists, and put

    G_r(S) := log Z_r(S) - F_r S^4 = o(S^4),    rho_{N,K}(S) := G_N(S) - G_K(S),
    D_r(S) := 16 log Z_r(S) - log Z_r(2S),    (T rho)(S) := 16 rho(S) - rho(2S).

Because 16 F_r S^4 - F_r (2S)^4 = 0, the exact dilation identity is

    D_N(S) - D_K(S) = 16 rho_{N,K}(S) - rho_{N,K}(2S) = (T rho_{N,K})(S).        (1.1)

For b real and S >= 1 define the absolute-log weight

    w_b(S) := S^4 / [log_2(2S)]^b,    L(S) := log_2(2S).

The candidate targets are:

- (R_p): there is C_p < infinity such that |rho_{N,K}(S)| <= C_p S^p x_K for all N >= K >= 1 and S in S (some fixed 0 <= p < 4);
- (R_p^D): the same with |D_N(S) - D_K(S)| on the left;
- (L_b): |rho_{N,K}(S)| <= C w_b(S) x_K for all N >= K >= 1, S in S;
- (L_b^D): |D_N(S) - D_K(S)| <= C w_b(S) x_K for all N >= K >= 1, S in S.

The ledger's "log-defect b > 1" is read as (L_b^D) for some fixed b > 1 (defect-level). The residual-level reading (L_b) is strictly stronger; the two readings have the same threshold b > 1 (Theorem 2 and the factor-32 comparison below). We write T_L1 for the actual-Wilson disjunction

    T_L1 := [there exists 0 <= p < 4 such that (R_p)] OR [there exists b > 1 such that (L_b^D)].

## 2. Theorem 1 (target reduction; PROVED)

**Theorem 1.** Fix 0 <= p < 4 and b > 0. Put q := 4 - p and

    c_p^*(b) := sup_{S >= 1} S^{p-4} [log_2(2S)]^b
              = max(1, 2^q e^{-b} [b/(q ln 2)]^b).        (2.1)

The maximum is attained at S = 1 when b <= q ln 2 and at S_* = exp(b/q - ln 2) > 1 when b > q ln 2. Consequently:

1. (R_p) implies (L_b^D) with constant C_D <= (16+2^p) c_p^*(b) C_p, and this constant is sharp on the real side class [1,infinity) (choose rho(S) = C_p S^p and rho(2S) = -C_p (2S)^p for the extremal row, and S maximizing (2.1)). (R_p^D) implies (L_b^D) with the same formula using C_p^D.
2. Conversely, for every b > 1 there is a positive canonical family on S = {2^j 3^k : j >= 0, k >= 1} satisfying (L_b^D) with C_D = 1 and violating (R_p) for every 0 <= p < 4, including (R_0). Hence (L_b^D), b > 1, is strictly weaker than any (R_p), p < 4.
3. Therefore, for actual Wilson, T_L1 is equivalent to (L_b^D) for some b > 1. Proving (R_p) for one p < 4 is strictly stronger than the weakest sufficient target; proving (L_b^D) for one b > 1 is exactly the minimal target.

**Proof of (2.1).** Write S = e^v (v >= 0) and q = 4 - p > 0. Then S^{-q} [log_2(2S)]^b = e^{-q v} (1 + v/ln 2)^b. Its logarithmic derivative in v is

    -q + b / [(1 + v/ln 2) ln 2],

which is positive for v < b/q - ln 2 and negative after. If b <= q ln 2 the maximum on v >= 0 is at v = 0 and equals 1. If b > q ln 2 the unique interior maximum is at v_* = b/q - ln 2, where 1 + v_*/ln 2 = b/(q ln 2) and

    e^{-q v_*} (b/(q ln 2))^b = e^{-b} 2^q [b/(q ln 2)]^b.

These two cases are exactly (2.1). For part 1, (1.1) and (R_p) give |D_N-D_K| <= 16 C_p S^p x_K + C_p (2S)^p x_K = (16+2^p) C_p S^p x_K <= (16+2^p) c_p^*(b) C_p w_b(S) x_K. Sharpness is the two-row extremal: at a fixed S, setting rho(S) = C_p S^p and rho(2S) = -C_p (2S)^p gives |(T rho)(S)| = (16+2^p) C_p S^p; multiplying by S^{p-4}L(S)^b and maximizing gives (2.1). Part 2 is the explicit tower of Theorem 5 of the C20 absolute-log family: on S = {2^j 3^k}, define Z_r(3^k) = exp(h_k 1_{k<r}) with h_k = 1/[16(1+8k/5)^b], and Z_r(2^j 3^k) = 1 for j >= 1. Then F_r = 0, G_r = o(S^4), and for S = 3^k, K <= k < N, D_N(S)-D_K(S) = 16 h_k = [1+8k/5]^{-b}; elsewhere it is 0. Since log_2 3 < 8/5 (exact 3^5 = 243 < 256 = 2^8), 16 h_k <= w_b(3^k) x_K for every K <= k, so (L_b^D) holds with C_D = 1 for every b > 0. At S = 3^k, K = k, N = k+1, the ratio to (R_p) is 3^{(4-p)k}/[1+8k/5]^b -> infinity for every p < 4 and every fixed b > 0 (including p = 0). Part 3 is parts 1 and 2. QED.

Sample values of c_p^*(b) (exact rational enclosures in checks.log): c_0^*(1) = 1 (so (R_0) implies (L_1^D) with sharp constant 17); c_0^*(3) in [1.009122626436235, 1.009122626436236]; c_3^*(1) in [1.061475690846086, 1.061475690846087]; c_0^*(6) in [4.073313900742259, 4.073313900742260].

## 3. Theorem 2 (complete absolute-log two-weight theorem; PROVED)

On a dyadic orbit S_j = 2^j S_0 with S_0 in [1,2), write lambda := 1 + log_2 S_0 in [1,2) and n := j + lambda >= 1. Then

    w_b(S_j) = 16^j S_0^4 / (j + lambda)^b,    w_c(S_j) = 16^j S_0^4 / (j + lambda)^c.

Let T be the dilation operator (Tf)_j = 16 f_j - f_{j+1}, and let X_{w_b} be the weighted sup space with norm sup_j |f_j|/w_b(S_j). The right inverse series is

    (Ug)_j = sum_{m>=0} 16^{-(m+1)} g_{j+m}.        (3.1)

Its exact cross-weight norm is

    K(w_c, w_b) := sup_{S_0 in [1,2), j>=0} (1/w_c(S_j)) sum_{m>=0} 16^{-(m+1)} w_b(S_{j+m})
                 = (1/16) sup_{n in [1,infinity)} n^c sum_{m>=0} (n+m)^{-b}.        (3.2)

**Theorem 2.** For every real b, c:

    K(w_c, w_b) < infinity  <==>  b > 1 and c <= b - 1,        (3.3)

and in that case K(w_c, w_b) = zeta(b)/16, attained at j = 0, S_0 = 1 (n = 1) by g = w_b. For b > 1 and c = b - 1 this is the one-log loss; for any c <= b - 1 it is the exact residual-row norm from a defect bound in w_b to a residual bound in w_c. In particular:

1. (L_b^D) with constant C_D and b > 1 implies (L_c) with constant C_D zeta(b)/16 for every c <= b - 1. At c = b - 1 this is the exact one-log-loss residual bound; at c = 0 it is a quartic residual bound with constant C_D zeta(b)/16.
2. At c = b the norm is infinite for every b: the single-weight absolute-log space is injective non-surjective. So a defect bound in w_b never inverts to a residual bound with the same log exponent; one full logarithm is lost in the exponent when c = b - 1 and more is lost when c < b - 1.
3. A residual bound (L_b) with b > 1 implies the defect bound (L_b^D) with exact sharp factor sup_{S>=1} 16[1 + (L(S)/(L(S)+1))^b] = 32 (not attained; the ratio tends to 32 as S -> infinity).
4. In dyadic-envelope form, (L_b^D) is equivalent to H(epsilon^{(b)}) < infinity for epsilon_j(S_0) = (j + lambda)^{-b}, with exact envelope norm H(epsilon^{(b)}) = zeta(b) and exact residual constant H/16. The threshold b > 1 is exact: for b <= 1 the row series diverges for every c.

**Proof.** By (3.2) it suffices to study phi(n) := n^c sum_{m>=0} (n+m)^{-b} for n >= 1. If b <= 1 the series diverges termwise for every n, so K = infinity for every c. Assume b > 1.

- If c <= b - 1: since n >= 1, n^c <= n^{b-1}. Hence phi(n) <= n^{b-1} sum_{m>=0}(n+m)^{-b} =: h_b(n). By the tail-ratio monotonicity lemma (Laplace representation and monotone likelihood ratio, already PROVED in the C20 two-weight report; independently rechecked in checks.log S2 for b = 2,3,4,5), h_b(n) is strictly decreasing for n >= 1 with h_b(1) = zeta(b) and limit 1/(b-1). Therefore phi(n) <= zeta(b) for every n >= 1, with equality at n = 1. Thus K = zeta(b)/16, attained at j = 0, S_0 = 1. For c = b - 1, h_b is exactly the sharp row; for c < b - 1 the inequality is strict for n > 1 but the n = 1 row still gives zeta(b)/16.
- If c > b - 1: the integral comparison sum_{m>=0}(n+m)^{-b} >= integral_n^infinity x^{-b} dx = n^{1-b}/(b-1) gives phi(n) >= n^{c+1-b}/(b-1) -> infinity as n -> infinity (n can be made arbitrarily large by taking S_0 = 1 and j -> infinity). Hence K = infinity.

Part 1 is (3.1) applied to g = D_N-D_K = T rho with the canonical tail: iterating rho(S) = (1/16)E(S) + (1/16)rho(2S) and using rho = o(S^4) gives |rho(S)| <= K(w_c,w_b) C_D w_c(S) x_K = (zeta(b)/16) C_D w_c(S) x_K. Parts 2 and 3 are the two cases c = b and the direct triangle estimate

    |(T rho)(S)| <= 16 C w_b(S) x_K + C w_b(2S) x_K = C w_b(S) x_K 16[1 + (L(S)/(L(S)+1))^b],

with sup 32. Part 4 is the envelope identity of the C20 inversion theorem applied to epsilon_j(S_0) = w_b(2^j S_0)/(2^j S_0)^4 = (j + lambda)^{-b}; its supremum over S_0 and j is h_b(1) = zeta(b) and the exact residual norm is H/16. QED.

## 4. Theorem 3 (shortest actual-Wilson proof chain and exact constants; PROVED-CONDITIONAL)

Let A_N^W be the exact-shooting Wilson action at cutoff depth N, B^{N-K} the exact block pushforward, and

    W_{N,K} := B^{N-K} A_N^W - A_K^W,    A_K^W + W_{N,K}.

Smith's Step 2 common-layer contraction (quoted and used in the prior bridge audit) gives a constant A_0, independent of N, K, S, h, with

    ||W_{N,K}||_* <= x_K <= A_0 L^{-gamma K}.        (4.1)

The exact block-RG defect invariance (PROVED algebra; normalization c = 1 in the Wilson pushforward) gives log Z_N(S) = log Z_K^{(A_K^W+W_{N,K})}(S), hence

    D_N(S) - D_K(S) = D_{K,W_{N,K}}(S) - D_K(S),        (4.2)

where D_{K,W}(S) is the defect (1.1) of the terminal action A_K^W + W. Define the terminal response hypotheses, for fixed b > 1 or fixed p < 4:

    (TR_{4,b}^D): there is C_T < infinity such that for all K, all W in the ||.||_* ball,
        all S in S:  |D_{K,W}(S) - D_K(S)| <= C_T ||W||_* w_b(S);
    (TR_p^D): the same with S^p in place of w_b(S).

The sequence versions (TR_{4,b}^{seq}), (TR_p^{seq}) restrict (4.2) to W = W_{N,K} and bound by C_T w_b(S) L^{-gamma K} or C_T S^p L^{-gamma K}; they are equivalent to the target by (4.1)-(4.2).

**Theorem 3 (shortest chain).**

1. (TR_{4,b}^D) together with (4.1)-(4.2) implies (L_b^D) with exact constant C_D = A_0 C_T; via Theorem 2 it implies (L_c) for every c <= b - 1 with constant zeta(b) A_0 C_T / 16. In particular (L_{b-1}) has constant zeta(b) A_0 C_T/16.
2. (TR_p^D) together with (4.1)-(4.2) implies (R_p^D) with C_p^D = A_0 C_T, hence (R_p) with C_p = A_0 C_T/(16-2^p) by canonical inversion, and hence (L_b^D) for every b > 0 with constant (16+2^p)c_p^*(b) A_0 C_T/(16-2^p).
3. Conversely, any actual-Wilson proof of (L_b^D) or (R_p^D) yields the corresponding sequence response on W_{N,K} by (4.2); no stronger norm-ball statement is needed for the target itself. Therefore (TR_{4,b}^{seq}) is exactly (L_b^D), and (TR_{4,b}^D) is a convenient sufficient norm-ball version.
4. The chain has three named inputs only: Smith Step 2 (4.1), the exact identity (4.2), and one terminal response hypothesis (TR). It does not use (UPT), (CB0), (CB1), E, or any reference seed, so it is non-circular. For actual Wilson, (4.1)-(4.2) are available; (TR_{4,b}^D), (TR_p^D), and the sequence versions are OPEN. The precise failing lemma for C15-L1 is the terminal response hypothesis in either the b > 1 or p < 4 form.

**Proof.** Substitute (4.1) into (TR_{4,b}^D): |D_N-D_K| <= C_T ||W_{N,K}||_* w_b(S) <= A_0 C_T w_b(S) L^{-gamma K}, which is (L_b^D). Theorem 2 gives part 1. For part 2, (TR_p^D) gives |D_N-D_K| <= A_0 C_T S^p L^{-gamma K}, i.e. (R_p^D) with C_p^D = A_0 C_T; the canonical inversion lemma (x_K = L^{-gamma K}, sum_{j>=0} 16^{-(j+1)} (2^j)^p = 1/(16-2^p)) gives (R_p) with 1/(16-2^p), and Theorem 1 gives (L_b^D). Part 3 is (4.2). Part 4 is the list of assumptions used. QED.

## 5. Theorem 4 (the failing lemma: Smith Prop. 4.32 is volume-exponential; PROVED arithmetic + source audit)

The only available actual-Wilson terminal estimate is Smith Prop. 4.32(b)/(d), as quoted and audited in the prior bridge audit:

    |D_N(h;S) - D_K(h;S)| <= C_B(S,h) e^{-dK},        (5.1)

with proof constants

    C_S = C(1+S^4) e^{E_* S^4} (A_0^{Sm}+2),    ell_{S,h} <= e^{-E_* S^4},
    C_B(S,h) = 16 ell_{S,h}^{-1} C_S + ell_{2S,h}^{-1} C_{2S}.

Since ell_{S,h} <= e^{-E_* S^4}, the definition of C_B gives the exact lower bound

    C_B(S,h) >= ell_{2S,h}^{-1} C_{2S} >= C(A_0^{Sm}+2)(1+16S^4) e^{32 E_* S^4}.        (5.2)

**Theorem 4 (Smith barrier).** Let L >= 2, s > 1, gamma > 0, and set S_K := L^{(s-1)K}, x_K := L^{-gamma K}. For every p < 4, every b > 0, and every positive constants E_*, d:

1. The ratio of the Smith upper bound (5.1) to the power target C_p S_K^p L^{-gamma K} satisfies

    log R_K^{power} >= const + 32 E_* S_K^4 - dK + gamma K ln L - p(s-1)K ln L + log(1+16S_K^4) -> infinity.        (5.3)

2. The ratio to the absolute-log target C_D w_b(S_K) L^{-gamma K} satisfies

    log R_K^{log} >= const + 32 E_* S_K^4 - dK + gamma K ln L - 4(s-1)K ln L
                       + b ln(log_2(2S_K)) + log(1+16S_K^4) -> infinity.        (5.4)

3. In the representative calibration L = 3, s = 2, gamma = 4, E_* = 1, d = 1 (S_K = 3^K), both lower bounds are at least 32*81^K - K + log(1+16*81^K), which is strictly greater than 2500 for every K >= 1 and strictly increasing in K; this holds for every p < 4 and every b > 0 simultaneously.

**Proof.** Since 32 E_* S_K^4 = 32 E_* L^{4(s-1)K} grows exponentially in K, while the subtracted terms dK, (p(s-1) - gamma)K ln L, (4(s-1)-gamma)K ln L, and b log_2(2S_K) grow at most linearly in K, the exponential term dominates and both log ratios tend to +infinity. For the calibration, gamma - 4(s-1) = 0 and gamma - p(s-1) = 4 - p > 0, so dropping positive terms leaves 32*81^K - K + log(1+16*81^K) > 2500 for K >= 1, with strict increase because 32(81^{K+1}-81^K) > 1. QED.

**Logical scope of Theorem 4.** The lower bound (5.2) is on Smith's displayed upper-bound constants, not on the actual Wilson defect. Theorem 4 proves that Smith Prop. 4.32(b)/(d) cannot yield C15-L1 in either form on growing boxes; it does not prove that actual Wilson violates (R_p) or (L_b^D). Combined with the prior audit of Balaban (B3)-(B4), Smith Sections 7-11, and the surface-excess route (all volume-exponential, without uniform K-decay, or with cutoff-growing coefficients), no currently available actual-Wilson estimate supplies the terminal response of Theorem 3. Smith's bound is perfectly consistent at fixed S (it decays like e^{-dK} there); the failure is exactly uniformity in growing S_K.

## 6. Theorem 5 (explicit structural counterexample; COUNTEREXAMPLE in the abstract positive-partition class)

Let S = {1,2,3,...}, closed under S -> 2S. For r >= 1 and S in S define

    G_r(S) := (1/16) 1_{S = 3^m, 1 <= m < r},    Z_r(S) := exp(G_r(S)),    F_r := 0.

Then for each fixed r, G_r has finite support and F_r = 0 is the exact thermodynamic pressure, so G_r = o(S^4) is canonical. Because every 3^m is odd and 2 times an integer cannot equal an odd power of 3,

    D_r(S) = 16 G_r(S) - G_r(2S) = 1_{S = 3^m, 1 <= m < r},        D_r(S) in {0,1}.

For N > K, rho_{N,K}(S) = (1/16) 1_{S=3^m, K <= m < N}, D_N-D_K = 1_{S=3^m, K <= m < N}, and (1.1) holds identically. With L = 3, gamma = 4, x_K = 3^{-4K}, the tower satisfies all of:

- positivity Z_r(S) > 0, finite side support at each r, canonical subtraction, exact RG defect algebra;
- (R_4) with exact sharp constant 1/16, and (R_4^D) with exact sharp constant 1;
- the terminal density bound |rho_{N,K}(S)| <= (1/16) S^4 x_K for all S and 1/(16 S_K^4) = x_K/16 <= x_K;
- D_N(S) in {0,1} uniformly in N, S.

Nevertheless, at the critical boxes S_K = 3^K, x_K = 3^{-4K}, with N = K+1:

    |D_{K+1}(S_K) - D_K(S_K)| / (S_K^p x_K) = 3^{(4-p)K} -> infinity    for every p < 4,
    |D_{K+1}(S_K) - D_K(S_K)| / (w_b(S_K) x_K) = (1 + K log_2 3)^b -> infinity    for every b > 0.

Thus this single tower violates every (R_p), p < 4 (including (R_0)), and every (L_b^D), b > 0 (including every b > 1), while satisfying positivity, canonicality, bounded defect, exact-RG compatibility, (R_4), (R_4^D), and the terminal density bound. It refutes any derivation of T_L1 from those abstract structural hypotheses alone. It is not an actual 4D SU(2) Wilson measure and does not refute actual-Wilson (R_p) or (L_b^D). The absolute-log positive tower used in Theorem 1(2) (where the bound holds with C_D = 1 but every p < 4 fails) supplies the complementary strictness example.

## 7. Inherited-claim audit and errata

All inherited constants and proof steps used above were rechecked. Confirmed exact: 16+2^p = 17,18,20,24 and 1/(16-2^p) = 1/15,1/14,1/12,1/8 for p = 0,1,2,3 with round-trip 17/15; p = 4 resonance and the finite-window inverse 16^{-(l-j+1)}; envelope inversion H(epsilon)/16; the zeta(b)/16 log norm and b > 1 threshold; the coexistence/critical-tower constants (R_4) and (R_4^D); the absolute-log tower bound C_D = 1 with critical increments 1/(1+8k/5)^b and harmonic divergence at b = 1; the C_B(S,h) lower bound (5.2) and its volume-exponential divergence; and the transfer-threshold tables s_max(p). The checks also confirm the two-box/two-state constants used in the kernel tails (2/137, 1/4097, 1/8192 only as inherited context; not used in the proofs above).

Two qualifications/errata were found:

1. **Erratum (display only): single-weight absolute-log K_j in the C20 absolute-log classification.** The displayed formula "K_j(w_abs) = h(j+c)/16" for h(n) = n^{b-1} sum_{m>=0}(n+m)^{-b} is missing the factor n = j+c. The correct identity is

    K_j(w_abs^{(b)}) = (1/16) sum_{m>=0} ((j+c)/(j+c+m))^b
                      = (1/16)(j+c)^b sum_{m>=0}(j+c+m)^{-b}
                      = ((j+c)/16) h(j+c).        (7.1)

The conclusion K(w_abs^{(b)}) = infinity for every b > 0 stands: for b > 1, (7.1) is at least (j+c)/(16(b-1)) -> infinity; for b <= 1 the term series diverges. The cross-weight norm from w_abs^{(b)} to w_abs^{(b-1)}, which is the value actually used by consumers, is unaffected: it is h(j+c)/16 <= zeta(b)/16, as proved independently in Theorem 2 for every c <= b-1. Check S6.earlier report verifies ratio 2 at n = 2 (actual 0.161231 vs displayed 0.080616).

2. **Definition qualification: one-sided versus two-sided seed E.** The prior bridge audit defines E as D_N(h; ell_0) <= 2/137 for all N >= K_0 (one-sided), while the C20 dossier uses |D_N(ell_0)| <= 2/137 (two-sided). Under the one-sided definition the quantitative cutoff "D_infinity(ell_0) < 2/137 implies D_N(ell_0) <= 2/137" is correct as stated. Under the two-sided definition it needs |D_infinity(ell_0)| < 2/137 (strict) and |D_N - D_infinity| <= epsilon before concluding |D_N| <= 2/137; the hypothesis D_infinity < 2/137 alone is insufficient. Counterexample: G_r := -1/15, Z_r := exp(-1/15) > 0, F_r := 0; then T G = -1 = D_r, G = o(S^4), (R_0^D) holds with C = 0, and D_infinity = -1 < 2/137 while |D| = 1 > 2/137. This is an E-consumer qualification only; it does not affect the C15-L1 defect bounds.

No other errors were found in the seed statements used by Theorems 1-5; the displayed proof-parenthetical slips in the C20 positive-tower classification do not affect the final criteria, which were re-derived independently here.

## 8. Certified computation and ledger status

`checks.py` (pure Python 3 stdlib, deterministic, reads no files) was run to `checks.log`: **SUMMARY: PASS=163 FAIL=0**, exit 0. Sections: S0 rational enclosures for ln 2, e, ln 3, zeta(2..5) and exact log_2(3) bounds; S1 the exact c_p^*(b) formula, 24 rational interval samples, Decimal cross-checks, monotonicity and power constants; S2 the two-weight theorem sample brackets K(n;c,b) for b = 2..5, admissible/supercritical cases, harmonic grouping, weight identities and factor-32 norm; S3 finite-window T_J inverse and kernel/power rows; S4 exact verification of the odd-anchor tower on integer sides up to S = 2999 and all failure ratios, plus the C20 absolute-log b = 1 sharp tower; S5 integer lower bounds proving the Smith barrier ratios exceed 2500 and increase; S6 the two errata and the two-sided cutoff arithmetic.

**Ledger status change for C15-L1:** OPEN -> OPEN (reduced and sharpened). The item is now exactly the absolute-log defect target (L_b^D) for b > 1, with the complete absolute-log two-weight theorem proved and the single failing actual-Wilson lemma isolated as the terminal response (TR_{4,b}^D) (or its p < 4 analogue). Smith Prop. 4.32(b)/(d), Balaban (B3)-(B4), Smith Sections 7-11, and the surface-excess route do not supply it; no actual-Wilson input in the audited corpus does. Actual-Wilson (R_p), (L_b^D), (R_0), (T_p), (UPT), (CB0)/(CB1), E, and the mass gap remain OPEN. No Clay-level claim is made.

**Credits and limits.** All seed inputs are internal C20/report corpus results, read-only; no external source was fetched or copied. The operator, two-weight, tower, and barrier statements are exact in their displayed classes (abstract positive-partition for all towers/counterexamples). The only actual-Wilson statements are conditional on the quoted Smith Step 2 and the open terminal response; no toy, finite-model, or abstract tower is presented as an actual 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
