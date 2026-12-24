# Exact 3D SU(2) tuned-box transfer benchmark and reflection-positive Potts separator

## Summary

We compute a certified tuned-box transfer-trace curve for the exact 2+1D SU(2) lattice gauge theory on a single spatial plaquette `(1,1)`, and give an exactly solvable reflection-positive local-chain benchmark for the tuned-box multiplicity shift.

- **2+1D SU(2) `(1,1)` benchmark.** For the Wilson transfer operator `T = D^{1/2} K D^{1/2}` with `K = ω([U,V])`, `ω(g)=e^{β cos θ_g}`, character cutoff `N=2` and commutator expansion cutoff `K≤10`, outward-rounded rational interval arithmetic brackets `X_T(β)=log Tr T^T − T log λ_max(T)` for `T=1,…,5`. At `β=1/5000`, `X_1 ∈ [9.9600·10^{-5}, 1.00008·10^{-4}] < c=1/8192`, so the minimal passing time is `T_cert=1`. At every `β ∈ {1/4000, 1/2000, 3/4000, 1/1000, 3/2000, 1/500, 1/400}`, `X_1>c` while `X_2∈[-3.54·10^{-5}, 7.83·10^{-7}]<c`, so `T_cert=2` is certified, and `X_3,X_4,X_5<c`. The `T=1` crossover lies between `1/5000` and `1/4000`, consistent with the certified fixed-box threshold bracket `(41/168000, 11/44800)`.
- **Reflection-positive local q-state Potts separator.** The 1D nearest-neighbour q-state Potts chain has a symmetric, strictly positive transfer matrix, simple Perron eigenvalue `λ0=e^K+q−1`, excited eigenvalue `λ1=e^K−1` of multiplicity `q−1`, and exact effective multiplicity `M_eff(T)=q−1`. Its exact criterion is `X_T≤c ⇔ T log(λ0/λ1) ≥ a_*+log(q−1)`, `a_*=log(1/(e^c−1))=9.010852311502157…`. At `K=1`: `q=4` has `T_cert=9` (`X_8=1.993924395·10^{-4}>c`, `X_9=5.991944954·10^{-5}<c`), with the bare edge test `T log(λ0/λ1)≥a_*` already passing at `T=8`; `q=2` has `T_cert=12` (`X_11=2.052241471·10^{-4}>c`, `X_12=9.484283387·10^{-5}<c`).

These are finite-box benchmark and separator results for the tuned-box criterion `X_T≤c`; they do not assert a 4D SU(2) Wilson bound along principal weak-coupling boxes.

## 2+1D SU(2) transfer setup and certified method

On the spatial `(1,1)` torus, gauge-invariant states are `|n,m,J⟩` with `0≤n,m≤N`, `|n−m|≤J≤n+m` and even parity. The transfer operator is `T=D^{1/2} K D^{1/2}`, with `D_{nm}=c_n(β)c_m(β)`, `c_n=2I_{n+1}(β)/β`, `K=ω([U,V])`, and `ω(g)=e^{β cos θ_g}=Σ_{K≥0} a_K χ_K(g)`, `a_K=2(K+1)I_{K+1}(β)/β`. Exact rational Clebsch-Gordan matrix elements of `M_K` for `N=2, K≤10` (dimension 14) are used as input.

1. Each matrix entry is enclosed in an outward-rounded `Fraction` interval (positive-series modified Bessel enclosures plus geometric tail majorants, and the commutator-expansion tail).
2. Intervals are converted to exact scaled-integer endpoints (`S=10^{40}`, outward floor/ceil) and matrix powers `P_t = P_{t−1}·B` are computed in interval arithmetic, yielding a rigorous bracket for `Tr(B_0^t)` where `B_0=P_N T_{K≤10}P_N`.
3. Since `0≤B_0≤T`, `Tr(T−B_0) ≤ e^β Tr(DQ_N)+Tr(P_ND)·ρ_K =: gap`, and `‖T‖≤e^β c_0^2=: T_norm`, convexity gives
   `Tr(B_0^t) ≤ Tr(T^t) ≤ Tr(B_0^t) + t·T_norm^{t−1}·gap`, with `Tr(T^t)≥1`.
4. `λ_max(T)` is bracketed by a rational Rayleigh quotient and a Collatz-Wielandt upper bound plus the operator-norm tail; outward-directed high-precision logarithms give exact rational endpoints for `X_T=log Tr T^T − T log λ_max(T)`. Every comparison with `c` is an exact rational inequality.

## Certified table

| `β` | `X_1` bracket | `T=1` | `X_2` bracket | `T=2` | `T_cert` |
|---:|---|---|---|---|---:|
| `1/5000` | `[9.9600e-5, 1.00008e-4]` | pass (`<c`) | `[-8.116e-7, 5.001e-9]` | pass | **1** |
| `1/4000` | `[1.24442e-4, 1.25013e-4]` | fail (`>c`) | `[-1.13349e-6, 7.81380e-9]` | pass | **2** |
| `1/2000` | `[2.48438e-4, 2.50052e-4]` | fail | `[-3.19744e-6, 3.12604e-8]` | pass | **2** |
| `3/4000` | `[3.72151e-4, 3.75117e-4]` | fail | `[-5.86226e-6, 7.03477e-8]` | pass | **2** |
| `1/1000` | `[4.95641e-4, 5.00208e-4]` | fail | `[-9.01048e-6, 1.25083e-7]` | pass | **2** |
| `3/2000` | `[7.42074e-4, 7.50469e-4]` | fail | `[-1.65079e-5, 2.81532e-7]` | pass | **2** |
| `1/500` | `[9.87904e-4, 1.00083e-3]` | fail | `[-2.53580e-5, 5.00667e-7]` | pass | **2** |
| `1/400` | `[1.23323e-3, 1.25130e-3]` | fail | `[-3.53697e-5, 7.82554e-7]` | pass | **2** |

For all rows `T=3,4,5` are also certified passing with upper endpoints at most `2.21e-11` (smallest `β`) and `9.82e-10` (largest `β`). Negative lower endpoints reflect the conservative vacuum floor `Tr(T^t)≥1`; upper endpoints are the rigorous passing bounds.

## Exact Potts-chain benchmark

For the 1D q-state Potts transfer matrix `T_{ij}=e^K δ_{ij}+(1−δ_{ij})`, symmetry and entrywise positivity make it a local reflection-positive transfer operator. Its spectrum is `e^K+q−1` (once) and `e^K−1` (`q−1` times), so `X_T=log(1+(q−1)e^{-q_T})` with `q_T=T log((e^K+q−1)/(e^K−1))` and `M_eff=q−1` exactly. Thus `X_T≤c` iff `q_T≥a_*+log(q−1)`.

At `K=1`, exact outward-rounded rational enclosures for `e` and directed logarithms give:
- `q=4`: `X_8∈[1.9939243951392355e-4,1.9939243951392355e-4]>c`, `X_9∈[5.9919449541887954e-5,5.9919449541887954e-5]<c`; `T_cert=9`; threshold `a_*+log3=10.109464600170…`. At `T=8`, `q_T≈9.62>a_*`, so edge-only testing would pass while `X_8>c`.
- `q=2`: `X_11∈[2.052241470750119e-4,2.052241470750119e-4]>c`, `X_12∈[9.484283387212955e-5,9.484283387212955e-5]<c`; `T_cert=12`.

## Validation

A pure-stdlib check script verifies all rational constants (`c=1/8192`, `δ=e^c−1`, `a_*=9.010852311502157…` to `<10^{-50}` width), the Potts fail/pass brackets and criterion inequalities, exact rational `2×2` trace-power identities, and mutation tests (doubling `c` flips a true fail to a pass; dropping the `q−1` multiplicity would misclassify `T=8`). Result: 18 checks pass, 0 fail.

## Scope

All statements are exact finite-box or solvable 1D-chain results. In particular, the 3D single-plaquette curve does not imply any 4D SU(2) Yang-Mills principal-box bound, which remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
