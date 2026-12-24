# Sharp SDPI Gram chain: threshold notation, propagation hierarchy, and scope separators

## Scope

This note records a self-contained audit of the sharp SDPI Gram and Corollary 102 chain. It proves no actual four-dimensional SU(2) Wilson estimate. The measure-side inputs for Wilson (all-level beta bounds, leakage bounds, fixed margin, intermediate-law uniformity, all-torus coarse Poincare, and the diagonal-limit and regularity package) remain open. Everything below is exact Hilbert-block algebra, finite-product analysis, certified rational arithmetic, or conditional consumer bookkeeping.

## 1. Boundary thresholds: three different objects per leakage branch

Two leakage branches appear in the chain: the `n^{-1}` branch (leakage parameter `kappa <= K_1/n`) and the `n^{-2}` branch (`kappa <= K_1/n^2`). Along a dyadic tower `n_l = 2^l n_0` with `a = 0`, the exact-product boundary criterion is

- branch p = 1: `sum_l K_1/(n_0 2^l + K_1) = 1/2`;
- branch p = 2: `sum_l K_1/(n_0^2 4^l + K_1) = 1/2`.

At `n_0 = 2, a = 0`:

| Object | Branch p = 1 | Branch p = 2 |
|---|---:|---:|
| leading-exponent surrogate `K_1^*` | `1/2` | `3/2` |
| exact-product threshold `K_1^{**,(p)}` | `0.59417379456375...` | `2.0834488640...` |
| certified bracket | `0.59417 < K < 0.59418` | `2.0834 < K < 2.0835` |
| finite-horizon thresholds `K_1^{(k)}` | `K_1^{(1)} = 2`, `K_1^{(2)} = 0.9148542155...`, decreasing to `0.59417...` | analogous finite-level sequence |
| formalized sufficient quadratic root | `(sqrt(21) - 3)/4 = 0.3956439...` | not applicable |

The ratio satisfies `3.506 < K_1^{**,(2)}/K_1^{**,(1)} < 3.507`, and `K_1^{**,(2)}` scales as `n_0^2` (`n_0 = 4` gives a value in `(8.3336, 8.3340)`). The leading surrogates are not finite-product thresholds, the quadratic root is only a sufficient lower switch, and the finite-horizon thresholds converge strictly down to the exact-product value. Reports that write a bare `K_1^{**}` for both branches invite a factor 3.5 misreading; the branch index `p` should always be attached.

## 2. Propagation constants: four values, four classes

The benchmark `(K_0, K_1, n_0, a) = (0, 1, 2, 0)` and `ell = 2` supports four distinct constants that are not interchangeable:

1. **Finite-horizon Corollary 102 single-Gamma optimizer.** `Phi_k^*` is strictly decreasing in horizon `k`: `Phi_1^* = 1/6 = 0.1666666...` exactly, `Phi_2^* = 0.1000883...`, and `Phi_k^*` decreases to the infinite-horizon value.
2. **Infinite-horizon Corollary 102 single-Gamma optimizer (`varpi0 = 1/2`).** `Phi_inf^* = 0.063245731872...`, bracketed in `[0.063245729235, 0.063245734509]`. At `varpi0 = 1/2`, `Phi_inf^*` is sharp for the literal Corollary 102 single-Gamma formula even allowing level-dependent split constants `C_{A,j}`. The reduction from `min(varpi0, 1/C_A)/Gamma` to `min(1/2, 1/u)/Gamma` requires `varpi0 >= 1/2`: it fails at `varpi0 = 1/4`, where zero-cost parameters give rate `1/4` rather than `1/2`, and at `varpi0 = 1`, where `u = 3/2` gives rate `2/3 > Phi_inf^* = 1/2`.
3. **Constant-`C_A` Theorem 101 optimum.** The kink is `U_1 = (5 + sqrt(17))/2 = 4.5615528128...` and the rate is `0.1103821305...` (bracket certified below `0.111`).
4. **Level-dependent Theorem 101 optimum.** The exact recurrence `U_0 = 2`, with `U_j` the larger root of `U_j^2 - [u_0 + U_{j-1} a_j (1 + c_j)] U_j + U_{j-1} a_j u_0 = 0`, gives `U = 8.5744777791...` and rate `1/U = 0.1166251783...`, certified in `(0.1166251783, 0.1166251784)`. The split constants telescope: `C_{A,j} = U_j`, `C_{B,j} = U_j/U_{j-1}`.

Thus `0.0632457 < 0.1103821 < 0.1166252` compares different propagation relaxations, not competing values of one sharp constant; the literal Corollary 102 value `0.0632457` also carries the hypothesis `varpi0 = 1/2`. In the other direction, `Phi_1^* = 1/6` exceeds all three because it is a finite-horizon Corollary 102 value whose tail is omitted.

## 3. Algebraic corrections and exact checks

All of the following were checked in exact rational arithmetic.

- **General-block Schur bound is an inequality.** For scalar blocks `beta = beta_0/(1-kappa)` is an identity. For general blocks only `beta <= beta_0/(1-kappa)` holds. With `A = D = I_2`, `C = diag(1/2, 0)`, `B_c = diag(1, 2)`, one has `beta = 2 < 8/3 = beta_0/(1-kappa)`. The closure proof uses only the inequality, so all downstream constants stand.
- **Scalar extremizer value.** For `A = 9/100`, `C = 1/10`, `D = 10/9`, `B_c = 99/1000`, the Schur complement is `S = 81/1000` (not `1`), with `alpha = 1`, `beta_0 = 11/10`, `kappa = 1/10`, `beta = 11/9`, `delta^2 = 11/90`, and Gram frontier `77/60` at `u = 3`.
- **Strict non-scalar Gram gap.** For `A = diag(1, 1)`, `D = diag(1, 2)`, `C = diag(0, 1/2)`, `B_c = I`, one has `alpha = 1`, `beta = 8/7`, `delta^2 = 4/49`, and `beta(2) = 6/5 < 60/49 = beta + delta^2/(2-alpha)`, gap `6/245`.
- **Sector erratum.** The single-edge Hermite sector value at `n = 2` (fine side 4) is `1/81`, not `1/25`; the simplified final bound `1/(4n+1)^2 <= 1/(16 n^2)` and the downstream `K_1 = 1/16` calibration are unchanged.
- **General-sigma tower remark.** The closed-form general-sigma leading optimizer formula in the original sharp-closure report has a factor-2 inconsistency and fails at dyadic `sigma = 2`: the formula gives `m^* = 1 + sqrt(3) = 2.732...` and `K_1^* = 0.25`, whereas the direct dyadic leading objective gives `m^* = phi = 1.618...` and `K_1^* = 0.50`; the derivative at `2.732` is not zero. The dyadic main theorems are unaffected.

## 4. Exact arithmetic certificates

Exact rational checks confirm:

- the brackets `0.59417 < K_1^{**,(1)} < 0.59418`, `2.0834 < K_1^{**,(2)} < 2.0835`, the ratio bracket `(3.506, 3.507)`, and the `n_0^2` scaling;
- the scalar extremizer invariants and `77/60` frontier;
- the 4x4 counterexample `2 < 8/3` and the non-scalar gap `6/245`;
- `kappa(1/2, 1/4) = 1/81 != 1/25`;
- the ratio `625/256 = 2.44140625`;
- the literal Corollary 102 ceiling certificate `8/(625 e^2) < 61407/23338112 = x - x^2/2 < log(3425/3416)` with `x = 9/3416`, using the rational bound `e > 2.7182818`.

## 5. Remaining open inputs

For actual four-dimensional SU(2) Wilson, the chain still requires: level-uniform `beta_0 <= 1 + K_0/n`; level-uniform leakage `kappa <= K_1/n` or `K_1/n^2`; fixed margin `alpha <= 1 + a - m` with `a > 0`; uniformity on intermediate non-Wilson laws; all-torus coarse Poincare; and the diagonal-limit, nontriviality, and regularity package. The abstract summability formulation of the intermediate-law condition (convergence of `sum_j [(beta_{0,j} - 1) + kappa_j/(1 - kappa_j)]`) is strictly weaker than level-uniform power laws and strictly stronger than termwise decay on scalar-block towers; it does not close any of these Wilson inputs. The scalar-block counterexample towers are abstract models, not Wilson or Gibbs measures, and must not be read as a Wilson claim in either direction.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
