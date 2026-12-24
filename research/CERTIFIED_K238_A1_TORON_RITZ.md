# Certified full K=238 invariant Ritz bound at a=1, sharpened Ω_allow and all-β toron obstruction

**Scope label:** `PROVED` (certified exact rational computation) in the reduced constant-mode local-chart toron model; actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, compact-quotient transfer below 0.21, and mass gap remain `OPEN`. No actual-Wilson or Clay claim is made.

## Result

For the reduced constant-mode holonomy Hamiltonian `H_cl(β) = -(4β)^{-1}Δ_V + βW(V)` on `R^{3×3}` with `G=VV^T`, `W=e_2(G)=½[(tr G)^2-tr G^2]`, the SO(3)-invariant trial space of dimension `K=238` consists of the 210 even monomials of degree ≤4 in the six entries of `G` and the 28 odd functions `det(V)` times degree-≤2 monomials, with Gaussian weight `e^{-a tr G}` at `a=1`.

1. **Full K=238 trace certificate at a=1, β=1.** Using exact rational upper bounds on all 210 even Ritz eigenvalues (independently re-verified) and a new exact certification of all 8 odd O28 Ritz clusters (28 eigenvalues, multiplicities `(1,5,1,9,1,5,5,1)`), exact rational/integer arithmetic gives
   \[
   B_{238}^{\rm lb}/\delta_{\rm ub}=692.795240993,\qquad
   \Omega_{\rm allow}(238,1)=\log(B_{238}^{\rm lb}/\delta_{\rm ub})=6.540734488>6.54,
   \]
   where `δ=e^{1/8192}-1` and `B_238=Σ_{j≥2}e^{-u_j}` sums the certified excited Ritz bounds. At the slightly more conservative scale `X=10001/10000` the ratio is still `692.389608851` (`log=6.540148816>6.54`). This strictly improves the previous certified `Ω_allow(238,1)>6.528` at `a=6/5` and `Ω_allow(210,1)>6.5225` at `a=1`.
2. **Sharpened all-β obstruction.** Under the exact scaling `H_cl(β)=β^{-1/3}H_cl(1)` (with Gaussian parameter `a_β=β^{2/3}`), exact certification at `β=22053/250000=0.088212` with rational `X=112321/50000≥β^{-1/3}` gives `B_{238}^{lb}(X)/δ_ub=1.000036663>1`. Hence `(B°)` fails in this reduced local-chart model for every `β≥22053/250000`. A grid point just below, `β=88211/1000000`, has exact ratio `0.999997013<1` (explicit certificate-failure witness, not a claim that `(B°)` holds). This sharpens the previous certified failure frontier `β≥883/10000=0.0883`.
3. **Parameter adjudication.** The earlier K=238 certificates at `a=6/5` (`B_{210}/δ=671.583488`, `B_{238}/δ=684.827802`, `Ω_allow(238)>6.528`) and the K=210 certificate at `a=1` (`B_{210}/δ=680.315562` at `X=1.0001`, `Ω_allow(210)>6.5225`, `β≥883/10000`) are both valid; the numerical difference is the Gaussian trial parameter. Combining the `a=1` K=210 certificate with the fresh `a=1` odd O28 certificate yields the strictly stronger K=238 result above.

## Certified inequality and checks

Exact Wishart-moment pencils `(H,S)` and exact integer inertia `N(μ)=#{λ<μ}` bracket the generalized Ritz eigenvalues. Courant-Fischer gives true energies `E_j≤λ_j≤u_j`, with the ground state in the even block; for rational `X≥β^{-1/3}`,
\[
\theta_{\rm cl}(\beta)\ge B_{238}\ge \sum_{j=2}^{210}e^{-X u_j^{\rm even}}+\sum_{k=1}^{28}e^{-X u_k^{\rm odd}}=:L(X).
\]
Each `e^{-X u}` is bounded below exactly by fixed-point squaring of the odd 41-term alternating Taylor lower bound after halving the exponent to `z≤1` (remainder `<1/42!<10^{-50}`) at integer scale `Q=10^{30}` or `10^{40}`; `δ` is bracketed by exact rationals `122077/10^9<δ<122078/10^9` (width `1.22×10^{-36}`). All comparisons against `δ` and against `e^{6.54}` use exact rational arithmetic only.

Checks (pure Python 3 standard library, deterministic rerun ~133 s):
- Exact rebuild of the K=210 even moment matrices from the moment recursion matches the stored matrices; block dimensions `(51,21,69,69)`, symmetry, positive-definiteness of all four `S` blocks, and union of block spectra vs full 210 spectrum (`maxdiff 3.24×10^{-12}`) all pass.
- All 101 rational level certificates of the K=210 even spectrum are re-verified by an independent exact `Fraction` inertia implementation (100 checks, ~38.7 s); endpoint corruption test `N(3.26)=0, N(3.28)=1` passes.
- Odd O28 matrix built at `a=1`; `S` positive definite; all 8 clusters exactly bracketed with denominator `10^6`, covering 0..28; endpoint corruption test passes. Certified odd cluster brackets:
  `[3508007/500000, 7016019/1000000]` (mult 1),
  `[4624837/500000, 9249679/1000000]` (5),
  `[9919049/1000000, 4959527/500000]` (1),
  `[6249999/500000, 12500003/1000000]` (9),
  `[12709749/1000000, 6354877/500000]` (1),
  `[13086989/1000000, 6543497/500000]` (5),
  `[15538329/1000000, 7769167/500000]` (5),
  `[9177589/500000, 18355183/1000000]` (1).
- Full suite: `PASS=21 FAIL=0`; certificate JSON records odd brackets, exact ratio values, δ bracket, input SHA-256 hashes, and all grid witnesses.

## Comparison and consequence

| Certificate | a | β=1 ratio `B_lb/δ_ub` | `Ω_allow` lower | all-β certified failure |
|---|---:|---:|---:|---|
| previous K=210 | 6/5 | 671.583488 | >6.509 | not recomputed |
| previous K=238 | 6/5 | 684.827802 | >6.528 | not recomputed |
| previous K=210 | 1 | 680.315562 (X=1.0001) | >6.5225 | β≥883/10000 |
| **this work K=238** | **1** | **692.795241 (X=1)** | **>6.54** | **β≥22053/250000=0.088212** |

In the constant-mode min-max theorem on the local chart, any bounded SO(3)-invariant added potential with oscillation `Ω<6.54` cannot restore `(B°)` at β=1. The certified all-β failure frontier moves from `0.0883` to `0.088212`. These are finite exact certificates for the reduced model only; transfer to the compact quotient and actual 4D SU(2) Wilson remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
