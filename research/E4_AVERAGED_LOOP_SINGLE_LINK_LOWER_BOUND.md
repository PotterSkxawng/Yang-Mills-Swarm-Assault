# A sharp single-link conditional-variance lower bound for the averaged winding-loop E4 ratio on finite 4D SU(2) Wilson tori

## Summary

On every finite 4D SU(2) Wilson lattice torus `Lambda_L=(Z/L)^4` with standard Wilson action, every `beta>0`, and every anchored cube side `1<=n<=L`, the gauge-invariant averaged temporal and fixed-time spatial winding loops satisfy the exact pointwise lower bounds
`E'_n(bar W_0) >= e^{-12 beta} n^{-4} L^{-2}` and `E'_n(bar W_1) >= e^{-12 beta} n^{-3} L^{-1}`,
where `E'_n(f)=n^{-4} sum_x E_mu Var_mu(f | exterior of the cube V_x)`.
The proof conditions on the cube exterior and all but one interior link, uses the single-link Wilson oscillation bound `|Delta S|<=12` (each link lies in six plaquettes) together with the exact SU(2) Haar moment `Var_Haar(ReTr g)=1`, and applies variance comparison plus the law of total variance. The bound beats the previous loop-holonomy quasi-invariance lower bounds `e^{-12 beta n^3} n^{-1}L^{-2}` and `e^{-12 beta n^2} n^{-1}L^{-1}` by astronomically many orders at every certified UV-wing row (for example at `k=12, n0=2` the temporal ratio bound improves from about `10^{-4.0e13}` to about `10^{-97.3}` when paired with the quoted coarse variance upper bound). The resulting ratio corollaries nevertheless decay along the UV-wing sequence (`E'/Var >= e^{-12(k+2)}2^{-6k}/(8n0^6)` and `e^{-12(k+2)}2^{-4k}/(8n0^4)` conditional on the quoted coarse variance bound), so the uniform averaged-loop E4 ratio question for actual 4D SU(2) Wilson remains open.

## Setting and exact ratio

Let `Lambda_L=(Z/L)^4`, `S(U)=sum_p (1-(1/2)ReTr U_p)`, and `mu` the finite-torus Gibbs measure `e^{-beta S}/Z` with respect to product Haar on `SU(2)^{4L^4}`. For an anchored cube `V_x=x+{0,...,n-1}^4` (`4n^4` anchored links) and exterior sigma-algebra `F_{V_x^c}`, define
`E'_n(f)=n^{-4} sum_{x in Lambda_L} E_mu Var_mu(f | F_{V_x^c})`.
The averaged winding loops are
`bar W_0 = L^{-3} sum_{x_perp} ReTr prod_{t=0}^{L-1} U_0(t,x_perp)` and
`bar W_1 = L^{-2} sum_{x_2,x_3} ReTr prod_{x_1=0}^{L-1} U_1(0,x_1,x_2,x_3)`.
The target statement `E4-L` asks: for every fixed `n0>=2` there exist `c(n0)>0` and even `K(n0)` such that for all even `k>=K(n0)` and both `j in {0,1}`, with `beta_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n0`, `E'_{n_k}(bar W_{j,k}) >= c(n0) Var(bar W_{j,k})`. Its negation is a ratio witness `E'/Var -> 0` along an infinite subsequence (or along all large even `k`, giving a `(GC*_1)` test sequence). This question is open for actual 4D SU(2) Wilson.

## Single-link theorem

**Theorem.** For actual 4D SU(2) Wilson on every finite torus `Lambda_L`, every `beta>0` and `1<=n<=L`,
`E'_n(bar W_0) >= e^{-12 beta} n^{-4} L^{-2}` and `E'_n(bar W_1) >= e^{-12 beta} n^{-3} L^{-1}`.
Consequently `Var(bar W_0) >= e^{-12 beta} L^{-6}` and `Var(bar W_1) >= e^{-12 beta} L^{-4}` (the `n=L` case).

**Proof.** Every link of a 4D torus lies in exactly six plaquettes, and each plaquette action term lies in `[0,2]`; replacing one link `U_e` by `g U_e` changes each affected term by at most `2`, so `|Delta S|<=12`. Fix a cube `V_x`, its exterior, and all interior links except one link `e`. The conditional density of `U_e` with respect to Haar satisfies `rho(g) in [e^{-12 beta}, e^{12 beta}]`. Given the exterior and all other interior links, the averaged temporal loop depends on `U_e` only through the single winding loop through `e`, as `const + L^{-3} ReTr(A_e U_e B_e)` with `A_e,B_e in SU(2)`. Multiplication by `A_e,B_e` preserves Haar, and `E_Haar[ReTr g]=0`, `E_Haar[(ReTr g)^2]=1` (exact Weyl integration: `(2/pi) int_0^pi 4 cos^2(theta) sin^2(theta) dtheta = 1`). Variance comparison under `rho >= e^{-12 beta}` therefore gives conditional variance at least `e^{-12 beta} L^{-6}`. The law of total variance (`Var(X|E) = E[Var(X|E,Y)|E] + Var(E[X|E,Y]|E)`) yields `E Var(bar W_0 | F_{V_x^c}) >= e^{-12 beta} L^{-6}` for every anchor `x`; averaging over the `L^4` anchors with prefactor `n^{-4}` gives the first bound. For `bar W_1`, only the `n L^3` anchors whose cube temporal window contains time `0` have any time-0 link inside the cube; each contributes at least `e^{-12 beta} L^{-4}` via the same one-link argument, giving `n^{-4} (n L^3) e^{-12 beta} L^{-4}`. QED.

## Ratio corollaries and comparisons

Since `|bar W_j|<=2`, Popoviciu gives `Var(bar W_j)<=4`, so unconditionally
`E'_n(bar W_0)/Var(bar W_0) >= e^{-12 beta}/(4 n^4 L^2)` and
`E'_n(bar W_1)/Var(bar W_1) >= e^{-12 beta}/(4 n^3 L)`.
Using the quoted (unrefereed) coarse variance upper bounds `Var(bar W_0)<=8n0^2 2^{-k}` and `Var(bar W_1)<=8n0 2^{-k/2}` gives along the UV wing
`E'/Var (j=0) >= e^{-12(k+2)} 2^{-6k}/(8 n0^6)` and
`E'/Var (j=1) >= e^{-12(k+2)} 2^{-4k}/(8 n0^4)`.
Both tend to `0` as `k->infinity`, so no uniform positive constant and no actual-Wilson ratio witness are obtained.

Exact integer exponent comparisons certify that the new lower bounds strictly dominate the previous bounds at `(k,n0)` in `{(12,2),(12,3),(12,5),(12,10),(16,2),(20,2),(40,2),(100,2)}`:
- earlier report loop-holonomy quasi-invariance: `e^{-12 beta n^3} n^{-1} L^{-2}` (temporal), `e^{-12 beta n^2} n^{-1} L^{-1}` (spatial);
- earlier report cube-density floor: `e^{-beta Delta_n}` times the product-Haar value, with exact link-touching plaquette count `P_n=6n^3(n+2)`, `Delta_n=12n^3(n+2)` (the vertex-touching count `6n^2(n+1)^2` is a valid but weaker upper bound).

Selected certified log10 values (exact exponents, Decimal display only):

| k | n0 | new temporal (Var<=4) | new spatial (Var<=4) | new temporal (quoted Var upper) | new spatial (quoted Var upper) | old temporal (earlier report) | old spatial (earlier report) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 12 | 2 | -100.0542 | -90.7222 | -97.3449 | -89.5181 | -4.0111e13 | -4.8964e9 |
| 12 | 10 | -102.8501 | -92.8192 | -101.5387 | -92.3140 | -5.0139e15 | -1.2241e11 |
| 16 | 2 | -129.3291 | -116.9869 | -125.4158 | -115.1807 | -2.1124e17 | -1.6116e12 |
| 20 | 2 | -158.6041 | -143.2516 | -153.4866 | -140.8434 | -1.0575e21 | -5.0425e14 |
| 40 | 2 | -304.9790 | -274.5750 | -293.8409 | -269.1564 | -2.3276e39 | -1.0585e27 |
| 100 | 2 | -744.1036 | -668.5451 | -714.9037 | -654.0957 | ~ -8.66e93 | ~ -3.42e51 |

## Route obstruction for absolute conditional-variance bounds

Along the UV wing `beta_k=k+2 -> infinity` while `L0=2^{k/2}`; hence `e^{-12 beta_k}=e^{-24} L0^{-24/ln 2}` is itself a decaying power of `L0`. Any absolute conditional-variance lower bound of the form `E' >= exp(-c beta_k)` times a factor subexponential in `k` (with fixed `c>0`), combined with the inherited variance upper scale `~2^{-k}=L0^{-2}`, certifies only the lower bound `E'/Var >= exp(-c beta_k) * subexp / Var_upper`; this certified lower bound on `E'/Var` still tends to `0`, hence absolute exponential-type lower bounds cannot prove uniform `E4-L` (they give no upper bound on `E'/Var`). The single-link theorem therefore removes the previous super-exponential gap and leaves only a polynomial gap `L0^{46.624}` from a uniform constant (`e^{12 beta_k} L0^{12} = L0^{46.624}` against the quoted variance upper bound). Closing `E4-L` needs a relative input: a uniform relative conditional-variance/Poincare lower bound, a variance upper bound matching the new lower-bound scale, or a multi-loop coherence estimate improving the joint `n^3`-loop cost `e^{-12 beta n^3}` to subexponential in `n`.

## Scope and verification

All bounds above are actual 4D SU(2) Wilson finite-torus statements at finite `L`, finite `beta`, and `1<=n<=L`, non-uniform along the UV wing. No continuum, infinite-volume, mass-gap, `(H2)`, `(H1)`, `BP_loc`, or Clay claim is made; the averaged-loop E4 ratio statement remains open for actual Wilson. Abstract hidden-mode models (singular `Z_2` random-subspace models, full-torus range-`L` Gibbs mixtures, low-temperature Ising class counterexamples, finite-group flat sectors) are model-class statements and are not promoted to actual Wilson.

Deterministic pure-stdlib checks accompany the report: exact 4D torus plaquette/incidence/anchor/loop counts (`P_n=6n^3(n+2)` check; six plaquettes per link), exact SU(2) Haar Laurent-polynomial moment, rational density-ratio and variance-comparison identities, the tower identity, exact integer exponent comparisons and log tables, corruption controls (tampered oscillation exponent, plaquette count, Popoviciu constant, anchor count), and an explicitly labelled exact 2D `Z_2` finite testbed for the dimension-2 analogue `E'_n >= q^2 n^{-2}` (`L=2`, `q=1/10,1/100,1/1000`). Check summary: 159 passed, 0 failed, exit 0.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
