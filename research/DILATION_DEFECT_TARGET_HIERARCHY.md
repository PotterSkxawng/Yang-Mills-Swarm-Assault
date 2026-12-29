# C15-L1: target-weight hierarchy, sharp boundary towers, and the shortest actual-Wilson defect chain

## Integrator card

- **Ledger item moved:** C15-L1, "Actual-Wilson (R_p) p < 4 or log-defect b > 1; prove or refute."
- **Opening/seed exploited:** the previous C15 target reduction of the disjunction to the absolute-log defect bound and its terminal-response failing lemma; the all-subexponential Smith constant obstruction; the envelope/log constants of the weighted-ray theorem; the odd-anchor positive tower; and the endpoint power tower. All actual-Wilson inputs in the quoted chain remain OPEN.
- **Result -> ledger status change:** C15-L1 moves from a reduced open target to an exact target-weight classification plus a complete shortest conditional chain. (i) The power branch, the log branch, the simultaneous all-log branch, and the endpoint p=0 branch are separated by explicit canonical positive towers with exact constants 1 (defect) and 1/16 (residual) on odd anchors S_m = 3^m, x_K = 3^{-4K}. (ii) The power tower T_{p0} has exact valid power-exponent set [p0, infinity) for every p0 in [0,4], so no (R_p) with p < 4 implies any (R_{p'}) with p' < p and p = 4 is the exact boundary. (iii) The log tower T^{log}_{b0} satisfies (L_b^D) with constant 1 iff b <= b0 and fails every (R_p), p < 4; the boundary tower T^{log}_1 satisfies (L_1^D) but fails all (L_b^D), b > 1, and all (R_p), p < 4. (iv) The all-log tower T^inf satisfies (L_b^D) for every b > 0 with explicit finite constants yet fails every (R_p), p < 4, proving strictly that union_{p<4}(R_p) is a strict subset of intersection_{b>0}(L_b^D). (v) The endpoint tower satisfies every (R_p), p > 0, simultaneously yet fails (R_0). (vi) The shortest actual-Wilson chain has only three inputs (terminal activity smallness, exact block-RG defect identity, and a terminal response hypothesis); its precise failing lemma is the terminal response (TR_{4,b}^D) or (TR_p^D). Smith's displayed estimate fails it on every growing-box schedule with S_K^4/K -> infinity under any weight with log w(S) = o(S^4). Actual 4D SU(2) Wilson targets remain OPEN.
- **Labels:** PROVED (operator algebra, hierarchy theorem, exact tower identities, schedule-strengthened Smith obstruction); PROVED-CONDITIONAL (shortest actual-Wilson chain); COUNTEREXAMPLE (abstract positive-partition class towers and separators only); ERRATUM (inherited c_p^*(b) closed-form overestimate for b < (4-p) ln 2, repaired piecewise; display rounding of two inherited sample brackets); OPEN (all actual 4D SU(2) Wilson targets).
- **Exact constants:** forward 16+2^p = 17, 18, 20, 24 and inverse 1/(16-2^p) = 1/15, 1/14, 1/12, 1/8 for p = 0, 1, 2, 3; round trip 17/15; log comparison c_p^*(b) = 1 if b <= (4-p) ln 2 and c_p^*(b) = 2^{4-p} e^{-b} [b/((4-p) ln 2)]^b if b > (4-p) ln 2; log inversion norm zeta(b)/16; Smith lower bound C_B(S,h) >= C(A_0+2)(1+16S^4) e^{32 E_* S^4}; tower defect constants 1, residual constants 1/16; log tower weights L_m = 1 + m log_2 3; all-log tower a_m = 2^{-floor(sqrt(m))}; endpoint tower a_m = m 3^{-4m}.
- **Files:** REPORT.md, checks.py, checks.log (pure Python 3 stdlib, deterministic, reads no files, SUMMARY: PASS=194 FAIL=0), CLAIM.md.
- **One-line public summary:** The subquartic-or-log defect target admits an exact sharp hierarchy of power, log, all-log and endpoint towers, and its shortest actual-Wilson proof chain fails at one isolated terminal-response lemma that the only available volume-exponential estimate cannot supply on growing boxes.
- **Reproducibility:** `python3 checks.py > checks.log` from the slot directory; `checks.log` records SUMMARY: PASS=194 FAIL=0.

## 1. Setting, targets, and exact identities

Let L >= 2, a > 0, 0 <= upsilon < a, gamma := a - upsilon > 0, and x_K := L^{-gamma K}. Let S be a side class in [1, infinity) closed under S -> 2S. For each cutoff depth r and S in S let Z_r(S) > 0, assume F_r := lim_{S -> infinity} S^{-4} log Z_r(S) exists, and put

    G_r(S) := log Z_r(S) - F_r S^4 = o(S^4),
    rho_{N,K}(S) := G_N(S) - G_K(S),
    D_r(S) := 16 log Z_r(S) - log Z_r(2S),
    (T rho)(S) := 16 rho(S) - rho(2S).

Because 16 F_r S^4 - F_r (2S)^4 = 0, the exact dilation identity is

    D_N(S) - D_K(S) = 16 rho_{N,K}(S) - rho_{N,K}(2S) = (T rho_{N,K})(S).        (1.1)

The targets are:

- (R_p): |rho_{N,K}(S)| <= C_p S^p x_K for all N >= K >= 1 and S in S (0 <= p < 4);
- (R_p^D): |D_N(S) - D_K(S)| <= C_p^D S^p x_K for all N >= K >= 1 and S in S;
- (L_b^D): |D_N(S) - D_K(S)| <= C w_b(S) x_K with w_b(S) := S^4 / [log_2(2S)]^b (b > 0);
- (L_b): |rho_{N,K}(S)| <= C w_b(S) x_K;
- (R_4), (R_4^D): the same as (R_p), (R_p^D) at p = 4;
- T_L1 := [there exists 0 <= p < 4 with (R_p)] OR [there exists b > 1 with (L_b^D)].

All towers and separators below live in the abstract positive-partition class with F_r = 0, finite support at each fixed r, and Z_r = exp(G_r) > 0. They are not 4D SU(2) Wilson measures.

## 2. Shortest actual-Wilson proof chain and the precise failing lemma

For actual Wilson let A_N^W be the exact-shooting Wilson action at cutoff depth N, B^{N-K} the exact block pushforward, and

    W_{N,K} := B^{N-K} A_N^W - A_K^W,    A_K^W + W_{N,K}.                          (2.1)

The quoted Smith Step 2 common-layer contraction gives a constant A_0, independent of N, K, S, h, with

    ||W_{N,K}||_* <= x_K <= A_0 L^{-gamma K}.                                     (2.2)

Exact block-RG defect invariance (normalization c = 1 for the Wilson pushforward) gives log Z_N(S) = log Z_K^{(A_K^W + W_{N,K})}(S), hence

    D_N(S) - D_K(S) = D_{K,W_{N,K}}(S) - D_K(S),                                  (2.3)

where D_{K,W}(S) is the defect (1.1) of the terminal action A_K^W + W.

**Definition (terminal response).** For fixed b > 1 or fixed p < 4:

- (TR_{4,b}^D): there is C_T < infinity such that for all K, all W with ||W||_* finite (or in the stated norm ball), and all S in S,

      |D_{K,W}(S) - D_K(S)| <= C_T ||W||_* w_b(S).

- (TR_p^D): the same with S^p in place of w_b(S).
- (TR_{4,b}^{seq}), (TR_p^{seq}): restrict to W = W_{N,K} and bound by C_T w_b(S) x_K or C_T S^p x_K.

**Theorem 1 (shortest chain; PROVED-CONDITIONAL on the terminal response).**

1. (TR_{4,b}^D) together with (2.2)-(2.3) implies (L_b^D) with exact constant C_D = A_0 C_T. Via the inherited absolute-log inversion theorem, it implies (L_c) for every c <= b-1 with constant zeta(b) A_0 C_T / 16.
2. (TR_p^D) together with (2.2)-(2.3) implies (R_p^D) with C_p^D = A_0 C_T; canonical inversion gives (R_p) with C_p = A_0 C_T / (16 - 2^p); and the comparison (R_p) -> (L_b^D) gives, for every b > 0,

      C_D <= (16 + 2^p) c_p^*(b) A_0 C_T / (16 - 2^p),
      c_p^*(b) := sup_{S >= 1} S^{p-4} [log_2(2S)]^b
                = 1                              if b <= (4-p) ln 2,
                = 2^{4-p} e^{-b} [b / ((4-p) ln 2)]^b   if b > (4-p) ln 2.

(The piecewise form is the correct value of the displayed supremum; see the formula erratum in Section 3.)

3. Conversely, any actual-Wilson proof of (L_b^D) or (R_p^D) yields the corresponding sequence response on W_{N,K} by (2.3). Therefore (TR_{4,b}^{seq}) is equivalent to (L_b^D), and (TR_{4,b}^D) is a sufficient norm-ball version; no stronger statement is needed.

4. The chain has exactly three inputs: (2.2), (2.3), and one terminal response hypothesis. It does not use (UPT), (CB0), (CB1), E, or any reference seed, so it is non-circular. For actual Wilson, (2.2)-(2.3) are available from the exact-shooting bookkeeping; (TR_{4,b}^D), (TR_p^D), and their sequence versions are OPEN. The precise failing lemma for C15-L1 is the terminal response hypothesis in either the b > 1 or p < 4 form.

**Proof.** Substitute (2.2) into (TR_{4,b}^D): |D_N(S)-D_K(S)| <= C_T ||W_{N,K}||_* w_b(S) <= A_0 C_T w_b(S) L^{-gamma K}, which is (L_b^D). Inversion of (1.1) on a dyadic ray for w_b with b > 1 has exact cross-weight norm zeta(b)/16, proving the residual consequence. Part 2 is identical at the defect level; the canonical inversion constant is sum_{m>=0} (2^p/16)^{m+1} = 1/(16-2^p), and c_p^*(b) is obtained by maximising e^{-qv}(1+v/ln 2)^b with q = 4-p, v = ln S >= 0: the maximiser is v = 0 if b <= q ln 2 and v = b/q - ln 2 otherwise, giving the displayed formula. Part 3 is (2.3). Part 4 lists the assumptions used. QED.

For p = 0, 1, 2, 3 the exact constants are:

| p | forward 16+2^p | inverse 1/(16-2^p) | round trip |
|---:|---:|---:|---:|
| 0 | 17 | 1/15 | 17/15 |
| 1 | 18 | 1/14 | 9/7 |
| 2 | 20 | 1/12 | 5/3 |
| 3 | 24 | 1/8 | 3 |

## 3. Inherited-claim audit and schedule-strengthened Smith obstruction

The only available actual-Wilson terminal estimate is Smith Prop. 4.32(b)/(d):

    |D_N(h;S) - D_K(h;S)| <= C_B(S,h) e^{-dK},                                      (3.1)

with displayed proof constants

    C_S = C(1+S^4) e^{E_* S^4} (A_0^{Sm}+2),    ell_{S,h} <= e^{-E_* S^4},
    C_B(S,h) = 16 ell_{S,h}^{-1} C_S + ell_{2S,h}^{-1} C_{2S}.

Because ell_{2S,h} <= e^{-E_*(2S)^4} = e^{-16 E_* S^4} and C_{2S} = C(1+(2S)^4) e^{E_*(2S)^4}(A_0^{Sm}+2) = C(1+16S^4) e^{16E_* S^4}(A_0^{Sm}+2), the exact lower bound (quoted in the bridge audit) is

    C_B(S,h) >= ell_{2S,h}^{-1} C_{2S} >= C(A_0^{Sm}+2)(1+16S^4) e^{32 E_* S^4}.  (3.2)

The exponent 32 = 16 + 16 is exact: the two factors are ell_{2S}^{-1} >= e^{16 E_* S^4} and e^{E_*(2S)^4} = e^{16 E_* S^4}.

**Theorem 2 (schedule-strengthened Smith constant obstruction; PROVED arithmetic on the quoted constants).** Let w:(0,infinity) -> (0,infinity) satisfy log w(S) = o(S^4) as S -> infinity. Let S_K -> infinity with S_K^4 / K -> infinity, L >= 2, x_K > 0 with log(1/x_K) = O(K), and fix any d in R. Then

    C_B(S_K,h) e^{-dK} / (w(S_K) x_K) -> infinity as K -> infinity.

In particular the displayed Smith bound cannot imply (L_b^D) for any b > 0, (R_p) for any finite p, or any bound with a weight of subexponential order (every power, every log/curved-log weight, and every weight with K(w) < infinity) along any such schedule, including all geometric schedules S_K = L^{(s-1)K}, s > 1.

**Proof.** By (3.2), taking logarithms gives

    log(C_B(S_K,h) e^{-dK} / (w(S_K) x_K))
      >= const + log(1+16 S_K^4) + 32 E_* S_K^4 - log w(S_K) - dK + log(1/x_K).

Since S_K^4/K -> infinity, we have K = o(S_K^4); log(1+16S_K^4) = O(log S_K) = o(S_K^4); log w(S_K) = o(S_K^4); dK = o(S_K^4); and log(1/x_K) = O(K) = o(S_K^4). The unique leading term is 32 E_* S_K^4 -> infinity. QED.

**Scope.** Theorem 2 is a lower bound on the displayed proof constants C_B(S,h), not on the actual Wilson defect. It proves that the quoted Smith estimate cannot supply the terminal response (TR_{4,b}^D)/(TR_p^D) on growing boxes; it does not prove that actual Wilson violates (L_b^D) or (R_p). At fixed S, (3.1) remains a cutoff-Cauchy statement with side-dependent constant and supplies no seed value.

**Inherited-claim audit.** Rechecked exactly in checks.py: 16+2^p and 1/(16-2^p) for p = 0..3, round trip 17/15, 2/137, 2/2055, 2/2329, 2/8192 - 1/4097 = 1/16781312, 2(1/8192) - 3(1/8192)^2 - 1/4097 = 4093/274945015808 > 0, zeta(2)/16 in (0.10280, 0.10282), zeta(3)/16 in (0.0751, 0.0752), zeta(4)/16 in (0.06764, 0.06765), log_2 3 in (19/12, 8/5), e in (2.71, 2.72), ln 2 in (0.693, 0.694), and c_p^*(b) samples for (p,b) = (0,1), (0,3), (3,1), (0,6).

**Erratum 1 (inherited closed-form formula; piecewise repair).** The earlier target-reduction report wrote c_p^*(b) = max(1, 2^{4-p} e^{-b} [b/((4-p) ln 2)]^b). That closed form is not the displayed supremum for every b in the range b <= (4-p) ln 2: the interior expression is the value extrapolated to the unconstrained critical point v* = b/(4-p) - ln 2 <= 0, which may exceed 1 even though the constrained maximum on v >= 0 is 1. Example: p = 0, b = 1 has q = 4 and 2^4 e^{-1} (1/(4 ln 2)) = 2.12295... > 1, while the true maximum is 1 at S = 1 (derivative at v = 0 is 1 - 4 ln 2 < 0). The correct piecewise formula is c_p^*(b) = 1 for b <= (4-p) ln 2 and c_p^*(b) = 2^{4-p} e^{-b}[b/((4-p) ln 2)]^b for b > (4-p) ln 2 (the interior value is then > 1). The earlier max formula overestimates c_p^* only when b < (4-p) ln 2, so all bounds derived from it remain valid but are not sharp in that range; the sample c_0^*(1) = 1 in the earlier report already used the correct value. No conclusion used here changes.

**Erratum 2 (display bracket only).** In the earlier target-reduction report the displayed sample brackets for c_0^*(3) and c_3^*(1) have their lower endpoints rounded up by about 1.0e-16 and 2.3e-17: the certified values are c_0^*(3) = 1.009122626436234899... and c_3^*(1) = 1.061475690846085977..., while the displayed lower endpoints were 1.009122626436235 and 1.061475690846086. The upper endpoints and all conclusions are unchanged. No other inherited constant used here has an error.

## 4. Target-weight hierarchy theorem (PROVED in the abstract positive-partition class)

The side class is all positive integers (closed under doubling). Fix L = 3, gamma = 4, x_K = 3^{-4K}. For a positive sequence a = (a_m)_{m>=1}, define the odd-anchor tower T(a) by

    G_r(S) := (a_m / 16) 1_{S = 3^m, 1 <= m < r},    Z_r(S) := exp(G_r(S)),    F_r := 0.   (4.1)

For each fixed r, G_r has finite support, so G_r = o(S^4) and F_r = 0 is the exact thermodynamic pressure. Because 3^m is odd, 2S cannot be a power of 3 for an integer S, so

    D_r(S) := 16 G_r(S) - G_r(2S) = a_m 1_{S = 3^m, 1 <= m < r},                (4.2)
    D_N(S) - D_K(S) = a_m 1_{S = 3^m, K <= m < N} for N > K,                   (4.3)
    rho_{N,K}(S) = (a_m / 16) 1_{S = 3^m, K <= m < N},                         (4.4)

and the exact identity (1.1) holds identically. Thus every tower below is a positive canonical family with exact RG defect algebra.

**Theorem 3 (target-weight hierarchy; PROVED algebra and exact comparisons; COUNTEREXAMPLE in the abstract class).**

**(a) Power tower T_{p0}.** Fix p0 in [0,4] and set a_m := 3^{-(4-p0)m}. Then for every p >= 0 and every N >= K >= 1, S:

- (R_p^D) holds iff p >= p0; at p = p0 the exact constant is C_{p0}^D = 1 (attained at S = 3^m, K = m, N = m+1 for every m).
- (R_p) holds iff p >= p0; at p = p0 the exact constant is C_{p0} = 1/16.
- For every p < p0 both (R_p^D) and (R_p) fail: at S = 3^m, K = m, N = m+1,

      |D_{m+1}(3^m) - D_m(3^m)| / (3^{pm} 3^{-4m}) = 3^{(p0-p)m} -> infinity,
      |rho_{m+1,m}(3^m)| / (3^{pm} 3^{-4m}) = 3^{(p0-p)m}/16 -> infinity.

In particular T_4 (a_m = 1) is the sharp odd-anchor boundary tower: it satisfies (R_4^D) with constant 1 and (R_4) with constant 1/16, yet violates every (R_p), p < 4, and every (L_b^D), b > 0. For p0 in (0,4), T_{p0} satisfies (R_{p0}) and every (R_p) with p > p0, hence every (L_b^D), yet violates every (R_p) with p < p0. Thus the power branch is a strict hierarchy with no minimal p < 4 and exact boundary at p = 4.

**Proof.** For S not a power of 3 both sides vanish. At S = 3^m with K <= m < N, |D diff| = a_m 3^{(p0-4)m} and |rho| = 3^{(p0-4)m}/16. Dividing by 3^{pm} 3^{-4K} = 3^{(p-4)m + 4(m-K)} (using K <= m) gives, respectively,

    defect ratio = 3^{(p0-p)m} 3^{-4(m-K)},    residual ratio = (1/16) 3^{(p0-p)m} 3^{-4(m-K)}.

If p >= p0 both exponents are <= 0, giving upper bounds 1 and 1/16; at p = p0 and K = m they equal 1 and 1/16. If p < p0, at K = m they equal 3^{(p0-p)m} and 3^{(p0-p)m}/16, which tend to infinity. QED.

**(b) Log boundary tower T^{log}_{b0}.** Fix b0 >= 0 and put L_m := 1 + m log_2 3, a_m := L_m^{-b0}. Then for every b >= 0:

- (L_b^D) holds with constant C = 1 whenever b <= b0.
- (L_b^D) fails whenever b > b0: at S = 3^m, K = m, N = m+1 the ratio equals L_m^{b-b0} -> infinity.
- Every (R_p) with p < 4 fails: at S = 3^m, K = m, N = m+1 the defect ratio is 3^{(4-p)m} / L_m^{b0} -> infinity.
- (R_4^D) holds with constant 1 and (R_4) holds with constant 1/16.

In particular T^{log}_1 is the exact b = 1 boundary tower: it satisfies (L_1^D) with constant 1 but violates every (L_b^D) with b > 1 and every (R_p) with p < 4. It therefore fails both branches of T_L1 while satisfying positivity, canonicality, exact RG compatibility, (R_4^D) and (R_4).

**Proof.** For S = 3^m with K <= m < N, |D diff| = L_m^{-b0}. By definition w_b(3^m) x_K = (3^{4m}/L_m^b) 3^{-4K} = 3^{4(m-K)}/L_m^b. Hence the (L_b^D) ratio equals 3^{-4(m-K)} L_m^{b-b0} <= L_m^{b-b0}; since L_m >= 1 this is <= 1 if b <= b0 and equals L_m^{b-b0} -> infinity if b > b0 at K = m. For p < 4, dividing a_m by 3^{pm} 3^{-4m} = 3^{-(4-p)m} gives 3^{(4-p)m}/L_m^{b0} -> infinity because 3^{(4-p)m} is exponential in m while L_m^{b0} = O(m^{b0}) is polynomial. At p = 4 the ratio is 1/L_m^{b0} <= 1 (defect) and 1/(16 L_m^{b0}) <= 1/16 (residual). QED.

**(c) All-log tower T^inf.** Put a_m := 2^{-floor(sqrt(m))}. Then:

- For every real b > 0, (L_b^D) holds with the explicit finite constant

      C_b := sup_{m>=1} L_m^b 2^{-floor(sqrt(m))}
           <= 2 * 3^b * (2b / (e ln 2))^{2b} < infinity.

- Every (R_p) with p < 4 fails: at S = 3^m, K = m, N = m+1 the ratio is 3^{(4-p)m} 2^{-floor(sqrt(m))} -> infinity.
- (R_4^D) holds with constant 1 and (R_4) with constant 1/16.

Consequently the conjunction intersection_{b>0}(L_b^D) does not imply any (R_p), p < 4. Since (R_p) with p < 4 implies (L_b^D) for every b > 0 (Theorem 1 with c_p^* finite), we obtain the exact strict inclusion

    union_{0 <= p < 4} (R_p)  is a strict subset of  intersection_{b > 0} (L_b^D).

**Proof.** For S = 3^m, K <= m < N, the (L_b^D) ratio equals 3^{-4(m-K)} L_m^b 2^{-floor(sqrt(m))} <= L_m^b 2^{-floor(sqrt(m))}. For L_m <= 3m (since log_2 3 < 2 and 1+2m <= 3m for m >= 1) and floor(sqrt(m)) >= sqrt(m)-1, this is at most 2 * 3^b * m^b 2^{-sqrt(m)}. With u = sqrt(m) >= 1, m^b 2^{-u} = u^{2b} 2^{-u}; the function u -> u^{2b} 2^{-u} has derivative u^{2b-1} 2^{-u}(2b - u ln 2), hence maximum at u = 2b/ln 2 with value (2b/(e ln 2))^{2b}. This proves the bound. For p < 4, 3^{(4-p)m} grows exponentially in m while 2^{-floor(sqrt(m))} = exp(-O(sqrt(m))) decays subexponentially, so the ratio tends to infinity. At p = 4 the ratio is a_m = 2^{-floor(sqrt(m))} <= 1 and the residual ratio is <= 1/16. QED.

**(d) Endpoint power tower T^{end}.** Put a_m := m 3^{-4m}. Then:

- For every p > 0, (R_p^D) holds with constant C_p^D := sup_{m>=1} m 3^{-pm} < infinity and (R_p) holds with constant C_p = C_p^D / 16. For integer p = 1, 2, 3, 4 one has C_p^D = 3^{-p}.
- (R_0) fails: at S = 3^m, K = m, N = m+1 the defect ratio is m -> infinity and the residual ratio is m/16 -> infinity.
- Every (L_b^D), b > 0, holds by the implication from any (R_p), p > 0.

Thus intersection_{p>0}(R_p) does not imply (R_0); the endpoint p = 0 is exact and no uniform constant across p -> 0 is claimed.

**Proof.** At S = 3^m, K <= m < N, the (R_p^D) ratio is m 3^{-4m} / (3^{pm} 3^{-4K}) = m 3^{-pm} 3^{-4(m-K)} <= m 3^{-pm} <= C_p^D. For p = 0 at K = m the defect ratio is m (and the residual ratio is m/16), unbounded. For integer p >= 1, m -> m 3^{-pm} is decreasing for m >= 1 because (m+1)/m <= 3^p, so the maximum is at m = 1 and equals 3^{-p}. QED.

**Phase-table summary** (all towers share positivity, canonical subtraction F_r = 0, finite support, exact RG defect identity; all hold (R_4^D) with constant 1 and (R_4) with constant 1/16 except T_{p0} with p0 < 4 which holds stronger bounds):

| Tower | Increment a_m | Valid (R_p) | Valid (L_b^D) | Boundary verdict |
|---|---|---|---|---|
| T_{p0}, 0 <= p0 < 4 | 3^{-(4-p0)m} | p >= p0 (C=1/16) | all b > 0 | violates every p < p0; exact level p0 |
| T_4 | 1 | p >= 4 only | none (b > 0) | violates all p < 4 and all b > 0 |
| T^{log}_{b0}, b0 >= 0 | L_m^{-b0} | p >= 4 only | b <= b0 (C=1) | violates all p < 4; exact level b0 |
| T^{log}_1 | L_m^{-1} | p >= 4 only | b <= 1 only | fails both T_L1 branches; b = 1 boundary |
| T^inf | 2^{-floor(sqrt(m))} | p >= 4 only | all b > 0 | fails all p < 4; strict union-vs-intersection |
| T^{end} | m 3^{-4m} | all p > 0 | all b > 0 | fails (R_0); endpoint p = 0 boundary |

**Consequence for C15-L1.** The formal disjunction T_L1 is equivalent to "there exists b > 1 with (L_b^D)" because the power branch implies the log branch. Theorem 3 shows that neither abstract positivity, canonical thermodynamic subtraction, exact block-RG defect compatibility, nor the critical bounds (R_4)/(R_4^D) can imply either branch; even the strongest simultaneous log hypothesis intersection_{b>0}(L_b^D) is strictly weaker than the whole power branch. The exact boundary between the two branches is the b = 1 tower T^{log}_1 and the p = 4 tower T_4.

## 5. Actual-Wilson status and conclusion

Actual 4D SU(2) Wilson (R_p) for any 0 <= p < 4, (L_b^D) for any b > 1, (R_0), (UPT), (CB0), (CB1), (UCA), E, and the mass gap all remain OPEN. The shortest non-circular actual-Wilson chain is (2.2) + (2.3) + terminal response; the precise failing lemma is the terminal response hypothesis (TR_{4,b}^D) or (TR_p^D). The only available actual-Wilson estimate (Smith Prop. 4.32) has displayed constant C_B(S,h) >= C(A_0^{Sm}+2)(1+16S^4)e^{32E_* S^4}, and Theorem 2 proves that it cannot supply the response under any subexponential weight on any schedule with S_K^4/K -> infinity. No actual-Wilson input in the audited corpus supplies the missing estimate; no toy, finite, or abstract tower is presented as an actual 4D SU(2) Wilson theorem.

**Ledger status change.** C15-L1: OPEN -> OPEN (sharpened and classified). The ABS target-weight hierarchy, exact boundary constants, all-log strictness, and endpoint p=0 separation are PROVED/COUNTEREXAMPLE; the actual-Wilson branch is reduced to the single failing terminal-response lemma with exact constants and a schedule-strengthened Smith obstruction.

## 6. Certified computation

`checks.py` is pure Python 3 stdlib, deterministic, reads no files, and was run to `checks.log`: SUMMARY: PASS=194 FAIL=0. Sections:

- S0: exact rational brackets for e, ln 2, log_2 3; exact forward/inverse/round-trip constants; 2/137, 2/2055, 2/2329, 2/8192-1/4097, 4093/274945015808; exact rational partial-sum plus integral-tail brackets for zeta(2)/16, zeta(3)/16, zeta(4)/16; rational interval enclosures for c_p^*(b) samples; piecewise-formula erratum check (showing the old max form gives > 2 instead of 1 for p=0, b=1) and display-bracket erratum checks.
- S1: odd-anchor tower identity, exact power tower T_{p0} for p0 = 0..4, all K <= m, holding bounds constants 1 and 1/16 and explicit violations for p < p0.
- S2: log boundary tower T^{log}_{b0} for b0 = 0..4, exact ratio criteria using L_m > 1+(19/12)m and L_m < 1+(8/5)m, violations of all b > b0 and all p < 4, (R_4^D)/(R_4) bounds, rational-weight tower identities.
- S3: all-log tower T^inf, exact total ratio bounds against explicit C_b upper bounds for b = 1..6, violations of (R_p) p = 0..3, (R_4) bound.
- S4: endpoint tower, exact C_p = 3^{-p} for p = 1..4, (R_p) bounds for all K <= m, failure of (R_0).
- S5: shortest chain constants and Smith C_B exponent/schedule arithmetic (K = 1..20 lower bound > 2500 and strictly increasing; non-exponential schedule S_K = K^2 with S_K^4/K -> infinity; p = 4 finite-window (J+1)/16).
- S6: corruption and negative controls: doubled tower increment rejected, wrong inverse constant detected, boundary towers violate the next stronger target, endpoint residual ratio > 1, zeta(2)/16 distinct from 1/15.

All PASS assertions use exact Fraction/integer arithmetic; transcendental bounds use exact rational series with explicit remainder bounds. No floating-point value is trusted for a PASS.

## 7. Credits and limits

All inputs are internal prior-wave reports and the audited extract of Smith Prop. 4.32 quoted in the bridge audit; no external material was fetched or copied. The operator identities, tower constructions, hierarchy theorem, schedule-strengthened constant obstruction, and exact checks are self-contained. Every tower and separator is in the abstract positive-partition class; the only actual-Wilson statements are conditional on the quoted Smith Step 2 activity bound and the open terminal response. Actual 4D SU(2) Wilson targets remain OPEN; no Tier claim is made.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
