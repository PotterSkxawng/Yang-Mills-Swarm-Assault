# Exact plaquette-channel factorization on the canonical block map: formal statement, parity, and vanishing of low-order leakage inner products

## Summary

For actual four-dimensional SU(2) Wilson lattice gauge theory on the canonical even-site `b=2` straight-path block map (coarse links `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`), we formalize the all-order plaquette-channel coherence problem as two separate statements: **PCF-A** (exact orthogonal plaquette-indexed channel factorization of the block leakage `w_x^beta(g)`) and **PCF-B** (the all-order coherence bound `R_coh^beta(g) <= C n'^2 <= C n'^3`). We prove PCF-A implies PCF-B by Cauchy-Schwarz per channel, give exact kill and analyticity criteria, and record a Z2 parity involution showing that the exact leakage inner product `<W_x(beta), W_y(beta)>_beta` is an even function of `beta_W`, so all odd Taylor coefficients vanish identically. For the standard gauge-invariant `2x2` coarse-plaquette trial `g_P`, we compute the five leading states and their canonical two-path channels, exhibit seven explicit pairs of anchors whose geometric channel sets are disjoint, and prove that for every pair of distinct leading channels the exact inner product satisfies `<W_x(beta), W_y(beta)>_beta = O(beta^4)` with both the `beta^2` and `beta^3` coefficients vanishing. The exact `beta^4` coefficient is displayed below (corrected); finite-order computations for explicit disjoint pairs (`x_A,x_B` and `x_A,x_D` at `n'=4,8`; `T_1,T_0` at `n'=4`) give `c_4 = 0` by exact cancellation, so for those pairs the first possibly nonzero coefficient is at order `beta^6`. PCF-A remains open until an exact nonzero even coefficient is certified or exact all-order vanishing is proved; the all-order coherence bound PCF-B remains open.

## Setting and scope

- Fine periodic 4D torus, `SU(2)` Wilson action `dmu_beta = Z(beta)^{-1} exp(beta_W F_1) dmu_0`, `F_1 = (1/2) sum_p Tr_fund(U_p)`, `chi_{1/2}=Tr_fund`.
- **Canonical even-site `b=2` C-map:** coarse path `e=(y,mu)` has fine halves at bases `2y` and `2y+e_mu`; a fine link is assigned iff all transverse coordinates are even. Only `1/8` of fine links are assigned; every unit fine plaquette has `0` or `2` assigned links (never `4`), and the two assigned links, when present, belong to a unique unordered pair `S(p)={e,f}` of perpendicular coarse paths. (This is distinct from the direction-staggered map where every plaquette has four assigned links; four-path channel constants valid for the staggered map are not used here.)
- BASE cubes `V_x = x+{0,...,n'-1}^4`, `n'=2n>=4` even, no-wrap torus. Coarse `g`, `Jg=g o c`, `Q_beta=E_beta[ . |c]`, `P_beta=I-Q_beta`, `P'_{x,beta}=E_beta[ . |ext_x]`, and leakage `W_x(beta)=P_beta P'_{x,beta} Jg`.
- **Scope of proved claims:** actual 4D SU(2) Wilson, canonical C-map, small real `beta_W`, trial `g_P = Tr_fund` of the `2x2` fine square, explicit anchors, BASE cubes, even `n'>=4`. No product-model, staggered-map, continuum, mass-gap or Clay claim.

## Exact PCF statement

For a unit plaquette `p` with two assigned links let `S(p)={e,f}` be its perpendicular coarse-path pair, and let `A_geom(x)` be the set of pairs `S(p)` such that (U) both unassigned links of `p` are outside `V_x`, (A) at least one assigned link is inside `V_x`, and (P) no coarse path in `S(p)` has both halves inside `V_x`. For mean-zero coarse `g`, let `A_lead(x,g)` be the set of `S(p)` with nonzero first-order covariance `P_0 Cov_0(Jg, chi_p | ext_x)`. The channel fields `W_{x,S}` are linear in the two fibre matrices `B_e,B_f` with zero mean in each separately; their coefficients may depend on all coarse links and on exterior unassigned fine links.

- **PCF-A (exact localization):** there exist closed channel subspaces `K_S` indexed by `S`, pairwise orthogonal in `L^2(mu_beta)`, and a decomposition `W_x^beta(g) = sum_S W_{x,S}^beta(g)` with `W_{x,S}^beta(g) in K_S`, supported on `A_geom(x)` (strong form) or on `A_lead(x,g)` (weak form), with uniform incidence `M_S <= C n'^2`.
- **PCF-B (coherence bound):** `R_coh^beta(g) = ||sum_x W_x||^2 / sum_x ||W_x||^2 <= C n'^2` (hence `<= C n'^3`) for every mean-zero coarse `g`, every even `n'>=2`, and small `beta_W`.

**Implication and kill lemma (proved).** PCF-A with pairwise orthogonal `K_S` gives PCF-B by summing squared norms over channels and applying Cauchy-Schwarz with the incidence bound `M_S <= C n'^2`. If `x,y` have disjoint index sets (geometric or leading) and the factorizations hold at `beta_W`, then `W_x` and `W_y` are orthogonal; hence any nonzero exact inner product refutes PCF-A at that coupling. If the inner product has leading term `c_m beta_W^m` with `c_m != 0`, the inner product is nonzero for every sufficiently small nonzero `beta_W`. If the channel spaces are `beta`-independent and the factorization holds on a punctured neighbourhood of `0`, analyticity of the inner product makes the vanishing global, so exhibiting a nonzero value at any real coupling also refutes the strong statement. Refuting PCF-A does not refute PCF-B.

## Leading channels of `g_P` on the canonical C-map

For the `2x2` coarse-plaquette trace `g_P`, the five leading cut states, their singleton representative cubes, unique leading plaquettes and canonical two-path channels are:

| state | anchor `x` (BASE) | inside loop links | channel `S(q)` |
|---|---|---|---|
| `C_BL` | `(-n'+1,-n'+1,-n'+1,-n'+1)` | bottom and left first halves | `{bottom,left}` |
| `T_1` | `(-n'+1,2,-n'+1,-n'+1)` | top first half | `{top,left}` |
| `T_0` | `(1,2,-n'+1,-n'+1)` | top second half | `{top,right}` |
| `R_0` | `(2,-n'+1,-n'+1,-n'+1)` | right first half | `{bottom,right}` |
| `R_1` | `(2,1,-n'+1,-n'+1)` | right second half | `{top,right}` |

The leading leakage norms are `1/16` each; the only nonzero inner product between distinct states is `<Q_{T_0},Q_{R_1}>_0 = 1/16` (they share the same plaquette and channel `{top,right}`); all other distinct pairs have zero leading inner product. Pairs of cubes separated by at least two lattice steps in some coordinate have disjoint geometric active channel sets; the seven explicit strong pairs are `{C_BL,T_1}`, `{C_BL,T_0}`, `{C_BL,R_0}`, `{C_BL,R_1}`, `{T_1,R_0}`, `{T_1,R_1}`, `{T_0,R_0}`. The adjacent pairs `{T_1,T_0}` and `{R_0,R_1}` are disjoint at leading order only.

## Parity involution and evenness in `beta_W`

A Z2 sign map on fine links, with flip indicator `f_mu(v) = sum_{nu>mu} v_nu mod 2`, sends every plaquette flux to `-1` (so `F_1 -> -F_1` and `mu_beta -> mu_{-beta}`), sends coarse links to central signs `+-U_e`, and leaves the coarse-plaquette trial `g_P` invariant. Consequently the exact inner products satisfy
`<W_x(beta_W), W_y(beta_W)>_beta = <W_x(-beta_W), W_y(-beta_W)>_{-beta}`:
the all-order inner product is an **even** function of `beta_W`, and all odd Taylor coefficients (`c_3, c_5, c_7, ...`) vanish identically. Only even orders `beta^2, beta^4, beta^6, ...` can be nonzero. (This independently confirms the structural `c_3 = 0` proof below.)

## Low-order vanishing theorem (proved)

For every pair of distinct states with different channels among the five representatives,
`<W_x(beta_W), W_y(beta_W)>_beta = c_2 beta_W^2 + c_3 beta_W^3 + O(beta_W^4)` with `c_2 = c_3 = 0`.

Proof sketch of the two vanishing coefficients:

1. **Order `beta^2`:** `W_x^1 = Q_{1,x}` belongs to the two-path fibre channel `H_{S(q)}` (linear in the two fibre matrices with zero mean in each); channels with different `S` are orthogonal in `L^2(mu_0)`, so `c_2 = <W_x^1,W_y^1>_0 = 0`.
2. **Order `beta^3` term `E_0[W_x^1 W_y^1 F_1]`:** every unit plaquette on the canonical C-map has zero or two assigned links (a perpendicular pair). Under `B_e -> -B_e` (a symmetry of Haar on the SU(2) fibre), a plaquette character is odd precisely in its two assigned fibres. `W_x^1 W_y^1` is odd in the symmetric difference of the two channels; for distinct states this is either two parallel-direction paths or four paths, never a perpendicular pair, so every plaquette contribution vanishes.
3. **Order `beta^3` cross terms `<W_x^1,W_y^2>_0` and `<W_x^2,W_y^1>_0`:** cube `V_y` contains a loop link `L_y` that appears linearly in `W_x^1` with coefficient independent of it. Every coefficient of the exterior conditional expectation `f_y(beta)=E_beta[Jg|ext_y]` is a function of exterior links only, hence independent of `L_y`; replacing the `F_1^2` term by `F_in(y)^2` (plaquettes not fully exterior to `V_y`) isolates the `F_ext(y) Q_{1,y}` part, which is also independent of `L_y`. Haar integration over `L_y` therefore kills both pieces. Exchanging `x` and `y` kills the second cross term.

## Corrected `beta^4` coefficient and exact cancellation on computed pairs

Write `f_x(beta) = E_beta[Jg|ext_x] = sum_{k>=1} beta^k h_k^x` and `A_x(beta) = Q_beta f_x = sum_{k>=2} beta^k A_{x,k}` with `A_{x,2} = Q_0 h_2^x + Q_0(h_1^x F_1)`, where `Q_0 = E_0[ . |c]`. Since `W_x = f_x - A_x` and `A_x` is coarse,
`<W_x,W_y>_beta = E_0[rho_beta f_x f_y] - E_0[rho_beta A_x A_y]`, `rho_beta = e^{beta F_1}/Z(beta)`.
For a pair with `c_2 = c_3 = 0`, the exact `beta^4` coefficient is
```
c_4 = E_0[ h_1^x h_3^y + h_2^x h_2^y + h_3^x h_1^y ]
    + E_0[ F_1 ( h_1^x h_2^y + h_2^x h_1^y ) ]
    + E_0[ (F_1^2 / 2) h_1^x h_1^y ]
    - E_0[ A_{x,2} A_{y,2} ],
```
with
`h_2^x = (1/2) E_0[Jg F_in(x)^2 | ext_x]`,
`h_3^x = (1/6) E_0[Jg F_in(x)^3 | ext_x] - Q_{1,x} (1/2) E_0[F_in(x)^2 | ext_x]`,
`F_in(x) = F_1 - F_ext(x)` (plaquettes not fully exterior to `V_x`). (The `beta^4` coefficient of `f_x f_y` is `h_1 h_3 + h_2 h_2 + h_3 h_1`; the `-F_1^2/2` piece of `rho_beta` and the `Z^{-1}` `beta^2` piece multiply `c_2 = 0` and drop out.) A single-link sign rule - for every fine link `l`, `U_l -> -U_l` leaves Haar `dU_l` invariant while flipping every plaquette character containing `l` - restricts all exact terms to monomials in which every assigned-fibre and unassigned-link degree is even.

**Exact cancellation data for explicit disjoint pairs.** Independent exact finite-order evaluations for the disjoint pairs `(x_A,x_B)` and `(x_A,x_D)` (the `C_BL` and `T_1`/`T_0`-type singleton anchors) at `n'=4` and `n'=8`, and for `(T_1,T_0)` at `n'=4`, give `c_4 = 0` exactly. For example, for `x_A,x_B` the exact terms are `E[F_1^2 h_1^x h_1^y]/2 = 1/256`, `-E[A_{x,2} A_{y,2}] = -1/128`, and the remaining displayed terms combine to `+1/256`, summing to zero; for `T_1,T_0` at `n'=4`, `E[h_2^x h_2^y] = 0`, `E[F_1 h_1^x h_2^y] = E[F_1 h_2^x h_1^y] = 0`, `E[A_{x,2} A_{y,2}] = 1/256`, and the remaining term is `-1/256`, again `c_4 = 0`. The `F_1^2` insertion itself is nonzero (`1/256`), so the cancellation is a genuine cancellation among distinct contributions, not a vanishing selection rule. Consequently for these pairs `<W_x,W_y>_beta = O(beta_W^6)`, and by evenness the first possibly nonzero coefficient is **`c_6`**.

## Status of the two targets

- **PCF-A:** no all-order proof and no exact counterexample exist yet for the canonical C-map. It is proved that every pair of distinct leading channels has `c_2 = c_3 = 0`, that all odd coefficients vanish by the Z2 parity involution, and that the exact `c_4` coefficient vanishes for the explicit disjoint pairs computed so far (`x_A,x_B`, `x_A,x_D` at `n'=4,8`; `T_1,T_0` at `n'=4`). The first possibly nonzero coefficient is `c_6`; PCF-A remains open until an exact nonzero even coefficient is certified or exact all-order vanishing is proved. Exact refutation of PCF-A, once a nonzero coefficient is certified, applies for all sufficiently small nonzero `beta_W`; it never refutes PCF-B.
- **PCF-B:** open beyond first order. On the canonical C-map the first-order bound `R_coh^(1)(g) <= 2 n'^2` holds for all mean-zero coarse `g` (via two-path channels); its all-order extension to finite `beta_W` is open. Cut-path cut-channel factorization is already refuted for actual Wilson at small nonzero `beta_W`, so a positive all-order proof needs a genuinely Wilson-specific channel or cluster mechanism controlling unassigned-link and fibre fluctuations uniformly.

## Verification

- Deterministic exact integer geometry checker covering `n'=4,6,8`: five states, unique leading plaquettes and channels, disjointness, channel symmetric differences, cube separation and the `t1`-exterior property: **195 checks passed, 0 failed**. The checker uses only Python standard library exact integer arithmetic, is deterministic, and reads no external files.
- Exploratory re-display of the leading 17-type Gram from the certified 120-element icosahedral `SU(2)` 11-design word algebra reproduces the diagonal `1/16`, the single off-diagonal `1/16` for `T_0,R_1`, and zero for all other distinct pairs, with 80 nonzero anchors at `n'=4`.
- Exact rational finite-order evaluations (independently cross-checked across formulations) give `c_4 = 0` for `(x_A,x_B)`, `(x_A,x_D)` at `n'=4,8` and `(T_1,T_0)` at `n'=4`; `c_3 = 0` and all odd orders vanish by the Z2 parity involution.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
