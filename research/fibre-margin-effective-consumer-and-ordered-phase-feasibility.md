# Sharp effective-margin consumer theorem, corrected ordered-phase feasibility, and revised H2 and mass-gap cards

## Summary

In the block-averaging bridge from a range-compressed fibre margin `rho` to the split inequality H2 and a conditional mass-gap lower bound, the sharp level-uniform transport constant is

`K_1 = min(R_D, u - m) K_W / (4 n_0)`.

Here `rho <= R_D` is the effective fibre bound, `alpha_SDPI <= u - m` is the coarse Schur/SDPI margin, `W <= K_W` is weighted coherence, and `n_0` is the coarsest block scale. The previously quoted `/8` constant is the special case `n_0 = 2` and is loose by `n_0/2` for larger starts.

On actual four-dimensional `SU(2)` Wilson theory in the ordered phase, the full-space fibre margin is capped by `alpha_D >= A_ord(n_0) = (2 n_0 / (2 n_0 - 1))^3` uniformly in `beta_W`. Since `alpha_D <= alpha_SDPI <= u - m`, any full-space boundary-branch consumer must satisfy `u - m = 1 + a >= A_ord(n_0)`, i.e. `a >= A_ord(n_0) - 1 > 0`. This condition was missing from the previous boundary-branch feasibility analysis. It rules out every `a = 0` point for finite `n_0`, including the earlier "minimal consistent" samples, and makes `n_0 = 4` with `a_min = 169/343` the first admissible boundary-branch start. At that point the certified conditional constants are `K_1 = 32/343`, `K_1^* = 7569/43904`, `Gamma_k < exp(16976/89523) < 1.208798930`, `varpi > 0.413633721`, and, at independent physical scale `ell = 2`, `m_*^{imp} > 0.001749351`.

A separate effective bound `rho <= R_D` is not subject to the `A_ord` lower bound: `rho <= alpha_D`, not the reverse. At `beta_W = infinity`, the block operator is diagonal in a product basis adapted to coarse and fibre subspaces, so the off-diagonal coupling vanishes and `rho = 0` by convention. With an optional effective bound `R_D = 1` at `n_0 = 4`, `a = 169/343`, the constants improve to `K_1 = 1/16`, `Gamma_k < exp(16807/133632) < 1.134022191`, `varpi > 0.440908479`, and `m_*^{imp} > 0.001864702`.

Every actual-Wilson hypothesis remains open: no actual four-dimensional `SU(2)` Wilson fibre margin, weighted coherence, SDPI margin, coarse excess, all-tori block positivity, Smith `E`, H2, or continuum mass gap is proved here. All theorems are finite-dimensional block algebra, exact finite-torus ordered-limit statements, or conditional consumer statements.

## 1. Definitions

At a scale with coarse side `n`, fine block side `n' = 2n`, and finite coupling, write the block operator on the coarse/fibre split as

`T = [[A, C], [C*, D]] > 0`, with `0 <= T <= c_0 I` and `c_0 = (L/n)^4`.

Define

- `alpha_D = 1 / lambda_min(D)`;
- `W = n'^2 ||C* A^{-1/2}||^2`;
- `kappa = ||A^{-1/2} C D^{-1} C* A^{-1/2}||`;
- `S_V = D - C* A^{-1} C` and `alpha_SDPI = 1 / lambda_min(S_V)`;
- `R = closure(range C*)`, `rho = ||(P_R D^{-1} P_R)|_R||`, with `rho = 0` when `C = 0`.

The following block inequalities are exact:

`rho <= alpha_D <= alpha_SDPI`, and `kappa <= rho W / n'^2`.

They are sharp: `rho = alpha_D` iff `R` meets the bottom eigenspace of `D`; a decoupled soft fibre mode gives `alpha_D` unbounded while `rho`, `W`, and `kappa` stay fixed.

Along a dyadic tower, `n_0 >= 1`, `n_j = 2^j n_0`, `n'_j = n_j`, `L_j = 2^j L_0`, and the coarse step is `n_{j-1} = n_j / 2`. The physical tuning scale `ell = n_0 a_lat` is independent of fibre-margin constants.

## 2. Sharp effective-margin consumer theorem

Assume on every rung `j = 1, ..., k` and every intermediate law:

- `(W)`: `W_j <= K_W`;
- `(S)`: `alpha_SDPI,j <= u - m`, with `m > 0`, `u >= 1/2`, and `r = u/m > 1`;
- `(B)`: `beta_0,j <= 1 + K_0 / n_{j-1}`;
- optionally `(F_eff) rho_j <= R_D`, or the raw bound `(F) alpha_D,j <= a_0` with `R_D = a_0`, or no separate fibre bound (`R_D = infinity`).

Put `R_eff = min(R_D, u - m)` and `K_1 = R_eff K_W / (4 n_0)`. Require `n_{j-1} > K_1` for every rung, and `n_0 >= 2 K_1` for the closed-form product bound. Then:

1. `kappa_j <= R_eff K_W / (4 n_{j-1}^2) <= K_1 / n_{j-1}` for every rung, with equality at `n_{j-1} = n_0` for blocks attaining `rho = R_D` and `W = K_W`.
2. With `C_A = u` and

   `C_{B,j} = (1 + K_0 / n_{j-1}) (1 + r K_1 / (n_{j-1} - K_1))`,

   the split inequality `S(n_j, n_{j-1}; u, C_{B,j})` holds on every rung.
3. If `n_0 >= 2 K_1`, then `Gamma_k = product_j C_{B,j} <= exp(Gamma_bd)` with `K_inf = K_0 + r K_1` and

   `Gamma_bd = 2 K_inf / n_0 + 8 r K_1^2 / (3 n_0^2)`.

Because `(S)` implies `alpha_D <= alpha_SDPI <= u - m`, a separate raw fibre bound is never tighter than `u - m`; the complete consumer theorem is already valid with `R_D = infinity`. The strictly weaker effective bound `rho <= R_D` is the correct separate fibre target; if `R_D < u - m`, it sharpens `K_1` to `R_D K_W / (4 n_0)`.

## 3. Corrected ordered-phase feasibility

For actual four-dimensional `SU(2)` Wilson theory on a legal torus with full-space fibre block, uniform in coupling, the ordered-phase single-link mode gives

`alpha_D >= A_ord(n_0) = (2 n_0 / (2 n_0 - 1))^3`

at the first rung `n'_1 = 2 n_0`. Since `alpha_D <= alpha_SDPI <= u - m`, any full-space consumer with `(S)` must satisfy

`u - m >= A_ord(n_0)`.

In the boundary branch `u = 2`, `m = 1 - a`, `u - m = 1 + a`, `r = 2 / (1 - a)`, `0 <= a < 1`, this is

`a >= A_ord(n_0) - 1 > 0`,

together with the Gram budget

`min(R_D, 1 + a) K_W <= n_0^2 (1 - a)^2 / (1 + a)`.

Specializations:

- raw `(F)` with tightest `a_0 = A_ord(n_0)`: `A_ord(n_0) K_W <= n_0^2 (1 - a)^2 / (1 + a)`;
- `(S)`-only: `K_W <= n_0^2 (1 - a)^2 / (1 + a)^2`;
- effective `R_D <= 1 + a`: `R_D K_W <= n_0^2 (1 - a)^2 / (1 + a)`, with no lower bound `R_D >= A_ord(n_0)`.

Since `A_ord(n_0) > 1` for every finite `n_0`, every `a = 0` point is excluded. For `K_W = 1`:

- `n_0 = 1, 2`: empty (`a_min = 7` and `37/27 > 1`);
- `n_0 = 3`: empty (`a_min = 91/125 > 1/2`, while the budget fails at `a = 1/2` and is strictly decreasing in `a`);
- `n_0 = 4`: first admissible start. `a_min = 169/343 = 0.492711...`; `a = 1/2` is admissible because `1 + a = 3/2 >= 512/343 = A_ord(4)` and `512/343 <= 8/3`. Raw window: `[169/343, 0.612176...]`; effective `R_D = 1` window: `[169/343, (33 - sqrt(129))/32 = 0.676329...]`; `(S)`-only window: `[169/343, 3/5]`.
- `n_0 = 5, 8`: `a = 1/2` is admissible.

The effective margin `rho` is not constrained by the ordered-phase cap: at coupling infinity the block operator is diagonal in a product basis adapted to the coarse/fibre split, so `C = 0`, `R = {0}`, and `rho = 0`. At finite coupling no continuity of `rho` is claimed, and at the abstract block level `rho = 1` coexists with `alpha_D` arbitrarily large. A uniform effective bound `rho <= R_D` for actual Wilson remains open.

## 4. Certified conditional constants

Boundary branch with `u = 2`, `K_W = 1`, `K_0 = 0`, `n_0 = 4`, `ell = 2`. Intervals for `exp` are rigorous Taylor-geometric rational bounds. `varpi = 1 / (2 Gamma_k)`; `m_*^{imp} = varpi / (16 e^2 ell)`; `m_*^{Cor102} = 16 varpi / (625 e^2 ell)`; the ratio is `625/256`.

| Point | `a` | Fibre input | `r` | `u - m` | `K_1` | `K_1^*` | `Gamma_bd` | `exp(Gamma_bd)` upper | `varpi` floor | `m_*^{imp}` floor | `m_*^{Cor102}` floor |
|---|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Raw minimal | `169/343` | `a_0 = 512/343` | `343/87` | `512/343` | `32/343 = 0.093294461` | `7569/43904 = 0.172398870` | `16976/89523 = 0.189627247` | `1.208798930` | `0.413633721` | `0.001749351` | `0.000716534` |
| Raw simple | `1/2` | `a_0 = 512/343` | `4` | `3/2` | `32/343 = 0.093294461` | `1/6 = 0.166666667` | `67904/352947 = 0.192391492` | `1.212144970` | `0.412491915` | `0.001744522` | `0.000714556` |
| Effective minimal | `169/343` | `R_D = 1` | `343/87` | `512/343` | `1/16 = 0.0625` | `7569/43904` | `16807/133632 = 0.125770773` | `1.134022191` | `0.440908479` | `0.001864702` | `0.000763782` |
| Effective simple | `1/2` | `R_D = 1` | `4` | `3/2` | `1/16 = 0.0625` | `1/6` | `49/384 = 0.127604167` | `1.136103207` | `0.440100861` | `0.001861286` | `0.000762383` |

Exact 60-level products `product_{j=1}^{60} C_{B,j}` are, respectively, `1.198718488`, `1.201795861`, `1.129748306`, and `1.131718621`, all below the corresponding `exp(Gamma_bd)` upper bounds. The constants are strictly increasing in `a` at fixed fibre input, so `a_min` is optimal in each window. All four rows are conditional on the listed hypotheses; none asserts an actual-Wilson bound.

## 5. Consumer cards

### H2 card (conditional)

Hypotheses: `(W)`, `(S)`, `(B)`, side conditions `n_{j-1} > K_1` and `n_0 >= 2 K_1`, and optionally `(F_eff) rho_j <= R_D` or raw `(F) alpha_D,j <= a_0` (take `R_D = a_0`). Actual-Wilson admissibility addendum: if `(S)` is to hold for actual full-space Wilson uniformly in coupling, then necessarily `u - m >= A_ord(n_0)`; in the boundary branch `a >= A_ord(n_0) - 1` and `min(R_D, 1 + a) K_W <= n_0^2 (1 - a)^2 / (1 + a)`.

Conclusion: `C_A = u`, `C_{B,j}` and `Gamma_bd` as in Section 2, hence H2 on the whole tower. For actual Wilson, `(F)`, `(F_eff)`, `(W)`, `(S)`, `(B)`, and H2 remain open.

### BP and mass-gap card (conditional)

Add all-tori coarse block positivity `(H1) BP(n_0, varpi_0)`, the diagonal continuum limit, nontriviality, bounded-`Z`/absolute-continuity, and the repaired regularity package. Then Corollary 102 gives `BP(n_k, varpi)` with

`varpi = min(varpi_0, 1/u) / Gamma_k >= min(varpi_0, 1/u) / exp(Gamma_bd)`,

and every continuum limit has

`sigma(H) subset {0} union [m_*^{Cor102}, infinity)`, with `m_*^{Cor102} = 16 varpi / (625 e^2 ell)` and `m_*^{imp} = varpi / (16 e^2 ell)`.

The certified floors at `ell = 2` are those of Section 4. All-tori `(H1)`, regularity, the actual-Wilson mass gap, and the Clay problem remain open. The actual-Wilson strong-coupling top-rung theorem supplies only a restricted-window raw fibre bound (`alpha_D <= 3056000/2211937 = 1.3816...` for `|beta_W| <= 1/100`, `n' >= 8`, uniform in torus size and aspect), not a uniform-in-coupling or full-tower input.

### Smith E card (no fibre-margin edge)

Smith `E` uses weights `(8, 4, 2, 1)` and the bound `D_N <= 2/137` for all large `N` at one physical box, equivalently the trace cubic package. In constrained pure-link model classes, H2 plus local block positivity holds while `D = 45 log 2 = 31.1916... > 2/137`; conversely a constrained forward separator satisfies `E`, `(H1)`, reflection positivity and local block positivity while its top-step fibre Dirichlet energy vanishes and the split constant is infinite. Thus H2 does not imply `E`, and `E` does not imply H2 in those classes. Fibre-margin inputs reach only H2 and the block-averaging gap; `E`, the two independent cross-wall bridges, and every constructive-existence gate remain open for actual Wilson.

## 6. Corrections to inherited claims

1. **Boundary-branch feasibility:** the previous analysis used `alpha_D >= A_ord(n_0)` and the budget, but omitted `alpha_D <= alpha_SDPI <= 1 + a`. All its `a = 0` rows have `u - m = 1 < A_ord(n_0)` and are excluded on actual-Wilson full-space. The `n_0 = 2` and `n_0 = 3` windows are empty; `n_0 = 4`, `a_min = 169/343` is the first admissible boundary-branch start.
2. **Prior effective sample:** the `u = 2, m = 1` sample is excluded by the same ordered-phase/SDPI inequality; its arithmetic (`K_1 = 1/8`, `Gamma_bd = 13/48` at `n_0 = 2`) remains valid as non-Wilson algebra. The general sharp constant is `/ (4 n_0)`, not `/8`.
3. **Hidden-layer schedule index:** a prior correction claimed the schedule table `6.0945, 7.8274, 9.5602, 11.2931` at `n' = 4, 8, 16, 32`, `r = 4` corresponds to `epsilon_j = 2^{-(j+1)}`. That is reversed: the table matches `epsilon_j = 2^{-j}` (the original table convention), since `0.5 log(96 * 4 * n'^4 / 2^{-j})` gives `6.09448, 7.82735, 9.56022, 11.29309`; `2^{-(j+1)}` doubles the argument and shifts by `+(1/2) log 2`.
4. **Scaling notation:** the block operator is `T_beta = n'^{-4} sum_x (I - P'_x)` under the `beta_W`-dependent measure; an explicit factor `beta_W` in `T` would make the ordered-phase Rayleigh quotient diverge. The tower convention is `n'_j = n_j = 2^j n_0` with coarse step `n_{j-1} = n_j / 2`.
5. **Propagated checked errata:** two-dimensional `Z2` plaquette enumeration gives `P(+) = 387/514`, `P(-) = 127/514`, `E[sigma] = 130/257`; product-Haar unit-plaquette count is `n'^3 (n' + 2)` with eigenvalue `1 + 2/n'`; the exact sample `0.5 exp(-7/12) = 0.279017572885...` is below `0.279018`; the uniform `(W) => M2` criterion is `sup rho < infinity`, not `sup q < infinity` or `sup alpha_D < infinity`; the Schur ceiling `a_0 / (1 - a_0 K_W / n'^2)` holds only for `a_0 K_W < n'^2` and is positive-unbounded at and above the threshold; and the four-star testbed gives only `K_W >= 1`.

## 7. Verification and scope

All arithmetic was checked with a deterministic standard-library exact-rational Python certificate (333 checks, 0 failures), including Taylor-geometric interval bounds for exponentials, exact rational `Gamma_bd` values, 60-level products, and tamper/negative controls. The report is confined to finite-dimensional block algebra, finite-torus ordered-limit statements, and conditional consumer statements. Actual four-dimensional `SU(2)` Wilson inputs, Smith `E`, H2, block positivity, the mass gap, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
