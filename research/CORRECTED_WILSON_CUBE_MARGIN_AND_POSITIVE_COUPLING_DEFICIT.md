# Corrected zero-coupling sharp margin and the exact positive-coupling deficit for the 4D SU(2) Wilson cube chain

**Scope:** actual 4D SU(2) Wilson Gibbs measure on finite periodic tori of even side `L >= 2n+4`; zero-coupling and positive-coupling lattice statements only. No continuum, infinite-volume, mass-gap, or Clay claim.

## 1. Definitions

On `Lambda_L = (Z/LZ)^4`, a link `e=(x,mu)` has base point `x`; `V_x` is the set of links with base point in `x+[0,n)^4 mod L`. Each link lies in exactly `n^4` cubes. For the Wilson measure
`d mu_beta / dU_Haar = Z(beta)^{-1} exp((beta/2) sum_p Re Tr U_p)` (`beta = beta_W >= 0`), let
`P_x^beta f = E[f | links outside V_x]`, `E_n^beta(f) = n^{-4} sum_x E[(f-P_x^beta f)^2]`, and `Var_beta(f) = E f^2 - (E f)^2`.
`BP(n,varpi)` is `E_n^beta(f) >= varpi Var_beta(f)` for every real gauge-invariant `f in L^2(mu_beta)`; `BP_loc(n,varpi)` is the same for local gauge-invariant `f` supported in a box of side `<= L/2`.

## 2. Corrected sharp zero-coupling constant

A unit plaquette has four links but only **three** distinct link base points: at `0` (two links, in directions `1` and `2`), `e_1` (direction `2`), and `e_2` (direction `1`). The fourth geometric corner `e_1+e_2` is a base point of no link of the plaquette. Consequently the anchor count of a plaquette is
`((n+1)^2 - 1) n^2 = n^3 (n+2)`, not `(n+1)^2 n^2` (the latter comes from enumerating four geometric corners, overcounting exactly `n^2`).

For product Haar (`beta_W=0`), the ANOVA decomposition `f=sum_B f_B` is orthogonal; gauge invariance forces every nonzero `f_B` to have every incident vertex of degree at least `2`, hence a simple cycle in its support. Under product Haar `E_n^0(f_B)=n^{-4} N(B) ||f_B||^2`, where `N(B)` is the number of cubes meeting the support. For any simple cycle:
- a noncontractible cycle winds through all `L` values of some coordinate, so `N >= L n^3 > (2n+4)n^3 > n^3(n+2)`;
- a contractible simple cycle has at least three distinct link base points; the union of the anchor blocks of any three distinct points has size at least `n^4+2n^3 = n^3(n+2)`, with equality for the unit `L`-shape `{0,e_1,e_2}`.

Therefore for both `BP(n,varpi)` (all gauge-invariant `L^2` functions) and `BP_loc(n,varpi)` (local functions):
`lambda_*(n;0) = n^3(n+2)/n^4 = 1 + 2/n`.
Equality is attained by `f_p(U) = Re Tr U_p` on a unit plaquette `p` (real, gauge invariant, local for `L >= 2n+4 >= 8`, mean zero, variance `1`, pure four-link ANOVA support). At `n=2` the exact sharp value is `2` (not `9/4`); exact values are `n=3: 5/3`, `n=4: 3/2`, `n=8: 5/4`, `n=16: 9/8`.

For the straight-path block map with block side `b>=2`, the zero-coupling pushforward is product Haar, so all-tori coarsest `(H1)` at `beta_W=0` holds with sharp coarse constant `1+2/n_0`, and the fine-scale `BP_loc(n',varpi')` sharp constant is `1+2/n'`. The inherited baseline `1` (and `1/2`) remain valid but strictly non-sharp.

## 3. Exact positive-coupling deficit

For any probability law `mu` and any `f` supported in a set with `N` meeting cubes,
`E_n(f) = n^{-4} sum_{x: V_x meets p} (Var_mu(f) - Var_mu(P_x f))`
by orthogonality of conditional expectation and `E[P_x f]=E[f]`. For `f_p = Re Tr U_p`, `N=n^3(n+2)`.

At every `beta_W>0` and every cube `V_x` meeting `p`, `Var_beta(P_x^beta f_p)>0`. Indeed choose a link `e` of `p` in `V_x`; the outside-cube sigma-algebra is contained in `F_e = sigma(U_{e'}: e' != e)`. Two deterministic configurations of all links except `e` give opposite conditional means for `E_beta[f_p | F_e]`:
- all other links `I`: six plaquettes containing `e` contribute `+Re Tr U_e`, conditional mean of `Re Tr U_e` under density proportional to `exp(3 beta_W Re Tr U_e)` is strictly positive;
- one other link of `p \ {e}` set to `-I`, all others `I`: five plaquettes contribute `+Re Tr U_e` and `p` contributes `-Re Tr U_e`, while `f_p=-Re Tr U_e`; the conditional mean is strictly negative.
Positive continuous density gives positive measure to neighborhoods of both configurations, so `E_beta[f_p|F_e]` is nonconstant; hence `P_x^beta f_p` is nonconstant.

Consequently, for every `beta_W>0` and every finite even torus `L >= 2n+4`:
`E_n^{beta_W}(f_p) / Var_{beta_W}(f_p) = 1 + 2/n - (n^4 Var_{beta_W}(f_p))^{-1} sum_{x: V_x meets p} Var_{beta_W}(P_x^{beta_W} f_p) < 1 + 2/n`.
Therefore the exact optimal constants satisfy
`lambda_*(n;beta_W) <= lambda_BP(n;beta_W) < 1 + 2/n` for every `beta_W>0`.
In particular:
1. `BP_loc(n,1+2/n)` and `BP(n,1+2/n)` are false for actual 4D SU(2) Wilson at every positive coupling on every finite legal torus; this also refutes the larger value `(1+1/n)^2`.
2. The zero-coupling sharp constant `1+2/n` is a strict supremum never attained at positive coupling; the deficit is an actual-Wilson observable-level identity, not a model-class statement.
3. On a fixed finite torus the deficit tends to `0` as `beta_W -> 0`, and bounded-density operator-norm continuity gives, for every `epsilon>0`, a `beta_1(L,n,epsilon)>0` with `lambda_*(n;beta_W) >= 1+2/n - epsilon` for `0 < beta_W < beta_1` (finite-volume, non-uniform in `L` or `n`).

## 4. What remains open

Positive-coupling all-tori `(H1)` for the coarse block law, uniform-in-`(L,n)` or weak-coupling positive-coupling lower/exact margins for `BP_loc`, full `BP` at weak coupling, and the global bridge inputs remain open. No constrained pure-link or finite-group counterexample enters any statement above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
