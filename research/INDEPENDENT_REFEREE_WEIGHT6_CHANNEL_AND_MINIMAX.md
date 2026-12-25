# Independent Referee Verification of Weight-6 Channel Multiplicity, Density Constant, and Minimax Floor Loss

## Summary

An independent pure-standard-library exact computation over the 384 signed permutation matrices of the four-dimensional hyperoctahedral group `B_4` reproduces the three-level weight-6 multiplicity reconciliation:

- ambient formal word space `V6big` (dimension 780): first-order multiplicity **1373**;
- bosonic quotient `V6bos` (dimension 590): **1048**;
- actual gauge-invariant local-polynomial dictionary `V6` (dimension 500): **889**.

The exact kernel decomposition is `1373 - 889 = 484 = 159 + 325`, where `159 = 632 - 473` comes from the 15-dimensional differentiated-Bianchi relation module inside `Sym^2(R^4) ⊗ Λ^2 R^4` and `325 = 705 - 380` from `Λ^2(DF)` (dimension 190). At module level, `780 - 500 = 280 = 90 + 190`. The 16 differentiated-Bianchi relations have exact rank 15 over the rationals, their span is `B_4`-invariant, and the quotient `J_4 = Sym^2(R^4) ⊗ Λ^2 R^4 / R15` has character `h_3 h_1 - h_4` on all 384 elements. The order-zero selection values `Hom_{B_4}(R^4 ⊗ V_4, V_6) = 0` and `Hom_{B_4}(R^4 ⊗ V_4, V_5) = 53` are confirmed. Scope: finite `B_4` representation theory only; continuous `O(4)` refinement is not computed, and no actual four-dimensional SU(2) Wilson OPE, Ward, reconstruction, or mass-gap theorem is claimed.

The same referee computation identifies a binding correction to the weighted channel margin. For the surviving first-order `m=1, w=6, d_C=6` channel (multiplicity 889), the exact weighted raw factor with floor loss `s_j^{-κ}` is

```
W(κ) = a^{-1} L Σ_{j=0}^{N-1} s_j^{1-κ},   s_j = a L^j,
```

whose effective power is `max(1, κ)` (with a critical `N`-log at `κ=1`), not `1+κ`. Equivalently the per-step `(IB_η)` ratio `L s_j^{2-κ-η}` is uniform in `N` iff `κ+η <= 2`. Since `η>0` can be chosen arbitrarily small, the exact fixed-`d_C <= 5` weight-floor tolerance is **`κ < 2`**, not `κ < 1`. The `1+κ`/`κ<1` formula applies only to the order-zero `m=0,w=7,d_C=6` channel, which is removed by `Hom_{B_4}(R^4 ⊗ V_4, V_6)=0`.

Additional independently verified finite/abstract results:

- **Density floor:** `N_P = 6 n'^2(n'+1)^2 <= 24 n'^4`, giving `ρ_B >= exp(-12 β n'^2(n'+1)^2) >= exp(-48 β n'^4)`. The inherited `exp(-768 β n'^4)` bound is valid but loose by a uniform factor 16. The sign-inverted Jensen lower bound `ρ_B >= exp(-β N_P)` is false: for one plaquette at `U_p = -I`, `Z(β) >= e^{-β}(1+β^2/8) > e^{-β}`, so `ρ(-I) = e^{-2β}/Z < e^{-β}/(1+β^2/8) < e^{-β}`. Actual Wilson finite-`κ` floor remains open.
- **Exact minimax value:** for the absolute-budget recursion with `0<C<=1/2` and initial `w=1`, `U_2(1) = 19C/27`; at `C=1/2`, `U_2(1) = 19/54`, sharper than the rational upper bound `1427/3822`. With `f(x)=1/2` on `x<=1/2` and `f(x)=1/(2x)-1/(8x^2)` on `x>1/2`, the line `l(x)=1/2-4x/27` satisfies `f(x)-l(x)=4x/27>=0` for `x<=1/2` and

  ```
  216 x^2 (f(x)-l(x)) = 32x^3 - 108x^2 + 108x - 27 = (2x-3)^2 (8x-3) >= 0
  ```

  for `x>=1/2`, so `E f(X) >= l(E X) = l(1) = 19/54`. The two-point law `P(X=0)=1/3`, `P(X=3/2)=2/3` has mean 1 and `E f = 19/54`. The complementary `C=1, w=1<2C` value `(101-14√7)/108 in (9/16,19/32)` remains valid and is not contradicted.
- **Finite channel and frame constants:** `C_6(F_0)=6` and `B_4`-invariant on all 384 elements; `raw(m=1,w=6,d_C=6)=raw(m=0,w=7,d_C=6)=a^{-1}L(1-a)/(L-1)` exact; unique inclusion-minimal order-zero subtraction `{0,4,5}` (dimension 142; connected `{4,5}`, dimension 141); frame contact dimensions `dim End_{B_4}(V19)=5` and `dim Hom_{B_4}(Λ^2 R^4, End(V19))=10`.

## Verification method

A single deterministic Python 3 standard-library script uses exact integer and rational arithmetic, reads no files, and records 72 passing checks with zero failures. It independently enumerates `B_4`, computes power traces and all representation characters, performs exact rational row reduction of the differentiated-Bianchi relations, verifies quotient characters on all 384 elements, tests the weighted first-order channel for `κ in {0, 1/2, 1, 3/2, 2, 5/2}` at `L=4` and `L=16`, checks the support-line polynomial identity and minimizing law, and verifies the density and frame arithmetic. Seed and companion certificates rerun with zero failures: 98/0, 781/0, 2413/0, 25/0, 62/0, 219/0, 90/0, 7116/0, 335/0, 463/0, and 41/0.

## Scope and open inputs

All exact statements above are finite representation theory, finite-volume combinatorics, or abstract minimax/kinematic algebra. No actual 4D SU(2) Wilson `(I1)`, weighted density or operator-representative floor, analytic OPE with exact coincident `d_C <= 5` subtraction, dynamical `d_C=6` vanishing/subtraction, `(I2)`, `E`, Ward/F3, scalar/frame `E1`, Wightman reconstruction, or mass gap is proved or refuted. Those remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
