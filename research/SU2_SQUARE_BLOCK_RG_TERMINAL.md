# Exact square-block renormalization of 2D SU(2) lattice gauge, higher-spin Wilson nonclosure, and an all-time-extent terminal-landing counterexample family

## Summary

This note gives exact results and certified rational-interval computations for two-dimensional SU(2) Wilson lattice gauge theory with a single-plaquette class weight. They are model-class results; they do not establish any four-dimensional SU(2) Wilson statement.

1. **Exact square-block weight.** For a single-plaquette central weight `h(U)=Σ_j a_j χ_j(U)` on a planar disk with `F` faces and boundary holonomy `V`, the exact integral over links with `V` fixed is the `F`-fold class convolution `h^{*F}(V)=Σ_j a_j^F/d_j^{F−1} χ_j(V)`. Consequently a `b×b` square block (`F=b^2`) has weight `W_{□,b}(V)=Σ_j c_j(x)^{b^2}/d_j^{b^2−1} χ_j(V)`. For `b=2` this is identical to the four-plaquette strip weight. The exact square-block renormalization map on single-plaquette class weights is `r_j=a_j/d_j ↦ r_j^{b^2}`; for `b=2`, `K` steps give `a_j^{(K)}=c_j(x)^{4^K}/d_j^{4^K−1}`. Coarse and fine torus partition functions obey `Z^{coarse}_{n×m}(A_K)=Z^{fine}_{2^K n×2^K m}`. Exact enumeration on `S_3` confirms the two-by-two block identity and the `1×1` coarse vs `2×2` fine partition equality (`689/648`).
2. **Higher-spin Wilson nonclosure.** The one-coupling Wilson family is not closed under exact square blocking. Matching the spin-1/2 ratio gives `y_4(x)=x^4/8 − x^6/12 + x^8/24 − 79x^{10}/4320 + 3211x^{12}/414720 − 5081x^{14}/1451520 + O(x^{16})`. The spin-1 mismatch is `−19/3456 x^8 + 7/864 x^{10} − 373/51840 x^{12} + 155/31104 x^{14} + O(x^{16})`, the spin-3/2 mismatch is `−13/41472 x^{12}+O(x^{14})`, and the spin-2 mismatch is nonzero at `x^{16}`. More generally, for `n`-fold face convolution and spin `m/2` (`m≥2, n≥2`), the leading mismatch is `L(n,m) x^{mn}` with `L(n,m)=(1/m!)[1/((m!)(m+1))^{n−1} − 1/2^{m(n−1)}] ≠ 0`. In this planar geometry exact blocking generates only single-loop higher-spin couplings; it generates no product-of-loops multi-plaquette couplings.
3. **Certified interval confirmation of face-blocking mismatch.** At `β=1`: `r_{1/2}=0.2401937239…`, `r_1=0.03922510452…`, `β_eff∈[0.013314,0.013315]`, `r_1^4∈[2.36731712,2.36731712]×10^{-6}`, Wilson-predicted `r_1(β_eff)∈[7.38585967,7.38696919]×10^{-6}`, mismatch `∈[5.0185426,5.0196521]×10^{-6}`, ratio `∈[3.11993,3.12040]`. At `β=2`: `r_{1/2}=0.4331274267…`, `r_1=0.1337451466…`, `β_eff∈[0.140890,0.140891]`, `r_1^4∈[0.000319972109,0.000319972109]`, Wilson-predicted `r_1(β_eff)∈[0.000826058261,0.000826069973]`, mismatch `∈[0.00050608615,0.00050609786]`, ratio `∈[2.58166,2.58169]`. All bounds are outward-rounded rational enclosures with rigorous Bessel-series tails.
4. **All-time-extent counterexample family.** For every integer `T≥1`, the 2D SU(2) Wilson torus with ring circumference `2T` and time extent `T` has a coupling `β_T` satisfying `X_T(β_T)<1/8192` and `ψ_T(β_T)>1/4097`, where `X_T=log(1+Σ_{d≥2} p_d)`, `ψ_T=2log(1+Σp_d)−log(1+Σp_d²)`, `p_d=(I_d(β)/I_1(β))^{2T²}`. The proof uses continuity and the sharp envelope `ψ_T≥g(X_T)`, `g(x)=2x−log(1+(e^x−1)²)`, together with the certified rational point `x_t=(3/8192+1/8194)/4` having `g(x_t)>1/4097`.

   Certified rational witnesses for `T=1..6` (outward-rounded interval enclosures; `X` and `ψ` midpoints shown):

   | `T` | `β_T` | `X_T` | `X` margin to `1/8192` | `ψ_T` | `ψ` margin to `1/4097` | `m_eff=s²/q` |
   |---:|---|---:|---:|---:|---:|---:|
   | 1 | `441963/10000000` | `1.22061362358×10^{-4}` | `8.95×10^{-9}` | `2.44107825538×10^{-4}` | `2.679×10^{-8}` | `1.00010851` |
   | 2 | `139847/100000` | `1.22061493097×10^{-4}` | `8.819×10^{-9}` | `2.44108085558×10^{-4}` | `2.705×10^{-8}` | `1.00001275` |
   | 3 | `84413/25000` | `1.22061293496×10^{-4}` | `9.019×10^{-9}` | `2.44107686246×10^{-4}` | `2.665×10^{-8}` | `1.00000207` |
   | 4 | `289317/50000` | `1.22064195685×10^{-4}` | `6.117×10^{-9}` | `2.44113489897×10^{-4}` | `3.245×10^{-8}` | `1.00000093` |
   | 5 | `220063/25000` | `1.22062293394×10^{-4}` | `8.019×10^{-9}` | `2.44109685776×10^{-4}` | `2.865×10^{-8}` | `1.00000071` |
   | 6 | `4989/400` | `1.220620385×10^{-4}` | `8.274×10^{-9}` | `2.4410917605×10^{-4}` | `2.814×10^{-8}` | `1.00000065` |

   The previously reported single witness at `T=2`, `β=69923/50000`, is reproduced: `X∈[1.2205548794438,1.2205548794438]×10^{-4}<1/8192`, `ψ∈[2.4409607671823,2.4409607671823]×10^{-4}>1/4097`.
5. **Lifting to the exact square-block coarse action.** Because the exact K-step coarse action `A_K` satisfies `X_{T0}(A_K)=X_{2^K T0}(β)` and `ψ_{T0}(A_K)=ψ_{2^K T0}(β)`, choosing `β=β_{2^K T0}` gives a terminal coarse action at depth `K` with `X_{T0}(A_K)<1/8192` and `ψ_{T0}(A_K)>1/4097`. Certified instances include `(K,T0)=(0,1),…,(0,6)`, `(1,1)`, `(1,2)` and `(2,1)`.

The companion verification script performs 66 deterministic checks with zero failures, including exact rational series, exact `S_3` enumeration, rigorous interval enclosures, negative controls and corruption tests. Scope: finite-group and two-dimensional model-class results only; four-dimensional SU(2) Wilson coarse action, terminal landing, spin-network norms, mass gap and continuum existence remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
