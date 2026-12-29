# Exact plaquette-channel factorization on the canonical block map: corrected fourth-order coefficient and the exact insertion value `1/256`

## Summary

For actual four-dimensional SU(2) Wilson lattice gauge theory on the canonical even-site `b=2` straight-path block map (`C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`), we study the exact orthogonal plaquette-channel factorization (PCF-A) of the block leakage `w_x^beta(g)`, its all-order coherence consequence `R_coh^beta(g) <= C n'^2` (PCF-B), and the pre-registered kill test: a nonzero exact small-coupling coefficient of `<W_x(beta), W_y(beta)>_beta` for two cube anchors whose leading active plaquettes are disjoint. We (i) state PCF-A in strong (geometric) and weak (leading) forms with explicit quantifiers, prove `PCF-A => PCF-B` and the kill/analyticity criteria; (ii) independently prove that for the standard `2x2` coarse-plaquette trial `g_P` all nine weak-disjoint pairs among the five singleton leading states have vanishing order `beta^2` and `beta^3` coefficients, so the first possible signal is at order `beta^4`; (iii) identify and correct a one-power-of-`beta` shift in a previously circulated displayed formula for the `beta^4` coefficient; and (iv) evaluate exactly one part of the corrected `beta^4` coefficient: for every one of the nine weak-disjoint pairs at cube sides `n'=4` and `n'=6`,
`E_0[W^1_x W^1_y F_1] = 0` and `(1/2) E_0[W^1_x W^1_y F_1^2] = 1/256`,
so that the exact order-`beta^4` coefficient is `c_4(x,y) = 1/256 + R(x,y)` with an explicit finite rational remainder `R(x,y)`. Any nonzero `c_4` (equivalently `R(x,y) != -1/256`), or a first nonzero coefficient at any higher finite order, rigorously refutes PCF-A for actual Wilson at all sufficiently small nonzero `beta_W`; the all-order coherence bound PCF-B remains open.

## Setting and scope

- Fine periodic four-dimensional torus with `SU(2)` Wilson measure `dmu_beta = Z(beta)^{-1} exp(beta_W F_1) dmu_0`, `F_1 = (1/2) sum_p Tr_fund(U_p)` (normalized character convention).
- **Canonical even-site C-map:** the coarse path `e=(y,mu)` has fine halves at bases `2y` and `2y+e_mu`; a fine link is assigned iff all its transverse coordinates are even. Exactly `1/8` of fine links are assigned; every unit fine plaquette has `0` (`3/4` of plaquettes) or `2` (`1/4`) assigned links, never `4`, and the two assigned links, when present, belong to a unique unordered pair `S(p)={e,f}` of perpendicular coarse paths. Four-path channel constants proved only for the direction-staggered map are not used.
- BASE cubes `V_x = x+{0,...,n'-1}^4`, even `n' >= 4`, no-wrap torus; coarse `g`, `Jg=g o c`, `Q_beta=E_beta[ . | c]`, `P_beta=I-Q_beta`, `P'_{x,beta}=E_beta[ . | ext_x]`, leakage `W_x(beta)=P_beta P'_{x,beta} Jg` in `L^2(mu_beta)`.
- **Scope of proved Wilson statements:** actual 4D SU(2) Wilson, canonical C-map, finite no-wrap torus, BASE cubes, even `n' >= 4`, the gauge-invariant coarse-plaquette trial `g_P = Tr_fund` of the `2x2` fine square, small real `beta_W` analytic expansion. No toy, staggered-map, continuum, mass-gap or Clay claim.

## PCF-A, PCF-B, and the kill criterion

For a unit plaquette `p` with two assigned links let `S(p)={e,f}` be its perpendicular coarse-path pair. Geometric activity of `p` for cube `x` means: (U) both unassigned links of `p` lie outside `V_x`; (A) at least one assigned link lies inside `V_x`; (P) no coarse path in `S(p)` has both fine halves inside `V_x`. Let `A_geom(x)` be the set of such pairs, and for fixed mean-zero coarse `g` let `A_lead(x,g)` be the set of `S(p)` with nonzero first-order covariance `P_0 Cov_0(Jg, chi_p | ext_x)`.

- **PCF-A^strong:** there exist `C>0`, `epsilon>0`, and closed subspaces `K_S` indexed by two-path pairs `S`, pairwise orthogonal in `L^2(mu_beta)` for all `0<|beta|<epsilon`, such that for every mean-zero coarse `g`, every cube `x`, every `0<|beta|<epsilon`, `W_x^beta(g)` decomposes as a sum of terms in `K_S` over `S in A_geom(x)`, with uniform incidence `sup_S |{x : S in A_geom(x)}| <= C n'^2`.
- **PCF-A^weak:** the same with `A_geom(x)` replaced by the coupling-independent leading set `A_lead(x,g)`. Pointwise-`beta` variants allow `K_S` to depend on `beta`.
- **PCF-B:** `R_coh^beta(g) := ||sum_x W_x||_beta^2 / sum_x ||W_x||_beta^2 <= C n'^2` (hence `<= C n'^3`) for all mean-zero coarse `g`, even `n' >= 2`, and `beta` in the stated range.

**Implication and kill lemma.** Pairwise orthogonal `K_S` give `||sum_x W_x||^2 = sum_S ||sum_{x} W_{x,S}||^2`; Cauchy-Schwarz per channel and the incidence bound give `R_coh <= max_S M_S <= C n'^2`, so PCF-A implies PCF-B. If `x,y` have disjoint index sets (geometric for strong, leading for weak), PCF-A forces `W_x` and `W_y` orthogonal in `L^2(mu_beta)`. Hence if `<W_x(beta),W_y(beta)>_beta = c_m beta_W^m + O(beta_W^{m+1})` with `c_m != 0`, the inner product is nonzero for all sufficiently small nonzero `beta_W`, refuting PCF-A (pointwise and, for `beta`-independent `K_S`, over the whole small-coupling range). Refuting PCF-A does not refute PCF-B.

## Leading channels and order-three vanishing

For `g_P` the five singleton leading states, their representative anchors and canonical two-path channels are:

| state | anchor `x` (BASE) | unique leading plaquette | channel `S` |
|---|---|---|---|
| `C_BL` | `(-n'+1,-n'+1,-n'+1,-n'+1)` | `plaquette((0,0,0,0);0,1)` | `{bottom,left}` |
| `T_1` | `(-n'+1,2,-n'+1,-n'+1)` | `plaquette((0,1,0,0);0,1)` | `{top,left}` |
| `T_0` | `(1,2,-n'+1,-n'+1)` | `plaquette((1,1,0,0);0,1)` | `{top,right}` |
| `R_0` | `(2,-n'+1,-n'+1,-n'+1)` | `plaquette((1,0,0,0);0,1)` | `{bottom,right}` |
| `R_1` | `(2,1,-n'+1,-n'+1)` | `plaquette((1,1,0,0);0,1)` | `{top,right}` |

Each singleton leading norm is `1/16`; the only nonzero inner product between distinct states is `<Q_{T_0},Q_{R_1}>_0 = 1/16` (they share one plaquette and channel `{top,right}`). Seven pairs are strong-disjoint (cubes separated by at least two lattice steps in some coordinate): `{C_BL,T_1}`, `{C_BL,T_0}`, `{C_BL,R_0}`, `{C_BL,R_1}`, `{T_1,R_0}`, `{T_1,R_1}`, `{T_0,R_0}`; the adjacent pairs `{T_1,T_0}` and `{R_0,R_1}` are weak-disjoint only.

For every one of the nine weak-disjoint pairs (all pairs except `{T_0,R_1}`),
`<W_x(beta),W_y(beta)>_beta = c_2 beta_W^2 + c_3 beta_W^3 + O(beta_W^4)` with `c_2 = c_3 = 0`.
Reasons: (1) `c_2 = 0` because `W^1_x, W^1_y` lie in orthogonal two-path fibre channels `H_{S_x} perp H_{S_y}` for `S_x != S_y`. (2) The `F_1` insertion `E_0[W^1_x W^1_y F_1]` vanishes by fibre-sign parity: under `B_e -> -B_e`, `W^1_x` is odd exactly in the two fibres of `S_x`, and an assigned plaquette character is odd exactly in its two perpendicular fibres, so a nonzero integral would need a plaquette whose path pair equals `S_x Delta S_y`, which for the table is two parallel paths or four paths, never a perpendicular pair. (3) The cross terms vanish because, for every weak-disjoint ordered pair, each monomial of `W^1_x` has an odd-degree fine link inside `V_y`; integrating that link over Haar kills the conditional expectation `E_{ext_y}[W^1_x]=0`, while `W^2_y`'s non-coarse part (`h^2_y`) is `ext_y`-measurable and its coarse part (`Q_0(h^1_y F_1)`) is orthogonal to `W^1_x`. These facts are certified by exact integer geometry and exact word algebra at `n'=4,6`.

## Corrected fourth-order coefficient

Writing `f_x(beta) = E_beta[Jg|ext_x] = sum_{k>=1} beta^k h^k_x`, `W_x(beta) = f_x - A_x` with `A_x = Q_beta f_x = sum_{k>=2} beta^k A_{x,k}` (the `beta` term vanishes for singleton leading anchors), and `rho_beta = e^{beta F_1}/Z(beta)`, the Hilbert-space identity `<W_x,W_y>_beta = E_0[rho_beta f_x f_y] - E_0[rho_beta A_x A_y]` gives the exact coefficient of `beta^4`:
```
c_4 = E_0[h^1_x h^3_y + h^2_x h^2_y + h^3_x h^1_y]
    + E_0[F_1 (h^1_x h^2_y + h^2_x h^1_y)]
    + (1/2) E_0[F_1^2 h^1_x h^1_y]
    - (E_0[F_1^2]/2) E_0[h^1_x h^1_y]
    - E_0[A_{x,2} A_{y,2}],
```
with `h^1_x = Q_{1,x} = E_0[Jg F_1|ext_x]`, `h^2_x = (1/2)E_0[Jg F_1^2|ext_x] - F_ext(x) h^1_x`, `h^3_x = (1/6)E_0[Jg F_in(x)^3|ext_x] - (1/2) h^1_x E_0[F_in(x)^2|ext_x]`, `F_in(x)=F_1-F_ext(x)` (plaquettes not fully exterior to `V_x`), and `A_{x,2}=Q_0 h^2_x + Q_0(h^1_x F_1)`. A formula previously displayed with `h^1h^4 + h^2h^3` and `F_1^3` terms mixes in the order-`beta^5` numerator; a formal power-series check verifies the corrected identity and detects the mismatch.

For the pair `(T_1,T_0)`, every `h^k_{T_1}` is linear in the exterior link `t1=((1,2,0,0);0)` while every `h^l_{T_0}` is independent of it, so `E_0[h^i_{T_1} h^j_{T_0}]=0` for all `i,j` and the first line drops. For every weak-disjoint pair, `E_0[h^1_x h^1_y]=0` and `E_0[h^1_x h^3_y + h^3_x h^1_y]=0`, leaving
`c_4(x,y) = (1/2) E_0[F_1^2 h^1_x h^1_y] + R(x,y)`,
`R(x,y) = E_0[h^2_x h^2_y] + E_0[F_1(h^1_x h^2_y + h^2_x h^1_y)] - E_0[A_{x,2} A_{y,2}]`.

## Exact insertion value `1/256` and status of PCF-A

**Proposition.** For every one of the nine weak-disjoint pairs and `n' in {4,6}`,
`E_0[W^1_x W^1_y F_1] = 0` and `(1/2) E_0[W^1_x W^1_y F_1^2] = 1/256` exactly.

The values are computed in exact rational arithmetic by expanding `W^1_x, W^1_y` as explicit word monomials and `F_1^2 = (1/4) sum_{p,r} chi_p chi_r`. For each monomial only plaquette pairs with `supp(p) Delta supp(r) = O(m)` (the odd-degree link set) can contribute; the remaining SU(2) Haar integrals of loop monomials are evaluated exactly on the 120-element binary icosahedral 11-design (exact through link degree 11; here the maximal degree is at most 4) and reconstructed as rationals. There are 4 nonzero ordered plaquette-pair terms when `C_BL` is involved and 8 otherwise, summing to `1/256` at `n'=4` and `n'=6`.

**Consequence.** `c_4(x,y) = 1/256 + R(x,y)`. If `R(x,y) != -1/256` for one weak-disjoint pair (e.g. the strong pair `C_BL,T_1`), then `c_4 != 0` and PCF-A is refuted (`COUNTEREXAMPLE`) for actual Wilson at all sufficiently small nonzero `beta_W`. If `c_4=0`, the same kill test continues at the first nonzero `c_m`, `m>=5`. The exact rational value of `R(x,y)` is the remaining finite computation; an all-order proof of PCF-A would need to show `R(x,y) = -1/256` and every higher coefficient vanishes, i.e. an exact cancellation between the second-order conditional-expectation correlations, the `F_1`-weighted correlations, and the coarse overlap `E_0[A_{x,2} A_{y,2}]`. No such identity is known.

**PCF-B** (`R_coh^beta(g) <= C n'^2` / `C n'^3` all-order) remains open; at first order the canonical C-map bound `R_coh^(1)(g) <= 2 n'^2` for all mean-zero coarse `g` holds via the same two-path channels (previous work), and its all-order extension requires a genuine Wilson-specific channel or cluster mechanism controlling fibre and unassigned-link fluctuations uniformly.

## Verification

A deterministic pure-Python standard-library checker (`checks.py`, reads no external files) passes all 83 checks: (A) canonical C-map geometry of the five states, two-path channels, strong/weak disjointness and termwise conditional-expectation vanishing at `n'=4,6`; (B) exact leading Gram `0`/`1/16` table; (C) exact rational `E_0[W^1_x W^1_y F_1]=0` and `(1/2)E_0[W^1_x W^1_y F_1^2]=1/256` for the nine pairs at `n'=4,6`; (D) formal power-series verification of the corrected `c_4` formula and detection of the order shift in the earlier displayed formula.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
