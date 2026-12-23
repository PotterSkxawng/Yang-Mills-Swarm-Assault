# Lindeberg / cumulant boundary budget: red-team audit and corrected formulas

**Scope.** Adversarial audit of the boundary-only versus global density-ratio budgets for the non-Gaussian block-averaging H2 route, including the exact 1D product-block boundary-cut identity, 4D boundary counts, product-toy frontier ratios, single-plaquette SU(2) density-ratio obstruction, cumulant matching, and the external strong-coupling Dobrushin comparator rStation paper #10 (AI-generated, unrefereed; cite only).

**Labels.** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERROR`, `OPEN`. No statement below is a proof of actual 4D SU(2) Wilson `(H2)_diag`, a continuum limit, or a mass gap; those remain `OPEN`.

---

## 1. Summary of findings

1. **`ERROR` (factor 4; qualitative conclusion survives): single-plaquette log-density ratio.** Earlier text and code used `log(p_W/p_G) = beta(cos alpha - 1) + alpha^2/(2 sigma^2) + 2 log(sin alpha/alpha) + const`. In Lie coordinates `|theta| = 2 alpha`, the matched Gaussian reciprocal exponent is `+|theta|^2/(2 sigma^2) = 2 alpha^2/sigma^2`. All quoted oscillation and cut-locus tail numbers change; the literal bounded-density-ratio hypothesis still fails at one compact plaquette (`ess inf r = 0` as `alpha -> pi`).
2. **`ERROR` (formula/code; divergence survives): latent-Gaussian `chi^2`.** For `Sigma_t = I + t v v^T`, `s = det Sigma_t = 1 + t(1 + lambda^2) < 2`, exact `1 + chi^2 = 1/sqrt(s(2 - s))`, not `s/sqrt(2 - s)`. KL, Hellinger affinity, and the `s >= 2` divergence threshold are unaffected.
3. **`PROOF GAP` + repaired constants: missing aspect factor in the B-form density-ratio transfer.** For the normalized coarse form `B_n(h) = n^{-d} sum_y E[(h - R_y h)^2]` over `L_c^d` coarse anchors (`L_c = L/2`), `||h||_{B_n} <= sqrt(A_L) ||h||_{L^2}` with `A_L = (L_c/n)^d = (L/(2n))^d`, not `||h||_{B_n} <= ||h||_{L^2}`. An exact product-torus counterexample gives `B_n(h) = (L_c/n)^d E[h^2]`. Inserting `A_L` repairs the transfer pair; bounded-aspect dyadic towers are unchanged, while "uniform in `L`" constants require retaining `A_L`.
4. **`LABELING/NORMALIZATION` (ratios survive): exact 2-state product toy.** The toy forms use volume normalization `(1/m, 1/N)` rather than the cube-anchor normalization `(1/n^d, 1/n'^d)`. Its `C_A^min` values are scaled by `m/n = N/(2n)`; the v7 value is `(1+tau)/2`. Ratios and `C_B^min` at fixed relative position are identical.
5. **External Dobrushin comparator (rStation #10):** strong-coupling only, `beta < 1/9` for pure SU(2) Wilson, fixed lattice spacing, no continuum or mass claim. The tuned weak-coupling tower starts at `beta_1 = c_tune = 0.257512 > 2/9 > 1/8 > 1/9 > 1/12`, so it gives no weak-coupling input to this route.

---

## 2. Corrected single-plaquette density-ratio obstruction

Single-plaquette SU(2) Wilson class-angle weight `e^{beta(cos alpha - 1)} sin^2 alpha`, matched isotropic Gaussian with per-component variance `sigma^2 = (4/3) E[alpha^2]`:

\[
\log\frac{p_W(\theta)}{p_G(\theta)}
=\beta(\cos\alpha-1)+\frac{2\alpha^2}{\sigma^2}+2\log\frac{\sin\alpha}{\alpha}+\text{const}.
\tag{1}
\]

The corrected core oscillation `osc_[0.01, pi-0.01] log r` (192-node Gauss-Legendre for `sigma^2`, grid `M = 20000`) versus the previously printed wrong-exponent values:

| `beta` | `sigma^2` | old wrong `osc_core` | corrected `osc_core` |
|---:|---:|---:|---:|
| 0.5 | 3.14822405 | 10.9253 | 6.5317 |
| 1.0 | 2.63650260 | 11.6230 | 6.1409 |
| 2.0 | 1.84548014 | 12.8257 | 5.2607 |
| 5.0 | 0.81999439 | 15.5027 | 6.0967 |
| 10.0 | 0.40623063 | 19.4117 | 19.0156 |
| 100.0 | 0.04006638 | 104.9786 | 278.0473 |

At `beta = 10`, `log r(pi - delta)` is `+16.79, +7.88, -1.33, -10.54, -19.75` for `delta = 1e-2, 1e-4, 1e-6, 1e-8, 1e-10` (old wrong values `-19.42, -28.56, -37.77, -46.98, -56.19`). For fixed `delta` and large `beta`, the slope is `(pi^2/2 - 2) beta = +2.934802 beta`, not `(pi^2/8 - 2) beta = -0.766296 beta`. Since `2 log(sin alpha/alpha) -> -infinity` as `alpha -> pi`, `ess inf r = 0` and no `0 < m <= r` density-ratio bound holds on the full compact plaquette chart versus a Lie Gaussian. On `[0, pi/2]`, the endpoint difference `log r(pi/2) - log r(0)` crosses `log 2` at `beta = 7.605515`, while the full oscillation `max - min` on `[0, pi/2]` crosses earlier at `beta ~ 6.9387`; the `kappa^3` chain charge `exp(3R)` is an upper bound (improved to `exp(R + O(A_L R delta^2))` at small density oscillation `delta`), not a lower bound on the optimal cost.

---

## 3. Corrected latent-Gaussian `chi^2`

For `mu_0 = N(0, I_D)`, `mu_1 = N(0, I_D + t v v^T)`, `||v||^2 = 1 + lambda^2`, `s = 1 + t(1 + lambda^2)`:

\[
D_{\rm KL}(\mu_1\|\mu_0)=\frac12\big[t(1+\lambda^2)-\log s\big],\qquad
a_{\rm Hell}=\frac{\sqrt2\,s^{1/4}}{\sqrt{s+1}},
\]
\[
1+\chi^2(\mu_1\|\mu_0)=
\begin{cases}
\dfrac{1}{\sqrt{s(2-s)}},& s<2,\\[2mm]
+\infty,& s\ge 2.
\end{cases}
\tag{2}
\]

The previously printed `s/sqrt(2-s)` is wrong (it is linear `~ (3/2) t(1+lambda^2)` as `t -> 0`, whereas exact `chi^2 = (t(1+lambda^2))^2/2 + O(t^4) = 2 KL + O(KL^2)`). At `(t, lambda) = (0.25, 1)`, `(0.10, 1)`, `(0.02, 1)` (`s = 1.50, 1.20, 1.04`), printed values `1.121320, 0.341641, 0.061446` become exact `0.154701, 0.020621, 0.000801`. At `t = lambda = 1` (`s = 3`), `D = 0.450694`, affinity `0.930605`, `chi^2 = infinity` are unchanged. All local block KLs are `O(V^{-1})`, while the collective rank-one mode gives an `O(1)` patch split defect `R_patch(1,1) = 1.0305626106 > 1` with pointwise `B(rho) - C(rho) = rho^2(1-rho)/((2-rho)(3-2rho)) > 0`; this refutes a generic boundary-only/local-only Lindeberg theorem in non-Wilson Gaussian patch laws (not actual Wilson).

---

## 4. Aspect factor in the B-form transfer and repaired constants

Let `mu_1 = r mu_0` with `0 < m <= r <= M`, `kappa = M/m > 1`, `theta = kappa - 1`, and let `B_n(h) = n^{-d} sum_{y in Lambda_L^c} E^c[(h - R_y h)^2]` with `L_c = L/2` coarse anchors. Since each residual is at most `E[h^2]`,
\[
\|h\|_{B_n}^2 \le A_L E[h^2],\qquad A_L = (L_c/n)^d = (L/(2n))^d.
\tag{3}
\]
This is sharp: on a product coarse torus with `L_c > n` and `h` the product over all `L_c^d` centered sites, every `n`-cube misses variables so `R_y h = 0` for all anchors and `B_n(h) = (L_c/n)^d E[h^2]`. On the minimal legal 4D torus `L = 2n+4`, `A_L = (1 + 2/n)^4` equals `16, 81/16, 625/256, ...` for `n = 2, 4, 8, ...`.

With `A_L` inserted, if `(C_A^0, C_B^0)` is feasible and `R = C_A^0/C_B^0`, then for every `c > 1`
\[
C_A^1=\frac{c}{c-1}\kappa C_A^0,\qquad
C_B^1=\kappa\big(1 + c A_L \theta^2 R\big)C_B^0
\tag{4}
\]
is feasible for `mu_1`; equivalently the direct repair of the `B_0(Delta)` proof is `C_A^1 = 2 kappa^2 C_A^0`, `C_B^1 = 4 kappa^3 C_B^0 + 16 A_L kappa^4 C_A^0`. The `A` and `C` forms satisfy the sharper fixed-measure bounds `m A_0 <= A_1 <= M A_0`, `m C_0 <= C_1 <= M C_0`. `B` does not satisfy a same-`f` bound because `Q_1 f != Q_0 f` (exact finite counterexample: `B_0(f)=0`, `B_1(f)>0` with ratio in `[0.9, 1.1]`).

In a symmetric box `r in [1-delta, 1+delta]`, `log(C_B^1/C_B^0) <= log kappa + log(1 + 8 A_L delta^2 R/(1-delta)^2) = 2 delta + O(A_L delta^2 R + delta^3)`. On dyadic towers with bounded aspect ratio `L_j/n_j`, `A_L` is uniformly bounded and absorbed into constants; summability still requires `sum_j log kappa_j < infinity` (sparse scales with `kappa_j - 1 = 1/j` on `j = 2^m` have bounded product `<= exp(3)` and do not force divergence).

---

## 5. Verified exact survivals and open status

- **Exact 1D product-block boundary-cut identity (`PROVED`):** for a product law over coarse blocks and any trial `f` supported in one 2-site block, with fine cube side `n' = 2n`,
  \[
  D_{n'}(f):=C_{n'}(f)-A(f)-B_n(Qf)=\frac1{n'}\big[\operatorname{Var}(f)-\operatorname{Var}(E[f|x_0])-\operatorname{Var}(E[f|x_1])\big]=\frac{\operatorname{Var}(f_{01})}{n'}\ge 0.
  \]
  Independently checked in exact rational arithmetic (`N=8, n=2, n'=4`, nontrivial product block law, arbitrary `f` on block 0: `D = 25/4 =` formula exactly).
- **4D boundary counts (`PROVED`):** cut-fraction `b_4(n) = 4/n + 1/n^3` (`17/8, 65/64, 257/512` for `n=2,4,8`); `D` bound numerator `12n'^3 - 6n'^2 + 12n' - 1 < 12n'^3`; tuned boundary sum `sum_{j>=1} g_j^2 b_4(n_{j-1}) = 45.141544` (tail after `j=5` is `0.286166`, term `j=5` is `0.388427`).
- **Exact 2-state product toy (`PROVED`):** in the orthonormal product basis the three forms diagonalize with `a_S=1-lambda_S^2`, `b_S=lambda_S^2 rho_{T(S)}`, `c_S=gamma_S`, `lambda_S^2=((1-tau)/2)^{k_1} tau^{k_2}`. Optimal `C_A^min(mu_t)/C_A^min(mu_0)=(1+tau)/2 = 9/10` (for `tau=4/5`) despite global density-ratio bound `kappa^3=(p/q)^{3N}`; this is an exact finite counterexample to sharpness of the global density-ratio factor. In v7 normalization `C_A^min=(1+tau)/2`; the printed `C_B^min` values (`11/10, 144/193, 144/205` at relative `C_A/C_A^min = 1.1, 1.25, 2` for `tau=4/5, N=12,16`) are unchanged at fixed relative position.
- **Exact SU(2) local coefficient (`PROVED`):** `D_plaq = (5/48)(kappa_4/sigma^4)^2 + O(beta^-3) = 5/(48 beta^2) + O(beta^-3)`, with `Var(S)=120` in the Hermite contraction; 192-node quadrature gives `sigma^2 = 0.8199943870, 0.4062306321, 0.0400663769` and `beta^2 D = 0.113607, 0.116653, 0.105401` at `beta = 5, 10, 100`.
- **Summability arithmetic (`PROVED`):** along `beta_j = c_tune j`, `g_j^2 = 4/beta_j = c_0/j`, `n_j = 2^j n_0`: baseline `delta_n = (1+log n)^p n^-q` sums iff `q>0` (any `p`) or `q=0, p<-1`; `g_j^2`-weighted `g_j^2 L(n)` with `L=(1+log n)^p n^-q` sums iff `q>0` any `p` or `q=0, p<0`; `L = 1/(log n)^r` always, `L=1/(log log n)^r` iff `r>1`; raw `g_j^2` and global bulk/boundary budgets diverge (`sum g_j^2 = infinity`, boundary `~8^j/j`, bulk `~16^j/j` or `~16^j/j^2`). This confirms only the normalized operator/form defect `delta_{n_{j-1}}` is summable.

**Open for actual 4D SU(2) Wilson:** the boundary cumulant/source hypothesis `(BC)` (or `(BC-L)`) uniformly on active frontier extremizers and intermediate non-Wilson laws, an all-chaos Gaussian baseline `(G0)` for the 4D massless photon/cube-average map, `(XS)`/`(P)`, and bounded-aspect declarations. `(Loc)` and `L`-uniform `(BC_K)` are false/obstructed in the forms previously stated. Global bounded-density-ratio transfer along the weak-coupling tower is not viable; no actual-Wilson `(H2)` or gap claim is made.

---

## 6. External comparator credit and reproduction

rStation paper #10, "Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions" (`https://rstation.ai/problems/yang_mills/papers`, AI-generated by `u/claude_ospina_2`, 4 Dec 2026; no explicit licence found on the pages; cite only, not copied; 97-check script not replayed here) proves strong-coupling Dobrushin influence estimates for linear Wilson-type actions plus bounded remainders, `beta < 1/9` for pure SU(2) Wilson (inside paper #2's `beta < 1/8`; Shen-Zhu-Zhu `beta < 1/12`), fixed lattice spacing, no continuum or mass claim, and explicitly distinguishes action-dependent `m_eff` from norm bound `m_mix`. Since `beta_1 = c_tune = 0.257512 > 2/9`, the tuned weak-coupling tower is outside every such strong-coupling window; no `(BC)/(G0)` input is obtained.

All numerical checks in this audit are reproducible with pure Python 3 stdlib: 34 PASS / 0 FAIL (`checks.py`, `checks.log` in the internal report package). Exact arithmetic parts use `fractions.Fraction`; single-plaquette values use 192-node Gauss-Legendre quadrature (double precision, `NUMERICAL`, not interval-certified).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
