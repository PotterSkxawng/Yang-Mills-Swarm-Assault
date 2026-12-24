# Coherence consumer contract v2: rate-exponent frontier, coherence-price gap ceiling, and weighted-constant audit

**Scope.** This note fixes the consumer-ready content of the block-average coherence and weighted-coherence results for the 4D SU(2) Wilson mass-gap programme. Every statement carries a tier: **A** general positive-block/Hilbert algebra; **G** 4D straight-path product-Gaussian testbed; **F** finite/channel testbed; **W** actual 4D SU(2) Wilson conditional on named open inputs. Nothing here proves actual-Wilson coherence, `(H2)`, `E`, existence, or a mass gap unconditionally. All algebra and enumeration are exact rational (`Fraction`), with `Decimal` only for logarithmic/exponential comparisons; the companion script `coherence_consumer_checks_v2.py` logs **97 PASS / 0 FAIL**.

## 1. Results card

1. **Rate-exponent frontier (A; tiered constants W/G).** With `n' = 2 n_{j-1}`, `L(g) = D_coh(g)/(n'^4 A(g)) in [0,1]`, `W_op = ||A^{-1/2} C C^* A^{-1/2}|| = R_coh L/n'^4`, `W_sc = n'^2 W_op = R_coh L/n'^2`, and `kappa <= alpha_D W_op`:
   - If `R_coh(g) <= C n'^p` for all mean-zero coarse `g`, then `kappa <= alpha_D C n'^{p-4}` (tier W, `L <= 1`), and `kappa <= alpha_D C n'^{p-4}/2` in the product-Gaussian testbed (tier G, where `L <= 1/2` structurally).
   - If `W_sc(g) <= K n'^a`, then `kappa <= alpha_D K n'^{a-2}`.
   - In dyadic coordinates `n' = 2 n_{j-1}`: the exact threshold for a uniform `1/n` Gram-closure coefficient is `p = 3`, with `kappa <= k_kappa/n_{j-1}`, `k_kappa = alpha_D C/2` (tier W) or `alpha_D C/4` (tier G); the exact threshold for a uniform `n^{-2}` rate is `a = 0`, with `kappa <= k_quad/n_{j-1}^2`, `k_quad = alpha_D K/4`. Any `p = 3 + delta` (`delta > 0`) gives no finite uniform `K_1`, and any `a > 0` gives no uniform quadratic coefficient.
   - Sharpness in the abstract block class: for every `kappa in (0,1)`, `T_kappa = (1/(1+sqrt(kappa))) [[1, sqrt(kappa)],[sqrt(kappa), 1]]` is a positive contraction (`0 <= T_kappa <= I`) with `kappa(T_kappa) = kappa` and `alpha_D = 1 + sqrt(kappa)`; no algebra using only the block identities can relax the threshold exponents or remove the `alpha_D`/`kappa` trade-off.

2. **Coherence-price gap ceiling (W, conditional).** With `C_A^0 = 1 + a + m > 1`, `K_Gram = K_0 + alpha_D C (1 + 2 C_A^0/m) > K_0 + 3 alpha_D C`, `Gamma <= exp(2 K_Gram/n_0)`, `varpi = min(1/2, 1/C_A^0)/Gamma`, the chain certifies `m_*^{imp} = varpi/(16 e^2 ell) >= min(1/2, 1/C_A^0) exp(-2 K_Gram/n_0)/(16 e^2 ell)`. Through this sufficient closure the certified lower bound is strictly below `exp(-2 K_0/n_0) exp(-6 alpha_D C/n_0)/(32 e^2 ell)`; each unit of `alpha_D C` depresses the certified gap constant by at least a factor `exp(-6/n_0)`. The literal Corollary 102 rate obeys the same ceiling with prefactor `8/(625 e^2 ell)`. For the exact scalar-extremizer closure `C_B^*(n) = (1 + K_0/n)(1 + r K_1/(n - K_1))` (`r = (1+a+m)/m`, `K_1 = alpha_D C/2`), the linear price is `r K_1 = alpha_D C (1/2 + 1/(2m))` at `a = 0` (infimum `alpha_D C/2`), improving the gap-ceiling exponent coefficient from `6 alpha_D C` to `2 r K_1 > alpha_D C`.

3. **Weighted-coherence status corrected (G).** A recent sharp-constant claim `K_W^* = 2` used a diagonal-only numerator `S_diag = sum_A (p_A sum_sigma c_{A,sigma}^2 - p_A^2 N_A^2)`, which omits cross-`A` Gram terms. The exact full-Gram numerator is `N_full = sum_{s,t} N_s N_t (p_{A_s union A_t} 1{agree} - p_{A_s} p_{A_t})`. At `n' = 4` for the 4-star, `N_full = 1044495/256` versus `S_diag = 1048591/256` (`S_diag - N_full = n'^3/4 = 16`), giving corrected `R_coh = 1044495/16399`, `R_w = 1044495/1572608 < 2/3`. The diagonal-only bound therefore does not establish `W_sc <= 2 n'/(n'+3)` or `K_W = 2`. What stands: the 8-edge vertex star (pairwise disjoint cut sets, so full = diagonal) gives `R_coh = n'^3`, `L = 2/(n'+8)`, `R_w = 2 n'/(n'+8) -> 2`, refuting Lemma L (`L <= 1/n'` fails for `n' > 8`; at `n' = 10`, `L = 1/9 > 1/10`) and giving `K_W >= 2` (supremum); the charging/ray-uniqueness bound `L <= 2/(n'-1)` gives `R_w <= 2 n'/(n'-1)` for `n' >= 6`, `R_w <= 2` at `n' = 4`, `R_w <= 1` at `n' = 2`, hence **`2 <= K_W <= 12/5`**. The exact `K_W` is open in `[2, 12/5]`. Safe weighted transport constants from the proved upper bound are `k_quad <= 3 alpha_D/5` and `<= 3 alpha_D/10` in the `1/n` conversion; the sharper `alpha_D/2` and `alpha_D/4` require a future proof of `K_W = 2`.

4. **Structural `L <= 1/2` in the testbed (G).** In the product-Gaussian testbed every monomial cut state has `p_A = prod 2^{-m_e} <= 1/2`, so `p_A(1-p_A) <= (1/2)(1-p_A)` and `L(g) <= 1/2` for all mean-zero coarse `g`. This sharpens the testbed linear coherence feed to `kappa <= alpha_D C/(2 n') = alpha_D C/(4 n_{j-1})`; for actual Wilson only `L <= 1` is available from `||P|| <= 1`, so the conditional Wilson coefficient stays `alpha_D C/(2 n_{j-1})`.

5. **Seam convention pinned (G).** The straight-path base-in-cube fixed-cube row sum is `D_BASE(n') = 96 n'^3 - 312 n'^2 + 344 n' - 129` (`79, 2399, 11439, 31807` at `n' = 2, 4, 6, 8`), while `T_full(n') = 64 n'^3 - 216 n'^2 + 248 n' - 97` (`47, 1535, 7439, 20831, 44783`) is the closed-link SITE convention; exactly `D_BASE - T_full = 32 (n'-1)^3`. The row-sum route gives conditional `R_coh <= D_BASE < 96 n'^3` (BASE) or `<= T_full < 64 n'^3` (SITE), never a sharp `C = 1`, and still requires seam support orthogonality/decay.

## 2. Consumer-ready statements

### 2.1 `(H2)_diag` feed (W, conditional)

Assume `(H1)` at the coarsest scale, uniform `(WC)_C`: `R_coh(g) <= C n'^3` for all mean-zero coarse `g` (or explicitly state the compression to gauge-invariant `g`), uniform fibre margin `alpha_D <= a_0`, and level-uniform SDPI data `(M1)-(M4)`. Then at each dyadic split (`n' = 2 n_{j-1}`):

- `kappa_j <= k_kappa/n_{j-1}`, `k_kappa = alpha_D C/2` (tier W; `alpha_D C/4` tier G);
- `K_Gram = K_0 + alpha_D C(1 + 2 C_A^0/m) > K_0 + 3 alpha_D C`, `C_B = 1 + K_Gram/n_{j-1}`, `Gamma <= exp(2 K_Gram/n_0)`; alternatively exact `C_B^*(n_{j-1}) = (1 + K_0/n_{j-1})(1 + r K_1/(n_{j-1} - K_1))` with `K_1 = k_kappa`, `r = (1+a+m)/m`;
- budget (sufficient closure): `alpha_D C <= m (Kbar - K_0)/(m + 2 C_A^0)`; exact-closure linearized budget `alpha_D C <= 2m (Kbar - K_0)/(m + 1 + a)`;
- weighted branch `(W)_K`: `kappa_j <= alpha_D K/(4 n_{j-1}^2)`; proved testbed upper `K_W <= 12/5` gives `<= 3 alpha_D/(5 n_{j-1}^2)`;
- rate frontier: only coherence exponent `p <= 3` or weighted exponent `a <= 0` feeds these closures.

### 2.2 Corollary 102 and repaired A'/B2 mass gap (W, conditional)

`varpi = min(1/2, 1/C_A^0)/Gamma`; `BP(n_k, varpi)`; every continuum limit satisfies `sigma(H) subset {0} U [m_*, infinity)` with `m_* = 16 varpi/(625 e^2 ell)`, and, for `n_k -> infinity`, `m_*^{imp} = varpi/(16 e^2 ell) = (625/256) m_*`. At `varpi = 1/2`, `ell = 1`: literal maximum `8/(625 e^2) = 1.7323e-3`; improved maximum `1/(32 e^2) = 4.2292e-3`; Smith direct-chain rate `log(3425/3416) = 2.6312e-3` lies strictly between, so the literal Corollary 102 constant cannot reach it for any `Gamma >= 1`. Separate inputs not supplied: Def. 44 diagonal-limit existence and nontriviality, uniform `Z_k`/AC regularity, and a nontrivial OS continuum limit.

### 2.3 `E` / mass-gap route no-edge (W, scope verdict)

`E` (exists `ell_0, K` with `D_N(h; ell_0) <= 2/137` for all `N >= K`, equivalently FVC and, under open limit/tuning hypotheses, the pinned principal-box `X_N(s) <= 1/8192`) is neither implied by nor implies any coherence, weighted-coherence, seam, character-chaos, or `(H2)_diag` statement. Coherence feeds the block-spin/SDPI gap branch only; placement of coherence results on the `E`, thermal, or existence branch is an overclaim.

### 2.4 Still-open actual-Wilson inputs (W, all OPEN)

1. `(WC)_C`: all-`g`/all-order `R_coh <= C n'^3`; the Wilson `V_2` channel forces `C >= 1` (`R^(2)/n'^3 = 1 - (n'-1)/(n'(2n'-1)) -> 1^-`; weighted `q_2 < 1/64 -> 1/64` gives a lower bound only).
2. Uniform fibre margin `alpha_D <= a_0` along the tower.
3. Wilson seam/common-mode elimination `(SO)/(CM)` replacing edge independence (a dense reflection-positive Gaussian has `R_coh = Theta(n'^4)` and fixed `kappa >= 675/3619` at `rho = 1/16`).
4. Weighted branch only: a genuine uniform upper `(W)_K` (only lower bounds `K_W >= 2` testbed supremum and `K >= 1/64` on `V_2` are known).
5. Level-uniform `(M1)-(M4)`, `(H1)` all tori, thermal trace/tuned box `(B°)/(CTL)_s/(P)`, constructive RG `(CF)_SN/(UCA*)`, existence/OS inputs.
6. Quantifier pin: if `(WC)_C` is assumed only for gauge-invariant `g`, then `kappa` must be read as the compression to that subspace unless `(WC)_C` is extended to all mean-zero coarse `g`.

## 3. Verification

`coherence_consumer_checks_v2.py` is pure Python 3 standard library, deterministic, exact `Fraction` (with `Decimal` for `exp`/`ln` comparisons), and reads no files. It verifies:

- **A.** Clean-room 4D straight-path enumeration with the full-Gram numerator: 8-edge star at `n' = 4, 6, 8` (`N_I = n'^3(n'+4)`, `C = 8n'^3`, `R_coh = n'^3`, `L = 2/(n'+8)`, `W_sc = 2n'/(n'+8)`); 4-star at `n' = 4` (`R_coh = 1044495/16399`, `R_w = 1044495/1572608`, `L = 16399/98288`, diagonal-only value `1048591/1572608`, `N_full - S_diag = -16`); 2-star at `n' = 4` (`R_w = 99/316` full vs `131/316` diagonal); collinear pair at `n' = 4` (`R_coh = 64`, `L = 1/12`, `W = 1/3`) and at `n' = 2` (`R_coh = 24/11`, `L = 11/60`, `W = 1/10`); single-edge bounds.
- **B.** Diagonal-only algebra identity `n' C/(4 N_I + 2 C) <= 2n'/(n'+3)` verified only as algebra for `S_diag`, its failure on overlapping cuts, and validity of the charging bracket `2 <= K_W <= 12/5`.
- **C.** `p(1-p) <= (1/2)(1-p)` on `[0,1/2]`, `L <= 1/2`, and the tiered linear coefficients `alpha_D C/4` (testbed) vs `alpha_D C/2` (Wilson).
- **D.** Exponent identities and threshold coefficients for coherence `p = 0..5` and weighted `a = -1..2`; intermediate rate `p = 7/2` and divergence of its linear coefficient; abstract positive-contraction family `T_kappa` with exact eigenvalues and `kappa(T_kappa) = kappa`.
- **E.** Gap constants (`625/256`, `8/(625e^2) < log(3425/3416) < 1/(32e^2)`), price/budget identities, sample gap ceiling, exact-closure versus Prop.-3 price samples, `V_2` ratio and `q_2` values.
- **F.** Seam polynomials `T_full`, `R_w`, `D_BASE = T_full + 32(n'-1)^3`, row-sum bounds, and the machine-readable consumer registry (10 claims, 5 errata).

## 4. Corrections to earlier statements

1. **Diagonal-only weighted numerator.** The sharp weighted-constant claim `K_W = 2` omitted cross-`A` Gram terms; only `K_W in [2, 12/5]` is proved, with the 4-star corrected value `R_w = 1044495/1572608 < 2/3` and `W_sc <= 2n'/(n'+3)` unproved.
2. **Consumer constants from that claim.** Weighted feeds must use the proved upper bound `K_W <= 12/5`: `k_quad <= 3 alpha_D/5`, linear `<= 3 alpha_D/10`; `alpha_D/2`, `alpha_D/4` require `K_W = 2` first.
3. **Testbed linear feed.** The product-Gaussian `L <= 1/2` gives testbed coefficient `alpha_D C/4` (in the `1/n_{j-1}` normalization), not `alpha_D C/2`; the Wilson conditional coefficient remains `alpha_D C/2`.
4. **Seam row sum.** `T_full = 64n'^3 - 216n'^2 + 248n' - 97` is the closed-link SITE convention; the base-in-cube straight-path convention is `D_BASE = 96n'^3 - 312n'^2 + 344n' - 129 = T_full + 32(n'-1)^3`.
5. **Normalization reminder.** `W_op = R_coh L/n'^4` (operator norm in `kappa <= alpha_D W_op`) and `W_sc = n'^2 W_op = R_coh L/n'^2` (scaled weighted coherence in `(W)_K`) are distinct; both yield `kappa <= alpha_D W_sc/n'^2`.

*Credits:* internal seeds for the product-Gaussian sharp `C = 1` theorem, exact full-Gram weighted formulas, charging bound, seam-convention enumeration, and SDPI/Cor.102 algebra (read-only). No external material; no repository edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
