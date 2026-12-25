# A four-dimensional single-Hamiltonian block-spin test of second-moment step invariance

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact algebraic computation in Q(sqrt(3), i)):** In a single periodic **4D** scalar quartic block-spin hierarchy on a `3 x 3 x 1 x 1` coarse torus with `L=2`, mass parameter `mu=1`, and quartic coupling `lambda=1`, the scalar second-moment coefficients at consecutive block depths `j=0` (`B=2`) and `j=1` (`B=4`) are
     `b_0 = 957313361/4277563290 ≈ 0.2238`,
     `b_1 = 566337249025938569495023324720292780324/1118479658984045188660720735240826384955 ≈ 0.5063`,
     with `b_1 - b_0 = 30970243027028995261918495580362471244321/109611006580436428488750632053600985725590 > 0` and `b_1/b_0 = 2.2625040240387255...`.
     Hence `b_0 != b_1`: iterated block averaging of one fixed 4D Hamiltonian does not force step invariance of the second-moment constants.
  2. **`PROVED` (dimension-4 rescaling check):** the one-step block rescaling factor is `card * s^2 = L^(4m) * L^(-4m) = L^((4-4)m) = 1` exactly (`L=2, m=1`: `16 * (1/4)^2 = 1`; `m=2`: `256 * (1/16)^2 = 1`). Multiplying `b_1` by this factor does not identify it with `b_0`. Thus the dimension-4 scale identity alone does not repair step dependence.
  3. **`PROVED` (independent dense-rational validation):** the Fourier/Bloch exact reduction reproduces dense rational computations in 1D (`M=3`, both depths: `54/1715`, `83698/15026823`), in 2D at depth 0 (`M=(3,3)`: `61819/879795`), and in 2D at depth 1 (`M=(3,1)`: `998361769/10744178445`), all as exact fractions.
  4. **`PROVED` (read-only source locators):** the audited Smith `sec03.tex` snapshot (SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`) defines `log Z^(k)(U)` via a step-indexed `Delta^(k)(U)` (line 188), states `b_j=c[log Z^(j)]` in step-`j+1` units (line 1339), uses the nested composite `V_j=M^j(U^*)` with `Delta^(j)` the depth-`j` Hessian (lines 1475, 1566), and contains no printed `b_j=b` or `Delta^(j)=Delta^(0)` cross-step identity. Uniformity of constants on line 126 is not equality of the functionals.
  5. **`COUNTEREXAMPLE` (model class only, not actual 4D SU(2) Wilson):** the exact rational pair `b_0 != b_1` above is a single-Hamiltonian counterexample in four dimensions to the inference "block averaging plus dimension-4 rescaling invariance forces `b_j` independent of `j`."
  6. **`OPEN`:** whether Balaban's actual 4D SU(2) Wilson constants satisfy `b_j=b` across steps; actual Wilson existence, mass gap, and the Clay problem remain open.
- **Scope:** exact finite-volume 4D scalar quartic block-spin hierarchy, exact rational/algebraic linear algebra, dimension-4 rescaling arithmetic, and read-only Smith TeX locators. This is not Balaban's actual infinite-volume gauge-covariant operator `Delta^(k)`, not a 4D SU(2) Wilson theorem, and gives no mass-gap or Clay conclusion.
- **Constants:** `L=2`, `lambda=1`, `mu=1`, coarse torus `(3,3,1,1)`; fine lattice sizes `(6,6,2,2)` (144 sites, depth 0) and `(12,12,4,4)` (2304 sites, depth 1); block sides `B=2,4`; `b_0=957313361/4277563290`; `b_1=566337249025938569495023324720292780324/1118479658984045188660720735240826384955`; `b_1/b_0=2.2625040240387255...`; dimension-4 factors `1,1` for `m=1,2`, dimension-3 factor `1/2`.
- **Files:** `REPORT.md`; `certify_4d_step.py`; `certify.log` (21 PASS / 0 FAIL, pure Python 3 standard library, deterministic, about 20 s CPU).
- **One-line public summary:** An exact 4D single-Hamiltonian quartic block-spin computation yields consecutive second-moment coefficients `b_0 != b_1` even though the dimension-4 rescaling factor is exactly 1, so rescaling invariance plus block averaging does not imply step invariance; the actual Wilson step-invariance question stays open.
- **Opening exploited:** the prior-wave 1D quartic block-spin counterexample and source obstruction; the prior-wave dimension-4 rescaling identity `card*s^2 = L^((d-4)m)=1` together with its explicit warning that the 1D model does not test four dimensions; the Smith `sec03.tex` nested depth-`j` definitions of `log Z^(j)` and `Delta^(j)`; and the exact-model scope limit left open by the earlier 1D rational certificate.
- **Ledger item moved:** step invariance of Balaban `(B3)(c)`/Smith second-moment constants `b_j=c[log Z^(j)]`. Status moves from "1D model counterexample + abstract-kernel separator, 4D single-Hamiltonian case untested" to **exact 4D single-Hamiltonian model-class `COUNTEREXAMPLE` (`PROVED` exact rational values)** with the dimension-4 rescaling loophole explicitly closed at model-class level; the actual 4D SU(2) Wilson step-invariance status remains `OPEN`, and no conditional closure is upgraded.

## 1. Model and exact definitions

Work on the periodic 4D lattice with dimensions `N_d = M_d B`, where the coarse torus is `M=(3,3,1,1)` and the block side is `B=L^(j+1)` in every direction (`L=2`). The Hamiltonian is the single fixed action

`S(phi) = sum_i [ (1/2) sum_{d=1}^4 (phi_{i+e_d} - phi_i)^2 + (mu/2) phi_i^2 + (lambda/4) phi_i^4 ]`,

with `mu=1`, `lambda=1`. At the symmetric point `phi=0`, the Hessian `K(0)` is the graph Laplacian plus mass: diagonal `2D + mu = 9`, off-diagonal `-1` on each of the 8 torus neighbours. Its Fourier eigenvalues are `lambda_k = mu + 2 sum_d (1 - cos k_d)`.

Let `M_B` be block averaging over blocks of side `B` in all four directions (there are `M_tot=9` coarse sites). For a coarse field `W`, let `phi_j(W)` be the minimizer of `S` on the fibre `{phi : M_B phi = W}`. At `W=0`, `phi_j(0)=0` and the linear response `v_q = d phi_j / dW_q` solves the constrained Hessian problem. The one-loop Gaussian factor at depth `j` is

`log Z^(j)(W) = (1/2) log det(K(phi_j(W))|ker M_{L^j}) - (1/2) log det(K(phi_j(W))|ker M_{L^{j+1}}) + const`,

with `ker M_1={0}` for `j=0`, exactly the nested structure of the scalar block-spin analogue of Smith's level decomposition. The kernel `Pi_j(a-b) = d^2 log Z^(j)/ dW_a dW_b |_{W=0}` is translation-invariant on the coarse torus. As the scalar-kernel analogue of the 1D second-moment functional (and of Smith's `c[Psi]=sum_x Pi^12(x) x_1 x_2` in a one-component toy), define

`b_j = sum_x Pi_j(x) d_1(x_1)^2`,

where `d_1` is the signed periodic distance on the coarse cycle of length 3 (`d_1(0)=0, d_1(1)=1, d_1(2)=-1`). The cross moment `sum_x Pi_j(x) d_1(x_1)d_2(x_2)` vanishes by the `3 x 3` reflection symmetry in this model; the direction-1 second moment is the direct 4D lift of the 1D `sum_x Pi(x) x^2` test used previously.

## 2. Exact Fourier/Bloch reduction

Because `K(0)` is translation-invariant, decompose fine fields into coarse Bloch sectors labelled by `p_d = 2*pi*n_d/M_d`, `0 <= n_d < M_d` (9 sectors). Inside sector `p`, the internal block coordinates `r in {0,...,B-1}^4` carry `B^4` Fourier modes `e_l(r) = exp(i k_l . r)` with `k_{l,d}=2*pi*(n_d+M_d l_d)/(M_d B)`. All phases lie in `Q(sqrt(3), i)` for `M=(3,3,1,1)`, `B in {2,4}` (cyclotomic angles with `N in {1,2,3,4,6,12}`): the certificate implements exact arithmetic as pairs `a+b*sqrt(3)` with rational coefficients for real and imaginary parts.

For a sector `p`:

- The constant vector `u` has internal Fourier coefficients `c_l = B^{-4} sum_r exp(i k_l . r)`, normalized by `sum_l |c_l|^2 = 1`.
- The constrained response `h_p(r)` (normalized to block average 1) is `h_p(r) = [ sum_l (c_l^*/lambda_l) exp(i k_l.r) ] / den_p`, with `den_p = sum_l |c_l|^2/lambda_l`, for `p != 0`; for `p=0`, `h_0(r)=1`.
- The diagonal of the inverse of `K(0)` restricted to `ker M_B` in sector `p` is `(G_p)_{rr} = B^{-4}[ sum_l 1/lambda_l - den_p |h_p(r)|^2 ]` for `p != 0` (all `lambda_l>0`), and `(G_0)_{rr} = B^{-4} sum_{l != 0} 1/lambda_l`.
- For the previous block side `B_prev=L^j`, the same formula with `M_prev = N/B_prev` gives `G_prev` on `ker M_{B_prev}`; for `j=0`, `G_prev=0`.

The quartic Hessian at `phi_j(W)` has diagonal `2D + mu + 3 lambda phi_i^2`; its first derivative in `W` vanishes at `W=0` and its second derivative has diagonal entries `6 lambda v_a(i) v_b(i)`. Restricting the determinant to `ker M_{B_prev}` minus `ker M_B` gives

`Pi_j(a-b) = 3 lambda / M_tot * sum_p exp(-i p.(a-b)) sum_r (g_prev(r)-g_B(r)) |h_p(r)|^2`,

and summing against `d_1(x_1)^2` yields `b_j`. Every step uses exact rational arithmetic only; no floating point enters the values or inequalities.

## 3. Exact results and independent validation

For `M=(3,3,1,1)`, `L=2`, `mu=1`, `lambda=1`:

| depth `j` | block `B` | fine lattice | exact `b_j` | decimal |
|---|---|---|---|---|
| 0 | 2 | `(6,6,2,2)`, 144 sites | `957313361/4277563290` | `0.2238...` |
| 1 | 4 | `(12,12,4,4)`, 2304 sites | `566337249025938569495023324720292780324/1118479658984045188660720735240826384955` | `0.5063...` |

Exact comparisons certified in the log: `b_1 - b_0 = 30970243027028995261918495580362471244321/109611006580436428488750632053600985725590 > 0`, `b_1/b_0 = 2.2625040240387255...`, both nonzero; the exact check `b_0 != b_1` passes. Every rational returned has zero `sqrt(3)` coefficient, so the exact values are rational as displayed.

Independent dense-rational validation (same `K(0)`, explicit bases of `ker M_B`, rational Gauss-Jordan inversion, direct trace formula) gives exact agreement at every test point:

| model | `M` | `B` / `B_prev` | Fourier/Bloch `b` | dense rational `b` |
|---|---|---|---|---|
| 1D | `(3,)` | `2 / -` | `54/1715` | `54/1715` |
| 1D | `(3,)` | `4 / 2` | `83698/15026823` | `83698/15026823` |
| 2D depth 0 | `(3,3)` | `2 / -` | `61819/879795` | `61819/879795` |
| 2D depth 1 | `(3,1)` | `4 / 2` | `998361769/10744178445` | `998361769/10744178445` |

These validations exercise the same sector factorization, block constraint, previous-block determinant subtraction, and second-moment summation used in the 4D computation; the 4D certificate has no floating-point operations.

## 4. Dimension-4 rescaling does not remove the discrepancy

A single block of side `L^m` in `d` dimensions contains `L^(dm)` roots. Under unit-lattice rescaling the constant-curvature potential scales by `s=L^(-2m)`, so the second-moment multiplier is `card * s^2 = L^((d-4)m)`. For `d=4` this is exactly `1` for every `m` (`16*(1/4)^2=1` at `m=1`; `256*(1/16)^2=1` at `m=2`), while for `d=3` it is `1/2` at `m=1`. The certificate checks these exact identities. Since the 4D pair above has `b_0 != b_1` even at `d=4` and the rescaling factor is `1`, multiplying `b_1` by the dimension-4 factor leaves it unequal to `b_0`. Thus the dimension-4 scale identity is a necessary consistency feature of the conditional argument, not a sufficient proof of step invariance; the missing datum is genuinely the cross-step identity of the rooted functional `Delta^(j)` at the trivial background.

## 5. Line-level source audit

Read-only checks in `certify.log` pin the audited Smith snapshot by SHA-256 and verify the exact lines:

- line 126: structural constants "none depends on the step, the depth, the torus or the couplings": uniformity of constants, not equality of `b_j`;
- line 188: `log Z^(k)(U) = log integral dB delta(Q~B) exp(-1/2 <B, Delta^(k)(U) B>)`: the Gaussian factor is step-indexed;
- line 1339: `b_j = c[log Z^(j)]` in units of step `j+1`: per-step definition, no `b_j=b`;
- line 1475: `U^*=U_n(W)` and `V_j=M^j(U^*)`: the level-`j` minimizer is a `j`-fold composite, not a one-block variable;
- line 1566: `Delta^(j)` is the second variation of `G_j + A circ U_j` on `{M(V)=V_{j+1}}`: depth-`j` Hessian.

The TeX scan finds no printed `b_j = b` or `Delta^(j) = Delta^(0)` cross-step identity. Combined with the exact 4D model-class counterexample, the source obstruction and the model obstruction now agree in four dimensions: `b_j=b` must be added as an independent homogeneity premise, not inferred from block averaging or rescaling invariance.

## 6. Reproduction, controls, labels

- `python3 certify_4d_step.py` writes `certify.log`: **21 PASS / 0 FAIL**, deterministic, pure Python 3 standard library, about 20 seconds CPU. It includes exact dense-rational validation at four independent test points, exact source SHA/line checks, dimension-4 rescaling checks, a false-invariance rejection (`b_0 != b_1`), and checks that multiplying `b_1` by the dimension-4 factor never produces `b_0`.
- **`PROVED`:** exact algebraic values, exact difference/ratio, dense-rational validation, dimension-4 rescaling arithmetic, source SHA/line locators, and non-vanishing of the step discrepancy.
- **`COUNTEREXAMPLE` (model class only):** one fixed 4D scalar quartic Hamiltonian with iterated block averaging has `b_0 != b_1`. It is not a computation of Balaban's actual infinite-volume `Delta^(k)` and not a 4D SU(2) Wilson counterexample.
- **`OPEN`:** actual 4D SU(2) Wilson step invariance of `b_j`, the other Wilson existence/UV-OS inputs, mass gap, and Clay. No actual-Wilson or mass-gap claim is made.
- **Credits:** T. Bałaban, Comm. Math. Phys. 85, 86, 98, 99, 102, 109, 116 (publisher OCR extracts, read-only); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), TeX snapshot read-only. No external code copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
