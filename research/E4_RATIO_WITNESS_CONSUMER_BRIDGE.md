# Consumer Bridge for the Averaged Winding-Loop E4 Ratio Statement (4D SU(2) Wilson)

**Claim labels:** consumer-graph structure and exact arithmetic `PROVED` (finite logic/rational arithmetic); conditional implications `PROVED-CONDITIONAL` on quoted inputs; the actual-Wilson averaged winding-loop E4 ratio statement `OPEN`. **Scope:** actual 4D SU(2) Wilson lattice gauge theory; no Clay-level or actual-Wilson promotion.

## Summary

We give a consumer bridge card for the averaged winding-loop cube-resampling ratio statement. Along the UV-wing sequence (even `k >= 12`, fixed `n_0 >= 2`, `beta_k = k+2`, `L_{0,k}=2^{k/2}`, `L_k=2^{3k/2}`, `n_k=2^k n_0`, SU(2) Wilson measure `mu_k` on `(Z/L_k Z)^4`), the exact functional is `E'_n(f) = n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c})`, and the two averaged winding loops are the temporal Polyakov average `bar W_{0,k}` and the fixed-time spatial winding average `bar W_{1,k}` (`Re Tr` normalization).

- **Positive target:** for every fixed `n_0 >= 2` there exist `c(n_0)>0`, even `K(n_0)` with `E'_{n_k}(bar W_{j,k}) >= c(n_0) Var(bar W_{j,k})` for all even `k >= K(n_0)`, both `j in {0,1}`.
- **Negative witness (kill predicate):** some `j_0` and even `k_m -> infinity` have `E'/Var -> 0`; equivalently for every `c>0`, arbitrarily large even `k` and some `j` have ratio `< c`.
- **All-index witness:** ratio `-> 0` for some `j_0` along all sufficiently large even `k` (a literal `(GC*_1)` test sequence).

The atom is **OPEN**: neither the positive target nor the negative witness is proved for actual 4D SU(2) Wilson.

## Consumer graph (36 nodes, 24 edges, 17 explicit non-edges; exact check log 63 PASS / 0 FAIL)

The typed AND-rule graph has exact bundles and cuts certified by pure standard-library rational/integer arithmetic:

1. **Positive conditional edge:** `{H1, full-range (H2)_diag, quoted Cor.166, quoted Cor.102} -> uniform gauge-invariant BP at scale n_k -> positive target`, with `c = varpi = min(1/2, 1/C_A)/Gamma <= 1/2` (equality iff `C_A <= 2` and `Gamma = 1`). Sample constants: `K_1=1/4 <= K_1^*=1/2`, `log Gamma <= 7/12`, `1.79200180 < exp(7/12) < 1.79200184 < 1.792002`, `varpi >= 0.279017` (`0.279017573`). The Cor.166/Cor.102 inputs are unrefereed quoted inputs (Hexagon One Cube v7, CC-BY-4.0, AI-generated), so the edge is `PROVED-CONDITIONAL` on full-range `(H2)_diag` and those quotes.
2. **Negative conditional edge:** the negative witness together with `{H1, full-range (H2)_diag, quoted Cor.166, quoted Cor.102}` yields a contradiction (a subsequence ratio witness negates every fixed-`vartheta` uniform BP bound, contradicting the fixed `varpi` bound from the positive edge). The all-index witness additionally gives `lambda_{n_k}^{gi} -> 0` and the same contradiction under the quotes. Neither witness touches IR-restricted `(H2)_<=`, Smith `E`, Def.83 `BP_loc`, the Smith mass-gap route, or Clay.
3. **No edge to Smith E, mass gap, H1, Def.83 BP_loc, UV-OS or Clay:** forward reachability from the positive target is empty; from the subsequence witness it is `{contradiction}`; from the all-index witness it is `{subsequence witness, lambda->0, contradiction}`. The positive target is fed solely by uniform BP at scale `n_k`. No ratio-statement node is an ancestor or descendant of Smith `E`, mass gap, UV-OS/existence, Def.83 `BP_loc` or the Clay target.
4. **Shortest Clay / UV-OS chain:** unique minimal open bundle of eight leaves: Balaban printed inputs (B1)-(B3), the R47 reading, the increment-birth/stress input, Smith `E`, the annulus/frame, Schwinger-Dyson, Ward-identity and sharp-time inputs (size 8, 8 singleton cuts, shortest length 8; UV feasibility is constructible, not open); the all-groups extension adds one leaf (size 9). The UV-OS continuum/Wightman frontier has the same open bundle. Every one of the 7 minimal gap bundles (`18` minimal cuts) contains Smith `E`.
5. **Exact chain constants:** Smith `E` (`D_N <= 2/137` eventually): `D_*=2/137`, `C_*=1708/25`, `q=C_*D_*=3416/3425<1`, `1-q=9/3425`, `m >= ell0^{-1} log(3425/3416) > 0.002631195/ell0`; Wall-II H2 route: `m_*^{imp}=varpi/(16 e^2 ell)`, baseline `m_*=16 varpi/(625 e^2 ell)` (ratio `625/256`), ceilings `8/(625 e^2 ell)`, `1/(32 e^2 ell)`, sample `ell=4: m_*^{imp} >= 5.900e-4`; Def.83 `BP_loc` is an independent local/cyclic leaf (`epsilon = varpi n^4/L^4`), not uniform fine-torus BP.

## Finite-torus positivity and inherited bounds

- **Unconditional actual-Wilson finite-torus lower bounds (`PROVED`, pointwise non-uniform):** `E'_n(bar W_0) >= e^{-12 beta n^3} n^{-1} L^{-2}` and `E'_n(bar W_1) >= e^{-12 beta n^2} n^{-1} L^{-1}` (exact at `beta=0`); a recent single-link strengthening gives `E'_n(bar W_0) >= e^{-12 beta} n^{-4} L^{-2}` and `E'_n(bar W_1) >= e^{-12 beta} n^{-3} L^{-1}`, pointwise strictly stronger. Neither yields a uniform `c(n_0)>0`.
- **Conditional upper bounds and ceilings:** `E' <= 4n_0^2 2^{-k}` (temporal, direct/Popoviciu) and `4n_0 2^{-k/2}` (spatial); `Var <= 8n_0^2 2^{-k}` and `8n_0 2^{-k/2}` (quoted Cor.166/165). At `n_0=2`: `16*2^{-k}, 8*2^{-k/2}` and `32*2^{-k}, 16*2^{-k/2}`; upper/upper ratio is exactly `1/2`. These bounds do not bound `E'/Var` and only exclude a variance-lower-bound witness route.
- **`beta=0` product Haar benchmark (`PROVED`, not Wilson):** `E'/Var = L_k/n_k = 2^{k/2}/n_0 -> infinity` (`32, 512, 524288` at `k=12,20,40`, `n_0=2`).
- **Model-class firewall:** abstract finite `Z_2` singular/full-support/range-`L` mixtures, finite-group flat-sector (`beta -> infinity` at fixed `L`), 2x2 `Z_2` testbeds, bounded-density `a/b` and Gaussian `m/M` barriers are exact only at their source scope; none is actual 4D SU(2) Wilson and none supplies an actual-Wilson `c(n_0)>0`. Wilson satisfies `a/b = exp(-12 beta_W L^4)` exactly on every even `L`: the staggered Z_2-centre link configuration `U_mu(x) = (-1)^{Σ_{ν<μ} x_ν} I` makes every plaquette `-I`, so `S_max = 12L^4` is attained (exhaustively verified at `L=2,4,6`); the constant-link configuration `U_1=iσ_1, U_2=iσ_2, U_3=iσ_3, U_4=I` with `S=6L^4` is a valid non-maximal example. At `k=12` the exponent is `168*2^72`, so Wilson is outside the bounded-density class. Fixed-`L` low-temperature flat-sector results (`lim_{beta->infinity} E'/Var=0`) concern a different limit and are not UV-wing counterexamples.

## Deterministic verification

A pure standard-library check script (exact `Fraction`/integer arithmetic with certified series enclosures for `exp` and `log(1+x)`; deterministic; no network) reports **64 PASS / 0 FAIL**: UV-wing sequence legality; exact upper-bound/benchmark identities; unconditional lower-bound exponent identities and single-link domination; sample `varpi` with distinct certified bracket `1.79200180 < exp(7/12) < 1.79200184`, Wall-II, Smith and class-extremum guardrail constants (`c=1/8192`, `delta=e^c-1 in (0.0001220777,0.0001220778)`, `A_2 < 0.141 delta`); exhaustive staggered Z_2-centre check that every plaquette is `-I` at `L=2,4,6` giving exact `a/b = exp(-12 beta_W L^4)`; consumer-graph acyclicity, bundles, cuts, reachability and 16 forbidden non-edges; and 15 corruption controls (tampered constants, removed Clay leaves, forbidden shortcut and cycle edges, wrong-sign exponent, false upper-bound inference, quantifier slips, abstract-to-Wilson promotion).

**Missing hypotheses named:** uniform actual-Wilson `c(n_0)>0` or actual-Wilson ratio witness; full-range `(H2)_diag` uniform constants `C_A, Gamma` over all rungs/intermediate non-Wilson laws; quoted `H1`/Cor.166 and Cor.102; Def.-44 diagonal limit and regularity; Smith `E` and the eight existence/UV-OS leaves; Def.83 `BP_loc`; cross-wall `SC-W`, `FT-W`. All actual 4D SU(2) Wilson targets remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
