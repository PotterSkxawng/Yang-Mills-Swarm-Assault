# Exact actual-Wilson E4 ratio theorem, quantifier matrix, and minimal missing lemma for averaged winding loops

**Date:** 2026-12-24.

## Summary

We pin the exact actual-Wilson E4 ratio statement for averaged winding loops along the UV-wing sequence, present its quantifier and uniformity matrix, verify the exact `beta=0` product-Haar benchmark, prove an unconditional pointwise (non-uniform) actual-Wilson lower bound, and isolate the precise uniform fine-scale conditional-variance lower bound that remains missing. The uniform actual 4D SU(2) Wilson statement (and its ratio-witness negation) remain unresolved; abstract finite `Z_2` and range-L mixture models show coarse BP, translation invariance, coset/variance upper bounds and even full support do not by themselves imply a uniform lower bound, but they are not actual Wilson counterexamples.

## 1. Exact statement

Fix an integer `n0 >= 2` once and for all. For even `k >= K(n0)` (with `L0 = 2^{k/2}` even and `2n0+4 <= L0`), set
`beta_k = k+2`, `b = 2^k`, `L0 = 2^{k/2}`, `L_k = b L0 = 2^{3k/2}`, `n_k = b n0`.
Let `mu_k` be the actual 4D SU(2) Wilson measure on `Lambda_{L_k} = (Z/L_k)^4` with action `S(U) = sum_p (1 - (1/2) Re Tr U_p)`, and define
`E'_{n_k}(f) = n_k^{-4} sum_{x in Lambda_{L_k}} E_{mu_k} Var_{mu_k}(f | F_{V_x^c})`, where `V_x` is the anchored cube of side `n_k` (`4 n_k^4` links) and `F_{V_x^c}` is the exterior link sigma-algebra. Let
`bar W_{0,k} = L_k^{-3} sum_{x_perp} Re Tr prod_{t=0}^{L_k-1} U_0(t,x_perp)` (time-winding Polyakov average) and
`bar W_{1,k} = L_k^{-2} sum_{x2,x3} Re Tr prod_{x1=0}^{L_k-1} U_1(0,x1,x2,x3)` (fixed-time spatial-winding average); both are real gauge-invariant and bounded by 2.

The exact E4 ratio statement is: for every fixed `n0 >= 2` there exist `c(n0) > 0` and even `K(n0)` such that for every even `k >= K(n0)` and both `j in {0,1}`,
\[
E'_{n_k,\mu_k}(\bar W_{j,k}) \ge c(n0)\,\operatorname{Var}_{\mu_k}(\bar W_{j,k}).
\]
The constant must be uniform in even `k` and in both directions `j=0,1`; it may depend on fixed `n0` (uniformity in `n0` or in `beta` is a separate, stronger statement). The negation yields an infinite even subsequence `k_m -> infinity` and a fixed direction `j` with `E'_{n_{k_m}}(\bar W_{j,k_m})/Var(\bar W_{j,k_m}) -> 0`; an all-k witness is a literal `(GC*_1)` test sequence.

## 2. Exact benchmarks and bounds

- **`beta=0` product Haar (proved, exact).** `E'_U(bar W_0)=1/(n_k L_k^2)`, `E'_U(bar W_1)=1/(n_k L_k)`, `Var_U(bar W_0)=L_k^{-3}`, `Var_U(bar W_1)=L_k^{-2}`; for both directions the ratio is `L_k/n_k = 2^{k/2}/n0 -> infinity`. Product Haar is full-support finite-range independent Gibbs and cannot be a ratio-witness.
- **Fine upper bounds (proved unconditional):** `E'_{n_k}(bar W_0) <= 4 n0^2 2^{-k}`, `E'_{n_k}(bar W_1) <= 4 n0 2^{-k/2}`.
- **Variance upper bounds (conditional on the quoted unrefereed v7 coarse BP Cor. 166):** `Var(bar W_0) <= 8 n0^2 2^{-k}` (`<= 32*2^{-k}` at `n0=2`), `Var(bar W_1) <= 8 n0 2^{-k/2}` (`<= 16*2^{-k/2}` at `n0=2`). Upper bounds on `E'` and on `Var` have the same order; their ratio is 1/2 and does not determine the actual ratio without a lower bound on `Var` or a direct lower bound on `E'`.

## 3. Unconditional pointwise actual-Wilson lower bound

Let `P_n` be the number of plaquettes touching an anchored cube of side `n`; exactly `P_n = 6 n^2 (n+1)^2`, so `Delta_n = 2 P_n = 12 n^2(n+1)^2`. Conditioning on cube exteriors, the inside conditional density relative to product Haar has ratio at least `e^{-beta Delta_n}`. Since the product-Haar conditional variance of `bar W_j` given any exterior is constant (`n_k^3/L_k^6` temporal; `n_k^2/L_k^4` on the `n_k L_k^3` spatial anchors meeting time 0), density comparison gives
\[
E'_{n_k,\mu_k}(\bar W_{j,k}) \ge e^{-\beta_k \Delta_{n_k}} E'_{n_k,U}(\bar W_{j,k}).
\]
Using `|bar W_j| <= 2` hence `Var <= 4`, for every finite even k,
\[
\frac{E'_{n_k}(\bar W_{0,k})}{\operatorname{Var}(\bar W_{0,k})} \ge \frac{e^{-(k+2)\,12 n_k^2(n_k+1)^2}}{4 n_k L_k^2} > 0,
\qquad
\frac{E'_{n_k}(\bar W_{1,k})}{\operatorname{Var}(\bar W_{1,k})} \ge \frac{e^{-(k+2)\,12 n_k^2(n_k+1)^2}}{4 n_k L_k} > 0.
\]
This proves pointwise positivity for actual Wilson at every finite k, but the constants decay super-exponentially (`log2 c_k ~ -beta_k 12 n_k^2(n_k+1)^2`); it is not uniform in k. The local exponent is strictly better than the global bounded-density exponent `12 beta_k L_k^4`, which gives `E'/Var >= e^{-12 beta_k L_k^4}->0`.

## 4. Proof chain and exact failing lemma

Uniform `BP_{mu_k}(n_k,varpi0)` with `varpi0 > 0` implies the E4 lower bound with `c=varpi0`; full-range `(H2)_diag` together with the quoted Cor. 166/102 would imply such uniform BP and hence the E4 lower bound (conditional). Conversely, an all-k E4 ratio witness is a literal `(GC*_1)` test sequence, and a subsequence witness already makes `BP(n_k,varpi)` fail along that subsequence for every fixed `varpi>0`; with quoted Cor. 166/102 either contradicts full-range `(H2)_diag` (conditional; the subsequence form gives only a subsequence version of `(GC*_1)` outside the subsequence indices). The E4 lower bound itself does not imply full `BP(n_k,varpi)` for all gauge-invariant functions.

The exact missing lemma is `FLE(n0)`: there exist `c>0` and even `K` such that for all even `k>=K` and both `j=0,1`,
\[
\frac1{n_k^4}\sum_{x\in\Lambda_{L_k}}\mathbb E_{\mu_k}\operatorname{Var}_{\mu_k}(\bar W_{j,k}\mid F_{V_x^c})\ \ge\ c\,\operatorname{Var}_{\mu_k}(\bar W_{j,k}).
\]
It is a uniform reverse BP inequality at cube side `n_k` for the two averaged loops. A strictly stronger sufficient scale-matching form is `E'_{n_k}(bar W_0) >= c0 n0^2 2^{-k}` and `E'_{n_k}(bar W_1) >= c0 n0 2^{-k/2}`; with the quoted variance upper bounds this implies E4 with `c=c0/8`. The coarse-to-fine transfer `E'_{n_k}(bar W_j) >= c E^c_{n0}(F_j^c)` would imply E4 via coarse BP, but fails in abstract `Z_2` models (coarse product BP yet `E'=0`).

## 5. Scope

- Uniform actual-Wilson E4 lower bound (`FLE`) and actual-Wilson E4 ratio witness are both unresolved.
- Abstract finite `Z_2` full-support positive-density models with exact uniform product coarse `BP(n,1)` and variance/coset upper bounds have `E'/Var <= 2^{-4k}->0`; a related full-torus-range finite-volume Gibbs mixture has `E'/Var -> 0`. These are counterexamples to closure from those abstract hypotheses only, not to actual 4D SU(2) Wilson E4, and the range-L mixture is not a uniform-local finite-range Gibbs measure.
- The variance upper bounds depend on the quoted unrefereed coarse BP Cor. 166; the `beta=0` benchmark, `E'` upper bounds and local pointwise lower bound do not.
- Deterministic pure-stdlib checks (exact rational/integer arithmetic, finite small-torus enumerations, conditional-density testbed with corruption control, quantifier/implication table) pass 171/0, exit 0.
- No Clay, continuum, mass-gap or existence claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
