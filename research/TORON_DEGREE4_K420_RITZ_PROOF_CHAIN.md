# Shortest exact-rational proof chain for the degree-4 K=420 toron Ritz certificate and sharpened all-beta threshold

## Summary card

- **Result (certified computation in the reduced flat-chart constant-mode model):** independent exact-rational audit of the K=420 `a=21/20` degree<=4 SO(3)-invariant toron Ritz certificate (210 even `P(G)` + 210 odd `det(V)P(G)`, 18 SO(2)-weight blocks, 72 clusters of width `1e-7`, 144 exact integer inertia/Sylvester endpoints, `B_420(1)/delta in (697.351845805, 697.351915540)`, `Omega_allow(1) in (6.547290, 6.547291)`), plus a new certified rational bisection theorem sharpening the all-beta Ritz crossing bracket to `[0.088180973062, 0.088180983411]` (width `1.035e-8`, previously `3.53e-6`), with `(B°)` failure for every `beta >= 0.088180983411` and Ritz non-failure upper sheet for every `0 < beta <= 0.088180973062` (both endpoints strictly improved).
- **Scope:** reduced constant-mode SO(3)-invariant toron Hamiltonian `H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V)`, `W=e_2(VV^T)`, local flat chart, full G-degree<=4 trial space at shape `a=21/20`. Actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, compact-quotient transfer, principal holonomy reduction, nonzero modes, and the Clay mass gap remain open.
- **One-line summary:** Exact rational proof chain for the degree-4 K=420 a=21/20 toron Ritz certificate, with certified bisection narrowing the all-beta crossing to width `1.03e-8` and lowering the failure threshold to `0.088180983411` in the reduced constant-mode model.

## 1. Definitions and main theorem (certified computation, reduced model)

Let `G=VV^T`, `V in R^{3x3}`, `H_cl(beta)=-(1/(4 beta)) Delta_V + beta W(V)`, `W=e_2(VV^T)`. The full SO(3)-invariant G-degree<=4 trial space is `K=420 = {P(G) exp(-a Tr G): deg P<=4} + {det(V)P(G) exp(-a Tr G): deg P<=4}` (dimension 210 even + 210 odd), with `a=21/20` at `beta=1`. Let `lambda_j^(420)(1;a)` be its sorted generalized Ritz eigenvalues and define
`B_420(beta) = sum_{j=1}^{419} exp(-beta^{-1/3} lambda_j^(420)(1;a))`, using trial parameter `a beta^{2/3}` at beta.

**Theorem 1.1 (sharpened all-beta threshold).**
- **Failure:** for every `beta >= beta_+ = 16777216000000000000/190258889741517720843 = 0.088180983411... = 1/X_fail^3`, `X_fail=5751507/2560000`, exact rational lower bounds satisfy `B_420_lb(X_fail)/delta_ub = 1.000000117... > 1`. Hence `Theta(H_cl(beta)) >= B_420(beta) > delta = exp(1/8192)-1`, so the reduced-model `(B°)` condition fails for all `beta >= beta_+`.
- **Ritz non-failure upper sheet:** for every `0 < beta <= beta_- = 1073741824000000000000000/12176570372505965747917569 = 0.088180973062... = 1/X_sheet^3`, `X_sheet=230060289/102400000`, exact rational upper bounds satisfy `B_420_ub(X_sheet)/delta_lb = 0.999999906... < 1`, so `B_420(beta) < delta`. This is non-failure of the Ritz criterion, not a proof that `Theta(H_cl)<delta`.
- **Bracket:** the unique Ritz-criterion crossing satisfies `beta_c in [0.088180973062..., 0.088180983411...]`, width `1.034896752e-8`. This strictly improves the previous certified bracket `[0.088178914, 0.088182446]` (width `3.532e-6`) at both endpoints.

### Proof chain

1. **Scaling:** under `V=beta^{-1/3}X`, `Delta_V=beta^{2/3}Delta_X` and `W(V)=beta^{-4/3}W(X)`, so `H_cl(beta)=beta^{-1/3}H_cl(1)`; the trial weight maps `beta^{2/3}Tr(VV^T)=Tr(XX^T)`, giving `lambda_j^(420)(beta; a beta^{2/3})=beta^{-1/3}lambda_j^(420)(1;a)`. Rayleigh-Ritz gives `E_j(beta)<=lambda_j^(420)(beta; a beta^{2/3})` and `Theta(H_cl(beta)) >= sum_{j=0}^{419} exp(-lambda_j^(420)(beta;...))`. The ground state (cluster 0, even mult 1) is separated; 419 excited states remain.
2. **Positivity/monotonicity:** exact inertia certifies all cluster lower endpoints `lo_j>0` (minimum `lo_0=8170929/2500000=3.2683716`), so `lambda_j>=lo_j>0`. Thus `B_420(beta)` is continuous and strictly increasing in beta, with limits 0 and 419; since `0<delta<1`, its crossing of delta is unique.
3. **Failure halfline:** for `beta>=beta_+=1/X_fail^3`, `beta^{-1/3}<=X_fail`, so `exp(-beta^{-1/3}lambda_j)>=exp(-X_fail lambda_j)>=L(X_fail hi_j)/Q` with a binary-scaled 53-term odd Taylor lower bound. Summing over 419 excited states and using `delta_ub` gives a certified rational inequality `>1`.
4. **Upper sheet:** for `0<beta<=beta_-=1/X_sheet^3`, `beta^{-1/3}>=X_sheet`, so `B_420(beta)<=sum exp(-X_sheet lambda_j)<=sum exp(-X_sheet lo_j)<=U(X_sheet lo_j)/Q` with a binary-scaled 52-term even Taylor upper bound, certified `<delta_lb<delta`.
5. **Exact arithmetic:** all bounds use Fraction/integer arithmetic, fixed-point scale `Q=10^40`, and exact rational endpoint relations; no floating-point number enters any certified inequality. Ten exact bisection steps per monotone bound locate `X_fail`, `X_sheet`.

**Theorem 1.2 (base certificate audit).** Rebuilding all 18 SO(2)-weight blocks (dims 36,50,50,28,24,10,8,2,2 per parity) at `a=21/20, beta=1` gives symmetric S,H with S positive definite in every block by exact integer inertia. For all 72 clusters `[lo_c,hi_c]` at common denominator `1e7` (width `1e-7`, contiguous indices 0..419, parity 210 even + 210 odd), exact integer symmetric inertia at all 144 endpoints certifies `n_-(H-lo_c S)=start_c`, `n_-(H-hi_c S)=start_c+mult_c` with zero zero-pivots; an independent Fraction LDL^T reference agrees on 576 small-block endpoint checks. Independent exact Taylor bounds reproduce `B_420(1)/delta in (697.351845805, 697.351915540)` and `Omega_allow(1) in (6.547290, 6.547291)` via exact `exp` comparisons. No failing lemma was found in the inherited core certificate.

## 2. Verification and scope

The accompanying `proof_chain.py` logs 26 PASS / 0 FAIL and checks: certificate identity and cluster structure; delta Taylor bracket; binary-scaled exponential bounds; all 18 rebuilt blocks and 144 inertia endpoints; Fraction inertia cross-check; 419 excited eigenvalues; beta=1 trace/Omega bounds; scaling exponents; positivity/monotonicity hypotheses; previous endpoint reproduction; and the sharpened certified endpoints/bracket. `make_cert.py` writes the exact rational `threshold_certificate.json`. Scope remains strictly the reduced flat-chart constant-mode toron model; no actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, compact transform, or mass-gap statement is claimed. Internal engine lineage (exact Wishart/Ritz block builder, fraction-free inertia, rational bounds) is credited to prior toron-certification work in this workspace; no external unlicensed material was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
