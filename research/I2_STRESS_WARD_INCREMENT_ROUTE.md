# Independent Ward-increment route to the Yang-Mills increment-birth input: exact conditional-covariance identity, sharp L² obstruction, and exact full-source threshold

## Summary

This note re-derives the increment-birth input `(I2)` behind the continuum stress-tensor/Ward identity for lattice gauge theory by a Ward-increment and conditional-covariance route distinct from the residual operator-product-expansion route. All non-open statements are finite-probability algebra, exact finite channel/Taylor arithmetic, or conditional implications. The actual four-dimensional SU(2) Wilson input `(I2)`, its residual OPE, exact coincident subtraction, density floor, Ward/F3, reconstruction and mass gap remain **open**.

## 1. Frozen input and scope

Let `a=L^{-N}`, `s_j=aL^j=L^{j-N}`, `V_j` the block-spin fields, `T_jg(V_{j+1})=E[g(V_j)|V_{j+1}]`, `H_j=I_j(V_j)` the renormalized high-chain Ward source and `D_j=H_j-T_jH_j`. For a frame probe `F_π` and profile `χ`, the input `(IB)` (Smith, *Yang-Mills construction*, `sec07.tex`, Prop. `s07:prop:FT`, Zenodo 24094979, CC-BY-4.0) is

```
|Cov_{μ_a}(F_π,D_j)| ≤ C_{π,η} ||χ||_{C^3} L^{(1+η)(j-N)} ||I_j||_j / ||χ||_∞,
0 ≤ j < N,  η ∈ (0,1),
```

with uniformity in `j,N` and lattice volume only, for fixed structural data `G,ρ,L,h,π,η,dictionary` (constants may depend on those and on `L`; `L` is not a uniformity variable).

## 2. Exact Ward-increment / conditional-covariance identity

Put `B_j=E[F|G_j]`, `A_j=B_j-B_{j+1}=B_j-Q_jB_j`, where `Q_j` is conditional expectation onto the coarser field. Then, exactly:

```
Cov(F,D_j) = E[A_j D_j] = E[A_j(H_j-Q_jH_j)] = E[A_j H_j]
           = E[ Q_j(B_j H_j) - (Q_j B_j)(Q_j H_j) ]
           = E[ Cov_{Q_j}(B_j,H_j) ],
```

because `E[D_j|G_{j+1}]=E[A_j|G_{j+1}]=0` and `Q_jA_j=0`. Moreover `E[A_jD_k]=0` for `j≠k`, so the cross-covariance matrix is diagonal. This is a finite-probability identity; it removes the residual dictionary from the formulation.

A probe-side sufficient route is: define `Λ_j(π)=sup{|E[A_j G(V_j)]| : G` gauge-invariant background-local of weighted order `≥6`, `||G||_j≤1}`. If

```
(PDual_η)   Λ_j(π) ≤ C_{π,η} ||χ||_{C^3} L^{(1+η)(j-N)} / ||χ||_∞
```

then `(IB_η)` holds with the same constant, because the high-chain source satisfies `I_j∈W_j^6` and `|Cov(F,D_j)|=|E[A_jI_j]|≤Λ_j(π)||I_j||_j`. `(PDual)` is strictly stronger than `(IB)` on a finite two-bit model, and is a candidate independent route; it is not proved for actual Wilson fields here.

## 3. Sharp L² obstruction

Using only the available non-OPE estimates - a one-step fluctuation bound `||A_j||_2≤C g_j s_j^{-4}` (worst-case cell count `s_j^{-4}`), the producer norm `||I_j||_j≤C q_j β_N a s_j^{-2}||χ||∞`, and `||D_j||_2≤2||H_j||` - Cauchy-Schwarz gives

```
|Cov(F,D_j)| ≤ ||A_j||_2 ||D_j||_2 ≤ C q_j β_N a g_j s_j^{-6},
```

whereas `(IB_η)` requires `C q_j β_N a s_j^{η-1}`. The ratio is `C' g_j s_j^{-5-η}`; `g_j` is only logarithmic in `1/s_j`, so the L² route is exactly five powers short for every `η≥0`.

Sharpness is certified by an explicit finite rational probability model on independent fair signs `ε_0,…,ε_{N-1}`: with `G_j=σ(ε_j,…,ε_{N-1})`, `a_j=s_j^{-4}`, `d_j=a s_j^{-2}`, `A_j=a_jε_j`, `D_j=d_jε_j`, `F=ΣA_k`, one has `E[A_jD_j]=a_jd_j=||A_j||_2||D_j||_2` (Cauchy-Schwarz equality) and ratio exactly `s_j^{-5-η}`. For `L=16`, `η=1/2`, `j=0` the ratio is `2^{22N}` exactly. This is a finite-model obstruction to an L²-only derivation, not a counterexample to actual Wilson.

## 4. Exact Taylor-order threshold and `κ<2`

For Taylor order `m=0,1,2`, residual weighted order `w`, dictionary dimension `d`, and weight-floor loss `s_j^{-κ}`, the per-step ratio to the `(IB_η)` budget is

```
Q_j = L^m a^{w-6} s_j^{m+d-w+1-κ-η} (1+\log(1/s_j))^P
    = L^m a^{w-6} s_j^{A-(w-6)} (1+\log(1/s_j))^P,  A:=m+d-5-κ-η.
```

For `w≥6`, `Q_j` is uniformly bounded iff `A≥0` (with endpoint log qualification `P≤0` at `A=0`), i.e. `κ+η≤m+d-5`; an `η∈(0,1)` exists iff `κ<m+d-5`.

Central inversion imposes `w≡m+1 (mod 2)` and `d≡m+1 (mod 2)`. Hence `(m=0,d=6)` is forbidden, while `(m=1,d=6)` is allowed and has exact physical `B_4` multiplicity `889>0` (ambient `1373` is not physical). After exact subtraction of `{0,4,5}`, the retained minimum `m+d-5` is `2`, attained by `(m=1,w=6,d=6)` and `(m=0,w=7,d=7)`. Thus, at `θ=0`,

```
σ_fixed(κ) = max(1,κ),     threshold κ<2,     η_max = min(1, 2-max(1,κ)).
```

Exact counterexample to the superseded `κ<1` requirement: at `L=16`, `κ=3/2`, `η=1/2`, the allowed channel `(m=1,w=6,d=6)` has `A=0`, `Q_j=16` for every `j,N`, and total channel ratio exactly `16`, while every `η>1/2` diverges. Thus a kinematic full-source channel with floor loss `κ=3/2` satisfies `(IB_{1/2})` but violates `κ<1`; the old `κ<1` was the forbidden `(m=0,d=6)` value.

## 5. First-order `d_C=6` deletion is power-neutral

Deleting the single channel `(m=1,w=6,d=6)` leaves `σ_fixed(κ)=max(1,κ)` unchanged: higher first-order channels `d≥8` retain the `7-w=1` term, and `(m=0,w=7,d=7)` retains `κ` and tolerance `2`. Any finite deletion of first-order channels leaves a channel with `7-w=1`, so `σ≥1` at `κ=0`. Only cancelling the entire `m=1` Taylor order lowers the raw exponent to `κ` (critical log at `κ=0`), while `(m=0,d=7)` keeps the full-source tolerance at `2`.

## 6. Verification and limits

An exact rational certificate (Python standard library `fractions`, no floats, deterministic) logs `PASS=156 FAIL=0`, covering the finite-probability identities, the sharp Cauchy-Schwarz witness and five-power divergence, strictness of the probe-dual condition, exact Taylor-order channel ratios and threshold checks, parity selection, and the deletion no-go.

All actual four-dimensional SU(2) Wilson estimates remain open. This note contains no actual-Wilson theorem or counterexample beyond conditional implications and finite/kinematic algebra.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
